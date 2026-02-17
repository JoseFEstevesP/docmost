#!/bin/bash
set -e

POSTGRES_USER=${POSTGRES_USER:-docmost_user}
POSTGRES_HOST=${POSTGRES_HOST:-db}
POSTGRES_DB=${POSTGRES_DB:-docmost_db}
BACKUP_DIR=${BACKUP_DIR:-/backups}
RETENTION_DAYS=${RETENTION_DAYS:-7}

echo "Starting backup script..."

while true; do
    TIMESTAMP=$(date +%Y%m%d_%H%M%S)
    BACKUP_FILE="${BACKUP_DIR}/backup_${TIMESTAMP}.sql.gz"
    
    echo "Creating backup: ${BACKUP_FILE}"
    
    pg_dump -h "$POSTGRES_HOST" -U "$POSTGRES_USER" -d "$POSTGRES_DB" | gzip > "$BACKUP_FILE"
    
    if [ -f "$BACKUP_FILE" ]; then
        echo "Backup created successfully: ${BACKUP_FILE}"
        chmod 644 "$BACKUP_FILE"
    else
        echo "Backup failed!"
    fi
    
    echo "Cleaning up backups older than ${RETENTION_DAYS} days..."
    find "$BACKUP_DIR" -name "backup_*.sql.gz" -mtime +${RETENTION_DAYS} -delete
    echo "Cleanup complete"
    
    sleep 86400
done
