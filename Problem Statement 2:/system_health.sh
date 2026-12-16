
#!/bin/bash



<<comment

1. System Health Monitoring Script:

Develop a script that monitors the health of a Linux system.

It should check:

1. CPU usage
2. Memory usage
3. Disk space
4. Running processes

If any of these metrics exceed predefined thresholds
(e.g., CPU usage > 80%), the script should send
an alert to the console or a log file.

comment

# 
# ========================================== Linux System Health Monitoring Script ==========================================


# Threshold Configuration
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80
PROCESS_THRESHOLD=200

# Log File
LOG_FILE="system_health.log"

# Function to log messages
log_message() {
    local MESSAGE="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $MESSAGE" | tee -a "$LOG_FILE"
}

# Function to generate alerts
check_threshold() {
    local METRIC="$1"
    local VALUE="$2"
    local THRESHOLD="$3"

    if (( VALUE > THRESHOLD )); then
        log_message "ALERT: $METRIC is ${VALUE}%, exceeding threshold of ${THRESHOLD}%"
    else
        log_message "OK: $METRIC is ${VALUE}%"
    fi
}


# CPU Usage Monitoring


check_cpu() {
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d'.' -f1)

    log_message "Checking CPU Usage..."
    check_threshold "CPU Usage" "$CPU_USAGE" "$CPU_THRESHOLD"
}


# Memory Usage Monitoring


check_memory() {
    MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

    log_message "Checking Memory Usage..."
    check_threshold "Memory Usage" "$MEMORY_USAGE" "$MEMORY_THRESHOLD"
}


# Disk Usage Monitoring


check_disk() {
    DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

    log_message "Checking Disk Usage..."
    check_threshold "Disk Usage" "$DISK_USAGE" "$DISK_THRESHOLD"
}


# Running Process Monitoring


check_processes() {
    PROCESS_COUNT=$(ps -e --no-headers | wc -l)

    log_message "Checking Running Processes..."

    if (( PROCESS_COUNT > PROCESS_THRESHOLD )); then
        log_message "ALERT: Running processes count is $PROCESS_COUNT, exceeding threshold of $PROCESS_THRESHOLD"
    else
        log_message "OK: Running processes count is $PROCESS_COUNT"
    fi
}


# Main Function


main() {
    log_message "=========================================="
    log_message "Starting Linux System Health Monitoring"
    log_message "=========================================="

    check_cpu
    check_memory
    check_disk
    check_processes

    log_message "System Health Monitoring Completed"
    log_message "=========================================="
}

# Execute Function
main
