#!/bin/bash

USERID=$(id -u)
LOGS_DIR="/var/log/shell-practice-logs"
LOG_FILE="$LOGS_DIR/script_logs_$(date +'%Y%m%d_%H%M%S').log"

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

dnf install nginx -y | tee -a "$LOG_FILE"
VALIDATE $? "Nginx web server"

dnf install mysql-server -y | tee -a "$LOG_FILE"
VALIDATE $? "MySQL server"

dnf install nodejs -y | tee -a "$LOG_FILE"
VALIDATE $? "Node.js"

