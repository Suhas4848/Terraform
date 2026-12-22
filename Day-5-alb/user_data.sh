#! /bin/bash

apt update -y
apt install httpd.service
systemctl start httpd.service
systemctl  enable httpd.service
echo "<h1> Welcome to Terraform $HOSTNAME </h1> " > /var/www/html/index.html