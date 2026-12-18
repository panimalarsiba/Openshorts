#!/bin/bash
set -euo pipefail

PROJECT_DIR="${HOME}/openshorts"
REPO_URL="https://github.com/mutonby/openshorts.git"

echo "=== OpenShorts Local Setup ==="

if [ ! -d "${PROJECT_DIR}/.git" ]; then
  echo "Cloning OpenShorts repository into ${PROJECT_DIR}..."
  git clone --depth 1 "${REPO_URL}" "${PROJECT_DIR}"
fi

cd "${PROJECT_DIR}"

echo "Ensuring uploads and output/thumbnails directories exist with proper permissions..."
sudo mkdir -p "${PROJECT_DIR}/uploads" "${PROJECT_DIR}/output/thumbnails"
sudo chmod -R 777 "${PROJECT_DIR}/uploads" "${PROJECT_DIR}/output"

echo "Building and starting Docker Compose services..."
docker compose up -d --build

echo "Checking service status..."
docker compose ps

echo ""
echo "Setup complete! Open http://localhost:5175 in your browser."
