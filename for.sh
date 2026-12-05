#!/bin/bash

MYUSER="Nadhir Amsan Lahinth"

for usr in $MYUSER
do
        echo "Adding user $usr..."
        sleep 2
        useradd $usr
        id $usr
done