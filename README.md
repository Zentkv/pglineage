# pglineage — система происхождения и прослеживаемости данных средствами PostgreSQL

Совместный курсовой проект по дисциплине «Программные средства манипулирования данными» (РТУ МИРЭА, ИКБ, кафедра КБ-14, направление 09.03.02, группа БСБО-54-24, 2026 г.).

## Авторы и распределение задач

| Исполнитель | Зона ответственности |
|---|---|
| **Чугай И. С.** | Часть 1 — подсистема хранения и автоматического захвата метаданных: реляционная схема `lineage` (9 таблиц по W3C PROV-DM), помесячное секционирование `row_events` (UTC), DML-триггеры с `jsonb_diff` и `old_record_pk`, GUC-контекст `start_run`/`finish_run`, синхронизация системного каталога (`pg_depend`/`pg_rewrite`), событийные триггеры DDL, учебное хранилище `demo_dwh`, замеры накладных расходов триггеров и Partition Pruning. |
| **Онацкий А. А.** | Часть 2 — подсистема графового анализа, статического SQL-парсинга и визуализации: рекурсивные запросы `WITH RECURSIVE ... CYCLE`, столбцовый lineage и аудит ПДн (`MASKED`/`EXPOSED`), `detect_cycles`, контроль свежести `find_stale_assets`, дедуплицированный Why-/Where-provenance, Time-Travel `reconstruct_row_at`, парсер `sql_parser.py` (CTE, `$$`), REST API (15 эндпоинтов), CLI (14 команд), SVG Web UI, 11 интеграционных тестов `pytest`, замеры масштабируемости до 1000 узлов и Docker Compose. |

## Возможности системы

- **Трёхуровневая прослеживаемость (Lineage & Provenance)** внутри PostgreSQL 18 (схема `lineage`):
  - **Table-level lineage** — граф зависимостей между таблицами, представлениями, материализованными представлениями и витринами.
  - **Column-level lineage и PII-аудит** — отслеживание преобразований столбцов (`DIRECT`, `CAST`, `AGGREGATE`, `MASK`, `COALESCE`, `EXPRESSION`) и автоматический поиск утечек персональных данных (`lineage.trace_pii_exposure()`).
  - **Row-level provenance и Time-Travel** — помесячно секционированный (`PARTITION BY RANGE`) журнал `lineage.row_events` с минимальным JSONB-diff, таблица построчного происхождения `lineage.row_derivations` и реконструкция состояния записи на произвольный момент времени (`lineage.reconstruct_row_at()`).
- **Автоматический сбор метаданных средствами PostgreSQL**:
  - Универсальные DML-триггеры (`INSERT`/`UPDATE`/`DELETE`/`TRUNCATE`) с привязкой к запуску пайплайна через пользовательские GUC-переменные (`lineage.current_run_id`).
  - Автоматическое извлечение зависимостей `VIEW` и `MATERIALIZED VIEW` из системного каталога (`pg_depend`, `pg_rewrite`, `pg_class`, `pg_attribute`).
  - Событийные триггеры (`EVENT TRIGGER` на `ddl_command_end` и `sql_drop`) для контроля эволюции схемы, сохранения флага `is_pii` при `RENAME COLUMN` и расчёта downstream impact.
- **Прикладной слой на Python**: статический SQL-анализатор (`pglineage/sql_parser.py`), CLI (`python -m pglineage`), REST API и 5-вкладочный веб-интерфейс на Flask.

## Инструкция по воспроизведению

### Вариант 1. Docker Compose (Windows и Linux, рекомендуется)

Не требует локальной установки PostgreSQL и Python. Все команды выполняются из корня репозитория.

1. Создайте локальный файл `.env` из шаблона и укажите в нём собственный пароль `PGPASSWORD`:

```powershell
# Windows (PowerShell)
Copy-Item .env.example .env
```

```bash
# Linux / macOS
cp .env.example .env
```

2. Соберите и запустите контейнеры:

```bash
docker compose up --build -d
```

При первом старте автоматически выполняются `sql/01_schema.sql`–`sql/04_demo_dwh.sql`, создаётся схема `lineage` и наполняется демонстрационное хранилище `demo_dwh`.

3. Откройте веб-интерфейс: `http://127.0.0.1:5050` (порты привязаны строго к `127.0.0.1`).

4. Проверка и остановка:

```bash
docker compose ps
docker compose exec postgres psql -U postgres -d pglineage_db
docker compose down
```

### Вариант 2. Локальный запуск на Windows (PostgreSQL 18 + Python 3.10+)

```powershell
pip install -r requirements.txt
.\scripts\run_local.ps1
```

Скрипт поднимает изолированный локальный кластер PostgreSQL 18 на `127.0.0.1:5439`, инициализирует схему `lineage` и демо-сценарий `demo_dwh` и запускает веб-интерфейс на `http://127.0.0.1:5050`.

Для подключения к уже существующему серверу PostgreSQL 18 настройте `.env` и выполните:

```bash
python -m pglineage init
python -m pglineage serve
```

### Вариант 3. Демонстрация SQL и готовый дамп БД (без Python)

- Пошаговая консольная демонстрация 10 сценариев ([sql/05_demo_walkthrough.sql](sql/05_demo_walkthrough.sql)):

```powershell
.\scripts\run_demo_sql.ps1
```

- Альтернативный способ (восстановление готового дампа наполненной БД в пустую базу `pglineage_db`):

```powershell
psql -h 127.0.0.1 -p 5439 -U postgres -d pglineage_db -f demo_dump/pglineage_demo_dump.sql
```

## Тестирование и бенчмарк

```powershell
pytest -v
python scripts/benchmark.py
```
