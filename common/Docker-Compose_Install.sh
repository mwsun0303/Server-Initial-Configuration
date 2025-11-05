#!/bin/bash
DOCKER_COMPOSE_DOWNLOAD_URL="https://github.com/docker/compose/releases/download"
DOCKER_COMPOSE_VERSION="v2.20.2"
DOCKER_COMPOSE_INSTALL_PATH="/usr/local/bin/docker-compose"

echo "[INFO] ----------------------------------- "
echo "[INFO] Docker-Compose File Download"
echo "[INFO] ----------------------------------- "
    sudo curl -L "$DOCKER_COMPOSE_DOWNLOAD_URL/$DOCKER_COMPOSE_VERSION/docker-compose-$(uname -s)-$(uname -m)" -o $DOCKER_COMPOSE_INSTALL_PATH

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Docker-Compose Permission Change"
echo "[INFO] ----------------------------------- "
    sudo chmod +x $DOCKER_COMPOSE_INSTALL_PATH

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Docker-Compose Install Check"
echo "[INFO] ----------------------------------- "
    docker-compose --version

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Docker-Compose Install Success"
echo "[INFO] ----------------------------------- "
