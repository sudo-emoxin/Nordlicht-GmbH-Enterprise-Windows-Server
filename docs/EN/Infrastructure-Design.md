# Infrastructure Design

## 1. Organization
Nordlicht GmbH is a fictional company with approximately 50 employees across IT, HR, Finance, and Management.

## 2. Server Architecture

| Component | Configuration |
|---|---|
| Server | NORD-DC01 |
| Operating System | Windows Server 2025 Standard Evaluation |
| Domain | nordlicht.test |
| NetBIOS | NORDLICHT |
| Server IP | 192.168.100.10 |
| Subnet Mask | 255.255.255.0 |
| DNS Server | 192.168.100.10 |
| Network | VMware Host-only |
| Data Volume | F: |
| File System | NTFS |

## 3. Network Design

| Property | Value |
|---|---|
| Network | 192.168.100.0/24 |
| Server IP | 192.168.100.10 |
| DHCP Range | 192.168.100.100 - 192.168.100.200 |
| DNS Server | 192.168.100.10 |
| DNS Domain | nordlicht.test |
| Default Gateway | Not configured |

The isolated Host-only network has no router or default gateway.

## 4. Active Directory Design

The Active Directory forest and domain are named nordlicht.test.

Organizational Units separate administration, user accounts, workstation infrastructure, groups, and service accounts.

Departments:
- IT
- HR
- Finance
- Management

## 5. Core Services

- Active Directory Domain Services
- DNS and Reverse Lookup
- DHCP
- Group Policy
- SMB File Server
- Windows Server Backup

## 6. File Server Structure

A dedicated 30 GB NTFS disk is assigned to drive F:.

    F:\NORDLICHT
    ├── Departments
    │   ├── IT
    │   ├── HR
    │   ├── Finance
    │   └── Management
    ├── Public
    └── Shared

Department folders use restricted permissions. Public and Shared provide read-only access to authorized domain users.

## 7. Design Limitations

The Domain Controller and File Server share one server instance for laboratory purposes.

The network is isolated and has no default gateway.

Client-side DHCP, domain join, GPO, and SMB validation remain pending.

The current backup is stored on the same host and is not independent disaster recovery storage.
