-- ============================================================================
-- sql/05_demo_walkthrough.sql
-- Проект pglineage | PostgreSQL 18
-- Сценарий живой демонстрации на защите
-- ============================================================================
--
-- Запуск в psql:
--   \i sql/05_demo_walkthrough.sql
--
-- Запуск в DBeaver:
--   Использовать нативное выполнение через psql либо закомментировать
--   строки \echo и выполнять пронумерованные блоки по очереди.
--
-- Предварительные условия:
--   Схемы lineage и demo_dwh созданы и заполнены демонстрационными данными.
--
-- Все запросы доступны для повторного выполнения.
-- Временное изменение графа в блоке 09 отменяется через ROLLBACK.
--
-- ============================================================================


\echo
\echo '======================================================================'
\echo ' 01. ОБЗОР АКТИВОВ И ЗДОРОВЬЯ СЛОЁВ ХРАНИЛИЩА'
\echo '======================================================================'

-- Каталог активов с показателями качества и объёмом истории изменений.
-- Обращаем внимание на PII-столбцы и статус STALE у stg_orders.

SELECT
    asset_code,
    layer,
    asset_type,
    columns_cnt,
    pii_columns_cnt,
    row_events_cnt,
    freshness_status,
    stale_sources
FROM lineage.v_asset_health
ORDER BY
    CASE UPPER(layer::text)
        WHEN 'RAW'     THEN 1
        WHEN 'STG'     THEN 2
        WHEN 'STAGING' THEN 2
        WHEN 'DDS'     THEN 3
        WHEN 'MART'    THEN 4
        WHEN 'DM'      THEN 5
        ELSE 6
    END,
    asset_code;


\echo '--- Сводная статистика по слоям ---'

SELECT
    layer,
    COUNT(*)                                      AS assets_cnt,
    SUM(columns_cnt)                              AS columns_cnt,
    SUM(pii_columns_cnt)                          AS pii_columns_cnt,
    SUM(row_events_cnt)                           AS row_events_cnt,
    COUNT(*) FILTER (
        WHERE freshness_status = 'STALE'
    )                                             AS stale_assets_cnt
FROM lineage.v_asset_health
GROUP BY layer
ORDER BY layer;


\echo '--- Последние запуски ETL-процессов ---'

SELECT
    run_id,
    pipeline_code,
    status,
    triggered_by,
    rows_read,
    rows_written,
    duration_sec,
    started_at
FROM lineage.v_recent_runs
ORDER BY started_at DESC, run_id DESC
LIMIT 10;


\echo
\echo '======================================================================'
\echo ' 02. ГРАФ ТАБЛИЧНЫХ ЗАВИСИМОСТЕЙ И МЕТАДАННЫЕ pg_depend'
\echo '======================================================================'

-- Каждая строка представляет направленное ребро графа.
-- Показываем источник, приёмник, тип преобразования и степень доверия.

SELECT
    edge_id,
    source_asset,
    source_layer,
    target_asset,
    target_layer,
    transform_type,
    confidence,
    pipeline_code
FROM lineage.v_lineage_graph
ORDER BY
    source_asset,
    target_asset,
    edge_id;


\echo '--- Зависимости представлений, обнаруженные через pg_depend ---'

-- Независимая проверка по системному каталогу PostgreSQL.
-- Для VIEW и MATERIALIZED VIEW зависимости хранятся через pg_rewrite.
-- LEFT JOIN позволяет увидеть соответствие с зарегистрированным графом.
-- Поддерживаются короткие и квалифицированные имена активов.

