#!/usr/bin/env bash
set -euo pipefail

SERVICE_NAME=${POSTGRES_SERVICE_NAME:-postgres}
DB_NAME=${POSTGRES_DB:-smartmarket}
DB_USER=${POSTGRES_USER:-postgres}
BACKUP_FILE=${1:-}

if [[ -z "${BACKUP_FILE}" ]]; then
  echo "Usage: bash scripts/restore-docker-db.sh docker/database-backups/<backup-file>.dump"
  exit 1
fi

if [[ ! -f "${BACKUP_FILE}" ]]; then
  echo "Backup file not found: ${BACKUP_FILE}"
  exit 1
fi

if ! command -v docker >/dev/null 2>&1; then
  echo "docker not found; cannot restore PostgreSQL backup."
  exit 1
fi

if ! docker compose ps --services --filter status=running | grep -qx "${SERVICE_NAME}"; then
  echo "PostgreSQL service '${SERVICE_NAME}' is not running."
  echo "Start it with: docker compose up -d postgres"
  exit 1
fi

echo "Restoring PostgreSQL backup into ${DB_NAME} from ${BACKUP_FILE}"
cat "${BACKUP_FILE}" | docker compose exec -T "${SERVICE_NAME}" pg_restore -U "${DB_USER}" -d "${DB_NAME}" --clean --if-exists --no-owner --no-privileges
echo "Restore completed. Restart the API if it was running."
