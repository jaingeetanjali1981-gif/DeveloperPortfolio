#!/bin/bash
# Author: Prachi Jain - System Information Report Script

echo "=========================================="
echo "Name: Prachi Jain | Roll No: N/A | Date: $(date)"
echo "=========================================="

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)
echo "CPU Model: $CPU_MODEL"
echo "CPU Cores: $CPU_CORES"

MEM_INFO=$(free -h | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}')
echo "Memory: $MEM_INFO"

echo "Top 3 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo "=========================================="
echo "Report generated successfully"
