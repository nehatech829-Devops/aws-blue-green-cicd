#!/bin/bash
set -e

echo "Starting AfterInstall..."

cd /opt/flask-app/app

python3 -m venv venv
./venv/bin/pip install -r requirements.txt

cp /opt/flask-app/scripts/flask-app.service /etc/systemd/system/flask-app.service

systemctl daemon-reload
systemctl enable flask-app
systemctl restart flask-app

echo "AfterInstall completed."
