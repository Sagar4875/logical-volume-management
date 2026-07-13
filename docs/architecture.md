# Project Architecture

## Introduction

The Enterprise Logical Volume Management (LVM) Automation project follows the standard Linux LVM architecture. Instead of directly creating filesystems on physical disks, LVM introduces an abstraction layer that makes storage flexible, scalable, and easier to manage.

---

# Architecture Overview

```text
                 +----------------------+
                 |   Virtual Disk       |
                 |     /dev/sdb         |
                 +----------+-----------+
                            |
                            ▼
                 +----------------------+
                 | Physical Volume (PV) |
                 |      /dev/sdb        |
                 +----------+-----------+
                            |
                            ▼
                 +----------------------+
                 |  Volume Group (VG)   |
                 |    project_vg        |
                 +----------+-----------+
                            |
                            ▼
                 +----------------------+
                 | Logical Volume (LV)  |
                 |    project_lv        |
                 +----------+-----------+
                            |
                            ▼
                 +----------------------+
                 | ext4 Filesystem      |
                 +----------+-----------+
                            |
                            ▼
                 +----------------------+
                 | Mount Point          |
                 | /mnt/project_storage |
                 +----------------------+
```

---

# Components

## 1. Physical Disk

A new 10 GB virtual disk was added to the virtual machine.

Example:

```text
/dev/sdb
```

This disk is dedicated to the project and is separate from the operating system disk.

---

## 2. Physical Volume (PV)

The physical disk is initialized as a Physical Volume using LVM.

Command:

```bash
sudo pvcreate /dev/sdb
```

Purpose:

* Converts a raw disk into an LVM-managed storage device.

---

## 3. Volume Group (VG)

The Physical Volume is added to a Volume Group.

Command:

```bash
sudo vgcreate project_vg /dev/sdb
```

Purpose:

* Creates a storage pool.
* Allows one or more physical disks to be managed as a single unit.

---

## 4. Logical Volume (LV)

A Logical Volume is created from the Volume Group.

Command:

```bash
sudo lvcreate -L 8G -n project_lv project_vg
```

Purpose:

* Acts like a traditional partition.
* Can be resized more easily than a standard partition.

---

## 5. Filesystem

The Logical Volume is formatted using the ext4 filesystem.

Command:

```bash
sudo mkfs.ext4 /dev/project_vg/project_lv
```

Purpose:

* Makes the logical volume ready to store files.

---

## 6. Mount Point

The filesystem is mounted.

Command:

```bash
sudo mount /dev/project_vg/project_lv /mnt/project_storage
```

Purpose:

* Makes the storage accessible to users and applications.

---

# Automation Design

The project automates LVM administration through Bash scripts.

## create_storage.sh

Creates the complete LVM environment.

* Creates PV
* Creates VG
* Creates LV
* Formats the filesystem
* Mounts the storage
* Updates `/etc/fstab`

---

## monitor_storage.sh

Displays:

* Disk usage
* Physical Volumes
* Volume Groups
* Logical Volumes
* Mounted filesystems

---

## extend_storage.sh

Allows administrators to:

* Increase logical volume size
* Resize the filesystem
* Verify available storage

---

## cleanup.sh

Removes:

* Logical Volume
* Volume Group
* Physical Volume
* Mount configuration

---

# Design Decisions

This project uses:

* One dedicated virtual disk
* One Physical Volume
* One Volume Group
* One Logical Volume
* ext4 filesystem
* Bash scripting for automation

This design keeps the implementation simple while demonstrating the complete LVM workflow.

---

# Benefits of LVM

* Dynamic storage expansion
* Better storage utilization
* Simplified administration
* Easier filesystem management
* Enterprise-ready storage architecture

---

# Future Enhancements

Possible improvements include:

* Automatic disk detection
* Support for multiple physical disks
* Snapshot creation and management
* Interactive command-line menu
* Logging and audit reports
* Automatic backup before storage modifications

---

# Conclusion

The Enterprise Logical Volume Management (LVM) Automation project demonstrates how Linux storage can be managed efficiently using LVM and Bash scripting. By separating physical storage from logical storage, the project provides a flexible, maintainable, and scalable approach to disk management while automating repetitive administrative tasks.
