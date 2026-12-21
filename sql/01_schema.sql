-- pglineage: схема хранения метаданных происхождения и прослеживаемости данных
-- Целевая СУБД: PostgreSQL 18

DROP EVENT TRIGGER IF EXISTS trg_lineage_ddl_end;
DROP EVENT TRIGGER IF EXISTS trg_lineage_sql_drop;
DROP SCHEMA IF EXISTS lineage CASCADE;
CREATE SCHEMA lineage;

COMMENT ON SCHEMA lineage IS
    'Ядро системы data lineage и data provenance (модель W3C PROV-DM в PostgreSQL)';

-- 1. Реестр активов данных (Entity)
CREATE TABLE lineage.assets (
    asset_id      SERIAL PRIMARY KEY,
    asset_code    TEXT NOT NULL UNIQUE,
    schema_name   TEXT NOT NULL,
    object_name   TEXT NOT NULL,
    asset_type    TEXT NOT NULL CHECK (asset_type IN ('TABLE', 'VIEW', 'MATVIEW', 'EXTERNAL', 'STREAM', 'MART')),
    layer         TEXT NOT NULL CHECK (layer IN ('RAW', 'STAGING', 'DDS', 'MART', 'EXTERNAL')),
    pg_oid        OID,
    owner_name    TEXT NOT NULL DEFAULT current_user,
    description   TEXT,
    tags          JSONB NOT NULL DEFAULT '{}'::jsonb,
    is_active     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp()
);

CREATE INDEX idx_assets_schema_obj ON lineage.assets (schema_name, object_name);
CREATE INDEX idx_assets_layer ON lineage.assets (layer) WHERE is_active;
CREATE UNIQUE INDEX idx_assets_active_pg_oid ON lineage.assets (pg_oid) WHERE is_active AND pg_oid IS NOT NULL;
CREATE INDEX idx_assets_tags_gin ON lineage.assets USING GIN (tags);

-- 2. Реестр колонок активов (для column-level lineage и контроля PII)
CREATE TABLE lineage.asset_columns (
    column_id         SERIAL PRIMARY KEY,
    asset_id          INT NOT NULL REFERENCES lineage.assets (asset_id) ON DELETE CASCADE,
    column_name       TEXT NOT NULL,
    data_type         TEXT NOT NULL,
    ordinal_position  INT NOT NULL,
    is_nullable       BOOLEAN NOT NULL DEFAULT TRUE,
    is_pii            BOOLEAN NOT NULL DEFAULT FALSE,
    description       TEXT,
    CONSTRAINT uq_asset_columns_name UNIQUE (asset_id, column_name) DEFERRABLE INITIALLY IMMEDIATE,
    CONSTRAINT uq_asset_columns_attnum UNIQUE (asset_id, ordinal_position)
);

CREATE INDEX idx_asset_columns_asset ON lineage.asset_columns (asset_id, ordinal_position);
CREATE INDEX idx_asset_columns_pii ON lineage.asset_columns (asset_id) WHERE is_pii;

-- 3. Реестр процессов/пайплайнов (Activity)
CREATE TABLE lineage.pipelines (
    pipeline_id    SERIAL PRIMARY KEY,
    pipeline_code  TEXT NOT NULL UNIQUE,
    pipeline_name  TEXT NOT NULL,
    pipeline_type  TEXT NOT NULL CHECK (pipeline_type IN ('ETL', 'ELT', 'VIEW_REFRESH', 'MIGRATION', 'MANUAL', 'EXPORT')),
    owner_team     TEXT NOT NULL DEFAULT 'data-engineering',
    schedule_cron  TEXT,
    description    TEXT,
    created_at     TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp()
);

-- 4. Журнал запусков пайплайнов (конкретные экземпляры Activity)
CREATE TABLE lineage.pipeline_runs (
    run_id         BIGSERIAL PRIMARY KEY,
    pipeline_id    INT NOT NULL REFERENCES lineage.pipelines (pipeline_id) ON DELETE CASCADE,
    status         TEXT NOT NULL CHECK (status IN ('RUNNING', 'SUCCESS', 'FAILED', 'CANCELLED')),
    started_at     TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    finished_at    TIMESTAMPTZ,
    triggered_by   TEXT NOT NULL DEFAULT current_user,
    txid           BIGINT NOT NULL DEFAULT pg_current_xact_id()::text::bigint,
    session_pid    INT NOT NULL DEFAULT pg_backend_pid(),
    params         JSONB NOT NULL DEFAULT '{}'::jsonb,
    rows_read      BIGINT NOT NULL DEFAULT 0 CHECK (rows_read >= 0),
    rows_written   BIGINT NOT NULL DEFAULT 0 CHECK (rows_written >= 0),
    error_message  TEXT,
    CONSTRAINT chk_run_times CHECK (finished_at IS NULL OR finished_at >= started_at)
);

