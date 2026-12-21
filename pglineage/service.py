from __future__ import annotations

from datetime import datetime
from typing import Any, Optional

from .config import DBConfig
from .db import fetch_all, fetch_one, get_connection
from .sql_parser import parse_sql_lineage


def _serialize_value(val: Any) -> Any:
    if isinstance(val, datetime):
        return val.isoformat()
    if isinstance(val, list):
        return [_serialize_value(v) for v in val]
    if isinstance(val, dict):
        return {k: _serialize_value(v) for k, v in val.items()}
    return val


def _serialize_rows(rows: list[dict]) -> list[dict]:
    return [{k: _serialize_value(v) for k, v in r.items()} for r in rows]


class LineageService:
    """Сервисный слой над функциями и представлениями схемы lineage в PostgreSQL."""

    def __init__(self, cfg: Optional[DBConfig] = None):
        self.cfg = cfg

    def get_summary(self) -> dict:
        row = fetch_one(
            """
            SELECT
                (SELECT count(*) FROM lineage.assets WHERE is_active) AS assets_cnt,
                (SELECT count(*) FROM lineage.asset_columns) AS columns_cnt,
                (SELECT count(*) FROM lineage.asset_columns WHERE is_pii) AS pii_columns_cnt,
                (SELECT count(*) FROM lineage.edges WHERE is_active) AS edges_cnt,
                (SELECT count(*) FROM lineage.column_edges) AS column_edges_cnt,
                (SELECT count(*) FROM lineage.pipelines) AS pipelines_cnt,
                (SELECT count(*) FROM lineage.pipeline_runs) AS runs_cnt,
                (SELECT count(*) FROM lineage.row_events) AS row_events_cnt,
                (SELECT count(*) FROM lineage.row_derivations) AS row_derivations_cnt,
                (SELECT count(*) FROM lineage.ddl_events) AS ddl_events_cnt,
                (SELECT count(*) FROM lineage.find_stale_assets() WHERE freshness_status = 'STALE') AS stale_cnt,
                (SELECT count(*) FROM lineage.trace_pii_exposure() WHERE exposure_status = 'EXPOSED') AS pii_exposed_cnt,
                (SELECT count(*) FROM lineage.detect_cycles()) AS cycles_cnt
            """,
            cfg=self.cfg,
        )
        return dict(row or {})

    def get_graph(self) -> dict:
        nodes = fetch_all(
            """
            SELECT
                a.asset_id,
                a.asset_code,
                a.schema_name,
                a.object_name,
                a.asset_type,
                a.layer,
                a.description,
                h.freshness_status,
                h.last_target_update,
                h.latest_source_update,
                h.stale_sources,
                h.columns_cnt,
                h.pii_columns_cnt,
                h.row_events_cnt
            FROM lineage.assets a
            LEFT JOIN lineage.v_asset_health h ON h.asset_code = a.asset_code
            WHERE a.is_active
            ORDER BY
                CASE a.layer WHEN 'EXTERNAL' THEN 0 WHEN 'RAW' THEN 1 WHEN 'STAGING' THEN 2 WHEN 'DDS' THEN 3 WHEN 'MART' THEN 4 ELSE 5 END,
                a.asset_code
            """,
            cfg=self.cfg,
        )
        edges = fetch_all(
            """
            SELECT
                e.edge_id,
                sa.asset_code AS source,
                ta.asset_code AS target,
                e.transform_type,
                e.confidence,
                e.sql_expression,
                p.pipeline_code,
                (SELECT count(*) FROM lineage.column_edges ce WHERE ce.edge_id = e.edge_id) AS column_edges_cnt
            FROM lineage.edges e
            JOIN lineage.assets sa ON sa.asset_id = e.source_asset_id AND sa.is_active
            JOIN lineage.assets ta ON ta.asset_id = e.target_asset_id AND ta.is_active
            LEFT JOIN lineage.pipelines p ON p.pipeline_id = e.pipeline_id
            WHERE e.is_active
            ORDER BY e.edge_id
            """,
            cfg=self.cfg,
        )
        return {"nodes": _serialize_rows(nodes), "edges": _serialize_rows(edges)}

    def get_asset_details(self, asset_code: str) -> Optional[dict]:
        asset = fetch_one(
            """
            SELECT a.*, h.freshness_status, h.last_target_update, h.latest_source_update,
                   h.stale_sources, h.row_events_cnt
            FROM lineage.assets a
            LEFT JOIN lineage.v_asset_health h ON h.asset_code = a.asset_code
            WHERE a.asset_code = %s
            """,
            (asset_code,),
            cfg=self.cfg,
        )
        if not asset:
            return None

        columns = fetch_all(
            """
            SELECT column_id, column_name, data_type, ordinal_position, is_nullable, is_pii, description
            FROM lineage.asset_columns
            WHERE asset_id = %s
            ORDER BY ordinal_position
            """,
            (asset["asset_id"],),
            cfg=self.cfg,
        )
        upstream = fetch_all("SELECT * FROM lineage.trace_upstream(%s, 10)", (asset_code,), cfg=self.cfg)
        downstream = fetch_all("SELECT * FROM lineage.trace_downstream(%s, 10)", (asset_code,), cfg=self.cfg)
        sample_pks = fetch_all(
            """
            SELECT record_pk, count(*) AS versions_cnt, max(changed_at) AS last_changed
            FROM lineage.row_events
            WHERE asset_id = %s AND record_pk <> '*'
            GROUP BY record_pk
            ORDER BY versions_cnt DESC, last_changed DESC
            LIMIT 12
            """,
            (asset["asset_id"],),
            cfg=self.cfg,
        )

        return {
            "asset": _serialize_rows([asset])[0],
            "columns": _serialize_rows(columns),
            "upstream": _serialize_rows(upstream),
            "downstream": _serialize_rows(downstream),
            "sample_pks": _serialize_rows(sample_pks),
        }

    def trace_upstream(self, asset_code: str, max_depth: int = 10) -> list[dict]:
        return _serialize_rows(
            fetch_all("SELECT * FROM lineage.trace_upstream(%s, %s)", (asset_code, max_depth), cfg=self.cfg)
        )

    def trace_downstream(self, asset_code: str, max_depth: int = 10) -> list[dict]:
        return _serialize_rows(
            fetch_all("SELECT * FROM lineage.trace_downstream(%s, %s)", (asset_code, max_depth), cfg=self.cfg)
        )

    def trace_column(self, asset_code: str, column_name: str, direction: str = "BOTH") -> list[dict]:
        return _serialize_rows(
            fetch_all(
                "SELECT * FROM lineage.trace_column_lineage(%s, %s, %s, 10)",
                (asset_code, column_name, direction),
                cfg=self.cfg,
            )
        )

    def get_pii_exposure(self) -> list[dict]:
        return _serialize_rows(fetch_all("SELECT * FROM lineage.trace_pii_exposure()", cfg=self.cfg))

    def get_stale_assets(self) -> list[dict]:
        return _serialize_rows(fetch_all("SELECT * FROM lineage.find_stale_assets()", cfg=self.cfg))

    def detect_cycles(self) -> list[dict]:
        return _serialize_rows(fetch_all("SELECT * FROM lineage.detect_cycles()", cfg=self.cfg))

    def get_row_history(self, asset_code: str, record_pk: str) -> list[dict]:
        return _serialize_rows(
            fetch_all("SELECT * FROM lineage.trace_row_history(%s, %s)", (asset_code, record_pk), cfg=self.cfg)
        )

    def get_row_provenance(self, asset_code: str, record_pk: str, max_depth: int = 10) -> list[dict]:
        return _serialize_rows(
            fetch_all(
                "SELECT * FROM lineage.trace_row_provenance(%s, %s, %s)",
                (asset_code, record_pk, max_depth),
                cfg=self.cfg,
            )
        )

    def reconstruct_row_at(self, asset_code: str, record_pk: str, as_of: str) -> dict:
        row = fetch_one(
            "SELECT lineage.reconstruct_row_at(%s, %s, %s::timestamptz) AS row_state",
            (asset_code, record_pk, as_of),
            cfg=self.cfg,
        )
        return {"asset_code": asset_code, "record_pk": record_pk, "as_of": as_of, "state": row["row_state"] if row else None}

    def get_recent_runs(self, limit: int = 30) -> list[dict]:
        return _serialize_rows(
            fetch_all("SELECT * FROM lineage.v_recent_runs LIMIT %s", (limit,), cfg=self.cfg)
        )

    def get_ddl_events(self, limit: int = 30) -> list[dict]:
        return _serialize_rows(
            fetch_all(
                """
                SELECT ddl_event_id, event_time, command_tag, object_type, schema_name,
                       object_identity, ddl_user, txid, impacted_assets, current_query
                FROM lineage.ddl_events
                ORDER BY event_time DESC, ddl_event_id DESC
                LIMIT %s
                """,
                (limit,),
                cfg=self.cfg,
            )
        )

    def sync_catalog(self, schema_name: str = "demo_dwh") -> list[dict]:
        return _serialize_rows(
            fetch_all("SELECT * FROM lineage.sync_catalog_lineage(%s)", (schema_name,), cfg=self.cfg)
        )

    def analyze_sql(self, sql_text: str, default_schema: str = "demo_dwh", register: bool = False) -> dict:
        parsed_list = parse_sql_lineage(sql_text, default_schema=default_schema)
        results = []
        registered_edges = 0
        registered_col_edges = 0

        for item in parsed_list:
            results.append({
                "statement_type": item.statement_type,
                "target_table": item.target_table,
                "transform_type": item.transform_type,
                "source_tables": item.source_tables,
                "ctes": item.ctes,
                "column_mappings": [
                    {
                        "source_table": cm.source_table,
                        "source_column": cm.source_column,
                        "target_column": cm.target_column,
                        "transform_rule": cm.transform_rule,
                        "expression_sql": cm.expression_sql,
                    }
                    for cm in item.column_mappings
                ],
            })

        # Регистрация всех инструкций выполняется атомарно в одной транзакции
        if register and parsed_list:
            with get_connection(self.cfg) as conn:
                with conn.cursor() as cur:
                    for item in parsed_list:
                        if not item.target_table:
                            continue
                        tgt_schema, tgt_obj = _split_qualified(item.target_table, default_schema)
                        tgt_type = "MATVIEW" if item.transform_type == "MATVIEW" else (
                            "VIEW" if item.transform_type == "VIEW" else "TABLE"
                        )
                        tgt_layer = _infer_layer(tgt_obj)
                        cur.execute(
                            "SELECT lineage.register_asset(%s, %s, %s, %s, %s, %s)",
                            (item.target_table, tgt_schema, tgt_obj, tgt_type, tgt_layer, "Зарегистрировано SQL-парсером"),
                        )

                        for src in item.source_tables:
                            if src == item.target_table:
                                continue
                            src_schema, src_obj = _split_qualified(src, default_schema)
                            cur.execute(
                                "SELECT lineage.register_asset(%s, %s, %s, 'TABLE', %s)",
                                (src, src_schema, src_obj, _infer_layer(src_obj)),
                            )
                            cur.execute(
                                "SELECT lineage.register_edge(%s, %s, %s, NULL, %s, 'PARSED')",
                                (src, item.target_table, item.transform_type, sql_text.strip()[:2000]),
                            )
                            registered_edges += 1

                        for cm in item.column_mappings:
                            if cm.source_table == item.target_table:
                                continue
                            cur.execute(
                                """
                                INSERT INTO lineage.asset_columns (asset_id, column_name, data_type, ordinal_position)
                                SELECT asset_id, %s, 'text', COALESCE((SELECT max(ordinal_position) + 1 FROM lineage.asset_columns WHERE asset_id = a.asset_id), 1)
                                FROM lineage.assets a WHERE a.asset_code = %s
                                ON CONFLICT (asset_id, column_name) DO NOTHING
                                """,
                                (cm.source_column, cm.source_table),
                            )
                            cur.execute(
                                """
                                INSERT INTO lineage.asset_columns (asset_id, column_name, data_type, ordinal_position)
                                SELECT asset_id, %s, 'text', COALESCE((SELECT max(ordinal_position) + 1 FROM lineage.asset_columns WHERE asset_id = a.asset_id), 1)
                                FROM lineage.assets a WHERE a.asset_code = %s
                                ON CONFLICT (asset_id, column_name) DO NOTHING
                                """,
                                (cm.target_column, item.target_table),
                            )
                            cur.execute(
                                "SELECT lineage.register_column_edge(%s, %s, %s, %s, %s, %s)",
                                (
                                    cm.source_table,
                                    cm.source_column,
                                    item.target_table,
                                    cm.target_column,
                                    cm.transform_rule,
                                    cm.expression_sql,
                                ),
                            )
                            registered_col_edges += 1

        return {
            "statements": results,
            "registered": register,
            "registered_edges": registered_edges,
            "registered_column_edges": registered_col_edges,
        }


def _split_qualified(name: str, default_schema: str) -> tuple[str, str]:
    if "." in name:
        schema, obj = name.split(".", 1)
        return schema.strip('"'), obj.strip('"')
    return default_schema, name.strip('"')


def _infer_layer(object_name: str) -> str:
    low = object_name.lower()
    if low.startswith("raw_"):
        return "RAW"
    if low.startswith("stg_"):
        return "STAGING"
    if low.startswith("dds_"):
        return "DDS"
    return "MART"
