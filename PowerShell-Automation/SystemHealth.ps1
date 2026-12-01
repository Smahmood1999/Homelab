# System Health Monitoring Script
# Collects CPU, RAM, and disk space information
# Exports results to a CSV report

$ReportFolder = "C:\ITAutomation\Reports"

# Create report directory
if (!(Test-Path $ReportFolder)) {
    New-Item -ItemType Directory -Path $ReportFolder -Force
}

# Collect system information
$OS = Get-CimInstance Win32_OperatingSystem

$CPU = (Get-CimInstance Win32_Processor |
    Measure-Object -Property LoadPercentage -Average).Average

$Disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

# Create system health report
$Report = [PSCustomObject]@{
    Computer    = $env:COMPUTERNAME
    Date        = Get-Date
    CPU_Percent = $CPU
    Total_RAM_GB = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
    Free_RAM_GB  = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
    Free_Disk_GB = [math]::Round($Disk.FreeSpace / 1GB, 2)
}

# Generate timestamped filename
$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$FilePath = "$ReportFolder\SystemHealth_$Timestamp.csv"

# Export results
$Report | Export-Csv -Path $FilePath -NoTypeInformation

# Display results
$Report | Format-Table -AutoSize

Write-Host "System health report completed."
Write-Host "Report saved to: $FilePath"

