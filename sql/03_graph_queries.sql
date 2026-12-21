-- pglineage: графовые запросы (WITH RECURSIVE + CYCLE), аудит PII, анализ свежести,
-- построчное происхождение, Time-Travel реконструкция и событийные триггеры DDL

-- 1. Восходящая прослеживаемость (откуда пришли данные в целевой актив)
CREATE OR REPLACE FUNCTION lineage.trace_upstream(
    p_asset_code  TEXT,
    p_max_depth   INT DEFAULT 10
)
RETURNS TABLE (
    depth           INT,
    asset_id        INT,
    asset_code      TEXT,
    asset_type      TEXT,
    layer           TEXT,
    transform_type  TEXT,
    confidence      TEXT,
    path_codes      TEXT[]
)
LANGUAGE sql
STABLE
AS $$
    WITH RECURSIVE walk (
        depth, asset_id, asset_code, asset_type, layer, transform_type, confidence, path_codes
    ) AS (
        SELECT
            0,
            a.asset_id,
            a.asset_code,
            a.asset_type,
            a.layer,
            'ROOT'::text,
            'EXPLICIT'::text,
            ARRAY[a.asset_code]
        FROM lineage.assets a
        WHERE a.asset_code = p_asset_code
          AND a.is_active

        UNION ALL

        SELECT
            w.depth + 1,
            src.asset_id,
            src.asset_code,
            src.asset_type,
            src.layer,
            e.transform_type,
            e.confidence,
            w.path_codes || src.asset_code
        FROM walk w
        JOIN lineage.edges e
          ON e.target_asset_id = w.asset_id
         AND e.is_active
        JOIN lineage.assets src
          ON src.asset_id = e.source_asset_id
         AND src.is_active
        WHERE w.depth < p_max_depth
    ) CYCLE asset_id SET is_cycle USING cycle_path
    SELECT
        depth, asset_id, asset_code, asset_type, layer, transform_type, confidence, path_codes
    FROM walk
    WHERE NOT is_cycle
    ORDER BY depth, asset_code;
$$;

-- 2. Нисходящий Impact Analysis (какие таблицы, витрины и представления затронет изменение)
CREATE OR REPLACE FUNCTION lineage.trace_downstream(
    p_asset_code  TEXT,
    p_max_depth   INT DEFAULT 10
)
RETURNS TABLE (
    depth           INT,
    asset_id        INT,
    asset_code      TEXT,
    asset_type      TEXT,
    layer           TEXT,
    transform_type  TEXT,
    confidence      TEXT,
    path_codes      TEXT[]
)
LANGUAGE sql
STABLE
AS $$
    WITH RECURSIVE walk (
        depth, asset_id, asset_code, asset_type, layer, transform_type, confidence, path_codes
    ) AS (
        SELECT
            0,
            a.asset_id,
            a.asset_code,
            a.asset_type,
            a.layer,
            'ROOT'::text,
            'EXPLICIT'::text,
            ARRAY[a.asset_code]
        FROM lineage.assets a
        WHERE a.asset_code = p_asset_code
          AND a.is_active

        UNION ALL

        SELECT
            w.depth + 1,
            tgt.asset_id,
            tgt.asset_code,
            tgt.asset_type,
            tgt.layer,
            e.transform_type,
            e.confidence,
            w.path_codes || tgt.asset_code
        FROM walk w
        JOIN lineage.edges e
          ON e.source_asset_id = w.asset_id
         AND e.is_active
        JOIN lineage.assets tgt
          ON tgt.asset_id = e.target_asset_id
         AND tgt.is_active
        WHERE w.depth < p_max_depth
    ) CYCLE asset_id SET is_cycle USING cycle_path
    SELECT
        depth, asset_id, asset_code, asset_type, layer, transform_type, confidence, path_codes
    FROM walk
    WHERE NOT is_cycle
    ORDER BY depth, asset_code;
$$;

