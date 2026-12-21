# Скрипт демонстрации живых SQL-запросов pglineage на защите
# Использование: .\scripts\run_demo_sql.ps1
# Поднимает локальный кластер PostgreSQL 18 (порт 5439), при необходимости
# инициализирует БД и выполняет пошаговый сценарий sql\05_demo_walkthrough.sql.

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $PSScriptRoot
Set-Location $ProjectRoot

$PgBin = "C:\Program Files\PostgreSQL\18\bin"
$LocalPgData = Join-Path $ProjectRoot ".local_pgdata"

if (-not $env:PGHOST) {
    if (-not (Test-Path "$LocalPgData\PG_VERSION")) {
        Write-Host "Инициализация локального кластера PostgreSQL 18 в $LocalPgData ..."
        & "$PgBin\initdb.exe" -D $LocalPgData -U postgres -E UTF8 --locale=C -A trust | Out-Null
        Add-Content -Path "$LocalPgData\postgresql.conf" -Value "`nport = 5439`nlisten_addresses = '127.0.0.1'`n"
    }
    & "$PgBin\pg_ctl.exe" -D $LocalPgData status 2>$null | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Запуск PostgreSQL 18 на 127.0.0.1:5439 ..."
        & "$PgBin\pg_ctl.exe" -D $LocalPgData -l "$LocalPgData\pg.log" start | Out-Null
    }
    $dbExists = & "$PgBin\psql.exe" -h 127.0.0.1 -p 5439 -U postgres -tAc "SELECT 1 FROM pg_database WHERE datname='pglineage_db'"
    if ($dbExists.Trim() -ne "1") {
        & "$PgBin\createdb.exe" -h 127.0.0.1 -p 5439 -U postgres pglineage_db
    }
    $env:PGHOST = "127.0.0.1"
    $env:PGPORT = "5439"
    $env:PGDATABASE = "pglineage_db"
    $env:PGUSER = "postgres"
    $env:PGPASSWORD = ""
}

# Проверяем, инициализирована ли схема lineage
$hasSchema = & "$PgBin\psql.exe" -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -tAc "SELECT 1 FROM information_schema.schemata WHERE schema_name='lineage'"
if ($hasSchema.Trim() -ne "1") {
    Write-Host "Инициализация схемы lineage и демо-хранилища demo_dwh ..."
    python -m pglineage init | Out-Null
}

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$env:PGCLIENTENCODING = "UTF8"

Write-Host "Запуск демонстрационного SQL-сценария sql\05_demo_walkthrough.sql ..."
& "$PgBin\psql.exe" -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -v ON_ERROR_STOP=1 -P pager=off -f "sql/05_demo_walkthrough.sql"
