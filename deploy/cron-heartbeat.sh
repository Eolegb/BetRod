#!/usr/bin/env bash
# Déclenche le heartbeat BetRod (synchro live + push + cotes).
# Lit CRON_SECRET depuis ~/betrod/.env et appelle l'app en local.
set -euo pipefail

ENV_FILE="${ENV_FILE:-$HOME/betrod/.env}"
BASE_URL="${BASE_URL:-http://127.0.0.1:3005}"

secret="$(grep -E '^CRON_SECRET=' "$ENV_FILE" | cut -d= -f2- | tr -d '"')"
if [ -z "$secret" ]; then
  echo "CRON_SECRET introuvable dans $ENV_FILE" >&2
  exit 1
fi

curl -fsS --max-time 300 \
  -H "Authorization: Bearer $secret" \
  "$BASE_URL/api/cron/heartbeat" > /dev/null

echo "$(date -Is) heartbeat ok"
