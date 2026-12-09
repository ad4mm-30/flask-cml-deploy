#!/bin/bash
set -e

REPO_URL="https://github.com/ad4mm-30/flask-cml-deploy.git"
APP_DIR="/opt/flask_deployments"

echo "=== 1. Installation des dependances systeme ==="
sudo apt-get update -y
sudo apt-get install -y git python3 python3-pip python3-venv curl

echo "=== 2. Clonage ou mise a jour du depot GitHub ==="
if [ -d "$APP_DIR" ]; then
    pkill -f "flask_app" || true
    cd "$APP_DIR"
    git pull origin main
else
    sudo mkdir -p "$APP_DIR"
    sudo chown -R $USER:$USER "$APP_DIR"
    git clone "$REPO_URL" "$APP_DIR"
    cd "$APP_DIR"
fi

echo "=== 3. Deploiement App 1 (flask_app - port 5050) ==="
cd "$APP_DIR/flask_app"
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
nohup python3 flask_app.py > flask_app.log 2>&1 &
deactivate

echo "=== 4. Deploiement App 2 (flask_app_login - port 5555) ==="
cd "$APP_DIR/flask_app_login"
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
nohup python3 flask_app_login.py > flask_app_login.log 2>&1 &
deactivate

echo "=== 5. Verification des ports actifs ==="
sleep 2
ss -tulpn | grep -E "5050|5555"