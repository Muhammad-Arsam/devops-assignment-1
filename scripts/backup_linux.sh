#!/bin/bash
# Backs up ~/assignment/linux into ~/assignment/backups

SOURCE_DIR="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
STAMP=$(date +%Y-%m-%d-%H%M)

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: source folder $SOURCE_DIR does not exist" >&2
    exit 1
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/linux-$STAMP.tar.gz" -C "$HOME/assignment" linux
echo "Backup created: $BACKUP_DIR/linux-$STAMP.tar.gz"
