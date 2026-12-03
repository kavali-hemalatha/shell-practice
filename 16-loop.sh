#!/bin/bash

USERID=$(id -u)
LOGS_DIR="/var/log/shell-practice-logs"
LOG_FILE="$LOGS_DIR/$0_$(date +'%Y%m%d_%H%M%S').log"

mkdir -p "$LOGS_DIR"

if [ "$USERID" -ne 0 ]; then
    echo "This script must be run as root. Please run with sudo." | tee -a "$LOG_FILE"
    exit 1
fi

VALIDATE(){
    if [ $1 -eq 0 ]; then
        echo "$2 installed successfully." | tee -a "$LOG_FILE"
    else
        echo "Failed to install $2. Please check." | tee -a "$LOG_FILE"
        exit 1
    fi
}

for package in "$@"
do
   dnf list installed "$package" &>>$LOG_FILE
    if [ $? -eq 0 ]; then
        echo "$package is already installed. Skipping..." &>>$LOG_FILE
    else
        echo "$package is not installed. Installing..." &>>$LOG_FILE
        dnf install "$package" -y &>>$LOG_FILE
        VALIDATE $? "$package"
    fi
done