-- pglineage: захват метаданных, триггеры, управление запусками и извлечение связей из системного каталога

-- 1. Поэлементный diff двух JSONB-строк (учитывает NULL, добавленные и удалённые поля)
CREATE OR REPLACE FUNCTION lineage.jsonb_diff(old_row JSONB, new_row JSONB)
RETURNS JSONB
LANGUAGE sql
IMMUTABLE
AS $$
    SELECT COALESCE(
        jsonb_object_agg(
            key,
            jsonb_build_object('old', o.value, 'new', n.value)
        ),
        '{}'::jsonb
    )
    FROM jsonb_each(COALESCE(old_row, '{}'::jsonb)) AS o(key, value)
    FULL OUTER JOIN jsonb_each(COALESCE(new_row, '{}'::jsonb)) AS n(key, value)
      USING (key)
    WHERE o.value IS DISTINCT FROM n.value;
$$;

-- 2. Идемпотентная регистрация актива данных
CREATE OR REPLACE FUNCTION lineage.register_asset(
    p_asset_code  TEXT,
    p_schema      TEXT,
    p_object      TEXT,
    p_type        TEXT,
    p_layer       TEXT,
    p_description TEXT DEFAULT NULL,
    p_tags        JSONB DEFAULT '{}'::jsonb
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    v_oid       OID;
    v_asset_id  INT;
BEGIN
    SELECT c.oid
      INTO v_oid
      FROM pg_class c
      JOIN pg_namespace n ON n.oid = c.relnamespace
     WHERE n.nspname = p_schema
       AND c.relname = p_object;

    INSERT INTO lineage.assets (
        asset_code, schema_name, object_name, asset_type, layer, pg_oid, description, tags, is_active, updated_at
    )
    VALUES (
        p_asset_code, p_schema, p_object, p_type, p_layer, v_oid, p_description, COALESCE(p_tags, '{}'::jsonb), TRUE, clock_timestamp()
    )
    ON CONFLICT (asset_code) DO UPDATE
       SET schema_name = EXCLUDED.schema_name,
           object_name = EXCLUDED.object_name,
           asset_type  = EXCLUDED.asset_type,
           layer       = EXCLUDED.layer,
           pg_oid      = COALESCE(EXCLUDED.pg_oid, lineage.assets.pg_oid),
           description = COALESCE(EXCLUDED.description, lineage.assets.description),
           tags        = lineage.assets.tags || EXCLUDED.tags,
           is_active   = TRUE,
           updated_at  = clock_timestamp()
    RETURNING asset_id INTO v_asset_id;

    RETURN v_asset_id;
END;
$$;

-- 3. Синхронизация списка колонок таблицы/представления из pg_attribute
-- Использует ordinal_position (attnum), чтобы переименование колонки сохраняло column_id, is_pii и column_edges
CREATE OR REPLACE FUNCTION lineage.sync_table_columns(
    p_table     REGCLASS,
    p_asset_id  INT DEFAULT NULL
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    v_asset_id  INT := p_asset_id;
    v_count     INT := 0;
BEGIN
    IF v_asset_id IS NULL THEN
        SELECT asset_id
          INTO v_asset_id
          FROM lineage.assets
         WHERE pg_oid = p_table::oid
           AND is_active;
    END IF;

    IF v_asset_id IS NULL THEN
        RAISE EXCEPTION 'Asset for relation % is not registered in lineage.assets', p_table::text;
    END IF;

    -- Сначала удаляем отсутствующие атрибуты по attnum, чтобы повторное добавление имени получило новый column_id
    DELETE FROM lineage.asset_columns ac
     WHERE ac.asset_id = v_asset_id
       AND NOT EXISTS (
           SELECT 1
             FROM pg_catalog.pg_attribute a
            WHERE a.attrelid = p_table::oid
              AND a.attnum = ac.ordinal_position
              AND a.attnum > 0
              AND NOT a.attisdropped
       );

    SET CONSTRAINTS lineage.uq_asset_columns_name DEFERRED;

    INSERT INTO lineage.asset_columns (asset_id, column_name, data_type, ordinal_position, is_nullable)
    SELECT
        v_asset_id,
        a.attname,
        format_type(a.atttypid, a.atttypmod),
        a.attnum,
        NOT a.attnotnull
    FROM pg_catalog.pg_attribute a
    WHERE a.attrelid = p_table::oid
      AND a.attnum > 0
      AND NOT a.attisdropped
    ON CONFLICT (asset_id, ordinal_position) DO UPDATE
       SET column_name = EXCLUDED.column_name,
           data_type   = EXCLUDED.data_type,
           is_nullable = EXCLUDED.is_nullable;

    SELECT count(*) INTO v_count
      FROM lineage.asset_columns
     WHERE asset_id = v_asset_id;

    RETURN v_count;
END;
$$;

-- 4. Регистрация ребра на уровне активов
CREATE OR REPLACE FUNCTION lineage.register_edge(
    p_source_code     TEXT,
    p_target_code     TEXT,
    p_transform_type  TEXT,
    p_pipeline_code   TEXT DEFAULT NULL,
    p_sql_expr        TEXT DEFAULT NULL,
    p_confidence      TEXT DEFAULT 'EXPLICIT'
)
RETURNS BIGINT
LANGUAGE plpgsql
AS $$
DECLARE
    v_src_id   INT;
    v_tgt_id   INT;
    v_pipe_id  INT;
    v_edge_id  BIGINT;
BEGIN
    SELECT asset_id INTO v_src_id FROM lineage.assets WHERE asset_code = p_source_code;
    SELECT asset_id INTO v_tgt_id FROM lineage.assets WHERE asset_code = p_target_code;

    IF v_src_id IS NULL THEN
        RAISE EXCEPTION 'Source asset not found: %', p_source_code;
    END IF;
    IF v_tgt_id IS NULL THEN
        RAISE EXCEPTION 'Target asset not found: %', p_target_code;
    END IF;

    IF p_pipeline_code IS NOT NULL THEN
        SELECT pipeline_id INTO v_pipe_id FROM lineage.pipelines WHERE pipeline_code = p_pipeline_code;
    END IF;

    INSERT INTO lineage.edges (
        source_asset_id, target_asset_id, pipeline_id, transform_type, sql_expression, confidence, is_active, updated_at
    )
    VALUES (
        v_src_id, v_tgt_id, v_pipe_id, p_transform_type, p_sql_expr, p_confidence, TRUE, clock_timestamp()
    )
    ON CONFLICT (source_asset_id, target_asset_id, transform_type) DO UPDATE
       SET pipeline_id    = COALESCE(EXCLUDED.pipeline_id, lineage.edges.pipeline_id),
           sql_expression = COALESCE(EXCLUDED.sql_expression, lineage.edges.sql_expression),
           confidence     = EXCLUDED.confidence,
           is_active      = TRUE,
           updated_at     = clock_timestamp()
    RETURNING edge_id INTO v_edge_id;

    RETURN v_edge_id;
END;
$$;

-- 5. Регистрация ребра на уровне колонок
CREATE OR REPLACE FUNCTION lineage.register_column_edge(
    p_source_code     TEXT,
    p_source_col      TEXT,
    p_target_code     TEXT,
    p_target_col      TEXT,
    p_transform_rule  TEXT DEFAULT 'DIRECT',
    p_expr            TEXT DEFAULT NULL,
    p_edge_id         BIGINT DEFAULT NULL
)
RETURNS BIGINT
LANGUAGE plpgsql
AS $$
DECLARE
    v_src_asset_id  INT;
    v_tgt_asset_id  INT;
    v_src_col_id    INT;
    v_tgt_col_id    INT;
    v_edge_id       BIGINT := p_edge_id;
    v_col_edge_id   BIGINT;
BEGIN
    SELECT asset_id INTO v_src_asset_id FROM lineage.assets WHERE asset_code = p_source_code;
    SELECT asset_id INTO v_tgt_asset_id FROM lineage.assets WHERE asset_code = p_target_code;

    IF v_src_asset_id IS NULL OR v_tgt_asset_id IS NULL THEN
        RAISE EXCEPTION 'Assets not found for column edge: % -> %', p_source_code, p_target_code;
    END IF;

    SELECT column_id INTO v_src_col_id
      FROM lineage.asset_columns
     WHERE asset_id = v_src_asset_id AND column_name = p_source_col;

    SELECT column_id INTO v_tgt_col_id
      FROM lineage.asset_columns
     WHERE asset_id = v_tgt_asset_id AND column_name = p_target_col;

    IF v_src_col_id IS NULL THEN
        RAISE EXCEPTION 'Source column %.% not found', p_source_code, p_source_col;
    END IF;
    IF v_tgt_col_id IS NULL THEN
        RAISE EXCEPTION 'Target column %.% not found', p_target_code, p_target_col;
    END IF;

    IF v_edge_id IS NULL THEN
        SELECT edge_id
          INTO v_edge_id
          FROM lineage.edges
         WHERE source_asset_id = v_src_asset_id
           AND target_asset_id = v_tgt_asset_id
           AND is_active
         ORDER BY edge_id
         LIMIT 1;
    END IF;

    IF v_edge_id IS NULL THEN
        v_edge_id := lineage.register_edge(p_source_code, p_target_code, 'TRANSFORM', NULL, p_expr, 'EXPLICIT');
    ELSE
        PERFORM 1
          FROM lineage.edges e
         WHERE e.edge_id = v_edge_id
           AND e.source_asset_id = v_src_asset_id
           AND e.target_asset_id = v_tgt_asset_id
           AND e.is_active;
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Edge % does not belong to active pair % -> %', v_edge_id, p_source_code, p_target_code;
        END IF;
    END IF;

    INSERT INTO lineage.column_edges (edge_id, source_column_id, target_column_id, transform_rule, expression_sql)
    VALUES (v_edge_id, v_src_col_id, v_tgt_col_id, p_transform_rule, p_expr)
    ON CONFLICT (edge_id, source_column_id, target_column_id) DO UPDATE
       SET transform_rule = EXCLUDED.transform_rule,
           expression_sql = COALESCE(EXCLUDED.expression_sql, lineage.column_edges.expression_sql)
    RETURNING col_edge_id INTO v_col_edge_id;

    RETURN v_col_edge_id;
END;
$$;

-- 6. Управление контекстом запуска пайплайна через пользовательские GUC-переменные PostgreSQL
CREATE OR REPLACE FUNCTION lineage.start_run(
    p_pipeline_code  TEXT,
    p_triggered_by   TEXT DEFAULT current_user,
    p_params         JSONB DEFAULT '{}'::jsonb
)
RETURNS BIGINT
LANGUAGE plpgsql
AS $$
DECLARE
    v_pipe_id  INT;
    v_run_id   BIGINT;
BEGIN
    INSERT INTO lineage.pipelines (pipeline_code, pipeline_name, pipeline_type)
    VALUES (p_pipeline_code, p_pipeline_code, 'MANUAL')
    ON CONFLICT (pipeline_code) DO UPDATE
       SET pipeline_code = EXCLUDED.pipeline_code
    RETURNING pipeline_id INTO v_pipe_id;

    INSERT INTO lineage.pipeline_runs (pipeline_id, status, triggered_by, params)
    VALUES (v_pipe_id, 'RUNNING', COALESCE(p_triggered_by, current_user), COALESCE(p_params, '{}'::jsonb))
    RETURNING run_id INTO v_run_id;

    PERFORM set_config('lineage.current_run_id', v_run_id::text, false);
    PERFORM set_config('lineage.current_source_refs', '', false);
    RETURN v_run_id;
END;
$$;

CREATE OR REPLACE FUNCTION lineage.finish_run(
    p_run_id        BIGINT,
    p_status        TEXT DEFAULT 'SUCCESS',
    p_rows_read     BIGINT DEFAULT 0,
    p_rows_written  BIGINT DEFAULT 0,
    p_error         TEXT DEFAULT NULL
)
RETURNS VOID
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_status NOT IN ('SUCCESS', 'FAILED', 'CANCELLED') THEN
        RAISE EXCEPTION 'Terminal run status expected, got: %', p_status;
    END IF;

    UPDATE lineage.pipeline_runs
       SET status        = p_status,
           finished_at   = clock_timestamp(),
           rows_read     = COALESCE(p_rows_read, 0),
           rows_written  = COALESCE(p_rows_written, 0),
           error_message = p_error
     WHERE run_id = p_run_id
       AND status = 'RUNNING';

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Running pipeline_run % not found or already finished', p_run_id;
    END IF;

    IF NULLIF(current_setting('lineage.current_run_id', true), '') = p_run_id::text THEN
        PERFORM set_config('lineage.current_run_id', '', false);
        PERFORM set_config('lineage.current_source_refs', '', false);
    END IF;
END;
$$;

-- 7. Универсальная триггерная функция фиксации построчных изменений (INSERT/UPDATE/DELETE)
CREATE OR REPLACE FUNCTION lineage.capture_row_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_pk_col       TEXT := TG_ARGV[0];
    v_asset_code   TEXT := TG_ARGV[1];
    v_asset_id     INT;
    v_old          JSONB;
    v_new          JSONB;
    v_diff         JSONB;
    v_pk_val       TEXT;
    v_old_pk_val   TEXT;
    v_op           CHAR(1);
    v_run_raw      TEXT;
    v_run_id       BIGINT;
    v_src_raw      TEXT;
    v_source_refs  JSONB;
BEGIN
    IF current_setting('lineage.capture_disabled', true) = 'on' THEN
        RETURN COALESCE(NEW, OLD);
    END IF;

    SELECT asset_id INTO v_asset_id
      FROM lineage.assets
     WHERE asset_code = v_asset_code
       AND is_active;

    IF v_asset_id IS NULL THEN
        RETURN COALESCE(NEW, OLD);
    END IF;

    v_run_raw := NULLIF(current_setting('lineage.current_run_id', true), '');
    IF v_run_raw IS NOT NULL AND pg_input_is_valid(v_run_raw, 'bigint') THEN
        v_run_id := v_run_raw::bigint;
    END IF;

    v_src_raw := NULLIF(current_setting('lineage.current_source_refs', true), '');
    IF v_src_raw IS NOT NULL AND pg_input_is_valid(v_src_raw, 'jsonb') THEN
        v_source_refs := v_src_raw::jsonb;
    END IF;

    IF TG_OP = 'INSERT' THEN
        v_op     := 'I';
        v_new    := to_jsonb(NEW);
        v_pk_val := v_new ->> v_pk_col;
        v_diff   := v_new;
    ELSIF TG_OP = 'UPDATE' THEN
        v_op     := 'U';
        v_old    := to_jsonb(OLD);
        v_new    := to_jsonb(NEW);
        v_pk_val := v_new ->> v_pk_col;
        IF (v_old ->> v_pk_col) IS DISTINCT FROM v_pk_val THEN
            v_old_pk_val := v_old ->> v_pk_col;
        END IF;
        v_diff   := lineage.jsonb_diff(v_old, v_new);
        -- Не засоряем журнал при фиктивном UPDATE без реального изменения полей
        IF v_diff = '{}'::jsonb THEN
            RETURN NEW;
        END IF;
    ELSIF TG_OP = 'DELETE' THEN
        v_op     := 'D';
        v_old    := to_jsonb(OLD);
        v_pk_val := v_old ->> v_pk_col;
        v_diff   := v_old;
    END IF;

    IF v_pk_val IS NULL THEN
        RAISE EXCEPTION 'Primary key column "%" evaluated to NULL for %', v_pk_col, v_asset_code;
    END IF;

    INSERT INTO lineage.row_events (
        changed_at, asset_id, record_pk, old_record_pk, operation, run_id,
        old_data, new_data, changed_fields, source_refs
    )
    VALUES (
        clock_timestamp(),
        v_asset_id,
        v_pk_val,
        v_old_pk_val,
        v_op,
        v_run_id,
        v_old,
        v_new,
        v_diff,
        v_source_refs
    );

    RETURN COALESCE(NEW, OLD);
END;
$$;

-- 8. Statement-триггер на TRUNCATE
CREATE OR REPLACE FUNCTION lineage.capture_truncate()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_asset_code  TEXT := TG_ARGV[0];
    v_asset_id    INT;
    v_run_raw     TEXT;
    v_run_id      BIGINT;
BEGIN
    IF current_setting('lineage.capture_disabled', true) = 'on' THEN
        RETURN NULL;
    END IF;

    SELECT asset_id INTO v_asset_id
      FROM lineage.assets
     WHERE asset_code = v_asset_code;

    IF v_asset_id IS NULL THEN
        RETURN NULL;
    END IF;

    v_run_raw := NULLIF(current_setting('lineage.current_run_id', true), '');
    IF v_run_raw IS NOT NULL THEN
        v_run_id := v_run_raw::bigint;
    END IF;

    INSERT INTO lineage.row_events (
        changed_at, asset_id, record_pk, operation, run_id, changed_fields
    )
    VALUES (
        clock_timestamp(), v_asset_id, '*', 'T', v_run_id,
        jsonb_build_object('event', 'TRUNCATE', 'table', v_asset_code)
    );

    RETURN NULL;
END;
$$;

-- 9. Подключение / отключение отслеживания таблицы одной командой
CREATE OR REPLACE FUNCTION lineage.enable_tracking(
    p_table        REGCLASS,
    p_pk_column    TEXT,
    p_layer        TEXT DEFAULT 'RAW',
    p_description  TEXT DEFAULT NULL
)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    v_schema      TEXT;
    v_relname     TEXT;
    v_relkind     CHAR(1);
    v_asset_type  TEXT;
    v_asset_code  TEXT;
    v_asset_id    INT;
    v_pk_exists   BOOLEAN;
BEGIN
    SELECT n.nspname, c.relname, c.relkind
      INTO v_schema, v_relname, v_relkind
      FROM pg_class c
      JOIN pg_namespace n ON n.oid = c.relnamespace
     WHERE c.oid = p_table::oid;

    IF v_relname IS NULL THEN
        RAISE EXCEPTION 'Relation % not found', p_table::text;
    END IF;

    SELECT EXISTS (
        SELECT 1 FROM pg_attribute
         WHERE attrelid = p_table::oid
           AND attname = p_pk_column
           AND attnum > 0
           AND NOT attisdropped
    ) INTO v_pk_exists;

    IF NOT v_pk_exists THEN
        RAISE EXCEPTION 'Primary key column "%" does not exist in relation %.%', p_pk_column, v_schema, v_relname;
    END IF;

    v_asset_type := CASE
        WHEN p_layer = 'MART' THEN 'MART'
        WHEN v_relkind = 'v'  THEN 'VIEW'
        WHEN v_relkind = 'm'  THEN 'MATVIEW'
        ELSE 'TABLE'
    END;

    v_asset_code := v_schema || '.' || v_relname;
    v_asset_id := lineage.register_asset(
        v_asset_code, v_schema, v_relname, v_asset_type, p_layer, p_description
    );
    PERFORM lineage.sync_table_columns(p_table, v_asset_id);

    EXECUTE format('DROP TRIGGER IF EXISTS trg_lineage_row ON %s', p_table);
    EXECUTE format('DROP TRIGGER IF EXISTS trg_lineage_truncate ON %s', p_table);

    EXECUTE format(
        'CREATE TRIGGER trg_lineage_row AFTER INSERT OR UPDATE OR DELETE ON %s '
        'FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change(%L, %L)',
        p_table, p_pk_column, v_asset_code
    );

    EXECUTE format(
        'CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON %s '
        'FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate(%L)',
        p_table, v_asset_code
    );

    RETURN v_asset_id;
END;
$$;

CREATE OR REPLACE FUNCTION lineage.disable_tracking(p_table REGCLASS)
RETURNS VOID
LANGUAGE plpgsql
AS $$
BEGIN
    EXECUTE format('DROP TRIGGER IF EXISTS trg_lineage_row ON %s', p_table);
    EXECUTE format('DROP TRIGGER IF EXISTS trg_lineage_truncate ON %s', p_table);
END;
$$;

-- 10. Фиксация построчного происхождения (source_row -> target_row)
CREATE OR REPLACE FUNCTION lineage.record_derivation(
    p_source_code  TEXT,
    p_source_pk    TEXT,
    p_target_code  TEXT,
    p_target_pk    TEXT,
    p_rule         TEXT DEFAULT NULL,
    p_run_id       BIGINT DEFAULT NULL
)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    v_src_id  INT;
    v_tgt_id  INT;
    v_run_id  BIGINT := p_run_id;
BEGIN
    SELECT asset_id INTO v_src_id FROM lineage.assets WHERE asset_code = p_source_code;
    SELECT asset_id INTO v_tgt_id FROM lineage.assets WHERE asset_code = p_target_code;

    IF v_src_id IS NULL OR v_tgt_id IS NULL THEN
        RAISE EXCEPTION 'Cannot record derivation: asset % or % not registered', p_source_code, p_target_code;
    END IF;

    IF v_run_id IS NULL THEN
        v_run_id := NULLIF(current_setting('lineage.current_run_id', true), '')::bigint;
    END IF;

    INSERT INTO lineage.row_derivations (
        source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule
    )
    VALUES (
        v_src_id, p_source_pk, v_tgt_id, p_target_pk, v_run_id, p_rule
    )
    ON CONFLICT DO NOTHING;
END;
$$;

-- 11. Автоматическое извлечение lineage для VIEW и MATERIALIZED VIEW из системного каталога PostgreSQL
CREATE OR REPLACE FUNCTION lineage.sync_catalog_lineage(p_schema TEXT DEFAULT 'demo_dwh')
RETURNS TABLE (
    source_asset   TEXT,
    target_asset   TEXT,
    relation_type  TEXT,
    column_links   INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    rec           RECORD;
    col_rec       RECORD;
    v_src_code    TEXT;
    v_tgt_code    TEXT;
    v_src_type    TEXT;
    v_tgt_type    TEXT;
    v_src_layer   TEXT;
    v_tgt_layer   TEXT;
    v_edge_id     BIGINT;
    v_col_cnt     INT;
    v_view_sql    TEXT;
    v_seen_edges  BIGINT[] := ARRAY[]::bigint[];
BEGIN
    FOR rec IN
        SELECT DISTINCT
            sn.nspname  AS src_schema,
            sc.relname  AS src_name,
            sc.oid      AS src_oid,
            sc.relkind  AS src_kind,
            tn.nspname  AS tgt_schema,
            tc.relname  AS tgt_name,
            tc.oid      AS tgt_oid,
            tc.relkind  AS tgt_kind
        FROM pg_catalog.pg_class tc
        JOIN pg_catalog.pg_namespace tn ON tn.oid = tc.relnamespace
        JOIN pg_catalog.pg_rewrite rw   ON rw.ev_class = tc.oid AND rw.rulename = '_RETURN'
        JOIN pg_catalog.pg_depend d     ON d.classid = 'pg_catalog.pg_rewrite'::regclass
                                       AND d.objid = rw.oid
                                       AND d.objsubid = 0
                                       AND d.refclassid = 'pg_catalog.pg_class'::regclass
                                       AND d.deptype = 'n'
        JOIN pg_catalog.pg_class sc     ON sc.oid = d.refobjid
        JOIN pg_catalog.pg_namespace sn ON sn.oid = sc.relnamespace
        WHERE tn.nspname = p_schema
          AND tc.relkind IN ('v', 'm')
          AND sc.relkind IN ('r', 'p', 'f', 'v', 'm')
          AND sc.oid <> tc.oid
          AND sn.nspname NOT IN ('pg_catalog', 'information_schema')
        ORDER BY tn.nspname, tc.relname, sn.nspname, sc.relname
    LOOP
        v_src_code := rec.src_schema || '.' || rec.src_name;
        v_tgt_code := rec.tgt_schema || '.' || rec.tgt_name;

        v_src_type := CASE rec.src_kind WHEN 'v' THEN 'VIEW' WHEN 'm' THEN 'MATVIEW' ELSE 'TABLE' END;
        v_tgt_type := CASE rec.tgt_kind WHEN 'm' THEN 'MATVIEW' ELSE 'VIEW' END;

        v_src_layer := COALESCE(
            (SELECT layer FROM lineage.assets WHERE asset_code = v_src_code),
            CASE
                WHEN starts_with(rec.src_name, 'raw_') THEN 'RAW'
                WHEN starts_with(rec.src_name, 'stg_') THEN 'STAGING'
                WHEN starts_with(rec.src_name, 'dds_') THEN 'DDS'
                ELSE 'MART'
            END
        );
        v_tgt_layer := COALESCE(
            (SELECT layer FROM lineage.assets WHERE asset_code = v_tgt_code),
            'MART'
        );

        PERFORM lineage.register_asset(v_src_code, rec.src_schema, rec.src_name, v_src_type, v_src_layer);
        PERFORM lineage.sync_table_columns(rec.src_oid::regclass);

        PERFORM lineage.register_asset(
            v_tgt_code, rec.tgt_schema, rec.tgt_name, v_tgt_type, v_tgt_layer,
            format('Автоматически обнаружено из pg_depend (%s)', v_tgt_type)
        );
        PERFORM lineage.sync_table_columns(rec.tgt_oid::regclass);

        v_view_sql := pg_get_viewdef(rec.tgt_oid, true);
        v_edge_id := lineage.register_edge(
            v_src_code,
            v_tgt_code,
            CASE WHEN rec.tgt_kind = 'm' THEN 'MATVIEW' ELSE 'VIEW' END,
            NULL,
            v_view_sql,
            'CATALOG'
        );
        v_seen_edges := array_append(v_seen_edges, v_edge_id);

        v_col_cnt := 0;
        FOR col_rec IN
            SELECT DISTINCT
                sa.attname AS src_col,
                ta.attname AS tgt_col
            FROM pg_catalog.pg_rewrite rw
            JOIN pg_catalog.pg_depend d
              ON d.classid = 'pg_catalog.pg_rewrite'::regclass
             AND d.objid = rw.oid
             AND d.objsubid = 0
             AND d.refclassid = 'pg_catalog.pg_class'::regclass
             AND d.refobjid = rec.src_oid
             AND d.refobjsubid > 0
            JOIN pg_catalog.pg_attribute sa
              ON sa.attrelid = rec.src_oid
             AND sa.attnum = d.refobjsubid
             AND NOT sa.attisdropped
            JOIN pg_catalog.pg_attribute ta
              ON ta.attrelid = rec.tgt_oid
             AND ta.attnum > 0
             AND NOT ta.attisdropped
             AND (
                 ta.attname = sa.attname
                 OR (v_view_sql ~* format('\m%s\M[^\n,]*\mAS\M\s+%s\M', sa.attname, ta.attname))
             )
            WHERE rw.ev_class = rec.tgt_oid
              AND rw.rulename = '_RETURN'
        LOOP
            PERFORM lineage.register_column_edge(
                v_src_code,
                col_rec.src_col,
                v_tgt_code,
                col_rec.tgt_col,
                CASE WHEN col_rec.src_col = col_rec.tgt_col THEN 'DIRECT' ELSE 'EXPRESSION' END,
                format('catalog(%s.%s -> %s.%s)', rec.src_name, col_rec.src_col, rec.tgt_name, col_rec.tgt_col),
                v_edge_id
            );
            v_col_cnt := v_col_cnt + 1;
        END LOOP;

        source_asset  := v_src_code;
        target_asset  := v_tgt_code;
        relation_type := v_tgt_type;
        column_links  := v_col_cnt;
        RETURN NEXT;
    END LOOP;

    -- Деактивируем устаревшие CATALOG-рёбра схемы, которых больше нет в определениях представлений
    UPDATE lineage.edges e
       SET is_active = FALSE, updated_at = clock_timestamp()
      FROM lineage.assets t
     WHERE t.asset_id = e.target_asset_id
       AND t.schema_name = p_schema
       AND e.confidence = 'CATALOG'
       AND e.is_active
       AND NOT (e.edge_id = ANY (v_seen_edges));
END;
$$;