-- 3. Прослеживаемость на уровне столбцов (UPSTREAM / DOWNSTREAM / BOTH)
CREATE OR REPLACE FUNCTION lineage.trace_column_lineage(
    p_asset_code   TEXT,
    p_column_name  TEXT,
    p_direction    TEXT DEFAULT 'DOWNSTREAM',
    p_max_depth    INT DEFAULT 10
)
RETURNS TABLE (
    direction       TEXT,
    depth           INT,
    asset_code      TEXT,
    column_name     TEXT,
    data_type       TEXT,
    is_pii          BOOLEAN,
    transform_rule  TEXT,
    expression_sql  TEXT,
    path_cols       TEXT[]
)
LANGUAGE sql
STABLE
AS $$
    WITH RECURSIVE
    start_col AS (
        SELECT c.column_id, a.asset_code, c.column_name, c.data_type, c.is_pii
        FROM lineage.asset_columns c
        JOIN lineage.assets a ON a.asset_id = c.asset_id AND a.is_active
        WHERE a.asset_code = p_asset_code
          AND c.column_name = p_column_name
    ),
    down_walk (depth, column_id, asset_code, column_name, data_type, is_pii, transform_rule, expression_sql, path_cols) AS (
        SELECT
            0, s.column_id, s.asset_code, s.column_name, s.data_type, s.is_pii,
            'ROOT'::text, NULL::text, ARRAY[s.asset_code || '.' || s.column_name]
        FROM start_col s
        WHERE upper(p_direction) IN ('DOWNSTREAM', 'BOTH')

        UNION ALL

        SELECT
            dw.depth + 1,
            tc.column_id,
            ta.asset_code,
            tc.column_name,
            tc.data_type,
            tc.is_pii,
            ce.transform_rule,
            ce.expression_sql,
            dw.path_cols || (ta.asset_code || '.' || tc.column_name)
        FROM down_walk dw
        JOIN lineage.column_edges ce ON ce.source_column_id = dw.column_id
        JOIN lineage.edges e         ON e.edge_id = ce.edge_id AND e.is_active
        JOIN lineage.asset_columns tc ON tc.column_id = ce.target_column_id
        JOIN lineage.assets ta        ON ta.asset_id = tc.asset_id AND ta.is_active
        WHERE dw.depth < p_max_depth
    ) CYCLE column_id SET is_cycle USING down_cycle_path,
    up_walk (depth, column_id, asset_code, column_name, data_type, is_pii, transform_rule, expression_sql, path_cols) AS (
        SELECT
            0, s.column_id, s.asset_code, s.column_name, s.data_type, s.is_pii,
            'ROOT'::text, NULL::text, ARRAY[s.asset_code || '.' || s.column_name]
        FROM start_col s
        WHERE upper(p_direction) IN ('UPSTREAM', 'BOTH')

        UNION ALL

        SELECT
            uw.depth + 1,
            sc.column_id,
            sa.asset_code,
            sc.column_name,
            sc.data_type,
            sc.is_pii,
            ce.transform_rule,
            ce.expression_sql,
            uw.path_cols || (sa.asset_code || '.' || sc.column_name)
        FROM up_walk uw
        JOIN lineage.column_edges ce ON ce.target_column_id = uw.column_id
        JOIN lineage.edges e         ON e.edge_id = ce.edge_id AND e.is_active
        JOIN lineage.asset_columns sc ON sc.column_id = ce.source_column_id
        JOIN lineage.assets sa        ON sa.asset_id = sc.asset_id AND sa.is_active
        WHERE uw.depth < p_max_depth
    ) CYCLE column_id SET is_cycle USING up_cycle_path
    SELECT 'DOWNSTREAM'::text AS direction, depth, asset_code, column_name, data_type, is_pii, transform_rule, expression_sql, path_cols
      FROM down_walk WHERE NOT is_cycle
    UNION ALL
    SELECT 'UPSTREAM'::text AS direction, depth, asset_code, column_name, data_type, is_pii, transform_rule, expression_sql, path_cols
      FROM up_walk WHERE NOT is_cycle AND (upper(p_direction) <> 'BOTH' OR depth > 0)
    ORDER BY direction, depth, asset_code, column_name;
$$;

