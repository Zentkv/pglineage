import os
import time
import pytest

from pglineage.config import DBConfig
from pglineage.db import fetch_all, fetch_one, get_connection, init_database
from pglineage.service import LineageService
from pglineage.sql_parser import parse_sql_lineage
from pglineage.web.app import create_app


@pytest.fixture(scope="module")
def db_cfg() -> DBConfig:
    return DBConfig(
        host=os.getenv("PGHOST", "127.0.0.1"),
        port=int(os.getenv("PGPORT", "5439")),
        dbname=os.getenv("PGDATABASE", "pglineage_db"),
        user=os.getenv("PGUSER", "postgres"),
        password=os.getenv("PGPASSWORD", ""),
    )


@pytest.fixture(scope="module")
def initialized_db(db_cfg):
    init_database(include_demo=True, cfg=db_cfg)
    return LineageService(cfg=db_cfg)


def test_demo_summary_counts(initialized_db: LineageService):
    s = initialized_db.get_summary()
    assert s["assets_cnt"] == 11
    assert s["edges_cnt"] >= 12
    assert s["column_edges_cnt"] >= 40
    assert s["row_events_cnt"] > 500
    assert s["row_derivations_cnt"] > 1000
    assert s["ddl_events_cnt"] >= 1
    assert s["cycles_cnt"] == 0
    assert s["stale_cnt"] >= 1
    assert s["pii_exposed_cnt"] >= 2


def test_upstream_and_downstream_traversal(initialized_db: LineageService):
    up = initialized_db.trace_upstream("demo_dwh.mv_category_kpi")
    up_codes = {r["asset_code"] for r in up}
    assert "demo_dwh.raw_orders" in up_codes
    assert "demo_dwh.raw_payments" in up_codes
    assert "demo_dwh.raw_customers" in up_codes
    assert "demo_dwh.dds_order_facts" in up_codes

    down = initialized_db.trace_downstream("demo_dwh.raw_payments")
    down_codes = {r["asset_code"] for r in down}
    assert "demo_dwh.stg_payments" in down_codes
    assert "demo_dwh.dds_order_facts" in down_codes
    assert "demo_dwh.mart_daily_revenue" in down_codes
    assert "demo_dwh.mv_category_kpi" in down_codes


def test_column_lineage_and_pii_audit(initialized_db: LineageService):
    col_trace = initialized_db.trace_column("demo_dwh.raw_payments", "amount", "DOWNSTREAM")
    targets = {(r["asset_code"], r["column_name"]) for r in col_trace}
    assert ("demo_dwh.stg_payments", "amount_rub") in targets
    assert ("demo_dwh.dds_order_facts", "gross_amount_rub") in targets
    assert ("demo_dwh.mart_daily_revenue", "total_revenue") in targets

    pii = initialized_db.get_pii_exposure()
    statuses = {(r["source_column"], r["target_asset"], r["target_column"]): r["exposure_status"] for r in pii}
    assert statuses[("email", "demo_dwh.stg_customers", "email_masked")] == "MASKED"
    assert statuses[("full_name", "demo_dwh.v_customer_ltv", "full_name")] == "EXPOSED"


def test_row_history_diff_and_time_travel(initialized_db: LineageService):
    hist = initialized_db.get_row_history("demo_dwh.raw_payments", "10")
    assert len(hist) == 3
    assert [h["operation"] for h in hist] == ["I", "U", "U"]
    assert "amount" in hist[1]["changed_fields"]
    v1_amount = hist[0]["new_data"]["amount"]
    v2_amount = hist[1]["new_data"]["amount"]
    assert round(float(v2_amount) - float(v1_amount), 2) == 1500.00

    tt_v1 = initialized_db.reconstruct_row_at("demo_dwh.raw_payments", "10", hist[0]["changed_at"])
    tt_v2 = initialized_db.reconstruct_row_at("demo_dwh.raw_payments", "10", hist[1]["changed_at"])
    assert float(tt_v1["state"]["amount"]) == float(v1_amount)
    assert float(tt_v2["state"]["amount"]) == float(v2_amount)


