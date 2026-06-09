#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME=${POSTGRES_SERVICE_NAME:-postgres}
DB_NAME=${POSTGRES_DB:-smartmarket}
DB_USER=${POSTGRES_USER:-postgres}
BACKUP_DIR=${BACKUP_DIR:-docker/database-backups}
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="${BACKUP_DIR}/smartmarket_${TIMESTAMP}.dump"

mkdir -p "${BACKUP_DIR}"

if ! command -v docker >/dev/null 2>&1; then
  echo "docker not found; cannot create PostgreSQL backup."
  exit 1
fi

if ! docker compose ps --services --filter status=running | grep -qx "${SERVICE_NAME}"; then
  echo "PostgreSQL service '${SERVICE_NAME}' is not running."
  echo "Start it with: docker compose up -d postgres"
  exit 1
fi

echo "Creating PostgreSQL backup: ${BACKUP_FILE}"
docker compose exec -T "${SERVICE_NAME}" pg_dump -U "${DB_USER}" -d "${DB_NAME}" -Fc > "${BACKUP_FILE}"
echo "Backup created: ${BACKUP_FILE}"
