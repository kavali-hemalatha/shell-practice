#!/bin/bash

R="\e[31m"
G="\e[32m" 
Y="\e[33m"
N="\e[0m"

LOGS_DIR="/home/ec2-user/logs"
LOGS_FILE="$LOGS_DIR/$0_$(date +'%Y%m%d_%H%M%S').log"

if [ ! -d "$LOGS_DIR" ]; then
    echo -e "$LOGS_DIR does not exist"
    exit 1
fi

FILES_TO_DELETE=$(find "$LOGS_DIR" -type f -name "*.log" -mtime +15)

if [ -z "$FILES_TO_DELETE" ]; then
    echo -e "$Y No log files older than 15 days found in $LOGS_DIR $N"
else
    while IFS= read -r filepath; do
        #process each line here
        echo -e "$Y Deleting file: $filepath $N" | tee -a "$LOGS_FILE"
        rm -f "$filepath"
        echo -e "$G Deleted file: $filepath $N" | tee -a "$LOGS_FILE"
    done <<< "$FILES_TO_DELETE"
fi