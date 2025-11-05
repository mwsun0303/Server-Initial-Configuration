#!/bin/bash
SERVICE="docker"

PACKAGE_UPDATE="sudo apt update -y"
INSTALL_SERVICE="sudo apt install -y"

STATUS_SERVICE="sudo systemctl status"
STATUS_OPTION="--no-pager" 
RESTART_SERVICE="sudo systemctl restart"
RELOAD_SERVICE="sudo systemctl reload"
ENABLE_SERVICE="sudo systemctl enable"
DAEMON_REEXEC="sudo systemctl daemon-reexec"

GPG_URL="https://download.docker.com/linux/ubuntu"
GPG_KEY_DIR="/etc/apt/keyrings"
APT_SOURCE_FILE="/etc/apt/sources.list.d/docker.list"

echo "[INFO] ------------------------ "
echo "[INFO] CA Package Install"
echo "[INFO] ------------------------ "
    $INSTALL_SERVICE ca-certificates curl gnupg lsb-release

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] GPG Key Directory Create"
echo "[INFO] ------------------------ "
    sudo mkdir -p $GPG_KEY_DIR
    ls -la $GPG_KEY_DIR

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] GPG Key Add"
echo "[INFO] ------------------------ "
    curl -fsSL $GPG_URL/gpg | sudo gpg --dearmor -o $GPG_KEY_DIR/docker.gpg

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] Docker Repository Add"
echo "[INFO] ------------------------ "
    echo "deb [arch=$(dpkg --print-architecture) signed-by=$GPG_KEY_DIR/docker.gpg] $GPG_URL $(lsb_release -cs) stable" | sudo tee $APT_SOURCE_FILE > /dev/null

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] Package Update"
echo "[INFO] ------------------------ "
    $PACKAGE_UPDATE

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] $SERVICE Install"
echo "[INFO] ------------------------ "
    $INSTALL_SERVICE $SERVICE-ce $SERVICE-ce-cli containerd.io

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] Docker Start"
echo "[INFO] ------------------------ "
    $RESTART_SERVICE $SERVICE

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] Docker Status Check"
echo "[INFO] ------------------------ "
    $STATUS_SERVICE $SERVICE $STATUS_OPTION

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] System Enable $SERVICE"
echo "[INFO] ------------------------ "
    $ENABLE_SERVICE $SERVICE

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] $SERVICE Socket Permission Change"
echo "[INFO] ------------------------ "
    sudo chmod 777 /var/run/docker.sock

echo ""
echo "[INFO] ------------------------ "
echo -e "[INFO] $SERVICE Install Success"
echo "[INFO] ------------------------ "