#requires -Modules ActiveDirectory

<#
.SYNOPSIS
    Exports an Active Directory inventory for the Nordlicht environment.

.DESCRIPTION
    Collects organizational units, enabled and disabled user accounts,
    and security group membership information.
    Exports the results as CSV files.
    This script performs read-only operations.
#>

[CmdletBinding()]
param(
    [string]$OutputPath = "C:\NORDLICHT-Reports\AD-Inventory"
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    if (-not (Test-Path -LiteralPath $OutputPath)) {
        New-Item -Path $OutputPath -ItemType Directory -Force | Out-Null
    }

    $Domain = Get-ADDomain
    $Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

    Write-Host "Nordlicht GmbH - Active Directory Inventory" -ForegroundColor Cyan
    Write-Host "Domain: $($Domain.DNSRoot)"
    Write-Host "Output: $OutputPath"
    Write-Host ""

    $OrganizationalUnits = Get-ADOrganizationalUnit -Filter * |
        Select-Object Name, DistinguishedName

    $Users = Get-ADUser -Filter * -Properties `
        Enabled, Department, Title, EmailAddress, Description, `
        LastLogonDate, PasswordLastSet, PasswordNeverExpires |
        Select-Object SamAccountName, Name, Enabled, Department, `
        Title, EmailAddress, Description, LastLogonDate, `
        PasswordLastSet, PasswordNeverExpires, DistinguishedName

    $Groups = foreach ($Group in (Get-ADGroup -Filter * -Properties GroupScope, GroupCategory)) {
        $Members = Get-ADGroupMember -Identity $Group.DistinguishedName -ErrorAction SilentlyContinue

        [PSCustomObject]@{
            GroupName        = $Group.Name
            SamAccountName   = $Group.SamAccountName
            GroupScope       = $Group.GroupScope
            GroupCategory    = $Group.GroupCategory
            MemberCount      = @($Members).Count
            DistinguishedName = $Group.DistinguishedName
        }
    }

    $OUFile = Join-Path $OutputPath "AD-Organizational-Units-$Timestamp.csv"
    $UserFile = Join-Path $OutputPath "AD-Users-$Timestamp.csv"
    $GroupFile = Join-Path $OutputPath "AD-Groups-$Timestamp.csv"

    $OrganizationalUnits | Export-Csv -Path $OUFile -NoTypeInformation -Encoding UTF8
    $Users | Export-Csv -Path $UserFile -NoTypeInformation -Encoding UTF8
    $Groups | Export-Csv -Path $GroupFile -NoTypeInformation -Encoding UTF8

    Write-Host "Inventory completed successfully." -ForegroundColor Green
    Write-Host ""
    Write-Host "Organizational Units: $(@($OrganizationalUnits).Count)"
    Write-Host "User Accounts:        $(@($Users).Count)"
    Write-Host "Security Groups:      $(@($Groups).Count)"
    Write-Host ""
    Write-Host "Generated files:"
    Write-Host $OUFile
    Write-Host $UserFile
    Write-Host $GroupFile
}
catch {
    Write-Error "Active Directory inventory failed: $($_.Exception.Message)"
    exit 1
}
