#!/bin/bash

USERID=$(id -u)

if [ "$USERID" -ne 0 ]; then
    echo "This script must be run as root. Please run with sudo."
    exit 1
fi

VALIDATE(){
    if [ $1 -eq 0 ]; then
        echo "$2 installed successfully."
    else
        echo "Failed to install $2. Please check."
        exit 1
    fi
}

dnf install nginx -y
VALIDATE $? "Nginx web server"

dnf install mysql-server -y
VALIDATE $? "MySQL server"

dnf install nodejs -y
VALIDATE $? "Node.js"