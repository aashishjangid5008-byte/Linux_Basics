#!/bin/bash
# Separate EC2 Instance 1: Flask Backend (Ubuntu 22.04)
sudo apt update && sudo apt upgrade -y
sudo apt install -y python3-pip python3-venv git

cd ~/AWS_Aashish/backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
nohup gunicorn --bind 0.0.0.0:5000 app:app > backend.log 2>&1 &

echo "Flask backend running on port 5000."
