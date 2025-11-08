# Task 3: Monitoring & Backup Scripts

## Overview
Bash scripts for system monitoring and database backups.

## Scripts

### 1. monitor_system.sh
Monitors system resources and lists top-consuming processes.

**Features:**
- CPU usage tracking
- Memory usage analysis
- Top 10 CPU-consuming processes
- Top 10 memory-consuming processes
- Disk usage
- System load average

**Usage:**
```bash
./monitor_system.sh
```

### 2. mysql_backup.sh
Automated MySQL database backup with retention policy.

**Features:**
- Individual database backups
- Full system backup
- Gzip compression
- 7-day retention policy
- Automatic cleanup

**Usage:**
```bash
./mysql_backup.sh
```

**Automate with Cron:**
```bash
# Add to crontab
0 2 * * * /path/to/mysql_backup.sh  # Daily at 2 AM
```
