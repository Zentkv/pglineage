from contextlib import contextmanager
from pathlib import Path
from typing import Any, Iterable, Optional

import psycopg2
from psycopg2.extras import RealDictCursor

from .config import DBConfig, SQL_DIR, get_db_config


@contextmanager
def get_connection(cfg: Optional[DBConfig] = None, autocommit: bool = False):
    config = cfg or get_db_config()
    conn = psycopg2.connect(**config.to_psycopg_kwargs())
    conn.autocommit = autocommit
    try:
        yield conn
        if not autocommit:
            conn.commit()
    except Exception:
        if not autocommit:
            conn.rollback()
        raise
    finally:
        conn.close()


def fetch_all(sql: str, params: Optional[Iterable[Any]] = None, cfg: Optional[DBConfig] = None) -> list[dict]:
    with get_connection(cfg) as conn:
        with conn.cursor(cursor_factory=RealDictCursor) as cur:
            cur.execute(sql, params)
            return [dict(row) for row in cur.fetchall()]


def fetch_one(sql: str, params: Optional[Iterable[Any]] = None, cfg: Optional[DBConfig] = None) -> Optional[dict]:
    with get_connection(cfg) as conn:
        with conn.cursor(cursor_factory=RealDictCursor) as cur:
            cur.execute(sql, params)
            row = cur.fetchone()
            return dict(row) if row is not None else None


def execute_sql_file(path: Path, cfg: Optional[DBConfig] = None) -> None:
    sql_text = path.read_text(encoding="utf-8")
    with get_connection(cfg, autocommit=True) as conn:
        with conn.cursor() as cur:
            cur.execute(sql_text)


def init_database(include_demo: bool = True, cfg: Optional[DBConfig] = None) -> list[str]:
    scripts = [
        "01_schema.sql",
        "02_capture_and_triggers.sql",
        "03_graph_queries.sql",
    ]
    if include_demo:
        scripts.append("04_demo_dwh.sql")

    loaded = []
    for name in scripts:
        execute_sql_file(SQL_DIR / name, cfg=cfg)
        loaded.append(name)

    if include_demo:
        with get_connection(cfg, autocommit=True) as conn:
            with conn.cursor() as cur:
                cur.execute("CALL demo_dwh.run_demo_scenario();")
    return loaded
