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
