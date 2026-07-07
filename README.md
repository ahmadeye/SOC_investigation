# SOC_investigation
Allied Software Enginner task 4

# Security Audit & SOC Investigation Automation

## Project Overview

This project was developed as part of the Allied Software Engineers Cyber Security Internship (Lab Assignment 04). The objective of this project is to perform a Security Operations Center (SOC) investigation on a Linux system and automate common security auditing tasks using Bash scripting.

The project collects system information, analyzes running processes, investigates network activity, checks memory and disk utilization, generates multiple security reports, and provides basic threat detection warnings automatically.

---

# Objectives

- Perform a basic Linux security assessment.
- Collect important system information.
- Monitor running processes and resource usage.
- Analyze network activity.
- Generate automated security reports.
- Detect common security issues.
- Reduce manual work through Bash scripting.

---

# Features

- Collect Username
- Collect Hostname
- Display OS Information
- Display Kernel Version
- Display Current Date & Time
- Display Running Processes
- Display Top CPU Consuming Processes
- Display Top Memory Consuming Processes
- Display Memory Usage
- Display Disk Usage
- Display Active Users
- Display Network Interfaces
- Display Active Network Connections
- Display Listening Ports
- Generate Security Reports
- Generate Security Summary
- Create Audit Log

---

# Technologies Used

- Kali Linux
- Bash Shell
- Linux Terminal
- GNU Core Utilities
- Git
- GitHub

---

# Project Structure

```
Security_Audit_Report/
│
├── system_information.txt
├── network_report.txt
├── process_report.txt
├── memory_report.txt
├── disk_report.txt
├── security_summary.txt
├── audit.log
├── README.md
└── security_audit.sh
```

---

# Commands Used

The project uses standard Linux commands such as:

- whoami
- hostname
- uname
- cat
- date
- ps
- free
- df
- ip
- ss
- awk
- wc
- mkdir
- echo

---

# Script Execution

### Give Execute Permission

```bash
chmod +x security_audit.sh
```

### Run Script

```bash
./security_audit.sh
```

---

# Generated Reports

The script automatically creates the following files:

### system_information.txt

Contains:

- Username
- Hostname
- Operating System
- Kernel Version
- Current Date & Time

---

### network_report.txt

Contains:

- IP Address
- Network Interfaces
- Active Connections
- Listening Ports

---

### process_report.txt

Contains:

- Running Processes
- Top CPU Processes
- Top Memory Processes

---

### memory_report.txt

Contains current RAM usage.

---

### disk_report.txt

Contains disk utilization details.

---

### security_summary.txt

Contains warning messages and audit summary.

---

### audit.log

Contains:

- Date
- Time
- Audit Status

---

# Threat Detection Logic

The script automatically checks the following conditions:

- More than 20 running processes
- More than 15 listening ports
- Memory utilization above 80%
- Disk utilization above 80%

If any condition is true, a warning message is generated.

Example warnings:

```
WARNING: High Memory Usage Detected
WARNING: Multiple Listening Ports Detected
WARNING: Disk Usage Above Threshold
```

---

# Security Recommendations

- Keep the operating system updated.
- Use strong passwords.
- Enable the firewall.
- Disable unnecessary services.
- Monitor authentication logs regularly.
- Perform periodic security audits.
- Follow the Principle of Least Privilege.
- Keep installed software updated.
- Backup important data regularly.

---

# Learning Outcomes

Through this project I learned:

- Linux Security Auditing
- Bash Scripting
- Process Monitoring
- Network Investigation
- File Permission Management
- Security Report Generation
- Basic Threat Detection
- Security Automation

---

# Future Improvements

The project can be enhanced by adding:

- Nmap integration
- PDF report generation
- HTML security dashboard
- Email notification system
- Scheduled automatic scans
- Log comparison between previous audits

---

# Author

**Muhammad Ahmad**

BS Information Technology

Cyber Security Intern

Allied Software Engineers Internship

---

# License

This project was developed for educational purposes as part of the Allied Software Engineers Cyber Security Internship.
