#!/bin/bash
echo "=========================================================="
date
ls /var/run/httpd/httpd.pid &> /dev/null

if [ $? -eq 0 ]
then
    echo "HTTPD process is running"
else
    echo "HTTPD process is not running"
    echo "Starting the process"
    systemctl start httpd
    if [ $? -eq 0 ]
    then
            echo "HTTPD process started successfully"
    else
            echo "Failed to start HTTPD process, please check the logs or contact the administrator"
    fi
fi
echo "=========================================================="