WITH catalog_dependencies AS (
    SELECT DISTINCT
        src_ns.nspname AS source_schema,
        src.relname    AS source_name,
        tgt_ns.nspname AS target_schema,
        tgt.relname    AS target_name,
        CASE tgt.relkind
            WHEN 'v' THEN 'VIEW'
            WHEN 'm' THEN 'MATERIALIZED VIEW'
        END AS target_type
    FROM pg_catalog.pg_depend AS dep
    JOIN pg_catalog.pg_rewrite AS rw
        ON rw.oid = dep.objid
    JOIN pg_catalog.pg_class AS tgt
        ON tgt.oid = rw.ev_class
    JOIN pg_catalog.pg_namespace AS tgt_ns
        ON tgt_ns.oid = tgt.relnamespace
    JOIN pg_catalog.pg_class AS src
        ON src.oid = dep.refobjid
    JOIN pg_catalog.pg_namespace AS src_ns
        ON src_ns.oid = src.relnamespace
    WHERE dep.classid = 'pg_catalog.pg_rewrite'::regclass
      AND dep.refclassid = 'pg_catalog.pg_class'::regclass
      AND dep.deptype = 'n'
      AND rw.rulename = '_RETURN'
      AND tgt.relkind IN ('v', 'm')
      AND src.relkind IN ('r', 'p', 'v', 'm', 'f')
      AND src.oid <> tgt.oid
      AND src_ns.nspname = 'demo_dwh'
      AND tgt_ns.nspname = 'demo_dwh'
)
SELECT
    cd.source_name,
    cd.target_name,
    cd.target_type,
    'CATALOG' AS dependency_origin,
    g.edge_id,
    g.transform_type,
    g.confidence,
    g.pipeline_code,
    CASE
        WHEN g.edge_id IS NOT NULL THEN 'REGISTERED'
        ELSE 'NOT REGISTERED'
    END AS graph_status
FROM catalog_dependencies AS cd
LEFT JOIN lineage.v_lineage_graph AS g
    ON g.source_asset IN (
        cd.source_name::text,
        cd.source_schema || '.' || cd.source_name
    )
   AND g.target_asset IN (
        cd.target_name::text,
        cd.target_schema || '.' || cd.target_name
    )
ORDER BY cd.target_name, cd.source_name, g.edge_id;


\echo '--- Распределение рёбер по типам преобразований ---'

SELECT
    transform_type,
    confidence,
    COUNT(*) AS edges_cnt
FROM lineage.v_lineage_graph
GROUP BY transform_type, confidence
ORDER BY transform_type, confidence;


\echo
\echo '======================================================================'
\echo ' 03. РЕКУРСИВНЫЙ ОБХОД ГРАФА И IMPACT ANALYSIS'
\echo '======================================================================'

\echo '--- UPSTREAM: из каких источников формируется mv_category_kpi? ---'

-- Двигаемся от конечной витрины к первичным источникам.
-- depth показывает глубину обхода.
-- path_codes показывает полный маршрут по графу.

SELECT
    depth,
    asset_code,
    asset_type,
    layer,
    transform_type,
    confidence,
    path_codes
FROM lineage.trace_upstream(
    'mv_category_kpi',
    10
)
ORDER BY depth, asset_code, path_codes;


\echo '--- DOWNSTREAM: что затронет изменение raw_payments? ---'

-- Анализ влияния изменения схемы или логики загрузки платежей.

SELECT
    depth,
    asset_code,
    asset_type,
    layer,
    transform_type,
    confidence,
    path_codes
FROM lineage.trace_downstream(
    'raw_payments',
    10
)
ORDER BY depth, asset_code, path_codes;


\echo '--- Масштаб влияния по слоям без повторного подсчёта активов ---'

SELECT
    layer,
    COUNT(DISTINCT asset_code) AS affected_assets,
    MAX(depth)                 AS max_depth
FROM lineage.trace_downstream('raw_payments', 10)
WHERE depth > 0
GROUP BY layer
ORDER BY layer;


\echo
\echo '======================================================================'
\echo ' 04. COLUMN-LEVEL LINEAGE: ПУТЬ ДЕНЕЖНОГО ПОКАЗАТЕЛЯ'
\echo '======================================================================'

\echo '--- От raw_payments.amount до итоговых показателей витрин ---'

-- Переходим от уровня таблиц к уровню отдельных столбцов.
-- Показываем преобразования, SQL-выражения и пути распространения данных.

SELECT
    direction,
    depth,
    asset_code,
    column_name,
    data_type,
    is_pii,
    transform_rule,
    expression_sql,
    path_cols
FROM lineage.trace_column_lineage(
    'raw_payments',
    'amount',
    'DOWNSTREAM',
    10
)
ORDER BY depth, asset_code, column_name, path_cols;


\echo '--- Конечная точка: mart_daily_revenue ---'

-- Каким образом исходная сумма платежа участвует в расчёте выручки?

SELECT
    depth,
    asset_code,
    column_name,
    transform_rule,
    expression_sql,
    path_cols
FROM lineage.trace_column_lineage(
    'raw_payments',
    'amount',
    'DOWNSTREAM',
    10
)
WHERE asset_code = 'mart_daily_revenue'
ORDER BY depth, column_name, path_cols;


