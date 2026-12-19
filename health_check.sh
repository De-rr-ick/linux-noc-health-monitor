#!/bin/bash
# NOC System Health & Log Triage Monitor

LOG_FILE="${1:-logs/server.log}"
REPORT_FILE="${2:-health_report.txt}"
ERROR_THRESHOLD=2

if [ ! -f "$LOG_FILE" ]; then
    echo "CRITICAL: Log file '$LOG_FILE' not found."
    exit 1
fi

{
    echo "=== NOC SYSTEM HEALTH & LOG TRIAGE REPORT ==="
    echo "Timestamp : $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Host      : $(hostname)"
    echo ""
    echo "--- System Load & Uptime ---"
    uptime
    echo ""
    echo "--- Memory Utilization ---"
    free -h
    echo ""
    echo "--- Root Disk Utilization ---"
    df -h /
    echo ""
    echo "--- Log Error Triage ($LOG_FILE) ---"
    ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
    echo "Total ERROR entries: $ERROR_COUNT (Threshold:$ERROR_THRESHOLD)"
    echo ""
    echo "Top Recurring Errors:"
    grep "ERROR" "$LOG_FILE" | cut -d' ' -f4- | sort | uniq -c | sort -nr
} > "$REPORT_FILE"

echo "Report generated: $REPORT_FILE"

if [ "$ERROR_COUNT" -gt "$ERROR_THRESHOLD" ]; then
    echo "ALERT: Error count ($ERROR_COUNT) exceeded threshold ($ERROR_THRESHOLD)!"
    exit 2
else
    echo "OK: System error count within acceptable limits."
    exit 0
fi
