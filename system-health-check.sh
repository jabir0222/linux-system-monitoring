#!/bin/bash

# ===== System Health Monitoring Script with Email Alerts =====
# Author: Md Jabir

# Thresholds
CPU_THRESHOLD=80
RAM_THRESHOLD=80
DISK_THRESHOLD=90

# Email address (alerts will be sent here)
EMAIL="mdjabir.official1@gmail.com"

echo "===== System Health Check ====="

# ---- CPU Usage ----
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
CPU_INT=${CPU_USAGE%.*}
echo "CPU Usage: $CPU_INT %"

if [ "$CPU_INT" -gt "$CPU_THRESHOLD" ]; then
  echo "High CPU Usage Detected: $CPU_INT %" | mail -s "⚠️ ALERT: CPU Usage High" $EMAIL
fi

# ---- RAM Usage ----
RAM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
RAM_INT=${RAM_USAGE%.*}
echo "RAM Usage: $RAM_INT %"

if [ "$RAM_INT" -gt "$RAM_THRESHOLD" ]; then
  echo "High RAM Usage Detected: $RAM_INT %" | mail -s "⚠️ ALERT: RAM Usage High" $EMAIL
fi

# ---- Disk Usage ----
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
echo "Disk Usage: $DISK_USAGE %"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
  echo "Low Disk Space Detected: $DISK_USAGE %" | mail -s "⚠️ ALERT: Low Disk Space" $EMAIL
fi

