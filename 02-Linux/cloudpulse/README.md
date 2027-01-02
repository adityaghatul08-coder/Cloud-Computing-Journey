# CloudPulse – Linux Resource Monitoring and Automated Service Recovery

CloudPulse is a Linux-based monitoring and service recovery project. It monitors system resources, detects service failures, generates alerts, and records monitoring and recovery events.

## Features

### Service Recovery
- NGINX service monitoring
- Automatic failure detection
- Service restart and recovery verification
- Timestamped recovery logs
- Incident reports

### Resource Monitoring
- CPU, RAM and disk usage monitoring
- Bash and Python monitoring implementations
- Continuous Python resource monitoring
- Configurable WARNING and CRITICAL thresholds
- Configurable monitoring interval
- Duplicate alert suppression
- Recovery notifications when resource usage returns to normal
- Timestamped monitoring and alert logs

## Requirements

- Ubuntu 24.04 LTS
- Python 3.12+
- Bash
- systemd
- NGINX
- Python package: psutil

## Project Structure

```text
cloudpulse/
├── service-recovery.sh
├── health-monitor.sh
├── resource-monitor.sh
├── alert-monitor.sh
├── alert-config.conf
├── resource-monitor.py
├── python-alert-config.conf
├── requirements.txt
├── README.md
├── logs/
└── reports/
```

## Python Resource Monitoring

Create and activate a virtual environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Install dependencies:

```bash
python -m pip install -r requirements.txt
```

Start continuous monitoring:

```bash
python -u resource-monitor.py
```

The Python monitor:
- Collects CPU, RAM and disk usage.
- Checks resource usage against configured thresholds.
- Runs continuously at the configured interval.
- Logs resource metrics and alerts.
- Suppresses repeated alerts while severity remains unchanged.
- Reports when a resource returns to normal.

Press `Ctrl+C` to stop monitoring.

## Alert Configuration

Edit `python-alert-config.conf` to configure thresholds and the monitoring interval.

```ini
[CPU]
WARNING=70
CRITICAL=90

[RAM]
WARNING=75
CRITICAL=90

[DISK]
WARNING=80
CRITICAL=90

[MONITOR]
INTERVAL=10
```

`INTERVAL` specifies the monitoring interval in seconds.

Alerts are recorded in:

- `logs/python-resource-monitor.log` – Resource monitoring history.
- `logs/python-alerts.log` – WARNING, CRITICAL and recovery events.

## Bash Service Recovery

Make the recovery script executable:

```bash
chmod +x service-recovery.sh
```

Run CloudPulse:

```bash
./service-recovery.sh
```

## Testing Service Recovery

Stop NGINX:

```bash
sudo systemctl stop nginx
```

Run the recovery script:

```bash
./service-recovery.sh
```

Verify recovery:

```bash
systemctl is-active nginx
```

## Logs and Reports

- `logs/recovery.log` – Recovery event history.
- `logs/` – Resource monitoring and alert logs.
- `reports/` – Timestamped recovery reports.

