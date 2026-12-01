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

This lab uses PowerShell to retrieve recent Windows Event Log
information for troubleshooting. A new repository script has been added;
its execution and report output still require local verification.

### Tasks Performed

- Retrieved Windows Event Log entries.
- Collected relevant system event information.
- Generated event log reports.
- Follow-up: run the new script locally and verify the CSV report.

### Skills Demonstrated

- Event Log Monitoring
- Log Analysis
- Windows Troubleshooting
- Automated Reporting

## Project Results

System health and service monitoring scripts and screenshots are included.
An Event Log monitoring script has been added and is awaiting local testing.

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

## Event Log Monitoring

- [View Event Log Monitoring Script](EventLogMonitor.ps1)
- Run it in Windows PowerShell and check the CSV report in `C:\\ITAutomation\\Reports`.
- Add screenshots after testing. Remove usernames, machine identifiers, and sensitive log messages before publishing.

## PowerShell Scripts

- [System Health Monitoring Script](SystemHealth.ps1)
- [Windows Service Monitoring Script](ServiceMonitor.ps1)
- [Windows Event Log Monitoring Script](EventLogMonitor.ps1)

