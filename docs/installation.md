# Installation Guide

## Introduction

This guide explains how to set up the Enterprise Logical Volume Management (LVM) Automation project on a Linux system.

---

## System Requirements

* Kali Linux or Ubuntu (64-bit)
* VMware or VirtualBox (recommended)
* Root or sudo privileges
* LVM2 package
* Git

---

## Create a Virtual Disk

Before starting, add a new virtual disk to your virtual machine.

Recommended configuration:

* Disk Size: **10 GB**
* Disk Type: **SCSI**
* Storage: **Single File**

After booting Linux, verify the new disk:

```bash
lsblk
```

Example:

```text
sda   60G   Linux Operating System
sdb   10G   New Disk for LVM Project
```

---

## Install LVM

Update the package list:

```bash
sudo apt update
```

Install LVM2:

```bash
sudo apt install lvm2 -y
```

Verify the installation:

```bash
lvm version
```

---

## Create a Physical Volume

```bash
sudo pvcreate /dev/sdb
```

Verify:

```bash
sudo pvs
```

---

## Create a Volume Group

```bash
sudo vgcreate project_vg /dev/sdb
```

Verify:

```bash
sudo vgs
```

---

## Create a Logical Volume

```bash
sudo lvcreate -L 8G -n project_lv project_vg
```

Verify:

```bash
sudo lvs
```

---

## Format the Logical Volume

```bash
sudo mkfs.ext4 /dev/project_vg/project_lv
```

---

## Create a Mount Point

```bash
sudo mkdir -p /mnt/project_storage
```

---

## Mount the Logical Volume

```bash
sudo mount /dev/project_vg/project_lv /mnt/project_storage
```

Verify:

```bash
df -h
```

---

## Configure Persistent Mount

Find the UUID:

```bash
sudo blkid
```

Edit the fstab file:

```bash
sudo nano /etc/fstab
```

Add the following entry (replace the UUID with your logical volume UUID):

```text
UUID=<logical-volume-uuid> /mnt/project_storage ext4 defaults 0 2
```

Verify the configuration:

```bash
sudo mount -a
```

---

## Verify the LVM Configuration

Run:

```bash
sudo pvs
sudo vgs
sudo lvs
lsblk
df -h
```

If all commands execute successfully, the LVM environment has been configured correctly.

---

## Next Steps

After completing the installation:

* Run the monitoring script.
* Test logical volume expansion.
* Review the project documentation.
* Push the project to GitHub.
