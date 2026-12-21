# Скрипт быстрого локального запуска pglineage (веб-интерфейс + БД PostgreSQL 18)
# Использование: .\scripts\run_local.ps1
# Если переменная PGPORT не задана, поднимает изолированный локальный кластер PostgreSQL 18 на порту 5439.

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

Write-Host "Инициализация схемы lineage и демо-сценария demo_dwh..."
python -m pglineage init
Write-Host "Запуск веб-интерфейса на http://127.0.0.1:5050 ..."
python -m pglineage serve --host 127.0.0.1 --port 5050
