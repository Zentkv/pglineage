"""Скрипт нагрузочного тестирования и замеров производительности pglineage на PostgreSQL 18.

Измеряет:
1. Накладные расходы триггера захвата row_events на пакетный INSERT и UPDATE (1 000 / 5 000 / 15 000 строк).
2. Время рекурсивного обхода графа (trace_upstream / trace_downstream) при росте числа активов (50 / 200 / 500 / 1000).
3. Эффект отсечения секций (Partition Pruning) при поиске истории за конкретный месяц.
"""

from __future__ import annotations

import json
import os
from pathlib import Path
import time

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

from pglineage.config import DBConfig
from pglineage.db import get_connection


def bench_trigger_overhead(cfg: DBConfig, sizes=(1000, 5000, 15000)) -> list[dict]:
    results = []
    with get_connection(cfg, autocommit=True) as conn:
        with conn.cursor() as cur:
            cur.execute("SELECT set_config('lineage.suppress_ddl_trigger', 'on', false);")
            for n in sizes:
                cur.execute("DROP TABLE IF EXISTS demo_dwh.bench_plain, demo_dwh.bench_tracked;")
                cur.execute("CREATE TABLE demo_dwh.bench_plain (id INT PRIMARY KEY, amount NUMERIC(12,2), status TEXT);")
                cur.execute("CREATE TABLE demo_dwh.bench_tracked (id INT PRIMARY KEY, amount NUMERIC(12,2), status TEXT);")
                cur.execute("SELECT lineage.enable_tracking('demo_dwh.bench_tracked', 'id', 'RAW', 'Benchmark table');")

                t0 = time.perf_counter()
                cur.execute(
                    "INSERT INTO demo_dwh.bench_plain SELECT g, (g * 10.5)::numeric(12,2), 'new' FROM generate_series(1, %s) g;",
                    (n,),
                )
                ins_plain = (time.perf_counter() - t0) * 1000.0

                t0 = time.perf_counter()
                cur.execute(
                    "INSERT INTO demo_dwh.bench_tracked SELECT g, (g * 10.5)::numeric(12,2), 'new' FROM generate_series(1, %s) g;",
                    (n,),
                )
                ins_tracked = (time.perf_counter() - t0) * 1000.0

                t0 = time.perf_counter()
                cur.execute("UPDATE demo_dwh.bench_plain SET status = 'done' WHERE id <= %s;", (n // 2,))
                upd_plain = (time.perf_counter() - t0) * 1000.0

                t0 = time.perf_counter()
                cur.execute("UPDATE demo_dwh.bench_tracked SET status = 'done' WHERE id <= %s;", (n // 2,))
                upd_tracked = (time.perf_counter() - t0) * 1000.0

                cur.execute("DELETE FROM lineage.assets WHERE asset_code = 'demo_dwh.bench_tracked';")
                cur.execute("DROP TABLE demo_dwh.bench_plain, demo_dwh.bench_tracked;")

                results.append({
                    "rows": n,
                    "insert_plain_ms": round(ins_plain, 2),
                    "insert_tracked_ms": round(ins_tracked, 2),
                    "insert_overhead_per_row_us": round(((ins_tracked - ins_plain) * 1000.0) / n, 2),
                    "update_plain_ms": round(upd_plain, 2),
                    "update_tracked_ms": round(upd_tracked, 2),
                    "update_overhead_per_row_us": round(((upd_tracked - upd_plain) * 1000.0) / (n // 2), 2),
                })
            cur.execute("SELECT set_config('lineage.suppress_ddl_trigger', 'off', false);")
    return results


def bench_graph_scaling(cfg: DBConfig, sizes=(50, 200, 500, 1000)) -> list[dict]:
    results = []
    with get_connection(cfg) as conn:
        with conn.cursor() as cur:
            for n in sizes:
                cur.execute("SAVEPOINT sp_graph;")
                cur.execute(
                    """
                    INSERT INTO lineage.assets (asset_code, schema_name, object_name, asset_type, layer)
                    SELECT 'bench.node_' || g, 'bench', 'node_' || g, 'TABLE',
                           CASE WHEN g <= %s * 0.25 THEN 'RAW'
                                WHEN g <= %s * 0.50 THEN 'STAGING'
                                WHEN g <= %s * 0.75 THEN 'DDS'
                                ELSE 'MART' END
                    FROM generate_series(1, %s) g;
                    """,
                    (n, n, n, n),
                )
                # Строим реалистичный слоистый DAG (4 слоя: RAW -> STAGING -> DDS -> MART)
                cur.execute(
                    """
                    WITH ids AS (
                        SELECT asset_id, row_number() OVER (ORDER BY asset_id) AS rn
                        FROM lineage.assets WHERE schema_name = 'bench'
                    ),
                    layer_sz AS (
                        SELECT GREATEST(1, %s / 4) AS q
                    )
                    INSERT INTO lineage.edges (source_asset_id, target_asset_id, transform_type, confidence)
                    SELECT s.asset_id, t.asset_id, 'TRANSFORM', 'EXPLICIT'
                    FROM ids s
                    CROSS JOIN layer_sz l
                    JOIN ids t ON t.rn IN (s.rn + l.q, s.rn + l.q + 1)
                    WHERE s.rn <= l.q * 3 AND t.rn <= %s
                    ON CONFLICT DO NOTHING;
                    """,
                    (n, n),
                )
                # Добавляем сводную корневую витрину и единый источник для измерения сквозного обхода
                cur.execute(
                    """
                    WITH ids AS (
                        SELECT asset_id, row_number() OVER (ORDER BY asset_id) AS rn
                        FROM lineage.assets WHERE schema_name = 'bench'
                    )
                    INSERT INTO lineage.edges (source_asset_id, target_asset_id, transform_type, confidence)
                    SELECT a.asset_id, b.asset_id, 'AGGREGATE', 'EXPLICIT'
                    FROM ids a JOIN ids b ON b.rn = %s
                    WHERE a.rn > (%s * 3) / 4 AND a.rn < %s
                    ON CONFLICT DO NOTHING;
                    """,
                    (n, n, n),
                )
                cur.execute("ANALYZE lineage.assets; ANALYZE lineage.edges;")

                t0 = time.perf_counter()
                cur.execute("SELECT count(DISTINCT asset_id) FROM lineage.trace_downstream('bench.node_1', 10);")
                down_cnt = cur.fetchone()[0]
                down_ms = (time.perf_counter() - t0) * 1000.0

                t0 = time.perf_counter()
                cur.execute(f"SELECT count(DISTINCT asset_id) FROM lineage.trace_upstream('bench.node_{n}', 10);")
                up_cnt = cur.fetchone()[0]
                up_ms = (time.perf_counter() - t0) * 1000.0

                cur.execute("ROLLBACK TO SAVEPOINT sp_graph;")
                results.append({
                    "nodes": n,
                    "downstream_ms": round(down_ms, 2),
                    "downstream_visited": down_cnt,
                    "upstream_ms": round(up_ms, 2),
                    "upstream_visited": up_cnt,
                })
            conn.rollback()
    return results


def bench_partition_pruning(cfg: DBConfig) -> dict:
    with get_connection(cfg) as conn:
        with conn.cursor() as cur:
            # Прогрев кэша буферов PostgreSQL перед замером EXPLAIN ANALYZE
            cur.execute("SELECT count(*) FROM lineage.row_events;")
            cur.execute(
                """
                EXPLAIN (ANALYZE, FORMAT JSON)
                SELECT event_id, operation, changed_fields
                FROM lineage.row_events
                WHERE asset_id = (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.raw_payments')
                  AND record_pk = '10'
                  AND changed_at >= TIMESTAMPTZ '2026-12-01 00:00:00+00'
                  AND changed_at <  TIMESTAMPTZ '2027-01-01 00:00:00+00';
                """
            )
            plan_pruned = cur.fetchone()[0][0]

            cur.execute(
                """
                EXPLAIN (ANALYZE, FORMAT JSON)
                SELECT event_id, operation, changed_fields
                FROM lineage.row_events
                WHERE asset_id = (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.raw_payments')
                  AND record_pk = '10';
                """
            )
            plan_all = cur.fetchone()[0][0]

            def count_scans(node):
                cnt = 1 if "Relation Name" in node else 0
                for child in node.get("Plans", []):
                    cnt += count_scans(child)
                return cnt

            return {
                "pruned_exec_ms": round(plan_pruned["Execution Time"], 3),
                "pruned_plan_ms": round(plan_pruned["Planning Time"], 3),
                "pruned_partitions_scanned": count_scans(plan_pruned["Plan"]),
                "full_exec_ms": round(plan_all["Execution Time"], 3),
                "full_plan_ms": round(plan_all["Planning Time"], 3),
                "full_partitions_scanned": count_scans(plan_all["Plan"]),
            }


def render_charts(report: dict, out_dir: Path) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    plt.rcParams["font.family"] = "DejaVu Sans"

    # Chart 1: Trigger overhead
    trig = report["trigger_overhead"]
    labels = [f"{r['rows']} строк" for r in trig]
    x = range(len(labels))
    w = 0.2
    fig, ax = plt.subplots(figsize=(8.2, 4.4), dpi=160)
    ax.bar([i - 1.5 * w for i in x], [r["insert_plain_ms"] for r in trig], w, label="INSERT без триггера", color="#64748b")
    ax.bar([i - 0.5 * w for i in x], [r["insert_tracked_ms"] for r in trig], w, label="INSERT с pglineage", color="#2563eb")
    ax.bar([i + 0.5 * w for i in x], [r["update_plain_ms"] for r in trig], w, label="UPDATE (50%) без триггера", color="#94a3b8")
    ax.bar([i + 1.5 * w for i in x], [r["update_tracked_ms"] for r in trig], w, label="UPDATE (50%) с pglineage", color="#f59e0b")
    ax.set_xticks(list(x))
    ax.set_xticklabels(labels)
    ax.set_ylabel("Время выполнения, мс")
    ax.set_title("Накладные расходы триггера захвата row_events (PostgreSQL 18.6)")
    ax.grid(axis="y", linestyle="--", alpha=0.4)
    ax.legend(frameon=True, fontsize=9)
    fig.tight_layout()
    fig.savefig(out_dir / "bench_trigger_overhead.png")
    plt.close(fig)

    # Chart 2: Graph scaling
    gr = report["graph_scaling"]
    fig, ax = plt.subplots(figsize=(8.2, 4.2), dpi=160)
    ax.plot([r["nodes"] for r in gr], [r["downstream_ms"] for r in gr], marker="o", linewidth=2.2, label="trace_downstream (WITH RECURSIVE + CYCLE)", color="#2563eb")
    ax.plot([r["nodes"] for r in gr], [r["upstream_ms"] for r in gr], marker="s", linewidth=2.2, label="trace_upstream (WITH RECURSIVE + CYCLE)", color="#10b981")
    ax.set_xlabel("Количество активов (узлов) в графе lineage")
    ax.set_ylabel("Время обхода, мс")
    ax.set_title("Масштабируемость рекурсивного обхода графа в PostgreSQL 18.6")
    ax.grid(True, linestyle="--", alpha=0.4)
    ax.legend(frameon=True, fontsize=9)
    fig.tight_layout()
    fig.savefig(out_dir / "bench_graph_scaling.png")
    plt.close(fig)


def main():
    cfg = DBConfig(
        host=os.getenv("PGHOST", "127.0.0.1"),
        port=int(os.getenv("PGPORT", "5439")),
        dbname=os.getenv("PGDATABASE", "pglineage_db"),
        user=os.getenv("PGUSER", "postgres"),
        password=os.getenv("PGPASSWORD", ""),
    )
    report = {
        "trigger_overhead": bench_trigger_overhead(cfg),
        "graph_scaling": bench_graph_scaling(cfg),
        "partition_pruning": bench_partition_pruning(cfg),
    }
    out_dir = Path(os.getenv("BENCH_OUT_DIR", "benchmark_out"))
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "benchmark_results.json").write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    render_charts(report, out_dir)
    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
