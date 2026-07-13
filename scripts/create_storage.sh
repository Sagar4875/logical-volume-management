#!/bin/bash

# ==========================================
# Enterprise Logical Volume Management (LVM)
# Storage Automation Script
# Author: Sagar
# ==========================================

set -e

DISK="/dev/sdb"
VG_NAME="project_vg"
LV_NAME="project_lv"
LV_SIZE="8G"
MOUNT_POINT="/mnt/project_storage"

echo "======================================"
echo " Enterprise LVM Storage Automation"
echo "======================================"

# Root check
if [[ $EUID -ne 0 ]]; then
    echo "[ERROR] Please run as root."
    exit 1
fi

# Check disk
if [ ! -b "$DISK" ]; then
    echo "[ERROR] Disk $DISK not found."
    exit 1
fi

echo "[OK] Disk detected: $DISK"

# Install LVM if missing
if ! command -v pvcreate >/dev/null 2>&1; then
    echo "[INFO] Installing lvm2..."
    apt update
    apt install -y lvm2
fi

echo "[INFO] Creating Physical Volume..."
pvcreate -ff -y "$DISK"

echo "[INFO] Creating Volume Group..."
vgcreate "$VG_NAME" "$DISK"

echo "[INFO] Creating Logical Volume..."
lvcreate -L "$LV_SIZE" -n "$LV_NAME" "$VG_NAME"

echo "[INFO] Formatting Logical Volume..."
mkfs.ext4 "/dev/$VG_NAME/$LV_NAME"

mkdir -p "$MOUNT_POINT"

echo "[INFO] Mounting Logical Volume..."
mount "/dev/$VG_NAME/$LV_NAME" "$MOUNT_POINT"

UUID=$(blkid -s UUID -o value "/dev/$VG_NAME/$LV_NAME")

if ! grep -q "$UUID" /etc/fstab; then
    echo "UUID=$UUID $MOUNT_POINT ext4 defaults 0 2" >> /etc/fstab
fi

echo
echo "======================================"
echo " Storage Created Successfully!"
echo "======================================"

echo
pvs
echo
vgs
echo
lvs
echo
df -h | grep "$MOUNT_POINT"
