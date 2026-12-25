#!/bin/bash

echo "Network Service Monitoring Tool"
echo "Date: $(date)"

echo "1. Default Gateway"
ip route | grep default

echo "2. DNS Resolution"
nslookup google.com

echo "3. Listening Ports"
ss -tuln

echo "4. Website Availability"
curl -I --max-time 10 https://google.com

echo "5. Network Routing Table"
ip route

echo "6. Internet Connectivity"
ping -c 4 google.com

echo "Network Monitoring Completed"
