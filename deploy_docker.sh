#!/usr/bin/env bash
set -e

REPO_DIR="/data/flask-cml-deploy"

sudo docker build -t flask-app:latest "$REPO_DIR/flask_app"
sudo docker build -t flask-app-login:latest "$REPO_DIR/flask_app_login"

sudo docker rm -f flask-app flask-app-login 2>/dev/null || true

sudo docker run -d --name flask-app --restart unless-stopped -p 5050:5050 flask-app:latest
sudo docker run -d --name flask-app-login --restart unless-stopped -p 5555:5555 flask-app-login:latest

sudo docker ps