-- 4. Контроль распространения персональных данных (PII Exposure Audit)
CREATE OR REPLACE FUNCTION lineage.trace_pii_exposure()
RETURNS TABLE (
    source_asset     TEXT,
    source_column    TEXT,
    target_asset     TEXT,
    target_column    TEXT,
    depth            INT,
    is_masked        BOOLEAN,
    exposure_status  TEXT,
    path_cols        TEXT[]
)
LANGUAGE sql
STABLE
AS $$
    WITH RECURSIVE pii_walk (
        src_asset, src_col, cur_col_id, cur_asset, cur_col, depth, is_masked, path_cols
    ) AS (
        SELECT
            a.asset_code,
            c.column_name,
            c.column_id,
            a.asset_code,
            c.column_name,
            0,
            FALSE,
            ARRAY[a.asset_code || '.' || c.column_name]
        FROM lineage.asset_columns c
        JOIN lineage.assets a ON a.asset_id = c.asset_id AND a.is_active
        WHERE c.is_pii

        UNION ALL

        SELECT
            pw.src_asset,
            pw.src_col,
            tc.column_id,
            ta.asset_code,
            tc.column_name,
            pw.depth + 1,
            (pw.is_masked OR ce.transform_rule = 'MASK'),
            pw.path_cols || (ta.asset_code || '.' || tc.column_name)
        FROM pii_walk pw
        JOIN lineage.column_edges ce ON ce.source_column_id = pw.cur_col_id
        JOIN lineage.edges e         ON e.edge_id = ce.edge_id AND e.is_active
        JOIN lineage.asset_columns tc ON tc.column_id = ce.target_column_id
        JOIN lineage.assets ta        ON ta.asset_id = tc.asset_id AND ta.is_active
        WHERE pw.depth < 12
    ) CYCLE cur_col_id SET is_cycle USING cycle_path
    SELECT
        src_asset  AS source_asset,
        src_col    AS source_column,
        cur_asset  AS target_asset,
        cur_col    AS target_column,
        depth,
        is_masked,
        CASE WHEN is_masked THEN 'MASKED' ELSE 'EXPOSED' END AS exposure_status,
        path_cols
    FROM pii_walk
    WHERE depth > 0
      AND NOT is_cycle
    ORDER BY exposure_status, src_asset, src_col, depth, cur_asset;
$$;

-- 5. Поиск циклов в графе зависимостей (валидация DAG)
CREATE OR REPLACE FUNCTION lineage.detect_cycles()
RETURNS TABLE (
    cycle_start   TEXT,
    cycle_path    TEXT[],
    cycle_length  INT
)
LANGUAGE sql
STABLE
AS $$
    WITH RECURSIVE search (
        start_id, start_code, cur_id, path_ids, path_codes, is_cycle
    ) AS (
        SELECT
            a.asset_id,
            a.asset_code,
            a.asset_id,
            ARRAY[a.asset_id],
            ARRAY[a.asset_code],
            FALSE
        FROM lineage.assets a
        WHERE a.is_active

        UNION ALL

        SELECT
            s.start_id,
            s.start_code,
            e.target_asset_id,
            s.path_ids || e.target_asset_id,
            s.path_codes || tgt.asset_code,
            (e.target_asset_id = s.start_id)
        FROM search s
        JOIN lineage.edges e ON e.source_asset_id = s.cur_id AND e.is_active
        JOIN lineage.assets tgt ON tgt.asset_id = e.target_asset_id AND tgt.is_active
        WHERE NOT s.is_cycle
          AND (e.target_asset_id = s.start_id OR NOT (e.target_asset_id = ANY (s.path_ids)))
          AND array_length(s.path_ids, 1) <= 20
    )
    SELECT DISTINCT
        start_code AS cycle_start,
        path_codes AS cycle_path,
        array_length(path_codes, 1) - 1 AS cycle_length
    FROM search
    WHERE is_cycle
    ORDER BY cycle_length, cycle_start;
$$;

