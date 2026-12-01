# PowerShell Automation Homelab

## Project Overview

This project demonstrates hands-on experience with PowerShell
scripting and IT automation in a Windows environment.

The objective is to automate routine system administration
tasks, monitor system resources, identify service issues,
and collect Windows Event Log information for troubleshooting.

## Technologies Used

- Windows PowerShell
- Windows 10/11
- Windows Services
- Windows Event Viewer
- CSV Reporting
- Windows Task Scheduler (Future Enhancement)

## Project 1: System Health Monitoring

Developed a PowerShell script to collect and report system
health information.

### Tasks Performed

- Collected computer name and timestamps.
- Monitored CPU utilization.
- Collected total and available RAM.
- Monitored available disk space.
- Exported system health information to CSV reports.

### Skills Demonstrated

- System Resource Monitoring
- PowerShell Scripting
- Automated Reporting
- Windows Administration

## Project 2: Windows Service Monitoring

Developed a PowerShell script to monitor Windows services
and identify potential service availability issues.

### Tasks Performed

- Retrieved Windows service status.
- Identified stopped or unavailable services.
- Tested service monitoring functionality.
- Generated service monitoring reports.
- Verified script output.

### Skills Demonstrated

- Windows Service Administration
- Service Monitoring
- Technical Troubleshooting
- PowerShell Automation

## Project 3: Windows Event Log Monitoring

### Project Objective

Create a PowerShell script for reviewing recent Windows events that may help with system troubleshooting. This is a **documented homelab script**, not a validated monitoring deployment.

### Script Capabilities (Designed)

- Query the local **System** and **Application** Windows Event Logs using `Get-WinEvent`.
- Filter events from the last 24 hours at **Critical**, **Error**, and **Warning** levels.
- Collect event timestamps, log names, providers, event IDs, severity levels, and messages.
- Display a summary in PowerShell and export matching results to a timestamped CSV file in `C:\ITAutomation\Reports`.
- Report when no matching events are found and handle other query errors.

### Source Code

[View EventLogMonitor.ps1](EventLogMonitor.ps1)

### Testing and Troubleshooting Status

- The PowerShell script has been added to this repository.
- An error was reported during an earlier attempt to run it; the exact error has not been diagnosed.
- **Successful execution and CSV output have not been verified for this version.**
- The original Event Log screenshot is unavailable, so no screenshot or successful test result is claimed here.
- Testing, troubleshooting, and screenshot evidence can be added later.

### Skills Practiced

- Windows Event Log queries
- PowerShell scripting and error handling
- Event filtering and CSV reporting
- Technical documentation

## Project Results

System health and service monitoring scripts and screenshots are included.
An Event Log monitoring script has been added; an earlier execution error remains unresolved and this version is unverified.

These projects demonstrate how PowerShell can automate
routine administrative tasks without requiring an
Active Directory domain environment.

## Project Documentation

Screenshots and PowerShell scripts are included in this
repository to demonstrate configuration, execution,
and project results.

## Future Improvements

- Automate script execution using Task Scheduler.
- Implement email notifications for service failures.
- Configure resource utilization thresholds.
- Implement centralized reporting.
- Add error handling and logging.
- Expand monitoring to multiple Windows computers.

## Skills Developed

- PowerShell Scripting
- IT Automation
- Systems Administration
- Windows Administration
- Infrastructure Monitoring
- Technical Troubleshooting
- Log Analysis
- Technical Documentation

## Project Screenshots

### System Health Monitoring

![System Health Screenshot 1](SystemHealth%20Script.1.png)

![System Health Screenshot 2](SystemHealth%20Script%20Screenshot.2.png)

![System Health Screenshot 3](SystemHealth%20Script%20Screenshot.3.png)

## Windows Service Monitoring Screenshots

![Service Monitoring Screenshot 1](ServiceMonitor%20Script%20Screenshot%201.png)

![Service Monitoring Screenshot 2](ServiceMonitor%20Script%20Screenshot%202.png)

![Service Monitoring Screenshot 3](ServiceMonitor%20Script%20Screenshot%203.png)

## PowerShell Scripts

- [System Health Monitoring Script](SystemHealth.ps1)
- [Windows Service Monitoring Script](ServiceMonitor.ps1)
- [Windows Event Log Monitoring Script](EventLogMonitor.ps1)

