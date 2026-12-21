# pglineage

Курсовой проект по дисциплине «Программные средства манипулирования данными» (РТУ МИРЭА, ИКБ, КБ-14, группа БСБО-54-24).

Система отслеживания происхождения и прослеживаемости данных (data lineage / provenance) на базе PostgreSQL 18. Основная логика (хранение метаданных, триггеры, системный каталог, графовые запросы) работает в схеме `lineage`, поверх неё сделаны CLI, REST API и веб-интерфейс на Flask.

Авторы:
- Чугай И. С. — схема `lineage` (9 таблиц, секционирование `row_events`), DML-триггеры с `jsonb_diff`, контекст запусков через GUC, извлечение связей из `pg_depend`/`pg_rewrite`, событийные триггеры DDL, демо-хранилище `demo_dwh`, замеры триггеров.
- Онацкий А. А. — графовые запросы `WITH RECURSIVE ... CYCLE`, аудит ПДн, `trace_row_provenance` и Time-Travel `reconstruct_row_at`, статический парсер SQL (`sql_parser.py`), Flask API, CLI, веб-интерфейс, тесты `pytest` и Docker.

## Структура

- `sql/01_schema.sql` — таблицы метаданных, индексы, помесячные секции `row_events`
- `sql/02_capture_and_triggers.sql` — `jsonb_diff`, триггеры DML/TRUNCATE, GUC `start_run`/`finish_run`, `sync_catalog_lineage`
- `sql/03_graph_queries.sql` — рекурсивные обходы, PII-аудит, поиск циклов, проверка свежести, Time-Travel и Event Triggers
- `sql/04_demo_dwh.sql` — учебное хранилище `demo_dwh` (RAW -> STAGING -> DDS -> MART, VIEW, MATVIEW)
- `sql/05_demo_walkthrough.sql` — подборка проверочных запросов для демонстрации в `psql` / DBeaver
- `demo_dump/pglineage_demo_dump.sql` — готовый `pg_dump` наполненной базы (`lineage` + `demo_dwh`)
- `pglineage/` — Python-часть (парсер SQL, сервисный слой, CLI, Flask и фронтенд)
- `tests/` — интеграционные тесты на `pytest`
- `scripts/` — бенчмарк (`benchmark.py`) и скрипты быстрого запуска под Windows

## Запуск

### Через Docker Compose

Скопировать `.env.example` в `.env`, прописать свой `PGPASSWORD` и поднять контейнеры:

```bash
cp .env.example .env
docker compose up --build -d
```

При первом старте PostgreSQL 18 сам прогонит `sql/01_schema.sql`–`04_demo_dwh.sql`. Интерфейс откроется на `http://127.0.0.1:5050`.

Остановка: `docker compose down`.

### Локально (Windows, PostgreSQL 18 + Python 3.10+)

```powershell
pip install -r requirements.txt
.\scripts\run_local.ps1
```

Скрипт поднимает локальный экземпляр PostgreSQL 18 на `127.0.0.1:5439`, накатывает схему и демо-данные и запускает Flask на `http://127.0.0.1:5050`. Если PostgreSQL уже поднят отдельно, достаточно настроить `.env` и выполнить:

```bash
python -m pglineage init
python -m pglineage serve
```

### Демо-запросы, дамп и тесты

```powershell
# 10 проверочных запросов в psql
.\scripts\run_demo_sql.ps1

# Восстановление готового дампа в чистую БД
psql -h 127.0.0.1 -p 5439 -U postgres -d pglineage_db -f demo_dump/pglineage_demo_dump.sql

# Тесты и бенчмарк
pytest -v
python scripts/benchmark.py
```
