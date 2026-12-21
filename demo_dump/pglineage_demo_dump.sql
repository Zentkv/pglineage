--
-- PostgreSQL database dump
--

\restrict 2qFkQwofloPjZYKDHaZzf3GTl31bSpdKInfDVcjNcEpC2KzjaonzXIdE07GJ5O9

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS lineage.row_events DROP CONSTRAINT IF EXISTS row_events_run_id_fkey;
ALTER TABLE IF EXISTS lineage.row_events DROP CONSTRAINT IF EXISTS row_events_asset_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.row_derivations DROP CONSTRAINT IF EXISTS row_derivations_target_asset_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.row_derivations DROP CONSTRAINT IF EXISTS row_derivations_source_asset_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.row_derivations DROP CONSTRAINT IF EXISTS row_derivations_run_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.pipeline_runs DROP CONSTRAINT IF EXISTS pipeline_runs_pipeline_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.edges DROP CONSTRAINT IF EXISTS edges_target_asset_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.edges DROP CONSTRAINT IF EXISTS edges_source_asset_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.edges DROP CONSTRAINT IF EXISTS edges_pipeline_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.column_edges DROP CONSTRAINT IF EXISTS column_edges_target_column_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.column_edges DROP CONSTRAINT IF EXISTS column_edges_source_column_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.column_edges DROP CONSTRAINT IF EXISTS column_edges_edge_id_fkey;
ALTER TABLE IF EXISTS ONLY lineage.asset_columns DROP CONSTRAINT IF EXISTS asset_columns_asset_id_fkey;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.stg_payments;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.stg_orders;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.stg_customers;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.raw_products;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.raw_payments;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.raw_orders;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.raw_customers;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.mart_daily_revenue;
DROP TRIGGER IF EXISTS trg_lineage_truncate ON demo_dwh.dds_order_facts;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.stg_payments;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.stg_orders;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.stg_customers;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.raw_products;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.raw_payments;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.raw_orders;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.raw_customers;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.mart_daily_revenue;
DROP TRIGGER IF EXISTS trg_lineage_row ON demo_dwh.dds_order_facts;
DROP INDEX IF EXISTS lineage.idx_row_events_txid;
DROP INDEX IF EXISTS lineage.idx_row_events_truncate_time;
DROP INDEX IF EXISTS lineage.idx_row_events_srcrefs_gin;
DROP INDEX IF EXISTS lineage.idx_row_events_run_id;
DROP INDEX IF EXISTS lineage.idx_row_events_former_pk_time;
DROP INDEX IF EXISTS lineage.idx_row_events_changed_gin;
DROP INDEX IF EXISTS lineage.idx_row_events_asset_pk_time;
DROP INDEX IF EXISTS lineage.idx_row_deriv_target;
DROP INDEX IF EXISTS lineage.idx_row_deriv_source;
DROP INDEX IF EXISTS lineage.idx_row_deriv_run;
DROP INDEX IF EXISTS lineage.idx_pipeline_runs_status;
DROP INDEX IF EXISTS lineage.idx_pipeline_runs_pipeline_time;
DROP INDEX IF EXISTS lineage.idx_edges_target;
DROP INDEX IF EXISTS lineage.idx_edges_source;
DROP INDEX IF EXISTS lineage.idx_ddl_events_time;
DROP INDEX IF EXISTS lineage.idx_ddl_events_schema;
DROP INDEX IF EXISTS lineage.idx_col_edges_target;
DROP INDEX IF EXISTS lineage.idx_col_edges_source;
DROP INDEX IF EXISTS lineage.idx_assets_tags_gin;
DROP INDEX IF EXISTS lineage.idx_assets_schema_obj;
DROP INDEX IF EXISTS lineage.idx_assets_layer;
DROP INDEX IF EXISTS lineage.idx_assets_active_pg_oid;
DROP INDEX IF EXISTS lineage.idx_asset_columns_pii;
DROP INDEX IF EXISTS lineage.idx_asset_columns_asset;
ALTER TABLE IF EXISTS ONLY lineage.row_derivations DROP CONSTRAINT IF EXISTS uq_row_derivations_key;
ALTER TABLE IF EXISTS ONLY lineage.edges DROP CONSTRAINT IF EXISTS uq_edges_src_tgt_type;
ALTER TABLE IF EXISTS ONLY lineage.column_edges DROP CONSTRAINT IF EXISTS uq_column_edges;
ALTER TABLE IF EXISTS ONLY lineage.asset_columns DROP CONSTRAINT IF EXISTS uq_asset_columns_name;
ALTER TABLE IF EXISTS ONLY lineage.asset_columns DROP CONSTRAINT IF EXISTS uq_asset_columns_attnum;
ALTER TABLE IF EXISTS ONLY lineage.row_events_default DROP CONSTRAINT IF EXISTS row_events_default_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_events_2027_03 DROP CONSTRAINT IF EXISTS row_events_2027_03_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_events_2027_02 DROP CONSTRAINT IF EXISTS row_events_2027_02_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_events_2027_01 DROP CONSTRAINT IF EXISTS row_events_2027_01_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_events_2026_12 DROP CONSTRAINT IF EXISTS row_events_2026_12_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_events_2026_11 DROP CONSTRAINT IF EXISTS row_events_2026_11_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_events_2026_10 DROP CONSTRAINT IF EXISTS row_events_2026_10_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_events_2026_09 DROP CONSTRAINT IF EXISTS row_events_2026_09_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_events DROP CONSTRAINT IF EXISTS row_events_pkey;
ALTER TABLE IF EXISTS ONLY lineage.row_derivations DROP CONSTRAINT IF EXISTS row_derivations_pkey;
ALTER TABLE IF EXISTS ONLY lineage.pipelines DROP CONSTRAINT IF EXISTS pipelines_pkey;
ALTER TABLE IF EXISTS ONLY lineage.pipelines DROP CONSTRAINT IF EXISTS pipelines_pipeline_code_key;
ALTER TABLE IF EXISTS ONLY lineage.pipeline_runs DROP CONSTRAINT IF EXISTS pipeline_runs_pkey;
ALTER TABLE IF EXISTS ONLY lineage.edges DROP CONSTRAINT IF EXISTS edges_pkey;
ALTER TABLE IF EXISTS ONLY lineage.ddl_events DROP CONSTRAINT IF EXISTS ddl_events_pkey;
ALTER TABLE IF EXISTS ONLY lineage.column_edges DROP CONSTRAINT IF EXISTS column_edges_pkey;
ALTER TABLE IF EXISTS ONLY lineage.assets DROP CONSTRAINT IF EXISTS assets_pkey;
ALTER TABLE IF EXISTS ONLY lineage.assets DROP CONSTRAINT IF EXISTS assets_asset_code_key;
ALTER TABLE IF EXISTS ONLY lineage.asset_columns DROP CONSTRAINT IF EXISTS asset_columns_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.stg_payments DROP CONSTRAINT IF EXISTS stg_payments_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.stg_orders DROP CONSTRAINT IF EXISTS stg_orders_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.stg_customers DROP CONSTRAINT IF EXISTS stg_customers_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.raw_products DROP CONSTRAINT IF EXISTS raw_products_sku_key;
ALTER TABLE IF EXISTS ONLY demo_dwh.raw_products DROP CONSTRAINT IF EXISTS raw_products_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.raw_payments DROP CONSTRAINT IF EXISTS raw_payments_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.raw_orders DROP CONSTRAINT IF EXISTS raw_orders_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.raw_customers DROP CONSTRAINT IF EXISTS raw_customers_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.mart_daily_revenue DROP CONSTRAINT IF EXISTS mart_daily_revenue_pkey;
ALTER TABLE IF EXISTS ONLY demo_dwh.dds_order_facts DROP CONSTRAINT IF EXISTS dds_order_facts_pkey;
ALTER TABLE IF EXISTS lineage.row_events ALTER COLUMN event_id DROP DEFAULT;
ALTER TABLE IF EXISTS lineage.row_derivations ALTER COLUMN derivation_id DROP DEFAULT;
ALTER TABLE IF EXISTS lineage.pipelines ALTER COLUMN pipeline_id DROP DEFAULT;
ALTER TABLE IF EXISTS lineage.pipeline_runs ALTER COLUMN run_id DROP DEFAULT;
ALTER TABLE IF EXISTS lineage.edges ALTER COLUMN edge_id DROP DEFAULT;
ALTER TABLE IF EXISTS lineage.ddl_events ALTER COLUMN ddl_event_id DROP DEFAULT;
ALTER TABLE IF EXISTS lineage.column_edges ALTER COLUMN col_edge_id DROP DEFAULT;
ALTER TABLE IF EXISTS lineage.assets ALTER COLUMN asset_id DROP DEFAULT;
ALTER TABLE IF EXISTS lineage.asset_columns ALTER COLUMN column_id DROP DEFAULT;
DROP VIEW IF EXISTS lineage.v_recent_runs;
DROP VIEW IF EXISTS lineage.v_lineage_graph;
DROP VIEW IF EXISTS lineage.v_asset_health;
DROP TABLE IF EXISTS lineage.row_events_default;
DROP TABLE IF EXISTS lineage.row_events_2027_03;
DROP TABLE IF EXISTS lineage.row_events_2027_02;
DROP TABLE IF EXISTS lineage.row_events_2027_01;
DROP TABLE IF EXISTS lineage.row_events_2026_12;
DROP TABLE IF EXISTS lineage.row_events_2026_11;
DROP TABLE IF EXISTS lineage.row_events_2026_10;
DROP TABLE IF EXISTS lineage.row_events_2026_09;
DROP SEQUENCE IF EXISTS lineage.row_events_event_id_seq;
DROP TABLE IF EXISTS lineage.row_events;
DROP SEQUENCE IF EXISTS lineage.row_derivations_derivation_id_seq;
DROP TABLE IF EXISTS lineage.row_derivations;
DROP SEQUENCE IF EXISTS lineage.pipelines_pipeline_id_seq;
DROP TABLE IF EXISTS lineage.pipelines;
DROP SEQUENCE IF EXISTS lineage.pipeline_runs_run_id_seq;
DROP TABLE IF EXISTS lineage.pipeline_runs;
DROP SEQUENCE IF EXISTS lineage.edges_edge_id_seq;
DROP TABLE IF EXISTS lineage.edges;
DROP SEQUENCE IF EXISTS lineage.ddl_events_ddl_event_id_seq;
DROP TABLE IF EXISTS lineage.ddl_events;
DROP SEQUENCE IF EXISTS lineage.column_edges_col_edge_id_seq;
DROP TABLE IF EXISTS lineage.column_edges;
DROP SEQUENCE IF EXISTS lineage.assets_asset_id_seq;
DROP TABLE IF EXISTS lineage.assets;
DROP SEQUENCE IF EXISTS lineage.asset_columns_column_id_seq;
DROP TABLE IF EXISTS lineage.asset_columns;
DROP VIEW IF EXISTS demo_dwh.v_customer_ltv;
DROP TABLE IF EXISTS demo_dwh.stg_payments;
DROP TABLE IF EXISTS demo_dwh.stg_orders;
DROP TABLE IF EXISTS demo_dwh.stg_customers;
DROP TABLE IF EXISTS demo_dwh.raw_payments;
DROP TABLE IF EXISTS demo_dwh.raw_orders;
DROP TABLE IF EXISTS demo_dwh.raw_customers;
DROP MATERIALIZED VIEW IF EXISTS demo_dwh.mv_category_kpi;
DROP TABLE IF EXISTS demo_dwh.raw_products;
DROP TABLE IF EXISTS demo_dwh.mart_daily_revenue;
DROP TABLE IF EXISTS demo_dwh.dds_order_facts;
DROP FUNCTION IF EXISTS lineage.trace_upstream(p_asset_code text, p_max_depth integer);
DROP FUNCTION IF EXISTS lineage.trace_row_provenance(p_asset_code text, p_record_pk text, p_max_depth integer);
DROP FUNCTION IF EXISTS lineage.trace_row_history(p_asset_code text, p_record_pk text, p_from timestamp with time zone, p_to timestamp with time zone);
DROP FUNCTION IF EXISTS lineage.trace_pii_exposure();
DROP FUNCTION IF EXISTS lineage.trace_downstream(p_asset_code text, p_max_depth integer);
DROP FUNCTION IF EXISTS lineage.trace_column_lineage(p_asset_code text, p_column_name text, p_direction text, p_max_depth integer);
DROP FUNCTION IF EXISTS lineage.sync_table_columns(p_table regclass, p_asset_id integer);
DROP FUNCTION IF EXISTS lineage.sync_catalog_lineage(p_schema text);
DROP FUNCTION IF EXISTS lineage.start_run(p_pipeline_code text, p_triggered_by text, p_params jsonb);
DROP FUNCTION IF EXISTS lineage.register_edge(p_source_code text, p_target_code text, p_transform_type text, p_pipeline_code text, p_sql_expr text, p_confidence text);
DROP FUNCTION IF EXISTS lineage.register_column_edge(p_source_code text, p_source_col text, p_target_code text, p_target_col text, p_transform_rule text, p_expr text, p_edge_id bigint);
DROP FUNCTION IF EXISTS lineage.register_asset(p_asset_code text, p_schema text, p_object text, p_type text, p_layer text, p_description text, p_tags jsonb);
DROP FUNCTION IF EXISTS lineage.record_derivation(p_source_code text, p_source_pk text, p_target_code text, p_target_pk text, p_rule text, p_run_id bigint);
DROP FUNCTION IF EXISTS lineage.reconstruct_row_at(p_asset_code text, p_record_pk text, p_as_of timestamp with time zone);
DROP FUNCTION IF EXISTS lineage.on_sql_drop();
DROP FUNCTION IF EXISTS lineage.on_ddl_command_end();
DROP FUNCTION IF EXISTS lineage.jsonb_diff(old_row jsonb, new_row jsonb);
DROP FUNCTION IF EXISTS lineage.finish_run(p_run_id bigint, p_status text, p_rows_read bigint, p_rows_written bigint, p_error text);
DROP FUNCTION IF EXISTS lineage.find_stale_assets();
DROP FUNCTION IF EXISTS lineage.ensure_monthly_partition(p_month date);
DROP FUNCTION IF EXISTS lineage.enable_tracking(p_table regclass, p_pk_column text, p_layer text, p_description text);
DROP FUNCTION IF EXISTS lineage.disable_tracking(p_table regclass);
DROP FUNCTION IF EXISTS lineage.detect_cycles();
DROP FUNCTION IF EXISTS lineage.capture_truncate();
DROP FUNCTION IF EXISTS lineage.capture_row_change();
DROP PROCEDURE IF EXISTS demo_dwh.run_etl_staging();
DROP PROCEDURE IF EXISTS demo_dwh.run_etl_dds_and_mart();
DROP PROCEDURE IF EXISTS demo_dwh.run_demo_scenario();
DROP SCHEMA IF EXISTS lineage;
DROP SCHEMA IF EXISTS demo_dwh;
--
-- Name: demo_dwh; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA demo_dwh;


ALTER SCHEMA demo_dwh OWNER TO postgres;

--
-- Name: lineage; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA lineage;


ALTER SCHEMA lineage OWNER TO postgres;

--
-- Name: SCHEMA lineage; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA lineage IS 'Ядро системы data lineage и data provenance (модель W3C PROV-DM в PostgreSQL)';


--
-- Name: run_demo_scenario(); Type: PROCEDURE; Schema: demo_dwh; Owner: postgres
--

CREATE PROCEDURE demo_dwh.run_demo_scenario()
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_run_id  BIGINT;
    v_cities  TEXT[] := ARRAY['Москва', 'Санкт-Петербург', 'Казань', 'Екатеринбург', 'Новосибирск', 'Нижний Новгород'];
    v_names   TEXT[] := ARRAY[
        'Иванов Алексей', 'Петрова Мария', 'Смирнов Дмитрий', 'Кузнецова Анна', 'Соколов Максим',
        'Попова Елена', 'Лебедев Артём', 'Козлова Дарья', 'Новиков Иван', 'Морозова Ольга',
        'Волков Сергей', 'Фёдорова Наталья', 'Зайцев Кирилл', 'Павлова Виктория', 'Семёнов Никита'
    ];
    v_methods TEXT[] := ARRAY['card', 'sbp', 'apple_pay', 'mir_pay'];
BEGIN
    PERFORM set_config('lineage.suppress_ddl_trigger', 'off', false);

    -- 1. Начальная загрузка сырых данных
    v_run_id := lineage.start_run('ingest_raw_batch', 'crm_connector', '{"batch":"2026-12-init"}'::jsonb);

    INSERT INTO demo_dwh.raw_customers (customer_id, full_name, email, phone, city, registered_at)
    SELECT
        g,
        v_names[1 + ((g - 1) % array_length(v_names, 1))] || ' #' || g,
        format('user%s@shopmail.ru', g),
        format('+7916%07s', 1000000 + g * 137),
        v_cities[1 + ((g - 1) % array_length(v_cities, 1))],
        TIMESTAMPTZ '2026-10-01 09:00:00+03' + (g || ' hours')::interval
    FROM generate_series(1, 60) AS g
    ON CONFLICT (customer_id) DO NOTHING;

    INSERT INTO demo_dwh.raw_products (product_id, sku, product_name, category, unit_price)
    VALUES
        (1,  'EL-101', 'Механическая клавиатура K87',     'Electronics', 6490.00),
        (2,  'EL-102', 'Беспроводная мышь Pro X',         'Electronics', 4290.00),
        (3,  'EL-103', 'Монитор 27" IPS 144Hz',           'Electronics', 24990.00),
        (4,  'EL-104', 'USB-C док-станция 8-в-1',         'Electronics', 3850.00),
        (5,  'AU-201', 'Наушники Studio ANC',             'Audio',       11900.00),
        (6,  'AU-202', 'Конденсаторный микрофон PodMic',  'Audio',       8750.00),
        (7,  'AU-203', 'Портативная колонка BassGo',      'Audio',       5300.00),
        (8,  'HM-301', 'Умная настольная лампа LED',      'Home',        3200.00),
        (9,  'HM-302', 'Увлажнитель воздуха MistPro',     'Home',        6800.00),
        (10, 'HM-303', 'Кофеварка рожковая Barista',      'Home',        18500.00),
        (11, 'BK-401', 'PostgreSQL 18 изнутри (книга)',   'Books',       2450.00),
        (12, 'BK-402', 'Проектирование Data-Intensive',   'Books',       2950.00),
        (13, 'BK-403', 'Архитектура современных DWH',     'Books',       2100.00),
        (14, 'AC-501', 'Рюкзак для ноутбука 16"',         'Accessories', 4900.00),
        (15, 'AC-502', 'Коврик XXL Control',              'Accessories', 1650.00)
    ON CONFLICT (product_id) DO NOTHING;

    INSERT INTO demo_dwh.raw_orders (order_id, customer_id, product_id, quantity, order_status, order_date)
    SELECT
        g,
        1 + ((g * 7) % 60),
        1 + ((g * 4) % 15),
        1 + (g % 3),
        CASE WHEN g % 18 = 0 THEN 'cancelled' ELSE 'completed' END,
        DATE '2026-12-01' + (g % 10)
    FROM generate_series(1, 180) AS g
    ON CONFLICT (order_id) DO NOTHING;

    INSERT INTO demo_dwh.raw_payments (payment_id, order_id, amount, currency, payment_method, payment_status, paid_at)
    SELECT
        o.order_id AS payment_id,
        o.order_id,
        CASE
            WHEN o.order_id % 11 = 0 THEN ROUND((p.unit_price * o.quantity) / 92.5, 2)
            WHEN o.order_id % 17 = 0 THEN ROUND((p.unit_price * o.quantity) / 100.0, 2)
            ELSE ROUND(p.unit_price * o.quantity, 2)
        END,
        CASE
            WHEN o.order_id % 11 = 0 THEN 'USD'
            WHEN o.order_id % 17 = 0 THEN 'EUR'
            ELSE 'RUB'
        END,
        v_methods[1 + (o.order_id % array_length(v_methods, 1))],
        CASE WHEN o.order_status = 'cancelled' THEN 'refunded' ELSE 'captured' END,
        (o.order_date::timestamptz + INTERVAL '11 hours' + ((o.order_id % 180) || ' minutes')::interval)
    FROM demo_dwh.raw_orders o
    JOIN demo_dwh.raw_products p ON p.product_id = o.product_id
    ON CONFLICT (payment_id) DO NOTHING;

    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', 435, 435);

    -- 2. Полный прогон ETL от RAW до MART и MV
    CALL demo_dwh.run_etl_staging();
    CALL demo_dwh.run_etl_dds_and_mart();

    -- Небольшая пауза для разделения временных меток (демонстрация Time-Travel)
    PERFORM pg_sleep(0.05);

    -- 3. Сценарий инцидента: корректировка ошибочной суммы платежа #10 и повторный прогон ETL
    v_run_id := lineage.start_run('ingest_raw_batch', 'billing_support', '{"ticket":"INC-4021","reason":"duplicate_promo_fix"}'::jsonb);
    UPDATE demo_dwh.raw_payments
       SET amount = amount + 1500.00
     WHERE payment_id = 10;
    UPDATE demo_dwh.raw_customers
       SET city = 'Казань'
     WHERE customer_id = 11;
    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', 2, 2);

    CALL demo_dwh.run_etl_staging();
    CALL demo_dwh.run_etl_dds_and_mart();

    PERFORM pg_sleep(0.05);

    -- 4. Второе обновление платежа #10 (чтобы показать 3 версии записи в Time-Travel)
    v_run_id := lineage.start_run('ingest_raw_batch', 'billing_support', '{"ticket":"INC-4029","reason":"shipping_fee_adjust"}'::jsonb);
    UPDATE demo_dwh.raw_payments
       SET amount = amount + 350.00
     WHERE payment_id = 10;
    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', 1, 1);

    CALL demo_dwh.run_etl_staging();
    CALL demo_dwh.run_etl_dds_and_mart();

    PERFORM pg_sleep(0.05);

    -- 5. Имитация свежего поступления в RAW без обновления витрин (демонстрация детектора STALE)
    v_run_id := lineage.start_run('ingest_raw_batch', 'crm_connector', '{"batch":"2026-12-late-order"}'::jsonb);
    INSERT INTO demo_dwh.raw_orders (order_id, customer_id, product_id, quantity, order_status, order_date)
    VALUES (181, 5, 3, 1, 'completed', DATE '2026-12-11')
    ON CONFLICT (order_id) DO UPDATE SET quantity = EXCLUDED.quantity + 1;
    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', 1, 1);

    -- 6. Событие эволюции схемы (DDL-изменение перехватывается Event Trigger-ом)
    EXECUTE 'ALTER TABLE demo_dwh.stg_orders ADD COLUMN IF NOT EXISTS sales_channel TEXT NOT NULL DEFAULT ''web''';
END;
$$;


ALTER PROCEDURE demo_dwh.run_demo_scenario() OWNER TO postgres;

--
-- Name: run_etl_dds_and_mart(); Type: PROCEDURE; Schema: demo_dwh; Owner: postgres
--

CREATE PROCEDURE demo_dwh.run_etl_dds_and_mart()
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_run_id  BIGINT;
    v_cnt     BIGINT;
    v_read    BIGINT;
BEGIN
    -- DDS layer
    v_run_id := lineage.start_run('etl_dds_order_facts', 'etl_scheduler', '{"layer":"DDS"}'::jsonb);
    SELECT count(*) INTO v_read FROM demo_dwh.stg_orders;

    INSERT INTO demo_dwh.dds_order_facts (
        order_id, customer_id, customer_city, product_id, category,
        quantity, gross_amount_rub, payment_id, order_date
    )
    SELECT
        o.order_id,
        o.customer_id,
        c.city,
        o.product_id,
        pr.category,
        o.quantity,
        p.amount_rub,
        p.payment_id,
        o.order_date
    FROM demo_dwh.stg_orders o
    JOIN demo_dwh.stg_customers c  ON c.customer_id = o.customer_id
    JOIN demo_dwh.raw_products pr  ON pr.product_id = o.product_id
    JOIN LATERAL (
        SELECT sp.payment_id, sp.amount_rub
        FROM demo_dwh.stg_payments sp
        WHERE sp.order_id = o.order_id
        ORDER BY sp.paid_at DESC, sp.payment_id DESC
        LIMIT 1
    ) p ON TRUE
    ON CONFLICT (order_id) DO UPDATE
       SET customer_id      = EXCLUDED.customer_id,
           customer_city    = EXCLUDED.customer_city,
           product_id       = EXCLUDED.product_id,
           category         = EXCLUDED.category,
           quantity         = EXCLUDED.quantity,
           gross_amount_rub = EXCLUDED.gross_amount_rub,
           payment_id       = EXCLUDED.payment_id,
           order_date       = EXCLUDED.order_date;
    GET DIAGNOSTICS v_cnt = ROW_COUNT;

    -- Регистрируем построчные связи от всех 4 источников к факту заказа
    INSERT INTO lineage.row_derivations (source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule)
    SELECT sa.asset_id, f.order_id::text, ta.asset_id, f.order_id::text, v_run_id, 'join_stg_orders'
    FROM demo_dwh.dds_order_facts f
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.stg_orders') sa
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.dds_order_facts') ta
    ON CONFLICT DO NOTHING;

    INSERT INTO lineage.row_derivations (source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule)
    SELECT sa.asset_id, f.payment_id::text, ta.asset_id, f.order_id::text, v_run_id, 'join_stg_payments'
    FROM demo_dwh.dds_order_facts f
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.stg_payments') sa
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.dds_order_facts') ta
    ON CONFLICT DO NOTHING;

    INSERT INTO lineage.row_derivations (source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule)
    SELECT sa.asset_id, f.customer_id::text, ta.asset_id, f.order_id::text, v_run_id, 'join_stg_customers'
    FROM demo_dwh.dds_order_facts f
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.stg_customers') sa
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.dds_order_facts') ta
    ON CONFLICT DO NOTHING;

    INSERT INTO lineage.row_derivations (source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule)
    SELECT sa.asset_id, f.product_id::text, ta.asset_id, f.order_id::text, v_run_id, 'join_raw_products'
    FROM demo_dwh.dds_order_facts f
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.raw_products') sa
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.dds_order_facts') ta
    ON CONFLICT DO NOTHING;

    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', v_read, v_cnt);

    -- MART layer
    v_run_id := lineage.start_run('etl_mart_daily_revenue', 'etl_scheduler', '{"layer":"MART"}'::jsonb);
    SELECT count(*) INTO v_read FROM demo_dwh.dds_order_facts;

    INSERT INTO demo_dwh.mart_daily_revenue (
        rev_key, rev_date, category, orders_cnt, units_sold, total_revenue, avg_check
    )
    SELECT
        to_char(order_date, 'YYYY-MM-DD') || ':' || category AS rev_key,
        order_date,
        category,
        count(*)::int,
        sum(quantity)::int,
        sum(gross_amount_rub)::numeric(14, 2),
        round(avg(gross_amount_rub), 2)
    FROM demo_dwh.dds_order_facts
    GROUP BY order_date, category
    ON CONFLICT (rev_key) DO UPDATE
       SET orders_cnt    = EXCLUDED.orders_cnt,
           units_sold    = EXCLUDED.units_sold,
           total_revenue = EXCLUDED.total_revenue,
           avg_check     = EXCLUDED.avg_check;
    GET DIAGNOSTICS v_cnt = ROW_COUNT;

    -- Связь каждого агрегата витрины с конкретными заказами-источниками
    INSERT INTO lineage.row_derivations (source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule)
    SELECT
        sa.asset_id,
        f.order_id::text,
        ta.asset_id,
        to_char(f.order_date, 'YYYY-MM-DD') || ':' || f.category,
        v_run_id,
        'agg_daily_category_revenue'
    FROM demo_dwh.dds_order_facts f
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.dds_order_facts') sa
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.mart_daily_revenue') ta
    ON CONFLICT DO NOTHING;

    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', v_read, v_cnt);

    -- Обновление материализованного представления
    v_run_id := lineage.start_run('refresh_mv_category_kpi', 'etl_scheduler', '{"concurrent":false}'::jsonb);
    REFRESH MATERIALIZED VIEW demo_dwh.mv_category_kpi;
    SELECT count(*) INTO v_cnt FROM demo_dwh.mv_category_kpi;
    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', v_cnt, v_cnt);
END;
$$;


ALTER PROCEDURE demo_dwh.run_etl_dds_and_mart() OWNER TO postgres;

--
-- Name: run_etl_staging(); Type: PROCEDURE; Schema: demo_dwh; Owner: postgres
--

CREATE PROCEDURE demo_dwh.run_etl_staging()
    LANGUAGE plpgsql
    AS $_$
DECLARE
    v_run_id  BIGINT;
    v_cnt     BIGINT;
BEGIN
    -- 6.1 stg_customers
    v_run_id := lineage.start_run('etl_stg_customers', 'etl_scheduler', '{"mode":"full"}'::jsonb);
    INSERT INTO demo_dwh.stg_customers (customer_id, full_name, email_masked, phone_masked, city, registered_at)
    SELECT
        customer_id,
        trim(full_name),
        regexp_replace(email, '(^.).*(@.*$)', '\1***\2'),
        left(phone, 5) || '***' || right(phone, 2),
        trim(city),
        registered_at
    FROM demo_dwh.raw_customers
    ON CONFLICT (customer_id) DO UPDATE
       SET full_name     = EXCLUDED.full_name,
           email_masked  = EXCLUDED.email_masked,
           phone_masked  = EXCLUDED.phone_masked,
           city          = EXCLUDED.city,
           registered_at = EXCLUDED.registered_at;
    GET DIAGNOSTICS v_cnt = ROW_COUNT;

    INSERT INTO lineage.row_derivations (source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule)
    SELECT sa.asset_id, r.customer_id::text, ta.asset_id, r.customer_id::text, v_run_id, 'mask_pii_customer'
    FROM demo_dwh.raw_customers r
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.raw_customers') sa
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.stg_customers') ta
    ON CONFLICT DO NOTHING;

    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', v_cnt, v_cnt);

    -- 6.2 stg_orders
    v_run_id := lineage.start_run('etl_stg_orders', 'etl_scheduler', '{"filter":"status != cancelled"}'::jsonb);
    INSERT INTO demo_dwh.stg_orders (order_id, customer_id, product_id, quantity, order_status, order_date)
    SELECT order_id, customer_id, product_id, quantity, order_status, order_date
    FROM demo_dwh.raw_orders
    WHERE order_status <> 'cancelled'
    ON CONFLICT (order_id) DO UPDATE
       SET customer_id  = EXCLUDED.customer_id,
           product_id   = EXCLUDED.product_id,
           quantity     = EXCLUDED.quantity,
           order_status = EXCLUDED.order_status,
           order_date   = EXCLUDED.order_date;
    GET DIAGNOSTICS v_cnt = ROW_COUNT;

    INSERT INTO lineage.row_derivations (source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule)
    SELECT sa.asset_id, o.order_id::text, ta.asset_id, o.order_id::text, v_run_id, 'filter_active_orders'
    FROM demo_dwh.raw_orders o
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.raw_orders') sa
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.stg_orders') ta
    WHERE o.order_status <> 'cancelled'
    ON CONFLICT DO NOTHING;

    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', (SELECT count(*) FROM demo_dwh.raw_orders), v_cnt);

    -- 6.3 stg_payments
    v_run_id := lineage.start_run('etl_stg_payments', 'etl_scheduler', '{"fx":{"USD":92.5,"EUR":100.0}}'::jsonb);
    INSERT INTO demo_dwh.stg_payments (payment_id, order_id, amount_rub, payment_method, payment_status, paid_at)
    SELECT
        payment_id,
        order_id,
        ROUND(amount * CASE currency WHEN 'USD' THEN 92.5 WHEN 'EUR' THEN 100.0 ELSE 1.0 END, 2),
        payment_method,
        payment_status,
        paid_at
    FROM demo_dwh.raw_payments
    WHERE payment_status = 'captured'
    ON CONFLICT (payment_id) DO UPDATE
       SET order_id       = EXCLUDED.order_id,
           amount_rub     = EXCLUDED.amount_rub,
           payment_method = EXCLUDED.payment_method,
           payment_status = EXCLUDED.payment_status,
           paid_at        = EXCLUDED.paid_at;
    GET DIAGNOSTICS v_cnt = ROW_COUNT;

    INSERT INTO lineage.row_derivations (source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule)
    SELECT sa.asset_id, p.payment_id::text, ta.asset_id, p.payment_id::text, v_run_id, 'fx_convert_rub'
    FROM demo_dwh.raw_payments p
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.raw_payments') sa
    CROSS JOIN (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.stg_payments') ta
    WHERE p.payment_status = 'captured'
    ON CONFLICT DO NOTHING;

    PERFORM lineage.finish_run(v_run_id, 'SUCCESS', (SELECT count(*) FROM demo_dwh.raw_payments), v_cnt);
END;
$_$;


ALTER PROCEDURE demo_dwh.run_etl_staging() OWNER TO postgres;

--
-- Name: capture_row_change(); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.capture_row_change() RETURNS trigger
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


ALTER FUNCTION lineage.capture_row_change() OWNER TO postgres;

--
-- Name: capture_truncate(); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.capture_truncate() RETURNS trigger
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


ALTER FUNCTION lineage.capture_truncate() OWNER TO postgres;

--
-- Name: detect_cycles(); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.detect_cycles() RETURNS TABLE(cycle_start text, cycle_path text[], cycle_length integer)
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.detect_cycles() OWNER TO postgres;

--
-- Name: disable_tracking(regclass); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.disable_tracking(p_table regclass) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
    EXECUTE format('DROP TRIGGER IF EXISTS trg_lineage_row ON %s', p_table);
    EXECUTE format('DROP TRIGGER IF EXISTS trg_lineage_truncate ON %s', p_table);
END;
$$;


ALTER FUNCTION lineage.disable_tracking(p_table regclass) OWNER TO postgres;

--
-- Name: enable_tracking(regclass, text, text, text); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.enable_tracking(p_table regclass, p_pk_column text, p_layer text DEFAULT 'RAW'::text, p_description text DEFAULT NULL::text) RETURNS integer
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


ALTER FUNCTION lineage.enable_tracking(p_table regclass, p_pk_column text, p_layer text, p_description text) OWNER TO postgres;

--
-- Name: ensure_monthly_partition(date); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.ensure_monthly_partition(p_month date) RETURNS text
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


ALTER FUNCTION lineage.ensure_monthly_partition(p_month date) OWNER TO postgres;

--
-- Name: find_stale_assets(); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.find_stale_assets() RETURNS TABLE(asset_code text, layer text, asset_type text, last_target_update timestamp with time zone, latest_source_update timestamp with time zone, stale_sources text[], freshness_status text)
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.find_stale_assets() OWNER TO postgres;

--
-- Name: finish_run(bigint, text, bigint, bigint, text); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.finish_run(p_run_id bigint, p_status text DEFAULT 'SUCCESS'::text, p_rows_read bigint DEFAULT 0, p_rows_written bigint DEFAULT 0, p_error text DEFAULT NULL::text) RETURNS void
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


ALTER FUNCTION lineage.finish_run(p_run_id bigint, p_status text, p_rows_read bigint, p_rows_written bigint, p_error text) OWNER TO postgres;

--
-- Name: jsonb_diff(jsonb, jsonb); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.jsonb_diff(old_row jsonb, new_row jsonb) RETURNS jsonb
    LANGUAGE sql IMMUTABLE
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


ALTER FUNCTION lineage.jsonb_diff(old_row jsonb, new_row jsonb) OWNER TO postgres;

--
-- Name: on_ddl_command_end(); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.on_ddl_command_end() RETURNS event_trigger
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


ALTER FUNCTION lineage.on_ddl_command_end() OWNER TO postgres;

--
-- Name: on_sql_drop(); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.on_sql_drop() RETURNS event_trigger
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


ALTER FUNCTION lineage.on_sql_drop() OWNER TO postgres;

--
-- Name: reconstruct_row_at(text, text, timestamp with time zone); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.reconstruct_row_at(p_asset_code text, p_record_pk text, p_as_of timestamp with time zone) RETURNS jsonb
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.reconstruct_row_at(p_asset_code text, p_record_pk text, p_as_of timestamp with time zone) OWNER TO postgres;

--
-- Name: record_derivation(text, text, text, text, text, bigint); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.record_derivation(p_source_code text, p_source_pk text, p_target_code text, p_target_pk text, p_rule text DEFAULT NULL::text, p_run_id bigint DEFAULT NULL::bigint) RETURNS void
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


ALTER FUNCTION lineage.record_derivation(p_source_code text, p_source_pk text, p_target_code text, p_target_pk text, p_rule text, p_run_id bigint) OWNER TO postgres;

--
-- Name: register_asset(text, text, text, text, text, text, jsonb); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.register_asset(p_asset_code text, p_schema text, p_object text, p_type text, p_layer text, p_description text DEFAULT NULL::text, p_tags jsonb DEFAULT '{}'::jsonb) RETURNS integer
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


ALTER FUNCTION lineage.register_asset(p_asset_code text, p_schema text, p_object text, p_type text, p_layer text, p_description text, p_tags jsonb) OWNER TO postgres;

--
-- Name: register_column_edge(text, text, text, text, text, text, bigint); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.register_column_edge(p_source_code text, p_source_col text, p_target_code text, p_target_col text, p_transform_rule text DEFAULT 'DIRECT'::text, p_expr text DEFAULT NULL::text, p_edge_id bigint DEFAULT NULL::bigint) RETURNS bigint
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


ALTER FUNCTION lineage.register_column_edge(p_source_code text, p_source_col text, p_target_code text, p_target_col text, p_transform_rule text, p_expr text, p_edge_id bigint) OWNER TO postgres;

--
-- Name: register_edge(text, text, text, text, text, text); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.register_edge(p_source_code text, p_target_code text, p_transform_type text, p_pipeline_code text DEFAULT NULL::text, p_sql_expr text DEFAULT NULL::text, p_confidence text DEFAULT 'EXPLICIT'::text) RETURNS bigint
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


ALTER FUNCTION lineage.register_edge(p_source_code text, p_target_code text, p_transform_type text, p_pipeline_code text, p_sql_expr text, p_confidence text) OWNER TO postgres;

--
-- Name: start_run(text, text, jsonb); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.start_run(p_pipeline_code text, p_triggered_by text DEFAULT CURRENT_USER, p_params jsonb DEFAULT '{}'::jsonb) RETURNS bigint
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


ALTER FUNCTION lineage.start_run(p_pipeline_code text, p_triggered_by text, p_params jsonb) OWNER TO postgres;

--
-- Name: sync_catalog_lineage(text); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.sync_catalog_lineage(p_schema text DEFAULT 'demo_dwh'::text) RETURNS TABLE(source_asset text, target_asset text, relation_type text, column_links integer)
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


ALTER FUNCTION lineage.sync_catalog_lineage(p_schema text) OWNER TO postgres;

--
-- Name: sync_table_columns(regclass, integer); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.sync_table_columns(p_table regclass, p_asset_id integer DEFAULT NULL::integer) RETURNS integer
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


ALTER FUNCTION lineage.sync_table_columns(p_table regclass, p_asset_id integer) OWNER TO postgres;

--
-- Name: trace_column_lineage(text, text, text, integer); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.trace_column_lineage(p_asset_code text, p_column_name text, p_direction text DEFAULT 'DOWNSTREAM'::text, p_max_depth integer DEFAULT 10) RETURNS TABLE(direction text, depth integer, asset_code text, column_name text, data_type text, is_pii boolean, transform_rule text, expression_sql text, path_cols text[])
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.trace_column_lineage(p_asset_code text, p_column_name text, p_direction text, p_max_depth integer) OWNER TO postgres;

--
-- Name: trace_downstream(text, integer); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.trace_downstream(p_asset_code text, p_max_depth integer DEFAULT 10) RETURNS TABLE(depth integer, asset_id integer, asset_code text, asset_type text, layer text, transform_type text, confidence text, path_codes text[])
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.trace_downstream(p_asset_code text, p_max_depth integer) OWNER TO postgres;

--
-- Name: trace_pii_exposure(); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.trace_pii_exposure() RETURNS TABLE(source_asset text, source_column text, target_asset text, target_column text, depth integer, is_masked boolean, exposure_status text, path_cols text[])
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.trace_pii_exposure() OWNER TO postgres;

--
-- Name: trace_row_history(text, text, timestamp with time zone, timestamp with time zone); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.trace_row_history(p_asset_code text, p_record_pk text, p_from timestamp with time zone DEFAULT NULL::timestamp with time zone, p_to timestamp with time zone DEFAULT NULL::timestamp with time zone) RETURNS TABLE(event_id bigint, changed_at timestamp with time zone, operation character, txid bigint, db_user name, run_id bigint, pipeline_code text, changed_fields jsonb, old_data jsonb, new_data jsonb, source_refs jsonb)
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.trace_row_history(p_asset_code text, p_record_pk text, p_from timestamp with time zone, p_to timestamp with time zone) OWNER TO postgres;

--
-- Name: trace_row_provenance(text, text, integer); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.trace_row_provenance(p_asset_code text, p_record_pk text, p_max_depth integer DEFAULT 10) RETURNS TABLE(depth integer, source_asset text, source_pk text, target_asset text, target_pk text, derivation_rule text, run_id bigint, path_rows text[])
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.trace_row_provenance(p_asset_code text, p_record_pk text, p_max_depth integer) OWNER TO postgres;

--
-- Name: trace_upstream(text, integer); Type: FUNCTION; Schema: lineage; Owner: postgres
--

CREATE FUNCTION lineage.trace_upstream(p_asset_code text, p_max_depth integer DEFAULT 10) RETURNS TABLE(depth integer, asset_id integer, asset_code text, asset_type text, layer text, transform_type text, confidence text, path_codes text[])
    LANGUAGE sql STABLE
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


ALTER FUNCTION lineage.trace_upstream(p_asset_code text, p_max_depth integer) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: dds_order_facts; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.dds_order_facts (
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    customer_city text NOT NULL,
    product_id integer NOT NULL,
    category text NOT NULL,
    quantity integer NOT NULL,
    gross_amount_rub numeric(12,2) NOT NULL,
    payment_id integer NOT NULL,
    order_date date NOT NULL
);


ALTER TABLE demo_dwh.dds_order_facts OWNER TO postgres;

--
-- Name: mart_daily_revenue; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.mart_daily_revenue (
    rev_key text NOT NULL,
    rev_date date NOT NULL,
    category text NOT NULL,
    orders_cnt integer NOT NULL,
    units_sold integer NOT NULL,
    total_revenue numeric(14,2) NOT NULL,
    avg_check numeric(12,2) NOT NULL
);


ALTER TABLE demo_dwh.mart_daily_revenue OWNER TO postgres;

--
-- Name: raw_products; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.raw_products (
    product_id integer NOT NULL,
    sku text NOT NULL,
    product_name text NOT NULL,
    category text NOT NULL,
    unit_price numeric(12,2) NOT NULL,
    CONSTRAINT raw_products_unit_price_check CHECK ((unit_price > (0)::numeric))
);


ALTER TABLE demo_dwh.raw_products OWNER TO postgres;

--
-- Name: mv_category_kpi; Type: MATERIALIZED VIEW; Schema: demo_dwh; Owner: postgres
--

CREATE MATERIALIZED VIEW demo_dwh.mv_category_kpi AS
 WITH revenue AS (
         SELECT mart_daily_revenue.category,
            sum(mart_daily_revenue.orders_cnt) AS total_orders,
            sum(mart_daily_revenue.units_sold) AS total_units,
            (sum(mart_daily_revenue.total_revenue))::numeric(14,2) AS category_revenue,
            round((sum(mart_daily_revenue.total_revenue) / (NULLIF(sum(mart_daily_revenue.orders_cnt), 0))::numeric), 2) AS avg_order_check
           FROM demo_dwh.mart_daily_revenue
          GROUP BY mart_daily_revenue.category
        ), skus AS (
         SELECT raw_products.category,
            count(*) AS active_sku_cnt
           FROM demo_dwh.raw_products
          GROUP BY raw_products.category
        )
 SELECT r.category,
    s.active_sku_cnt,
    r.total_orders,
    r.total_units,
    r.category_revenue,
    r.avg_order_check
   FROM (revenue r
     JOIN skus s USING (category))
  WITH NO DATA;


ALTER MATERIALIZED VIEW demo_dwh.mv_category_kpi OWNER TO postgres;

--
-- Name: raw_customers; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.raw_customers (
    customer_id integer NOT NULL,
    full_name text NOT NULL,
    email text NOT NULL,
    phone text NOT NULL,
    city text NOT NULL,
    registered_at timestamp with time zone NOT NULL
);


ALTER TABLE demo_dwh.raw_customers OWNER TO postgres;

--
-- Name: raw_orders; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.raw_orders (
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL,
    order_status text NOT NULL,
    order_date date NOT NULL,
    CONSTRAINT raw_orders_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE demo_dwh.raw_orders OWNER TO postgres;

--
-- Name: raw_payments; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.raw_payments (
    payment_id integer NOT NULL,
    order_id integer NOT NULL,
    amount numeric(12,2) NOT NULL,
    currency text DEFAULT 'RUB'::text NOT NULL,
    payment_method text NOT NULL,
    payment_status text NOT NULL,
    paid_at timestamp with time zone NOT NULL
);


ALTER TABLE demo_dwh.raw_payments OWNER TO postgres;

--
-- Name: stg_customers; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.stg_customers (
    customer_id integer NOT NULL,
    full_name text NOT NULL,
    email_masked text NOT NULL,
    phone_masked text NOT NULL,
    city text NOT NULL,
    registered_at timestamp with time zone NOT NULL
);


ALTER TABLE demo_dwh.stg_customers OWNER TO postgres;

--
-- Name: stg_orders; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.stg_orders (
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL,
    order_status text NOT NULL,
    order_date date NOT NULL,
    sales_channel text DEFAULT 'web'::text NOT NULL
);


ALTER TABLE demo_dwh.stg_orders OWNER TO postgres;

--
-- Name: stg_payments; Type: TABLE; Schema: demo_dwh; Owner: postgres
--

CREATE TABLE demo_dwh.stg_payments (
    payment_id integer NOT NULL,
    order_id integer NOT NULL,
    amount_rub numeric(12,2) NOT NULL,
    payment_method text NOT NULL,
    payment_status text NOT NULL,
    paid_at timestamp with time zone NOT NULL
);


ALTER TABLE demo_dwh.stg_payments OWNER TO postgres;

--
-- Name: v_customer_ltv; Type: VIEW; Schema: demo_dwh; Owner: postgres
--

CREATE VIEW demo_dwh.v_customer_ltv AS
 SELECT c.customer_id,
    c.full_name,
    c.email_masked,
    c.city,
    count(f.order_id) AS orders_cnt,
    (COALESCE(sum(f.gross_amount_rub), (0)::numeric))::numeric(14,2) AS lifetime_value_rub,
    max(f.order_date) AS last_order_date
   FROM (demo_dwh.stg_customers c
     LEFT JOIN demo_dwh.dds_order_facts f ON ((f.customer_id = c.customer_id)))
  GROUP BY c.customer_id, c.full_name, c.email_masked, c.city;


ALTER VIEW demo_dwh.v_customer_ltv OWNER TO postgres;

--
-- Name: asset_columns; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.asset_columns (
    column_id integer NOT NULL,
    asset_id integer NOT NULL,
    column_name text NOT NULL,
    data_type text NOT NULL,
    ordinal_position integer NOT NULL,
    is_nullable boolean DEFAULT true NOT NULL,
    is_pii boolean DEFAULT false NOT NULL,
    description text
);


ALTER TABLE lineage.asset_columns OWNER TO postgres;

--
-- Name: asset_columns_column_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.asset_columns_column_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.asset_columns_column_id_seq OWNER TO postgres;

--
-- Name: asset_columns_column_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.asset_columns_column_id_seq OWNED BY lineage.asset_columns.column_id;


--
-- Name: assets; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.assets (
    asset_id integer NOT NULL,
    asset_code text NOT NULL,
    schema_name text NOT NULL,
    object_name text NOT NULL,
    asset_type text NOT NULL,
    layer text NOT NULL,
    pg_oid oid,
    owner_name text DEFAULT CURRENT_USER NOT NULL,
    description text,
    tags jsonb DEFAULT '{}'::jsonb NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    updated_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    CONSTRAINT assets_asset_type_check CHECK ((asset_type = ANY (ARRAY['TABLE'::text, 'VIEW'::text, 'MATVIEW'::text, 'EXTERNAL'::text, 'STREAM'::text, 'MART'::text]))),
    CONSTRAINT assets_layer_check CHECK ((layer = ANY (ARRAY['RAW'::text, 'STAGING'::text, 'DDS'::text, 'MART'::text, 'EXTERNAL'::text])))
);


ALTER TABLE lineage.assets OWNER TO postgres;

--
-- Name: assets_asset_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.assets_asset_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.assets_asset_id_seq OWNER TO postgres;

--
-- Name: assets_asset_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.assets_asset_id_seq OWNED BY lineage.assets.asset_id;


--
-- Name: column_edges; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.column_edges (
    col_edge_id bigint NOT NULL,
    edge_id bigint NOT NULL,
    source_column_id integer NOT NULL,
    target_column_id integer NOT NULL,
    transform_rule text DEFAULT 'DIRECT'::text NOT NULL,
    expression_sql text,
    CONSTRAINT chk_col_edge_no_self CHECK ((source_column_id <> target_column_id)),
    CONSTRAINT column_edges_transform_rule_check CHECK ((transform_rule = ANY (ARRAY['DIRECT'::text, 'CAST'::text, 'AGGREGATE'::text, 'EXPRESSION'::text, 'MASK'::text, 'COALESCE'::text, 'LOOKUP'::text])))
);


ALTER TABLE lineage.column_edges OWNER TO postgres;

--
-- Name: column_edges_col_edge_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.column_edges_col_edge_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.column_edges_col_edge_id_seq OWNER TO postgres;

--
-- Name: column_edges_col_edge_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.column_edges_col_edge_id_seq OWNED BY lineage.column_edges.col_edge_id;


--
-- Name: ddl_events; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.ddl_events (
    ddl_event_id bigint NOT NULL,
    event_time timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    command_tag text NOT NULL,
    object_type text,
    schema_name text,
    object_identity text,
    ddl_user name DEFAULT CURRENT_USER NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint NOT NULL,
    impacted_assets jsonb DEFAULT '[]'::jsonb NOT NULL,
    current_query text
);


ALTER TABLE lineage.ddl_events OWNER TO postgres;

--
-- Name: ddl_events_ddl_event_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.ddl_events_ddl_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.ddl_events_ddl_event_id_seq OWNER TO postgres;

--
-- Name: ddl_events_ddl_event_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.ddl_events_ddl_event_id_seq OWNED BY lineage.ddl_events.ddl_event_id;


--
-- Name: edges; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.edges (
    edge_id bigint NOT NULL,
    source_asset_id integer NOT NULL,
    target_asset_id integer NOT NULL,
    pipeline_id integer,
    transform_type text NOT NULL,
    sql_expression text,
    confidence text DEFAULT 'EXPLICIT'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    updated_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    CONSTRAINT chk_edge_no_self_loop CHECK ((source_asset_id <> target_asset_id)),
    CONSTRAINT edges_confidence_check CHECK ((confidence = ANY (ARRAY['EXPLICIT'::text, 'CATALOG'::text, 'PARSED'::text, 'OBSERVED'::text]))),
    CONSTRAINT edges_transform_type_check CHECK ((transform_type = ANY (ARRAY['INGEST'::text, 'TRANSFORM'::text, 'AGGREGATE'::text, 'JOIN'::text, 'FILTER'::text, 'VIEW'::text, 'MATVIEW'::text, 'EXPORT'::text, 'COPY'::text])))
);


ALTER TABLE lineage.edges OWNER TO postgres;

--
-- Name: edges_edge_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.edges_edge_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.edges_edge_id_seq OWNER TO postgres;

--
-- Name: edges_edge_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.edges_edge_id_seq OWNED BY lineage.edges.edge_id;


--
-- Name: pipeline_runs; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.pipeline_runs (
    run_id bigint NOT NULL,
    pipeline_id integer NOT NULL,
    status text NOT NULL,
    started_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    finished_at timestamp with time zone,
    triggered_by text DEFAULT CURRENT_USER NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint NOT NULL,
    session_pid integer DEFAULT pg_backend_pid() NOT NULL,
    params jsonb DEFAULT '{}'::jsonb NOT NULL,
    rows_read bigint DEFAULT 0 NOT NULL,
    rows_written bigint DEFAULT 0 NOT NULL,
    error_message text,
    CONSTRAINT chk_run_times CHECK (((finished_at IS NULL) OR (finished_at >= started_at))),
    CONSTRAINT pipeline_runs_rows_read_check CHECK ((rows_read >= 0)),
    CONSTRAINT pipeline_runs_rows_written_check CHECK ((rows_written >= 0)),
    CONSTRAINT pipeline_runs_status_check CHECK ((status = ANY (ARRAY['RUNNING'::text, 'SUCCESS'::text, 'FAILED'::text, 'CANCELLED'::text])))
);


ALTER TABLE lineage.pipeline_runs OWNER TO postgres;

--
-- Name: pipeline_runs_run_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.pipeline_runs_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.pipeline_runs_run_id_seq OWNER TO postgres;

--
-- Name: pipeline_runs_run_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.pipeline_runs_run_id_seq OWNED BY lineage.pipeline_runs.run_id;


--
-- Name: pipelines; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.pipelines (
    pipeline_id integer NOT NULL,
    pipeline_code text NOT NULL,
    pipeline_name text NOT NULL,
    pipeline_type text NOT NULL,
    owner_team text DEFAULT 'data-engineering'::text NOT NULL,
    schedule_cron text,
    description text,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    CONSTRAINT pipelines_pipeline_type_check CHECK ((pipeline_type = ANY (ARRAY['ETL'::text, 'ELT'::text, 'VIEW_REFRESH'::text, 'MIGRATION'::text, 'MANUAL'::text, 'EXPORT'::text])))
);


ALTER TABLE lineage.pipelines OWNER TO postgres;

--
-- Name: pipelines_pipeline_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.pipelines_pipeline_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.pipelines_pipeline_id_seq OWNER TO postgres;

--
-- Name: pipelines_pipeline_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.pipelines_pipeline_id_seq OWNED BY lineage.pipelines.pipeline_id;


--
-- Name: row_derivations; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_derivations (
    derivation_id bigint NOT NULL,
    source_asset_id integer NOT NULL,
    source_pk text NOT NULL,
    target_asset_id integer NOT NULL,
    target_pk text NOT NULL,
    run_id bigint,
    derivation_rule text,
    created_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    CONSTRAINT chk_row_deriv_diff CHECK (((source_asset_id <> target_asset_id) OR (source_pk <> target_pk)))
);


ALTER TABLE lineage.row_derivations OWNER TO postgres;

--
-- Name: row_derivations_derivation_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.row_derivations_derivation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.row_derivations_derivation_id_seq OWNER TO postgres;

--
-- Name: row_derivations_derivation_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.row_derivations_derivation_id_seq OWNED BY lineage.row_derivations.derivation_id;


--
-- Name: row_events; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events (
    event_id bigint NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    asset_id integer NOT NULL,
    record_pk text NOT NULL,
    old_record_pk text,
    operation character(1) NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint NOT NULL,
    db_user name DEFAULT CURRENT_USER NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
)
PARTITION BY RANGE (changed_at);


ALTER TABLE lineage.row_events OWNER TO postgres;

--
-- Name: row_events_event_id_seq; Type: SEQUENCE; Schema: lineage; Owner: postgres
--

CREATE SEQUENCE lineage.row_events_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE lineage.row_events_event_id_seq OWNER TO postgres;

--
-- Name: row_events_event_id_seq; Type: SEQUENCE OWNED BY; Schema: lineage; Owner: postgres
--

ALTER SEQUENCE lineage.row_events_event_id_seq OWNED BY lineage.row_events.event_id;


--
-- Name: row_events_2026_09; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events_2026_09 (
    event_id bigint DEFAULT nextval('lineage.row_events_event_id_seq'::regclass) CONSTRAINT row_events_event_id_not_null NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() CONSTRAINT row_events_changed_at_not_null NOT NULL,
    asset_id integer CONSTRAINT row_events_asset_id_not_null NOT NULL,
    record_pk text CONSTRAINT row_events_record_pk_not_null NOT NULL,
    old_record_pk text,
    operation character(1) CONSTRAINT row_events_operation_not_null NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint CONSTRAINT row_events_txid_not_null NOT NULL,
    db_user name DEFAULT CURRENT_USER CONSTRAINT row_events_db_user_not_null NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
);


ALTER TABLE lineage.row_events_2026_09 OWNER TO postgres;

--
-- Name: row_events_2026_10; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events_2026_10 (
    event_id bigint DEFAULT nextval('lineage.row_events_event_id_seq'::regclass) CONSTRAINT row_events_event_id_not_null NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() CONSTRAINT row_events_changed_at_not_null NOT NULL,
    asset_id integer CONSTRAINT row_events_asset_id_not_null NOT NULL,
    record_pk text CONSTRAINT row_events_record_pk_not_null NOT NULL,
    old_record_pk text,
    operation character(1) CONSTRAINT row_events_operation_not_null NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint CONSTRAINT row_events_txid_not_null NOT NULL,
    db_user name DEFAULT CURRENT_USER CONSTRAINT row_events_db_user_not_null NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
);


ALTER TABLE lineage.row_events_2026_10 OWNER TO postgres;

--
-- Name: row_events_2026_11; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events_2026_11 (
    event_id bigint DEFAULT nextval('lineage.row_events_event_id_seq'::regclass) CONSTRAINT row_events_event_id_not_null NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() CONSTRAINT row_events_changed_at_not_null NOT NULL,
    asset_id integer CONSTRAINT row_events_asset_id_not_null NOT NULL,
    record_pk text CONSTRAINT row_events_record_pk_not_null NOT NULL,
    old_record_pk text,
    operation character(1) CONSTRAINT row_events_operation_not_null NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint CONSTRAINT row_events_txid_not_null NOT NULL,
    db_user name DEFAULT CURRENT_USER CONSTRAINT row_events_db_user_not_null NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
);


ALTER TABLE lineage.row_events_2026_11 OWNER TO postgres;

--
-- Name: row_events_2026_12; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events_2026_12 (
    event_id bigint DEFAULT nextval('lineage.row_events_event_id_seq'::regclass) CONSTRAINT row_events_event_id_not_null NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() CONSTRAINT row_events_changed_at_not_null NOT NULL,
    asset_id integer CONSTRAINT row_events_asset_id_not_null NOT NULL,
    record_pk text CONSTRAINT row_events_record_pk_not_null NOT NULL,
    old_record_pk text,
    operation character(1) CONSTRAINT row_events_operation_not_null NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint CONSTRAINT row_events_txid_not_null NOT NULL,
    db_user name DEFAULT CURRENT_USER CONSTRAINT row_events_db_user_not_null NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
);


ALTER TABLE lineage.row_events_2026_12 OWNER TO postgres;

--
-- Name: row_events_2027_01; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events_2027_01 (
    event_id bigint DEFAULT nextval('lineage.row_events_event_id_seq'::regclass) CONSTRAINT row_events_event_id_not_null NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() CONSTRAINT row_events_changed_at_not_null NOT NULL,
    asset_id integer CONSTRAINT row_events_asset_id_not_null NOT NULL,
    record_pk text CONSTRAINT row_events_record_pk_not_null NOT NULL,
    old_record_pk text,
    operation character(1) CONSTRAINT row_events_operation_not_null NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint CONSTRAINT row_events_txid_not_null NOT NULL,
    db_user name DEFAULT CURRENT_USER CONSTRAINT row_events_db_user_not_null NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
);


ALTER TABLE lineage.row_events_2027_01 OWNER TO postgres;

--
-- Name: row_events_2027_02; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events_2027_02 (
    event_id bigint DEFAULT nextval('lineage.row_events_event_id_seq'::regclass) CONSTRAINT row_events_event_id_not_null NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() CONSTRAINT row_events_changed_at_not_null NOT NULL,
    asset_id integer CONSTRAINT row_events_asset_id_not_null NOT NULL,
    record_pk text CONSTRAINT row_events_record_pk_not_null NOT NULL,
    old_record_pk text,
    operation character(1) CONSTRAINT row_events_operation_not_null NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint CONSTRAINT row_events_txid_not_null NOT NULL,
    db_user name DEFAULT CURRENT_USER CONSTRAINT row_events_db_user_not_null NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
);


ALTER TABLE lineage.row_events_2027_02 OWNER TO postgres;

--
-- Name: row_events_2027_03; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events_2027_03 (
    event_id bigint DEFAULT nextval('lineage.row_events_event_id_seq'::regclass) CONSTRAINT row_events_event_id_not_null NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() CONSTRAINT row_events_changed_at_not_null NOT NULL,
    asset_id integer CONSTRAINT row_events_asset_id_not_null NOT NULL,
    record_pk text CONSTRAINT row_events_record_pk_not_null NOT NULL,
    old_record_pk text,
    operation character(1) CONSTRAINT row_events_operation_not_null NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint CONSTRAINT row_events_txid_not_null NOT NULL,
    db_user name DEFAULT CURRENT_USER CONSTRAINT row_events_db_user_not_null NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
);


ALTER TABLE lineage.row_events_2027_03 OWNER TO postgres;

--
-- Name: row_events_default; Type: TABLE; Schema: lineage; Owner: postgres
--

CREATE TABLE lineage.row_events_default (
    event_id bigint DEFAULT nextval('lineage.row_events_event_id_seq'::regclass) CONSTRAINT row_events_event_id_not_null NOT NULL,
    changed_at timestamp with time zone DEFAULT clock_timestamp() CONSTRAINT row_events_changed_at_not_null NOT NULL,
    asset_id integer CONSTRAINT row_events_asset_id_not_null NOT NULL,
    record_pk text CONSTRAINT row_events_record_pk_not_null NOT NULL,
    old_record_pk text,
    operation character(1) CONSTRAINT row_events_operation_not_null NOT NULL,
    txid bigint DEFAULT ((pg_current_xact_id())::text)::bigint CONSTRAINT row_events_txid_not_null NOT NULL,
    db_user name DEFAULT CURRENT_USER CONSTRAINT row_events_db_user_not_null NOT NULL,
    app_name text DEFAULT current_setting('application_name'::text, true),
    run_id bigint,
    old_data jsonb,
    new_data jsonb,
    changed_fields jsonb,
    source_refs jsonb,
    CONSTRAINT row_events_operation_check CHECK ((operation = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar, 'T'::bpchar])))
);


ALTER TABLE lineage.row_events_default OWNER TO postgres;

--
-- Name: v_asset_health; Type: VIEW; Schema: lineage; Owner: postgres
--

CREATE VIEW lineage.v_asset_health AS
 SELECT f.asset_code,
    f.layer,
    f.asset_type,
    f.freshness_status,
    f.last_target_update,
    f.latest_source_update,
    f.stale_sources,
    ( SELECT count(*) AS count
           FROM lineage.asset_columns c
          WHERE (c.asset_id = a.asset_id)) AS columns_cnt,
    ( SELECT count(*) AS count
           FROM lineage.asset_columns c
          WHERE ((c.asset_id = a.asset_id) AND c.is_pii)) AS pii_columns_cnt,
    ( SELECT count(*) AS count
           FROM lineage.row_events re
          WHERE (re.asset_id = a.asset_id)) AS row_events_cnt
   FROM (lineage.find_stale_assets() f(asset_code, layer, asset_type, last_target_update, latest_source_update, stale_sources, freshness_status)
     JOIN lineage.assets a ON ((a.asset_code = f.asset_code)));


ALTER VIEW lineage.v_asset_health OWNER TO postgres;

--
-- Name: v_lineage_graph; Type: VIEW; Schema: lineage; Owner: postgres
--

CREATE VIEW lineage.v_lineage_graph AS
 SELECT e.edge_id,
    sa.asset_code AS source_asset,
    sa.layer AS source_layer,
    sa.asset_type AS source_type,
    ta.asset_code AS target_asset,
    ta.layer AS target_layer,
    ta.asset_type AS target_type,
    e.transform_type,
    e.confidence,
    p.pipeline_code,
    ( SELECT count(*) AS count
           FROM lineage.column_edges ce
          WHERE (ce.edge_id = e.edge_id)) AS column_edges_cnt
   FROM (((lineage.edges e
     JOIN lineage.assets sa ON (((sa.asset_id = e.source_asset_id) AND sa.is_active)))
     JOIN lineage.assets ta ON (((ta.asset_id = e.target_asset_id) AND ta.is_active)))
     LEFT JOIN lineage.pipelines p ON ((p.pipeline_id = e.pipeline_id)))
  WHERE e.is_active;


ALTER VIEW lineage.v_lineage_graph OWNER TO postgres;

--
-- Name: v_recent_runs; Type: VIEW; Schema: lineage; Owner: postgres
--

CREATE VIEW lineage.v_recent_runs AS
 SELECT r.run_id,
    p.pipeline_code,
    p.pipeline_name,
    p.pipeline_type,
    r.status,
    r.started_at,
    r.finished_at,
    round(EXTRACT(epoch FROM (COALESCE(r.finished_at, clock_timestamp()) - r.started_at)), 3) AS duration_sec,
    r.triggered_by,
    r.rows_read,
    r.rows_written,
    r.error_message
   FROM (lineage.pipeline_runs r
     JOIN lineage.pipelines p ON ((p.pipeline_id = r.pipeline_id)))
  ORDER BY r.started_at DESC, r.run_id DESC;


ALTER VIEW lineage.v_recent_runs OWNER TO postgres;

--
-- Name: row_events_2026_09; Type: TABLE ATTACH; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ATTACH PARTITION lineage.row_events_2026_09 FOR VALUES FROM ('2026-09-01 03:00:00+03') TO ('2026-10-01 03:00:00+03');


--
-- Name: row_events_2026_10; Type: TABLE ATTACH; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ATTACH PARTITION lineage.row_events_2026_10 FOR VALUES FROM ('2026-10-01 03:00:00+03') TO ('2026-11-01 03:00:00+03');


--
-- Name: row_events_2026_11; Type: TABLE ATTACH; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ATTACH PARTITION lineage.row_events_2026_11 FOR VALUES FROM ('2026-11-01 03:00:00+03') TO ('2026-12-01 03:00:00+03');


--
-- Name: row_events_2026_12; Type: TABLE ATTACH; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ATTACH PARTITION lineage.row_events_2026_12 FOR VALUES FROM ('2026-12-01 03:00:00+03') TO ('2027-01-01 03:00:00+03');


--
-- Name: row_events_2027_01; Type: TABLE ATTACH; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ATTACH PARTITION lineage.row_events_2027_01 FOR VALUES FROM ('2027-01-01 03:00:00+03') TO ('2027-02-01 03:00:00+03');


--
-- Name: row_events_2027_02; Type: TABLE ATTACH; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ATTACH PARTITION lineage.row_events_2027_02 FOR VALUES FROM ('2027-02-01 03:00:00+03') TO ('2027-03-01 03:00:00+03');


--
-- Name: row_events_2027_03; Type: TABLE ATTACH; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ATTACH PARTITION lineage.row_events_2027_03 FOR VALUES FROM ('2027-03-01 03:00:00+03') TO ('2027-04-01 03:00:00+03');


--
-- Name: row_events_default; Type: TABLE ATTACH; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ATTACH PARTITION lineage.row_events_default DEFAULT;


--
-- Name: asset_columns column_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.asset_columns ALTER COLUMN column_id SET DEFAULT nextval('lineage.asset_columns_column_id_seq'::regclass);


--
-- Name: assets asset_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.assets ALTER COLUMN asset_id SET DEFAULT nextval('lineage.assets_asset_id_seq'::regclass);


--
-- Name: column_edges col_edge_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.column_edges ALTER COLUMN col_edge_id SET DEFAULT nextval('lineage.column_edges_col_edge_id_seq'::regclass);


--
-- Name: ddl_events ddl_event_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.ddl_events ALTER COLUMN ddl_event_id SET DEFAULT nextval('lineage.ddl_events_ddl_event_id_seq'::regclass);


--
-- Name: edges edge_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.edges ALTER COLUMN edge_id SET DEFAULT nextval('lineage.edges_edge_id_seq'::regclass);


--
-- Name: pipeline_runs run_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.pipeline_runs ALTER COLUMN run_id SET DEFAULT nextval('lineage.pipeline_runs_run_id_seq'::regclass);


--
-- Name: pipelines pipeline_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.pipelines ALTER COLUMN pipeline_id SET DEFAULT nextval('lineage.pipelines_pipeline_id_seq'::regclass);


--
-- Name: row_derivations derivation_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_derivations ALTER COLUMN derivation_id SET DEFAULT nextval('lineage.row_derivations_derivation_id_seq'::regclass);


--
-- Name: row_events event_id; Type: DEFAULT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events ALTER COLUMN event_id SET DEFAULT nextval('lineage.row_events_event_id_seq'::regclass);


--
-- Data for Name: dds_order_facts; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.dds_order_facts (order_id, customer_id, customer_city, product_id, category, quantity, gross_amount_rub, payment_id, order_date) FROM stdin;
1	8	Санкт-Петербург	5	Audio	2	23800.00	1	2026-12-02
2	15	Казань	9	Home	3	20400.00	2	2026-12-03
3	22	Екатеринбург	13	Books	1	2100.00	3	2026-12-04
4	29	Новосибирск	2	Electronics	2	8580.00	4	2026-12-05
5	36	Нижний Новгород	6	Audio	3	26250.00	5	2026-12-06
6	43	Москва	10	Home	1	18500.00	6	2026-12-07
7	50	Санкт-Петербург	14	Accessories	2	9800.00	7	2026-12-08
8	57	Казань	3	Electronics	3	74970.00	8	2026-12-09
9	4	Екатеринбург	7	Audio	1	5300.00	9	2026-12-10
10	11	Казань	11	Books	2	6750.00	10	2026-12-01
11	18	Нижний Новгород	15	Accessories	3	4949.68	11	2026-12-02
12	25	Москва	4	Electronics	1	3850.00	12	2026-12-03
13	32	Санкт-Петербург	8	Home	2	6400.00	13	2026-12-04
14	39	Казань	12	Books	3	8850.00	14	2026-12-05
15	46	Екатеринбург	1	Electronics	1	6490.00	15	2026-12-06
16	53	Новосибирск	5	Audio	2	23800.00	16	2026-12-07
17	60	Нижний Новгород	9	Home	3	20400.00	17	2026-12-08
19	14	Санкт-Петербург	2	Electronics	2	8580.00	19	2026-12-10
20	21	Казань	6	Audio	3	26250.00	20	2026-12-01
21	28	Екатеринбург	10	Home	1	18500.00	21	2026-12-02
22	35	Новосибирск	14	Accessories	2	9800.38	22	2026-12-03
23	42	Нижний Новгород	3	Electronics	3	74970.00	23	2026-12-04
24	49	Москва	7	Audio	1	5300.00	24	2026-12-05
25	56	Санкт-Петербург	11	Books	2	4900.00	25	2026-12-06
26	3	Казань	15	Accessories	3	4950.00	26	2026-12-07
27	10	Екатеринбург	4	Electronics	1	3850.00	27	2026-12-08
28	17	Новосибирск	8	Home	2	6400.00	28	2026-12-09
29	24	Нижний Новгород	12	Books	3	8850.00	29	2026-12-10
30	31	Москва	1	Electronics	1	6490.00	30	2026-12-01
31	38	Санкт-Петербург	5	Audio	2	23800.00	31	2026-12-02
32	45	Казань	9	Home	3	20400.00	32	2026-12-03
33	52	Екатеринбург	13	Books	1	2099.75	33	2026-12-04
34	59	Новосибирск	2	Electronics	2	8580.00	34	2026-12-05
35	6	Нижний Новгород	6	Audio	3	26250.00	35	2026-12-06
37	20	Санкт-Петербург	14	Accessories	2	9800.00	37	2026-12-08
38	27	Казань	3	Electronics	3	74970.00	38	2026-12-09
39	34	Екатеринбург	7	Audio	1	5300.00	39	2026-12-10
40	41	Новосибирск	11	Books	2	4900.00	40	2026-12-01
41	48	Нижний Новгород	15	Accessories	3	4950.00	41	2026-12-02
42	55	Москва	4	Electronics	1	3850.00	42	2026-12-03
43	2	Санкт-Петербург	8	Home	2	6400.00	43	2026-12-04
44	9	Казань	12	Books	3	8850.40	44	2026-12-05
45	16	Екатеринбург	1	Electronics	1	6490.00	45	2026-12-06
46	23	Новосибирск	5	Audio	2	23800.00	46	2026-12-07
47	30	Нижний Новгород	9	Home	3	20400.00	47	2026-12-08
48	37	Москва	13	Books	1	2100.00	48	2026-12-09
49	44	Санкт-Петербург	2	Electronics	2	8580.00	49	2026-12-10
50	51	Казань	6	Audio	3	26250.00	50	2026-12-01
51	58	Екатеринбург	10	Home	1	18500.00	51	2026-12-02
52	5	Новосибирск	14	Accessories	2	9800.00	52	2026-12-03
53	12	Нижний Новгород	3	Electronics	3	74970.00	53	2026-12-04
55	26	Санкт-Петербург	11	Books	2	4899.73	55	2026-12-06
56	33	Казань	15	Accessories	3	4950.00	56	2026-12-07
57	40	Екатеринбург	4	Electronics	1	3850.00	57	2026-12-08
58	47	Новосибирск	8	Home	2	6400.00	58	2026-12-09
59	54	Нижний Новгород	12	Books	3	8850.00	59	2026-12-10
60	1	Москва	1	Electronics	1	6490.00	60	2026-12-01
61	8	Санкт-Петербург	5	Audio	2	23800.00	61	2026-12-02
62	15	Казань	9	Home	3	20400.00	62	2026-12-03
63	22	Екатеринбург	13	Books	1	2100.00	63	2026-12-04
64	29	Новосибирск	2	Electronics	2	8580.00	64	2026-12-05
65	36	Нижний Новгород	6	Audio	3	26250.00	65	2026-12-06
66	43	Москва	10	Home	1	18500.00	66	2026-12-07
67	50	Санкт-Петербург	14	Accessories	2	9800.00	67	2026-12-08
68	57	Казань	3	Electronics	3	74970.00	68	2026-12-09
69	4	Екатеринбург	7	Audio	1	5300.00	69	2026-12-10
70	11	Казань	11	Books	2	4900.00	70	2026-12-01
71	18	Нижний Новгород	15	Accessories	3	4950.00	71	2026-12-02
73	32	Санкт-Петербург	8	Home	2	6400.00	73	2026-12-04
74	39	Казань	12	Books	3	8850.00	74	2026-12-05
75	46	Екатеринбург	1	Electronics	1	6490.00	75	2026-12-06
76	53	Новосибирск	5	Audio	2	23800.00	76	2026-12-07
77	60	Нижний Новгород	9	Home	3	20399.95	77	2026-12-08
78	7	Москва	13	Books	1	2100.00	78	2026-12-09
79	14	Санкт-Петербург	2	Electronics	2	8580.00	79	2026-12-10
80	21	Казань	6	Audio	3	26250.00	80	2026-12-01
81	28	Екатеринбург	10	Home	1	18500.00	81	2026-12-02
82	35	Новосибирск	14	Accessories	2	9800.00	82	2026-12-03
83	42	Нижний Новгород	3	Electronics	3	74970.00	83	2026-12-04
84	49	Москва	7	Audio	1	5300.00	84	2026-12-05
85	56	Санкт-Петербург	11	Books	2	4900.00	85	2026-12-06
86	3	Казань	15	Accessories	3	4950.00	86	2026-12-07
87	10	Екатеринбург	4	Electronics	1	3850.00	87	2026-12-08
88	17	Новосибирск	8	Home	2	6400.08	88	2026-12-09
89	24	Нижний Новгород	12	Books	3	8850.00	89	2026-12-10
91	38	Санкт-Петербург	5	Audio	2	23800.00	91	2026-12-02
92	45	Казань	9	Home	3	20400.00	92	2026-12-03
93	52	Екатеринбург	13	Books	1	2100.00	93	2026-12-04
94	59	Новосибирск	2	Electronics	2	8580.00	94	2026-12-05
95	6	Нижний Новгород	6	Audio	3	26250.00	95	2026-12-06
96	13	Москва	10	Home	1	18500.00	96	2026-12-07
97	20	Санкт-Петербург	14	Accessories	2	9800.00	97	2026-12-08
98	27	Казань	3	Electronics	3	74970.00	98	2026-12-09
99	34	Екатеринбург	7	Audio	1	5300.25	99	2026-12-10
100	41	Новосибирск	11	Books	2	4900.00	100	2026-12-01
101	48	Нижний Новгород	15	Accessories	3	4950.00	101	2026-12-02
102	55	Москва	4	Electronics	1	3850.00	102	2026-12-03
103	2	Санкт-Петербург	8	Home	2	6400.00	103	2026-12-04
104	9	Казань	12	Books	3	8850.00	104	2026-12-05
105	16	Екатеринбург	1	Electronics	1	6490.00	105	2026-12-06
106	23	Новосибирск	5	Audio	2	23800.00	106	2026-12-07
107	30	Нижний Новгород	9	Home	3	20400.00	107	2026-12-08
109	44	Санкт-Петербург	2	Electronics	2	8580.00	109	2026-12-10
110	51	Казань	6	Audio	3	26249.65	110	2026-12-01
111	58	Екатеринбург	10	Home	1	18500.00	111	2026-12-02
112	5	Новосибирск	14	Accessories	2	9800.00	112	2026-12-03
113	12	Нижний Новгород	3	Electronics	3	74970.00	113	2026-12-04
114	19	Москва	7	Audio	1	5300.00	114	2026-12-05
115	26	Санкт-Петербург	11	Books	2	4900.00	115	2026-12-06
116	33	Казань	15	Accessories	3	4950.00	116	2026-12-07
117	40	Екатеринбург	4	Electronics	1	3850.00	117	2026-12-08
118	47	Новосибирск	8	Home	2	6400.00	118	2026-12-09
119	54	Нижний Новгород	12	Books	3	8850.00	119	2026-12-10
120	1	Москва	1	Electronics	1	6490.00	120	2026-12-01
121	8	Санкт-Петербург	5	Audio	2	23800.25	121	2026-12-02
122	15	Казань	9	Home	3	20400.00	122	2026-12-03
123	22	Екатеринбург	13	Books	1	2100.00	123	2026-12-04
124	29	Новосибирск	2	Electronics	2	8580.00	124	2026-12-05
125	36	Нижний Новгород	6	Audio	3	26250.00	125	2026-12-06
127	50	Санкт-Петербург	14	Accessories	2	9800.00	127	2026-12-08
128	57	Казань	3	Electronics	3	74970.00	128	2026-12-09
129	4	Екатеринбург	7	Audio	1	5300.00	129	2026-12-10
130	11	Казань	11	Books	2	4900.00	130	2026-12-01
131	18	Нижний Новгород	15	Accessories	3	4950.00	131	2026-12-02
132	25	Москва	4	Electronics	1	3849.85	132	2026-12-03
133	32	Санкт-Петербург	8	Home	2	6400.00	133	2026-12-04
134	39	Казань	12	Books	3	8850.00	134	2026-12-05
135	46	Екатеринбург	1	Electronics	1	6490.00	135	2026-12-06
136	53	Новосибирск	5	Audio	2	23800.00	136	2026-12-07
137	60	Нижний Новгород	9	Home	3	20400.00	137	2026-12-08
138	7	Москва	13	Books	1	2100.00	138	2026-12-09
139	14	Санкт-Петербург	2	Electronics	2	8580.00	139	2026-12-10
140	21	Казань	6	Audio	3	26250.00	140	2026-12-01
141	28	Екатеринбург	10	Home	1	18500.00	141	2026-12-02
142	35	Новосибирск	14	Accessories	2	9800.00	142	2026-12-03
143	42	Нижний Новгород	3	Electronics	3	74970.33	143	2026-12-04
145	56	Санкт-Петербург	11	Books	2	4900.00	145	2026-12-06
146	3	Казань	15	Accessories	3	4950.00	146	2026-12-07
147	10	Екатеринбург	4	Electronics	1	3850.00	147	2026-12-08
148	17	Новосибирск	8	Home	2	6400.00	148	2026-12-09
149	24	Нижний Новгород	12	Books	3	8850.00	149	2026-12-10
150	31	Москва	1	Electronics	1	6490.00	150	2026-12-01
151	38	Санкт-Петербург	5	Audio	2	23800.00	151	2026-12-02
152	45	Казань	9	Home	3	20400.00	152	2026-12-03
153	52	Екатеринбург	13	Books	1	2100.00	153	2026-12-04
154	59	Новосибирск	2	Electronics	2	8580.30	154	2026-12-05
155	6	Нижний Новгород	6	Audio	3	26250.00	155	2026-12-06
156	13	Москва	10	Home	1	18500.00	156	2026-12-07
157	20	Санкт-Петербург	14	Accessories	2	9800.00	157	2026-12-08
158	27	Казань	3	Electronics	3	74970.00	158	2026-12-09
159	34	Екатеринбург	7	Audio	1	5300.00	159	2026-12-10
160	41	Новосибирск	11	Books	2	4900.00	160	2026-12-01
161	48	Нижний Новгород	15	Accessories	3	4950.00	161	2026-12-02
163	2	Санкт-Петербург	8	Home	2	6400.00	163	2026-12-04
164	9	Казань	12	Books	3	8850.00	164	2026-12-05
165	16	Екатеринбург	1	Electronics	1	6489.80	165	2026-12-06
166	23	Новосибирск	5	Audio	2	23800.00	166	2026-12-07
167	30	Нижний Новгород	9	Home	3	20400.00	167	2026-12-08
168	37	Москва	13	Books	1	2100.00	168	2026-12-09
169	44	Санкт-Петербург	2	Electronics	2	8580.00	169	2026-12-10
170	51	Казань	6	Audio	3	26250.00	170	2026-12-01
171	58	Екатеринбург	10	Home	1	18500.00	171	2026-12-02
172	5	Новосибирск	14	Accessories	2	9800.00	172	2026-12-03
173	12	Нижний Новгород	3	Electronics	3	74970.00	173	2026-12-04
174	19	Москва	7	Audio	1	5300.00	174	2026-12-05
175	26	Санкт-Петербург	11	Books	2	4900.00	175	2026-12-06
176	33	Казань	15	Accessories	3	4949.68	176	2026-12-07
177	40	Екатеринбург	4	Electronics	1	3850.00	177	2026-12-08
178	47	Новосибирск	8	Home	2	6400.00	178	2026-12-09
179	54	Нижний Новгород	12	Books	3	8850.00	179	2026-12-10
\.


--
-- Data for Name: mart_daily_revenue; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.mart_daily_revenue (rev_key, rev_date, category, orders_cnt, units_sold, total_revenue, avg_check) FROM stdin;
2026-12-04:Electronics	2026-12-04	Electronics	6	18	449820.33	74970.06
2026-12-05:Books	2026-12-05	Books	6	18	53100.40	8850.07
2026-12-08:Accessories	2026-12-08	Accessories	6	12	58800.00	9800.00
2026-12-09:Electronics	2026-12-09	Electronics	6	18	449820.00	74970.00
2026-12-04:Home	2026-12-04	Home	6	12	38400.00	6400.00
2026-12-05:Audio	2026-12-05	Audio	4	4	21200.00	5300.00
2026-12-09:Books	2026-12-09	Books	4	4	8400.00	2100.00
2026-12-01:Electronics	2026-12-01	Electronics	4	4	25960.00	6490.00
2026-12-09:Home	2026-12-09	Home	6	12	38400.08	6400.01
2026-12-01:Books	2026-12-01	Books	6	12	31250.00	5208.33
2026-12-10:Audio	2026-12-10	Audio	6	6	31800.25	5300.04
2026-12-06:Electronics	2026-12-06	Electronics	6	6	38939.80	6489.97
2026-12-06:Books	2026-12-06	Books	6	12	29399.73	4899.96
2026-12-02:Home	2026-12-02	Home	6	6	111000.00	18500.00
2026-12-08:Electronics	2026-12-08	Electronics	6	6	23100.00	3850.00
2026-12-07:Audio	2026-12-07	Audio	6	12	142800.00	23800.00
2026-12-03:Home	2026-12-03	Home	6	18	122400.00	20400.00
2026-12-02:Accessories	2026-12-02	Accessories	6	18	29699.68	4949.95
2026-12-03:Electronics	2026-12-03	Electronics	4	4	15399.85	3849.96
2026-12-03:Accessories	2026-12-03	Accessories	6	12	58800.38	9800.06
2026-12-08:Home	2026-12-08	Home	6	18	122399.95	20399.99
2026-12-01:Audio	2026-12-01	Audio	6	18	157499.65	26249.94
2026-12-10:Electronics	2026-12-10	Electronics	6	12	51480.00	8580.00
2026-12-04:Books	2026-12-04	Books	6	6	12599.75	2099.96
2026-12-10:Books	2026-12-10	Books	6	18	53100.00	8850.00
2026-12-02:Audio	2026-12-02	Audio	6	12	142800.25	23800.04
2026-12-05:Electronics	2026-12-05	Electronics	6	12	51480.30	8580.05
2026-12-06:Audio	2026-12-06	Audio	6	18	157500.00	26250.00
2026-12-07:Home	2026-12-07	Home	4	4	74000.00	18500.00
2026-12-07:Accessories	2026-12-07	Accessories	6	18	29699.68	4949.95
\.


--
-- Data for Name: raw_customers; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.raw_customers (customer_id, full_name, email, phone, city, registered_at) FROM stdin;
1	Иванов Алексей #1	user1@shopmail.ru	+79161000137	Москва	2026-10-01 10:00:00+03
2	Петрова Мария #2	user2@shopmail.ru	+79161000274	Санкт-Петербург	2026-10-01 11:00:00+03
3	Смирнов Дмитрий #3	user3@shopmail.ru	+79161000411	Казань	2026-10-01 12:00:00+03
4	Кузнецова Анна #4	user4@shopmail.ru	+79161000548	Екатеринбург	2026-10-01 13:00:00+03
5	Соколов Максим #5	user5@shopmail.ru	+79161000685	Новосибирск	2026-10-01 14:00:00+03
6	Попова Елена #6	user6@shopmail.ru	+79161000822	Нижний Новгород	2026-10-01 15:00:00+03
7	Лебедев Артём #7	user7@shopmail.ru	+79161000959	Москва	2026-10-01 16:00:00+03
8	Козлова Дарья #8	user8@shopmail.ru	+79161001096	Санкт-Петербург	2026-10-01 17:00:00+03
9	Новиков Иван #9	user9@shopmail.ru	+79161001233	Казань	2026-10-01 18:00:00+03
10	Морозова Ольга #10	user10@shopmail.ru	+79161001370	Екатеринбург	2026-10-01 19:00:00+03
12	Фёдорова Наталья #12	user12@shopmail.ru	+79161001644	Нижний Новгород	2026-10-01 21:00:00+03
13	Зайцев Кирилл #13	user13@shopmail.ru	+79161001781	Москва	2026-10-01 22:00:00+03
14	Павлова Виктория #14	user14@shopmail.ru	+79161001918	Санкт-Петербург	2026-10-01 23:00:00+03
15	Семёнов Никита #15	user15@shopmail.ru	+79161002055	Казань	2026-10-02 00:00:00+03
16	Иванов Алексей #16	user16@shopmail.ru	+79161002192	Екатеринбург	2026-10-02 01:00:00+03
17	Петрова Мария #17	user17@shopmail.ru	+79161002329	Новосибирск	2026-10-02 02:00:00+03
18	Смирнов Дмитрий #18	user18@shopmail.ru	+79161002466	Нижний Новгород	2026-10-02 03:00:00+03
19	Кузнецова Анна #19	user19@shopmail.ru	+79161002603	Москва	2026-10-02 04:00:00+03
20	Соколов Максим #20	user20@shopmail.ru	+79161002740	Санкт-Петербург	2026-10-02 05:00:00+03
21	Попова Елена #21	user21@shopmail.ru	+79161002877	Казань	2026-10-02 06:00:00+03
22	Лебедев Артём #22	user22@shopmail.ru	+79161003014	Екатеринбург	2026-10-02 07:00:00+03
23	Козлова Дарья #23	user23@shopmail.ru	+79161003151	Новосибирск	2026-10-02 08:00:00+03
24	Новиков Иван #24	user24@shopmail.ru	+79161003288	Нижний Новгород	2026-10-02 09:00:00+03
25	Морозова Ольга #25	user25@shopmail.ru	+79161003425	Москва	2026-10-02 10:00:00+03
26	Волков Сергей #26	user26@shopmail.ru	+79161003562	Санкт-Петербург	2026-10-02 11:00:00+03
27	Фёдорова Наталья #27	user27@shopmail.ru	+79161003699	Казань	2026-10-02 12:00:00+03
28	Зайцев Кирилл #28	user28@shopmail.ru	+79161003836	Екатеринбург	2026-10-02 13:00:00+03
29	Павлова Виктория #29	user29@shopmail.ru	+79161003973	Новосибирск	2026-10-02 14:00:00+03
30	Семёнов Никита #30	user30@shopmail.ru	+79161004110	Нижний Новгород	2026-10-02 15:00:00+03
31	Иванов Алексей #31	user31@shopmail.ru	+79161004247	Москва	2026-10-02 16:00:00+03
32	Петрова Мария #32	user32@shopmail.ru	+79161004384	Санкт-Петербург	2026-10-02 17:00:00+03
33	Смирнов Дмитрий #33	user33@shopmail.ru	+79161004521	Казань	2026-10-02 18:00:00+03
34	Кузнецова Анна #34	user34@shopmail.ru	+79161004658	Екатеринбург	2026-10-02 19:00:00+03
35	Соколов Максим #35	user35@shopmail.ru	+79161004795	Новосибирск	2026-10-02 20:00:00+03
36	Попова Елена #36	user36@shopmail.ru	+79161004932	Нижний Новгород	2026-10-02 21:00:00+03
37	Лебедев Артём #37	user37@shopmail.ru	+79161005069	Москва	2026-10-02 22:00:00+03
38	Козлова Дарья #38	user38@shopmail.ru	+79161005206	Санкт-Петербург	2026-10-02 23:00:00+03
39	Новиков Иван #39	user39@shopmail.ru	+79161005343	Казань	2026-10-03 00:00:00+03
40	Морозова Ольга #40	user40@shopmail.ru	+79161005480	Екатеринбург	2026-10-03 01:00:00+03
41	Волков Сергей #41	user41@shopmail.ru	+79161005617	Новосибирск	2026-10-03 02:00:00+03
42	Фёдорова Наталья #42	user42@shopmail.ru	+79161005754	Нижний Новгород	2026-10-03 03:00:00+03
43	Зайцев Кирилл #43	user43@shopmail.ru	+79161005891	Москва	2026-10-03 04:00:00+03
44	Павлова Виктория #44	user44@shopmail.ru	+79161006028	Санкт-Петербург	2026-10-03 05:00:00+03
45	Семёнов Никита #45	user45@shopmail.ru	+79161006165	Казань	2026-10-03 06:00:00+03
46	Иванов Алексей #46	user46@shopmail.ru	+79161006302	Екатеринбург	2026-10-03 07:00:00+03
47	Петрова Мария #47	user47@shopmail.ru	+79161006439	Новосибирск	2026-10-03 08:00:00+03
48	Смирнов Дмитрий #48	user48@shopmail.ru	+79161006576	Нижний Новгород	2026-10-03 09:00:00+03
49	Кузнецова Анна #49	user49@shopmail.ru	+79161006713	Москва	2026-10-03 10:00:00+03
50	Соколов Максим #50	user50@shopmail.ru	+79161006850	Санкт-Петербург	2026-10-03 11:00:00+03
51	Попова Елена #51	user51@shopmail.ru	+79161006987	Казань	2026-10-03 12:00:00+03
52	Лебедев Артём #52	user52@shopmail.ru	+79161007124	Екатеринбург	2026-10-03 13:00:00+03
53	Козлова Дарья #53	user53@shopmail.ru	+79161007261	Новосибирск	2026-10-03 14:00:00+03
54	Новиков Иван #54	user54@shopmail.ru	+79161007398	Нижний Новгород	2026-10-03 15:00:00+03
55	Морозова Ольга #55	user55@shopmail.ru	+79161007535	Москва	2026-10-03 16:00:00+03
56	Волков Сергей #56	user56@shopmail.ru	+79161007672	Санкт-Петербург	2026-10-03 17:00:00+03
57	Фёдорова Наталья #57	user57@shopmail.ru	+79161007809	Казань	2026-10-03 18:00:00+03
58	Зайцев Кирилл #58	user58@shopmail.ru	+79161007946	Екатеринбург	2026-10-03 19:00:00+03
59	Павлова Виктория #59	user59@shopmail.ru	+79161008083	Новосибирск	2026-10-03 20:00:00+03
60	Семёнов Никита #60	user60@shopmail.ru	+79161008220	Нижний Новгород	2026-10-03 21:00:00+03
11	Волков Сергей #11	user11@shopmail.ru	+79161001507	Казань	2026-10-01 20:00:00+03
\.


--
-- Data for Name: raw_orders; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.raw_orders (order_id, customer_id, product_id, quantity, order_status, order_date) FROM stdin;
1	8	5	2	completed	2026-12-02
2	15	9	3	completed	2026-12-03
3	22	13	1	completed	2026-12-04
4	29	2	2	completed	2026-12-05
5	36	6	3	completed	2026-12-06
6	43	10	1	completed	2026-12-07
7	50	14	2	completed	2026-12-08
8	57	3	3	completed	2026-12-09
9	4	7	1	completed	2026-12-10
10	11	11	2	completed	2026-12-01
11	18	15	3	completed	2026-12-02
12	25	4	1	completed	2026-12-03
13	32	8	2	completed	2026-12-04
14	39	12	3	completed	2026-12-05
15	46	1	1	completed	2026-12-06
16	53	5	2	completed	2026-12-07
17	60	9	3	completed	2026-12-08
18	7	13	1	cancelled	2026-12-09
19	14	2	2	completed	2026-12-10
20	21	6	3	completed	2026-12-01
21	28	10	1	completed	2026-12-02
22	35	14	2	completed	2026-12-03
23	42	3	3	completed	2026-12-04
24	49	7	1	completed	2026-12-05
25	56	11	2	completed	2026-12-06
26	3	15	3	completed	2026-12-07
27	10	4	1	completed	2026-12-08
28	17	8	2	completed	2026-12-09
29	24	12	3	completed	2026-12-10
30	31	1	1	completed	2026-12-01
31	38	5	2	completed	2026-12-02
32	45	9	3	completed	2026-12-03
33	52	13	1	completed	2026-12-04
34	59	2	2	completed	2026-12-05
35	6	6	3	completed	2026-12-06
36	13	10	1	cancelled	2026-12-07
37	20	14	2	completed	2026-12-08
38	27	3	3	completed	2026-12-09
39	34	7	1	completed	2026-12-10
40	41	11	2	completed	2026-12-01
41	48	15	3	completed	2026-12-02
42	55	4	1	completed	2026-12-03
43	2	8	2	completed	2026-12-04
44	9	12	3	completed	2026-12-05
45	16	1	1	completed	2026-12-06
46	23	5	2	completed	2026-12-07
47	30	9	3	completed	2026-12-08
48	37	13	1	completed	2026-12-09
49	44	2	2	completed	2026-12-10
50	51	6	3	completed	2026-12-01
51	58	10	1	completed	2026-12-02
52	5	14	2	completed	2026-12-03
53	12	3	3	completed	2026-12-04
54	19	7	1	cancelled	2026-12-05
55	26	11	2	completed	2026-12-06
56	33	15	3	completed	2026-12-07
57	40	4	1	completed	2026-12-08
58	47	8	2	completed	2026-12-09
59	54	12	3	completed	2026-12-10
60	1	1	1	completed	2026-12-01
61	8	5	2	completed	2026-12-02
62	15	9	3	completed	2026-12-03
63	22	13	1	completed	2026-12-04
64	29	2	2	completed	2026-12-05
65	36	6	3	completed	2026-12-06
66	43	10	1	completed	2026-12-07
67	50	14	2	completed	2026-12-08
68	57	3	3	completed	2026-12-09
69	4	7	1	completed	2026-12-10
70	11	11	2	completed	2026-12-01
71	18	15	3	completed	2026-12-02
72	25	4	1	cancelled	2026-12-03
73	32	8	2	completed	2026-12-04
74	39	12	3	completed	2026-12-05
75	46	1	1	completed	2026-12-06
76	53	5	2	completed	2026-12-07
77	60	9	3	completed	2026-12-08
78	7	13	1	completed	2026-12-09
79	14	2	2	completed	2026-12-10
80	21	6	3	completed	2026-12-01
81	28	10	1	completed	2026-12-02
82	35	14	2	completed	2026-12-03
83	42	3	3	completed	2026-12-04
84	49	7	1	completed	2026-12-05
85	56	11	2	completed	2026-12-06
86	3	15	3	completed	2026-12-07
87	10	4	1	completed	2026-12-08
88	17	8	2	completed	2026-12-09
89	24	12	3	completed	2026-12-10
90	31	1	1	cancelled	2026-12-01
91	38	5	2	completed	2026-12-02
92	45	9	3	completed	2026-12-03
93	52	13	1	completed	2026-12-04
94	59	2	2	completed	2026-12-05
95	6	6	3	completed	2026-12-06
96	13	10	1	completed	2026-12-07
97	20	14	2	completed	2026-12-08
98	27	3	3	completed	2026-12-09
99	34	7	1	completed	2026-12-10
100	41	11	2	completed	2026-12-01
101	48	15	3	completed	2026-12-02
102	55	4	1	completed	2026-12-03
103	2	8	2	completed	2026-12-04
104	9	12	3	completed	2026-12-05
105	16	1	1	completed	2026-12-06
106	23	5	2	completed	2026-12-07
107	30	9	3	completed	2026-12-08
108	37	13	1	cancelled	2026-12-09
109	44	2	2	completed	2026-12-10
110	51	6	3	completed	2026-12-01
111	58	10	1	completed	2026-12-02
112	5	14	2	completed	2026-12-03
113	12	3	3	completed	2026-12-04
114	19	7	1	completed	2026-12-05
115	26	11	2	completed	2026-12-06
116	33	15	3	completed	2026-12-07
117	40	4	1	completed	2026-12-08
118	47	8	2	completed	2026-12-09
119	54	12	3	completed	2026-12-10
120	1	1	1	completed	2026-12-01
121	8	5	2	completed	2026-12-02
122	15	9	3	completed	2026-12-03
123	22	13	1	completed	2026-12-04
124	29	2	2	completed	2026-12-05
125	36	6	3	completed	2026-12-06
126	43	10	1	cancelled	2026-12-07
127	50	14	2	completed	2026-12-08
128	57	3	3	completed	2026-12-09
129	4	7	1	completed	2026-12-10
130	11	11	2	completed	2026-12-01
131	18	15	3	completed	2026-12-02
132	25	4	1	completed	2026-12-03
133	32	8	2	completed	2026-12-04
134	39	12	3	completed	2026-12-05
135	46	1	1	completed	2026-12-06
136	53	5	2	completed	2026-12-07
137	60	9	3	completed	2026-12-08
138	7	13	1	completed	2026-12-09
139	14	2	2	completed	2026-12-10
140	21	6	3	completed	2026-12-01
141	28	10	1	completed	2026-12-02
142	35	14	2	completed	2026-12-03
143	42	3	3	completed	2026-12-04
144	49	7	1	cancelled	2026-12-05
145	56	11	2	completed	2026-12-06
146	3	15	3	completed	2026-12-07
147	10	4	1	completed	2026-12-08
148	17	8	2	completed	2026-12-09
149	24	12	3	completed	2026-12-10
150	31	1	1	completed	2026-12-01
151	38	5	2	completed	2026-12-02
152	45	9	3	completed	2026-12-03
153	52	13	1	completed	2026-12-04
154	59	2	2	completed	2026-12-05
155	6	6	3	completed	2026-12-06
156	13	10	1	completed	2026-12-07
157	20	14	2	completed	2026-12-08
158	27	3	3	completed	2026-12-09
159	34	7	1	completed	2026-12-10
160	41	11	2	completed	2026-12-01
161	48	15	3	completed	2026-12-02
162	55	4	1	cancelled	2026-12-03
163	2	8	2	completed	2026-12-04
164	9	12	3	completed	2026-12-05
165	16	1	1	completed	2026-12-06
166	23	5	2	completed	2026-12-07
167	30	9	3	completed	2026-12-08
168	37	13	1	completed	2026-12-09
169	44	2	2	completed	2026-12-10
170	51	6	3	completed	2026-12-01
171	58	10	1	completed	2026-12-02
172	5	14	2	completed	2026-12-03
173	12	3	3	completed	2026-12-04
174	19	7	1	completed	2026-12-05
175	26	11	2	completed	2026-12-06
176	33	15	3	completed	2026-12-07
177	40	4	1	completed	2026-12-08
178	47	8	2	completed	2026-12-09
179	54	12	3	completed	2026-12-10
180	1	1	1	cancelled	2026-12-01
181	5	3	1	completed	2026-12-11
\.


--
-- Data for Name: raw_payments; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.raw_payments (payment_id, order_id, amount, currency, payment_method, payment_status, paid_at) FROM stdin;
1	1	23800.00	RUB	sbp	captured	2026-12-02 11:01:00+03
2	2	20400.00	RUB	apple_pay	captured	2026-12-03 11:02:00+03
3	3	2100.00	RUB	mir_pay	captured	2026-12-04 11:03:00+03
4	4	8580.00	RUB	card	captured	2026-12-05 11:04:00+03
5	5	26250.00	RUB	sbp	captured	2026-12-06 11:05:00+03
6	6	18500.00	RUB	apple_pay	captured	2026-12-07 11:06:00+03
7	7	9800.00	RUB	mir_pay	captured	2026-12-08 11:07:00+03
8	8	74970.00	RUB	card	captured	2026-12-09 11:08:00+03
9	9	5300.00	RUB	sbp	captured	2026-12-10 11:09:00+03
11	11	53.51	USD	mir_pay	captured	2026-12-02 11:11:00+03
12	12	3850.00	RUB	card	captured	2026-12-03 11:12:00+03
13	13	6400.00	RUB	sbp	captured	2026-12-04 11:13:00+03
14	14	8850.00	RUB	apple_pay	captured	2026-12-05 11:14:00+03
15	15	6490.00	RUB	mir_pay	captured	2026-12-06 11:15:00+03
16	16	23800.00	RUB	card	captured	2026-12-07 11:16:00+03
17	17	204.00	EUR	sbp	captured	2026-12-08 11:17:00+03
18	18	2100.00	RUB	apple_pay	refunded	2026-12-09 11:18:00+03
19	19	8580.00	RUB	mir_pay	captured	2026-12-10 11:19:00+03
20	20	26250.00	RUB	card	captured	2026-12-01 11:20:00+03
21	21	18500.00	RUB	sbp	captured	2026-12-02 11:21:00+03
22	22	105.95	USD	apple_pay	captured	2026-12-03 11:22:00+03
23	23	74970.00	RUB	mir_pay	captured	2026-12-04 11:23:00+03
24	24	5300.00	RUB	card	captured	2026-12-05 11:24:00+03
25	25	4900.00	RUB	sbp	captured	2026-12-06 11:25:00+03
26	26	4950.00	RUB	apple_pay	captured	2026-12-07 11:26:00+03
27	27	3850.00	RUB	mir_pay	captured	2026-12-08 11:27:00+03
28	28	6400.00	RUB	card	captured	2026-12-09 11:28:00+03
29	29	8850.00	RUB	sbp	captured	2026-12-10 11:29:00+03
30	30	6490.00	RUB	apple_pay	captured	2026-12-01 11:30:00+03
31	31	23800.00	RUB	mir_pay	captured	2026-12-02 11:31:00+03
32	32	20400.00	RUB	card	captured	2026-12-03 11:32:00+03
33	33	22.70	USD	sbp	captured	2026-12-04 11:33:00+03
34	34	85.80	EUR	apple_pay	captured	2026-12-05 11:34:00+03
35	35	26250.00	RUB	mir_pay	captured	2026-12-06 11:35:00+03
36	36	18500.00	RUB	card	refunded	2026-12-07 11:36:00+03
37	37	9800.00	RUB	sbp	captured	2026-12-08 11:37:00+03
38	38	74970.00	RUB	apple_pay	captured	2026-12-09 11:38:00+03
39	39	5300.00	RUB	mir_pay	captured	2026-12-10 11:39:00+03
40	40	4900.00	RUB	card	captured	2026-12-01 11:40:00+03
41	41	4950.00	RUB	sbp	captured	2026-12-02 11:41:00+03
42	42	3850.00	RUB	apple_pay	captured	2026-12-03 11:42:00+03
43	43	6400.00	RUB	mir_pay	captured	2026-12-04 11:43:00+03
44	44	95.68	USD	card	captured	2026-12-05 11:44:00+03
45	45	6490.00	RUB	sbp	captured	2026-12-06 11:45:00+03
46	46	23800.00	RUB	apple_pay	captured	2026-12-07 11:46:00+03
47	47	20400.00	RUB	mir_pay	captured	2026-12-08 11:47:00+03
48	48	2100.00	RUB	card	captured	2026-12-09 11:48:00+03
49	49	8580.00	RUB	sbp	captured	2026-12-10 11:49:00+03
50	50	26250.00	RUB	apple_pay	captured	2026-12-01 11:50:00+03
51	51	185.00	EUR	mir_pay	captured	2026-12-02 11:51:00+03
52	52	9800.00	RUB	card	captured	2026-12-03 11:52:00+03
53	53	74970.00	RUB	sbp	captured	2026-12-04 11:53:00+03
54	54	5300.00	RUB	apple_pay	refunded	2026-12-05 11:54:00+03
55	55	52.97	USD	mir_pay	captured	2026-12-06 11:55:00+03
56	56	4950.00	RUB	card	captured	2026-12-07 11:56:00+03
57	57	3850.00	RUB	sbp	captured	2026-12-08 11:57:00+03
58	58	6400.00	RUB	apple_pay	captured	2026-12-09 11:58:00+03
59	59	8850.00	RUB	mir_pay	captured	2026-12-10 11:59:00+03
60	60	6490.00	RUB	card	captured	2026-12-01 12:00:00+03
61	61	23800.00	RUB	sbp	captured	2026-12-02 12:01:00+03
62	62	20400.00	RUB	apple_pay	captured	2026-12-03 12:02:00+03
63	63	2100.00	RUB	mir_pay	captured	2026-12-04 12:03:00+03
64	64	8580.00	RUB	card	captured	2026-12-05 12:04:00+03
65	65	26250.00	RUB	sbp	captured	2026-12-06 12:05:00+03
66	66	200.00	USD	apple_pay	captured	2026-12-07 12:06:00+03
67	67	9800.00	RUB	mir_pay	captured	2026-12-08 12:07:00+03
68	68	749.70	EUR	card	captured	2026-12-09 12:08:00+03
69	69	5300.00	RUB	sbp	captured	2026-12-10 12:09:00+03
70	70	4900.00	RUB	apple_pay	captured	2026-12-01 12:10:00+03
71	71	4950.00	RUB	mir_pay	captured	2026-12-02 12:11:00+03
72	72	3850.00	RUB	card	refunded	2026-12-03 12:12:00+03
73	73	6400.00	RUB	sbp	captured	2026-12-04 12:13:00+03
74	74	8850.00	RUB	apple_pay	captured	2026-12-05 12:14:00+03
75	75	6490.00	RUB	mir_pay	captured	2026-12-06 12:15:00+03
76	76	23800.00	RUB	card	captured	2026-12-07 12:16:00+03
77	77	220.54	USD	sbp	captured	2026-12-08 12:17:00+03
78	78	2100.00	RUB	apple_pay	captured	2026-12-09 12:18:00+03
79	79	8580.00	RUB	mir_pay	captured	2026-12-10 12:19:00+03
80	80	26250.00	RUB	card	captured	2026-12-01 12:20:00+03
81	81	18500.00	RUB	sbp	captured	2026-12-02 12:21:00+03
82	82	9800.00	RUB	apple_pay	captured	2026-12-03 12:22:00+03
83	83	74970.00	RUB	mir_pay	captured	2026-12-04 12:23:00+03
84	84	5300.00	RUB	card	captured	2026-12-05 12:24:00+03
85	85	49.00	EUR	sbp	captured	2026-12-06 12:25:00+03
86	86	4950.00	RUB	apple_pay	captured	2026-12-07 12:26:00+03
87	87	3850.00	RUB	mir_pay	captured	2026-12-08 12:27:00+03
88	88	69.19	USD	card	captured	2026-12-09 12:28:00+03
89	89	8850.00	RUB	sbp	captured	2026-12-10 12:29:00+03
90	90	6490.00	RUB	apple_pay	refunded	2026-12-01 12:30:00+03
91	91	23800.00	RUB	mir_pay	captured	2026-12-02 12:31:00+03
92	92	20400.00	RUB	card	captured	2026-12-03 12:32:00+03
93	93	2100.00	RUB	sbp	captured	2026-12-04 12:33:00+03
94	94	8580.00	RUB	apple_pay	captured	2026-12-05 12:34:00+03
95	95	26250.00	RUB	mir_pay	captured	2026-12-06 12:35:00+03
96	96	18500.00	RUB	card	captured	2026-12-07 12:36:00+03
97	97	9800.00	RUB	sbp	captured	2026-12-08 12:37:00+03
98	98	74970.00	RUB	apple_pay	captured	2026-12-09 12:38:00+03
99	99	57.30	USD	mir_pay	captured	2026-12-10 12:39:00+03
100	100	4900.00	RUB	card	captured	2026-12-01 12:40:00+03
101	101	4950.00	RUB	sbp	captured	2026-12-02 12:41:00+03
102	102	38.50	EUR	apple_pay	captured	2026-12-03 12:42:00+03
103	103	6400.00	RUB	mir_pay	captured	2026-12-04 12:43:00+03
104	104	8850.00	RUB	card	captured	2026-12-05 12:44:00+03
105	105	6490.00	RUB	sbp	captured	2026-12-06 12:45:00+03
106	106	23800.00	RUB	apple_pay	captured	2026-12-07 12:46:00+03
107	107	20400.00	RUB	mir_pay	captured	2026-12-08 12:47:00+03
108	108	2100.00	RUB	card	refunded	2026-12-09 12:48:00+03
109	109	8580.00	RUB	sbp	captured	2026-12-10 12:49:00+03
110	110	283.78	USD	apple_pay	captured	2026-12-01 12:50:00+03
111	111	18500.00	RUB	mir_pay	captured	2026-12-02 12:51:00+03
112	112	9800.00	RUB	card	captured	2026-12-03 12:52:00+03
113	113	74970.00	RUB	sbp	captured	2026-12-04 12:53:00+03
114	114	5300.00	RUB	apple_pay	captured	2026-12-05 12:54:00+03
115	115	4900.00	RUB	mir_pay	captured	2026-12-06 12:55:00+03
116	116	4950.00	RUB	card	captured	2026-12-07 12:56:00+03
117	117	3850.00	RUB	sbp	captured	2026-12-08 12:57:00+03
118	118	6400.00	RUB	apple_pay	captured	2026-12-09 12:58:00+03
119	119	88.50	EUR	mir_pay	captured	2026-12-10 12:59:00+03
120	120	6490.00	RUB	card	captured	2026-12-01 13:00:00+03
121	121	257.30	USD	sbp	captured	2026-12-02 13:01:00+03
122	122	20400.00	RUB	apple_pay	captured	2026-12-03 13:02:00+03
123	123	2100.00	RUB	mir_pay	captured	2026-12-04 13:03:00+03
124	124	8580.00	RUB	card	captured	2026-12-05 13:04:00+03
125	125	26250.00	RUB	sbp	captured	2026-12-06 13:05:00+03
126	126	18500.00	RUB	apple_pay	refunded	2026-12-07 13:06:00+03
127	127	9800.00	RUB	mir_pay	captured	2026-12-08 13:07:00+03
128	128	74970.00	RUB	card	captured	2026-12-09 13:08:00+03
129	129	5300.00	RUB	sbp	captured	2026-12-10 13:09:00+03
130	130	4900.00	RUB	apple_pay	captured	2026-12-01 13:10:00+03
131	131	4950.00	RUB	mir_pay	captured	2026-12-02 13:11:00+03
132	132	41.62	USD	card	captured	2026-12-03 13:12:00+03
133	133	6400.00	RUB	sbp	captured	2026-12-04 13:13:00+03
134	134	8850.00	RUB	apple_pay	captured	2026-12-05 13:14:00+03
135	135	6490.00	RUB	mir_pay	captured	2026-12-06 13:15:00+03
136	136	238.00	EUR	card	captured	2026-12-07 13:16:00+03
137	137	20400.00	RUB	sbp	captured	2026-12-08 13:17:00+03
138	138	2100.00	RUB	apple_pay	captured	2026-12-09 13:18:00+03
139	139	8580.00	RUB	mir_pay	captured	2026-12-10 13:19:00+03
140	140	26250.00	RUB	card	captured	2026-12-01 13:20:00+03
141	141	18500.00	RUB	sbp	captured	2026-12-02 13:21:00+03
142	142	9800.00	RUB	apple_pay	captured	2026-12-03 13:22:00+03
143	143	810.49	USD	mir_pay	captured	2026-12-04 13:23:00+03
144	144	5300.00	RUB	card	refunded	2026-12-05 13:24:00+03
145	145	4900.00	RUB	sbp	captured	2026-12-06 13:25:00+03
146	146	4950.00	RUB	apple_pay	captured	2026-12-07 13:26:00+03
147	147	3850.00	RUB	mir_pay	captured	2026-12-08 13:27:00+03
148	148	6400.00	RUB	card	captured	2026-12-09 13:28:00+03
149	149	8850.00	RUB	sbp	captured	2026-12-10 13:29:00+03
150	150	6490.00	RUB	apple_pay	captured	2026-12-01 13:30:00+03
151	151	23800.00	RUB	mir_pay	captured	2026-12-02 13:31:00+03
152	152	20400.00	RUB	card	captured	2026-12-03 13:32:00+03
153	153	21.00	EUR	sbp	captured	2026-12-04 13:33:00+03
154	154	92.76	USD	apple_pay	captured	2026-12-05 13:34:00+03
155	155	26250.00	RUB	mir_pay	captured	2026-12-06 13:35:00+03
156	156	18500.00	RUB	card	captured	2026-12-07 13:36:00+03
157	157	9800.00	RUB	sbp	captured	2026-12-08 13:37:00+03
158	158	74970.00	RUB	apple_pay	captured	2026-12-09 13:38:00+03
159	159	5300.00	RUB	mir_pay	captured	2026-12-10 13:39:00+03
160	160	4900.00	RUB	card	captured	2026-12-01 13:40:00+03
161	161	4950.00	RUB	sbp	captured	2026-12-02 13:41:00+03
162	162	3850.00	RUB	apple_pay	refunded	2026-12-03 13:42:00+03
163	163	6400.00	RUB	mir_pay	captured	2026-12-04 13:43:00+03
164	164	8850.00	RUB	card	captured	2026-12-05 13:44:00+03
165	165	70.16	USD	sbp	captured	2026-12-06 13:45:00+03
166	166	23800.00	RUB	apple_pay	captured	2026-12-07 13:46:00+03
167	167	20400.00	RUB	mir_pay	captured	2026-12-08 13:47:00+03
168	168	2100.00	RUB	card	captured	2026-12-09 13:48:00+03
169	169	8580.00	RUB	sbp	captured	2026-12-10 13:49:00+03
170	170	262.50	EUR	apple_pay	captured	2026-12-01 13:50:00+03
171	171	18500.00	RUB	mir_pay	captured	2026-12-02 13:51:00+03
172	172	9800.00	RUB	card	captured	2026-12-03 13:52:00+03
173	173	74970.00	RUB	sbp	captured	2026-12-04 13:53:00+03
174	174	5300.00	RUB	apple_pay	captured	2026-12-05 13:54:00+03
175	175	4900.00	RUB	mir_pay	captured	2026-12-06 13:55:00+03
176	176	53.51	USD	card	captured	2026-12-07 13:56:00+03
177	177	3850.00	RUB	sbp	captured	2026-12-08 13:57:00+03
178	178	6400.00	RUB	apple_pay	captured	2026-12-09 13:58:00+03
179	179	8850.00	RUB	mir_pay	captured	2026-12-10 13:59:00+03
180	180	6490.00	RUB	card	refunded	2026-12-01 11:00:00+03
10	10	6750.00	RUB	apple_pay	captured	2026-12-01 11:10:00+03
\.


--
-- Data for Name: raw_products; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.raw_products (product_id, sku, product_name, category, unit_price) FROM stdin;
1	EL-101	Механическая клавиатура K87	Electronics	6490.00
2	EL-102	Беспроводная мышь Pro X	Electronics	4290.00
3	EL-103	Монитор 27" IPS 144Hz	Electronics	24990.00
4	EL-104	USB-C док-станция 8-в-1	Electronics	3850.00
5	AU-201	Наушники Studio ANC	Audio	11900.00
6	AU-202	Конденсаторный микрофон PodMic	Audio	8750.00
7	AU-203	Портативная колонка BassGo	Audio	5300.00
8	HM-301	Умная настольная лампа LED	Home	3200.00
9	HM-302	Увлажнитель воздуха MistPro	Home	6800.00
10	HM-303	Кофеварка рожковая Barista	Home	18500.00
11	BK-401	PostgreSQL 18 изнутри (книга)	Books	2450.00
12	BK-402	Проектирование Data-Intensive	Books	2950.00
13	BK-403	Архитектура современных DWH	Books	2100.00
14	AC-501	Рюкзак для ноутбука 16"	Accessories	4900.00
15	AC-502	Коврик XXL Control	Accessories	1650.00
\.


--
-- Data for Name: stg_customers; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.stg_customers (customer_id, full_name, email_masked, phone_masked, city, registered_at) FROM stdin;
1	Иванов Алексей #1	u***@shopmail.ru	+7916***37	Москва	2026-10-01 10:00:00+03
2	Петрова Мария #2	u***@shopmail.ru	+7916***74	Санкт-Петербург	2026-10-01 11:00:00+03
3	Смирнов Дмитрий #3	u***@shopmail.ru	+7916***11	Казань	2026-10-01 12:00:00+03
4	Кузнецова Анна #4	u***@shopmail.ru	+7916***48	Екатеринбург	2026-10-01 13:00:00+03
5	Соколов Максим #5	u***@shopmail.ru	+7916***85	Новосибирск	2026-10-01 14:00:00+03
6	Попова Елена #6	u***@shopmail.ru	+7916***22	Нижний Новгород	2026-10-01 15:00:00+03
7	Лебедев Артём #7	u***@shopmail.ru	+7916***59	Москва	2026-10-01 16:00:00+03
8	Козлова Дарья #8	u***@shopmail.ru	+7916***96	Санкт-Петербург	2026-10-01 17:00:00+03
9	Новиков Иван #9	u***@shopmail.ru	+7916***33	Казань	2026-10-01 18:00:00+03
10	Морозова Ольга #10	u***@shopmail.ru	+7916***70	Екатеринбург	2026-10-01 19:00:00+03
12	Фёдорова Наталья #12	u***@shopmail.ru	+7916***44	Нижний Новгород	2026-10-01 21:00:00+03
13	Зайцев Кирилл #13	u***@shopmail.ru	+7916***81	Москва	2026-10-01 22:00:00+03
14	Павлова Виктория #14	u***@shopmail.ru	+7916***18	Санкт-Петербург	2026-10-01 23:00:00+03
15	Семёнов Никита #15	u***@shopmail.ru	+7916***55	Казань	2026-10-02 00:00:00+03
16	Иванов Алексей #16	u***@shopmail.ru	+7916***92	Екатеринбург	2026-10-02 01:00:00+03
17	Петрова Мария #17	u***@shopmail.ru	+7916***29	Новосибирск	2026-10-02 02:00:00+03
18	Смирнов Дмитрий #18	u***@shopmail.ru	+7916***66	Нижний Новгород	2026-10-02 03:00:00+03
19	Кузнецова Анна #19	u***@shopmail.ru	+7916***03	Москва	2026-10-02 04:00:00+03
20	Соколов Максим #20	u***@shopmail.ru	+7916***40	Санкт-Петербург	2026-10-02 05:00:00+03
21	Попова Елена #21	u***@shopmail.ru	+7916***77	Казань	2026-10-02 06:00:00+03
22	Лебедев Артём #22	u***@shopmail.ru	+7916***14	Екатеринбург	2026-10-02 07:00:00+03
23	Козлова Дарья #23	u***@shopmail.ru	+7916***51	Новосибирск	2026-10-02 08:00:00+03
24	Новиков Иван #24	u***@shopmail.ru	+7916***88	Нижний Новгород	2026-10-02 09:00:00+03
25	Морозова Ольга #25	u***@shopmail.ru	+7916***25	Москва	2026-10-02 10:00:00+03
26	Волков Сергей #26	u***@shopmail.ru	+7916***62	Санкт-Петербург	2026-10-02 11:00:00+03
27	Фёдорова Наталья #27	u***@shopmail.ru	+7916***99	Казань	2026-10-02 12:00:00+03
28	Зайцев Кирилл #28	u***@shopmail.ru	+7916***36	Екатеринбург	2026-10-02 13:00:00+03
29	Павлова Виктория #29	u***@shopmail.ru	+7916***73	Новосибирск	2026-10-02 14:00:00+03
30	Семёнов Никита #30	u***@shopmail.ru	+7916***10	Нижний Новгород	2026-10-02 15:00:00+03
31	Иванов Алексей #31	u***@shopmail.ru	+7916***47	Москва	2026-10-02 16:00:00+03
32	Петрова Мария #32	u***@shopmail.ru	+7916***84	Санкт-Петербург	2026-10-02 17:00:00+03
33	Смирнов Дмитрий #33	u***@shopmail.ru	+7916***21	Казань	2026-10-02 18:00:00+03
34	Кузнецова Анна #34	u***@shopmail.ru	+7916***58	Екатеринбург	2026-10-02 19:00:00+03
35	Соколов Максим #35	u***@shopmail.ru	+7916***95	Новосибирск	2026-10-02 20:00:00+03
36	Попова Елена #36	u***@shopmail.ru	+7916***32	Нижний Новгород	2026-10-02 21:00:00+03
37	Лебедев Артём #37	u***@shopmail.ru	+7916***69	Москва	2026-10-02 22:00:00+03
38	Козлова Дарья #38	u***@shopmail.ru	+7916***06	Санкт-Петербург	2026-10-02 23:00:00+03
39	Новиков Иван #39	u***@shopmail.ru	+7916***43	Казань	2026-10-03 00:00:00+03
40	Морозова Ольга #40	u***@shopmail.ru	+7916***80	Екатеринбург	2026-10-03 01:00:00+03
41	Волков Сергей #41	u***@shopmail.ru	+7916***17	Новосибирск	2026-10-03 02:00:00+03
42	Фёдорова Наталья #42	u***@shopmail.ru	+7916***54	Нижний Новгород	2026-10-03 03:00:00+03
43	Зайцев Кирилл #43	u***@shopmail.ru	+7916***91	Москва	2026-10-03 04:00:00+03
44	Павлова Виктория #44	u***@shopmail.ru	+7916***28	Санкт-Петербург	2026-10-03 05:00:00+03
45	Семёнов Никита #45	u***@shopmail.ru	+7916***65	Казань	2026-10-03 06:00:00+03
46	Иванов Алексей #46	u***@shopmail.ru	+7916***02	Екатеринбург	2026-10-03 07:00:00+03
47	Петрова Мария #47	u***@shopmail.ru	+7916***39	Новосибирск	2026-10-03 08:00:00+03
48	Смирнов Дмитрий #48	u***@shopmail.ru	+7916***76	Нижний Новгород	2026-10-03 09:00:00+03
49	Кузнецова Анна #49	u***@shopmail.ru	+7916***13	Москва	2026-10-03 10:00:00+03
50	Соколов Максим #50	u***@shopmail.ru	+7916***50	Санкт-Петербург	2026-10-03 11:00:00+03
51	Попова Елена #51	u***@shopmail.ru	+7916***87	Казань	2026-10-03 12:00:00+03
52	Лебедев Артём #52	u***@shopmail.ru	+7916***24	Екатеринбург	2026-10-03 13:00:00+03
53	Козлова Дарья #53	u***@shopmail.ru	+7916***61	Новосибирск	2026-10-03 14:00:00+03
54	Новиков Иван #54	u***@shopmail.ru	+7916***98	Нижний Новгород	2026-10-03 15:00:00+03
55	Морозова Ольга #55	u***@shopmail.ru	+7916***35	Москва	2026-10-03 16:00:00+03
56	Волков Сергей #56	u***@shopmail.ru	+7916***72	Санкт-Петербург	2026-10-03 17:00:00+03
57	Фёдорова Наталья #57	u***@shopmail.ru	+7916***09	Казань	2026-10-03 18:00:00+03
58	Зайцев Кирилл #58	u***@shopmail.ru	+7916***46	Екатеринбург	2026-10-03 19:00:00+03
59	Павлова Виктория #59	u***@shopmail.ru	+7916***83	Новосибирск	2026-10-03 20:00:00+03
60	Семёнов Никита #60	u***@shopmail.ru	+7916***20	Нижний Новгород	2026-10-03 21:00:00+03
11	Волков Сергей #11	u***@shopmail.ru	+7916***07	Казань	2026-10-01 20:00:00+03
\.


--
-- Data for Name: stg_orders; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.stg_orders (order_id, customer_id, product_id, quantity, order_status, order_date, sales_channel) FROM stdin;
1	8	5	2	completed	2026-12-02	web
2	15	9	3	completed	2026-12-03	web
3	22	13	1	completed	2026-12-04	web
4	29	2	2	completed	2026-12-05	web
5	36	6	3	completed	2026-12-06	web
6	43	10	1	completed	2026-12-07	web
7	50	14	2	completed	2026-12-08	web
8	57	3	3	completed	2026-12-09	web
9	4	7	1	completed	2026-12-10	web
10	11	11	2	completed	2026-12-01	web
11	18	15	3	completed	2026-12-02	web
12	25	4	1	completed	2026-12-03	web
13	32	8	2	completed	2026-12-04	web
14	39	12	3	completed	2026-12-05	web
15	46	1	1	completed	2026-12-06	web
16	53	5	2	completed	2026-12-07	web
17	60	9	3	completed	2026-12-08	web
19	14	2	2	completed	2026-12-10	web
20	21	6	3	completed	2026-12-01	web
21	28	10	1	completed	2026-12-02	web
22	35	14	2	completed	2026-12-03	web
23	42	3	3	completed	2026-12-04	web
24	49	7	1	completed	2026-12-05	web
25	56	11	2	completed	2026-12-06	web
26	3	15	3	completed	2026-12-07	web
27	10	4	1	completed	2026-12-08	web
28	17	8	2	completed	2026-12-09	web
29	24	12	3	completed	2026-12-10	web
30	31	1	1	completed	2026-12-01	web
31	38	5	2	completed	2026-12-02	web
32	45	9	3	completed	2026-12-03	web
33	52	13	1	completed	2026-12-04	web
34	59	2	2	completed	2026-12-05	web
35	6	6	3	completed	2026-12-06	web
37	20	14	2	completed	2026-12-08	web
38	27	3	3	completed	2026-12-09	web
39	34	7	1	completed	2026-12-10	web
40	41	11	2	completed	2026-12-01	web
41	48	15	3	completed	2026-12-02	web
42	55	4	1	completed	2026-12-03	web
43	2	8	2	completed	2026-12-04	web
44	9	12	3	completed	2026-12-05	web
45	16	1	1	completed	2026-12-06	web
46	23	5	2	completed	2026-12-07	web
47	30	9	3	completed	2026-12-08	web
48	37	13	1	completed	2026-12-09	web
49	44	2	2	completed	2026-12-10	web
50	51	6	3	completed	2026-12-01	web
51	58	10	1	completed	2026-12-02	web
52	5	14	2	completed	2026-12-03	web
53	12	3	3	completed	2026-12-04	web
55	26	11	2	completed	2026-12-06	web
56	33	15	3	completed	2026-12-07	web
57	40	4	1	completed	2026-12-08	web
58	47	8	2	completed	2026-12-09	web
59	54	12	3	completed	2026-12-10	web
60	1	1	1	completed	2026-12-01	web
61	8	5	2	completed	2026-12-02	web
62	15	9	3	completed	2026-12-03	web
63	22	13	1	completed	2026-12-04	web
64	29	2	2	completed	2026-12-05	web
65	36	6	3	completed	2026-12-06	web
66	43	10	1	completed	2026-12-07	web
67	50	14	2	completed	2026-12-08	web
68	57	3	3	completed	2026-12-09	web
69	4	7	1	completed	2026-12-10	web
70	11	11	2	completed	2026-12-01	web
71	18	15	3	completed	2026-12-02	web
73	32	8	2	completed	2026-12-04	web
74	39	12	3	completed	2026-12-05	web
75	46	1	1	completed	2026-12-06	web
76	53	5	2	completed	2026-12-07	web
77	60	9	3	completed	2026-12-08	web
78	7	13	1	completed	2026-12-09	web
79	14	2	2	completed	2026-12-10	web
80	21	6	3	completed	2026-12-01	web
81	28	10	1	completed	2026-12-02	web
82	35	14	2	completed	2026-12-03	web
83	42	3	3	completed	2026-12-04	web
84	49	7	1	completed	2026-12-05	web
85	56	11	2	completed	2026-12-06	web
86	3	15	3	completed	2026-12-07	web
87	10	4	1	completed	2026-12-08	web
88	17	8	2	completed	2026-12-09	web
89	24	12	3	completed	2026-12-10	web
91	38	5	2	completed	2026-12-02	web
92	45	9	3	completed	2026-12-03	web
93	52	13	1	completed	2026-12-04	web
94	59	2	2	completed	2026-12-05	web
95	6	6	3	completed	2026-12-06	web
96	13	10	1	completed	2026-12-07	web
97	20	14	2	completed	2026-12-08	web
98	27	3	3	completed	2026-12-09	web
99	34	7	1	completed	2026-12-10	web
100	41	11	2	completed	2026-12-01	web
101	48	15	3	completed	2026-12-02	web
102	55	4	1	completed	2026-12-03	web
103	2	8	2	completed	2026-12-04	web
104	9	12	3	completed	2026-12-05	web
105	16	1	1	completed	2026-12-06	web
106	23	5	2	completed	2026-12-07	web
107	30	9	3	completed	2026-12-08	web
109	44	2	2	completed	2026-12-10	web
110	51	6	3	completed	2026-12-01	web
111	58	10	1	completed	2026-12-02	web
112	5	14	2	completed	2026-12-03	web
113	12	3	3	completed	2026-12-04	web
114	19	7	1	completed	2026-12-05	web
115	26	11	2	completed	2026-12-06	web
116	33	15	3	completed	2026-12-07	web
117	40	4	1	completed	2026-12-08	web
118	47	8	2	completed	2026-12-09	web
119	54	12	3	completed	2026-12-10	web
120	1	1	1	completed	2026-12-01	web
121	8	5	2	completed	2026-12-02	web
122	15	9	3	completed	2026-12-03	web
123	22	13	1	completed	2026-12-04	web
124	29	2	2	completed	2026-12-05	web
125	36	6	3	completed	2026-12-06	web
127	50	14	2	completed	2026-12-08	web
128	57	3	3	completed	2026-12-09	web
129	4	7	1	completed	2026-12-10	web
130	11	11	2	completed	2026-12-01	web
131	18	15	3	completed	2026-12-02	web
132	25	4	1	completed	2026-12-03	web
133	32	8	2	completed	2026-12-04	web
134	39	12	3	completed	2026-12-05	web
135	46	1	1	completed	2026-12-06	web
136	53	5	2	completed	2026-12-07	web
137	60	9	3	completed	2026-12-08	web
138	7	13	1	completed	2026-12-09	web
139	14	2	2	completed	2026-12-10	web
140	21	6	3	completed	2026-12-01	web
141	28	10	1	completed	2026-12-02	web
142	35	14	2	completed	2026-12-03	web
143	42	3	3	completed	2026-12-04	web
145	56	11	2	completed	2026-12-06	web
146	3	15	3	completed	2026-12-07	web
147	10	4	1	completed	2026-12-08	web
148	17	8	2	completed	2026-12-09	web
149	24	12	3	completed	2026-12-10	web
150	31	1	1	completed	2026-12-01	web
151	38	5	2	completed	2026-12-02	web
152	45	9	3	completed	2026-12-03	web
153	52	13	1	completed	2026-12-04	web
154	59	2	2	completed	2026-12-05	web
155	6	6	3	completed	2026-12-06	web
156	13	10	1	completed	2026-12-07	web
157	20	14	2	completed	2026-12-08	web
158	27	3	3	completed	2026-12-09	web
159	34	7	1	completed	2026-12-10	web
160	41	11	2	completed	2026-12-01	web
161	48	15	3	completed	2026-12-02	web
163	2	8	2	completed	2026-12-04	web
164	9	12	3	completed	2026-12-05	web
165	16	1	1	completed	2026-12-06	web
166	23	5	2	completed	2026-12-07	web
167	30	9	3	completed	2026-12-08	web
168	37	13	1	completed	2026-12-09	web
169	44	2	2	completed	2026-12-10	web
170	51	6	3	completed	2026-12-01	web
171	58	10	1	completed	2026-12-02	web
172	5	14	2	completed	2026-12-03	web
173	12	3	3	completed	2026-12-04	web
174	19	7	1	completed	2026-12-05	web
175	26	11	2	completed	2026-12-06	web
176	33	15	3	completed	2026-12-07	web
177	40	4	1	completed	2026-12-08	web
178	47	8	2	completed	2026-12-09	web
179	54	12	3	completed	2026-12-10	web
\.


--
-- Data for Name: stg_payments; Type: TABLE DATA; Schema: demo_dwh; Owner: postgres
--

COPY demo_dwh.stg_payments (payment_id, order_id, amount_rub, payment_method, payment_status, paid_at) FROM stdin;
1	1	23800.00	sbp	captured	2026-12-02 11:01:00+03
2	2	20400.00	apple_pay	captured	2026-12-03 11:02:00+03
3	3	2100.00	mir_pay	captured	2026-12-04 11:03:00+03
4	4	8580.00	card	captured	2026-12-05 11:04:00+03
5	5	26250.00	sbp	captured	2026-12-06 11:05:00+03
6	6	18500.00	apple_pay	captured	2026-12-07 11:06:00+03
7	7	9800.00	mir_pay	captured	2026-12-08 11:07:00+03
8	8	74970.00	card	captured	2026-12-09 11:08:00+03
9	9	5300.00	sbp	captured	2026-12-10 11:09:00+03
11	11	4949.68	mir_pay	captured	2026-12-02 11:11:00+03
12	12	3850.00	card	captured	2026-12-03 11:12:00+03
13	13	6400.00	sbp	captured	2026-12-04 11:13:00+03
14	14	8850.00	apple_pay	captured	2026-12-05 11:14:00+03
15	15	6490.00	mir_pay	captured	2026-12-06 11:15:00+03
16	16	23800.00	card	captured	2026-12-07 11:16:00+03
17	17	20400.00	sbp	captured	2026-12-08 11:17:00+03
19	19	8580.00	mir_pay	captured	2026-12-10 11:19:00+03
20	20	26250.00	card	captured	2026-12-01 11:20:00+03
21	21	18500.00	sbp	captured	2026-12-02 11:21:00+03
22	22	9800.38	apple_pay	captured	2026-12-03 11:22:00+03
23	23	74970.00	mir_pay	captured	2026-12-04 11:23:00+03
24	24	5300.00	card	captured	2026-12-05 11:24:00+03
25	25	4900.00	sbp	captured	2026-12-06 11:25:00+03
26	26	4950.00	apple_pay	captured	2026-12-07 11:26:00+03
27	27	3850.00	mir_pay	captured	2026-12-08 11:27:00+03
28	28	6400.00	card	captured	2026-12-09 11:28:00+03
29	29	8850.00	sbp	captured	2026-12-10 11:29:00+03
30	30	6490.00	apple_pay	captured	2026-12-01 11:30:00+03
31	31	23800.00	mir_pay	captured	2026-12-02 11:31:00+03
32	32	20400.00	card	captured	2026-12-03 11:32:00+03
33	33	2099.75	sbp	captured	2026-12-04 11:33:00+03
34	34	8580.00	apple_pay	captured	2026-12-05 11:34:00+03
35	35	26250.00	mir_pay	captured	2026-12-06 11:35:00+03
37	37	9800.00	sbp	captured	2026-12-08 11:37:00+03
38	38	74970.00	apple_pay	captured	2026-12-09 11:38:00+03
39	39	5300.00	mir_pay	captured	2026-12-10 11:39:00+03
40	40	4900.00	card	captured	2026-12-01 11:40:00+03
41	41	4950.00	sbp	captured	2026-12-02 11:41:00+03
42	42	3850.00	apple_pay	captured	2026-12-03 11:42:00+03
43	43	6400.00	mir_pay	captured	2026-12-04 11:43:00+03
44	44	8850.40	card	captured	2026-12-05 11:44:00+03
45	45	6490.00	sbp	captured	2026-12-06 11:45:00+03
46	46	23800.00	apple_pay	captured	2026-12-07 11:46:00+03
47	47	20400.00	mir_pay	captured	2026-12-08 11:47:00+03
48	48	2100.00	card	captured	2026-12-09 11:48:00+03
49	49	8580.00	sbp	captured	2026-12-10 11:49:00+03
50	50	26250.00	apple_pay	captured	2026-12-01 11:50:00+03
51	51	18500.00	mir_pay	captured	2026-12-02 11:51:00+03
52	52	9800.00	card	captured	2026-12-03 11:52:00+03
53	53	74970.00	sbp	captured	2026-12-04 11:53:00+03
55	55	4899.73	mir_pay	captured	2026-12-06 11:55:00+03
56	56	4950.00	card	captured	2026-12-07 11:56:00+03
57	57	3850.00	sbp	captured	2026-12-08 11:57:00+03
58	58	6400.00	apple_pay	captured	2026-12-09 11:58:00+03
59	59	8850.00	mir_pay	captured	2026-12-10 11:59:00+03
60	60	6490.00	card	captured	2026-12-01 12:00:00+03
61	61	23800.00	sbp	captured	2026-12-02 12:01:00+03
62	62	20400.00	apple_pay	captured	2026-12-03 12:02:00+03
63	63	2100.00	mir_pay	captured	2026-12-04 12:03:00+03
64	64	8580.00	card	captured	2026-12-05 12:04:00+03
65	65	26250.00	sbp	captured	2026-12-06 12:05:00+03
66	66	18500.00	apple_pay	captured	2026-12-07 12:06:00+03
67	67	9800.00	mir_pay	captured	2026-12-08 12:07:00+03
68	68	74970.00	card	captured	2026-12-09 12:08:00+03
69	69	5300.00	sbp	captured	2026-12-10 12:09:00+03
70	70	4900.00	apple_pay	captured	2026-12-01 12:10:00+03
71	71	4950.00	mir_pay	captured	2026-12-02 12:11:00+03
73	73	6400.00	sbp	captured	2026-12-04 12:13:00+03
74	74	8850.00	apple_pay	captured	2026-12-05 12:14:00+03
75	75	6490.00	mir_pay	captured	2026-12-06 12:15:00+03
76	76	23800.00	card	captured	2026-12-07 12:16:00+03
77	77	20399.95	sbp	captured	2026-12-08 12:17:00+03
78	78	2100.00	apple_pay	captured	2026-12-09 12:18:00+03
79	79	8580.00	mir_pay	captured	2026-12-10 12:19:00+03
80	80	26250.00	card	captured	2026-12-01 12:20:00+03
81	81	18500.00	sbp	captured	2026-12-02 12:21:00+03
82	82	9800.00	apple_pay	captured	2026-12-03 12:22:00+03
83	83	74970.00	mir_pay	captured	2026-12-04 12:23:00+03
84	84	5300.00	card	captured	2026-12-05 12:24:00+03
85	85	4900.00	sbp	captured	2026-12-06 12:25:00+03
86	86	4950.00	apple_pay	captured	2026-12-07 12:26:00+03
87	87	3850.00	mir_pay	captured	2026-12-08 12:27:00+03
88	88	6400.08	card	captured	2026-12-09 12:28:00+03
89	89	8850.00	sbp	captured	2026-12-10 12:29:00+03
91	91	23800.00	mir_pay	captured	2026-12-02 12:31:00+03
92	92	20400.00	card	captured	2026-12-03 12:32:00+03
93	93	2100.00	sbp	captured	2026-12-04 12:33:00+03
94	94	8580.00	apple_pay	captured	2026-12-05 12:34:00+03
95	95	26250.00	mir_pay	captured	2026-12-06 12:35:00+03
96	96	18500.00	card	captured	2026-12-07 12:36:00+03
97	97	9800.00	sbp	captured	2026-12-08 12:37:00+03
98	98	74970.00	apple_pay	captured	2026-12-09 12:38:00+03
99	99	5300.25	mir_pay	captured	2026-12-10 12:39:00+03
100	100	4900.00	card	captured	2026-12-01 12:40:00+03
101	101	4950.00	sbp	captured	2026-12-02 12:41:00+03
102	102	3850.00	apple_pay	captured	2026-12-03 12:42:00+03
103	103	6400.00	mir_pay	captured	2026-12-04 12:43:00+03
104	104	8850.00	card	captured	2026-12-05 12:44:00+03
105	105	6490.00	sbp	captured	2026-12-06 12:45:00+03
106	106	23800.00	apple_pay	captured	2026-12-07 12:46:00+03
107	107	20400.00	mir_pay	captured	2026-12-08 12:47:00+03
109	109	8580.00	sbp	captured	2026-12-10 12:49:00+03
110	110	26249.65	apple_pay	captured	2026-12-01 12:50:00+03
111	111	18500.00	mir_pay	captured	2026-12-02 12:51:00+03
112	112	9800.00	card	captured	2026-12-03 12:52:00+03
113	113	74970.00	sbp	captured	2026-12-04 12:53:00+03
114	114	5300.00	apple_pay	captured	2026-12-05 12:54:00+03
115	115	4900.00	mir_pay	captured	2026-12-06 12:55:00+03
116	116	4950.00	card	captured	2026-12-07 12:56:00+03
117	117	3850.00	sbp	captured	2026-12-08 12:57:00+03
118	118	6400.00	apple_pay	captured	2026-12-09 12:58:00+03
119	119	8850.00	mir_pay	captured	2026-12-10 12:59:00+03
120	120	6490.00	card	captured	2026-12-01 13:00:00+03
121	121	23800.25	sbp	captured	2026-12-02 13:01:00+03
122	122	20400.00	apple_pay	captured	2026-12-03 13:02:00+03
123	123	2100.00	mir_pay	captured	2026-12-04 13:03:00+03
124	124	8580.00	card	captured	2026-12-05 13:04:00+03
125	125	26250.00	sbp	captured	2026-12-06 13:05:00+03
127	127	9800.00	mir_pay	captured	2026-12-08 13:07:00+03
128	128	74970.00	card	captured	2026-12-09 13:08:00+03
129	129	5300.00	sbp	captured	2026-12-10 13:09:00+03
130	130	4900.00	apple_pay	captured	2026-12-01 13:10:00+03
131	131	4950.00	mir_pay	captured	2026-12-02 13:11:00+03
132	132	3849.85	card	captured	2026-12-03 13:12:00+03
133	133	6400.00	sbp	captured	2026-12-04 13:13:00+03
134	134	8850.00	apple_pay	captured	2026-12-05 13:14:00+03
135	135	6490.00	mir_pay	captured	2026-12-06 13:15:00+03
136	136	23800.00	card	captured	2026-12-07 13:16:00+03
137	137	20400.00	sbp	captured	2026-12-08 13:17:00+03
138	138	2100.00	apple_pay	captured	2026-12-09 13:18:00+03
139	139	8580.00	mir_pay	captured	2026-12-10 13:19:00+03
140	140	26250.00	card	captured	2026-12-01 13:20:00+03
141	141	18500.00	sbp	captured	2026-12-02 13:21:00+03
142	142	9800.00	apple_pay	captured	2026-12-03 13:22:00+03
143	143	74970.33	mir_pay	captured	2026-12-04 13:23:00+03
145	145	4900.00	sbp	captured	2026-12-06 13:25:00+03
146	146	4950.00	apple_pay	captured	2026-12-07 13:26:00+03
147	147	3850.00	mir_pay	captured	2026-12-08 13:27:00+03
148	148	6400.00	card	captured	2026-12-09 13:28:00+03
149	149	8850.00	sbp	captured	2026-12-10 13:29:00+03
150	150	6490.00	apple_pay	captured	2026-12-01 13:30:00+03
151	151	23800.00	mir_pay	captured	2026-12-02 13:31:00+03
152	152	20400.00	card	captured	2026-12-03 13:32:00+03
153	153	2100.00	sbp	captured	2026-12-04 13:33:00+03
154	154	8580.30	apple_pay	captured	2026-12-05 13:34:00+03
155	155	26250.00	mir_pay	captured	2026-12-06 13:35:00+03
156	156	18500.00	card	captured	2026-12-07 13:36:00+03
157	157	9800.00	sbp	captured	2026-12-08 13:37:00+03
158	158	74970.00	apple_pay	captured	2026-12-09 13:38:00+03
159	159	5300.00	mir_pay	captured	2026-12-10 13:39:00+03
160	160	4900.00	card	captured	2026-12-01 13:40:00+03
161	161	4950.00	sbp	captured	2026-12-02 13:41:00+03
163	163	6400.00	mir_pay	captured	2026-12-04 13:43:00+03
164	164	8850.00	card	captured	2026-12-05 13:44:00+03
165	165	6489.80	sbp	captured	2026-12-06 13:45:00+03
166	166	23800.00	apple_pay	captured	2026-12-07 13:46:00+03
167	167	20400.00	mir_pay	captured	2026-12-08 13:47:00+03
168	168	2100.00	card	captured	2026-12-09 13:48:00+03
169	169	8580.00	sbp	captured	2026-12-10 13:49:00+03
170	170	26250.00	apple_pay	captured	2026-12-01 13:50:00+03
171	171	18500.00	mir_pay	captured	2026-12-02 13:51:00+03
172	172	9800.00	card	captured	2026-12-03 13:52:00+03
173	173	74970.00	sbp	captured	2026-12-04 13:53:00+03
174	174	5300.00	apple_pay	captured	2026-12-05 13:54:00+03
175	175	4900.00	mir_pay	captured	2026-12-06 13:55:00+03
176	176	4949.68	card	captured	2026-12-07 13:56:00+03
177	177	3850.00	sbp	captured	2026-12-08 13:57:00+03
178	178	6400.00	apple_pay	captured	2026-12-09 13:58:00+03
179	179	8850.00	mir_pay	captured	2026-12-10 13:59:00+03
10	10	6750.00	apple_pay	captured	2026-12-01 11:10:00+03
\.


--
-- Data for Name: asset_columns; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.asset_columns (column_id, asset_id, column_name, data_type, ordinal_position, is_nullable, is_pii, description) FROM stdin;
1	1	customer_id	integer	1	f	f	\N
5	1	city	text	5	f	f	\N
6	1	registered_at	timestamp with time zone	6	f	f	\N
12	3	order_id	integer	1	f	f	\N
13	3	customer_id	integer	2	f	f	\N
14	3	product_id	integer	3	f	f	\N
15	3	quantity	integer	4	f	f	\N
16	3	order_status	text	5	f	f	\N
17	3	order_date	date	6	f	f	\N
18	4	payment_id	integer	1	f	f	\N
19	4	order_id	integer	2	f	f	\N
20	4	amount	numeric(12,2)	3	f	f	\N
21	4	currency	text	4	f	f	\N
22	4	payment_method	text	5	f	f	\N
23	4	payment_status	text	6	f	f	\N
24	4	paid_at	timestamp with time zone	7	f	f	\N
37	7	payment_id	integer	1	f	f	\N
38	7	order_id	integer	2	f	f	\N
39	7	amount_rub	numeric(12,2)	3	f	f	\N
40	7	payment_method	text	4	f	f	\N
41	7	payment_status	text	5	f	f	\N
42	7	paid_at	timestamp with time zone	6	f	f	\N
3	1	email	text	3	f	t	\N
2	1	full_name	text	2	f	t	\N
4	1	phone	text	4	f	t	\N
52	9	rev_key	text	1	f	f	\N
53	9	rev_date	date	2	f	f	\N
54	9	category	text	3	f	f	\N
55	9	orders_cnt	integer	4	f	f	\N
56	9	units_sold	integer	5	f	f	\N
57	9	total_revenue	numeric(14,2)	6	f	f	\N
58	9	avg_check	numeric(12,2)	7	f	f	\N
7	2	product_id	integer	1	f	f	\N
8	2	sku	text	2	f	f	\N
9	2	product_name	text	3	f	f	\N
10	2	category	text	4	f	f	\N
11	2	unit_price	numeric(12,2)	5	f	f	\N
66	11	category	text	1	t	f	\N
67	11	active_sku_cnt	bigint	2	t	f	\N
68	11	total_orders	bigint	3	t	f	\N
69	11	total_units	bigint	4	t	f	\N
70	11	category_revenue	numeric(14,2)	5	t	f	\N
71	11	avg_order_check	numeric	6	t	f	\N
43	8	order_id	integer	1	f	f	\N
44	8	customer_id	integer	2	f	f	\N
45	8	customer_city	text	3	f	f	\N
46	8	product_id	integer	4	f	f	\N
47	8	category	text	5	f	f	\N
48	8	quantity	integer	6	f	f	\N
49	8	gross_amount_rub	numeric(12,2)	7	f	f	\N
50	8	payment_id	integer	8	f	f	\N
51	8	order_date	date	9	f	f	\N
25	5	customer_id	integer	1	f	f	\N
26	5	full_name	text	2	f	f	\N
27	5	email_masked	text	3	f	f	\N
28	5	phone_masked	text	4	f	f	\N
29	5	city	text	5	f	f	\N
30	5	registered_at	timestamp with time zone	6	f	f	\N
92	15	customer_id	integer	1	t	f	\N
93	15	full_name	text	2	t	f	\N
94	15	email_masked	text	3	t	f	\N
95	15	city	text	4	t	f	\N
96	15	orders_cnt	bigint	5	t	f	\N
97	15	lifetime_value_rub	numeric(14,2)	6	t	f	\N
98	15	last_order_date	date	7	t	f	\N
31	6	order_id	integer	1	f	f	\N
32	6	customer_id	integer	2	f	f	\N
33	6	product_id	integer	3	f	f	\N
34	6	quantity	integer	4	f	f	\N
35	6	order_status	text	5	f	f	\N
36	6	order_date	date	6	f	f	\N
118	6	sales_channel	text	7	f	f	\N
\.


--
-- Data for Name: assets; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.assets (asset_id, asset_code, schema_name, object_name, asset_type, layer, pg_oid, owner_name, description, tags, is_active, created_at, updated_at) FROM stdin;
1	demo_dwh.raw_customers	demo_dwh	raw_customers	TABLE	RAW	34940	postgres	Сырые анкеты клиентов из CRM	{}	t	2026-12-16 12:28:41.471831+03	2026-12-16 12:28:41.471831+03
3	demo_dwh.raw_orders	demo_dwh	raw_orders	TABLE	RAW	34968	postgres	Сырые заказы интернет-магазина	{}	t	2026-12-16 12:28:41.491525+03	2026-12-16 12:28:41.491525+03
4	demo_dwh.raw_payments	demo_dwh	raw_payments	TABLE	RAW	34982	postgres	Транзакции платёжного шлюза	{}	t	2026-12-16 12:28:41.492488+03	2026-12-16 12:28:41.492488+03
7	demo_dwh.stg_payments	demo_dwh	stg_payments	TABLE	STAGING	35023	postgres	Успешные платежи, приведённые к RUB	{}	t	2026-12-16 12:28:41.495337+03	2026-12-16 12:28:41.495338+03
9	demo_dwh.mart_daily_revenue	demo_dwh	mart_daily_revenue	TABLE	MART	35052	postgres	Агрегированная дневная выручка по категориям	{}	t	2026-12-16 12:28:41.497661+03	2026-12-16 12:28:41.522869+03
2	demo_dwh.raw_products	demo_dwh	raw_products	TABLE	RAW	34953	postgres	Справочник товаров из ERP	{}	t	2026-12-16 12:28:41.490448+03	2026-12-16 12:28:41.539808+03
11	demo_dwh.mv_category_kpi	demo_dwh	mv_category_kpi	MATVIEW	MART	35071	postgres	Автоматически обнаружено из pg_depend (MATVIEW)	{}	t	2026-12-16 12:28:41.525505+03	2026-12-16 12:28:41.540696+03
8	demo_dwh.dds_order_facts	demo_dwh	dds_order_facts	TABLE	DDS	35036	postgres	Витрина фактов оплаченных заказов	{}	t	2026-12-16 12:28:41.496935+03	2026-12-16 12:28:41.544079+03
5	demo_dwh.stg_customers	demo_dwh	stg_customers	TABLE	STAGING	34997	postgres	Очищенные клиенты с маскированными контактами	{}	t	2026-12-16 12:28:41.493526+03	2026-12-16 12:28:41.547893+03
15	demo_dwh.v_customer_ltv	demo_dwh	v_customer_ltv	VIEW	MART	35066	postgres	Автоматически обнаружено из pg_depend (VIEW)	{}	t	2026-12-16 12:28:41.544494+03	2026-12-16 12:28:41.54814+03
6	demo_dwh.stg_orders	demo_dwh	stg_orders	TABLE	STAGING	35010	postgres	Валидированные заказы без отменённых дублей	{}	t	2026-12-16 12:28:41.494535+03	2026-12-16 12:28:42.195441+03
\.


--
-- Data for Name: column_edges; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.column_edges (col_edge_id, edge_id, source_column_id, target_column_id, transform_rule, expression_sql) FROM stdin;
1	1	1	25	DIRECT	raw_customers.customer_id
2	1	2	26	DIRECT	trim(full_name)
3	1	3	27	MASK	regexp_replace(email, '(^.).*(@.*$)', '\\1***\\2')
4	1	4	28	MASK	left(phone, 5) || '***' || right(phone, 2)
5	1	5	29	DIRECT	trim(city)
6	1	6	30	DIRECT	registered_at
7	2	12	31	DIRECT	\N
8	2	13	32	DIRECT	\N
9	2	14	33	DIRECT	\N
10	2	15	34	DIRECT	\N
11	2	16	35	DIRECT	\N
12	2	17	36	DIRECT	\N
13	3	18	37	DIRECT	\N
14	3	19	38	DIRECT	\N
15	3	20	39	EXPRESSION	amount * fx_rate(currency)
16	3	21	39	LOOKUP	CASE currency WHEN 'USD' THEN 92.5 WHEN 'EUR' THEN 100.0 ELSE 1.0 END
17	3	22	40	DIRECT	\N
18	3	23	41	DIRECT	\N
19	3	24	42	DIRECT	\N
20	4	31	43	DIRECT	\N
21	4	32	44	DIRECT	\N
22	5	29	45	DIRECT	\N
23	4	33	46	DIRECT	\N
24	6	10	47	LOOKUP	\N
25	4	34	48	DIRECT	\N
26	7	39	49	DIRECT	\N
27	7	37	50	DIRECT	\N
28	4	36	51	DIRECT	\N
29	8	51	53	DIRECT	\N
30	8	47	54	DIRECT	\N
31	8	43	55	AGGREGATE	COUNT(order_id)
32	8	48	56	AGGREGATE	SUM(quantity)
33	8	49	57	AGGREGATE	SUM(gross_amount_rub)
34	8	49	58	AGGREGATE	AVG(gross_amount_rub)
35	9	54	66	DIRECT	catalog(mart_daily_revenue.category -> mv_category_kpi.category)
36	9	55	68	EXPRESSION	catalog(mart_daily_revenue.orders_cnt -> mv_category_kpi.total_orders)
37	9	56	69	EXPRESSION	catalog(mart_daily_revenue.units_sold -> mv_category_kpi.total_units)
38	10	10	66	DIRECT	catalog(raw_products.category -> mv_category_kpi.category)
39	11	44	92	DIRECT	catalog(dds_order_facts.customer_id -> v_customer_ltv.customer_id)
40	11	51	98	EXPRESSION	catalog(dds_order_facts.order_date -> v_customer_ltv.last_order_date)
41	11	43	96	EXPRESSION	catalog(dds_order_facts.order_id -> v_customer_ltv.orders_cnt)
42	12	29	95	DIRECT	catalog(stg_customers.city -> v_customer_ltv.city)
43	12	25	92	DIRECT	catalog(stg_customers.customer_id -> v_customer_ltv.customer_id)
44	12	27	94	DIRECT	catalog(stg_customers.email_masked -> v_customer_ltv.email_masked)
45	12	26	93	DIRECT	catalog(stg_customers.full_name -> v_customer_ltv.full_name)
\.


--
-- Data for Name: ddl_events; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.ddl_events (ddl_event_id, event_time, command_tag, object_type, schema_name, object_identity, ddl_user, txid, impacted_assets, current_query) FROM stdin;
1	2026-12-16 12:28:42.204719+03	ALTER TABLE	table	demo_dwh	demo_dwh.stg_orders	postgres	1405	[{"depth": 1, "layer": "DDS", "asset_code": "demo_dwh.dds_order_facts"}, {"depth": 2, "layer": "MART", "asset_code": "demo_dwh.mart_daily_revenue"}, {"depth": 2, "layer": "MART", "asset_code": "demo_dwh.v_customer_ltv"}, {"depth": 3, "layer": "MART", "asset_code": "demo_dwh.mv_category_kpi"}]	CALL demo_dwh.run_demo_scenario();
\.


--
-- Data for Name: edges; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.edges (edge_id, source_asset_id, target_asset_id, pipeline_id, transform_type, sql_expression, confidence, is_active, created_at, updated_at) FROM stdin;
1	1	5	2	TRANSFORM	Маскирование email/phone, trim(city)	EXPLICIT	t	2026-12-16 12:28:41.501233+03	2026-12-16 12:28:41.501233+03
2	3	6	3	FILTER	WHERE order_status <> 'cancelled'	EXPLICIT	t	2026-12-16 12:28:41.504179+03	2026-12-16 12:28:41.504179+03
3	4	7	4	TRANSFORM	Конвертация валют в RUB, payment_status = 'captured'	EXPLICIT	t	2026-12-16 12:28:41.504437+03	2026-12-16 12:28:41.504437+03
4	6	8	5	JOIN	JOIN stg_orders + stg_customers + raw_products + stg_payments	EXPLICIT	t	2026-12-16 12:28:41.50467+03	2026-12-16 12:28:41.50467+03
5	5	8	5	JOIN	Обогащение заказа городом клиента	EXPLICIT	t	2026-12-16 12:28:41.504894+03	2026-12-16 12:28:41.504894+03
6	2	8	5	JOIN	Обогащение заказа категорией товара	EXPLICIT	t	2026-12-16 12:28:41.505118+03	2026-12-16 12:28:41.505118+03
7	7	8	5	JOIN	Привязка подтверждённой суммы платежа	EXPLICIT	t	2026-12-16 12:28:41.505275+03	2026-12-16 12:28:41.505275+03
8	8	9	6	AGGREGATE	GROUP BY order_date, category	EXPLICIT	t	2026-12-16 12:28:41.505366+03	2026-12-16 12:28:41.505366+03
11	8	15	\N	VIEW	 SELECT c.customer_id,\n    c.full_name,\n    c.email_masked,\n    c.city,\n    count(f.order_id) AS orders_cnt,\n    COALESCE(sum(f.gross_amount_rub), 0::numeric)::numeric(14,2) AS lifetime_value_rub,\n    max(f.order_date) AS last_order_date\n   FROM demo_dwh.stg_customers c\n     LEFT JOIN demo_dwh.dds_order_facts f ON f.customer_id = c.customer_id\n  GROUP BY c.customer_id, c.full_name, c.email_masked, c.city;	CATALOG	t	2026-12-16 12:28:41.544899+03	2026-12-16 12:28:41.544899+03
12	5	15	\N	VIEW	 SELECT c.customer_id,\n    c.full_name,\n    c.email_masked,\n    c.city,\n    count(f.order_id) AS orders_cnt,\n    COALESCE(sum(f.gross_amount_rub), 0::numeric)::numeric(14,2) AS lifetime_value_rub,\n    max(f.order_date) AS last_order_date\n   FROM demo_dwh.stg_customers c\n     LEFT JOIN demo_dwh.dds_order_facts f ON f.customer_id = c.customer_id\n  GROUP BY c.customer_id, c.full_name, c.email_masked, c.city;	CATALOG	t	2026-12-16 12:28:41.548488+03	2026-12-16 12:28:41.548488+03
9	9	11	7	MATVIEW	 WITH revenue AS (\n         SELECT mart_daily_revenue.category,\n            sum(mart_daily_revenue.orders_cnt) AS total_orders,\n            sum(mart_daily_revenue.units_sold) AS total_units,\n            sum(mart_daily_revenue.total_revenue)::numeric(14,2) AS category_revenue,\n            round(sum(mart_daily_revenue.total_revenue) / NULLIF(sum(mart_daily_revenue.orders_cnt), 0)::numeric, 2) AS avg_order_check\n           FROM demo_dwh.mart_daily_revenue\n          GROUP BY mart_daily_revenue.category\n        ), skus AS (\n         SELECT raw_products.category,\n            count(*) AS active_sku_cnt\n           FROM demo_dwh.raw_products\n          GROUP BY raw_products.category\n        )\n SELECT r.category,\n    s.active_sku_cnt,\n    r.total_orders,\n    r.total_units,\n    r.category_revenue,\n    r.avg_order_check\n   FROM revenue r\n     JOIN skus s USING (category);	CATALOG	t	2026-12-16 12:28:41.531073+03	2026-12-16 12:28:41.531073+03
10	2	11	7	MATVIEW	 WITH revenue AS (\n         SELECT mart_daily_revenue.category,\n            sum(mart_daily_revenue.orders_cnt) AS total_orders,\n            sum(mart_daily_revenue.units_sold) AS total_units,\n            sum(mart_daily_revenue.total_revenue)::numeric(14,2) AS category_revenue,\n            round(sum(mart_daily_revenue.total_revenue) / NULLIF(sum(mart_daily_revenue.orders_cnt), 0)::numeric, 2) AS avg_order_check\n           FROM demo_dwh.mart_daily_revenue\n          GROUP BY mart_daily_revenue.category\n        ), skus AS (\n         SELECT raw_products.category,\n            count(*) AS active_sku_cnt\n           FROM demo_dwh.raw_products\n          GROUP BY raw_products.category\n        )\n SELECT r.category,\n    s.active_sku_cnt,\n    r.total_orders,\n    r.total_units,\n    r.category_revenue,\n    r.avg_order_check\n   FROM revenue r\n     JOIN skus s USING (category);	CATALOG	t	2026-12-16 12:28:41.542137+03	2026-12-16 12:28:41.542137+03
\.


--
-- Data for Name: pipeline_runs; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.pipeline_runs (run_id, pipeline_id, status, started_at, finished_at, triggered_by, txid, session_pid, params, rows_read, rows_written, error_message) FROM stdin;
1	1	SUCCESS	2026-12-16 12:28:41.632981+03	2026-12-16 12:28:41.704179+03	crm_connector	1405	27276	{"batch": "2026-12-init"}	435	435	\N
2	2	SUCCESS	2026-12-16 12:28:41.704873+03	2026-12-16 12:28:41.720558+03	etl_scheduler	1405	27276	{"mode": "full"}	60	60	\N
3	3	SUCCESS	2026-12-16 12:28:41.720748+03	2026-12-16 12:28:41.738467+03	etl_scheduler	1405	27276	{"filter": "status != cancelled"}	180	170	\N
4	4	SUCCESS	2026-12-16 12:28:41.738682+03	2026-12-16 12:28:41.761183+03	etl_scheduler	1405	27276	{"fx": {"EUR": 100.0, "USD": 92.5}}	180	170	\N
5	5	SUCCESS	2026-12-16 12:28:41.761505+03	2026-12-16 12:28:41.806458+03	etl_scheduler	1405	27276	{"layer": "DDS"}	170	170	\N
6	6	SUCCESS	2026-12-16 12:28:41.806754+03	2026-12-16 12:28:41.818228+03	etl_scheduler	1405	27276	{"layer": "MART"}	170	30	\N
7	7	SUCCESS	2026-12-16 12:28:41.818378+03	2026-12-16 12:28:41.82994+03	etl_scheduler	1405	27276	{"concurrent": false}	5	5	\N
8	1	SUCCESS	2026-12-16 12:28:41.893924+03	2026-12-16 12:28:41.895352+03	billing_support	1405	27276	{"reason": "duplicate_promo_fix", "ticket": "INC-4021"}	2	2	\N
9	2	SUCCESS	2026-12-16 12:28:41.895513+03	2026-12-16 12:28:41.901009+03	etl_scheduler	1405	27276	{"mode": "full"}	60	60	\N
10	3	SUCCESS	2026-12-16 12:28:41.901106+03	2026-12-16 12:28:41.912191+03	etl_scheduler	1405	27276	{"filter": "status != cancelled"}	180	170	\N
11	4	SUCCESS	2026-12-16 12:28:41.912326+03	2026-12-16 12:28:41.924287+03	etl_scheduler	1405	27276	{"fx": {"EUR": 100.0, "USD": 92.5}}	180	170	\N
12	5	SUCCESS	2026-12-16 12:28:41.926072+03	2026-12-16 12:28:41.956951+03	etl_scheduler	1405	27276	{"layer": "DDS"}	170	170	\N
13	6	SUCCESS	2026-12-16 12:28:41.957072+03	2026-12-16 12:28:41.96336+03	etl_scheduler	1405	27276	{"layer": "MART"}	170	30	\N
14	7	SUCCESS	2026-12-16 12:28:41.963507+03	2026-12-16 12:28:41.974778+03	etl_scheduler	1405	27276	{"concurrent": false}	5	5	\N
15	1	SUCCESS	2026-12-16 12:28:42.032655+03	2026-12-16 12:28:42.033416+03	billing_support	1405	27276	{"reason": "shipping_fee_adjust", "ticket": "INC-4029"}	1	1	\N
16	2	SUCCESS	2026-12-16 12:28:42.033598+03	2026-12-16 12:28:42.040688+03	etl_scheduler	1405	27276	{"mode": "full"}	60	60	\N
17	3	SUCCESS	2026-12-16 12:28:42.040873+03	2026-12-16 12:28:42.05661+03	etl_scheduler	1405	27276	{"filter": "status != cancelled"}	180	170	\N
18	4	SUCCESS	2026-12-16 12:28:42.057264+03	2026-12-16 12:28:42.069948+03	etl_scheduler	1405	27276	{"fx": {"EUR": 100.0, "USD": 92.5}}	180	170	\N
19	5	SUCCESS	2026-12-16 12:28:42.070101+03	2026-12-16 12:28:42.109346+03	etl_scheduler	1405	27276	{"layer": "DDS"}	170	170	\N
20	6	SUCCESS	2026-12-16 12:28:42.109483+03	2026-12-16 12:28:42.116573+03	etl_scheduler	1405	27276	{"layer": "MART"}	170	30	\N
21	7	SUCCESS	2026-12-16 12:28:42.116714+03	2026-12-16 12:28:42.123395+03	etl_scheduler	1405	27276	{"concurrent": false}	5	5	\N
22	1	SUCCESS	2026-12-16 12:28:42.187626+03	2026-12-16 12:28:42.18813+03	crm_connector	1405	27276	{"batch": "2026-12-late-order"}	1	1	\N
\.


--
-- Data for Name: pipelines; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.pipelines (pipeline_id, pipeline_code, pipeline_name, pipeline_type, owner_team, schedule_cron, description, created_at) FROM stdin;
2	etl_stg_customers	Очистка и маскирование клиентов	ETL	data-engineering	0 * * * *	Нормализация и маскирование email/phone	2026-12-16 12:28:41.500573+03
3	etl_stg_orders	Фильтрация и валидация заказов	ETL	data-engineering	0 * * * *	Исключение отменённых заказов	2026-12-16 12:28:41.50059+03
4	etl_stg_payments	Конвертация и фильтрация платежей	ETL	data-engineering	0 * * * *	Пересчёт USD/EUR в RUB по курсу	2026-12-16 12:28:41.500595+03
5	etl_dds_order_facts	Сборка детального слоя фактов заказов	ETL	data-engineering	10 * * * *	Объединение заказов, клиентов, товаров и платежей	2026-12-16 12:28:41.500599+03
6	etl_mart_daily_revenue	Расчёт витрины дневной выручки	ETL	data-engineering	20 * * * *	Агрегация выручки и среднего чека по дням и категориям	2026-12-16 12:28:41.500603+03
7	refresh_mv_category_kpi	Обновление материализованного KPI	VIEW_REFRESH	data-engineering	30 * * * *	REFRESH MATERIALIZED VIEW demo_dwh.mv_category_kpi	2026-12-16 12:28:41.500609+03
1	ingest_raw_batch	Загрузка сырых данных из CRM/ERP/PSP	ELT	data-engineering	*/15 * * * *	Пакетная загрузка исходных таблиц	2026-12-16 12:28:41.498794+03
\.


--
-- Data for Name: row_derivations; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_derivations (derivation_id, source_asset_id, source_pk, target_asset_id, target_pk, run_id, derivation_rule, created_at) FROM stdin;
1	1	1	5	1	2	mask_pii_customer	2026-12-16 12:28:41.714476+03
2	1	2	5	2	2	mask_pii_customer	2026-12-16 12:28:41.718517+03
3	1	3	5	3	2	mask_pii_customer	2026-12-16 12:28:41.718544+03
4	1	4	5	4	2	mask_pii_customer	2026-12-16 12:28:41.718551+03
5	1	5	5	5	2	mask_pii_customer	2026-12-16 12:28:41.718557+03
6	1	6	5	6	2	mask_pii_customer	2026-12-16 12:28:41.718565+03
7	1	7	5	7	2	mask_pii_customer	2026-12-16 12:28:41.718572+03
8	1	8	5	8	2	mask_pii_customer	2026-12-16 12:28:41.718578+03
9	1	9	5	9	2	mask_pii_customer	2026-12-16 12:28:41.718585+03
10	1	10	5	10	2	mask_pii_customer	2026-12-16 12:28:41.718591+03
11	1	11	5	11	2	mask_pii_customer	2026-12-16 12:28:41.7186+03
12	1	12	5	12	2	mask_pii_customer	2026-12-16 12:28:41.718606+03
13	1	13	5	13	2	mask_pii_customer	2026-12-16 12:28:41.718617+03
14	1	14	5	14	2	mask_pii_customer	2026-12-16 12:28:41.718625+03
15	1	15	5	15	2	mask_pii_customer	2026-12-16 12:28:41.71863+03
16	1	16	5	16	2	mask_pii_customer	2026-12-16 12:28:41.718636+03
17	1	17	5	17	2	mask_pii_customer	2026-12-16 12:28:41.718642+03
18	1	18	5	18	2	mask_pii_customer	2026-12-16 12:28:41.718648+03
19	1	19	5	19	2	mask_pii_customer	2026-12-16 12:28:41.718654+03
20	1	20	5	20	2	mask_pii_customer	2026-12-16 12:28:41.71866+03
21	1	21	5	21	2	mask_pii_customer	2026-12-16 12:28:41.718666+03
22	1	22	5	22	2	mask_pii_customer	2026-12-16 12:28:41.718673+03
23	1	23	5	23	2	mask_pii_customer	2026-12-16 12:28:41.71868+03
24	1	24	5	24	2	mask_pii_customer	2026-12-16 12:28:41.718686+03
25	1	25	5	25	2	mask_pii_customer	2026-12-16 12:28:41.718692+03
26	1	26	5	26	2	mask_pii_customer	2026-12-16 12:28:41.718698+03
27	1	27	5	27	2	mask_pii_customer	2026-12-16 12:28:41.718704+03
28	1	28	5	28	2	mask_pii_customer	2026-12-16 12:28:41.718709+03
29	1	29	5	29	2	mask_pii_customer	2026-12-16 12:28:41.718715+03
30	1	30	5	30	2	mask_pii_customer	2026-12-16 12:28:41.718722+03
31	1	31	5	31	2	mask_pii_customer	2026-12-16 12:28:41.718728+03
32	1	32	5	32	2	mask_pii_customer	2026-12-16 12:28:41.718734+03
33	1	33	5	33	2	mask_pii_customer	2026-12-16 12:28:41.718741+03
34	1	34	5	34	2	mask_pii_customer	2026-12-16 12:28:41.718747+03
35	1	35	5	35	2	mask_pii_customer	2026-12-16 12:28:41.718753+03
36	1	36	5	36	2	mask_pii_customer	2026-12-16 12:28:41.718759+03
37	1	37	5	37	2	mask_pii_customer	2026-12-16 12:28:41.718765+03
38	1	38	5	38	2	mask_pii_customer	2026-12-16 12:28:41.718772+03
39	1	39	5	39	2	mask_pii_customer	2026-12-16 12:28:41.718778+03
40	1	40	5	40	2	mask_pii_customer	2026-12-16 12:28:41.718784+03
41	1	41	5	41	2	mask_pii_customer	2026-12-16 12:28:41.71879+03
42	1	42	5	42	2	mask_pii_customer	2026-12-16 12:28:41.718797+03
43	1	43	5	43	2	mask_pii_customer	2026-12-16 12:28:41.718803+03
44	1	44	5	44	2	mask_pii_customer	2026-12-16 12:28:41.718809+03
45	1	45	5	45	2	mask_pii_customer	2026-12-16 12:28:41.718815+03
46	1	46	5	46	2	mask_pii_customer	2026-12-16 12:28:41.718822+03
47	1	47	5	47	2	mask_pii_customer	2026-12-16 12:28:41.718828+03
48	1	48	5	48	2	mask_pii_customer	2026-12-16 12:28:41.718834+03
49	1	49	5	49	2	mask_pii_customer	2026-12-16 12:28:41.718841+03
50	1	50	5	50	2	mask_pii_customer	2026-12-16 12:28:41.718847+03
51	1	51	5	51	2	mask_pii_customer	2026-12-16 12:28:41.718853+03
52	1	52	5	52	2	mask_pii_customer	2026-12-16 12:28:41.718859+03
53	1	53	5	53	2	mask_pii_customer	2026-12-16 12:28:41.718865+03
54	1	54	5	54	2	mask_pii_customer	2026-12-16 12:28:41.718873+03
55	1	55	5	55	2	mask_pii_customer	2026-12-16 12:28:41.718879+03
56	1	56	5	56	2	mask_pii_customer	2026-12-16 12:28:41.718893+03
57	1	57	5	57	2	mask_pii_customer	2026-12-16 12:28:41.718899+03
58	1	58	5	58	2	mask_pii_customer	2026-12-16 12:28:41.718905+03
59	1	59	5	59	2	mask_pii_customer	2026-12-16 12:28:41.718912+03
60	1	60	5	60	2	mask_pii_customer	2026-12-16 12:28:41.718918+03
61	3	1	6	1	3	filter_active_orders	2026-12-16 12:28:41.733912+03
62	3	2	6	2	3	filter_active_orders	2026-12-16 12:28:41.733953+03
63	3	3	6	3	3	filter_active_orders	2026-12-16 12:28:41.733962+03
64	3	4	6	4	3	filter_active_orders	2026-12-16 12:28:41.733968+03
65	3	5	6	5	3	filter_active_orders	2026-12-16 12:28:41.733976+03
66	3	6	6	6	3	filter_active_orders	2026-12-16 12:28:41.733983+03
67	3	7	6	7	3	filter_active_orders	2026-12-16 12:28:41.73399+03
68	3	8	6	8	3	filter_active_orders	2026-12-16 12:28:41.733997+03
69	3	9	6	9	3	filter_active_orders	2026-12-16 12:28:41.734003+03
70	3	10	6	10	3	filter_active_orders	2026-12-16 12:28:41.73401+03
71	3	11	6	11	3	filter_active_orders	2026-12-16 12:28:41.734017+03
72	3	12	6	12	3	filter_active_orders	2026-12-16 12:28:41.734024+03
73	3	13	6	13	3	filter_active_orders	2026-12-16 12:28:41.734032+03
74	3	14	6	14	3	filter_active_orders	2026-12-16 12:28:41.734039+03
75	3	15	6	15	3	filter_active_orders	2026-12-16 12:28:41.734045+03
76	3	16	6	16	3	filter_active_orders	2026-12-16 12:28:41.734052+03
77	3	17	6	17	3	filter_active_orders	2026-12-16 12:28:41.734059+03
78	3	19	6	19	3	filter_active_orders	2026-12-16 12:28:41.734066+03
79	3	20	6	20	3	filter_active_orders	2026-12-16 12:28:41.734072+03
80	3	21	6	21	3	filter_active_orders	2026-12-16 12:28:41.734079+03
81	3	22	6	22	3	filter_active_orders	2026-12-16 12:28:41.734087+03
82	3	23	6	23	3	filter_active_orders	2026-12-16 12:28:41.734094+03
83	3	24	6	24	3	filter_active_orders	2026-12-16 12:28:41.734101+03
84	3	25	6	25	3	filter_active_orders	2026-12-16 12:28:41.734108+03
85	3	26	6	26	3	filter_active_orders	2026-12-16 12:28:41.734114+03
86	3	27	6	27	3	filter_active_orders	2026-12-16 12:28:41.734122+03
87	3	28	6	28	3	filter_active_orders	2026-12-16 12:28:41.734128+03
88	3	29	6	29	3	filter_active_orders	2026-12-16 12:28:41.734135+03
89	3	30	6	30	3	filter_active_orders	2026-12-16 12:28:41.734151+03
90	3	31	6	31	3	filter_active_orders	2026-12-16 12:28:41.734821+03
91	3	32	6	32	3	filter_active_orders	2026-12-16 12:28:41.734836+03
92	3	33	6	33	3	filter_active_orders	2026-12-16 12:28:41.734843+03
93	3	34	6	34	3	filter_active_orders	2026-12-16 12:28:41.73485+03
94	3	35	6	35	3	filter_active_orders	2026-12-16 12:28:41.734858+03
95	3	37	6	37	3	filter_active_orders	2026-12-16 12:28:41.734865+03
96	3	38	6	38	3	filter_active_orders	2026-12-16 12:28:41.734872+03
97	3	39	6	39	3	filter_active_orders	2026-12-16 12:28:41.73488+03
98	3	40	6	40	3	filter_active_orders	2026-12-16 12:28:41.734888+03
99	3	41	6	41	3	filter_active_orders	2026-12-16 12:28:41.734895+03
100	3	42	6	42	3	filter_active_orders	2026-12-16 12:28:41.734902+03
101	3	43	6	43	3	filter_active_orders	2026-12-16 12:28:41.734912+03
102	3	44	6	44	3	filter_active_orders	2026-12-16 12:28:41.734919+03
103	3	45	6	45	3	filter_active_orders	2026-12-16 12:28:41.734926+03
104	3	46	6	46	3	filter_active_orders	2026-12-16 12:28:41.734933+03
105	3	47	6	47	3	filter_active_orders	2026-12-16 12:28:41.734941+03
106	3	48	6	48	3	filter_active_orders	2026-12-16 12:28:41.734948+03
107	3	49	6	49	3	filter_active_orders	2026-12-16 12:28:41.734955+03
108	3	50	6	50	3	filter_active_orders	2026-12-16 12:28:41.734962+03
109	3	51	6	51	3	filter_active_orders	2026-12-16 12:28:41.734969+03
110	3	52	6	52	3	filter_active_orders	2026-12-16 12:28:41.734976+03
111	3	53	6	53	3	filter_active_orders	2026-12-16 12:28:41.734983+03
112	3	55	6	55	3	filter_active_orders	2026-12-16 12:28:41.73499+03
113	3	56	6	56	3	filter_active_orders	2026-12-16 12:28:41.734998+03
114	3	57	6	57	3	filter_active_orders	2026-12-16 12:28:41.735005+03
115	3	58	6	58	3	filter_active_orders	2026-12-16 12:28:41.735012+03
116	3	59	6	59	3	filter_active_orders	2026-12-16 12:28:41.735019+03
117	3	60	6	60	3	filter_active_orders	2026-12-16 12:28:41.735025+03
118	3	61	6	61	3	filter_active_orders	2026-12-16 12:28:41.735032+03
119	3	62	6	62	3	filter_active_orders	2026-12-16 12:28:41.735039+03
120	3	63	6	63	3	filter_active_orders	2026-12-16 12:28:41.735046+03
121	3	64	6	64	3	filter_active_orders	2026-12-16 12:28:41.735054+03
122	3	65	6	65	3	filter_active_orders	2026-12-16 12:28:41.735061+03
123	3	66	6	66	3	filter_active_orders	2026-12-16 12:28:41.735068+03
124	3	67	6	67	3	filter_active_orders	2026-12-16 12:28:41.735075+03
125	3	68	6	68	3	filter_active_orders	2026-12-16 12:28:41.735082+03
126	3	69	6	69	3	filter_active_orders	2026-12-16 12:28:41.735089+03
127	3	70	6	70	3	filter_active_orders	2026-12-16 12:28:41.735096+03
128	3	71	6	71	3	filter_active_orders	2026-12-16 12:28:41.735103+03
129	3	73	6	73	3	filter_active_orders	2026-12-16 12:28:41.735111+03
130	3	74	6	74	3	filter_active_orders	2026-12-16 12:28:41.735118+03
131	3	75	6	75	3	filter_active_orders	2026-12-16 12:28:41.735125+03
132	3	76	6	76	3	filter_active_orders	2026-12-16 12:28:41.735132+03
133	3	77	6	77	3	filter_active_orders	2026-12-16 12:28:41.735139+03
134	3	78	6	78	3	filter_active_orders	2026-12-16 12:28:41.735146+03
135	3	79	6	79	3	filter_active_orders	2026-12-16 12:28:41.735153+03
136	3	80	6	80	3	filter_active_orders	2026-12-16 12:28:41.735164+03
137	3	81	6	81	3	filter_active_orders	2026-12-16 12:28:41.735172+03
138	3	82	6	82	3	filter_active_orders	2026-12-16 12:28:41.735179+03
139	3	83	6	83	3	filter_active_orders	2026-12-16 12:28:41.735186+03
140	3	84	6	84	3	filter_active_orders	2026-12-16 12:28:41.735193+03
141	3	85	6	85	3	filter_active_orders	2026-12-16 12:28:41.735201+03
142	3	86	6	86	3	filter_active_orders	2026-12-16 12:28:41.735208+03
143	3	87	6	87	3	filter_active_orders	2026-12-16 12:28:41.735214+03
144	3	88	6	88	3	filter_active_orders	2026-12-16 12:28:41.735221+03
145	3	89	6	89	3	filter_active_orders	2026-12-16 12:28:41.73523+03
146	3	91	6	91	3	filter_active_orders	2026-12-16 12:28:41.735237+03
147	3	92	6	92	3	filter_active_orders	2026-12-16 12:28:41.735245+03
148	3	93	6	93	3	filter_active_orders	2026-12-16 12:28:41.735251+03
149	3	94	6	94	3	filter_active_orders	2026-12-16 12:28:41.735258+03
150	3	95	6	95	3	filter_active_orders	2026-12-16 12:28:41.735265+03
151	3	96	6	96	3	filter_active_orders	2026-12-16 12:28:41.735272+03
152	3	97	6	97	3	filter_active_orders	2026-12-16 12:28:41.735279+03
153	3	98	6	98	3	filter_active_orders	2026-12-16 12:28:41.735286+03
154	3	99	6	99	3	filter_active_orders	2026-12-16 12:28:41.735294+03
155	3	100	6	100	3	filter_active_orders	2026-12-16 12:28:41.735301+03
156	3	101	6	101	3	filter_active_orders	2026-12-16 12:28:41.735308+03
157	3	102	6	102	3	filter_active_orders	2026-12-16 12:28:41.735315+03
158	3	103	6	103	3	filter_active_orders	2026-12-16 12:28:41.735322+03
159	3	104	6	104	3	filter_active_orders	2026-12-16 12:28:41.735329+03
160	3	105	6	105	3	filter_active_orders	2026-12-16 12:28:41.735336+03
161	3	106	6	106	3	filter_active_orders	2026-12-16 12:28:41.735343+03
162	3	107	6	107	3	filter_active_orders	2026-12-16 12:28:41.735351+03
163	3	109	6	109	3	filter_active_orders	2026-12-16 12:28:41.735358+03
164	3	110	6	110	3	filter_active_orders	2026-12-16 12:28:41.735365+03
165	3	111	6	111	3	filter_active_orders	2026-12-16 12:28:41.735373+03
166	3	112	6	112	3	filter_active_orders	2026-12-16 12:28:41.73538+03
167	3	113	6	113	3	filter_active_orders	2026-12-16 12:28:41.735388+03
168	3	114	6	114	3	filter_active_orders	2026-12-16 12:28:41.735395+03
169	3	115	6	115	3	filter_active_orders	2026-12-16 12:28:41.735401+03
170	3	116	6	116	3	filter_active_orders	2026-12-16 12:28:41.735409+03
171	3	117	6	117	3	filter_active_orders	2026-12-16 12:28:41.735416+03
172	3	118	6	118	3	filter_active_orders	2026-12-16 12:28:41.735423+03
173	3	119	6	119	3	filter_active_orders	2026-12-16 12:28:41.73543+03
174	3	120	6	120	3	filter_active_orders	2026-12-16 12:28:41.735437+03
175	3	121	6	121	3	filter_active_orders	2026-12-16 12:28:41.735444+03
176	3	122	6	122	3	filter_active_orders	2026-12-16 12:28:41.735451+03
177	3	123	6	123	3	filter_active_orders	2026-12-16 12:28:41.735458+03
178	3	124	6	124	3	filter_active_orders	2026-12-16 12:28:41.735481+03
179	3	125	6	125	3	filter_active_orders	2026-12-16 12:28:41.735489+03
180	3	127	6	127	3	filter_active_orders	2026-12-16 12:28:41.735496+03
181	3	128	6	128	3	filter_active_orders	2026-12-16 12:28:41.735503+03
182	3	129	6	129	3	filter_active_orders	2026-12-16 12:28:41.73551+03
183	3	130	6	130	3	filter_active_orders	2026-12-16 12:28:41.735518+03
184	3	131	6	131	3	filter_active_orders	2026-12-16 12:28:41.735525+03
185	3	132	6	132	3	filter_active_orders	2026-12-16 12:28:41.735532+03
186	3	133	6	133	3	filter_active_orders	2026-12-16 12:28:41.73554+03
187	3	134	6	134	3	filter_active_orders	2026-12-16 12:28:41.735547+03
188	3	135	6	135	3	filter_active_orders	2026-12-16 12:28:41.735554+03
189	3	136	6	136	3	filter_active_orders	2026-12-16 12:28:41.735562+03
190	3	137	6	137	3	filter_active_orders	2026-12-16 12:28:41.73557+03
191	3	138	6	138	3	filter_active_orders	2026-12-16 12:28:41.735578+03
192	3	139	6	139	3	filter_active_orders	2026-12-16 12:28:41.735585+03
193	3	140	6	140	3	filter_active_orders	2026-12-16 12:28:41.735592+03
194	3	141	6	141	3	filter_active_orders	2026-12-16 12:28:41.7356+03
195	3	142	6	142	3	filter_active_orders	2026-12-16 12:28:41.735608+03
196	3	143	6	143	3	filter_active_orders	2026-12-16 12:28:41.735615+03
197	3	145	6	145	3	filter_active_orders	2026-12-16 12:28:41.735622+03
198	3	146	6	146	3	filter_active_orders	2026-12-16 12:28:41.735629+03
199	3	147	6	147	3	filter_active_orders	2026-12-16 12:28:41.735637+03
200	3	148	6	148	3	filter_active_orders	2026-12-16 12:28:41.735644+03
201	3	149	6	149	3	filter_active_orders	2026-12-16 12:28:41.735651+03
202	3	150	6	150	3	filter_active_orders	2026-12-16 12:28:41.735659+03
203	3	151	6	151	3	filter_active_orders	2026-12-16 12:28:41.735667+03
204	3	152	6	152	3	filter_active_orders	2026-12-16 12:28:41.735674+03
205	3	153	6	153	3	filter_active_orders	2026-12-16 12:28:41.735681+03
206	3	154	6	154	3	filter_active_orders	2026-12-16 12:28:41.735688+03
207	3	155	6	155	3	filter_active_orders	2026-12-16 12:28:41.735696+03
208	3	156	6	156	3	filter_active_orders	2026-12-16 12:28:41.735703+03
209	3	157	6	157	3	filter_active_orders	2026-12-16 12:28:41.73571+03
210	3	158	6	158	3	filter_active_orders	2026-12-16 12:28:41.735719+03
211	3	159	6	159	3	filter_active_orders	2026-12-16 12:28:41.735726+03
212	3	160	6	160	3	filter_active_orders	2026-12-16 12:28:41.735734+03
213	3	161	6	161	3	filter_active_orders	2026-12-16 12:28:41.735741+03
214	3	163	6	163	3	filter_active_orders	2026-12-16 12:28:41.735748+03
215	3	164	6	164	3	filter_active_orders	2026-12-16 12:28:41.735755+03
216	3	165	6	165	3	filter_active_orders	2026-12-16 12:28:41.735762+03
217	3	166	6	166	3	filter_active_orders	2026-12-16 12:28:41.73577+03
218	3	167	6	167	3	filter_active_orders	2026-12-16 12:28:41.735777+03
219	3	168	6	168	3	filter_active_orders	2026-12-16 12:28:41.735785+03
220	3	169	6	169	3	filter_active_orders	2026-12-16 12:28:41.735792+03
221	3	170	6	170	3	filter_active_orders	2026-12-16 12:28:41.735799+03
222	3	171	6	171	3	filter_active_orders	2026-12-16 12:28:41.735806+03
223	3	172	6	172	3	filter_active_orders	2026-12-16 12:28:41.735813+03
224	3	173	6	173	3	filter_active_orders	2026-12-16 12:28:41.735821+03
225	3	174	6	174	3	filter_active_orders	2026-12-16 12:28:41.735828+03
226	3	175	6	175	3	filter_active_orders	2026-12-16 12:28:41.735836+03
227	3	176	6	176	3	filter_active_orders	2026-12-16 12:28:41.735844+03
228	3	177	6	177	3	filter_active_orders	2026-12-16 12:28:41.735975+03
229	3	178	6	178	3	filter_active_orders	2026-12-16 12:28:41.735987+03
230	3	179	6	179	3	filter_active_orders	2026-12-16 12:28:41.735995+03
231	4	1	7	1	4	fx_convert_rub	2026-12-16 12:28:41.757441+03
232	4	2	7	2	4	fx_convert_rub	2026-12-16 12:28:41.757493+03
233	4	3	7	3	4	fx_convert_rub	2026-12-16 12:28:41.757502+03
234	4	4	7	4	4	fx_convert_rub	2026-12-16 12:28:41.75751+03
235	4	5	7	5	4	fx_convert_rub	2026-12-16 12:28:41.757518+03
236	4	6	7	6	4	fx_convert_rub	2026-12-16 12:28:41.757525+03
237	4	7	7	7	4	fx_convert_rub	2026-12-16 12:28:41.757532+03
238	4	8	7	8	4	fx_convert_rub	2026-12-16 12:28:41.757541+03
239	4	9	7	9	4	fx_convert_rub	2026-12-16 12:28:41.757548+03
240	4	10	7	10	4	fx_convert_rub	2026-12-16 12:28:41.757555+03
241	4	11	7	11	4	fx_convert_rub	2026-12-16 12:28:41.757563+03
242	4	12	7	12	4	fx_convert_rub	2026-12-16 12:28:41.757571+03
243	4	13	7	13	4	fx_convert_rub	2026-12-16 12:28:41.757578+03
244	4	14	7	14	4	fx_convert_rub	2026-12-16 12:28:41.757586+03
245	4	15	7	15	4	fx_convert_rub	2026-12-16 12:28:41.757593+03
246	4	16	7	16	4	fx_convert_rub	2026-12-16 12:28:41.757601+03
247	4	17	7	17	4	fx_convert_rub	2026-12-16 12:28:41.757609+03
248	4	19	7	19	4	fx_convert_rub	2026-12-16 12:28:41.757617+03
249	4	20	7	20	4	fx_convert_rub	2026-12-16 12:28:41.757624+03
250	4	21	7	21	4	fx_convert_rub	2026-12-16 12:28:41.757632+03
251	4	22	7	22	4	fx_convert_rub	2026-12-16 12:28:41.757639+03
252	4	23	7	23	4	fx_convert_rub	2026-12-16 12:28:41.757647+03
253	4	24	7	24	4	fx_convert_rub	2026-12-16 12:28:41.757654+03
254	4	25	7	25	4	fx_convert_rub	2026-12-16 12:28:41.757661+03
255	4	26	7	26	4	fx_convert_rub	2026-12-16 12:28:41.75767+03
256	4	27	7	27	4	fx_convert_rub	2026-12-16 12:28:41.757678+03
257	4	28	7	28	4	fx_convert_rub	2026-12-16 12:28:41.757685+03
258	4	29	7	29	4	fx_convert_rub	2026-12-16 12:28:41.757703+03
259	4	30	7	30	4	fx_convert_rub	2026-12-16 12:28:41.757711+03
260	4	31	7	31	4	fx_convert_rub	2026-12-16 12:28:41.757718+03
261	4	32	7	32	4	fx_convert_rub	2026-12-16 12:28:41.757726+03
262	4	33	7	33	4	fx_convert_rub	2026-12-16 12:28:41.757733+03
263	4	34	7	34	4	fx_convert_rub	2026-12-16 12:28:41.757741+03
264	4	35	7	35	4	fx_convert_rub	2026-12-16 12:28:41.757749+03
265	4	37	7	37	4	fx_convert_rub	2026-12-16 12:28:41.757757+03
266	4	38	7	38	4	fx_convert_rub	2026-12-16 12:28:41.757764+03
267	4	39	7	39	4	fx_convert_rub	2026-12-16 12:28:41.757772+03
268	4	40	7	40	4	fx_convert_rub	2026-12-16 12:28:41.757779+03
269	4	41	7	41	4	fx_convert_rub	2026-12-16 12:28:41.757786+03
270	4	42	7	42	4	fx_convert_rub	2026-12-16 12:28:41.75785+03
271	4	43	7	43	4	fx_convert_rub	2026-12-16 12:28:41.757861+03
272	4	44	7	44	4	fx_convert_rub	2026-12-16 12:28:41.757869+03
273	4	45	7	45	4	fx_convert_rub	2026-12-16 12:28:41.757876+03
274	4	46	7	46	4	fx_convert_rub	2026-12-16 12:28:41.757883+03
275	4	47	7	47	4	fx_convert_rub	2026-12-16 12:28:41.757891+03
276	4	48	7	48	4	fx_convert_rub	2026-12-16 12:28:41.757898+03
277	4	49	7	49	4	fx_convert_rub	2026-12-16 12:28:41.757905+03
278	4	50	7	50	4	fx_convert_rub	2026-12-16 12:28:41.757912+03
279	4	51	7	51	4	fx_convert_rub	2026-12-16 12:28:41.757921+03
280	4	52	7	52	4	fx_convert_rub	2026-12-16 12:28:41.757928+03
281	4	53	7	53	4	fx_convert_rub	2026-12-16 12:28:41.757936+03
282	4	55	7	55	4	fx_convert_rub	2026-12-16 12:28:41.757943+03
283	4	56	7	56	4	fx_convert_rub	2026-12-16 12:28:41.75795+03
284	4	57	7	57	4	fx_convert_rub	2026-12-16 12:28:41.757957+03
285	4	58	7	58	4	fx_convert_rub	2026-12-16 12:28:41.757964+03
286	4	59	7	59	4	fx_convert_rub	2026-12-16 12:28:41.757971+03
287	4	60	7	60	4	fx_convert_rub	2026-12-16 12:28:41.75798+03
288	4	61	7	61	4	fx_convert_rub	2026-12-16 12:28:41.757987+03
289	4	62	7	62	4	fx_convert_rub	2026-12-16 12:28:41.757995+03
290	4	63	7	63	4	fx_convert_rub	2026-12-16 12:28:41.758002+03
291	4	64	7	64	4	fx_convert_rub	2026-12-16 12:28:41.758009+03
292	4	65	7	65	4	fx_convert_rub	2026-12-16 12:28:41.758017+03
293	4	66	7	66	4	fx_convert_rub	2026-12-16 12:28:41.758024+03
294	4	67	7	67	4	fx_convert_rub	2026-12-16 12:28:41.758031+03
295	4	68	7	68	4	fx_convert_rub	2026-12-16 12:28:41.758039+03
296	4	69	7	69	4	fx_convert_rub	2026-12-16 12:28:41.758047+03
297	4	70	7	70	4	fx_convert_rub	2026-12-16 12:28:41.758054+03
298	4	71	7	71	4	fx_convert_rub	2026-12-16 12:28:41.758061+03
299	4	73	7	73	4	fx_convert_rub	2026-12-16 12:28:41.758069+03
300	4	74	7	74	4	fx_convert_rub	2026-12-16 12:28:41.758076+03
301	4	75	7	75	4	fx_convert_rub	2026-12-16 12:28:41.758083+03
302	4	76	7	76	4	fx_convert_rub	2026-12-16 12:28:41.75809+03
303	4	77	7	77	4	fx_convert_rub	2026-12-16 12:28:41.758097+03
304	4	78	7	78	4	fx_convert_rub	2026-12-16 12:28:41.758106+03
305	4	79	7	79	4	fx_convert_rub	2026-12-16 12:28:41.758113+03
306	4	80	7	80	4	fx_convert_rub	2026-12-16 12:28:41.758121+03
307	4	81	7	81	4	fx_convert_rub	2026-12-16 12:28:41.758128+03
308	4	82	7	82	4	fx_convert_rub	2026-12-16 12:28:41.758136+03
309	4	83	7	83	4	fx_convert_rub	2026-12-16 12:28:41.758143+03
310	4	84	7	84	4	fx_convert_rub	2026-12-16 12:28:41.758151+03
311	4	85	7	85	4	fx_convert_rub	2026-12-16 12:28:41.758158+03
312	4	86	7	86	4	fx_convert_rub	2026-12-16 12:28:41.758166+03
313	4	87	7	87	4	fx_convert_rub	2026-12-16 12:28:41.758173+03
314	4	88	7	88	4	fx_convert_rub	2026-12-16 12:28:41.75818+03
315	4	89	7	89	4	fx_convert_rub	2026-12-16 12:28:41.758188+03
316	4	91	7	91	4	fx_convert_rub	2026-12-16 12:28:41.758195+03
317	4	92	7	92	4	fx_convert_rub	2026-12-16 12:28:41.758202+03
318	4	93	7	93	4	fx_convert_rub	2026-12-16 12:28:41.758209+03
319	4	94	7	94	4	fx_convert_rub	2026-12-16 12:28:41.758216+03
320	4	95	7	95	4	fx_convert_rub	2026-12-16 12:28:41.758224+03
321	4	96	7	96	4	fx_convert_rub	2026-12-16 12:28:41.758231+03
322	4	97	7	97	4	fx_convert_rub	2026-12-16 12:28:41.758239+03
323	4	98	7	98	4	fx_convert_rub	2026-12-16 12:28:41.758246+03
324	4	99	7	99	4	fx_convert_rub	2026-12-16 12:28:41.758253+03
325	4	100	7	100	4	fx_convert_rub	2026-12-16 12:28:41.75826+03
326	4	101	7	101	4	fx_convert_rub	2026-12-16 12:28:41.758268+03
327	4	102	7	102	4	fx_convert_rub	2026-12-16 12:28:41.758275+03
328	4	103	7	103	4	fx_convert_rub	2026-12-16 12:28:41.758283+03
329	4	104	7	104	4	fx_convert_rub	2026-12-16 12:28:41.75829+03
330	4	105	7	105	4	fx_convert_rub	2026-12-16 12:28:41.758298+03
331	4	106	7	106	4	fx_convert_rub	2026-12-16 12:28:41.758305+03
332	4	107	7	107	4	fx_convert_rub	2026-12-16 12:28:41.758312+03
333	4	109	7	109	4	fx_convert_rub	2026-12-16 12:28:41.75832+03
334	4	110	7	110	4	fx_convert_rub	2026-12-16 12:28:41.758327+03
335	4	111	7	111	4	fx_convert_rub	2026-12-16 12:28:41.758335+03
336	4	112	7	112	4	fx_convert_rub	2026-12-16 12:28:41.758344+03
337	4	113	7	113	4	fx_convert_rub	2026-12-16 12:28:41.758352+03
338	4	114	7	114	4	fx_convert_rub	2026-12-16 12:28:41.75836+03
339	4	115	7	115	4	fx_convert_rub	2026-12-16 12:28:41.758367+03
340	4	116	7	116	4	fx_convert_rub	2026-12-16 12:28:41.758375+03
341	4	117	7	117	4	fx_convert_rub	2026-12-16 12:28:41.758382+03
342	4	118	7	118	4	fx_convert_rub	2026-12-16 12:28:41.75839+03
343	4	119	7	119	4	fx_convert_rub	2026-12-16 12:28:41.758397+03
344	4	120	7	120	4	fx_convert_rub	2026-12-16 12:28:41.758405+03
345	4	121	7	121	4	fx_convert_rub	2026-12-16 12:28:41.758413+03
346	4	122	7	122	4	fx_convert_rub	2026-12-16 12:28:41.758421+03
347	4	123	7	123	4	fx_convert_rub	2026-12-16 12:28:41.758428+03
348	4	124	7	124	4	fx_convert_rub	2026-12-16 12:28:41.758436+03
349	4	125	7	125	4	fx_convert_rub	2026-12-16 12:28:41.758443+03
350	4	127	7	127	4	fx_convert_rub	2026-12-16 12:28:41.75845+03
351	4	128	7	128	4	fx_convert_rub	2026-12-16 12:28:41.758458+03
352	4	129	7	129	4	fx_convert_rub	2026-12-16 12:28:41.758465+03
353	4	130	7	130	4	fx_convert_rub	2026-12-16 12:28:41.758474+03
354	4	131	7	131	4	fx_convert_rub	2026-12-16 12:28:41.758481+03
355	4	132	7	132	4	fx_convert_rub	2026-12-16 12:28:41.758488+03
356	4	133	7	133	4	fx_convert_rub	2026-12-16 12:28:41.758495+03
357	4	134	7	134	4	fx_convert_rub	2026-12-16 12:28:41.758503+03
358	4	135	7	135	4	fx_convert_rub	2026-12-16 12:28:41.75851+03
359	4	136	7	136	4	fx_convert_rub	2026-12-16 12:28:41.758518+03
360	4	137	7	137	4	fx_convert_rub	2026-12-16 12:28:41.758526+03
361	4	138	7	138	4	fx_convert_rub	2026-12-16 12:28:41.758534+03
362	4	139	7	139	4	fx_convert_rub	2026-12-16 12:28:41.758542+03
363	4	140	7	140	4	fx_convert_rub	2026-12-16 12:28:41.75855+03
364	4	141	7	141	4	fx_convert_rub	2026-12-16 12:28:41.758558+03
365	4	142	7	142	4	fx_convert_rub	2026-12-16 12:28:41.758566+03
366	4	143	7	143	4	fx_convert_rub	2026-12-16 12:28:41.758573+03
367	4	145	7	145	4	fx_convert_rub	2026-12-16 12:28:41.758597+03
368	4	146	7	146	4	fx_convert_rub	2026-12-16 12:28:41.758605+03
369	4	147	7	147	4	fx_convert_rub	2026-12-16 12:28:41.758613+03
370	4	148	7	148	4	fx_convert_rub	2026-12-16 12:28:41.758621+03
371	4	149	7	149	4	fx_convert_rub	2026-12-16 12:28:41.758628+03
372	4	150	7	150	4	fx_convert_rub	2026-12-16 12:28:41.758636+03
373	4	151	7	151	4	fx_convert_rub	2026-12-16 12:28:41.758644+03
374	4	152	7	152	4	fx_convert_rub	2026-12-16 12:28:41.758651+03
375	4	153	7	153	4	fx_convert_rub	2026-12-16 12:28:41.758659+03
376	4	154	7	154	4	fx_convert_rub	2026-12-16 12:28:41.758667+03
377	4	155	7	155	4	fx_convert_rub	2026-12-16 12:28:41.758675+03
378	4	156	7	156	4	fx_convert_rub	2026-12-16 12:28:41.758683+03
379	4	157	7	157	4	fx_convert_rub	2026-12-16 12:28:41.758691+03
380	4	158	7	158	4	fx_convert_rub	2026-12-16 12:28:41.758698+03
381	4	159	7	159	4	fx_convert_rub	2026-12-16 12:28:41.758706+03
382	4	160	7	160	4	fx_convert_rub	2026-12-16 12:28:41.758713+03
383	4	161	7	161	4	fx_convert_rub	2026-12-16 12:28:41.75872+03
384	4	163	7	163	4	fx_convert_rub	2026-12-16 12:28:41.758728+03
385	4	164	7	164	4	fx_convert_rub	2026-12-16 12:28:41.758736+03
386	4	165	7	165	4	fx_convert_rub	2026-12-16 12:28:41.758744+03
387	4	166	7	166	4	fx_convert_rub	2026-12-16 12:28:41.758751+03
388	4	167	7	167	4	fx_convert_rub	2026-12-16 12:28:41.758759+03
389	4	168	7	168	4	fx_convert_rub	2026-12-16 12:28:41.758766+03
390	4	169	7	169	4	fx_convert_rub	2026-12-16 12:28:41.758774+03
391	4	170	7	170	4	fx_convert_rub	2026-12-16 12:28:41.758781+03
392	4	171	7	171	4	fx_convert_rub	2026-12-16 12:28:41.758789+03
393	4	172	7	172	4	fx_convert_rub	2026-12-16 12:28:41.758796+03
394	4	173	7	173	4	fx_convert_rub	2026-12-16 12:28:41.758805+03
395	4	174	7	174	4	fx_convert_rub	2026-12-16 12:28:41.758812+03
396	4	175	7	175	4	fx_convert_rub	2026-12-16 12:28:41.758819+03
397	4	176	7	176	4	fx_convert_rub	2026-12-16 12:28:41.758828+03
398	4	177	7	177	4	fx_convert_rub	2026-12-16 12:28:41.758835+03
399	4	178	7	178	4	fx_convert_rub	2026-12-16 12:28:41.758843+03
400	4	179	7	179	4	fx_convert_rub	2026-12-16 12:28:41.75885+03
401	6	1	8	1	5	join_stg_orders	2026-12-16 12:28:41.781479+03
402	6	2	8	2	5	join_stg_orders	2026-12-16 12:28:41.781547+03
403	6	3	8	3	5	join_stg_orders	2026-12-16 12:28:41.781584+03
404	6	4	8	4	5	join_stg_orders	2026-12-16 12:28:41.781595+03
405	6	5	8	5	5	join_stg_orders	2026-12-16 12:28:41.781606+03
406	6	6	8	6	5	join_stg_orders	2026-12-16 12:28:41.781614+03
407	6	7	8	7	5	join_stg_orders	2026-12-16 12:28:41.781627+03
408	6	8	8	8	5	join_stg_orders	2026-12-16 12:28:41.781635+03
409	6	9	8	9	5	join_stg_orders	2026-12-16 12:28:41.783534+03
410	6	10	8	10	5	join_stg_orders	2026-12-16 12:28:41.78374+03
411	6	11	8	11	5	join_stg_orders	2026-12-16 12:28:41.783773+03
412	6	12	8	12	5	join_stg_orders	2026-12-16 12:28:41.783794+03
413	6	13	8	13	5	join_stg_orders	2026-12-16 12:28:41.783818+03
414	6	14	8	14	5	join_stg_orders	2026-12-16 12:28:41.783841+03
415	6	15	8	15	5	join_stg_orders	2026-12-16 12:28:41.783865+03
416	6	16	8	16	5	join_stg_orders	2026-12-16 12:28:41.783887+03
417	6	17	8	17	5	join_stg_orders	2026-12-16 12:28:41.783913+03
418	6	19	8	19	5	join_stg_orders	2026-12-16 12:28:41.783938+03
419	6	20	8	20	5	join_stg_orders	2026-12-16 12:28:41.783955+03
420	6	21	8	21	5	join_stg_orders	2026-12-16 12:28:41.783977+03
421	6	22	8	22	5	join_stg_orders	2026-12-16 12:28:41.783988+03
422	6	23	8	23	5	join_stg_orders	2026-12-16 12:28:41.784002+03
423	6	24	8	24	5	join_stg_orders	2026-12-16 12:28:41.784011+03
424	6	25	8	25	5	join_stg_orders	2026-12-16 12:28:41.78402+03
425	6	26	8	26	5	join_stg_orders	2026-12-16 12:28:41.78403+03
426	6	27	8	27	5	join_stg_orders	2026-12-16 12:28:41.784042+03
427	6	28	8	28	5	join_stg_orders	2026-12-16 12:28:41.784056+03
428	6	29	8	29	5	join_stg_orders	2026-12-16 12:28:41.784067+03
429	6	30	8	30	5	join_stg_orders	2026-12-16 12:28:41.784085+03
430	6	31	8	31	5	join_stg_orders	2026-12-16 12:28:41.784097+03
431	6	32	8	32	5	join_stg_orders	2026-12-16 12:28:41.784106+03
432	6	33	8	33	5	join_stg_orders	2026-12-16 12:28:41.784117+03
433	6	34	8	34	5	join_stg_orders	2026-12-16 12:28:41.784127+03
434	6	35	8	35	5	join_stg_orders	2026-12-16 12:28:41.784539+03
435	6	37	8	37	5	join_stg_orders	2026-12-16 12:28:41.784551+03
436	6	38	8	38	5	join_stg_orders	2026-12-16 12:28:41.784562+03
437	6	39	8	39	5	join_stg_orders	2026-12-16 12:28:41.784572+03
438	6	40	8	40	5	join_stg_orders	2026-12-16 12:28:41.784581+03
439	6	41	8	41	5	join_stg_orders	2026-12-16 12:28:41.78459+03
440	6	42	8	42	5	join_stg_orders	2026-12-16 12:28:41.784599+03
441	6	43	8	43	5	join_stg_orders	2026-12-16 12:28:41.784617+03
442	6	44	8	44	5	join_stg_orders	2026-12-16 12:28:41.784646+03
443	6	45	8	45	5	join_stg_orders	2026-12-16 12:28:41.784667+03
444	6	46	8	46	5	join_stg_orders	2026-12-16 12:28:41.78468+03
445	6	47	8	47	5	join_stg_orders	2026-12-16 12:28:41.784692+03
446	6	48	8	48	5	join_stg_orders	2026-12-16 12:28:41.784706+03
447	6	49	8	49	5	join_stg_orders	2026-12-16 12:28:41.784719+03
448	6	50	8	50	5	join_stg_orders	2026-12-16 12:28:41.784732+03
449	6	51	8	51	5	join_stg_orders	2026-12-16 12:28:41.784748+03
450	6	52	8	52	5	join_stg_orders	2026-12-16 12:28:41.784763+03
451	6	53	8	53	5	join_stg_orders	2026-12-16 12:28:41.784776+03
452	6	55	8	55	5	join_stg_orders	2026-12-16 12:28:41.784789+03
453	6	56	8	56	5	join_stg_orders	2026-12-16 12:28:41.784802+03
454	6	57	8	57	5	join_stg_orders	2026-12-16 12:28:41.784815+03
455	6	58	8	58	5	join_stg_orders	2026-12-16 12:28:41.784827+03
456	6	59	8	59	5	join_stg_orders	2026-12-16 12:28:41.784841+03
457	6	60	8	60	5	join_stg_orders	2026-12-16 12:28:41.784855+03
458	6	61	8	61	5	join_stg_orders	2026-12-16 12:28:41.784869+03
459	6	62	8	62	5	join_stg_orders	2026-12-16 12:28:41.784882+03
460	6	63	8	63	5	join_stg_orders	2026-12-16 12:28:41.784895+03
461	6	64	8	64	5	join_stg_orders	2026-12-16 12:28:41.784908+03
462	6	65	8	65	5	join_stg_orders	2026-12-16 12:28:41.784921+03
463	6	66	8	66	5	join_stg_orders	2026-12-16 12:28:41.784936+03
464	6	67	8	67	5	join_stg_orders	2026-12-16 12:28:41.785036+03
465	6	68	8	68	5	join_stg_orders	2026-12-16 12:28:41.785066+03
466	6	69	8	69	5	join_stg_orders	2026-12-16 12:28:41.78508+03
467	6	70	8	70	5	join_stg_orders	2026-12-16 12:28:41.785093+03
468	6	71	8	71	5	join_stg_orders	2026-12-16 12:28:41.785108+03
469	6	73	8	73	5	join_stg_orders	2026-12-16 12:28:41.785121+03
470	6	74	8	74	5	join_stg_orders	2026-12-16 12:28:41.785135+03
471	6	75	8	75	5	join_stg_orders	2026-12-16 12:28:41.785148+03
472	6	76	8	76	5	join_stg_orders	2026-12-16 12:28:41.785162+03
473	6	77	8	77	5	join_stg_orders	2026-12-16 12:28:41.785177+03
474	6	78	8	78	5	join_stg_orders	2026-12-16 12:28:41.785224+03
475	6	79	8	79	5	join_stg_orders	2026-12-16 12:28:41.785254+03
476	6	80	8	80	5	join_stg_orders	2026-12-16 12:28:41.785268+03
477	6	81	8	81	5	join_stg_orders	2026-12-16 12:28:41.785278+03
478	6	82	8	82	5	join_stg_orders	2026-12-16 12:28:41.785288+03
479	6	83	8	83	5	join_stg_orders	2026-12-16 12:28:41.785297+03
480	6	84	8	84	5	join_stg_orders	2026-12-16 12:28:41.785307+03
481	6	85	8	85	5	join_stg_orders	2026-12-16 12:28:41.785316+03
482	6	86	8	86	5	join_stg_orders	2026-12-16 12:28:41.78533+03
483	6	87	8	87	5	join_stg_orders	2026-12-16 12:28:41.78534+03
484	6	88	8	88	5	join_stg_orders	2026-12-16 12:28:41.785349+03
485	6	89	8	89	5	join_stg_orders	2026-12-16 12:28:41.785363+03
486	6	91	8	91	5	join_stg_orders	2026-12-16 12:28:41.785373+03
487	6	92	8	92	5	join_stg_orders	2026-12-16 12:28:41.785382+03
488	6	93	8	93	5	join_stg_orders	2026-12-16 12:28:41.785396+03
489	6	94	8	94	5	join_stg_orders	2026-12-16 12:28:41.785413+03
490	6	95	8	95	5	join_stg_orders	2026-12-16 12:28:41.78543+03
491	6	96	8	96	5	join_stg_orders	2026-12-16 12:28:41.785446+03
492	6	97	8	97	5	join_stg_orders	2026-12-16 12:28:41.785465+03
493	6	98	8	98	5	join_stg_orders	2026-12-16 12:28:41.785482+03
494	6	99	8	99	5	join_stg_orders	2026-12-16 12:28:41.785501+03
495	6	100	8	100	5	join_stg_orders	2026-12-16 12:28:41.785532+03
496	6	101	8	101	5	join_stg_orders	2026-12-16 12:28:41.785551+03
497	6	102	8	102	5	join_stg_orders	2026-12-16 12:28:41.785611+03
498	6	103	8	103	5	join_stg_orders	2026-12-16 12:28:41.785643+03
499	6	104	8	104	5	join_stg_orders	2026-12-16 12:28:41.785659+03
500	6	105	8	105	5	join_stg_orders	2026-12-16 12:28:41.785673+03
501	6	106	8	106	5	join_stg_orders	2026-12-16 12:28:41.785687+03
502	6	107	8	107	5	join_stg_orders	2026-12-16 12:28:41.785701+03
503	6	109	8	109	5	join_stg_orders	2026-12-16 12:28:41.785715+03
504	6	110	8	110	5	join_stg_orders	2026-12-16 12:28:41.785729+03
505	6	111	8	111	5	join_stg_orders	2026-12-16 12:28:41.785743+03
506	6	112	8	112	5	join_stg_orders	2026-12-16 12:28:41.785758+03
507	6	113	8	113	5	join_stg_orders	2026-12-16 12:28:41.785771+03
508	6	114	8	114	5	join_stg_orders	2026-12-16 12:28:41.785785+03
509	6	115	8	115	5	join_stg_orders	2026-12-16 12:28:41.785799+03
510	6	116	8	116	5	join_stg_orders	2026-12-16 12:28:41.785813+03
511	6	117	8	117	5	join_stg_orders	2026-12-16 12:28:41.785827+03
512	6	118	8	118	5	join_stg_orders	2026-12-16 12:28:41.785841+03
513	6	119	8	119	5	join_stg_orders	2026-12-16 12:28:41.785855+03
514	6	120	8	120	5	join_stg_orders	2026-12-16 12:28:41.785871+03
515	6	121	8	121	5	join_stg_orders	2026-12-16 12:28:41.785888+03
516	6	122	8	122	5	join_stg_orders	2026-12-16 12:28:41.785904+03
517	6	123	8	123	5	join_stg_orders	2026-12-16 12:28:41.785917+03
518	6	124	8	124	5	join_stg_orders	2026-12-16 12:28:41.785932+03
519	6	125	8	125	5	join_stg_orders	2026-12-16 12:28:41.785947+03
520	6	127	8	127	5	join_stg_orders	2026-12-16 12:28:41.78596+03
521	6	128	8	128	5	join_stg_orders	2026-12-16 12:28:41.785975+03
522	6	129	8	129	5	join_stg_orders	2026-12-16 12:28:41.785996+03
523	6	130	8	130	5	join_stg_orders	2026-12-16 12:28:41.786017+03
524	6	131	8	131	5	join_stg_orders	2026-12-16 12:28:41.786033+03
525	6	132	8	132	5	join_stg_orders	2026-12-16 12:28:41.786057+03
526	6	133	8	133	5	join_stg_orders	2026-12-16 12:28:41.786077+03
527	6	134	8	134	5	join_stg_orders	2026-12-16 12:28:41.786102+03
528	6	135	8	135	5	join_stg_orders	2026-12-16 12:28:41.786129+03
529	6	136	8	136	5	join_stg_orders	2026-12-16 12:28:41.786152+03
530	6	137	8	137	5	join_stg_orders	2026-12-16 12:28:41.786178+03
531	6	138	8	138	5	join_stg_orders	2026-12-16 12:28:41.786211+03
532	6	139	8	139	5	join_stg_orders	2026-12-16 12:28:41.78627+03
533	6	140	8	140	5	join_stg_orders	2026-12-16 12:28:41.786324+03
534	6	141	8	141	5	join_stg_orders	2026-12-16 12:28:41.786352+03
535	6	142	8	142	5	join_stg_orders	2026-12-16 12:28:41.786378+03
536	6	143	8	143	5	join_stg_orders	2026-12-16 12:28:41.786405+03
537	6	145	8	145	5	join_stg_orders	2026-12-16 12:28:41.786427+03
538	6	146	8	146	5	join_stg_orders	2026-12-16 12:28:41.78645+03
539	6	147	8	147	5	join_stg_orders	2026-12-16 12:28:41.786484+03
540	6	148	8	148	5	join_stg_orders	2026-12-16 12:28:41.786519+03
541	6	149	8	149	5	join_stg_orders	2026-12-16 12:28:41.786538+03
542	6	150	8	150	5	join_stg_orders	2026-12-16 12:28:41.786561+03
543	6	151	8	151	5	join_stg_orders	2026-12-16 12:28:41.786582+03
544	6	152	8	152	5	join_stg_orders	2026-12-16 12:28:41.786601+03
545	6	153	8	153	5	join_stg_orders	2026-12-16 12:28:41.786622+03
546	6	154	8	154	5	join_stg_orders	2026-12-16 12:28:41.786665+03
547	6	155	8	155	5	join_stg_orders	2026-12-16 12:28:41.786698+03
548	6	156	8	156	5	join_stg_orders	2026-12-16 12:28:41.786736+03
549	6	157	8	157	5	join_stg_orders	2026-12-16 12:28:41.786759+03
550	6	158	8	158	5	join_stg_orders	2026-12-16 12:28:41.786779+03
551	6	159	8	159	5	join_stg_orders	2026-12-16 12:28:41.786814+03
552	6	160	8	160	5	join_stg_orders	2026-12-16 12:28:41.786832+03
553	6	161	8	161	5	join_stg_orders	2026-12-16 12:28:41.78685+03
554	6	163	8	163	5	join_stg_orders	2026-12-16 12:28:41.786866+03
555	6	164	8	164	5	join_stg_orders	2026-12-16 12:28:41.786884+03
556	6	165	8	165	5	join_stg_orders	2026-12-16 12:28:41.786901+03
557	6	166	8	166	5	join_stg_orders	2026-12-16 12:28:41.78692+03
558	6	167	8	167	5	join_stg_orders	2026-12-16 12:28:41.786948+03
559	6	168	8	168	5	join_stg_orders	2026-12-16 12:28:41.786963+03
560	6	169	8	169	5	join_stg_orders	2026-12-16 12:28:41.786978+03
561	6	170	8	170	5	join_stg_orders	2026-12-16 12:28:41.787062+03
562	6	171	8	171	5	join_stg_orders	2026-12-16 12:28:41.787082+03
563	6	172	8	172	5	join_stg_orders	2026-12-16 12:28:41.787101+03
564	6	173	8	173	5	join_stg_orders	2026-12-16 12:28:41.787116+03
565	6	174	8	174	5	join_stg_orders	2026-12-16 12:28:41.787132+03
566	6	175	8	175	5	join_stg_orders	2026-12-16 12:28:41.787147+03
567	6	176	8	176	5	join_stg_orders	2026-12-16 12:28:41.787164+03
568	6	177	8	177	5	join_stg_orders	2026-12-16 12:28:41.787181+03
569	6	178	8	178	5	join_stg_orders	2026-12-16 12:28:41.787202+03
570	6	179	8	179	5	join_stg_orders	2026-12-16 12:28:41.787217+03
571	7	1	8	1	5	join_stg_payments	2026-12-16 12:28:41.791757+03
572	7	2	8	2	5	join_stg_payments	2026-12-16 12:28:41.792028+03
573	7	3	8	3	5	join_stg_payments	2026-12-16 12:28:41.792042+03
574	7	4	8	4	5	join_stg_payments	2026-12-16 12:28:41.792058+03
575	7	5	8	5	5	join_stg_payments	2026-12-16 12:28:41.792073+03
576	7	6	8	6	5	join_stg_payments	2026-12-16 12:28:41.792083+03
577	7	7	8	7	5	join_stg_payments	2026-12-16 12:28:41.792095+03
578	7	8	8	8	5	join_stg_payments	2026-12-16 12:28:41.792105+03
579	7	9	8	9	5	join_stg_payments	2026-12-16 12:28:41.792118+03
580	7	10	8	10	5	join_stg_payments	2026-12-16 12:28:41.792135+03
581	7	11	8	11	5	join_stg_payments	2026-12-16 12:28:41.792149+03
582	7	12	8	12	5	join_stg_payments	2026-12-16 12:28:41.792161+03
583	7	13	8	13	5	join_stg_payments	2026-12-16 12:28:41.792173+03
584	7	14	8	14	5	join_stg_payments	2026-12-16 12:28:41.792184+03
585	7	15	8	15	5	join_stg_payments	2026-12-16 12:28:41.792197+03
586	7	16	8	16	5	join_stg_payments	2026-12-16 12:28:41.792206+03
587	7	17	8	17	5	join_stg_payments	2026-12-16 12:28:41.792216+03
588	7	19	8	19	5	join_stg_payments	2026-12-16 12:28:41.79223+03
589	7	20	8	20	5	join_stg_payments	2026-12-16 12:28:41.79224+03
590	7	21	8	21	5	join_stg_payments	2026-12-16 12:28:41.79225+03
591	7	22	8	22	5	join_stg_payments	2026-12-16 12:28:41.79226+03
592	7	23	8	23	5	join_stg_payments	2026-12-16 12:28:41.792271+03
593	7	24	8	24	5	join_stg_payments	2026-12-16 12:28:41.792279+03
594	7	25	8	25	5	join_stg_payments	2026-12-16 12:28:41.792288+03
595	7	26	8	26	5	join_stg_payments	2026-12-16 12:28:41.7923+03
596	7	27	8	27	5	join_stg_payments	2026-12-16 12:28:41.792316+03
597	7	28	8	28	5	join_stg_payments	2026-12-16 12:28:41.792325+03
598	7	29	8	29	5	join_stg_payments	2026-12-16 12:28:41.792336+03
599	7	30	8	30	5	join_stg_payments	2026-12-16 12:28:41.792345+03
600	7	31	8	31	5	join_stg_payments	2026-12-16 12:28:41.792355+03
601	7	32	8	32	5	join_stg_payments	2026-12-16 12:28:41.792364+03
602	7	33	8	33	5	join_stg_payments	2026-12-16 12:28:41.792373+03
603	7	34	8	34	5	join_stg_payments	2026-12-16 12:28:41.792383+03
604	7	35	8	35	5	join_stg_payments	2026-12-16 12:28:41.792394+03
605	7	37	8	37	5	join_stg_payments	2026-12-16 12:28:41.792404+03
606	7	38	8	38	5	join_stg_payments	2026-12-16 12:28:41.792415+03
607	7	39	8	39	5	join_stg_payments	2026-12-16 12:28:41.792425+03
608	7	40	8	40	5	join_stg_payments	2026-12-16 12:28:41.792437+03
609	7	41	8	41	5	join_stg_payments	2026-12-16 12:28:41.792447+03
610	7	42	8	42	5	join_stg_payments	2026-12-16 12:28:41.792456+03
611	7	43	8	43	5	join_stg_payments	2026-12-16 12:28:41.792466+03
612	7	44	8	44	5	join_stg_payments	2026-12-16 12:28:41.792478+03
613	7	45	8	45	5	join_stg_payments	2026-12-16 12:28:41.792489+03
614	7	46	8	46	5	join_stg_payments	2026-12-16 12:28:41.792498+03
615	7	47	8	47	5	join_stg_payments	2026-12-16 12:28:41.792507+03
616	7	48	8	48	5	join_stg_payments	2026-12-16 12:28:41.792516+03
617	7	49	8	49	5	join_stg_payments	2026-12-16 12:28:41.792525+03
618	7	50	8	50	5	join_stg_payments	2026-12-16 12:28:41.792533+03
619	7	51	8	51	5	join_stg_payments	2026-12-16 12:28:41.792542+03
620	7	52	8	52	5	join_stg_payments	2026-12-16 12:28:41.792554+03
621	7	53	8	53	5	join_stg_payments	2026-12-16 12:28:41.792563+03
622	7	55	8	55	5	join_stg_payments	2026-12-16 12:28:41.792574+03
623	7	56	8	56	5	join_stg_payments	2026-12-16 12:28:41.792583+03
624	7	57	8	57	5	join_stg_payments	2026-12-16 12:28:41.792594+03
625	7	58	8	58	5	join_stg_payments	2026-12-16 12:28:41.792602+03
626	7	59	8	59	5	join_stg_payments	2026-12-16 12:28:41.792611+03
627	7	60	8	60	5	join_stg_payments	2026-12-16 12:28:41.792619+03
628	7	61	8	61	5	join_stg_payments	2026-12-16 12:28:41.793294+03
629	7	62	8	62	5	join_stg_payments	2026-12-16 12:28:41.793307+03
630	7	63	8	63	5	join_stg_payments	2026-12-16 12:28:41.793315+03
631	7	64	8	64	5	join_stg_payments	2026-12-16 12:28:41.793323+03
632	7	65	8	65	5	join_stg_payments	2026-12-16 12:28:41.793331+03
633	7	66	8	66	5	join_stg_payments	2026-12-16 12:28:41.793348+03
634	7	67	8	67	5	join_stg_payments	2026-12-16 12:28:41.793358+03
635	7	68	8	68	5	join_stg_payments	2026-12-16 12:28:41.793366+03
636	7	69	8	69	5	join_stg_payments	2026-12-16 12:28:41.793374+03
637	7	70	8	70	5	join_stg_payments	2026-12-16 12:28:41.793382+03
638	7	71	8	71	5	join_stg_payments	2026-12-16 12:28:41.79339+03
639	7	73	8	73	5	join_stg_payments	2026-12-16 12:28:41.793398+03
640	7	74	8	74	5	join_stg_payments	2026-12-16 12:28:41.793406+03
641	7	75	8	75	5	join_stg_payments	2026-12-16 12:28:41.793414+03
642	7	76	8	76	5	join_stg_payments	2026-12-16 12:28:41.793424+03
643	7	77	8	77	5	join_stg_payments	2026-12-16 12:28:41.793432+03
644	7	78	8	78	5	join_stg_payments	2026-12-16 12:28:41.79344+03
645	7	79	8	79	5	join_stg_payments	2026-12-16 12:28:41.793448+03
646	7	80	8	80	5	join_stg_payments	2026-12-16 12:28:41.793456+03
647	7	81	8	81	5	join_stg_payments	2026-12-16 12:28:41.793464+03
648	7	82	8	82	5	join_stg_payments	2026-12-16 12:28:41.793472+03
649	7	83	8	83	5	join_stg_payments	2026-12-16 12:28:41.793481+03
650	7	84	8	84	5	join_stg_payments	2026-12-16 12:28:41.793509+03
651	7	85	8	85	5	join_stg_payments	2026-12-16 12:28:41.793518+03
652	7	86	8	86	5	join_stg_payments	2026-12-16 12:28:41.793526+03
653	7	87	8	87	5	join_stg_payments	2026-12-16 12:28:41.793535+03
654	7	88	8	88	5	join_stg_payments	2026-12-16 12:28:41.793543+03
655	7	89	8	89	5	join_stg_payments	2026-12-16 12:28:41.793553+03
656	7	91	8	91	5	join_stg_payments	2026-12-16 12:28:41.793561+03
657	7	92	8	92	5	join_stg_payments	2026-12-16 12:28:41.79357+03
658	7	93	8	93	5	join_stg_payments	2026-12-16 12:28:41.793578+03
659	7	94	8	94	5	join_stg_payments	2026-12-16 12:28:41.793587+03
660	7	95	8	95	5	join_stg_payments	2026-12-16 12:28:41.793595+03
661	7	96	8	96	5	join_stg_payments	2026-12-16 12:28:41.793603+03
662	7	97	8	97	5	join_stg_payments	2026-12-16 12:28:41.793611+03
663	7	98	8	98	5	join_stg_payments	2026-12-16 12:28:41.793619+03
664	7	99	8	99	5	join_stg_payments	2026-12-16 12:28:41.793626+03
665	7	100	8	100	5	join_stg_payments	2026-12-16 12:28:41.793635+03
666	7	101	8	101	5	join_stg_payments	2026-12-16 12:28:41.793644+03
667	7	102	8	102	5	join_stg_payments	2026-12-16 12:28:41.793653+03
668	7	103	8	103	5	join_stg_payments	2026-12-16 12:28:41.793661+03
669	7	104	8	104	5	join_stg_payments	2026-12-16 12:28:41.793669+03
670	7	105	8	105	5	join_stg_payments	2026-12-16 12:28:41.793678+03
671	7	106	8	106	5	join_stg_payments	2026-12-16 12:28:41.793686+03
672	7	107	8	107	5	join_stg_payments	2026-12-16 12:28:41.793694+03
673	7	109	8	109	5	join_stg_payments	2026-12-16 12:28:41.793702+03
674	7	110	8	110	5	join_stg_payments	2026-12-16 12:28:41.79371+03
675	7	111	8	111	5	join_stg_payments	2026-12-16 12:28:41.793719+03
676	7	112	8	112	5	join_stg_payments	2026-12-16 12:28:41.793727+03
677	7	113	8	113	5	join_stg_payments	2026-12-16 12:28:41.793735+03
678	7	114	8	114	5	join_stg_payments	2026-12-16 12:28:41.793743+03
679	7	115	8	115	5	join_stg_payments	2026-12-16 12:28:41.793751+03
680	7	116	8	116	5	join_stg_payments	2026-12-16 12:28:41.793759+03
681	7	117	8	117	5	join_stg_payments	2026-12-16 12:28:41.793767+03
682	7	118	8	118	5	join_stg_payments	2026-12-16 12:28:41.793775+03
683	7	119	8	119	5	join_stg_payments	2026-12-16 12:28:41.793784+03
684	7	120	8	120	5	join_stg_payments	2026-12-16 12:28:41.793792+03
685	7	121	8	121	5	join_stg_payments	2026-12-16 12:28:41.7938+03
686	7	122	8	122	5	join_stg_payments	2026-12-16 12:28:41.793808+03
687	7	123	8	123	5	join_stg_payments	2026-12-16 12:28:41.793816+03
688	7	124	8	124	5	join_stg_payments	2026-12-16 12:28:41.793891+03
689	7	125	8	125	5	join_stg_payments	2026-12-16 12:28:41.793908+03
690	7	127	8	127	5	join_stg_payments	2026-12-16 12:28:41.793916+03
691	7	128	8	128	5	join_stg_payments	2026-12-16 12:28:41.793926+03
692	7	129	8	129	5	join_stg_payments	2026-12-16 12:28:41.793934+03
693	7	130	8	130	5	join_stg_payments	2026-12-16 12:28:41.793942+03
694	7	131	8	131	5	join_stg_payments	2026-12-16 12:28:41.793951+03
695	7	132	8	132	5	join_stg_payments	2026-12-16 12:28:41.793959+03
696	7	133	8	133	5	join_stg_payments	2026-12-16 12:28:41.793968+03
697	7	134	8	134	5	join_stg_payments	2026-12-16 12:28:41.793976+03
698	7	135	8	135	5	join_stg_payments	2026-12-16 12:28:41.793984+03
699	7	136	8	136	5	join_stg_payments	2026-12-16 12:28:41.793994+03
700	7	137	8	137	5	join_stg_payments	2026-12-16 12:28:41.794002+03
701	7	138	8	138	5	join_stg_payments	2026-12-16 12:28:41.79401+03
702	7	139	8	139	5	join_stg_payments	2026-12-16 12:28:41.794018+03
703	7	140	8	140	5	join_stg_payments	2026-12-16 12:28:41.794027+03
704	7	141	8	141	5	join_stg_payments	2026-12-16 12:28:41.794035+03
705	7	142	8	142	5	join_stg_payments	2026-12-16 12:28:41.794044+03
706	7	143	8	143	5	join_stg_payments	2026-12-16 12:28:41.794052+03
707	7	145	8	145	5	join_stg_payments	2026-12-16 12:28:41.794061+03
708	7	146	8	146	5	join_stg_payments	2026-12-16 12:28:41.794069+03
709	7	147	8	147	5	join_stg_payments	2026-12-16 12:28:41.794077+03
710	7	148	8	148	5	join_stg_payments	2026-12-16 12:28:41.794086+03
711	7	149	8	149	5	join_stg_payments	2026-12-16 12:28:41.794094+03
712	7	150	8	150	5	join_stg_payments	2026-12-16 12:28:41.794102+03
713	7	151	8	151	5	join_stg_payments	2026-12-16 12:28:41.79411+03
714	7	152	8	152	5	join_stg_payments	2026-12-16 12:28:41.794118+03
715	7	153	8	153	5	join_stg_payments	2026-12-16 12:28:41.794127+03
716	7	154	8	154	5	join_stg_payments	2026-12-16 12:28:41.794136+03
717	7	155	8	155	5	join_stg_payments	2026-12-16 12:28:41.794144+03
718	7	156	8	156	5	join_stg_payments	2026-12-16 12:28:41.794152+03
719	7	157	8	157	5	join_stg_payments	2026-12-16 12:28:41.794161+03
720	7	158	8	158	5	join_stg_payments	2026-12-16 12:28:41.794169+03
721	7	159	8	159	5	join_stg_payments	2026-12-16 12:28:41.794177+03
722	7	160	8	160	5	join_stg_payments	2026-12-16 12:28:41.794186+03
723	7	161	8	161	5	join_stg_payments	2026-12-16 12:28:41.794194+03
724	7	163	8	163	5	join_stg_payments	2026-12-16 12:28:41.794203+03
725	7	164	8	164	5	join_stg_payments	2026-12-16 12:28:41.794211+03
726	7	165	8	165	5	join_stg_payments	2026-12-16 12:28:41.79422+03
727	7	166	8	166	5	join_stg_payments	2026-12-16 12:28:41.794228+03
728	7	167	8	167	5	join_stg_payments	2026-12-16 12:28:41.794236+03
729	7	168	8	168	5	join_stg_payments	2026-12-16 12:28:41.794245+03
730	7	169	8	169	5	join_stg_payments	2026-12-16 12:28:41.794252+03
731	7	170	8	170	5	join_stg_payments	2026-12-16 12:28:41.794261+03
732	7	171	8	171	5	join_stg_payments	2026-12-16 12:28:41.79427+03
733	7	172	8	172	5	join_stg_payments	2026-12-16 12:28:41.794278+03
734	7	173	8	173	5	join_stg_payments	2026-12-16 12:28:41.794286+03
735	7	174	8	174	5	join_stg_payments	2026-12-16 12:28:41.794295+03
736	7	175	8	175	5	join_stg_payments	2026-12-16 12:28:41.794303+03
737	7	176	8	176	5	join_stg_payments	2026-12-16 12:28:41.794311+03
738	7	177	8	177	5	join_stg_payments	2026-12-16 12:28:41.794371+03
739	7	178	8	178	5	join_stg_payments	2026-12-16 12:28:41.794382+03
740	7	179	8	179	5	join_stg_payments	2026-12-16 12:28:41.794392+03
741	5	8	8	1	5	join_stg_customers	2026-12-16 12:28:41.797041+03
742	5	15	8	2	5	join_stg_customers	2026-12-16 12:28:41.79708+03
743	5	22	8	3	5	join_stg_customers	2026-12-16 12:28:41.797089+03
744	5	29	8	4	5	join_stg_customers	2026-12-16 12:28:41.797097+03
745	5	36	8	5	5	join_stg_customers	2026-12-16 12:28:41.797106+03
746	5	43	8	6	5	join_stg_customers	2026-12-16 12:28:41.797115+03
747	5	50	8	7	5	join_stg_customers	2026-12-16 12:28:41.797122+03
748	5	57	8	8	5	join_stg_customers	2026-12-16 12:28:41.797134+03
749	5	4	8	9	5	join_stg_customers	2026-12-16 12:28:41.797142+03
750	5	11	8	10	5	join_stg_customers	2026-12-16 12:28:41.797151+03
751	5	18	8	11	5	join_stg_customers	2026-12-16 12:28:41.797159+03
752	5	25	8	12	5	join_stg_customers	2026-12-16 12:28:41.797168+03
753	5	32	8	13	5	join_stg_customers	2026-12-16 12:28:41.797176+03
754	5	39	8	14	5	join_stg_customers	2026-12-16 12:28:41.797185+03
755	5	46	8	15	5	join_stg_customers	2026-12-16 12:28:41.797193+03
756	5	53	8	16	5	join_stg_customers	2026-12-16 12:28:41.797202+03
757	5	60	8	17	5	join_stg_customers	2026-12-16 12:28:41.79721+03
758	5	14	8	19	5	join_stg_customers	2026-12-16 12:28:41.797219+03
759	5	21	8	20	5	join_stg_customers	2026-12-16 12:28:41.797227+03
760	5	28	8	21	5	join_stg_customers	2026-12-16 12:28:41.797235+03
761	5	35	8	22	5	join_stg_customers	2026-12-16 12:28:41.797244+03
762	5	42	8	23	5	join_stg_customers	2026-12-16 12:28:41.797252+03
763	5	49	8	24	5	join_stg_customers	2026-12-16 12:28:41.797261+03
764	5	56	8	25	5	join_stg_customers	2026-12-16 12:28:41.79727+03
765	5	3	8	26	5	join_stg_customers	2026-12-16 12:28:41.797279+03
766	5	10	8	27	5	join_stg_customers	2026-12-16 12:28:41.797287+03
767	5	17	8	28	5	join_stg_customers	2026-12-16 12:28:41.797295+03
768	5	24	8	29	5	join_stg_customers	2026-12-16 12:28:41.797304+03
769	5	31	8	30	5	join_stg_customers	2026-12-16 12:28:41.797312+03
770	5	38	8	31	5	join_stg_customers	2026-12-16 12:28:41.79732+03
771	5	45	8	32	5	join_stg_customers	2026-12-16 12:28:41.797329+03
772	5	52	8	33	5	join_stg_customers	2026-12-16 12:28:41.797338+03
773	5	59	8	34	5	join_stg_customers	2026-12-16 12:28:41.797478+03
774	5	6	8	35	5	join_stg_customers	2026-12-16 12:28:41.797489+03
775	5	20	8	37	5	join_stg_customers	2026-12-16 12:28:41.797698+03
776	5	27	8	38	5	join_stg_customers	2026-12-16 12:28:41.797711+03
777	5	34	8	39	5	join_stg_customers	2026-12-16 12:28:41.79772+03
778	5	41	8	40	5	join_stg_customers	2026-12-16 12:28:41.797728+03
779	5	48	8	41	5	join_stg_customers	2026-12-16 12:28:41.797737+03
780	5	55	8	42	5	join_stg_customers	2026-12-16 12:28:41.797745+03
781	5	2	8	43	5	join_stg_customers	2026-12-16 12:28:41.797753+03
782	5	9	8	44	5	join_stg_customers	2026-12-16 12:28:41.797762+03
783	5	16	8	45	5	join_stg_customers	2026-12-16 12:28:41.79777+03
784	5	23	8	46	5	join_stg_customers	2026-12-16 12:28:41.797779+03
785	5	30	8	47	5	join_stg_customers	2026-12-16 12:28:41.797788+03
786	5	37	8	48	5	join_stg_customers	2026-12-16 12:28:41.797796+03
787	5	44	8	49	5	join_stg_customers	2026-12-16 12:28:41.797804+03
788	5	51	8	50	5	join_stg_customers	2026-12-16 12:28:41.797813+03
789	5	58	8	51	5	join_stg_customers	2026-12-16 12:28:41.797821+03
790	5	5	8	52	5	join_stg_customers	2026-12-16 12:28:41.797829+03
791	5	12	8	53	5	join_stg_customers	2026-12-16 12:28:41.797837+03
792	5	26	8	55	5	join_stg_customers	2026-12-16 12:28:41.797846+03
793	5	33	8	56	5	join_stg_customers	2026-12-16 12:28:41.797855+03
794	5	40	8	57	5	join_stg_customers	2026-12-16 12:28:41.797864+03
795	5	47	8	58	5	join_stg_customers	2026-12-16 12:28:41.797872+03
796	5	54	8	59	5	join_stg_customers	2026-12-16 12:28:41.79788+03
797	5	1	8	60	5	join_stg_customers	2026-12-16 12:28:41.797888+03
798	5	8	8	61	5	join_stg_customers	2026-12-16 12:28:41.797896+03
799	5	15	8	62	5	join_stg_customers	2026-12-16 12:28:41.797905+03
800	5	22	8	63	5	join_stg_customers	2026-12-16 12:28:41.797915+03
801	5	29	8	64	5	join_stg_customers	2026-12-16 12:28:41.797923+03
802	5	36	8	65	5	join_stg_customers	2026-12-16 12:28:41.797931+03
803	5	43	8	66	5	join_stg_customers	2026-12-16 12:28:41.79794+03
804	5	50	8	67	5	join_stg_customers	2026-12-16 12:28:41.797948+03
805	5	57	8	68	5	join_stg_customers	2026-12-16 12:28:41.797957+03
806	5	4	8	69	5	join_stg_customers	2026-12-16 12:28:41.797965+03
807	5	11	8	70	5	join_stg_customers	2026-12-16 12:28:41.797974+03
808	5	18	8	71	5	join_stg_customers	2026-12-16 12:28:41.797983+03
809	5	32	8	73	5	join_stg_customers	2026-12-16 12:28:41.797992+03
810	5	39	8	74	5	join_stg_customers	2026-12-16 12:28:41.798+03
811	5	46	8	75	5	join_stg_customers	2026-12-16 12:28:41.798009+03
812	5	53	8	76	5	join_stg_customers	2026-12-16 12:28:41.798017+03
813	5	60	8	77	5	join_stg_customers	2026-12-16 12:28:41.798025+03
814	5	7	8	78	5	join_stg_customers	2026-12-16 12:28:41.798034+03
815	5	14	8	79	5	join_stg_customers	2026-12-16 12:28:41.798042+03
816	5	21	8	80	5	join_stg_customers	2026-12-16 12:28:41.798067+03
817	5	28	8	81	5	join_stg_customers	2026-12-16 12:28:41.798076+03
818	5	35	8	82	5	join_stg_customers	2026-12-16 12:28:41.798084+03
819	5	42	8	83	5	join_stg_customers	2026-12-16 12:28:41.798107+03
820	5	49	8	84	5	join_stg_customers	2026-12-16 12:28:41.798198+03
821	5	56	8	85	5	join_stg_customers	2026-12-16 12:28:41.798209+03
822	5	3	8	86	5	join_stg_customers	2026-12-16 12:28:41.798218+03
823	5	10	8	87	5	join_stg_customers	2026-12-16 12:28:41.798227+03
824	5	17	8	88	5	join_stg_customers	2026-12-16 12:28:41.798235+03
825	5	24	8	89	5	join_stg_customers	2026-12-16 12:28:41.798246+03
826	5	38	8	91	5	join_stg_customers	2026-12-16 12:28:41.798303+03
827	5	45	8	92	5	join_stg_customers	2026-12-16 12:28:41.79832+03
828	5	52	8	93	5	join_stg_customers	2026-12-16 12:28:41.798335+03
829	5	59	8	94	5	join_stg_customers	2026-12-16 12:28:41.798365+03
830	5	6	8	95	5	join_stg_customers	2026-12-16 12:28:41.798374+03
831	5	13	8	96	5	join_stg_customers	2026-12-16 12:28:41.798383+03
832	5	20	8	97	5	join_stg_customers	2026-12-16 12:28:41.798392+03
833	5	27	8	98	5	join_stg_customers	2026-12-16 12:28:41.798403+03
834	5	34	8	99	5	join_stg_customers	2026-12-16 12:28:41.798411+03
835	5	41	8	100	5	join_stg_customers	2026-12-16 12:28:41.798422+03
836	5	48	8	101	5	join_stg_customers	2026-12-16 12:28:41.798438+03
837	5	55	8	102	5	join_stg_customers	2026-12-16 12:28:41.798447+03
838	5	2	8	103	5	join_stg_customers	2026-12-16 12:28:41.798455+03
839	5	9	8	104	5	join_stg_customers	2026-12-16 12:28:41.798464+03
840	5	16	8	105	5	join_stg_customers	2026-12-16 12:28:41.798473+03
841	5	23	8	106	5	join_stg_customers	2026-12-16 12:28:41.798483+03
842	5	30	8	107	5	join_stg_customers	2026-12-16 12:28:41.798492+03
843	5	44	8	109	5	join_stg_customers	2026-12-16 12:28:41.798501+03
844	5	51	8	110	5	join_stg_customers	2026-12-16 12:28:41.798509+03
845	5	58	8	111	5	join_stg_customers	2026-12-16 12:28:41.798518+03
846	5	5	8	112	5	join_stg_customers	2026-12-16 12:28:41.798526+03
847	5	12	8	113	5	join_stg_customers	2026-12-16 12:28:41.798535+03
848	5	19	8	114	5	join_stg_customers	2026-12-16 12:28:41.798544+03
849	5	26	8	115	5	join_stg_customers	2026-12-16 12:28:41.798553+03
850	5	33	8	116	5	join_stg_customers	2026-12-16 12:28:41.798562+03
851	5	40	8	117	5	join_stg_customers	2026-12-16 12:28:41.798571+03
852	5	47	8	118	5	join_stg_customers	2026-12-16 12:28:41.798579+03
853	5	54	8	119	5	join_stg_customers	2026-12-16 12:28:41.798588+03
854	5	1	8	120	5	join_stg_customers	2026-12-16 12:28:41.798596+03
855	5	8	8	121	5	join_stg_customers	2026-12-16 12:28:41.798605+03
856	5	15	8	122	5	join_stg_customers	2026-12-16 12:28:41.798614+03
857	5	22	8	123	5	join_stg_customers	2026-12-16 12:28:41.798624+03
858	5	29	8	124	5	join_stg_customers	2026-12-16 12:28:41.798633+03
859	5	36	8	125	5	join_stg_customers	2026-12-16 12:28:41.798642+03
860	5	50	8	127	5	join_stg_customers	2026-12-16 12:28:41.79865+03
861	5	57	8	128	5	join_stg_customers	2026-12-16 12:28:41.798669+03
862	5	4	8	129	5	join_stg_customers	2026-12-16 12:28:41.798678+03
863	5	11	8	130	5	join_stg_customers	2026-12-16 12:28:41.798686+03
864	5	18	8	131	5	join_stg_customers	2026-12-16 12:28:41.798695+03
865	5	25	8	132	5	join_stg_customers	2026-12-16 12:28:41.798704+03
866	5	32	8	133	5	join_stg_customers	2026-12-16 12:28:41.798713+03
867	5	39	8	134	5	join_stg_customers	2026-12-16 12:28:41.798722+03
868	5	46	8	135	5	join_stg_customers	2026-12-16 12:28:41.798731+03
869	5	53	8	136	5	join_stg_customers	2026-12-16 12:28:41.798739+03
870	5	60	8	137	5	join_stg_customers	2026-12-16 12:28:41.798748+03
871	5	7	8	138	5	join_stg_customers	2026-12-16 12:28:41.798757+03
872	5	14	8	139	5	join_stg_customers	2026-12-16 12:28:41.798765+03
873	5	21	8	140	5	join_stg_customers	2026-12-16 12:28:41.798775+03
874	5	28	8	141	5	join_stg_customers	2026-12-16 12:28:41.798784+03
875	5	35	8	142	5	join_stg_customers	2026-12-16 12:28:41.798792+03
876	5	42	8	143	5	join_stg_customers	2026-12-16 12:28:41.798801+03
877	5	56	8	145	5	join_stg_customers	2026-12-16 12:28:41.79881+03
878	5	3	8	146	5	join_stg_customers	2026-12-16 12:28:41.798818+03
879	5	10	8	147	5	join_stg_customers	2026-12-16 12:28:41.798827+03
880	5	17	8	148	5	join_stg_customers	2026-12-16 12:28:41.798835+03
881	5	24	8	149	5	join_stg_customers	2026-12-16 12:28:41.798854+03
882	5	31	8	150	5	join_stg_customers	2026-12-16 12:28:41.798863+03
883	5	38	8	151	5	join_stg_customers	2026-12-16 12:28:41.798871+03
884	5	45	8	152	5	join_stg_customers	2026-12-16 12:28:41.798885+03
885	5	52	8	153	5	join_stg_customers	2026-12-16 12:28:41.798893+03
886	5	59	8	154	5	join_stg_customers	2026-12-16 12:28:41.799036+03
887	5	6	8	155	5	join_stg_customers	2026-12-16 12:28:41.799059+03
888	5	13	8	156	5	join_stg_customers	2026-12-16 12:28:41.799074+03
889	5	20	8	157	5	join_stg_customers	2026-12-16 12:28:41.799091+03
890	5	27	8	158	5	join_stg_customers	2026-12-16 12:28:41.799106+03
891	5	34	8	159	5	join_stg_customers	2026-12-16 12:28:41.799122+03
892	5	41	8	160	5	join_stg_customers	2026-12-16 12:28:41.799133+03
893	5	48	8	161	5	join_stg_customers	2026-12-16 12:28:41.799152+03
894	5	2	8	163	5	join_stg_customers	2026-12-16 12:28:41.799161+03
895	5	9	8	164	5	join_stg_customers	2026-12-16 12:28:41.79917+03
896	5	16	8	165	5	join_stg_customers	2026-12-16 12:28:41.799178+03
897	5	23	8	166	5	join_stg_customers	2026-12-16 12:28:41.799189+03
898	5	30	8	167	5	join_stg_customers	2026-12-16 12:28:41.799198+03
899	5	37	8	168	5	join_stg_customers	2026-12-16 12:28:41.799206+03
900	5	44	8	169	5	join_stg_customers	2026-12-16 12:28:41.799223+03
901	5	51	8	170	5	join_stg_customers	2026-12-16 12:28:41.799232+03
902	5	58	8	171	5	join_stg_customers	2026-12-16 12:28:41.79924+03
903	5	5	8	172	5	join_stg_customers	2026-12-16 12:28:41.799249+03
904	5	12	8	173	5	join_stg_customers	2026-12-16 12:28:41.799266+03
905	5	19	8	174	5	join_stg_customers	2026-12-16 12:28:41.799275+03
906	5	26	8	175	5	join_stg_customers	2026-12-16 12:28:41.799292+03
907	5	33	8	176	5	join_stg_customers	2026-12-16 12:28:41.799301+03
908	5	40	8	177	5	join_stg_customers	2026-12-16 12:28:41.799317+03
909	5	47	8	178	5	join_stg_customers	2026-12-16 12:28:41.799441+03
910	5	54	8	179	5	join_stg_customers	2026-12-16 12:28:41.799454+03
911	2	5	8	1	5	join_raw_products	2026-12-16 12:28:41.80207+03
912	2	9	8	2	5	join_raw_products	2026-12-16 12:28:41.802108+03
913	2	13	8	3	5	join_raw_products	2026-12-16 12:28:41.802118+03
914	2	2	8	4	5	join_raw_products	2026-12-16 12:28:41.802191+03
915	2	6	8	5	5	join_raw_products	2026-12-16 12:28:41.802201+03
916	2	10	8	6	5	join_raw_products	2026-12-16 12:28:41.802209+03
917	2	14	8	7	5	join_raw_products	2026-12-16 12:28:41.802218+03
918	2	3	8	8	5	join_raw_products	2026-12-16 12:28:41.802226+03
919	2	7	8	9	5	join_raw_products	2026-12-16 12:28:41.802235+03
920	2	11	8	10	5	join_raw_products	2026-12-16 12:28:41.802244+03
921	2	15	8	11	5	join_raw_products	2026-12-16 12:28:41.802252+03
922	2	4	8	12	5	join_raw_products	2026-12-16 12:28:41.80226+03
923	2	8	8	13	5	join_raw_products	2026-12-16 12:28:41.802269+03
924	2	12	8	14	5	join_raw_products	2026-12-16 12:28:41.802277+03
925	2	1	8	15	5	join_raw_products	2026-12-16 12:28:41.802286+03
926	2	5	8	16	5	join_raw_products	2026-12-16 12:28:41.802294+03
927	2	9	8	17	5	join_raw_products	2026-12-16 12:28:41.802304+03
928	2	2	8	19	5	join_raw_products	2026-12-16 12:28:41.802312+03
929	2	6	8	20	5	join_raw_products	2026-12-16 12:28:41.802321+03
930	2	10	8	21	5	join_raw_products	2026-12-16 12:28:41.802329+03
931	2	14	8	22	5	join_raw_products	2026-12-16 12:28:41.802434+03
932	2	3	8	23	5	join_raw_products	2026-12-16 12:28:41.802445+03
933	2	7	8	24	5	join_raw_products	2026-12-16 12:28:41.802455+03
934	2	11	8	25	5	join_raw_products	2026-12-16 12:28:41.802463+03
935	2	15	8	26	5	join_raw_products	2026-12-16 12:28:41.802472+03
936	2	4	8	27	5	join_raw_products	2026-12-16 12:28:41.802481+03
937	2	8	8	28	5	join_raw_products	2026-12-16 12:28:41.80249+03
938	2	12	8	29	5	join_raw_products	2026-12-16 12:28:41.802498+03
939	2	1	8	30	5	join_raw_products	2026-12-16 12:28:41.802507+03
940	2	5	8	31	5	join_raw_products	2026-12-16 12:28:41.802515+03
941	2	9	8	32	5	join_raw_products	2026-12-16 12:28:41.802524+03
942	2	13	8	33	5	join_raw_products	2026-12-16 12:28:41.802532+03
943	2	2	8	34	5	join_raw_products	2026-12-16 12:28:41.802541+03
944	2	6	8	35	5	join_raw_products	2026-12-16 12:28:41.802551+03
945	2	14	8	37	5	join_raw_products	2026-12-16 12:28:41.80256+03
946	2	3	8	38	5	join_raw_products	2026-12-16 12:28:41.802568+03
947	2	7	8	39	5	join_raw_products	2026-12-16 12:28:41.802577+03
948	2	11	8	40	5	join_raw_products	2026-12-16 12:28:41.802586+03
949	2	15	8	41	5	join_raw_products	2026-12-16 12:28:41.802594+03
950	2	4	8	42	5	join_raw_products	2026-12-16 12:28:41.802603+03
951	2	8	8	43	5	join_raw_products	2026-12-16 12:28:41.802611+03
952	2	12	8	44	5	join_raw_products	2026-12-16 12:28:41.802637+03
953	2	1	8	45	5	join_raw_products	2026-12-16 12:28:41.802656+03
954	2	5	8	46	5	join_raw_products	2026-12-16 12:28:41.802664+03
955	2	9	8	47	5	join_raw_products	2026-12-16 12:28:41.802673+03
956	2	13	8	48	5	join_raw_products	2026-12-16 12:28:41.802681+03
957	2	2	8	49	5	join_raw_products	2026-12-16 12:28:41.80269+03
958	2	6	8	50	5	join_raw_products	2026-12-16 12:28:41.802699+03
959	2	10	8	51	5	join_raw_products	2026-12-16 12:28:41.802708+03
960	2	14	8	52	5	join_raw_products	2026-12-16 12:28:41.802717+03
961	2	3	8	53	5	join_raw_products	2026-12-16 12:28:41.80274+03
962	2	11	8	55	5	join_raw_products	2026-12-16 12:28:41.802748+03
963	2	15	8	56	5	join_raw_products	2026-12-16 12:28:41.802757+03
964	2	4	8	57	5	join_raw_products	2026-12-16 12:28:41.802765+03
965	2	8	8	58	5	join_raw_products	2026-12-16 12:28:41.802774+03
966	2	12	8	59	5	join_raw_products	2026-12-16 12:28:41.802782+03
967	2	1	8	60	5	join_raw_products	2026-12-16 12:28:41.802793+03
968	2	5	8	61	5	join_raw_products	2026-12-16 12:28:41.802815+03
969	2	9	8	62	5	join_raw_products	2026-12-16 12:28:41.802824+03
970	2	13	8	63	5	join_raw_products	2026-12-16 12:28:41.802832+03
971	2	2	8	64	5	join_raw_products	2026-12-16 12:28:41.802841+03
972	2	6	8	65	5	join_raw_products	2026-12-16 12:28:41.802849+03
973	2	10	8	66	5	join_raw_products	2026-12-16 12:28:41.802858+03
974	2	14	8	67	5	join_raw_products	2026-12-16 12:28:41.802866+03
975	2	3	8	68	5	join_raw_products	2026-12-16 12:28:41.80289+03
976	2	7	8	69	5	join_raw_products	2026-12-16 12:28:41.802898+03
977	2	11	8	70	5	join_raw_products	2026-12-16 12:28:41.802907+03
978	2	15	8	71	5	join_raw_products	2026-12-16 12:28:41.802915+03
979	2	8	8	73	5	join_raw_products	2026-12-16 12:28:41.802924+03
980	2	12	8	74	5	join_raw_products	2026-12-16 12:28:41.802932+03
981	2	1	8	75	5	join_raw_products	2026-12-16 12:28:41.802954+03
982	2	5	8	76	5	join_raw_products	2026-12-16 12:28:41.802963+03
983	2	9	8	77	5	join_raw_products	2026-12-16 12:28:41.802973+03
984	2	13	8	78	5	join_raw_products	2026-12-16 12:28:41.802981+03
985	2	2	8	79	5	join_raw_products	2026-12-16 12:28:41.803004+03
986	2	6	8	80	5	join_raw_products	2026-12-16 12:28:41.803012+03
987	2	10	8	81	5	join_raw_products	2026-12-16 12:28:41.803034+03
988	2	14	8	82	5	join_raw_products	2026-12-16 12:28:41.803057+03
989	2	3	8	83	5	join_raw_products	2026-12-16 12:28:41.803144+03
990	2	7	8	84	5	join_raw_products	2026-12-16 12:28:41.803155+03
991	2	11	8	85	5	join_raw_products	2026-12-16 12:28:41.803164+03
992	2	15	8	86	5	join_raw_products	2026-12-16 12:28:41.803174+03
993	2	4	8	87	5	join_raw_products	2026-12-16 12:28:41.803182+03
994	2	8	8	88	5	join_raw_products	2026-12-16 12:28:41.803191+03
995	2	12	8	89	5	join_raw_products	2026-12-16 12:28:41.803201+03
996	2	5	8	91	5	join_raw_products	2026-12-16 12:28:41.803211+03
997	2	9	8	92	5	join_raw_products	2026-12-16 12:28:41.803219+03
998	2	13	8	93	5	join_raw_products	2026-12-16 12:28:41.803228+03
999	2	2	8	94	5	join_raw_products	2026-12-16 12:28:41.803236+03
1000	2	6	8	95	5	join_raw_products	2026-12-16 12:28:41.803245+03
1001	2	10	8	96	5	join_raw_products	2026-12-16 12:28:41.803254+03
1002	2	14	8	97	5	join_raw_products	2026-12-16 12:28:41.803276+03
1003	2	3	8	98	5	join_raw_products	2026-12-16 12:28:41.803285+03
1004	2	7	8	99	5	join_raw_products	2026-12-16 12:28:41.803294+03
1005	2	11	8	100	5	join_raw_products	2026-12-16 12:28:41.803303+03
1006	2	15	8	101	5	join_raw_products	2026-12-16 12:28:41.803312+03
1007	2	4	8	102	5	join_raw_products	2026-12-16 12:28:41.803321+03
1008	2	8	8	103	5	join_raw_products	2026-12-16 12:28:41.80333+03
1009	2	12	8	104	5	join_raw_products	2026-12-16 12:28:41.80334+03
1010	2	1	8	105	5	join_raw_products	2026-12-16 12:28:41.803348+03
1011	2	5	8	106	5	join_raw_products	2026-12-16 12:28:41.803357+03
1012	2	9	8	107	5	join_raw_products	2026-12-16 12:28:41.803373+03
1013	2	2	8	109	5	join_raw_products	2026-12-16 12:28:41.803383+03
1014	2	6	8	110	5	join_raw_products	2026-12-16 12:28:41.803401+03
1015	2	10	8	111	5	join_raw_products	2026-12-16 12:28:41.80341+03
1016	2	14	8	112	5	join_raw_products	2026-12-16 12:28:41.80342+03
1017	2	3	8	113	5	join_raw_products	2026-12-16 12:28:41.803429+03
1018	2	7	8	114	5	join_raw_products	2026-12-16 12:28:41.803438+03
1019	2	11	8	115	5	join_raw_products	2026-12-16 12:28:41.803446+03
1020	2	15	8	116	5	join_raw_products	2026-12-16 12:28:41.803458+03
1021	2	4	8	117	5	join_raw_products	2026-12-16 12:28:41.803467+03
1022	2	8	8	118	5	join_raw_products	2026-12-16 12:28:41.803476+03
1023	2	12	8	119	5	join_raw_products	2026-12-16 12:28:41.803485+03
1024	2	1	8	120	5	join_raw_products	2026-12-16 12:28:41.803495+03
1025	2	5	8	121	5	join_raw_products	2026-12-16 12:28:41.803504+03
1026	2	9	8	122	5	join_raw_products	2026-12-16 12:28:41.803513+03
1027	2	13	8	123	5	join_raw_products	2026-12-16 12:28:41.803522+03
1028	2	2	8	124	5	join_raw_products	2026-12-16 12:28:41.80353+03
1029	2	6	8	125	5	join_raw_products	2026-12-16 12:28:41.803539+03
1030	2	14	8	127	5	join_raw_products	2026-12-16 12:28:41.803548+03
1031	2	3	8	128	5	join_raw_products	2026-12-16 12:28:41.803558+03
1032	2	7	8	129	5	join_raw_products	2026-12-16 12:28:41.803567+03
1033	2	11	8	130	5	join_raw_products	2026-12-16 12:28:41.803575+03
1034	2	15	8	131	5	join_raw_products	2026-12-16 12:28:41.803584+03
1035	2	4	8	132	5	join_raw_products	2026-12-16 12:28:41.803593+03
1036	2	8	8	133	5	join_raw_products	2026-12-16 12:28:41.803602+03
1037	2	12	8	134	5	join_raw_products	2026-12-16 12:28:41.80361+03
1038	2	1	8	135	5	join_raw_products	2026-12-16 12:28:41.803619+03
1039	2	5	8	136	5	join_raw_products	2026-12-16 12:28:41.803628+03
1040	2	9	8	137	5	join_raw_products	2026-12-16 12:28:41.803638+03
1041	2	13	8	138	5	join_raw_products	2026-12-16 12:28:41.803647+03
1042	2	2	8	139	5	join_raw_products	2026-12-16 12:28:41.803656+03
1043	2	6	8	140	5	join_raw_products	2026-12-16 12:28:41.803665+03
1044	2	10	8	141	5	join_raw_products	2026-12-16 12:28:41.803729+03
1045	2	14	8	142	5	join_raw_products	2026-12-16 12:28:41.80374+03
1046	2	3	8	143	5	join_raw_products	2026-12-16 12:28:41.803749+03
1047	2	11	8	145	5	join_raw_products	2026-12-16 12:28:41.803758+03
1048	2	15	8	146	5	join_raw_products	2026-12-16 12:28:41.803769+03
1049	2	4	8	147	5	join_raw_products	2026-12-16 12:28:41.803778+03
1050	2	8	8	148	5	join_raw_products	2026-12-16 12:28:41.803787+03
1051	2	12	8	149	5	join_raw_products	2026-12-16 12:28:41.803796+03
1052	2	1	8	150	5	join_raw_products	2026-12-16 12:28:41.803805+03
1053	2	5	8	151	5	join_raw_products	2026-12-16 12:28:41.803814+03
1054	2	9	8	152	5	join_raw_products	2026-12-16 12:28:41.803823+03
1055	2	13	8	153	5	join_raw_products	2026-12-16 12:28:41.803831+03
1056	2	2	8	154	5	join_raw_products	2026-12-16 12:28:41.803851+03
1057	2	6	8	155	5	join_raw_products	2026-12-16 12:28:41.80386+03
1058	2	10	8	156	5	join_raw_products	2026-12-16 12:28:41.803869+03
1059	2	14	8	157	5	join_raw_products	2026-12-16 12:28:41.803878+03
1060	2	3	8	158	5	join_raw_products	2026-12-16 12:28:41.803886+03
1061	2	7	8	159	5	join_raw_products	2026-12-16 12:28:41.803895+03
1062	2	11	8	160	5	join_raw_products	2026-12-16 12:28:41.803904+03
1063	2	15	8	161	5	join_raw_products	2026-12-16 12:28:41.803913+03
1064	2	8	8	163	5	join_raw_products	2026-12-16 12:28:41.803923+03
1065	2	12	8	164	5	join_raw_products	2026-12-16 12:28:41.803932+03
1066	2	1	8	165	5	join_raw_products	2026-12-16 12:28:41.803941+03
1067	2	5	8	166	5	join_raw_products	2026-12-16 12:28:41.80395+03
1068	2	9	8	167	5	join_raw_products	2026-12-16 12:28:41.803959+03
1069	2	13	8	168	5	join_raw_products	2026-12-16 12:28:41.803968+03
1070	2	2	8	169	5	join_raw_products	2026-12-16 12:28:41.803977+03
1071	2	6	8	170	5	join_raw_products	2026-12-16 12:28:41.803986+03
1072	2	10	8	171	5	join_raw_products	2026-12-16 12:28:41.803995+03
1073	2	14	8	172	5	join_raw_products	2026-12-16 12:28:41.804004+03
1074	2	3	8	173	5	join_raw_products	2026-12-16 12:28:41.804013+03
1075	2	7	8	174	5	join_raw_products	2026-12-16 12:28:41.804022+03
1076	2	11	8	175	5	join_raw_products	2026-12-16 12:28:41.804031+03
1077	2	15	8	176	5	join_raw_products	2026-12-16 12:28:41.80404+03
1078	2	4	8	177	5	join_raw_products	2026-12-16 12:28:41.804049+03
1079	2	8	8	178	5	join_raw_products	2026-12-16 12:28:41.804059+03
1080	2	12	8	179	5	join_raw_products	2026-12-16 12:28:41.804069+03
1081	8	1	9	2026-12-02:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.813957+03
1082	8	2	9	2026-12-03:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814011+03
1083	8	3	9	2026-12-04:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.81403+03
1084	8	4	9	2026-12-05:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814038+03
1085	8	5	9	2026-12-06:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814048+03
1086	8	6	9	2026-12-07:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814057+03
1303	1	54	5	54	9	mask_pii_customer	2026-12-16 12:28:41.899976+03
1087	8	7	9	2026-12-08:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814066+03
1088	8	8	9	2026-12-09:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814102+03
1089	8	9	9	2026-12-10:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814122+03
1090	8	10	9	2026-12-01:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814131+03
1091	8	11	9	2026-12-02:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.81414+03
1092	8	12	9	2026-12-03:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.81415+03
1093	8	13	9	2026-12-04:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814158+03
1094	8	14	9	2026-12-05:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814167+03
1095	8	15	9	2026-12-06:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814176+03
1096	8	16	9	2026-12-07:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814184+03
1097	8	17	9	2026-12-08:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814193+03
1098	8	19	9	2026-12-10:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814201+03
1099	8	20	9	2026-12-01:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814211+03
1100	8	21	9	2026-12-02:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.81422+03
1101	8	22	9	2026-12-03:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814229+03
1102	8	23	9	2026-12-04:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814237+03
1103	8	24	9	2026-12-05:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814246+03
1104	8	25	9	2026-12-06:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814255+03
1105	8	26	9	2026-12-07:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814263+03
1106	8	27	9	2026-12-08:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814273+03
1107	8	28	9	2026-12-09:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814282+03
1108	8	29	9	2026-12-10:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814291+03
1109	8	30	9	2026-12-01:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814299+03
1110	8	31	9	2026-12-02:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814308+03
1111	8	32	9	2026-12-03:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814317+03
1112	8	33	9	2026-12-04:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814325+03
1113	8	34	9	2026-12-05:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814335+03
1114	8	35	9	2026-12-06:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814343+03
1115	8	37	9	2026-12-08:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814359+03
1116	8	38	9	2026-12-09:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814368+03
1117	8	39	9	2026-12-10:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814376+03
1118	8	40	9	2026-12-01:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814385+03
1119	8	41	9	2026-12-02:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814394+03
1120	8	42	9	2026-12-03:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814404+03
1121	8	43	9	2026-12-04:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814412+03
1122	8	44	9	2026-12-05:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814421+03
1123	8	45	9	2026-12-06:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.81443+03
1124	8	46	9	2026-12-07:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814439+03
1125	8	47	9	2026-12-08:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814448+03
1126	8	48	9	2026-12-09:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814457+03
1127	8	49	9	2026-12-10:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814466+03
1128	8	50	9	2026-12-01:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814475+03
1129	8	51	9	2026-12-02:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814483+03
1130	8	52	9	2026-12-03:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814492+03
1131	8	53	9	2026-12-04:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814501+03
1132	8	55	9	2026-12-06:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.81451+03
1133	8	56	9	2026-12-07:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814519+03
1134	8	57	9	2026-12-08:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814529+03
1135	8	58	9	2026-12-09:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814537+03
1136	8	59	9	2026-12-10:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814546+03
1137	8	60	9	2026-12-01:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814555+03
1138	8	61	9	2026-12-02:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814563+03
1139	8	62	9	2026-12-03:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814572+03
1140	8	63	9	2026-12-04:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814581+03
1141	8	64	9	2026-12-05:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814685+03
1142	8	65	9	2026-12-06:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814696+03
1143	8	66	9	2026-12-07:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814705+03
1144	8	67	9	2026-12-08:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814713+03
1145	8	68	9	2026-12-09:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814722+03
1146	8	69	9	2026-12-10:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814731+03
1147	8	70	9	2026-12-01:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.81474+03
1148	8	71	9	2026-12-02:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814749+03
1149	8	73	9	2026-12-04:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814758+03
1150	8	74	9	2026-12-05:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814766+03
1151	8	75	9	2026-12-06:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814775+03
1152	8	76	9	2026-12-07:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814784+03
1153	8	77	9	2026-12-08:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814792+03
1154	8	78	9	2026-12-09:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814801+03
1155	8	79	9	2026-12-10:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814811+03
1156	8	80	9	2026-12-01:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814834+03
1157	8	81	9	2026-12-02:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814844+03
1158	8	82	9	2026-12-03:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814853+03
1159	8	83	9	2026-12-04:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814862+03
1160	8	84	9	2026-12-05:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814871+03
1161	8	85	9	2026-12-06:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.81488+03
1162	8	86	9	2026-12-07:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814889+03
1163	8	87	9	2026-12-08:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814898+03
1164	8	88	9	2026-12-09:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814906+03
1165	8	89	9	2026-12-10:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814917+03
1166	8	91	9	2026-12-02:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814926+03
1167	8	92	9	2026-12-03:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814935+03
1168	8	93	9	2026-12-04:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.814943+03
1169	8	94	9	2026-12-05:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814953+03
1170	8	95	9	2026-12-06:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814962+03
1171	8	96	9	2026-12-07:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.814971+03
1172	8	97	9	2026-12-08:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.814979+03
1173	8	98	9	2026-12-09:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.814988+03
1174	8	99	9	2026-12-10:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.814996+03
1175	8	100	9	2026-12-01:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815005+03
1176	8	101	9	2026-12-02:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815015+03
1177	8	102	9	2026-12-03:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815025+03
1178	8	103	9	2026-12-04:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815034+03
1179	8	104	9	2026-12-05:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815045+03
1180	8	105	9	2026-12-06:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815054+03
1181	8	106	9	2026-12-07:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815062+03
1182	8	107	9	2026-12-08:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815071+03
1183	8	109	9	2026-12-10:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815081+03
1184	8	110	9	2026-12-01:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815089+03
1185	8	111	9	2026-12-02:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815098+03
1186	8	112	9	2026-12-03:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815106+03
1187	8	113	9	2026-12-04:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815115+03
1188	8	114	9	2026-12-05:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815124+03
1189	8	115	9	2026-12-06:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815187+03
1190	8	116	9	2026-12-07:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815199+03
1191	8	117	9	2026-12-08:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815209+03
1192	8	118	9	2026-12-09:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815217+03
1193	8	119	9	2026-12-10:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815226+03
1194	8	120	9	2026-12-01:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815235+03
1195	8	121	9	2026-12-02:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815246+03
1196	8	122	9	2026-12-03:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815255+03
1197	8	123	9	2026-12-04:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815264+03
1198	8	124	9	2026-12-05:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815273+03
1199	8	125	9	2026-12-06:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815282+03
1200	8	127	9	2026-12-08:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.81529+03
1201	8	128	9	2026-12-09:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815299+03
1202	8	129	9	2026-12-10:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815308+03
1203	8	130	9	2026-12-01:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815318+03
1204	8	131	9	2026-12-02:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815327+03
1205	8	132	9	2026-12-03:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815383+03
1206	8	133	9	2026-12-04:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815394+03
1207	8	134	9	2026-12-05:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815403+03
1208	8	135	9	2026-12-06:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815412+03
1209	8	136	9	2026-12-07:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.81543+03
1210	8	137	9	2026-12-08:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.81544+03
1211	8	138	9	2026-12-09:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.81545+03
1212	8	139	9	2026-12-10:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815459+03
1213	8	140	9	2026-12-01:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815468+03
1214	8	141	9	2026-12-02:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815477+03
1215	8	142	9	2026-12-03:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815486+03
1216	8	143	9	2026-12-04:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815495+03
1217	8	145	9	2026-12-06:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815505+03
1218	8	146	9	2026-12-07:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815514+03
1219	8	147	9	2026-12-08:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815523+03
1220	8	148	9	2026-12-09:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815532+03
1221	8	149	9	2026-12-10:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815541+03
1222	8	150	9	2026-12-01:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.81555+03
1223	8	151	9	2026-12-02:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815558+03
1224	8	152	9	2026-12-03:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815586+03
1225	8	153	9	2026-12-04:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815595+03
1226	8	154	9	2026-12-05:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815604+03
1227	8	155	9	2026-12-06:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815613+03
1228	8	156	9	2026-12-07:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815622+03
1229	8	157	9	2026-12-08:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815631+03
1230	8	158	9	2026-12-09:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.81564+03
1231	8	159	9	2026-12-10:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.81565+03
1232	8	160	9	2026-12-01:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815659+03
1233	8	161	9	2026-12-02:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815668+03
1234	8	163	9	2026-12-04:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815677+03
1235	8	164	9	2026-12-05:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815686+03
1236	8	165	9	2026-12-06:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815695+03
1237	8	166	9	2026-12-07:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815705+03
1238	8	167	9	2026-12-08:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815714+03
1239	8	168	9	2026-12-09:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815724+03
1240	8	169	9	2026-12-10:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815733+03
1241	8	170	9	2026-12-01:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815742+03
1242	8	171	9	2026-12-02:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815751+03
1243	8	172	9	2026-12-03:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.81576+03
1244	8	173	9	2026-12-04:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815769+03
1245	8	174	9	2026-12-05:Audio	6	agg_daily_category_revenue	2026-12-16 12:28:41.815778+03
1246	8	175	9	2026-12-06:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815788+03
1247	8	176	9	2026-12-07:Accessories	6	agg_daily_category_revenue	2026-12-16 12:28:41.815797+03
1248	8	177	9	2026-12-08:Electronics	6	agg_daily_category_revenue	2026-12-16 12:28:41.815806+03
1249	8	178	9	2026-12-09:Home	6	agg_daily_category_revenue	2026-12-16 12:28:41.815817+03
1250	8	179	9	2026-12-10:Books	6	agg_daily_category_revenue	2026-12-16 12:28:41.815833+03
1251	1	1	5	1	9	mask_pii_customer	2026-12-16 12:28:41.899168+03
1252	1	2	5	2	9	mask_pii_customer	2026-12-16 12:28:41.899214+03
1253	1	3	5	3	9	mask_pii_customer	2026-12-16 12:28:41.899224+03
1254	1	4	5	4	9	mask_pii_customer	2026-12-16 12:28:41.899233+03
1255	1	5	5	5	9	mask_pii_customer	2026-12-16 12:28:41.899249+03
1256	1	6	5	6	9	mask_pii_customer	2026-12-16 12:28:41.899258+03
1257	1	7	5	7	9	mask_pii_customer	2026-12-16 12:28:41.899267+03
1258	1	8	5	8	9	mask_pii_customer	2026-12-16 12:28:41.899276+03
1259	1	9	5	9	9	mask_pii_customer	2026-12-16 12:28:41.899284+03
1260	1	10	5	10	9	mask_pii_customer	2026-12-16 12:28:41.899294+03
1261	1	12	5	12	9	mask_pii_customer	2026-12-16 12:28:41.899303+03
1262	1	13	5	13	9	mask_pii_customer	2026-12-16 12:28:41.899312+03
1263	1	14	5	14	9	mask_pii_customer	2026-12-16 12:28:41.899321+03
1264	1	15	5	15	9	mask_pii_customer	2026-12-16 12:28:41.899329+03
1265	1	16	5	16	9	mask_pii_customer	2026-12-16 12:28:41.899338+03
1266	1	17	5	17	9	mask_pii_customer	2026-12-16 12:28:41.899346+03
1267	1	18	5	18	9	mask_pii_customer	2026-12-16 12:28:41.899354+03
1268	1	19	5	19	9	mask_pii_customer	2026-12-16 12:28:41.899364+03
1269	1	20	5	20	9	mask_pii_customer	2026-12-16 12:28:41.899372+03
1270	1	21	5	21	9	mask_pii_customer	2026-12-16 12:28:41.89938+03
1271	1	22	5	22	9	mask_pii_customer	2026-12-16 12:28:41.899389+03
1272	1	23	5	23	9	mask_pii_customer	2026-12-16 12:28:41.899397+03
1273	1	24	5	24	9	mask_pii_customer	2026-12-16 12:28:41.899406+03
1274	1	25	5	25	9	mask_pii_customer	2026-12-16 12:28:41.899414+03
1275	1	26	5	26	9	mask_pii_customer	2026-12-16 12:28:41.89943+03
1276	1	27	5	27	9	mask_pii_customer	2026-12-16 12:28:41.899455+03
1277	1	28	5	28	9	mask_pii_customer	2026-12-16 12:28:41.899464+03
1278	1	29	5	29	9	mask_pii_customer	2026-12-16 12:28:41.899473+03
1279	1	30	5	30	9	mask_pii_customer	2026-12-16 12:28:41.899481+03
1280	1	31	5	31	9	mask_pii_customer	2026-12-16 12:28:41.89949+03
1281	1	32	5	32	9	mask_pii_customer	2026-12-16 12:28:41.899498+03
1282	1	33	5	33	9	mask_pii_customer	2026-12-16 12:28:41.899507+03
1283	1	34	5	34	9	mask_pii_customer	2026-12-16 12:28:41.899515+03
1284	1	35	5	35	9	mask_pii_customer	2026-12-16 12:28:41.899524+03
1285	1	36	5	36	9	mask_pii_customer	2026-12-16 12:28:41.899533+03
1286	1	37	5	37	9	mask_pii_customer	2026-12-16 12:28:41.899541+03
1287	1	38	5	38	9	mask_pii_customer	2026-12-16 12:28:41.899551+03
1288	1	39	5	39	9	mask_pii_customer	2026-12-16 12:28:41.899559+03
1289	1	40	5	40	9	mask_pii_customer	2026-12-16 12:28:41.899568+03
1290	1	41	5	41	9	mask_pii_customer	2026-12-16 12:28:41.899577+03
1291	1	42	5	42	9	mask_pii_customer	2026-12-16 12:28:41.899589+03
1292	1	43	5	43	9	mask_pii_customer	2026-12-16 12:28:41.89962+03
1293	1	44	5	44	9	mask_pii_customer	2026-12-16 12:28:41.899631+03
1294	1	45	5	45	9	mask_pii_customer	2026-12-16 12:28:41.899643+03
1295	1	46	5	46	9	mask_pii_customer	2026-12-16 12:28:41.899655+03
1296	1	47	5	47	9	mask_pii_customer	2026-12-16 12:28:41.899666+03
1297	1	48	5	48	9	mask_pii_customer	2026-12-16 12:28:41.899678+03
1298	1	49	5	49	9	mask_pii_customer	2026-12-16 12:28:41.899703+03
1299	1	50	5	50	9	mask_pii_customer	2026-12-16 12:28:41.899714+03
1300	1	51	5	51	9	mask_pii_customer	2026-12-16 12:28:41.899746+03
1301	1	52	5	52	9	mask_pii_customer	2026-12-16 12:28:41.899762+03
1302	1	53	5	53	9	mask_pii_customer	2026-12-16 12:28:41.899961+03
1304	1	55	5	55	9	mask_pii_customer	2026-12-16 12:28:41.89999+03
1305	1	56	5	56	9	mask_pii_customer	2026-12-16 12:28:41.900024+03
1306	1	57	5	57	9	mask_pii_customer	2026-12-16 12:28:41.900036+03
1307	1	58	5	58	9	mask_pii_customer	2026-12-16 12:28:41.900048+03
1308	1	59	5	59	9	mask_pii_customer	2026-12-16 12:28:41.900062+03
1309	1	60	5	60	9	mask_pii_customer	2026-12-16 12:28:41.900075+03
1310	1	11	5	11	9	mask_pii_customer	2026-12-16 12:28:41.900087+03
1311	3	1	6	1	10	filter_active_orders	2026-12-16 12:28:41.907104+03
1312	3	2	6	2	10	filter_active_orders	2026-12-16 12:28:41.90714+03
1313	3	3	6	3	10	filter_active_orders	2026-12-16 12:28:41.907155+03
1314	3	4	6	4	10	filter_active_orders	2026-12-16 12:28:41.907164+03
1315	3	5	6	5	10	filter_active_orders	2026-12-16 12:28:41.907177+03
1316	3	6	6	6	10	filter_active_orders	2026-12-16 12:28:41.907187+03
1317	3	7	6	7	10	filter_active_orders	2026-12-16 12:28:41.907197+03
1318	3	8	6	8	10	filter_active_orders	2026-12-16 12:28:41.907207+03
1319	3	9	6	9	10	filter_active_orders	2026-12-16 12:28:41.907376+03
1320	3	10	6	10	10	filter_active_orders	2026-12-16 12:28:41.907392+03
1321	3	11	6	11	10	filter_active_orders	2026-12-16 12:28:41.907404+03
1322	3	12	6	12	10	filter_active_orders	2026-12-16 12:28:41.907414+03
1323	3	13	6	13	10	filter_active_orders	2026-12-16 12:28:41.907422+03
1324	3	14	6	14	10	filter_active_orders	2026-12-16 12:28:41.907432+03
1325	3	15	6	15	10	filter_active_orders	2026-12-16 12:28:41.907448+03
1326	3	16	6	16	10	filter_active_orders	2026-12-16 12:28:41.907457+03
1327	3	17	6	17	10	filter_active_orders	2026-12-16 12:28:41.907466+03
1328	3	19	6	19	10	filter_active_orders	2026-12-16 12:28:41.907475+03
1329	3	20	6	20	10	filter_active_orders	2026-12-16 12:28:41.907484+03
1330	3	21	6	21	10	filter_active_orders	2026-12-16 12:28:41.907495+03
1331	3	22	6	22	10	filter_active_orders	2026-12-16 12:28:41.907504+03
1332	3	23	6	23	10	filter_active_orders	2026-12-16 12:28:41.907513+03
1333	3	24	6	24	10	filter_active_orders	2026-12-16 12:28:41.907522+03
1334	3	25	6	25	10	filter_active_orders	2026-12-16 12:28:41.907531+03
1335	3	26	6	26	10	filter_active_orders	2026-12-16 12:28:41.90754+03
1336	3	27	6	27	10	filter_active_orders	2026-12-16 12:28:41.90755+03
1337	3	28	6	28	10	filter_active_orders	2026-12-16 12:28:41.907558+03
1338	3	29	6	29	10	filter_active_orders	2026-12-16 12:28:41.907569+03
1339	3	30	6	30	10	filter_active_orders	2026-12-16 12:28:41.907577+03
1340	3	31	6	31	10	filter_active_orders	2026-12-16 12:28:41.907587+03
1341	3	32	6	32	10	filter_active_orders	2026-12-16 12:28:41.907596+03
1342	3	33	6	33	10	filter_active_orders	2026-12-16 12:28:41.907605+03
1343	3	34	6	34	10	filter_active_orders	2026-12-16 12:28:41.907613+03
1344	3	35	6	35	10	filter_active_orders	2026-12-16 12:28:41.907623+03
1345	3	37	6	37	10	filter_active_orders	2026-12-16 12:28:41.907632+03
1346	3	38	6	38	10	filter_active_orders	2026-12-16 12:28:41.907642+03
1347	3	39	6	39	10	filter_active_orders	2026-12-16 12:28:41.90765+03
1348	3	40	6	40	10	filter_active_orders	2026-12-16 12:28:41.90766+03
1349	3	41	6	41	10	filter_active_orders	2026-12-16 12:28:41.907669+03
1350	3	42	6	42	10	filter_active_orders	2026-12-16 12:28:41.907677+03
1351	3	43	6	43	10	filter_active_orders	2026-12-16 12:28:41.907686+03
1352	3	44	6	44	10	filter_active_orders	2026-12-16 12:28:41.907694+03
1353	3	45	6	45	10	filter_active_orders	2026-12-16 12:28:41.907703+03
1354	3	46	6	46	10	filter_active_orders	2026-12-16 12:28:41.907713+03
1355	3	47	6	47	10	filter_active_orders	2026-12-16 12:28:41.907722+03
1356	3	48	6	48	10	filter_active_orders	2026-12-16 12:28:41.907731+03
1357	3	49	6	49	10	filter_active_orders	2026-12-16 12:28:41.90774+03
1358	3	50	6	50	10	filter_active_orders	2026-12-16 12:28:41.907749+03
1359	3	51	6	51	10	filter_active_orders	2026-12-16 12:28:41.907758+03
1360	3	52	6	52	10	filter_active_orders	2026-12-16 12:28:41.907767+03
1361	3	53	6	53	10	filter_active_orders	2026-12-16 12:28:41.907775+03
1362	3	55	6	55	10	filter_active_orders	2026-12-16 12:28:41.907785+03
1363	3	56	6	56	10	filter_active_orders	2026-12-16 12:28:41.907794+03
1364	3	57	6	57	10	filter_active_orders	2026-12-16 12:28:41.907803+03
1365	3	58	6	58	10	filter_active_orders	2026-12-16 12:28:41.907812+03
1366	3	59	6	59	10	filter_active_orders	2026-12-16 12:28:41.907821+03
1367	3	60	6	60	10	filter_active_orders	2026-12-16 12:28:41.90783+03
1368	3	61	6	61	10	filter_active_orders	2026-12-16 12:28:41.907839+03
1369	3	62	6	62	10	filter_active_orders	2026-12-16 12:28:41.907847+03
1370	3	63	6	63	10	filter_active_orders	2026-12-16 12:28:41.907857+03
1371	3	64	6	64	10	filter_active_orders	2026-12-16 12:28:41.907866+03
1372	3	65	6	65	10	filter_active_orders	2026-12-16 12:28:41.907875+03
1373	3	66	6	66	10	filter_active_orders	2026-12-16 12:28:41.907884+03
1374	3	67	6	67	10	filter_active_orders	2026-12-16 12:28:41.907904+03
1375	3	68	6	68	10	filter_active_orders	2026-12-16 12:28:41.907913+03
1376	3	69	6	69	10	filter_active_orders	2026-12-16 12:28:41.907925+03
1377	3	70	6	70	10	filter_active_orders	2026-12-16 12:28:41.907939+03
1378	3	71	6	71	10	filter_active_orders	2026-12-16 12:28:41.907949+03
1379	3	73	6	73	10	filter_active_orders	2026-12-16 12:28:41.907958+03
1380	3	74	6	74	10	filter_active_orders	2026-12-16 12:28:41.907968+03
1381	3	75	6	75	10	filter_active_orders	2026-12-16 12:28:41.907977+03
1382	3	76	6	76	10	filter_active_orders	2026-12-16 12:28:41.907985+03
1383	3	77	6	77	10	filter_active_orders	2026-12-16 12:28:41.907994+03
1384	3	78	6	78	10	filter_active_orders	2026-12-16 12:28:41.908003+03
1385	3	79	6	79	10	filter_active_orders	2026-12-16 12:28:41.908012+03
1386	3	80	6	80	10	filter_active_orders	2026-12-16 12:28:41.908022+03
1387	3	81	6	81	10	filter_active_orders	2026-12-16 12:28:41.908031+03
1388	3	82	6	82	10	filter_active_orders	2026-12-16 12:28:41.90804+03
1389	3	83	6	83	10	filter_active_orders	2026-12-16 12:28:41.908052+03
1390	3	84	6	84	10	filter_active_orders	2026-12-16 12:28:41.908061+03
1391	3	85	6	85	10	filter_active_orders	2026-12-16 12:28:41.908069+03
1392	3	86	6	86	10	filter_active_orders	2026-12-16 12:28:41.908078+03
1393	3	87	6	87	10	filter_active_orders	2026-12-16 12:28:41.90812+03
1394	3	88	6	88	10	filter_active_orders	2026-12-16 12:28:41.908131+03
1395	3	89	6	89	10	filter_active_orders	2026-12-16 12:28:41.90814+03
1396	3	91	6	91	10	filter_active_orders	2026-12-16 12:28:41.908149+03
1397	3	92	6	92	10	filter_active_orders	2026-12-16 12:28:41.908158+03
1398	3	93	6	93	10	filter_active_orders	2026-12-16 12:28:41.90817+03
1399	3	94	6	94	10	filter_active_orders	2026-12-16 12:28:41.908194+03
1400	3	95	6	95	10	filter_active_orders	2026-12-16 12:28:41.908203+03
1401	3	96	6	96	10	filter_active_orders	2026-12-16 12:28:41.908212+03
1402	3	97	6	97	10	filter_active_orders	2026-12-16 12:28:41.908221+03
1403	3	98	6	98	10	filter_active_orders	2026-12-16 12:28:41.90823+03
1404	3	99	6	99	10	filter_active_orders	2026-12-16 12:28:41.908239+03
1405	3	100	6	100	10	filter_active_orders	2026-12-16 12:28:41.908248+03
1406	3	101	6	101	10	filter_active_orders	2026-12-16 12:28:41.90826+03
1407	3	102	6	102	10	filter_active_orders	2026-12-16 12:28:41.908268+03
1408	3	103	6	103	10	filter_active_orders	2026-12-16 12:28:41.908277+03
1409	3	104	6	104	10	filter_active_orders	2026-12-16 12:28:41.908286+03
1410	3	105	6	105	10	filter_active_orders	2026-12-16 12:28:41.908297+03
1411	3	106	6	106	10	filter_active_orders	2026-12-16 12:28:41.908306+03
1412	3	107	6	107	10	filter_active_orders	2026-12-16 12:28:41.908314+03
1413	3	109	6	109	10	filter_active_orders	2026-12-16 12:28:41.908324+03
1414	3	110	6	110	10	filter_active_orders	2026-12-16 12:28:41.908333+03
1415	3	111	6	111	10	filter_active_orders	2026-12-16 12:28:41.908342+03
1416	3	112	6	112	10	filter_active_orders	2026-12-16 12:28:41.908366+03
1417	3	113	6	113	10	filter_active_orders	2026-12-16 12:28:41.908374+03
1418	3	114	6	114	10	filter_active_orders	2026-12-16 12:28:41.908384+03
1419	3	115	6	115	10	filter_active_orders	2026-12-16 12:28:41.908394+03
1420	3	116	6	116	10	filter_active_orders	2026-12-16 12:28:41.908403+03
1421	3	117	6	117	10	filter_active_orders	2026-12-16 12:28:41.908415+03
1422	3	118	6	118	10	filter_active_orders	2026-12-16 12:28:41.908423+03
1423	3	119	6	119	10	filter_active_orders	2026-12-16 12:28:41.908432+03
1424	3	120	6	120	10	filter_active_orders	2026-12-16 12:28:41.908441+03
1425	3	121	6	121	10	filter_active_orders	2026-12-16 12:28:41.90845+03
1426	3	122	6	122	10	filter_active_orders	2026-12-16 12:28:41.90846+03
1427	3	123	6	123	10	filter_active_orders	2026-12-16 12:28:41.908469+03
1428	3	124	6	124	10	filter_active_orders	2026-12-16 12:28:41.908477+03
1429	3	125	6	125	10	filter_active_orders	2026-12-16 12:28:41.908486+03
1430	3	127	6	127	10	filter_active_orders	2026-12-16 12:28:41.908495+03
1431	3	128	6	128	10	filter_active_orders	2026-12-16 12:28:41.90852+03
1432	3	129	6	129	10	filter_active_orders	2026-12-16 12:28:41.908529+03
1433	3	130	6	130	10	filter_active_orders	2026-12-16 12:28:41.908539+03
1434	3	131	6	131	10	filter_active_orders	2026-12-16 12:28:41.908549+03
1435	3	132	6	132	10	filter_active_orders	2026-12-16 12:28:41.908558+03
1436	3	133	6	133	10	filter_active_orders	2026-12-16 12:28:41.908567+03
1437	3	134	6	134	10	filter_active_orders	2026-12-16 12:28:41.908576+03
1438	3	135	6	135	10	filter_active_orders	2026-12-16 12:28:41.908585+03
1439	3	136	6	136	10	filter_active_orders	2026-12-16 12:28:41.908594+03
1440	3	137	6	137	10	filter_active_orders	2026-12-16 12:28:41.908605+03
1441	3	138	6	138	10	filter_active_orders	2026-12-16 12:28:41.908615+03
1442	3	139	6	139	10	filter_active_orders	2026-12-16 12:28:41.908624+03
1443	3	140	6	140	10	filter_active_orders	2026-12-16 12:28:41.908633+03
1444	3	141	6	141	10	filter_active_orders	2026-12-16 12:28:41.908642+03
1445	3	142	6	142	10	filter_active_orders	2026-12-16 12:28:41.908651+03
1446	3	143	6	143	10	filter_active_orders	2026-12-16 12:28:41.90866+03
1447	3	145	6	145	10	filter_active_orders	2026-12-16 12:28:41.908669+03
1448	3	146	6	146	10	filter_active_orders	2026-12-16 12:28:41.908678+03
1449	3	147	6	147	10	filter_active_orders	2026-12-16 12:28:41.908688+03
1450	3	148	6	148	10	filter_active_orders	2026-12-16 12:28:41.908697+03
1451	3	149	6	149	10	filter_active_orders	2026-12-16 12:28:41.908706+03
1452	3	150	6	150	10	filter_active_orders	2026-12-16 12:28:41.908715+03
1453	3	151	6	151	10	filter_active_orders	2026-12-16 12:28:41.908724+03
1454	3	152	6	152	10	filter_active_orders	2026-12-16 12:28:41.908733+03
1455	3	153	6	153	10	filter_active_orders	2026-12-16 12:28:41.908742+03
1456	3	154	6	154	10	filter_active_orders	2026-12-16 12:28:41.908751+03
1457	3	155	6	155	10	filter_active_orders	2026-12-16 12:28:41.90876+03
1458	3	156	6	156	10	filter_active_orders	2026-12-16 12:28:41.908769+03
1459	3	157	6	157	10	filter_active_orders	2026-12-16 12:28:41.908778+03
1460	3	158	6	158	10	filter_active_orders	2026-12-16 12:28:41.908787+03
1461	3	159	6	159	10	filter_active_orders	2026-12-16 12:28:41.908797+03
1462	3	160	6	160	10	filter_active_orders	2026-12-16 12:28:41.908805+03
1463	3	161	6	161	10	filter_active_orders	2026-12-16 12:28:41.908814+03
1464	3	163	6	163	10	filter_active_orders	2026-12-16 12:28:41.908824+03
1465	3	164	6	164	10	filter_active_orders	2026-12-16 12:28:41.908834+03
1466	3	165	6	165	10	filter_active_orders	2026-12-16 12:28:41.908842+03
1467	3	166	6	166	10	filter_active_orders	2026-12-16 12:28:41.908851+03
1468	3	167	6	167	10	filter_active_orders	2026-12-16 12:28:41.90886+03
1469	3	168	6	168	10	filter_active_orders	2026-12-16 12:28:41.908869+03
1470	3	169	6	169	10	filter_active_orders	2026-12-16 12:28:41.908878+03
1471	3	170	6	170	10	filter_active_orders	2026-12-16 12:28:41.908887+03
1472	3	171	6	171	10	filter_active_orders	2026-12-16 12:28:41.908898+03
1473	3	172	6	172	10	filter_active_orders	2026-12-16 12:28:41.908927+03
1474	3	173	6	173	10	filter_active_orders	2026-12-16 12:28:41.908942+03
1475	3	174	6	174	10	filter_active_orders	2026-12-16 12:28:41.908958+03
1476	3	175	6	175	10	filter_active_orders	2026-12-16 12:28:41.908972+03
1477	3	176	6	176	10	filter_active_orders	2026-12-16 12:28:41.908986+03
1478	3	177	6	177	10	filter_active_orders	2026-12-16 12:28:41.909001+03
1479	3	178	6	178	10	filter_active_orders	2026-12-16 12:28:41.909016+03
1480	3	179	6	179	10	filter_active_orders	2026-12-16 12:28:41.909032+03
1481	4	1	7	1	11	fx_convert_rub	2026-12-16 12:28:41.91869+03
1482	4	2	7	2	11	fx_convert_rub	2026-12-16 12:28:41.918733+03
1483	4	3	7	3	11	fx_convert_rub	2026-12-16 12:28:41.918764+03
1484	4	4	7	4	11	fx_convert_rub	2026-12-16 12:28:41.918775+03
1485	4	5	7	5	11	fx_convert_rub	2026-12-16 12:28:41.918785+03
1486	4	6	7	6	11	fx_convert_rub	2026-12-16 12:28:41.918794+03
1487	4	7	7	7	11	fx_convert_rub	2026-12-16 12:28:41.918806+03
1488	4	8	7	8	11	fx_convert_rub	2026-12-16 12:28:41.918817+03
1489	4	9	7	9	11	fx_convert_rub	2026-12-16 12:28:41.918827+03
1490	4	11	7	11	11	fx_convert_rub	2026-12-16 12:28:41.918836+03
1491	4	12	7	12	11	fx_convert_rub	2026-12-16 12:28:41.918847+03
1492	4	13	7	13	11	fx_convert_rub	2026-12-16 12:28:41.918856+03
1493	4	14	7	14	11	fx_convert_rub	2026-12-16 12:28:41.918865+03
1494	4	15	7	15	11	fx_convert_rub	2026-12-16 12:28:41.918874+03
1495	4	16	7	16	11	fx_convert_rub	2026-12-16 12:28:41.918886+03
1496	4	17	7	17	11	fx_convert_rub	2026-12-16 12:28:41.9189+03
1497	4	19	7	19	11	fx_convert_rub	2026-12-16 12:28:41.918909+03
1498	4	20	7	20	11	fx_convert_rub	2026-12-16 12:28:41.918923+03
1499	4	21	7	21	11	fx_convert_rub	2026-12-16 12:28:41.918933+03
1500	4	22	7	22	11	fx_convert_rub	2026-12-16 12:28:41.918942+03
1501	4	23	7	23	11	fx_convert_rub	2026-12-16 12:28:41.918951+03
1502	4	24	7	24	11	fx_convert_rub	2026-12-16 12:28:41.91896+03
1503	4	25	7	25	11	fx_convert_rub	2026-12-16 12:28:41.918968+03
1504	4	26	7	26	11	fx_convert_rub	2026-12-16 12:28:41.918977+03
1505	4	27	7	27	11	fx_convert_rub	2026-12-16 12:28:41.918986+03
1506	4	28	7	28	11	fx_convert_rub	2026-12-16 12:28:41.918995+03
1507	4	29	7	29	11	fx_convert_rub	2026-12-16 12:28:41.919167+03
1508	4	30	7	30	11	fx_convert_rub	2026-12-16 12:28:41.919178+03
1509	4	31	7	31	11	fx_convert_rub	2026-12-16 12:28:41.919187+03
1510	4	32	7	32	11	fx_convert_rub	2026-12-16 12:28:41.919197+03
1511	4	33	7	33	11	fx_convert_rub	2026-12-16 12:28:41.919206+03
1512	4	34	7	34	11	fx_convert_rub	2026-12-16 12:28:41.919225+03
1513	4	35	7	35	11	fx_convert_rub	2026-12-16 12:28:41.919234+03
1514	4	37	7	37	11	fx_convert_rub	2026-12-16 12:28:41.919245+03
1515	4	38	7	38	11	fx_convert_rub	2026-12-16 12:28:41.919254+03
1516	4	39	7	39	11	fx_convert_rub	2026-12-16 12:28:41.919262+03
1517	4	40	7	40	11	fx_convert_rub	2026-12-16 12:28:41.919271+03
1518	4	41	7	41	11	fx_convert_rub	2026-12-16 12:28:41.919282+03
1519	4	42	7	42	11	fx_convert_rub	2026-12-16 12:28:41.919291+03
1520	4	43	7	43	11	fx_convert_rub	2026-12-16 12:28:41.919299+03
1521	4	44	7	44	11	fx_convert_rub	2026-12-16 12:28:41.919308+03
1522	4	45	7	45	11	fx_convert_rub	2026-12-16 12:28:41.919333+03
1523	4	46	7	46	11	fx_convert_rub	2026-12-16 12:28:41.919342+03
1524	4	47	7	47	11	fx_convert_rub	2026-12-16 12:28:41.919351+03
1525	4	48	7	48	11	fx_convert_rub	2026-12-16 12:28:41.91936+03
1526	4	49	7	49	11	fx_convert_rub	2026-12-16 12:28:41.919368+03
1527	4	50	7	50	11	fx_convert_rub	2026-12-16 12:28:41.91938+03
1528	4	51	7	51	11	fx_convert_rub	2026-12-16 12:28:41.919389+03
1529	4	52	7	52	11	fx_convert_rub	2026-12-16 12:28:41.919398+03
1530	4	53	7	53	11	fx_convert_rub	2026-12-16 12:28:41.919408+03
1531	4	55	7	55	11	fx_convert_rub	2026-12-16 12:28:41.919417+03
1532	4	56	7	56	11	fx_convert_rub	2026-12-16 12:28:41.919441+03
1533	4	57	7	57	11	fx_convert_rub	2026-12-16 12:28:41.91945+03
1534	4	58	7	58	11	fx_convert_rub	2026-12-16 12:28:41.919459+03
1535	4	59	7	59	11	fx_convert_rub	2026-12-16 12:28:41.919467+03
1536	4	60	7	60	11	fx_convert_rub	2026-12-16 12:28:41.919476+03
1537	4	61	7	61	11	fx_convert_rub	2026-12-16 12:28:41.919485+03
1538	4	62	7	62	11	fx_convert_rub	2026-12-16 12:28:41.919495+03
1539	4	63	7	63	11	fx_convert_rub	2026-12-16 12:28:41.919506+03
1540	4	64	7	64	11	fx_convert_rub	2026-12-16 12:28:41.919515+03
1541	4	65	7	65	11	fx_convert_rub	2026-12-16 12:28:41.919523+03
1542	4	66	7	66	11	fx_convert_rub	2026-12-16 12:28:41.919532+03
1543	4	67	7	67	11	fx_convert_rub	2026-12-16 12:28:41.919541+03
1544	4	68	7	68	11	fx_convert_rub	2026-12-16 12:28:41.91955+03
1545	4	69	7	69	11	fx_convert_rub	2026-12-16 12:28:41.919559+03
1546	4	70	7	70	11	fx_convert_rub	2026-12-16 12:28:41.919568+03
1547	4	71	7	71	11	fx_convert_rub	2026-12-16 12:28:41.919579+03
1548	4	73	7	73	11	fx_convert_rub	2026-12-16 12:28:41.919597+03
1549	4	74	7	74	11	fx_convert_rub	2026-12-16 12:28:41.919606+03
1550	4	75	7	75	11	fx_convert_rub	2026-12-16 12:28:41.919614+03
1551	4	76	7	76	11	fx_convert_rub	2026-12-16 12:28:41.919623+03
1552	4	77	7	77	11	fx_convert_rub	2026-12-16 12:28:41.919633+03
1553	4	78	7	78	11	fx_convert_rub	2026-12-16 12:28:41.919641+03
1554	4	79	7	79	11	fx_convert_rub	2026-12-16 12:28:41.91965+03
1555	4	80	7	80	11	fx_convert_rub	2026-12-16 12:28:41.91966+03
1556	4	81	7	81	11	fx_convert_rub	2026-12-16 12:28:41.919669+03
1557	4	82	7	82	11	fx_convert_rub	2026-12-16 12:28:41.91969+03
1558	4	83	7	83	11	fx_convert_rub	2026-12-16 12:28:41.919698+03
1559	4	84	7	84	11	fx_convert_rub	2026-12-16 12:28:41.919707+03
1560	4	85	7	85	11	fx_convert_rub	2026-12-16 12:28:41.919715+03
1561	4	86	7	86	11	fx_convert_rub	2026-12-16 12:28:41.919724+03
1562	4	87	7	87	11	fx_convert_rub	2026-12-16 12:28:41.919733+03
1563	4	88	7	88	11	fx_convert_rub	2026-12-16 12:28:41.919742+03
1564	4	89	7	89	11	fx_convert_rub	2026-12-16 12:28:41.919751+03
1565	4	91	7	91	11	fx_convert_rub	2026-12-16 12:28:41.91976+03
1566	4	92	7	92	11	fx_convert_rub	2026-12-16 12:28:41.919768+03
1567	4	93	7	93	11	fx_convert_rub	2026-12-16 12:28:41.919778+03
1568	4	94	7	94	11	fx_convert_rub	2026-12-16 12:28:41.919786+03
1569	4	95	7	95	11	fx_convert_rub	2026-12-16 12:28:41.919795+03
1570	4	96	7	96	11	fx_convert_rub	2026-12-16 12:28:41.919803+03
1571	4	97	7	97	11	fx_convert_rub	2026-12-16 12:28:41.919813+03
1572	4	98	7	98	11	fx_convert_rub	2026-12-16 12:28:41.919822+03
1573	4	99	7	99	11	fx_convert_rub	2026-12-16 12:28:41.91983+03
1574	4	100	7	100	11	fx_convert_rub	2026-12-16 12:28:41.919838+03
1575	4	101	7	101	11	fx_convert_rub	2026-12-16 12:28:41.919848+03
1576	4	102	7	102	11	fx_convert_rub	2026-12-16 12:28:41.919857+03
1577	4	103	7	103	11	fx_convert_rub	2026-12-16 12:28:41.919865+03
1578	4	104	7	104	11	fx_convert_rub	2026-12-16 12:28:41.919896+03
1579	4	105	7	105	11	fx_convert_rub	2026-12-16 12:28:41.919906+03
1580	4	106	7	106	11	fx_convert_rub	2026-12-16 12:28:41.919915+03
1581	4	107	7	107	11	fx_convert_rub	2026-12-16 12:28:41.919924+03
1582	4	109	7	109	11	fx_convert_rub	2026-12-16 12:28:41.919932+03
1583	4	110	7	110	11	fx_convert_rub	2026-12-16 12:28:41.919941+03
1584	4	111	7	111	11	fx_convert_rub	2026-12-16 12:28:41.91995+03
1585	4	112	7	112	11	fx_convert_rub	2026-12-16 12:28:41.919958+03
1586	4	113	7	113	11	fx_convert_rub	2026-12-16 12:28:41.919969+03
1587	4	114	7	114	11	fx_convert_rub	2026-12-16 12:28:41.919979+03
1588	4	115	7	115	11	fx_convert_rub	2026-12-16 12:28:41.919987+03
1589	4	116	7	116	11	fx_convert_rub	2026-12-16 12:28:41.919996+03
1590	4	117	7	117	11	fx_convert_rub	2026-12-16 12:28:41.920005+03
1591	4	118	7	118	11	fx_convert_rub	2026-12-16 12:28:41.920014+03
1592	4	119	7	119	11	fx_convert_rub	2026-12-16 12:28:41.920023+03
1593	4	120	7	120	11	fx_convert_rub	2026-12-16 12:28:41.920031+03
1594	4	121	7	121	11	fx_convert_rub	2026-12-16 12:28:41.92004+03
1595	4	122	7	122	11	fx_convert_rub	2026-12-16 12:28:41.92005+03
1596	4	123	7	123	11	fx_convert_rub	2026-12-16 12:28:41.920059+03
1597	4	124	7	124	11	fx_convert_rub	2026-12-16 12:28:41.920068+03
1598	4	125	7	125	11	fx_convert_rub	2026-12-16 12:28:41.920076+03
1599	4	127	7	127	11	fx_convert_rub	2026-12-16 12:28:41.920085+03
1600	4	128	7	128	11	fx_convert_rub	2026-12-16 12:28:41.920094+03
1601	4	129	7	129	11	fx_convert_rub	2026-12-16 12:28:41.920102+03
1602	4	130	7	130	11	fx_convert_rub	2026-12-16 12:28:41.920111+03
1603	4	131	7	131	11	fx_convert_rub	2026-12-16 12:28:41.920121+03
1604	4	132	7	132	11	fx_convert_rub	2026-12-16 12:28:41.92013+03
1605	4	133	7	133	11	fx_convert_rub	2026-12-16 12:28:41.920138+03
1606	4	134	7	134	11	fx_convert_rub	2026-12-16 12:28:41.920147+03
1607	4	135	7	135	11	fx_convert_rub	2026-12-16 12:28:41.920156+03
1608	4	136	7	136	11	fx_convert_rub	2026-12-16 12:28:41.920164+03
1609	4	137	7	137	11	fx_convert_rub	2026-12-16 12:28:41.920173+03
1610	4	138	7	138	11	fx_convert_rub	2026-12-16 12:28:41.920182+03
1611	4	139	7	139	11	fx_convert_rub	2026-12-16 12:28:41.920191+03
1612	4	140	7	140	11	fx_convert_rub	2026-12-16 12:28:41.920201+03
1613	4	141	7	141	11	fx_convert_rub	2026-12-16 12:28:41.92021+03
1614	4	142	7	142	11	fx_convert_rub	2026-12-16 12:28:41.920218+03
1615	4	143	7	143	11	fx_convert_rub	2026-12-16 12:28:41.920227+03
1616	4	145	7	145	11	fx_convert_rub	2026-12-16 12:28:41.920236+03
1617	4	146	7	146	11	fx_convert_rub	2026-12-16 12:28:41.920245+03
1618	4	147	7	147	11	fx_convert_rub	2026-12-16 12:28:41.920254+03
1619	4	148	7	148	11	fx_convert_rub	2026-12-16 12:28:41.920263+03
1620	4	149	7	149	11	fx_convert_rub	2026-12-16 12:28:41.920274+03
1621	4	150	7	150	11	fx_convert_rub	2026-12-16 12:28:41.920283+03
1622	4	151	7	151	11	fx_convert_rub	2026-12-16 12:28:41.920292+03
1623	4	152	7	152	11	fx_convert_rub	2026-12-16 12:28:41.9203+03
1624	4	153	7	153	11	fx_convert_rub	2026-12-16 12:28:41.920309+03
1625	4	154	7	154	11	fx_convert_rub	2026-12-16 12:28:41.920318+03
1626	4	155	7	155	11	fx_convert_rub	2026-12-16 12:28:41.920327+03
1627	4	156	7	156	11	fx_convert_rub	2026-12-16 12:28:41.920335+03
1628	4	157	7	157	11	fx_convert_rub	2026-12-16 12:28:41.920345+03
1629	4	158	7	158	11	fx_convert_rub	2026-12-16 12:28:41.920354+03
1630	4	159	7	159	11	fx_convert_rub	2026-12-16 12:28:41.920363+03
1631	4	160	7	160	11	fx_convert_rub	2026-12-16 12:28:41.920371+03
1632	4	161	7	161	11	fx_convert_rub	2026-12-16 12:28:41.92038+03
1633	4	163	7	163	11	fx_convert_rub	2026-12-16 12:28:41.920389+03
1634	4	164	7	164	11	fx_convert_rub	2026-12-16 12:28:41.920398+03
1635	4	165	7	165	11	fx_convert_rub	2026-12-16 12:28:41.920407+03
1636	4	166	7	166	11	fx_convert_rub	2026-12-16 12:28:41.920417+03
1637	4	167	7	167	11	fx_convert_rub	2026-12-16 12:28:41.920426+03
1638	4	168	7	168	11	fx_convert_rub	2026-12-16 12:28:41.920435+03
1639	4	169	7	169	11	fx_convert_rub	2026-12-16 12:28:41.920444+03
1640	4	170	7	170	11	fx_convert_rub	2026-12-16 12:28:41.920453+03
1641	4	171	7	171	11	fx_convert_rub	2026-12-16 12:28:41.920463+03
1642	4	172	7	172	11	fx_convert_rub	2026-12-16 12:28:41.920473+03
1643	4	173	7	173	11	fx_convert_rub	2026-12-16 12:28:41.920481+03
1644	4	174	7	174	11	fx_convert_rub	2026-12-16 12:28:41.920495+03
1645	4	175	7	175	11	fx_convert_rub	2026-12-16 12:28:41.920504+03
1646	4	176	7	176	11	fx_convert_rub	2026-12-16 12:28:41.920514+03
1647	4	177	7	177	11	fx_convert_rub	2026-12-16 12:28:41.920523+03
1648	4	178	7	178	11	fx_convert_rub	2026-12-16 12:28:41.920532+03
1649	4	179	7	179	11	fx_convert_rub	2026-12-16 12:28:41.920541+03
1650	4	10	7	10	11	fx_convert_rub	2026-12-16 12:28:41.920592+03
1651	6	1	8	1	12	join_stg_orders	2026-12-16 12:28:41.938133+03
1652	6	2	8	2	12	join_stg_orders	2026-12-16 12:28:41.938381+03
1653	6	3	8	3	12	join_stg_orders	2026-12-16 12:28:41.938422+03
1654	6	4	8	4	12	join_stg_orders	2026-12-16 12:28:41.938451+03
1655	6	5	8	5	12	join_stg_orders	2026-12-16 12:28:41.938471+03
1656	6	6	8	6	12	join_stg_orders	2026-12-16 12:28:41.938492+03
1657	6	7	8	7	12	join_stg_orders	2026-12-16 12:28:41.93851+03
1658	6	8	8	8	12	join_stg_orders	2026-12-16 12:28:41.938525+03
1659	6	9	8	9	12	join_stg_orders	2026-12-16 12:28:41.938537+03
1660	6	10	8	10	12	join_stg_orders	2026-12-16 12:28:41.938567+03
1661	6	11	8	11	12	join_stg_orders	2026-12-16 12:28:41.938585+03
1662	6	12	8	12	12	join_stg_orders	2026-12-16 12:28:41.938604+03
1663	6	13	8	13	12	join_stg_orders	2026-12-16 12:28:41.93862+03
1664	6	14	8	14	12	join_stg_orders	2026-12-16 12:28:41.938659+03
1665	6	15	8	15	12	join_stg_orders	2026-12-16 12:28:41.938676+03
1666	6	16	8	16	12	join_stg_orders	2026-12-16 12:28:41.938687+03
1667	6	17	8	17	12	join_stg_orders	2026-12-16 12:28:41.9387+03
1668	6	19	8	19	12	join_stg_orders	2026-12-16 12:28:41.938713+03
1669	6	20	8	20	12	join_stg_orders	2026-12-16 12:28:41.938724+03
1670	6	21	8	21	12	join_stg_orders	2026-12-16 12:28:41.938733+03
1671	6	22	8	22	12	join_stg_orders	2026-12-16 12:28:41.938745+03
1672	6	23	8	23	12	join_stg_orders	2026-12-16 12:28:41.938755+03
1673	6	24	8	24	12	join_stg_orders	2026-12-16 12:28:41.938765+03
1674	6	25	8	25	12	join_stg_orders	2026-12-16 12:28:41.938793+03
1675	6	26	8	26	12	join_stg_orders	2026-12-16 12:28:41.939057+03
1676	6	27	8	27	12	join_stg_orders	2026-12-16 12:28:41.939074+03
1677	6	28	8	28	12	join_stg_orders	2026-12-16 12:28:41.939085+03
1678	6	29	8	29	12	join_stg_orders	2026-12-16 12:28:41.939109+03
1679	6	30	8	30	12	join_stg_orders	2026-12-16 12:28:41.939121+03
1680	6	31	8	31	12	join_stg_orders	2026-12-16 12:28:41.939132+03
1681	6	32	8	32	12	join_stg_orders	2026-12-16 12:28:41.939152+03
1682	6	33	8	33	12	join_stg_orders	2026-12-16 12:28:41.939162+03
1683	6	34	8	34	12	join_stg_orders	2026-12-16 12:28:41.939173+03
1684	6	35	8	35	12	join_stg_orders	2026-12-16 12:28:41.939184+03
1685	6	37	8	37	12	join_stg_orders	2026-12-16 12:28:41.939203+03
1686	6	38	8	38	12	join_stg_orders	2026-12-16 12:28:41.939213+03
1687	6	39	8	39	12	join_stg_orders	2026-12-16 12:28:41.939231+03
1688	6	40	8	40	12	join_stg_orders	2026-12-16 12:28:41.939252+03
1689	6	41	8	41	12	join_stg_orders	2026-12-16 12:28:41.93927+03
1690	6	42	8	42	12	join_stg_orders	2026-12-16 12:28:41.939724+03
1691	6	43	8	43	12	join_stg_orders	2026-12-16 12:28:41.93974+03
1692	6	44	8	44	12	join_stg_orders	2026-12-16 12:28:41.939756+03
1693	6	45	8	45	12	join_stg_orders	2026-12-16 12:28:41.939772+03
1694	6	46	8	46	12	join_stg_orders	2026-12-16 12:28:41.939788+03
1695	6	47	8	47	12	join_stg_orders	2026-12-16 12:28:41.939801+03
1696	6	48	8	48	12	join_stg_orders	2026-12-16 12:28:41.939816+03
1697	6	49	8	49	12	join_stg_orders	2026-12-16 12:28:41.93983+03
1698	6	50	8	50	12	join_stg_orders	2026-12-16 12:28:41.939848+03
1699	6	51	8	51	12	join_stg_orders	2026-12-16 12:28:41.939863+03
1700	6	52	8	52	12	join_stg_orders	2026-12-16 12:28:41.939881+03
1701	6	53	8	53	12	join_stg_orders	2026-12-16 12:28:41.939895+03
1702	6	55	8	55	12	join_stg_orders	2026-12-16 12:28:41.939909+03
1703	6	56	8	56	12	join_stg_orders	2026-12-16 12:28:41.939923+03
1704	6	57	8	57	12	join_stg_orders	2026-12-16 12:28:41.939947+03
1705	6	58	8	58	12	join_stg_orders	2026-12-16 12:28:41.940078+03
1706	6	59	8	59	12	join_stg_orders	2026-12-16 12:28:41.940109+03
1707	6	60	8	60	12	join_stg_orders	2026-12-16 12:28:41.940125+03
1708	6	61	8	61	12	join_stg_orders	2026-12-16 12:28:41.940145+03
1709	6	62	8	62	12	join_stg_orders	2026-12-16 12:28:41.94016+03
1710	6	63	8	63	12	join_stg_orders	2026-12-16 12:28:41.940177+03
1711	6	64	8	64	12	join_stg_orders	2026-12-16 12:28:41.940192+03
1712	6	65	8	65	12	join_stg_orders	2026-12-16 12:28:41.940207+03
1713	6	66	8	66	12	join_stg_orders	2026-12-16 12:28:41.940222+03
1714	6	67	8	67	12	join_stg_orders	2026-12-16 12:28:41.940235+03
1715	6	68	8	68	12	join_stg_orders	2026-12-16 12:28:41.940245+03
1716	6	69	8	69	12	join_stg_orders	2026-12-16 12:28:41.940254+03
1717	6	70	8	70	12	join_stg_orders	2026-12-16 12:28:41.940266+03
1718	6	71	8	71	12	join_stg_orders	2026-12-16 12:28:41.940275+03
1719	6	73	8	73	12	join_stg_orders	2026-12-16 12:28:41.940284+03
1720	6	74	8	74	12	join_stg_orders	2026-12-16 12:28:41.940293+03
1721	6	75	8	75	12	join_stg_orders	2026-12-16 12:28:41.940303+03
1722	6	76	8	76	12	join_stg_orders	2026-12-16 12:28:41.940312+03
1723	6	77	8	77	12	join_stg_orders	2026-12-16 12:28:41.940321+03
1724	6	78	8	78	12	join_stg_orders	2026-12-16 12:28:41.94033+03
1725	6	79	8	79	12	join_stg_orders	2026-12-16 12:28:41.94034+03
1726	6	80	8	80	12	join_stg_orders	2026-12-16 12:28:41.94035+03
1727	6	81	8	81	12	join_stg_orders	2026-12-16 12:28:41.94036+03
1728	6	82	8	82	12	join_stg_orders	2026-12-16 12:28:41.940369+03
1729	6	83	8	83	12	join_stg_orders	2026-12-16 12:28:41.940379+03
1730	6	84	8	84	12	join_stg_orders	2026-12-16 12:28:41.940388+03
1731	6	85	8	85	12	join_stg_orders	2026-12-16 12:28:41.940397+03
1732	6	86	8	86	12	join_stg_orders	2026-12-16 12:28:41.940406+03
1733	6	87	8	87	12	join_stg_orders	2026-12-16 12:28:41.940419+03
1734	6	88	8	88	12	join_stg_orders	2026-12-16 12:28:41.940429+03
1735	6	89	8	89	12	join_stg_orders	2026-12-16 12:28:41.940439+03
1736	6	91	8	91	12	join_stg_orders	2026-12-16 12:28:41.940462+03
1737	6	92	8	92	12	join_stg_orders	2026-12-16 12:28:41.940471+03
1738	6	93	8	93	12	join_stg_orders	2026-12-16 12:28:41.94048+03
1739	6	94	8	94	12	join_stg_orders	2026-12-16 12:28:41.940489+03
1740	6	95	8	95	12	join_stg_orders	2026-12-16 12:28:41.940498+03
1741	6	96	8	96	12	join_stg_orders	2026-12-16 12:28:41.940507+03
1742	6	97	8	97	12	join_stg_orders	2026-12-16 12:28:41.940516+03
1743	6	98	8	98	12	join_stg_orders	2026-12-16 12:28:41.940525+03
1744	6	99	8	99	12	join_stg_orders	2026-12-16 12:28:41.940534+03
1745	6	100	8	100	12	join_stg_orders	2026-12-16 12:28:41.940543+03
1746	6	101	8	101	12	join_stg_orders	2026-12-16 12:28:41.940555+03
1747	6	102	8	102	12	join_stg_orders	2026-12-16 12:28:41.940565+03
1748	6	103	8	103	12	join_stg_orders	2026-12-16 12:28:41.940575+03
1749	6	104	8	104	12	join_stg_orders	2026-12-16 12:28:41.940587+03
1750	6	105	8	105	12	join_stg_orders	2026-12-16 12:28:41.940597+03
1751	6	106	8	106	12	join_stg_orders	2026-12-16 12:28:41.940607+03
1752	6	107	8	107	12	join_stg_orders	2026-12-16 12:28:41.940622+03
1753	6	109	8	109	12	join_stg_orders	2026-12-16 12:28:41.940632+03
1754	6	110	8	110	12	join_stg_orders	2026-12-16 12:28:41.940642+03
1755	6	111	8	111	12	join_stg_orders	2026-12-16 12:28:41.940655+03
1756	6	112	8	112	12	join_stg_orders	2026-12-16 12:28:41.940667+03
1757	6	113	8	113	12	join_stg_orders	2026-12-16 12:28:41.940689+03
1758	6	114	8	114	12	join_stg_orders	2026-12-16 12:28:41.940699+03
1759	6	115	8	115	12	join_stg_orders	2026-12-16 12:28:41.940724+03
1760	6	116	8	116	12	join_stg_orders	2026-12-16 12:28:41.940734+03
1761	6	117	8	117	12	join_stg_orders	2026-12-16 12:28:41.940745+03
1762	6	118	8	118	12	join_stg_orders	2026-12-16 12:28:41.940756+03
1763	6	119	8	119	12	join_stg_orders	2026-12-16 12:28:41.940766+03
1764	6	120	8	120	12	join_stg_orders	2026-12-16 12:28:41.940776+03
1765	6	121	8	121	12	join_stg_orders	2026-12-16 12:28:41.940795+03
1766	6	122	8	122	12	join_stg_orders	2026-12-16 12:28:41.940804+03
1767	6	123	8	123	12	join_stg_orders	2026-12-16 12:28:41.940814+03
1768	6	124	8	124	12	join_stg_orders	2026-12-16 12:28:41.940823+03
1769	6	125	8	125	12	join_stg_orders	2026-12-16 12:28:41.940832+03
1770	6	127	8	127	12	join_stg_orders	2026-12-16 12:28:41.940841+03
1771	6	128	8	128	12	join_stg_orders	2026-12-16 12:28:41.94085+03
1772	6	129	8	129	12	join_stg_orders	2026-12-16 12:28:41.941029+03
1773	6	130	8	130	12	join_stg_orders	2026-12-16 12:28:41.941049+03
1774	6	131	8	131	12	join_stg_orders	2026-12-16 12:28:41.941062+03
1775	6	132	8	132	12	join_stg_orders	2026-12-16 12:28:41.941071+03
1776	6	133	8	133	12	join_stg_orders	2026-12-16 12:28:41.94108+03
1777	6	134	8	134	12	join_stg_orders	2026-12-16 12:28:41.941091+03
1778	6	135	8	135	12	join_stg_orders	2026-12-16 12:28:41.941102+03
1779	6	136	8	136	12	join_stg_orders	2026-12-16 12:28:41.941112+03
1780	6	137	8	137	12	join_stg_orders	2026-12-16 12:28:41.941121+03
1781	6	138	8	138	12	join_stg_orders	2026-12-16 12:28:41.941133+03
1782	6	139	8	139	12	join_stg_orders	2026-12-16 12:28:41.941142+03
1783	6	140	8	140	12	join_stg_orders	2026-12-16 12:28:41.941154+03
1784	6	141	8	141	12	join_stg_orders	2026-12-16 12:28:41.941163+03
1785	6	142	8	142	12	join_stg_orders	2026-12-16 12:28:41.941173+03
1786	6	143	8	143	12	join_stg_orders	2026-12-16 12:28:41.941183+03
1787	6	145	8	145	12	join_stg_orders	2026-12-16 12:28:41.941193+03
1788	6	146	8	146	12	join_stg_orders	2026-12-16 12:28:41.941202+03
1789	6	147	8	147	12	join_stg_orders	2026-12-16 12:28:41.941211+03
1790	6	148	8	148	12	join_stg_orders	2026-12-16 12:28:41.941223+03
1791	6	149	8	149	12	join_stg_orders	2026-12-16 12:28:41.941233+03
1792	6	150	8	150	12	join_stg_orders	2026-12-16 12:28:41.941243+03
1793	6	151	8	151	12	join_stg_orders	2026-12-16 12:28:41.941253+03
1794	6	152	8	152	12	join_stg_orders	2026-12-16 12:28:41.941263+03
1795	6	153	8	153	12	join_stg_orders	2026-12-16 12:28:41.941274+03
1796	6	154	8	154	12	join_stg_orders	2026-12-16 12:28:41.941283+03
1797	6	155	8	155	12	join_stg_orders	2026-12-16 12:28:41.941294+03
1798	6	156	8	156	12	join_stg_orders	2026-12-16 12:28:41.941306+03
1799	6	157	8	157	12	join_stg_orders	2026-12-16 12:28:41.941316+03
1800	6	158	8	158	12	join_stg_orders	2026-12-16 12:28:41.941326+03
1801	6	159	8	159	12	join_stg_orders	2026-12-16 12:28:41.941335+03
1802	6	160	8	160	12	join_stg_orders	2026-12-16 12:28:41.941346+03
1803	6	161	8	161	12	join_stg_orders	2026-12-16 12:28:41.941356+03
1804	6	163	8	163	12	join_stg_orders	2026-12-16 12:28:41.941366+03
1805	6	164	8	164	12	join_stg_orders	2026-12-16 12:28:41.941375+03
1806	6	165	8	165	12	join_stg_orders	2026-12-16 12:28:41.941406+03
1807	6	166	8	166	12	join_stg_orders	2026-12-16 12:28:41.941416+03
1808	6	167	8	167	12	join_stg_orders	2026-12-16 12:28:41.941427+03
1809	6	168	8	168	12	join_stg_orders	2026-12-16 12:28:41.941436+03
1810	6	169	8	169	12	join_stg_orders	2026-12-16 12:28:41.941445+03
1811	6	170	8	170	12	join_stg_orders	2026-12-16 12:28:41.941455+03
1812	6	171	8	171	12	join_stg_orders	2026-12-16 12:28:41.941464+03
1813	6	172	8	172	12	join_stg_orders	2026-12-16 12:28:41.941474+03
1814	6	173	8	173	12	join_stg_orders	2026-12-16 12:28:41.941484+03
1815	6	174	8	174	12	join_stg_orders	2026-12-16 12:28:41.941493+03
1816	6	175	8	175	12	join_stg_orders	2026-12-16 12:28:41.941502+03
1817	6	176	8	176	12	join_stg_orders	2026-12-16 12:28:41.941512+03
1818	6	177	8	177	12	join_stg_orders	2026-12-16 12:28:41.941522+03
1819	6	178	8	178	12	join_stg_orders	2026-12-16 12:28:41.941533+03
1820	6	179	8	179	12	join_stg_orders	2026-12-16 12:28:41.941542+03
1821	7	1	8	1	12	join_stg_payments	2026-12-16 12:28:41.94403+03
1822	7	2	8	2	12	join_stg_payments	2026-12-16 12:28:41.944074+03
1823	7	3	8	3	12	join_stg_payments	2026-12-16 12:28:41.944085+03
1824	7	4	8	4	12	join_stg_payments	2026-12-16 12:28:41.944247+03
1825	7	5	8	5	12	join_stg_payments	2026-12-16 12:28:41.94426+03
1826	7	6	8	6	12	join_stg_payments	2026-12-16 12:28:41.944269+03
1827	7	7	8	7	12	join_stg_payments	2026-12-16 12:28:41.944279+03
1828	7	8	8	8	12	join_stg_payments	2026-12-16 12:28:41.944287+03
1829	7	9	8	9	12	join_stg_payments	2026-12-16 12:28:41.944295+03
1830	7	10	8	10	12	join_stg_payments	2026-12-16 12:28:41.944305+03
1831	7	11	8	11	12	join_stg_payments	2026-12-16 12:28:41.944314+03
1832	7	12	8	12	12	join_stg_payments	2026-12-16 12:28:41.944322+03
1833	7	13	8	13	12	join_stg_payments	2026-12-16 12:28:41.94433+03
1834	7	14	8	14	12	join_stg_payments	2026-12-16 12:28:41.944338+03
1835	7	15	8	15	12	join_stg_payments	2026-12-16 12:28:41.944346+03
1836	7	16	8	16	12	join_stg_payments	2026-12-16 12:28:41.944354+03
1837	7	17	8	17	12	join_stg_payments	2026-12-16 12:28:41.944363+03
1838	7	19	8	19	12	join_stg_payments	2026-12-16 12:28:41.944372+03
1839	7	20	8	20	12	join_stg_payments	2026-12-16 12:28:41.94438+03
1840	7	21	8	21	12	join_stg_payments	2026-12-16 12:28:41.944388+03
1841	7	22	8	22	12	join_stg_payments	2026-12-16 12:28:41.944396+03
1842	7	23	8	23	12	join_stg_payments	2026-12-16 12:28:41.944405+03
1843	7	24	8	24	12	join_stg_payments	2026-12-16 12:28:41.944413+03
1844	7	25	8	25	12	join_stg_payments	2026-12-16 12:28:41.94442+03
1845	7	26	8	26	12	join_stg_payments	2026-12-16 12:28:41.944429+03
1846	7	27	8	27	12	join_stg_payments	2026-12-16 12:28:41.944437+03
1847	7	28	8	28	12	join_stg_payments	2026-12-16 12:28:41.944446+03
1848	7	29	8	29	12	join_stg_payments	2026-12-16 12:28:41.944454+03
1849	7	30	8	30	12	join_stg_payments	2026-12-16 12:28:41.944463+03
1850	7	31	8	31	12	join_stg_payments	2026-12-16 12:28:41.944471+03
1851	7	32	8	32	12	join_stg_payments	2026-12-16 12:28:41.944479+03
1852	7	33	8	33	12	join_stg_payments	2026-12-16 12:28:41.944487+03
1853	7	34	8	34	12	join_stg_payments	2026-12-16 12:28:41.944495+03
1854	7	35	8	35	12	join_stg_payments	2026-12-16 12:28:41.944504+03
1855	7	37	8	37	12	join_stg_payments	2026-12-16 12:28:41.944512+03
1856	7	38	8	38	12	join_stg_payments	2026-12-16 12:28:41.94452+03
1857	7	39	8	39	12	join_stg_payments	2026-12-16 12:28:41.944528+03
1858	7	40	8	40	12	join_stg_payments	2026-12-16 12:28:41.944536+03
1859	7	41	8	41	12	join_stg_payments	2026-12-16 12:28:41.944545+03
1860	7	42	8	42	12	join_stg_payments	2026-12-16 12:28:41.944553+03
1861	7	43	8	43	12	join_stg_payments	2026-12-16 12:28:41.944561+03
1862	7	44	8	44	12	join_stg_payments	2026-12-16 12:28:41.944569+03
1863	7	45	8	45	12	join_stg_payments	2026-12-16 12:28:41.944578+03
1864	7	46	8	46	12	join_stg_payments	2026-12-16 12:28:41.944586+03
1865	7	47	8	47	12	join_stg_payments	2026-12-16 12:28:41.944612+03
1866	7	48	8	48	12	join_stg_payments	2026-12-16 12:28:41.94462+03
1867	7	49	8	49	12	join_stg_payments	2026-12-16 12:28:41.944628+03
1868	7	50	8	50	12	join_stg_payments	2026-12-16 12:28:41.944636+03
1869	7	51	8	51	12	join_stg_payments	2026-12-16 12:28:41.944644+03
1870	7	52	8	52	12	join_stg_payments	2026-12-16 12:28:41.944653+03
1871	7	53	8	53	12	join_stg_payments	2026-12-16 12:28:41.944662+03
1872	7	55	8	55	12	join_stg_payments	2026-12-16 12:28:41.94467+03
1873	7	56	8	56	12	join_stg_payments	2026-12-16 12:28:41.944744+03
1874	7	57	8	57	12	join_stg_payments	2026-12-16 12:28:41.944754+03
1875	7	58	8	58	12	join_stg_payments	2026-12-16 12:28:41.944763+03
1876	7	59	8	59	12	join_stg_payments	2026-12-16 12:28:41.94477+03
1877	7	60	8	60	12	join_stg_payments	2026-12-16 12:28:41.94478+03
1878	7	61	8	61	12	join_stg_payments	2026-12-16 12:28:41.944788+03
1879	7	62	8	62	12	join_stg_payments	2026-12-16 12:28:41.944796+03
1880	7	63	8	63	12	join_stg_payments	2026-12-16 12:28:41.944803+03
1881	7	64	8	64	12	join_stg_payments	2026-12-16 12:28:41.944811+03
1882	7	65	8	65	12	join_stg_payments	2026-12-16 12:28:41.944819+03
1883	7	66	8	66	12	join_stg_payments	2026-12-16 12:28:41.944827+03
1884	7	67	8	67	12	join_stg_payments	2026-12-16 12:28:41.944835+03
1885	7	68	8	68	12	join_stg_payments	2026-12-16 12:28:41.944844+03
1886	7	69	8	69	12	join_stg_payments	2026-12-16 12:28:41.944852+03
1887	7	70	8	70	12	join_stg_payments	2026-12-16 12:28:41.94486+03
1888	7	71	8	71	12	join_stg_payments	2026-12-16 12:28:41.944868+03
1889	7	73	8	73	12	join_stg_payments	2026-12-16 12:28:41.944876+03
1890	7	74	8	74	12	join_stg_payments	2026-12-16 12:28:41.944884+03
1891	7	75	8	75	12	join_stg_payments	2026-12-16 12:28:41.944892+03
1892	7	76	8	76	12	join_stg_payments	2026-12-16 12:28:41.9449+03
1893	7	77	8	77	12	join_stg_payments	2026-12-16 12:28:41.944909+03
1894	7	78	8	78	12	join_stg_payments	2026-12-16 12:28:41.944917+03
1895	7	79	8	79	12	join_stg_payments	2026-12-16 12:28:41.944925+03
1896	7	80	8	80	12	join_stg_payments	2026-12-16 12:28:41.944933+03
1897	7	81	8	81	12	join_stg_payments	2026-12-16 12:28:41.944941+03
1898	7	82	8	82	12	join_stg_payments	2026-12-16 12:28:41.944948+03
1899	7	83	8	83	12	join_stg_payments	2026-12-16 12:28:41.944956+03
1900	7	84	8	84	12	join_stg_payments	2026-12-16 12:28:41.944964+03
1901	7	85	8	85	12	join_stg_payments	2026-12-16 12:28:41.944975+03
1902	7	86	8	86	12	join_stg_payments	2026-12-16 12:28:41.944984+03
1903	7	87	8	87	12	join_stg_payments	2026-12-16 12:28:41.944994+03
1904	7	88	8	88	12	join_stg_payments	2026-12-16 12:28:41.945003+03
1905	7	89	8	89	12	join_stg_payments	2026-12-16 12:28:41.945012+03
1906	7	91	8	91	12	join_stg_payments	2026-12-16 12:28:41.945021+03
1907	7	92	8	92	12	join_stg_payments	2026-12-16 12:28:41.94503+03
1908	7	93	8	93	12	join_stg_payments	2026-12-16 12:28:41.945039+03
1909	7	94	8	94	12	join_stg_payments	2026-12-16 12:28:41.945048+03
1910	7	95	8	95	12	join_stg_payments	2026-12-16 12:28:41.945057+03
1911	7	96	8	96	12	join_stg_payments	2026-12-16 12:28:41.945065+03
1912	7	97	8	97	12	join_stg_payments	2026-12-16 12:28:41.945074+03
1913	7	98	8	98	12	join_stg_payments	2026-12-16 12:28:41.945082+03
1914	7	99	8	99	12	join_stg_payments	2026-12-16 12:28:41.945091+03
1915	7	100	8	100	12	join_stg_payments	2026-12-16 12:28:41.945099+03
1916	7	101	8	101	12	join_stg_payments	2026-12-16 12:28:41.945108+03
1917	7	102	8	102	12	join_stg_payments	2026-12-16 12:28:41.945118+03
1918	7	103	8	103	12	join_stg_payments	2026-12-16 12:28:41.945126+03
1919	7	104	8	104	12	join_stg_payments	2026-12-16 12:28:41.945134+03
1920	7	105	8	105	12	join_stg_payments	2026-12-16 12:28:41.945142+03
1921	7	106	8	106	12	join_stg_payments	2026-12-16 12:28:41.94515+03
1922	7	107	8	107	12	join_stg_payments	2026-12-16 12:28:41.945158+03
1923	7	109	8	109	12	join_stg_payments	2026-12-16 12:28:41.945166+03
1924	7	110	8	110	12	join_stg_payments	2026-12-16 12:28:41.945174+03
1925	7	111	8	111	12	join_stg_payments	2026-12-16 12:28:41.945183+03
1926	7	112	8	112	12	join_stg_payments	2026-12-16 12:28:41.94519+03
1927	7	113	8	113	12	join_stg_payments	2026-12-16 12:28:41.945198+03
1928	7	114	8	114	12	join_stg_payments	2026-12-16 12:28:41.945206+03
1929	7	115	8	115	12	join_stg_payments	2026-12-16 12:28:41.945214+03
1930	7	116	8	116	12	join_stg_payments	2026-12-16 12:28:41.945222+03
1931	7	117	8	117	12	join_stg_payments	2026-12-16 12:28:41.94523+03
1932	7	118	8	118	12	join_stg_payments	2026-12-16 12:28:41.945238+03
1933	7	119	8	119	12	join_stg_payments	2026-12-16 12:28:41.945246+03
1934	7	120	8	120	12	join_stg_payments	2026-12-16 12:28:41.945255+03
1935	7	121	8	121	12	join_stg_payments	2026-12-16 12:28:41.945263+03
1936	7	122	8	122	12	join_stg_payments	2026-12-16 12:28:41.945271+03
1937	7	123	8	123	12	join_stg_payments	2026-12-16 12:28:41.945279+03
1938	7	124	8	124	12	join_stg_payments	2026-12-16 12:28:41.945287+03
1939	7	125	8	125	12	join_stg_payments	2026-12-16 12:28:41.945295+03
1940	7	127	8	127	12	join_stg_payments	2026-12-16 12:28:41.945303+03
1941	7	128	8	128	12	join_stg_payments	2026-12-16 12:28:41.94531+03
1942	7	129	8	129	12	join_stg_payments	2026-12-16 12:28:41.945319+03
1943	7	130	8	130	12	join_stg_payments	2026-12-16 12:28:41.945327+03
1944	7	131	8	131	12	join_stg_payments	2026-12-16 12:28:41.945336+03
1945	7	132	8	132	12	join_stg_payments	2026-12-16 12:28:41.945343+03
1946	7	133	8	133	12	join_stg_payments	2026-12-16 12:28:41.945351+03
1947	7	134	8	134	12	join_stg_payments	2026-12-16 12:28:41.945359+03
1948	7	135	8	135	12	join_stg_payments	2026-12-16 12:28:41.945367+03
1949	7	136	8	136	12	join_stg_payments	2026-12-16 12:28:41.945375+03
1950	7	137	8	137	12	join_stg_payments	2026-12-16 12:28:41.945385+03
1951	7	138	8	138	12	join_stg_payments	2026-12-16 12:28:41.945394+03
1952	7	139	8	139	12	join_stg_payments	2026-12-16 12:28:41.945401+03
1953	7	140	8	140	12	join_stg_payments	2026-12-16 12:28:41.945423+03
1954	7	141	8	141	12	join_stg_payments	2026-12-16 12:28:41.945432+03
1955	7	142	8	142	12	join_stg_payments	2026-12-16 12:28:41.94544+03
1956	7	143	8	143	12	join_stg_payments	2026-12-16 12:28:41.945448+03
1957	7	145	8	145	12	join_stg_payments	2026-12-16 12:28:41.945456+03
1958	7	146	8	146	12	join_stg_payments	2026-12-16 12:28:41.945465+03
1959	7	147	8	147	12	join_stg_payments	2026-12-16 12:28:41.945474+03
1960	7	148	8	148	12	join_stg_payments	2026-12-16 12:28:41.945481+03
1961	7	149	8	149	12	join_stg_payments	2026-12-16 12:28:41.94549+03
1962	7	150	8	150	12	join_stg_payments	2026-12-16 12:28:41.945498+03
1963	7	151	8	151	12	join_stg_payments	2026-12-16 12:28:41.945506+03
1964	7	152	8	152	12	join_stg_payments	2026-12-16 12:28:41.945514+03
1965	7	153	8	153	12	join_stg_payments	2026-12-16 12:28:41.945522+03
1966	7	154	8	154	12	join_stg_payments	2026-12-16 12:28:41.945531+03
1967	7	155	8	155	12	join_stg_payments	2026-12-16 12:28:41.945539+03
1968	7	156	8	156	12	join_stg_payments	2026-12-16 12:28:41.945547+03
1969	7	157	8	157	12	join_stg_payments	2026-12-16 12:28:41.945555+03
1970	7	158	8	158	12	join_stg_payments	2026-12-16 12:28:41.945563+03
1971	7	159	8	159	12	join_stg_payments	2026-12-16 12:28:41.945578+03
1972	7	160	8	160	12	join_stg_payments	2026-12-16 12:28:41.945587+03
1973	7	161	8	161	12	join_stg_payments	2026-12-16 12:28:41.945595+03
1974	7	163	8	163	12	join_stg_payments	2026-12-16 12:28:41.945604+03
1975	7	164	8	164	12	join_stg_payments	2026-12-16 12:28:41.945612+03
1976	7	165	8	165	12	join_stg_payments	2026-12-16 12:28:41.945619+03
1977	7	166	8	166	12	join_stg_payments	2026-12-16 12:28:41.945627+03
1978	7	167	8	167	12	join_stg_payments	2026-12-16 12:28:41.945635+03
1979	7	168	8	168	12	join_stg_payments	2026-12-16 12:28:41.945643+03
1980	7	169	8	169	12	join_stg_payments	2026-12-16 12:28:41.945651+03
1981	7	170	8	170	12	join_stg_payments	2026-12-16 12:28:41.94566+03
1982	7	171	8	171	12	join_stg_payments	2026-12-16 12:28:41.945669+03
1983	7	172	8	172	12	join_stg_payments	2026-12-16 12:28:41.945677+03
1984	7	173	8	173	12	join_stg_payments	2026-12-16 12:28:41.945685+03
1985	7	174	8	174	12	join_stg_payments	2026-12-16 12:28:41.945692+03
1986	7	175	8	175	12	join_stg_payments	2026-12-16 12:28:41.945701+03
1987	7	176	8	176	12	join_stg_payments	2026-12-16 12:28:41.945709+03
1988	7	177	8	177	12	join_stg_payments	2026-12-16 12:28:41.945718+03
1989	7	178	8	178	12	join_stg_payments	2026-12-16 12:28:41.945726+03
1990	7	179	8	179	12	join_stg_payments	2026-12-16 12:28:41.945759+03
1991	5	8	8	1	12	join_stg_customers	2026-12-16 12:28:41.948003+03
1992	5	15	8	2	12	join_stg_customers	2026-12-16 12:28:41.948036+03
1993	5	22	8	3	12	join_stg_customers	2026-12-16 12:28:41.948047+03
1994	5	29	8	4	12	join_stg_customers	2026-12-16 12:28:41.948056+03
1995	5	36	8	5	12	join_stg_customers	2026-12-16 12:28:41.948064+03
1996	5	43	8	6	12	join_stg_customers	2026-12-16 12:28:41.948075+03
1997	5	50	8	7	12	join_stg_customers	2026-12-16 12:28:41.948083+03
1998	5	57	8	8	12	join_stg_customers	2026-12-16 12:28:41.948091+03
1999	5	4	8	9	12	join_stg_customers	2026-12-16 12:28:41.948099+03
2000	5	11	8	10	12	join_stg_customers	2026-12-16 12:28:41.948107+03
2001	5	18	8	11	12	join_stg_customers	2026-12-16 12:28:41.948116+03
2002	5	25	8	12	12	join_stg_customers	2026-12-16 12:28:41.948125+03
2003	5	32	8	13	12	join_stg_customers	2026-12-16 12:28:41.948133+03
2004	5	39	8	14	12	join_stg_customers	2026-12-16 12:28:41.948143+03
2005	5	46	8	15	12	join_stg_customers	2026-12-16 12:28:41.948152+03
2006	5	53	8	16	12	join_stg_customers	2026-12-16 12:28:41.94816+03
2007	5	60	8	17	12	join_stg_customers	2026-12-16 12:28:41.948168+03
2008	5	14	8	19	12	join_stg_customers	2026-12-16 12:28:41.948177+03
2009	5	21	8	20	12	join_stg_customers	2026-12-16 12:28:41.948185+03
2010	5	28	8	21	12	join_stg_customers	2026-12-16 12:28:41.948194+03
2011	5	35	8	22	12	join_stg_customers	2026-12-16 12:28:41.948202+03
2012	5	42	8	23	12	join_stg_customers	2026-12-16 12:28:41.948212+03
2013	5	49	8	24	12	join_stg_customers	2026-12-16 12:28:41.94822+03
2014	5	56	8	25	12	join_stg_customers	2026-12-16 12:28:41.948228+03
2015	5	3	8	26	12	join_stg_customers	2026-12-16 12:28:41.948236+03
2016	5	10	8	27	12	join_stg_customers	2026-12-16 12:28:41.948244+03
2017	5	17	8	28	12	join_stg_customers	2026-12-16 12:28:41.948253+03
2018	5	24	8	29	12	join_stg_customers	2026-12-16 12:28:41.948261+03
2019	5	31	8	30	12	join_stg_customers	2026-12-16 12:28:41.948269+03
2020	5	38	8	31	12	join_stg_customers	2026-12-16 12:28:41.948278+03
2021	5	45	8	32	12	join_stg_customers	2026-12-16 12:28:41.948286+03
2022	5	52	8	33	12	join_stg_customers	2026-12-16 12:28:41.948294+03
2023	5	59	8	34	12	join_stg_customers	2026-12-16 12:28:41.948303+03
2024	5	6	8	35	12	join_stg_customers	2026-12-16 12:28:41.948311+03
2025	5	20	8	37	12	join_stg_customers	2026-12-16 12:28:41.948319+03
2026	5	27	8	38	12	join_stg_customers	2026-12-16 12:28:41.948328+03
2027	5	34	8	39	12	join_stg_customers	2026-12-16 12:28:41.948336+03
2028	5	41	8	40	12	join_stg_customers	2026-12-16 12:28:41.948345+03
2029	5	48	8	41	12	join_stg_customers	2026-12-16 12:28:41.948353+03
2030	5	55	8	42	12	join_stg_customers	2026-12-16 12:28:41.948361+03
2031	5	2	8	43	12	join_stg_customers	2026-12-16 12:28:41.948369+03
2032	5	9	8	44	12	join_stg_customers	2026-12-16 12:28:41.948378+03
2033	5	16	8	45	12	join_stg_customers	2026-12-16 12:28:41.948386+03
2034	5	23	8	46	12	join_stg_customers	2026-12-16 12:28:41.948395+03
2035	5	30	8	47	12	join_stg_customers	2026-12-16 12:28:41.948403+03
2036	5	37	8	48	12	join_stg_customers	2026-12-16 12:28:41.948411+03
2037	5	44	8	49	12	join_stg_customers	2026-12-16 12:28:41.94843+03
2038	5	51	8	50	12	join_stg_customers	2026-12-16 12:28:41.948438+03
2039	5	58	8	51	12	join_stg_customers	2026-12-16 12:28:41.948446+03
2040	5	5	8	52	12	join_stg_customers	2026-12-16 12:28:41.948453+03
2041	5	12	8	53	12	join_stg_customers	2026-12-16 12:28:41.948482+03
2042	5	26	8	55	12	join_stg_customers	2026-12-16 12:28:41.948492+03
2043	5	33	8	56	12	join_stg_customers	2026-12-16 12:28:41.9485+03
2044	5	40	8	57	12	join_stg_customers	2026-12-16 12:28:41.948509+03
2045	5	47	8	58	12	join_stg_customers	2026-12-16 12:28:41.948517+03
2046	5	54	8	59	12	join_stg_customers	2026-12-16 12:28:41.948525+03
2047	5	1	8	60	12	join_stg_customers	2026-12-16 12:28:41.948533+03
2048	5	8	8	61	12	join_stg_customers	2026-12-16 12:28:41.948541+03
2049	5	15	8	62	12	join_stg_customers	2026-12-16 12:28:41.948549+03
2050	5	22	8	63	12	join_stg_customers	2026-12-16 12:28:41.948557+03
2051	5	29	8	64	12	join_stg_customers	2026-12-16 12:28:41.948565+03
2052	5	36	8	65	12	join_stg_customers	2026-12-16 12:28:41.948574+03
2053	5	43	8	66	12	join_stg_customers	2026-12-16 12:28:41.948582+03
2054	5	50	8	67	12	join_stg_customers	2026-12-16 12:28:41.948591+03
2055	5	57	8	68	12	join_stg_customers	2026-12-16 12:28:41.948599+03
2056	5	4	8	69	12	join_stg_customers	2026-12-16 12:28:41.948607+03
2057	5	11	8	70	12	join_stg_customers	2026-12-16 12:28:41.948615+03
2058	5	18	8	71	12	join_stg_customers	2026-12-16 12:28:41.948623+03
2059	5	32	8	73	12	join_stg_customers	2026-12-16 12:28:41.948642+03
2060	5	39	8	74	12	join_stg_customers	2026-12-16 12:28:41.94865+03
2061	5	46	8	75	12	join_stg_customers	2026-12-16 12:28:41.948658+03
2062	5	53	8	76	12	join_stg_customers	2026-12-16 12:28:41.948666+03
2063	5	60	8	77	12	join_stg_customers	2026-12-16 12:28:41.948674+03
2064	5	7	8	78	12	join_stg_customers	2026-12-16 12:28:41.948682+03
2065	5	14	8	79	12	join_stg_customers	2026-12-16 12:28:41.94869+03
2066	5	21	8	80	12	join_stg_customers	2026-12-16 12:28:41.948698+03
2067	5	28	8	81	12	join_stg_customers	2026-12-16 12:28:41.948707+03
2068	5	35	8	82	12	join_stg_customers	2026-12-16 12:28:41.948716+03
2069	5	42	8	83	12	join_stg_customers	2026-12-16 12:28:41.948723+03
2070	5	49	8	84	12	join_stg_customers	2026-12-16 12:28:41.948731+03
2071	5	56	8	85	12	join_stg_customers	2026-12-16 12:28:41.948739+03
2072	5	3	8	86	12	join_stg_customers	2026-12-16 12:28:41.948747+03
2073	5	10	8	87	12	join_stg_customers	2026-12-16 12:28:41.948757+03
2074	5	17	8	88	12	join_stg_customers	2026-12-16 12:28:41.948765+03
2075	5	24	8	89	12	join_stg_customers	2026-12-16 12:28:41.948774+03
2076	5	38	8	91	12	join_stg_customers	2026-12-16 12:28:41.948782+03
2077	5	45	8	92	12	join_stg_customers	2026-12-16 12:28:41.94879+03
2078	5	52	8	93	12	join_stg_customers	2026-12-16 12:28:41.948798+03
2079	5	59	8	94	12	join_stg_customers	2026-12-16 12:28:41.948806+03
2080	5	6	8	95	12	join_stg_customers	2026-12-16 12:28:41.948814+03
2081	5	13	8	96	12	join_stg_customers	2026-12-16 12:28:41.948822+03
2082	5	20	8	97	12	join_stg_customers	2026-12-16 12:28:41.94883+03
2083	5	27	8	98	12	join_stg_customers	2026-12-16 12:28:41.948848+03
2084	5	34	8	99	12	join_stg_customers	2026-12-16 12:28:41.948856+03
2085	5	41	8	100	12	join_stg_customers	2026-12-16 12:28:41.948864+03
2086	5	48	8	101	12	join_stg_customers	2026-12-16 12:28:41.948873+03
2087	5	55	8	102	12	join_stg_customers	2026-12-16 12:28:41.948881+03
2088	5	2	8	103	12	join_stg_customers	2026-12-16 12:28:41.948889+03
2089	5	9	8	104	12	join_stg_customers	2026-12-16 12:28:41.948898+03
2090	5	16	8	105	12	join_stg_customers	2026-12-16 12:28:41.948906+03
2091	5	23	8	106	12	join_stg_customers	2026-12-16 12:28:41.948916+03
2092	5	30	8	107	12	join_stg_customers	2026-12-16 12:28:41.948924+03
2093	5	44	8	109	12	join_stg_customers	2026-12-16 12:28:41.948932+03
2094	5	51	8	110	12	join_stg_customers	2026-12-16 12:28:41.94894+03
2095	5	58	8	111	12	join_stg_customers	2026-12-16 12:28:41.948948+03
2096	5	5	8	112	12	join_stg_customers	2026-12-16 12:28:41.948957+03
2097	5	12	8	113	12	join_stg_customers	2026-12-16 12:28:41.948965+03
2098	5	19	8	114	12	join_stg_customers	2026-12-16 12:28:41.948973+03
2099	5	26	8	115	12	join_stg_customers	2026-12-16 12:28:41.94906+03
2100	5	33	8	116	12	join_stg_customers	2026-12-16 12:28:41.949072+03
2101	5	40	8	117	12	join_stg_customers	2026-12-16 12:28:41.94908+03
2102	5	47	8	118	12	join_stg_customers	2026-12-16 12:28:41.949088+03
2103	5	54	8	119	12	join_stg_customers	2026-12-16 12:28:41.949096+03
2104	5	1	8	120	12	join_stg_customers	2026-12-16 12:28:41.949104+03
2105	5	8	8	121	12	join_stg_customers	2026-12-16 12:28:41.949113+03
2106	5	15	8	122	12	join_stg_customers	2026-12-16 12:28:41.949121+03
2107	5	22	8	123	12	join_stg_customers	2026-12-16 12:28:41.94913+03
2108	5	29	8	124	12	join_stg_customers	2026-12-16 12:28:41.949139+03
2109	5	36	8	125	12	join_stg_customers	2026-12-16 12:28:41.949147+03
2110	5	50	8	127	12	join_stg_customers	2026-12-16 12:28:41.949156+03
2111	5	57	8	128	12	join_stg_customers	2026-12-16 12:28:41.949164+03
2112	5	4	8	129	12	join_stg_customers	2026-12-16 12:28:41.949173+03
2113	5	11	8	130	12	join_stg_customers	2026-12-16 12:28:41.949229+03
2114	5	18	8	131	12	join_stg_customers	2026-12-16 12:28:41.949239+03
2115	5	25	8	132	12	join_stg_customers	2026-12-16 12:28:41.949257+03
2116	5	32	8	133	12	join_stg_customers	2026-12-16 12:28:41.949267+03
2117	5	39	8	134	12	join_stg_customers	2026-12-16 12:28:41.949275+03
2118	5	46	8	135	12	join_stg_customers	2026-12-16 12:28:41.949283+03
2119	5	53	8	136	12	join_stg_customers	2026-12-16 12:28:41.949291+03
2120	5	60	8	137	12	join_stg_customers	2026-12-16 12:28:41.9493+03
2121	5	7	8	138	12	join_stg_customers	2026-12-16 12:28:41.949308+03
2122	5	14	8	139	12	join_stg_customers	2026-12-16 12:28:41.949316+03
2123	5	21	8	140	12	join_stg_customers	2026-12-16 12:28:41.949324+03
2124	5	28	8	141	12	join_stg_customers	2026-12-16 12:28:41.949334+03
2125	5	35	8	142	12	join_stg_customers	2026-12-16 12:28:41.949342+03
2126	5	42	8	143	12	join_stg_customers	2026-12-16 12:28:41.949351+03
2127	5	56	8	145	12	join_stg_customers	2026-12-16 12:28:41.949359+03
2128	5	3	8	146	12	join_stg_customers	2026-12-16 12:28:41.949368+03
2129	5	10	8	147	12	join_stg_customers	2026-12-16 12:28:41.94941+03
2130	5	17	8	148	12	join_stg_customers	2026-12-16 12:28:41.949419+03
2131	5	24	8	149	12	join_stg_customers	2026-12-16 12:28:41.949427+03
2132	5	31	8	150	12	join_stg_customers	2026-12-16 12:28:41.949437+03
2133	5	38	8	151	12	join_stg_customers	2026-12-16 12:28:41.949445+03
2134	5	45	8	152	12	join_stg_customers	2026-12-16 12:28:41.949454+03
2135	5	52	8	153	12	join_stg_customers	2026-12-16 12:28:41.94947+03
2136	5	59	8	154	12	join_stg_customers	2026-12-16 12:28:41.949478+03
2137	5	6	8	155	12	join_stg_customers	2026-12-16 12:28:41.949486+03
2138	5	13	8	156	12	join_stg_customers	2026-12-16 12:28:41.949503+03
2139	5	20	8	157	12	join_stg_customers	2026-12-16 12:28:41.949511+03
2140	5	27	8	158	12	join_stg_customers	2026-12-16 12:28:41.94952+03
2141	5	34	8	159	12	join_stg_customers	2026-12-16 12:28:41.949529+03
2142	5	41	8	160	12	join_stg_customers	2026-12-16 12:28:41.949537+03
2143	5	48	8	161	12	join_stg_customers	2026-12-16 12:28:41.949545+03
2144	5	2	8	163	12	join_stg_customers	2026-12-16 12:28:41.949553+03
2145	5	9	8	164	12	join_stg_customers	2026-12-16 12:28:41.949561+03
2146	5	16	8	165	12	join_stg_customers	2026-12-16 12:28:41.94957+03
2147	5	23	8	166	12	join_stg_customers	2026-12-16 12:28:41.949578+03
2148	5	30	8	167	12	join_stg_customers	2026-12-16 12:28:41.949595+03
2149	5	37	8	168	12	join_stg_customers	2026-12-16 12:28:41.949604+03
2150	5	44	8	169	12	join_stg_customers	2026-12-16 12:28:41.949612+03
2151	5	51	8	170	12	join_stg_customers	2026-12-16 12:28:41.94962+03
2152	5	58	8	171	12	join_stg_customers	2026-12-16 12:28:41.949628+03
2153	5	5	8	172	12	join_stg_customers	2026-12-16 12:28:41.949637+03
2154	5	12	8	173	12	join_stg_customers	2026-12-16 12:28:41.949645+03
2155	5	19	8	174	12	join_stg_customers	2026-12-16 12:28:41.949653+03
2156	5	26	8	175	12	join_stg_customers	2026-12-16 12:28:41.949663+03
2157	5	33	8	176	12	join_stg_customers	2026-12-16 12:28:41.949683+03
2158	5	40	8	177	12	join_stg_customers	2026-12-16 12:28:41.949692+03
2159	5	47	8	178	12	join_stg_customers	2026-12-16 12:28:41.9497+03
2160	5	54	8	179	12	join_stg_customers	2026-12-16 12:28:41.949708+03
2161	2	5	8	1	12	join_raw_products	2026-12-16 12:28:41.951938+03
2162	2	9	8	2	12	join_raw_products	2026-12-16 12:28:41.951967+03
2163	2	13	8	3	12	join_raw_products	2026-12-16 12:28:41.951977+03
2164	2	2	8	4	12	join_raw_products	2026-12-16 12:28:41.951987+03
2165	2	6	8	5	12	join_raw_products	2026-12-16 12:28:41.951996+03
2166	2	10	8	6	12	join_raw_products	2026-12-16 12:28:41.952004+03
2167	2	14	8	7	12	join_raw_products	2026-12-16 12:28:41.952013+03
2168	2	3	8	8	12	join_raw_products	2026-12-16 12:28:41.952021+03
2169	2	7	8	9	12	join_raw_products	2026-12-16 12:28:41.952029+03
2170	2	11	8	10	12	join_raw_products	2026-12-16 12:28:41.952038+03
2171	2	15	8	11	12	join_raw_products	2026-12-16 12:28:41.952046+03
2172	2	4	8	12	12	join_raw_products	2026-12-16 12:28:41.952056+03
2173	2	8	8	13	12	join_raw_products	2026-12-16 12:28:41.952064+03
2174	2	12	8	14	12	join_raw_products	2026-12-16 12:28:41.952073+03
2175	2	1	8	15	12	join_raw_products	2026-12-16 12:28:41.952082+03
2176	2	5	8	16	12	join_raw_products	2026-12-16 12:28:41.95209+03
2177	2	9	8	17	12	join_raw_products	2026-12-16 12:28:41.952099+03
2178	2	2	8	19	12	join_raw_products	2026-12-16 12:28:41.952107+03
2179	2	6	8	20	12	join_raw_products	2026-12-16 12:28:41.952116+03
2180	2	10	8	21	12	join_raw_products	2026-12-16 12:28:41.952126+03
2181	2	14	8	22	12	join_raw_products	2026-12-16 12:28:41.952134+03
2182	2	3	8	23	12	join_raw_products	2026-12-16 12:28:41.952142+03
2183	2	7	8	24	12	join_raw_products	2026-12-16 12:28:41.952151+03
2184	2	11	8	25	12	join_raw_products	2026-12-16 12:28:41.952159+03
2185	2	15	8	26	12	join_raw_products	2026-12-16 12:28:41.952167+03
2186	2	4	8	27	12	join_raw_products	2026-12-16 12:28:41.952176+03
2187	2	8	8	28	12	join_raw_products	2026-12-16 12:28:41.952184+03
2188	2	12	8	29	12	join_raw_products	2026-12-16 12:28:41.952194+03
2189	2	1	8	30	12	join_raw_products	2026-12-16 12:28:41.952203+03
2190	2	5	8	31	12	join_raw_products	2026-12-16 12:28:41.952211+03
2191	2	9	8	32	12	join_raw_products	2026-12-16 12:28:41.95222+03
2192	2	13	8	33	12	join_raw_products	2026-12-16 12:28:41.952228+03
2193	2	2	8	34	12	join_raw_products	2026-12-16 12:28:41.952236+03
2194	2	6	8	35	12	join_raw_products	2026-12-16 12:28:41.952245+03
2195	2	14	8	37	12	join_raw_products	2026-12-16 12:28:41.952254+03
2196	2	3	8	38	12	join_raw_products	2026-12-16 12:28:41.952263+03
2197	2	7	8	39	12	join_raw_products	2026-12-16 12:28:41.952272+03
2198	2	11	8	40	12	join_raw_products	2026-12-16 12:28:41.95228+03
2199	2	15	8	41	12	join_raw_products	2026-12-16 12:28:41.9523+03
2200	2	4	8	42	12	join_raw_products	2026-12-16 12:28:41.952308+03
2201	2	8	8	43	12	join_raw_products	2026-12-16 12:28:41.952316+03
2202	2	12	8	44	12	join_raw_products	2026-12-16 12:28:41.952324+03
2203	2	1	8	45	12	join_raw_products	2026-12-16 12:28:41.952334+03
2204	2	5	8	46	12	join_raw_products	2026-12-16 12:28:41.952343+03
2205	2	9	8	47	12	join_raw_products	2026-12-16 12:28:41.952351+03
2206	2	13	8	48	12	join_raw_products	2026-12-16 12:28:41.952359+03
2207	2	2	8	49	12	join_raw_products	2026-12-16 12:28:41.952368+03
2208	2	6	8	50	12	join_raw_products	2026-12-16 12:28:41.952376+03
2209	2	10	8	51	12	join_raw_products	2026-12-16 12:28:41.952384+03
2210	2	14	8	52	12	join_raw_products	2026-12-16 12:28:41.952393+03
2211	2	3	8	53	12	join_raw_products	2026-12-16 12:28:41.952402+03
2212	2	11	8	55	12	join_raw_products	2026-12-16 12:28:41.95241+03
2213	2	15	8	56	12	join_raw_products	2026-12-16 12:28:41.952419+03
2214	2	4	8	57	12	join_raw_products	2026-12-16 12:28:41.952427+03
2215	2	8	8	58	12	join_raw_products	2026-12-16 12:28:41.952436+03
2216	2	12	8	59	12	join_raw_products	2026-12-16 12:28:41.952444+03
2217	2	1	8	60	12	join_raw_products	2026-12-16 12:28:41.952469+03
2218	2	5	8	61	12	join_raw_products	2026-12-16 12:28:41.952478+03
2219	2	9	8	62	12	join_raw_products	2026-12-16 12:28:41.952488+03
2220	2	13	8	63	12	join_raw_products	2026-12-16 12:28:41.952497+03
2221	2	2	8	64	12	join_raw_products	2026-12-16 12:28:41.952505+03
2222	2	6	8	65	12	join_raw_products	2026-12-16 12:28:41.952514+03
2223	2	10	8	66	12	join_raw_products	2026-12-16 12:28:41.952522+03
2224	2	14	8	67	12	join_raw_products	2026-12-16 12:28:41.952531+03
2225	2	3	8	68	12	join_raw_products	2026-12-16 12:28:41.952539+03
2226	2	7	8	69	12	join_raw_products	2026-12-16 12:28:41.952547+03
2227	2	11	8	70	12	join_raw_products	2026-12-16 12:28:41.952557+03
2228	2	15	8	71	12	join_raw_products	2026-12-16 12:28:41.952565+03
2229	2	8	8	73	12	join_raw_products	2026-12-16 12:28:41.952573+03
2230	2	12	8	74	12	join_raw_products	2026-12-16 12:28:41.952581+03
2231	2	1	8	75	12	join_raw_products	2026-12-16 12:28:41.952589+03
2232	2	5	8	76	12	join_raw_products	2026-12-16 12:28:41.952598+03
2233	2	9	8	77	12	join_raw_products	2026-12-16 12:28:41.952605+03
2234	2	13	8	78	12	join_raw_products	2026-12-16 12:28:41.952622+03
2235	2	2	8	79	12	join_raw_products	2026-12-16 12:28:41.952631+03
2236	2	6	8	80	12	join_raw_products	2026-12-16 12:28:41.952639+03
2237	2	10	8	81	12	join_raw_products	2026-12-16 12:28:41.952648+03
2238	2	14	8	82	12	join_raw_products	2026-12-16 12:28:41.952658+03
2239	2	3	8	83	12	join_raw_products	2026-12-16 12:28:41.952775+03
2240	2	7	8	84	12	join_raw_products	2026-12-16 12:28:41.952787+03
2241	2	11	8	85	12	join_raw_products	2026-12-16 12:28:41.952796+03
2242	2	15	8	86	12	join_raw_products	2026-12-16 12:28:41.952807+03
2243	2	4	8	87	12	join_raw_products	2026-12-16 12:28:41.95283+03
2244	2	8	8	88	12	join_raw_products	2026-12-16 12:28:41.952839+03
2245	2	12	8	89	12	join_raw_products	2026-12-16 12:28:41.952848+03
2246	2	5	8	91	12	join_raw_products	2026-12-16 12:28:41.952857+03
2247	2	9	8	92	12	join_raw_products	2026-12-16 12:28:41.952867+03
2248	2	13	8	93	12	join_raw_products	2026-12-16 12:28:41.952875+03
2249	2	2	8	94	12	join_raw_products	2026-12-16 12:28:41.952883+03
2250	2	6	8	95	12	join_raw_products	2026-12-16 12:28:41.952892+03
2251	2	10	8	96	12	join_raw_products	2026-12-16 12:28:41.952954+03
2252	2	14	8	97	12	join_raw_products	2026-12-16 12:28:41.952964+03
2253	2	3	8	98	12	join_raw_products	2026-12-16 12:28:41.952972+03
2254	2	7	8	99	12	join_raw_products	2026-12-16 12:28:41.952981+03
2255	2	11	8	100	12	join_raw_products	2026-12-16 12:28:41.952989+03
2256	2	15	8	101	12	join_raw_products	2026-12-16 12:28:41.952998+03
2257	2	4	8	102	12	join_raw_products	2026-12-16 12:28:41.953006+03
2258	2	8	8	103	12	join_raw_products	2026-12-16 12:28:41.953016+03
2259	2	12	8	104	12	join_raw_products	2026-12-16 12:28:41.953032+03
2260	2	1	8	105	12	join_raw_products	2026-12-16 12:28:41.953041+03
2261	2	5	8	106	12	join_raw_products	2026-12-16 12:28:41.953049+03
2262	2	9	8	107	12	join_raw_products	2026-12-16 12:28:41.953058+03
2263	2	2	8	109	12	join_raw_products	2026-12-16 12:28:41.953066+03
2264	2	6	8	110	12	join_raw_products	2026-12-16 12:28:41.953074+03
2265	2	10	8	111	12	join_raw_products	2026-12-16 12:28:41.953083+03
2266	2	14	8	112	12	join_raw_products	2026-12-16 12:28:41.953135+03
2267	2	3	8	113	12	join_raw_products	2026-12-16 12:28:41.953147+03
2268	2	7	8	114	12	join_raw_products	2026-12-16 12:28:41.953155+03
2269	2	11	8	115	12	join_raw_products	2026-12-16 12:28:41.953164+03
2270	2	15	8	116	12	join_raw_products	2026-12-16 12:28:41.953172+03
2271	2	4	8	117	12	join_raw_products	2026-12-16 12:28:41.953191+03
2272	2	8	8	118	12	join_raw_products	2026-12-16 12:28:41.953202+03
2273	2	12	8	119	12	join_raw_products	2026-12-16 12:28:41.953211+03
2274	2	1	8	120	12	join_raw_products	2026-12-16 12:28:41.953221+03
2275	2	5	8	121	12	join_raw_products	2026-12-16 12:28:41.953239+03
2276	2	9	8	122	12	join_raw_products	2026-12-16 12:28:41.953248+03
2277	2	13	8	123	12	join_raw_products	2026-12-16 12:28:41.953257+03
2278	2	2	8	124	12	join_raw_products	2026-12-16 12:28:41.953266+03
2279	2	6	8	125	12	join_raw_products	2026-12-16 12:28:41.953276+03
2280	2	14	8	127	12	join_raw_products	2026-12-16 12:28:41.953285+03
2281	2	3	8	128	12	join_raw_products	2026-12-16 12:28:41.9533+03
2282	2	7	8	129	12	join_raw_products	2026-12-16 12:28:41.953309+03
2283	2	11	8	130	12	join_raw_products	2026-12-16 12:28:41.953319+03
2284	2	15	8	131	12	join_raw_products	2026-12-16 12:28:41.953329+03
2285	2	4	8	132	12	join_raw_products	2026-12-16 12:28:41.953338+03
2286	2	8	8	133	12	join_raw_products	2026-12-16 12:28:41.953351+03
2287	2	12	8	134	12	join_raw_products	2026-12-16 12:28:41.95336+03
2288	2	1	8	135	12	join_raw_products	2026-12-16 12:28:41.953384+03
2289	2	5	8	136	12	join_raw_products	2026-12-16 12:28:41.953402+03
2290	2	9	8	137	12	join_raw_products	2026-12-16 12:28:41.953412+03
2291	2	13	8	138	12	join_raw_products	2026-12-16 12:28:41.953421+03
2292	2	2	8	139	12	join_raw_products	2026-12-16 12:28:41.953434+03
2293	2	6	8	140	12	join_raw_products	2026-12-16 12:28:41.953443+03
2294	2	10	8	141	12	join_raw_products	2026-12-16 12:28:41.953452+03
2295	2	14	8	142	12	join_raw_products	2026-12-16 12:28:41.953461+03
2296	2	3	8	143	12	join_raw_products	2026-12-16 12:28:41.95347+03
2297	2	11	8	145	12	join_raw_products	2026-12-16 12:28:41.95348+03
2298	2	15	8	146	12	join_raw_products	2026-12-16 12:28:41.953509+03
2299	2	4	8	147	12	join_raw_products	2026-12-16 12:28:41.953519+03
2300	2	8	8	148	12	join_raw_products	2026-12-16 12:28:41.953528+03
2301	2	12	8	149	12	join_raw_products	2026-12-16 12:28:41.953537+03
2302	2	1	8	150	12	join_raw_products	2026-12-16 12:28:41.953547+03
2303	2	5	8	151	12	join_raw_products	2026-12-16 12:28:41.953565+03
2304	2	9	8	152	12	join_raw_products	2026-12-16 12:28:41.953574+03
2305	2	13	8	153	12	join_raw_products	2026-12-16 12:28:41.953608+03
2306	2	2	8	154	12	join_raw_products	2026-12-16 12:28:41.953624+03
2307	2	6	8	155	12	join_raw_products	2026-12-16 12:28:41.953634+03
2308	2	10	8	156	12	join_raw_products	2026-12-16 12:28:41.953651+03
2309	2	14	8	157	12	join_raw_products	2026-12-16 12:28:41.953667+03
2310	2	3	8	158	12	join_raw_products	2026-12-16 12:28:41.953752+03
2311	2	7	8	159	12	join_raw_products	2026-12-16 12:28:41.953765+03
2312	2	11	8	160	12	join_raw_products	2026-12-16 12:28:41.953775+03
2313	2	15	8	161	12	join_raw_products	2026-12-16 12:28:41.953789+03
2314	2	8	8	163	12	join_raw_products	2026-12-16 12:28:41.953802+03
2315	2	12	8	164	12	join_raw_products	2026-12-16 12:28:41.953822+03
2316	2	1	8	165	12	join_raw_products	2026-12-16 12:28:41.953838+03
2317	2	5	8	166	12	join_raw_products	2026-12-16 12:28:41.953854+03
2318	2	9	8	167	12	join_raw_products	2026-12-16 12:28:41.953874+03
2319	2	13	8	168	12	join_raw_products	2026-12-16 12:28:41.953892+03
2320	2	2	8	169	12	join_raw_products	2026-12-16 12:28:41.953924+03
2321	2	6	8	170	12	join_raw_products	2026-12-16 12:28:41.953934+03
2322	2	10	8	171	12	join_raw_products	2026-12-16 12:28:41.953945+03
2323	2	14	8	172	12	join_raw_products	2026-12-16 12:28:41.953955+03
2324	2	3	8	173	12	join_raw_products	2026-12-16 12:28:41.953964+03
2325	2	7	8	174	12	join_raw_products	2026-12-16 12:28:41.953974+03
2326	2	11	8	175	12	join_raw_products	2026-12-16 12:28:41.953985+03
2327	2	15	8	176	12	join_raw_products	2026-12-16 12:28:41.953995+03
2328	2	4	8	177	12	join_raw_products	2026-12-16 12:28:41.954004+03
2329	2	8	8	178	12	join_raw_products	2026-12-16 12:28:41.954013+03
2330	2	12	8	179	12	join_raw_products	2026-12-16 12:28:41.954022+03
2331	8	1	9	2026-12-02:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.958988+03
2332	8	2	9	2026-12-03:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959042+03
2333	8	3	9	2026-12-04:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959054+03
2334	8	4	9	2026-12-05:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959068+03
2335	8	5	9	2026-12-06:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959077+03
2336	8	6	9	2026-12-07:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959086+03
2337	8	7	9	2026-12-08:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959096+03
2338	8	8	9	2026-12-09:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959106+03
2339	8	9	9	2026-12-10:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959114+03
2340	8	10	9	2026-12-01:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959123+03
2341	8	11	9	2026-12-02:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959134+03
2342	8	12	9	2026-12-03:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959143+03
2343	8	13	9	2026-12-04:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959152+03
2344	8	14	9	2026-12-05:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959161+03
2345	8	15	9	2026-12-06:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959169+03
2346	8	16	9	2026-12-07:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959178+03
2347	8	17	9	2026-12-08:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959187+03
2348	8	19	9	2026-12-10:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959197+03
2349	8	20	9	2026-12-01:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959205+03
2350	8	21	9	2026-12-02:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959214+03
2351	8	22	9	2026-12-03:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959223+03
2352	8	23	9	2026-12-04:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959231+03
2353	8	24	9	2026-12-05:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.95924+03
2354	8	25	9	2026-12-06:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959248+03
2355	8	26	9	2026-12-07:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959258+03
2356	8	27	9	2026-12-08:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959267+03
2357	8	28	9	2026-12-09:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959275+03
2358	8	29	9	2026-12-10:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959284+03
2359	8	30	9	2026-12-01:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959292+03
2360	8	31	9	2026-12-02:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959301+03
2361	8	32	9	2026-12-03:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.95931+03
2362	8	33	9	2026-12-04:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959319+03
2363	8	34	9	2026-12-05:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959327+03
2364	8	35	9	2026-12-06:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959336+03
2365	8	37	9	2026-12-08:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959477+03
2366	8	38	9	2026-12-09:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.95949+03
2367	8	39	9	2026-12-10:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959499+03
2368	8	40	9	2026-12-01:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959508+03
2369	8	41	9	2026-12-02:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959516+03
2370	8	42	9	2026-12-03:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959526+03
2371	8	43	9	2026-12-04:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959535+03
2372	8	44	9	2026-12-05:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959543+03
2373	8	45	9	2026-12-06:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959552+03
2374	8	46	9	2026-12-07:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.95956+03
2375	8	47	9	2026-12-08:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959569+03
2376	8	48	9	2026-12-09:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959581+03
2377	8	49	9	2026-12-10:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959591+03
2378	8	50	9	2026-12-01:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959599+03
2379	8	51	9	2026-12-02:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959626+03
2380	8	52	9	2026-12-03:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959635+03
2381	8	53	9	2026-12-04:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959644+03
2382	8	55	9	2026-12-06:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959654+03
2383	8	56	9	2026-12-07:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959663+03
2384	8	57	9	2026-12-08:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959673+03
2385	8	58	9	2026-12-09:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959681+03
2386	8	59	9	2026-12-10:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.95969+03
2387	8	60	9	2026-12-01:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959698+03
2388	8	61	9	2026-12-02:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959707+03
2389	8	62	9	2026-12-03:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959715+03
2390	8	63	9	2026-12-04:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959724+03
2391	8	64	9	2026-12-05:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959733+03
2392	8	65	9	2026-12-06:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959742+03
2393	8	66	9	2026-12-07:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.95975+03
2394	8	67	9	2026-12-08:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959759+03
2395	8	68	9	2026-12-09:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959767+03
2396	8	69	9	2026-12-10:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959776+03
2397	8	70	9	2026-12-01:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959785+03
2398	8	71	9	2026-12-02:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959794+03
2399	8	73	9	2026-12-04:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959803+03
2400	8	74	9	2026-12-05:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959812+03
2401	8	75	9	2026-12-06:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959821+03
2402	8	76	9	2026-12-07:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959829+03
2403	8	77	9	2026-12-08:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959838+03
2404	8	78	9	2026-12-09:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959846+03
2405	8	79	9	2026-12-10:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.959859+03
2406	8	80	9	2026-12-01:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959873+03
2407	8	81	9	2026-12-02:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959888+03
2408	8	82	9	2026-12-03:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959904+03
2409	8	83	9	2026-12-04:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.95993+03
2410	8	84	9	2026-12-05:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.95994+03
2411	8	85	9	2026-12-06:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.95995+03
2412	8	86	9	2026-12-07:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.959959+03
2413	8	87	9	2026-12-08:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.95997+03
2414	8	88	9	2026-12-09:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.959979+03
2415	8	89	9	2026-12-10:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.959988+03
2416	8	91	9	2026-12-02:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.959996+03
2417	8	92	9	2026-12-03:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960004+03
2418	8	93	9	2026-12-04:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960013+03
2419	8	94	9	2026-12-05:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960021+03
2420	8	95	9	2026-12-06:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.96003+03
2421	8	96	9	2026-12-07:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960048+03
2422	8	97	9	2026-12-08:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960056+03
2423	8	98	9	2026-12-09:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960065+03
2424	8	99	9	2026-12-10:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960073+03
2425	8	100	9	2026-12-01:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960082+03
2426	8	101	9	2026-12-02:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960094+03
2427	8	102	9	2026-12-03:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960104+03
2428	8	103	9	2026-12-04:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960114+03
2429	8	104	9	2026-12-05:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960124+03
2430	8	105	9	2026-12-06:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960133+03
2431	8	106	9	2026-12-07:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960142+03
2432	8	107	9	2026-12-08:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960152+03
2433	8	109	9	2026-12-10:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960162+03
2434	8	110	9	2026-12-01:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960171+03
2435	8	111	9	2026-12-02:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.96018+03
2436	8	112	9	2026-12-03:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960194+03
2437	8	113	9	2026-12-04:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960212+03
2438	8	114	9	2026-12-05:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960227+03
2439	8	115	9	2026-12-06:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960237+03
2440	8	116	9	2026-12-07:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960247+03
2441	8	117	9	2026-12-08:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960258+03
2442	8	118	9	2026-12-09:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960267+03
2443	8	119	9	2026-12-10:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960278+03
2444	8	120	9	2026-12-01:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960288+03
2445	8	121	9	2026-12-02:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960298+03
2446	8	122	9	2026-12-03:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960307+03
2447	8	123	9	2026-12-04:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.96034+03
2448	8	124	9	2026-12-05:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960351+03
2449	8	125	9	2026-12-06:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960361+03
2450	8	127	9	2026-12-08:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.96037+03
2451	8	128	9	2026-12-09:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960379+03
2452	8	129	9	2026-12-10:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960388+03
2453	8	130	9	2026-12-01:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960398+03
2454	8	131	9	2026-12-02:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960496+03
2455	8	132	9	2026-12-03:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960509+03
2456	8	133	9	2026-12-04:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.96052+03
2457	8	134	9	2026-12-05:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.96053+03
2458	8	135	9	2026-12-06:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960539+03
2459	8	136	9	2026-12-07:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960548+03
2460	8	137	9	2026-12-08:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960557+03
2461	8	138	9	2026-12-09:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960569+03
2462	8	139	9	2026-12-10:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960598+03
2463	8	140	9	2026-12-01:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960615+03
2464	8	141	9	2026-12-02:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960625+03
2465	8	142	9	2026-12-03:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960634+03
2466	8	143	9	2026-12-04:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960644+03
2467	8	145	9	2026-12-06:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960653+03
2468	8	146	9	2026-12-07:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960663+03
2469	8	147	9	2026-12-08:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960672+03
2470	8	148	9	2026-12-09:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960683+03
2471	8	149	9	2026-12-10:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960692+03
2472	8	150	9	2026-12-01:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960702+03
2473	8	151	9	2026-12-02:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960712+03
2474	8	152	9	2026-12-03:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960721+03
2475	8	153	9	2026-12-04:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960738+03
2476	8	154	9	2026-12-05:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960746+03
2477	8	155	9	2026-12-06:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960756+03
2478	8	156	9	2026-12-07:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960765+03
2479	8	157	9	2026-12-08:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960776+03
2480	8	158	9	2026-12-09:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960784+03
2481	8	159	9	2026-12-10:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960793+03
2482	8	160	9	2026-12-01:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960802+03
2483	8	161	9	2026-12-02:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960812+03
2484	8	163	9	2026-12-04:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960823+03
2485	8	164	9	2026-12-05:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960851+03
2486	8	165	9	2026-12-06:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.96086+03
2487	8	166	9	2026-12-07:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.96087+03
2488	8	167	9	2026-12-08:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.96088+03
2489	8	168	9	2026-12-09:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960889+03
2490	8	169	9	2026-12-10:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.9609+03
2491	8	170	9	2026-12-01:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960909+03
2492	8	171	9	2026-12-02:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960917+03
2493	8	172	9	2026-12-03:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960926+03
2494	8	173	9	2026-12-04:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.960935+03
2495	8	174	9	2026-12-05:Audio	13	agg_daily_category_revenue	2026-12-16 12:28:41.960943+03
2496	8	175	9	2026-12-06:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.960952+03
2497	8	176	9	2026-12-07:Accessories	13	agg_daily_category_revenue	2026-12-16 12:28:41.960964+03
2498	8	177	9	2026-12-08:Electronics	13	agg_daily_category_revenue	2026-12-16 12:28:41.96098+03
2499	8	178	9	2026-12-09:Home	13	agg_daily_category_revenue	2026-12-16 12:28:41.960994+03
2500	8	179	9	2026-12-10:Books	13	agg_daily_category_revenue	2026-12-16 12:28:41.961005+03
2501	1	1	5	1	16	mask_pii_customer	2026-12-16 12:28:42.037924+03
2502	1	2	5	2	16	mask_pii_customer	2026-12-16 12:28:42.038008+03
2503	1	3	5	3	16	mask_pii_customer	2026-12-16 12:28:42.038027+03
2504	1	4	5	4	16	mask_pii_customer	2026-12-16 12:28:42.038044+03
2505	1	5	5	5	16	mask_pii_customer	2026-12-16 12:28:42.038059+03
2506	1	6	5	6	16	mask_pii_customer	2026-12-16 12:28:42.038078+03
2507	1	7	5	7	16	mask_pii_customer	2026-12-16 12:28:42.038097+03
2508	1	8	5	8	16	mask_pii_customer	2026-12-16 12:28:42.038112+03
2509	1	9	5	9	16	mask_pii_customer	2026-12-16 12:28:42.038134+03
2510	1	10	5	10	16	mask_pii_customer	2026-12-16 12:28:42.038151+03
2511	1	12	5	12	16	mask_pii_customer	2026-12-16 12:28:42.038181+03
2512	1	13	5	13	16	mask_pii_customer	2026-12-16 12:28:42.038199+03
2513	1	14	5	14	16	mask_pii_customer	2026-12-16 12:28:42.038221+03
2514	1	15	5	15	16	mask_pii_customer	2026-12-16 12:28:42.03824+03
2515	1	16	5	16	16	mask_pii_customer	2026-12-16 12:28:42.038258+03
2516	1	17	5	17	16	mask_pii_customer	2026-12-16 12:28:42.038273+03
2517	1	18	5	18	16	mask_pii_customer	2026-12-16 12:28:42.038308+03
2518	1	19	5	19	16	mask_pii_customer	2026-12-16 12:28:42.038331+03
2519	1	20	5	20	16	mask_pii_customer	2026-12-16 12:28:42.038416+03
2520	1	21	5	21	16	mask_pii_customer	2026-12-16 12:28:42.038435+03
2521	1	22	5	22	16	mask_pii_customer	2026-12-16 12:28:42.038451+03
2522	1	23	5	23	16	mask_pii_customer	2026-12-16 12:28:42.038467+03
2523	1	24	5	24	16	mask_pii_customer	2026-12-16 12:28:42.038488+03
2524	1	25	5	25	16	mask_pii_customer	2026-12-16 12:28:42.038517+03
2525	1	26	5	26	16	mask_pii_customer	2026-12-16 12:28:42.038533+03
2526	1	27	5	27	16	mask_pii_customer	2026-12-16 12:28:42.038549+03
2527	1	28	5	28	16	mask_pii_customer	2026-12-16 12:28:42.038565+03
2528	1	29	5	29	16	mask_pii_customer	2026-12-16 12:28:42.038584+03
2529	1	30	5	30	16	mask_pii_customer	2026-12-16 12:28:42.038602+03
2530	1	31	5	31	16	mask_pii_customer	2026-12-16 12:28:42.038632+03
2531	1	32	5	32	16	mask_pii_customer	2026-12-16 12:28:42.038649+03
2532	1	33	5	33	16	mask_pii_customer	2026-12-16 12:28:42.038664+03
2533	1	34	5	34	16	mask_pii_customer	2026-12-16 12:28:42.03868+03
2534	1	35	5	35	16	mask_pii_customer	2026-12-16 12:28:42.038695+03
2535	1	36	5	36	16	mask_pii_customer	2026-12-16 12:28:42.038721+03
2536	1	37	5	37	16	mask_pii_customer	2026-12-16 12:28:42.03875+03
2537	1	38	5	38	16	mask_pii_customer	2026-12-16 12:28:42.038766+03
2538	1	39	5	39	16	mask_pii_customer	2026-12-16 12:28:42.038781+03
2539	1	40	5	40	16	mask_pii_customer	2026-12-16 12:28:42.038798+03
2540	1	41	5	41	16	mask_pii_customer	2026-12-16 12:28:42.038813+03
2541	1	42	5	42	16	mask_pii_customer	2026-12-16 12:28:42.038832+03
2542	1	43	5	43	16	mask_pii_customer	2026-12-16 12:28:42.03885+03
2543	1	44	5	44	16	mask_pii_customer	2026-12-16 12:28:42.038866+03
2544	1	45	5	45	16	mask_pii_customer	2026-12-16 12:28:42.038895+03
2545	1	46	5	46	16	mask_pii_customer	2026-12-16 12:28:42.038911+03
2546	1	47	5	47	16	mask_pii_customer	2026-12-16 12:28:42.038926+03
2547	1	48	5	48	16	mask_pii_customer	2026-12-16 12:28:42.038946+03
2548	1	49	5	49	16	mask_pii_customer	2026-12-16 12:28:42.038962+03
2549	1	50	5	50	16	mask_pii_customer	2026-12-16 12:28:42.038978+03
2550	1	51	5	51	16	mask_pii_customer	2026-12-16 12:28:42.038996+03
2551	1	52	5	52	16	mask_pii_customer	2026-12-16 12:28:42.039011+03
2552	1	53	5	53	16	mask_pii_customer	2026-12-16 12:28:42.039028+03
2553	1	54	5	54	16	mask_pii_customer	2026-12-16 12:28:42.039043+03
2554	1	55	5	55	16	mask_pii_customer	2026-12-16 12:28:42.039059+03
2555	1	56	5	56	16	mask_pii_customer	2026-12-16 12:28:42.039088+03
2556	1	57	5	57	16	mask_pii_customer	2026-12-16 12:28:42.039103+03
2557	1	58	5	58	16	mask_pii_customer	2026-12-16 12:28:42.039118+03
2558	1	59	5	59	16	mask_pii_customer	2026-12-16 12:28:42.039132+03
2559	1	60	5	60	16	mask_pii_customer	2026-12-16 12:28:42.039149+03
2560	1	11	5	11	16	mask_pii_customer	2026-12-16 12:28:42.039166+03
2561	3	1	6	1	17	filter_active_orders	2026-12-16 12:28:42.050368+03
2562	3	2	6	2	17	filter_active_orders	2026-12-16 12:28:42.050423+03
2563	3	3	6	3	17	filter_active_orders	2026-12-16 12:28:42.050436+03
2564	3	4	6	4	17	filter_active_orders	2026-12-16 12:28:42.050451+03
2565	3	5	6	5	17	filter_active_orders	2026-12-16 12:28:42.050462+03
2566	3	6	6	6	17	filter_active_orders	2026-12-16 12:28:42.050477+03
2567	3	7	6	7	17	filter_active_orders	2026-12-16 12:28:42.050497+03
2568	3	8	6	8	17	filter_active_orders	2026-12-16 12:28:42.050508+03
2569	3	9	6	9	17	filter_active_orders	2026-12-16 12:28:42.050692+03
2570	3	10	6	10	17	filter_active_orders	2026-12-16 12:28:42.050724+03
2571	3	11	6	11	17	filter_active_orders	2026-12-16 12:28:42.050741+03
2572	3	12	6	12	17	filter_active_orders	2026-12-16 12:28:42.050752+03
2573	3	13	6	13	17	filter_active_orders	2026-12-16 12:28:42.050764+03
2574	3	14	6	14	17	filter_active_orders	2026-12-16 12:28:42.050784+03
2575	3	15	6	15	17	filter_active_orders	2026-12-16 12:28:42.050799+03
2576	3	16	6	16	17	filter_active_orders	2026-12-16 12:28:42.050809+03
2577	3	17	6	17	17	filter_active_orders	2026-12-16 12:28:42.050818+03
2578	3	19	6	19	17	filter_active_orders	2026-12-16 12:28:42.050827+03
2579	3	20	6	20	17	filter_active_orders	2026-12-16 12:28:42.050837+03
2580	3	21	6	21	17	filter_active_orders	2026-12-16 12:28:42.050846+03
2581	3	22	6	22	17	filter_active_orders	2026-12-16 12:28:42.050856+03
2582	3	23	6	23	17	filter_active_orders	2026-12-16 12:28:42.050866+03
2583	3	24	6	24	17	filter_active_orders	2026-12-16 12:28:42.050875+03
2584	3	25	6	25	17	filter_active_orders	2026-12-16 12:28:42.050885+03
2585	3	26	6	26	17	filter_active_orders	2026-12-16 12:28:42.050898+03
2586	3	27	6	27	17	filter_active_orders	2026-12-16 12:28:42.050913+03
2587	3	28	6	28	17	filter_active_orders	2026-12-16 12:28:42.050925+03
2588	3	29	6	29	17	filter_active_orders	2026-12-16 12:28:42.050934+03
2589	3	30	6	30	17	filter_active_orders	2026-12-16 12:28:42.050945+03
2590	3	31	6	31	17	filter_active_orders	2026-12-16 12:28:42.050954+03
2591	3	32	6	32	17	filter_active_orders	2026-12-16 12:28:42.050964+03
2592	3	33	6	33	17	filter_active_orders	2026-12-16 12:28:42.050973+03
2593	3	34	6	34	17	filter_active_orders	2026-12-16 12:28:42.050983+03
2594	3	35	6	35	17	filter_active_orders	2026-12-16 12:28:42.050992+03
2595	3	37	6	37	17	filter_active_orders	2026-12-16 12:28:42.051002+03
2596	3	38	6	38	17	filter_active_orders	2026-12-16 12:28:42.051011+03
2597	3	39	6	39	17	filter_active_orders	2026-12-16 12:28:42.051021+03
2598	3	40	6	40	17	filter_active_orders	2026-12-16 12:28:42.051035+03
2599	3	41	6	41	17	filter_active_orders	2026-12-16 12:28:42.05105+03
2600	3	42	6	42	17	filter_active_orders	2026-12-16 12:28:42.05106+03
2601	3	43	6	43	17	filter_active_orders	2026-12-16 12:28:42.051069+03
2602	3	44	6	44	17	filter_active_orders	2026-12-16 12:28:42.051078+03
2603	3	45	6	45	17	filter_active_orders	2026-12-16 12:28:42.051087+03
2604	3	46	6	46	17	filter_active_orders	2026-12-16 12:28:42.051096+03
2605	3	47	6	47	17	filter_active_orders	2026-12-16 12:28:42.05123+03
2606	3	48	6	48	17	filter_active_orders	2026-12-16 12:28:42.051248+03
2607	3	49	6	49	17	filter_active_orders	2026-12-16 12:28:42.051289+03
2608	3	50	6	50	17	filter_active_orders	2026-12-16 12:28:42.051301+03
2609	3	51	6	51	17	filter_active_orders	2026-12-16 12:28:42.05131+03
2610	3	52	6	52	17	filter_active_orders	2026-12-16 12:28:42.051319+03
2611	3	53	6	53	17	filter_active_orders	2026-12-16 12:28:42.051328+03
2612	3	55	6	55	17	filter_active_orders	2026-12-16 12:28:42.051339+03
2613	3	56	6	56	17	filter_active_orders	2026-12-16 12:28:42.051348+03
2614	3	57	6	57	17	filter_active_orders	2026-12-16 12:28:42.051357+03
2615	3	58	6	58	17	filter_active_orders	2026-12-16 12:28:42.051366+03
2616	3	59	6	59	17	filter_active_orders	2026-12-16 12:28:42.051375+03
2617	3	60	6	60	17	filter_active_orders	2026-12-16 12:28:42.051384+03
2618	3	61	6	61	17	filter_active_orders	2026-12-16 12:28:42.051393+03
2619	3	62	6	62	17	filter_active_orders	2026-12-16 12:28:42.051402+03
2620	3	63	6	63	17	filter_active_orders	2026-12-16 12:28:42.051413+03
2621	3	64	6	64	17	filter_active_orders	2026-12-16 12:28:42.051422+03
2622	3	65	6	65	17	filter_active_orders	2026-12-16 12:28:42.051431+03
2623	3	66	6	66	17	filter_active_orders	2026-12-16 12:28:42.05144+03
2624	3	67	6	67	17	filter_active_orders	2026-12-16 12:28:42.051449+03
2625	3	68	6	68	17	filter_active_orders	2026-12-16 12:28:42.051461+03
2626	3	69	6	69	17	filter_active_orders	2026-12-16 12:28:42.051476+03
2627	3	70	6	70	17	filter_active_orders	2026-12-16 12:28:42.051512+03
2628	3	71	6	71	17	filter_active_orders	2026-12-16 12:28:42.051521+03
2629	3	73	6	73	17	filter_active_orders	2026-12-16 12:28:42.051531+03
2630	3	74	6	74	17	filter_active_orders	2026-12-16 12:28:42.05154+03
2631	3	75	6	75	17	filter_active_orders	2026-12-16 12:28:42.051549+03
2632	3	76	6	76	17	filter_active_orders	2026-12-16 12:28:42.051558+03
2633	3	77	6	77	17	filter_active_orders	2026-12-16 12:28:42.051567+03
2634	3	78	6	78	17	filter_active_orders	2026-12-16 12:28:42.051577+03
2635	3	79	6	79	17	filter_active_orders	2026-12-16 12:28:42.051587+03
2636	3	80	6	80	17	filter_active_orders	2026-12-16 12:28:42.051603+03
2637	3	81	6	81	17	filter_active_orders	2026-12-16 12:28:42.051619+03
2638	3	82	6	82	17	filter_active_orders	2026-12-16 12:28:42.05163+03
2639	3	83	6	83	17	filter_active_orders	2026-12-16 12:28:42.051639+03
2640	3	84	6	84	17	filter_active_orders	2026-12-16 12:28:42.051648+03
2641	3	85	6	85	17	filter_active_orders	2026-12-16 12:28:42.051657+03
2642	3	86	6	86	17	filter_active_orders	2026-12-16 12:28:42.051666+03
2643	3	87	6	87	17	filter_active_orders	2026-12-16 12:28:42.051676+03
2644	3	88	6	88	17	filter_active_orders	2026-12-16 12:28:42.051685+03
2645	3	89	6	89	17	filter_active_orders	2026-12-16 12:28:42.051697+03
2646	3	91	6	91	17	filter_active_orders	2026-12-16 12:28:42.051713+03
2647	3	92	6	92	17	filter_active_orders	2026-12-16 12:28:42.051724+03
2648	3	93	6	93	17	filter_active_orders	2026-12-16 12:28:42.051733+03
2649	3	94	6	94	17	filter_active_orders	2026-12-16 12:28:42.051742+03
2650	3	95	6	95	17	filter_active_orders	2026-12-16 12:28:42.051769+03
2651	3	96	6	96	17	filter_active_orders	2026-12-16 12:28:42.051779+03
2652	3	97	6	97	17	filter_active_orders	2026-12-16 12:28:42.051788+03
2653	3	98	6	98	17	filter_active_orders	2026-12-16 12:28:42.051797+03
2654	3	99	6	99	17	filter_active_orders	2026-12-16 12:28:42.051806+03
2655	3	100	6	100	17	filter_active_orders	2026-12-16 12:28:42.051814+03
2656	3	101	6	101	17	filter_active_orders	2026-12-16 12:28:42.051827+03
2657	3	102	6	102	17	filter_active_orders	2026-12-16 12:28:42.051843+03
2658	3	103	6	103	17	filter_active_orders	2026-12-16 12:28:42.051858+03
2659	3	104	6	104	17	filter_active_orders	2026-12-16 12:28:42.051868+03
2660	3	105	6	105	17	filter_active_orders	2026-12-16 12:28:42.051877+03
2661	3	106	6	106	17	filter_active_orders	2026-12-16 12:28:42.051886+03
2662	3	107	6	107	17	filter_active_orders	2026-12-16 12:28:42.051911+03
2663	3	109	6	109	17	filter_active_orders	2026-12-16 12:28:42.05192+03
2664	3	110	6	110	17	filter_active_orders	2026-12-16 12:28:42.051929+03
2665	3	111	6	111	17	filter_active_orders	2026-12-16 12:28:42.051938+03
2666	3	112	6	112	17	filter_active_orders	2026-12-16 12:28:42.051949+03
2667	3	113	6	113	17	filter_active_orders	2026-12-16 12:28:42.051958+03
2668	3	114	6	114	17	filter_active_orders	2026-12-16 12:28:42.051966+03
2669	3	115	6	115	17	filter_active_orders	2026-12-16 12:28:42.051975+03
2670	3	116	6	116	17	filter_active_orders	2026-12-16 12:28:42.051984+03
2671	3	117	6	117	17	filter_active_orders	2026-12-16 12:28:42.051993+03
2672	3	118	6	118	17	filter_active_orders	2026-12-16 12:28:42.052002+03
2673	3	119	6	119	17	filter_active_orders	2026-12-16 12:28:42.05201+03
2674	3	120	6	120	17	filter_active_orders	2026-12-16 12:28:42.052021+03
2675	3	121	6	121	17	filter_active_orders	2026-12-16 12:28:42.052036+03
2676	3	122	6	122	17	filter_active_orders	2026-12-16 12:28:42.052053+03
2677	3	123	6	123	17	filter_active_orders	2026-12-16 12:28:42.052062+03
2678	3	124	6	124	17	filter_active_orders	2026-12-16 12:28:42.052071+03
2679	3	125	6	125	17	filter_active_orders	2026-12-16 12:28:42.05208+03
2680	3	127	6	127	17	filter_active_orders	2026-12-16 12:28:42.052089+03
2681	3	128	6	128	17	filter_active_orders	2026-12-16 12:28:42.052098+03
2682	3	129	6	129	17	filter_active_orders	2026-12-16 12:28:42.052109+03
2683	3	130	6	130	17	filter_active_orders	2026-12-16 12:28:42.052119+03
2684	3	131	6	131	17	filter_active_orders	2026-12-16 12:28:42.052128+03
2685	3	132	6	132	17	filter_active_orders	2026-12-16 12:28:42.052138+03
2686	3	133	6	133	17	filter_active_orders	2026-12-16 12:28:42.052147+03
2687	3	134	6	134	17	filter_active_orders	2026-12-16 12:28:42.052163+03
2688	3	135	6	135	17	filter_active_orders	2026-12-16 12:28:42.052176+03
2689	3	136	6	136	17	filter_active_orders	2026-12-16 12:28:42.052185+03
2690	3	137	6	137	17	filter_active_orders	2026-12-16 12:28:42.052198+03
2691	3	138	6	138	17	filter_active_orders	2026-12-16 12:28:42.052207+03
2692	3	139	6	139	17	filter_active_orders	2026-12-16 12:28:42.052217+03
2693	3	140	6	140	17	filter_active_orders	2026-12-16 12:28:42.052226+03
2694	3	141	6	141	17	filter_active_orders	2026-12-16 12:28:42.052236+03
2695	3	142	6	142	17	filter_active_orders	2026-12-16 12:28:42.052282+03
2696	3	143	6	143	17	filter_active_orders	2026-12-16 12:28:42.052301+03
2697	3	145	6	145	17	filter_active_orders	2026-12-16 12:28:42.052319+03
2698	3	146	6	146	17	filter_active_orders	2026-12-16 12:28:42.05233+03
2699	3	147	6	147	17	filter_active_orders	2026-12-16 12:28:42.05234+03
2700	3	148	6	148	17	filter_active_orders	2026-12-16 12:28:42.05235+03
2701	3	149	6	149	17	filter_active_orders	2026-12-16 12:28:42.05236+03
2702	3	150	6	150	17	filter_active_orders	2026-12-16 12:28:42.052371+03
2703	3	151	6	151	17	filter_active_orders	2026-12-16 12:28:42.052386+03
2704	3	152	6	152	17	filter_active_orders	2026-12-16 12:28:42.052405+03
2705	3	153	6	153	17	filter_active_orders	2026-12-16 12:28:42.052421+03
2706	3	154	6	154	17	filter_active_orders	2026-12-16 12:28:42.052445+03
2707	3	155	6	155	17	filter_active_orders	2026-12-16 12:28:42.05246+03
2708	3	156	6	156	17	filter_active_orders	2026-12-16 12:28:42.052471+03
2709	3	157	6	157	17	filter_active_orders	2026-12-16 12:28:42.052483+03
2710	3	158	6	158	17	filter_active_orders	2026-12-16 12:28:42.052497+03
2711	3	159	6	159	17	filter_active_orders	2026-12-16 12:28:42.052507+03
2712	3	160	6	160	17	filter_active_orders	2026-12-16 12:28:42.052518+03
2713	3	161	6	161	17	filter_active_orders	2026-12-16 12:28:42.05253+03
2714	3	163	6	163	17	filter_active_orders	2026-12-16 12:28:42.05255+03
2715	3	164	6	164	17	filter_active_orders	2026-12-16 12:28:42.052561+03
2716	3	165	6	165	17	filter_active_orders	2026-12-16 12:28:42.052571+03
2717	3	166	6	166	17	filter_active_orders	2026-12-16 12:28:42.052581+03
2718	3	167	6	167	17	filter_active_orders	2026-12-16 12:28:42.05259+03
2719	3	168	6	168	17	filter_active_orders	2026-12-16 12:28:42.052601+03
2720	3	169	6	169	17	filter_active_orders	2026-12-16 12:28:42.05261+03
2721	3	170	6	170	17	filter_active_orders	2026-12-16 12:28:42.05262+03
2722	3	171	6	171	17	filter_active_orders	2026-12-16 12:28:42.052638+03
2723	3	172	6	172	17	filter_active_orders	2026-12-16 12:28:42.052655+03
2724	3	173	6	173	17	filter_active_orders	2026-12-16 12:28:42.052672+03
2725	3	174	6	174	17	filter_active_orders	2026-12-16 12:28:42.05269+03
2726	3	175	6	175	17	filter_active_orders	2026-12-16 12:28:42.052708+03
2727	3	176	6	176	17	filter_active_orders	2026-12-16 12:28:42.052727+03
2728	3	177	6	177	17	filter_active_orders	2026-12-16 12:28:42.052745+03
2729	3	178	6	178	17	filter_active_orders	2026-12-16 12:28:42.052761+03
2730	3	179	6	179	17	filter_active_orders	2026-12-16 12:28:42.052776+03
2731	4	1	7	1	18	fx_convert_rub	2026-12-16 12:28:42.065104+03
2732	4	2	7	2	18	fx_convert_rub	2026-12-16 12:28:42.065154+03
2733	4	3	7	3	18	fx_convert_rub	2026-12-16 12:28:42.065167+03
2734	4	4	7	4	18	fx_convert_rub	2026-12-16 12:28:42.065177+03
2735	4	5	7	5	18	fx_convert_rub	2026-12-16 12:28:42.065187+03
2736	4	6	7	6	18	fx_convert_rub	2026-12-16 12:28:42.065197+03
2737	4	7	7	7	18	fx_convert_rub	2026-12-16 12:28:42.06521+03
2738	4	8	7	8	18	fx_convert_rub	2026-12-16 12:28:42.06522+03
2739	4	9	7	9	18	fx_convert_rub	2026-12-16 12:28:42.065248+03
2740	4	11	7	11	18	fx_convert_rub	2026-12-16 12:28:42.065264+03
2741	4	12	7	12	18	fx_convert_rub	2026-12-16 12:28:42.065274+03
2742	4	13	7	13	18	fx_convert_rub	2026-12-16 12:28:42.065284+03
2743	4	14	7	14	18	fx_convert_rub	2026-12-16 12:28:42.065312+03
2744	4	15	7	15	18	fx_convert_rub	2026-12-16 12:28:42.065323+03
2745	4	16	7	16	18	fx_convert_rub	2026-12-16 12:28:42.065332+03
2746	4	17	7	17	18	fx_convert_rub	2026-12-16 12:28:42.065341+03
2747	4	19	7	19	18	fx_convert_rub	2026-12-16 12:28:42.06535+03
2748	4	20	7	20	18	fx_convert_rub	2026-12-16 12:28:42.06536+03
2749	4	21	7	21	18	fx_convert_rub	2026-12-16 12:28:42.065369+03
2750	4	22	7	22	18	fx_convert_rub	2026-12-16 12:28:42.065378+03
2751	4	23	7	23	18	fx_convert_rub	2026-12-16 12:28:42.065387+03
2752	4	24	7	24	18	fx_convert_rub	2026-12-16 12:28:42.065415+03
2753	4	25	7	25	18	fx_convert_rub	2026-12-16 12:28:42.065425+03
2754	4	26	7	26	18	fx_convert_rub	2026-12-16 12:28:42.065434+03
2755	4	27	7	27	18	fx_convert_rub	2026-12-16 12:28:42.065447+03
2756	4	28	7	28	18	fx_convert_rub	2026-12-16 12:28:42.065463+03
2757	4	29	7	29	18	fx_convert_rub	2026-12-16 12:28:42.065489+03
2758	4	30	7	30	18	fx_convert_rub	2026-12-16 12:28:42.065498+03
2759	4	31	7	31	18	fx_convert_rub	2026-12-16 12:28:42.065507+03
2760	4	32	7	32	18	fx_convert_rub	2026-12-16 12:28:42.065534+03
2761	4	33	7	33	18	fx_convert_rub	2026-12-16 12:28:42.065544+03
2762	4	34	7	34	18	fx_convert_rub	2026-12-16 12:28:42.065569+03
2763	4	35	7	35	18	fx_convert_rub	2026-12-16 12:28:42.065594+03
2764	4	37	7	37	18	fx_convert_rub	2026-12-16 12:28:42.065892+03
2765	4	38	7	38	18	fx_convert_rub	2026-12-16 12:28:42.065917+03
2766	4	39	7	39	18	fx_convert_rub	2026-12-16 12:28:42.065928+03
2767	4	40	7	40	18	fx_convert_rub	2026-12-16 12:28:42.065937+03
2768	4	41	7	41	18	fx_convert_rub	2026-12-16 12:28:42.065947+03
2769	4	42	7	42	18	fx_convert_rub	2026-12-16 12:28:42.065957+03
2770	4	43	7	43	18	fx_convert_rub	2026-12-16 12:28:42.065966+03
2771	4	44	7	44	18	fx_convert_rub	2026-12-16 12:28:42.065977+03
2772	4	45	7	45	18	fx_convert_rub	2026-12-16 12:28:42.065986+03
2773	4	46	7	46	18	fx_convert_rub	2026-12-16 12:28:42.065995+03
2774	4	47	7	47	18	fx_convert_rub	2026-12-16 12:28:42.066004+03
2775	4	48	7	48	18	fx_convert_rub	2026-12-16 12:28:42.066014+03
2776	4	49	7	49	18	fx_convert_rub	2026-12-16 12:28:42.066022+03
2777	4	50	7	50	18	fx_convert_rub	2026-12-16 12:28:42.066032+03
2778	4	51	7	51	18	fx_convert_rub	2026-12-16 12:28:42.066042+03
2779	4	52	7	52	18	fx_convert_rub	2026-12-16 12:28:42.066051+03
2780	4	53	7	53	18	fx_convert_rub	2026-12-16 12:28:42.06606+03
2781	4	55	7	55	18	fx_convert_rub	2026-12-16 12:28:42.066069+03
2782	4	56	7	56	18	fx_convert_rub	2026-12-16 12:28:42.066078+03
2783	4	57	7	57	18	fx_convert_rub	2026-12-16 12:28:42.066087+03
2784	4	58	7	58	18	fx_convert_rub	2026-12-16 12:28:42.066095+03
2785	4	59	7	59	18	fx_convert_rub	2026-12-16 12:28:42.06611+03
2786	4	60	7	60	18	fx_convert_rub	2026-12-16 12:28:42.066127+03
2787	4	61	7	61	18	fx_convert_rub	2026-12-16 12:28:42.066141+03
2788	4	62	7	62	18	fx_convert_rub	2026-12-16 12:28:42.066209+03
2789	4	63	7	63	18	fx_convert_rub	2026-12-16 12:28:42.066219+03
2790	4	64	7	64	18	fx_convert_rub	2026-12-16 12:28:42.066228+03
2791	4	65	7	65	18	fx_convert_rub	2026-12-16 12:28:42.06624+03
2792	4	66	7	66	18	fx_convert_rub	2026-12-16 12:28:42.066256+03
2793	4	67	7	67	18	fx_convert_rub	2026-12-16 12:28:42.066268+03
2794	4	68	7	68	18	fx_convert_rub	2026-12-16 12:28:42.066288+03
2795	4	69	7	69	18	fx_convert_rub	2026-12-16 12:28:42.066316+03
2796	4	70	7	70	18	fx_convert_rub	2026-12-16 12:28:42.066332+03
2797	4	71	7	71	18	fx_convert_rub	2026-12-16 12:28:42.066352+03
2798	4	73	7	73	18	fx_convert_rub	2026-12-16 12:28:42.066369+03
2799	4	74	7	74	18	fx_convert_rub	2026-12-16 12:28:42.066385+03
2800	4	75	7	75	18	fx_convert_rub	2026-12-16 12:28:42.066483+03
2801	4	76	7	76	18	fx_convert_rub	2026-12-16 12:28:42.066497+03
2802	4	77	7	77	18	fx_convert_rub	2026-12-16 12:28:42.066507+03
2803	4	78	7	78	18	fx_convert_rub	2026-12-16 12:28:42.066517+03
2804	4	79	7	79	18	fx_convert_rub	2026-12-16 12:28:42.066526+03
2805	4	80	7	80	18	fx_convert_rub	2026-12-16 12:28:42.06654+03
2806	4	81	7	81	18	fx_convert_rub	2026-12-16 12:28:42.066555+03
2807	4	82	7	82	18	fx_convert_rub	2026-12-16 12:28:42.06657+03
2808	4	83	7	83	18	fx_convert_rub	2026-12-16 12:28:42.066586+03
2809	4	84	7	84	18	fx_convert_rub	2026-12-16 12:28:42.066604+03
2810	4	85	7	85	18	fx_convert_rub	2026-12-16 12:28:42.066616+03
2811	4	86	7	86	18	fx_convert_rub	2026-12-16 12:28:42.066626+03
2812	4	87	7	87	18	fx_convert_rub	2026-12-16 12:28:42.066635+03
2813	4	88	7	88	18	fx_convert_rub	2026-12-16 12:28:42.066644+03
2814	4	89	7	89	18	fx_convert_rub	2026-12-16 12:28:42.066653+03
2815	4	91	7	91	18	fx_convert_rub	2026-12-16 12:28:42.066662+03
2816	4	92	7	92	18	fx_convert_rub	2026-12-16 12:28:42.066672+03
2817	4	93	7	93	18	fx_convert_rub	2026-12-16 12:28:42.066681+03
2818	4	94	7	94	18	fx_convert_rub	2026-12-16 12:28:42.066691+03
2819	4	95	7	95	18	fx_convert_rub	2026-12-16 12:28:42.066699+03
2820	4	96	7	96	18	fx_convert_rub	2026-12-16 12:28:42.066708+03
2821	4	97	7	97	18	fx_convert_rub	2026-12-16 12:28:42.066717+03
2822	4	98	7	98	18	fx_convert_rub	2026-12-16 12:28:42.066726+03
2823	4	99	7	99	18	fx_convert_rub	2026-12-16 12:28:42.066734+03
2824	4	100	7	100	18	fx_convert_rub	2026-12-16 12:28:42.066743+03
2825	4	101	7	101	18	fx_convert_rub	2026-12-16 12:28:42.066755+03
2826	4	102	7	102	18	fx_convert_rub	2026-12-16 12:28:42.066766+03
2827	4	103	7	103	18	fx_convert_rub	2026-12-16 12:28:42.066782+03
2828	4	104	7	104	18	fx_convert_rub	2026-12-16 12:28:42.066798+03
2829	4	105	7	105	18	fx_convert_rub	2026-12-16 12:28:42.066814+03
2830	4	106	7	106	18	fx_convert_rub	2026-12-16 12:28:42.06683+03
2831	4	107	7	107	18	fx_convert_rub	2026-12-16 12:28:42.066841+03
2832	4	109	7	109	18	fx_convert_rub	2026-12-16 12:28:42.06685+03
2833	4	110	7	110	18	fx_convert_rub	2026-12-16 12:28:42.066859+03
2834	4	111	7	111	18	fx_convert_rub	2026-12-16 12:28:42.066871+03
2835	4	112	7	112	18	fx_convert_rub	2026-12-16 12:28:42.06688+03
2836	4	113	7	113	18	fx_convert_rub	2026-12-16 12:28:42.066901+03
2837	4	114	7	114	18	fx_convert_rub	2026-12-16 12:28:42.06691+03
2838	4	115	7	115	18	fx_convert_rub	2026-12-16 12:28:42.066919+03
2839	4	116	7	116	18	fx_convert_rub	2026-12-16 12:28:42.066928+03
2840	4	117	7	117	18	fx_convert_rub	2026-12-16 12:28:42.066937+03
2841	4	118	7	118	18	fx_convert_rub	2026-12-16 12:28:42.066946+03
2842	4	119	7	119	18	fx_convert_rub	2026-12-16 12:28:42.066956+03
2843	4	120	7	120	18	fx_convert_rub	2026-12-16 12:28:42.066965+03
2844	4	121	7	121	18	fx_convert_rub	2026-12-16 12:28:42.066978+03
2845	4	122	7	122	18	fx_convert_rub	2026-12-16 12:28:42.066994+03
2846	4	123	7	123	18	fx_convert_rub	2026-12-16 12:28:42.067008+03
2847	4	124	7	124	18	fx_convert_rub	2026-12-16 12:28:42.067017+03
2848	4	125	7	125	18	fx_convert_rub	2026-12-16 12:28:42.067026+03
2849	4	127	7	127	18	fx_convert_rub	2026-12-16 12:28:42.067035+03
2850	4	128	7	128	18	fx_convert_rub	2026-12-16 12:28:42.067047+03
2851	4	129	7	129	18	fx_convert_rub	2026-12-16 12:28:42.067056+03
2852	4	130	7	130	18	fx_convert_rub	2026-12-16 12:28:42.067065+03
2853	4	131	7	131	18	fx_convert_rub	2026-12-16 12:28:42.067076+03
2854	4	132	7	132	18	fx_convert_rub	2026-12-16 12:28:42.067089+03
2855	4	133	7	133	18	fx_convert_rub	2026-12-16 12:28:42.067098+03
2856	4	134	7	134	18	fx_convert_rub	2026-12-16 12:28:42.067108+03
2857	4	135	7	135	18	fx_convert_rub	2026-12-16 12:28:42.067125+03
2858	4	136	7	136	18	fx_convert_rub	2026-12-16 12:28:42.067142+03
2859	4	137	7	137	18	fx_convert_rub	2026-12-16 12:28:42.067152+03
2860	4	138	7	138	18	fx_convert_rub	2026-12-16 12:28:42.067161+03
2861	4	139	7	139	18	fx_convert_rub	2026-12-16 12:28:42.06717+03
2862	4	140	7	140	18	fx_convert_rub	2026-12-16 12:28:42.067179+03
2863	4	141	7	141	18	fx_convert_rub	2026-12-16 12:28:42.067188+03
2864	4	142	7	142	18	fx_convert_rub	2026-12-16 12:28:42.067197+03
2865	4	143	7	143	18	fx_convert_rub	2026-12-16 12:28:42.067206+03
2866	4	145	7	145	18	fx_convert_rub	2026-12-16 12:28:42.067215+03
2867	4	146	7	146	18	fx_convert_rub	2026-12-16 12:28:42.067226+03
2868	4	147	7	147	18	fx_convert_rub	2026-12-16 12:28:42.067238+03
2869	4	148	7	148	18	fx_convert_rub	2026-12-16 12:28:42.067254+03
2870	4	149	7	149	18	fx_convert_rub	2026-12-16 12:28:42.06727+03
2871	4	150	7	150	18	fx_convert_rub	2026-12-16 12:28:42.06728+03
2872	4	151	7	151	18	fx_convert_rub	2026-12-16 12:28:42.067289+03
2873	4	152	7	152	18	fx_convert_rub	2026-12-16 12:28:42.067298+03
2874	4	153	7	153	18	fx_convert_rub	2026-12-16 12:28:42.067307+03
2875	4	154	7	154	18	fx_convert_rub	2026-12-16 12:28:42.067319+03
2876	4	155	7	155	18	fx_convert_rub	2026-12-16 12:28:42.067328+03
2877	4	156	7	156	18	fx_convert_rub	2026-12-16 12:28:42.067337+03
2878	4	157	7	157	18	fx_convert_rub	2026-12-16 12:28:42.067346+03
2879	4	158	7	158	18	fx_convert_rub	2026-12-16 12:28:42.067355+03
2880	4	159	7	159	18	fx_convert_rub	2026-12-16 12:28:42.067364+03
2881	4	160	7	160	18	fx_convert_rub	2026-12-16 12:28:42.067373+03
2882	4	161	7	161	18	fx_convert_rub	2026-12-16 12:28:42.067382+03
2883	4	163	7	163	18	fx_convert_rub	2026-12-16 12:28:42.067393+03
2884	4	164	7	164	18	fx_convert_rub	2026-12-16 12:28:42.067402+03
2885	4	165	7	165	18	fx_convert_rub	2026-12-16 12:28:42.067436+03
2886	4	166	7	166	18	fx_convert_rub	2026-12-16 12:28:42.067452+03
2887	4	167	7	167	18	fx_convert_rub	2026-12-16 12:28:42.067467+03
2888	4	168	7	168	18	fx_convert_rub	2026-12-16 12:28:42.067481+03
2889	4	169	7	169	18	fx_convert_rub	2026-12-16 12:28:42.06749+03
2890	4	170	7	170	18	fx_convert_rub	2026-12-16 12:28:42.067499+03
2891	4	171	7	171	18	fx_convert_rub	2026-12-16 12:28:42.06751+03
2892	4	172	7	172	18	fx_convert_rub	2026-12-16 12:28:42.067519+03
2893	4	173	7	173	18	fx_convert_rub	2026-12-16 12:28:42.067528+03
2894	4	174	7	174	18	fx_convert_rub	2026-12-16 12:28:42.067537+03
2895	4	175	7	175	18	fx_convert_rub	2026-12-16 12:28:42.067545+03
2896	4	176	7	176	18	fx_convert_rub	2026-12-16 12:28:42.067554+03
2897	4	177	7	177	18	fx_convert_rub	2026-12-16 12:28:42.067563+03
2898	4	178	7	178	18	fx_convert_rub	2026-12-16 12:28:42.067572+03
2899	4	179	7	179	18	fx_convert_rub	2026-12-16 12:28:42.067582+03
2900	4	10	7	10	18	fx_convert_rub	2026-12-16 12:28:42.067591+03
2901	6	1	8	1	19	join_stg_orders	2026-12-16 12:28:42.081087+03
2902	6	2	8	2	19	join_stg_orders	2026-12-16 12:28:42.081147+03
2903	6	3	8	3	19	join_stg_orders	2026-12-16 12:28:42.081161+03
2904	6	4	8	4	19	join_stg_orders	2026-12-16 12:28:42.081173+03
2905	6	5	8	5	19	join_stg_orders	2026-12-16 12:28:42.081184+03
2906	6	6	8	6	19	join_stg_orders	2026-12-16 12:28:42.081203+03
2907	6	7	8	7	19	join_stg_orders	2026-12-16 12:28:42.081211+03
2908	6	8	8	8	19	join_stg_orders	2026-12-16 12:28:42.081221+03
2909	6	9	8	9	19	join_stg_orders	2026-12-16 12:28:42.081234+03
2910	6	10	8	10	19	join_stg_orders	2026-12-16 12:28:42.081251+03
2911	6	11	8	11	19	join_stg_orders	2026-12-16 12:28:42.08128+03
2912	6	12	8	12	19	join_stg_orders	2026-12-16 12:28:42.081289+03
2913	6	13	8	13	19	join_stg_orders	2026-12-16 12:28:42.081299+03
2914	6	14	8	14	19	join_stg_orders	2026-12-16 12:28:42.08131+03
2915	6	15	8	15	19	join_stg_orders	2026-12-16 12:28:42.081319+03
2916	6	16	8	16	19	join_stg_orders	2026-12-16 12:28:42.081328+03
2917	6	17	8	17	19	join_stg_orders	2026-12-16 12:28:42.081363+03
2918	6	19	8	19	19	join_stg_orders	2026-12-16 12:28:42.081374+03
2919	6	20	8	20	19	join_stg_orders	2026-12-16 12:28:42.081387+03
2920	6	21	8	21	19	join_stg_orders	2026-12-16 12:28:42.081403+03
2921	6	22	8	22	19	join_stg_orders	2026-12-16 12:28:42.081429+03
2922	6	23	8	23	19	join_stg_orders	2026-12-16 12:28:42.081438+03
2923	6	24	8	24	19	join_stg_orders	2026-12-16 12:28:42.081447+03
2924	6	25	8	25	19	join_stg_orders	2026-12-16 12:28:42.081456+03
2925	6	26	8	26	19	join_stg_orders	2026-12-16 12:28:42.081465+03
2926	6	27	8	27	19	join_stg_orders	2026-12-16 12:28:42.081475+03
2927	6	28	8	28	19	join_stg_orders	2026-12-16 12:28:42.081484+03
2928	6	29	8	29	19	join_stg_orders	2026-12-16 12:28:42.081493+03
2929	6	30	8	30	19	join_stg_orders	2026-12-16 12:28:42.081502+03
2930	6	31	8	31	19	join_stg_orders	2026-12-16 12:28:42.081512+03
2931	6	32	8	32	19	join_stg_orders	2026-12-16 12:28:42.081521+03
2932	6	33	8	33	19	join_stg_orders	2026-12-16 12:28:42.08153+03
2933	6	34	8	34	19	join_stg_orders	2026-12-16 12:28:42.081541+03
2934	6	35	8	35	19	join_stg_orders	2026-12-16 12:28:42.081558+03
2935	6	37	8	37	19	join_stg_orders	2026-12-16 12:28:42.08158+03
2936	6	38	8	38	19	join_stg_orders	2026-12-16 12:28:42.081589+03
2937	6	39	8	39	19	join_stg_orders	2026-12-16 12:28:42.081598+03
2938	6	40	8	40	19	join_stg_orders	2026-12-16 12:28:42.081608+03
2939	6	41	8	41	19	join_stg_orders	2026-12-16 12:28:42.081617+03
2940	6	42	8	42	19	join_stg_orders	2026-12-16 12:28:42.081626+03
2941	6	43	8	43	19	join_stg_orders	2026-12-16 12:28:42.081636+03
2942	6	44	8	44	19	join_stg_orders	2026-12-16 12:28:42.081645+03
2943	6	45	8	45	19	join_stg_orders	2026-12-16 12:28:42.081654+03
2944	6	46	8	46	19	join_stg_orders	2026-12-16 12:28:42.081663+03
2945	6	47	8	47	19	join_stg_orders	2026-12-16 12:28:42.081672+03
2946	6	48	8	48	19	join_stg_orders	2026-12-16 12:28:42.081682+03
2947	6	49	8	49	19	join_stg_orders	2026-12-16 12:28:42.081691+03
2948	6	50	8	50	19	join_stg_orders	2026-12-16 12:28:42.081699+03
2949	6	51	8	51	19	join_stg_orders	2026-12-16 12:28:42.081708+03
2950	6	52	8	52	19	join_stg_orders	2026-12-16 12:28:42.081717+03
2951	6	53	8	53	19	join_stg_orders	2026-12-16 12:28:42.081726+03
2952	6	55	8	55	19	join_stg_orders	2026-12-16 12:28:42.081735+03
2953	6	56	8	56	19	join_stg_orders	2026-12-16 12:28:42.081744+03
2954	6	57	8	57	19	join_stg_orders	2026-12-16 12:28:42.081771+03
2955	6	58	8	58	19	join_stg_orders	2026-12-16 12:28:42.08178+03
2956	6	59	8	59	19	join_stg_orders	2026-12-16 12:28:42.081805+03
2957	6	60	8	60	19	join_stg_orders	2026-12-16 12:28:42.081814+03
2958	6	61	8	61	19	join_stg_orders	2026-12-16 12:28:42.081823+03
2959	6	62	8	62	19	join_stg_orders	2026-12-16 12:28:42.081842+03
2960	6	63	8	63	19	join_stg_orders	2026-12-16 12:28:42.081857+03
2961	6	64	8	64	19	join_stg_orders	2026-12-16 12:28:42.081874+03
2962	6	65	8	65	19	join_stg_orders	2026-12-16 12:28:42.0819+03
2963	6	66	8	66	19	join_stg_orders	2026-12-16 12:28:42.08191+03
2964	6	67	8	67	19	join_stg_orders	2026-12-16 12:28:42.081922+03
2965	6	68	8	68	19	join_stg_orders	2026-12-16 12:28:42.081933+03
2966	6	69	8	69	19	join_stg_orders	2026-12-16 12:28:42.081941+03
2967	6	70	8	70	19	join_stg_orders	2026-12-16 12:28:42.08195+03
2968	6	71	8	71	19	join_stg_orders	2026-12-16 12:28:42.08196+03
2969	6	73	8	73	19	join_stg_orders	2026-12-16 12:28:42.081969+03
2970	6	74	8	74	19	join_stg_orders	2026-12-16 12:28:42.081979+03
2971	6	75	8	75	19	join_stg_orders	2026-12-16 12:28:42.082198+03
2972	6	76	8	76	19	join_stg_orders	2026-12-16 12:28:42.082214+03
2973	6	77	8	77	19	join_stg_orders	2026-12-16 12:28:42.082224+03
2974	6	78	8	78	19	join_stg_orders	2026-12-16 12:28:42.082233+03
2975	6	79	8	79	19	join_stg_orders	2026-12-16 12:28:42.082243+03
2976	6	80	8	80	19	join_stg_orders	2026-12-16 12:28:42.082253+03
2977	6	81	8	81	19	join_stg_orders	2026-12-16 12:28:42.082263+03
2978	6	82	8	82	19	join_stg_orders	2026-12-16 12:28:42.082272+03
2979	6	83	8	83	19	join_stg_orders	2026-12-16 12:28:42.082281+03
2980	6	84	8	84	19	join_stg_orders	2026-12-16 12:28:42.08229+03
2981	6	85	8	85	19	join_stg_orders	2026-12-16 12:28:42.082301+03
2982	6	86	8	86	19	join_stg_orders	2026-12-16 12:28:42.082361+03
2983	6	87	8	87	19	join_stg_orders	2026-12-16 12:28:42.082371+03
2984	6	88	8	88	19	join_stg_orders	2026-12-16 12:28:42.082382+03
2985	6	89	8	89	19	join_stg_orders	2026-12-16 12:28:42.082391+03
2986	6	91	8	91	19	join_stg_orders	2026-12-16 12:28:42.082399+03
2987	6	92	8	92	19	join_stg_orders	2026-12-16 12:28:42.082415+03
2988	6	93	8	93	19	join_stg_orders	2026-12-16 12:28:42.082431+03
2989	6	94	8	94	19	join_stg_orders	2026-12-16 12:28:42.082457+03
2990	6	95	8	95	19	join_stg_orders	2026-12-16 12:28:42.082466+03
2991	6	96	8	96	19	join_stg_orders	2026-12-16 12:28:42.08248+03
2992	6	97	8	97	19	join_stg_orders	2026-12-16 12:28:42.08249+03
2993	6	98	8	98	19	join_stg_orders	2026-12-16 12:28:42.0825+03
2994	6	99	8	99	19	join_stg_orders	2026-12-16 12:28:42.082512+03
2995	6	100	8	100	19	join_stg_orders	2026-12-16 12:28:42.082521+03
2996	6	101	8	101	19	join_stg_orders	2026-12-16 12:28:42.082531+03
2997	6	102	8	102	19	join_stg_orders	2026-12-16 12:28:42.082541+03
2998	6	103	8	103	19	join_stg_orders	2026-12-16 12:28:42.082549+03
2999	6	104	8	104	19	join_stg_orders	2026-12-16 12:28:42.082564+03
3000	6	105	8	105	19	join_stg_orders	2026-12-16 12:28:42.082578+03
3001	6	106	8	106	19	join_stg_orders	2026-12-16 12:28:42.082588+03
3002	6	107	8	107	19	join_stg_orders	2026-12-16 12:28:42.082597+03
3003	6	109	8	109	19	join_stg_orders	2026-12-16 12:28:42.082616+03
3004	6	110	8	110	19	join_stg_orders	2026-12-16 12:28:42.082625+03
3005	6	111	8	111	19	join_stg_orders	2026-12-16 12:28:42.082633+03
3006	6	112	8	112	19	join_stg_orders	2026-12-16 12:28:42.082642+03
3007	6	113	8	113	19	join_stg_orders	2026-12-16 12:28:42.082651+03
3008	6	114	8	114	19	join_stg_orders	2026-12-16 12:28:42.08266+03
3009	6	115	8	115	19	join_stg_orders	2026-12-16 12:28:42.08267+03
3010	6	116	8	116	19	join_stg_orders	2026-12-16 12:28:42.082678+03
3011	6	117	8	117	19	join_stg_orders	2026-12-16 12:28:42.082692+03
3012	6	118	8	118	19	join_stg_orders	2026-12-16 12:28:42.082706+03
3013	6	119	8	119	19	join_stg_orders	2026-12-16 12:28:42.082725+03
3014	6	120	8	120	19	join_stg_orders	2026-12-16 12:28:42.082734+03
3015	6	121	8	121	19	join_stg_orders	2026-12-16 12:28:42.082743+03
3016	6	122	8	122	19	join_stg_orders	2026-12-16 12:28:42.082751+03
3017	6	123	8	123	19	join_stg_orders	2026-12-16 12:28:42.082762+03
3018	6	124	8	124	19	join_stg_orders	2026-12-16 12:28:42.082771+03
3019	6	125	8	125	19	join_stg_orders	2026-12-16 12:28:42.08278+03
3020	6	127	8	127	19	join_stg_orders	2026-12-16 12:28:42.082789+03
3021	6	128	8	128	19	join_stg_orders	2026-12-16 12:28:42.082798+03
3022	6	129	8	129	19	join_stg_orders	2026-12-16 12:28:42.082806+03
3023	6	130	8	130	19	join_stg_orders	2026-12-16 12:28:42.082815+03
3024	6	131	8	131	19	join_stg_orders	2026-12-16 12:28:42.082824+03
3025	6	132	8	132	19	join_stg_orders	2026-12-16 12:28:42.082834+03
3026	6	133	8	133	19	join_stg_orders	2026-12-16 12:28:42.082843+03
3027	6	134	8	134	19	join_stg_orders	2026-12-16 12:28:42.082851+03
3028	6	135	8	135	19	join_stg_orders	2026-12-16 12:28:42.08286+03
3029	6	136	8	136	19	join_stg_orders	2026-12-16 12:28:42.082869+03
3030	6	137	8	137	19	join_stg_orders	2026-12-16 12:28:42.082877+03
3031	6	138	8	138	19	join_stg_orders	2026-12-16 12:28:42.082886+03
3032	6	139	8	139	19	join_stg_orders	2026-12-16 12:28:42.082899+03
3033	6	140	8	140	19	join_stg_orders	2026-12-16 12:28:42.082914+03
3034	6	141	8	141	19	join_stg_orders	2026-12-16 12:28:42.082946+03
3035	6	142	8	142	19	join_stg_orders	2026-12-16 12:28:42.082955+03
3036	6	143	8	143	19	join_stg_orders	2026-12-16 12:28:42.082964+03
3037	6	145	8	145	19	join_stg_orders	2026-12-16 12:28:42.08298+03
3038	6	146	8	146	19	join_stg_orders	2026-12-16 12:28:42.082999+03
3039	6	147	8	147	19	join_stg_orders	2026-12-16 12:28:42.083022+03
3040	6	148	8	148	19	join_stg_orders	2026-12-16 12:28:42.083031+03
3041	6	149	8	149	19	join_stg_orders	2026-12-16 12:28:42.083039+03
3042	6	150	8	150	19	join_stg_orders	2026-12-16 12:28:42.083049+03
3043	6	151	8	151	19	join_stg_orders	2026-12-16 12:28:42.083058+03
3044	6	152	8	152	19	join_stg_orders	2026-12-16 12:28:42.083067+03
3045	6	153	8	153	19	join_stg_orders	2026-12-16 12:28:42.083087+03
3046	6	154	8	154	19	join_stg_orders	2026-12-16 12:28:42.083096+03
3047	6	155	8	155	19	join_stg_orders	2026-12-16 12:28:42.083111+03
3048	6	156	8	156	19	join_stg_orders	2026-12-16 12:28:42.083124+03
3049	6	157	8	157	19	join_stg_orders	2026-12-16 12:28:42.083147+03
3050	6	158	8	158	19	join_stg_orders	2026-12-16 12:28:42.083156+03
3051	6	159	8	159	19	join_stg_orders	2026-12-16 12:28:42.083165+03
3052	6	160	8	160	19	join_stg_orders	2026-12-16 12:28:42.083175+03
3053	6	161	8	161	19	join_stg_orders	2026-12-16 12:28:42.083184+03
3054	6	163	8	163	19	join_stg_orders	2026-12-16 12:28:42.083193+03
3055	6	164	8	164	19	join_stg_orders	2026-12-16 12:28:42.083201+03
3056	6	165	8	165	19	join_stg_orders	2026-12-16 12:28:42.08321+03
3057	6	166	8	166	19	join_stg_orders	2026-12-16 12:28:42.08322+03
3058	6	167	8	167	19	join_stg_orders	2026-12-16 12:28:42.083229+03
3059	6	168	8	168	19	join_stg_orders	2026-12-16 12:28:42.083237+03
3060	6	169	8	169	19	join_stg_orders	2026-12-16 12:28:42.083246+03
3061	6	170	8	170	19	join_stg_orders	2026-12-16 12:28:42.08326+03
3062	6	171	8	171	19	join_stg_orders	2026-12-16 12:28:42.083274+03
3063	6	172	8	172	19	join_stg_orders	2026-12-16 12:28:42.083283+03
3064	6	173	8	173	19	join_stg_orders	2026-12-16 12:28:42.083292+03
3065	6	174	8	174	19	join_stg_orders	2026-12-16 12:28:42.083303+03
3066	6	175	8	175	19	join_stg_orders	2026-12-16 12:28:42.083312+03
3067	6	176	8	176	19	join_stg_orders	2026-12-16 12:28:42.083321+03
3068	6	177	8	177	19	join_stg_orders	2026-12-16 12:28:42.08333+03
3069	6	178	8	178	19	join_stg_orders	2026-12-16 12:28:42.083339+03
3070	6	179	8	179	19	join_stg_orders	2026-12-16 12:28:42.083348+03
3071	7	1	8	1	19	join_stg_payments	2026-12-16 12:28:42.08629+03
3072	7	2	8	2	19	join_stg_payments	2026-12-16 12:28:42.086394+03
3073	7	3	8	3	19	join_stg_payments	2026-12-16 12:28:42.086419+03
3074	7	4	8	4	19	join_stg_payments	2026-12-16 12:28:42.086437+03
3075	7	5	8	5	19	join_stg_payments	2026-12-16 12:28:42.086454+03
3076	7	6	8	6	19	join_stg_payments	2026-12-16 12:28:42.086472+03
3077	7	7	8	7	19	join_stg_payments	2026-12-16 12:28:42.08649+03
3078	7	8	8	8	19	join_stg_payments	2026-12-16 12:28:42.086556+03
3079	7	9	8	9	19	join_stg_payments	2026-12-16 12:28:42.086575+03
3080	7	10	8	10	19	join_stg_payments	2026-12-16 12:28:42.086593+03
3081	7	11	8	11	19	join_stg_payments	2026-12-16 12:28:42.086613+03
3082	7	12	8	12	19	join_stg_payments	2026-12-16 12:28:42.08663+03
3083	7	13	8	13	19	join_stg_payments	2026-12-16 12:28:42.086647+03
3084	7	14	8	14	19	join_stg_payments	2026-12-16 12:28:42.086875+03
3085	7	15	8	15	19	join_stg_payments	2026-12-16 12:28:42.086931+03
3086	7	16	8	16	19	join_stg_payments	2026-12-16 12:28:42.086958+03
3087	7	17	8	17	19	join_stg_payments	2026-12-16 12:28:42.086969+03
3088	7	19	8	19	19	join_stg_payments	2026-12-16 12:28:42.086981+03
3089	7	20	8	20	19	join_stg_payments	2026-12-16 12:28:42.086993+03
3090	7	21	8	21	19	join_stg_payments	2026-12-16 12:28:42.087015+03
3091	7	22	8	22	19	join_stg_payments	2026-12-16 12:28:42.087025+03
3092	7	23	8	23	19	join_stg_payments	2026-12-16 12:28:42.087034+03
3093	7	24	8	24	19	join_stg_payments	2026-12-16 12:28:42.087052+03
3094	7	25	8	25	19	join_stg_payments	2026-12-16 12:28:42.087061+03
3095	7	26	8	26	19	join_stg_payments	2026-12-16 12:28:42.087079+03
3096	7	27	8	27	19	join_stg_payments	2026-12-16 12:28:42.087097+03
3097	7	28	8	28	19	join_stg_payments	2026-12-16 12:28:42.087222+03
3098	7	29	8	29	19	join_stg_payments	2026-12-16 12:28:42.087245+03
3099	7	30	8	30	19	join_stg_payments	2026-12-16 12:28:42.087308+03
3100	7	31	8	31	19	join_stg_payments	2026-12-16 12:28:42.087325+03
3101	7	32	8	32	19	join_stg_payments	2026-12-16 12:28:42.08734+03
3102	7	33	8	33	19	join_stg_payments	2026-12-16 12:28:42.087355+03
3103	7	34	8	34	19	join_stg_payments	2026-12-16 12:28:42.087375+03
3104	7	35	8	35	19	join_stg_payments	2026-12-16 12:28:42.087391+03
3105	7	37	8	37	19	join_stg_payments	2026-12-16 12:28:42.087406+03
3106	7	38	8	38	19	join_stg_payments	2026-12-16 12:28:42.087439+03
3107	7	39	8	39	19	join_stg_payments	2026-12-16 12:28:42.087454+03
3108	7	40	8	40	19	join_stg_payments	2026-12-16 12:28:42.087485+03
3109	7	41	8	41	19	join_stg_payments	2026-12-16 12:28:42.087501+03
3110	7	42	8	42	19	join_stg_payments	2026-12-16 12:28:42.087518+03
3111	7	43	8	43	19	join_stg_payments	2026-12-16 12:28:42.087534+03
3112	7	44	8	44	19	join_stg_payments	2026-12-16 12:28:42.08755+03
3113	7	45	8	45	19	join_stg_payments	2026-12-16 12:28:42.087567+03
3114	7	46	8	46	19	join_stg_payments	2026-12-16 12:28:42.087583+03
3115	7	47	8	47	19	join_stg_payments	2026-12-16 12:28:42.087598+03
3116	7	48	8	48	19	join_stg_payments	2026-12-16 12:28:42.087613+03
3117	7	49	8	49	19	join_stg_payments	2026-12-16 12:28:42.087628+03
3118	7	50	8	50	19	join_stg_payments	2026-12-16 12:28:42.087643+03
3119	7	51	8	51	19	join_stg_payments	2026-12-16 12:28:42.087658+03
3120	7	52	8	52	19	join_stg_payments	2026-12-16 12:28:42.087674+03
3121	7	53	8	53	19	join_stg_payments	2026-12-16 12:28:42.087697+03
3122	7	55	8	55	19	join_stg_payments	2026-12-16 12:28:42.087718+03
3123	7	56	8	56	19	join_stg_payments	2026-12-16 12:28:42.087734+03
3124	7	57	8	57	19	join_stg_payments	2026-12-16 12:28:42.08775+03
3125	7	58	8	58	19	join_stg_payments	2026-12-16 12:28:42.087765+03
3126	7	59	8	59	19	join_stg_payments	2026-12-16 12:28:42.087782+03
3127	7	60	8	60	19	join_stg_payments	2026-12-16 12:28:42.087799+03
3128	7	61	8	61	19	join_stg_payments	2026-12-16 12:28:42.087815+03
3129	7	62	8	62	19	join_stg_payments	2026-12-16 12:28:42.087849+03
3130	7	63	8	63	19	join_stg_payments	2026-12-16 12:28:42.08787+03
3131	7	64	8	64	19	join_stg_payments	2026-12-16 12:28:42.087904+03
3132	7	65	8	65	19	join_stg_payments	2026-12-16 12:28:42.087921+03
3133	7	66	8	66	19	join_stg_payments	2026-12-16 12:28:42.087942+03
3134	7	67	8	67	19	join_stg_payments	2026-12-16 12:28:42.087961+03
3135	7	68	8	68	19	join_stg_payments	2026-12-16 12:28:42.087979+03
3136	7	69	8	69	19	join_stg_payments	2026-12-16 12:28:42.087999+03
3137	7	70	8	70	19	join_stg_payments	2026-12-16 12:28:42.088025+03
3138	7	71	8	71	19	join_stg_payments	2026-12-16 12:28:42.088043+03
3139	7	73	8	73	19	join_stg_payments	2026-12-16 12:28:42.088066+03
3140	7	74	8	74	19	join_stg_payments	2026-12-16 12:28:42.088088+03
3141	7	75	8	75	19	join_stg_payments	2026-12-16 12:28:42.088108+03
3142	7	76	8	76	19	join_stg_payments	2026-12-16 12:28:42.088125+03
3143	7	77	8	77	19	join_stg_payments	2026-12-16 12:28:42.088146+03
3144	7	78	8	78	19	join_stg_payments	2026-12-16 12:28:42.088161+03
3145	7	79	8	79	19	join_stg_payments	2026-12-16 12:28:42.08819+03
3146	7	80	8	80	19	join_stg_payments	2026-12-16 12:28:42.088239+03
3147	7	81	8	81	19	join_stg_payments	2026-12-16 12:28:42.088272+03
3148	7	82	8	82	19	join_stg_payments	2026-12-16 12:28:42.088296+03
3149	7	83	8	83	19	join_stg_payments	2026-12-16 12:28:42.088317+03
3150	7	84	8	84	19	join_stg_payments	2026-12-16 12:28:42.08834+03
3151	7	85	8	85	19	join_stg_payments	2026-12-16 12:28:42.088385+03
3152	7	86	8	86	19	join_stg_payments	2026-12-16 12:28:42.088412+03
3153	7	87	8	87	19	join_stg_payments	2026-12-16 12:28:42.088442+03
3154	7	88	8	88	19	join_stg_payments	2026-12-16 12:28:42.088461+03
3155	7	89	8	89	19	join_stg_payments	2026-12-16 12:28:42.088477+03
3156	7	91	8	91	19	join_stg_payments	2026-12-16 12:28:42.088492+03
3157	7	92	8	92	19	join_stg_payments	2026-12-16 12:28:42.08851+03
3158	7	93	8	93	19	join_stg_payments	2026-12-16 12:28:42.088527+03
3159	7	94	8	94	19	join_stg_payments	2026-12-16 12:28:42.088543+03
3160	7	95	8	95	19	join_stg_payments	2026-12-16 12:28:42.088561+03
3161	7	96	8	96	19	join_stg_payments	2026-12-16 12:28:42.088599+03
3162	7	97	8	97	19	join_stg_payments	2026-12-16 12:28:42.088615+03
3163	7	98	8	98	19	join_stg_payments	2026-12-16 12:28:42.088644+03
3164	7	99	8	99	19	join_stg_payments	2026-12-16 12:28:42.088663+03
3165	7	100	8	100	19	join_stg_payments	2026-12-16 12:28:42.088683+03
3166	7	101	8	101	19	join_stg_payments	2026-12-16 12:28:42.088996+03
3167	7	102	8	102	19	join_stg_payments	2026-12-16 12:28:42.089022+03
3168	7	103	8	103	19	join_stg_payments	2026-12-16 12:28:42.089037+03
3169	7	104	8	104	19	join_stg_payments	2026-12-16 12:28:42.089059+03
3170	7	105	8	105	19	join_stg_payments	2026-12-16 12:28:42.089075+03
3171	7	106	8	106	19	join_stg_payments	2026-12-16 12:28:42.089094+03
3172	7	107	8	107	19	join_stg_payments	2026-12-16 12:28:42.089113+03
3173	7	109	8	109	19	join_stg_payments	2026-12-16 12:28:42.089129+03
3174	7	110	8	110	19	join_stg_payments	2026-12-16 12:28:42.089147+03
3175	7	111	8	111	19	join_stg_payments	2026-12-16 12:28:42.089163+03
3176	7	112	8	112	19	join_stg_payments	2026-12-16 12:28:42.089181+03
3177	7	113	8	113	19	join_stg_payments	2026-12-16 12:28:42.089204+03
3178	7	114	8	114	19	join_stg_payments	2026-12-16 12:28:42.089221+03
3179	7	115	8	115	19	join_stg_payments	2026-12-16 12:28:42.08924+03
3180	7	116	8	116	19	join_stg_payments	2026-12-16 12:28:42.089258+03
3181	7	117	8	117	19	join_stg_payments	2026-12-16 12:28:42.089277+03
3182	7	118	8	118	19	join_stg_payments	2026-12-16 12:28:42.089307+03
3183	7	119	8	119	19	join_stg_payments	2026-12-16 12:28:42.089326+03
3184	7	120	8	120	19	join_stg_payments	2026-12-16 12:28:42.08934+03
3185	7	121	8	121	19	join_stg_payments	2026-12-16 12:28:42.089356+03
3186	7	122	8	122	19	join_stg_payments	2026-12-16 12:28:42.08937+03
3187	7	123	8	123	19	join_stg_payments	2026-12-16 12:28:42.089384+03
3188	7	124	8	124	19	join_stg_payments	2026-12-16 12:28:42.089399+03
3189	7	125	8	125	19	join_stg_payments	2026-12-16 12:28:42.089412+03
3190	7	127	8	127	19	join_stg_payments	2026-12-16 12:28:42.089427+03
3191	7	128	8	128	19	join_stg_payments	2026-12-16 12:28:42.08944+03
3192	7	129	8	129	19	join_stg_payments	2026-12-16 12:28:42.089454+03
3193	7	130	8	130	19	join_stg_payments	2026-12-16 12:28:42.08948+03
3194	7	131	8	131	19	join_stg_payments	2026-12-16 12:28:42.089498+03
3195	7	132	8	132	19	join_stg_payments	2026-12-16 12:28:42.089514+03
3196	7	133	8	133	19	join_stg_payments	2026-12-16 12:28:42.089529+03
3197	7	134	8	134	19	join_stg_payments	2026-12-16 12:28:42.089546+03
3198	7	135	8	135	19	join_stg_payments	2026-12-16 12:28:42.089562+03
3199	7	136	8	136	19	join_stg_payments	2026-12-16 12:28:42.089578+03
3200	7	137	8	137	19	join_stg_payments	2026-12-16 12:28:42.089595+03
3201	7	138	8	138	19	join_stg_payments	2026-12-16 12:28:42.089614+03
3202	7	139	8	139	19	join_stg_payments	2026-12-16 12:28:42.089628+03
3203	7	140	8	140	19	join_stg_payments	2026-12-16 12:28:42.089641+03
3204	7	141	8	141	19	join_stg_payments	2026-12-16 12:28:42.08966+03
3205	7	142	8	142	19	join_stg_payments	2026-12-16 12:28:42.089677+03
3206	7	143	8	143	19	join_stg_payments	2026-12-16 12:28:42.089692+03
3207	7	145	8	145	19	join_stg_payments	2026-12-16 12:28:42.089721+03
3208	7	146	8	146	19	join_stg_payments	2026-12-16 12:28:42.089737+03
3209	7	147	8	147	19	join_stg_payments	2026-12-16 12:28:42.089756+03
3210	7	148	8	148	19	join_stg_payments	2026-12-16 12:28:42.089775+03
3211	7	149	8	149	19	join_stg_payments	2026-12-16 12:28:42.089791+03
3212	7	150	8	150	19	join_stg_payments	2026-12-16 12:28:42.08981+03
3213	7	151	8	151	19	join_stg_payments	2026-12-16 12:28:42.089832+03
3214	7	152	8	152	19	join_stg_payments	2026-12-16 12:28:42.089849+03
3215	7	153	8	153	19	join_stg_payments	2026-12-16 12:28:42.089868+03
3216	7	154	8	154	19	join_stg_payments	2026-12-16 12:28:42.089885+03
3217	7	155	8	155	19	join_stg_payments	2026-12-16 12:28:42.089906+03
3218	7	156	8	156	19	join_stg_payments	2026-12-16 12:28:42.089924+03
3219	7	157	8	157	19	join_stg_payments	2026-12-16 12:28:42.089941+03
3220	7	158	8	158	19	join_stg_payments	2026-12-16 12:28:42.089972+03
3221	7	159	8	159	19	join_stg_payments	2026-12-16 12:28:42.09+03
3222	7	160	8	160	19	join_stg_payments	2026-12-16 12:28:42.090018+03
3223	7	161	8	161	19	join_stg_payments	2026-12-16 12:28:42.090042+03
3224	7	163	8	163	19	join_stg_payments	2026-12-16 12:28:42.090065+03
3225	7	164	8	164	19	join_stg_payments	2026-12-16 12:28:42.090087+03
3226	7	165	8	165	19	join_stg_payments	2026-12-16 12:28:42.090107+03
3227	7	166	8	166	19	join_stg_payments	2026-12-16 12:28:42.090125+03
3228	7	167	8	167	19	join_stg_payments	2026-12-16 12:28:42.090144+03
3229	7	168	8	168	19	join_stg_payments	2026-12-16 12:28:42.090163+03
3230	7	169	8	169	19	join_stg_payments	2026-12-16 12:28:42.090181+03
3231	7	170	8	170	19	join_stg_payments	2026-12-16 12:28:42.090201+03
3232	7	171	8	171	19	join_stg_payments	2026-12-16 12:28:42.090218+03
3233	7	172	8	172	19	join_stg_payments	2026-12-16 12:28:42.090236+03
3234	7	173	8	173	19	join_stg_payments	2026-12-16 12:28:42.090252+03
3235	7	174	8	174	19	join_stg_payments	2026-12-16 12:28:42.09028+03
3236	7	175	8	175	19	join_stg_payments	2026-12-16 12:28:42.090315+03
3237	7	176	8	176	19	join_stg_payments	2026-12-16 12:28:42.090334+03
3238	7	177	8	177	19	join_stg_payments	2026-12-16 12:28:42.090357+03
3239	7	178	8	178	19	join_stg_payments	2026-12-16 12:28:42.09038+03
3240	7	179	8	179	19	join_stg_payments	2026-12-16 12:28:42.090404+03
3241	5	8	8	1	19	join_stg_customers	2026-12-16 12:28:42.096215+03
3242	5	15	8	2	19	join_stg_customers	2026-12-16 12:28:42.096321+03
3243	5	22	8	3	19	join_stg_customers	2026-12-16 12:28:42.096345+03
3244	5	29	8	4	19	join_stg_customers	2026-12-16 12:28:42.096364+03
3245	5	36	8	5	19	join_stg_customers	2026-12-16 12:28:42.096382+03
3246	5	43	8	6	19	join_stg_customers	2026-12-16 12:28:42.0964+03
3247	5	50	8	7	19	join_stg_customers	2026-12-16 12:28:42.096419+03
3248	5	57	8	8	19	join_stg_customers	2026-12-16 12:28:42.096454+03
3249	5	4	8	9	19	join_stg_customers	2026-12-16 12:28:42.096482+03
3250	5	11	8	10	19	join_stg_customers	2026-12-16 12:28:42.096502+03
3251	5	18	8	11	19	join_stg_customers	2026-12-16 12:28:42.096514+03
3252	5	25	8	12	19	join_stg_customers	2026-12-16 12:28:42.096526+03
3253	5	32	8	13	19	join_stg_customers	2026-12-16 12:28:42.096536+03
3254	5	39	8	14	19	join_stg_customers	2026-12-16 12:28:42.096598+03
3255	5	46	8	15	19	join_stg_customers	2026-12-16 12:28:42.096618+03
3256	5	53	8	16	19	join_stg_customers	2026-12-16 12:28:42.096632+03
3257	5	60	8	17	19	join_stg_customers	2026-12-16 12:28:42.096648+03
3258	5	14	8	19	19	join_stg_customers	2026-12-16 12:28:42.096658+03
3259	5	21	8	20	19	join_stg_customers	2026-12-16 12:28:42.096668+03
3260	5	28	8	21	19	join_stg_customers	2026-12-16 12:28:42.096683+03
3261	5	35	8	22	19	join_stg_customers	2026-12-16 12:28:42.0967+03
3262	5	42	8	23	19	join_stg_customers	2026-12-16 12:28:42.096716+03
3263	5	49	8	24	19	join_stg_customers	2026-12-16 12:28:42.096726+03
3264	5	56	8	25	19	join_stg_customers	2026-12-16 12:28:42.096736+03
3265	5	3	8	26	19	join_stg_customers	2026-12-16 12:28:42.096754+03
3266	5	10	8	27	19	join_stg_customers	2026-12-16 12:28:42.096771+03
3267	5	17	8	28	19	join_stg_customers	2026-12-16 12:28:42.096788+03
3268	5	24	8	29	19	join_stg_customers	2026-12-16 12:28:42.096804+03
3269	5	31	8	30	19	join_stg_customers	2026-12-16 12:28:42.096814+03
3270	5	38	8	31	19	join_stg_customers	2026-12-16 12:28:42.096823+03
3271	5	45	8	32	19	join_stg_customers	2026-12-16 12:28:42.096832+03
3272	5	52	8	33	19	join_stg_customers	2026-12-16 12:28:42.096844+03
3273	5	59	8	34	19	join_stg_customers	2026-12-16 12:28:42.096853+03
3274	5	6	8	35	19	join_stg_customers	2026-12-16 12:28:42.096863+03
3275	5	20	8	37	19	join_stg_customers	2026-12-16 12:28:42.096873+03
3276	5	27	8	38	19	join_stg_customers	2026-12-16 12:28:42.096885+03
3277	5	34	8	39	19	join_stg_customers	2026-12-16 12:28:42.0969+03
3278	5	41	8	40	19	join_stg_customers	2026-12-16 12:28:42.096909+03
3279	5	48	8	41	19	join_stg_customers	2026-12-16 12:28:42.096918+03
3280	5	55	8	42	19	join_stg_customers	2026-12-16 12:28:42.096928+03
3281	5	2	8	43	19	join_stg_customers	2026-12-16 12:28:42.096938+03
3282	5	9	8	44	19	join_stg_customers	2026-12-16 12:28:42.096948+03
3283	5	16	8	45	19	join_stg_customers	2026-12-16 12:28:42.096957+03
3284	5	23	8	46	19	join_stg_customers	2026-12-16 12:28:42.096966+03
3285	5	30	8	47	19	join_stg_customers	2026-12-16 12:28:42.09698+03
3286	5	37	8	48	19	join_stg_customers	2026-12-16 12:28:42.096997+03
3287	5	44	8	49	19	join_stg_customers	2026-12-16 12:28:42.097006+03
3288	5	51	8	50	19	join_stg_customers	2026-12-16 12:28:42.097015+03
3289	5	58	8	51	19	join_stg_customers	2026-12-16 12:28:42.097026+03
3290	5	5	8	52	19	join_stg_customers	2026-12-16 12:28:42.097035+03
3291	5	12	8	53	19	join_stg_customers	2026-12-16 12:28:42.097044+03
3292	5	26	8	55	19	join_stg_customers	2026-12-16 12:28:42.097054+03
3293	5	33	8	56	19	join_stg_customers	2026-12-16 12:28:42.097074+03
3294	5	40	8	57	19	join_stg_customers	2026-12-16 12:28:42.097091+03
3295	5	47	8	58	19	join_stg_customers	2026-12-16 12:28:42.097101+03
3296	5	54	8	59	19	join_stg_customers	2026-12-16 12:28:42.097112+03
3297	5	1	8	60	19	join_stg_customers	2026-12-16 12:28:42.09712+03
3298	5	8	8	61	19	join_stg_customers	2026-12-16 12:28:42.09713+03
3299	5	15	8	62	19	join_stg_customers	2026-12-16 12:28:42.097139+03
3300	5	22	8	63	19	join_stg_customers	2026-12-16 12:28:42.097149+03
3301	5	29	8	64	19	join_stg_customers	2026-12-16 12:28:42.097158+03
3302	5	36	8	65	19	join_stg_customers	2026-12-16 12:28:42.097168+03
3303	5	43	8	66	19	join_stg_customers	2026-12-16 12:28:42.09718+03
3304	5	50	8	67	19	join_stg_customers	2026-12-16 12:28:42.097197+03
3305	5	57	8	68	19	join_stg_customers	2026-12-16 12:28:42.097214+03
3306	5	4	8	69	19	join_stg_customers	2026-12-16 12:28:42.097229+03
3307	5	11	8	70	19	join_stg_customers	2026-12-16 12:28:42.097245+03
3308	5	18	8	71	19	join_stg_customers	2026-12-16 12:28:42.09726+03
3309	5	32	8	73	19	join_stg_customers	2026-12-16 12:28:42.097278+03
3310	5	39	8	74	19	join_stg_customers	2026-12-16 12:28:42.097295+03
3311	5	46	8	75	19	join_stg_customers	2026-12-16 12:28:42.097311+03
3312	5	53	8	76	19	join_stg_customers	2026-12-16 12:28:42.09733+03
3313	5	60	8	77	19	join_stg_customers	2026-12-16 12:28:42.097347+03
3314	5	7	8	78	19	join_stg_customers	2026-12-16 12:28:42.097364+03
3315	5	14	8	79	19	join_stg_customers	2026-12-16 12:28:42.097384+03
3316	5	21	8	80	19	join_stg_customers	2026-12-16 12:28:42.097424+03
3317	5	28	8	81	19	join_stg_customers	2026-12-16 12:28:42.097446+03
3318	5	35	8	82	19	join_stg_customers	2026-12-16 12:28:42.097461+03
3319	5	42	8	83	19	join_stg_customers	2026-12-16 12:28:42.097482+03
3320	5	49	8	84	19	join_stg_customers	2026-12-16 12:28:42.097502+03
3321	5	56	8	85	19	join_stg_customers	2026-12-16 12:28:42.097542+03
3322	5	3	8	86	19	join_stg_customers	2026-12-16 12:28:42.097553+03
3323	5	10	8	87	19	join_stg_customers	2026-12-16 12:28:42.097566+03
3324	5	17	8	88	19	join_stg_customers	2026-12-16 12:28:42.097577+03
3325	5	24	8	89	19	join_stg_customers	2026-12-16 12:28:42.097588+03
3326	5	38	8	91	19	join_stg_customers	2026-12-16 12:28:42.0976+03
3327	5	45	8	92	19	join_stg_customers	2026-12-16 12:28:42.09761+03
3328	5	52	8	93	19	join_stg_customers	2026-12-16 12:28:42.09763+03
3329	5	59	8	94	19	join_stg_customers	2026-12-16 12:28:42.097653+03
3330	5	6	8	95	19	join_stg_customers	2026-12-16 12:28:42.097666+03
3331	5	13	8	96	19	join_stg_customers	2026-12-16 12:28:42.097677+03
3332	5	20	8	97	19	join_stg_customers	2026-12-16 12:28:42.097687+03
3333	5	27	8	98	19	join_stg_customers	2026-12-16 12:28:42.097698+03
3334	5	34	8	99	19	join_stg_customers	2026-12-16 12:28:42.097707+03
3335	5	41	8	100	19	join_stg_customers	2026-12-16 12:28:42.097718+03
3336	5	48	8	101	19	join_stg_customers	2026-12-16 12:28:42.097732+03
3337	5	55	8	102	19	join_stg_customers	2026-12-16 12:28:42.098304+03
3338	5	2	8	103	19	join_stg_customers	2026-12-16 12:28:42.098328+03
3339	5	9	8	104	19	join_stg_customers	2026-12-16 12:28:42.098343+03
3340	5	16	8	105	19	join_stg_customers	2026-12-16 12:28:42.098354+03
3341	5	23	8	106	19	join_stg_customers	2026-12-16 12:28:42.098364+03
3342	5	30	8	107	19	join_stg_customers	2026-12-16 12:28:42.098417+03
3343	5	44	8	109	19	join_stg_customers	2026-12-16 12:28:42.098435+03
3344	5	51	8	110	19	join_stg_customers	2026-12-16 12:28:42.098445+03
3345	5	58	8	111	19	join_stg_customers	2026-12-16 12:28:42.098454+03
3346	5	5	8	112	19	join_stg_customers	2026-12-16 12:28:42.098466+03
3347	5	12	8	113	19	join_stg_customers	2026-12-16 12:28:42.098476+03
3348	5	19	8	114	19	join_stg_customers	2026-12-16 12:28:42.098486+03
3349	5	26	8	115	19	join_stg_customers	2026-12-16 12:28:42.098496+03
3350	5	33	8	116	19	join_stg_customers	2026-12-16 12:28:42.098505+03
3351	5	40	8	117	19	join_stg_customers	2026-12-16 12:28:42.098516+03
3352	5	47	8	118	19	join_stg_customers	2026-12-16 12:28:42.098525+03
3353	5	54	8	119	19	join_stg_customers	2026-12-16 12:28:42.098534+03
3354	5	1	8	120	19	join_stg_customers	2026-12-16 12:28:42.098555+03
3355	5	8	8	121	19	join_stg_customers	2026-12-16 12:28:42.098564+03
3356	5	15	8	122	19	join_stg_customers	2026-12-16 12:28:42.098574+03
3357	5	22	8	123	19	join_stg_customers	2026-12-16 12:28:42.098583+03
3358	5	29	8	124	19	join_stg_customers	2026-12-16 12:28:42.098614+03
3359	5	36	8	125	19	join_stg_customers	2026-12-16 12:28:42.098632+03
3360	5	50	8	127	19	join_stg_customers	2026-12-16 12:28:42.098645+03
3361	5	57	8	128	19	join_stg_customers	2026-12-16 12:28:42.098655+03
3362	5	4	8	129	19	join_stg_customers	2026-12-16 12:28:42.098664+03
3363	5	11	8	130	19	join_stg_customers	2026-12-16 12:28:42.098674+03
3364	5	18	8	131	19	join_stg_customers	2026-12-16 12:28:42.098686+03
3365	5	25	8	132	19	join_stg_customers	2026-12-16 12:28:42.098702+03
3366	5	32	8	133	19	join_stg_customers	2026-12-16 12:28:42.09872+03
3367	5	39	8	134	19	join_stg_customers	2026-12-16 12:28:42.098736+03
3368	5	46	8	135	19	join_stg_customers	2026-12-16 12:28:42.098746+03
3369	5	53	8	136	19	join_stg_customers	2026-12-16 12:28:42.098758+03
3370	5	60	8	137	19	join_stg_customers	2026-12-16 12:28:42.098768+03
3371	5	7	8	138	19	join_stg_customers	2026-12-16 12:28:42.098778+03
3372	5	14	8	139	19	join_stg_customers	2026-12-16 12:28:42.098787+03
3373	5	21	8	140	19	join_stg_customers	2026-12-16 12:28:42.098805+03
3374	5	28	8	141	19	join_stg_customers	2026-12-16 12:28:42.098824+03
3375	5	35	8	142	19	join_stg_customers	2026-12-16 12:28:42.098852+03
3376	5	42	8	143	19	join_stg_customers	2026-12-16 12:28:42.098867+03
3377	5	56	8	145	19	join_stg_customers	2026-12-16 12:28:42.098894+03
3378	5	3	8	146	19	join_stg_customers	2026-12-16 12:28:42.098906+03
3379	5	10	8	147	19	join_stg_customers	2026-12-16 12:28:42.098917+03
3380	5	17	8	148	19	join_stg_customers	2026-12-16 12:28:42.098934+03
3381	5	24	8	149	19	join_stg_customers	2026-12-16 12:28:42.098954+03
3382	5	31	8	150	19	join_stg_customers	2026-12-16 12:28:42.098978+03
3383	5	38	8	151	19	join_stg_customers	2026-12-16 12:28:42.099022+03
3384	5	45	8	152	19	join_stg_customers	2026-12-16 12:28:42.099033+03
3385	5	52	8	153	19	join_stg_customers	2026-12-16 12:28:42.099045+03
3386	5	59	8	154	19	join_stg_customers	2026-12-16 12:28:42.099057+03
3387	5	6	8	155	19	join_stg_customers	2026-12-16 12:28:42.099104+03
3388	5	13	8	156	19	join_stg_customers	2026-12-16 12:28:42.099126+03
3389	5	20	8	157	19	join_stg_customers	2026-12-16 12:28:42.099149+03
3390	5	27	8	158	19	join_stg_customers	2026-12-16 12:28:42.099163+03
3391	5	34	8	159	19	join_stg_customers	2026-12-16 12:28:42.099195+03
3392	5	41	8	160	19	join_stg_customers	2026-12-16 12:28:42.099218+03
3393	5	48	8	161	19	join_stg_customers	2026-12-16 12:28:42.099228+03
3394	5	2	8	163	19	join_stg_customers	2026-12-16 12:28:42.099238+03
3395	5	9	8	164	19	join_stg_customers	2026-12-16 12:28:42.099249+03
3396	5	16	8	165	19	join_stg_customers	2026-12-16 12:28:42.099261+03
3397	5	23	8	166	19	join_stg_customers	2026-12-16 12:28:42.099287+03
3398	5	30	8	167	19	join_stg_customers	2026-12-16 12:28:42.099298+03
3399	5	37	8	168	19	join_stg_customers	2026-12-16 12:28:42.099311+03
3400	5	44	8	169	19	join_stg_customers	2026-12-16 12:28:42.099321+03
3401	5	51	8	170	19	join_stg_customers	2026-12-16 12:28:42.099331+03
3402	5	58	8	171	19	join_stg_customers	2026-12-16 12:28:42.099341+03
3403	5	5	8	172	19	join_stg_customers	2026-12-16 12:28:42.09935+03
3404	5	12	8	173	19	join_stg_customers	2026-12-16 12:28:42.09936+03
3405	5	19	8	174	19	join_stg_customers	2026-12-16 12:28:42.09938+03
3406	5	26	8	175	19	join_stg_customers	2026-12-16 12:28:42.099406+03
3407	5	33	8	176	19	join_stg_customers	2026-12-16 12:28:42.099432+03
3408	5	40	8	177	19	join_stg_customers	2026-12-16 12:28:42.099459+03
3409	5	47	8	178	19	join_stg_customers	2026-12-16 12:28:42.099469+03
3410	5	54	8	179	19	join_stg_customers	2026-12-16 12:28:42.09948+03
3411	2	5	8	1	19	join_raw_products	2026-12-16 12:28:42.10371+03
3412	2	9	8	2	19	join_raw_products	2026-12-16 12:28:42.103964+03
3413	2	13	8	3	19	join_raw_products	2026-12-16 12:28:42.104003+03
3414	2	2	8	4	19	join_raw_products	2026-12-16 12:28:42.10405+03
3415	2	6	8	5	19	join_raw_products	2026-12-16 12:28:42.104113+03
3416	2	10	8	6	19	join_raw_products	2026-12-16 12:28:42.104131+03
3417	2	14	8	7	19	join_raw_products	2026-12-16 12:28:42.104158+03
3418	2	3	8	8	19	join_raw_products	2026-12-16 12:28:42.104173+03
3419	2	7	8	9	19	join_raw_products	2026-12-16 12:28:42.104185+03
3420	2	11	8	10	19	join_raw_products	2026-12-16 12:28:42.104227+03
3421	2	15	8	11	19	join_raw_products	2026-12-16 12:28:42.10424+03
3422	2	4	8	12	19	join_raw_products	2026-12-16 12:28:42.104257+03
3423	2	8	8	13	19	join_raw_products	2026-12-16 12:28:42.104279+03
3424	2	12	8	14	19	join_raw_products	2026-12-16 12:28:42.104301+03
3425	2	1	8	15	19	join_raw_products	2026-12-16 12:28:42.104316+03
3426	2	5	8	16	19	join_raw_products	2026-12-16 12:28:42.104329+03
3427	2	9	8	17	19	join_raw_products	2026-12-16 12:28:42.104344+03
3428	2	2	8	19	19	join_raw_products	2026-12-16 12:28:42.104367+03
3429	2	6	8	20	19	join_raw_products	2026-12-16 12:28:42.10438+03
3430	2	10	8	21	19	join_raw_products	2026-12-16 12:28:42.10458+03
3431	2	14	8	22	19	join_raw_products	2026-12-16 12:28:42.104594+03
3432	2	3	8	23	19	join_raw_products	2026-12-16 12:28:42.104605+03
3433	2	7	8	24	19	join_raw_products	2026-12-16 12:28:42.104618+03
3434	2	11	8	25	19	join_raw_products	2026-12-16 12:28:42.10464+03
3435	2	15	8	26	19	join_raw_products	2026-12-16 12:28:42.104662+03
3436	2	4	8	27	19	join_raw_products	2026-12-16 12:28:42.104674+03
3437	2	8	8	28	19	join_raw_products	2026-12-16 12:28:42.104684+03
3438	2	12	8	29	19	join_raw_products	2026-12-16 12:28:42.104723+03
3439	2	1	8	30	19	join_raw_products	2026-12-16 12:28:42.10474+03
3440	2	5	8	31	19	join_raw_products	2026-12-16 12:28:42.104762+03
3441	2	9	8	32	19	join_raw_products	2026-12-16 12:28:42.104772+03
3442	2	13	8	33	19	join_raw_products	2026-12-16 12:28:42.104783+03
3443	2	2	8	34	19	join_raw_products	2026-12-16 12:28:42.104797+03
3444	2	6	8	35	19	join_raw_products	2026-12-16 12:28:42.104806+03
3445	2	14	8	37	19	join_raw_products	2026-12-16 12:28:42.104816+03
3446	2	3	8	38	19	join_raw_products	2026-12-16 12:28:42.104839+03
3447	2	7	8	39	19	join_raw_products	2026-12-16 12:28:42.104848+03
3448	2	11	8	40	19	join_raw_products	2026-12-16 12:28:42.104857+03
3449	2	15	8	41	19	join_raw_products	2026-12-16 12:28:42.104866+03
3450	2	4	8	42	19	join_raw_products	2026-12-16 12:28:42.104875+03
3451	2	8	8	43	19	join_raw_products	2026-12-16 12:28:42.104886+03
3452	2	12	8	44	19	join_raw_products	2026-12-16 12:28:42.1049+03
3453	2	1	8	45	19	join_raw_products	2026-12-16 12:28:42.104915+03
3454	2	5	8	46	19	join_raw_products	2026-12-16 12:28:42.104928+03
3455	2	9	8	47	19	join_raw_products	2026-12-16 12:28:42.104938+03
3456	2	13	8	48	19	join_raw_products	2026-12-16 12:28:42.104947+03
3457	2	2	8	49	19	join_raw_products	2026-12-16 12:28:42.104969+03
3458	2	6	8	50	19	join_raw_products	2026-12-16 12:28:42.104983+03
3459	2	10	8	51	19	join_raw_products	2026-12-16 12:28:42.104993+03
3460	2	14	8	52	19	join_raw_products	2026-12-16 12:28:42.105002+03
3461	2	3	8	53	19	join_raw_products	2026-12-16 12:28:42.105012+03
3462	2	11	8	55	19	join_raw_products	2026-12-16 12:28:42.105025+03
3463	2	15	8	56	19	join_raw_products	2026-12-16 12:28:42.105034+03
3464	2	4	8	57	19	join_raw_products	2026-12-16 12:28:42.105048+03
3465	2	8	8	58	19	join_raw_products	2026-12-16 12:28:42.105063+03
3466	2	12	8	59	19	join_raw_products	2026-12-16 12:28:42.105076+03
3467	2	1	8	60	19	join_raw_products	2026-12-16 12:28:42.105086+03
3468	2	5	8	61	19	join_raw_products	2026-12-16 12:28:42.105095+03
3469	2	9	8	62	19	join_raw_products	2026-12-16 12:28:42.105106+03
3470	2	13	8	63	19	join_raw_products	2026-12-16 12:28:42.10512+03
3471	2	2	8	64	19	join_raw_products	2026-12-16 12:28:42.105129+03
3472	2	6	8	65	19	join_raw_products	2026-12-16 12:28:42.105147+03
3473	2	10	8	66	19	join_raw_products	2026-12-16 12:28:42.105172+03
3474	2	14	8	67	19	join_raw_products	2026-12-16 12:28:42.105182+03
3475	2	3	8	68	19	join_raw_products	2026-12-16 12:28:42.105191+03
3476	2	7	8	69	19	join_raw_products	2026-12-16 12:28:42.105205+03
3477	2	11	8	70	19	join_raw_products	2026-12-16 12:28:42.105216+03
3478	2	15	8	71	19	join_raw_products	2026-12-16 12:28:42.105225+03
3479	2	8	8	73	19	join_raw_products	2026-12-16 12:28:42.105242+03
3480	2	12	8	74	19	join_raw_products	2026-12-16 12:28:42.105254+03
3481	2	1	8	75	19	join_raw_products	2026-12-16 12:28:42.105284+03
3482	2	5	8	76	19	join_raw_products	2026-12-16 12:28:42.1053+03
3483	2	9	8	77	19	join_raw_products	2026-12-16 12:28:42.105315+03
3484	2	13	8	78	19	join_raw_products	2026-12-16 12:28:42.105325+03
3485	2	2	8	79	19	join_raw_products	2026-12-16 12:28:42.105338+03
3486	2	6	8	80	19	join_raw_products	2026-12-16 12:28:42.105348+03
3487	2	10	8	81	19	join_raw_products	2026-12-16 12:28:42.105358+03
3488	2	14	8	82	19	join_raw_products	2026-12-16 12:28:42.105375+03
3489	2	3	8	83	19	join_raw_products	2026-12-16 12:28:42.105386+03
3490	2	7	8	84	19	join_raw_products	2026-12-16 12:28:42.105411+03
3491	2	11	8	85	19	join_raw_products	2026-12-16 12:28:42.105423+03
3492	2	15	8	86	19	join_raw_products	2026-12-16 12:28:42.105432+03
3493	2	4	8	87	19	join_raw_products	2026-12-16 12:28:42.105443+03
3494	2	8	8	88	19	join_raw_products	2026-12-16 12:28:42.105452+03
3495	2	12	8	89	19	join_raw_products	2026-12-16 12:28:42.105462+03
3496	2	5	8	91	19	join_raw_products	2026-12-16 12:28:42.105471+03
3497	2	9	8	92	19	join_raw_products	2026-12-16 12:28:42.105481+03
3498	2	13	8	93	19	join_raw_products	2026-12-16 12:28:42.105489+03
3499	2	2	8	94	19	join_raw_products	2026-12-16 12:28:42.105497+03
3500	2	6	8	95	19	join_raw_products	2026-12-16 12:28:42.105506+03
3501	2	10	8	96	19	join_raw_products	2026-12-16 12:28:42.105515+03
3502	2	14	8	97	19	join_raw_products	2026-12-16 12:28:42.105523+03
3503	2	3	8	98	19	join_raw_products	2026-12-16 12:28:42.105532+03
3504	2	7	8	99	19	join_raw_products	2026-12-16 12:28:42.10554+03
3505	2	11	8	100	19	join_raw_products	2026-12-16 12:28:42.105548+03
3506	2	15	8	101	19	join_raw_products	2026-12-16 12:28:42.105556+03
3507	2	4	8	102	19	join_raw_products	2026-12-16 12:28:42.105565+03
3508	2	8	8	103	19	join_raw_products	2026-12-16 12:28:42.105574+03
3509	2	12	8	104	19	join_raw_products	2026-12-16 12:28:42.105584+03
3510	2	1	8	105	19	join_raw_products	2026-12-16 12:28:42.105592+03
3511	2	5	8	106	19	join_raw_products	2026-12-16 12:28:42.1056+03
3512	2	9	8	107	19	join_raw_products	2026-12-16 12:28:42.105615+03
3513	2	2	8	109	19	join_raw_products	2026-12-16 12:28:42.105627+03
3514	2	6	8	110	19	join_raw_products	2026-12-16 12:28:42.105635+03
3515	2	10	8	111	19	join_raw_products	2026-12-16 12:28:42.105644+03
3516	2	14	8	112	19	join_raw_products	2026-12-16 12:28:42.105655+03
3517	2	3	8	113	19	join_raw_products	2026-12-16 12:28:42.105665+03
3518	2	7	8	114	19	join_raw_products	2026-12-16 12:28:42.105703+03
3519	2	11	8	115	19	join_raw_products	2026-12-16 12:28:42.105713+03
3520	2	15	8	116	19	join_raw_products	2026-12-16 12:28:42.105723+03
3521	2	4	8	117	19	join_raw_products	2026-12-16 12:28:42.105733+03
3522	2	8	8	118	19	join_raw_products	2026-12-16 12:28:42.105743+03
3523	2	12	8	119	19	join_raw_products	2026-12-16 12:28:42.105751+03
3524	2	1	8	120	19	join_raw_products	2026-12-16 12:28:42.10576+03
3525	2	5	8	121	19	join_raw_products	2026-12-16 12:28:42.105768+03
3526	2	9	8	122	19	join_raw_products	2026-12-16 12:28:42.105777+03
3527	2	13	8	123	19	join_raw_products	2026-12-16 12:28:42.105786+03
3528	2	2	8	124	19	join_raw_products	2026-12-16 12:28:42.105794+03
3529	2	6	8	125	19	join_raw_products	2026-12-16 12:28:42.105803+03
3530	2	14	8	127	19	join_raw_products	2026-12-16 12:28:42.105815+03
3531	2	3	8	128	19	join_raw_products	2026-12-16 12:28:42.105831+03
3532	2	7	8	129	19	join_raw_products	2026-12-16 12:28:42.105847+03
3533	2	11	8	130	19	join_raw_products	2026-12-16 12:28:42.105856+03
3534	2	15	8	131	19	join_raw_products	2026-12-16 12:28:42.105867+03
3535	2	4	8	132	19	join_raw_products	2026-12-16 12:28:42.105876+03
3536	2	8	8	133	19	join_raw_products	2026-12-16 12:28:42.10589+03
3537	2	12	8	134	19	join_raw_products	2026-12-16 12:28:42.105899+03
3538	2	1	8	135	19	join_raw_products	2026-12-16 12:28:42.105908+03
3539	2	5	8	136	19	join_raw_products	2026-12-16 12:28:42.105917+03
3540	2	9	8	137	19	join_raw_products	2026-12-16 12:28:42.105928+03
3541	2	13	8	138	19	join_raw_products	2026-12-16 12:28:42.105944+03
3542	2	2	8	139	19	join_raw_products	2026-12-16 12:28:42.105955+03
3543	2	6	8	140	19	join_raw_products	2026-12-16 12:28:42.105965+03
3544	2	10	8	141	19	join_raw_products	2026-12-16 12:28:42.105975+03
3545	2	14	8	142	19	join_raw_products	2026-12-16 12:28:42.105984+03
3546	2	3	8	143	19	join_raw_products	2026-12-16 12:28:42.105993+03
3547	2	11	8	145	19	join_raw_products	2026-12-16 12:28:42.106003+03
3548	2	15	8	146	19	join_raw_products	2026-12-16 12:28:42.106012+03
3549	2	4	8	147	19	join_raw_products	2026-12-16 12:28:42.106022+03
3550	2	8	8	148	19	join_raw_products	2026-12-16 12:28:42.106031+03
3551	2	12	8	149	19	join_raw_products	2026-12-16 12:28:42.106044+03
3552	2	1	8	150	19	join_raw_products	2026-12-16 12:28:42.106058+03
3553	2	5	8	151	19	join_raw_products	2026-12-16 12:28:42.106069+03
3554	2	9	8	152	19	join_raw_products	2026-12-16 12:28:42.106078+03
3555	2	13	8	153	19	join_raw_products	2026-12-16 12:28:42.106088+03
3556	2	2	8	154	19	join_raw_products	2026-12-16 12:28:42.106097+03
3557	2	6	8	155	19	join_raw_products	2026-12-16 12:28:42.106107+03
3558	2	10	8	156	19	join_raw_products	2026-12-16 12:28:42.106116+03
3559	2	14	8	157	19	join_raw_products	2026-12-16 12:28:42.106126+03
3560	2	3	8	158	19	join_raw_products	2026-12-16 12:28:42.106141+03
3561	2	7	8	159	19	join_raw_products	2026-12-16 12:28:42.106151+03
3562	2	11	8	160	19	join_raw_products	2026-12-16 12:28:42.10616+03
3563	2	15	8	161	19	join_raw_products	2026-12-16 12:28:42.106172+03
3564	2	8	8	163	19	join_raw_products	2026-12-16 12:28:42.106181+03
3565	2	12	8	164	19	join_raw_products	2026-12-16 12:28:42.10619+03
3566	2	1	8	165	19	join_raw_products	2026-12-16 12:28:42.1062+03
3567	2	5	8	166	19	join_raw_products	2026-12-16 12:28:42.10621+03
3568	2	9	8	167	19	join_raw_products	2026-12-16 12:28:42.106219+03
3569	2	13	8	168	19	join_raw_products	2026-12-16 12:28:42.106232+03
3570	2	2	8	169	19	join_raw_products	2026-12-16 12:28:42.106242+03
3571	2	6	8	170	19	join_raw_products	2026-12-16 12:28:42.106251+03
3572	2	10	8	171	19	join_raw_products	2026-12-16 12:28:42.106264+03
3573	2	14	8	172	19	join_raw_products	2026-12-16 12:28:42.106281+03
3574	2	3	8	173	19	join_raw_products	2026-12-16 12:28:42.106325+03
3575	2	7	8	174	19	join_raw_products	2026-12-16 12:28:42.106349+03
3576	2	11	8	175	19	join_raw_products	2026-12-16 12:28:42.106366+03
3577	2	15	8	176	19	join_raw_products	2026-12-16 12:28:42.106383+03
3578	2	4	8	177	19	join_raw_products	2026-12-16 12:28:42.106398+03
3579	2	8	8	178	19	join_raw_products	2026-12-16 12:28:42.106415+03
3580	2	12	8	179	19	join_raw_products	2026-12-16 12:28:42.10643+03
3581	8	1	9	2026-12-02:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.111455+03
3582	8	2	9	2026-12-03:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.111506+03
3583	8	3	9	2026-12-04:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.11152+03
3584	8	4	9	2026-12-05:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.111532+03
3585	8	5	9	2026-12-06:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.111543+03
3586	8	6	9	2026-12-07:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.111555+03
3587	8	7	9	2026-12-08:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.111573+03
3588	8	8	9	2026-12-09:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.111584+03
3589	8	9	9	2026-12-10:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.111605+03
3590	8	10	9	2026-12-01:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.111615+03
3591	8	11	9	2026-12-02:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.111626+03
3592	8	12	9	2026-12-03:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.111636+03
3593	8	13	9	2026-12-04:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.111651+03
3594	8	14	9	2026-12-05:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.111667+03
3595	8	15	9	2026-12-06:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.111686+03
3596	8	16	9	2026-12-07:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.111695+03
3597	8	17	9	2026-12-08:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.111705+03
3598	8	19	9	2026-12-10:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.111716+03
3599	8	20	9	2026-12-01:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.111743+03
3600	8	21	9	2026-12-02:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.111753+03
3601	8	22	9	2026-12-03:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.11181+03
3602	8	23	9	2026-12-04:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.111829+03
3603	8	24	9	2026-12-05:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.111965+03
3604	8	25	9	2026-12-06:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.111981+03
3605	8	26	9	2026-12-07:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.111991+03
3606	8	27	9	2026-12-08:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112008+03
3607	8	28	9	2026-12-09:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112024+03
3608	8	29	9	2026-12-10:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112034+03
3609	8	30	9	2026-12-01:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112044+03
3610	8	31	9	2026-12-02:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112054+03
3611	8	32	9	2026-12-03:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112064+03
3612	8	33	9	2026-12-04:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112073+03
3613	8	34	9	2026-12-05:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112083+03
3614	8	35	9	2026-12-06:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.1121+03
3615	8	37	9	2026-12-08:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112114+03
3616	8	38	9	2026-12-09:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112123+03
3617	8	39	9	2026-12-10:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112133+03
3618	8	40	9	2026-12-01:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112143+03
3619	8	41	9	2026-12-02:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112153+03
3620	8	42	9	2026-12-03:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112166+03
3621	8	43	9	2026-12-04:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112183+03
3622	8	44	9	2026-12-05:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112193+03
3623	8	45	9	2026-12-06:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112202+03
3624	8	46	9	2026-12-07:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112212+03
3625	8	47	9	2026-12-08:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112222+03
3626	8	48	9	2026-12-09:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112235+03
3627	8	49	9	2026-12-10:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112244+03
3628	8	50	9	2026-12-01:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112324+03
3629	8	51	9	2026-12-02:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112336+03
3630	8	52	9	2026-12-03:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112346+03
3631	8	53	9	2026-12-04:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112358+03
3632	8	55	9	2026-12-06:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112375+03
3633	8	56	9	2026-12-07:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112391+03
3634	8	57	9	2026-12-08:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112407+03
3635	8	58	9	2026-12-09:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112417+03
3636	8	59	9	2026-12-10:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112443+03
3637	8	60	9	2026-12-01:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112459+03
3638	8	61	9	2026-12-02:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112469+03
3639	8	62	9	2026-12-03:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112478+03
3640	8	63	9	2026-12-04:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112488+03
3641	8	64	9	2026-12-05:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112497+03
3642	8	65	9	2026-12-06:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112507+03
3643	8	66	9	2026-12-07:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112516+03
3644	8	67	9	2026-12-08:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112542+03
3645	8	68	9	2026-12-09:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112564+03
3646	8	69	9	2026-12-10:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112574+03
3647	8	70	9	2026-12-01:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112584+03
3648	8	71	9	2026-12-02:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112594+03
3649	8	73	9	2026-12-04:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112608+03
3650	8	74	9	2026-12-05:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112623+03
3651	8	75	9	2026-12-06:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112633+03
3652	8	76	9	2026-12-07:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112643+03
3653	8	77	9	2026-12-08:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112652+03
3654	8	78	9	2026-12-09:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112661+03
3655	8	79	9	2026-12-10:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112671+03
3656	8	80	9	2026-12-01:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.11268+03
3657	8	81	9	2026-12-02:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.11269+03
3658	8	82	9	2026-12-03:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112699+03
3659	8	83	9	2026-12-04:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112709+03
3660	8	84	9	2026-12-05:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112718+03
3661	8	85	9	2026-12-06:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112729+03
3662	8	86	9	2026-12-07:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112739+03
3663	8	87	9	2026-12-08:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112748+03
3664	8	88	9	2026-12-09:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112758+03
3665	8	89	9	2026-12-10:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112767+03
3666	8	91	9	2026-12-02:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112776+03
3667	8	92	9	2026-12-03:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112785+03
3668	8	93	9	2026-12-04:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112795+03
3669	8	94	9	2026-12-05:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112834+03
3670	8	95	9	2026-12-06:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112845+03
3671	8	96	9	2026-12-07:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112854+03
3672	8	97	9	2026-12-08:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112863+03
3673	8	98	9	2026-12-09:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112877+03
3674	8	99	9	2026-12-10:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112893+03
3675	8	100	9	2026-12-01:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112902+03
3676	8	101	9	2026-12-02:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.112913+03
3677	8	102	9	2026-12-03:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112923+03
3678	8	103	9	2026-12-04:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112932+03
3679	8	104	9	2026-12-05:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.112942+03
3680	8	105	9	2026-12-06:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.112951+03
3681	8	106	9	2026-12-07:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.112965+03
3682	8	107	9	2026-12-08:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.112981+03
3683	8	109	9	2026-12-10:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.11299+03
3684	8	110	9	2026-12-01:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113+03
3685	8	111	9	2026-12-02:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.11301+03
3686	8	112	9	2026-12-03:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.113019+03
3687	8	113	9	2026-12-04:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113033+03
3688	8	114	9	2026-12-05:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113051+03
3689	8	115	9	2026-12-06:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113062+03
3690	8	116	9	2026-12-07:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.113071+03
3691	8	117	9	2026-12-08:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113089+03
3692	8	118	9	2026-12-09:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113099+03
3693	8	119	9	2026-12-10:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113109+03
3694	8	120	9	2026-12-01:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113118+03
3695	8	121	9	2026-12-02:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113128+03
3696	8	122	9	2026-12-03:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113137+03
3697	8	123	9	2026-12-04:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113147+03
3698	8	124	9	2026-12-05:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113156+03
3699	8	125	9	2026-12-06:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113166+03
3700	8	127	9	2026-12-08:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.113176+03
3701	8	128	9	2026-12-09:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113192+03
3702	8	129	9	2026-12-10:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113202+03
3703	8	130	9	2026-12-01:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113291+03
3704	8	131	9	2026-12-02:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.113307+03
3705	8	132	9	2026-12-03:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113326+03
3706	8	133	9	2026-12-04:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113345+03
3707	8	134	9	2026-12-05:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113355+03
3708	8	135	9	2026-12-06:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113364+03
3709	8	136	9	2026-12-07:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113374+03
3710	8	137	9	2026-12-08:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113392+03
3711	8	138	9	2026-12-09:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113408+03
3712	8	139	9	2026-12-10:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113434+03
3713	8	140	9	2026-12-01:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113444+03
3714	8	141	9	2026-12-02:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113454+03
3715	8	142	9	2026-12-03:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.113471+03
3716	8	143	9	2026-12-04:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113481+03
3717	8	145	9	2026-12-06:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113491+03
3718	8	146	9	2026-12-07:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.1135+03
3719	8	147	9	2026-12-08:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113577+03
3720	8	148	9	2026-12-09:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113597+03
3721	8	149	9	2026-12-10:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113607+03
3722	8	150	9	2026-12-01:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113616+03
3723	8	151	9	2026-12-02:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113634+03
3724	8	152	9	2026-12-03:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113643+03
3725	8	153	9	2026-12-04:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.11366+03
3726	8	154	9	2026-12-05:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113678+03
3727	8	155	9	2026-12-06:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113754+03
3728	8	156	9	2026-12-07:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113766+03
3729	8	157	9	2026-12-08:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.113779+03
3730	8	158	9	2026-12-09:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113797+03
3731	8	159	9	2026-12-10:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.11381+03
3732	8	160	9	2026-12-01:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113819+03
3733	8	161	9	2026-12-02:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.113829+03
3734	8	163	9	2026-12-04:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113838+03
3735	8	164	9	2026-12-05:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113847+03
3736	8	165	9	2026-12-06:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113857+03
3737	8	166	9	2026-12-07:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113894+03
3738	8	167	9	2026-12-08:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113905+03
3739	8	168	9	2026-12-09:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113914+03
3740	8	169	9	2026-12-10:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113924+03
3741	8	170	9	2026-12-01:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113933+03
3742	8	171	9	2026-12-02:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.113945+03
3743	8	172	9	2026-12-03:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.113962+03
3744	8	173	9	2026-12-04:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.113973+03
3745	8	174	9	2026-12-05:Audio	20	agg_daily_category_revenue	2026-12-16 12:28:42.113983+03
3746	8	175	9	2026-12-06:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.113993+03
3747	8	176	9	2026-12-07:Accessories	20	agg_daily_category_revenue	2026-12-16 12:28:42.114002+03
3748	8	177	9	2026-12-08:Electronics	20	agg_daily_category_revenue	2026-12-16 12:28:42.114012+03
3749	8	178	9	2026-12-09:Home	20	agg_daily_category_revenue	2026-12-16 12:28:42.114021+03
3750	8	179	9	2026-12-10:Books	20	agg_daily_category_revenue	2026-12-16 12:28:42.11403+03
\.


--
-- Data for Name: row_events_2026_09; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_events_2026_09 (event_id, changed_at, asset_id, record_pk, old_record_pk, operation, txid, db_user, app_name, run_id, old_data, new_data, changed_fields, source_refs) FROM stdin;
\.


--
-- Data for Name: row_events_2026_10; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_events_2026_10 (event_id, changed_at, asset_id, record_pk, old_record_pk, operation, txid, db_user, app_name, run_id, old_data, new_data, changed_fields, source_refs) FROM stdin;
\.


--
-- Data for Name: row_events_2026_11; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_events_2026_11 (event_id, changed_at, asset_id, record_pk, old_record_pk, operation, txid, db_user, app_name, run_id, old_data, new_data, changed_fields, source_refs) FROM stdin;
\.


--
-- Data for Name: row_events_2026_12; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_events_2026_12 (event_id, changed_at, asset_id, record_pk, old_record_pk, operation, txid, db_user, app_name, run_id, old_data, new_data, changed_fields, source_refs) FROM stdin;
1	2026-12-16 12:28:41.643583+03	1	1	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user1@shopmail.ru", "phone": "+79161000137", "full_name": "Иванов Алексей #1", "customer_id": 1, "registered_at": "2026-10-01T10:00:00+03:00"}	{"city": "Москва", "email": "user1@shopmail.ru", "phone": "+79161000137", "full_name": "Иванов Алексей #1", "customer_id": 1, "registered_at": "2026-10-01T10:00:00+03:00"}	\N
2	2026-12-16 12:28:41.647457+03	1	2	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user2@shopmail.ru", "phone": "+79161000274", "full_name": "Петрова Мария #2", "customer_id": 2, "registered_at": "2026-10-01T11:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user2@shopmail.ru", "phone": "+79161000274", "full_name": "Петрова Мария #2", "customer_id": 2, "registered_at": "2026-10-01T11:00:00+03:00"}	\N
3	2026-12-16 12:28:41.647679+03	1	3	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user3@shopmail.ru", "phone": "+79161000411", "full_name": "Смирнов Дмитрий #3", "customer_id": 3, "registered_at": "2026-10-01T12:00:00+03:00"}	{"city": "Казань", "email": "user3@shopmail.ru", "phone": "+79161000411", "full_name": "Смирнов Дмитрий #3", "customer_id": 3, "registered_at": "2026-10-01T12:00:00+03:00"}	\N
4	2026-12-16 12:28:41.647957+03	1	4	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user4@shopmail.ru", "phone": "+79161000548", "full_name": "Кузнецова Анна #4", "customer_id": 4, "registered_at": "2026-10-01T13:00:00+03:00"}	{"city": "Екатеринбург", "email": "user4@shopmail.ru", "phone": "+79161000548", "full_name": "Кузнецова Анна #4", "customer_id": 4, "registered_at": "2026-10-01T13:00:00+03:00"}	\N
5	2026-12-16 12:28:41.648192+03	1	5	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user5@shopmail.ru", "phone": "+79161000685", "full_name": "Соколов Максим #5", "customer_id": 5, "registered_at": "2026-10-01T14:00:00+03:00"}	{"city": "Новосибирск", "email": "user5@shopmail.ru", "phone": "+79161000685", "full_name": "Соколов Максим #5", "customer_id": 5, "registered_at": "2026-10-01T14:00:00+03:00"}	\N
6	2026-12-16 12:28:41.64837+03	1	6	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user6@shopmail.ru", "phone": "+79161000822", "full_name": "Попова Елена #6", "customer_id": 6, "registered_at": "2026-10-01T15:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user6@shopmail.ru", "phone": "+79161000822", "full_name": "Попова Елена #6", "customer_id": 6, "registered_at": "2026-10-01T15:00:00+03:00"}	\N
7	2026-12-16 12:28:41.648527+03	1	7	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user7@shopmail.ru", "phone": "+79161000959", "full_name": "Лебедев Артём #7", "customer_id": 7, "registered_at": "2026-10-01T16:00:00+03:00"}	{"city": "Москва", "email": "user7@shopmail.ru", "phone": "+79161000959", "full_name": "Лебедев Артём #7", "customer_id": 7, "registered_at": "2026-10-01T16:00:00+03:00"}	\N
8	2026-12-16 12:28:41.648588+03	1	8	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user8@shopmail.ru", "phone": "+79161001096", "full_name": "Козлова Дарья #8", "customer_id": 8, "registered_at": "2026-10-01T17:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user8@shopmail.ru", "phone": "+79161001096", "full_name": "Козлова Дарья #8", "customer_id": 8, "registered_at": "2026-10-01T17:00:00+03:00"}	\N
9	2026-12-16 12:28:41.648662+03	1	9	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user9@shopmail.ru", "phone": "+79161001233", "full_name": "Новиков Иван #9", "customer_id": 9, "registered_at": "2026-10-01T18:00:00+03:00"}	{"city": "Казань", "email": "user9@shopmail.ru", "phone": "+79161001233", "full_name": "Новиков Иван #9", "customer_id": 9, "registered_at": "2026-10-01T18:00:00+03:00"}	\N
10	2026-12-16 12:28:41.648716+03	1	10	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user10@shopmail.ru", "phone": "+79161001370", "full_name": "Морозова Ольга #10", "customer_id": 10, "registered_at": "2026-10-01T19:00:00+03:00"}	{"city": "Екатеринбург", "email": "user10@shopmail.ru", "phone": "+79161001370", "full_name": "Морозова Ольга #10", "customer_id": 10, "registered_at": "2026-10-01T19:00:00+03:00"}	\N
11	2026-12-16 12:28:41.648775+03	1	11	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user11@shopmail.ru", "phone": "+79161001507", "full_name": "Волков Сергей #11", "customer_id": 11, "registered_at": "2026-10-01T20:00:00+03:00"}	{"city": "Новосибирск", "email": "user11@shopmail.ru", "phone": "+79161001507", "full_name": "Волков Сергей #11", "customer_id": 11, "registered_at": "2026-10-01T20:00:00+03:00"}	\N
12	2026-12-16 12:28:41.648828+03	1	12	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user12@shopmail.ru", "phone": "+79161001644", "full_name": "Фёдорова Наталья #12", "customer_id": 12, "registered_at": "2026-10-01T21:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user12@shopmail.ru", "phone": "+79161001644", "full_name": "Фёдорова Наталья #12", "customer_id": 12, "registered_at": "2026-10-01T21:00:00+03:00"}	\N
13	2026-12-16 12:28:41.648878+03	1	13	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user13@shopmail.ru", "phone": "+79161001781", "full_name": "Зайцев Кирилл #13", "customer_id": 13, "registered_at": "2026-10-01T22:00:00+03:00"}	{"city": "Москва", "email": "user13@shopmail.ru", "phone": "+79161001781", "full_name": "Зайцев Кирилл #13", "customer_id": 13, "registered_at": "2026-10-01T22:00:00+03:00"}	\N
14	2026-12-16 12:28:41.648941+03	1	14	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user14@shopmail.ru", "phone": "+79161001918", "full_name": "Павлова Виктория #14", "customer_id": 14, "registered_at": "2026-10-01T23:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user14@shopmail.ru", "phone": "+79161001918", "full_name": "Павлова Виктория #14", "customer_id": 14, "registered_at": "2026-10-01T23:00:00+03:00"}	\N
15	2026-12-16 12:28:41.649769+03	1	15	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user15@shopmail.ru", "phone": "+79161002055", "full_name": "Семёнов Никита #15", "customer_id": 15, "registered_at": "2026-10-02T00:00:00+03:00"}	{"city": "Казань", "email": "user15@shopmail.ru", "phone": "+79161002055", "full_name": "Семёнов Никита #15", "customer_id": 15, "registered_at": "2026-10-02T00:00:00+03:00"}	\N
16	2026-12-16 12:28:41.649836+03	1	16	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user16@shopmail.ru", "phone": "+79161002192", "full_name": "Иванов Алексей #16", "customer_id": 16, "registered_at": "2026-10-02T01:00:00+03:00"}	{"city": "Екатеринбург", "email": "user16@shopmail.ru", "phone": "+79161002192", "full_name": "Иванов Алексей #16", "customer_id": 16, "registered_at": "2026-10-02T01:00:00+03:00"}	\N
17	2026-12-16 12:28:41.649896+03	1	17	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user17@shopmail.ru", "phone": "+79161002329", "full_name": "Петрова Мария #17", "customer_id": 17, "registered_at": "2026-10-02T02:00:00+03:00"}	{"city": "Новосибирск", "email": "user17@shopmail.ru", "phone": "+79161002329", "full_name": "Петрова Мария #17", "customer_id": 17, "registered_at": "2026-10-02T02:00:00+03:00"}	\N
18	2026-12-16 12:28:41.649946+03	1	18	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user18@shopmail.ru", "phone": "+79161002466", "full_name": "Смирнов Дмитрий #18", "customer_id": 18, "registered_at": "2026-10-02T03:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user18@shopmail.ru", "phone": "+79161002466", "full_name": "Смирнов Дмитрий #18", "customer_id": 18, "registered_at": "2026-10-02T03:00:00+03:00"}	\N
19	2026-12-16 12:28:41.649995+03	1	19	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user19@shopmail.ru", "phone": "+79161002603", "full_name": "Кузнецова Анна #19", "customer_id": 19, "registered_at": "2026-10-02T04:00:00+03:00"}	{"city": "Москва", "email": "user19@shopmail.ru", "phone": "+79161002603", "full_name": "Кузнецова Анна #19", "customer_id": 19, "registered_at": "2026-10-02T04:00:00+03:00"}	\N
20	2026-12-16 12:28:41.650047+03	1	20	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user20@shopmail.ru", "phone": "+79161002740", "full_name": "Соколов Максим #20", "customer_id": 20, "registered_at": "2026-10-02T05:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user20@shopmail.ru", "phone": "+79161002740", "full_name": "Соколов Максим #20", "customer_id": 20, "registered_at": "2026-10-02T05:00:00+03:00"}	\N
21	2026-12-16 12:28:41.650096+03	1	21	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user21@shopmail.ru", "phone": "+79161002877", "full_name": "Попова Елена #21", "customer_id": 21, "registered_at": "2026-10-02T06:00:00+03:00"}	{"city": "Казань", "email": "user21@shopmail.ru", "phone": "+79161002877", "full_name": "Попова Елена #21", "customer_id": 21, "registered_at": "2026-10-02T06:00:00+03:00"}	\N
22	2026-12-16 12:28:41.650145+03	1	22	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user22@shopmail.ru", "phone": "+79161003014", "full_name": "Лебедев Артём #22", "customer_id": 22, "registered_at": "2026-10-02T07:00:00+03:00"}	{"city": "Екатеринбург", "email": "user22@shopmail.ru", "phone": "+79161003014", "full_name": "Лебедев Артём #22", "customer_id": 22, "registered_at": "2026-10-02T07:00:00+03:00"}	\N
23	2026-12-16 12:28:41.650198+03	1	23	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user23@shopmail.ru", "phone": "+79161003151", "full_name": "Козлова Дарья #23", "customer_id": 23, "registered_at": "2026-10-02T08:00:00+03:00"}	{"city": "Новосибирск", "email": "user23@shopmail.ru", "phone": "+79161003151", "full_name": "Козлова Дарья #23", "customer_id": 23, "registered_at": "2026-10-02T08:00:00+03:00"}	\N
24	2026-12-16 12:28:41.650385+03	1	24	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user24@shopmail.ru", "phone": "+79161003288", "full_name": "Новиков Иван #24", "customer_id": 24, "registered_at": "2026-10-02T09:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user24@shopmail.ru", "phone": "+79161003288", "full_name": "Новиков Иван #24", "customer_id": 24, "registered_at": "2026-10-02T09:00:00+03:00"}	\N
25	2026-12-16 12:28:41.650448+03	1	25	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user25@shopmail.ru", "phone": "+79161003425", "full_name": "Морозова Ольга #25", "customer_id": 25, "registered_at": "2026-10-02T10:00:00+03:00"}	{"city": "Москва", "email": "user25@shopmail.ru", "phone": "+79161003425", "full_name": "Морозова Ольга #25", "customer_id": 25, "registered_at": "2026-10-02T10:00:00+03:00"}	\N
26	2026-12-16 12:28:41.650498+03	1	26	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user26@shopmail.ru", "phone": "+79161003562", "full_name": "Волков Сергей #26", "customer_id": 26, "registered_at": "2026-10-02T11:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user26@shopmail.ru", "phone": "+79161003562", "full_name": "Волков Сергей #26", "customer_id": 26, "registered_at": "2026-10-02T11:00:00+03:00"}	\N
27	2026-12-16 12:28:41.650548+03	1	27	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user27@shopmail.ru", "phone": "+79161003699", "full_name": "Фёдорова Наталья #27", "customer_id": 27, "registered_at": "2026-10-02T12:00:00+03:00"}	{"city": "Казань", "email": "user27@shopmail.ru", "phone": "+79161003699", "full_name": "Фёдорова Наталья #27", "customer_id": 27, "registered_at": "2026-10-02T12:00:00+03:00"}	\N
28	2026-12-16 12:28:41.650626+03	1	28	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user28@shopmail.ru", "phone": "+79161003836", "full_name": "Зайцев Кирилл #28", "customer_id": 28, "registered_at": "2026-10-02T13:00:00+03:00"}	{"city": "Екатеринбург", "email": "user28@shopmail.ru", "phone": "+79161003836", "full_name": "Зайцев Кирилл #28", "customer_id": 28, "registered_at": "2026-10-02T13:00:00+03:00"}	\N
29	2026-12-16 12:28:41.650715+03	1	29	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user29@shopmail.ru", "phone": "+79161003973", "full_name": "Павлова Виктория #29", "customer_id": 29, "registered_at": "2026-10-02T14:00:00+03:00"}	{"city": "Новосибирск", "email": "user29@shopmail.ru", "phone": "+79161003973", "full_name": "Павлова Виктория #29", "customer_id": 29, "registered_at": "2026-10-02T14:00:00+03:00"}	\N
30	2026-12-16 12:28:41.650792+03	1	30	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user30@shopmail.ru", "phone": "+79161004110", "full_name": "Семёнов Никита #30", "customer_id": 30, "registered_at": "2026-10-02T15:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user30@shopmail.ru", "phone": "+79161004110", "full_name": "Семёнов Никита #30", "customer_id": 30, "registered_at": "2026-10-02T15:00:00+03:00"}	\N
31	2026-12-16 12:28:41.650867+03	1	31	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user31@shopmail.ru", "phone": "+79161004247", "full_name": "Иванов Алексей #31", "customer_id": 31, "registered_at": "2026-10-02T16:00:00+03:00"}	{"city": "Москва", "email": "user31@shopmail.ru", "phone": "+79161004247", "full_name": "Иванов Алексей #31", "customer_id": 31, "registered_at": "2026-10-02T16:00:00+03:00"}	\N
32	2026-12-16 12:28:41.650922+03	1	32	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user32@shopmail.ru", "phone": "+79161004384", "full_name": "Петрова Мария #32", "customer_id": 32, "registered_at": "2026-10-02T17:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user32@shopmail.ru", "phone": "+79161004384", "full_name": "Петрова Мария #32", "customer_id": 32, "registered_at": "2026-10-02T17:00:00+03:00"}	\N
33	2026-12-16 12:28:41.650975+03	1	33	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user33@shopmail.ru", "phone": "+79161004521", "full_name": "Смирнов Дмитрий #33", "customer_id": 33, "registered_at": "2026-10-02T18:00:00+03:00"}	{"city": "Казань", "email": "user33@shopmail.ru", "phone": "+79161004521", "full_name": "Смирнов Дмитрий #33", "customer_id": 33, "registered_at": "2026-10-02T18:00:00+03:00"}	\N
34	2026-12-16 12:28:41.651025+03	1	34	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user34@shopmail.ru", "phone": "+79161004658", "full_name": "Кузнецова Анна #34", "customer_id": 34, "registered_at": "2026-10-02T19:00:00+03:00"}	{"city": "Екатеринбург", "email": "user34@shopmail.ru", "phone": "+79161004658", "full_name": "Кузнецова Анна #34", "customer_id": 34, "registered_at": "2026-10-02T19:00:00+03:00"}	\N
35	2026-12-16 12:28:41.651077+03	1	35	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user35@shopmail.ru", "phone": "+79161004795", "full_name": "Соколов Максим #35", "customer_id": 35, "registered_at": "2026-10-02T20:00:00+03:00"}	{"city": "Новосибирск", "email": "user35@shopmail.ru", "phone": "+79161004795", "full_name": "Соколов Максим #35", "customer_id": 35, "registered_at": "2026-10-02T20:00:00+03:00"}	\N
36	2026-12-16 12:28:41.65113+03	1	36	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user36@shopmail.ru", "phone": "+79161004932", "full_name": "Попова Елена #36", "customer_id": 36, "registered_at": "2026-10-02T21:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user36@shopmail.ru", "phone": "+79161004932", "full_name": "Попова Елена #36", "customer_id": 36, "registered_at": "2026-10-02T21:00:00+03:00"}	\N
37	2026-12-16 12:28:41.651179+03	1	37	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user37@shopmail.ru", "phone": "+79161005069", "full_name": "Лебедев Артём #37", "customer_id": 37, "registered_at": "2026-10-02T22:00:00+03:00"}	{"city": "Москва", "email": "user37@shopmail.ru", "phone": "+79161005069", "full_name": "Лебедев Артём #37", "customer_id": 37, "registered_at": "2026-10-02T22:00:00+03:00"}	\N
38	2026-12-16 12:28:41.651241+03	1	38	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user38@shopmail.ru", "phone": "+79161005206", "full_name": "Козлова Дарья #38", "customer_id": 38, "registered_at": "2026-10-02T23:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user38@shopmail.ru", "phone": "+79161005206", "full_name": "Козлова Дарья #38", "customer_id": 38, "registered_at": "2026-10-02T23:00:00+03:00"}	\N
39	2026-12-16 12:28:41.651303+03	1	39	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user39@shopmail.ru", "phone": "+79161005343", "full_name": "Новиков Иван #39", "customer_id": 39, "registered_at": "2026-10-03T00:00:00+03:00"}	{"city": "Казань", "email": "user39@shopmail.ru", "phone": "+79161005343", "full_name": "Новиков Иван #39", "customer_id": 39, "registered_at": "2026-10-03T00:00:00+03:00"}	\N
40	2026-12-16 12:28:41.651356+03	1	40	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user40@shopmail.ru", "phone": "+79161005480", "full_name": "Морозова Ольга #40", "customer_id": 40, "registered_at": "2026-10-03T01:00:00+03:00"}	{"city": "Екатеринбург", "email": "user40@shopmail.ru", "phone": "+79161005480", "full_name": "Морозова Ольга #40", "customer_id": 40, "registered_at": "2026-10-03T01:00:00+03:00"}	\N
41	2026-12-16 12:28:41.651523+03	1	41	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user41@shopmail.ru", "phone": "+79161005617", "full_name": "Волков Сергей #41", "customer_id": 41, "registered_at": "2026-10-03T02:00:00+03:00"}	{"city": "Новосибирск", "email": "user41@shopmail.ru", "phone": "+79161005617", "full_name": "Волков Сергей #41", "customer_id": 41, "registered_at": "2026-10-03T02:00:00+03:00"}	\N
42	2026-12-16 12:28:41.651575+03	1	42	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user42@shopmail.ru", "phone": "+79161005754", "full_name": "Фёдорова Наталья #42", "customer_id": 42, "registered_at": "2026-10-03T03:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user42@shopmail.ru", "phone": "+79161005754", "full_name": "Фёдорова Наталья #42", "customer_id": 42, "registered_at": "2026-10-03T03:00:00+03:00"}	\N
43	2026-12-16 12:28:41.651627+03	1	43	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user43@shopmail.ru", "phone": "+79161005891", "full_name": "Зайцев Кирилл #43", "customer_id": 43, "registered_at": "2026-10-03T04:00:00+03:00"}	{"city": "Москва", "email": "user43@shopmail.ru", "phone": "+79161005891", "full_name": "Зайцев Кирилл #43", "customer_id": 43, "registered_at": "2026-10-03T04:00:00+03:00"}	\N
44	2026-12-16 12:28:41.651726+03	1	44	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user44@shopmail.ru", "phone": "+79161006028", "full_name": "Павлова Виктория #44", "customer_id": 44, "registered_at": "2026-10-03T05:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user44@shopmail.ru", "phone": "+79161006028", "full_name": "Павлова Виктория #44", "customer_id": 44, "registered_at": "2026-10-03T05:00:00+03:00"}	\N
45	2026-12-16 12:28:41.651818+03	1	45	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user45@shopmail.ru", "phone": "+79161006165", "full_name": "Семёнов Никита #45", "customer_id": 45, "registered_at": "2026-10-03T06:00:00+03:00"}	{"city": "Казань", "email": "user45@shopmail.ru", "phone": "+79161006165", "full_name": "Семёнов Никита #45", "customer_id": 45, "registered_at": "2026-10-03T06:00:00+03:00"}	\N
46	2026-12-16 12:28:41.652085+03	1	46	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user46@shopmail.ru", "phone": "+79161006302", "full_name": "Иванов Алексей #46", "customer_id": 46, "registered_at": "2026-10-03T07:00:00+03:00"}	{"city": "Екатеринбург", "email": "user46@shopmail.ru", "phone": "+79161006302", "full_name": "Иванов Алексей #46", "customer_id": 46, "registered_at": "2026-10-03T07:00:00+03:00"}	\N
47	2026-12-16 12:28:41.652203+03	1	47	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user47@shopmail.ru", "phone": "+79161006439", "full_name": "Петрова Мария #47", "customer_id": 47, "registered_at": "2026-10-03T08:00:00+03:00"}	{"city": "Новосибирск", "email": "user47@shopmail.ru", "phone": "+79161006439", "full_name": "Петрова Мария #47", "customer_id": 47, "registered_at": "2026-10-03T08:00:00+03:00"}	\N
48	2026-12-16 12:28:41.652318+03	1	48	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user48@shopmail.ru", "phone": "+79161006576", "full_name": "Смирнов Дмитрий #48", "customer_id": 48, "registered_at": "2026-10-03T09:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user48@shopmail.ru", "phone": "+79161006576", "full_name": "Смирнов Дмитрий #48", "customer_id": 48, "registered_at": "2026-10-03T09:00:00+03:00"}	\N
49	2026-12-16 12:28:41.652414+03	1	49	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user49@shopmail.ru", "phone": "+79161006713", "full_name": "Кузнецова Анна #49", "customer_id": 49, "registered_at": "2026-10-03T10:00:00+03:00"}	{"city": "Москва", "email": "user49@shopmail.ru", "phone": "+79161006713", "full_name": "Кузнецова Анна #49", "customer_id": 49, "registered_at": "2026-10-03T10:00:00+03:00"}	\N
50	2026-12-16 12:28:41.652522+03	1	50	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user50@shopmail.ru", "phone": "+79161006850", "full_name": "Соколов Максим #50", "customer_id": 50, "registered_at": "2026-10-03T11:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user50@shopmail.ru", "phone": "+79161006850", "full_name": "Соколов Максим #50", "customer_id": 50, "registered_at": "2026-10-03T11:00:00+03:00"}	\N
51	2026-12-16 12:28:41.652608+03	1	51	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user51@shopmail.ru", "phone": "+79161006987", "full_name": "Попова Елена #51", "customer_id": 51, "registered_at": "2026-10-03T12:00:00+03:00"}	{"city": "Казань", "email": "user51@shopmail.ru", "phone": "+79161006987", "full_name": "Попова Елена #51", "customer_id": 51, "registered_at": "2026-10-03T12:00:00+03:00"}	\N
52	2026-12-16 12:28:41.652777+03	1	52	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user52@shopmail.ru", "phone": "+79161007124", "full_name": "Лебедев Артём #52", "customer_id": 52, "registered_at": "2026-10-03T13:00:00+03:00"}	{"city": "Екатеринбург", "email": "user52@shopmail.ru", "phone": "+79161007124", "full_name": "Лебедев Артём #52", "customer_id": 52, "registered_at": "2026-10-03T13:00:00+03:00"}	\N
53	2026-12-16 12:28:41.652893+03	1	53	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user53@shopmail.ru", "phone": "+79161007261", "full_name": "Козлова Дарья #53", "customer_id": 53, "registered_at": "2026-10-03T14:00:00+03:00"}	{"city": "Новосибирск", "email": "user53@shopmail.ru", "phone": "+79161007261", "full_name": "Козлова Дарья #53", "customer_id": 53, "registered_at": "2026-10-03T14:00:00+03:00"}	\N
54	2026-12-16 12:28:41.653829+03	1	54	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user54@shopmail.ru", "phone": "+79161007398", "full_name": "Новиков Иван #54", "customer_id": 54, "registered_at": "2026-10-03T15:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user54@shopmail.ru", "phone": "+79161007398", "full_name": "Новиков Иван #54", "customer_id": 54, "registered_at": "2026-10-03T15:00:00+03:00"}	\N
55	2026-12-16 12:28:41.654229+03	1	55	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Москва", "email": "user55@shopmail.ru", "phone": "+79161007535", "full_name": "Морозова Ольга #55", "customer_id": 55, "registered_at": "2026-10-03T16:00:00+03:00"}	{"city": "Москва", "email": "user55@shopmail.ru", "phone": "+79161007535", "full_name": "Морозова Ольга #55", "customer_id": 55, "registered_at": "2026-10-03T16:00:00+03:00"}	\N
56	2026-12-16 12:28:41.654361+03	1	56	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Санкт-Петербург", "email": "user56@shopmail.ru", "phone": "+79161007672", "full_name": "Волков Сергей #56", "customer_id": 56, "registered_at": "2026-10-03T17:00:00+03:00"}	{"city": "Санкт-Петербург", "email": "user56@shopmail.ru", "phone": "+79161007672", "full_name": "Волков Сергей #56", "customer_id": 56, "registered_at": "2026-10-03T17:00:00+03:00"}	\N
57	2026-12-16 12:28:41.654505+03	1	57	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Казань", "email": "user57@shopmail.ru", "phone": "+79161007809", "full_name": "Фёдорова Наталья #57", "customer_id": 57, "registered_at": "2026-10-03T18:00:00+03:00"}	{"city": "Казань", "email": "user57@shopmail.ru", "phone": "+79161007809", "full_name": "Фёдорова Наталья #57", "customer_id": 57, "registered_at": "2026-10-03T18:00:00+03:00"}	\N
58	2026-12-16 12:28:41.654647+03	1	58	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Екатеринбург", "email": "user58@shopmail.ru", "phone": "+79161007946", "full_name": "Зайцев Кирилл #58", "customer_id": 58, "registered_at": "2026-10-03T19:00:00+03:00"}	{"city": "Екатеринбург", "email": "user58@shopmail.ru", "phone": "+79161007946", "full_name": "Зайцев Кирилл #58", "customer_id": 58, "registered_at": "2026-10-03T19:00:00+03:00"}	\N
59	2026-12-16 12:28:41.654738+03	1	59	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Новосибирск", "email": "user59@shopmail.ru", "phone": "+79161008083", "full_name": "Павлова Виктория #59", "customer_id": 59, "registered_at": "2026-10-03T20:00:00+03:00"}	{"city": "Новосибирск", "email": "user59@shopmail.ru", "phone": "+79161008083", "full_name": "Павлова Виктория #59", "customer_id": 59, "registered_at": "2026-10-03T20:00:00+03:00"}	\N
60	2026-12-16 12:28:41.654836+03	1	60	\N	I	1405	postgres	pglineage-app	1	\N	{"city": "Нижний Новгород", "email": "user60@shopmail.ru", "phone": "+79161008220", "full_name": "Семёнов Никита #60", "customer_id": 60, "registered_at": "2026-10-03T21:00:00+03:00"}	{"city": "Нижний Новгород", "email": "user60@shopmail.ru", "phone": "+79161008220", "full_name": "Семёнов Никита #60", "customer_id": 60, "registered_at": "2026-10-03T21:00:00+03:00"}	\N
61	2026-12-16 12:28:41.662142+03	2	1	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "EL-101", "category": "Electronics", "product_id": 1, "unit_price": 6490.00, "product_name": "Механическая клавиатура K87"}	{"sku": "EL-101", "category": "Electronics", "product_id": 1, "unit_price": 6490.00, "product_name": "Механическая клавиатура K87"}	\N
62	2026-12-16 12:28:41.662377+03	2	2	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "EL-102", "category": "Electronics", "product_id": 2, "unit_price": 4290.00, "product_name": "Беспроводная мышь Pro X"}	{"sku": "EL-102", "category": "Electronics", "product_id": 2, "unit_price": 4290.00, "product_name": "Беспроводная мышь Pro X"}	\N
63	2026-12-16 12:28:41.662506+03	2	3	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "EL-103", "category": "Electronics", "product_id": 3, "unit_price": 24990.00, "product_name": "Монитор 27\\" IPS 144Hz"}	{"sku": "EL-103", "category": "Electronics", "product_id": 3, "unit_price": 24990.00, "product_name": "Монитор 27\\" IPS 144Hz"}	\N
64	2026-12-16 12:28:41.662623+03	2	4	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "EL-104", "category": "Electronics", "product_id": 4, "unit_price": 3850.00, "product_name": "USB-C док-станция 8-в-1"}	{"sku": "EL-104", "category": "Electronics", "product_id": 4, "unit_price": 3850.00, "product_name": "USB-C док-станция 8-в-1"}	\N
65	2026-12-16 12:28:41.662732+03	2	5	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "AU-201", "category": "Audio", "product_id": 5, "unit_price": 11900.00, "product_name": "Наушники Studio ANC"}	{"sku": "AU-201", "category": "Audio", "product_id": 5, "unit_price": 11900.00, "product_name": "Наушники Studio ANC"}	\N
66	2026-12-16 12:28:41.662858+03	2	6	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "AU-202", "category": "Audio", "product_id": 6, "unit_price": 8750.00, "product_name": "Конденсаторный микрофон PodMic"}	{"sku": "AU-202", "category": "Audio", "product_id": 6, "unit_price": 8750.00, "product_name": "Конденсаторный микрофон PodMic"}	\N
67	2026-12-16 12:28:41.662929+03	2	7	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "AU-203", "category": "Audio", "product_id": 7, "unit_price": 5300.00, "product_name": "Портативная колонка BassGo"}	{"sku": "AU-203", "category": "Audio", "product_id": 7, "unit_price": 5300.00, "product_name": "Портативная колонка BassGo"}	\N
68	2026-12-16 12:28:41.663081+03	2	8	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "HM-301", "category": "Home", "product_id": 8, "unit_price": 3200.00, "product_name": "Умная настольная лампа LED"}	{"sku": "HM-301", "category": "Home", "product_id": 8, "unit_price": 3200.00, "product_name": "Умная настольная лампа LED"}	\N
69	2026-12-16 12:28:41.663155+03	2	9	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "HM-302", "category": "Home", "product_id": 9, "unit_price": 6800.00, "product_name": "Увлажнитель воздуха MistPro"}	{"sku": "HM-302", "category": "Home", "product_id": 9, "unit_price": 6800.00, "product_name": "Увлажнитель воздуха MistPro"}	\N
70	2026-12-16 12:28:41.663378+03	2	10	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "HM-303", "category": "Home", "product_id": 10, "unit_price": 18500.00, "product_name": "Кофеварка рожковая Barista"}	{"sku": "HM-303", "category": "Home", "product_id": 10, "unit_price": 18500.00, "product_name": "Кофеварка рожковая Barista"}	\N
71	2026-12-16 12:28:41.663439+03	2	11	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "BK-401", "category": "Books", "product_id": 11, "unit_price": 2450.00, "product_name": "PostgreSQL 18 изнутри (книга)"}	{"sku": "BK-401", "category": "Books", "product_id": 11, "unit_price": 2450.00, "product_name": "PostgreSQL 18 изнутри (книга)"}	\N
72	2026-12-16 12:28:41.663491+03	2	12	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "BK-402", "category": "Books", "product_id": 12, "unit_price": 2950.00, "product_name": "Проектирование Data-Intensive"}	{"sku": "BK-402", "category": "Books", "product_id": 12, "unit_price": 2950.00, "product_name": "Проектирование Data-Intensive"}	\N
73	2026-12-16 12:28:41.663541+03	2	13	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "BK-403", "category": "Books", "product_id": 13, "unit_price": 2100.00, "product_name": "Архитектура современных DWH"}	{"sku": "BK-403", "category": "Books", "product_id": 13, "unit_price": 2100.00, "product_name": "Архитектура современных DWH"}	\N
74	2026-12-16 12:28:41.663591+03	2	14	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "AC-501", "category": "Accessories", "product_id": 14, "unit_price": 4900.00, "product_name": "Рюкзак для ноутбука 16\\""}	{"sku": "AC-501", "category": "Accessories", "product_id": 14, "unit_price": 4900.00, "product_name": "Рюкзак для ноутбука 16\\""}	\N
75	2026-12-16 12:28:41.66365+03	2	15	\N	I	1405	postgres	pglineage-app	1	\N	{"sku": "AC-502", "category": "Accessories", "product_id": 15, "unit_price": 1650.00, "product_name": "Коврик XXL Control"}	{"sku": "AC-502", "category": "Accessories", "product_id": 15, "unit_price": 1650.00, "product_name": "Коврик XXL Control"}	\N
76	2026-12-16 12:28:41.66679+03	3	1	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 1, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	{"order_id": 1, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	\N
77	2026-12-16 12:28:41.667001+03	3	2	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 2, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	{"order_id": 2, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	\N
78	2026-12-16 12:28:41.667131+03	3	3	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 3, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	{"order_id": 3, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	\N
79	2026-12-16 12:28:41.667243+03	3	4	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 4, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	{"order_id": 4, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	\N
80	2026-12-16 12:28:41.667349+03	3	5	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 5, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	{"order_id": 5, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	\N
81	2026-12-16 12:28:41.66745+03	3	6	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 6, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "completed"}	{"order_id": 6, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "completed"}	\N
82	2026-12-16 12:28:41.667513+03	3	7	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 7, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	{"order_id": 7, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	\N
83	2026-12-16 12:28:41.667566+03	3	8	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 8, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	{"order_id": 8, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	\N
84	2026-12-16 12:28:41.667653+03	3	9	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 9, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	{"order_id": 9, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	\N
85	2026-12-16 12:28:41.667705+03	3	10	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 10, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	{"order_id": 10, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	\N
86	2026-12-16 12:28:41.667757+03	3	11	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 11, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	{"order_id": 11, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	\N
87	2026-12-16 12:28:41.667807+03	3	12	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 12, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "completed"}	{"order_id": 12, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "completed"}	\N
88	2026-12-16 12:28:41.667857+03	3	13	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 13, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	{"order_id": 13, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	\N
89	2026-12-16 12:28:41.667924+03	3	14	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 14, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	{"order_id": 14, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	\N
90	2026-12-16 12:28:41.667975+03	3	15	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 15, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	{"order_id": 15, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	\N
91	2026-12-16 12:28:41.668025+03	3	16	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 16, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	{"order_id": 16, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	\N
92	2026-12-16 12:28:41.668075+03	3	17	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 17, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	{"order_id": 17, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	\N
93	2026-12-16 12:28:41.668124+03	3	18	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 18, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "cancelled"}	{"order_id": 18, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "cancelled"}	\N
94	2026-12-16 12:28:41.668192+03	3	19	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 19, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	{"order_id": 19, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	\N
95	2026-12-16 12:28:41.668288+03	3	20	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 20, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	{"order_id": 20, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	\N
96	2026-12-16 12:28:41.66835+03	3	21	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 21, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	{"order_id": 21, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	\N
97	2026-12-16 12:28:41.668552+03	3	22	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 22, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	{"order_id": 22, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	\N
98	2026-12-16 12:28:41.668611+03	3	23	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 23, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	{"order_id": 23, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	\N
99	2026-12-16 12:28:41.668661+03	3	24	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 24, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "completed"}	{"order_id": 24, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "completed"}	\N
100	2026-12-16 12:28:41.668736+03	3	25	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 25, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	{"order_id": 25, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	\N
101	2026-12-16 12:28:41.668787+03	3	26	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 26, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	{"order_id": 26, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	\N
102	2026-12-16 12:28:41.668837+03	3	27	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 27, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	{"order_id": 27, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	\N
103	2026-12-16 12:28:41.668886+03	3	28	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 28, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	{"order_id": 28, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	\N
104	2026-12-16 12:28:41.668937+03	3	29	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 29, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	{"order_id": 29, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	\N
105	2026-12-16 12:28:41.668986+03	3	30	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 30, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "completed"}	{"order_id": 30, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "completed"}	\N
106	2026-12-16 12:28:41.669034+03	3	31	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 31, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	{"order_id": 31, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	\N
107	2026-12-16 12:28:41.669084+03	3	32	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 32, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	{"order_id": 32, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	\N
108	2026-12-16 12:28:41.669132+03	3	33	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 33, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	{"order_id": 33, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	\N
109	2026-12-16 12:28:41.66918+03	3	34	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 34, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	{"order_id": 34, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	\N
110	2026-12-16 12:28:41.669232+03	3	35	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 35, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	{"order_id": 35, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	\N
111	2026-12-16 12:28:41.66928+03	3	36	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 36, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "cancelled"}	{"order_id": 36, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "cancelled"}	\N
112	2026-12-16 12:28:41.669328+03	3	37	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 37, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	{"order_id": 37, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	\N
113	2026-12-16 12:28:41.669378+03	3	38	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 38, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	{"order_id": 38, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	\N
114	2026-12-16 12:28:41.669427+03	3	39	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 39, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	{"order_id": 39, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	\N
115	2026-12-16 12:28:41.669475+03	3	40	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 40, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	{"order_id": 40, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	\N
116	2026-12-16 12:28:41.669608+03	3	41	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 41, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	{"order_id": 41, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	\N
117	2026-12-16 12:28:41.669661+03	3	42	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 42, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "completed"}	{"order_id": 42, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "completed"}	\N
118	2026-12-16 12:28:41.66971+03	3	43	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 43, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	{"order_id": 43, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	\N
119	2026-12-16 12:28:41.669761+03	3	44	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 44, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	{"order_id": 44, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	\N
120	2026-12-16 12:28:41.66981+03	3	45	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 45, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	{"order_id": 45, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	\N
121	2026-12-16 12:28:41.669859+03	3	46	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 46, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	{"order_id": 46, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	\N
122	2026-12-16 12:28:41.66991+03	3	47	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 47, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	{"order_id": 47, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	\N
123	2026-12-16 12:28:41.669958+03	3	48	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 48, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "completed"}	{"order_id": 48, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "completed"}	\N
124	2026-12-16 12:28:41.670089+03	3	49	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 49, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	{"order_id": 49, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	\N
125	2026-12-16 12:28:41.670144+03	3	50	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 50, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	{"order_id": 50, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	\N
126	2026-12-16 12:28:41.670194+03	3	51	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 51, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	{"order_id": 51, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	\N
127	2026-12-16 12:28:41.670244+03	3	52	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 52, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	{"order_id": 52, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	\N
128	2026-12-16 12:28:41.670295+03	3	53	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 53, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	{"order_id": 53, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	\N
129	2026-12-16 12:28:41.670345+03	3	54	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 54, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "cancelled"}	{"order_id": 54, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "cancelled"}	\N
130	2026-12-16 12:28:41.670393+03	3	55	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 55, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	{"order_id": 55, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	\N
131	2026-12-16 12:28:41.670443+03	3	56	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 56, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	{"order_id": 56, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	\N
132	2026-12-16 12:28:41.670527+03	3	57	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 57, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	{"order_id": 57, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	\N
133	2026-12-16 12:28:41.670579+03	3	58	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 58, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	{"order_id": 58, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	\N
134	2026-12-16 12:28:41.670629+03	3	59	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 59, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	{"order_id": 59, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	\N
135	2026-12-16 12:28:41.670678+03	3	60	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 60, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "completed"}	{"order_id": 60, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "completed"}	\N
136	2026-12-16 12:28:41.670729+03	3	61	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 61, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	{"order_id": 61, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	\N
137	2026-12-16 12:28:41.670778+03	3	62	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 62, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	{"order_id": 62, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	\N
138	2026-12-16 12:28:41.670826+03	3	63	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 63, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	{"order_id": 63, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	\N
139	2026-12-16 12:28:41.670876+03	3	64	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 64, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	{"order_id": 64, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	\N
140	2026-12-16 12:28:41.670924+03	3	65	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 65, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	{"order_id": 65, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	\N
141	2026-12-16 12:28:41.670973+03	3	66	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 66, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "completed"}	{"order_id": 66, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "completed"}	\N
142	2026-12-16 12:28:41.671023+03	3	67	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 67, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	{"order_id": 67, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	\N
143	2026-12-16 12:28:41.671071+03	3	68	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 68, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	{"order_id": 68, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	\N
144	2026-12-16 12:28:41.671119+03	3	69	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 69, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	{"order_id": 69, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	\N
145	2026-12-16 12:28:41.671169+03	3	70	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 70, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	{"order_id": 70, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	\N
146	2026-12-16 12:28:41.671217+03	3	71	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 71, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	{"order_id": 71, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	\N
147	2026-12-16 12:28:41.671265+03	3	72	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 72, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "cancelled"}	{"order_id": 72, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "cancelled"}	\N
148	2026-12-16 12:28:41.671337+03	3	73	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 73, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	{"order_id": 73, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	\N
149	2026-12-16 12:28:41.671387+03	3	74	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 74, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	{"order_id": 74, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	\N
150	2026-12-16 12:28:41.671436+03	3	75	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 75, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	{"order_id": 75, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	\N
151	2026-12-16 12:28:41.671548+03	3	76	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 76, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	{"order_id": 76, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	\N
152	2026-12-16 12:28:41.671602+03	3	77	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 77, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	{"order_id": 77, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	\N
153	2026-12-16 12:28:41.671653+03	3	78	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 78, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "completed"}	{"order_id": 78, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "completed"}	\N
154	2026-12-16 12:28:41.671704+03	3	79	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 79, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	{"order_id": 79, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	\N
155	2026-12-16 12:28:41.671753+03	3	80	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 80, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	{"order_id": 80, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	\N
156	2026-12-16 12:28:41.671803+03	3	81	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 81, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	{"order_id": 81, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	\N
157	2026-12-16 12:28:41.671853+03	3	82	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 82, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	{"order_id": 82, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	\N
158	2026-12-16 12:28:41.671903+03	3	83	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 83, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	{"order_id": 83, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	\N
159	2026-12-16 12:28:41.671952+03	3	84	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 84, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "completed"}	{"order_id": 84, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "completed"}	\N
160	2026-12-16 12:28:41.672001+03	3	85	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 85, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	{"order_id": 85, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	\N
161	2026-12-16 12:28:41.672049+03	3	86	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 86, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	{"order_id": 86, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	\N
162	2026-12-16 12:28:41.672097+03	3	87	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 87, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	{"order_id": 87, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	\N
163	2026-12-16 12:28:41.672148+03	3	88	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 88, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	{"order_id": 88, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	\N
164	2026-12-16 12:28:41.67222+03	3	89	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 89, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	{"order_id": 89, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	\N
165	2026-12-16 12:28:41.672269+03	3	90	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 90, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "cancelled"}	{"order_id": 90, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "cancelled"}	\N
166	2026-12-16 12:28:41.672321+03	3	91	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 91, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	{"order_id": 91, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	\N
167	2026-12-16 12:28:41.672369+03	3	92	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 92, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	{"order_id": 92, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	\N
168	2026-12-16 12:28:41.672417+03	3	93	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 93, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	{"order_id": 93, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	\N
169	2026-12-16 12:28:41.672467+03	3	94	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 94, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	{"order_id": 94, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	\N
170	2026-12-16 12:28:41.672524+03	3	95	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 95, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	{"order_id": 95, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	\N
171	2026-12-16 12:28:41.672573+03	3	96	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 96, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "completed"}	{"order_id": 96, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "completed"}	\N
172	2026-12-16 12:28:41.672622+03	3	97	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 97, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	{"order_id": 97, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	\N
173	2026-12-16 12:28:41.67267+03	3	98	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 98, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	{"order_id": 98, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	\N
174	2026-12-16 12:28:41.672717+03	3	99	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 99, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	{"order_id": 99, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	\N
175	2026-12-16 12:28:41.672767+03	3	100	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 100, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	{"order_id": 100, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	\N
176	2026-12-16 12:28:41.672816+03	3	101	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 101, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	{"order_id": 101, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	\N
177	2026-12-16 12:28:41.672877+03	3	102	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 102, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "completed"}	{"order_id": 102, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "completed"}	\N
178	2026-12-16 12:28:41.67303+03	3	103	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 103, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	{"order_id": 103, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	\N
179	2026-12-16 12:28:41.673117+03	3	104	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 104, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	{"order_id": 104, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	\N
180	2026-12-16 12:28:41.673232+03	3	105	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 105, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	{"order_id": 105, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	\N
181	2026-12-16 12:28:41.67334+03	3	106	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 106, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	{"order_id": 106, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	\N
182	2026-12-16 12:28:41.673453+03	3	107	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 107, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	{"order_id": 107, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	\N
183	2026-12-16 12:28:41.673548+03	3	108	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 108, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "cancelled"}	{"order_id": 108, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "cancelled"}	\N
184	2026-12-16 12:28:41.673624+03	3	109	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 109, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	{"order_id": 109, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	\N
185	2026-12-16 12:28:41.673675+03	3	110	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 110, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	{"order_id": 110, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	\N
186	2026-12-16 12:28:41.673725+03	3	111	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 111, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	{"order_id": 111, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	\N
187	2026-12-16 12:28:41.673781+03	3	112	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 112, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	{"order_id": 112, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	\N
188	2026-12-16 12:28:41.673832+03	3	113	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 113, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	{"order_id": 113, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	\N
189	2026-12-16 12:28:41.673881+03	3	114	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 114, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "completed"}	{"order_id": 114, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "completed"}	\N
190	2026-12-16 12:28:41.673944+03	3	115	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 115, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	{"order_id": 115, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	\N
191	2026-12-16 12:28:41.673993+03	3	116	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 116, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	{"order_id": 116, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	\N
192	2026-12-16 12:28:41.674057+03	3	117	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 117, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	{"order_id": 117, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	\N
193	2026-12-16 12:28:41.674121+03	3	118	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 118, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	{"order_id": 118, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	\N
194	2026-12-16 12:28:41.674169+03	3	119	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 119, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	{"order_id": 119, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	\N
195	2026-12-16 12:28:41.67422+03	3	120	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 120, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "completed"}	{"order_id": 120, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "completed"}	\N
196	2026-12-16 12:28:41.674311+03	3	121	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 121, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	{"order_id": 121, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	\N
197	2026-12-16 12:28:41.674361+03	3	122	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 122, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	{"order_id": 122, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	\N
198	2026-12-16 12:28:41.674412+03	3	123	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 123, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	{"order_id": 123, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	\N
199	2026-12-16 12:28:41.674461+03	3	124	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 124, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	{"order_id": 124, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	\N
200	2026-12-16 12:28:41.674522+03	3	125	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 125, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	{"order_id": 125, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	\N
201	2026-12-16 12:28:41.674573+03	3	126	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 126, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "cancelled"}	{"order_id": 126, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "cancelled"}	\N
202	2026-12-16 12:28:41.674631+03	3	127	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 127, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	{"order_id": 127, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	\N
203	2026-12-16 12:28:41.674681+03	3	128	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 128, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	{"order_id": 128, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	\N
204	2026-12-16 12:28:41.674733+03	3	129	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 129, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	{"order_id": 129, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	\N
205	2026-12-16 12:28:41.674945+03	3	130	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 130, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	{"order_id": 130, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	\N
206	2026-12-16 12:28:41.675001+03	3	131	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 131, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	{"order_id": 131, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	\N
207	2026-12-16 12:28:41.675053+03	3	132	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 132, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "completed"}	{"order_id": 132, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "completed"}	\N
208	2026-12-16 12:28:41.675102+03	3	133	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 133, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	{"order_id": 133, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	\N
209	2026-12-16 12:28:41.675151+03	3	134	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 134, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	{"order_id": 134, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	\N
210	2026-12-16 12:28:41.675202+03	3	135	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 135, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	{"order_id": 135, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	\N
211	2026-12-16 12:28:41.675251+03	3	136	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 136, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	{"order_id": 136, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	\N
212	2026-12-16 12:28:41.675324+03	3	137	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 137, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	{"order_id": 137, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	\N
213	2026-12-16 12:28:41.675376+03	3	138	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 138, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "completed"}	{"order_id": 138, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "completed"}	\N
214	2026-12-16 12:28:41.675426+03	3	139	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 139, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	{"order_id": 139, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	\N
215	2026-12-16 12:28:41.675475+03	3	140	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 140, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	{"order_id": 140, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	\N
216	2026-12-16 12:28:41.675525+03	3	141	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 141, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	{"order_id": 141, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	\N
217	2026-12-16 12:28:41.675575+03	3	142	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 142, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	{"order_id": 142, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	\N
218	2026-12-16 12:28:41.675624+03	3	143	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 143, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	{"order_id": 143, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	\N
219	2026-12-16 12:28:41.675675+03	3	144	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 144, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "cancelled"}	{"order_id": 144, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "cancelled"}	\N
220	2026-12-16 12:28:41.675723+03	3	145	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 145, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	{"order_id": 145, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	\N
221	2026-12-16 12:28:41.675772+03	3	146	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 146, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	{"order_id": 146, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	\N
222	2026-12-16 12:28:41.675822+03	3	147	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 147, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	{"order_id": 147, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	\N
223	2026-12-16 12:28:41.67587+03	3	148	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 148, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	{"order_id": 148, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	\N
224	2026-12-16 12:28:41.675919+03	3	149	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 149, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	{"order_id": 149, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	\N
225	2026-12-16 12:28:41.675969+03	3	150	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 150, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "completed"}	{"order_id": 150, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "completed"}	\N
226	2026-12-16 12:28:41.676018+03	3	151	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 151, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	{"order_id": 151, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	\N
227	2026-12-16 12:28:41.676066+03	3	152	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 152, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	{"order_id": 152, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	\N
228	2026-12-16 12:28:41.676316+03	3	153	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 153, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	{"order_id": 153, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	\N
229	2026-12-16 12:28:41.676373+03	3	154	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 154, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	{"order_id": 154, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	\N
230	2026-12-16 12:28:41.676426+03	3	155	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 155, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	{"order_id": 155, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	\N
231	2026-12-16 12:28:41.676476+03	3	156	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 156, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "completed"}	{"order_id": 156, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "completed"}	\N
232	2026-12-16 12:28:41.676626+03	3	157	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 157, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	{"order_id": 157, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	\N
233	2026-12-16 12:28:41.676684+03	3	158	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 158, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	{"order_id": 158, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	\N
234	2026-12-16 12:28:41.676734+03	3	159	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 159, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	{"order_id": 159, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	\N
235	2026-12-16 12:28:41.676784+03	3	160	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 160, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	{"order_id": 160, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	\N
236	2026-12-16 12:28:41.676836+03	3	161	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 161, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	{"order_id": 161, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	\N
237	2026-12-16 12:28:41.676885+03	3	162	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 162, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "cancelled"}	{"order_id": 162, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "cancelled"}	\N
238	2026-12-16 12:28:41.676934+03	3	163	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 163, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	{"order_id": 163, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	\N
239	2026-12-16 12:28:41.676985+03	3	164	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 164, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	{"order_id": 164, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	\N
240	2026-12-16 12:28:41.677034+03	3	165	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 165, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	{"order_id": 165, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	\N
241	2026-12-16 12:28:41.677084+03	3	166	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 166, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	{"order_id": 166, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	\N
242	2026-12-16 12:28:41.677135+03	3	167	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 167, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	{"order_id": 167, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	\N
243	2026-12-16 12:28:41.677184+03	3	168	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 168, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "completed"}	{"order_id": 168, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "completed"}	\N
244	2026-12-16 12:28:41.677287+03	3	169	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 169, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	{"order_id": 169, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	\N
245	2026-12-16 12:28:41.677342+03	3	170	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 170, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	{"order_id": 170, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	\N
246	2026-12-16 12:28:41.677392+03	3	171	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 171, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	{"order_id": 171, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	\N
247	2026-12-16 12:28:41.677442+03	3	172	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 172, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	{"order_id": 172, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	\N
248	2026-12-16 12:28:41.677493+03	3	173	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 173, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	{"order_id": 173, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	\N
249	2026-12-16 12:28:41.677538+03	3	174	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 174, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "completed"}	{"order_id": 174, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "completed"}	\N
250	2026-12-16 12:28:41.677583+03	3	175	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 175, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	{"order_id": 175, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	\N
251	2026-12-16 12:28:41.677735+03	3	176	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 176, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	{"order_id": 176, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	\N
252	2026-12-16 12:28:41.677784+03	3	177	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 177, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	{"order_id": 177, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	\N
253	2026-12-16 12:28:41.67783+03	3	178	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 178, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	{"order_id": 178, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	\N
254	2026-12-16 12:28:41.677877+03	3	179	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 179, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	{"order_id": 179, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	\N
255	2026-12-16 12:28:41.677922+03	3	180	\N	I	1405	postgres	pglineage-app	1	\N	{"order_id": 180, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "cancelled"}	{"order_id": 180, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "cancelled"}	\N
256	2026-12-16 12:28:41.682545+03	4	1	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-02T11:01:00+03:00", "currency": "RUB", "order_id": 1, "payment_id": 1, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-02T11:01:00+03:00", "currency": "RUB", "order_id": 1, "payment_id": 1, "payment_method": "sbp", "payment_status": "captured"}	\N
257	2026-12-16 12:28:41.682872+03	4	2	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-03T11:02:00+03:00", "currency": "RUB", "order_id": 2, "payment_id": 2, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-03T11:02:00+03:00", "currency": "RUB", "order_id": 2, "payment_id": 2, "payment_method": "apple_pay", "payment_status": "captured"}	\N
258	2026-12-16 12:28:41.683049+03	4	3	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-04T11:03:00+03:00", "currency": "RUB", "order_id": 3, "payment_id": 3, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 2100.00, "paid_at": "2026-12-04T11:03:00+03:00", "currency": "RUB", "order_id": 3, "payment_id": 3, "payment_method": "mir_pay", "payment_status": "captured"}	\N
259	2026-12-16 12:28:41.683337+03	4	4	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-05T11:04:00+03:00", "currency": "RUB", "order_id": 4, "payment_id": 4, "payment_method": "card", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-05T11:04:00+03:00", "currency": "RUB", "order_id": 4, "payment_id": 4, "payment_method": "card", "payment_status": "captured"}	\N
260	2026-12-16 12:28:41.683485+03	4	5	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-06T11:05:00+03:00", "currency": "RUB", "order_id": 5, "payment_id": 5, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-06T11:05:00+03:00", "currency": "RUB", "order_id": 5, "payment_id": 5, "payment_method": "sbp", "payment_status": "captured"}	\N
261	2026-12-16 12:28:41.683654+03	4	6	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-07T11:06:00+03:00", "currency": "RUB", "order_id": 6, "payment_id": 6, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 18500.00, "paid_at": "2026-12-07T11:06:00+03:00", "currency": "RUB", "order_id": 6, "payment_id": 6, "payment_method": "apple_pay", "payment_status": "captured"}	\N
262	2026-12-16 12:28:41.68376+03	4	7	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-08T11:07:00+03:00", "currency": "RUB", "order_id": 7, "payment_id": 7, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-08T11:07:00+03:00", "currency": "RUB", "order_id": 7, "payment_id": 7, "payment_method": "mir_pay", "payment_status": "captured"}	\N
263	2026-12-16 12:28:41.683824+03	4	8	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-09T11:08:00+03:00", "currency": "RUB", "order_id": 8, "payment_id": 8, "payment_method": "card", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-09T11:08:00+03:00", "currency": "RUB", "order_id": 8, "payment_id": 8, "payment_method": "card", "payment_status": "captured"}	\N
264	2026-12-16 12:28:41.683907+03	4	9	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-10T11:09:00+03:00", "currency": "RUB", "order_id": 9, "payment_id": 9, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-10T11:09:00+03:00", "currency": "RUB", "order_id": 9, "payment_id": 9, "payment_method": "sbp", "payment_status": "captured"}	\N
265	2026-12-16 12:28:41.684036+03	4	10	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-01T11:10:00+03:00", "currency": "RUB", "order_id": 10, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-01T11:10:00+03:00", "currency": "RUB", "order_id": 10, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	\N
266	2026-12-16 12:28:41.684099+03	4	11	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 53.51, "paid_at": "2026-12-02T11:11:00+03:00", "currency": "USD", "order_id": 11, "payment_id": 11, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 53.51, "paid_at": "2026-12-02T11:11:00+03:00", "currency": "USD", "order_id": 11, "payment_id": 11, "payment_method": "mir_pay", "payment_status": "captured"}	\N
267	2026-12-16 12:28:41.684155+03	4	12	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-03T11:12:00+03:00", "currency": "RUB", "order_id": 12, "payment_id": 12, "payment_method": "card", "payment_status": "captured"}	{"amount": 3850.00, "paid_at": "2026-12-03T11:12:00+03:00", "currency": "RUB", "order_id": 12, "payment_id": 12, "payment_method": "card", "payment_status": "captured"}	\N
268	2026-12-16 12:28:41.684228+03	4	13	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-04T11:13:00+03:00", "currency": "RUB", "order_id": 13, "payment_id": 13, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-04T11:13:00+03:00", "currency": "RUB", "order_id": 13, "payment_id": 13, "payment_method": "sbp", "payment_status": "captured"}	\N
269	2026-12-16 12:28:41.684284+03	4	14	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-05T11:14:00+03:00", "currency": "RUB", "order_id": 14, "payment_id": 14, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-05T11:14:00+03:00", "currency": "RUB", "order_id": 14, "payment_id": 14, "payment_method": "apple_pay", "payment_status": "captured"}	\N
270	2026-12-16 12:28:41.684337+03	4	15	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-06T11:15:00+03:00", "currency": "RUB", "order_id": 15, "payment_id": 15, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-06T11:15:00+03:00", "currency": "RUB", "order_id": 15, "payment_id": 15, "payment_method": "mir_pay", "payment_status": "captured"}	\N
271	2026-12-16 12:28:41.684388+03	4	16	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-07T11:16:00+03:00", "currency": "RUB", "order_id": 16, "payment_id": 16, "payment_method": "card", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-07T11:16:00+03:00", "currency": "RUB", "order_id": 16, "payment_id": 16, "payment_method": "card", "payment_status": "captured"}	\N
272	2026-12-16 12:28:41.684458+03	4	17	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 204.00, "paid_at": "2026-12-08T11:17:00+03:00", "currency": "EUR", "order_id": 17, "payment_id": 17, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 204.00, "paid_at": "2026-12-08T11:17:00+03:00", "currency": "EUR", "order_id": 17, "payment_id": 17, "payment_method": "sbp", "payment_status": "captured"}	\N
273	2026-12-16 12:28:41.684544+03	4	18	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-09T11:18:00+03:00", "currency": "RUB", "order_id": 18, "payment_id": 18, "payment_method": "apple_pay", "payment_status": "refunded"}	{"amount": 2100.00, "paid_at": "2026-12-09T11:18:00+03:00", "currency": "RUB", "order_id": 18, "payment_id": 18, "payment_method": "apple_pay", "payment_status": "refunded"}	\N
274	2026-12-16 12:28:41.684598+03	4	19	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-10T11:19:00+03:00", "currency": "RUB", "order_id": 19, "payment_id": 19, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-10T11:19:00+03:00", "currency": "RUB", "order_id": 19, "payment_id": 19, "payment_method": "mir_pay", "payment_status": "captured"}	\N
275	2026-12-16 12:28:41.684668+03	4	20	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-01T11:20:00+03:00", "currency": "RUB", "order_id": 20, "payment_id": 20, "payment_method": "card", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-01T11:20:00+03:00", "currency": "RUB", "order_id": 20, "payment_id": 20, "payment_method": "card", "payment_status": "captured"}	\N
276	2026-12-16 12:28:41.684733+03	4	21	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-02T11:21:00+03:00", "currency": "RUB", "order_id": 21, "payment_id": 21, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 18500.00, "paid_at": "2026-12-02T11:21:00+03:00", "currency": "RUB", "order_id": 21, "payment_id": 21, "payment_method": "sbp", "payment_status": "captured"}	\N
277	2026-12-16 12:28:41.684798+03	4	22	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 105.95, "paid_at": "2026-12-03T11:22:00+03:00", "currency": "USD", "order_id": 22, "payment_id": 22, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 105.95, "paid_at": "2026-12-03T11:22:00+03:00", "currency": "USD", "order_id": 22, "payment_id": 22, "payment_method": "apple_pay", "payment_status": "captured"}	\N
278	2026-12-16 12:28:41.684861+03	4	23	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-04T11:23:00+03:00", "currency": "RUB", "order_id": 23, "payment_id": 23, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-04T11:23:00+03:00", "currency": "RUB", "order_id": 23, "payment_id": 23, "payment_method": "mir_pay", "payment_status": "captured"}	\N
279	2026-12-16 12:28:41.684914+03	4	24	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-05T11:24:00+03:00", "currency": "RUB", "order_id": 24, "payment_id": 24, "payment_method": "card", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-05T11:24:00+03:00", "currency": "RUB", "order_id": 24, "payment_id": 24, "payment_method": "card", "payment_status": "captured"}	\N
280	2026-12-16 12:28:41.684964+03	4	25	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-06T11:25:00+03:00", "currency": "RUB", "order_id": 25, "payment_id": 25, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-06T11:25:00+03:00", "currency": "RUB", "order_id": 25, "payment_id": 25, "payment_method": "sbp", "payment_status": "captured"}	\N
281	2026-12-16 12:28:41.685031+03	4	26	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-07T11:26:00+03:00", "currency": "RUB", "order_id": 26, "payment_id": 26, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-07T11:26:00+03:00", "currency": "RUB", "order_id": 26, "payment_id": 26, "payment_method": "apple_pay", "payment_status": "captured"}	\N
282	2026-12-16 12:28:41.685197+03	4	27	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-08T11:27:00+03:00", "currency": "RUB", "order_id": 27, "payment_id": 27, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 3850.00, "paid_at": "2026-12-08T11:27:00+03:00", "currency": "RUB", "order_id": 27, "payment_id": 27, "payment_method": "mir_pay", "payment_status": "captured"}	\N
283	2026-12-16 12:28:41.685268+03	4	28	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-09T11:28:00+03:00", "currency": "RUB", "order_id": 28, "payment_id": 28, "payment_method": "card", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-09T11:28:00+03:00", "currency": "RUB", "order_id": 28, "payment_id": 28, "payment_method": "card", "payment_status": "captured"}	\N
284	2026-12-16 12:28:41.685321+03	4	29	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-10T11:29:00+03:00", "currency": "RUB", "order_id": 29, "payment_id": 29, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-10T11:29:00+03:00", "currency": "RUB", "order_id": 29, "payment_id": 29, "payment_method": "sbp", "payment_status": "captured"}	\N
285	2026-12-16 12:28:41.685382+03	4	30	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-01T11:30:00+03:00", "currency": "RUB", "order_id": 30, "payment_id": 30, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-01T11:30:00+03:00", "currency": "RUB", "order_id": 30, "payment_id": 30, "payment_method": "apple_pay", "payment_status": "captured"}	\N
286	2026-12-16 12:28:41.685452+03	4	31	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-02T11:31:00+03:00", "currency": "RUB", "order_id": 31, "payment_id": 31, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-02T11:31:00+03:00", "currency": "RUB", "order_id": 31, "payment_id": 31, "payment_method": "mir_pay", "payment_status": "captured"}	\N
287	2026-12-16 12:28:41.685554+03	4	32	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-03T11:32:00+03:00", "currency": "RUB", "order_id": 32, "payment_id": 32, "payment_method": "card", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-03T11:32:00+03:00", "currency": "RUB", "order_id": 32, "payment_id": 32, "payment_method": "card", "payment_status": "captured"}	\N
288	2026-12-16 12:28:41.685639+03	4	33	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 22.70, "paid_at": "2026-12-04T11:33:00+03:00", "currency": "USD", "order_id": 33, "payment_id": 33, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 22.70, "paid_at": "2026-12-04T11:33:00+03:00", "currency": "USD", "order_id": 33, "payment_id": 33, "payment_method": "sbp", "payment_status": "captured"}	\N
289	2026-12-16 12:28:41.685703+03	4	34	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 85.80, "paid_at": "2026-12-05T11:34:00+03:00", "currency": "EUR", "order_id": 34, "payment_id": 34, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 85.80, "paid_at": "2026-12-05T11:34:00+03:00", "currency": "EUR", "order_id": 34, "payment_id": 34, "payment_method": "apple_pay", "payment_status": "captured"}	\N
290	2026-12-16 12:28:41.685768+03	4	35	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-06T11:35:00+03:00", "currency": "RUB", "order_id": 35, "payment_id": 35, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-06T11:35:00+03:00", "currency": "RUB", "order_id": 35, "payment_id": 35, "payment_method": "mir_pay", "payment_status": "captured"}	\N
291	2026-12-16 12:28:41.685867+03	4	36	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-07T11:36:00+03:00", "currency": "RUB", "order_id": 36, "payment_id": 36, "payment_method": "card", "payment_status": "refunded"}	{"amount": 18500.00, "paid_at": "2026-12-07T11:36:00+03:00", "currency": "RUB", "order_id": 36, "payment_id": 36, "payment_method": "card", "payment_status": "refunded"}	\N
292	2026-12-16 12:28:41.685934+03	4	37	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-08T11:37:00+03:00", "currency": "RUB", "order_id": 37, "payment_id": 37, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-08T11:37:00+03:00", "currency": "RUB", "order_id": 37, "payment_id": 37, "payment_method": "sbp", "payment_status": "captured"}	\N
293	2026-12-16 12:28:41.686446+03	4	38	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-09T11:38:00+03:00", "currency": "RUB", "order_id": 38, "payment_id": 38, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-09T11:38:00+03:00", "currency": "RUB", "order_id": 38, "payment_id": 38, "payment_method": "apple_pay", "payment_status": "captured"}	\N
294	2026-12-16 12:28:41.686525+03	4	39	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-10T11:39:00+03:00", "currency": "RUB", "order_id": 39, "payment_id": 39, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-10T11:39:00+03:00", "currency": "RUB", "order_id": 39, "payment_id": 39, "payment_method": "mir_pay", "payment_status": "captured"}	\N
295	2026-12-16 12:28:41.68658+03	4	40	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-01T11:40:00+03:00", "currency": "RUB", "order_id": 40, "payment_id": 40, "payment_method": "card", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-01T11:40:00+03:00", "currency": "RUB", "order_id": 40, "payment_id": 40, "payment_method": "card", "payment_status": "captured"}	\N
296	2026-12-16 12:28:41.686638+03	4	41	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-02T11:41:00+03:00", "currency": "RUB", "order_id": 41, "payment_id": 41, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-02T11:41:00+03:00", "currency": "RUB", "order_id": 41, "payment_id": 41, "payment_method": "sbp", "payment_status": "captured"}	\N
297	2026-12-16 12:28:41.686728+03	4	42	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-03T11:42:00+03:00", "currency": "RUB", "order_id": 42, "payment_id": 42, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 3850.00, "paid_at": "2026-12-03T11:42:00+03:00", "currency": "RUB", "order_id": 42, "payment_id": 42, "payment_method": "apple_pay", "payment_status": "captured"}	\N
298	2026-12-16 12:28:41.686786+03	4	43	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-04T11:43:00+03:00", "currency": "RUB", "order_id": 43, "payment_id": 43, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-04T11:43:00+03:00", "currency": "RUB", "order_id": 43, "payment_id": 43, "payment_method": "mir_pay", "payment_status": "captured"}	\N
299	2026-12-16 12:28:41.686847+03	4	44	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 95.68, "paid_at": "2026-12-05T11:44:00+03:00", "currency": "USD", "order_id": 44, "payment_id": 44, "payment_method": "card", "payment_status": "captured"}	{"amount": 95.68, "paid_at": "2026-12-05T11:44:00+03:00", "currency": "USD", "order_id": 44, "payment_id": 44, "payment_method": "card", "payment_status": "captured"}	\N
300	2026-12-16 12:28:41.68691+03	4	45	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-06T11:45:00+03:00", "currency": "RUB", "order_id": 45, "payment_id": 45, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-06T11:45:00+03:00", "currency": "RUB", "order_id": 45, "payment_id": 45, "payment_method": "sbp", "payment_status": "captured"}	\N
301	2026-12-16 12:28:41.687009+03	4	46	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-07T11:46:00+03:00", "currency": "RUB", "order_id": 46, "payment_id": 46, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-07T11:46:00+03:00", "currency": "RUB", "order_id": 46, "payment_id": 46, "payment_method": "apple_pay", "payment_status": "captured"}	\N
302	2026-12-16 12:28:41.68708+03	4	47	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-08T11:47:00+03:00", "currency": "RUB", "order_id": 47, "payment_id": 47, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-08T11:47:00+03:00", "currency": "RUB", "order_id": 47, "payment_id": 47, "payment_method": "mir_pay", "payment_status": "captured"}	\N
303	2026-12-16 12:28:41.687145+03	4	48	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-09T11:48:00+03:00", "currency": "RUB", "order_id": 48, "payment_id": 48, "payment_method": "card", "payment_status": "captured"}	{"amount": 2100.00, "paid_at": "2026-12-09T11:48:00+03:00", "currency": "RUB", "order_id": 48, "payment_id": 48, "payment_method": "card", "payment_status": "captured"}	\N
304	2026-12-16 12:28:41.687208+03	4	49	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-10T11:49:00+03:00", "currency": "RUB", "order_id": 49, "payment_id": 49, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-10T11:49:00+03:00", "currency": "RUB", "order_id": 49, "payment_id": 49, "payment_method": "sbp", "payment_status": "captured"}	\N
305	2026-12-16 12:28:41.687385+03	4	50	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-01T11:50:00+03:00", "currency": "RUB", "order_id": 50, "payment_id": 50, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-01T11:50:00+03:00", "currency": "RUB", "order_id": 50, "payment_id": 50, "payment_method": "apple_pay", "payment_status": "captured"}	\N
306	2026-12-16 12:28:41.687447+03	4	51	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 185.00, "paid_at": "2026-12-02T11:51:00+03:00", "currency": "EUR", "order_id": 51, "payment_id": 51, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 185.00, "paid_at": "2026-12-02T11:51:00+03:00", "currency": "EUR", "order_id": 51, "payment_id": 51, "payment_method": "mir_pay", "payment_status": "captured"}	\N
307	2026-12-16 12:28:41.687499+03	4	52	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-03T11:52:00+03:00", "currency": "RUB", "order_id": 52, "payment_id": 52, "payment_method": "card", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-03T11:52:00+03:00", "currency": "RUB", "order_id": 52, "payment_id": 52, "payment_method": "card", "payment_status": "captured"}	\N
308	2026-12-16 12:28:41.687569+03	4	53	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-04T11:53:00+03:00", "currency": "RUB", "order_id": 53, "payment_id": 53, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-04T11:53:00+03:00", "currency": "RUB", "order_id": 53, "payment_id": 53, "payment_method": "sbp", "payment_status": "captured"}	\N
309	2026-12-16 12:28:41.687635+03	4	54	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-05T11:54:00+03:00", "currency": "RUB", "order_id": 54, "payment_id": 54, "payment_method": "apple_pay", "payment_status": "refunded"}	{"amount": 5300.00, "paid_at": "2026-12-05T11:54:00+03:00", "currency": "RUB", "order_id": 54, "payment_id": 54, "payment_method": "apple_pay", "payment_status": "refunded"}	\N
310	2026-12-16 12:28:41.687696+03	4	55	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 52.97, "paid_at": "2026-12-06T11:55:00+03:00", "currency": "USD", "order_id": 55, "payment_id": 55, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 52.97, "paid_at": "2026-12-06T11:55:00+03:00", "currency": "USD", "order_id": 55, "payment_id": 55, "payment_method": "mir_pay", "payment_status": "captured"}	\N
311	2026-12-16 12:28:41.687768+03	4	56	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-07T11:56:00+03:00", "currency": "RUB", "order_id": 56, "payment_id": 56, "payment_method": "card", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-07T11:56:00+03:00", "currency": "RUB", "order_id": 56, "payment_id": 56, "payment_method": "card", "payment_status": "captured"}	\N
312	2026-12-16 12:28:41.687871+03	4	57	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-08T11:57:00+03:00", "currency": "RUB", "order_id": 57, "payment_id": 57, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 3850.00, "paid_at": "2026-12-08T11:57:00+03:00", "currency": "RUB", "order_id": 57, "payment_id": 57, "payment_method": "sbp", "payment_status": "captured"}	\N
313	2026-12-16 12:28:41.687957+03	4	58	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-09T11:58:00+03:00", "currency": "RUB", "order_id": 58, "payment_id": 58, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-09T11:58:00+03:00", "currency": "RUB", "order_id": 58, "payment_id": 58, "payment_method": "apple_pay", "payment_status": "captured"}	\N
314	2026-12-16 12:28:41.688029+03	4	59	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-10T11:59:00+03:00", "currency": "RUB", "order_id": 59, "payment_id": 59, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-10T11:59:00+03:00", "currency": "RUB", "order_id": 59, "payment_id": 59, "payment_method": "mir_pay", "payment_status": "captured"}	\N
315	2026-12-16 12:28:41.688461+03	4	60	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-01T12:00:00+03:00", "currency": "RUB", "order_id": 60, "payment_id": 60, "payment_method": "card", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-01T12:00:00+03:00", "currency": "RUB", "order_id": 60, "payment_id": 60, "payment_method": "card", "payment_status": "captured"}	\N
316	2026-12-16 12:28:41.68854+03	4	61	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-02T12:01:00+03:00", "currency": "RUB", "order_id": 61, "payment_id": 61, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-02T12:01:00+03:00", "currency": "RUB", "order_id": 61, "payment_id": 61, "payment_method": "sbp", "payment_status": "captured"}	\N
317	2026-12-16 12:28:41.688604+03	4	62	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-03T12:02:00+03:00", "currency": "RUB", "order_id": 62, "payment_id": 62, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-03T12:02:00+03:00", "currency": "RUB", "order_id": 62, "payment_id": 62, "payment_method": "apple_pay", "payment_status": "captured"}	\N
318	2026-12-16 12:28:41.68871+03	4	63	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-04T12:03:00+03:00", "currency": "RUB", "order_id": 63, "payment_id": 63, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 2100.00, "paid_at": "2026-12-04T12:03:00+03:00", "currency": "RUB", "order_id": 63, "payment_id": 63, "payment_method": "mir_pay", "payment_status": "captured"}	\N
319	2026-12-16 12:28:41.688821+03	4	64	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-05T12:04:00+03:00", "currency": "RUB", "order_id": 64, "payment_id": 64, "payment_method": "card", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-05T12:04:00+03:00", "currency": "RUB", "order_id": 64, "payment_id": 64, "payment_method": "card", "payment_status": "captured"}	\N
320	2026-12-16 12:28:41.688889+03	4	65	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-06T12:05:00+03:00", "currency": "RUB", "order_id": 65, "payment_id": 65, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-06T12:05:00+03:00", "currency": "RUB", "order_id": 65, "payment_id": 65, "payment_method": "sbp", "payment_status": "captured"}	\N
321	2026-12-16 12:28:41.688979+03	4	66	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 200.00, "paid_at": "2026-12-07T12:06:00+03:00", "currency": "USD", "order_id": 66, "payment_id": 66, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 200.00, "paid_at": "2026-12-07T12:06:00+03:00", "currency": "USD", "order_id": 66, "payment_id": 66, "payment_method": "apple_pay", "payment_status": "captured"}	\N
322	2026-12-16 12:28:41.689045+03	4	67	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-08T12:07:00+03:00", "currency": "RUB", "order_id": 67, "payment_id": 67, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-08T12:07:00+03:00", "currency": "RUB", "order_id": 67, "payment_id": 67, "payment_method": "mir_pay", "payment_status": "captured"}	\N
323	2026-12-16 12:28:41.689132+03	4	68	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 749.70, "paid_at": "2026-12-09T12:08:00+03:00", "currency": "EUR", "order_id": 68, "payment_id": 68, "payment_method": "card", "payment_status": "captured"}	{"amount": 749.70, "paid_at": "2026-12-09T12:08:00+03:00", "currency": "EUR", "order_id": 68, "payment_id": 68, "payment_method": "card", "payment_status": "captured"}	\N
324	2026-12-16 12:28:41.689202+03	4	69	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-10T12:09:00+03:00", "currency": "RUB", "order_id": 69, "payment_id": 69, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-10T12:09:00+03:00", "currency": "RUB", "order_id": 69, "payment_id": 69, "payment_method": "sbp", "payment_status": "captured"}	\N
325	2026-12-16 12:28:41.689262+03	4	70	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-01T12:10:00+03:00", "currency": "RUB", "order_id": 70, "payment_id": 70, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-01T12:10:00+03:00", "currency": "RUB", "order_id": 70, "payment_id": 70, "payment_method": "apple_pay", "payment_status": "captured"}	\N
326	2026-12-16 12:28:41.689328+03	4	71	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-02T12:11:00+03:00", "currency": "RUB", "order_id": 71, "payment_id": 71, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-02T12:11:00+03:00", "currency": "RUB", "order_id": 71, "payment_id": 71, "payment_method": "mir_pay", "payment_status": "captured"}	\N
327	2026-12-16 12:28:41.689431+03	4	72	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-03T12:12:00+03:00", "currency": "RUB", "order_id": 72, "payment_id": 72, "payment_method": "card", "payment_status": "refunded"}	{"amount": 3850.00, "paid_at": "2026-12-03T12:12:00+03:00", "currency": "RUB", "order_id": 72, "payment_id": 72, "payment_method": "card", "payment_status": "refunded"}	\N
328	2026-12-16 12:28:41.689875+03	4	73	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-04T12:13:00+03:00", "currency": "RUB", "order_id": 73, "payment_id": 73, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-04T12:13:00+03:00", "currency": "RUB", "order_id": 73, "payment_id": 73, "payment_method": "sbp", "payment_status": "captured"}	\N
329	2026-12-16 12:28:41.690084+03	4	74	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-05T12:14:00+03:00", "currency": "RUB", "order_id": 74, "payment_id": 74, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-05T12:14:00+03:00", "currency": "RUB", "order_id": 74, "payment_id": 74, "payment_method": "apple_pay", "payment_status": "captured"}	\N
330	2026-12-16 12:28:41.69016+03	4	75	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-06T12:15:00+03:00", "currency": "RUB", "order_id": 75, "payment_id": 75, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-06T12:15:00+03:00", "currency": "RUB", "order_id": 75, "payment_id": 75, "payment_method": "mir_pay", "payment_status": "captured"}	\N
331	2026-12-16 12:28:41.690233+03	4	76	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-07T12:16:00+03:00", "currency": "RUB", "order_id": 76, "payment_id": 76, "payment_method": "card", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-07T12:16:00+03:00", "currency": "RUB", "order_id": 76, "payment_id": 76, "payment_method": "card", "payment_status": "captured"}	\N
332	2026-12-16 12:28:41.690346+03	4	77	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 220.54, "paid_at": "2026-12-08T12:17:00+03:00", "currency": "USD", "order_id": 77, "payment_id": 77, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 220.54, "paid_at": "2026-12-08T12:17:00+03:00", "currency": "USD", "order_id": 77, "payment_id": 77, "payment_method": "sbp", "payment_status": "captured"}	\N
333	2026-12-16 12:28:41.690405+03	4	78	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-09T12:18:00+03:00", "currency": "RUB", "order_id": 78, "payment_id": 78, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 2100.00, "paid_at": "2026-12-09T12:18:00+03:00", "currency": "RUB", "order_id": 78, "payment_id": 78, "payment_method": "apple_pay", "payment_status": "captured"}	\N
334	2026-12-16 12:28:41.690464+03	4	79	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-10T12:19:00+03:00", "currency": "RUB", "order_id": 79, "payment_id": 79, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-10T12:19:00+03:00", "currency": "RUB", "order_id": 79, "payment_id": 79, "payment_method": "mir_pay", "payment_status": "captured"}	\N
335	2026-12-16 12:28:41.690526+03	4	80	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-01T12:20:00+03:00", "currency": "RUB", "order_id": 80, "payment_id": 80, "payment_method": "card", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-01T12:20:00+03:00", "currency": "RUB", "order_id": 80, "payment_id": 80, "payment_method": "card", "payment_status": "captured"}	\N
336	2026-12-16 12:28:41.690856+03	4	81	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-02T12:21:00+03:00", "currency": "RUB", "order_id": 81, "payment_id": 81, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 18500.00, "paid_at": "2026-12-02T12:21:00+03:00", "currency": "RUB", "order_id": 81, "payment_id": 81, "payment_method": "sbp", "payment_status": "captured"}	\N
337	2026-12-16 12:28:41.690974+03	4	82	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-03T12:22:00+03:00", "currency": "RUB", "order_id": 82, "payment_id": 82, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-03T12:22:00+03:00", "currency": "RUB", "order_id": 82, "payment_id": 82, "payment_method": "apple_pay", "payment_status": "captured"}	\N
338	2026-12-16 12:28:41.691068+03	4	83	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-04T12:23:00+03:00", "currency": "RUB", "order_id": 83, "payment_id": 83, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-04T12:23:00+03:00", "currency": "RUB", "order_id": 83, "payment_id": 83, "payment_method": "mir_pay", "payment_status": "captured"}	\N
339	2026-12-16 12:28:41.691131+03	4	84	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-05T12:24:00+03:00", "currency": "RUB", "order_id": 84, "payment_id": 84, "payment_method": "card", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-05T12:24:00+03:00", "currency": "RUB", "order_id": 84, "payment_id": 84, "payment_method": "card", "payment_status": "captured"}	\N
340	2026-12-16 12:28:41.691186+03	4	85	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 49.00, "paid_at": "2026-12-06T12:25:00+03:00", "currency": "EUR", "order_id": 85, "payment_id": 85, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 49.00, "paid_at": "2026-12-06T12:25:00+03:00", "currency": "EUR", "order_id": 85, "payment_id": 85, "payment_method": "sbp", "payment_status": "captured"}	\N
341	2026-12-16 12:28:41.69126+03	4	86	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-07T12:26:00+03:00", "currency": "RUB", "order_id": 86, "payment_id": 86, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-07T12:26:00+03:00", "currency": "RUB", "order_id": 86, "payment_id": 86, "payment_method": "apple_pay", "payment_status": "captured"}	\N
342	2026-12-16 12:28:41.691332+03	4	87	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-08T12:27:00+03:00", "currency": "RUB", "order_id": 87, "payment_id": 87, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 3850.00, "paid_at": "2026-12-08T12:27:00+03:00", "currency": "RUB", "order_id": 87, "payment_id": 87, "payment_method": "mir_pay", "payment_status": "captured"}	\N
343	2026-12-16 12:28:41.691668+03	4	88	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 69.19, "paid_at": "2026-12-09T12:28:00+03:00", "currency": "USD", "order_id": 88, "payment_id": 88, "payment_method": "card", "payment_status": "captured"}	{"amount": 69.19, "paid_at": "2026-12-09T12:28:00+03:00", "currency": "USD", "order_id": 88, "payment_id": 88, "payment_method": "card", "payment_status": "captured"}	\N
344	2026-12-16 12:28:41.691786+03	4	89	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-10T12:29:00+03:00", "currency": "RUB", "order_id": 89, "payment_id": 89, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-10T12:29:00+03:00", "currency": "RUB", "order_id": 89, "payment_id": 89, "payment_method": "sbp", "payment_status": "captured"}	\N
345	2026-12-16 12:28:41.691881+03	4	90	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-01T12:30:00+03:00", "currency": "RUB", "order_id": 90, "payment_id": 90, "payment_method": "apple_pay", "payment_status": "refunded"}	{"amount": 6490.00, "paid_at": "2026-12-01T12:30:00+03:00", "currency": "RUB", "order_id": 90, "payment_id": 90, "payment_method": "apple_pay", "payment_status": "refunded"}	\N
346	2026-12-16 12:28:41.691948+03	4	91	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-02T12:31:00+03:00", "currency": "RUB", "order_id": 91, "payment_id": 91, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-02T12:31:00+03:00", "currency": "RUB", "order_id": 91, "payment_id": 91, "payment_method": "mir_pay", "payment_status": "captured"}	\N
347	2026-12-16 12:28:41.692043+03	4	92	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-03T12:32:00+03:00", "currency": "RUB", "order_id": 92, "payment_id": 92, "payment_method": "card", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-03T12:32:00+03:00", "currency": "RUB", "order_id": 92, "payment_id": 92, "payment_method": "card", "payment_status": "captured"}	\N
348	2026-12-16 12:28:41.6921+03	4	93	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-04T12:33:00+03:00", "currency": "RUB", "order_id": 93, "payment_id": 93, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 2100.00, "paid_at": "2026-12-04T12:33:00+03:00", "currency": "RUB", "order_id": 93, "payment_id": 93, "payment_method": "sbp", "payment_status": "captured"}	\N
349	2026-12-16 12:28:41.692164+03	4	94	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-05T12:34:00+03:00", "currency": "RUB", "order_id": 94, "payment_id": 94, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-05T12:34:00+03:00", "currency": "RUB", "order_id": 94, "payment_id": 94, "payment_method": "apple_pay", "payment_status": "captured"}	\N
350	2026-12-16 12:28:41.692241+03	4	95	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-06T12:35:00+03:00", "currency": "RUB", "order_id": 95, "payment_id": 95, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-06T12:35:00+03:00", "currency": "RUB", "order_id": 95, "payment_id": 95, "payment_method": "mir_pay", "payment_status": "captured"}	\N
351	2026-12-16 12:28:41.692716+03	4	96	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-07T12:36:00+03:00", "currency": "RUB", "order_id": 96, "payment_id": 96, "payment_method": "card", "payment_status": "captured"}	{"amount": 18500.00, "paid_at": "2026-12-07T12:36:00+03:00", "currency": "RUB", "order_id": 96, "payment_id": 96, "payment_method": "card", "payment_status": "captured"}	\N
352	2026-12-16 12:28:41.692809+03	4	97	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-08T12:37:00+03:00", "currency": "RUB", "order_id": 97, "payment_id": 97, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-08T12:37:00+03:00", "currency": "RUB", "order_id": 97, "payment_id": 97, "payment_method": "sbp", "payment_status": "captured"}	\N
353	2026-12-16 12:28:41.692865+03	4	98	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-09T12:38:00+03:00", "currency": "RUB", "order_id": 98, "payment_id": 98, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-09T12:38:00+03:00", "currency": "RUB", "order_id": 98, "payment_id": 98, "payment_method": "apple_pay", "payment_status": "captured"}	\N
354	2026-12-16 12:28:41.69292+03	4	99	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 57.30, "paid_at": "2026-12-10T12:39:00+03:00", "currency": "USD", "order_id": 99, "payment_id": 99, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 57.30, "paid_at": "2026-12-10T12:39:00+03:00", "currency": "USD", "order_id": 99, "payment_id": 99, "payment_method": "mir_pay", "payment_status": "captured"}	\N
355	2026-12-16 12:28:41.692975+03	4	100	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-01T12:40:00+03:00", "currency": "RUB", "order_id": 100, "payment_id": 100, "payment_method": "card", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-01T12:40:00+03:00", "currency": "RUB", "order_id": 100, "payment_id": 100, "payment_method": "card", "payment_status": "captured"}	\N
356	2026-12-16 12:28:41.693048+03	4	101	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-02T12:41:00+03:00", "currency": "RUB", "order_id": 101, "payment_id": 101, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-02T12:41:00+03:00", "currency": "RUB", "order_id": 101, "payment_id": 101, "payment_method": "sbp", "payment_status": "captured"}	\N
357	2026-12-16 12:28:41.693162+03	4	102	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 38.50, "paid_at": "2026-12-03T12:42:00+03:00", "currency": "EUR", "order_id": 102, "payment_id": 102, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 38.50, "paid_at": "2026-12-03T12:42:00+03:00", "currency": "EUR", "order_id": 102, "payment_id": 102, "payment_method": "apple_pay", "payment_status": "captured"}	\N
358	2026-12-16 12:28:41.693237+03	4	103	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-04T12:43:00+03:00", "currency": "RUB", "order_id": 103, "payment_id": 103, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-04T12:43:00+03:00", "currency": "RUB", "order_id": 103, "payment_id": 103, "payment_method": "mir_pay", "payment_status": "captured"}	\N
359	2026-12-16 12:28:41.693327+03	4	104	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-05T12:44:00+03:00", "currency": "RUB", "order_id": 104, "payment_id": 104, "payment_method": "card", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-05T12:44:00+03:00", "currency": "RUB", "order_id": 104, "payment_id": 104, "payment_method": "card", "payment_status": "captured"}	\N
360	2026-12-16 12:28:41.693464+03	4	105	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-06T12:45:00+03:00", "currency": "RUB", "order_id": 105, "payment_id": 105, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-06T12:45:00+03:00", "currency": "RUB", "order_id": 105, "payment_id": 105, "payment_method": "sbp", "payment_status": "captured"}	\N
361	2026-12-16 12:28:41.693549+03	4	106	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-07T12:46:00+03:00", "currency": "RUB", "order_id": 106, "payment_id": 106, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-07T12:46:00+03:00", "currency": "RUB", "order_id": 106, "payment_id": 106, "payment_method": "apple_pay", "payment_status": "captured"}	\N
362	2026-12-16 12:28:41.69364+03	4	107	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-08T12:47:00+03:00", "currency": "RUB", "order_id": 107, "payment_id": 107, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-08T12:47:00+03:00", "currency": "RUB", "order_id": 107, "payment_id": 107, "payment_method": "mir_pay", "payment_status": "captured"}	\N
363	2026-12-16 12:28:41.693726+03	4	108	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-09T12:48:00+03:00", "currency": "RUB", "order_id": 108, "payment_id": 108, "payment_method": "card", "payment_status": "refunded"}	{"amount": 2100.00, "paid_at": "2026-12-09T12:48:00+03:00", "currency": "RUB", "order_id": 108, "payment_id": 108, "payment_method": "card", "payment_status": "refunded"}	\N
364	2026-12-16 12:28:41.693784+03	4	109	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-10T12:49:00+03:00", "currency": "RUB", "order_id": 109, "payment_id": 109, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-10T12:49:00+03:00", "currency": "RUB", "order_id": 109, "payment_id": 109, "payment_method": "sbp", "payment_status": "captured"}	\N
365	2026-12-16 12:28:41.693842+03	4	110	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 283.78, "paid_at": "2026-12-01T12:50:00+03:00", "currency": "USD", "order_id": 110, "payment_id": 110, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 283.78, "paid_at": "2026-12-01T12:50:00+03:00", "currency": "USD", "order_id": 110, "payment_id": 110, "payment_method": "apple_pay", "payment_status": "captured"}	\N
366	2026-12-16 12:28:41.693904+03	4	111	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-02T12:51:00+03:00", "currency": "RUB", "order_id": 111, "payment_id": 111, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 18500.00, "paid_at": "2026-12-02T12:51:00+03:00", "currency": "RUB", "order_id": 111, "payment_id": 111, "payment_method": "mir_pay", "payment_status": "captured"}	\N
367	2026-12-16 12:28:41.693969+03	4	112	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-03T12:52:00+03:00", "currency": "RUB", "order_id": 112, "payment_id": 112, "payment_method": "card", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-03T12:52:00+03:00", "currency": "RUB", "order_id": 112, "payment_id": 112, "payment_method": "card", "payment_status": "captured"}	\N
368	2026-12-16 12:28:41.694033+03	4	113	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-04T12:53:00+03:00", "currency": "RUB", "order_id": 113, "payment_id": 113, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-04T12:53:00+03:00", "currency": "RUB", "order_id": 113, "payment_id": 113, "payment_method": "sbp", "payment_status": "captured"}	\N
369	2026-12-16 12:28:41.694084+03	4	114	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-05T12:54:00+03:00", "currency": "RUB", "order_id": 114, "payment_id": 114, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-05T12:54:00+03:00", "currency": "RUB", "order_id": 114, "payment_id": 114, "payment_method": "apple_pay", "payment_status": "captured"}	\N
370	2026-12-16 12:28:41.694163+03	4	115	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-06T12:55:00+03:00", "currency": "RUB", "order_id": 115, "payment_id": 115, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-06T12:55:00+03:00", "currency": "RUB", "order_id": 115, "payment_id": 115, "payment_method": "mir_pay", "payment_status": "captured"}	\N
371	2026-12-16 12:28:41.694372+03	4	116	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-07T12:56:00+03:00", "currency": "RUB", "order_id": 116, "payment_id": 116, "payment_method": "card", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-07T12:56:00+03:00", "currency": "RUB", "order_id": 116, "payment_id": 116, "payment_method": "card", "payment_status": "captured"}	\N
372	2026-12-16 12:28:41.694444+03	4	117	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-08T12:57:00+03:00", "currency": "RUB", "order_id": 117, "payment_id": 117, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 3850.00, "paid_at": "2026-12-08T12:57:00+03:00", "currency": "RUB", "order_id": 117, "payment_id": 117, "payment_method": "sbp", "payment_status": "captured"}	\N
373	2026-12-16 12:28:41.694518+03	4	118	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-09T12:58:00+03:00", "currency": "RUB", "order_id": 118, "payment_id": 118, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-09T12:58:00+03:00", "currency": "RUB", "order_id": 118, "payment_id": 118, "payment_method": "apple_pay", "payment_status": "captured"}	\N
374	2026-12-16 12:28:41.695648+03	4	119	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 88.50, "paid_at": "2026-12-10T12:59:00+03:00", "currency": "EUR", "order_id": 119, "payment_id": 119, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 88.50, "paid_at": "2026-12-10T12:59:00+03:00", "currency": "EUR", "order_id": 119, "payment_id": 119, "payment_method": "mir_pay", "payment_status": "captured"}	\N
375	2026-12-16 12:28:41.695731+03	4	120	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-01T13:00:00+03:00", "currency": "RUB", "order_id": 120, "payment_id": 120, "payment_method": "card", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-01T13:00:00+03:00", "currency": "RUB", "order_id": 120, "payment_id": 120, "payment_method": "card", "payment_status": "captured"}	\N
376	2026-12-16 12:28:41.695827+03	4	121	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 257.30, "paid_at": "2026-12-02T13:01:00+03:00", "currency": "USD", "order_id": 121, "payment_id": 121, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 257.30, "paid_at": "2026-12-02T13:01:00+03:00", "currency": "USD", "order_id": 121, "payment_id": 121, "payment_method": "sbp", "payment_status": "captured"}	\N
377	2026-12-16 12:28:41.695901+03	4	122	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-03T13:02:00+03:00", "currency": "RUB", "order_id": 122, "payment_id": 122, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-03T13:02:00+03:00", "currency": "RUB", "order_id": 122, "payment_id": 122, "payment_method": "apple_pay", "payment_status": "captured"}	\N
378	2026-12-16 12:28:41.695956+03	4	123	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-04T13:03:00+03:00", "currency": "RUB", "order_id": 123, "payment_id": 123, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 2100.00, "paid_at": "2026-12-04T13:03:00+03:00", "currency": "RUB", "order_id": 123, "payment_id": 123, "payment_method": "mir_pay", "payment_status": "captured"}	\N
379	2026-12-16 12:28:41.696026+03	4	124	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-05T13:04:00+03:00", "currency": "RUB", "order_id": 124, "payment_id": 124, "payment_method": "card", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-05T13:04:00+03:00", "currency": "RUB", "order_id": 124, "payment_id": 124, "payment_method": "card", "payment_status": "captured"}	\N
380	2026-12-16 12:28:41.696097+03	4	125	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-06T13:05:00+03:00", "currency": "RUB", "order_id": 125, "payment_id": 125, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-06T13:05:00+03:00", "currency": "RUB", "order_id": 125, "payment_id": 125, "payment_method": "sbp", "payment_status": "captured"}	\N
381	2026-12-16 12:28:41.696163+03	4	126	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-07T13:06:00+03:00", "currency": "RUB", "order_id": 126, "payment_id": 126, "payment_method": "apple_pay", "payment_status": "refunded"}	{"amount": 18500.00, "paid_at": "2026-12-07T13:06:00+03:00", "currency": "RUB", "order_id": 126, "payment_id": 126, "payment_method": "apple_pay", "payment_status": "refunded"}	\N
382	2026-12-16 12:28:41.69631+03	4	127	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-08T13:07:00+03:00", "currency": "RUB", "order_id": 127, "payment_id": 127, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-08T13:07:00+03:00", "currency": "RUB", "order_id": 127, "payment_id": 127, "payment_method": "mir_pay", "payment_status": "captured"}	\N
383	2026-12-16 12:28:41.696419+03	4	128	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-09T13:08:00+03:00", "currency": "RUB", "order_id": 128, "payment_id": 128, "payment_method": "card", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-09T13:08:00+03:00", "currency": "RUB", "order_id": 128, "payment_id": 128, "payment_method": "card", "payment_status": "captured"}	\N
384	2026-12-16 12:28:41.69652+03	4	129	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-10T13:09:00+03:00", "currency": "RUB", "order_id": 129, "payment_id": 129, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-10T13:09:00+03:00", "currency": "RUB", "order_id": 129, "payment_id": 129, "payment_method": "sbp", "payment_status": "captured"}	\N
385	2026-12-16 12:28:41.696665+03	4	130	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-01T13:10:00+03:00", "currency": "RUB", "order_id": 130, "payment_id": 130, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-01T13:10:00+03:00", "currency": "RUB", "order_id": 130, "payment_id": 130, "payment_method": "apple_pay", "payment_status": "captured"}	\N
386	2026-12-16 12:28:41.696765+03	4	131	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-02T13:11:00+03:00", "currency": "RUB", "order_id": 131, "payment_id": 131, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-02T13:11:00+03:00", "currency": "RUB", "order_id": 131, "payment_id": 131, "payment_method": "mir_pay", "payment_status": "captured"}	\N
387	2026-12-16 12:28:41.696863+03	4	132	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 41.62, "paid_at": "2026-12-03T13:12:00+03:00", "currency": "USD", "order_id": 132, "payment_id": 132, "payment_method": "card", "payment_status": "captured"}	{"amount": 41.62, "paid_at": "2026-12-03T13:12:00+03:00", "currency": "USD", "order_id": 132, "payment_id": 132, "payment_method": "card", "payment_status": "captured"}	\N
388	2026-12-16 12:28:41.69694+03	4	133	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-04T13:13:00+03:00", "currency": "RUB", "order_id": 133, "payment_id": 133, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-04T13:13:00+03:00", "currency": "RUB", "order_id": 133, "payment_id": 133, "payment_method": "sbp", "payment_status": "captured"}	\N
389	2026-12-16 12:28:41.697056+03	4	134	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-05T13:14:00+03:00", "currency": "RUB", "order_id": 134, "payment_id": 134, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-05T13:14:00+03:00", "currency": "RUB", "order_id": 134, "payment_id": 134, "payment_method": "apple_pay", "payment_status": "captured"}	\N
390	2026-12-16 12:28:41.697142+03	4	135	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-06T13:15:00+03:00", "currency": "RUB", "order_id": 135, "payment_id": 135, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-06T13:15:00+03:00", "currency": "RUB", "order_id": 135, "payment_id": 135, "payment_method": "mir_pay", "payment_status": "captured"}	\N
391	2026-12-16 12:28:41.697259+03	4	136	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 238.00, "paid_at": "2026-12-07T13:16:00+03:00", "currency": "EUR", "order_id": 136, "payment_id": 136, "payment_method": "card", "payment_status": "captured"}	{"amount": 238.00, "paid_at": "2026-12-07T13:16:00+03:00", "currency": "EUR", "order_id": 136, "payment_id": 136, "payment_method": "card", "payment_status": "captured"}	\N
392	2026-12-16 12:28:41.697344+03	4	137	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-08T13:17:00+03:00", "currency": "RUB", "order_id": 137, "payment_id": 137, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-08T13:17:00+03:00", "currency": "RUB", "order_id": 137, "payment_id": 137, "payment_method": "sbp", "payment_status": "captured"}	\N
393	2026-12-16 12:28:41.69743+03	4	138	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-09T13:18:00+03:00", "currency": "RUB", "order_id": 138, "payment_id": 138, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 2100.00, "paid_at": "2026-12-09T13:18:00+03:00", "currency": "RUB", "order_id": 138, "payment_id": 138, "payment_method": "apple_pay", "payment_status": "captured"}	\N
394	2026-12-16 12:28:41.697549+03	4	139	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-10T13:19:00+03:00", "currency": "RUB", "order_id": 139, "payment_id": 139, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-10T13:19:00+03:00", "currency": "RUB", "order_id": 139, "payment_id": 139, "payment_method": "mir_pay", "payment_status": "captured"}	\N
395	2026-12-16 12:28:41.697635+03	4	140	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-01T13:20:00+03:00", "currency": "RUB", "order_id": 140, "payment_id": 140, "payment_method": "card", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-01T13:20:00+03:00", "currency": "RUB", "order_id": 140, "payment_id": 140, "payment_method": "card", "payment_status": "captured"}	\N
396	2026-12-16 12:28:41.697719+03	4	141	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-02T13:21:00+03:00", "currency": "RUB", "order_id": 141, "payment_id": 141, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 18500.00, "paid_at": "2026-12-02T13:21:00+03:00", "currency": "RUB", "order_id": 141, "payment_id": 141, "payment_method": "sbp", "payment_status": "captured"}	\N
397	2026-12-16 12:28:41.698277+03	4	142	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-03T13:22:00+03:00", "currency": "RUB", "order_id": 142, "payment_id": 142, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-03T13:22:00+03:00", "currency": "RUB", "order_id": 142, "payment_id": 142, "payment_method": "apple_pay", "payment_status": "captured"}	\N
398	2026-12-16 12:28:41.698396+03	4	143	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 810.49, "paid_at": "2026-12-04T13:23:00+03:00", "currency": "USD", "order_id": 143, "payment_id": 143, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 810.49, "paid_at": "2026-12-04T13:23:00+03:00", "currency": "USD", "order_id": 143, "payment_id": 143, "payment_method": "mir_pay", "payment_status": "captured"}	\N
399	2026-12-16 12:28:41.698577+03	4	144	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-05T13:24:00+03:00", "currency": "RUB", "order_id": 144, "payment_id": 144, "payment_method": "card", "payment_status": "refunded"}	{"amount": 5300.00, "paid_at": "2026-12-05T13:24:00+03:00", "currency": "RUB", "order_id": 144, "payment_id": 144, "payment_method": "card", "payment_status": "refunded"}	\N
400	2026-12-16 12:28:41.698678+03	4	145	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-06T13:25:00+03:00", "currency": "RUB", "order_id": 145, "payment_id": 145, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-06T13:25:00+03:00", "currency": "RUB", "order_id": 145, "payment_id": 145, "payment_method": "sbp", "payment_status": "captured"}	\N
401	2026-12-16 12:28:41.69889+03	4	146	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-07T13:26:00+03:00", "currency": "RUB", "order_id": 146, "payment_id": 146, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-07T13:26:00+03:00", "currency": "RUB", "order_id": 146, "payment_id": 146, "payment_method": "apple_pay", "payment_status": "captured"}	\N
402	2026-12-16 12:28:41.698991+03	4	147	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-08T13:27:00+03:00", "currency": "RUB", "order_id": 147, "payment_id": 147, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 3850.00, "paid_at": "2026-12-08T13:27:00+03:00", "currency": "RUB", "order_id": 147, "payment_id": 147, "payment_method": "mir_pay", "payment_status": "captured"}	\N
403	2026-12-16 12:28:41.699058+03	4	148	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-09T13:28:00+03:00", "currency": "RUB", "order_id": 148, "payment_id": 148, "payment_method": "card", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-09T13:28:00+03:00", "currency": "RUB", "order_id": 148, "payment_id": 148, "payment_method": "card", "payment_status": "captured"}	\N
404	2026-12-16 12:28:41.699128+03	4	149	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-10T13:29:00+03:00", "currency": "RUB", "order_id": 149, "payment_id": 149, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-10T13:29:00+03:00", "currency": "RUB", "order_id": 149, "payment_id": 149, "payment_method": "sbp", "payment_status": "captured"}	\N
405	2026-12-16 12:28:41.699217+03	4	150	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-01T13:30:00+03:00", "currency": "RUB", "order_id": 150, "payment_id": 150, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 6490.00, "paid_at": "2026-12-01T13:30:00+03:00", "currency": "RUB", "order_id": 150, "payment_id": 150, "payment_method": "apple_pay", "payment_status": "captured"}	\N
406	2026-12-16 12:28:41.699277+03	4	151	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-02T13:31:00+03:00", "currency": "RUB", "order_id": 151, "payment_id": 151, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-02T13:31:00+03:00", "currency": "RUB", "order_id": 151, "payment_id": 151, "payment_method": "mir_pay", "payment_status": "captured"}	\N
407	2026-12-16 12:28:41.699338+03	4	152	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-03T13:32:00+03:00", "currency": "RUB", "order_id": 152, "payment_id": 152, "payment_method": "card", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-03T13:32:00+03:00", "currency": "RUB", "order_id": 152, "payment_id": 152, "payment_method": "card", "payment_status": "captured"}	\N
408	2026-12-16 12:28:41.699393+03	4	153	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 21.00, "paid_at": "2026-12-04T13:33:00+03:00", "currency": "EUR", "order_id": 153, "payment_id": 153, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 21.00, "paid_at": "2026-12-04T13:33:00+03:00", "currency": "EUR", "order_id": 153, "payment_id": 153, "payment_method": "sbp", "payment_status": "captured"}	\N
409	2026-12-16 12:28:41.699541+03	4	154	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 92.76, "paid_at": "2026-12-05T13:34:00+03:00", "currency": "USD", "order_id": 154, "payment_id": 154, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 92.76, "paid_at": "2026-12-05T13:34:00+03:00", "currency": "USD", "order_id": 154, "payment_id": 154, "payment_method": "apple_pay", "payment_status": "captured"}	\N
410	2026-12-16 12:28:41.699616+03	4	155	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 26250.00, "paid_at": "2026-12-06T13:35:00+03:00", "currency": "RUB", "order_id": 155, "payment_id": 155, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 26250.00, "paid_at": "2026-12-06T13:35:00+03:00", "currency": "RUB", "order_id": 155, "payment_id": 155, "payment_method": "mir_pay", "payment_status": "captured"}	\N
411	2026-12-16 12:28:41.699694+03	4	156	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-07T13:36:00+03:00", "currency": "RUB", "order_id": 156, "payment_id": 156, "payment_method": "card", "payment_status": "captured"}	{"amount": 18500.00, "paid_at": "2026-12-07T13:36:00+03:00", "currency": "RUB", "order_id": 156, "payment_id": 156, "payment_method": "card", "payment_status": "captured"}	\N
412	2026-12-16 12:28:41.699766+03	4	157	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-08T13:37:00+03:00", "currency": "RUB", "order_id": 157, "payment_id": 157, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-08T13:37:00+03:00", "currency": "RUB", "order_id": 157, "payment_id": 157, "payment_method": "sbp", "payment_status": "captured"}	\N
413	2026-12-16 12:28:41.69999+03	4	158	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-09T13:38:00+03:00", "currency": "RUB", "order_id": 158, "payment_id": 158, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-09T13:38:00+03:00", "currency": "RUB", "order_id": 158, "payment_id": 158, "payment_method": "apple_pay", "payment_status": "captured"}	\N
414	2026-12-16 12:28:41.700053+03	4	159	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-10T13:39:00+03:00", "currency": "RUB", "order_id": 159, "payment_id": 159, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-10T13:39:00+03:00", "currency": "RUB", "order_id": 159, "payment_id": 159, "payment_method": "mir_pay", "payment_status": "captured"}	\N
415	2026-12-16 12:28:41.700115+03	4	160	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-01T13:40:00+03:00", "currency": "RUB", "order_id": 160, "payment_id": 160, "payment_method": "card", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-01T13:40:00+03:00", "currency": "RUB", "order_id": 160, "payment_id": 160, "payment_method": "card", "payment_status": "captured"}	\N
416	2026-12-16 12:28:41.700168+03	4	161	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4950.00, "paid_at": "2026-12-02T13:41:00+03:00", "currency": "RUB", "order_id": 161, "payment_id": 161, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 4950.00, "paid_at": "2026-12-02T13:41:00+03:00", "currency": "RUB", "order_id": 161, "payment_id": 161, "payment_method": "sbp", "payment_status": "captured"}	\N
417	2026-12-16 12:28:41.700249+03	4	162	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-03T13:42:00+03:00", "currency": "RUB", "order_id": 162, "payment_id": 162, "payment_method": "apple_pay", "payment_status": "refunded"}	{"amount": 3850.00, "paid_at": "2026-12-03T13:42:00+03:00", "currency": "RUB", "order_id": 162, "payment_id": 162, "payment_method": "apple_pay", "payment_status": "refunded"}	\N
418	2026-12-16 12:28:41.700308+03	4	163	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-04T13:43:00+03:00", "currency": "RUB", "order_id": 163, "payment_id": 163, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-04T13:43:00+03:00", "currency": "RUB", "order_id": 163, "payment_id": 163, "payment_method": "mir_pay", "payment_status": "captured"}	\N
419	2026-12-16 12:28:41.700361+03	4	164	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-05T13:44:00+03:00", "currency": "RUB", "order_id": 164, "payment_id": 164, "payment_method": "card", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-05T13:44:00+03:00", "currency": "RUB", "order_id": 164, "payment_id": 164, "payment_method": "card", "payment_status": "captured"}	\N
420	2026-12-16 12:28:41.701174+03	4	165	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 70.16, "paid_at": "2026-12-06T13:45:00+03:00", "currency": "USD", "order_id": 165, "payment_id": 165, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 70.16, "paid_at": "2026-12-06T13:45:00+03:00", "currency": "USD", "order_id": 165, "payment_id": 165, "payment_method": "sbp", "payment_status": "captured"}	\N
421	2026-12-16 12:28:41.701267+03	4	166	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 23800.00, "paid_at": "2026-12-07T13:46:00+03:00", "currency": "RUB", "order_id": 166, "payment_id": 166, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 23800.00, "paid_at": "2026-12-07T13:46:00+03:00", "currency": "RUB", "order_id": 166, "payment_id": 166, "payment_method": "apple_pay", "payment_status": "captured"}	\N
422	2026-12-16 12:28:41.701323+03	4	167	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 20400.00, "paid_at": "2026-12-08T13:47:00+03:00", "currency": "RUB", "order_id": 167, "payment_id": 167, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 20400.00, "paid_at": "2026-12-08T13:47:00+03:00", "currency": "RUB", "order_id": 167, "payment_id": 167, "payment_method": "mir_pay", "payment_status": "captured"}	\N
423	2026-12-16 12:28:41.701378+03	4	168	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 2100.00, "paid_at": "2026-12-09T13:48:00+03:00", "currency": "RUB", "order_id": 168, "payment_id": 168, "payment_method": "card", "payment_status": "captured"}	{"amount": 2100.00, "paid_at": "2026-12-09T13:48:00+03:00", "currency": "RUB", "order_id": 168, "payment_id": 168, "payment_method": "card", "payment_status": "captured"}	\N
424	2026-12-16 12:28:41.701451+03	4	169	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8580.00, "paid_at": "2026-12-10T13:49:00+03:00", "currency": "RUB", "order_id": 169, "payment_id": 169, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 8580.00, "paid_at": "2026-12-10T13:49:00+03:00", "currency": "RUB", "order_id": 169, "payment_id": 169, "payment_method": "sbp", "payment_status": "captured"}	\N
425	2026-12-16 12:28:41.70151+03	4	170	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 262.50, "paid_at": "2026-12-01T13:50:00+03:00", "currency": "EUR", "order_id": 170, "payment_id": 170, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 262.50, "paid_at": "2026-12-01T13:50:00+03:00", "currency": "EUR", "order_id": 170, "payment_id": 170, "payment_method": "apple_pay", "payment_status": "captured"}	\N
426	2026-12-16 12:28:41.701601+03	4	171	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 18500.00, "paid_at": "2026-12-02T13:51:00+03:00", "currency": "RUB", "order_id": 171, "payment_id": 171, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 18500.00, "paid_at": "2026-12-02T13:51:00+03:00", "currency": "RUB", "order_id": 171, "payment_id": 171, "payment_method": "mir_pay", "payment_status": "captured"}	\N
427	2026-12-16 12:28:41.701801+03	4	172	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 9800.00, "paid_at": "2026-12-03T13:52:00+03:00", "currency": "RUB", "order_id": 172, "payment_id": 172, "payment_method": "card", "payment_status": "captured"}	{"amount": 9800.00, "paid_at": "2026-12-03T13:52:00+03:00", "currency": "RUB", "order_id": 172, "payment_id": 172, "payment_method": "card", "payment_status": "captured"}	\N
428	2026-12-16 12:28:41.701867+03	4	173	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 74970.00, "paid_at": "2026-12-04T13:53:00+03:00", "currency": "RUB", "order_id": 173, "payment_id": 173, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 74970.00, "paid_at": "2026-12-04T13:53:00+03:00", "currency": "RUB", "order_id": 173, "payment_id": 173, "payment_method": "sbp", "payment_status": "captured"}	\N
429	2026-12-16 12:28:41.701927+03	4	174	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 5300.00, "paid_at": "2026-12-05T13:54:00+03:00", "currency": "RUB", "order_id": 174, "payment_id": 174, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 5300.00, "paid_at": "2026-12-05T13:54:00+03:00", "currency": "RUB", "order_id": 174, "payment_id": 174, "payment_method": "apple_pay", "payment_status": "captured"}	\N
430	2026-12-16 12:28:41.702002+03	4	175	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 4900.00, "paid_at": "2026-12-06T13:55:00+03:00", "currency": "RUB", "order_id": 175, "payment_id": 175, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 4900.00, "paid_at": "2026-12-06T13:55:00+03:00", "currency": "RUB", "order_id": 175, "payment_id": 175, "payment_method": "mir_pay", "payment_status": "captured"}	\N
431	2026-12-16 12:28:41.702068+03	4	176	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 53.51, "paid_at": "2026-12-07T13:56:00+03:00", "currency": "USD", "order_id": 176, "payment_id": 176, "payment_method": "card", "payment_status": "captured"}	{"amount": 53.51, "paid_at": "2026-12-07T13:56:00+03:00", "currency": "USD", "order_id": 176, "payment_id": 176, "payment_method": "card", "payment_status": "captured"}	\N
432	2026-12-16 12:28:41.702119+03	4	177	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 3850.00, "paid_at": "2026-12-08T13:57:00+03:00", "currency": "RUB", "order_id": 177, "payment_id": 177, "payment_method": "sbp", "payment_status": "captured"}	{"amount": 3850.00, "paid_at": "2026-12-08T13:57:00+03:00", "currency": "RUB", "order_id": 177, "payment_id": 177, "payment_method": "sbp", "payment_status": "captured"}	\N
433	2026-12-16 12:28:41.702171+03	4	178	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6400.00, "paid_at": "2026-12-09T13:58:00+03:00", "currency": "RUB", "order_id": 178, "payment_id": 178, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-09T13:58:00+03:00", "currency": "RUB", "order_id": 178, "payment_id": 178, "payment_method": "apple_pay", "payment_status": "captured"}	\N
434	2026-12-16 12:28:41.702245+03	4	179	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 8850.00, "paid_at": "2026-12-10T13:59:00+03:00", "currency": "RUB", "order_id": 179, "payment_id": 179, "payment_method": "mir_pay", "payment_status": "captured"}	{"amount": 8850.00, "paid_at": "2026-12-10T13:59:00+03:00", "currency": "RUB", "order_id": 179, "payment_id": 179, "payment_method": "mir_pay", "payment_status": "captured"}	\N
435	2026-12-16 12:28:41.702325+03	4	180	\N	I	1405	postgres	pglineage-app	1	\N	{"amount": 6490.00, "paid_at": "2026-12-01T11:00:00+03:00", "currency": "RUB", "order_id": 180, "payment_id": 180, "payment_method": "card", "payment_status": "refunded"}	{"amount": 6490.00, "paid_at": "2026-12-01T11:00:00+03:00", "currency": "RUB", "order_id": 180, "payment_id": 180, "payment_method": "card", "payment_status": "refunded"}	\N
436	2026-12-16 12:28:41.70925+03	5	1	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Иванов Алексей #1", "customer_id": 1, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***37", "registered_at": "2026-10-01T10:00:00+03:00"}	{"city": "Москва", "full_name": "Иванов Алексей #1", "customer_id": 1, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***37", "registered_at": "2026-10-01T10:00:00+03:00"}	\N
437	2026-12-16 12:28:41.709806+03	5	2	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Петрова Мария #2", "customer_id": 2, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***74", "registered_at": "2026-10-01T11:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Петрова Мария #2", "customer_id": 2, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***74", "registered_at": "2026-10-01T11:00:00+03:00"}	\N
438	2026-12-16 12:28:41.710135+03	5	3	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Смирнов Дмитрий #3", "customer_id": 3, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***11", "registered_at": "2026-10-01T12:00:00+03:00"}	{"city": "Казань", "full_name": "Смирнов Дмитрий #3", "customer_id": 3, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***11", "registered_at": "2026-10-01T12:00:00+03:00"}	\N
439	2026-12-16 12:28:41.710362+03	5	4	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Кузнецова Анна #4", "customer_id": 4, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***48", "registered_at": "2026-10-01T13:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Кузнецова Анна #4", "customer_id": 4, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***48", "registered_at": "2026-10-01T13:00:00+03:00"}	\N
440	2026-12-16 12:28:41.710539+03	5	5	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Соколов Максим #5", "customer_id": 5, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***85", "registered_at": "2026-10-01T14:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Соколов Максим #5", "customer_id": 5, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***85", "registered_at": "2026-10-01T14:00:00+03:00"}	\N
441	2026-12-16 12:28:41.710756+03	5	6	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Попова Елена #6", "customer_id": 6, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***22", "registered_at": "2026-10-01T15:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Попова Елена #6", "customer_id": 6, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***22", "registered_at": "2026-10-01T15:00:00+03:00"}	\N
442	2026-12-16 12:28:41.710835+03	5	7	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Лебедев Артём #7", "customer_id": 7, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***59", "registered_at": "2026-10-01T16:00:00+03:00"}	{"city": "Москва", "full_name": "Лебедев Артём #7", "customer_id": 7, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***59", "registered_at": "2026-10-01T16:00:00+03:00"}	\N
443	2026-12-16 12:28:41.711101+03	5	8	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Козлова Дарья #8", "customer_id": 8, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***96", "registered_at": "2026-10-01T17:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Козлова Дарья #8", "customer_id": 8, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***96", "registered_at": "2026-10-01T17:00:00+03:00"}	\N
444	2026-12-16 12:28:41.711162+03	5	9	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Новиков Иван #9", "customer_id": 9, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***33", "registered_at": "2026-10-01T18:00:00+03:00"}	{"city": "Казань", "full_name": "Новиков Иван #9", "customer_id": 9, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***33", "registered_at": "2026-10-01T18:00:00+03:00"}	\N
445	2026-12-16 12:28:41.711212+03	5	10	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Морозова Ольга #10", "customer_id": 10, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***70", "registered_at": "2026-10-01T19:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Морозова Ольга #10", "customer_id": 10, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***70", "registered_at": "2026-10-01T19:00:00+03:00"}	\N
446	2026-12-16 12:28:41.711262+03	5	11	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Волков Сергей #11", "customer_id": 11, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***07", "registered_at": "2026-10-01T20:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Волков Сергей #11", "customer_id": 11, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***07", "registered_at": "2026-10-01T20:00:00+03:00"}	\N
447	2026-12-16 12:28:41.711315+03	5	12	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Фёдорова Наталья #12", "customer_id": 12, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***44", "registered_at": "2026-10-01T21:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Фёдорова Наталья #12", "customer_id": 12, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***44", "registered_at": "2026-10-01T21:00:00+03:00"}	\N
448	2026-12-16 12:28:41.711365+03	5	13	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Зайцев Кирилл #13", "customer_id": 13, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***81", "registered_at": "2026-10-01T22:00:00+03:00"}	{"city": "Москва", "full_name": "Зайцев Кирилл #13", "customer_id": 13, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***81", "registered_at": "2026-10-01T22:00:00+03:00"}	\N
449	2026-12-16 12:28:41.71141+03	5	14	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Павлова Виктория #14", "customer_id": 14, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***18", "registered_at": "2026-10-01T23:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Павлова Виктория #14", "customer_id": 14, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***18", "registered_at": "2026-10-01T23:00:00+03:00"}	\N
450	2026-12-16 12:28:41.711457+03	5	15	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Семёнов Никита #15", "customer_id": 15, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***55", "registered_at": "2026-10-02T00:00:00+03:00"}	{"city": "Казань", "full_name": "Семёнов Никита #15", "customer_id": 15, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***55", "registered_at": "2026-10-02T00:00:00+03:00"}	\N
451	2026-12-16 12:28:41.711502+03	5	16	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Иванов Алексей #16", "customer_id": 16, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***92", "registered_at": "2026-10-02T01:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Иванов Алексей #16", "customer_id": 16, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***92", "registered_at": "2026-10-02T01:00:00+03:00"}	\N
452	2026-12-16 12:28:41.711553+03	5	17	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Петрова Мария #17", "customer_id": 17, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***29", "registered_at": "2026-10-02T02:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Петрова Мария #17", "customer_id": 17, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***29", "registered_at": "2026-10-02T02:00:00+03:00"}	\N
453	2026-12-16 12:28:41.711603+03	5	18	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Смирнов Дмитрий #18", "customer_id": 18, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***66", "registered_at": "2026-10-02T03:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Смирнов Дмитрий #18", "customer_id": 18, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***66", "registered_at": "2026-10-02T03:00:00+03:00"}	\N
454	2026-12-16 12:28:41.711685+03	5	19	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Кузнецова Анна #19", "customer_id": 19, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***03", "registered_at": "2026-10-02T04:00:00+03:00"}	{"city": "Москва", "full_name": "Кузнецова Анна #19", "customer_id": 19, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***03", "registered_at": "2026-10-02T04:00:00+03:00"}	\N
455	2026-12-16 12:28:41.711737+03	5	20	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Соколов Максим #20", "customer_id": 20, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***40", "registered_at": "2026-10-02T05:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Соколов Максим #20", "customer_id": 20, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***40", "registered_at": "2026-10-02T05:00:00+03:00"}	\N
456	2026-12-16 12:28:41.711785+03	5	21	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Попова Елена #21", "customer_id": 21, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***77", "registered_at": "2026-10-02T06:00:00+03:00"}	{"city": "Казань", "full_name": "Попова Елена #21", "customer_id": 21, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***77", "registered_at": "2026-10-02T06:00:00+03:00"}	\N
457	2026-12-16 12:28:41.711832+03	5	22	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Лебедев Артём #22", "customer_id": 22, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***14", "registered_at": "2026-10-02T07:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Лебедев Артём #22", "customer_id": 22, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***14", "registered_at": "2026-10-02T07:00:00+03:00"}	\N
458	2026-12-16 12:28:41.711877+03	5	23	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Козлова Дарья #23", "customer_id": 23, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***51", "registered_at": "2026-10-02T08:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Козлова Дарья #23", "customer_id": 23, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***51", "registered_at": "2026-10-02T08:00:00+03:00"}	\N
459	2026-12-16 12:28:41.712034+03	5	24	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Новиков Иван #24", "customer_id": 24, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***88", "registered_at": "2026-10-02T09:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Новиков Иван #24", "customer_id": 24, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***88", "registered_at": "2026-10-02T09:00:00+03:00"}	\N
460	2026-12-16 12:28:41.712083+03	5	25	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Морозова Ольга #25", "customer_id": 25, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***25", "registered_at": "2026-10-02T10:00:00+03:00"}	{"city": "Москва", "full_name": "Морозова Ольга #25", "customer_id": 25, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***25", "registered_at": "2026-10-02T10:00:00+03:00"}	\N
461	2026-12-16 12:28:41.712129+03	5	26	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Волков Сергей #26", "customer_id": 26, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***62", "registered_at": "2026-10-02T11:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Волков Сергей #26", "customer_id": 26, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***62", "registered_at": "2026-10-02T11:00:00+03:00"}	\N
462	2026-12-16 12:28:41.712177+03	5	27	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Фёдорова Наталья #27", "customer_id": 27, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***99", "registered_at": "2026-10-02T12:00:00+03:00"}	{"city": "Казань", "full_name": "Фёдорова Наталья #27", "customer_id": 27, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***99", "registered_at": "2026-10-02T12:00:00+03:00"}	\N
463	2026-12-16 12:28:41.712223+03	5	28	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Зайцев Кирилл #28", "customer_id": 28, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***36", "registered_at": "2026-10-02T13:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Зайцев Кирилл #28", "customer_id": 28, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***36", "registered_at": "2026-10-02T13:00:00+03:00"}	\N
464	2026-12-16 12:28:41.712345+03	5	29	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Павлова Виктория #29", "customer_id": 29, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***73", "registered_at": "2026-10-02T14:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Павлова Виктория #29", "customer_id": 29, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***73", "registered_at": "2026-10-02T14:00:00+03:00"}	\N
465	2026-12-16 12:28:41.712411+03	5	30	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Семёнов Никита #30", "customer_id": 30, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***10", "registered_at": "2026-10-02T15:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Семёнов Никита #30", "customer_id": 30, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***10", "registered_at": "2026-10-02T15:00:00+03:00"}	\N
466	2026-12-16 12:28:41.712462+03	5	31	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Иванов Алексей #31", "customer_id": 31, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***47", "registered_at": "2026-10-02T16:00:00+03:00"}	{"city": "Москва", "full_name": "Иванов Алексей #31", "customer_id": 31, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***47", "registered_at": "2026-10-02T16:00:00+03:00"}	\N
467	2026-12-16 12:28:41.712595+03	5	32	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Петрова Мария #32", "customer_id": 32, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***84", "registered_at": "2026-10-02T17:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Петрова Мария #32", "customer_id": 32, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***84", "registered_at": "2026-10-02T17:00:00+03:00"}	\N
468	2026-12-16 12:28:41.712644+03	5	33	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Смирнов Дмитрий #33", "customer_id": 33, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***21", "registered_at": "2026-10-02T18:00:00+03:00"}	{"city": "Казань", "full_name": "Смирнов Дмитрий #33", "customer_id": 33, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***21", "registered_at": "2026-10-02T18:00:00+03:00"}	\N
469	2026-12-16 12:28:41.71269+03	5	34	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Кузнецова Анна #34", "customer_id": 34, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***58", "registered_at": "2026-10-02T19:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Кузнецова Анна #34", "customer_id": 34, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***58", "registered_at": "2026-10-02T19:00:00+03:00"}	\N
470	2026-12-16 12:28:41.712738+03	5	35	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Соколов Максим #35", "customer_id": 35, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***95", "registered_at": "2026-10-02T20:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Соколов Максим #35", "customer_id": 35, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***95", "registered_at": "2026-10-02T20:00:00+03:00"}	\N
471	2026-12-16 12:28:41.712783+03	5	36	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Попова Елена #36", "customer_id": 36, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***32", "registered_at": "2026-10-02T21:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Попова Елена #36", "customer_id": 36, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***32", "registered_at": "2026-10-02T21:00:00+03:00"}	\N
472	2026-12-16 12:28:41.71283+03	5	37	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Лебедев Артём #37", "customer_id": 37, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***69", "registered_at": "2026-10-02T22:00:00+03:00"}	{"city": "Москва", "full_name": "Лебедев Артём #37", "customer_id": 37, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***69", "registered_at": "2026-10-02T22:00:00+03:00"}	\N
473	2026-12-16 12:28:41.71288+03	5	38	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Козлова Дарья #38", "customer_id": 38, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***06", "registered_at": "2026-10-02T23:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Козлова Дарья #38", "customer_id": 38, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***06", "registered_at": "2026-10-02T23:00:00+03:00"}	\N
474	2026-12-16 12:28:41.712929+03	5	39	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Новиков Иван #39", "customer_id": 39, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***43", "registered_at": "2026-10-03T00:00:00+03:00"}	{"city": "Казань", "full_name": "Новиков Иван #39", "customer_id": 39, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***43", "registered_at": "2026-10-03T00:00:00+03:00"}	\N
475	2026-12-16 12:28:41.712982+03	5	40	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Морозова Ольга #40", "customer_id": 40, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***80", "registered_at": "2026-10-03T01:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Морозова Ольга #40", "customer_id": 40, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***80", "registered_at": "2026-10-03T01:00:00+03:00"}	\N
476	2026-12-16 12:28:41.713039+03	5	41	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Волков Сергей #41", "customer_id": 41, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***17", "registered_at": "2026-10-03T02:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Волков Сергей #41", "customer_id": 41, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***17", "registered_at": "2026-10-03T02:00:00+03:00"}	\N
477	2026-12-16 12:28:41.713087+03	5	42	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Фёдорова Наталья #42", "customer_id": 42, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***54", "registered_at": "2026-10-03T03:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Фёдорова Наталья #42", "customer_id": 42, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***54", "registered_at": "2026-10-03T03:00:00+03:00"}	\N
478	2026-12-16 12:28:41.713135+03	5	43	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Зайцев Кирилл #43", "customer_id": 43, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***91", "registered_at": "2026-10-03T04:00:00+03:00"}	{"city": "Москва", "full_name": "Зайцев Кирилл #43", "customer_id": 43, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***91", "registered_at": "2026-10-03T04:00:00+03:00"}	\N
479	2026-12-16 12:28:41.71318+03	5	44	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Павлова Виктория #44", "customer_id": 44, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***28", "registered_at": "2026-10-03T05:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Павлова Виктория #44", "customer_id": 44, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***28", "registered_at": "2026-10-03T05:00:00+03:00"}	\N
480	2026-12-16 12:28:41.713276+03	5	45	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Семёнов Никита #45", "customer_id": 45, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***65", "registered_at": "2026-10-03T06:00:00+03:00"}	{"city": "Казань", "full_name": "Семёнов Никита #45", "customer_id": 45, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***65", "registered_at": "2026-10-03T06:00:00+03:00"}	\N
481	2026-12-16 12:28:41.713323+03	5	46	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Иванов Алексей #46", "customer_id": 46, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***02", "registered_at": "2026-10-03T07:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Иванов Алексей #46", "customer_id": 46, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***02", "registered_at": "2026-10-03T07:00:00+03:00"}	\N
482	2026-12-16 12:28:41.713368+03	5	47	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Петрова Мария #47", "customer_id": 47, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***39", "registered_at": "2026-10-03T08:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Петрова Мария #47", "customer_id": 47, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***39", "registered_at": "2026-10-03T08:00:00+03:00"}	\N
483	2026-12-16 12:28:41.713415+03	5	48	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Смирнов Дмитрий #48", "customer_id": 48, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***76", "registered_at": "2026-10-03T09:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Смирнов Дмитрий #48", "customer_id": 48, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***76", "registered_at": "2026-10-03T09:00:00+03:00"}	\N
484	2026-12-16 12:28:41.713459+03	5	49	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Кузнецова Анна #49", "customer_id": 49, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***13", "registered_at": "2026-10-03T10:00:00+03:00"}	{"city": "Москва", "full_name": "Кузнецова Анна #49", "customer_id": 49, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***13", "registered_at": "2026-10-03T10:00:00+03:00"}	\N
485	2026-12-16 12:28:41.713569+03	5	50	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Соколов Максим #50", "customer_id": 50, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***50", "registered_at": "2026-10-03T11:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Соколов Максим #50", "customer_id": 50, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***50", "registered_at": "2026-10-03T11:00:00+03:00"}	\N
486	2026-12-16 12:28:41.713624+03	5	51	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Попова Елена #51", "customer_id": 51, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***87", "registered_at": "2026-10-03T12:00:00+03:00"}	{"city": "Казань", "full_name": "Попова Елена #51", "customer_id": 51, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***87", "registered_at": "2026-10-03T12:00:00+03:00"}	\N
487	2026-12-16 12:28:41.713676+03	5	52	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Лебедев Артём #52", "customer_id": 52, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***24", "registered_at": "2026-10-03T13:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Лебедев Артём #52", "customer_id": 52, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***24", "registered_at": "2026-10-03T13:00:00+03:00"}	\N
488	2026-12-16 12:28:41.713727+03	5	53	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Козлова Дарья #53", "customer_id": 53, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***61", "registered_at": "2026-10-03T14:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Козлова Дарья #53", "customer_id": 53, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***61", "registered_at": "2026-10-03T14:00:00+03:00"}	\N
489	2026-12-16 12:28:41.713775+03	5	54	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Новиков Иван #54", "customer_id": 54, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***98", "registered_at": "2026-10-03T15:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Новиков Иван #54", "customer_id": 54, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***98", "registered_at": "2026-10-03T15:00:00+03:00"}	\N
490	2026-12-16 12:28:41.71382+03	5	55	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Москва", "full_name": "Морозова Ольга #55", "customer_id": 55, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***35", "registered_at": "2026-10-03T16:00:00+03:00"}	{"city": "Москва", "full_name": "Морозова Ольга #55", "customer_id": 55, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***35", "registered_at": "2026-10-03T16:00:00+03:00"}	\N
491	2026-12-16 12:28:41.713866+03	5	56	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Санкт-Петербург", "full_name": "Волков Сергей #56", "customer_id": 56, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***72", "registered_at": "2026-10-03T17:00:00+03:00"}	{"city": "Санкт-Петербург", "full_name": "Волков Сергей #56", "customer_id": 56, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***72", "registered_at": "2026-10-03T17:00:00+03:00"}	\N
492	2026-12-16 12:28:41.713911+03	5	57	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Казань", "full_name": "Фёдорова Наталья #57", "customer_id": 57, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***09", "registered_at": "2026-10-03T18:00:00+03:00"}	{"city": "Казань", "full_name": "Фёдорова Наталья #57", "customer_id": 57, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***09", "registered_at": "2026-10-03T18:00:00+03:00"}	\N
493	2026-12-16 12:28:41.714+03	5	58	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Екатеринбург", "full_name": "Зайцев Кирилл #58", "customer_id": 58, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***46", "registered_at": "2026-10-03T19:00:00+03:00"}	{"city": "Екатеринбург", "full_name": "Зайцев Кирилл #58", "customer_id": 58, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***46", "registered_at": "2026-10-03T19:00:00+03:00"}	\N
494	2026-12-16 12:28:41.714047+03	5	59	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Новосибирск", "full_name": "Павлова Виктория #59", "customer_id": 59, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***83", "registered_at": "2026-10-03T20:00:00+03:00"}	{"city": "Новосибирск", "full_name": "Павлова Виктория #59", "customer_id": 59, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***83", "registered_at": "2026-10-03T20:00:00+03:00"}	\N
495	2026-12-16 12:28:41.714092+03	5	60	\N	I	1405	postgres	pglineage-app	2	\N	{"city": "Нижний Новгород", "full_name": "Семёнов Никита #60", "customer_id": 60, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***20", "registered_at": "2026-10-03T21:00:00+03:00"}	{"city": "Нижний Новгород", "full_name": "Семёнов Никита #60", "customer_id": 60, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***20", "registered_at": "2026-10-03T21:00:00+03:00"}	\N
496	2026-12-16 12:28:41.723187+03	6	1	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 1, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	{"order_id": 1, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	\N
497	2026-12-16 12:28:41.723379+03	6	2	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 2, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	{"order_id": 2, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	\N
498	2026-12-16 12:28:41.723499+03	6	3	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 3, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	{"order_id": 3, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	\N
499	2026-12-16 12:28:41.723601+03	6	4	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 4, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	{"order_id": 4, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	\N
500	2026-12-16 12:28:41.723694+03	6	5	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 5, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	{"order_id": 5, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	\N
501	2026-12-16 12:28:41.72379+03	6	6	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 6, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "completed"}	{"order_id": 6, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "completed"}	\N
502	2026-12-16 12:28:41.723843+03	6	7	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 7, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	{"order_id": 7, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	\N
503	2026-12-16 12:28:41.72389+03	6	8	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 8, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	{"order_id": 8, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	\N
504	2026-12-16 12:28:41.723938+03	6	9	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 9, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	{"order_id": 9, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	\N
505	2026-12-16 12:28:41.723984+03	6	10	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 10, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	{"order_id": 10, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	\N
506	2026-12-16 12:28:41.72403+03	6	11	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 11, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	{"order_id": 11, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	\N
507	2026-12-16 12:28:41.724078+03	6	12	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 12, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "completed"}	{"order_id": 12, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "completed"}	\N
508	2026-12-16 12:28:41.724193+03	6	13	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 13, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	{"order_id": 13, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	\N
509	2026-12-16 12:28:41.72458+03	6	14	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 14, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	{"order_id": 14, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	\N
510	2026-12-16 12:28:41.724679+03	6	15	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 15, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	{"order_id": 15, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	\N
511	2026-12-16 12:28:41.724738+03	6	16	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 16, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	{"order_id": 16, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	\N
512	2026-12-16 12:28:41.724791+03	6	17	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 17, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	{"order_id": 17, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	\N
513	2026-12-16 12:28:41.724844+03	6	19	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 19, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	{"order_id": 19, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	\N
514	2026-12-16 12:28:41.724894+03	6	20	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 20, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	{"order_id": 20, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	\N
515	2026-12-16 12:28:41.724944+03	6	21	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 21, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	{"order_id": 21, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	\N
516	2026-12-16 12:28:41.724997+03	6	22	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 22, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	{"order_id": 22, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	\N
517	2026-12-16 12:28:41.725047+03	6	23	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 23, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	{"order_id": 23, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	\N
518	2026-12-16 12:28:41.725097+03	6	24	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 24, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "completed"}	{"order_id": 24, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "completed"}	\N
519	2026-12-16 12:28:41.725148+03	6	25	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 25, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	{"order_id": 25, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	\N
520	2026-12-16 12:28:41.725198+03	6	26	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 26, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	{"order_id": 26, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	\N
521	2026-12-16 12:28:41.725248+03	6	27	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 27, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	{"order_id": 27, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	\N
522	2026-12-16 12:28:41.725298+03	6	28	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 28, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	{"order_id": 28, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	\N
523	2026-12-16 12:28:41.72535+03	6	29	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 29, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	{"order_id": 29, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	\N
524	2026-12-16 12:28:41.725448+03	6	30	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 30, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "completed"}	{"order_id": 30, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "completed"}	\N
525	2026-12-16 12:28:41.725502+03	6	31	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 31, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	{"order_id": 31, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	\N
526	2026-12-16 12:28:41.725552+03	6	32	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 32, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	{"order_id": 32, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	\N
527	2026-12-16 12:28:41.725601+03	6	33	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 33, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	{"order_id": 33, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	\N
528	2026-12-16 12:28:41.725652+03	6	34	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 34, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	{"order_id": 34, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	\N
529	2026-12-16 12:28:41.725702+03	6	35	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 35, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	{"order_id": 35, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	\N
530	2026-12-16 12:28:41.725752+03	6	37	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 37, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	{"order_id": 37, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	\N
531	2026-12-16 12:28:41.725802+03	6	38	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 38, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	{"order_id": 38, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	\N
532	2026-12-16 12:28:41.725852+03	6	39	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 39, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	{"order_id": 39, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	\N
533	2026-12-16 12:28:41.725902+03	6	40	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 40, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	{"order_id": 40, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	\N
534	2026-12-16 12:28:41.725952+03	6	41	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 41, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	{"order_id": 41, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	\N
535	2026-12-16 12:28:41.726+03	6	42	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 42, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "completed"}	{"order_id": 42, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "completed"}	\N
536	2026-12-16 12:28:41.72616+03	6	43	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 43, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	{"order_id": 43, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	\N
537	2026-12-16 12:28:41.726216+03	6	44	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 44, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	{"order_id": 44, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	\N
538	2026-12-16 12:28:41.726267+03	6	45	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 45, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	{"order_id": 45, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	\N
539	2026-12-16 12:28:41.726319+03	6	46	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 46, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	{"order_id": 46, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	\N
540	2026-12-16 12:28:41.726391+03	6	47	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 47, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	{"order_id": 47, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	\N
541	2026-12-16 12:28:41.726442+03	6	48	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 48, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "completed"}	{"order_id": 48, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "completed"}	\N
542	2026-12-16 12:28:41.726494+03	6	49	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 49, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	{"order_id": 49, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	\N
543	2026-12-16 12:28:41.726544+03	6	50	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 50, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	{"order_id": 50, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	\N
544	2026-12-16 12:28:41.726593+03	6	51	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 51, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	{"order_id": 51, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	\N
545	2026-12-16 12:28:41.726643+03	6	52	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 52, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	{"order_id": 52, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	\N
546	2026-12-16 12:28:41.726692+03	6	53	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 53, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	{"order_id": 53, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	\N
547	2026-12-16 12:28:41.726742+03	6	55	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 55, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	{"order_id": 55, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	\N
548	2026-12-16 12:28:41.726792+03	6	56	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 56, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	{"order_id": 56, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	\N
549	2026-12-16 12:28:41.726841+03	6	57	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 57, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	{"order_id": 57, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	\N
550	2026-12-16 12:28:41.72689+03	6	58	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 58, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	{"order_id": 58, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	\N
551	2026-12-16 12:28:41.72694+03	6	59	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 59, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	{"order_id": 59, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	\N
552	2026-12-16 12:28:41.726988+03	6	60	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 60, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "completed"}	{"order_id": 60, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "completed"}	\N
553	2026-12-16 12:28:41.727038+03	6	61	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 61, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	{"order_id": 61, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	\N
554	2026-12-16 12:28:41.727217+03	6	62	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 62, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	{"order_id": 62, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	\N
555	2026-12-16 12:28:41.727287+03	6	63	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 63, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	{"order_id": 63, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	\N
556	2026-12-16 12:28:41.727363+03	6	64	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 64, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	{"order_id": 64, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	\N
557	2026-12-16 12:28:41.727423+03	6	65	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 65, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	{"order_id": 65, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	\N
558	2026-12-16 12:28:41.727472+03	6	66	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 66, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "completed"}	{"order_id": 66, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 43, "order_status": "completed"}	\N
559	2026-12-16 12:28:41.727524+03	6	67	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 67, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	{"order_id": 67, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	\N
560	2026-12-16 12:28:41.727573+03	6	68	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 68, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	{"order_id": 68, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	\N
561	2026-12-16 12:28:41.727622+03	6	69	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 69, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	{"order_id": 69, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	\N
562	2026-12-16 12:28:41.727674+03	6	70	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 70, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	{"order_id": 70, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	\N
563	2026-12-16 12:28:41.727785+03	6	71	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 71, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	{"order_id": 71, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	\N
564	2026-12-16 12:28:41.727854+03	6	73	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 73, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	{"order_id": 73, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	\N
565	2026-12-16 12:28:41.727908+03	6	74	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 74, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	{"order_id": 74, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	\N
566	2026-12-16 12:28:41.727958+03	6	75	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 75, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	{"order_id": 75, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	\N
567	2026-12-16 12:28:41.728007+03	6	76	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 76, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	{"order_id": 76, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	\N
568	2026-12-16 12:28:41.728058+03	6	77	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 77, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	{"order_id": 77, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	\N
569	2026-12-16 12:28:41.728108+03	6	78	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 78, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "completed"}	{"order_id": 78, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "completed"}	\N
570	2026-12-16 12:28:41.728167+03	6	79	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 79, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	{"order_id": 79, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	\N
571	2026-12-16 12:28:41.728274+03	6	80	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 80, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	{"order_id": 80, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	\N
572	2026-12-16 12:28:41.728354+03	6	81	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 81, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	{"order_id": 81, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	\N
573	2026-12-16 12:28:41.728419+03	6	82	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 82, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	{"order_id": 82, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	\N
574	2026-12-16 12:28:41.728472+03	6	83	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 83, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	{"order_id": 83, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	\N
575	2026-12-16 12:28:41.728521+03	6	84	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 84, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "completed"}	{"order_id": 84, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 49, "order_status": "completed"}	\N
576	2026-12-16 12:28:41.728582+03	6	85	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 85, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	{"order_id": 85, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	\N
577	2026-12-16 12:28:41.728635+03	6	86	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 86, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	{"order_id": 86, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	\N
578	2026-12-16 12:28:41.728689+03	6	87	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 87, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	{"order_id": 87, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	\N
579	2026-12-16 12:28:41.728754+03	6	88	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 88, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	{"order_id": 88, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	\N
580	2026-12-16 12:28:41.728812+03	6	89	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 89, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	{"order_id": 89, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	\N
581	2026-12-16 12:28:41.728863+03	6	91	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 91, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	{"order_id": 91, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	\N
582	2026-12-16 12:28:41.728914+03	6	92	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 92, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	{"order_id": 92, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	\N
583	2026-12-16 12:28:41.728981+03	6	93	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 93, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	{"order_id": 93, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	\N
584	2026-12-16 12:28:41.729113+03	6	94	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 94, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	{"order_id": 94, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	\N
585	2026-12-16 12:28:41.729173+03	6	95	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 95, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	{"order_id": 95, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	\N
586	2026-12-16 12:28:41.729225+03	6	96	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 96, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "completed"}	{"order_id": 96, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "completed"}	\N
587	2026-12-16 12:28:41.729286+03	6	97	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 97, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	{"order_id": 97, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	\N
588	2026-12-16 12:28:41.729359+03	6	98	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 98, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	{"order_id": 98, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	\N
589	2026-12-16 12:28:41.729423+03	6	99	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 99, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	{"order_id": 99, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	\N
590	2026-12-16 12:28:41.729543+03	6	100	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 100, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	{"order_id": 100, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	\N
591	2026-12-16 12:28:41.729599+03	6	101	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 101, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	{"order_id": 101, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	\N
592	2026-12-16 12:28:41.729652+03	6	102	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 102, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "completed"}	{"order_id": 102, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 55, "order_status": "completed"}	\N
593	2026-12-16 12:28:41.729701+03	6	103	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 103, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	{"order_id": 103, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	\N
594	2026-12-16 12:28:41.729751+03	6	104	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 104, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	{"order_id": 104, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	\N
595	2026-12-16 12:28:41.729802+03	6	105	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 105, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	{"order_id": 105, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	\N
596	2026-12-16 12:28:41.729852+03	6	106	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 106, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	{"order_id": 106, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	\N
597	2026-12-16 12:28:41.729901+03	6	107	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 107, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	{"order_id": 107, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	\N
598	2026-12-16 12:28:41.729952+03	6	109	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 109, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	{"order_id": 109, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	\N
599	2026-12-16 12:28:41.730001+03	6	110	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 110, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	{"order_id": 110, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	\N
600	2026-12-16 12:28:41.73005+03	6	111	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 111, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	{"order_id": 111, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	\N
601	2026-12-16 12:28:41.730101+03	6	112	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 112, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	{"order_id": 112, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	\N
602	2026-12-16 12:28:41.730158+03	6	113	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 113, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	{"order_id": 113, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	\N
603	2026-12-16 12:28:41.730209+03	6	114	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 114, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "completed"}	{"order_id": 114, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "completed"}	\N
604	2026-12-16 12:28:41.730279+03	6	115	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 115, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	{"order_id": 115, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	\N
605	2026-12-16 12:28:41.73033+03	6	116	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 116, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	{"order_id": 116, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	\N
606	2026-12-16 12:28:41.73038+03	6	117	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 117, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	{"order_id": 117, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	\N
607	2026-12-16 12:28:41.730431+03	6	118	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 118, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	{"order_id": 118, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	\N
608	2026-12-16 12:28:41.73048+03	6	119	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 119, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	{"order_id": 119, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	\N
609	2026-12-16 12:28:41.730532+03	6	120	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 120, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "completed"}	{"order_id": 120, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 1, "order_status": "completed"}	\N
610	2026-12-16 12:28:41.730582+03	6	121	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 121, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	{"order_id": 121, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 8, "order_status": "completed"}	\N
611	2026-12-16 12:28:41.730631+03	6	122	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 122, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	{"order_id": 122, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 15, "order_status": "completed"}	\N
612	2026-12-16 12:28:41.730682+03	6	123	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 123, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	{"order_id": 123, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 22, "order_status": "completed"}	\N
613	2026-12-16 12:28:41.730731+03	6	124	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 124, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	{"order_id": 124, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 29, "order_status": "completed"}	\N
614	2026-12-16 12:28:41.73078+03	6	125	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 125, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	{"order_id": 125, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 36, "order_status": "completed"}	\N
615	2026-12-16 12:28:41.730831+03	6	127	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 127, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	{"order_id": 127, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 50, "order_status": "completed"}	\N
616	2026-12-16 12:28:41.730881+03	6	128	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 128, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	{"order_id": 128, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 57, "order_status": "completed"}	\N
617	2026-12-16 12:28:41.730982+03	6	129	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 129, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	{"order_id": 129, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 4, "order_status": "completed"}	\N
618	2026-12-16 12:28:41.731038+03	6	130	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 130, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	{"order_id": 130, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 11, "order_status": "completed"}	\N
619	2026-12-16 12:28:41.731088+03	6	131	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 131, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	{"order_id": 131, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 18, "order_status": "completed"}	\N
620	2026-12-16 12:28:41.731157+03	6	132	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 132, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "completed"}	{"order_id": 132, "quantity": 1, "order_date": "2026-12-03", "product_id": 4, "customer_id": 25, "order_status": "completed"}	\N
621	2026-12-16 12:28:41.731209+03	6	133	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 133, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	{"order_id": 133, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 32, "order_status": "completed"}	\N
622	2026-12-16 12:28:41.731259+03	6	134	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 134, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	{"order_id": 134, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 39, "order_status": "completed"}	\N
623	2026-12-16 12:28:41.731308+03	6	135	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 135, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	{"order_id": 135, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 46, "order_status": "completed"}	\N
624	2026-12-16 12:28:41.731359+03	6	136	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 136, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	{"order_id": 136, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 53, "order_status": "completed"}	\N
625	2026-12-16 12:28:41.731408+03	6	137	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 137, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	{"order_id": 137, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 60, "order_status": "completed"}	\N
626	2026-12-16 12:28:41.731458+03	6	138	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 138, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "completed"}	{"order_id": 138, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 7, "order_status": "completed"}	\N
627	2026-12-16 12:28:41.731509+03	6	139	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 139, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	{"order_id": 139, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 14, "order_status": "completed"}	\N
628	2026-12-16 12:28:41.731559+03	6	140	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 140, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	{"order_id": 140, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 21, "order_status": "completed"}	\N
629	2026-12-16 12:28:41.731607+03	6	141	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 141, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	{"order_id": 141, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 28, "order_status": "completed"}	\N
630	2026-12-16 12:28:41.731657+03	6	142	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 142, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	{"order_id": 142, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 35, "order_status": "completed"}	\N
631	2026-12-16 12:28:41.731706+03	6	143	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 143, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	{"order_id": 143, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 42, "order_status": "completed"}	\N
632	2026-12-16 12:28:41.731756+03	6	145	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 145, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	{"order_id": 145, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 56, "order_status": "completed"}	\N
633	2026-12-16 12:28:41.731807+03	6	146	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 146, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	{"order_id": 146, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 3, "order_status": "completed"}	\N
634	2026-12-16 12:28:41.731857+03	6	147	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 147, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	{"order_id": 147, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 10, "order_status": "completed"}	\N
635	2026-12-16 12:28:41.731905+03	6	148	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 148, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	{"order_id": 148, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 17, "order_status": "completed"}	\N
636	2026-12-16 12:28:41.731974+03	6	149	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 149, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	{"order_id": 149, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 24, "order_status": "completed"}	\N
637	2026-12-16 12:28:41.732026+03	6	150	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 150, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "completed"}	{"order_id": 150, "quantity": 1, "order_date": "2026-12-01", "product_id": 1, "customer_id": 31, "order_status": "completed"}	\N
638	2026-12-16 12:28:41.732076+03	6	151	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 151, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	{"order_id": 151, "quantity": 2, "order_date": "2026-12-02", "product_id": 5, "customer_id": 38, "order_status": "completed"}	\N
639	2026-12-16 12:28:41.732127+03	6	152	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 152, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	{"order_id": 152, "quantity": 3, "order_date": "2026-12-03", "product_id": 9, "customer_id": 45, "order_status": "completed"}	\N
640	2026-12-16 12:28:41.732187+03	6	153	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 153, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	{"order_id": 153, "quantity": 1, "order_date": "2026-12-04", "product_id": 13, "customer_id": 52, "order_status": "completed"}	\N
641	2026-12-16 12:28:41.732239+03	6	154	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 154, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	{"order_id": 154, "quantity": 2, "order_date": "2026-12-05", "product_id": 2, "customer_id": 59, "order_status": "completed"}	\N
642	2026-12-16 12:28:41.732291+03	6	155	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 155, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	{"order_id": 155, "quantity": 3, "order_date": "2026-12-06", "product_id": 6, "customer_id": 6, "order_status": "completed"}	\N
643	2026-12-16 12:28:41.732341+03	6	156	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 156, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "completed"}	{"order_id": 156, "quantity": 1, "order_date": "2026-12-07", "product_id": 10, "customer_id": 13, "order_status": "completed"}	\N
644	2026-12-16 12:28:41.732446+03	6	157	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 157, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	{"order_id": 157, "quantity": 2, "order_date": "2026-12-08", "product_id": 14, "customer_id": 20, "order_status": "completed"}	\N
645	2026-12-16 12:28:41.732501+03	6	158	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 158, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	{"order_id": 158, "quantity": 3, "order_date": "2026-12-09", "product_id": 3, "customer_id": 27, "order_status": "completed"}	\N
646	2026-12-16 12:28:41.732552+03	6	159	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 159, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	{"order_id": 159, "quantity": 1, "order_date": "2026-12-10", "product_id": 7, "customer_id": 34, "order_status": "completed"}	\N
647	2026-12-16 12:28:41.732601+03	6	160	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 160, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	{"order_id": 160, "quantity": 2, "order_date": "2026-12-01", "product_id": 11, "customer_id": 41, "order_status": "completed"}	\N
648	2026-12-16 12:28:41.732653+03	6	161	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 161, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	{"order_id": 161, "quantity": 3, "order_date": "2026-12-02", "product_id": 15, "customer_id": 48, "order_status": "completed"}	\N
649	2026-12-16 12:28:41.732702+03	6	163	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 163, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	{"order_id": 163, "quantity": 2, "order_date": "2026-12-04", "product_id": 8, "customer_id": 2, "order_status": "completed"}	\N
650	2026-12-16 12:28:41.732752+03	6	164	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 164, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	{"order_id": 164, "quantity": 3, "order_date": "2026-12-05", "product_id": 12, "customer_id": 9, "order_status": "completed"}	\N
651	2026-12-16 12:28:41.732803+03	6	165	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 165, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	{"order_id": 165, "quantity": 1, "order_date": "2026-12-06", "product_id": 1, "customer_id": 16, "order_status": "completed"}	\N
652	2026-12-16 12:28:41.732873+03	6	166	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 166, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	{"order_id": 166, "quantity": 2, "order_date": "2026-12-07", "product_id": 5, "customer_id": 23, "order_status": "completed"}	\N
653	2026-12-16 12:28:41.732923+03	6	167	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 167, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	{"order_id": 167, "quantity": 3, "order_date": "2026-12-08", "product_id": 9, "customer_id": 30, "order_status": "completed"}	\N
654	2026-12-16 12:28:41.732974+03	6	168	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 168, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "completed"}	{"order_id": 168, "quantity": 1, "order_date": "2026-12-09", "product_id": 13, "customer_id": 37, "order_status": "completed"}	\N
655	2026-12-16 12:28:41.733023+03	6	169	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 169, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	{"order_id": 169, "quantity": 2, "order_date": "2026-12-10", "product_id": 2, "customer_id": 44, "order_status": "completed"}	\N
656	2026-12-16 12:28:41.733073+03	6	170	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 170, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	{"order_id": 170, "quantity": 3, "order_date": "2026-12-01", "product_id": 6, "customer_id": 51, "order_status": "completed"}	\N
657	2026-12-16 12:28:41.733125+03	6	171	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 171, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	{"order_id": 171, "quantity": 1, "order_date": "2026-12-02", "product_id": 10, "customer_id": 58, "order_status": "completed"}	\N
658	2026-12-16 12:28:41.733174+03	6	172	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 172, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	{"order_id": 172, "quantity": 2, "order_date": "2026-12-03", "product_id": 14, "customer_id": 5, "order_status": "completed"}	\N
659	2026-12-16 12:28:41.733223+03	6	173	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 173, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	{"order_id": 173, "quantity": 3, "order_date": "2026-12-04", "product_id": 3, "customer_id": 12, "order_status": "completed"}	\N
660	2026-12-16 12:28:41.733272+03	6	174	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 174, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "completed"}	{"order_id": 174, "quantity": 1, "order_date": "2026-12-05", "product_id": 7, "customer_id": 19, "order_status": "completed"}	\N
661	2026-12-16 12:28:41.733321+03	6	175	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 175, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	{"order_id": 175, "quantity": 2, "order_date": "2026-12-06", "product_id": 11, "customer_id": 26, "order_status": "completed"}	\N
662	2026-12-16 12:28:41.73337+03	6	176	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 176, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	{"order_id": 176, "quantity": 3, "order_date": "2026-12-07", "product_id": 15, "customer_id": 33, "order_status": "completed"}	\N
663	2026-12-16 12:28:41.733504+03	6	177	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 177, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	{"order_id": 177, "quantity": 1, "order_date": "2026-12-08", "product_id": 4, "customer_id": 40, "order_status": "completed"}	\N
664	2026-12-16 12:28:41.73356+03	6	178	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 178, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	{"order_id": 178, "quantity": 2, "order_date": "2026-12-09", "product_id": 8, "customer_id": 47, "order_status": "completed"}	\N
665	2026-12-16 12:28:41.733612+03	6	179	\N	I	1405	postgres	pglineage-app	3	\N	{"order_id": 179, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	{"order_id": 179, "quantity": 3, "order_date": "2026-12-10", "product_id": 12, "customer_id": 54, "order_status": "completed"}	\N
666	2026-12-16 12:28:41.743474+03	7	1	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T11:01:00+03:00", "order_id": 1, "amount_rub": 23800.00, "payment_id": 1, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T11:01:00+03:00", "order_id": 1, "amount_rub": 23800.00, "payment_id": 1, "payment_method": "sbp", "payment_status": "captured"}	\N
667	2026-12-16 12:28:41.744395+03	7	2	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T11:02:00+03:00", "order_id": 2, "amount_rub": 20400.00, "payment_id": 2, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-03T11:02:00+03:00", "order_id": 2, "amount_rub": 20400.00, "payment_id": 2, "payment_method": "apple_pay", "payment_status": "captured"}	\N
668	2026-12-16 12:28:41.744749+03	7	3	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T11:03:00+03:00", "order_id": 3, "amount_rub": 2100.00, "payment_id": 3, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T11:03:00+03:00", "order_id": 3, "amount_rub": 2100.00, "payment_id": 3, "payment_method": "mir_pay", "payment_status": "captured"}	\N
669	2026-12-16 12:28:41.745045+03	7	4	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T11:04:00+03:00", "order_id": 4, "amount_rub": 8580.00, "payment_id": 4, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-05T11:04:00+03:00", "order_id": 4, "amount_rub": 8580.00, "payment_id": 4, "payment_method": "card", "payment_status": "captured"}	\N
670	2026-12-16 12:28:41.745245+03	7	5	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T11:05:00+03:00", "order_id": 5, "amount_rub": 26250.00, "payment_id": 5, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T11:05:00+03:00", "order_id": 5, "amount_rub": 26250.00, "payment_id": 5, "payment_method": "sbp", "payment_status": "captured"}	\N
671	2026-12-16 12:28:41.746778+03	7	6	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T11:06:00+03:00", "order_id": 6, "amount_rub": 18500.00, "payment_id": 6, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-07T11:06:00+03:00", "order_id": 6, "amount_rub": 18500.00, "payment_id": 6, "payment_method": "apple_pay", "payment_status": "captured"}	\N
672	2026-12-16 12:28:41.746993+03	7	7	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T11:07:00+03:00", "order_id": 7, "amount_rub": 9800.00, "payment_id": 7, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T11:07:00+03:00", "order_id": 7, "amount_rub": 9800.00, "payment_id": 7, "payment_method": "mir_pay", "payment_status": "captured"}	\N
673	2026-12-16 12:28:41.747068+03	7	8	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T11:08:00+03:00", "order_id": 8, "amount_rub": 74970.00, "payment_id": 8, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-09T11:08:00+03:00", "order_id": 8, "amount_rub": 74970.00, "payment_id": 8, "payment_method": "card", "payment_status": "captured"}	\N
674	2026-12-16 12:28:41.747124+03	7	9	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T11:09:00+03:00", "order_id": 9, "amount_rub": 5300.00, "payment_id": 9, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T11:09:00+03:00", "order_id": 9, "amount_rub": 5300.00, "payment_id": 9, "payment_method": "sbp", "payment_status": "captured"}	\N
675	2026-12-16 12:28:41.74719+03	7	10	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T11:10:00+03:00", "order_id": 10, "amount_rub": 4900.00, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T11:10:00+03:00", "order_id": 10, "amount_rub": 4900.00, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	\N
676	2026-12-16 12:28:41.747246+03	7	11	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T11:11:00+03:00", "order_id": 11, "amount_rub": 4949.68, "payment_id": 11, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T11:11:00+03:00", "order_id": 11, "amount_rub": 4949.68, "payment_id": 11, "payment_method": "mir_pay", "payment_status": "captured"}	\N
677	2026-12-16 12:28:41.747297+03	7	12	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T11:12:00+03:00", "order_id": 12, "amount_rub": 3850.00, "payment_id": 12, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-03T11:12:00+03:00", "order_id": 12, "amount_rub": 3850.00, "payment_id": 12, "payment_method": "card", "payment_status": "captured"}	\N
678	2026-12-16 12:28:41.747354+03	7	13	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T11:13:00+03:00", "order_id": 13, "amount_rub": 6400.00, "payment_id": 13, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T11:13:00+03:00", "order_id": 13, "amount_rub": 6400.00, "payment_id": 13, "payment_method": "sbp", "payment_status": "captured"}	\N
679	2026-12-16 12:28:41.747407+03	7	14	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T11:14:00+03:00", "order_id": 14, "amount_rub": 8850.00, "payment_id": 14, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-05T11:14:00+03:00", "order_id": 14, "amount_rub": 8850.00, "payment_id": 14, "payment_method": "apple_pay", "payment_status": "captured"}	\N
680	2026-12-16 12:28:41.747459+03	7	15	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T11:15:00+03:00", "order_id": 15, "amount_rub": 6490.00, "payment_id": 15, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T11:15:00+03:00", "order_id": 15, "amount_rub": 6490.00, "payment_id": 15, "payment_method": "mir_pay", "payment_status": "captured"}	\N
681	2026-12-16 12:28:41.747513+03	7	16	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T11:16:00+03:00", "order_id": 16, "amount_rub": 23800.00, "payment_id": 16, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-07T11:16:00+03:00", "order_id": 16, "amount_rub": 23800.00, "payment_id": 16, "payment_method": "card", "payment_status": "captured"}	\N
682	2026-12-16 12:28:41.747564+03	7	17	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T11:17:00+03:00", "order_id": 17, "amount_rub": 20400.00, "payment_id": 17, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T11:17:00+03:00", "order_id": 17, "amount_rub": 20400.00, "payment_id": 17, "payment_method": "sbp", "payment_status": "captured"}	\N
683	2026-12-16 12:28:41.747725+03	7	19	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T11:19:00+03:00", "order_id": 19, "amount_rub": 8580.00, "payment_id": 19, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T11:19:00+03:00", "order_id": 19, "amount_rub": 8580.00, "payment_id": 19, "payment_method": "mir_pay", "payment_status": "captured"}	\N
684	2026-12-16 12:28:41.747794+03	7	20	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T11:20:00+03:00", "order_id": 20, "amount_rub": 26250.00, "payment_id": 20, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-01T11:20:00+03:00", "order_id": 20, "amount_rub": 26250.00, "payment_id": 20, "payment_method": "card", "payment_status": "captured"}	\N
685	2026-12-16 12:28:41.747846+03	7	21	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T11:21:00+03:00", "order_id": 21, "amount_rub": 18500.00, "payment_id": 21, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T11:21:00+03:00", "order_id": 21, "amount_rub": 18500.00, "payment_id": 21, "payment_method": "sbp", "payment_status": "captured"}	\N
686	2026-12-16 12:28:41.747897+03	7	22	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T11:22:00+03:00", "order_id": 22, "amount_rub": 9800.38, "payment_id": 22, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-03T11:22:00+03:00", "order_id": 22, "amount_rub": 9800.38, "payment_id": 22, "payment_method": "apple_pay", "payment_status": "captured"}	\N
687	2026-12-16 12:28:41.747956+03	7	23	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T11:23:00+03:00", "order_id": 23, "amount_rub": 74970.00, "payment_id": 23, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T11:23:00+03:00", "order_id": 23, "amount_rub": 74970.00, "payment_id": 23, "payment_method": "mir_pay", "payment_status": "captured"}	\N
688	2026-12-16 12:28:41.748006+03	7	24	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T11:24:00+03:00", "order_id": 24, "amount_rub": 5300.00, "payment_id": 24, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-05T11:24:00+03:00", "order_id": 24, "amount_rub": 5300.00, "payment_id": 24, "payment_method": "card", "payment_status": "captured"}	\N
689	2026-12-16 12:28:41.748055+03	7	25	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T11:25:00+03:00", "order_id": 25, "amount_rub": 4900.00, "payment_id": 25, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T11:25:00+03:00", "order_id": 25, "amount_rub": 4900.00, "payment_id": 25, "payment_method": "sbp", "payment_status": "captured"}	\N
690	2026-12-16 12:28:41.74811+03	7	26	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T11:26:00+03:00", "order_id": 26, "amount_rub": 4950.00, "payment_id": 26, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-07T11:26:00+03:00", "order_id": 26, "amount_rub": 4950.00, "payment_id": 26, "payment_method": "apple_pay", "payment_status": "captured"}	\N
691	2026-12-16 12:28:41.74816+03	7	27	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T11:27:00+03:00", "order_id": 27, "amount_rub": 3850.00, "payment_id": 27, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T11:27:00+03:00", "order_id": 27, "amount_rub": 3850.00, "payment_id": 27, "payment_method": "mir_pay", "payment_status": "captured"}	\N
692	2026-12-16 12:28:41.748225+03	7	28	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T11:28:00+03:00", "order_id": 28, "amount_rub": 6400.00, "payment_id": 28, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-09T11:28:00+03:00", "order_id": 28, "amount_rub": 6400.00, "payment_id": 28, "payment_method": "card", "payment_status": "captured"}	\N
693	2026-12-16 12:28:41.748277+03	7	29	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T11:29:00+03:00", "order_id": 29, "amount_rub": 8850.00, "payment_id": 29, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T11:29:00+03:00", "order_id": 29, "amount_rub": 8850.00, "payment_id": 29, "payment_method": "sbp", "payment_status": "captured"}	\N
694	2026-12-16 12:28:41.74833+03	7	30	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T11:30:00+03:00", "order_id": 30, "amount_rub": 6490.00, "payment_id": 30, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T11:30:00+03:00", "order_id": 30, "amount_rub": 6490.00, "payment_id": 30, "payment_method": "apple_pay", "payment_status": "captured"}	\N
695	2026-12-16 12:28:41.748381+03	7	31	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T11:31:00+03:00", "order_id": 31, "amount_rub": 23800.00, "payment_id": 31, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T11:31:00+03:00", "order_id": 31, "amount_rub": 23800.00, "payment_id": 31, "payment_method": "mir_pay", "payment_status": "captured"}	\N
696	2026-12-16 12:28:41.748435+03	7	32	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T11:32:00+03:00", "order_id": 32, "amount_rub": 20400.00, "payment_id": 32, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-03T11:32:00+03:00", "order_id": 32, "amount_rub": 20400.00, "payment_id": 32, "payment_method": "card", "payment_status": "captured"}	\N
697	2026-12-16 12:28:41.748642+03	7	33	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T11:33:00+03:00", "order_id": 33, "amount_rub": 2099.75, "payment_id": 33, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T11:33:00+03:00", "order_id": 33, "amount_rub": 2099.75, "payment_id": 33, "payment_method": "sbp", "payment_status": "captured"}	\N
698	2026-12-16 12:28:41.748727+03	7	34	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T11:34:00+03:00", "order_id": 34, "amount_rub": 8580.00, "payment_id": 34, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-05T11:34:00+03:00", "order_id": 34, "amount_rub": 8580.00, "payment_id": 34, "payment_method": "apple_pay", "payment_status": "captured"}	\N
699	2026-12-16 12:28:41.748786+03	7	35	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T11:35:00+03:00", "order_id": 35, "amount_rub": 26250.00, "payment_id": 35, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T11:35:00+03:00", "order_id": 35, "amount_rub": 26250.00, "payment_id": 35, "payment_method": "mir_pay", "payment_status": "captured"}	\N
700	2026-12-16 12:28:41.748842+03	7	37	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T11:37:00+03:00", "order_id": 37, "amount_rub": 9800.00, "payment_id": 37, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T11:37:00+03:00", "order_id": 37, "amount_rub": 9800.00, "payment_id": 37, "payment_method": "sbp", "payment_status": "captured"}	\N
701	2026-12-16 12:28:41.748925+03	7	38	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T11:38:00+03:00", "order_id": 38, "amount_rub": 74970.00, "payment_id": 38, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-09T11:38:00+03:00", "order_id": 38, "amount_rub": 74970.00, "payment_id": 38, "payment_method": "apple_pay", "payment_status": "captured"}	\N
702	2026-12-16 12:28:41.748983+03	7	39	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T11:39:00+03:00", "order_id": 39, "amount_rub": 5300.00, "payment_id": 39, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T11:39:00+03:00", "order_id": 39, "amount_rub": 5300.00, "payment_id": 39, "payment_method": "mir_pay", "payment_status": "captured"}	\N
703	2026-12-16 12:28:41.749034+03	7	40	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T11:40:00+03:00", "order_id": 40, "amount_rub": 4900.00, "payment_id": 40, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-01T11:40:00+03:00", "order_id": 40, "amount_rub": 4900.00, "payment_id": 40, "payment_method": "card", "payment_status": "captured"}	\N
704	2026-12-16 12:28:41.749088+03	7	41	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T11:41:00+03:00", "order_id": 41, "amount_rub": 4950.00, "payment_id": 41, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T11:41:00+03:00", "order_id": 41, "amount_rub": 4950.00, "payment_id": 41, "payment_method": "sbp", "payment_status": "captured"}	\N
705	2026-12-16 12:28:41.749144+03	7	42	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T11:42:00+03:00", "order_id": 42, "amount_rub": 3850.00, "payment_id": 42, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-03T11:42:00+03:00", "order_id": 42, "amount_rub": 3850.00, "payment_id": 42, "payment_method": "apple_pay", "payment_status": "captured"}	\N
706	2026-12-16 12:28:41.749197+03	7	43	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T11:43:00+03:00", "order_id": 43, "amount_rub": 6400.00, "payment_id": 43, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T11:43:00+03:00", "order_id": 43, "amount_rub": 6400.00, "payment_id": 43, "payment_method": "mir_pay", "payment_status": "captured"}	\N
707	2026-12-16 12:28:41.749256+03	7	44	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T11:44:00+03:00", "order_id": 44, "amount_rub": 8850.40, "payment_id": 44, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-05T11:44:00+03:00", "order_id": 44, "amount_rub": 8850.40, "payment_id": 44, "payment_method": "card", "payment_status": "captured"}	\N
708	2026-12-16 12:28:41.749321+03	7	45	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T11:45:00+03:00", "order_id": 45, "amount_rub": 6490.00, "payment_id": 45, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T11:45:00+03:00", "order_id": 45, "amount_rub": 6490.00, "payment_id": 45, "payment_method": "sbp", "payment_status": "captured"}	\N
709	2026-12-16 12:28:41.749372+03	7	46	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T11:46:00+03:00", "order_id": 46, "amount_rub": 23800.00, "payment_id": 46, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-07T11:46:00+03:00", "order_id": 46, "amount_rub": 23800.00, "payment_id": 46, "payment_method": "apple_pay", "payment_status": "captured"}	\N
710	2026-12-16 12:28:41.749433+03	7	47	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T11:47:00+03:00", "order_id": 47, "amount_rub": 20400.00, "payment_id": 47, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T11:47:00+03:00", "order_id": 47, "amount_rub": 20400.00, "payment_id": 47, "payment_method": "mir_pay", "payment_status": "captured"}	\N
711	2026-12-16 12:28:41.749483+03	7	48	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T11:48:00+03:00", "order_id": 48, "amount_rub": 2100.00, "payment_id": 48, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-09T11:48:00+03:00", "order_id": 48, "amount_rub": 2100.00, "payment_id": 48, "payment_method": "card", "payment_status": "captured"}	\N
712	2026-12-16 12:28:41.749532+03	7	49	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T11:49:00+03:00", "order_id": 49, "amount_rub": 8580.00, "payment_id": 49, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T11:49:00+03:00", "order_id": 49, "amount_rub": 8580.00, "payment_id": 49, "payment_method": "sbp", "payment_status": "captured"}	\N
713	2026-12-16 12:28:41.74964+03	7	50	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T11:50:00+03:00", "order_id": 50, "amount_rub": 26250.00, "payment_id": 50, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T11:50:00+03:00", "order_id": 50, "amount_rub": 26250.00, "payment_id": 50, "payment_method": "apple_pay", "payment_status": "captured"}	\N
714	2026-12-16 12:28:41.749719+03	7	51	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T11:51:00+03:00", "order_id": 51, "amount_rub": 18500.00, "payment_id": 51, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T11:51:00+03:00", "order_id": 51, "amount_rub": 18500.00, "payment_id": 51, "payment_method": "mir_pay", "payment_status": "captured"}	\N
715	2026-12-16 12:28:41.749766+03	7	52	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T11:52:00+03:00", "order_id": 52, "amount_rub": 9800.00, "payment_id": 52, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-03T11:52:00+03:00", "order_id": 52, "amount_rub": 9800.00, "payment_id": 52, "payment_method": "card", "payment_status": "captured"}	\N
716	2026-12-16 12:28:41.749818+03	7	53	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T11:53:00+03:00", "order_id": 53, "amount_rub": 74970.00, "payment_id": 53, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T11:53:00+03:00", "order_id": 53, "amount_rub": 74970.00, "payment_id": 53, "payment_method": "sbp", "payment_status": "captured"}	\N
717	2026-12-16 12:28:41.749869+03	7	55	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T11:55:00+03:00", "order_id": 55, "amount_rub": 4899.73, "payment_id": 55, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T11:55:00+03:00", "order_id": 55, "amount_rub": 4899.73, "payment_id": 55, "payment_method": "mir_pay", "payment_status": "captured"}	\N
718	2026-12-16 12:28:41.749919+03	7	56	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T11:56:00+03:00", "order_id": 56, "amount_rub": 4950.00, "payment_id": 56, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-07T11:56:00+03:00", "order_id": 56, "amount_rub": 4950.00, "payment_id": 56, "payment_method": "card", "payment_status": "captured"}	\N
719	2026-12-16 12:28:41.749971+03	7	57	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T11:57:00+03:00", "order_id": 57, "amount_rub": 3850.00, "payment_id": 57, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T11:57:00+03:00", "order_id": 57, "amount_rub": 3850.00, "payment_id": 57, "payment_method": "sbp", "payment_status": "captured"}	\N
720	2026-12-16 12:28:41.750021+03	7	58	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T11:58:00+03:00", "order_id": 58, "amount_rub": 6400.00, "payment_id": 58, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-09T11:58:00+03:00", "order_id": 58, "amount_rub": 6400.00, "payment_id": 58, "payment_method": "apple_pay", "payment_status": "captured"}	\N
721	2026-12-16 12:28:41.750074+03	7	59	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T11:59:00+03:00", "order_id": 59, "amount_rub": 8850.00, "payment_id": 59, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T11:59:00+03:00", "order_id": 59, "amount_rub": 8850.00, "payment_id": 59, "payment_method": "mir_pay", "payment_status": "captured"}	\N
722	2026-12-16 12:28:41.750126+03	7	60	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T12:00:00+03:00", "order_id": 60, "amount_rub": 6490.00, "payment_id": 60, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-01T12:00:00+03:00", "order_id": 60, "amount_rub": 6490.00, "payment_id": 60, "payment_method": "card", "payment_status": "captured"}	\N
723	2026-12-16 12:28:41.750281+03	7	61	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T12:01:00+03:00", "order_id": 61, "amount_rub": 23800.00, "payment_id": 61, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T12:01:00+03:00", "order_id": 61, "amount_rub": 23800.00, "payment_id": 61, "payment_method": "sbp", "payment_status": "captured"}	\N
724	2026-12-16 12:28:41.750339+03	7	62	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T12:02:00+03:00", "order_id": 62, "amount_rub": 20400.00, "payment_id": 62, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-03T12:02:00+03:00", "order_id": 62, "amount_rub": 20400.00, "payment_id": 62, "payment_method": "apple_pay", "payment_status": "captured"}	\N
725	2026-12-16 12:28:41.75039+03	7	63	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T12:03:00+03:00", "order_id": 63, "amount_rub": 2100.00, "payment_id": 63, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T12:03:00+03:00", "order_id": 63, "amount_rub": 2100.00, "payment_id": 63, "payment_method": "mir_pay", "payment_status": "captured"}	\N
726	2026-12-16 12:28:41.75044+03	7	64	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T12:04:00+03:00", "order_id": 64, "amount_rub": 8580.00, "payment_id": 64, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-05T12:04:00+03:00", "order_id": 64, "amount_rub": 8580.00, "payment_id": 64, "payment_method": "card", "payment_status": "captured"}	\N
727	2026-12-16 12:28:41.750493+03	7	65	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T12:05:00+03:00", "order_id": 65, "amount_rub": 26250.00, "payment_id": 65, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T12:05:00+03:00", "order_id": 65, "amount_rub": 26250.00, "payment_id": 65, "payment_method": "sbp", "payment_status": "captured"}	\N
728	2026-12-16 12:28:41.750568+03	7	66	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T12:06:00+03:00", "order_id": 66, "amount_rub": 18500.00, "payment_id": 66, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-07T12:06:00+03:00", "order_id": 66, "amount_rub": 18500.00, "payment_id": 66, "payment_method": "apple_pay", "payment_status": "captured"}	\N
729	2026-12-16 12:28:41.75062+03	7	67	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T12:07:00+03:00", "order_id": 67, "amount_rub": 9800.00, "payment_id": 67, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T12:07:00+03:00", "order_id": 67, "amount_rub": 9800.00, "payment_id": 67, "payment_method": "mir_pay", "payment_status": "captured"}	\N
730	2026-12-16 12:28:41.750672+03	7	68	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T12:08:00+03:00", "order_id": 68, "amount_rub": 74970.00, "payment_id": 68, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-09T12:08:00+03:00", "order_id": 68, "amount_rub": 74970.00, "payment_id": 68, "payment_method": "card", "payment_status": "captured"}	\N
731	2026-12-16 12:28:41.750723+03	7	69	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T12:09:00+03:00", "order_id": 69, "amount_rub": 5300.00, "payment_id": 69, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T12:09:00+03:00", "order_id": 69, "amount_rub": 5300.00, "payment_id": 69, "payment_method": "sbp", "payment_status": "captured"}	\N
732	2026-12-16 12:28:41.7508+03	7	70	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T12:10:00+03:00", "order_id": 70, "amount_rub": 4900.00, "payment_id": 70, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T12:10:00+03:00", "order_id": 70, "amount_rub": 4900.00, "payment_id": 70, "payment_method": "apple_pay", "payment_status": "captured"}	\N
733	2026-12-16 12:28:41.750866+03	7	71	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T12:11:00+03:00", "order_id": 71, "amount_rub": 4950.00, "payment_id": 71, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T12:11:00+03:00", "order_id": 71, "amount_rub": 4950.00, "payment_id": 71, "payment_method": "mir_pay", "payment_status": "captured"}	\N
734	2026-12-16 12:28:41.750918+03	7	73	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T12:13:00+03:00", "order_id": 73, "amount_rub": 6400.00, "payment_id": 73, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T12:13:00+03:00", "order_id": 73, "amount_rub": 6400.00, "payment_id": 73, "payment_method": "sbp", "payment_status": "captured"}	\N
735	2026-12-16 12:28:41.750969+03	7	74	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T12:14:00+03:00", "order_id": 74, "amount_rub": 8850.00, "payment_id": 74, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-05T12:14:00+03:00", "order_id": 74, "amount_rub": 8850.00, "payment_id": 74, "payment_method": "apple_pay", "payment_status": "captured"}	\N
736	2026-12-16 12:28:41.751022+03	7	75	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T12:15:00+03:00", "order_id": 75, "amount_rub": 6490.00, "payment_id": 75, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T12:15:00+03:00", "order_id": 75, "amount_rub": 6490.00, "payment_id": 75, "payment_method": "mir_pay", "payment_status": "captured"}	\N
737	2026-12-16 12:28:41.751072+03	7	76	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T12:16:00+03:00", "order_id": 76, "amount_rub": 23800.00, "payment_id": 76, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-07T12:16:00+03:00", "order_id": 76, "amount_rub": 23800.00, "payment_id": 76, "payment_method": "card", "payment_status": "captured"}	\N
738	2026-12-16 12:28:41.751122+03	7	77	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T12:17:00+03:00", "order_id": 77, "amount_rub": 20399.95, "payment_id": 77, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T12:17:00+03:00", "order_id": 77, "amount_rub": 20399.95, "payment_id": 77, "payment_method": "sbp", "payment_status": "captured"}	\N
739	2026-12-16 12:28:41.751174+03	7	78	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T12:18:00+03:00", "order_id": 78, "amount_rub": 2100.00, "payment_id": 78, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-09T12:18:00+03:00", "order_id": 78, "amount_rub": 2100.00, "payment_id": 78, "payment_method": "apple_pay", "payment_status": "captured"}	\N
740	2026-12-16 12:28:41.751225+03	7	79	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T12:19:00+03:00", "order_id": 79, "amount_rub": 8580.00, "payment_id": 79, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T12:19:00+03:00", "order_id": 79, "amount_rub": 8580.00, "payment_id": 79, "payment_method": "mir_pay", "payment_status": "captured"}	\N
741	2026-12-16 12:28:41.751275+03	7	80	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T12:20:00+03:00", "order_id": 80, "amount_rub": 26250.00, "payment_id": 80, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-01T12:20:00+03:00", "order_id": 80, "amount_rub": 26250.00, "payment_id": 80, "payment_method": "card", "payment_status": "captured"}	\N
742	2026-12-16 12:28:41.751328+03	7	81	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T12:21:00+03:00", "order_id": 81, "amount_rub": 18500.00, "payment_id": 81, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T12:21:00+03:00", "order_id": 81, "amount_rub": 18500.00, "payment_id": 81, "payment_method": "sbp", "payment_status": "captured"}	\N
743	2026-12-16 12:28:41.751405+03	7	82	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T12:22:00+03:00", "order_id": 82, "amount_rub": 9800.00, "payment_id": 82, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-03T12:22:00+03:00", "order_id": 82, "amount_rub": 9800.00, "payment_id": 82, "payment_method": "apple_pay", "payment_status": "captured"}	\N
744	2026-12-16 12:28:41.75146+03	7	83	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T12:23:00+03:00", "order_id": 83, "amount_rub": 74970.00, "payment_id": 83, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T12:23:00+03:00", "order_id": 83, "amount_rub": 74970.00, "payment_id": 83, "payment_method": "mir_pay", "payment_status": "captured"}	\N
745	2026-12-16 12:28:41.75151+03	7	84	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T12:24:00+03:00", "order_id": 84, "amount_rub": 5300.00, "payment_id": 84, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-05T12:24:00+03:00", "order_id": 84, "amount_rub": 5300.00, "payment_id": 84, "payment_method": "card", "payment_status": "captured"}	\N
746	2026-12-16 12:28:41.751559+03	7	85	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T12:25:00+03:00", "order_id": 85, "amount_rub": 4900.00, "payment_id": 85, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T12:25:00+03:00", "order_id": 85, "amount_rub": 4900.00, "payment_id": 85, "payment_method": "sbp", "payment_status": "captured"}	\N
747	2026-12-16 12:28:41.75161+03	7	86	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T12:26:00+03:00", "order_id": 86, "amount_rub": 4950.00, "payment_id": 86, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-07T12:26:00+03:00", "order_id": 86, "amount_rub": 4950.00, "payment_id": 86, "payment_method": "apple_pay", "payment_status": "captured"}	\N
748	2026-12-16 12:28:41.75166+03	7	87	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T12:27:00+03:00", "order_id": 87, "amount_rub": 3850.00, "payment_id": 87, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T12:27:00+03:00", "order_id": 87, "amount_rub": 3850.00, "payment_id": 87, "payment_method": "mir_pay", "payment_status": "captured"}	\N
749	2026-12-16 12:28:41.751861+03	7	88	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T12:28:00+03:00", "order_id": 88, "amount_rub": 6400.08, "payment_id": 88, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-09T12:28:00+03:00", "order_id": 88, "amount_rub": 6400.08, "payment_id": 88, "payment_method": "card", "payment_status": "captured"}	\N
750	2026-12-16 12:28:41.75192+03	7	89	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T12:29:00+03:00", "order_id": 89, "amount_rub": 8850.00, "payment_id": 89, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T12:29:00+03:00", "order_id": 89, "amount_rub": 8850.00, "payment_id": 89, "payment_method": "sbp", "payment_status": "captured"}	\N
751	2026-12-16 12:28:41.751972+03	7	91	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T12:31:00+03:00", "order_id": 91, "amount_rub": 23800.00, "payment_id": 91, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T12:31:00+03:00", "order_id": 91, "amount_rub": 23800.00, "payment_id": 91, "payment_method": "mir_pay", "payment_status": "captured"}	\N
752	2026-12-16 12:28:41.752023+03	7	92	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T12:32:00+03:00", "order_id": 92, "amount_rub": 20400.00, "payment_id": 92, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-03T12:32:00+03:00", "order_id": 92, "amount_rub": 20400.00, "payment_id": 92, "payment_method": "card", "payment_status": "captured"}	\N
753	2026-12-16 12:28:41.752075+03	7	93	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T12:33:00+03:00", "order_id": 93, "amount_rub": 2100.00, "payment_id": 93, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T12:33:00+03:00", "order_id": 93, "amount_rub": 2100.00, "payment_id": 93, "payment_method": "sbp", "payment_status": "captured"}	\N
754	2026-12-16 12:28:41.752126+03	7	94	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T12:34:00+03:00", "order_id": 94, "amount_rub": 8580.00, "payment_id": 94, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-05T12:34:00+03:00", "order_id": 94, "amount_rub": 8580.00, "payment_id": 94, "payment_method": "apple_pay", "payment_status": "captured"}	\N
755	2026-12-16 12:28:41.752176+03	7	95	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T12:35:00+03:00", "order_id": 95, "amount_rub": 26250.00, "payment_id": 95, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T12:35:00+03:00", "order_id": 95, "amount_rub": 26250.00, "payment_id": 95, "payment_method": "mir_pay", "payment_status": "captured"}	\N
756	2026-12-16 12:28:41.752227+03	7	96	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T12:36:00+03:00", "order_id": 96, "amount_rub": 18500.00, "payment_id": 96, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-07T12:36:00+03:00", "order_id": 96, "amount_rub": 18500.00, "payment_id": 96, "payment_method": "card", "payment_status": "captured"}	\N
757	2026-12-16 12:28:41.752277+03	7	97	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T12:37:00+03:00", "order_id": 97, "amount_rub": 9800.00, "payment_id": 97, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T12:37:00+03:00", "order_id": 97, "amount_rub": 9800.00, "payment_id": 97, "payment_method": "sbp", "payment_status": "captured"}	\N
758	2026-12-16 12:28:41.752351+03	7	98	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T12:38:00+03:00", "order_id": 98, "amount_rub": 74970.00, "payment_id": 98, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-09T12:38:00+03:00", "order_id": 98, "amount_rub": 74970.00, "payment_id": 98, "payment_method": "apple_pay", "payment_status": "captured"}	\N
759	2026-12-16 12:28:41.752404+03	7	99	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T12:39:00+03:00", "order_id": 99, "amount_rub": 5300.25, "payment_id": 99, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T12:39:00+03:00", "order_id": 99, "amount_rub": 5300.25, "payment_id": 99, "payment_method": "mir_pay", "payment_status": "captured"}	\N
760	2026-12-16 12:28:41.752456+03	7	100	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T12:40:00+03:00", "order_id": 100, "amount_rub": 4900.00, "payment_id": 100, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-01T12:40:00+03:00", "order_id": 100, "amount_rub": 4900.00, "payment_id": 100, "payment_method": "card", "payment_status": "captured"}	\N
761	2026-12-16 12:28:41.752507+03	7	101	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T12:41:00+03:00", "order_id": 101, "amount_rub": 4950.00, "payment_id": 101, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T12:41:00+03:00", "order_id": 101, "amount_rub": 4950.00, "payment_id": 101, "payment_method": "sbp", "payment_status": "captured"}	\N
762	2026-12-16 12:28:41.752559+03	7	102	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T12:42:00+03:00", "order_id": 102, "amount_rub": 3850.00, "payment_id": 102, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-03T12:42:00+03:00", "order_id": 102, "amount_rub": 3850.00, "payment_id": 102, "payment_method": "apple_pay", "payment_status": "captured"}	\N
763	2026-12-16 12:28:41.75261+03	7	103	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T12:43:00+03:00", "order_id": 103, "amount_rub": 6400.00, "payment_id": 103, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T12:43:00+03:00", "order_id": 103, "amount_rub": 6400.00, "payment_id": 103, "payment_method": "mir_pay", "payment_status": "captured"}	\N
764	2026-12-16 12:28:41.75266+03	7	104	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T12:44:00+03:00", "order_id": 104, "amount_rub": 8850.00, "payment_id": 104, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-05T12:44:00+03:00", "order_id": 104, "amount_rub": 8850.00, "payment_id": 104, "payment_method": "card", "payment_status": "captured"}	\N
765	2026-12-16 12:28:41.752712+03	7	105	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T12:45:00+03:00", "order_id": 105, "amount_rub": 6490.00, "payment_id": 105, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T12:45:00+03:00", "order_id": 105, "amount_rub": 6490.00, "payment_id": 105, "payment_method": "sbp", "payment_status": "captured"}	\N
766	2026-12-16 12:28:41.752762+03	7	106	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T12:46:00+03:00", "order_id": 106, "amount_rub": 23800.00, "payment_id": 106, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-07T12:46:00+03:00", "order_id": 106, "amount_rub": 23800.00, "payment_id": 106, "payment_method": "apple_pay", "payment_status": "captured"}	\N
767	2026-12-16 12:28:41.752811+03	7	107	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T12:47:00+03:00", "order_id": 107, "amount_rub": 20400.00, "payment_id": 107, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T12:47:00+03:00", "order_id": 107, "amount_rub": 20400.00, "payment_id": 107, "payment_method": "mir_pay", "payment_status": "captured"}	\N
768	2026-12-16 12:28:41.752863+03	7	109	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T12:49:00+03:00", "order_id": 109, "amount_rub": 8580.00, "payment_id": 109, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T12:49:00+03:00", "order_id": 109, "amount_rub": 8580.00, "payment_id": 109, "payment_method": "sbp", "payment_status": "captured"}	\N
769	2026-12-16 12:28:41.752913+03	7	110	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T12:50:00+03:00", "order_id": 110, "amount_rub": 26249.65, "payment_id": 110, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T12:50:00+03:00", "order_id": 110, "amount_rub": 26249.65, "payment_id": 110, "payment_method": "apple_pay", "payment_status": "captured"}	\N
770	2026-12-16 12:28:41.752965+03	7	111	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T12:51:00+03:00", "order_id": 111, "amount_rub": 18500.00, "payment_id": 111, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T12:51:00+03:00", "order_id": 111, "amount_rub": 18500.00, "payment_id": 111, "payment_method": "mir_pay", "payment_status": "captured"}	\N
771	2026-12-16 12:28:41.753014+03	7	112	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T12:52:00+03:00", "order_id": 112, "amount_rub": 9800.00, "payment_id": 112, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-03T12:52:00+03:00", "order_id": 112, "amount_rub": 9800.00, "payment_id": 112, "payment_method": "card", "payment_status": "captured"}	\N
772	2026-12-16 12:28:41.753064+03	7	113	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T12:53:00+03:00", "order_id": 113, "amount_rub": 74970.00, "payment_id": 113, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T12:53:00+03:00", "order_id": 113, "amount_rub": 74970.00, "payment_id": 113, "payment_method": "sbp", "payment_status": "captured"}	\N
773	2026-12-16 12:28:41.753141+03	7	114	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T12:54:00+03:00", "order_id": 114, "amount_rub": 5300.00, "payment_id": 114, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-05T12:54:00+03:00", "order_id": 114, "amount_rub": 5300.00, "payment_id": 114, "payment_method": "apple_pay", "payment_status": "captured"}	\N
774	2026-12-16 12:28:41.753192+03	7	115	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T12:55:00+03:00", "order_id": 115, "amount_rub": 4900.00, "payment_id": 115, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T12:55:00+03:00", "order_id": 115, "amount_rub": 4900.00, "payment_id": 115, "payment_method": "mir_pay", "payment_status": "captured"}	\N
775	2026-12-16 12:28:41.753332+03	7	116	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T12:56:00+03:00", "order_id": 116, "amount_rub": 4950.00, "payment_id": 116, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-07T12:56:00+03:00", "order_id": 116, "amount_rub": 4950.00, "payment_id": 116, "payment_method": "card", "payment_status": "captured"}	\N
776	2026-12-16 12:28:41.753389+03	7	117	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T12:57:00+03:00", "order_id": 117, "amount_rub": 3850.00, "payment_id": 117, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T12:57:00+03:00", "order_id": 117, "amount_rub": 3850.00, "payment_id": 117, "payment_method": "sbp", "payment_status": "captured"}	\N
777	2026-12-16 12:28:41.75344+03	7	118	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T12:58:00+03:00", "order_id": 118, "amount_rub": 6400.00, "payment_id": 118, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-09T12:58:00+03:00", "order_id": 118, "amount_rub": 6400.00, "payment_id": 118, "payment_method": "apple_pay", "payment_status": "captured"}	\N
778	2026-12-16 12:28:41.753491+03	7	119	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T12:59:00+03:00", "order_id": 119, "amount_rub": 8850.00, "payment_id": 119, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T12:59:00+03:00", "order_id": 119, "amount_rub": 8850.00, "payment_id": 119, "payment_method": "mir_pay", "payment_status": "captured"}	\N
779	2026-12-16 12:28:41.753543+03	7	120	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T13:00:00+03:00", "order_id": 120, "amount_rub": 6490.00, "payment_id": 120, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-01T13:00:00+03:00", "order_id": 120, "amount_rub": 6490.00, "payment_id": 120, "payment_method": "card", "payment_status": "captured"}	\N
780	2026-12-16 12:28:41.753593+03	7	121	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T13:01:00+03:00", "order_id": 121, "amount_rub": 23800.25, "payment_id": 121, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T13:01:00+03:00", "order_id": 121, "amount_rub": 23800.25, "payment_id": 121, "payment_method": "sbp", "payment_status": "captured"}	\N
781	2026-12-16 12:28:41.753643+03	7	122	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T13:02:00+03:00", "order_id": 122, "amount_rub": 20400.00, "payment_id": 122, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-03T13:02:00+03:00", "order_id": 122, "amount_rub": 20400.00, "payment_id": 122, "payment_method": "apple_pay", "payment_status": "captured"}	\N
782	2026-12-16 12:28:41.753704+03	7	123	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T13:03:00+03:00", "order_id": 123, "amount_rub": 2100.00, "payment_id": 123, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T13:03:00+03:00", "order_id": 123, "amount_rub": 2100.00, "payment_id": 123, "payment_method": "mir_pay", "payment_status": "captured"}	\N
783	2026-12-16 12:28:41.753755+03	7	124	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T13:04:00+03:00", "order_id": 124, "amount_rub": 8580.00, "payment_id": 124, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-05T13:04:00+03:00", "order_id": 124, "amount_rub": 8580.00, "payment_id": 124, "payment_method": "card", "payment_status": "captured"}	\N
784	2026-12-16 12:28:41.753806+03	7	125	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T13:05:00+03:00", "order_id": 125, "amount_rub": 26250.00, "payment_id": 125, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T13:05:00+03:00", "order_id": 125, "amount_rub": 26250.00, "payment_id": 125, "payment_method": "sbp", "payment_status": "captured"}	\N
785	2026-12-16 12:28:41.753858+03	7	127	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T13:07:00+03:00", "order_id": 127, "amount_rub": 9800.00, "payment_id": 127, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T13:07:00+03:00", "order_id": 127, "amount_rub": 9800.00, "payment_id": 127, "payment_method": "mir_pay", "payment_status": "captured"}	\N
786	2026-12-16 12:28:41.753908+03	7	128	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T13:08:00+03:00", "order_id": 128, "amount_rub": 74970.00, "payment_id": 128, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-09T13:08:00+03:00", "order_id": 128, "amount_rub": 74970.00, "payment_id": 128, "payment_method": "card", "payment_status": "captured"}	\N
787	2026-12-16 12:28:41.753959+03	7	129	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T13:09:00+03:00", "order_id": 129, "amount_rub": 5300.00, "payment_id": 129, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T13:09:00+03:00", "order_id": 129, "amount_rub": 5300.00, "payment_id": 129, "payment_method": "sbp", "payment_status": "captured"}	\N
788	2026-12-16 12:28:41.754036+03	7	130	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T13:10:00+03:00", "order_id": 130, "amount_rub": 4900.00, "payment_id": 130, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T13:10:00+03:00", "order_id": 130, "amount_rub": 4900.00, "payment_id": 130, "payment_method": "apple_pay", "payment_status": "captured"}	\N
789	2026-12-16 12:28:41.754088+03	7	131	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T13:11:00+03:00", "order_id": 131, "amount_rub": 4950.00, "payment_id": 131, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T13:11:00+03:00", "order_id": 131, "amount_rub": 4950.00, "payment_id": 131, "payment_method": "mir_pay", "payment_status": "captured"}	\N
790	2026-12-16 12:28:41.754138+03	7	132	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T13:12:00+03:00", "order_id": 132, "amount_rub": 3849.85, "payment_id": 132, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-03T13:12:00+03:00", "order_id": 132, "amount_rub": 3849.85, "payment_id": 132, "payment_method": "card", "payment_status": "captured"}	\N
791	2026-12-16 12:28:41.75419+03	7	133	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T13:13:00+03:00", "order_id": 133, "amount_rub": 6400.00, "payment_id": 133, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T13:13:00+03:00", "order_id": 133, "amount_rub": 6400.00, "payment_id": 133, "payment_method": "sbp", "payment_status": "captured"}	\N
792	2026-12-16 12:28:41.754241+03	7	134	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T13:14:00+03:00", "order_id": 134, "amount_rub": 8850.00, "payment_id": 134, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-05T13:14:00+03:00", "order_id": 134, "amount_rub": 8850.00, "payment_id": 134, "payment_method": "apple_pay", "payment_status": "captured"}	\N
793	2026-12-16 12:28:41.754293+03	7	135	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T13:15:00+03:00", "order_id": 135, "amount_rub": 6490.00, "payment_id": 135, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T13:15:00+03:00", "order_id": 135, "amount_rub": 6490.00, "payment_id": 135, "payment_method": "mir_pay", "payment_status": "captured"}	\N
794	2026-12-16 12:28:41.754344+03	7	136	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T13:16:00+03:00", "order_id": 136, "amount_rub": 23800.00, "payment_id": 136, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-07T13:16:00+03:00", "order_id": 136, "amount_rub": 23800.00, "payment_id": 136, "payment_method": "card", "payment_status": "captured"}	\N
795	2026-12-16 12:28:41.754394+03	7	137	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T13:17:00+03:00", "order_id": 137, "amount_rub": 20400.00, "payment_id": 137, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T13:17:00+03:00", "order_id": 137, "amount_rub": 20400.00, "payment_id": 137, "payment_method": "sbp", "payment_status": "captured"}	\N
796	2026-12-16 12:28:41.754446+03	7	138	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T13:18:00+03:00", "order_id": 138, "amount_rub": 2100.00, "payment_id": 138, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-09T13:18:00+03:00", "order_id": 138, "amount_rub": 2100.00, "payment_id": 138, "payment_method": "apple_pay", "payment_status": "captured"}	\N
797	2026-12-16 12:28:41.754496+03	7	139	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T13:19:00+03:00", "order_id": 139, "amount_rub": 8580.00, "payment_id": 139, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T13:19:00+03:00", "order_id": 139, "amount_rub": 8580.00, "payment_id": 139, "payment_method": "mir_pay", "payment_status": "captured"}	\N
798	2026-12-16 12:28:41.754546+03	7	140	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T13:20:00+03:00", "order_id": 140, "amount_rub": 26250.00, "payment_id": 140, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-01T13:20:00+03:00", "order_id": 140, "amount_rub": 26250.00, "payment_id": 140, "payment_method": "card", "payment_status": "captured"}	\N
799	2026-12-16 12:28:41.754611+03	7	141	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T13:21:00+03:00", "order_id": 141, "amount_rub": 18500.00, "payment_id": 141, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T13:21:00+03:00", "order_id": 141, "amount_rub": 18500.00, "payment_id": 141, "payment_method": "sbp", "payment_status": "captured"}	\N
800	2026-12-16 12:28:41.754688+03	7	142	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T13:22:00+03:00", "order_id": 142, "amount_rub": 9800.00, "payment_id": 142, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-03T13:22:00+03:00", "order_id": 142, "amount_rub": 9800.00, "payment_id": 142, "payment_method": "apple_pay", "payment_status": "captured"}	\N
801	2026-12-16 12:28:41.754851+03	7	143	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T13:23:00+03:00", "order_id": 143, "amount_rub": 74970.33, "payment_id": 143, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T13:23:00+03:00", "order_id": 143, "amount_rub": 74970.33, "payment_id": 143, "payment_method": "mir_pay", "payment_status": "captured"}	\N
802	2026-12-16 12:28:41.754925+03	7	145	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T13:25:00+03:00", "order_id": 145, "amount_rub": 4900.00, "payment_id": 145, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T13:25:00+03:00", "order_id": 145, "amount_rub": 4900.00, "payment_id": 145, "payment_method": "sbp", "payment_status": "captured"}	\N
803	2026-12-16 12:28:41.755015+03	7	146	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T13:26:00+03:00", "order_id": 146, "amount_rub": 4950.00, "payment_id": 146, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-07T13:26:00+03:00", "order_id": 146, "amount_rub": 4950.00, "payment_id": 146, "payment_method": "apple_pay", "payment_status": "captured"}	\N
804	2026-12-16 12:28:41.75507+03	7	147	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T13:27:00+03:00", "order_id": 147, "amount_rub": 3850.00, "payment_id": 147, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T13:27:00+03:00", "order_id": 147, "amount_rub": 3850.00, "payment_id": 147, "payment_method": "mir_pay", "payment_status": "captured"}	\N
805	2026-12-16 12:28:41.755123+03	7	148	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T13:28:00+03:00", "order_id": 148, "amount_rub": 6400.00, "payment_id": 148, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-09T13:28:00+03:00", "order_id": 148, "amount_rub": 6400.00, "payment_id": 148, "payment_method": "card", "payment_status": "captured"}	\N
806	2026-12-16 12:28:41.755174+03	7	149	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T13:29:00+03:00", "order_id": 149, "amount_rub": 8850.00, "payment_id": 149, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T13:29:00+03:00", "order_id": 149, "amount_rub": 8850.00, "payment_id": 149, "payment_method": "sbp", "payment_status": "captured"}	\N
807	2026-12-16 12:28:41.755225+03	7	150	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T13:30:00+03:00", "order_id": 150, "amount_rub": 6490.00, "payment_id": 150, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T13:30:00+03:00", "order_id": 150, "amount_rub": 6490.00, "payment_id": 150, "payment_method": "apple_pay", "payment_status": "captured"}	\N
808	2026-12-16 12:28:41.75529+03	7	151	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T13:31:00+03:00", "order_id": 151, "amount_rub": 23800.00, "payment_id": 151, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T13:31:00+03:00", "order_id": 151, "amount_rub": 23800.00, "payment_id": 151, "payment_method": "mir_pay", "payment_status": "captured"}	\N
809	2026-12-16 12:28:41.75534+03	7	152	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T13:32:00+03:00", "order_id": 152, "amount_rub": 20400.00, "payment_id": 152, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-03T13:32:00+03:00", "order_id": 152, "amount_rub": 20400.00, "payment_id": 152, "payment_method": "card", "payment_status": "captured"}	\N
810	2026-12-16 12:28:41.755391+03	7	153	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T13:33:00+03:00", "order_id": 153, "amount_rub": 2100.00, "payment_id": 153, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T13:33:00+03:00", "order_id": 153, "amount_rub": 2100.00, "payment_id": 153, "payment_method": "sbp", "payment_status": "captured"}	\N
811	2026-12-16 12:28:41.755443+03	7	154	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T13:34:00+03:00", "order_id": 154, "amount_rub": 8580.30, "payment_id": 154, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-05T13:34:00+03:00", "order_id": 154, "amount_rub": 8580.30, "payment_id": 154, "payment_method": "apple_pay", "payment_status": "captured"}	\N
812	2026-12-16 12:28:41.755493+03	7	155	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T13:35:00+03:00", "order_id": 155, "amount_rub": 26250.00, "payment_id": 155, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T13:35:00+03:00", "order_id": 155, "amount_rub": 26250.00, "payment_id": 155, "payment_method": "mir_pay", "payment_status": "captured"}	\N
813	2026-12-16 12:28:41.755554+03	7	156	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T13:36:00+03:00", "order_id": 156, "amount_rub": 18500.00, "payment_id": 156, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-07T13:36:00+03:00", "order_id": 156, "amount_rub": 18500.00, "payment_id": 156, "payment_method": "card", "payment_status": "captured"}	\N
814	2026-12-16 12:28:41.755607+03	7	157	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T13:37:00+03:00", "order_id": 157, "amount_rub": 9800.00, "payment_id": 157, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T13:37:00+03:00", "order_id": 157, "amount_rub": 9800.00, "payment_id": 157, "payment_method": "sbp", "payment_status": "captured"}	\N
815	2026-12-16 12:28:41.755793+03	7	158	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T13:38:00+03:00", "order_id": 158, "amount_rub": 74970.00, "payment_id": 158, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-09T13:38:00+03:00", "order_id": 158, "amount_rub": 74970.00, "payment_id": 158, "payment_method": "apple_pay", "payment_status": "captured"}	\N
816	2026-12-16 12:28:41.755854+03	7	159	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T13:39:00+03:00", "order_id": 159, "amount_rub": 5300.00, "payment_id": 159, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T13:39:00+03:00", "order_id": 159, "amount_rub": 5300.00, "payment_id": 159, "payment_method": "mir_pay", "payment_status": "captured"}	\N
817	2026-12-16 12:28:41.755911+03	7	160	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T13:40:00+03:00", "order_id": 160, "amount_rub": 4900.00, "payment_id": 160, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-01T13:40:00+03:00", "order_id": 160, "amount_rub": 4900.00, "payment_id": 160, "payment_method": "card", "payment_status": "captured"}	\N
818	2026-12-16 12:28:41.756006+03	7	161	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T13:41:00+03:00", "order_id": 161, "amount_rub": 4950.00, "payment_id": 161, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-02T13:41:00+03:00", "order_id": 161, "amount_rub": 4950.00, "payment_id": 161, "payment_method": "sbp", "payment_status": "captured"}	\N
819	2026-12-16 12:28:41.756087+03	7	163	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T13:43:00+03:00", "order_id": 163, "amount_rub": 6400.00, "payment_id": 163, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-04T13:43:00+03:00", "order_id": 163, "amount_rub": 6400.00, "payment_id": 163, "payment_method": "mir_pay", "payment_status": "captured"}	\N
820	2026-12-16 12:28:41.756141+03	7	164	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T13:44:00+03:00", "order_id": 164, "amount_rub": 8850.00, "payment_id": 164, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-05T13:44:00+03:00", "order_id": 164, "amount_rub": 8850.00, "payment_id": 164, "payment_method": "card", "payment_status": "captured"}	\N
821	2026-12-16 12:28:41.756192+03	7	165	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T13:45:00+03:00", "order_id": 165, "amount_rub": 6489.80, "payment_id": 165, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-06T13:45:00+03:00", "order_id": 165, "amount_rub": 6489.80, "payment_id": 165, "payment_method": "sbp", "payment_status": "captured"}	\N
822	2026-12-16 12:28:41.756244+03	7	166	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T13:46:00+03:00", "order_id": 166, "amount_rub": 23800.00, "payment_id": 166, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-07T13:46:00+03:00", "order_id": 166, "amount_rub": 23800.00, "payment_id": 166, "payment_method": "apple_pay", "payment_status": "captured"}	\N
823	2026-12-16 12:28:41.756298+03	7	167	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T13:47:00+03:00", "order_id": 167, "amount_rub": 20400.00, "payment_id": 167, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-08T13:47:00+03:00", "order_id": 167, "amount_rub": 20400.00, "payment_id": 167, "payment_method": "mir_pay", "payment_status": "captured"}	\N
824	2026-12-16 12:28:41.756348+03	7	168	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T13:48:00+03:00", "order_id": 168, "amount_rub": 2100.00, "payment_id": 168, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-09T13:48:00+03:00", "order_id": 168, "amount_rub": 2100.00, "payment_id": 168, "payment_method": "card", "payment_status": "captured"}	\N
825	2026-12-16 12:28:41.756399+03	7	169	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T13:49:00+03:00", "order_id": 169, "amount_rub": 8580.00, "payment_id": 169, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-10T13:49:00+03:00", "order_id": 169, "amount_rub": 8580.00, "payment_id": 169, "payment_method": "sbp", "payment_status": "captured"}	\N
826	2026-12-16 12:28:41.75645+03	7	170	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-01T13:50:00+03:00", "order_id": 170, "amount_rub": 26250.00, "payment_id": 170, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T13:50:00+03:00", "order_id": 170, "amount_rub": 26250.00, "payment_id": 170, "payment_method": "apple_pay", "payment_status": "captured"}	\N
827	2026-12-16 12:28:41.756599+03	7	171	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-02T13:51:00+03:00", "order_id": 171, "amount_rub": 18500.00, "payment_id": 171, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-02T13:51:00+03:00", "order_id": 171, "amount_rub": 18500.00, "payment_id": 171, "payment_method": "mir_pay", "payment_status": "captured"}	\N
828	2026-12-16 12:28:41.756654+03	7	172	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-03T13:52:00+03:00", "order_id": 172, "amount_rub": 9800.00, "payment_id": 172, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-03T13:52:00+03:00", "order_id": 172, "amount_rub": 9800.00, "payment_id": 172, "payment_method": "card", "payment_status": "captured"}	\N
829	2026-12-16 12:28:41.756706+03	7	173	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-04T13:53:00+03:00", "order_id": 173, "amount_rub": 74970.00, "payment_id": 173, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-04T13:53:00+03:00", "order_id": 173, "amount_rub": 74970.00, "payment_id": 173, "payment_method": "sbp", "payment_status": "captured"}	\N
830	2026-12-16 12:28:41.756759+03	7	174	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-05T13:54:00+03:00", "order_id": 174, "amount_rub": 5300.00, "payment_id": 174, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-05T13:54:00+03:00", "order_id": 174, "amount_rub": 5300.00, "payment_id": 174, "payment_method": "apple_pay", "payment_status": "captured"}	\N
831	2026-12-16 12:28:41.756809+03	7	175	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-06T13:55:00+03:00", "order_id": 175, "amount_rub": 4900.00, "payment_id": 175, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-06T13:55:00+03:00", "order_id": 175, "amount_rub": 4900.00, "payment_id": 175, "payment_method": "mir_pay", "payment_status": "captured"}	\N
832	2026-12-16 12:28:41.756859+03	7	176	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-07T13:56:00+03:00", "order_id": 176, "amount_rub": 4949.68, "payment_id": 176, "payment_method": "card", "payment_status": "captured"}	{"paid_at": "2026-12-07T13:56:00+03:00", "order_id": 176, "amount_rub": 4949.68, "payment_id": 176, "payment_method": "card", "payment_status": "captured"}	\N
833	2026-12-16 12:28:41.756962+03	7	177	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-08T13:57:00+03:00", "order_id": 177, "amount_rub": 3850.00, "payment_id": 177, "payment_method": "sbp", "payment_status": "captured"}	{"paid_at": "2026-12-08T13:57:00+03:00", "order_id": 177, "amount_rub": 3850.00, "payment_id": 177, "payment_method": "sbp", "payment_status": "captured"}	\N
834	2026-12-16 12:28:41.757015+03	7	178	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-09T13:58:00+03:00", "order_id": 178, "amount_rub": 6400.00, "payment_id": 178, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-09T13:58:00+03:00", "order_id": 178, "amount_rub": 6400.00, "payment_id": 178, "payment_method": "apple_pay", "payment_status": "captured"}	\N
835	2026-12-16 12:28:41.757066+03	7	179	\N	I	1405	postgres	pglineage-app	4	\N	{"paid_at": "2026-12-10T13:59:00+03:00", "order_id": 179, "amount_rub": 8850.00, "payment_id": 179, "payment_method": "mir_pay", "payment_status": "captured"}	{"paid_at": "2026-12-10T13:59:00+03:00", "order_id": 179, "amount_rub": 8850.00, "payment_id": 179, "payment_method": "mir_pay", "payment_status": "captured"}	\N
836	2026-12-16 12:28:41.768057+03	8	1	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 1, "quantity": 2, "order_date": "2026-12-02", "payment_id": 1, "product_id": 5, "customer_id": 8, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 1, "quantity": 2, "order_date": "2026-12-02", "payment_id": 1, "product_id": 5, "customer_id": 8, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	\N
837	2026-12-16 12:28:41.76831+03	8	2	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 2, "quantity": 3, "order_date": "2026-12-03", "payment_id": 2, "product_id": 9, "customer_id": 15, "customer_city": "Казань", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 2, "quantity": 3, "order_date": "2026-12-03", "payment_id": 2, "product_id": 9, "customer_id": 15, "customer_city": "Казань", "gross_amount_rub": 20400.00}	\N
838	2026-12-16 12:28:41.768447+03	8	3	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 3, "quantity": 1, "order_date": "2026-12-04", "payment_id": 3, "product_id": 13, "customer_id": 22, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 3, "quantity": 1, "order_date": "2026-12-04", "payment_id": 3, "product_id": 13, "customer_id": 22, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	\N
839	2026-12-16 12:28:41.768564+03	8	4	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 4, "quantity": 2, "order_date": "2026-12-05", "payment_id": 4, "product_id": 2, "customer_id": 29, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 4, "quantity": 2, "order_date": "2026-12-05", "payment_id": 4, "product_id": 2, "customer_id": 29, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	\N
840	2026-12-16 12:28:41.768674+03	8	5	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 5, "quantity": 3, "order_date": "2026-12-06", "payment_id": 5, "product_id": 6, "customer_id": 36, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 5, "quantity": 3, "order_date": "2026-12-06", "payment_id": 5, "product_id": 6, "customer_id": 36, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	\N
841	2026-12-16 12:28:41.768786+03	8	6	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 6, "quantity": 1, "order_date": "2026-12-07", "payment_id": 6, "product_id": 10, "customer_id": 43, "customer_city": "Москва", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 6, "quantity": 1, "order_date": "2026-12-07", "payment_id": 6, "product_id": 10, "customer_id": 43, "customer_city": "Москва", "gross_amount_rub": 18500.00}	\N
842	2026-12-16 12:28:41.768848+03	8	7	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 7, "quantity": 2, "order_date": "2026-12-08", "payment_id": 7, "product_id": 14, "customer_id": 50, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 7, "quantity": 2, "order_date": "2026-12-08", "payment_id": 7, "product_id": 14, "customer_id": 50, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	\N
843	2026-12-16 12:28:41.768906+03	8	8	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 8, "quantity": 3, "order_date": "2026-12-09", "payment_id": 8, "product_id": 3, "customer_id": 57, "customer_city": "Казань", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 8, "quantity": 3, "order_date": "2026-12-09", "payment_id": 8, "product_id": 3, "customer_id": 57, "customer_city": "Казань", "gross_amount_rub": 74970.00}	\N
844	2026-12-16 12:28:41.768963+03	8	9	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 9, "quantity": 1, "order_date": "2026-12-10", "payment_id": 9, "product_id": 7, "customer_id": 4, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 9, "quantity": 1, "order_date": "2026-12-10", "payment_id": 9, "product_id": 7, "customer_id": 4, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	\N
845	2026-12-16 12:28:41.769109+03	8	10	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 10, "quantity": 2, "order_date": "2026-12-01", "payment_id": 10, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 10, "quantity": 2, "order_date": "2026-12-01", "payment_id": 10, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	\N
846	2026-12-16 12:28:41.76917+03	8	11	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 11, "quantity": 3, "order_date": "2026-12-02", "payment_id": 11, "product_id": 15, "customer_id": 18, "customer_city": "Нижний Новгород", "gross_amount_rub": 4949.68}	{"category": "Accessories", "order_id": 11, "quantity": 3, "order_date": "2026-12-02", "payment_id": 11, "product_id": 15, "customer_id": 18, "customer_city": "Нижний Новгород", "gross_amount_rub": 4949.68}	\N
847	2026-12-16 12:28:41.769229+03	8	12	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 12, "quantity": 1, "order_date": "2026-12-03", "payment_id": 12, "product_id": 4, "customer_id": 25, "customer_city": "Москва", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 12, "quantity": 1, "order_date": "2026-12-03", "payment_id": 12, "product_id": 4, "customer_id": 25, "customer_city": "Москва", "gross_amount_rub": 3850.00}	\N
848	2026-12-16 12:28:41.769372+03	8	13	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 13, "quantity": 2, "order_date": "2026-12-04", "payment_id": 13, "product_id": 8, "customer_id": 32, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 13, "quantity": 2, "order_date": "2026-12-04", "payment_id": 13, "product_id": 8, "customer_id": 32, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	\N
849	2026-12-16 12:28:41.769445+03	8	14	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 14, "quantity": 3, "order_date": "2026-12-05", "payment_id": 14, "product_id": 12, "customer_id": 39, "customer_city": "Казань", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 14, "quantity": 3, "order_date": "2026-12-05", "payment_id": 14, "product_id": 12, "customer_id": 39, "customer_city": "Казань", "gross_amount_rub": 8850.00}	\N
850	2026-12-16 12:28:41.769501+03	8	15	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 15, "quantity": 1, "order_date": "2026-12-06", "payment_id": 15, "product_id": 1, "customer_id": 46, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 15, "quantity": 1, "order_date": "2026-12-06", "payment_id": 15, "product_id": 1, "customer_id": 46, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	\N
851	2026-12-16 12:28:41.76956+03	8	16	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 16, "quantity": 2, "order_date": "2026-12-07", "payment_id": 16, "product_id": 5, "customer_id": 53, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 16, "quantity": 2, "order_date": "2026-12-07", "payment_id": 16, "product_id": 5, "customer_id": 53, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	\N
852	2026-12-16 12:28:41.769613+03	8	17	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 17, "quantity": 3, "order_date": "2026-12-08", "payment_id": 17, "product_id": 9, "customer_id": 60, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 17, "quantity": 3, "order_date": "2026-12-08", "payment_id": 17, "product_id": 9, "customer_id": 60, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	\N
853	2026-12-16 12:28:41.769669+03	8	19	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 19, "quantity": 2, "order_date": "2026-12-10", "payment_id": 19, "product_id": 2, "customer_id": 14, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 19, "quantity": 2, "order_date": "2026-12-10", "payment_id": 19, "product_id": 2, "customer_id": 14, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	\N
854	2026-12-16 12:28:41.769725+03	8	20	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 20, "quantity": 3, "order_date": "2026-12-01", "payment_id": 20, "product_id": 6, "customer_id": 21, "customer_city": "Казань", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 20, "quantity": 3, "order_date": "2026-12-01", "payment_id": 20, "product_id": 6, "customer_id": 21, "customer_city": "Казань", "gross_amount_rub": 26250.00}	\N
855	2026-12-16 12:28:41.769871+03	8	21	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 21, "quantity": 1, "order_date": "2026-12-02", "payment_id": 21, "product_id": 10, "customer_id": 28, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 21, "quantity": 1, "order_date": "2026-12-02", "payment_id": 21, "product_id": 10, "customer_id": 28, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	\N
856	2026-12-16 12:28:41.770047+03	8	22	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 22, "quantity": 2, "order_date": "2026-12-03", "payment_id": 22, "product_id": 14, "customer_id": 35, "customer_city": "Новосибирск", "gross_amount_rub": 9800.38}	{"category": "Accessories", "order_id": 22, "quantity": 2, "order_date": "2026-12-03", "payment_id": 22, "product_id": 14, "customer_id": 35, "customer_city": "Новосибирск", "gross_amount_rub": 9800.38}	\N
857	2026-12-16 12:28:41.770112+03	8	23	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 23, "quantity": 3, "order_date": "2026-12-04", "payment_id": 23, "product_id": 3, "customer_id": 42, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 23, "quantity": 3, "order_date": "2026-12-04", "payment_id": 23, "product_id": 3, "customer_id": 42, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	\N
858	2026-12-16 12:28:41.770171+03	8	24	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 24, "quantity": 1, "order_date": "2026-12-05", "payment_id": 24, "product_id": 7, "customer_id": 49, "customer_city": "Москва", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 24, "quantity": 1, "order_date": "2026-12-05", "payment_id": 24, "product_id": 7, "customer_id": 49, "customer_city": "Москва", "gross_amount_rub": 5300.00}	\N
859	2026-12-16 12:28:41.770239+03	8	25	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 25, "quantity": 2, "order_date": "2026-12-06", "payment_id": 25, "product_id": 11, "customer_id": 56, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 25, "quantity": 2, "order_date": "2026-12-06", "payment_id": 25, "product_id": 11, "customer_id": 56, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	\N
860	2026-12-16 12:28:41.770314+03	8	26	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 26, "quantity": 3, "order_date": "2026-12-07", "payment_id": 26, "product_id": 15, "customer_id": 3, "customer_city": "Казань", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 26, "quantity": 3, "order_date": "2026-12-07", "payment_id": 26, "product_id": 15, "customer_id": 3, "customer_city": "Казань", "gross_amount_rub": 4950.00}	\N
861	2026-12-16 12:28:41.770371+03	8	27	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 27, "quantity": 1, "order_date": "2026-12-08", "payment_id": 27, "product_id": 4, "customer_id": 10, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 27, "quantity": 1, "order_date": "2026-12-08", "payment_id": 27, "product_id": 4, "customer_id": 10, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	\N
862	2026-12-16 12:28:41.770439+03	8	28	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 28, "quantity": 2, "order_date": "2026-12-09", "payment_id": 28, "product_id": 8, "customer_id": 17, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 28, "quantity": 2, "order_date": "2026-12-09", "payment_id": 28, "product_id": 8, "customer_id": 17, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	\N
863	2026-12-16 12:28:41.770494+03	8	29	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 29, "quantity": 3, "order_date": "2026-12-10", "payment_id": 29, "product_id": 12, "customer_id": 24, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 29, "quantity": 3, "order_date": "2026-12-10", "payment_id": 29, "product_id": 12, "customer_id": 24, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	\N
864	2026-12-16 12:28:41.770561+03	8	30	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 30, "quantity": 1, "order_date": "2026-12-01", "payment_id": 30, "product_id": 1, "customer_id": 31, "customer_city": "Москва", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 30, "quantity": 1, "order_date": "2026-12-01", "payment_id": 30, "product_id": 1, "customer_id": 31, "customer_city": "Москва", "gross_amount_rub": 6490.00}	\N
865	2026-12-16 12:28:41.770617+03	8	31	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 31, "quantity": 2, "order_date": "2026-12-02", "payment_id": 31, "product_id": 5, "customer_id": 38, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 31, "quantity": 2, "order_date": "2026-12-02", "payment_id": 31, "product_id": 5, "customer_id": 38, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	\N
866	2026-12-16 12:28:41.770803+03	8	32	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 32, "quantity": 3, "order_date": "2026-12-03", "payment_id": 32, "product_id": 9, "customer_id": 45, "customer_city": "Казань", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 32, "quantity": 3, "order_date": "2026-12-03", "payment_id": 32, "product_id": 9, "customer_id": 45, "customer_city": "Казань", "gross_amount_rub": 20400.00}	\N
867	2026-12-16 12:28:41.770936+03	8	33	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 33, "quantity": 1, "order_date": "2026-12-04", "payment_id": 33, "product_id": 13, "customer_id": 52, "customer_city": "Екатеринбург", "gross_amount_rub": 2099.75}	{"category": "Books", "order_id": 33, "quantity": 1, "order_date": "2026-12-04", "payment_id": 33, "product_id": 13, "customer_id": 52, "customer_city": "Екатеринбург", "gross_amount_rub": 2099.75}	\N
868	2026-12-16 12:28:41.770994+03	8	34	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 34, "quantity": 2, "order_date": "2026-12-05", "payment_id": 34, "product_id": 2, "customer_id": 59, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 34, "quantity": 2, "order_date": "2026-12-05", "payment_id": 34, "product_id": 2, "customer_id": 59, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	\N
869	2026-12-16 12:28:41.771191+03	8	35	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 35, "quantity": 3, "order_date": "2026-12-06", "payment_id": 35, "product_id": 6, "customer_id": 6, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 35, "quantity": 3, "order_date": "2026-12-06", "payment_id": 35, "product_id": 6, "customer_id": 6, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	\N
870	2026-12-16 12:28:41.771251+03	8	37	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 37, "quantity": 2, "order_date": "2026-12-08", "payment_id": 37, "product_id": 14, "customer_id": 20, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 37, "quantity": 2, "order_date": "2026-12-08", "payment_id": 37, "product_id": 14, "customer_id": 20, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	\N
871	2026-12-16 12:28:41.771306+03	8	38	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 38, "quantity": 3, "order_date": "2026-12-09", "payment_id": 38, "product_id": 3, "customer_id": 27, "customer_city": "Казань", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 38, "quantity": 3, "order_date": "2026-12-09", "payment_id": 38, "product_id": 3, "customer_id": 27, "customer_city": "Казань", "gross_amount_rub": 74970.00}	\N
872	2026-12-16 12:28:41.771361+03	8	39	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 39, "quantity": 1, "order_date": "2026-12-10", "payment_id": 39, "product_id": 7, "customer_id": 34, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 39, "quantity": 1, "order_date": "2026-12-10", "payment_id": 39, "product_id": 7, "customer_id": 34, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	\N
873	2026-12-16 12:28:41.771415+03	8	40	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 40, "quantity": 2, "order_date": "2026-12-01", "payment_id": 40, "product_id": 11, "customer_id": 41, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 40, "quantity": 2, "order_date": "2026-12-01", "payment_id": 40, "product_id": 11, "customer_id": 41, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	\N
874	2026-12-16 12:28:41.771481+03	8	41	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 41, "quantity": 3, "order_date": "2026-12-02", "payment_id": 41, "product_id": 15, "customer_id": 48, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 41, "quantity": 3, "order_date": "2026-12-02", "payment_id": 41, "product_id": 15, "customer_id": 48, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	\N
875	2026-12-16 12:28:41.771627+03	8	42	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 42, "quantity": 1, "order_date": "2026-12-03", "payment_id": 42, "product_id": 4, "customer_id": 55, "customer_city": "Москва", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 42, "quantity": 1, "order_date": "2026-12-03", "payment_id": 42, "product_id": 4, "customer_id": 55, "customer_city": "Москва", "gross_amount_rub": 3850.00}	\N
876	2026-12-16 12:28:41.771689+03	8	43	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 43, "quantity": 2, "order_date": "2026-12-04", "payment_id": 43, "product_id": 8, "customer_id": 2, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 43, "quantity": 2, "order_date": "2026-12-04", "payment_id": 43, "product_id": 8, "customer_id": 2, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	\N
877	2026-12-16 12:28:41.771743+03	8	44	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 44, "quantity": 3, "order_date": "2026-12-05", "payment_id": 44, "product_id": 12, "customer_id": 9, "customer_city": "Казань", "gross_amount_rub": 8850.40}	{"category": "Books", "order_id": 44, "quantity": 3, "order_date": "2026-12-05", "payment_id": 44, "product_id": 12, "customer_id": 9, "customer_city": "Казань", "gross_amount_rub": 8850.40}	\N
878	2026-12-16 12:28:41.771819+03	8	45	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 45, "quantity": 1, "order_date": "2026-12-06", "payment_id": 45, "product_id": 1, "customer_id": 16, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 45, "quantity": 1, "order_date": "2026-12-06", "payment_id": 45, "product_id": 1, "customer_id": 16, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	\N
879	2026-12-16 12:28:41.771876+03	8	46	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 46, "quantity": 2, "order_date": "2026-12-07", "payment_id": 46, "product_id": 5, "customer_id": 23, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 46, "quantity": 2, "order_date": "2026-12-07", "payment_id": 46, "product_id": 5, "customer_id": 23, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	\N
880	2026-12-16 12:28:41.771929+03	8	47	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 47, "quantity": 3, "order_date": "2026-12-08", "payment_id": 47, "product_id": 9, "customer_id": 30, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 47, "quantity": 3, "order_date": "2026-12-08", "payment_id": 47, "product_id": 9, "customer_id": 30, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	\N
881	2026-12-16 12:28:41.771984+03	8	48	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 48, "quantity": 1, "order_date": "2026-12-09", "payment_id": 48, "product_id": 13, "customer_id": 37, "customer_city": "Москва", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 48, "quantity": 1, "order_date": "2026-12-09", "payment_id": 48, "product_id": 13, "customer_id": 37, "customer_city": "Москва", "gross_amount_rub": 2100.00}	\N
882	2026-12-16 12:28:41.772036+03	8	49	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 49, "quantity": 2, "order_date": "2026-12-10", "payment_id": 49, "product_id": 2, "customer_id": 44, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 49, "quantity": 2, "order_date": "2026-12-10", "payment_id": 49, "product_id": 2, "customer_id": 44, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	\N
883	2026-12-16 12:28:41.772089+03	8	50	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 50, "quantity": 3, "order_date": "2026-12-01", "payment_id": 50, "product_id": 6, "customer_id": 51, "customer_city": "Казань", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 50, "quantity": 3, "order_date": "2026-12-01", "payment_id": 50, "product_id": 6, "customer_id": 51, "customer_city": "Казань", "gross_amount_rub": 26250.00}	\N
884	2026-12-16 12:28:41.772199+03	8	51	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 51, "quantity": 1, "order_date": "2026-12-02", "payment_id": 51, "product_id": 10, "customer_id": 58, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 51, "quantity": 1, "order_date": "2026-12-02", "payment_id": 51, "product_id": 10, "customer_id": 58, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	\N
885	2026-12-16 12:28:41.772256+03	8	52	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 52, "quantity": 2, "order_date": "2026-12-03", "payment_id": 52, "product_id": 14, "customer_id": 5, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 52, "quantity": 2, "order_date": "2026-12-03", "payment_id": 52, "product_id": 14, "customer_id": 5, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	\N
886	2026-12-16 12:28:41.772311+03	8	53	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 53, "quantity": 3, "order_date": "2026-12-04", "payment_id": 53, "product_id": 3, "customer_id": 12, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 53, "quantity": 3, "order_date": "2026-12-04", "payment_id": 53, "product_id": 3, "customer_id": 12, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	\N
887	2026-12-16 12:28:41.772373+03	8	55	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 55, "quantity": 2, "order_date": "2026-12-06", "payment_id": 55, "product_id": 11, "customer_id": 26, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4899.73}	{"category": "Books", "order_id": 55, "quantity": 2, "order_date": "2026-12-06", "payment_id": 55, "product_id": 11, "customer_id": 26, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4899.73}	\N
888	2026-12-16 12:28:41.772433+03	8	56	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 56, "quantity": 3, "order_date": "2026-12-07", "payment_id": 56, "product_id": 15, "customer_id": 33, "customer_city": "Казань", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 56, "quantity": 3, "order_date": "2026-12-07", "payment_id": 56, "product_id": 15, "customer_id": 33, "customer_city": "Казань", "gross_amount_rub": 4950.00}	\N
889	2026-12-16 12:28:41.772507+03	8	57	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 57, "quantity": 1, "order_date": "2026-12-08", "payment_id": 57, "product_id": 4, "customer_id": 40, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 57, "quantity": 1, "order_date": "2026-12-08", "payment_id": 57, "product_id": 4, "customer_id": 40, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	\N
890	2026-12-16 12:28:41.772561+03	8	58	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 58, "quantity": 2, "order_date": "2026-12-09", "payment_id": 58, "product_id": 8, "customer_id": 47, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 58, "quantity": 2, "order_date": "2026-12-09", "payment_id": 58, "product_id": 8, "customer_id": 47, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	\N
891	2026-12-16 12:28:41.772616+03	8	59	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 59, "quantity": 3, "order_date": "2026-12-10", "payment_id": 59, "product_id": 12, "customer_id": 54, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 59, "quantity": 3, "order_date": "2026-12-10", "payment_id": 59, "product_id": 12, "customer_id": 54, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	\N
892	2026-12-16 12:28:41.772669+03	8	60	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 60, "quantity": 1, "order_date": "2026-12-01", "payment_id": 60, "product_id": 1, "customer_id": 1, "customer_city": "Москва", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 60, "quantity": 1, "order_date": "2026-12-01", "payment_id": 60, "product_id": 1, "customer_id": 1, "customer_city": "Москва", "gross_amount_rub": 6490.00}	\N
893	2026-12-16 12:28:41.772723+03	8	61	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 61, "quantity": 2, "order_date": "2026-12-02", "payment_id": 61, "product_id": 5, "customer_id": 8, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 61, "quantity": 2, "order_date": "2026-12-02", "payment_id": 61, "product_id": 5, "customer_id": 8, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	\N
894	2026-12-16 12:28:41.772775+03	8	62	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 62, "quantity": 3, "order_date": "2026-12-03", "payment_id": 62, "product_id": 9, "customer_id": 15, "customer_city": "Казань", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 62, "quantity": 3, "order_date": "2026-12-03", "payment_id": 62, "product_id": 9, "customer_id": 15, "customer_city": "Казань", "gross_amount_rub": 20400.00}	\N
895	2026-12-16 12:28:41.77283+03	8	63	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 63, "quantity": 1, "order_date": "2026-12-04", "payment_id": 63, "product_id": 13, "customer_id": 22, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 63, "quantity": 1, "order_date": "2026-12-04", "payment_id": 63, "product_id": 13, "customer_id": 22, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	\N
896	2026-12-16 12:28:41.772883+03	8	64	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 64, "quantity": 2, "order_date": "2026-12-05", "payment_id": 64, "product_id": 2, "customer_id": 29, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 64, "quantity": 2, "order_date": "2026-12-05", "payment_id": 64, "product_id": 2, "customer_id": 29, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	\N
897	2026-12-16 12:28:41.772936+03	8	65	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 65, "quantity": 3, "order_date": "2026-12-06", "payment_id": 65, "product_id": 6, "customer_id": 36, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 65, "quantity": 3, "order_date": "2026-12-06", "payment_id": 65, "product_id": 6, "customer_id": 36, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	\N
898	2026-12-16 12:28:41.772991+03	8	66	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 66, "quantity": 1, "order_date": "2026-12-07", "payment_id": 66, "product_id": 10, "customer_id": 43, "customer_city": "Москва", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 66, "quantity": 1, "order_date": "2026-12-07", "payment_id": 66, "product_id": 10, "customer_id": 43, "customer_city": "Москва", "gross_amount_rub": 18500.00}	\N
899	2026-12-16 12:28:41.773055+03	8	67	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 67, "quantity": 2, "order_date": "2026-12-08", "payment_id": 67, "product_id": 14, "customer_id": 50, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 67, "quantity": 2, "order_date": "2026-12-08", "payment_id": 67, "product_id": 14, "customer_id": 50, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	\N
900	2026-12-16 12:28:41.773132+03	8	68	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 68, "quantity": 3, "order_date": "2026-12-09", "payment_id": 68, "product_id": 3, "customer_id": 57, "customer_city": "Казань", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 68, "quantity": 3, "order_date": "2026-12-09", "payment_id": 68, "product_id": 3, "customer_id": 57, "customer_city": "Казань", "gross_amount_rub": 74970.00}	\N
901	2026-12-16 12:28:41.773187+03	8	69	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 69, "quantity": 1, "order_date": "2026-12-10", "payment_id": 69, "product_id": 7, "customer_id": 4, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 69, "quantity": 1, "order_date": "2026-12-10", "payment_id": 69, "product_id": 7, "customer_id": 4, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	\N
902	2026-12-16 12:28:41.7733+03	8	70	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 70, "quantity": 2, "order_date": "2026-12-01", "payment_id": 70, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 70, "quantity": 2, "order_date": "2026-12-01", "payment_id": 70, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	\N
903	2026-12-16 12:28:41.773359+03	8	71	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 71, "quantity": 3, "order_date": "2026-12-02", "payment_id": 71, "product_id": 15, "customer_id": 18, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 71, "quantity": 3, "order_date": "2026-12-02", "payment_id": 71, "product_id": 15, "customer_id": 18, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	\N
904	2026-12-16 12:28:41.773414+03	8	73	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 73, "quantity": 2, "order_date": "2026-12-04", "payment_id": 73, "product_id": 8, "customer_id": 32, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 73, "quantity": 2, "order_date": "2026-12-04", "payment_id": 73, "product_id": 8, "customer_id": 32, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	\N
905	2026-12-16 12:28:41.773469+03	8	74	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 74, "quantity": 3, "order_date": "2026-12-05", "payment_id": 74, "product_id": 12, "customer_id": 39, "customer_city": "Казань", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 74, "quantity": 3, "order_date": "2026-12-05", "payment_id": 74, "product_id": 12, "customer_id": 39, "customer_city": "Казань", "gross_amount_rub": 8850.00}	\N
906	2026-12-16 12:28:41.773534+03	8	75	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 75, "quantity": 1, "order_date": "2026-12-06", "payment_id": 75, "product_id": 1, "customer_id": 46, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 75, "quantity": 1, "order_date": "2026-12-06", "payment_id": 75, "product_id": 1, "customer_id": 46, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	\N
907	2026-12-16 12:28:41.77359+03	8	76	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 76, "quantity": 2, "order_date": "2026-12-07", "payment_id": 76, "product_id": 5, "customer_id": 53, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 76, "quantity": 2, "order_date": "2026-12-07", "payment_id": 76, "product_id": 5, "customer_id": 53, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	\N
908	2026-12-16 12:28:41.773644+03	8	77	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 77, "quantity": 3, "order_date": "2026-12-08", "payment_id": 77, "product_id": 9, "customer_id": 60, "customer_city": "Нижний Новгород", "gross_amount_rub": 20399.95}	{"category": "Home", "order_id": 77, "quantity": 3, "order_date": "2026-12-08", "payment_id": 77, "product_id": 9, "customer_id": 60, "customer_city": "Нижний Новгород", "gross_amount_rub": 20399.95}	\N
909	2026-12-16 12:28:41.773698+03	8	78	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 78, "quantity": 1, "order_date": "2026-12-09", "payment_id": 78, "product_id": 13, "customer_id": 7, "customer_city": "Москва", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 78, "quantity": 1, "order_date": "2026-12-09", "payment_id": 78, "product_id": 13, "customer_id": 7, "customer_city": "Москва", "gross_amount_rub": 2100.00}	\N
910	2026-12-16 12:28:41.773754+03	8	79	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 79, "quantity": 2, "order_date": "2026-12-10", "payment_id": 79, "product_id": 2, "customer_id": 14, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 79, "quantity": 2, "order_date": "2026-12-10", "payment_id": 79, "product_id": 2, "customer_id": 14, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	\N
911	2026-12-16 12:28:41.773834+03	8	80	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 80, "quantity": 3, "order_date": "2026-12-01", "payment_id": 80, "product_id": 6, "customer_id": 21, "customer_city": "Казань", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 80, "quantity": 3, "order_date": "2026-12-01", "payment_id": 80, "product_id": 6, "customer_id": 21, "customer_city": "Казань", "gross_amount_rub": 26250.00}	\N
912	2026-12-16 12:28:41.773891+03	8	81	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 81, "quantity": 1, "order_date": "2026-12-02", "payment_id": 81, "product_id": 10, "customer_id": 28, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 81, "quantity": 1, "order_date": "2026-12-02", "payment_id": 81, "product_id": 10, "customer_id": 28, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	\N
913	2026-12-16 12:28:41.773945+03	8	82	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 82, "quantity": 2, "order_date": "2026-12-03", "payment_id": 82, "product_id": 14, "customer_id": 35, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 82, "quantity": 2, "order_date": "2026-12-03", "payment_id": 82, "product_id": 14, "customer_id": 35, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	\N
914	2026-12-16 12:28:41.773999+03	8	83	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 83, "quantity": 3, "order_date": "2026-12-04", "payment_id": 83, "product_id": 3, "customer_id": 42, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 83, "quantity": 3, "order_date": "2026-12-04", "payment_id": 83, "product_id": 3, "customer_id": 42, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	\N
915	2026-12-16 12:28:41.774054+03	8	84	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 84, "quantity": 1, "order_date": "2026-12-05", "payment_id": 84, "product_id": 7, "customer_id": 49, "customer_city": "Москва", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 84, "quantity": 1, "order_date": "2026-12-05", "payment_id": 84, "product_id": 7, "customer_id": 49, "customer_city": "Москва", "gross_amount_rub": 5300.00}	\N
916	2026-12-16 12:28:41.774109+03	8	85	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 85, "quantity": 2, "order_date": "2026-12-06", "payment_id": 85, "product_id": 11, "customer_id": 56, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 85, "quantity": 2, "order_date": "2026-12-06", "payment_id": 85, "product_id": 11, "customer_id": 56, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	\N
917	2026-12-16 12:28:41.774164+03	8	86	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 86, "quantity": 3, "order_date": "2026-12-07", "payment_id": 86, "product_id": 15, "customer_id": 3, "customer_city": "Казань", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 86, "quantity": 3, "order_date": "2026-12-07", "payment_id": 86, "product_id": 15, "customer_id": 3, "customer_city": "Казань", "gross_amount_rub": 4950.00}	\N
918	2026-12-16 12:28:41.774217+03	8	87	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 87, "quantity": 1, "order_date": "2026-12-08", "payment_id": 87, "product_id": 4, "customer_id": 10, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 87, "quantity": 1, "order_date": "2026-12-08", "payment_id": 87, "product_id": 4, "customer_id": 10, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	\N
919	2026-12-16 12:28:41.774271+03	8	88	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 88, "quantity": 2, "order_date": "2026-12-09", "payment_id": 88, "product_id": 8, "customer_id": 17, "customer_city": "Новосибирск", "gross_amount_rub": 6400.08}	{"category": "Home", "order_id": 88, "quantity": 2, "order_date": "2026-12-09", "payment_id": 88, "product_id": 8, "customer_id": 17, "customer_city": "Новосибирск", "gross_amount_rub": 6400.08}	\N
920	2026-12-16 12:28:41.774396+03	8	89	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 89, "quantity": 3, "order_date": "2026-12-10", "payment_id": 89, "product_id": 12, "customer_id": 24, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 89, "quantity": 3, "order_date": "2026-12-10", "payment_id": 89, "product_id": 12, "customer_id": 24, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	\N
921	2026-12-16 12:28:41.774455+03	8	91	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 91, "quantity": 2, "order_date": "2026-12-02", "payment_id": 91, "product_id": 5, "customer_id": 38, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 91, "quantity": 2, "order_date": "2026-12-02", "payment_id": 91, "product_id": 5, "customer_id": 38, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	\N
922	2026-12-16 12:28:41.774536+03	8	92	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 92, "quantity": 3, "order_date": "2026-12-03", "payment_id": 92, "product_id": 9, "customer_id": 45, "customer_city": "Казань", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 92, "quantity": 3, "order_date": "2026-12-03", "payment_id": 92, "product_id": 9, "customer_id": 45, "customer_city": "Казань", "gross_amount_rub": 20400.00}	\N
923	2026-12-16 12:28:41.774602+03	8	93	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 93, "quantity": 1, "order_date": "2026-12-04", "payment_id": 93, "product_id": 13, "customer_id": 52, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 93, "quantity": 1, "order_date": "2026-12-04", "payment_id": 93, "product_id": 13, "customer_id": 52, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	\N
924	2026-12-16 12:28:41.77466+03	8	94	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 94, "quantity": 2, "order_date": "2026-12-05", "payment_id": 94, "product_id": 2, "customer_id": 59, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 94, "quantity": 2, "order_date": "2026-12-05", "payment_id": 94, "product_id": 2, "customer_id": 59, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	\N
925	2026-12-16 12:28:41.774716+03	8	95	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 95, "quantity": 3, "order_date": "2026-12-06", "payment_id": 95, "product_id": 6, "customer_id": 6, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 95, "quantity": 3, "order_date": "2026-12-06", "payment_id": 95, "product_id": 6, "customer_id": 6, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	\N
926	2026-12-16 12:28:41.774771+03	8	96	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 96, "quantity": 1, "order_date": "2026-12-07", "payment_id": 96, "product_id": 10, "customer_id": 13, "customer_city": "Москва", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 96, "quantity": 1, "order_date": "2026-12-07", "payment_id": 96, "product_id": 10, "customer_id": 13, "customer_city": "Москва", "gross_amount_rub": 18500.00}	\N
927	2026-12-16 12:28:41.774828+03	8	97	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 97, "quantity": 2, "order_date": "2026-12-08", "payment_id": 97, "product_id": 14, "customer_id": 20, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 97, "quantity": 2, "order_date": "2026-12-08", "payment_id": 97, "product_id": 14, "customer_id": 20, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	\N
928	2026-12-16 12:28:41.774882+03	8	98	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 98, "quantity": 3, "order_date": "2026-12-09", "payment_id": 98, "product_id": 3, "customer_id": 27, "customer_city": "Казань", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 98, "quantity": 3, "order_date": "2026-12-09", "payment_id": 98, "product_id": 3, "customer_id": 27, "customer_city": "Казань", "gross_amount_rub": 74970.00}	\N
929	2026-12-16 12:28:41.774939+03	8	99	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 99, "quantity": 1, "order_date": "2026-12-10", "payment_id": 99, "product_id": 7, "customer_id": 34, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.25}	{"category": "Audio", "order_id": 99, "quantity": 1, "order_date": "2026-12-10", "payment_id": 99, "product_id": 7, "customer_id": 34, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.25}	\N
930	2026-12-16 12:28:41.774993+03	8	100	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 100, "quantity": 2, "order_date": "2026-12-01", "payment_id": 100, "product_id": 11, "customer_id": 41, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 100, "quantity": 2, "order_date": "2026-12-01", "payment_id": 100, "product_id": 11, "customer_id": 41, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	\N
931	2026-12-16 12:28:41.775051+03	8	101	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 101, "quantity": 3, "order_date": "2026-12-02", "payment_id": 101, "product_id": 15, "customer_id": 48, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 101, "quantity": 3, "order_date": "2026-12-02", "payment_id": 101, "product_id": 15, "customer_id": 48, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	\N
932	2026-12-16 12:28:41.775108+03	8	102	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 102, "quantity": 1, "order_date": "2026-12-03", "payment_id": 102, "product_id": 4, "customer_id": 55, "customer_city": "Москва", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 102, "quantity": 1, "order_date": "2026-12-03", "payment_id": 102, "product_id": 4, "customer_id": 55, "customer_city": "Москва", "gross_amount_rub": 3850.00}	\N
933	2026-12-16 12:28:41.775192+03	8	103	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 103, "quantity": 2, "order_date": "2026-12-04", "payment_id": 103, "product_id": 8, "customer_id": 2, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 103, "quantity": 2, "order_date": "2026-12-04", "payment_id": 103, "product_id": 8, "customer_id": 2, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	\N
934	2026-12-16 12:28:41.775252+03	8	104	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 104, "quantity": 3, "order_date": "2026-12-05", "payment_id": 104, "product_id": 12, "customer_id": 9, "customer_city": "Казань", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 104, "quantity": 3, "order_date": "2026-12-05", "payment_id": 104, "product_id": 12, "customer_id": 9, "customer_city": "Казань", "gross_amount_rub": 8850.00}	\N
935	2026-12-16 12:28:41.775307+03	8	105	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 105, "quantity": 1, "order_date": "2026-12-06", "payment_id": 105, "product_id": 1, "customer_id": 16, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 105, "quantity": 1, "order_date": "2026-12-06", "payment_id": 105, "product_id": 1, "customer_id": 16, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	\N
936	2026-12-16 12:28:41.775364+03	8	106	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 106, "quantity": 2, "order_date": "2026-12-07", "payment_id": 106, "product_id": 5, "customer_id": 23, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 106, "quantity": 2, "order_date": "2026-12-07", "payment_id": 106, "product_id": 5, "customer_id": 23, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	\N
937	2026-12-16 12:28:41.775417+03	8	107	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 107, "quantity": 3, "order_date": "2026-12-08", "payment_id": 107, "product_id": 9, "customer_id": 30, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 107, "quantity": 3, "order_date": "2026-12-08", "payment_id": 107, "product_id": 9, "customer_id": 30, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	\N
938	2026-12-16 12:28:41.77559+03	8	109	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 109, "quantity": 2, "order_date": "2026-12-10", "payment_id": 109, "product_id": 2, "customer_id": 44, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 109, "quantity": 2, "order_date": "2026-12-10", "payment_id": 109, "product_id": 2, "customer_id": 44, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	\N
939	2026-12-16 12:28:41.775655+03	8	110	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 110, "quantity": 3, "order_date": "2026-12-01", "payment_id": 110, "product_id": 6, "customer_id": 51, "customer_city": "Казань", "gross_amount_rub": 26249.65}	{"category": "Audio", "order_id": 110, "quantity": 3, "order_date": "2026-12-01", "payment_id": 110, "product_id": 6, "customer_id": 51, "customer_city": "Казань", "gross_amount_rub": 26249.65}	\N
940	2026-12-16 12:28:41.77571+03	8	111	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 111, "quantity": 1, "order_date": "2026-12-02", "payment_id": 111, "product_id": 10, "customer_id": 58, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 111, "quantity": 1, "order_date": "2026-12-02", "payment_id": 111, "product_id": 10, "customer_id": 58, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	\N
941	2026-12-16 12:28:41.775768+03	8	112	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 112, "quantity": 2, "order_date": "2026-12-03", "payment_id": 112, "product_id": 14, "customer_id": 5, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 112, "quantity": 2, "order_date": "2026-12-03", "payment_id": 112, "product_id": 14, "customer_id": 5, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	\N
942	2026-12-16 12:28:41.775822+03	8	113	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 113, "quantity": 3, "order_date": "2026-12-04", "payment_id": 113, "product_id": 3, "customer_id": 12, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 113, "quantity": 3, "order_date": "2026-12-04", "payment_id": 113, "product_id": 3, "customer_id": 12, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	\N
943	2026-12-16 12:28:41.775877+03	8	114	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 114, "quantity": 1, "order_date": "2026-12-05", "payment_id": 114, "product_id": 7, "customer_id": 19, "customer_city": "Москва", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 114, "quantity": 1, "order_date": "2026-12-05", "payment_id": 114, "product_id": 7, "customer_id": 19, "customer_city": "Москва", "gross_amount_rub": 5300.00}	\N
944	2026-12-16 12:28:41.775955+03	8	115	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 115, "quantity": 2, "order_date": "2026-12-06", "payment_id": 115, "product_id": 11, "customer_id": 26, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 115, "quantity": 2, "order_date": "2026-12-06", "payment_id": 115, "product_id": 11, "customer_id": 26, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	\N
945	2026-12-16 12:28:41.77601+03	8	116	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 116, "quantity": 3, "order_date": "2026-12-07", "payment_id": 116, "product_id": 15, "customer_id": 33, "customer_city": "Казань", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 116, "quantity": 3, "order_date": "2026-12-07", "payment_id": 116, "product_id": 15, "customer_id": 33, "customer_city": "Казань", "gross_amount_rub": 4950.00}	\N
946	2026-12-16 12:28:41.776065+03	8	117	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 117, "quantity": 1, "order_date": "2026-12-08", "payment_id": 117, "product_id": 4, "customer_id": 40, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 117, "quantity": 1, "order_date": "2026-12-08", "payment_id": 117, "product_id": 4, "customer_id": 40, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	\N
947	2026-12-16 12:28:41.776118+03	8	118	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 118, "quantity": 2, "order_date": "2026-12-09", "payment_id": 118, "product_id": 8, "customer_id": 47, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 118, "quantity": 2, "order_date": "2026-12-09", "payment_id": 118, "product_id": 8, "customer_id": 47, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	\N
948	2026-12-16 12:28:41.776173+03	8	119	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 119, "quantity": 3, "order_date": "2026-12-10", "payment_id": 119, "product_id": 12, "customer_id": 54, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 119, "quantity": 3, "order_date": "2026-12-10", "payment_id": 119, "product_id": 12, "customer_id": 54, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	\N
949	2026-12-16 12:28:41.776226+03	8	120	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 120, "quantity": 1, "order_date": "2026-12-01", "payment_id": 120, "product_id": 1, "customer_id": 1, "customer_city": "Москва", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 120, "quantity": 1, "order_date": "2026-12-01", "payment_id": 120, "product_id": 1, "customer_id": 1, "customer_city": "Москва", "gross_amount_rub": 6490.00}	\N
950	2026-12-16 12:28:41.776279+03	8	121	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 121, "quantity": 2, "order_date": "2026-12-02", "payment_id": 121, "product_id": 5, "customer_id": 8, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.25}	{"category": "Audio", "order_id": 121, "quantity": 2, "order_date": "2026-12-02", "payment_id": 121, "product_id": 5, "customer_id": 8, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.25}	\N
951	2026-12-16 12:28:41.776335+03	8	122	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 122, "quantity": 3, "order_date": "2026-12-03", "payment_id": 122, "product_id": 9, "customer_id": 15, "customer_city": "Казань", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 122, "quantity": 3, "order_date": "2026-12-03", "payment_id": 122, "product_id": 9, "customer_id": 15, "customer_city": "Казань", "gross_amount_rub": 20400.00}	\N
952	2026-12-16 12:28:41.776388+03	8	123	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 123, "quantity": 1, "order_date": "2026-12-04", "payment_id": 123, "product_id": 13, "customer_id": 22, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 123, "quantity": 1, "order_date": "2026-12-04", "payment_id": 123, "product_id": 13, "customer_id": 22, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	\N
953	2026-12-16 12:28:41.776442+03	8	124	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 124, "quantity": 2, "order_date": "2026-12-05", "payment_id": 124, "product_id": 2, "customer_id": 29, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 124, "quantity": 2, "order_date": "2026-12-05", "payment_id": 124, "product_id": 2, "customer_id": 29, "customer_city": "Новосибирск", "gross_amount_rub": 8580.00}	\N
1048	2026-12-16 12:28:42.187889+03	3	181	\N	I	1405	postgres	pglineage-app	22	\N	{"order_id": 181, "quantity": 1, "order_date": "2026-12-11", "product_id": 3, "customer_id": 5, "order_status": "completed"}	{"order_id": 181, "quantity": 1, "order_date": "2026-12-11", "product_id": 3, "customer_id": 5, "order_status": "completed"}	\N
954	2026-12-16 12:28:41.776497+03	8	125	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 125, "quantity": 3, "order_date": "2026-12-06", "payment_id": 125, "product_id": 6, "customer_id": 36, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 125, "quantity": 3, "order_date": "2026-12-06", "payment_id": 125, "product_id": 6, "customer_id": 36, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	\N
955	2026-12-16 12:28:41.776591+03	8	127	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 127, "quantity": 2, "order_date": "2026-12-08", "payment_id": 127, "product_id": 14, "customer_id": 50, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 127, "quantity": 2, "order_date": "2026-12-08", "payment_id": 127, "product_id": 14, "customer_id": 50, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	\N
956	2026-12-16 12:28:41.776968+03	8	128	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 128, "quantity": 3, "order_date": "2026-12-09", "payment_id": 128, "product_id": 3, "customer_id": 57, "customer_city": "Казань", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 128, "quantity": 3, "order_date": "2026-12-09", "payment_id": 128, "product_id": 3, "customer_id": 57, "customer_city": "Казань", "gross_amount_rub": 74970.00}	\N
957	2026-12-16 12:28:41.777056+03	8	129	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 129, "quantity": 1, "order_date": "2026-12-10", "payment_id": 129, "product_id": 7, "customer_id": 4, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 129, "quantity": 1, "order_date": "2026-12-10", "payment_id": 129, "product_id": 7, "customer_id": 4, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	\N
958	2026-12-16 12:28:41.777127+03	8	130	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 130, "quantity": 2, "order_date": "2026-12-01", "payment_id": 130, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 130, "quantity": 2, "order_date": "2026-12-01", "payment_id": 130, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	\N
959	2026-12-16 12:28:41.777185+03	8	131	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 131, "quantity": 3, "order_date": "2026-12-02", "payment_id": 131, "product_id": 15, "customer_id": 18, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 131, "quantity": 3, "order_date": "2026-12-02", "payment_id": 131, "product_id": 15, "customer_id": 18, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	\N
960	2026-12-16 12:28:41.77726+03	8	132	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 132, "quantity": 1, "order_date": "2026-12-03", "payment_id": 132, "product_id": 4, "customer_id": 25, "customer_city": "Москва", "gross_amount_rub": 3849.85}	{"category": "Electronics", "order_id": 132, "quantity": 1, "order_date": "2026-12-03", "payment_id": 132, "product_id": 4, "customer_id": 25, "customer_city": "Москва", "gross_amount_rub": 3849.85}	\N
961	2026-12-16 12:28:41.777319+03	8	133	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 133, "quantity": 2, "order_date": "2026-12-04", "payment_id": 133, "product_id": 8, "customer_id": 32, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 133, "quantity": 2, "order_date": "2026-12-04", "payment_id": 133, "product_id": 8, "customer_id": 32, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	\N
962	2026-12-16 12:28:41.777373+03	8	134	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 134, "quantity": 3, "order_date": "2026-12-05", "payment_id": 134, "product_id": 12, "customer_id": 39, "customer_city": "Казань", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 134, "quantity": 3, "order_date": "2026-12-05", "payment_id": 134, "product_id": 12, "customer_id": 39, "customer_city": "Казань", "gross_amount_rub": 8850.00}	\N
963	2026-12-16 12:28:41.777436+03	8	135	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 135, "quantity": 1, "order_date": "2026-12-06", "payment_id": 135, "product_id": 1, "customer_id": 46, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 135, "quantity": 1, "order_date": "2026-12-06", "payment_id": 135, "product_id": 1, "customer_id": 46, "customer_city": "Екатеринбург", "gross_amount_rub": 6490.00}	\N
964	2026-12-16 12:28:41.777535+03	8	136	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 136, "quantity": 2, "order_date": "2026-12-07", "payment_id": 136, "product_id": 5, "customer_id": 53, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 136, "quantity": 2, "order_date": "2026-12-07", "payment_id": 136, "product_id": 5, "customer_id": 53, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	\N
965	2026-12-16 12:28:41.777596+03	8	137	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 137, "quantity": 3, "order_date": "2026-12-08", "payment_id": 137, "product_id": 9, "customer_id": 60, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 137, "quantity": 3, "order_date": "2026-12-08", "payment_id": 137, "product_id": 9, "customer_id": 60, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	\N
966	2026-12-16 12:28:41.77778+03	8	138	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 138, "quantity": 1, "order_date": "2026-12-09", "payment_id": 138, "product_id": 13, "customer_id": 7, "customer_city": "Москва", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 138, "quantity": 1, "order_date": "2026-12-09", "payment_id": 138, "product_id": 13, "customer_id": 7, "customer_city": "Москва", "gross_amount_rub": 2100.00}	\N
967	2026-12-16 12:28:41.777846+03	8	139	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 139, "quantity": 2, "order_date": "2026-12-10", "payment_id": 139, "product_id": 2, "customer_id": 14, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 139, "quantity": 2, "order_date": "2026-12-10", "payment_id": 139, "product_id": 2, "customer_id": 14, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	\N
968	2026-12-16 12:28:41.777901+03	8	140	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 140, "quantity": 3, "order_date": "2026-12-01", "payment_id": 140, "product_id": 6, "customer_id": 21, "customer_city": "Казань", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 140, "quantity": 3, "order_date": "2026-12-01", "payment_id": 140, "product_id": 6, "customer_id": 21, "customer_city": "Казань", "gross_amount_rub": 26250.00}	\N
969	2026-12-16 12:28:41.777956+03	8	141	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 141, "quantity": 1, "order_date": "2026-12-02", "payment_id": 141, "product_id": 10, "customer_id": 28, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 141, "quantity": 1, "order_date": "2026-12-02", "payment_id": 141, "product_id": 10, "customer_id": 28, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	\N
970	2026-12-16 12:28:41.778015+03	8	142	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 142, "quantity": 2, "order_date": "2026-12-03", "payment_id": 142, "product_id": 14, "customer_id": 35, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 142, "quantity": 2, "order_date": "2026-12-03", "payment_id": 142, "product_id": 14, "customer_id": 35, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	\N
971	2026-12-16 12:28:41.778069+03	8	143	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 143, "quantity": 3, "order_date": "2026-12-04", "payment_id": 143, "product_id": 3, "customer_id": 42, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.33}	{"category": "Electronics", "order_id": 143, "quantity": 3, "order_date": "2026-12-04", "payment_id": 143, "product_id": 3, "customer_id": 42, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.33}	\N
972	2026-12-16 12:28:41.778123+03	8	145	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 145, "quantity": 2, "order_date": "2026-12-06", "payment_id": 145, "product_id": 11, "customer_id": 56, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 145, "quantity": 2, "order_date": "2026-12-06", "payment_id": 145, "product_id": 11, "customer_id": 56, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	\N
973	2026-12-16 12:28:41.778177+03	8	146	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 146, "quantity": 3, "order_date": "2026-12-07", "payment_id": 146, "product_id": 15, "customer_id": 3, "customer_city": "Казань", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 146, "quantity": 3, "order_date": "2026-12-07", "payment_id": 146, "product_id": 15, "customer_id": 3, "customer_city": "Казань", "gross_amount_rub": 4950.00}	\N
974	2026-12-16 12:28:41.778487+03	8	147	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 147, "quantity": 1, "order_date": "2026-12-08", "payment_id": 147, "product_id": 4, "customer_id": 10, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 147, "quantity": 1, "order_date": "2026-12-08", "payment_id": 147, "product_id": 4, "customer_id": 10, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	\N
975	2026-12-16 12:28:41.778555+03	8	148	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 148, "quantity": 2, "order_date": "2026-12-09", "payment_id": 148, "product_id": 8, "customer_id": 17, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 148, "quantity": 2, "order_date": "2026-12-09", "payment_id": 148, "product_id": 8, "customer_id": 17, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	\N
976	2026-12-16 12:28:41.778608+03	8	149	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 149, "quantity": 3, "order_date": "2026-12-10", "payment_id": 149, "product_id": 12, "customer_id": 24, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 149, "quantity": 3, "order_date": "2026-12-10", "payment_id": 149, "product_id": 12, "customer_id": 24, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	\N
977	2026-12-16 12:28:41.778714+03	8	150	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 150, "quantity": 1, "order_date": "2026-12-01", "payment_id": 150, "product_id": 1, "customer_id": 31, "customer_city": "Москва", "gross_amount_rub": 6490.00}	{"category": "Electronics", "order_id": 150, "quantity": 1, "order_date": "2026-12-01", "payment_id": 150, "product_id": 1, "customer_id": 31, "customer_city": "Москва", "gross_amount_rub": 6490.00}	\N
978	2026-12-16 12:28:41.77877+03	8	151	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 151, "quantity": 2, "order_date": "2026-12-02", "payment_id": 151, "product_id": 5, "customer_id": 38, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 151, "quantity": 2, "order_date": "2026-12-02", "payment_id": 151, "product_id": 5, "customer_id": 38, "customer_city": "Санкт-Петербург", "gross_amount_rub": 23800.00}	\N
979	2026-12-16 12:28:41.77883+03	8	152	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 152, "quantity": 3, "order_date": "2026-12-03", "payment_id": 152, "product_id": 9, "customer_id": 45, "customer_city": "Казань", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 152, "quantity": 3, "order_date": "2026-12-03", "payment_id": 152, "product_id": 9, "customer_id": 45, "customer_city": "Казань", "gross_amount_rub": 20400.00}	\N
980	2026-12-16 12:28:41.778885+03	8	153	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 153, "quantity": 1, "order_date": "2026-12-04", "payment_id": 153, "product_id": 13, "customer_id": 52, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 153, "quantity": 1, "order_date": "2026-12-04", "payment_id": 153, "product_id": 13, "customer_id": 52, "customer_city": "Екатеринбург", "gross_amount_rub": 2100.00}	\N
981	2026-12-16 12:28:41.778944+03	8	154	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 154, "quantity": 2, "order_date": "2026-12-05", "payment_id": 154, "product_id": 2, "customer_id": 59, "customer_city": "Новосибирск", "gross_amount_rub": 8580.30}	{"category": "Electronics", "order_id": 154, "quantity": 2, "order_date": "2026-12-05", "payment_id": 154, "product_id": 2, "customer_id": 59, "customer_city": "Новосибирск", "gross_amount_rub": 8580.30}	\N
982	2026-12-16 12:28:41.779008+03	8	155	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 155, "quantity": 3, "order_date": "2026-12-06", "payment_id": 155, "product_id": 6, "customer_id": 6, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 155, "quantity": 3, "order_date": "2026-12-06", "payment_id": 155, "product_id": 6, "customer_id": 6, "customer_city": "Нижний Новгород", "gross_amount_rub": 26250.00}	\N
983	2026-12-16 12:28:41.779063+03	8	156	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 156, "quantity": 1, "order_date": "2026-12-07", "payment_id": 156, "product_id": 10, "customer_id": 13, "customer_city": "Москва", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 156, "quantity": 1, "order_date": "2026-12-07", "payment_id": 156, "product_id": 10, "customer_id": 13, "customer_city": "Москва", "gross_amount_rub": 18500.00}	\N
984	2026-12-16 12:28:41.779122+03	8	157	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 157, "quantity": 2, "order_date": "2026-12-08", "payment_id": 157, "product_id": 14, "customer_id": 20, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 157, "quantity": 2, "order_date": "2026-12-08", "payment_id": 157, "product_id": 14, "customer_id": 20, "customer_city": "Санкт-Петербург", "gross_amount_rub": 9800.00}	\N
985	2026-12-16 12:28:41.779177+03	8	158	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 158, "quantity": 3, "order_date": "2026-12-09", "payment_id": 158, "product_id": 3, "customer_id": 27, "customer_city": "Казань", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 158, "quantity": 3, "order_date": "2026-12-09", "payment_id": 158, "product_id": 3, "customer_id": 27, "customer_city": "Казань", "gross_amount_rub": 74970.00}	\N
986	2026-12-16 12:28:41.779231+03	8	159	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 159, "quantity": 1, "order_date": "2026-12-10", "payment_id": 159, "product_id": 7, "customer_id": 34, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 159, "quantity": 1, "order_date": "2026-12-10", "payment_id": 159, "product_id": 7, "customer_id": 34, "customer_city": "Екатеринбург", "gross_amount_rub": 5300.00}	\N
987	2026-12-16 12:28:41.779286+03	8	160	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 160, "quantity": 2, "order_date": "2026-12-01", "payment_id": 160, "product_id": 11, "customer_id": 41, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 160, "quantity": 2, "order_date": "2026-12-01", "payment_id": 160, "product_id": 11, "customer_id": 41, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	\N
988	2026-12-16 12:28:41.779419+03	8	161	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 161, "quantity": 3, "order_date": "2026-12-02", "payment_id": 161, "product_id": 15, "customer_id": 48, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	{"category": "Accessories", "order_id": 161, "quantity": 3, "order_date": "2026-12-02", "payment_id": 161, "product_id": 15, "customer_id": 48, "customer_city": "Нижний Новгород", "gross_amount_rub": 4950.00}	\N
989	2026-12-16 12:28:41.77948+03	8	163	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 163, "quantity": 2, "order_date": "2026-12-04", "payment_id": 163, "product_id": 8, "customer_id": 2, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 163, "quantity": 2, "order_date": "2026-12-04", "payment_id": 163, "product_id": 8, "customer_id": 2, "customer_city": "Санкт-Петербург", "gross_amount_rub": 6400.00}	\N
990	2026-12-16 12:28:41.77957+03	8	164	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 164, "quantity": 3, "order_date": "2026-12-05", "payment_id": 164, "product_id": 12, "customer_id": 9, "customer_city": "Казань", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 164, "quantity": 3, "order_date": "2026-12-05", "payment_id": 164, "product_id": 12, "customer_id": 9, "customer_city": "Казань", "gross_amount_rub": 8850.00}	\N
991	2026-12-16 12:28:41.77963+03	8	165	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 165, "quantity": 1, "order_date": "2026-12-06", "payment_id": 165, "product_id": 1, "customer_id": 16, "customer_city": "Екатеринбург", "gross_amount_rub": 6489.80}	{"category": "Electronics", "order_id": 165, "quantity": 1, "order_date": "2026-12-06", "payment_id": 165, "product_id": 1, "customer_id": 16, "customer_city": "Екатеринбург", "gross_amount_rub": 6489.80}	\N
992	2026-12-16 12:28:41.779869+03	8	166	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 166, "quantity": 2, "order_date": "2026-12-07", "payment_id": 166, "product_id": 5, "customer_id": 23, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	{"category": "Audio", "order_id": 166, "quantity": 2, "order_date": "2026-12-07", "payment_id": 166, "product_id": 5, "customer_id": 23, "customer_city": "Новосибирск", "gross_amount_rub": 23800.00}	\N
993	2026-12-16 12:28:41.779934+03	8	167	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 167, "quantity": 3, "order_date": "2026-12-08", "payment_id": 167, "product_id": 9, "customer_id": 30, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	{"category": "Home", "order_id": 167, "quantity": 3, "order_date": "2026-12-08", "payment_id": 167, "product_id": 9, "customer_id": 30, "customer_city": "Нижний Новгород", "gross_amount_rub": 20400.00}	\N
994	2026-12-16 12:28:41.779993+03	8	168	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 168, "quantity": 1, "order_date": "2026-12-09", "payment_id": 168, "product_id": 13, "customer_id": 37, "customer_city": "Москва", "gross_amount_rub": 2100.00}	{"category": "Books", "order_id": 168, "quantity": 1, "order_date": "2026-12-09", "payment_id": 168, "product_id": 13, "customer_id": 37, "customer_city": "Москва", "gross_amount_rub": 2100.00}	\N
995	2026-12-16 12:28:41.780048+03	8	169	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 169, "quantity": 2, "order_date": "2026-12-10", "payment_id": 169, "product_id": 2, "customer_id": 44, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	{"category": "Electronics", "order_id": 169, "quantity": 2, "order_date": "2026-12-10", "payment_id": 169, "product_id": 2, "customer_id": 44, "customer_city": "Санкт-Петербург", "gross_amount_rub": 8580.00}	\N
996	2026-12-16 12:28:41.780107+03	8	170	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 170, "quantity": 3, "order_date": "2026-12-01", "payment_id": 170, "product_id": 6, "customer_id": 51, "customer_city": "Казань", "gross_amount_rub": 26250.00}	{"category": "Audio", "order_id": 170, "quantity": 3, "order_date": "2026-12-01", "payment_id": 170, "product_id": 6, "customer_id": 51, "customer_city": "Казань", "gross_amount_rub": 26250.00}	\N
997	2026-12-16 12:28:41.780163+03	8	171	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 171, "quantity": 1, "order_date": "2026-12-02", "payment_id": 171, "product_id": 10, "customer_id": 58, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	{"category": "Home", "order_id": 171, "quantity": 1, "order_date": "2026-12-02", "payment_id": 171, "product_id": 10, "customer_id": 58, "customer_city": "Екатеринбург", "gross_amount_rub": 18500.00}	\N
998	2026-12-16 12:28:41.780218+03	8	172	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 172, "quantity": 2, "order_date": "2026-12-03", "payment_id": 172, "product_id": 14, "customer_id": 5, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	{"category": "Accessories", "order_id": 172, "quantity": 2, "order_date": "2026-12-03", "payment_id": 172, "product_id": 14, "customer_id": 5, "customer_city": "Новосибирск", "gross_amount_rub": 9800.00}	\N
999	2026-12-16 12:28:41.780353+03	8	173	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 173, "quantity": 3, "order_date": "2026-12-04", "payment_id": 173, "product_id": 3, "customer_id": 12, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	{"category": "Electronics", "order_id": 173, "quantity": 3, "order_date": "2026-12-04", "payment_id": 173, "product_id": 3, "customer_id": 12, "customer_city": "Нижний Новгород", "gross_amount_rub": 74970.00}	\N
1000	2026-12-16 12:28:41.780411+03	8	174	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Audio", "order_id": 174, "quantity": 1, "order_date": "2026-12-05", "payment_id": 174, "product_id": 7, "customer_id": 19, "customer_city": "Москва", "gross_amount_rub": 5300.00}	{"category": "Audio", "order_id": 174, "quantity": 1, "order_date": "2026-12-05", "payment_id": 174, "product_id": 7, "customer_id": 19, "customer_city": "Москва", "gross_amount_rub": 5300.00}	\N
1001	2026-12-16 12:28:41.780469+03	8	175	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 175, "quantity": 2, "order_date": "2026-12-06", "payment_id": 175, "product_id": 11, "customer_id": 26, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 175, "quantity": 2, "order_date": "2026-12-06", "payment_id": 175, "product_id": 11, "customer_id": 26, "customer_city": "Санкт-Петербург", "gross_amount_rub": 4900.00}	\N
1002	2026-12-16 12:28:41.780524+03	8	176	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Accessories", "order_id": 176, "quantity": 3, "order_date": "2026-12-07", "payment_id": 176, "product_id": 15, "customer_id": 33, "customer_city": "Казань", "gross_amount_rub": 4949.68}	{"category": "Accessories", "order_id": 176, "quantity": 3, "order_date": "2026-12-07", "payment_id": 176, "product_id": 15, "customer_id": 33, "customer_city": "Казань", "gross_amount_rub": 4949.68}	\N
1003	2026-12-16 12:28:41.78058+03	8	177	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Electronics", "order_id": 177, "quantity": 1, "order_date": "2026-12-08", "payment_id": 177, "product_id": 4, "customer_id": 40, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	{"category": "Electronics", "order_id": 177, "quantity": 1, "order_date": "2026-12-08", "payment_id": 177, "product_id": 4, "customer_id": 40, "customer_city": "Екатеринбург", "gross_amount_rub": 3850.00}	\N
1004	2026-12-16 12:28:41.780633+03	8	178	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Home", "order_id": 178, "quantity": 2, "order_date": "2026-12-09", "payment_id": 178, "product_id": 8, "customer_id": 47, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	{"category": "Home", "order_id": 178, "quantity": 2, "order_date": "2026-12-09", "payment_id": 178, "product_id": 8, "customer_id": 47, "customer_city": "Новосибирск", "gross_amount_rub": 6400.00}	\N
1005	2026-12-16 12:28:41.780685+03	8	179	\N	I	1405	postgres	pglineage-app	5	\N	{"category": "Books", "order_id": 179, "quantity": 3, "order_date": "2026-12-10", "payment_id": 179, "product_id": 12, "customer_id": 54, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	{"category": "Books", "order_id": 179, "quantity": 3, "order_date": "2026-12-10", "payment_id": 179, "product_id": 12, "customer_id": 54, "customer_city": "Нижний Новгород", "gross_amount_rub": 8850.00}	\N
1006	2026-12-16 12:28:41.810974+03	9	2026-12-04:Electronics	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-04:Electronics", "category": "Electronics", "rev_date": "2026-12-04", "avg_check": 74970.06, "orders_cnt": 6, "units_sold": 18, "total_revenue": 449820.33}	{"rev_key": "2026-12-04:Electronics", "category": "Electronics", "rev_date": "2026-12-04", "avg_check": 74970.06, "orders_cnt": 6, "units_sold": 18, "total_revenue": 449820.33}	\N
1007	2026-12-16 12:28:41.81123+03	9	2026-12-05:Books	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-05:Books", "category": "Books", "rev_date": "2026-12-05", "avg_check": 8850.07, "orders_cnt": 6, "units_sold": 18, "total_revenue": 53100.40}	{"rev_key": "2026-12-05:Books", "category": "Books", "rev_date": "2026-12-05", "avg_check": 8850.07, "orders_cnt": 6, "units_sold": 18, "total_revenue": 53100.40}	\N
1008	2026-12-16 12:28:41.811361+03	9	2026-12-08:Accessories	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-08:Accessories", "category": "Accessories", "rev_date": "2026-12-08", "avg_check": 9800.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 58800.00}	{"rev_key": "2026-12-08:Accessories", "category": "Accessories", "rev_date": "2026-12-08", "avg_check": 9800.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 58800.00}	\N
1009	2026-12-16 12:28:41.811487+03	9	2026-12-09:Electronics	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-09:Electronics", "category": "Electronics", "rev_date": "2026-12-09", "avg_check": 74970.00, "orders_cnt": 6, "units_sold": 18, "total_revenue": 449820.00}	{"rev_key": "2026-12-09:Electronics", "category": "Electronics", "rev_date": "2026-12-09", "avg_check": 74970.00, "orders_cnt": 6, "units_sold": 18, "total_revenue": 449820.00}	\N
1010	2026-12-16 12:28:41.811686+03	9	2026-12-04:Home	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-04:Home", "category": "Home", "rev_date": "2026-12-04", "avg_check": 6400.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 38400.00}	{"rev_key": "2026-12-04:Home", "category": "Home", "rev_date": "2026-12-04", "avg_check": 6400.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 38400.00}	\N
1011	2026-12-16 12:28:41.811824+03	9	2026-12-05:Audio	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-05:Audio", "category": "Audio", "rev_date": "2026-12-05", "avg_check": 5300.00, "orders_cnt": 4, "units_sold": 4, "total_revenue": 21200.00}	{"rev_key": "2026-12-05:Audio", "category": "Audio", "rev_date": "2026-12-05", "avg_check": 5300.00, "orders_cnt": 4, "units_sold": 4, "total_revenue": 21200.00}	\N
1012	2026-12-16 12:28:41.811887+03	9	2026-12-09:Books	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-09:Books", "category": "Books", "rev_date": "2026-12-09", "avg_check": 2100.00, "orders_cnt": 4, "units_sold": 4, "total_revenue": 8400.00}	{"rev_key": "2026-12-09:Books", "category": "Books", "rev_date": "2026-12-09", "avg_check": 2100.00, "orders_cnt": 4, "units_sold": 4, "total_revenue": 8400.00}	\N
1013	2026-12-16 12:28:41.811947+03	9	2026-12-01:Electronics	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-01:Electronics", "category": "Electronics", "rev_date": "2026-12-01", "avg_check": 6490.00, "orders_cnt": 4, "units_sold": 4, "total_revenue": 25960.00}	{"rev_key": "2026-12-01:Electronics", "category": "Electronics", "rev_date": "2026-12-01", "avg_check": 6490.00, "orders_cnt": 4, "units_sold": 4, "total_revenue": 25960.00}	\N
1014	2026-12-16 12:28:41.812003+03	9	2026-12-09:Home	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-09:Home", "category": "Home", "rev_date": "2026-12-09", "avg_check": 6400.01, "orders_cnt": 6, "units_sold": 12, "total_revenue": 38400.08}	{"rev_key": "2026-12-09:Home", "category": "Home", "rev_date": "2026-12-09", "avg_check": 6400.01, "orders_cnt": 6, "units_sold": 12, "total_revenue": 38400.08}	\N
1015	2026-12-16 12:28:41.812073+03	9	2026-12-01:Books	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-01:Books", "category": "Books", "rev_date": "2026-12-01", "avg_check": 4900.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 29400.00}	{"rev_key": "2026-12-01:Books", "category": "Books", "rev_date": "2026-12-01", "avg_check": 4900.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 29400.00}	\N
1016	2026-12-16 12:28:41.81213+03	9	2026-12-10:Audio	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-10:Audio", "category": "Audio", "rev_date": "2026-12-10", "avg_check": 5300.04, "orders_cnt": 6, "units_sold": 6, "total_revenue": 31800.25}	{"rev_key": "2026-12-10:Audio", "category": "Audio", "rev_date": "2026-12-10", "avg_check": 5300.04, "orders_cnt": 6, "units_sold": 6, "total_revenue": 31800.25}	\N
1017	2026-12-16 12:28:41.812185+03	9	2026-12-06:Electronics	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-06:Electronics", "category": "Electronics", "rev_date": "2026-12-06", "avg_check": 6489.97, "orders_cnt": 6, "units_sold": 6, "total_revenue": 38939.80}	{"rev_key": "2026-12-06:Electronics", "category": "Electronics", "rev_date": "2026-12-06", "avg_check": 6489.97, "orders_cnt": 6, "units_sold": 6, "total_revenue": 38939.80}	\N
1018	2026-12-16 12:28:41.81225+03	9	2026-12-06:Books	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-06:Books", "category": "Books", "rev_date": "2026-12-06", "avg_check": 4899.96, "orders_cnt": 6, "units_sold": 12, "total_revenue": 29399.73}	{"rev_key": "2026-12-06:Books", "category": "Books", "rev_date": "2026-12-06", "avg_check": 4899.96, "orders_cnt": 6, "units_sold": 12, "total_revenue": 29399.73}	\N
1019	2026-12-16 12:28:41.812318+03	9	2026-12-02:Home	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-02:Home", "category": "Home", "rev_date": "2026-12-02", "avg_check": 18500.00, "orders_cnt": 6, "units_sold": 6, "total_revenue": 111000.00}	{"rev_key": "2026-12-02:Home", "category": "Home", "rev_date": "2026-12-02", "avg_check": 18500.00, "orders_cnt": 6, "units_sold": 6, "total_revenue": 111000.00}	\N
1020	2026-12-16 12:28:41.812393+03	9	2026-12-08:Electronics	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-08:Electronics", "category": "Electronics", "rev_date": "2026-12-08", "avg_check": 3850.00, "orders_cnt": 6, "units_sold": 6, "total_revenue": 23100.00}	{"rev_key": "2026-12-08:Electronics", "category": "Electronics", "rev_date": "2026-12-08", "avg_check": 3850.00, "orders_cnt": 6, "units_sold": 6, "total_revenue": 23100.00}	\N
1021	2026-12-16 12:28:41.812498+03	9	2026-12-07:Audio	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-07:Audio", "category": "Audio", "rev_date": "2026-12-07", "avg_check": 23800.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 142800.00}	{"rev_key": "2026-12-07:Audio", "category": "Audio", "rev_date": "2026-12-07", "avg_check": 23800.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 142800.00}	\N
1022	2026-12-16 12:28:41.812598+03	9	2026-12-03:Home	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-03:Home", "category": "Home", "rev_date": "2026-12-03", "avg_check": 20400.00, "orders_cnt": 6, "units_sold": 18, "total_revenue": 122400.00}	{"rev_key": "2026-12-03:Home", "category": "Home", "rev_date": "2026-12-03", "avg_check": 20400.00, "orders_cnt": 6, "units_sold": 18, "total_revenue": 122400.00}	\N
1023	2026-12-16 12:28:41.812656+03	9	2026-12-02:Accessories	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-02:Accessories", "category": "Accessories", "rev_date": "2026-12-02", "avg_check": 4949.95, "orders_cnt": 6, "units_sold": 18, "total_revenue": 29699.68}	{"rev_key": "2026-12-02:Accessories", "category": "Accessories", "rev_date": "2026-12-02", "avg_check": 4949.95, "orders_cnt": 6, "units_sold": 18, "total_revenue": 29699.68}	\N
1024	2026-12-16 12:28:41.812729+03	9	2026-12-03:Electronics	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-03:Electronics", "category": "Electronics", "rev_date": "2026-12-03", "avg_check": 3849.96, "orders_cnt": 4, "units_sold": 4, "total_revenue": 15399.85}	{"rev_key": "2026-12-03:Electronics", "category": "Electronics", "rev_date": "2026-12-03", "avg_check": 3849.96, "orders_cnt": 4, "units_sold": 4, "total_revenue": 15399.85}	\N
1025	2026-12-16 12:28:41.81285+03	9	2026-12-03:Accessories	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-03:Accessories", "category": "Accessories", "rev_date": "2026-12-03", "avg_check": 9800.06, "orders_cnt": 6, "units_sold": 12, "total_revenue": 58800.38}	{"rev_key": "2026-12-03:Accessories", "category": "Accessories", "rev_date": "2026-12-03", "avg_check": 9800.06, "orders_cnt": 6, "units_sold": 12, "total_revenue": 58800.38}	\N
1026	2026-12-16 12:28:41.812906+03	9	2026-12-08:Home	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-08:Home", "category": "Home", "rev_date": "2026-12-08", "avg_check": 20399.99, "orders_cnt": 6, "units_sold": 18, "total_revenue": 122399.95}	{"rev_key": "2026-12-08:Home", "category": "Home", "rev_date": "2026-12-08", "avg_check": 20399.99, "orders_cnt": 6, "units_sold": 18, "total_revenue": 122399.95}	\N
1027	2026-12-16 12:28:41.812975+03	9	2026-12-01:Audio	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-01:Audio", "category": "Audio", "rev_date": "2026-12-01", "avg_check": 26249.94, "orders_cnt": 6, "units_sold": 18, "total_revenue": 157499.65}	{"rev_key": "2026-12-01:Audio", "category": "Audio", "rev_date": "2026-12-01", "avg_check": 26249.94, "orders_cnt": 6, "units_sold": 18, "total_revenue": 157499.65}	\N
1028	2026-12-16 12:28:41.813033+03	9	2026-12-10:Electronics	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-10:Electronics", "category": "Electronics", "rev_date": "2026-12-10", "avg_check": 8580.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 51480.00}	{"rev_key": "2026-12-10:Electronics", "category": "Electronics", "rev_date": "2026-12-10", "avg_check": 8580.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 51480.00}	\N
1029	2026-12-16 12:28:41.813088+03	9	2026-12-04:Books	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-04:Books", "category": "Books", "rev_date": "2026-12-04", "avg_check": 2099.96, "orders_cnt": 6, "units_sold": 6, "total_revenue": 12599.75}	{"rev_key": "2026-12-04:Books", "category": "Books", "rev_date": "2026-12-04", "avg_check": 2099.96, "orders_cnt": 6, "units_sold": 6, "total_revenue": 12599.75}	\N
1030	2026-12-16 12:28:41.813142+03	9	2026-12-10:Books	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-10:Books", "category": "Books", "rev_date": "2026-12-10", "avg_check": 8850.00, "orders_cnt": 6, "units_sold": 18, "total_revenue": 53100.00}	{"rev_key": "2026-12-10:Books", "category": "Books", "rev_date": "2026-12-10", "avg_check": 8850.00, "orders_cnt": 6, "units_sold": 18, "total_revenue": 53100.00}	\N
1031	2026-12-16 12:28:41.813193+03	9	2026-12-02:Audio	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-02:Audio", "category": "Audio", "rev_date": "2026-12-02", "avg_check": 23800.04, "orders_cnt": 6, "units_sold": 12, "total_revenue": 142800.25}	{"rev_key": "2026-12-02:Audio", "category": "Audio", "rev_date": "2026-12-02", "avg_check": 23800.04, "orders_cnt": 6, "units_sold": 12, "total_revenue": 142800.25}	\N
1032	2026-12-16 12:28:41.813378+03	9	2026-12-05:Electronics	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-05:Electronics", "category": "Electronics", "rev_date": "2026-12-05", "avg_check": 8580.05, "orders_cnt": 6, "units_sold": 12, "total_revenue": 51480.30}	{"rev_key": "2026-12-05:Electronics", "category": "Electronics", "rev_date": "2026-12-05", "avg_check": 8580.05, "orders_cnt": 6, "units_sold": 12, "total_revenue": 51480.30}	\N
1033	2026-12-16 12:28:41.813448+03	9	2026-12-06:Audio	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-06:Audio", "category": "Audio", "rev_date": "2026-12-06", "avg_check": 26250.00, "orders_cnt": 6, "units_sold": 18, "total_revenue": 157500.00}	{"rev_key": "2026-12-06:Audio", "category": "Audio", "rev_date": "2026-12-06", "avg_check": 26250.00, "orders_cnt": 6, "units_sold": 18, "total_revenue": 157500.00}	\N
1034	2026-12-16 12:28:41.813509+03	9	2026-12-07:Home	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-07:Home", "category": "Home", "rev_date": "2026-12-07", "avg_check": 18500.00, "orders_cnt": 4, "units_sold": 4, "total_revenue": 74000.00}	{"rev_key": "2026-12-07:Home", "category": "Home", "rev_date": "2026-12-07", "avg_check": 18500.00, "orders_cnt": 4, "units_sold": 4, "total_revenue": 74000.00}	\N
1035	2026-12-16 12:28:41.813579+03	9	2026-12-07:Accessories	\N	I	1405	postgres	pglineage-app	6	\N	{"rev_key": "2026-12-07:Accessories", "category": "Accessories", "rev_date": "2026-12-07", "avg_check": 4949.95, "orders_cnt": 6, "units_sold": 18, "total_revenue": 29699.68}	{"rev_key": "2026-12-07:Accessories", "category": "Accessories", "rev_date": "2026-12-07", "avg_check": 4949.95, "orders_cnt": 6, "units_sold": 18, "total_revenue": 29699.68}	\N
1036	2026-12-16 12:28:41.894731+03	4	10	\N	U	1405	postgres	pglineage-app	8	{"amount": 4900.00, "paid_at": "2026-12-01T11:10:00+03:00", "currency": "RUB", "order_id": 10, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 6400.00, "paid_at": "2026-12-01T11:10:00+03:00", "currency": "RUB", "order_id": 10, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": {"new": 6400.00, "old": 4900.00}}	\N
1037	2026-12-16 12:28:41.895158+03	1	11	\N	U	1405	postgres	pglineage-app	8	{"city": "Новосибирск", "email": "user11@shopmail.ru", "phone": "+79161001507", "full_name": "Волков Сергей #11", "customer_id": 11, "registered_at": "2026-10-01T20:00:00+03:00"}	{"city": "Казань", "email": "user11@shopmail.ru", "phone": "+79161001507", "full_name": "Волков Сергей #11", "customer_id": 11, "registered_at": "2026-10-01T20:00:00+03:00"}	{"city": {"new": "Казань", "old": "Новосибирск"}}	\N
1038	2026-12-16 12:28:41.898916+03	5	11	\N	U	1405	postgres	pglineage-app	9	{"city": "Новосибирск", "full_name": "Волков Сергей #11", "customer_id": 11, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***07", "registered_at": "2026-10-01T20:00:00+03:00"}	{"city": "Казань", "full_name": "Волков Сергей #11", "customer_id": 11, "email_masked": "u***@shopmail.ru", "phone_masked": "+7916***07", "registered_at": "2026-10-01T20:00:00+03:00"}	{"city": {"new": "Казань", "old": "Новосибирск"}}	\N
1039	2026-12-16 12:28:41.918364+03	7	10	\N	U	1405	postgres	pglineage-app	11	{"paid_at": "2026-12-01T11:10:00+03:00", "order_id": 10, "amount_rub": 4900.00, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T11:10:00+03:00", "order_id": 10, "amount_rub": 6400.00, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount_rub": {"new": 6400.00, "old": 4900.00}}	\N
1040	2026-12-16 12:28:41.930676+03	8	10	\N	U	1405	postgres	pglineage-app	12	{"category": "Books", "order_id": 10, "quantity": 2, "order_date": "2026-12-01", "payment_id": 10, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 10, "quantity": 2, "order_date": "2026-12-01", "payment_id": 10, "product_id": 11, "customer_id": 11, "customer_city": "Казань", "gross_amount_rub": 6400.00}	{"customer_city": {"new": "Казань", "old": "Новосибирск"}, "gross_amount_rub": {"new": 6400.00, "old": 4900.00}}	\N
1041	2026-12-16 12:28:41.93285+03	8	70	\N	U	1405	postgres	pglineage-app	12	{"category": "Books", "order_id": 70, "quantity": 2, "order_date": "2026-12-01", "payment_id": 70, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 70, "quantity": 2, "order_date": "2026-12-01", "payment_id": 70, "product_id": 11, "customer_id": 11, "customer_city": "Казань", "gross_amount_rub": 4900.00}	{"customer_city": {"new": "Казань", "old": "Новосибирск"}}	\N
1042	2026-12-16 12:28:41.935087+03	8	130	\N	U	1405	postgres	pglineage-app	12	{"category": "Books", "order_id": 130, "quantity": 2, "order_date": "2026-12-01", "payment_id": 130, "product_id": 11, "customer_id": 11, "customer_city": "Новосибирск", "gross_amount_rub": 4900.00}	{"category": "Books", "order_id": 130, "quantity": 2, "order_date": "2026-12-01", "payment_id": 130, "product_id": 11, "customer_id": 11, "customer_city": "Казань", "gross_amount_rub": 4900.00}	{"customer_city": {"new": "Казань", "old": "Новосибирск"}}	\N
1043	2026-12-16 12:28:41.958018+03	9	2026-12-01:Books	\N	U	1405	postgres	pglineage-app	13	{"rev_key": "2026-12-01:Books", "category": "Books", "rev_date": "2026-12-01", "avg_check": 4900.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 29400.00}	{"rev_key": "2026-12-01:Books", "category": "Books", "rev_date": "2026-12-01", "avg_check": 5150.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 30900.00}	{"avg_check": {"new": 5150.00, "old": 4900.00}, "total_revenue": {"new": 30900.00, "old": 29400.00}}	\N
1044	2026-12-16 12:28:42.033139+03	4	10	\N	U	1405	postgres	pglineage-app	15	{"amount": 6400.00, "paid_at": "2026-12-01T11:10:00+03:00", "currency": "RUB", "order_id": 10, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": 6750.00, "paid_at": "2026-12-01T11:10:00+03:00", "currency": "RUB", "order_id": 10, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount": {"new": 6750.00, "old": 6400.00}}	\N
1045	2026-12-16 12:28:42.064774+03	7	10	\N	U	1405	postgres	pglineage-app	18	{"paid_at": "2026-12-01T11:10:00+03:00", "order_id": 10, "amount_rub": 6400.00, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"paid_at": "2026-12-01T11:10:00+03:00", "order_id": 10, "amount_rub": 6750.00, "payment_id": 10, "payment_method": "apple_pay", "payment_status": "captured"}	{"amount_rub": {"new": 6750.00, "old": 6400.00}}	\N
1046	2026-12-16 12:28:42.074236+03	8	10	\N	U	1405	postgres	pglineage-app	19	{"category": "Books", "order_id": 10, "quantity": 2, "order_date": "2026-12-01", "payment_id": 10, "product_id": 11, "customer_id": 11, "customer_city": "Казань", "gross_amount_rub": 6400.00}	{"category": "Books", "order_id": 10, "quantity": 2, "order_date": "2026-12-01", "payment_id": 10, "product_id": 11, "customer_id": 11, "customer_city": "Казань", "gross_amount_rub": 6750.00}	{"gross_amount_rub": {"new": 6750.00, "old": 6400.00}}	\N
1047	2026-12-16 12:28:42.110294+03	9	2026-12-01:Books	\N	U	1405	postgres	pglineage-app	20	{"rev_key": "2026-12-01:Books", "category": "Books", "rev_date": "2026-12-01", "avg_check": 5150.00, "orders_cnt": 6, "units_sold": 12, "total_revenue": 30900.00}	{"rev_key": "2026-12-01:Books", "category": "Books", "rev_date": "2026-12-01", "avg_check": 5208.33, "orders_cnt": 6, "units_sold": 12, "total_revenue": 31250.00}	{"avg_check": {"new": 5208.33, "old": 5150.00}, "total_revenue": {"new": 31250.00, "old": 30900.00}}	\N
\.


--
-- Data for Name: row_events_2027_01; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_events_2027_01 (event_id, changed_at, asset_id, record_pk, old_record_pk, operation, txid, db_user, app_name, run_id, old_data, new_data, changed_fields, source_refs) FROM stdin;
\.


--
-- Data for Name: row_events_2027_02; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_events_2027_02 (event_id, changed_at, asset_id, record_pk, old_record_pk, operation, txid, db_user, app_name, run_id, old_data, new_data, changed_fields, source_refs) FROM stdin;
\.


--
-- Data for Name: row_events_2027_03; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_events_2027_03 (event_id, changed_at, asset_id, record_pk, old_record_pk, operation, txid, db_user, app_name, run_id, old_data, new_data, changed_fields, source_refs) FROM stdin;
\.


--
-- Data for Name: row_events_default; Type: TABLE DATA; Schema: lineage; Owner: postgres
--

COPY lineage.row_events_default (event_id, changed_at, asset_id, record_pk, old_record_pk, operation, txid, db_user, app_name, run_id, old_data, new_data, changed_fields, source_refs) FROM stdin;
\.


--
-- Name: asset_columns_column_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.asset_columns_column_id_seq', 118, true);


--
-- Name: assets_asset_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.assets_asset_id_seq', 17, true);


--
-- Name: column_edges_col_edge_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.column_edges_col_edge_id_seq', 45, true);


--
-- Name: ddl_events_ddl_event_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.ddl_events_ddl_event_id_seq', 1, true);


--
-- Name: edges_edge_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.edges_edge_id_seq', 12, true);


--
-- Name: pipeline_runs_run_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.pipeline_runs_run_id_seq', 22, true);


--
-- Name: pipelines_pipeline_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.pipelines_pipeline_id_seq', 29, true);


--
-- Name: row_derivations_derivation_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.row_derivations_derivation_id_seq', 3750, true);


--
-- Name: row_events_event_id_seq; Type: SEQUENCE SET; Schema: lineage; Owner: postgres
--

SELECT pg_catalog.setval('lineage.row_events_event_id_seq', 1048, true);


--
-- Name: dds_order_facts dds_order_facts_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.dds_order_facts
    ADD CONSTRAINT dds_order_facts_pkey PRIMARY KEY (order_id);


--
-- Name: mart_daily_revenue mart_daily_revenue_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.mart_daily_revenue
    ADD CONSTRAINT mart_daily_revenue_pkey PRIMARY KEY (rev_key);


--
-- Name: raw_customers raw_customers_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.raw_customers
    ADD CONSTRAINT raw_customers_pkey PRIMARY KEY (customer_id);


--
-- Name: raw_orders raw_orders_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.raw_orders
    ADD CONSTRAINT raw_orders_pkey PRIMARY KEY (order_id);


--
-- Name: raw_payments raw_payments_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.raw_payments
    ADD CONSTRAINT raw_payments_pkey PRIMARY KEY (payment_id);


--
-- Name: raw_products raw_products_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.raw_products
    ADD CONSTRAINT raw_products_pkey PRIMARY KEY (product_id);


--
-- Name: raw_products raw_products_sku_key; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.raw_products
    ADD CONSTRAINT raw_products_sku_key UNIQUE (sku);


--
-- Name: stg_customers stg_customers_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.stg_customers
    ADD CONSTRAINT stg_customers_pkey PRIMARY KEY (customer_id);


--
-- Name: stg_orders stg_orders_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.stg_orders
    ADD CONSTRAINT stg_orders_pkey PRIMARY KEY (order_id);


--
-- Name: stg_payments stg_payments_pkey; Type: CONSTRAINT; Schema: demo_dwh; Owner: postgres
--

ALTER TABLE ONLY demo_dwh.stg_payments
    ADD CONSTRAINT stg_payments_pkey PRIMARY KEY (payment_id);


--
-- Name: asset_columns asset_columns_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.asset_columns
    ADD CONSTRAINT asset_columns_pkey PRIMARY KEY (column_id);


--
-- Name: assets assets_asset_code_key; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.assets
    ADD CONSTRAINT assets_asset_code_key UNIQUE (asset_code);


--
-- Name: assets assets_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.assets
    ADD CONSTRAINT assets_pkey PRIMARY KEY (asset_id);


--
-- Name: column_edges column_edges_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.column_edges
    ADD CONSTRAINT column_edges_pkey PRIMARY KEY (col_edge_id);


--
-- Name: ddl_events ddl_events_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.ddl_events
    ADD CONSTRAINT ddl_events_pkey PRIMARY KEY (ddl_event_id);


--
-- Name: edges edges_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.edges
    ADD CONSTRAINT edges_pkey PRIMARY KEY (edge_id);


--
-- Name: pipeline_runs pipeline_runs_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.pipeline_runs
    ADD CONSTRAINT pipeline_runs_pkey PRIMARY KEY (run_id);


--
-- Name: pipelines pipelines_pipeline_code_key; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.pipelines
    ADD CONSTRAINT pipelines_pipeline_code_key UNIQUE (pipeline_code);


--
-- Name: pipelines pipelines_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.pipelines
    ADD CONSTRAINT pipelines_pkey PRIMARY KEY (pipeline_id);


--
-- Name: row_derivations row_derivations_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_derivations
    ADD CONSTRAINT row_derivations_pkey PRIMARY KEY (derivation_id);


--
-- Name: row_events row_events_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events
    ADD CONSTRAINT row_events_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: row_events_2026_09 row_events_2026_09_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events_2026_09
    ADD CONSTRAINT row_events_2026_09_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: row_events_2026_10 row_events_2026_10_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events_2026_10
    ADD CONSTRAINT row_events_2026_10_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: row_events_2026_11 row_events_2026_11_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events_2026_11
    ADD CONSTRAINT row_events_2026_11_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: row_events_2026_12 row_events_2026_12_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events_2026_12
    ADD CONSTRAINT row_events_2026_12_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: row_events_2027_01 row_events_2027_01_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events_2027_01
    ADD CONSTRAINT row_events_2027_01_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: row_events_2027_02 row_events_2027_02_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events_2027_02
    ADD CONSTRAINT row_events_2027_02_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: row_events_2027_03 row_events_2027_03_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events_2027_03
    ADD CONSTRAINT row_events_2027_03_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: row_events_default row_events_default_pkey; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_events_default
    ADD CONSTRAINT row_events_default_pkey PRIMARY KEY (event_id, changed_at);


--
-- Name: asset_columns uq_asset_columns_attnum; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.asset_columns
    ADD CONSTRAINT uq_asset_columns_attnum UNIQUE (asset_id, ordinal_position);


--
-- Name: asset_columns uq_asset_columns_name; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.asset_columns
    ADD CONSTRAINT uq_asset_columns_name UNIQUE (asset_id, column_name) DEFERRABLE;


--
-- Name: column_edges uq_column_edges; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.column_edges
    ADD CONSTRAINT uq_column_edges UNIQUE (edge_id, source_column_id, target_column_id);


--
-- Name: edges uq_edges_src_tgt_type; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.edges
    ADD CONSTRAINT uq_edges_src_tgt_type UNIQUE (source_asset_id, target_asset_id, transform_type);


--
-- Name: row_derivations uq_row_derivations_key; Type: CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_derivations
    ADD CONSTRAINT uq_row_derivations_key UNIQUE NULLS NOT DISTINCT (source_asset_id, source_pk, target_asset_id, target_pk, run_id);


--
-- Name: idx_asset_columns_asset; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_asset_columns_asset ON lineage.asset_columns USING btree (asset_id, ordinal_position);


--
-- Name: idx_asset_columns_pii; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_asset_columns_pii ON lineage.asset_columns USING btree (asset_id) WHERE is_pii;


--
-- Name: idx_assets_active_pg_oid; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE UNIQUE INDEX idx_assets_active_pg_oid ON lineage.assets USING btree (pg_oid) WHERE (is_active AND (pg_oid IS NOT NULL));


--
-- Name: idx_assets_layer; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_assets_layer ON lineage.assets USING btree (layer) WHERE is_active;


--
-- Name: idx_assets_schema_obj; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_assets_schema_obj ON lineage.assets USING btree (schema_name, object_name);


--
-- Name: idx_assets_tags_gin; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_assets_tags_gin ON lineage.assets USING gin (tags);


--
-- Name: idx_col_edges_source; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_col_edges_source ON lineage.column_edges USING btree (source_column_id);


--
-- Name: idx_col_edges_target; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_col_edges_target ON lineage.column_edges USING btree (target_column_id);


--
-- Name: idx_ddl_events_schema; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_ddl_events_schema ON lineage.ddl_events USING btree (schema_name, object_identity);


--
-- Name: idx_ddl_events_time; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_ddl_events_time ON lineage.ddl_events USING btree (event_time DESC);


--
-- Name: idx_edges_source; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_edges_source ON lineage.edges USING btree (source_asset_id) WHERE is_active;


--
-- Name: idx_edges_target; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_edges_target ON lineage.edges USING btree (target_asset_id) WHERE is_active;


--
-- Name: idx_pipeline_runs_pipeline_time; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_pipeline_runs_pipeline_time ON lineage.pipeline_runs USING btree (pipeline_id, started_at DESC);


--
-- Name: idx_pipeline_runs_status; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_pipeline_runs_status ON lineage.pipeline_runs USING btree (status, started_at DESC);


--
-- Name: idx_row_deriv_run; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_deriv_run ON lineage.row_derivations USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: idx_row_deriv_source; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_deriv_source ON lineage.row_derivations USING btree (source_asset_id, source_pk);


--
-- Name: idx_row_deriv_target; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_deriv_target ON lineage.row_derivations USING btree (target_asset_id, target_pk);


--
-- Name: idx_row_events_asset_pk_time; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_events_asset_pk_time ON ONLY lineage.row_events USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: idx_row_events_changed_gin; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_events_changed_gin ON ONLY lineage.row_events USING gin (changed_fields);


--
-- Name: idx_row_events_former_pk_time; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_events_former_pk_time ON ONLY lineage.row_events USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: idx_row_events_run_id; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_events_run_id ON ONLY lineage.row_events USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: idx_row_events_srcrefs_gin; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_events_srcrefs_gin ON ONLY lineage.row_events USING gin (source_refs);


--
-- Name: idx_row_events_truncate_time; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_events_truncate_time ON ONLY lineage.row_events USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: idx_row_events_txid; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX idx_row_events_txid ON ONLY lineage.row_events USING btree (txid);


--
-- Name: row_events_2026_09_asset_id_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_09_asset_id_changed_at_event_id_idx ON lineage.row_events_2026_09 USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: row_events_2026_09_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_09_asset_id_old_record_pk_changed_at_event__idx ON lineage.row_events_2026_09 USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: row_events_2026_09_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_09_asset_id_record_pk_changed_at_event_id_idx ON lineage.row_events_2026_09 USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: row_events_2026_09_changed_fields_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_09_changed_fields_idx ON lineage.row_events_2026_09 USING gin (changed_fields);


--
-- Name: row_events_2026_09_run_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_09_run_id_idx ON lineage.row_events_2026_09 USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: row_events_2026_09_source_refs_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_09_source_refs_idx ON lineage.row_events_2026_09 USING gin (source_refs);


--
-- Name: row_events_2026_09_txid_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_09_txid_idx ON lineage.row_events_2026_09 USING btree (txid);


--
-- Name: row_events_2026_10_asset_id_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_10_asset_id_changed_at_event_id_idx ON lineage.row_events_2026_10 USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: row_events_2026_10_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_10_asset_id_old_record_pk_changed_at_event__idx ON lineage.row_events_2026_10 USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: row_events_2026_10_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_10_asset_id_record_pk_changed_at_event_id_idx ON lineage.row_events_2026_10 USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: row_events_2026_10_changed_fields_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_10_changed_fields_idx ON lineage.row_events_2026_10 USING gin (changed_fields);


--
-- Name: row_events_2026_10_run_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_10_run_id_idx ON lineage.row_events_2026_10 USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: row_events_2026_10_source_refs_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_10_source_refs_idx ON lineage.row_events_2026_10 USING gin (source_refs);


--
-- Name: row_events_2026_10_txid_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_10_txid_idx ON lineage.row_events_2026_10 USING btree (txid);


--
-- Name: row_events_2026_11_asset_id_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_11_asset_id_changed_at_event_id_idx ON lineage.row_events_2026_11 USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: row_events_2026_11_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_11_asset_id_old_record_pk_changed_at_event__idx ON lineage.row_events_2026_11 USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: row_events_2026_11_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_11_asset_id_record_pk_changed_at_event_id_idx ON lineage.row_events_2026_11 USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: row_events_2026_11_changed_fields_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_11_changed_fields_idx ON lineage.row_events_2026_11 USING gin (changed_fields);


--
-- Name: row_events_2026_11_run_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_11_run_id_idx ON lineage.row_events_2026_11 USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: row_events_2026_11_source_refs_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_11_source_refs_idx ON lineage.row_events_2026_11 USING gin (source_refs);


--
-- Name: row_events_2026_11_txid_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_11_txid_idx ON lineage.row_events_2026_11 USING btree (txid);


--
-- Name: row_events_2026_12_asset_id_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_12_asset_id_changed_at_event_id_idx ON lineage.row_events_2026_12 USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: row_events_2026_12_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_12_asset_id_old_record_pk_changed_at_event__idx ON lineage.row_events_2026_12 USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: row_events_2026_12_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_12_asset_id_record_pk_changed_at_event_id_idx ON lineage.row_events_2026_12 USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: row_events_2026_12_changed_fields_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_12_changed_fields_idx ON lineage.row_events_2026_12 USING gin (changed_fields);


--
-- Name: row_events_2026_12_run_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_12_run_id_idx ON lineage.row_events_2026_12 USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: row_events_2026_12_source_refs_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_12_source_refs_idx ON lineage.row_events_2026_12 USING gin (source_refs);


--
-- Name: row_events_2026_12_txid_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2026_12_txid_idx ON lineage.row_events_2026_12 USING btree (txid);


--
-- Name: row_events_2027_01_asset_id_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_01_asset_id_changed_at_event_id_idx ON lineage.row_events_2027_01 USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: row_events_2027_01_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_01_asset_id_old_record_pk_changed_at_event__idx ON lineage.row_events_2027_01 USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: row_events_2027_01_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_01_asset_id_record_pk_changed_at_event_id_idx ON lineage.row_events_2027_01 USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: row_events_2027_01_changed_fields_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_01_changed_fields_idx ON lineage.row_events_2027_01 USING gin (changed_fields);


--
-- Name: row_events_2027_01_run_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_01_run_id_idx ON lineage.row_events_2027_01 USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: row_events_2027_01_source_refs_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_01_source_refs_idx ON lineage.row_events_2027_01 USING gin (source_refs);


--
-- Name: row_events_2027_01_txid_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_01_txid_idx ON lineage.row_events_2027_01 USING btree (txid);


--
-- Name: row_events_2027_02_asset_id_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_02_asset_id_changed_at_event_id_idx ON lineage.row_events_2027_02 USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: row_events_2027_02_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_02_asset_id_old_record_pk_changed_at_event__idx ON lineage.row_events_2027_02 USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: row_events_2027_02_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_02_asset_id_record_pk_changed_at_event_id_idx ON lineage.row_events_2027_02 USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: row_events_2027_02_changed_fields_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_02_changed_fields_idx ON lineage.row_events_2027_02 USING gin (changed_fields);


--
-- Name: row_events_2027_02_run_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_02_run_id_idx ON lineage.row_events_2027_02 USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: row_events_2027_02_source_refs_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_02_source_refs_idx ON lineage.row_events_2027_02 USING gin (source_refs);


--
-- Name: row_events_2027_02_txid_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_02_txid_idx ON lineage.row_events_2027_02 USING btree (txid);


--
-- Name: row_events_2027_03_asset_id_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_03_asset_id_changed_at_event_id_idx ON lineage.row_events_2027_03 USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: row_events_2027_03_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_03_asset_id_old_record_pk_changed_at_event__idx ON lineage.row_events_2027_03 USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: row_events_2027_03_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_03_asset_id_record_pk_changed_at_event_id_idx ON lineage.row_events_2027_03 USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: row_events_2027_03_changed_fields_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_03_changed_fields_idx ON lineage.row_events_2027_03 USING gin (changed_fields);


--
-- Name: row_events_2027_03_run_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_03_run_id_idx ON lineage.row_events_2027_03 USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: row_events_2027_03_source_refs_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_03_source_refs_idx ON lineage.row_events_2027_03 USING gin (source_refs);


--
-- Name: row_events_2027_03_txid_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_2027_03_txid_idx ON lineage.row_events_2027_03 USING btree (txid);


--
-- Name: row_events_default_asset_id_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_default_asset_id_changed_at_event_id_idx ON lineage.row_events_default USING btree (asset_id, changed_at DESC, event_id DESC) WHERE (operation = 'T'::bpchar);


--
-- Name: row_events_default_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_default_asset_id_old_record_pk_changed_at_event__idx ON lineage.row_events_default USING btree (asset_id, old_record_pk, changed_at DESC, event_id DESC) WHERE (old_record_pk IS NOT NULL);


--
-- Name: row_events_default_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_default_asset_id_record_pk_changed_at_event_id_idx ON lineage.row_events_default USING btree (asset_id, record_pk, changed_at DESC, event_id DESC) WHERE (operation <> 'T'::bpchar);


--
-- Name: row_events_default_changed_fields_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_default_changed_fields_idx ON lineage.row_events_default USING gin (changed_fields);


--
-- Name: row_events_default_run_id_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_default_run_id_idx ON lineage.row_events_default USING btree (run_id) WHERE (run_id IS NOT NULL);


--
-- Name: row_events_default_source_refs_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_default_source_refs_idx ON lineage.row_events_default USING gin (source_refs);


--
-- Name: row_events_default_txid_idx; Type: INDEX; Schema: lineage; Owner: postgres
--

CREATE INDEX row_events_default_txid_idx ON lineage.row_events_default USING btree (txid);


--
-- Name: row_events_2026_09_asset_id_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_truncate_time ATTACH PARTITION lineage.row_events_2026_09_asset_id_changed_at_event_id_idx;


--
-- Name: row_events_2026_09_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_former_pk_time ATTACH PARTITION lineage.row_events_2026_09_asset_id_old_record_pk_changed_at_event__idx;


--
-- Name: row_events_2026_09_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_asset_pk_time ATTACH PARTITION lineage.row_events_2026_09_asset_id_record_pk_changed_at_event_id_idx;


--
-- Name: row_events_2026_09_changed_fields_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_changed_gin ATTACH PARTITION lineage.row_events_2026_09_changed_fields_idx;


--
-- Name: row_events_2026_09_pkey; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.row_events_pkey ATTACH PARTITION lineage.row_events_2026_09_pkey;


--
-- Name: row_events_2026_09_run_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_run_id ATTACH PARTITION lineage.row_events_2026_09_run_id_idx;


--
-- Name: row_events_2026_09_source_refs_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_srcrefs_gin ATTACH PARTITION lineage.row_events_2026_09_source_refs_idx;


--
-- Name: row_events_2026_09_txid_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_txid ATTACH PARTITION lineage.row_events_2026_09_txid_idx;


--
-- Name: row_events_2026_10_asset_id_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_truncate_time ATTACH PARTITION lineage.row_events_2026_10_asset_id_changed_at_event_id_idx;


--
-- Name: row_events_2026_10_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_former_pk_time ATTACH PARTITION lineage.row_events_2026_10_asset_id_old_record_pk_changed_at_event__idx;


--
-- Name: row_events_2026_10_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_asset_pk_time ATTACH PARTITION lineage.row_events_2026_10_asset_id_record_pk_changed_at_event_id_idx;


--
-- Name: row_events_2026_10_changed_fields_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_changed_gin ATTACH PARTITION lineage.row_events_2026_10_changed_fields_idx;


--
-- Name: row_events_2026_10_pkey; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.row_events_pkey ATTACH PARTITION lineage.row_events_2026_10_pkey;


--
-- Name: row_events_2026_10_run_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_run_id ATTACH PARTITION lineage.row_events_2026_10_run_id_idx;


--
-- Name: row_events_2026_10_source_refs_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_srcrefs_gin ATTACH PARTITION lineage.row_events_2026_10_source_refs_idx;


--
-- Name: row_events_2026_10_txid_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_txid ATTACH PARTITION lineage.row_events_2026_10_txid_idx;


--
-- Name: row_events_2026_11_asset_id_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_truncate_time ATTACH PARTITION lineage.row_events_2026_11_asset_id_changed_at_event_id_idx;


--
-- Name: row_events_2026_11_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_former_pk_time ATTACH PARTITION lineage.row_events_2026_11_asset_id_old_record_pk_changed_at_event__idx;


--
-- Name: row_events_2026_11_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_asset_pk_time ATTACH PARTITION lineage.row_events_2026_11_asset_id_record_pk_changed_at_event_id_idx;


--
-- Name: row_events_2026_11_changed_fields_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_changed_gin ATTACH PARTITION lineage.row_events_2026_11_changed_fields_idx;


--
-- Name: row_events_2026_11_pkey; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.row_events_pkey ATTACH PARTITION lineage.row_events_2026_11_pkey;


--
-- Name: row_events_2026_11_run_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_run_id ATTACH PARTITION lineage.row_events_2026_11_run_id_idx;


--
-- Name: row_events_2026_11_source_refs_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_srcrefs_gin ATTACH PARTITION lineage.row_events_2026_11_source_refs_idx;


--
-- Name: row_events_2026_11_txid_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_txid ATTACH PARTITION lineage.row_events_2026_11_txid_idx;


--
-- Name: row_events_2026_12_asset_id_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_truncate_time ATTACH PARTITION lineage.row_events_2026_12_asset_id_changed_at_event_id_idx;


--
-- Name: row_events_2026_12_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_former_pk_time ATTACH PARTITION lineage.row_events_2026_12_asset_id_old_record_pk_changed_at_event__idx;


--
-- Name: row_events_2026_12_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_asset_pk_time ATTACH PARTITION lineage.row_events_2026_12_asset_id_record_pk_changed_at_event_id_idx;


--
-- Name: row_events_2026_12_changed_fields_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_changed_gin ATTACH PARTITION lineage.row_events_2026_12_changed_fields_idx;


--
-- Name: row_events_2026_12_pkey; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.row_events_pkey ATTACH PARTITION lineage.row_events_2026_12_pkey;


--
-- Name: row_events_2026_12_run_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_run_id ATTACH PARTITION lineage.row_events_2026_12_run_id_idx;


--
-- Name: row_events_2026_12_source_refs_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_srcrefs_gin ATTACH PARTITION lineage.row_events_2026_12_source_refs_idx;


--
-- Name: row_events_2026_12_txid_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_txid ATTACH PARTITION lineage.row_events_2026_12_txid_idx;


--
-- Name: row_events_2027_01_asset_id_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_truncate_time ATTACH PARTITION lineage.row_events_2027_01_asset_id_changed_at_event_id_idx;


--
-- Name: row_events_2027_01_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_former_pk_time ATTACH PARTITION lineage.row_events_2027_01_asset_id_old_record_pk_changed_at_event__idx;


--
-- Name: row_events_2027_01_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_asset_pk_time ATTACH PARTITION lineage.row_events_2027_01_asset_id_record_pk_changed_at_event_id_idx;


--
-- Name: row_events_2027_01_changed_fields_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_changed_gin ATTACH PARTITION lineage.row_events_2027_01_changed_fields_idx;


--
-- Name: row_events_2027_01_pkey; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.row_events_pkey ATTACH PARTITION lineage.row_events_2027_01_pkey;


--
-- Name: row_events_2027_01_run_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_run_id ATTACH PARTITION lineage.row_events_2027_01_run_id_idx;


--
-- Name: row_events_2027_01_source_refs_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_srcrefs_gin ATTACH PARTITION lineage.row_events_2027_01_source_refs_idx;


--
-- Name: row_events_2027_01_txid_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_txid ATTACH PARTITION lineage.row_events_2027_01_txid_idx;


--
-- Name: row_events_2027_02_asset_id_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_truncate_time ATTACH PARTITION lineage.row_events_2027_02_asset_id_changed_at_event_id_idx;


--
-- Name: row_events_2027_02_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_former_pk_time ATTACH PARTITION lineage.row_events_2027_02_asset_id_old_record_pk_changed_at_event__idx;


--
-- Name: row_events_2027_02_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_asset_pk_time ATTACH PARTITION lineage.row_events_2027_02_asset_id_record_pk_changed_at_event_id_idx;


--
-- Name: row_events_2027_02_changed_fields_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_changed_gin ATTACH PARTITION lineage.row_events_2027_02_changed_fields_idx;


--
-- Name: row_events_2027_02_pkey; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.row_events_pkey ATTACH PARTITION lineage.row_events_2027_02_pkey;


--
-- Name: row_events_2027_02_run_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_run_id ATTACH PARTITION lineage.row_events_2027_02_run_id_idx;


--
-- Name: row_events_2027_02_source_refs_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_srcrefs_gin ATTACH PARTITION lineage.row_events_2027_02_source_refs_idx;


--
-- Name: row_events_2027_02_txid_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_txid ATTACH PARTITION lineage.row_events_2027_02_txid_idx;


--
-- Name: row_events_2027_03_asset_id_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_truncate_time ATTACH PARTITION lineage.row_events_2027_03_asset_id_changed_at_event_id_idx;


--
-- Name: row_events_2027_03_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_former_pk_time ATTACH PARTITION lineage.row_events_2027_03_asset_id_old_record_pk_changed_at_event__idx;


--
-- Name: row_events_2027_03_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_asset_pk_time ATTACH PARTITION lineage.row_events_2027_03_asset_id_record_pk_changed_at_event_id_idx;


--
-- Name: row_events_2027_03_changed_fields_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_changed_gin ATTACH PARTITION lineage.row_events_2027_03_changed_fields_idx;


--
-- Name: row_events_2027_03_pkey; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.row_events_pkey ATTACH PARTITION lineage.row_events_2027_03_pkey;


--
-- Name: row_events_2027_03_run_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_run_id ATTACH PARTITION lineage.row_events_2027_03_run_id_idx;


--
-- Name: row_events_2027_03_source_refs_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_srcrefs_gin ATTACH PARTITION lineage.row_events_2027_03_source_refs_idx;


--
-- Name: row_events_2027_03_txid_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_txid ATTACH PARTITION lineage.row_events_2027_03_txid_idx;


--
-- Name: row_events_default_asset_id_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_truncate_time ATTACH PARTITION lineage.row_events_default_asset_id_changed_at_event_id_idx;


--
-- Name: row_events_default_asset_id_old_record_pk_changed_at_event__idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_former_pk_time ATTACH PARTITION lineage.row_events_default_asset_id_old_record_pk_changed_at_event__idx;


--
-- Name: row_events_default_asset_id_record_pk_changed_at_event_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_asset_pk_time ATTACH PARTITION lineage.row_events_default_asset_id_record_pk_changed_at_event_id_idx;


--
-- Name: row_events_default_changed_fields_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_changed_gin ATTACH PARTITION lineage.row_events_default_changed_fields_idx;


--
-- Name: row_events_default_pkey; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.row_events_pkey ATTACH PARTITION lineage.row_events_default_pkey;


--
-- Name: row_events_default_run_id_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_run_id ATTACH PARTITION lineage.row_events_default_run_id_idx;


--
-- Name: row_events_default_source_refs_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_srcrefs_gin ATTACH PARTITION lineage.row_events_default_source_refs_idx;


--
-- Name: row_events_default_txid_idx; Type: INDEX ATTACH; Schema: lineage; Owner: postgres
--

ALTER INDEX lineage.idx_row_events_txid ATTACH PARTITION lineage.row_events_default_txid_idx;


--
-- Name: dds_order_facts trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.dds_order_facts FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('order_id', 'demo_dwh.dds_order_facts');


--
-- Name: mart_daily_revenue trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.mart_daily_revenue FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('rev_key', 'demo_dwh.mart_daily_revenue');


--
-- Name: raw_customers trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.raw_customers FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('customer_id', 'demo_dwh.raw_customers');


--
-- Name: raw_orders trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.raw_orders FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('order_id', 'demo_dwh.raw_orders');


--
-- Name: raw_payments trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.raw_payments FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('payment_id', 'demo_dwh.raw_payments');


--
-- Name: raw_products trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.raw_products FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('product_id', 'demo_dwh.raw_products');


--
-- Name: stg_customers trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.stg_customers FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('customer_id', 'demo_dwh.stg_customers');


--
-- Name: stg_orders trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.stg_orders FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('order_id', 'demo_dwh.stg_orders');


--
-- Name: stg_payments trg_lineage_row; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_row AFTER INSERT OR DELETE OR UPDATE ON demo_dwh.stg_payments FOR EACH ROW EXECUTE FUNCTION lineage.capture_row_change('payment_id', 'demo_dwh.stg_payments');


--
-- Name: dds_order_facts trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.dds_order_facts FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.dds_order_facts');


--
-- Name: mart_daily_revenue trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.mart_daily_revenue FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.mart_daily_revenue');


--
-- Name: raw_customers trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.raw_customers FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.raw_customers');


--
-- Name: raw_orders trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.raw_orders FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.raw_orders');


--
-- Name: raw_payments trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.raw_payments FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.raw_payments');


--
-- Name: raw_products trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.raw_products FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.raw_products');


--
-- Name: stg_customers trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.stg_customers FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.stg_customers');


--
-- Name: stg_orders trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.stg_orders FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.stg_orders');


--
-- Name: stg_payments trg_lineage_truncate; Type: TRIGGER; Schema: demo_dwh; Owner: postgres
--

CREATE TRIGGER trg_lineage_truncate AFTER TRUNCATE ON demo_dwh.stg_payments FOR EACH STATEMENT EXECUTE FUNCTION lineage.capture_truncate('demo_dwh.stg_payments');


--
-- Name: asset_columns asset_columns_asset_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.asset_columns
    ADD CONSTRAINT asset_columns_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES lineage.assets(asset_id) ON DELETE CASCADE;


--
-- Name: column_edges column_edges_edge_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.column_edges
    ADD CONSTRAINT column_edges_edge_id_fkey FOREIGN KEY (edge_id) REFERENCES lineage.edges(edge_id) ON DELETE CASCADE;


--
-- Name: column_edges column_edges_source_column_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.column_edges
    ADD CONSTRAINT column_edges_source_column_id_fkey FOREIGN KEY (source_column_id) REFERENCES lineage.asset_columns(column_id) ON DELETE CASCADE;


--
-- Name: column_edges column_edges_target_column_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.column_edges
    ADD CONSTRAINT column_edges_target_column_id_fkey FOREIGN KEY (target_column_id) REFERENCES lineage.asset_columns(column_id) ON DELETE CASCADE;


--
-- Name: edges edges_pipeline_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.edges
    ADD CONSTRAINT edges_pipeline_id_fkey FOREIGN KEY (pipeline_id) REFERENCES lineage.pipelines(pipeline_id) ON DELETE SET NULL;


--
-- Name: edges edges_source_asset_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.edges
    ADD CONSTRAINT edges_source_asset_id_fkey FOREIGN KEY (source_asset_id) REFERENCES lineage.assets(asset_id) ON DELETE CASCADE;


--
-- Name: edges edges_target_asset_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.edges
    ADD CONSTRAINT edges_target_asset_id_fkey FOREIGN KEY (target_asset_id) REFERENCES lineage.assets(asset_id) ON DELETE CASCADE;


--
-- Name: pipeline_runs pipeline_runs_pipeline_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.pipeline_runs
    ADD CONSTRAINT pipeline_runs_pipeline_id_fkey FOREIGN KEY (pipeline_id) REFERENCES lineage.pipelines(pipeline_id) ON DELETE CASCADE;


--
-- Name: row_derivations row_derivations_run_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_derivations
    ADD CONSTRAINT row_derivations_run_id_fkey FOREIGN KEY (run_id) REFERENCES lineage.pipeline_runs(run_id) ON DELETE RESTRICT;


--
-- Name: row_derivations row_derivations_source_asset_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_derivations
    ADD CONSTRAINT row_derivations_source_asset_id_fkey FOREIGN KEY (source_asset_id) REFERENCES lineage.assets(asset_id) ON DELETE CASCADE;


--
-- Name: row_derivations row_derivations_target_asset_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE ONLY lineage.row_derivations
    ADD CONSTRAINT row_derivations_target_asset_id_fkey FOREIGN KEY (target_asset_id) REFERENCES lineage.assets(asset_id) ON DELETE CASCADE;


--
-- Name: row_events row_events_asset_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE lineage.row_events
    ADD CONSTRAINT row_events_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES lineage.assets(asset_id) ON DELETE CASCADE;


--
-- Name: row_events row_events_run_id_fkey; Type: FK CONSTRAINT; Schema: lineage; Owner: postgres
--

ALTER TABLE lineage.row_events
    ADD CONSTRAINT row_events_run_id_fkey FOREIGN KEY (run_id) REFERENCES lineage.pipeline_runs(run_id) ON DELETE SET NULL;


--
-- Name: mv_category_kpi; Type: MATERIALIZED VIEW DATA; Schema: demo_dwh; Owner: postgres
--

REFRESH MATERIALIZED VIEW demo_dwh.mv_category_kpi;


--
-- PostgreSQL database dump complete
--

\unrestrict 2qFkQwofloPjZYKDHaZzf3GTl31bSpdKInfDVcjNcEpC2KzjaonzXIdE07GJ5O9

