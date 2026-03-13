#!/usr/bin/env bash
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

set -euo pipefail

DB_CONTAINER="macro_commodity_db"
DB_USER="${POSTGRES_USER:-commodity_user}"
DB_NAME="${POSTGRES_DB:-macro_commodity_lab}"

FILES=(
  "schema/01_schemas.sql"
  "schema/02_core_tables.sql"
  "schema/03_ingest_tables.sql"
  "schema/04_market_tables.sql"
  "seed/01_entity_types.sql"
  "seed/02_relationship_types.sql"
  "seed/03_black_chain_entities.sql"
  "seed/04_black_chain_relationships.sql"
  "seed/05_indicators.sql"
  "seed/06_data_sources.sql"
)

echo "Initializing database: $DB_NAME in container: $DB_CONTAINER"

for file in "${FILES[@]}"; do
  echo "Running $file ..."
  docker exec -i "$DB_CONTAINER" psql -U "$DB_USER" -d "$DB_NAME" < "$file"
done

echo "Database initialization completed."