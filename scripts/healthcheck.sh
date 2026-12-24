#!/bin/bash

echo "=== Server Health Check: $(date) ==="

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
echo "Disk Usage: ${DISK_USAGE}%"
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is above 80%!"
else
    echo "OK: Disk space looks good."
fi

MEM_AVAILABLE=$(free -m | awk 'NR==2 {print $7}')
echo "Available Memory: ${MEM_AVAILABLE} MB"

URL="https://github.com"
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
echo "HTTP Status for $URL: $STATUS"
if [ "$STATUS" -eq 200 ]; then
    echo "OK: $URL is reachable."
else
    echo "WARNING: $URL returned $STATUS!"
fi
