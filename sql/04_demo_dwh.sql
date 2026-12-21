-- Демонстрационное 4-слойное аналитическое хранилище (demo_dwh)
-- Слои: RAW -> STAGING -> DDS -> MART (+ VIEW и MATERIALIZED VIEW)

SELECT set_config('lineage.suppress_ddl_trigger', 'on', false);

DROP SCHEMA IF EXISTS demo_dwh CASCADE;
CREATE SCHEMA demo_dwh;

-- ============================================================================
-- 1. Слой RAW (сырые данные из операционных источников)
-- ============================================================================
CREATE TABLE demo_dwh.raw_customers (
    customer_id    INT PRIMARY KEY,
    full_name      TEXT NOT NULL,
    email          TEXT NOT NULL,
    phone          TEXT NOT NULL,
    city           TEXT NOT NULL,
    registered_at  TIMESTAMPTZ NOT NULL
);

CREATE TABLE demo_dwh.raw_products (
    product_id    INT PRIMARY KEY,
    sku           TEXT NOT NULL UNIQUE,
    product_name  TEXT NOT NULL,
    category      TEXT NOT NULL,
    unit_price    NUMERIC(12, 2) NOT NULL CHECK (unit_price > 0)
);

CREATE TABLE demo_dwh.raw_orders (
    order_id      INT PRIMARY KEY,
    customer_id   INT NOT NULL,
    product_id    INT NOT NULL,
    quantity      INT NOT NULL CHECK (quantity > 0),
    order_status  TEXT NOT NULL,
    order_date    DATE NOT NULL
);

CREATE TABLE demo_dwh.raw_payments (
    payment_id      INT PRIMARY KEY,
    order_id        INT NOT NULL,
    amount          NUMERIC(12, 2) NOT NULL,
    currency        TEXT NOT NULL DEFAULT 'RUB',
    payment_method  TEXT NOT NULL,
    payment_status  TEXT NOT NULL,
    paid_at         TIMESTAMPTZ NOT NULL
);

-- ============================================================================
-- 2. Слой STAGING (очистка, приведение валют и маскирование PII)
-- ============================================================================
CREATE TABLE demo_dwh.stg_customers (
    customer_id    INT PRIMARY KEY,
    full_name      TEXT NOT NULL,
    email_masked   TEXT NOT NULL,
    phone_masked   TEXT NOT NULL,
    city           TEXT NOT NULL,
    registered_at  TIMESTAMPTZ NOT NULL
);

CREATE TABLE demo_dwh.stg_orders (
    order_id      INT PRIMARY KEY,
    customer_id   INT NOT NULL,
    product_id    INT NOT NULL,
    quantity      INT NOT NULL,
    order_status  TEXT NOT NULL,
    order_date    DATE NOT NULL
);

CREATE TABLE demo_dwh.stg_payments (
    payment_id      INT PRIMARY KEY,
    order_id        INT NOT NULL,
    amount_rub      NUMERIC(12, 2) NOT NULL,
    payment_method  TEXT NOT NULL,
    payment_status  TEXT NOT NULL,
    paid_at         TIMESTAMPTZ NOT NULL
);

-- ============================================================================
-- 3. Слой DDS (детальный слой фактов)
-- ============================================================================
CREATE TABLE demo_dwh.dds_order_facts (
    order_id          INT PRIMARY KEY,
    customer_id       INT NOT NULL,
    customer_city     TEXT NOT NULL,
    product_id        INT NOT NULL,
    category          TEXT NOT NULL,
    quantity          INT NOT NULL,
    gross_amount_rub  NUMERIC(12, 2) NOT NULL,
    payment_id        INT NOT NULL,
    order_date        DATE NOT NULL
);

-- ============================================================================
-- 4. Слой MART (витрина, представление и материализованное представление)
-- ============================================================================
CREATE TABLE demo_dwh.mart_daily_revenue (
    rev_key        TEXT PRIMARY KEY,
    rev_date       DATE NOT NULL,
    category       TEXT NOT NULL,
    orders_cnt     INT NOT NULL,
    units_sold     INT NOT NULL,
    total_revenue  NUMERIC(14, 2) NOT NULL,
    avg_check      NUMERIC(12, 2) NOT NULL
);

