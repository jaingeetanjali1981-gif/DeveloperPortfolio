#!/bin/bash
# Author: Prachi Jain - Folder Backup Automation Script

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder '$SOURCE_DIR' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"
SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)

echo "Backup created successfully: $ARCHIVE_NAME (Size: $SIZE)"
echo "[$TIMESTAMP] SUCCESS: $ARCHIVE_NAME ($SIZE)" >> "${BACKUP_DIR}/backup.log"
