#!/bin/bash
apt-get update -y
apt-get install -y nodejs npm git
git clone https://github.com/aashishjangid5008-byte/Linux_Basics.git /opt/app
cd /opt/app/Terraform_Aashish/frontend
npm install
export BACKEND_URL="http://${backend_ip}:5000"
nohup node server.js > /var/log/express.log 2>&1 &
