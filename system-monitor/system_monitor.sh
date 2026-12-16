
#!/bin/bash

# System Health Monitoring Script

echo "================================="
echo "     SYSTEM HEALTH MONITOR"
echo "================================="

LOG_FILE="system_health.log"

# Function to check CPU usage
read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat
total1=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle1=$((idle + iowait))

sleep 1

read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat
total2=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle2=$((idle + iowait))

total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

CPU_USAGE=$(( (total_diff - idle_diff) * 100 / total_diff ))

# Memory usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

# Disk usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Running processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

# Display results
echo "CPU Usage: $CPU_USAGE%"
echo "Memory Usage: $MEMORY_USAGE%"
echo "Disk Usage: $DISK_USAGE%"
echo "Running Processes: $PROCESS_COUNT"

# Alert function
check_threshold() {
    if [ "$1" -gt "$2" ]; then
        echo "ALERT: $3 is above threshold!" | tee -a "$LOG_FILE"
    else
        echo "OK: $3 is normal." | tee -a "$LOG_FILE"
    fi
}

echo "---------- ALERT REPORT ----------"

check_threshold "$CPU_USAGE" 80 "CPU Usage"
check_threshold "$MEMORY_USAGE" 80 "Memory Usage"
check_threshold "$DISK_USAGE" 80 "Disk Usage"
check_threshold "$PROCESS_COUNT" 200 "Running Processes"

echo "Monitoring completed."

