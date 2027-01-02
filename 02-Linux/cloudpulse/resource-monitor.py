import psutil
import shutil
import configparser
from datetime import datetime
from pathlib import Path

config = configparser.ConfigParser()
config.read("python-alert-config.conf")

cpu = psutil.cpu_percent(interval=1)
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

alerts = []

for resource, usage in metrics.items():
    warning = config.getfloat(resource, "WARNING")
    critical = config.getfloat(resource, "CRITICAL")

    print(f"{resource}: {usage:.1f}%")

    if usage >= critical:
        alerts.append(f"CRITICAL: {resource} usage is {usage:.1f}%")
    elif usage >= warning:
        alerts.append(f"WARNING: {resource} usage is {usage:.1f}%")

log_dir = Path("logs")
log_dir.mkdir(exist_ok=True)

with open(log_dir / "python-resource-monitor.log", "a") as file:
    file.write(f"[{timestamp}] {metrics}\n")

if alerts:
    with open(log_dir / "python-alerts.log", "a") as file:
        for alert in alerts:
            message = f"[{timestamp}] {alert}"
            print(message)
            file.write(message + "\n")
else:
    print("Status: All resources within configured thresholds.")
