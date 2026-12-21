import argparse
import json
import sys

from .db import init_database
from .service import LineageService
from .web.app import create_app


def _print_json(data) -> None:
    print(json.dumps(data, ensure_ascii=False, indent=2))


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(
        prog="pglineage",
        description="CLI утилита системы происхождения и прослеживаемости данных PostgreSQL (pglineage)",
    )
    sub = parser.add_subparsers(dest="command", required=True)

    p_init = sub.add_parser("init", help="Развернуть схему lineage и демонстрационное хранилище demo_dwh")
    p_init.add_argument("--no-demo", action="store_true", help="Создать только ядро lineage без demo_dwh")

    p_sync = sub.add_parser("sync", help="Извлечь зависимости VIEW/MATERIALIZED VIEW из системного каталога")
    p_sync.add_argument("--schema", default="demo_dwh", help="Целевая схема PostgreSQL")

    sub.add_parser("summary", help="Сводная статистика по метаданным lineage")

    p_up = sub.add_parser("upstream", help="Восходящая прослеживаемость (откуда пришли данные)")
    p_up.add_argument("asset", help="Код актива, например demo_dwh.mv_category_kpi")
    p_up.add_argument("--depth", type=int, default=10)

    p_down = sub.add_parser("impact", help="Нисходящий Impact Analysis (что затронет изменение)")
    p_down.add_argument("asset", help="Код актива, например demo_dwh.raw_payments")
    p_down.add_argument("--depth", type=int, default=10)

    p_col = sub.add_parser("column", help="Прослеживаемость на уровне колонки")
    p_col.add_argument("asset")
    p_col.add_argument("column")
    p_col.add_argument("--direction", choices=["UPSTREAM", "DOWNSTREAM", "BOTH"], default="BOTH")

    sub.add_parser("pii", help="Аудит распространения персональных данных (PII)")
    sub.add_parser("stale", help="Проверка актуальности (свежести) витрин и слоёв")
    sub.add_parser("cycles", help="Проверка графа зависимостей на циклические связи")

    p_hist = sub.add_parser("row-history", help="История изменений конкретной записи")
    p_hist.add_argument("asset")
    p_hist.add_argument("pk")

    p_prov = sub.add_parser("row-provenance", help="Построчное происхождение (Why-/Where-provenance)")
    p_prov.add_argument("asset")
    p_prov.add_argument("pk")

    p_tt = sub.add_parser("time-travel", help="Реконструкция состояния строки на момент времени")
    p_tt.add_argument("asset")
    p_tt.add_argument("pk")
    p_tt.add_argument("as_of", help="Метка времени в ISO-формате")

    p_sql = sub.add_parser("parse-sql", help="Статический разбор SQL-запроса на связи lineage")
    p_sql.add_argument("sql")
    p_sql.add_argument("--register", action="store_true", help="Сохранить найденные связи в БД")

    p_serve = sub.add_parser("serve", help="Запустить веб-интерфейс и REST API")
    p_serve.add_argument("--host", default="127.0.0.1")
    p_serve.add_argument("--port", type=int, default=5050)

    args = parser.parse_args(argv)
    svc = LineageService()

    if args.command == "init":
        loaded = init_database(include_demo=not args.no_demo)
        _print_json({"status": "ok", "loaded_scripts": loaded})
    elif args.command == "sync":
        _print_json(svc.sync_catalog(args.schema))
    elif args.command == "summary":
        _print_json(svc.get_summary())
    elif args.command == "upstream":
        _print_json(svc.trace_upstream(args.asset, args.depth))
    elif args.command == "impact":
        _print_json(svc.trace_downstream(args.asset, args.depth))
    elif args.command == "column":
        _print_json(svc.trace_column(args.asset, args.column, args.direction))
    elif args.command == "pii":
        _print_json(svc.get_pii_exposure())
    elif args.command == "stale":
        _print_json(svc.get_stale_assets())
    elif args.command == "cycles":
        _print_json(svc.detect_cycles())
    elif args.command == "row-history":
        _print_json(svc.get_row_history(args.asset, args.pk))
    elif args.command == "row-provenance":
        _print_json(svc.get_row_provenance(args.asset, args.pk))
    elif args.command == "time-travel":
        _print_json(svc.reconstruct_row_at(args.asset, args.pk, args.as_of))
    elif args.command == "parse-sql":
        _print_json(svc.analyze_sql(args.sql, register=args.register))
    elif args.command == "serve":
        app = create_app()
        app.run(host=args.host, port=args.port, debug=False)
    return 0


if __name__ == "__main__":
    sys.exit(main())
