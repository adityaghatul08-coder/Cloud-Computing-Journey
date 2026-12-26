#!/bin/bash

echo "Server Health Check"
date

echo "NGINX Status:"
if pgrep -x nginx > /dev/null; then
    echo "NGINX is running"
else
    echo "NGINX is not running"
fi

echo "Port 80:"
if ss -ltn 'sport = :80' | grep -q LISTEN; then
    echo "Port 80 is listening"
else
    echo "Port 80 is unavailable"
fi

echo "HTTP Status:"
status=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 http://localhost)

if [ "$status" = "200" ]; then
    echo "Website is healthy"
else
    echo "Website unavailable or unhealthy: $status"
fi

echo "Memory Usage:"
free -h

echo "Disk Usage:"
df -h /
