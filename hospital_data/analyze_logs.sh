
#!/usr/bin/env bash
# analyze_logs.sh

ACTIVE_DIR="active_logs"
REPORT_DIR="reports"
REPORT_FILE="${REPORT_DIR}/analysis_report.txt"

# Make sure reports directory exists
mkdir -p "$REPORT_DIR"

# Menu for user
echo "Select log file to analyze:"
echo "1) Heart Rate"
echo "2) Temperature"
echo "3) Water Usage"
read -r -p "Enter choice (1-3): " choice

case "$choice" in
  1) LOGFILE="${ACTIVE_DIR}/heart_rate.log"; LABEL="Heart Rate";;
  2) LOGFILE="${ACTIVE_DIR}/temperature.log"; LABEL="Temperature";;
  3) LOGFILE="${ACTIVE_DIR}/water_usage.log"; LABEL="Water Usage";;
  *) echo "Invalid choice. Please enter 1–3."; exit 1;;
esac

# Check file exists
if [ ! -f "$LOGFILE" ]; then
  echo "Error: $LOGFILE not found."
  exit 1
fi

# Analysis starts
echo "Analyzing $LABEL log..."

{
  echo "Analysis Report for $LABEL"
  echo "File analyzed: $LOGFILE"
  echo "Time: $(date)"
  echo ""

  echo "Device usage counts:"
  awk '{print $2}' "$LOGFILE" | sort | uniq -c | sort -nr

  echo ""
  echo "First entry: $(head -n1 "$LOGFILE")"
  echo "Last entry:  $(tail -n1 "$LOGFILE")"
  echo "======================================"
  echo ""
} >> "$REPORT_FILE"

<<<<<<< HEAD
echo "Analysis complete. Results saved to $REPORT_FILE"
=======
echo "Analysis complete. Results saved to $REPORT_FILE"

#!/bin/bash

echo "Select log file to analyze: "
echo "1) Heart Rate (heart_rate.log)"
echo "2) Temperature (temperature.log)"
echo "3) Water Usage (water_usage.log)"
read -p "choose one choice " user_choice

case $user_choice in
        1)
                log_file="active_logs/heart_rate_log.log"
                ;;
        2)
                log_file="active_logs/temperature_log.log"
                ;;
        3)
                log_file="active_logs/water_usage_log.log"
                ;;
        *)
                echo "invaild choice"
		exit 1
                ;;
esac

if [ ! -f $log_file ]; then
	echo "$log_file not found"
else
	report="reports/analysis_report.txt"
	current_time_date=$(date "+%Y-%m-%d %H:%M:%S")
	counts=$(awk '{print $2}' "$log_file" | sort | uniq -c)
	first_time=$(awk 'NR==1 {print $1}' "$log_file")
	last_time=$(awk 'END {print $1}' "$log_file")

	echo "Analysis report with in ($current_time_date)" >> $report
	echo "The log file name : $log_file" >> $report
	echo "The device conuts entry is : $counts" >> $report
	echo "The first entry time and date is: $first_time" >> $report
	echo "The last entry time and date is: $last_time" >> $report
	echo ""
	echo "All the analysis appended complete in  $report"
fi
>>>>>>> f4fb7f556cadefc10235f75440237dc8dc74942b
