#!/bin/bash
# Author: Surbhi Kumari

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

source_dir=$(cd "$1" && pwd)
backup_dir="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$backup_dir"

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
backup_file="$backup_dir/backup_$timestamp.tar.gz"

if tar -czf "$backup_file" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"; then
    size=$(du -h "$backup_file" | cut -f1)
    echo "Backup created successfully!"
    echo "Filename: $(basename "$backup_file")"
    echo "Size: $size"
    echo "$timestamp - SUCCESS - $(basename "$backup_file") - $size" >> "$backup_dir/backup.log"
else
    echo "Error: Backup failed."
    echo "$timestamp - FAILED" >> "$backup_dir/backup.log"
    exit 1
fi
