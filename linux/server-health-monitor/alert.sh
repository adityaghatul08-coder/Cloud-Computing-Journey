#!/bin/bash

CPU_LIMIT=80
MEMORY_LIMIT=80
DISK_LIMIT=80

CPU=$(LC_ALL=C mpstat 1 1 | awk '/Average:/ {printf "%.0f", 100-$NF}')
MEMORY=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Timestamp: $(date '+%Y-%m-%d %H:%M:%S')"
echo "CPU Usage: ${CPU}%"
echo "Memory Usage: ${MEMORY}%"
echo "Disk Usage: ${DISK}%"

if (( CPU >= CPU_LIMIT )); then
    echo "WARNING: High CPU usage"
fi

if (( MEMORY >= MEMORY_LIMIT )); then
    echo "WARNING: High memory usage"
fi

if (( DISK >= DISK_LIMIT )); then
    echo "WARNING: High disk usage"
fi

if systemctl is-active --quiet nginx; then
    echo "Nginx: Running"
else
    echo "WARNING: Nginx is not running"
fi

if (( CPU < CPU_LIMIT && MEMORY < MEMORY_LIMIT && DISK < DISK_LIMIT )) && systemctl is-active --quiet nginx; then
    echo "System Status: Healthy"
else
    echo "System Status: Warning"
fi
