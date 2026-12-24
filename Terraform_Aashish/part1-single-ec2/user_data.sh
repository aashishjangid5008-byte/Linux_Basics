#!/bin/bash
apt-get update -y
apt-get install -y python3-pip python3-venv nodejs npm git

git clone https://github.com/aashishjangid5008-byte/Linux_Basics.git /opt/app
cd /opt/app/Terraform_Aashish/backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
nohup gunicorn --bind 0.0.0.0:5000 app:app > /var/log/flask.log 2>&1 &

cd /opt/app/Terraform_Aashish/frontend
npm install
export BACKEND_URL="http://localhost:5000"
nohup node server.js > /var/log/express.log 2>&1 &
