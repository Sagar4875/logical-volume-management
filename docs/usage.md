# Usage Guide

## Overview

This document explains how to use each script included in the Enterprise Logical Volume Management (LVM) Automation project.

---

# Project Workflow

The project follows the sequence below:

```text
Virtual Disk
      │
      ▼
Create Physical Volume (PV)
      │
      ▼
Create Volume Group (VG)
      │
      ▼
Create Logical Volume (LV)
      │
      ▼
Format Filesystem (ext4)
      │
      ▼
Mount Storage
      │
      ▼
Monitor Storage
      │
      ▼
Extend Storage
      │
      ▼
Cleanup
```

---

# Script 1: create_storage.sh

### Purpose

Automates the complete LVM storage setup.

### Command

```bash
sudo ./scripts/create_storage.sh
```

### Operations Performed

* Checks for root privileges
* Verifies the target disk exists
* Installs LVM2 if required
* Creates a Physical Volume (PV)
* Creates a Volume Group (VG)
* Creates a Logical Volume (LV)
* Formats the logical volume with ext4
* Creates the mount point
* Mounts the logical volume
* Updates `/etc/fstab`
* Displays the final storage information

---

# Script 2: monitor_storage.sh

### Purpose

Displays the current status of the LVM environment.

### Command

```bash
./scripts/monitor_storage.sh
```

### Information Displayed

* System information
* Disk usage
* Physical Volumes
* Volume Groups
* Logical Volumes
* Mounted filesystems
* Block devices

---

# Script 3: extend_storage.sh

### Purpose

Extends the logical volume and resizes the filesystem.

### Command

```bash
sudo ./scripts/extend_storage.sh
```

### Example

When prompted:

```text
Enter additional size:
```

Enter a value such as:

```text
500M
```

or

```text
1G
```

The script extends the logical volume and resizes the filesystem automatically.

---

# Script 4: cleanup.sh

### Purpose

Removes the test LVM environment.

### Command

```bash
sudo ./scripts/cleanup.sh
```

### Operations Performed

* Unmounts the logical volume
* Removes the `/etc/fstab` entry
* Deletes the Logical Volume
* Deletes the Volume Group
* Removes the Physical Volume

---

# Verification Commands

Use these commands to verify the environment:

```bash
sudo pvs
sudo vgs
sudo lvs
lsblk
df -h
```

---

# Troubleshooting

## Disk Not Found

Verify the available disks:

```bash
lsblk
```

---

## LVM Commands Not Found

Install LVM2:

```bash
sudo apt update
sudo apt install lvm2 -y
```

---

## Mount Failed

Check the UUID:

```bash
sudo blkid
```

Verify the `/etc/fstab` configuration:

```bash
sudo mount -a
```

---

## Permission Denied

Run the script using:

```bash
sudo ./scripts/<script_name>.sh
```

---

# Best Practices

* Never perform LVM operations on the operating system disk.
* Verify disk names before creating a Physical Volume.
* Keep regular backups before modifying storage.
* Test configuration changes before rebooting the system.
* Validate the `/etc/fstab` file after every update.

---

# Conclusion

This project demonstrates the complete lifecycle of Linux Logical Volume Management, from storage creation to monitoring, expansion, and cleanup using reusable Bash automation scripts.
