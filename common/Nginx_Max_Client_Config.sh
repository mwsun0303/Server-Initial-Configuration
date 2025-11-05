#!/bin/bash
SERVICE="nginx"

STATUS_SERVICE="sudo systemctl status"
STATUS_OPTION="--no-pager"
RESTART_SERVICE="sudo systemctl restart"
RELOAD_SERVICE="sudo systemctl reload"
ENABLE_SERVICE="sudo systemctl enable"
DAEMON_REEXEC="sudo systemctl daemon-reexec"

SYNTAX_NGINX="sudo nginx -t"

OVERRIDE_FILE="override.conf"
NGINX_CONF="/etc/nginx/nginx.conf"
NGINX_SYS_DIR="/etc/systemd/system/nginx.service.d"

    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] $SERVICE Conf Max Client Config" 
    echo "[INFO] --------------------------- "
       sudo sed -i '/worker_connections/ s/[0-9]\+;/65535;/' "$NGINX_CONF"
    
    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] $SERVICE Conf Max Client Config Check"
    echo "[INFO] --------------------------- "
        sudo cat $NGINX_CONF | grep worker_connections
    
    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] Service Directory Create"
    echo "[INFO] --------------------------- "
        sudo mkdir -p $NGINX_SYS_DIR

    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] Service Directory Check"
    echo "[INFO] --------------------------- "
        sudo ls -la  $NGINX_SYS_DIR

    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] $OVERRIDE_FILE Create"
    echo "[INFO] --------------------------- "
        if ! grep -q "^\[Service\]" "$NGINX_SYS_DIR/$OVERRIDE_FILE" 2>/dev/null; then
            sudo tee "$NGINX_SYS_DIR/$OVERRIDE_FILE" > /dev/null <<EOF
[Service]
LimitNPROC=65535
LimitNOFILE=65535
EOF
        else
            grep -q "^LimitNPROC=" "$NGINX_SYS_DIR/$OVERRIDE_FILE" || echo "LimitNPROC=65535" | sudo tee -a "$NGINX_CONF/$OVERRIDE_FILE" > /dev/null
            grep -q "^LimitNOFILE=" "$NGINX_SYS_DIR/$OVERRIDE_FILE" || echo "LimitNOFILE=65535" | sudo tee -a "$NGINX_CONF/$OVERRIDE_FILE" > /dev/null
        fi

    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] Nginx Syntax Test"
    echo "[INFO] --------------------------- "
        $SYNTAX_NGINX

    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] Daemon Reexec"
    echo "[INFO] --------------------------- "
        $DAEMON_REEXEC

    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] $SERVICE Restart"
    echo "[INFO] --------------------------- "
        $RESTART_SERVICE $SERVICE
    
    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] $SERVICE Check"
    echo "[INFO] --------------------------- "
        $STATUS_SERVICE $SERVICE $STATUS_OPTION
    
    echo ""
    echo "[INFO] --------------------------- "
    echo "[INFO] $SERVICE Limits Check"
    echo "[INFO] --------------------------- "
        cat /proc/$(pidof $SERVICE | awk '{print $1}')/limits
    
