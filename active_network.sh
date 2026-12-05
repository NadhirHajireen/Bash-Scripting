#!/bin/bash

VALUE=$(ip addr show | grep -v LOOPBACK | grep -ic mtu)

if [ $VALUE -eq 1 ]
then
        echo "1 active network interface found"
        echo "run ip addr show to get further informations"
        echo
elif [ $VALUE -eq 2 ]
then
        echo "2 active network interfaces found"
        echo "run ip addr show to get further informations"
        echo
elif [ $VALUE -gt 2 ]
then
        echo "Multiple active network interfaces found"
        echo "run ip addr show to get further informations"
        echo
else
        echo "No active network interfaces found!!!"
        echo
fi