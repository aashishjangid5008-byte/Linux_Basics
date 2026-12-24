# Jenkins CI/CD Deployment on AWS EC2 (Flask + Express)

This project deploys a Flask backend (port 5000) and a Node.js/Express frontend (port 3000) on an Amazon EC2 instance, managed with PM2 and automated via Jenkins CI/CD pipelines.

## Part 1: EC2 Setup
1. Launch an Ubuntu 22.04 EC2 instance (open ports 22, 3000, 5000, and 8080 for Jenkins).
2. Install Python, Node.js, Git, and PM2 (`npm install -g pm2`).
3. Start Flask with PM2: `pm2 start "gunicorn --bind 0.0.0.0:5000 app:app" --name flask-backend`
4. Start Express with PM2: `pm2 start server.js --name express-frontend`

## Part 2: Jenkins CI/CD Pipeline
1. Install Jenkins on EC2 (port 8080) and install Git, NodeJS, and Pipeline plugins.
2. Create two Pipeline jobs pointing to `backend/Jenkinsfile` and `frontend/Jenkinsfile`.
3. Configure GitHub Webhooks (`http://<EC2-PUBLIC-IP>:8080/github-webhook/`) to trigger builds on every `git push`.
