# Linux System Health Dashboard

A Bash-based system health monitoring dashboard that collects and displays key Linux system metrics in a clean and readable format.

## Features

* Display current date and time
* Show system hostname
* Monitor system uptime
* Display memory utilization
* Display disk utilization
* Show currently logged-in users
* List top CPU-consuming processes
* List top memory-consuming processes

## Project Structure

```text
linux_system_health_dashboard/
│
├── scripts/
│   └── health_dashboard.sh
│
├── reports/
│   └── health_report.log
│
├── README.md
│
└── .gitignore
```

## Commands Used

This project utilizes common Linux administration commands:

* `hostname`
* `uptime`
* `free -h`
* `df -h`
* `who`
* `ps aux`
* `awk`
* `grep`
* `column`

## Sample Output

```text
---------------
SYSTEM HEALTH DASHBOARD
---------------

Sat Jun 6 17:25:26 UTC 2026

Hostname: DESKTOP-HUTUM28

System Uptime: up 3hours 02mins

Memory Usage:
Total: 3.7Gi
Used: 471Mi
Free: 3.2Gi

Disk Usage:
Filesystem  Size  Used  Avail  Use%
drivers     477G  161G  316G   34%
/dev/sdd    1007G 3.2G  953G   1%

Logged In Users:
mithuna

Top CPU Processes:
PID   %CPU  COMMAND
1797  100   /bin/bash

Top Memory Processes:
PID   %MEM  COMMAND
312   2.0   /usr/bin/dockerd
```

## How to Run

Make the script executable:

```bash
chmod +x scripts/health_dashboard.sh
```

Run the dashboard:

```bash
./scripts/health_dashboard.sh
```

## Learning Outcomes

This project helped strengthen practical skills in:

* Linux system administration
* Bash scripting
* Process monitoring
* System resource monitoring
* Text processing using awk
* Report generation
* Git and GitHub workflow

## Author

Mithuna Raj