-- 6. Анализ актуальности (свежести) витрин и слоёв относительно их источников
CREATE OR REPLACE FUNCTION lineage.find_stale_assets()
RETURNS TABLE (
    asset_code            TEXT,
    layer                 TEXT,
    asset_type            TEXT,
    last_target_update    TIMESTAMPTZ,
    latest_source_update  TIMESTAMPTZ,
    stale_sources         TEXT[],
    freshness_status      TEXT
)
LANGUAGE sql
STABLE
AS $$
    WITH last_event AS (
        SELECT asset_id, max(changed_at) AS last_ts
        FROM lineage.row_events
        GROUP BY asset_id
    ),
    last_pipe AS (
        SELECT e.target_asset_id AS asset_id, max(r.finished_at) AS last_run_ts
        FROM lineage.edges e
        JOIN lineage.pipeline_runs r ON r.pipeline_id = e.pipeline_id
        WHERE e.is_active AND r.status = 'SUCCESS'
        GROUP BY e.target_asset_id
    ),
    asset_ts AS (
        SELECT
            a.asset_id,
            a.asset_code,
            a.layer,
            a.asset_type,
            GREATEST(le.last_ts, lp.last_run_ts) AS effective_ts
        FROM lineage.assets a
        LEFT JOIN last_event le ON le.asset_id = a.asset_id
        LEFT JOIN last_pipe lp  ON lp.asset_id = a.asset_id
        WHERE a.is_active
    )
    SELECT
        t.asset_code,
        t.layer,
        t.asset_type,
        t.effective_ts AS last_target_update,
        max(s.effective_ts) AS latest_source_update,
        COALESCE(
            CASE
                WHEN t.asset_type = 'VIEW' THEN ARRAY[]::text[]
                ELSE array_agg(DISTINCT s.asset_code) FILTER (
                    WHERE s.effective_ts IS NOT NULL
                      AND (t.effective_ts IS NULL OR s.effective_ts > t.effective_ts)
                )
            END,
            ARRAY[]::text[]
        ) AS stale_sources,
        CASE
            WHEN t.asset_type = 'VIEW' THEN 'LIVE_VIEW'
            WHEN t.effective_ts IS NULL AND max(s.effective_ts) IS NULL THEN 'NO_DATA'
            WHEN max(s.effective_ts) IS NOT NULL AND (t.effective_ts IS NULL OR max(s.effective_ts) > t.effective_ts) THEN 'STALE'
            ELSE 'FRESH'
        END AS freshness_status
    FROM asset_ts t
    LEFT JOIN lineage.edges e ON e.target_asset_id = t.asset_id AND e.is_active
    LEFT JOIN asset_ts s      ON s.asset_id = e.source_asset_id
    GROUP BY t.asset_id, t.asset_code, t.layer, t.asset_type, t.effective_ts
    ORDER BY
        CASE t.layer WHEN 'RAW' THEN 1 WHEN 'STAGING' THEN 2 WHEN 'DDS' THEN 3 WHEN 'MART' THEN 4 ELSE 5 END,
        t.asset_code;
$$;

-- 7. Хронология изменений конкретной записи (учитывает TRUNCATE, смену PK и фильтрацию по интервалу для partition pruning)
CREATE OR REPLACE FUNCTION lineage.trace_row_history(
    p_asset_code  TEXT,
    p_record_pk   TEXT,
    p_from        TIMESTAMPTZ DEFAULT NULL,
    p_to          TIMESTAMPTZ DEFAULT NULL
)
RETURNS TABLE (
    event_id        BIGINT,
    changed_at      TIMESTAMPTZ,
    operation       CHAR(1),
    txid            BIGINT,
    db_user         NAME,
    run_id          BIGINT,
    pipeline_code   TEXT,
    changed_fields  JSONB,
    old_data        JSONB,
    new_data        JSONB,
    source_refs     JSONB
)
LANGUAGE sql
STABLE
AS $$
    SELECT
        re.event_id,
        re.changed_at,
        re.operation,
        re.txid,
        re.db_user,
        re.run_id,
        p.pipeline_code,
        re.changed_fields,
        re.old_data,
        re.new_data,
        re.source_refs
    FROM lineage.row_events re
    JOIN lineage.assets a             ON a.asset_id = re.asset_id
    LEFT JOIN lineage.pipeline_runs r ON r.run_id = re.run_id
    LEFT JOIN lineage.pipelines p     ON p.pipeline_id = r.pipeline_id
    WHERE a.asset_code = p_asset_code
      AND (
          re.operation = 'T'
          OR (re.operation <> 'T' AND re.record_pk = p_record_pk)
          OR re.old_record_pk = p_record_pk
      )
      AND (p_from IS NULL OR re.changed_at >= p_from)
      AND (p_to IS NULL OR re.changed_at < p_to)
    ORDER BY re.changed_at ASC, re.event_id ASC;
