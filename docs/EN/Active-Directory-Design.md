# Active Directory Design and Configuration

## 1. Domain Information

| Property | Value |
|---|---|
| Forest Name | nordlicht.test |
| Domain Name | nordlicht.test |
| NetBIOS Name | NORDLICHT |
| Domain Controller | NORD-DC01 |
| Domain Controller IP | 192.168.100.10 |
| Forest Functional Level | Windows Server 2025 |
| Domain Functional Level | Windows Server 2025 |

## 2. Organizational Unit Structure

The directory structure separates administrative accounts, user accounts, workstation infrastructure, groups, and service accounts.

Main organizational units:

- Administration
  - IT
  - HR
  - Finance
  - Management
- User Accounts
  - IT
  - HR
  - Finance
  - Management
- Workstation Infrastructure
  - Workstations
  - Servers
- Groups
- Service Accounts
- Domain Controllers

The default Users and Computers containers are not replaced. Dedicated OUs are used for managed objects.

## 3. User Accounts

Nine departmental user accounts were created.

| Department | User Accounts |
|---|---|
| IT | it.admin, it.support, it.tech01 |
| HR | hr.manager, hr.employee01, hr.employee02 |
| Finance | finance.manager, finance.employee01 |
| Management | management.director |

The it.admin account belongs to GG_IT_Admins. It is not a Domain Admin account.

## 4. Global Security Groups

| Group | Purpose |
|---|---|
| GG_IT_Users | Standard IT users |
| GG_IT_Admins | IT administrative users |
| GG_HR_Users | HR employees |
| GG_HR_Managers | HR management |
| GG_Finance_Users | Finance employees |
| GG_Finance_Managers | Finance management |
| GG_Management_Users | Management employees |

## 5. Domain Local Groups

| Group | Purpose |
|---|---|
| DL_FS_IT_Modify | Modify access to IT files |
| DL_FS_HR_Modify | Modify access to HR files |
| DL_FS_Finance_Modify | Modify access to Finance files |
| DL_FS_Management_Modify | Modify access to Management files |
| DL_FS_All_Read | Read access to common files |

## 6. AGDLP Permission Model

The AGDLP model is used:

Accounts → Global Groups → Domain Local Groups → Permissions.

Departmental global groups are nested inside their corresponding Domain Local groups.

All seven departmental global groups are members of DL_FS_All_Read.

This provides centralized and scalable permission management.

## 7. Administrative Security

IT administrative membership is separated from Domain Admin privileges.

The it.admin account is a member of GG_IT_Admins and does not receive unrestricted domain-wide administrative rights.

## 8. Validation

The following were verified using Active Directory PowerShell:

- Domain and forest information
- Organizational Unit creation
- User account creation and enabled status
- Global security group creation
- Domain Local group creation
- AGDLP group nesting

Client-side authentication and access validation remain pending.