-- Представление LTV клиентов (зависимости извлекаются автоматически из pg_depend)
-- Обратите внимание: поле full_name проходит без маскирования — это специально
-- демонстрирует обнаружение утечки PII в функции lineage.trace_pii_exposure()
CREATE VIEW demo_dwh.v_customer_ltv AS
SELECT
    c.customer_id,
    c.full_name,
    c.email_masked,
    c.city,
    count(f.order_id)               AS orders_cnt,
    COALESCE(sum(f.gross_amount_rub), 0)::numeric(14, 2) AS lifetime_value_rub,
    max(f.order_date)               AS last_order_date
FROM demo_dwh.stg_customers c
LEFT JOIN demo_dwh.dds_order_facts f ON f.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name, c.email_masked, c.city;

-- Материализованное представление KPI по категориям (предварительная агрегация исключает fan-out по SKU)
CREATE MATERIALIZED VIEW demo_dwh.mv_category_kpi AS
WITH revenue AS (
    SELECT
        category,
        sum(orders_cnt)                                      AS total_orders,
        sum(units_sold)                                      AS total_units,
        sum(total_revenue)::numeric(14, 2)                   AS category_revenue,
        round(sum(total_revenue) / NULLIF(sum(orders_cnt), 0), 2) AS avg_order_check
    FROM demo_dwh.mart_daily_revenue
    GROUP BY category
),
skus AS (
    SELECT
        category,
        count(*) AS active_sku_cnt
    FROM demo_dwh.raw_products
    GROUP BY category
)
SELECT
    r.category,
    s.active_sku_cnt,
    r.total_orders,
    r.total_units,
    r.category_revenue,
    r.avg_order_check
FROM revenue r
JOIN skus s USING (category)
WITH NO DATA;

-- ============================================================================
-- 5. Включение построчного отслеживания и регистрация метаданных lineage
-- ============================================================================
SELECT lineage.enable_tracking('demo_dwh.raw_customers',      'customer_id', 'RAW',     'Сырые анкеты клиентов из CRM');
SELECT lineage.enable_tracking('demo_dwh.raw_products',       'product_id',  'RAW',     'Справочник товаров из ERP');
SELECT lineage.enable_tracking('demo_dwh.raw_orders',         'order_id',    'RAW',     'Сырые заказы интернет-магазина');
SELECT lineage.enable_tracking('demo_dwh.raw_payments',       'payment_id',  'RAW',     'Транзакции платёжного шлюза');
SELECT lineage.enable_tracking('demo_dwh.stg_customers',      'customer_id', 'STAGING', 'Очищенные клиенты с маскированными контактами');
SELECT lineage.enable_tracking('demo_dwh.stg_orders',         'order_id',    'STAGING', 'Валидированные заказы без отменённых дублей');
SELECT lineage.enable_tracking('demo_dwh.stg_payments',       'payment_id',  'STAGING', 'Успешные платежи, приведённые к RUB');
SELECT lineage.enable_tracking('demo_dwh.dds_order_facts',    'order_id',    'DDS',     'Витрина фактов оплаченных заказов');
SELECT lineage.enable_tracking('demo_dwh.mart_daily_revenue', 'rev_key',     'MART',    'Агрегированная дневная выручка по категориям');

-- Помечаем колонки с персональными данными (PII)
UPDATE lineage.asset_columns c
   SET is_pii = TRUE
  FROM lineage.assets a
 WHERE a.asset_id = c.asset_id
   AND a.asset_code = 'demo_dwh.raw_customers'
   AND c.column_name IN ('full_name', 'email', 'phone');

-- Регистрация пайплайнов
INSERT INTO lineage.pipelines (pipeline_code, pipeline_name, pipeline_type, schedule_cron, description)
VALUES
    ('ingest_raw_batch',        'Загрузка сырых данных из CRM/ERP/PSP',     'ELT',          '*/15 * * * *', 'Пакетная загрузка исходных таблиц'),
    ('etl_stg_customers',       'Очистка и маскирование клиентов',           'ETL',          '0 * * * *',    'Нормализация и маскирование email/phone'),
    ('etl_stg_orders',          'Фильтрация и валидация заказов',            'ETL',          '0 * * * *',    'Исключение отменённых заказов'),
    ('etl_stg_payments',        'Конвертация и фильтрация платежей',         'ETL',          '0 * * * *',    'Пересчёт USD/EUR в RUB по курсу'),
    ('etl_dds_order_facts',     'Сборка детального слоя фактов заказов',     'ETL',          '10 * * * *',   'Объединение заказов, клиентов, товаров и платежей'),
    ('etl_mart_daily_revenue',  'Расчёт витрины дневной выручки',            'ETL',          '20 * * * *',   'Агрегация выручки и среднего чека по дням и категориям'),
    ('refresh_mv_category_kpi', 'Обновление материализованного KPI',         'VIEW_REFRESH', '30 * * * *',   'REFRESH MATERIALIZED VIEW demo_dwh.mv_category_kpi')
