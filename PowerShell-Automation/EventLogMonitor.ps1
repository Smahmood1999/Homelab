# Windows Event Log Monitoring Homelab
# Reads recent warning, error, and critical events from local Windows logs.
# Run on a Windows 10/11 machine with PowerShell 5.1 or later.
# Some events may require an elevated PowerShell session.

$ReportFolder = "C:\ITAutomation\Reports"
$HoursBack = 24
$LogNames = @("System", "Application")

New-Item -ItemType Directory -Path $ReportFolder -Force | Out-Null
$StartTime = (Get-Date).AddHours(-$HoursBack)

try {
    $Events = Get-WinEvent -FilterHashtable @{
        LogName   = $LogNames
        StartTime = $StartTime
        Level     = @(1, 2, 3) # Critical, Error, Warning
    } -ErrorAction Stop

    $Report = $Events | Select-Object @(
        @{Name = "Computer"; Expression = { $env:COMPUTERNAME }}
        TimeCreated
        LogName
        ProviderName
        Id
        LevelDisplayName
        @{Name = "Message"; Expression = { ($_.Message -replace "[\r\n]+", " ").Trim() }}
    )
}
catch {
    # Windows uses this error when the query has no matching events.
    if ($_.FullyQualifiedErrorId -like "NoMatchingEventsFound*") {
        Write-Host "No critical, error, or warning events found in the last $HoursBack hours."
        return
    }
    Write-Error "Unable to read event logs: $($_.Exception.Message)"
    return
}

$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$OutputFile = Join-Path $ReportFolder "EventLog_$Timestamp.csv"
$Report | Export-Csv -Path $OutputFile -NoTypeInformation -Encoding UTF8

$Report | Select-Object -First 15 Computer, TimeCreated, LogName, Id, LevelDisplayName |
    Format-Table -AutoSize

Write-Host "Event log report complete: $($Report.Count) event(s)."
Write-Host "Saved to: $OutputFile"
Write-Host "Review and redact event messages before sharing reports publicly."
