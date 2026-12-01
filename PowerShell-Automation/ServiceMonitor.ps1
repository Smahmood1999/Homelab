# Windows Service Monitoring Script
# Monitors critical Windows services
# Generates a timestamped report

$ReportFolder = "C:\ITAutomation\Reports"

if (!(Test-Path $ReportFolder)) {
    New-Item -ItemType Directory -Path $ReportFolder -Force
}

# Services to monitor
$Services = @(
    "Spooler",
    "wuauserv",
    "WinDefend",
    "EventLog",
    "TestService"
)

$Results = foreach ($Service in $Services) {

    $Status = Get-Service -Name $Service -ErrorAction SilentlyContinue

    if ($Status) {
        [PSCustomObject]@{
            Computer = $env:COMPUTERNAME
            Service  = $Service
            Status   = $Status.Status
        }
    }
    else {
        [PSCustomObject]@{
            Computer = $env:COMPUTERNAME
            Service  = $Service
            Status   = "Not Found"
        }
    }
}

# Generate report
$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$FilePath = "$ReportFolder\ServiceMonitor_$Timestamp.csv"

$Results | Export-Csv -Path $FilePath -NoTypeInformation
$Results | Format-Table -AutoSize

Write-Host "Service monitoring completed."
Write-Host "Report saved to: $FilePath"

