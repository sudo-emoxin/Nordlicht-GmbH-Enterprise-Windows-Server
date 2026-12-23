[CmdletBinding()]
param(
    [string]$OutputPath = "C:\NORDLICHT-Reports\Audit"
)

$ErrorActionPreference = "Stop"

$ScriptRoot = Split-Path -Parent $PSScriptRoot

$AuditScripts = @(
    @{
        Name = "Active Directory Inventory"
        Path = Join-Path $ScriptRoot "AD\Get-ADInventory.ps1"
        Output = "C:\NORDLICHT-Reports\AD-Inventory"
    },
    @{
        Name = "File Server Inventory"
        Path = Join-Path $ScriptRoot "FileServer\Get-FileServerInventory.ps1"
        Output = "C:\NORDLICHT-Reports\FileServer-Inventory"
    },
    @{
        Name = "Backup Inventory"
        Path = Join-Path $ScriptRoot "Backup\Get-BackupInventory.ps1"
        Output = "C:\NORDLICHT-Reports\Backup-Inventory"
    },
    @{
        Name = "Server Health"
        Path = Join-Path $PSScriptRoot "Get-ServerHealth.ps1"
        Output = "C:\NORDLICHT-Reports\Maintenance"
    }
)

$null = New-Item -ItemType Directory -Path $OutputPath -Force
$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$Results = @()

foreach ($Audit in $AuditScripts) {
    $Started = Get-Date
    $Status = "FAILED"
    $Details = ""

    try {
        if (-not (Test-Path -LiteralPath $Audit.Path)) {
            throw "Script not found: $($Audit.Path)"
        }

        $ArgumentLine = '-NoProfile -ExecutionPolicy Bypass -File "{0}" -OutputPath "{1}"' -f $Audit.Path, $Audit.Output

        $Process = Start-Process -FilePath "powershell.exe" `
            -ArgumentList $ArgumentLine `
            -Wait `
            -PassThru `
            -NoNewWindow

        if ($Process.ExitCode -ne 0) {
            throw "Child PowerShell exited with code $($Process.ExitCode)"
        }

        $Status = "SUCCESS"
        $Details = "Script completed successfully."
    }
    catch {
        $Details = $_.Exception.Message
    }

    $Finished = Get-Date

    $Results += [PSCustomObject]@{
        Audit = $Audit.Name
        Script = Split-Path $Audit.Path -Leaf
        Status = $Status
        Started = $Started
        Finished = $Finished
        DurationSeconds = [math]::Round(($Finished - $Started).TotalSeconds, 2)
        Details = $Details
    }
}

$ReportPath = Join-Path $OutputPath "Nordlicht-Audit-$Timestamp.csv"
$Results | Export-Csv -LiteralPath $ReportPath -NoTypeInformation -Encoding UTF8

$Results | Format-Table Audit, Status, DurationSeconds, Details -AutoSize

Write-Host "Audit report: $ReportPath"

if (@($Results | Where-Object Status -ne "SUCCESS").Count -gt 0) {
    throw "One or more audit scripts failed. Review the CSV report."
}

Write-Host "ALL NORDLICHT AUDIT TASKS COMPLETED SUCCESSFULLY." -ForegroundColor Green
