#!/usr/bin/env bash
# System Information Script

echo "======= SystemInfo ======="

echo "Username: $(whoami)"
echo "Hostname: $(hostname)"
echo "Kernel: $(uname -r)"
echo "Architecture: $(uname -m)"
echo "Date: $(date)"

echo "======= MemoryInfo ======="

free -h