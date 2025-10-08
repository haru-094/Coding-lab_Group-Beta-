#!/bin/sh

#Path that make it easier and simplier to code
active_dir="active_logs"
archived_dir="archived_logs"

#Prompt menu for user to select
echo "Select log to archive: "
echo "1) Heart_rate_log"
echo "2) Temperature_log"
echo "3) Water_usage_log"
read -p "Enter choice (1-3): " selection
echo ""

#Add timestamp
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

#select a file based on choice
case $selection in
    1)
        log_file="heart_rate_log.log"
        subdir="heart_rate_data_archive"
        base_name="heart_rate"
        ;;
    2)
        log_file="temperature_log.log"
        subdir="temperature_data_archive"
        base_name="temperature"
        ;;
    3)
        log_file="water_usage_log.log"
        subdir="water_usage_data_archive"
        base_name="water_usage"
        ;;
    *)
       echo "Invalid Input. Please select 1, 2, or 3"
       exit 1
       ;;
esac

#Use variable path for easier coding
active_path="$active_dir/$log_file"
archived_path="$archived_dir/$subdir"

#Output if the file doesn't exist
if [ ! -f "$active_path" ]; then
    echo "Error: File disappeared when Thanos snapped his finger!"
    exit 1
fi

#code for output if the directory doesn't exist
if [ ! -d "$archived_path" ]; then
    echo "Thanos snapped his finger so directory disappeared. Creating it..."
    mkdir -p "$archive_path" || {
        echo "Failed to create archive directory."
        exit 1
    }
fi

#Adding timestamp to the name of the log file
timestamp=$(date +"%Y-%m-%d_%H:%M:%S")
archived_file="${archive_path}/${base_name}_${timestamp}.log"

#Show Archive process
echo "Archiving ${base_name}.log..."
mv "$active_path" "$archived_file" || { echo "Error: Failed to archive log."; exit 1; }
touch "$active_path"

#Print success message
echo "Successfully archived to ${subdir}/${base_name}_${timestamp}.log"