\echo
\echo '======================================================================'
\echo ' 05. АВТОМАТИЧЕСКИЙ АУДИТ ПЕРСОНАЛЬНЫХ ДАННЫХ'
\echo '======================================================================'

\echo '--- Распространение ПДн: MASKED и EXPOSED ---'

-- Исходные персональные данные:
-- raw_customers.full_name, raw_customers.email, raw_customers.phone.
--
-- MASKED  — на пути применено маскирование.
-- EXPOSED — персональные данные доступны без маскирования.

SELECT
    source_asset,
    source_column,
    target_asset,
    target_column,
    depth,
    is_masked,
    exposure_status,
    path_cols
FROM lineage.trace_pii_exposure()
ORDER BY
    CASE exposure_status
        WHEN 'EXPOSED' THEN 1
        WHEN 'MASKED'  THEN 2
        ELSE 3
    END,
    source_asset,
    source_column,
    depth,
    target_asset;


\echo '--- Сводка результатов аудита ПДн ---'

SELECT
    exposure_status,
    COUNT(*) AS paths_cnt,
    COUNT(
        DISTINCT (source_asset, source_column)
    ) AS source_columns_cnt,
    COUNT(
        DISTINCT (target_asset, target_column)
    ) AS target_columns_cnt
FROM lineage.trace_pii_exposure()
GROUP BY exposure_status
ORDER BY exposure_status;


\echo '--- Критическое нарушение: full_name в v_customer_ltv ---'

-- Ожидаемый результат: обнаружена утечка EXPOSED.
-- Для демонстрации используются метаданные без вывода самих значений ПДн.

SELECT
    source_asset,
    source_column,
    target_asset,
    target_column,
    exposure_status,
    path_cols
FROM lineage.trace_pii_exposure()
WHERE exposure_status = 'EXPOSED'
  AND source_column = 'full_name'
  AND target_asset = 'v_customer_ltv'
ORDER BY depth;


\echo
\echo '======================================================================'
\echo ' 06. ROW-LEVEL LINEAGE: ИСТОРИЯ ПЛАТЕЖА №10 И TIME TRAVEL'
\echo '======================================================================'

\echo '--- Полная история версий платежа №10 ---'

-- Ожидаются три события: INSERT, UPDATE, UPDATE.
-- Каждое событие связано с транзакцией и контекстом выполнения.

SELECT
    event_id,
    changed_at,
    operation,
    txid,
    db_user,
    run_id,
    pipeline_code,
    changed_fields,
    old_data,
    new_data,
    source_refs
FROM lineage.trace_row_history(
    'raw_payments',
    '10'
)
ORDER BY changed_at, event_id;


\echo '--- JSONB-diff: какие поля изменились в каждой версии? ---'

-- Сравниваем старый и новый JSONB-снимки по объединению ключей.
-- IS DISTINCT FROM корректно обрабатывает SQL NULL.
-- INSERT показывает начальные значения всех полей.
-- UPDATE показывает только фактически изменённые поля.

WITH history AS (
    SELECT
        event_id,
        changed_at,
        operation,
        old_data::jsonb AS old_data,
        new_data::jsonb AS new_data
    FROM lineage.trace_row_history('raw_payments', '10')
)
SELECT
    h.event_id,
    h.changed_at,
    h.operation,
    COALESCE(d.jsonb_diff, '{}'::jsonb) AS jsonb_diff
FROM history AS h
LEFT JOIN LATERAL (
    SELECT
        jsonb_object_agg(
            k.field_name,
            jsonb_build_object(
                'old', h.old_data -> k.field_name,
                'new', h.new_data -> k.field_name
            )
            ORDER BY k.field_name
        ) AS jsonb_diff
    FROM jsonb_object_keys(
        COALESCE(h.old_data, '{}'::jsonb)
        ||
        COALESCE(h.new_data, '{}'::jsonb)
    ) AS k(field_name)
    WHERE (h.old_data -> k.field_name)
          IS DISTINCT FROM
          (h.new_data -> k.field_name)
) AS d ON TRUE
ORDER BY h.changed_at, h.event_id;


\echo '--- TIME TRAVEL: восстановление первой версии платежа ---'

-- Время первой версии определяется динамически.
-- Фиксированные даты и идентификаторы событий не используются.
-- Сравниваем реконструкцию с первым сохранённым снимком.

