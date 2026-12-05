#!/bin/bash

### prints system info ###
echo "##############################"
echo "##### System Information #####"
echo "##############################"
echo

# prints uptime of the system #
echo "####################################"
echo "##### The Uptime of The System #####"
echo "####################################"
uptime
echo

#prints memory utilization of the system #
echo "##############################"
echo "##### Memory Utilization #####"
echo "##############################"
free -m
echo

#prints disk utilization of the system #
echo "############################"
echo "##### Disk Utilization #####"
echo "############################"
df -h
echo