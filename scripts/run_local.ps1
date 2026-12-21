# Быстрый локальный запуск pglineage (PostgreSQL 18 + веб-интерфейс)
# Запуск: powershell -ExecutionPolicy Bypass -File .\scripts\run_local.ps1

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

    & "$PgBin\pg_isready.exe" -h 127.0.0.1 -p 5439 -U postgres -q
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Запуск PostgreSQL 18 на 127.0.0.1:5439 ..."
        Start-Process -FilePath "$PgBin\postgres.exe" `
            -ArgumentList @("-D", "`"$LocalPgData`"") `
            -RedirectStandardError "$LocalPgData\pg.log" `
            -WindowStyle Hidden
        for ($i = 0; $i -lt 30; $i++) {
            & "$PgBin\pg_isready.exe" -h 127.0.0.1 -p 5439 -U postgres -q
            if ($LASTEXITCODE -eq 0) { break }
            Start-Sleep -Milliseconds 250
        }
        if ($LASTEXITCODE -ne 0) {
            throw "Не удалось запустить PostgreSQL 18 (см. $LocalPgData\pg.log)"
        }
    }

    $dbExists = & "$PgBin\psql.exe" -h 127.0.0.1 -p 5439 -U postgres -tAc "SELECT 1 FROM pg_database WHERE datname='pglineage_db'"
    if (("$dbExists").Trim() -ne "1") {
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
