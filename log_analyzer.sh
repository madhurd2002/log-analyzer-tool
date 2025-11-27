#!/bin/bash

LOG_FILE="/var/log/syslog"

OUTPUT_FILE="/var/log/log_analyzer_report.log"

write() {
    echo "$(date): $1" >> $OUTPUT_FILE
}

echo "========= Log Analysis Report: $(date) =========" > $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

warnings=$(grep -i "warning" $LOG_FILE | wc -l)
write "Total warnings: $warnings"

errors=$(grep -i "error" $LOG_FILE | wc -l)
write "Total errors: $errors"

failed_logins=$(grep -i "failed" /var/log/auth.log 2>dev/null | wc -l)
write "Failed Login Attempts: $failed_logins"

kernel_issues=$(grep -i "kernel" $LOG_FILE | wc -l)
write "kernel related messages: $kernel_issues"

common_error=$(grep -i "error" $LOG_FILE | awk '{print $0}' | sort | uniq -c | sort -nr | head -1)
write "Most common error: $common_error"

echo "" >> $OUTPUT_FILE
write "Log Analysis Completed"

echo "================================================" >> $OUTPUT_FILE

echo "Analysis complete. Report saved in $OUTPUT_FILE"

