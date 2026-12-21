#!/bin/bash
# Separate EC2 Instance 2: Express Frontend (Ubuntu 22.04)
# Usage: BACKEND_PRIVATE_IP=<ec2-1-private-ip> ./separate-ec2-frontend.sh
sudo apt update && sudo apt upgrade -y
sudo apt install -y nodejs npm git

cd ~/AWS_Aashish/frontend
npm install
export BACKEND_URL="http://${BACKEND_PRIVATE_IP:-<BACKEND_EC2_IP>}:5000"
nohup node server.js > frontend.log 2>&1 &

echo "Express frontend running on port 3000, pointing to $BACKEND_URL"
