#! /bin/bash

echo "======================================="
echo "STARTING WEBSITE DEPLOYMENT SCRIPT"
echo "======================================="
echo 

echo "--> Installing wget, unzip and Apache (httpd)..."

yum install wget unzip httpd -y > /dev/null

echo "--> installation complete."

echo "--> Starting and enabling Apache web server..."

systemctl start httpd
systemctl enable httpd
echo "--> Apache is up and running."
echo

echo "--> Creating temporary workspace..."
mkdir -p /tmp/webfiles
cd /tmp/webfiles
echo

echo "--> download website template..."
wget https://www.tooplate.com/zip-templates/2158_forge_reality.zip > /dev/null
echo

echo "--> extract files..."
unzip 2158_forge_reality.zip > /dev/null 2>&1
echo

echo "--> deploy site into ....."
cp -r 2158_forge-reality/* /var/www/html/
echo "--> deployment succesful."

echo " restart apache to apply changes"
systemctl restart httpd
echo

echo" clean up files"
rm -rf /tmp/webfiles
echo

sudo systemctl status httpd

echo "========================================="
echo " DEPLOYMENT COMPLETE! YOUR WEBSITE IS LIVE."
echo  "========================================="
