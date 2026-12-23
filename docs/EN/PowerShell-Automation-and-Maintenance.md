# PowerShell Automation and Maintenance

## 1. Overview
This document describes the PowerShell automation and maintenance tools implemented for NORD-DC01.

## 2. Automation Scripts
- Get-ADInventory.ps1: Collects Active Directory OUs, users, and groups.
- Get-FileServerInventory.ps1: Collects SMB shares, share permissions, NTFS permissions, and SMB configuration.
- Get-BackupInventory.ps1: Collects backup versions and backup status.
- Get-ServerHealth.ps1: Collects system, disk, service, and event log information.
- Invoke-NordlichtAudit.ps1: Executes all four inventory scripts and generates a consolidated audit report.

## 3. Centralized Audit
The audit script runs each inventory script sequentially in a separate PowerShell process. It records execution status, start and finish times, duration, and error details. ExecutionPolicy Bypass is limited to child processes and does not permanently change the server policy.

## 4. Execution
Run on NORD-DC01:
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "\\vmware-host\Shared Folders\NordlichtProject\scripts\Maintenance\Invoke-NordlichtAudit.ps1"

Default output directory: C:\NORDLICHT-Reports\Audit

## 5. Verified Results
The audit completed successfully on 22 December 2026.
- Active Directory Inventory: SUCCESS
- File Server Inventory: SUCCESS
- Backup Inventory: SUCCESS
- Server Health: SUCCESS
- Process exit code: 0
- Audit report: Nordlicht-Audit-20261222-142851.csv

The health report recorded 2 disks without disk warnings, 8 of 8 required services running, and 131 recent events: 1 critical, 41 errors, and 89 warnings. Successful script execution does not mean all event log findings have been resolved.

## 6. Evidence Integrity
A total of 31 CSV reports were copied to the project evidence directory and verified using SHA256:
- AD Inventory: 6 files
- File Server Inventory: 8 files
- Backup Inventory: 6 files
- Maintenance Health: 10 files
- Central Audit: 1 file
- Total: 31 verified, 0 mismatches.

## 7. Operational Considerations
Reports may contain sensitive infrastructure information. The scripts collect and report information; they do not automatically remediate detected issues. Critical events and errors require separate investigation.

## 8. Maintenance Recommendations
1. Run the audit periodically.
2. Investigate critical and error events.
3. Retain dated reports.
4. Verify report integrity after transfers.
5. Review scripts after infrastructure changes and Windows updates.
