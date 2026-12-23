#requires -Modules WindowsServerBackup

<#
.SYNOPSIS
    Generates a read-only inventory of Nordlicht Windows Server Backup.

.DESCRIPTION
    Collects Windows Server Backup summary, backup versions,
    and configured backup policy information.

.NOTES
    Run on NORD-DC01 with administrative privileges.
    This script does not create, modify, or delete backups.
#>

[CmdletBinding()]
param(
    [string]$OutputPath = "C:\NORDLICHT-Reports\Backup-Inventory"
)

$ErrorActionPreference = "Stop"

function Convert-ToReportValue {
    param($Value)

    if ($null -eq $Value) {
        return ""
    }

    if ($Value -is [System.Array]) {
        return (($Value | ForEach-Object { "$_" }) -join "; ")
    }

    return "$Value"
}

try {
    Write-Host "Nordlicht GmbH - Backup Inventory" -ForegroundColor Cyan
    Write-Host "Output: $OutputPath"

    New-Item -ItemType Directory -Path $OutputPath -Force |
        Out-Null

    $Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

    # 1. Backup Summary
    Write-Host "`nCollecting backup summary..." -ForegroundColor Yellow

    $Summary = Get-WBSummary -ErrorAction Stop

    $SummaryProperties = @(
        "LastBackupTime",
        "LastBackupResultHR",
        "LastBackupResultDetailedHR",
        "NextBackupTime",
        "NumberOfVersions",
        "BackupTarget"
    )

    $SummaryReport = foreach ($PropertyName in $SummaryProperties) {
        $Property = $Summary.PSObject.Properties[$PropertyName]

        if ($null -ne $Property) {
            [PSCustomObject]@{
                Property = $PropertyName
                Value = Convert-ToReportValue $Property.Value
            }
        }
    }

    $SummaryFile = Join-Path $OutputPath "Backup-Summary-$Timestamp.csv"

    $SummaryReport |
        Export-Csv -LiteralPath $SummaryFile -NoTypeInformation -Encoding UTF8

    # 2. Backup Versions
    Write-Host "Collecting backup versions..." -ForegroundColor Yellow

    $BackupSets = @(Get-WBBackupSet -ErrorAction Stop)

    $BackupSetReport = foreach ($BackupSet in $BackupSets) {
        [PSCustomObject]@{
            BackupTime = Convert-ToReportValue $BackupSet.BackupTime
            BackupTarget = Convert-ToReportValue $BackupSet.BackupTarget
            BackupSetID = Convert-ToReportValue $BackupSet.BackupSetID
            VersionID = Convert-ToReportValue $BackupSet.VersionID
            BackupSetType = Convert-ToReportValue $BackupSet.BackupSetType
        }
    }

    $BackupSetsFile = Join-Path $OutputPath "Backup-Versions-$Timestamp.csv"

    $BackupSetReport |
        Export-Csv -LiteralPath $BackupSetsFile -NoTypeInformation -Encoding UTF8

    # 3. Backup Policy
    Write-Host "Collecting backup policy..." -ForegroundColor Yellow

    $PolicyReport = @()

    try {
        $Policy = Get-WBPolicy -ErrorAction Stop

        if ($null -ne $Policy) {
            $PolicyProperties = @(
                "Schedule",
                "BackupTargets",
                "VolumesToBackup",
                "FilesToBackup",
                "BackupCopies"
            )

            $PolicyReport = foreach ($PropertyName in $PolicyProperties) {
                $Property = $Policy.PSObject.Properties[$PropertyName]

                if ($null -ne $Property) {
                    [PSCustomObject]@{
                        Property = $PropertyName
                        Value = Convert-ToReportValue $Property.Value
                    }
                }
            }
        }
    }
    catch {
        Write-Warning "Could not retrieve backup policy: $($_.Exception.Message)"
    }

    $PolicyFile = Join-Path $OutputPath "Backup-Policy-$Timestamp.csv"

    $PolicyReport |
        Export-Csv -LiteralPath $PolicyFile -NoTypeInformation -Encoding UTF8

    Write-Host "`nBackup inventory completed." -ForegroundColor Green
    Write-Host "Backup Versions Found: $($BackupSets.Count)"
    Write-Host "Policy Properties Found: $(@($PolicyReport).Count)"

    Write-Host "`nGenerated files:"

    @(
        $SummaryFile
        $BackupSetsFile
        $PolicyFile
    ) | ForEach-Object {
        Write-Host $_
    }
}
catch {
    Write-Error "Backup inventory failed: $($_.Exception.Message)"
    exit 1
}
