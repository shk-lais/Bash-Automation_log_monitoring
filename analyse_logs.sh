#!/bin/bash

LOG_DIR="/home/lais/logs"
ERROR_PATTERNS=("ERROR" "FATAL" "CRITICAL")
REPORT_FILE="/home/lais/logs/log_analysis_report.txt"

echo -e "\n analysing log files" > "$REPORT_FILE"
echo "======================" >> "$REPORT_FILE"

echo -e "\n List of log files updated in last 48 hours" >> "$REPORT_FILE"
LOG_FILES=$(find $LOG_DIR -name "*.log" -mtime -2)
echo $LOG_FILES >> "$REPORT_FILE"

for LOG_FILE in $LOG_FILES; do

    echo -e "\n" >> "$REPORT_FILE"
    echo " " >> "$REPORT_FILE"
    echo "------------------$LOG_FILE-----------------------" >> "$REPORT_FILE"
    echo " " >> "$REPORT_FILE"
    for PATTERN in ${ERROR_PATTERNS[@]}; do

        echo -e "\n searching $PATTERN in $LOG_FILE file" >> "$REPORT_FILE"
        grep "$PATTERN" "$LOG_FILE" >> "$REPORT_FILE"

        echo -e "\n number of $PATTERN in $LOG_FILE file" >> "$REPORT_FILE"

        ERROR_COUNT=$(grep -c "$PATTERN" "$LOG_FILE")
        echo $ERROR_COUNT >> "$REPORT_FILE"

        if [ "$ERROR_COUNT" -gt 10 ]; then
            echo -e "\n ⚠️ Action Required! Too many $PATTERN issues in file $LOG_FILE"
        fi

    done

done

echo -e "\n log analysis completed and report saved in: $REPORT_FILE"