#!/bin/bash
SERVICE="docker"

PACKAGE_UPDATE="sudo yum update -y"
INSTALL_SERVICE="sudo yum install -y"

STATUS_SERVICE="sudo systemctl status"
STATUS_OPTION="--no-pager"
RESTART_SERVICE="sudo systemctl restart"
RELOAD_SERVICE="sudo systemctl reload"
ENABLE_SERVICE="sudo systemctl enable"
DAEMON_REEXEC="sudo systemctl daemon-reexec"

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
echo "[INFO] Start $SERVICE"
echo "[INFO] ------------------------ "
    $RESTART_SERVICE $SERVICE

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] $SERVICE Status Check"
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

echo "[INFO] ------------------------ "
echo -e "[INFO] ${GREEN} $SERVICE Install Success"
echo "[INFO] ------------------------ "