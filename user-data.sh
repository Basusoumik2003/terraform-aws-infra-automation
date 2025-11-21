#!/bin/bash
apt update -y
apt install -y nginx
echo "<h1>Deployed with Terraform 🚀</h1>" > /var/www/html/index.html