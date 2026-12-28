#!/bin/bash

echo "Server Health Report"
echo "Date: $(date)"
echo "Hostname: $(hostname)"

echo
echo "CPU Usage"
top -bn1 | grep "Cpu(s)"

echo
echo "Memory Usage"
free -h

echo
echo "Disk Usage"
df -h /

echo
echo "System Uptime"
uptime

echo
echo "Nginx Status"
service nginx status