def test_row_provenance_deduplication(initialized_db: LineageService):
    prov = initialized_db.get_row_provenance("demo_dwh.dds_order_facts", "10")
    assert len(prov) == 7
    depth1_sources = {r["source_asset"] for r in prov if r["depth"] == 1}
    assert depth1_sources == {
        "demo_dwh.stg_orders",
        "demo_dwh.stg_payments",
        "demo_dwh.stg_customers",
        "demo_dwh.raw_products",
    }
    depth2_sources = {r["source_asset"] for r in prov if r["depth"] == 2}
    assert depth2_sources == {
        "demo_dwh.raw_orders",
        "demo_dwh.raw_payments",
        "demo_dwh.raw_customers",
    }


def test_mv_category_kpi_no_fanout(initialized_db: LineageService, db_cfg: DBConfig):
    mv_sum = fetch_one("SELECT sum(total_orders) AS ord, sum(category_revenue) AS rev FROM demo_dwh.mv_category_kpi", cfg=db_cfg)
    mart_sum = fetch_one("SELECT sum(orders_cnt) AS ord, sum(total_revenue) AS rev FROM demo_dwh.mart_daily_revenue", cfg=db_cfg)
    assert mv_sum["ord"] == mart_sum["ord"]
    assert mv_sum["rev"] == mart_sum["rev"]


def test_noop_update_skipped_and_truncate_invalidates_time_travel(initialized_db: LineageService, db_cfg: DBConfig):
    with get_connection(db_cfg) as conn:
        with conn.cursor() as cur:
            cur.execute("DROP TABLE IF EXISTS demo_dwh.tmp_test_audit;")
            cur.execute("CREATE TABLE demo_dwh.tmp_test_audit (id INT PRIMARY KEY, val TEXT);")
            cur.execute("SELECT lineage.enable_tracking('demo_dwh.tmp_test_audit', 'id', 'RAW');")
            cur.execute("INSERT INTO demo_dwh.tmp_test_audit VALUES (1, 'alpha');")
            # Фиктивный UPDATE не должен писать событие
            cur.execute("UPDATE demo_dwh.tmp_test_audit SET val = 'alpha' WHERE id = 1;")
            cur.execute("SELECT count(*) FROM lineage.trace_row_history('demo_dwh.tmp_test_audit', '1');")
            assert cur.fetchone()[0] == 1

            # Смена PK должна помечать старый ключ как исчезнувший при реконструкции
            cur.execute("SELECT pg_sleep(0.02);")
            cur.execute("UPDATE demo_dwh.tmp_test_audit SET id = 2 WHERE id = 1;")
            cur.execute("SELECT lineage.reconstruct_row_at('demo_dwh.tmp_test_audit', '1', clock_timestamp());")
            assert cur.fetchone()[0] is None
            cur.execute("SELECT lineage.reconstruct_row_at('demo_dwh.tmp_test_audit', '2', clock_timestamp());")
            assert cur.fetchone()[0]["val"] == "alpha"

            # TRUNCATE должен аннулировать состояние записи #2
            cur.execute("SELECT pg_sleep(0.02);")
            cur.execute("TRUNCATE TABLE demo_dwh.tmp_test_audit;")
            cur.execute("SELECT lineage.reconstruct_row_at('demo_dwh.tmp_test_audit', '2', clock_timestamp());")
            assert cur.fetchone()[0] is None

            cur.execute("DROP TABLE demo_dwh.tmp_test_audit;")


