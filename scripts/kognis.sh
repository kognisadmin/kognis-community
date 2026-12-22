#!/bin/sh
# Kognis Community helper for Mac and Linux: start | stop | update
set -e
cd "$(dirname "$0")/.."
ACTION="${1:-start}"
export PATH="$HOME/.docker/bin:/usr/local/bin:/opt/homebrew/bin:$PATH"

say() { printf '\n  %s\n' "$1"; }
fail() { say "$1"; printf '\n  Press Enter to close this window.'; read -r _; exit 1; }

command -v docker >/dev/null 2>&1 || fail "Docker Desktop isn't installed yet. Get it free from https://www.docker.com/products/docker-desktop/ then run this again."

if ! docker info >/dev/null 2>&1; then
  say "Starting Docker Desktop..."
  [ "$(uname)" = "Darwin" ] && open -a Docker 2>/dev/null || true
  i=0; until docker info >/dev/null 2>&1; do i=$((i+1)); [ $i -gt 90 ] && fail "Docker Desktop didn't start. Open it yourself, wait for it to say it's running, then try again."; sleep 2; done
fi

random_key() { LC_ALL=C tr -dc 'A-Za-z0-9' </dev/urandom | head -c 48; }
# The first free port from 8000 to 8020, so Kognis doesn't clash with another app on 8000.
free_port() {
  p=8000
  while [ $p -le 8020 ]; do
    if command -v nc >/dev/null 2>&1 && nc -z 127.0.0.1 $p >/dev/null 2>&1; then p=$((p+1)); else echo $p; return; fi
  done
  echo 8000
}
if [ ! -f .env ]; then
  printf 'KOGNIS_DB_PASSWORD=%s\nKOGNIS_SECRET_KEY=%s\nKOGNIS_PORT=%s\n' "$(random_key)" "$(random_key)" "$(free_port)" > .env
  chmod 600 .env
fi
PORT=$(grep '^KOGNIS_PORT=' .env | cut -d= -f2); PORT=${PORT:-8000}

case "$ACTION" in
  stop)
    docker compose stop
    say "Kognis is stopped. Your data is kept for next time." ;;
  update)
    say "Downloading the latest Kognis..."
    docker compose pull
    docker compose up -d
    say "Kognis is updated." ;;
  *)
    say "Starting Kognis. The first time takes a few minutes while it downloads..."
    docker compose up -d
    i=0; until curl -fs "http://localhost:$PORT/healthz" >/dev/null 2>&1; do i=$((i+1)); [ $i -gt 150 ] && fail "Kognis is taking longer than expected. Try again, or see Troubleshooting in the README."; sleep 2; done
    say "Kognis is running at http://localhost:$PORT"
    if [ "$(uname)" = "Darwin" ]; then open "http://localhost:$PORT"; else xdg-open "http://localhost:$PORT" >/dev/null 2>&1 || true; fi ;;
esac
