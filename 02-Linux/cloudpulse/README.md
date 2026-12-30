
# CloudPulse – Automated Service Recovery

CloudPulse is a Linux-based service recovery module that detects inactive services, attempts automatic recovery, and records recovery events.

## Features

- NGINX service monitoring
- Automatic failure detection
- Service restart
- Recovery verification
- Timestamped logs
- Incident reports

## Requirements

- Ubuntu 24.04 LTS
- Bash
- systemd
- NGINX

## Project Structure

```text
cloudpulse/
├── service-recovery.sh
├── README.md
├── logs/
└── reports/
```

## Usage

Make the script executable:

```bash
chmod +x service-recovery.sh
```

Run CloudPulse:

```bash
./service-recovery.sh
```

## Testing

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
- `reports/` – Timestamped recovery reports.
