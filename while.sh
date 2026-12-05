#!/bin/bash

COUNTER=0

while [ $COUNTER -lt 5 ]
do
        echo "Looping..."
        echo "Value of the counter $COUNTER"
        COUNTER=$(($COUNTER + 1))
        sleep 2
done
echo
echo "=== OUT OF THE LOOP ==="
echo