$$;

-- 8. Рекурсивный разбор происхождения строки (Why-/Where-provenance, дедупликация по последнему запуску)
CREATE OR REPLACE FUNCTION lineage.trace_row_provenance(
    p_asset_code  TEXT,
    p_record_pk   TEXT,
    p_max_depth   INT DEFAULT 10
)
RETURNS TABLE (
    depth            INT,
    source_asset     TEXT,
    source_pk        TEXT,
    target_asset     TEXT,
    target_pk        TEXT,
    derivation_rule  TEXT,
    run_id           BIGINT,
    path_rows        TEXT[]
)
LANGUAGE sql
STABLE
AS $$
    WITH RECURSIVE
    latest_derivations AS (
        SELECT DISTINCT ON (source_asset_id, source_pk, target_asset_id, target_pk)
            source_asset_id,
            source_pk,
            target_asset_id,
            target_pk,
            derivation_rule,
            run_id
        FROM lineage.row_derivations
        ORDER BY source_asset_id, source_pk, target_asset_id, target_pk, created_at DESC, derivation_id DESC
    ),
    prov (
        depth, src_asset_id, src_asset, src_pk, tgt_asset, tgt_pk, derivation_rule, run_id, path_rows, visited_keys
    ) AS (
        SELECT
            1,
            sa.asset_id,
            sa.asset_code,
            rd.source_pk,
            ta.asset_code,
            rd.target_pk,
            rd.derivation_rule,
            rd.run_id,
            ARRAY[ta.asset_code || '#' || rd.target_pk, sa.asset_code || '#' || rd.source_pk],
            ARRAY[jsonb_build_array(ta.asset_id, rd.target_pk), jsonb_build_array(sa.asset_id, rd.source_pk)]
        FROM latest_derivations rd
        JOIN lineage.assets ta ON ta.asset_id = rd.target_asset_id
        JOIN lineage.assets sa ON sa.asset_id = rd.source_asset_id
        WHERE p_max_depth >= 1
          AND ta.asset_code = p_asset_code
          AND rd.target_pk = p_record_pk

        UNION ALL

        SELECT
            p.depth + 1,
            sa.asset_id,
            sa.asset_code,
            rd.source_pk,
            p.src_asset,
            p.src_pk,
            rd.derivation_rule,
            rd.run_id,
            p.path_rows || (sa.asset_code || '#' || rd.source_pk),
            p.visited_keys || jsonb_build_array(sa.asset_id, rd.source_pk)
        FROM prov p
        JOIN latest_derivations rd
          ON rd.target_asset_id = p.src_asset_id
         AND rd.target_pk = p.src_pk
        JOIN lineage.assets sa ON sa.asset_id = rd.source_asset_id
        WHERE p.depth < p_max_depth
          AND NOT (jsonb_build_array(sa.asset_id, rd.source_pk) = ANY (p.visited_keys))
    )
    SELECT
        depth, src_asset, src_pk, tgt_asset, tgt_pk, derivation_rule, run_id, path_rows
    FROM prov
    ORDER BY depth, tgt_asset, src_asset, src_pk;
$$;

-- 9. Point-in-Time реконструкция состояния записи на заданный момент времени (Time-Travel)
-- Учитывает DELETE, TRUNCATE и UPDATE с изменением первичного ключа
CREATE OR REPLACE FUNCTION lineage.reconstruct_row_at(
    p_asset_code  TEXT,
    p_record_pk   TEXT,
    p_as_of       TIMESTAMPTZ
)
RETURNS JSONB
LANGUAGE sql
STABLE
AS $$
    WITH last_ev AS (
        SELECT re.operation, re.record_pk, re.new_data
        FROM lineage.row_events re
        JOIN lineage.assets a ON a.asset_id = re.asset_id
        WHERE a.asset_code = p_asset_code
          AND re.changed_at <= p_as_of
          AND (
              re.operation = 'T'
              OR (re.operation <> 'T' AND re.record_pk = p_record_pk)
              OR re.old_record_pk = p_record_pk
          )
        ORDER BY re.changed_at DESC, re.event_id DESC
        LIMIT 1
    )
    SELECT CASE
        WHEN operation IN ('I', 'U') AND record_pk = p_record_pk THEN new_data
        ELSE NULL
    END
    FROM last_ev;
