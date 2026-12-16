
#!/bin/bash

<<comment

4. Application Health Checker:

Please write a script that can check the uptime of an
application and determine if it is functioning correctly
or not.

The script must accurately assess the application's
status by checking HTTP status codes.

It should be able to detect if the application is:

1. UP - Meaning it is functioning correctly.
2. DOWN - Meaning it is unavailable or not responding.

The script should use HTTP status codes to determine
the application's health.

comment
#============ Application Uptime Monitoring Script ===============================


# Application URL
APP_URL="${1:-}"

# Monitoring interval in seconds
CHECK_INTERVAL="${2:-60}"

# Request timeout
TIMEOUT=10

# Log file
LOG_FILE="uptime_monitor.log"

# Monitoring counters
TOTAL_CHECKS=0
UP_COUNT=0
DOWN_COUNT=0


# Input validation


if [ -z "$APP_URL" ]; then
    echo "Usage: $0 <application_url> [interval_seconds]"
    echo "Example: $0 http://34.224.25.84 60"
    exit 1
fi

if ! [[ "$CHECK_INTERVAL" =~ ^[1-9][0-9]*$ ]]; then
    echo "ERROR: Monitoring interval must be a positive integer."
    exit 1
fi

# Verify the required tool
if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: cURL is not installed."
    echo "Install it using: sudo apt install curl"
    exit 1
fi


#Log operation

log_message() {
    local MESSAGE="$1"

    echo "$(date '+%Y-%m-%d %H:%M:%S') - $MESSAGE" \
        | tee -a "$LOG_FILE"
}


# Application health check


check_application() {

    TOTAL_CHECKS=$((TOTAL_CHECKS + 1))

    # Send HTTP request and capture status code
    CURL_RESULT=$(curl -sS -L \
        --connect-timeout "$TIMEOUT" \
        --max-time "$TIMEOUT" \
        -o /dev/null \
        -w '%{http_code} %{time_total}' \
        "$APP_URL" 2>/dev/null)

    CURL_EXIT=$?

    HTTP_CODE=$(echo "$CURL_RESULT" | awk '{print $1}')
    RESPONSE_TIME=$(echo "$CURL_RESULT" | awk '{print $2}')

    # Check HTTP response
    if [ "$CURL_EXIT" -eq 0 ] &&
       [[ "$HTTP_CODE" =~ ^2[0-9][0-9]$ ]]; then

        UP_COUNT=$((UP_COUNT + 1))

        log_message "STATUS: UP | HTTP CODE: $HTTP_CODE | RESPONSE TIME: ${RESPONSE_TIME}s"

    else

        DOWN_COUNT=$((DOWN_COUNT + 1))

        if [ "$CURL_EXIT" -ne 0 ]; then
            HTTP_CODE="${HTTP_CODE:-000}"
            log_message "STATUS: DOWN | HTTP CODE: $HTTP_CODE | Connection failed or timed out."
        else
            log_message "STATUS: DOWN | HTTP CODE: $HTTP_CODE | Unexpected HTTP response."
        fi
    fi
}


# Final Monitoring Report

generate_report() {

    log_message "=========================================="
    log_message "APPLICATION UPTIME MONITORING REPORT"
    log_message "Application: $APP_URL"
    log_message "Total Checks: $TOTAL_CHECKS"
    log_message "Successful Checks: $UP_COUNT"
    log_message "Failed Checks: $DOWN_COUNT"

    if [ "$TOTAL_CHECKS" -gt 0 ]; then

        UPTIME=$(awk -v up="$UP_COUNT" -v total="$TOTAL_CHECKS" \
            'BEGIN {printf "%.2f", (up/total)*100}')

        log_message "Application Uptime: ${UPTIME}%"

    fi

    log_message "Monitoring Stopped."
    log_message "=========================================="
}

# ==========================================
# Main Function
# ==========================================

main() {

    log_message "Starting Application Uptime Monitoring"
    log_message "Target URL: $APP_URL"
    log_message "Check Interval: $CHECK_INTERVAL seconds"

    # Generate report when script is stopped
    trap 'generate_report; exit 0' INT TERM

    while true; do

        check_application

        sleep "$CHECK_INTERVAL"

    done
}

# Execute Main Function
main
