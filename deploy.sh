#!/bin/bash

REPO_DIR=$(pwd)

sudo apt-get update && sudo apt-get install -y python3-venv

python3 -m venv "$REPO_DIR/venv"
source "$REPO_DIR/venv/bin/activate"

pip install --upgrade pip
pip install -r "$REPO_DIR/flask_app/requirements.txt"
pip install -r "$REPO_DIR/flask_app_login/requirements.txt"

cd "$REPO_DIR/flask_app" || exit
nohup python3 flask_app.py > "$REPO_DIR/flask_app.log" 2>&1 &

cd "$REPO_DIR/flask_app_login" || exit
nohup python3 flask_app_login.py > "$REPO_DIR/flask_app_login.log" 2>&1 &

echo "Les 2 applications sont démarrées !"
