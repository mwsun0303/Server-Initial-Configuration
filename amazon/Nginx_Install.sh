#!/bin/bash
SERVICE="nginx"

PACKAGE_UPDATE="sudo yum update -y"
INSTALL_SERVICE="sudo yum install -y"

STATUS_SERVICE="sudo systemctl status"
STATUS_OPTION="--no-pager"
RESTART_SERVICE="sudo systemctl restart"
RELOAD_SERVICE="sudo systemctl reload"
ENABLE_SERVICE="sudo systemctl enable"
DAEMON_REEXEC="sudo systemctl daemon-reexec"

SYNTAX_NGINX="sudo nginx -t"
NGINX_CONF="/etc/nginx/nginx.conf"
NGINX_SYS_DIR="/etc/systemd/system/nginx.service.d"
OVERRIDE_FILE="override.conf"

echo "[INFO] ------------------------ "
echo "[INFO] Package Update"
echo "[INFO] ------------------------ "
    $PACKAGE_UPDATE

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] $SERVICE Install"
echo "[INFO] ------------------------ "
    $INSTALL_SERVICE $SERVICE
    echo "[INFO] $SERVICE Install Check"
        $RESTART_SERVICE $SERVICE
        $STATUS_SERVICE $SERVICE $STATUS_OPTION

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] System Enable $SERVICE"
echo "[INFO] ------------------------ "
    $ENABLE_SERVICE $SERVICE

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] $SERVICE Install Success"
echo "[INFO] ------------------------ "
