#!/bin/bash

# SERVER VAR
SERVER_OS=""
CONFIG_DIR="Init_Config_Shell"
COMMON_DIR="common"

echo "[INFO] ------------------------ "
echo "[INFO] Agenda Check"
echo "[INFO] ------------------------ "
echo "[INFO] Step 1. OS Check"
echo "[INFO] Step 2. Nginx Install"
echo "[INFO] Step 3. Nginx Conf Max Client Config"
echo "[INFO] Step 4. Docker Install"
echo "[INFO] Step 5. Docker-Compose Install"
echo "[INFO] Step 6. Swap Memory Config"
echo "[INFO] Step 7. Node Exporter Install"
echo "[INFO] Step 8. htop install"
echo "[INFO] Step 9. isof install"
echo "[INFO] Step 10. Net-tools install"
echo "[INFO] Step 11. docker-compose-user Setting"
echo "[INFO] ------------------------ "

echo ""
echo "[INFO] ------------------------ "
echo "[INFO] Step 1. OS Check"
echo "[INFO] ------------------------ "
    if grep -qi "ubuntu" /etc/os-release; then
        SERVER_OS="ubuntu"
    else
        SERVER_OS="amazon"
    fi
    
# Shell File
    TEXT_COLOR_SHELL_FILE="Text_Color.sh"
    NGINX_INSTALL_SHELL_FILE="Nginx_Install.sh"
    NGINX_MAX_CONFIG_SHELL_FILE="Nginx_Max_Client_Config.sh"
    DOCKER_INSTALL_SHELL_FILE="Docker_Install.sh"
    DOCKER_COMPOSE_INSTALL_SHELL_FILE="Docker-Compose_Install.sh"
    SWAP_CONFIG_SHELL_FILE="Swap_Memory_Config.sh"
    NODE_EXPORTER_SHELL_FILE="Node_Exporter_Install.sh"
    HTOP_INSTALL_SHELL_FILE="Htop_Install.sh"
    ISOF_INSTALL_SHELL_FILE="Isof_Install.sh"
    NET_TOOLS_INSTALL_SHELL_FILE="Net-tools_Install.sh"
    USER_SETTING_SHELL_FILE="docker-compose-user_Setting.sh"

# Install Path, VAR
    TEXT_COLOR_SHELL=$COMMON_DIR/$TEXT_COLOR_SHELL_FILE
    NGINX_INSTALL_SHELL=$SERVER_OS/$NGINX_INSTALL_SHELL_FILE
    NGINX_MAX_CONFIG_SHELL=$COMMON_DIR/$NGINX_MAX_CONFIG_SHELL_FILE
    DOCKER_INSTALL_SHELL=$SERVER_OS/$DOCKER_INSTALL_SHELL_FILE
    DOCKER_COMPOSE_INSTALL_SHELL=$COMMON_DIR/$DOCKER_COMPOSE_INSTALL_SHELL_FILE
    SWAP_CONFIG_SHELL=$COMMON_DIR/$SWAP_CONFIG_SHELL_FILE
    NODE_EXPORTER_SHELL=$COMMON_DIR/$NODE_EXPORTER_SHELL_FILE
    HTOP_INSTALL_SHELL=$SERVER_OS/$HTOP_INSTALL_SHELL_FILE
    ISOF_INSTALL_SHELL=$SERVER_OS/$ISOF_INSTALL_SHELL_FILE
    NET_TOOLS_INSTALL_SHELL=$SERVER_OS/$NET_TOOLS_INSTALL_SHELL_FILE
    USER_SETTING_SHELL=$SERVER_OS/$USER_SETTING_SHELL_FILE

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Server Initial Config Start !!"
cat << "EOF"
          __                   __                   __
 \ ______/ V`-,       \ ______/ V`-,       \ ______/ V`-,
  }        /~~         }        /~~         }        /~~
 /_)^ --,r'           /_)^ --,r'           /_)^ --,r'
|b      |b           |b      |b           |b      |b
EOF
echo "[INFO] -------------------------- "

echo ""
echo "[INFO] --------------------------------------------------------------- "
echo "[INFO] INFO Check"
    echo "[INFO] OS : $SERVER_OS"
    echo "[INFO] Nginx Install Shell : $NGINX_INSTALL_SHELL"
    echo "[INFO] Docker Install Shell : $DOCKER_INSTALL_SHELL"
    echo "[INFO] Docker Compose Install Shell : $DOCKER_COMPOSE_INSTALL_SHELL"
    echo "[INFO] Swap Config Shell : $SWAP_CONFIG_SHELL_FILE"
    echo "[INFO] Node Exporter Install Shell : $NODE_EXPORTER_SHELL"
    echo "[INFO] Htop Install Shell : $HTOP_INSTALL_SHELL"
    echo "[INFO] ISOF Install Shell : $ISOF_INSTALL_SHELL"
    echo "[INFO] Net-tools Install Shell : $NET_TOOLS_INSTALL_SHELL"
    echo "[INFO] docker-ompose-user Setting Shell : $USER_SETTING_SHELL"
echo "[INFO] --------------------------------------------------------------- "
echo ""
echo "[INFO] --------------------------------------------------------------- "
echo "[INFO] Text Color Set"
echo "[INFO] --------------------------------------------------------------- "
#    source $TEXT_COLOR_SHELL
    
echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 2. Nginx Install"
echo "[INFO] -------------------------- "
#    . $NGINX_INSTALL_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 3. Nginx Conf Max Client Config"
echo "[INFO] -------------------------- "
    . $NGINX_MAX_CONFIG_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 4. Docker Install"
echo "[INFO] -------------------------- "
    . $DOCKER_INSTALL_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 5. Docker-Compose Install"
echo "[INFO] -------------------------- "
    . $DOCKER_COMPOSE_INSTALL_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 6. Swap Memory Config"
echo "[INFO] -------------------------- "
    . $SWAP_CONFIG_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 7. Node Exporter Install"
echo "[INFO] -------------------------- "
    . $NODE_EXPORTER_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 8. Htop Install"
echo "[INFO] -------------------------- "
    . $HTOP_INSTALL_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 9. isof Install"
echo "[INFO] -------------------------- "
    . $ISOF_INSTALL_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 10. Net-tools Install"
echo "[INFO] -------------------------- "
    . $NET_TOOLS_INSTALL_SHELL

echo ""
echo "[INFO] -------------------------- "
echo "[INFO] Step 11. docker-compose-user Config"
echo "[INFO] -------------------------- "
    . $USER_SETTING_SHELL