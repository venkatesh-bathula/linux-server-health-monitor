# Linux Server Health Monitoring & Alert System

## 1. Project Overview

The Linux Server Health Monitoring & Alert System is a Bash-based project developed on Ubuntu Linux.

It monitors important server resources, checks network connectivity, identifies potential system issues, and generates timestamped health reports.

## 2. Project Objectives

- Monitor CPU load average.
- Monitor RAM usage.
- Check disk space utilization.
- Identify top memory-consuming processes.
- Monitor network interfaces.
- Verify internet connectivity.
- Check DNS resolution.
- Generate health reports.
- Display threshold-based warning alerts.

## 3. Technologies Used

- Ubuntu Linux
- Bash Shell Scripting
- VMware Workstation
- Linux system monitoring utilities
- sysstat

## 4. Monitoring Commands

| Command | Purpose |
|---|---|
| `uptime` | Displays system uptime and load average |
| `free -h` | Displays memory usage |
| `df -h` | Checks disk utilization |
| `ps aux` | Displays running processes |
| `lscpu` | Displays CPU information |
| `ip -br addr` | Displays network interfaces |
| `ping` | Tests network connectivity |
| `nslookup` | Checks DNS resolution |
| `mpstat` | Monitors CPU statistics |

## 5. Project Features

### System Monitoring
- CPU load average monitoring.
- RAM usage monitoring.
- Disk space monitoring.
- Top process identification.
- Network interface information.

### Connectivity Monitoring
- Internet connectivity check.
- DNS resolution check.

### Alert System
- Disk usage warning at 80% or above.
- RAM usage warning at 80% or above.
- CPU load-average warning using a configured threshold.

### Health Report Generation
The script generates timestamped text reports containing system information and monitoring results.

## 6. Project Structure

```text
server-health-monitor/
|
|-- health-monitor.sh
|-- README.md
|-- health_report_YYYYMMDD_HHMMSS.txt
```

## 7. How to Run

Navigate to the project directory:

```bash
cd ~/server-health-monitor
```

Give execution permission:

```bash
chmod +x health-monitor.sh
```

Execute the monitoring script:

```bash
./health-monitor.sh
```

## 8. Expected Results

The script displays:
- Hostname and system uptime.
- CPU load average.
- Memory and disk usage.
- Top memory-consuming processes.
- Network interface information.
- Internet and DNS connectivity status.
- Threshold-based warning messages.
- Generated health report.

## 9. Learning Outcomes

Through this project, I gained practical experience in:

- Linux system administration.
- Bash scripting.
- CPU, RAM and disk monitoring.
- Linux process management.
- Network troubleshooting.
- DNS diagnostics.
- Basic system health reporting.
- Threshold-based monitoring and alerts.

## 10. Project Status

Core monitoring functionality and manual health report generation have been implemented and tested.

Cron-based automatic scheduling is not yet verified and is not included as a completed feature.

## 11. Future Improvements

- Verify automated monitoring through cron.
- Add email notifications for critical alerts.
- Improve CPU utilization monitoring.
- Add historical health data analysis.
- Develop more advanced monitoring dashboards.

---

**Project:** Linux Server Health Monitoring & Alert System  
**Platform:** Ubuntu Linux  
**Language:** Bash
