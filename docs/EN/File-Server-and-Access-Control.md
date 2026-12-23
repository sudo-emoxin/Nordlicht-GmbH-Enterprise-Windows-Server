# File Server and Access Control

## 1. File Server Overview

The Windows Server File Server role provides centralized departmental and shared storage.

| Property | Value |
|---|---|
| Server | NORD-DC01 |
| Domain | nordlicht.test |
| Data Volume | F: |
| File Server Root | F:\NORDLICHT |
| File System | NTFS |

## 2. Directory Structure

The following directory structure was created:

- F:\NORDLICHT\Departments\IT
- F:\NORDLICHT\Departments\HR
- F:\NORDLICHT\Departments\Finance
- F:\NORDLICHT\Departments\Management
- F:\NORDLICHT\Public
- F:\NORDLICHT\Shared

## 3. SMB Shares

The following SMB shares were configured:

| Share | Path | Access Group |
|---|---|---|
| IT$ | Departments\IT | DL_FS_IT_Modify |
| HR$ | Departments\HR | DL_FS_HR_Modify |
| Finance$ | Departments\Finance | DL_FS_Finance_Modify |
| Management$ | Departments\Management | DL_FS_Management_Modify |
| Public | Public | DL_FS_All_Read |
| Shared | Shared | DL_FS_All_Read |

Department shares use hidden administrative share names ending in `$`.

Access-Based Enumeration is enabled on all shares.
SMB caching mode is set to None.

## 4. NTFS Permissions

The root directory grants:

- SYSTEM: Full Control
- BUILTIN\Administrators: Full Control
- NORDLICHT\Domain Admins: Full Control
- NORDLICHT\DL_FS_All_Read: Read and Execute

Department directories use protected ACLs and separate departmental access groups.

Each department directory grants:

- SYSTEM: Full Control
- BUILTIN\Administrators: Full Control
- NORDLICHT\Domain Admins: Full Control
- Its respective departmental Modify group: Modify

Departmental permissions are isolated from other departments.

Public and Shared inherit the root permissions and provide read access through DL_FS_All_Read.

## 5. SMB Share Permissions

Department shares grant:

- NORDLICHT\Domain Admins: Full
- Respective departmental Modify group: Change

Public and Shared grant:

- NORDLICHT\Domain Admins: Full
- NORDLICHT\DL_FS_All_Read: Read

Effective access is determined by the combination of share permissions and NTFS permissions.

## 6. SMB Security

The following SMB security settings were configured:

- SMB1: Disabled
- SMB2: Enabled
- SMB signing: Required
- SMB encryption: Not enabled

## 7. Permission Model

The project uses the AGDLP model:

Accounts are members of Global Groups.
Global Groups are members of Domain Local Groups.
Domain Local Groups receive resource permissions.

This separates user identity management from resource access management.

## 8. Validation and Backup

The following activities were completed:

- Department directory creation
- NTFS ACL configuration
- SMB share creation
- Share permission configuration
- Access-Based Enumeration configuration
- NTFS ACL backup before permission changes
- File Server backup and recovery test

A test file was restored successfully.
The original and recovered files had matching SHA-256 hashes.

Client-side access and cross-department isolation tests remain pending.

## 9. Lab Limitations

The File Server currently runs on the Domain Controller for this lab environment.

This is a simplified portfolio lab design and not a recommended production architecture.
