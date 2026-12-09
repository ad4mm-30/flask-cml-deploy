#!/usr/bin/env bash
set -e

REPO_DIR="/data/flask-cml-deploy"

if [ ! -d "$REPO_DIR/.git" ]; then
  sudo mkdir -p /data
  sudo chown -R cisco:cisco /data
  git clone https://github.com/ad4mm-30/flask-cml-deploy.git "$REPO_DIR"
else
  cd "$REPO_DIR" && git pull origin main || true
fi

sudo docker build -t flask-app:latest "$REPO_DIR/flask_app"
sudo docker build -t flask-app-login:latest "$REPO_DIR/flask_app_login"

sudo docker rm -f flask-app flask-app-login 2>/dev/null || true

sudo docker run -d --name flask-app --restart unless-stopped -p 5050:5050 flask-app:latest
sudo docker run -d --name flask-app-login --restart unless-stopped -p 5555:5555 flask-app-login:latest

sudo docker ps
