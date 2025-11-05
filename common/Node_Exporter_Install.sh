#!/bin/bash
NODE_DIR_BASE="/opt/node_exporter"

NODE_DOWNLOAD_URL="https://github.com/prometheus/node_exporter/releases/download"
NODE_DOWNLOAD_VERSION="1.5.0"
NODE_DOWNLOAD_FILE=""

NODE_SERVICE_BASE="/etc/systemd/system"
NODE_SERVICE="node_exporter.service"

# Service 
DAEMON_RELOAD="sudo systemctl daemon-reload"
ENABLE_SERVICE="sudo systemctl enable"
START_SERVICE="sudo systemctl start"
STATUS_SERVICE="sudo systemctl status"

echo "[INFO] ----------------------- "
echo "[INFO] Server Architecture Check "
echo "[INFO] ----------------------- "
    ARCH=$(uname -m)
    
    echo "[INFO] Detected Architecture: $ARCH"

    if [[ "$ARCH" == "x86_64" ]]; then
        ARCH_TYPE="amd64"
    elif [[ "$ARCH" == "aarch64" ]] || [[ "$ARCH" == "arm64" ]]; then
        ARCH_TYPE="arm64"
    else
        echo "[ERROR] 지원하지 않는 아키텍처: $ARCH"
        exit 1
    fi

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] Node Download File, URL Check "
echo "[INFO] ----------------------- "    
    NODE_DOWNLOAD_FILE=node_exporter-$NODE_DOWNLOAD_VERSION.linux-$ARCH_TYPE.tar.gz
    NODE_DOWNLOAD_PATH=$NODE_DOWNLOAD_URL/v$NODE_DOWNLOAD_VERSION/$NODE_DOWNLOAD_FILE
    NODE_SERVICE_HOME=$NODE_DIR_BASE/node_exporter-$NODE_DOWNLOAD_VERSION.linux-$ARCH_TYPE/node_exporter

    echo "[INFO] NODE_DOWNLOAD_FILE : $NODE_DOWNLOAD_FILE"
    echo "[INFO] NODE_DOWNLOAD_PATH : $NODE_DOWNLOAD_PATH"
    echo "[INFO] NODE_SERVICE_HOME : $NODE_SERVICE_HOME"

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] Node Install Directory Create"
echo "[INFO] ----------------------- "
    sudo mkdir -p $NODE_DIR_BASE

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] Node Exporter File Download"
echo "[INFO] ----------------------- "
    sudo wget $NODE_DOWNLOAD_PATH || { echo "[ERROR] Download failed"; exit 1; }
    sudo tar -xvzf $NODE_DOWNLOAD_FILE -C $NODE_DIR_BASE/
    sudo rm -f $NODE_DOWNLOAD_FILE
    echo "[INFO] DIR Check / PWD ls -la "
        pwd $NODE_DIR_BASE
        ls -la $NODE_DIR_BASE

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] Node Exporter Service File Create"
echo "[INFO] ----------------------- "

echo "[Unit]
Description=Prometheus Node Exporter
After=network.target

[Service]
ExecStart=$NODE_SERVICE_HOME

[Install]
WantedBy=default.target" | sudo tee $NODE_SERVICE_BASE/$NODE_SERVICE > /dev/null

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] Daemon Reload"
echo "[INFO] ----------------------- "
    $DAEMON_RELOAD

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] Enable $NODE_SERVICE "
echo "[INFO] ----------------------- "
    $ENABLE_SERVICE $NODE_SERVICE

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] Start $NODE_SERVICE "
echo "[INFO] ----------------------- "
    $START_SERVICE $NODE_SERVICE

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] $NODE_SERVICE Check"
echo "[INFO] ----------------------- "
    $STATUS_SERVICE $NODE_SERVICE --no-pager

echo ""
echo "[INFO] ----------------------- "
echo "[INFO] $NODE_SERVICE Install Success"
echo "[INFO] ----------------------- "