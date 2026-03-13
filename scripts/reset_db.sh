#!/usr/bin/env bash
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

set -euo pipefail

DB_CONTAINER="macro_commodity_db"
DB_USER="${POSTGRES_USER:-commodity_user}"
DB_NAME="${POSTGRES_DB:-macro_commodity_lab}"

echo "Dropping and recreating public schemas..."
docker exec -i "$DB_CONTAINER" psql -U "$DB_USER" -d "$DB_NAME" <<'SQL'
DROP SCHEMA IF EXISTS trade CASCADE;
DROP SCHEMA IF EXISTS research CASCADE;
DROP SCHEMA IF EXISTS event CASCADE;
DROP SCHEMA IF EXISTS market CASCADE;
DROP SCHEMA IF EXISTS ingest CASCADE;
DROP SCHEMA IF EXISTS core CASCADE;
SQL

./scripts/init_db.sh

echo "Database reset completed."