#!/bin/bash
# Author: Nikhil Gupta
# Description: Creates a timestamped compressed backup of a folder

# 1. Check an argument was provided
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# 2. Check the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

# 3. Create the backup directory and archive
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

# 4. Success message with size
if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)
    echo "Backup successful: $FILENAME ($SIZE)"
    # 5. Log entry
    echo "$(date +'%Y-%m-%d %H:%M:%S') - SUCCESS - $FILENAME ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "$(date +'%Y-%m-%d %H:%M:%S') - FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
