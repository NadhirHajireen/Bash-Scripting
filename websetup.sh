#!/bin/bash

#Installing Dependencies
echo "###############################"
echo "##### Installing Packages #####"
echo "###############################"
sudo yum install httpd wget zip unzip -y > /dev/null
echo

#Start & Enable Service
echo "##########################################"
echo "##### Start and Enable HTTPD Service #####"
echo "##########################################"
systemctl start httpd
systemctl enable httpd
echo

#Downloading Artifact
echo "########################################"
echo "##### Starting Artifact Deployment #####"
echo "########################################"
cd /tmp
wget https://www.tooplate.com/zip-templates/2162_stackcraft.zip > /dev/null
unzip 2162_stackcraft.zip > /dev/null
sudo cp -r 2162_stackcraft/* /var/www/html/
echo

#Bounce Service
echo "####################################"
echo "##### Restarting HTTPD Service #####"
echo "####################################"
systemctl restart httpd
echo

#Clean Up
echo "####################################"
echo "##### Removing Temporary Files #####"
echo "####################################"
rm -rf /tmp/2162_stackcraft
echo