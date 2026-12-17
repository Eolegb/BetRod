#!/usr/bin/env bash
# Déploiement auto de BetRod depuis GitHub.
# Appelé par cron : pull ff-only, rebuild de l'image, redémarrage du conteneur.
set -euo pipefail
cd "$(dirname "$0")/.."

# Un seul déploiement à la fois
exec 9>/tmp/betrod-deploy.lock
flock -n 9 || exit 0

git fetch -q origin main
LOCAL=$(git rev-parse HEAD)
REMOTE=$(git rev-parse origin/main)
if [ "$LOCAL" = "$REMOTE" ]; then exit 0; fi

git merge -q --ff-only origin/main
docker compose up -d --build
echo "$(date -Is) déployé $REMOTE"
