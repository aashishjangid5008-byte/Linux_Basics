#!/bin/bash
# Single EC2 Instance Setup (Ubuntu 22.04)
sudo apt update && sudo apt upgrade -y
sudo apt install -y python3-pip python3-venv nodejs npm git

# Backend setup
cd ~/AWS_Aashish/backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
nohup gunicorn --bind 0.0.0.0:5000 app:app > backend.log 2>&1 &

# Frontend setup
cd ~/AWS_Aashish/frontend
npm install
export BACKEND_URL="http://localhost:5000"
nohup node server.js > frontend.log 2>&1 &

echo "Single EC2 deployment started on ports 3000 (frontend) and 5000 (backend)."
