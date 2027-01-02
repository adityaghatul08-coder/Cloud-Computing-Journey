import psutil
import shutil
import configparser
from datetime import datetime
from pathlib import Path

config = configparser.ConfigParser()
config.read("python-alert-config.conf")

interval = config.getint("MONITOR", "INTERVAL")

if interval < 1:
    raise ValueError("Monitoring interval must be at least 1 second.")

log_dir = Path("logs")
log_dir.mkdir(exist_ok=True)

alert_states = {
    "CPU": "NORMAL",
    "RAM": "NORMAL",
    "DISK": "NORMAL"
}

def monitor():
    while True:
        cpu = psutil.cpu_percent(interval=interval)
        memory = psutil.virtual_memory().percent

        disk_info = shutil.disk_usage("/")
        disk = (disk_info.used / disk_info.total) * 100

        timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

        metrics = {
            "CPU": cpu,
            "RAM": memory,
            "DISK": disk
        }

        print(f"\n[{timestamp}] Resource Monitoring")
        print("-" * 45)

        with open(log_dir / "python-resource-monitor.log", "a") as file:
            file.write(f"[{timestamp}] {metrics}\n")

        for resource, usage in metrics.items():
            warning = config.getfloat(resource, "WARNING")
            critical = config.getfloat(resource, "CRITICAL")

            if usage >= critical:
                severity = "CRITICAL"
            elif usage >= warning:
                severity = "WARNING"
            else:
                severity = "NORMAL"

            print(f"{resource}: {usage:.1f}% [{severity}]")

            previous = alert_states[resource]

            if severity != previous:
                if severity == "NORMAL":
                    message = f"[{timestamp}] RECOVERED: {resource} usage returned to normal at {usage:.1f}%"
                else:
                    message = f"[{timestamp}] {severity}: {resource} usage is {usage:.1f}%"

                print(message)

                if severity != "NORMAL" or previous != "NORMAL":
                    with open(log_dir / "python-alerts.log", "a") as file:
                        file.write(message + "\n")

                alert_states[resource] = severity

try:
    print(f"Continuous monitoring started. Interval: {interval} seconds.")
    print("Press Ctrl+C to stop.")
    monitor()
except KeyboardInterrupt:
    print("\nMonitoring stopped.")
