#!/bin/bash

# Setup Script for VPS (Ubuntu 20.04/22.04)
# Run this once on the server

set -e

echo ">>> Updating System..."
sudo apt update && sudo apt upgrade -y

echo ">>> Installing Node.js (via NVM or NodeSource)..."
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs

echo ">>> Installing Nginx and Unzip..."
sudo apt install -y nginx unzip

echo ">>> Installing PM2..."
sudo npm install -g pm2

echo ">>> Installing MySQL Server (Optional - if local DB needed)..."
# sudo apt install -y mysql-server
# sudo mysql_secure_installation

echo ">>> Setting up Firewall..."
sudo ufw allow OpenSSH
sudo ufw allow 'Nginx Full'
# sudo ufw enable 
# (Be careful with enabling ufw if ssh is not allowed properly, usually defaults are deny incoming)

echo ">>> Setup Complete!"
node -v
npm -v
nginx -v
