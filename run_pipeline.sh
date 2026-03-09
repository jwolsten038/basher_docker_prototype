#!/bin/bash
set -euo pipefail

echo "Loading secrets..."
source ./load_secrets.sh

echo "Environment: $APP_ENV"

echo "Building Docker container..."
./build_container.sh

echo "Running Docker container..."
./run_container.sh

echo "Pipeline complete."