WITH history AS MATERIALIZED (
    SELECT
        event_id,
        changed_at,
        new_data
    FROM lineage.trace_row_history('raw_payments', '10')
),
first_event AS (
    SELECT
        MIN(changed_at) AS first_changed_at,
        MAX(changed_at) AS last_changed_at,
        COUNT(*)        AS versions_cnt
    FROM history
),
reconstruction AS MATERIALIZED (
    SELECT
        f.first_changed_at,
        f.last_changed_at,
        f.versions_cnt,
        (
            SELECT COUNT(*)
            FROM history AS h
            WHERE h.changed_at = f.first_changed_at
        ) AS events_at_first_timestamp,
        (
            SELECT h.new_data::jsonb
            FROM history AS h
            ORDER BY h.changed_at, h.event_id
            LIMIT 1
        ) AS original_snapshot,
        lineage.reconstruct_row_at(
            'raw_payments',
            '10',
            f.first_changed_at
        ) AS restored_snapshot,
        (
            SELECT h.new_data::jsonb
            FROM history AS h
            ORDER BY h.changed_at DESC, h.event_id DESC
            LIMIT 1
        ) AS latest_snapshot
    FROM first_event AS f
    WHERE f.versions_cnt > 0
)
SELECT
    first_changed_at AS time_travel_at,
    last_changed_at,
    versions_cnt,
    original_snapshot,
    restored_snapshot,
    latest_snapshot,
    CASE
        WHEN events_at_first_timestamp > 1
            THEN 'AMBIGUOUS: несколько событий имеют одинаковое время'
        WHEN restored_snapshot IS NOT DISTINCT FROM original_snapshot
            THEN 'OK: первая версия восстановлена'
        ELSE 'CHECK: снимки различаются'
    END AS reconstruction_check
FROM reconstruction;


\echo
\echo '======================================================================'
\echo ' 07. WHY- И WHERE-PROVENANCE: ПРОИСХОЖДЕНИЕ ЗАКАЗА №10'
\echo '======================================================================'

\echo '--- Из каких конкретных записей сформирован факт заказа №10? ---'

-- Where-provenance показывает исходные таблицы и первичные ключи.
-- Why-provenance показывает правила формирования результата.
-- path_rows содержит маршрут между конкретными записями.

SELECT
    depth,
    source_asset,
    source_pk,
    target_asset,
    target_pk,
    derivation_rule,
    run_id,
    path_rows
FROM lineage.trace_row_provenance(
    'dds_order_facts',
    '10',
    10
)
ORDER BY
    depth,
    target_asset,
    target_pk,
    source_asset,
    source_pk;


\echo '--- Уникальные связи происхождения по уровням ---'

WITH unique_edges AS (
    SELECT DISTINCT
        depth,
        source_asset,
        source_pk,
        target_asset,
        target_pk
    FROM lineage.trace_row_provenance(
        'dds_order_facts',
        '10',
        10
    )
)
SELECT
    depth,
    COUNT(*)                     AS unique_edges_cnt,
    COUNT(DISTINCT source_asset) AS source_assets_cnt
FROM unique_edges
GROUP BY depth
ORDER BY depth;


\echo '--- Проверка демонстрационных данных: 7 связей на 2 уровнях ---'

WITH provenance AS (
    SELECT *
    FROM lineage.trace_row_provenance(
        'dds_order_facts',
        '10',
        10
    )
),
summary AS (
    SELECT
        COUNT(*) AS paths_cnt,
        COUNT(
            DISTINCT (
                source_asset,
                source_pk,
                target_asset,
                target_pk
            )
        ) AS unique_edges_cnt,
        COUNT(DISTINCT depth) AS levels_cnt,
        MAX(depth)           AS max_depth
    FROM provenance
)
SELECT
    paths_cnt,
    unique_edges_cnt,
    levels_cnt,
    max_depth,
    CASE
        WHEN unique_edges_cnt = 7 AND levels_cnt = 2
            THEN 'OK: 7 уникальных связей на 2 уровнях'
        ELSE 'CHECK: проверить демонстрационные данные'
    END AS provenance_check
FROM summary;


\echo
\echo '======================================================================'
\echo ' 08. КОНТРОЛЬ СВЕЖЕСТИ И СВЕРКА ИТОГОВ ВИТРИН'
\echo '======================================================================'

\echo '--- Поиск устаревших активов и их источников ---'

