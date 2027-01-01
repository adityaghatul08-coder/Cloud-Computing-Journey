import psutil
import shutil
from datetime import datetime
from pathlib import Path

cpu = psutil.cpu_percent(interval=1)
memory = psutil.virtual_memory()
disk = shutil.disk_usage("/")

timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

report = (
    f"[{timestamp}] "
    f"CPU: {cpu}% | "
    f"RAM: {memory.percent}% | "
    f"Disk: {disk.used / disk.total * 100:.1f}%"
)

print(report)

log_dir = Path("logs")
log_dir.mkdir(exist_ok=True)

with open(log_dir / "python-resource-monitor.log", "a") as file:
    file.write(report + "\n")
