#!/bin/bash

#Initializing Variables
PACKAGE="wget zip unzip"
URL="https://www.tooplate.com/zip-templates/2171_spatial_diorama.zip"
ART="2171_spatial_diorama"

#Installing Dependencies
echo "###############################"
echo "##### Installing Packages #####"
echo "###############################"
if yum --help > /dev/null 2>&1; then
    PACKAGE="httpd $PACKAGE"
    SVC="httpd"
    sudo yum install $PACKAGE -y > /dev/null
else
    PACKAGE="apache2 $PACKAGE"
    SVC="apache2"
    sudo apt-get install $PACKAGE -y > /dev/null
fi
echo

#Start & Enable Service
echo "##########################################"
echo "##### Start and Enable Web Service #####"
echo "##########################################"
sudo systemctl start $SVC
sudo systemctl enable $SVC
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
echo "##### Restarting Web Service #####"
echo "####################################"
sudo systemctl restart $SVC
echo

#Clean Up
echo "####################################"
echo "##### Removing Temporary Files #####"
echo "####################################"
rm -rf /tmp/$ART
echo