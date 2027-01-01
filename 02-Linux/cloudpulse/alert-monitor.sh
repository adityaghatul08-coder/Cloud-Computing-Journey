#!/bin/bash

BASE_DIR="$(dirname "$0")"
CONFIG_FILE="$BASE_DIR/alert-config.conf"
LOG_FILE="$BASE_DIR/logs/alerts.log"

source "$CONFIG_FILE"

CPU=$(top -bn1 | awk -F'[, ]+' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i=="id") print 100-$(i-1)}')
RAM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

check_alert() {
    RESOURCE=$1
    USAGE=$2
    WARNING=$3
    CRITICAL=$4

    if (( USAGE >= CRITICAL )); then
        LEVEL="CRITICAL"
    elif (( USAGE >= WARNING )); then
        LEVEL="WARNING"
    else
        return
    fi

    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$TIMESTAMP] $LEVEL: $RESOURCE usage is ${USAGE}%" | tee -a "$LOG_FILE"
}

check_alert "CPU" "${CPU%.*}" "$CPU_WARNING" "$CPU_CRITICAL"
check_alert "RAM" "$RAM" "$RAM_WARNING" "$RAM_CRITICAL"
check_alert "DISK" "$DISK" "$DISK_WARNING" "$DISK_CRITICAL"
