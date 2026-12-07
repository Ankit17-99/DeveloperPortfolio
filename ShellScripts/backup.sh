#!/bin/bash

PROJECT_DIR="$(pwd)"
BACKUP_DIR="$PROJECT_DIR/backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/project_backup_$TIMESTAMP.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DIR"

tar --exclude="./backups" -czf "$BACKUP_FILE" .

if [ $? -eq 0 ]; then
    echo "$(date): Backup successful - $BACKUP_FILE" | tee -a "$LOG_FILE"
else
    echo "$(date): Backup failed" | tee -a "$LOG_FILE"
    exit 1
fi
