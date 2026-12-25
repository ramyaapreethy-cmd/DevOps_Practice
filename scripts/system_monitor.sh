#!/bin/bash

echo "SYSTEM MONITOR"
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"
echo "CPU Load:"
cat /proc/loadavg
echo "Memory Usage:"
free -h
echo "Disk Usage:"
df -h
