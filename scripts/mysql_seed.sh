#!/usr/bin/env bash
set -euo pipefail

DB_NAME=${DB_NAME:-analytics_db}
MYSQL_USER=${MYSQL_USER:-root}
MYSQL_HOST=${MYSQL_HOST:-localhost}
MYSQL_PORT=${MYSQL_PORT:-3306}
MYSQL_PASSWORD=${MYSQL_PASSWORD:-}

MYSQL_CMD=(mysql -u "$MYSQL_USER" -h "$MYSQL_HOST" -P "$MYSQL_PORT")
if [[ -n "$MYSQL_PASSWORD" ]]; then
  MYSQL_CMD+=(--password="$MYSQL_PASSWORD")
fi

"${MYSQL_CMD[@]}" < data/mysql/schema.sql
"${MYSQL_CMD[@]}" "$DB_NAME" < data/mysql/seed.sql
