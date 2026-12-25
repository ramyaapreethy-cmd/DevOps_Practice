#!/bin/bash

LOG_DIR="$1"
DAYS="${2:-7}"

if [ -z "$LOG_DIR" ] || [ ! -d "$LOG_DIR" ]; then
    echo "Usage: $0 LOG_DIRECTORY [DAYS]"
    exit 1
fi

echo "Managing logs in $LOG_DIR"

find "$LOG_DIR" -type f -name "*.log" -mtime "+$DAYS" -print -delete

echo "Log management completed"