CREATE INDEX idx_pipeline_runs_pipeline_time ON lineage.pipeline_runs (pipeline_id, started_at DESC);
CREATE INDEX idx_pipeline_runs_status ON lineage.pipeline_runs (status, started_at DESC);

-- 5. Рёбра графа на уровне активов (table-level lineage)
CREATE TABLE lineage.edges (
    edge_id          BIGSERIAL PRIMARY KEY,
    source_asset_id  INT NOT NULL REFERENCES lineage.assets (asset_id) ON DELETE CASCADE,
    target_asset_id  INT NOT NULL REFERENCES lineage.assets (asset_id) ON DELETE CASCADE,
    pipeline_id      INT REFERENCES lineage.pipelines (pipeline_id) ON DELETE SET NULL,
    transform_type   TEXT NOT NULL CHECK (
        transform_type IN ('INGEST', 'TRANSFORM', 'AGGREGATE', 'JOIN', 'FILTER', 'VIEW', 'MATVIEW', 'EXPORT', 'COPY')
    ),
    sql_expression   TEXT,
    confidence       TEXT NOT NULL DEFAULT 'EXPLICIT' CHECK (confidence IN ('EXPLICIT', 'CATALOG', 'PARSED', 'OBSERVED')),
    is_active        BOOLEAN NOT NULL DEFAULT TRUE,
    created_at       TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    updated_at       TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT chk_edge_no_self_loop CHECK (source_asset_id <> target_asset_id),
    CONSTRAINT uq_edges_src_tgt_type UNIQUE (source_asset_id, target_asset_id, transform_type)
);

CREATE INDEX idx_edges_source ON lineage.edges (source_asset_id) WHERE is_active;
CREATE INDEX idx_edges_target ON lineage.edges (target_asset_id) WHERE is_active;

-- 6. Рёбра графа на уровне столбцов (column-level lineage)
CREATE TABLE lineage.column_edges (
    col_edge_id       BIGSERIAL PRIMARY KEY,
    edge_id           BIGINT NOT NULL REFERENCES lineage.edges (edge_id) ON DELETE CASCADE,
    source_column_id  INT NOT NULL REFERENCES lineage.asset_columns (column_id) ON DELETE CASCADE,
    target_column_id  INT NOT NULL REFERENCES lineage.asset_columns (column_id) ON DELETE CASCADE,
    transform_rule    TEXT NOT NULL DEFAULT 'DIRECT' CHECK (
        transform_rule IN ('DIRECT', 'CAST', 'AGGREGATE', 'EXPRESSION', 'MASK', 'COALESCE', 'LOOKUP')
    ),
    expression_sql    TEXT,
    CONSTRAINT chk_col_edge_no_self CHECK (source_column_id <> target_column_id),
    CONSTRAINT uq_column_edges UNIQUE (edge_id, source_column_id, target_column_id)
);

CREATE INDEX idx_col_edges_source ON lineage.column_edges (source_column_id);
CREATE INDEX idx_col_edges_target ON lineage.column_edges (target_column_id);

-- 7. Секционированный журнал событий на уровне строк (row-level provenance)
CREATE TABLE lineage.row_events (
    event_id        BIGSERIAL,
    changed_at      TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    asset_id        INT NOT NULL REFERENCES lineage.assets (asset_id) ON DELETE CASCADE,
    record_pk       TEXT NOT NULL,
    old_record_pk   TEXT,
    operation       CHAR(1) NOT NULL CHECK (operation IN ('I', 'U', 'D', 'T')),
    txid            BIGINT NOT NULL DEFAULT pg_current_xact_id()::text::bigint,
    db_user         NAME NOT NULL DEFAULT current_user,
    app_name        TEXT DEFAULT current_setting('application_name', true),
    run_id          BIGINT REFERENCES lineage.pipeline_runs (run_id) ON DELETE SET NULL,
    old_data        JSONB,
    new_data        JSONB,
    changed_fields  JSONB,
    source_refs     JSONB,
    PRIMARY KEY (event_id, changed_at)
) PARTITION BY RANGE (changed_at);

