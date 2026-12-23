#requires -Modules SmbShare

<#
.SYNOPSIS
    Generates a read-only inventory of the Nordlicht File Server.

.DESCRIPTION
    Exports SMB shares, SMB share permissions, NTFS permissions,
    and SMB server security configuration.

.NOTES
    Run on NORD-DC01 with administrative privileges.
    This script does not modify server configuration or permissions.
#>

[CmdletBinding()]
param(
    [string]$OutputPath = "C:\NORDLICHT-Reports\FileServer-Inventory"
)

$ErrorActionPreference = "Stop"

try {
    Write-Host "Nordlicht GmbH - File Server Inventory" -ForegroundColor Cyan
    Write-Host "Output: $OutputPath"

    Import-Module SmbShare -ErrorAction Stop

    New-Item -ItemType Directory -Path $OutputPath -Force |
        Out-Null

    $Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

    # 1. SMB Share Inventory
    $Shares = @(Get-SmbShare | Where-Object { -not $_.Special })

    $ShareInventory = foreach ($Share in $Shares) {
        [PSCustomObject]@{
            Name        = $Share.Name
            Path        = $Share.Path
            Description = $Share.Description
            ScopeName   = $Share.ScopeName
            FolderEnumerationMode = $Share.FolderEnumerationMode
            CachingMode = $Share.CachingMode
            EncryptData = $Share.EncryptData
            ContinuouslyAvailable = $Share.ContinuouslyAvailable
        }
    }

    $ShareFile = Join-Path $OutputPath "FileServer-Shares-$Timestamp.csv"

    $ShareInventory |
        Export-Csv -LiteralPath $ShareFile -NoTypeInformation -Encoding UTF8

    # 2. SMB Share Permissions
    $SharePermissions = foreach ($Share in $Shares) {
        try {
            $Entries = Get-SmbShareAccess -Name $Share.Name -ErrorAction Stop

            foreach ($Entry in $Entries) {
                [PSCustomObject]@{
                    ShareName     = $Share.Name
                    AccountName   = $Entry.AccountName
                    AccessControl = $Entry.AccessControlType
                    AccessRight   = $Entry.AccessRight
                }
            }
        }
        catch {
            Write-Warning "Could not read permissions for share: $($Share.Name)"
        }
    }

    $SharePermissionFile = Join-Path $OutputPath "FileServer-Share-Permissions-$Timestamp.csv"

    $SharePermissions |
        Export-Csv -LiteralPath $SharePermissionFile -NoTypeInformation -Encoding UTF8

    # 3. NTFS Permissions
    $NtfsPermissions = foreach ($Share in $Shares) {
        if (Test-Path -LiteralPath $Share.Path) {
            try {
                $Acl = Get-Acl -LiteralPath $Share.Path -ErrorAction Stop

                foreach ($Rule in $Acl.Access) {
                    [PSCustomObject]@{
                        ShareName       = $Share.Name
                        Path            = $Share.Path
                        Owner           = $Acl.Owner
                        Identity        = $Rule.IdentityReference.Value
                        FileSystemRights = $Rule.FileSystemRights
                        AccessControl   = $Rule.AccessControlType
                        IsInherited     = $Rule.IsInherited
                        InheritanceFlags = $Rule.InheritanceFlags
                        PropagationFlags = $Rule.PropagationFlags
                    }
                }
            }
            catch {
                Write-Warning "Could not read NTFS permissions for: $($Share.Path)"
            }
        }
    }

    $NtfsPermissionFile = Join-Path $OutputPath "FileServer-NTFS-Permissions-$Timestamp.csv"

    $NtfsPermissions |
        Export-Csv -LiteralPath $NtfsPermissionFile -NoTypeInformation -Encoding UTF8

    # 4. SMB Server Security Configuration
    $SmbConfig = Get-SmbServerConfiguration

    $SecurityInventory = [PSCustomObject]@{
        EnableSMB1Protocol       = $SmbConfig.EnableSMB1Protocol
        EnableSMB2Protocol       = $SmbConfig.EnableSMB2Protocol
        RequireSecuritySignature = $SmbConfig.RequireSecuritySignature
        EnableSecuritySignature  = $SmbConfig.EnableSecuritySignature
        EncryptData              = $SmbConfig.EncryptData
        RejectUnencryptedAccess  = $SmbConfig.RejectUnencryptedAccess
        EnableAuthenticateUserSharing = $SmbConfig.EnableAuthenticateUserSharing
        AuditSmb1Access          = $SmbConfig.AuditSmb1Access
    }

    $SecurityFile = Join-Path $OutputPath "FileServer-SMB-Security-$Timestamp.csv"

    $SecurityInventory |
        Export-Csv -LiteralPath $SecurityFile -NoTypeInformation -Encoding UTF8

    Write-Host "`nInventory completed successfully." -ForegroundColor Green
    Write-Host "SMB Shares: $($Shares.Count)"
    Write-Host "Share Permission Entries: $(@($SharePermissions).Count)"
    Write-Host "NTFS Permission Entries: $(@($NtfsPermissions).Count)"

    Write-Host "`nGenerated files:"
    @(
        $ShareFile
        $SharePermissionFile
        $NtfsPermissionFile
        $SecurityFile
    ) | ForEach-Object {
        Write-Host $_
    }
}
catch {
    Write-Error "File Server inventory failed: $($_.Exception.Message)"
    exit 1
}