-- Если источник обновился позже приёмника, данные могут быть устаревшими.
-- Ожидаемый демонстрационный пример: stg_orders со статусом STALE.

SELECT
    asset_code,
    layer,
    asset_type,
    last_target_update,
    latest_source_update,
    latest_source_update - last_target_update AS freshness_lag,
    stale_sources,
    freshness_status
FROM lineage.find_stale_assets()
ORDER BY
    CASE freshness_status
        WHEN 'STALE' THEN 1
        ELSE 2
    END,
    latest_source_update DESC NULLS LAST,
    asset_code;


\echo '--- Контроль исходного набора: 181 заказ ---'

SELECT
    COUNT(*) AS orders_cnt,
    CASE
        WHEN COUNT(*) = 181 THEN 'OK'
        ELSE 'CHECK'
    END AS orders_check
FROM demo_dwh.raw_orders;


\echo '--- Структура витрин и доступные показатели ---'

-- pg_attribute используется также для MATERIALIZED VIEW.

SELECT
    c.relname AS asset_name,
    a.attnum  AS ordinal_position,
    a.attname AS column_name,
    pg_catalog.format_type(
        a.atttypid,
        a.atttypmod
    ) AS data_type
FROM pg_catalog.pg_class AS c
JOIN pg_catalog.pg_namespace AS n
    ON n.oid = c.relnamespace
JOIN pg_catalog.pg_attribute AS a
    ON a.attrelid = c.oid
WHERE n.nspname = 'demo_dwh'
  AND c.relname IN ('mv_category_kpi', 'mart_daily_revenue')
  AND a.attnum > 0
  AND NOT a.attisdropped
ORDER BY c.relname, a.attnum;


\echo '--- Сверка общей выручки: категории против дневной витрины ---'

-- Точные имена денежных столбцов витрин в описании проекта не заданы.
-- Поэтому выбираем их из системного каталога по распространённым именам.
-- Фактически выбранные столбцы выводятся в результате.
-- Если показатель не найден, результат явно помечается CHECK.
--
-- Обе витрины агрегируются независимо, без JOIN между строками.
-- Совпадение итогов подтверждает согласованность общей выручки.
-- Само по себе оно не исключает одинаковый fan-out в обеих витринах.

WITH metric_candidates (column_name, priority) AS (
    VALUES
        ('total_revenue',        1),
        ('revenue',              2),
        ('daily_revenue',        3),
        ('category_revenue',     4),
        ('revenue_amount',       5),
        ('total_paid_amount',    6),
        ('paid_amount',          7),
        ('total_amount',         8),
        ('payment_amount',       9),
        ('total_sales',         10),
        ('amount',              11)
),
metrics AS (
    SELECT DISTINCT ON (c.relname)
        c.relname::text AS asset_name,
        a.attname::text AS metric_name
    FROM pg_catalog.pg_class AS c
    JOIN pg_catalog.pg_namespace AS n
        ON n.oid = c.relnamespace
    JOIN pg_catalog.pg_attribute AS a
        ON a.attrelid = c.oid
    JOIN pg_catalog.pg_type AS t
        ON t.oid = a.atttypid
    JOIN metric_candidates AS mc
        ON mc.column_name = a.attname::text
    WHERE n.nspname = 'demo_dwh'
      AND c.relname IN ('mv_category_kpi', 'mart_daily_revenue')
      AND a.attnum > 0
      AND NOT a.attisdropped
      AND t.typcategory = 'N'
    ORDER BY c.relname, mc.priority
),
metric_names AS (
    SELECT
        MAX(metric_name) FILTER (
            WHERE asset_name = 'mv_category_kpi'
        ) AS category_metric,
        MAX(metric_name) FILTER (
            WHERE asset_name = 'mart_daily_revenue'
        ) AS daily_metric
    FROM metrics
),
totals AS (
    SELECT
        m.category_metric,
        m.daily_metric,
        (
            SELECT SUM(
                (to_jsonb(k) ->> m.category_metric)::numeric
            )
            FROM demo_dwh.mv_category_kpi AS k
        ) AS category_total,
        (
            SELECT SUM(
                (to_jsonb(d) ->> m.daily_metric)::numeric
            )
            FROM demo_dwh.mart_daily_revenue AS d
        ) AS daily_total
    FROM metric_names AS m
)
SELECT
    category_metric,
    daily_metric,
    category_total,
    daily_total,
    category_total - daily_total AS revenue_diff,
    CASE
        WHEN category_metric IS NULL OR daily_metric IS NULL
            THEN 'CHECK: не найден столбец выручки'
        WHEN category_total IS NULL OR daily_total IS NULL
            THEN 'CHECK: отсутствуют значения выручки'
        WHEN category_total = daily_total
            THEN 'OK: итоги совпадают'
        ELSE 'CHECK: расхождение итогов, возможен fan-out'
    END AS reconciliation_status
