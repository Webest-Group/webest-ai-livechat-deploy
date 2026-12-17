#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="./backups"
RETENTION_COUNT=10
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
mkdir -p "$BACKUP_DIR"

if [ -f .env ]; then
  set -a; source .env; set +a
fi

POSTGRES_USER=${POSTGRES_USER:-livechat}
POSTGRES_DB=${POSTGRES_DB:-webest_livechat}

docker exec webest-livechat-db pg_dump -U "$POSTGRES_USER" -d "$POSTGRES_DB" | gzip > "$BACKUP_DIR/db_${TIMESTAMP}.sql.gz"

# Giữ đúng 10 bản gần nhất
ls -1t "$BACKUP_DIR"/db_*.sql.gz 2>/dev/null | tail -n +$((RETENTION_COUNT + 1)) | xargs -r rm -f
echo "Backup hoàn tất: $BACKUP_DIR/db_${TIMESTAMP}.sql.gz"
