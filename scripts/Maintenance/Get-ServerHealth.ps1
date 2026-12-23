<#
.SYNOPSIS
    Generates a read-only health report for Nordlicht Windows Server.

.DESCRIPTION
    Collects operating system, disk, critical service,
    and recent Windows event log information.

.NOTES
    Run on NORD-DC01 with administrative privileges.
    This script does not modify system configuration.
#>

[CmdletBinding()]
param(
    [string]$OutputPath = "C:\NORDLICHT-Reports\Maintenance",
    [int]$EventLookbackHours = 24
)

$ErrorActionPreference = "Stop"

try {
    Write-Host "Nordlicht GmbH - Server Health Check" -ForegroundColor Cyan
    Write-Host "Output: $OutputPath"
    Write-Host "Event lookback: $EventLookbackHours hours"

    New-Item -ItemType Directory -Path $OutputPath -Force |
        Out-Null

    $Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $Since = (Get-Date).AddHours(-$EventLookbackHours)

    # 1. Operating System
    Write-Host "`nCollecting operating system information..." -ForegroundColor Yellow

    $OS = Get-CimInstance -ClassName Win32_OperatingSystem

    $Computer = Get-CimInstance -ClassName Win32_ComputerSystem

    $BootTime = $OS.LastBootUpTime
    $Uptime = (Get-Date) - $BootTime

    $SystemReport = [PSCustomObject]@{
        ComputerName = $Computer.Name
        Domain = $Computer.Domain
        OperatingSystem = $OS.Caption
        Version = $OS.Version
        BuildNumber = $OS.BuildNumber
        LastBootTime = $BootTime
        UptimeDays = [math]::Round($Uptime.TotalDays, 2)
        TotalMemoryGB = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)
        FreePhysicalMemoryGB = [math]::Round($OS.FreePhysicalMemory * 1KB / 1GB, 2)
        ReportTime = Get-Date
    }

    $SystemFile = Join-Path $OutputPath "Server-System-$Timestamp.csv"

    $SystemReport |
        Export-Csv -LiteralPath $SystemFile -NoTypeInformation -Encoding UTF8

    # 2. Disk Space
    Write-Host "Collecting disk information..." -ForegroundColor Yellow

    $DiskReport = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3" |
        ForEach-Object {
            $FreePercent = 0

            if ($_.Size -gt 0) {
                $FreePercent = [math]::Round(($_.FreeSpace / $_.Size) * 100, 2)
            }

            [PSCustomObject]@{
                Drive = $_.DeviceID
                VolumeName = $_.VolumeName
                FileSystem = $_.FileSystem
                SizeGB = [math]::Round($_.Size / 1GB, 2)
                FreeSpaceGB = [math]::Round($_.FreeSpace / 1GB, 2)
                FreeSpacePercent = $FreePercent
                Status = if ($FreePercent -lt 10) {
                    "Critical"
                }
                elseif ($FreePercent -lt 20) {
                    "Warning"
                }
                else {
                    "Healthy"
                }
            }
        }

    $DiskFile = Join-Path $OutputPath "Server-Disks-$Timestamp.csv"

    $DiskReport |
        Export-Csv -LiteralPath $DiskFile -NoTypeInformation -Encoding UTF8

    # 3. Critical Services
    Write-Host "Checking critical services..." -ForegroundColor Yellow

    $RequiredServices = @(
        "NTDS",
        "DNS",
        "DHCPServer",
        "LanmanServer",
        "W32Time",
        "Netlogon",
        "DFSR",
        "KDC"
    )

    $ServiceReport = foreach ($ServiceName in $RequiredServices) {
        $Service = Get-Service -Name $ServiceName -ErrorAction SilentlyContinue

        if ($null -eq $Service) {
            [PSCustomObject]@{
                ServiceName = $ServiceName
                DisplayName = "Not Found"
                Status = "Not Found"
                StartType = "Unknown"
            }
        }
        else {
            [PSCustomObject]@{
                ServiceName = $Service.Name
                DisplayName = $Service.DisplayName
                Status = $Service.Status
                StartType = $Service.StartType
            }
        }
    }

    $ServiceFile = Join-Path $OutputPath "Server-Services-$Timestamp.csv"

    $ServiceReport |
        Export-Csv -LiteralPath $ServiceFile -NoTypeInformation -Encoding UTF8

    # 4. Recent Event Logs
    Write-Host "Collecting recent warning and error events..." -ForegroundColor Yellow

    $EventLogs = @(
        "System",
        "Application",
        "Directory Service",
        "DNS Server",
        "DFS Replication"
    )

    $EventReport = foreach ($LogName in $EventLogs) {
        try {
            $Events = Get-WinEvent -FilterHashtable @{
                LogName = $LogName
                StartTime = $Since
                Level = @(1, 2, 3)
            } -MaxEvents 200 -ErrorAction Stop

            foreach ($Event in $Events) {
                [PSCustomObject]@{
                    LogName = $LogName
                    TimeCreated = $Event.TimeCreated
                    Level = $Event.LevelDisplayName
                    EventID = $Event.Id
                    Source = $Event.ProviderName
                    Message = ($Event.Message -replace '\s+', ' ').Trim()
                }
            }
        }
        catch {
            Write-Warning "Could not read event log '$LogName': $($_.Exception.Message)"
        }
    }

    $EventFile = Join-Path $OutputPath "Server-Events-$Timestamp.csv"

    $EventReport |
        Export-Csv -LiteralPath $EventFile -NoTypeInformation -Encoding UTF8

    # 5. Summary
    $Summary = [PSCustomObject]@{
        ComputerName = $Computer.Name
        ReportTime = Get-Date
        DiskCount = @($DiskReport).Count
        CriticalDisks = @($DiskReport | Where-Object Status -eq "Critical").Count
        WarningDisks = @($DiskReport | Where-Object Status -eq "Warning").Count
        RequiredServices = @($ServiceReport).Count
        RunningServices = @($ServiceReport | Where-Object Status -eq "Running").Count
        StoppedServices = @($ServiceReport | Where-Object Status -eq "Stopped").Count
        MissingServices = @($ServiceReport | Where-Object Status -eq "Not Found").Count
        RecentEvents = @($EventReport).Count
        CriticalEvents = @($EventReport | Where-Object Level -eq "Critical").Count
        ErrorEvents = @($EventReport | Where-Object Level -eq "Error").Count
        WarningEvents = @($EventReport | Where-Object Level -eq "Warning").Count
    }

    $SummaryFile = Join-Path $OutputPath "Server-Health-Summary-$Timestamp.csv"

    $Summary |
        Export-Csv -LiteralPath $SummaryFile -NoTypeInformation -Encoding UTF8

    Write-Host "`nServer health collection completed." -ForegroundColor Green

    $Summary | Format-List

    Write-Host "Generated reports:"

    @(
        $SystemFile
        $DiskFile
        $ServiceFile
        $EventFile
        $SummaryFile
    ) | ForEach-Object {
        Write-Host $_
    }
}
catch {
    Write-Error "Server health check failed: $($_.Exception.Message)"
    exit 1
}
