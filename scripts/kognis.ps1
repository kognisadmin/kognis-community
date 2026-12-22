# Kognis Community helper for Windows: start | stop | update
param([string]$Action = "start")
$ErrorActionPreference = "Stop"
Set-Location (Split-Path $PSScriptRoot -Parent)

function Fail($msg) { Write-Host "`n  $msg"; Read-Host "`n  Press Enter to close this window"; exit 1 }

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
  Fail "Docker Desktop isn't installed yet. Get it free from https://www.docker.com/products/docker-desktop/ then run this again."
}
docker info *> $null
if ($LASTEXITCODE -ne 0) {
  Write-Host "`n  Starting Docker Desktop..."
  $dd = "$Env:ProgramFiles\Docker\Docker\Docker Desktop.exe"
  if (Test-Path $dd) { Start-Process $dd }
  $i = 0
  do { Start-Sleep 2; $i++; docker info *> $null } until ($LASTEXITCODE -eq 0 -or $i -gt 90)
  if ($LASTEXITCODE -ne 0) { Fail "Docker Desktop didn't start. Open it yourself, wait for it to say it's running, then try again." }
}

if (-not (Test-Path .env)) {
  $chars = [char[]]'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
  $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
  $bytes = New-Object byte[] 32; $rng.GetBytes($bytes)
  $pw = -join ($bytes | ForEach-Object { $chars[$_ % $chars.Length] })
  $keyBytes = New-Object byte[] 48; $rng.GetBytes($keyBytes)
  $key = -join ($keyBytes | ForEach-Object { $chars[$_ % $chars.Length] })
  # The first free port from 8000 to 8020, so Kognis doesn't clash with another app on 8000.
  $free = 8000
  foreach ($p in 8000..8020) {
    $listener = $null
    try { $listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, $p); $listener.Start(); $free = $p; break }
    catch { continue }
    finally { if ($listener) { $listener.Stop() } }
  }
  "KOGNIS_DB_PASSWORD=$pw`nKOGNIS_SECRET_KEY=$key`nKOGNIS_PORT=$free" | Set-Content -Encoding ascii .env
}
$port = ((Get-Content .env | Where-Object { $_ -like 'KOGNIS_PORT=*' }) -split '=')[1]
if (-not $port) { $port = 8000 }

switch ($Action) {
  "stop"   { docker compose stop; Write-Host "`n  Kognis is stopped. Your data is kept for next time." }
  "update" { Write-Host "`n  Downloading the latest Kognis..."; docker compose pull; docker compose up -d; Write-Host "`n  Kognis is updated." }
  default {
    Write-Host "`n  Starting Kognis. The first time takes a few minutes while it downloads..."
    docker compose up -d
    $i = 0; $ok = $false
    do {
      Start-Sleep 2; $i++
      try { $ok = (Invoke-WebRequest -UseBasicParsing "http://localhost:$port/healthz" -TimeoutSec 3).StatusCode -eq 200 } catch { $ok = $false }
    } until ($ok -or $i -gt 150)
    if (-not $ok) { Fail "Kognis is taking longer than expected. Try again, or see Troubleshooting in the README." }
    Write-Host "`n  Kognis is running at http://localhost:$port"
    Start-Process "http://localhost:$port"
  }
}
