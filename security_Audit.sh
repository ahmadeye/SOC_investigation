#!/bin/bash

# ==============================
# Security Audit Script
# Allied Software Engineers
# ==============================

REPORT_DIR="Security_Audit_Report"

mkdir -p "$REPORT_DIR"

echo "Security Audit Started..."


# ------------------------------
# System Information
# ------------------------------

echo "Collecting System Information..."

{
echo "========== SYSTEM INFORMATION =========="
echo "Username: $(whoami)"
echo "Hostname: $(hostname)"
echo "OS Information:"
cat /etc/os-release
echo
echo "Kernel Version:"
uname -r
echo
echo "Date & Time:"
date
} > "$REPORT_DIR/system_information.txt"


# ------------------------------
# Network Report
# ------------------------------

echo "Collecting Network Information..."

{
echo "========== NETWORK REPORT =========="
echo
echo "IP Address"
ip addr

echo
echo "Network Interfaces"
ip link

echo
echo "Active Connections"
ss -tunap

echo
echo "Listening Ports"
ss -tuln

} > "$REPORT_DIR/network_report.txt"


# ------------------------------
# Process Report
# ------------------------------

echo "Collecting Process Information..."

{
echo "========== PROCESS REPORT =========="

echo
echo "Running Processes"
ps aux

echo
echo "Top 10 CPU Processes"
ps aux --sort=-%cpu | head -11

echo
echo "Top 10 Memory Processes"
ps aux --sort=-%mem | head -11

} > "$REPORT_DIR/process_report.txt"


# ------------------------------
# Memory Report
# ------------------------------

echo "Collecting Memory Information..."

free -h > "$REPORT_DIR/memory_report.txt"


# ------------------------------
# Disk Report
# ------------------------------

echo "Collecting Disk Information..."

df -h > "$REPORT_DIR/disk_report.txt"


# ------------------------------
# Security Summary
# ------------------------------

SUMMARY="$REPORT_DIR/security_summary.txt"

echo "Generating Security Summary..."

echo "========== SECURITY SUMMARY ==========" > "$SUMMARY"

PROCESS_COUNT=$(ps -e | wc -l)

if [ "$PROCESS_COUNT" -gt 20 ]; then
echo "WARNING: More than 20 running processes detected." >> "$SUMMARY"
fi

PORT_COUNT=$(ss -tuln | wc -l)

if [ "$PORT_COUNT" -gt 15 ]; then
echo "WARNING: Multiple Listening Ports Detected." >> "$SUMMARY"
fi

MEMORY=$(free | awk '/Mem:/ {print int($3/$2 *100)}')

if [ "$MEMORY" -gt 80 ]; then
echo "WARNING: High Memory Usage Detected." >> "$SUMMARY"
fi

DISK=$(df / | awk 'NR==2 {gsub("%",""); print $5}')

if [ "$DISK" -gt 80 ]; then
echo "WARNING: Disk Usage Above Threshold." >> "$SUMMARY"
fi

echo
echo "Audit Completed Successfully." >> "$SUMMARY"


# ------------------------------
# Audit Log
# ------------------------------

{
echo "========== AUDIT LOG =========="
echo "Date: $(date)"
echo "Status: Completed Successfully"
} > "$REPORT_DIR/audit.log"

echo
echo "Security Audit Completed Successfully."
