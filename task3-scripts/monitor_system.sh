#!/bin/bash

echo "=========================================="
echo "   SYSTEM RESOURCE MONITORING REPORT"
echo "=========================================="
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Hostname: $(hostname)"
echo "=========================================="

# CPU Usage
echo -e "\n--- CPU USAGE ---"
cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
echo "Current CPU Usage: ${cpu_usage}%"

cpu_info=$(lscpu | grep "Model name" | cut -d':' -f2 | xargs)
echo "CPU Model: ${cpu_info}"

cpu_cores=$(nproc)
echo "CPU Cores: ${cpu_cores}"

# Memory Usage
echo -e "\n--- MEMORY USAGE ---"
free -h | grep -E "Mem|Swap"

total_mem=$(free -m | awk 'NR==2{print $2}')
used_mem=$(free -m | awk 'NR==2{print $3}')
mem_percentage=$(awk "BEGIN {printf \"%.2f\", ($used_mem/$total_mem)*100}")
echo "Memory Usage Percentage: ${mem_percentage}%"

# Top 10 CPU consuming processes
echo -e "\n--- TOP 10 CPU CONSUMING PROCESSES ---"
printf "%-8s %-6s %-6s %-12s %s\n" "PID" "CPU%" "MEM%" "USER" "COMMAND"
echo "-------------------------------------------------------"
ps aux --sort=-%cpu | head -n 11 | tail -n 10 | awk '{printf "%-8s %-6s %-6s %-12s %s\n", $2, $3, $4, $1, $11}'

# Top 10 Memory consuming processes
echo -e "\n--- TOP 10 MEMORY CONSUMING PROCESSES ---"
printf "%-8s %-6s %-6s %-12s %s\n" "PID" "CPU%" "MEM%" "USER" "COMMAND"
echo "-------------------------------------------------------"
ps aux --sort=-%mem | head -n 11 | tail -n 10 | awk '{printf "%-8s %-6s %-6s %-12s %s\n", $2, $3, $4, $1, $11}'

# Disk Usage
echo -e "\n--- DISK USAGE ---"
df -h | grep -E "Filesystem|/dev/"

# System Load Average
echo -e "\n--- SYSTEM LOAD AVERAGE ---"
uptime

# Network Statistics
echo -e "\n--- NETWORK STATISTICS ---"
echo "Active Network Connections:"
netstat -tuln 2>/dev/null | grep LISTEN | wc -l || echo "N/A"

echo -e "\n=========================================="
echo "Monitoring completed at $(date)"
echo "=========================================="
