#!/bin/bash

# ==========================================
# Enterprise LVM Cleanup Script
# Author: Sagar
# ==========================================

set -e

VG_NAME="project_vg"
LV_NAME="project_lv"
DISK="/dev/sdb"
MOUNT_POINT="/mnt/project_storage"

echo "======================================"
echo " Enterprise LVM Cleanup"
echo "======================================"

# Check for root
if [[ $EUID -ne 0 ]]; then
    echo "[ERROR] Please run as root."
    exit 1
fi

echo
echo "WARNING!"
echo "This will remove the Logical Volume, Volume Group,"
echo "Physical Volume, and unmount the storage."
echo

read -p "Are you sure? (yes/no): " CONFIRM

if [[ "$CONFIRM" != "yes" ]]; then
    echo "Cleanup cancelled."
    exit 0
fi

# Unmount if mounted
if mountpoint -q "$MOUNT_POINT"; then
    umount "$MOUNT_POINT"
fi

# Remove fstab entry
sed -i "\|$MOUNT_POINT|d" /etc/fstab

# Remove Logical Volume
lvremove -y "/dev/$VG_NAME/$LV_NAME"

# Remove Volume Group
vgremove -y "$VG_NAME"

# Remove Physical Volume
pvremove -y "$DISK"

echo
echo "======================================"
echo " Cleanup Completed Successfully!"
echo "======================================"

