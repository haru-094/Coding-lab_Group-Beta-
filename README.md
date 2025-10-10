
## Hospital Data Monitoring With Archive System
This project is automated log management system that his job to collect data and analyze with real time patient health metrics, and that is simulated from hosiptal environment.
It's interactive shell scripting that have lo file processing and data analysis.

## Feature
* Real time collecting data getting form python script
* Interactive log archiving with user friendly allow the user to select a log file, archive it with timestamp.
* Automated reporting with analysis result append to a centeral report

## System Initialization & Setup
1. Clone the repository
```
git clone https://github.com/haru-094/Coding-lab_Group-Beta-.git
cd Coding-lab_Group-Beta
```
2. Create Directory
```
mkdir -p hosiptal_data
```
3. start python script to make simulated in diffrent terminal
```
python3 heart_monitor.py start
python3 temp_sensor.py start
python3 water_meter.py start
```
4. Verfiy file
```
tail -f hosiptal_data/active_logs/heart_rate.log
```

## How to use the shell script

1. make the file executable 
```
chmod u+x archive_log.sh analyze_log.sh

```
2. Run the Archive log & show menu and promot for number
```
./archive_log.sh
Select log to archive:
1) Heart_rate_log
2) Temperature_log
3) Water_usage_log
Enter choice (1-3):
```
3. Run the analyzing log & show menu and promot for number
```
./analyze_log.sh
Select log file to analyze:
1) Heart Rate
2) Temperature
3) Water Usage
Enter choice (1-3):
```
## Example of the usage 

```
./archive_logs.sh
Select log to archive: 
1) Heart_rate_log
2) Temperature_log
3) Water_usage_log
Enter choice (1-3): 3

Archiving water_usage.log...
Successfully archived to water_usage_data_archive/water_usage_2025-10-10_08:39:10.log

```
```
./analyze_logs.sh
Select log file to analyze:
1) Heart Rate
2) Temperature
3) Water Usage
Enter choice (1-3): 1
Analyzing Heart Rate log...
✅ Analysis complete. Results saved to reports/analysis_report.txt
```
