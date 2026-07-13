# Enterprise Logical Volume Management (LVM) Automation using Bash

## Overview

Enterprise Logical Volume Management (LVM) Automation is a Linux administration project that demonstrates how to configure, manage, monitor, and extend storage using Linux Logical Volume Manager (LVM). The project automates common storage management tasks using Bash scripts, making LVM deployment faster, repeatable, and easier to understand.

This project was developed on Kali Linux running in VMware and simulates how Linux system administrators manage storage in enterprise environments.

---

## Problem Statement

Traditional disk partitioning is inflexible. If a partition becomes full, increasing its size is difficult and often requires downtime.

LVM solves this problem by introducing a flexible storage layer that allows administrators to:

* Expand storage dynamically
* Create logical volumes
* Manage storage efficiently
* Resize filesystems
* Simplify storage administration

---

## Features

* Create Physical Volumes (PV)
* Create Volume Groups (VG)
* Create Logical Volumes (LV)
* Format logical volumes using ext4
* Mount storage
* Configure persistent mounting using `/etc/fstab`
* Monitor storage information
* Extend logical volumes
* Clean up the LVM environment
* Automate storage management using Bash

---

## Technologies Used

* Kali Linux
* Bash Scripting
* LVM2
* ext4 Filesystem
* VMware
* Git
* GitHub

---

## Project Structure

```text
logical-volume-management/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── scripts/
│   ├── create_storage.sh
│   ├── monitor_storage.sh
│   ├── extend_storage.sh
│   └── cleanup.sh
│
├── docs/
│   ├── installation.md
│   ├── usage.md
│   └── architecture.md
│
└── screenshots/
```

---

## LVM Architecture

```text
Virtual Disk (/dev/sdb)
          │
          ▼
Physical Volume (PV)
          │
          ▼
Volume Group (project_vg)
          │
          ▼
Logical Volume (project_lv)
          │
          ▼
ext4 Filesystem
          │
          ▼
Mount Point (/mnt/project_storage)
```

---

## Installation

Install LVM:

```bash
sudo apt update
sudo apt install lvm2 -y
```

Clone the repository:

```bash
git clone https://github.com/<your-username>/logical-volume-management.git
cd logical-volume-management
```

Make scripts executable:

```bash
chmod +x scripts/*.sh
```

---

## Usage

Monitor storage:

```bash
./scripts/monitor_storage.sh
```

Create storage:

```bash
sudo ./scripts/create_storage.sh
```

Extend storage:

```bash
sudo ./scripts/extend_storage.sh
```

Clean up:

```bash
sudo ./scripts/cleanup.sh
```

---

## Learning Outcomes

Through this project I gained practical experience with:

* Linux storage administration
* Logical Volume Management (LVM)
* Filesystem management
* Bash scripting
* Infrastructure automation
* Git and GitHub project management

---

## Challenges Faced

One major challenge was configuring persistent mounting using `/etc/fstab`.

Initially, the UUID of the root partition was mistakenly used instead of the UUID of the logical volume. This caused the wrong filesystem to be mounted. The issue was resolved by identifying the correct UUID using `blkid`, updating `/etc/fstab`, and verifying the configuration using `mount -a`.

This improved my understanding of Linux storage configuration and troubleshooting.

---

## Future Improvements

* Automatic disk detection
* Support for multiple disks
* Interactive menu interface
* Colored terminal output
* Logging and reporting
* Backup and restore functionality

---

## Author

**Sagar Dhoke**

B.Tech Computer Science & Engineering

Cyber Security Enthusiast

---

## License

This project is licensed under the MIT License.
