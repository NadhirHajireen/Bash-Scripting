#1/bin/bash

echo
read -p "Enter a Number: " NUM
echo

if [ $NUM -gt 100 ]
then
        echo "We have entered the if block"
        sleep 3
        echo "$NUM is greater than 100"
        echo
        date
else
        echo "$NUM is less than or equal to 100"
fi
echo "Script is execution is completed"
echo