def test_column_rename_preserves_pii_flag(initialized_db: LineageService, db_cfg: DBConfig):
    with get_connection(db_cfg) as conn:
        with conn.cursor() as cur:
            cur.execute("DROP TABLE IF EXISTS demo_dwh.tmp_rename_test;")
            cur.execute("CREATE TABLE demo_dwh.tmp_rename_test (id INT PRIMARY KEY, secret_email TEXT);")
            cur.execute("SELECT lineage.enable_tracking('demo_dwh.tmp_rename_test', 'id', 'RAW');")
            cur.execute(
                """
                UPDATE lineage.asset_columns c SET is_pii = TRUE
                FROM lineage.assets a
                WHERE a.asset_id = c.asset_id
                  AND a.asset_code = 'demo_dwh.tmp_rename_test'
                  AND c.column_name = 'secret_email';
                """
            )
            cur.execute("ALTER TABLE demo_dwh.tmp_rename_test RENAME COLUMN secret_email TO contact_email;")
            cur.execute(
                """
                SELECT c.column_name, c.is_pii
                FROM lineage.asset_columns c
                JOIN lineage.assets a ON a.asset_id = c.asset_id
                WHERE a.asset_code = 'demo_dwh.tmp_rename_test' AND c.column_name = 'contact_email';
                """
            )
            row = cur.fetchone()
            assert row is not None and row[1] is True
            cur.execute("DROP TABLE demo_dwh.tmp_rename_test;")


def test_cycle_detection(initialized_db: LineageService, db_cfg: DBConfig):
    with get_connection(db_cfg) as conn:
        with conn.cursor() as cur:
            cur.execute("SELECT lineage.register_edge('demo_dwh.mart_daily_revenue', 'demo_dwh.raw_orders', 'COPY', NULL, 'test cycle');")
            cur.execute("SELECT count(*) FROM lineage.detect_cycles();")
            assert cur.fetchone()[0] >= 1
            conn.rollback()


def test_sql_parser_with_cte_and_rules():
    sql = """
    -- тестовый расчёт
    CREATE VIEW demo_dwh.v_test_parsed AS
    WITH clean AS (
        SELECT c.customer_id,
               regexp_replace(c.email, '(^.).*(@.*$)', '\\1***\\2') AS masked_mail,
               p.amount::numeric(12,2) AS amt
        FROM demo_dwh.raw_customers c
        JOIN demo_dwh.raw_payments p ON p.order_id = c.customer_id
    )
    SELECT clean.customer_id,
           clean.masked_mail,
           SUM(clean.amt) AS total_amt
    FROM clean
    GROUP BY clean.customer_id, clean.masked_mail;
    """
    parsed = parse_sql_lineage(sql)
    assert len(parsed) == 1
    st = parsed[0]
    assert st.target_table == "demo_dwh.v_test_parsed"
    assert st.transform_type == "VIEW"
    assert set(st.source_tables) == {"demo_dwh.raw_customers", "demo_dwh.raw_payments"}
    assert st.ctes == ["clean"]
    col_map = {(m.source_table, m.source_column, m.target_column): m.transform_rule for m in st.column_mappings}
    assert ("demo_dwh.raw_customers", "email", "masked_mail") in col_map
    assert col_map[("demo_dwh.raw_payments", "amount", "total_amt")] == "AGGREGATE"


def test_flask_rest_api(initialized_db: LineageService, db_cfg: DBConfig):
    app = create_app(cfg=db_cfg)
    client = app.test_client()

    assert client.get("/").status_code == 200
    assert client.get("/api/summary").get_json()["assets_cnt"] >= 11
    assert len(client.get("/api/graph").get_json()["nodes"]) >= 11
    assert client.get("/api/assets/demo_dwh.dds_order_facts").status_code == 200
    assert client.get("/api/assets/demo_dwh.missing_table").status_code == 404
    assert len(client.get("/api/pii").get_json()) >= 5
    assert len(client.get("/api/runs").get_json()) >= 5
    assert len(client.get("/api/ddl-events").get_json()) >= 1

    r = client.post("/api/parse-sql", json={
        "sql": "CREATE VIEW demo_dwh.v_quick AS SELECT o.order_id, o.quantity FROM demo_dwh.stg_orders o;",
        "register": False,
    })
    assert r.status_code == 200
    assert r.get_json()["statements"][0]["target_table"] == "demo_dwh.v_quick"

    # Проверка строгой валидации входных параметров (из ревью)
    assert client.post("/api/parse-sql", json={"sql": "SELECT 1", "register": "false"}).status_code == 400
    assert client.get("/api/runs?limit=-5").status_code == 400
    assert client.get("/api/row/time-travel?asset=demo_dwh.raw_payments&pk=10&as_of=bad-ts").status_code == 400
