#!/bin/bash

SOURCE_DIR="$1"
BACKUP_DIR="${2:-./backups}"

if [ -z "$SOURCE_DIR" ] || [ ! -d "$SOURCE_DIR" ]; then
    echo "Usage: $0 SOURCE_DIRECTORY [BACKUP_DIRECTORY]"
    exit 1
fi

mkdir -p "$BACKUP_DIR"

DATE=$(date +%Y%m%d_%H%M%S)

tar -czf "$BACKUP_DIR/backup_$DATE.tar.gz" "$SOURCE_DIR"

echo "Backup completed successfully"
