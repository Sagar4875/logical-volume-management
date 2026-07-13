#!/bin/bash

# ==========================================
# Enterprise LVM Volume Extension Script
# Author: Sagar
# ==========================================

set -e

VG_NAME="project_vg"
LV_NAME="project_lv"
MOUNT_POINT="/mnt/project_storage"

echo "======================================"
echo " Enterprise LVM Volume Extension"
echo "======================================"

# Check for root
if [[ $EUID -ne 0 ]]; then
    echo "[ERROR] Please run as root."
    exit 1
fi

echo "[INFO] Current Disk Usage:"
df -h "$MOUNT_POINT"

echo
read -p "Enter additional size to extend (e.g., 1G, 2G, 500M): " EXTEND_SIZE

if [[ -z "$EXTEND_SIZE" ]]; then
    echo "[ERROR] No size entered."
    exit 1
fi

echo "[INFO] Extending Logical Volume..."
lvextend -L +"$EXTEND_SIZE" "/dev/$VG_NAME/$LV_NAME"

echo "[INFO] Resizing filesystem..."
resize2fs "/dev/$VG_NAME/$LV_NAME"

echo
echo "======================================"
echo " Storage Extended Successfully!"
echo "======================================"

df -h "$MOUNT_POINT"
