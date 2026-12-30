#!/bin/bash

SERVICE="nginx"
LOG_DIR="$(dirname "$0")/logs"
REPORT_DIR="$(dirname "$0")/reports"

mkdir -p "$LOG_DIR" "$REPORT_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_FILE="$LOG_DIR/recovery.log"
REPORT_FILE="$REPORT_DIR/recovery-$TIMESTAMP.txt"

log_event() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

{
    echo "CloudPulse Service Recovery Report"
    echo "=================================="
    echo "Service: $SERVICE"
    echo "Date: $(date)"
    echo
} > "$REPORT_FILE"

if systemctl is-active --quiet "$SERVICE"; then
    STATUS="HEALTHY"
    log_event "$SERVICE is running."
else
    STATUS="FAILED"
    log_event "$SERVICE is inactive. Recovery initiated."

    if sudo systemctl restart "$SERVICE"; then
        sleep 3

        if systemctl is-active --quiet "$SERVICE"; then
            STATUS="RECOVERED"
            log_event "$SERVICE successfully recovered."
        else
            STATUS="RECOVERY_FAILED"
            log_event "$SERVICE restart failed."
        fi
    else
        STATUS="RECOVERY_FAILED"
        log_event "Unable to restart $SERVICE."
    fi
fi

{
    echo "Final Status: $STATUS"
    echo
    echo "Service Details:"
    systemctl status "$SERVICE" --no-pager 2>&1
} >> "$REPORT_FILE"

log_event "Recovery check completed. Status: $STATUS"

echo
echo "Report generated: $REPORT_FILE"