FROM totals;


\echo
\echo '======================================================================'
\echo ' 09. АУДИТ DDL-СОБЫТИЙ И БЕЗОПАСНОЕ ОБНАРУЖЕНИЕ ЦИКЛОВ'
\echo '======================================================================'

\echo '--- Последние изменения структуры базы данных ---'

SELECT
    ddl_event_id,
    event_time,
    command_tag,
    object_type,
    object_identity,
    ddl_user,
    impacted_assets,
    current_query
FROM lineage.ddl_events
ORDER BY event_time DESC, ddl_event_id DESC
LIMIT 15;


\echo '--- Поиск ALTER TABLE для stg_orders: добавление sales_channel ---'

SELECT
    ddl_event_id,
    event_time,
    command_tag,
    object_identity,
    ddl_user,
    impacted_assets,
    current_query
FROM lineage.ddl_events
WHERE command_tag = 'ALTER TABLE'
  AND (
      object_identity ILIKE '%stg_orders%'
      OR current_query ILIKE '%stg_orders%'
  )
  AND current_query ILIKE '%sales_channel%'
ORDER BY event_time DESC, ddl_event_id DESC;


\echo '--- Шаг 1. Проверяем граф до внесения изменений ---'

-- В корректном ациклическом графе ожидается 0 строк.

SELECT
    cycle_start,
    cycle_path,
    cycle_length
FROM lineage.detect_cycles()
ORDER BY cycle_length, cycle_start;


\echo '--- Шаг 2. Начинаем транзакцию и временно замыкаем цикл ---'

-- Выполнять блок BEGIN ... ROLLBACK в одном соединении.
-- Для демонстрации используем обратное ребро:
--
--   raw_payments -> stg_payments -> raw_payments
--
-- Тип преобразования берётся из существующего прямого ребра.
-- Это позволяет использовать уже зарегистрированное допустимое значение.
-- Если проект запрещает создание циклов при регистрации, обработчик
-- исключения выведет сообщение и сохранит работоспособность транзакции.

BEGIN;

DO $demo_cycle$
DECLARE
    v_transform_type text;
    v_edge_id        bigint;
BEGIN
    SELECT g.transform_type::text
      INTO v_transform_type
    FROM lineage.v_lineage_graph AS g
    WHERE g.source_asset = 'raw_payments'
      AND g.target_asset = 'stg_payments'
    ORDER BY g.edge_id
    LIMIT 1;

    IF NOT FOUND OR v_transform_type IS NULL THEN
        RAISE NOTICE
            'Прямое ребро raw_payments -> stg_payments не найдено.';
        RETURN;
    END IF;

    IF EXISTS (
        SELECT 1
        FROM lineage.v_lineage_graph AS g
        WHERE g.source_asset = 'stg_payments'
          AND g.target_asset = 'raw_payments'
    ) THEN
        RAISE NOTICE
            'Обратное ребро уже существует. Изменения не выполняются.';
        RETURN;
    END IF;

    v_edge_id := lineage.register_edge(
        'stg_payments',
        'raw_payments',
        v_transform_type,
        NULL::text,
        '/* DEMO: временное обратное ребро для detect_cycles() */'
    );

    RAISE NOTICE
        'Временное ребро зарегистрировано. edge_id = %',
        v_edge_id;

EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE
            'Регистрация ребра отклонена. SQLSTATE = %, причина = %',
            SQLSTATE,
            SQLERRM;
END;
$demo_cycle$;


\echo '--- Шаг 3. Показываем рёбра между двумя активами ---'

SELECT
    edge_id,
    source_asset,
    target_asset,
    transform_type,
    confidence
FROM lineage.v_lineage_graph
WHERE (
        source_asset = 'raw_payments'
        AND target_asset = 'stg_payments'
      )
   OR (
        source_asset = 'stg_payments'
        AND target_asset = 'raw_payments'
      )
ORDER BY edge_id;


\echo '--- Шаг 4. Запускаем detect_cycles() внутри транзакции ---'

