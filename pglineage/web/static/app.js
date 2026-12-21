const state = {
  graph: { nodes: [], edges: [] },
  selectedAsset: null,
  assetColumnsCache: {},
};

const LAYER_ORDER = ["EXTERNAL", "RAW", "STAGING", "DDS", "MART", "VIEWS"];
const LAYER_COLOR = {
  EXTERNAL: "#94a3b8",
  RAW: "#38bdf8",
  STAGING: "#a78bfa",
  DDS: "#34d399",
  MART: "#fbbf24",
  VIEWS: "#f472b6",
};

async function api(url, opts = {}) {
  const res = await fetch(url, opts);
  const data = await res.json();
  if (!res.ok) throw new Error(data.error || `HTTP ${res.status}`);
  return data;
}

function esc(val) {
  return String(val ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

function freshnessBadge(status) {
  if (status === "STALE") return `<span class="badge badge-warn">STALE</span>`;
  if (status === "LIVE_VIEW") return `<span class="badge badge-raw">LIVE VIEW</span>`;
  if (status === "FRESH") return `<span class="badge badge-ok">FRESH</span>`;
  return `<span class="badge">${esc(status || "—")}</span>`;
}

async function loadSummary() {
  const s = await api("/api/summary");
  const items = [
    { label: "Активы данных", val: s.assets_cnt, cls: "" },
    { label: "Связи (табл. / кол.)", val: `${s.edges_cnt} / ${s.column_edges_cnt}`, cls: "" },
    { label: "События строк", val: s.row_events_cnt, cls: "" },
    { label: "Связи строк", val: s.row_derivations_cnt, cls: "" },
    { label: "Запуски ETL", val: s.runs_cnt, cls: "ok" },
    { label: "Устаревшие (STALE)", val: s.stale_cnt, cls: s.stale_cnt > 0 ? "warn" : "ok" },
    { label: "Утечки PII", val: s.pii_exposed_cnt, cls: s.pii_exposed_cnt > 0 ? "danger" : "ok" },
  ];
  document.getElementById("kpiStrip").innerHTML = items
    .map(
      (k) => `<div class="kpi"><div class="kpi-label">${k.label}</div><div class="kpi-val ${k.cls}">${k.val}</div></div>`
    )
    .join("");
}

function renderGraph() {
  const container = document.getElementById("graphContainer");
  const { nodes, edges } = state.graph;
  const byLayer = {};
  for (const n of nodes) {
    const colKey = (n.asset_type === "VIEW" || n.asset_type === "MATVIEW") ? "VIEWS" : n.layer;
    (byLayer[colKey] ||= []).push(n);
  }
  const activeLayers = LAYER_ORDER.filter((l) => (byLayer[l] || []).length > 0);

  const colGap = 200;
  const rowGap = 104;
  const nodeW = 166;
  const nodeH = 72;
  const padX = 20;
  const padY = 48;

  const maxRows = Math.max(...activeLayers.map((l) => byLayer[l].length), 1);
  const width = Math.max(980, padX * 2 + (activeLayers.length - 1) * colGap + nodeW);
  const height = Math.max(520, padY * 2 + (maxRows - 1) * rowGap + nodeH + 20);

  const pos = {};
  activeLayers.forEach((layer, ci) => {
    const list = byLayer[layer];
    const totalH = (list.length - 1) * rowGap + nodeH;
    const startY = padY + (height - padY * 2 - totalH) / 2;
    list.forEach((n, ri) => {
      pos[n.asset_code] = { x: padX + ci * colGap, y: startY + ri * rowGap };
    });
  });

  const headers = activeLayers
    .map((layer, ci) => {
      const x = padX + ci * colGap + nodeW / 2;
      return `<text x="${x}" y="26" text-anchor="middle" fill="${LAYER_COLOR[layer]}" font-size="11.5" font-weight="700" letter-spacing="1">${layer}</text>`;
    })
    .join("");

  const edgeSvg = edges
    .map((e) => {
      const a = pos[e.source];
      const b = pos[e.target];
      if (!a || !b) return "";
      const x1 = a.x + nodeW;
      const y1 = a.y + nodeH / 2;
      const x2 = b.x;
      const y2 = b.y + nodeH / 2;
      const dx = Math.max(45, (x2 - x1) * 0.45);
      const d = `M ${x1} ${y1} C ${x1 + dx} ${y1}, ${x2 - dx} ${y2}, ${x2} ${y2}`;
      const cls = `dag-edge ${e.confidence === "CATALOG" ? "catalog" : ""}`;
      return `<path class="${cls}" data-src="${esc(e.source)}" data-tgt="${esc(e.target)}" d="${d}" marker-end="url(#arrow)" />`;
    })
    .join("");

  const nodeSvg = nodes
    .map((n) => {
      const p = pos[n.asset_code];
      const color = LAYER_COLOR[n.layer] || "#94a3b8";
      const isStale = n.freshness_status === "STALE";
      const stroke = isStale ? "#fb923c" : color;
      const piiTag = n.pii_columns_cnt > 0
        ? `<rect x="${nodeW - 44}" y="7" width="36" height="16" rx="8" fill="rgba(248,113,113,0.2)" stroke="#f87171" stroke-width="1"/><text x="${nodeW - 26}" y="18.5" text-anchor="middle" fill="#fca5a5" font-size="9.5" font-weight="700">PII</text>`
        : "";
      const staleTag = isStale
        ? `<rect x="${nodeW - 52}" y="49" width="44" height="16" rx="8" fill="rgba(251,146,60,0.22)" stroke="#fb923c" stroke-width="1"/><text x="${nodeW - 30}" y="60" text-anchor="middle" fill="#fdba74" font-size="9.5" font-weight="700">STALE</text>`
        : "";
      return `
        <g class="dag-node" data-code="${esc(n.asset_code)}" transform="translate(${p.x}, ${p.y})">
          <rect width="${nodeW}" height="${nodeH}" rx="10" fill="#182230" stroke="${stroke}" stroke-width="${isStale ? 2 : 1.4}" />
          <rect width="5" height="${nodeH}" rx="2" fill="${color}" />
          <text x="14" y="22" fill="#94a3b8" font-size="10.5" font-weight="600">${esc(n.asset_type)}</text>
          ${piiTag}
          <text x="14" y="42" fill="#f1f5f9" font-size="12.5" font-weight="700">${esc(n.object_name)}</text>
          <text x="14" y="60" fill="#8ea0b5" font-size="10.5">${n.columns_cnt || 0} кол. · ${n.row_events_cnt || 0} соб.</text>
          ${staleTag}
        </g>`;
    })
    .join("");

  container.innerHTML = `
    <svg width="${width}" height="${height}" viewBox="0 0 ${width} ${height}">
      <defs>
        <marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
          <path d="M 0 1 L 10 5 L 0 9 z" fill="#64748b" />
        </marker>
      </defs>
      ${headers}
      <g>${edgeSvg}</g>
      <g>${nodeSvg}</g>
    </svg>`;

  container.querySelectorAll(".dag-node").forEach((el) => {
    el.addEventListener("click", () => selectAsset(el.dataset.code));
  });
}

async function selectAsset(assetCode) {
  state.selectedAsset = assetCode;
  const detail = await api(`/api/assets/${encodeURIComponent(assetCode)}`);
  const upSet = new Set(detail.upstream.map((x) => x.asset_code));
  const downSet = new Set(detail.downstream.map((x) => x.asset_code));

  document.querySelectorAll(".dag-node").forEach((el) => {
    const code = el.dataset.code;
    el.classList.toggle("dimmed", !upSet.has(code) && !downSet.has(code));
  });
  document.querySelectorAll(".dag-edge").forEach((el) => {
    const src = el.dataset.src;
    const tgt = el.dataset.tgt;
    const isUp = upSet.has(src) && upSet.has(tgt);
    const isDown = downSet.has(src) && downSet.has(tgt);
    el.classList.toggle("highlight-up", isUp);
    el.classList.toggle("highlight-down", isDown && !isUp);
    el.classList.toggle("dimmed", !isUp && !isDown);
  });

  const a = detail.asset;
  document.getElementById("inspTitle").textContent = a.asset_code;
  const lb = document.getElementById("inspLayer");
  lb.textContent = `${a.layer} · ${a.asset_type}`;
  lb.className = `badge badge-${a.layer.toLowerCase()}`;

  const colsHtml = detail.columns
    .map(
      (c) => `<tr>
        <td><code>${esc(c.column_name)}</code></td>
        <td class="muted">${esc(c.data_type)}</td>
        <td>${c.is_pii ? '<span class="badge badge-danger">PII</span>' : ""}</td>
      </tr>`
    )
    .join("");

  const upList = detail.upstream
    .filter((u) => u.depth > 0)
    .map((u) => `<button class="pill-btn" onclick="selectAsset('${esc(u.asset_code)}')">↑${u.depth} ${esc(u.asset_code)}</button>`)
    .join("") || '<span class="muted">Корневой источник</span>';

  const downList = detail.downstream
    .filter((d) => d.depth > 0)
    .map((d) => `<button class="pill-btn" onclick="selectAsset('${esc(d.asset_code)}')">↓${d.depth} ${esc(d.asset_code)}</button>`)
    .join("") || '<span class="muted">Конечная витрина</span>';

  const pkList = detail.sample_pks
    .slice(0, 8)
    .map(
      (p) => `<button class="pill-btn" onclick="jumpToRow('${esc(a.asset_code)}','${esc(p.record_pk)}')">#${esc(p.record_pk)} (${p.versions_cnt}v)</button>`
    )
    .join("") || '<span class="muted">События не зафиксированы</span>';

  document.getElementById("inspBody").innerHTML = `
    <div>${freshnessBadge(a.freshness_status)} <span class="muted">${esc(a.description || "")}</span></div>
    ${(a.stale_sources || []).length ? `<div class="insp-section"><span class="badge badge-warn">Обновились источники: ${esc(a.stale_sources.join(", "))}</span></div>` : ""}
    <div class="insp-section">
      <h3>Upstream-источники (${detail.upstream.length - 1})</h3>
      <div class="pill-list">${upList}</div>
    </div>
    <div class="insp-section">
      <h3>Downstream-влияние (${detail.downstream.length - 1})</h3>
      <div class="pill-list">${downList}</div>
    </div>
    <div class="insp-section">
      <h3>Примеры записей (переход к Row Audit)</h3>
      <div class="pill-list">${pkList}</div>
    </div>
    <div class="insp-section">
      <h3>Столбцы (${detail.columns.length})</h3>
      <table><thead><tr><th>Имя</th><th>Тип</th><th>PII</th></tr></thead><tbody>${colsHtml}</tbody></table>
    </div>`;
}

function switchTab(name) {
  document.querySelectorAll(".tab").forEach((t) => t.classList.toggle("active", t.dataset.tab === name));
  document.querySelectorAll(".panel").forEach((p) => p.classList.toggle("active", p.id === `tab-${name}`));
}

function jumpToRow(assetCode, pk) {
  document.getElementById("rowAssetSelect").value = assetCode;
  document.getElementById("rowPkInput").value = pk;
  switchTab("provenance");
  inspectRow();
}

async function populateSelects() {
  const opts = state.graph.nodes
    .map((n) => `<option value="${esc(n.asset_code)}">${esc(n.asset_code)} (${n.layer})</option>`)
    .join("");
  document.getElementById("colAssetSelect").innerHTML = opts;
  document.getElementById("rowAssetSelect").innerHTML = opts;
  document.getElementById("colAssetSelect").value = "demo_dwh.raw_payments";
  document.getElementById("rowAssetSelect").value = "demo_dwh.raw_payments";
  await loadColumnsForSelect();
}

async function loadColumnsForSelect() {
  const asset = document.getElementById("colAssetSelect").value;
  if (!asset) return;
  if (!state.assetColumnsCache[asset]) {
    const detail = await api(`/api/assets/${encodeURIComponent(asset)}`);
    state.assetColumnsCache[asset] = detail.columns;
  }
  const cols = state.assetColumnsCache[asset];
  const sel = document.getElementById("colNameSelect");
  sel.innerHTML = cols.map((c) => `<option value="${esc(c.column_name)}">${esc(c.column_name)} (${esc(c.data_type)})</option>`).join("");
  if (asset === "demo_dwh.raw_payments") sel.value = "amount";
}

async function traceColumn() {
  const asset = document.getElementById("colAssetSelect").value;
  const col = document.getElementById("colNameSelect").value;
  const dir = document.getElementById("colDirSelect").value;
  const rows = await api(`/api/trace/column?asset=${encodeURIComponent(asset)}&column=${encodeURIComponent(col)}&direction=${dir}`);
  document.querySelector("#colLineageTable tbody").innerHTML = rows
    .map(
      (r) => `<tr>
        <td><span class="badge">${esc(r.direction)}</span></td>
        <td>${r.depth}</td>
        <td><code>${esc(r.asset_code)}</code></td>
        <td><code>${esc(r.column_name)}</code> ${r.is_pii ? '<span class="badge badge-danger">PII</span>' : ""}</td>
        <td class="muted">${esc(r.data_type)}</td>
        <td><span class="badge">${esc(r.transform_rule)}</span></td>
        <td class="muted">${esc(r.expression_sql || "—")}</td>
      </tr>`
    )
    .join("");
}

async function loadPii() {
  const rows = await api("/api/pii");
  const exposed = rows.filter((r) => r.exposure_status === "EXPOSED").length;
  const badge = document.getElementById("piiWarnBadge");
  badge.textContent = exposed > 0 ? `Обнаружено утечек: ${exposed}` : "Утечек нет";
  badge.className = exposed > 0 ? "badge badge-danger" : "badge badge-ok";
  document.querySelector("#piiTable tbody").innerHTML = rows
    .map(
      (r) => `<tr>
        <td><code>${esc(r.source_asset)}.${esc(r.source_column)}</code></td>
        <td><code>${esc(r.target_asset)}.${esc(r.target_column)}</code></td>
        <td>${r.depth}</td>
        <td>${r.exposure_status === "EXPOSED" ? '<span class="badge badge-danger">EXPOSED</span>' : '<span class="badge badge-ok">MASKED</span>'}</td>
        <td class="muted">${esc((r.path_cols || []).join(" → "))}</td>
      </tr>`
    )
    .join("");
}

async function inspectRow() {
  const asset = document.getElementById("rowAssetSelect").value;
  const pk = document.getElementById("rowPkInput").value.trim();
  if (!asset || !pk) return;

  const [hist, prov] = await Promise.all([
    api(`/api/row/history?asset=${encodeURIComponent(asset)}&pk=${encodeURIComponent(pk)}`),
    api(`/api/row/provenance?asset=${encodeURIComponent(asset)}&pk=${encodeURIComponent(pk)}`),
  ]);

  const opNames = { I: "INSERT", U: "UPDATE", D: "DELETE", T: "TRUNCATE" };
  const histEl = document.getElementById("rowHistoryList");
  if (!hist.length) {
    histEl.innerHTML = `<p class="muted">События для <code>${esc(asset)}#${esc(pk)}</code> не найдены.</p>`;
  } else {
    histEl.innerHTML = hist
      .map((ev) => {
        let body = "";
        if (ev.operation === "U" && ev.changed_fields) {
          body = Object.entries(ev.changed_fields)
            .map(
              ([k, v]) => `<div class="diff-row"><code>${esc(k)}</code>: <span class="diff-old">${esc(JSON.stringify(v.old))}</span>→ <span class="diff-new">${esc(JSON.stringify(v.new))}</span></div>`
            )
            .join("");
        } else {
          body = `<div class="diff-row muted">${esc(JSON.stringify(ev.changed_fields || ev.new_data || ev.old_data))}</div>`;
        }
        return `
          <div class="ev-card op-${ev.operation}">
            <div class="ev-head">
              <div>
                <span class="badge">${opNames[ev.operation] || ev.operation}</span>
                <strong>${esc(ev.pipeline_code || "manual")}</strong>
                <span class="muted">txid=${ev.txid} · run=${ev.run_id ?? "—"}</span>
              </div>
              <button class="pill-btn" onclick="runTimeTravel('${esc(ev.changed_at)}')">Time-Travel ⏱</button>
            </div>
            <div class="muted" style="margin-bottom:5px;">${esc(ev.changed_at)} · пользователь: ${esc(ev.db_user)}</div>
            ${body}
          </div>`;
      })
      .join("");
    document.getElementById("ttTimestamp").value = hist[0].changed_at;
    runTimeTravel(hist[0].changed_at);
  }

  const tbody = document.querySelector("#rowProvTable tbody");
  if (!prov.length) {
    tbody.innerHTML = `<tr><td colspan="5" class="muted">Для записей слоя RAW исходных предков в БД нет (корневой источник).</td></tr>`;
  } else {
    tbody.innerHTML = prov
      .map(
        (p) => `<tr>
          <td>${p.depth}</td>
          <td><button class="pill-btn" onclick="jumpToRow('${esc(p.source_asset)}','${esc(p.source_pk)}')">${esc(p.source_asset)}#${esc(p.source_pk)}</button></td>
          <td><code>${esc(p.target_asset)}#${esc(p.target_pk)}</code></td>
          <td><span class="badge">${esc(p.derivation_rule || "—")}</span></td>
          <td>${p.run_id ?? "—"}</td>
        </tr>`
      )
      .join("");
  }
}

async function runTimeTravel(tsOverride) {
  const asset = document.getElementById("rowAssetSelect").value;
  const pk = document.getElementById("rowPkInput").value.trim();
  const ts = tsOverride || document.getElementById("ttTimestamp").value.trim();
  if (tsOverride) document.getElementById("ttTimestamp").value = tsOverride;
  if (!asset || !pk || !ts) return;
  try {
    const res = await api(`/api/row/time-travel?asset=${encodeURIComponent(asset)}&pk=${encodeURIComponent(pk)}&as_of=${encodeURIComponent(ts)}`);
    document.getElementById("ttResult").textContent = JSON.stringify(res, null, 2);
  } catch (err) {
    document.getElementById("ttResult").textContent = `Ошибка: ${err.message}`;
  }
}

async function loadOperations() {
  const [runs, ddls] = await Promise.all([api("/api/runs"), api("/api/ddl-events")]);
  document.querySelector("#runsTable tbody").innerHTML = runs
    .map(
      (r) => `<tr>
        <td>#${r.run_id}</td>
        <td><code>${esc(r.pipeline_code)}</code><div class="muted">${esc(r.pipeline_name)}</div></td>
        <td><span class="badge ${r.status === "SUCCESS" ? "badge-ok" : "badge-danger"}">${esc(r.status)}</span></td>
        <td>${esc(r.triggered_by)}</td>
        <td>${r.rows_read} / ${r.rows_written}</td>
        <td>${r.duration_sec}</td>
      </tr>`
    )
    .join("");

  document.querySelector("#ddlTable tbody").innerHTML = ddls
    .map((d) => {
      const imp = (d.impacted_assets || [])
        .map((x) => `<span class="badge badge-warn">↓${x.depth} ${esc(x.asset_code)}</span>`)
        .join(" ");
      return `<tr>
        <td>#${d.ddl_event_id}</td>
        <td><span class="badge">${esc(d.command_tag)}</span></td>
        <td><code>${esc(d.object_identity)}</code></td>
        <td>${imp || '<span class="muted">Нет зависимых</span>'}</td>
        <td><code>${esc((d.current_query || "").slice(0, 90))}</code></td>
      </tr>`;
    })
    .join("");
}

async function parseSql(register) {
  const sql = document.getElementById("sqlInput").value;
  const out = document.getElementById("sqlParseResult");
  try {
    const res = await api("/api/parse-sql", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ sql, register }),
    });
    if (!res.statements.length) {
      out.innerHTML = `<p class="muted">Поддерживаемые инструкции (INSERT/SELECT, CREATE VIEW/MATVIEW/TABLE AS) не найдены.</p>`;
      return;
    }
    out.innerHTML = res.statements
      .map((st) => {
        const rows = st.column_mappings
          .map(
            (m) => `<tr>
              <td><code>${esc(m.source_table)}.${esc(m.source_column)}</code></td>
              <td><code>${esc(m.target_column)}</code></td>
              <td><span class="badge">${esc(m.transform_rule)}</span></td>
              <td class="muted">${esc(m.expression_sql)}</td>
            </tr>`
          )
          .join("");
        return `
          <div style="margin-bottom:14px;">
            <div><strong>Цель:</strong> <code>${esc(st.target_table)}</code> <span class="badge">${esc(st.statement_type)}</span> <span class="badge badge-mart">${esc(st.transform_type)}</span></div>
            <div class="muted" style="margin:4px 0;">Источники: ${esc(st.source_tables.join(", "))}${st.ctes.length ? ` · CTE: ${esc(st.ctes.join(", "))}` : ""}</div>
            ${res.registered ? `<div style="margin:6px 0;"><span class="badge badge-ok">Сохранено в БД: рёбер ${res.registered_edges}, связей колонок ${res.registered_column_edges}</span></div>` : ""}
            <table><thead><tr><th>Источник</th><th>Целевой столбец</th><th>Правило</th><th>Выражение</th></tr></thead><tbody>${rows}</tbody></table>
          </div>`;
      })
      .join("");
    if (register) {
      await refreshAll();
    }
  } catch (err) {
    out.innerHTML = `<span class="badge badge-danger">${esc(err.message)}</span>`;
  }
}

