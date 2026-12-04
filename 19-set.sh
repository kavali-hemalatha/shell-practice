#!/bin/bash
#set -e #exit on error
#set -x #trace execution
#set -ex #trace execution and exit on error
set -u #treat unset variables as errors

USERID=$(id -u)
LOGS_DIR="/var/log/shell-practice-logs"
LOG_FILE="$LOGS_DIR/$0_$(date +'%Y%m%d_%H%M%S').log"
R='\e[31m' # Red
G='\e[32m' # Green
Y='\e[33m' # Yellow
B='\e[34m' # Blue
N='\e[0m'  # No Color

mkdir -p "$LOGS_DIR"

if [ "$USERID" -ne 0 ]; then
    echo -e "${R}This script must be run as root. Please run with sudo.${N}" | tee -a "$LOG_FILE"
    exit 1
fi

VALIDATE(){
    if [ $1 -eq 0 ]; then
        echo -e "${G}$2 installed successfully.${N}" | tee -a "$LOG_FILE"
    else
        echo -e "${R}Failed to install $2. Please check.${N}" | tee -a "$LOG_FILE"
        exit 1
    fi
}

for package in "$@"
do
    dnf list installed "$package" &>>$LOG_FILE
    if [ $? -eq 0 ]; then
        echo -e "${Y}$package is already installed. Skipping...${N}"
    else
        echo -e "${B}$package is not installed. Installing...${N}"
        dnf install "$package" -y &>>"$LOG_FILE"
       # VALIDATE $? "$package"
    fi
done