#!/usr/bin/env python3

import subprocess
import shutil
import os


def get_media():
    try:
        status = subprocess.check_output(
            ["playerctl", "status"], stderr=subprocess.DEVNULL
        ).decode().strip()
        if status == "Playing" or status == "Paused":
            meta = subprocess.check_output(
                ["playerctl", "metadata", "--format", "{{ artist }} - {{ title }}"],
                stderr=subprocess.DEVNULL
            ).decode().strip()
            if meta and meta != " - ":
                icon = "󰎈" if status == "Playing" else "󰏤"
                return f"{icon} {meta}"
    except Exception:
        pass
    return None


def get_ram():
    try:
        with open("/proc/meminfo") as f:
            lines = {line.split(":")[0]: int(line.split()[1]) for line in f}
        total = lines["MemTotal"]
        available = lines["MemAvailable"]
        used = total - available
        used_gb = used / 1024 / 1024
        total_gb = total / 1024 / 1024
        percent = int(used / total * 100)
        return f"󰍛 {used_gb:.1f}/{total_gb:.1f}GB ({percent}%)"
    except Exception:
        return "󰍛 N/A"


def get_cpu():
    try:
        with open("/proc/stat") as f:
            line = f.readline().split()
        user, nice, system, idle, iowait = int(line[1]), int(line[2]), int(line[3]), int(line[4]), int(line[5])
        total = user + nice + system + idle + iowait
        used = total - idle - iowait
        percent = int(used / total * 100)
        return f"󰻠 {percent}%"
    except Exception:
        return "󰻠 N/A"


def get_storage():
    try:
        stat = os.statvfs("/")
        total = stat.f_blocks * stat.f_frsize
        free = stat.f_bfree * stat.f_frsize
        used = total - free
        used_gb = used / 1024 ** 3
        total_gb = total / 1024 ** 3
        percent = int(used / total * 100)
        return f"󰋊 {used_gb:.0f}/{total_gb:.0f}GB ({percent}%)"
    except Exception:
        return "󰋊 N/A"


media = get_media()
if media:
    print(media)
else:
    cpu = get_cpu()
    ram = get_ram()
    storage = get_storage()
    print(f"{cpu}   {ram}   {storage}")
