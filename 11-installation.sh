#!/bin/bash

USERID=$(id -u)

if [ "$USERID" -ne 0 ]; then
    echo "This script must be run as root. Please run with sudo."
    exit 1
fi

echo "Starting installation of Nginx web server..."
dnf install nginx -y

if [ $? -eq 0 ]; then
    echo "Nginx installed successfully."
else
    echo "Failed to install Nginx. Please check your network connection and package manager settings."
    exit 1
fi

echo "Installing MySQL server..."
dnf install mysql-server -y

if [ $? -eq 0 ]; then
    echo "MySQL server installed successfully."
else
    echo "Failed to install MySQL server. Please check your network connection and package manager settings."
    exit 1
fi
