#!/bin/bash

ls /var/run/httpd/httpd.pid

if [ $? -eq 0 ]
then
        echo "HTTPD process is running"
else
        echo "HTTPD process is not running"
        echo "Starting the process"
        systemctl start httpd
        echo "HTTPD process started"
fi