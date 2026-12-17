#!/usr/bin/env bash
# Sauvegarde quotidienne de la base BetRod, compression gzip, rétention 14 jours.
set -euo pipefail

DIR="${BACKUP_DIR:-$HOME/betrod-backups}"
mkdir -p "$DIR"
chmod 700 "$DIR"

cd "$HOME/betrod"
docker compose exec -T db pg_dump -U betrod -d betrod --no-owner --no-acl \
  | gzip > "$DIR/betrod-$(date +%F).sql.gz"

find "$DIR" -name 'betrod-*.sql.gz' -mtime +14 -delete