ON CONFLICT (pipeline_code) DO NOTHING;

-- Регистрация связей на уровне таблиц
SELECT lineage.register_edge('demo_dwh.raw_customers',   'demo_dwh.stg_customers',      'TRANSFORM', 'etl_stg_customers',      'Маскирование email/phone, trim(city)');
SELECT lineage.register_edge('demo_dwh.raw_orders',      'demo_dwh.stg_orders',         'FILTER',    'etl_stg_orders',         'WHERE order_status <> ''cancelled''');
SELECT lineage.register_edge('demo_dwh.raw_payments',    'demo_dwh.stg_payments',       'TRANSFORM', 'etl_stg_payments',       'Конвертация валют в RUB, payment_status = ''captured''');
SELECT lineage.register_edge('demo_dwh.stg_orders',      'demo_dwh.dds_order_facts',    'JOIN',      'etl_dds_order_facts',    'JOIN stg_orders + stg_customers + raw_products + stg_payments');
SELECT lineage.register_edge('demo_dwh.stg_customers',   'demo_dwh.dds_order_facts',    'JOIN',      'etl_dds_order_facts',    'Обогащение заказа городом клиента');
SELECT lineage.register_edge('demo_dwh.raw_products',    'demo_dwh.dds_order_facts',    'JOIN',      'etl_dds_order_facts',    'Обогащение заказа категорией товара');
SELECT lineage.register_edge('demo_dwh.stg_payments',    'demo_dwh.dds_order_facts',    'JOIN',      'etl_dds_order_facts',    'Привязка подтверждённой суммы платежа');
SELECT lineage.register_edge('demo_dwh.dds_order_facts', 'demo_dwh.mart_daily_revenue', 'AGGREGATE', 'etl_mart_daily_revenue', 'GROUP BY order_date, category');

-- Регистрация связей на уровне столбцов
SELECT lineage.register_column_edge('demo_dwh.raw_customers', 'customer_id',   'demo_dwh.stg_customers', 'customer_id',   'DIRECT', 'raw_customers.customer_id');
SELECT lineage.register_column_edge('demo_dwh.raw_customers', 'full_name',     'demo_dwh.stg_customers', 'full_name',     'DIRECT', 'trim(full_name)');
SELECT lineage.register_column_edge('demo_dwh.raw_customers', 'email',         'demo_dwh.stg_customers', 'email_masked',  'MASK',   'regexp_replace(email, ''(^.).*(@.*$)'', ''\1***\2'')');
SELECT lineage.register_column_edge('demo_dwh.raw_customers', 'phone',         'demo_dwh.stg_customers', 'phone_masked',  'MASK',   'left(phone, 5) || ''***'' || right(phone, 2)');
SELECT lineage.register_column_edge('demo_dwh.raw_customers', 'city',          'demo_dwh.stg_customers', 'city',          'DIRECT', 'trim(city)');
SELECT lineage.register_column_edge('demo_dwh.raw_customers', 'registered_at', 'demo_dwh.stg_customers', 'registered_at', 'DIRECT', 'registered_at');

SELECT lineage.register_column_edge('demo_dwh.raw_orders', 'order_id',     'demo_dwh.stg_orders', 'order_id',     'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_orders', 'customer_id',  'demo_dwh.stg_orders', 'customer_id',  'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_orders', 'product_id',   'demo_dwh.stg_orders', 'product_id',   'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_orders', 'quantity',     'demo_dwh.stg_orders', 'quantity',     'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_orders', 'order_status', 'demo_dwh.stg_orders', 'order_status', 'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_orders', 'order_date',   'demo_dwh.stg_orders', 'order_date',   'DIRECT');

