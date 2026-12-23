#!/bin/bash
set -euo pipefail

APP_DIR="/opt/flask-green/app"
VENV="/opt/flask-app/app/venv"
APP_VERSION="${1:?Application version is required}"

echo "Deploying Green version: $APP_VERSION"

sudo mkdir -p "$APP_DIR"

sudo curl -fsSL \
  "https://raw.githubusercontent.com/nehatech829-Devops/aws-blue-green-cicd/${APP_VERSION}/app/app.py" \
  -o "$APP_DIR/app.py"

sudo curl -fsSL \
  "https://raw.githubusercontent.com/nehatech829-Devops/aws-blue-green-cicd/${APP_VERSION}/app/requirements.txt" \
  -o "$APP_DIR/requirements.txt"

sudo "$VENV/bin/pip" install -r "$APP_DIR/requirements.txt"

sudo tee /etc/systemd/system/flask-green.service > /dev/null <<SERVICE
[Unit]
Description=Flask Green Application
After=network.target

[Service]
User=ec2-user
WorkingDirectory=$APP_DIR
Environment=PORT=5001
Environment=APP_VERSION=$APP_VERSION
ExecStart=$VENV/bin/python app.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable flask-green
sudo systemctl restart flask-green

for attempt in {1..15}; do
  if curl -fsS http://localhost:5001/health; then
    echo
    echo "Green deployment successful: $APP_VERSION"
    curl -fsS http://localhost:5001/version
    exit 0
  fi
  sleep 2
done

echo "Green health check failed"
sudo systemctl status flask-green --no-pager || true
exit 1
