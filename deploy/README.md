# BetRod sur eoleserver — déploiement Docker

Architecture : `betrod-app` (Next.js 16, sortie standalone) derrière Caddy,
`betrod-db` (PostgreSQL 17) en conteneur dédié, données dans `./data/pg`.

| Élément | Valeur |
| --- | --- |
| Domaine | `betrod.xyz` (+ `www` → redirection) |
| App | `127.0.0.1:3005` → conteneur `3000` |
| Postgres | `127.0.0.1:5440` → conteneur `5432` |
| Données | `./data/pg` |
| Env | `.env` (600, non versionné) |

## Premier déploiement

```bash
git clone https://github.com/Eolegb/BetRod.git ~/betrod
cd ~/betrod
cp .env.example .env && chmod 600 .env   # puis renseigner les valeurs
docker compose up -d --build
```

Restauration d'un dump :

```bash
docker compose exec -T db psql -U betrod -d betrod < ~/backups/neon.sql
```

## Mise à jour

```bash
cd ~/betrod && git pull && docker compose up -d --build
```

## Tâches planifiées

`deploy/cron-heartbeat.sh` est appelé par la crontab de `eole` : synchro live,
notifications push et mise à jour des cotes.

## Sauvegardes

```bash
docker compose exec -T db pg_dump -U betrod -d betrod --no-owner --no-acl \
  | gzip > ~/betrod-backups/betrod-$(date +%F).sql.gz
```
