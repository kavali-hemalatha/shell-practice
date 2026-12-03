#!/bin/bash

USERID=$(id -u)

LOGS_DIR="/var/log/shell-practice-logs"
LOG_FILE="$LOGS_DIR/$0_$(date +'%Y%m%d_%H%M%S').log"

R='\e[31m'
G='\e[32m'
Y='\e[33m'
B='\e[34m'
N='\e[0m'

mkdir -p "$LOGS_DIR"

# Display output on terminal and save to log file
exec > >(tee -a "$LOG_FILE") 2>&1

if [ "$USERID" -ne 0 ]
then
    echo -e "${R}ERROR: Please run this script with root privileges.${N}"
    exit 1
fi

VALIDATE() {
    if [ "$1" -eq 0 ]
    then
        echo -e "${G}$2 installed successfully.${N}"
    else
        echo -e "${R}Failed to install $2.${N}"
        exit 1
    fi
}

for package in "$@"
do
    if dnf list installed "$package" &>/dev/null
    then
        echo -e "${Y}$package is already installed. Skipping...${N}"
    else
        echo -e "${B}$package is not installed. Installing...${N}"

        dnf install "$package" -y
        VALIDATE $? "$package"
    fi
done