SELECT lineage.register_column_edge('demo_dwh.raw_payments', 'payment_id',     'demo_dwh.stg_payments', 'payment_id',     'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_payments', 'order_id',       'demo_dwh.stg_payments', 'order_id',       'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_payments', 'amount',         'demo_dwh.stg_payments', 'amount_rub',     'EXPRESSION', 'amount * fx_rate(currency)');
SELECT lineage.register_column_edge('demo_dwh.raw_payments', 'currency',       'demo_dwh.stg_payments', 'amount_rub',     'LOOKUP',     'CASE currency WHEN ''USD'' THEN 92.5 WHEN ''EUR'' THEN 100.0 ELSE 1.0 END');
SELECT lineage.register_column_edge('demo_dwh.raw_payments', 'payment_method', 'demo_dwh.stg_payments', 'payment_method', 'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_payments', 'payment_status', 'demo_dwh.stg_payments', 'payment_status', 'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_payments', 'paid_at',        'demo_dwh.stg_payments', 'paid_at',        'DIRECT');

SELECT lineage.register_column_edge('demo_dwh.stg_orders',    'order_id',    'demo_dwh.dds_order_facts', 'order_id',         'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.stg_orders',    'customer_id', 'demo_dwh.dds_order_facts', 'customer_id',      'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.stg_customers', 'city',        'demo_dwh.dds_order_facts', 'customer_city',    'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.stg_orders',    'product_id',  'demo_dwh.dds_order_facts', 'product_id',       'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.raw_products',  'category',    'demo_dwh.dds_order_facts', 'category',         'LOOKUP');
SELECT lineage.register_column_edge('demo_dwh.stg_orders',    'quantity',    'demo_dwh.dds_order_facts', 'quantity',         'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.stg_payments',  'amount_rub',  'demo_dwh.dds_order_facts', 'gross_amount_rub', 'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.stg_payments',  'payment_id',  'demo_dwh.dds_order_facts', 'payment_id',       'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.stg_orders',    'order_date',  'demo_dwh.dds_order_facts', 'order_date',       'DIRECT');

SELECT lineage.register_column_edge('demo_dwh.dds_order_facts', 'order_date',       'demo_dwh.mart_daily_revenue', 'rev_date',      'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.dds_order_facts', 'category',         'demo_dwh.mart_daily_revenue', 'category',      'DIRECT');
SELECT lineage.register_column_edge('demo_dwh.dds_order_facts', 'order_id',         'demo_dwh.mart_daily_revenue', 'orders_cnt',    'AGGREGATE', 'COUNT(order_id)');
SELECT lineage.register_column_edge('demo_dwh.dds_order_facts', 'quantity',         'demo_dwh.mart_daily_revenue', 'units_sold',    'AGGREGATE', 'SUM(quantity)');
SELECT lineage.register_column_edge('demo_dwh.dds_order_facts', 'gross_amount_rub', 'demo_dwh.mart_daily_revenue', 'total_revenue', 'AGGREGATE', 'SUM(gross_amount_rub)');
SELECT lineage.register_column_edge('demo_dwh.dds_order_facts', 'gross_amount_rub', 'demo_dwh.mart_daily_revenue', 'avg_check',     'AGGREGATE', 'AVG(gross_amount_rub)');

-- Автоматическое подхватывание VIEW и MATERIALIZED VIEW из системного каталога PostgreSQL
SELECT * FROM lineage.sync_catalog_lineage('demo_dwh');

-- Привязываем пайплайн обновления к материализованному представлению
UPDATE lineage.edges e
   SET pipeline_id = (SELECT pipeline_id FROM lineage.pipelines WHERE pipeline_code = 'refresh_mv_category_kpi')
  FROM lineage.assets ta
 WHERE ta.asset_id = e.target_asset_id
   AND ta.asset_code = 'demo_dwh.mv_category_kpi';

-- ============================================================================
-- 6. ETL-процедуры с автоматическим сбором row-level provenance
-- ============================================================================
CREATE OR REPLACE PROCEDURE demo_dwh.run_etl_staging()
LANGUAGE plpgsql
AS $$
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
$$;

CREATE OR REPLACE PROCEDURE demo_dwh.run_etl_dds_and_mart()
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

-- ============================================================================
-- 7. Комплексный демонстрационный сценарий (данные + инцидент + DDL-аудит)
-- ============================================================================
CREATE OR REPLACE PROCEDURE demo_dwh.run_demo_scenario()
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

SELECT set_config('lineage.suppress_ddl_trigger', 'off', false);