$$;

-- 10. Удобные представления для мониторинга, API и DBeaver/DataGrip
CREATE OR REPLACE VIEW lineage.v_lineage_graph AS
SELECT
    e.edge_id,
    sa.asset_code AS source_asset,
    sa.layer      AS source_layer,
    sa.asset_type AS source_type,
    ta.asset_code AS target_asset,
    ta.layer      AS target_layer,
    ta.asset_type AS target_type,
    e.transform_type,
    e.confidence,
    p.pipeline_code,
    (SELECT count(*) FROM lineage.column_edges ce WHERE ce.edge_id = e.edge_id) AS column_edges_cnt
FROM lineage.edges e
JOIN lineage.assets sa ON sa.asset_id = e.source_asset_id AND sa.is_active
JOIN lineage.assets ta ON ta.asset_id = e.target_asset_id AND ta.is_active
LEFT JOIN lineage.pipelines p ON p.pipeline_id = e.pipeline_id
WHERE e.is_active;

CREATE OR REPLACE VIEW lineage.v_recent_runs AS
SELECT
    r.run_id,
    p.pipeline_code,
    p.pipeline_name,
    p.pipeline_type,
    r.status,
    r.started_at,
    r.finished_at,
    ROUND(EXTRACT(EPOCH FROM (COALESCE(r.finished_at, clock_timestamp()) - r.started_at))::numeric, 3) AS duration_sec,
    r.triggered_by,
    r.rows_read,
    r.rows_written,
    r.error_message
FROM lineage.pipeline_runs r
JOIN lineage.pipelines p ON p.pipeline_id = r.pipeline_id
ORDER BY r.started_at DESC, r.run_id DESC;

CREATE OR REPLACE VIEW lineage.v_asset_health AS
SELECT
    f.asset_code,
    f.layer,
    f.asset_type,
    f.freshness_status,
    f.last_target_update,
    f.latest_source_update,
    f.stale_sources,
    (SELECT count(*) FROM lineage.asset_columns c WHERE c.asset_id = a.asset_id) AS columns_cnt,
    (SELECT count(*) FROM lineage.asset_columns c WHERE c.asset_id = a.asset_id AND c.is_pii) AS pii_columns_cnt,
    (SELECT count(*) FROM lineage.row_events re WHERE re.asset_id = a.asset_id) AS row_events_cnt
FROM lineage.find_stale_assets() f
JOIN lineage.assets a ON a.asset_code = f.asset_code;

-- 11. Событийные триггеры (Event Triggers) для автоматического контроля DDL-изменений схемы
CREATE OR REPLACE FUNCTION lineage.on_ddl_command_end()
RETURNS event_trigger
LANGUAGE plpgsql
AS $$
DECLARE
    cmd           RECORD;
    v_asset_id    INT;
    v_asset_code  TEXT;
    v_impacted    JSONB;
