#!/bin/bash

date

echo "=========================================================="

httpd -v &> /dev/null

if [ $? -eq 0 ]
then
        echo "HTTPD is already installed"

        ls /var/run/httpd/httpd.pid &> /dev/null

        if [ $? -eq 0 ]
        then
                echo "HTTPD process is running"
        else
                echo "HTTPD process is not running"
                echo "Starting the process"

                sudo systemctl start httpd

                if [ $? -eq 0 ]
                then
                        echo "HTTPD process started successfully"
                else
                        echo "Failed to start HTTPD process, please check the logs or contact the administrator"
                        exit 1
                fi
        fi
else
        echo "Installing HTTPD"

        sudo yum install httpd -y &> /dev/null

        if [ $? -eq 0 ]
        then
                echo "HTTPD installed successfully"
                echo "Starting HTTPD Service"

                sudo systemctl start httpd

                if [ $? -eq 0 ]
                then
                        echo "HTTPD process started successfully"
                else
                        echo "Failed to start HTTPD process"
                        exit 1
                fi
        else
                echo "Failed to install HTTPD"
                exit 1
        fi
fi

echo "Checking whether HTTPD is enabled"

systemctl is-enabled --quiet httpd

if [ $? -eq 0 ]
then
        echo "HTTPD is already enabled"
else
        echo "Enabling HTTPD Service"

        sudo systemctl enable httpd

        if [ $? -eq 0 ]
        then
                echo "HTTPD enabled successfully"
        else
                echo "Failed to enable HTTPD"
                exit 1
        fi
fi

echo "=========================================================="
echo "HTTPD setup completed successfully"
echo "=========================================================="

exit 0