SELECT
    cycle_start,
    cycle_path,
    cycle_length
FROM lineage.detect_cycles()
ORDER BY cycle_length, cycle_start;


\echo '--- Шаг 5. Отменяем временное изменение графа ---'

ROLLBACK;


\echo '--- Шаг 6. Контроль после ROLLBACK ---'

-- Временное ребро удалено откатом транзакции.
-- Значения последовательностей PostgreSQL при откате могут пропускаться.

SELECT
    COUNT(*) AS cycles_after_rollback,
    CASE
        WHEN COUNT(*) = 0 THEN 'OK: граф ацикличен'
        ELSE 'CHECK: в исходном графе присутствуют циклы'
    END AS graph_check
FROM lineage.detect_cycles();


\echo
\echo '======================================================================'
\echo ' 10. ПРОИЗВОДИТЕЛЬНОСТЬ: PARTITION PRUNING И EXPLAIN ANALYZE'
\echo '======================================================================'

\echo '--- Структура месячных партиций lineage.row_events ---'

-- Показываем физическое разбиение таблицы истории.

SELECT
    pt.relid::regclass AS partition_name,
    pt.level,
    pt.isleaf,
    pg_catalog.pg_get_expr(
        c.relpartbound,
        c.oid
    ) AS partition_bounds
FROM pg_catalog.pg_partition_tree(
    'lineage.row_events'::regclass
) AS pt
JOIN pg_catalog.pg_class AS c
    ON c.oid = pt.relid
ORDER BY pt.level, pt.relid::regclass::text;


\echo '--- Ключ партиционирования и состояние Partition Pruning ---'

SELECT
    pg_catalog.pg_get_partkeydef(
        'lineage.row_events'::regclass
    ) AS partition_key,
    current_setting('enable_partition_pruning') AS partition_pruning,
    current_setting('TimeZone')                 AS session_timezone;


\echo '--- EXPLAIN ANALYZE: события за декабрь 2026 года ---'

-- Используется полуоткрытый интервал [2026-12-01, 2027-01-01).
-- Границы TIMESTAMPTZ интерпретируются в часовом поясе сеанса.
-- Условия задаются непосредственно по changed_at без DATE_TRUNC,
-- приведения столбца к DATE и других функций над ключом партиционирования.
--
-- В плане демонстрируем:
--   1. Имена фактически прочитанных партиций.
--   2. Тип сканирования.
--   3. Actual Rows и Execution Time.
--   4. Buffers: shared hit / read.
--   5. Отсечение нерелевантных партиций.
--
-- При отсечении на этапе планирования остальные партиции могут
-- полностью отсутствовать в плане, без строки Subplans Removed.

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    event_id,
    changed_at,
    asset_id,
    record_pk,
    operation,
    changed_fields
FROM lineage.row_events
WHERE changed_at >= TIMESTAMPTZ '2026-12-01 00:00:00+00'
  AND changed_at <  TIMESTAMPTZ '2027-01-01 00:00:00+00';


\echo '--- Проверка физических партиций, содержащих найденные события ---'

SELECT
    tableoid::regclass AS physical_partition,
    COUNT(*)           AS events_cnt,
    MIN(changed_at)    AS first_event,
    MAX(changed_at)    AS last_event
FROM lineage.row_events
WHERE changed_at >= TIMESTAMPTZ '2026-12-01 00:00:00+00'
  AND changed_at <  TIMESTAMPTZ '2027-01-01 00:00:00+00'
GROUP BY tableoid
ORDER BY first_event;


\echo
\echo '======================================================================'
\echo ' ДЕМОНСТРАЦИЯ PGLINEAGE ЗАВЕРШЕНА'
\echo '======================================================================'
\echo ' 01. Каталог активов и мониторинг здоровья'
\echo ' 02. Граф зависимостей и интеграция с pg_depend'
\echo ' 03. Рекурсивная трассировка и Impact Analysis'
\echo ' 04. Прослеживаемость отдельных столбцов'
\echo ' 05. Автоматический аудит персональных данных'
\echo ' 06. Версионирование строк, JSONB-diff и Time Travel'
\echo ' 07. Why-provenance и Where-provenance'
\echo ' 08. Контроль свежести и согласованности витрин'
\echo ' 09. Аудит DDL, обнаружение циклов и ROLLBACK'
\echo ' 10. Партиционирование и анализ производительности'
\echo '======================================================================'
