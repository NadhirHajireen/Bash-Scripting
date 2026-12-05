#!/bin/bash

#Initializing Variables
PACKAGE="httpd wget zip unzip"
SVC="httpd"
URL="https://www.tooplate.com/zip-templates/2171_spatial_diorama.zip"
ART="2171_spatial_diorama"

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
wget $URL > /dev/null
unzip $ART.zip > /dev/null
sudo cp -r $ART/* /var/www/html/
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
rm -rf /tmp/$ART
echo