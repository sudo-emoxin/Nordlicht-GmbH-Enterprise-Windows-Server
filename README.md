# Nordlicht GmbH – Enterprise Windows Server & Active Directory Infrastructure

## Project Overview

A practical Windows Server 2025 infrastructure lab for a fictional company with approximately 50 employees across IT, HR, Finance, and Management.

## Infrastructure

- Windows Server 2025 Standard Evaluation
- Hostname: NORD-DC01
- Active Directory Domain: nordlicht.test
- NetBIOS: NORDLICHT
- Server IP: 192.168.100.10
- Network: 192.168.100.0/24
- DNS and DHCP
- Dedicated 30 GB NTFS data disk
- VMware Workstation

## Implemented Services

- Active Directory Domain Services
- Organizational Units and User Accounts
- Security Groups and AGDLP
- DNS and Reverse Lookup Zone
- DHCP Scope and Options
- Group Policy Objects
- SMB File Server
- NTFS and Share Permissions
- Windows Server Backup
- File Recovery and SHA-256 Verification

## Security

- Domain password and account lockout policies
- Workstation and user security baselines
- Windows Firewall enabled
- SMB1 disabled
- SMB signing required
- Access-Based Enumeration enabled
- Department-level least-privilege permissions

## Backup and Recovery

A test file was successfully recovered using Windows Server Backup.

- File size: 157 bytes
- SHA-256 integrity: Verified
- NTFS owner: Matched
- NTFS permissions: Matched

The current backup is stored on the same host. An independent backup destination remains planned.

## Pending Validation

- DHCP client lease
- Domain join
- GPO application
- SMB access and department isolation
- End-to-end client testing

## Lab Limitations

This is an isolated Host-only lab. The Domain Controller and File Server share one Windows Server instance. This is a lab configuration, not a production recommendation.

## Project Objective

Demonstrate practical skills relevant to the German vocational training program:

**Fachinformatiker für Systemintegration (FISI).**

---

# Nordlicht GmbH – Enterprise Windows Server & Active Directory Infrastruktur

## Projektübersicht

Eine praktische Windows-Server-2025-Laborumgebung für ein fiktives Unternehmen mit ungefähr 50 Mitarbeitern in den Bereichen IT, Personalwesen, Finanzen und Geschäftsleitung.

## Infrastruktur

- Windows Server 2025 Standard Evaluation
- Servername: NORD-DC01
- Active-Directory-Domäne: nordlicht.test
- NetBIOS: NORDLICHT
- Server-IP: 192.168.100.10
- Netzwerk: 192.168.100.0/24
- DNS und DHCP
- Dedizierte 30-GB-NTFS-Datenfestplatte
- VMware Workstation

## Implementierte Dienste

- Active Directory Domain Services
- Organizational Units und Benutzerkonten
- Sicherheitsgruppen und AGDLP
- DNS und Reverse-Lookup-Zone
- DHCP-Bereich und Optionen
- Gruppenrichtlinien (GPO)
- SMB-Dateiserver
- NTFS- und Freigabeberechtigungen
- Windows Server Backup
- Dateiwiederherstellung und SHA-256-Prüfung

## Sicherheitsmaßnahmen

- Domänenkennwort- und Kontosperrungsrichtlinien
- Sicherheitsrichtlinien für Arbeitsstationen und Benutzer
- Aktivierte Windows-Firewall
- SMB1 deaktiviert
- SMB-Signierung verpflichtend
- Access-Based Enumeration aktiviert
- Abteilungsbezogene Berechtigungen nach dem Least-Privilege-Prinzip

## Backup und Recovery

Eine Testdatei wurde mit Windows Server Backup erfolgreich wiederhergestellt.

- Dateigröße: 157 Bytes
- SHA-256-Integrität: Überprüft
- NTFS-Besitzer: Identisch
- NTFS-Berechtigungen: Identisch

Das aktuelle Backup befindet sich auf demselben Host. Ein unabhängiges Backup-Ziel ist noch geplant.

## Ausstehende Tests

- DHCP-Client-Lease
- Domänenbeitritt
- Anwendung der Gruppenrichtlinien
- SMB-Zugriff und Abteilungsisolation
- End-to-End-Clienttests

## Einschränkungen der Laborumgebung

Es handelt sich um eine isolierte Host-only-Laborumgebung. Domain Controller und File Server laufen auf derselben Windows-Server-Instanz. Dies ist eine Laborentscheidung und keine Empfehlung für den Produktivbetrieb.

## Projektziel

Nachweis praktischer Kenntnisse für die deutsche Berufsausbildung zum:

**Fachinformatiker für Systemintegration (FISI).**
