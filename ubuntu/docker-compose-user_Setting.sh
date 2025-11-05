#!/bin/bash
HOME_DIR_BASE="/opt/dockers"
USER_NAME="docker-compose-user"
HOME_DIR=$HOME_DIR_BASE/$USER_NAME
SSH_DIR=".ssh"
AUTH_FILE="authorized_keys"

KEY_BASE_DIR="ssh"
PUB_KEY_FILE="$USER_NAME.pub"

SU_CONFIG_DIR="/etc/sudoers.d"
SU_CONFIG_FILE="$SU_CONFIG_DIR/$USER_NAME"

echo "[INFO] ----------------------------------- "
echo "[INFO] $USER_NAME User Create"
echo "[INFO] ----------------------------------- "
    sudo adduser --home $HOME_DIR --disabled-password --gecos "" $USER_NAME

echo ""    
echo "[INFO] ----------------------------------- "
echo "[INFO] $USER_NAME Super User Permission Config"
echo "[INFO] ----------------------------------- "
    echo "$USER_NAME ALL=(ALL) NOPASSWD: ALL" | sudo tee $SU_CONFIG_FILE

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] $USER_NAME Super User Permission Config Check"
echo "[INFO] ----------------------------------- "
    cat $SU_CONFIG_FILE

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] $SU_CONFIG_FILE Permission Change "
echo "[INFO] ----------------------------------- "
    sudo chmod 400 $SU_CONFIG_FILE

echo ""
echo "[INFO] ----------------------------------- "  
echo "[INFO] $SSH_DIR/$AUTH_FILE Create"
echo "[INFO] ----------------------------------- "
    sudo -u $USER_NAME mkdir $HOME_DIR/$SSH_DIR
    sudo -u $USER_NAME chmod 700 $HOME_DIR/$SSH_DIR
    sudo -u $USER_NAME touch $HOME_DIR/$SSH_DIR/$AUTH_FILE
    sudo -u $USER_NAME chmod 600 $HOME_DIR/$SSH_DIR/$AUTH_FILE

echo ""
echo "[INFO] ----------------------------------- "  
echo "[INFO] Public Key Add"
echo "[INFO] ----------------------------------- "
    sudo tee -a "$HOME_DIR/$SSH_DIR/$AUTH_FILE" < "$KEY_BASE_DIR/$PUB_KEY_FILE" > /dev/null

echo ""
echo "[INFO] ----------------------------------- "  
echo "[INFO] $SSH_DIR/$AUTH_FILE Check"
echo "[INFO] ----------------------------------- "
    sudo cat $HOME_DIR/$SSH_DIR/$AUTH_FILE

echo ""
echo "[INFO] ----------------------------------- "  
echo "[INFO] Docker Group Add"
echo "[INFO] ----------------------------------- "
    sudo usermod -aG docker $USER_NAME

echo ""
echo "[INFO] ----------------------------------- "  
echo "[INFO] temp Directory Create"
echo "[INFO] ----------------------------------- "
    sudo -u $USER_NAME mkdir $HOME_DIR/temp
    echo "[INFO] temp Directory Create Check"
        sudo ls -al $HOME_DIR/

echo ""
echo "[INFO] ----------------------------------- "  
echo -e "[INFO] $USER_NAME Create Success"
echo "[INFO] ----------------------------------- "