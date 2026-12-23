#!/bin/bash
set -e

echo "Validating Flask application..."

for i in {1..10}; do
    if curl -fsS http://localhost:5000/health; then
        echo "Application is healthy!"
        exit 0
    fi

    echo "Waiting for application..."
    sleep 5
done

echo "Application validation failed!"
exit 1
