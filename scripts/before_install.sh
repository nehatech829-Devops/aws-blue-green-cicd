#!/bin/bash
set -e

echo "Starting BeforeInstall..."

systemctl stop flask-app 2>/dev/null || true

mkdir -p /opt/flask-app

echo "BeforeInstall completed."
