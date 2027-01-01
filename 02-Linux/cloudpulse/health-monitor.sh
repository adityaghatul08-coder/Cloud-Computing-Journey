
#!/bin/bash

LOG_FILE="$(dirname "$0")/logs/health-monitor.log"

while true
do
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

    if systemctl is-active --quiet nginx; then
        echo "[$TIMESTAMP] NGINX is running" | tee -a "$LOG_FILE"
    else
        echo "[$TIMESTAMP] NGINX is DOWN. Attempting recovery..." | tee -a "$LOG_FILE"

        sudo systemctl restart nginx

        sleep 3

        if systemctl is-active --quiet nginx; then
            echo "[$TIMESTAMP] NGINX recovered successfully" | tee -a "$LOG_FILE"
        else
            echo "[$TIMESTAMP] Recovery FAILED" | tee -a "$LOG_FILE"
        fi
    fi

    sleep 30
done
