#!/bin/bash

LOG_FILE="$HOME/company-infrastructure-monitor.log"
exec >> "$LOG_FILE" 2>&1

APP_URL="http://127.0.0.1/health"

echo "-----------------------------------"
echo "Monitoring started: $(date)"
echo "-----------------------------------"

#Check disk usage
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk Usage: ${DISK}%"

if [ "$DISK" -gt 80  ]; then 
    echo "WARNING: Disk usage is above 80%"
fi

#Check memory usage 
MEMORY=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
echo "Memory Usage: ${MEMORY}%"

if [ "$MEMORY" -gt 80 ]; then
    echo "WARNING: Memory usage is above 80%"
fi

#Check CPU load
CPU=$(awk '{print $1}' /proc/loadavg)
echo "CPU Load: $CPU"

if awk -v cpu="$CPU" 'BEGIN {exit !(cpu > 2.0)}'; then
    echo "WARNING: CPU load is above 2.0"
fi

#Check application health
if curl -fsS "$APP_URL"; then 
    echo "Application Status: HEALTHY"
else 
    echo "WARNING: Application health check FAILED"
fi

echo "Monitoring complted: $(date)"
echo "--------------------------------------"
