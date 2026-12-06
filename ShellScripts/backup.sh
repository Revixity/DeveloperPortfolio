#!/usr/bin/env bash
# Author: Revanth Reddy
set -eu
if [[ $# != 1 ]]; then
    echo "Usage: ./backup.sh <folder>" >&2
    exit 2
fi
if [[ ! -d "$1" ]]; then
    echo "Folder does not exist: $1" >&2
    exit 1
fi
dest="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$dest"
stamp=$(date +%Y-%m-%d_%H-%M-%S)
file="$dest/backup_$stamp.tar.gz"
tmp=$(mktemp "$dest/.partial.XXXXXXXX")
trap 'rm -f "$tmp"' EXIT
if tar -czf "$tmp" -C "$1" . && ln "$tmp" "$file"; then
    echo "$stamp Success: $(basename "$file") ($(du -h "$file" | cut -f1))" | tee -a "$dest/backup.log"
else
    echo "$stamp Backup failed" | tee -a "$dest/backup.log" >&2
    exit 1
fi
