#!/bin/bash

# Script to create a backup of a file
# Usage: ./backup_script.sh <source_file> [backup_destination]

if [ $# -lt 1 ]; then
    echo "Usage: $0 <source_file> [backup_destination]"
    echo "Example: $0 myfile.txt"
    exit 1
fi

SOURCE_FILE=$1
BACKUP_DEST=${2:-"$1.backup"}

if [ ! -f "$SOURCE_FILE" ]; then
    echo "Error: Source file $SOURCE_FILE does not exist."
    exit 1
fi

cp "$SOURCE_FILE" "$BACKUP_DEST"

if [ $? -eq 0 ]; then
    echo "Backup created successfully: $BACKUP_DEST"
else
    echo "Error: Failed to create backup."
    exit 1
fi
