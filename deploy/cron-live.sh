#!/usr/bin/env bash
# Synchro des scores en direct (léger) — appelé toutes les 5 minutes.
set -euo pipefail

ENV_FILE="${ENV_FILE:-$HOME/betrod/.env}"
BASE_URL="${BASE_URL:-http://127.0.0.1:3005}"

secret="$(grep -E '^CRON_SECRET=' "$ENV_FILE" | cut -d= -f2- | tr -d '"')"
if [ -z "$secret" ]; then
  echo "CRON_SECRET introuvable dans $ENV_FILE" >&2
  exit 1
fi

curl -fsS --max-time 120 \
  -H "Authorization: Bearer $secret" \
  "$BASE_URL/api/sync/live" > /dev/null
