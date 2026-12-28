# Server Health Monitor

A Bash-based Linux server monitoring tool with resource monitoring, threshold-based alerts, and automated logging.

## Features

- CPU, memory, and disk usage monitoring
- Nginx service status monitoring
- System uptime tracking
- Resource utilization alerts
- Automated monitoring every five minutes
- Timestamped log generation

## Technologies

- Linux
- Bash
- Nginx
- Cron
- Sysstat

## Alert Thresholds

| Resource | Threshold |
|---|---|
| CPU | 80% |
| Memory | 80% |
| Disk | 80% |

## Sample Output

```
CPU Usage: 0%
Memory Usage: 14%
Disk Usage: 1%
Nginx: Running
System Status: Healthy
```

## Use Cases

- Linux server administration
- Cloud infrastructure monitoring
- Service availability monitoring
- Resource utilization tracking
- Automated system health checks