BEGIN
    IF current_setting('lineage.suppress_ddl_trigger', true) = 'on' THEN
        RETURN;
    END IF;

    FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
    LOOP
        IF cmd.schema_name IS NULL
           OR cmd.schema_name IN ('lineage', 'pg_catalog', 'information_schema')
           OR cmd.schema_name LIKE 'pg_temp%'
           OR cmd.schema_name LIKE 'pg_toast%' THEN
            CONTINUE;
        END IF;

        -- Для ALTER TABLE ... RENAME COLUMN PostgreSQL передаёт classid = pg_class и objsubid = attnum > 0
        IF cmd.classid <> 'pg_catalog.pg_class'::regclass THEN
            CONTINUE;
        END IF;

        IF cmd.command_tag NOT IN (
            'CREATE TABLE', 'ALTER TABLE', 'CREATE VIEW', 'CREATE MATERIALIZED VIEW',
            'ALTER VIEW', 'ALTER MATERIALIZED VIEW'
        ) THEN
            CONTINUE;
        END IF;

        v_asset_id := NULL;
        v_asset_code := cmd.object_identity;

        UPDATE lineage.assets a
           SET schema_name = n.nspname,
               object_name = c.relname,
               updated_at  = clock_timestamp()
          FROM pg_catalog.pg_class c
          JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace
         WHERE c.oid = cmd.objid
           AND c.relkind IN ('r', 'p', 'f', 'v', 'm')
           AND a.pg_oid = c.oid
           AND a.is_active
        RETURNING a.asset_id, a.asset_code INTO v_asset_id, v_asset_code;

        IF v_asset_id IS NOT NULL THEN
            PERFORM lineage.sync_table_columns(cmd.objid::regclass, v_asset_id);
        END IF;

        SELECT COALESCE(
            jsonb_agg(
                jsonb_build_object('asset_code', g.asset_code, 'depth', g.min_depth, 'layer', g.layer)
                ORDER BY g.min_depth, g.asset_code
            ),
            '[]'::jsonb
        )
        INTO v_impacted
        FROM (
            SELECT d.asset_code, d.layer, min(d.depth) AS min_depth
            FROM lineage.trace_downstream(v_asset_code, 8) d
            WHERE d.depth > 0
            GROUP BY d.asset_code, d.layer
        ) g;

        INSERT INTO lineage.ddl_events (
            command_tag, object_type, schema_name, object_identity, impacted_assets, current_query
        )
        VALUES (
            cmd.command_tag, cmd.object_type, cmd.schema_name, cmd.object_identity, v_impacted, current_query()
        );
    END LOOP;
END;
$$;

CREATE OR REPLACE FUNCTION lineage.on_sql_drop()
RETURNS event_trigger
LANGUAGE plpgsql
AS $$
DECLARE
    obj           RECORD;
    v_asset_code  TEXT;
    v_impacted    JSONB;
    v_drop_oids   OID[] := ARRAY[]::oid[];
BEGIN
    IF current_setting('lineage.suppress_ddl_trigger', true) = 'on' THEN
        RETURN;
    END IF;

    -- Сначала фиксируем impact всех удаляемых объектов до деактивации, чтобы порядок каскада не искажал граф
    FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
    LOOP
        IF obj.classid <> 'pg_catalog.pg_class'::regclass
           OR obj.objsubid <> 0
           OR obj.schema_name IS NULL
           OR obj.schema_name IN ('lineage', 'pg_catalog', 'information_schema')
           OR obj.schema_name LIKE 'pg_temp%'
           OR obj.object_type NOT IN ('table', 'view', 'materialized view') THEN
            CONTINUE;
        END IF;

        SELECT asset_code INTO v_asset_code
          FROM lineage.assets
         WHERE pg_oid = obj.objid AND is_active
         LIMIT 1;
        v_asset_code := COALESCE(v_asset_code, obj.object_identity);

        SELECT COALESCE(
            jsonb_agg(
                jsonb_build_object('asset_code', g.asset_code, 'depth', g.min_depth, 'layer', g.layer)
                ORDER BY g.min_depth, g.asset_code
            ),
            '[]'::jsonb
        )
        INTO v_impacted
        FROM (
            SELECT d.asset_code, d.layer, min(d.depth) AS min_depth
            FROM lineage.trace_downstream(v_asset_code, 8) d
            WHERE d.depth > 0
            GROUP BY d.asset_code, d.layer
        ) g;

        INSERT INTO lineage.ddl_events (
            command_tag, object_type, schema_name, object_identity, impacted_assets, current_query
        )
        VALUES (
            TG_TAG,
            obj.object_type,
            obj.schema_name,
            v_asset_code,
            v_impacted,
            current_query()
        );

        v_drop_oids := array_append(v_drop_oids, obj.objid);
    END LOOP;

    IF array_length(v_drop_oids, 1) IS NOT NULL THEN
        UPDATE lineage.assets
           SET is_active = FALSE, pg_oid = NULL, updated_at = clock_timestamp()
         WHERE pg_oid = ANY (v_drop_oids);
    END IF;
END;
$$;

CREATE EVENT TRIGGER trg_lineage_ddl_end
    ON ddl_command_end
    EXECUTE FUNCTION lineage.on_ddl_command_end();

CREATE EVENT TRIGGER trg_lineage_sql_drop
    ON sql_drop
    EXECUTE FUNCTION lineage.on_sql_drop();
