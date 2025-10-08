#!/bin/bash

heart_rate = ""
temperature = ""
water_usage = ""

echo "Select log file to analyze: "
echo "1) Heart Rate (heart_rate.log)"
echo "2) Temperature (temperature.log)"
echo "3) Water Usage (water_usage.log)"
read -p "choose one choice " user_choice

case $user_choice in
        1)
                echo "task 1"
                ;;
        2)
                echo "task 2"
                ;;
        3)
                echo "task 3"
                ;;
        *)
                echo "invaild choice"
                ;;
esac
