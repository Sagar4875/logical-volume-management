#!/bin/bash

# ==========================================
# Enterprise LVM Storage Monitoring Script
# Author: Sagar
# ==========================================

clear

echo "==============================================="
echo "      ENTERPRISE LVM STORAGE MONITOR"
echo "==============================================="
echo

echo "System Information"
echo "------------------------------"
hostname
echo "Date: $(date)"
echo

echo "Disk Usage"
echo "------------------------------"
df -h
echo

echo "Physical Volumes"
echo "------------------------------"
pvs
echo

echo "Volume Groups"
echo "------------------------------"
vgs
echo

echo "Logical Volumes"
echo "------------------------------"
lvs
echo

echo "Mounted Filesystems"
echo "------------------------------"
mount | grep project_storage || echo "Project storage is not mounted."
echo

echo "Block Devices"
echo "------------------------------"
lsblk
echo

echo "Storage Health Check Completed Successfully."
