from __future__ import annotations

from typing import Optional
from flask import Flask, jsonify, render_template, request
import psycopg2

from ..config import DBConfig
from ..service import LineageService


def _parse_int_param(name: str, default: int, min_val: int, max_val: int) -> tuple[Optional[int], Optional[str]]:
    raw = request.args.get(name)
    if raw is None or raw == "":
        return default, None
    try:
        val = int(raw)
    except ValueError:
        return None, f"Параметр {name} должен быть целым числом"
    if val < min_val or val > max_val:
        return None, f"Параметр {name} должен быть в диапазоне [{min_val}; {max_val}]"
    return val, None


def create_app(cfg: Optional[DBConfig] = None) -> Flask:
    app = Flask(__name__, template_folder="templates", static_folder="static")
    app.config["JSON_AS_ASCII"] = False
    svc = LineageService(cfg=cfg)

    @app.get("/")
    def index():
        return render_template("index.html")

    @app.get("/api/summary")
    def api_summary():
        return jsonify(svc.get_summary())

    @app.get("/api/graph")
    def api_graph():
        return jsonify(svc.get_graph())

    @app.get("/api/assets/<path:asset_code>")
    def api_asset_detail(asset_code: str):
        detail = svc.get_asset_details(asset_code)
        if detail is None:
            return jsonify({"error": f"Актив {asset_code} не найден"}), 404
        return jsonify(detail)

    @app.get("/api/trace/upstream/<path:asset_code>")
    def api_upstream(asset_code: str):
        depth, err = _parse_int_param("depth", 10, 1, 20)
        if err:
            return jsonify({"error": err}), 400
        return jsonify(svc.trace_upstream(asset_code, max_depth=depth))

    @app.get("/api/trace/downstream/<path:asset_code>")
    def api_downstream(asset_code: str):
        depth, err = _parse_int_param("depth", 10, 1, 20)
        if err:
            return jsonify({"error": err}), 400
        return jsonify(svc.trace_downstream(asset_code, max_depth=depth))

    @app.get("/api/trace/column")
    def api_column_lineage():
        asset = request.args.get("asset", "").strip()
        column = request.args.get("column", "").strip()
        direction = request.args.get("direction", "BOTH").upper()
        if not asset or not column:
            return jsonify({"error": "Необходимо указать параметры asset и column"}), 400
        if direction not in {"UPSTREAM", "DOWNSTREAM", "BOTH"}:
            return jsonify({"error": "direction должен быть UPSTREAM, DOWNSTREAM или BOTH"}), 400
        return jsonify(svc.trace_column(asset, column, direction=direction))

    @app.get("/api/pii")
    def api_pii():
        return jsonify(svc.get_pii_exposure())

    @app.get("/api/stale")
    def api_stale():
        return jsonify(svc.get_stale_assets())

    @app.get("/api/cycles")
    def api_cycles():
        return jsonify(svc.detect_cycles())

    @app.get("/api/row/history")
    def api_row_history():
        asset = request.args.get("asset", "").strip()
        pk = request.args.get("pk", "").strip()
        if not asset or not pk:
            return jsonify({"error": "Необходимо указать параметры asset и pk"}), 400
        return jsonify(svc.get_row_history(asset, pk))

    @app.get("/api/row/provenance")
    def api_row_provenance():
        asset = request.args.get("asset", "").strip()
        pk = request.args.get("pk", "").strip()
        if not asset or not pk:
            return jsonify({"error": "Необходимо указать параметры asset и pk"}), 400
        return jsonify(svc.get_row_provenance(asset, pk))

    @app.get("/api/row/time-travel")
    def api_time_travel():
        asset = request.args.get("asset", "").strip()
        pk = request.args.get("pk", "").strip()
        as_of = request.args.get("as_of", "").strip()
        if not asset or not pk or not as_of:
            return jsonify({"error": "Необходимо указать параметры asset, pk и as_of"}), 400
        try:
            return jsonify(svc.reconstruct_row_at(asset, pk, as_of))
        except psycopg2.DataError:
            return jsonify({"error": "Некорректный формат метки времени as_of (ожидается ISO 8601 TIMESTAMPTZ)"}), 400
        except psycopg2.OperationalError:
            return jsonify({"error": "Ошибка подключения к PostgreSQL"}), 503

    @app.get("/api/runs")
    def api_runs():
        limit, err = _parse_int_param("limit", 30, 1, 200)
        if err:
            return jsonify({"error": err}), 400
        return jsonify(svc.get_recent_runs(limit=limit))

    @app.get("/api/ddl-events")
    def api_ddl_events():
        limit, err = _parse_int_param("limit", 30, 1, 200)
        if err:
            return jsonify({"error": err}), 400
        return jsonify(svc.get_ddl_events(limit=limit))

    @app.post("/api/sync-catalog")
    def api_sync_catalog():
        body = request.get_json(silent=True)
        if body is None:
            body = {}
        if not isinstance(body, dict):
            return jsonify({"error": "Ожидается JSON-объект"}), 400
        schema = body.get("schema", "demo_dwh")
        if not isinstance(schema, str) or not schema.strip():
            return jsonify({"error": "Поле schema должно быть непустой строкой"}), 400
        return jsonify(svc.sync_catalog(schema_name=schema.strip()))

    @app.post("/api/parse-sql")
    def api_parse_sql():
        body = request.get_json(silent=True)
        if not isinstance(body, dict):
            return jsonify({"error": "Ожидается JSON-объект с полем sql"}), 400
        raw_sql = body.get("sql")
        if not isinstance(raw_sql, str) or not raw_sql.strip():
            return jsonify({"error": "Поле sql должно быть непустой строкой"}), 400
        schema = body.get("default_schema", "demo_dwh")
        if not isinstance(schema, str) or not schema.strip():
            return jsonify({"error": "Поле default_schema должно быть строкой"}), 400
        register = body.get("register", False)
        if not isinstance(register, bool):
            return jsonify({"error": "Поле register должно иметь булев тип (true/false)"}), 400
        try:
            return jsonify(svc.analyze_sql(raw_sql.strip(), default_schema=schema.strip(), register=register))
        except psycopg2.OperationalError:
            return jsonify({"error": "Ошибка подключения к PostgreSQL"}), 503
        except psycopg2.Error:
            return jsonify({"error": "Ошибка регистрации метаданных в PostgreSQL"}), 400

    return app
