#!/bin/bash
SERVICE="htop"

PACKAGE_UPDATE="sudo apt update -y"
INSTALL_SERVICE="sudo apt install -y"

STATUS_SERVICE="sudo systemctl status"
STATUS_OPTION="--no-pager" 
RESTART_SERVICE="sudo systemctl restart"
RELOAD_SERVICE="sudo systemctl reload"
ENABLE_SERVICE="sudo systemctl enable"
DAEMON_REEXEC="sudo systemctl daemon-reexec"

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] Package Update"
echo "[INFO] ------------------------ "
    $PACKAGE_UPDATE

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] $SERVICE Install"
echo "[INFO] ------------------------ "
    $INSTALL_SERVICE $SERVICE

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] $SERVICE Install Check"
echo "[INFO] ------------------------ "
    $SERVICE --version
    
echo ""
echo "[INFO] ------------------------ "
echo -e "[INFO] $SERVICE Install Success"
echo "[INFO] ------------------------ "
