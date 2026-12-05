#!/bin/bash

#Initializing Variables
PACKAGE="httpd wget zip unzip"
SVC="httpd"

#Installing Dependencies
echo "###############################"
echo "##### Installing Packages #####"
echo "###############################"
sudo yum install $PACKAGE -y > /dev/null
echo

#Start & Enable Service
echo "##########################################"
echo "##### Start and Enable HTTPD Service #####"
echo "##########################################"
systemctl start $SVC
systemctl enable $SVC
echo

#Downloading Artifact
echo "########################################"
echo "##### Starting Artifact Deployment #####"
echo "########################################"
cd /tmp
wget $1 > /dev/null
unzip $2.zip > /dev/null
sudo cp -r $2/* /var/www/html/
echo

#Bounce Service
echo "####################################"
echo "##### Restarting HTTPD Service #####"
echo "####################################"
systemctl restart $SVC
echo

#Clean Up
echo "####################################"
echo "##### Removing Temporary Files #####"
echo "####################################"
rm -rf /tmp/$2
echo