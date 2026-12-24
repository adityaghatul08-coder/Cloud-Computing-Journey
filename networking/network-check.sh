
#!/bin/bash

echo "Network Diagnostic Toolkit"
echo "Date: $(date)"

echo "1. Hostname"
hostname

echo "2. IP Address"
ip -br addr

echo "3. Internet Connectivity"
ping -c 4 google.com

echo "4. DNS Resolution"
nslookup google.com

echo "5. Routing Table"
ip route

echo "6. Listening Ports"
ss -tuln

echo "7. HTTPS Connectivity"
curl -I --max-time 10 https://google.com

echo "8. Network Path"
traceroute -m 10 -w 1 google.com

echo "Network Diagnostics Completed"