CREATE INDEX idx_row_events_asset_pk_time
    ON lineage.row_events (asset_id, record_pk, changed_at DESC, event_id DESC)
    WHERE operation <> 'T';
CREATE INDEX idx_row_events_former_pk_time
    ON lineage.row_events (asset_id, old_record_pk, changed_at DESC, event_id DESC)
    WHERE old_record_pk IS NOT NULL;
CREATE INDEX idx_row_events_truncate_time
    ON lineage.row_events (asset_id, changed_at DESC, event_id DESC)
    WHERE operation = 'T';
CREATE INDEX idx_row_events_run_id ON lineage.row_events (run_id) WHERE run_id IS NOT NULL;
CREATE INDEX idx_row_events_txid ON lineage.row_events (txid);
CREATE INDEX idx_row_events_changed_gin ON lineage.row_events USING GIN (changed_fields);
CREATE INDEX idx_row_events_srcrefs_gin ON lineage.row_events USING GIN (source_refs);

-- Функция автоматического создания помесячной секции журнала событий (границы строго в UTC)
CREATE OR REPLACE FUNCTION lineage.ensure_monthly_partition(p_month DATE)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
    v_start  DATE := date_trunc('month', p_month::timestamp)::date;
    v_end    DATE := (v_start + INTERVAL '1 month')::date;
    v_from   TIMESTAMPTZ := v_start::timestamp AT TIME ZONE 'UTC';
    v_to     TIMESTAMPTZ := v_end::timestamp AT TIME ZONE 'UTC';
    v_part   TEXT := format('row_events_%s', to_char(v_start, 'YYYY_MM'));
BEGIN
    IF to_regclass(format('lineage.%I', v_part)) IS NULL THEN
        EXECUTE format(
            'CREATE TABLE lineage.%I PARTITION OF lineage.row_events FOR VALUES FROM (%L) TO (%L)',
            v_part, v_from, v_to
        );
    END IF;
    RETURN 'lineage.' || v_part;
END;
$$;

-- Создаём секции на период с сентября 2026 по март 2027 и секцию по умолчанию
SELECT lineage.ensure_monthly_partition(gs::date)
FROM generate_series('2026-09-01'::date, '2027-03-01'::date, INTERVAL '1 month') AS gs;

CREATE TABLE lineage.row_events_default PARTITION OF lineage.row_events DEFAULT;

-- 8. Таблица построчного происхождения (Why-/Where-provenance между записями разных слоёв)
CREATE TABLE lineage.row_derivations (
    derivation_id    BIGSERIAL PRIMARY KEY,
    source_asset_id  INT NOT NULL REFERENCES lineage.assets (asset_id) ON DELETE CASCADE,
    source_pk        TEXT NOT NULL,
    target_asset_id  INT NOT NULL REFERENCES lineage.assets (asset_id) ON DELETE CASCADE,
    target_pk        TEXT NOT NULL,
    run_id           BIGINT REFERENCES lineage.pipeline_runs (run_id) ON DELETE RESTRICT,
    derivation_rule  TEXT,
    created_at       TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT chk_row_deriv_diff CHECK (source_asset_id <> target_asset_id OR source_pk <> target_pk),
    CONSTRAINT uq_row_derivations_key UNIQUE NULLS NOT DISTINCT (source_asset_id, source_pk, target_asset_id, target_pk, run_id)
);

CREATE INDEX idx_row_deriv_target ON lineage.row_derivations (target_asset_id, target_pk);
CREATE INDEX idx_row_deriv_source ON lineage.row_derivations (source_asset_id, source_pk);
CREATE INDEX idx_row_deriv_run ON lineage.row_derivations (run_id) WHERE run_id IS NOT NULL;

-- 9. Журнал DDL-изменений (наполняется событийным триггером)
CREATE TABLE lineage.ddl_events (
    ddl_event_id     BIGSERIAL PRIMARY KEY,
    event_time       TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp(),
    command_tag      TEXT NOT NULL,
    object_type      TEXT,
    schema_name      TEXT,
    object_identity  TEXT,
    ddl_user         NAME NOT NULL DEFAULT current_user,
    txid             BIGINT NOT NULL DEFAULT pg_current_xact_id()::text::bigint,
    impacted_assets  JSONB NOT NULL DEFAULT '[]'::jsonb,
    current_query    TEXT
);

CREATE INDEX idx_ddl_events_time ON lineage.ddl_events (event_time DESC);
CREATE INDEX idx_ddl_events_schema ON lineage.ddl_events (schema_name, object_identity);
