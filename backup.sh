#!/bin/bash
if [ $# -eq 0 ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

if [ -d "/srv/$1" ]; then
    file="/srv/backups/$1_$(date +%F).tar.gz"
    tar czf "$file" "/srv/$1"
    echo "Backup saved to $file"
else
    echo "/srv/$1 does not exist"
    exit 1
fi

