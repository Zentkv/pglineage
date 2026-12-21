-- Проверочные и демонстрационные запросы для pglineage (PostgreSQL 18)
-- Запуск: psql -h 127.0.0.1 -p 5439 -U postgres -d pglineage_db -f sql/05_demo_walkthrough.sql

\echo '--- 1. Список активов и состояние слоев ---'
SELECT asset_code, layer, asset_type, columns_cnt, pii_columns_cnt, row_events_cnt, freshness_status, stale_sources
FROM lineage.v_asset_health
ORDER BY asset_code;

\echo '--- 2. Граф зависимостей (включая CATALOG из pg_depend) ---'
SELECT edge_id, source_asset, target_asset, transform_type, confidence, pipeline_code
FROM lineage.v_lineage_graph
ORDER BY edge_id;

\echo '--- 3. Upstream для mv_category_kpi и Impact Analysis от raw_payments ---'
SELECT depth, asset_code, layer, transform_type, confidence
FROM lineage.trace_upstream('demo_dwh.mv_category_kpi')
ORDER BY depth, asset_code;

SELECT depth, asset_code, layer, transform_type, confidence
FROM lineage.trace_downstream('demo_dwh.raw_payments')
ORDER BY depth, asset_code;

\echo '--- 4. Прослеживаемость столбца raw_payments.amount ---'
SELECT direction, depth, asset_code, column_name, transform_rule, expression_sql
FROM lineage.trace_column_lineage('demo_dwh.raw_payments', 'amount', 'DOWNSTREAM')
ORDER BY depth, asset_code, column_name;

\echo '--- 5. Аудит распространения PII (MASKED / EXPOSED) ---'
SELECT source_asset, source_column, target_asset, target_column, depth, exposure_status
FROM lineage.trace_pii_exposure()
ORDER BY exposure_status, source_column, depth;

\echo '--- 6. История версий платежа #10 и Time-Travel на первую версию ---'
SELECT event_id, changed_at, operation, run_id, pipeline_code, changed_fields
FROM lineage.trace_row_history('demo_dwh.raw_payments', '10');

WITH first_ver AS (
    SELECT min(changed_at) AS ts
    FROM lineage.trace_row_history('demo_dwh.raw_payments', '10')
)
SELECT ts AS as_of_v1,
       lineage.reconstruct_row_at('demo_dwh.raw_payments', '10', ts) AS reconstructed_v1
FROM first_ver;

\echo '--- 7. Построчное происхождение (Why-/Where-provenance) для dds_order_facts #10 ---'
SELECT depth, source_asset, source_pk, target_asset, target_pk, derivation_rule, run_id
FROM lineage.trace_row_provenance('demo_dwh.dds_order_facts', '10')
ORDER BY depth, target_asset, source_asset, source_pk;

\echo '--- 8. Контроль свежести и сверка итогов mv_category_kpi vs mart_daily_revenue ---'
SELECT asset_code, layer, freshness_status, stale_sources
FROM lineage.find_stale_assets()
WHERE freshness_status <> 'FRESH';

SELECT
    (SELECT sum(total_orders) FROM demo_dwh.mv_category_kpi)      AS mv_orders,
    (SELECT sum(orders_cnt) FROM demo_dwh.mart_daily_revenue)     AS mart_orders,
    (SELECT sum(category_revenue) FROM demo_dwh.mv_category_kpi)  AS mv_revenue,
    (SELECT sum(total_revenue) FROM demo_dwh.mart_daily_revenue)  AS mart_revenue;

\echo '--- 9. Журнал DDL-событий и тест detect_cycles() с откатом ROLLBACK ---'
SELECT ddl_event_id, command_tag, object_identity, ddl_user, impacted_assets
FROM lineage.ddl_events
ORDER BY ddl_event_id DESC
LIMIT 5;

BEGIN;
SELECT lineage.register_edge('demo_dwh.mart_daily_revenue', 'demo_dwh.raw_orders', 'COPY', NULL, 'demo cycle') AS temp_edge_id;
SELECT cycle_start, cycle_path, cycle_length FROM lineage.detect_cycles();
ROLLBACK;

SELECT count(*) AS cycles_after_rollback FROM lineage.detect_cycles();

\echo '--- 10. Проверка Partition Pruning на lineage.row_events ---'
EXPLAIN (ANALYZE, BUFFERS)
SELECT event_id, changed_at, operation, changed_fields
FROM lineage.row_events
WHERE asset_id = (SELECT asset_id FROM lineage.assets WHERE asset_code = 'demo_dwh.raw_payments')
  AND record_pk = '10'
  AND changed_at >= TIMESTAMPTZ '2026-12-01 00:00:00+00'
  AND changed_at <  TIMESTAMPTZ '2027-01-01 00:00:00+00';
