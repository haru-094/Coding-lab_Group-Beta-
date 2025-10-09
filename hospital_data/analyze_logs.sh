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
  echo "======================================"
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

echo "✅ Analysis complete. Results saved to $REPORT_FILE"
