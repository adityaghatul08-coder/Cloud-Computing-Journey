
#!/bin/bash

LOG_FILE="$(dirname "$0")/logs/resource-monitor.log"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

RAM=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')

DISK=$(df / | awk 'NR==2 {print $5}')

echo "[$TIMESTAMP] CPU: ${CPU}% | RAM: ${RAM}% | Disk: ${DISK}" | tee -a "$LOG_FILE"
