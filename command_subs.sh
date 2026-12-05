#!/bin/bash

echo "Welcome $USER on $HOSTNAME"
echo

FREERAM=$(free -m  | grep Mem | awk '{print $4}')
LOAD=`uptime | awk '{print $8$9$10}'`
ROOTFREE=$(df -h | grep '/dev/sda1' | awk '{print $4}')

echo "############################"
echo "Available Free Ram: $FREERAM"
echo "############################"

echo

echo "############################"
echo "Current Load Average: $LOAD"
echo "############################"

echo

echo "###################################"
echo "Free ROOT Partition Size: $ROOTFREE"
echo "###################################"