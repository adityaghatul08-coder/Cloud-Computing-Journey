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
- CPU usage monitoring
- RAM usage monitoring
- Disk usage monitoring
- Python-based resource monitoring using psutil
- Configurable WARNING and CRITICAL thresholds
- Timestamped alert logging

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

Run the Python resource monitor:

```bash
python resource-monitor.py
```

The monitor collects CPU, RAM, and disk usage and checks them against the configured thresholds.

## Alert Configuration

Edit `python-alert-config.conf` to configure warning and critical thresholds.

Example:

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
```

Alerts are recorded in:

- `logs/python-resource-monitor.log` – Resource monitoring history.
- `logs/python-alerts.log` – WARNING and CRITICAL alerts.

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
