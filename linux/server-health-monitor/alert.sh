#!/bin/bash

set -eo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/monitor.conf"

CPU=$(LC_ALL=C mpstat 1 1 | awk '/Average:/ && $2=="all" {printf "%.0f", 100-$NF}')
MEMORY=$(free | awk '/Mem:/ {printf "%.0f", ($2-$7)/$2*100}')
DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')
STATUS=0

echo "Timestamp: $(date '+%Y-%m-%d %H:%M:%S')"
echo "CPU Usage: ${CPU}%"
echo "Memory Usage: ${MEMORY}%"
echo "Disk Usage: ${DISK}%"

if (( CPU >= CPU_LIMIT )); then
    echo "WARNING: High CPU usage"
    STATUS=1
fi

if (( MEMORY >= MEMORY_LIMIT )); then
    echo "WARNING: High memory usage"
    STATUS=1
fi

if (( DISK >= DISK_LIMIT )); then
    echo "WARNING: High disk usage"
    STATUS=1
fi

if systemctl is-active --quiet nginx; then
    echo "Nginx: Running"
else
    echo "WARNING: Nginx is not running"
    STATUS=1
fi

if (( STATUS == 0 )); then
    echo "System Status: Healthy"
else
    echo "System Status: Warning"
fi

exit "$STATUS"