async function refreshAll() {
  await loadSummary();
  state.graph = await api("/api/graph");
  renderGraph();
  await populateSelects();
  await Promise.all([loadPii(), traceColumn(), inspectRow(), loadOperations()]);
  await selectAsset("demo_dwh.dds_order_facts");
}

document.querySelectorAll(".tab").forEach((btn) => {
  btn.addEventListener("click", () => switchTab(btn.dataset.tab));
});
document.getElementById("colAssetSelect").addEventListener("change", async () => {
  await loadColumnsForSelect();
  await traceColumn();
});
document.getElementById("btnTraceCol").addEventListener("click", traceColumn);
document.getElementById("btnInspectRow").addEventListener("click", inspectRow);
document.getElementById("btnTimeTravel").addEventListener("click", () => runTimeTravel());
document.getElementById("btnPresetPayment").addEventListener("click", () => jumpToRow("demo_dwh.raw_payments", "10"));
document.getElementById("btnPresetFact").addEventListener("click", () => jumpToRow("demo_dwh.dds_order_facts", "10"));
document.getElementById("btnPresetMart").addEventListener("click", () => jumpToRow("demo_dwh.mart_daily_revenue", "2026-12-01:Electronics"));
document.getElementById("btnParseSql").addEventListener("click", () => parseSql(false));
document.getElementById("btnParseRegister").addEventListener("click", () => parseSql(true));
document.getElementById("btnSyncCatalog").addEventListener("click", async () => {
  await api("/api/sync-catalog", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ schema: "demo_dwh" }) });
  await refreshAll();
});

refreshAll();
