#!/bin/bash
RED='\e[31m'
GREEN='\e[32m'
YELLOW='\e[33m'
BLUE='\e[34m'
NC='\e[0m' # No Color (reset)

SWAP_CHECK="swapon -s"
SWAP_STOP="swapoff -a"
SWAP_START="swapon -a"
SWAP_FILE="/swapfile"
SWAP_CAPACITY="8G"
FSTAB_FILE="/etc/fstab"

echo "[INFO] ----------------------------------- "
echo "[INFO] Swap Memory Check"
echo "[INFO] ----------------------------------- "
    $SWAP_CHECK
    if $SWAP_CHECK | grep -q '^'; then
        echo -e "Swap Memory is Already Configured."
#        exit 0
    fi
    echo -e "Swap Memory is Not Configured. Config Strat"

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Swap Memory INFO Check"
echo "[INFO] ----------------------------------- "
echo "[INFO] SWAP_FILE : $SWAP_FILE"
echo "[INFO] SWAP_CAPACITY : $SWAP_CAPACITY"

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Swap File Create"
echo "[INFO] ----------------------------------- "
    sudo fallocate -l $SWAP_CAPACITY $SWAP_FILE

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] $SWAP_FILE Permission Change"
echo "[INFO] ----------------------------------- "
    sudo chmod 600 $SWAP_FILE

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Swap Reset"
echo "[INFO] ----------------------------------- "
    sudo mkswap $SWAP_FILE

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Swap Entry Add"
echo "[INFO] ----------------------------------- "

if ! grep -qF "$SWAP_FILE" $FSTAB_FILE; then
    echo "$SWAP_FILE none swap sw 0 0" | sudo tee -a $FSTAB_FILE > /dev/null
    echo -e "[INFO] Swap Entry Add Success"
else
    echo -e "[INFO] Swap entry already exists"
fi

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Swap Stop"
echo "[INFO] ----------------------------------- "
    sudo $SWAP_STOP

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Swap Start"
echo "[INFO] ----------------------------------- "
    sudo $SWAP_START

echo ""
echo "[INFO] ----------------------------------- "
echo "[INFO] Swap Memory Check"
echo "[INFO] ----------------------------------- "
    $SWAP_CHECK
    if $SWAP_CHECK -s | grep -q '^'; then
        echo "[INFO] ----------------------------------- "
        echo -e "[INFO] Swap Memory Configured Success"
        echo "[INFO] ----------------------------------- "
        free -h
    else
        echo "[INFO] ----------------------------------- "
        echo -e "[INFO] Swap Memory Configured Faild"
        echo "[INFO] ----------------------------------- "
        free -h
    fi