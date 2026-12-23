# Nordlicht GmbH – Enterprise Windows Server & Active Directory Infrastructure

## Project Overview

A practical Windows Server 2025 infrastructure lab for a fictional company with approximately 50 employees across IT, HR, Finance, and Management.

The project demonstrates the deployment, configuration, administration, security, backup, recovery, and maintenance of a small enterprise Windows Server environment.

## Documentation

The technical documentation is available in English and German:

- [Infrastructure Design](docs/EN/Infrastructure-Design.md) | [Infrastrukturdesign](docs/DE/Infrastrukturdesign.md)
- [Active Directory Design](docs/EN/Active-Directory-Design.md) | [Active-Directory-Design](docs/DE/Active-Directory-Design.md)
- [DNS and DHCP Configuration](docs/EN/DNS-DHCP-Configuration.md) | [DNS- und DHCP-Konfiguration](docs/DE/DNS-DHCP-Konfiguration.md)
- [Group Policy Security Baseline](docs/EN/Group-Policy-Security-Baseline.md) | [Gruppenrichtlinien-Sicherheitsbaseline](docs/DE/Gruppenrichtlinien-Sicherheitsbaseline.md)
- [File Server and Access Control](docs/EN/File-Server-and-Access-Control.md) | [Dateiserver und Zugriffskontrolle](docs/DE/Dateiserver-und-Zugriffskontrolle.md)
- [Backup and Recovery](docs/EN/Backup-and-Recovery.md) | [Sicherung und Wiederherstellung](docs/DE/Sicherung-und-Wiederherstellung.md)
- [PowerShell Automation and Maintenance](docs/EN/PowerShell-Automation-and-Maintenance.md) | [PowerShell-Automatisierung und Wartung](docs/DE/PowerShell-Automatisierung-und-Wartung.md)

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
- Access-Based Enumeration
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
- Separate administrative and departmental security groups

## PowerShell Automation and Maintenance

A collection of PowerShell scripts was developed to automate infrastructure inventory, health checks, and maintenance reporting.

Implemented scripts:

- `Get-ADInventory.ps1` – Active Directory inventory
- `Get-FileServerInventory.ps1` – File server and storage inventory
- `Get-BackupInventory.ps1` – Backup inventory
- `Get-ServerHealth.ps1` – Server health checks
- `Invoke-NordlichtAudit.ps1` – Centralized audit execution

The central audit script executes the individual inventory and health-check tasks and records their results.

**Validation results:**
- All four audit tasks completed successfully.
- Audit execution returned exit code 0.
- 31 CSV reports were generated, collected, and SHA-256 verified.
- Reports cover Active Directory, File Server, Backup, Maintenance, and Audit activities.

## Backup and Recovery

A test file was successfully recovered using Windows Server Backup.

- File size: 157 bytes
- SHA-256 integrity: Verified
- NTFS owner: Matched
- NTFS permissions: Matched

The backup set was copied to the project evidence directory and its files were SHA-256 verified.

The current backup is stored on the same physical host. An independent backup destination remains planned.

## Pending Client-Side Validation

The following tests were not performed because the lab currently has no separate domain-capable Windows client connected to the isolated network:

- DHCP client lease
- Domain join
- GPO application
- SMB access and department isolation
- End-to-end client testing

These are documented limitations and possible future extensions; they are not represented as completed tests.

## Lab Limitations

This is an isolated Host-only lab. The Domain Controller and File Server share one Windows Server instance. This is a lab configuration, not a production recommendation.

Windows Server Update validation is also limited by the isolated network configuration.

## Project Status

The defined server-side implementation, configuration, security baseline, backup and recovery demonstration, PowerShell automation, evidence collection, bilingual documentation, and GitHub publication are complete.

Client-side validation and an independent backup destination remain explicitly documented as limitations and optional future extensions.

## Project Objective

Demonstrate practical skills relevant to the German vocational training program:

**Fachinformatiker für Systemintegration (FISI).**

---

# Nordlicht GmbH – Enterprise Windows Server & Active Directory Infrastruktur

## Projektübersicht

Eine praktische Windows-Server-2025-Laborumgebung für ein fiktives Unternehmen mit ungefähr 50 Mitarbeitern in den Bereichen IT, Personalwesen, Finanzen und Geschäftsleitung.

Das Projekt demonstriert die Bereitstellung, Konfiguration, Administration, Absicherung, Datensicherung, Wiederherstellung und Wartung einer kleinen Unternehmensinfrastruktur auf Basis von Windows Server.

## Dokumentation

Die technische Dokumentation ist auf Englisch und Deutsch verfügbar:

- [Infrastrukturdesign](docs/DE/Infrastrukturdesign.md) | [Infrastructure Design](docs/EN/Infrastructure-Design.md)
- [Active-Directory-Design](docs/DE/Active-Directory-Design.md) | [Active Directory Design](docs/EN/Active-Directory-Design.md)
- [DNS- und DHCP-Konfiguration](docs/DE/DNS-DHCP-Konfiguration.md) | [DNS and DHCP Configuration](docs/EN/DNS-DHCP-Configuration.md)
- [Gruppenrichtlinien-Sicherheitsbaseline](docs/DE/Gruppenrichtlinien-Sicherheitsbaseline.md) | [Group Policy Security Baseline](docs/EN/Group-Policy-Security-Baseline.md)
- [Dateiserver und Zugriffskontrolle](docs/DE/Dateiserver-und-Zugriffskontrolle.md) | [File Server and Access Control](docs/EN/File-Server-and-Access-Control.md)
- [Sicherung und Wiederherstellung](docs/DE/Sicherung-und-Wiederherstellung.md) | [Backup and Recovery](docs/EN/Backup-and-Recovery.md)
- [PowerShell-Automatisierung und Wartung](docs/DE/PowerShell-Automatisierung-und-Wartung.md) | [PowerShell Automation and Maintenance](docs/EN/PowerShell-Automation-and-Maintenance.md)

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
- Organisationseinheiten und Benutzerkonten
- Sicherheitsgruppen und AGDLP
- DNS und Reverse-Lookup-Zone
- DHCP-Bereich und Optionen
- Gruppenrichtlinien (GPO)
- SMB-Dateiserver
- NTFS- und Freigabeberechtigungen
- Access-Based Enumeration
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
- Getrennte administrative und abteilungsbezogene Sicherheitsgruppen

## PowerShell-Automatisierung und Wartung

Zur Automatisierung der Infrastrukturinventarisierung, Zustandsprüfung und Wartungsberichterstattung wurde eine Sammlung von PowerShell-Skripten entwickelt.

Implementierte Skripte:

- `Get-ADInventory.ps1` – Active-Directory-Inventarisierung
- `Get-FileServerInventory.ps1` – Datei- und Speicherinventarisierung
- `Get-BackupInventory.ps1` – Backup-Inventarisierung
- `Get-ServerHealth.ps1` – Serverzustandsprüfungen
- `Invoke-NordlichtAudit.ps1` – Zentrale Audit-Ausführung

Das zentrale Audit-Skript führt die einzelnen Inventarisierungs- und Zustandsprüfungen aus und dokumentiert deren Ergebnisse.

**Validierungsergebnisse:**
- Alle vier Audit-Aufgaben wurden erfolgreich abgeschlossen.
- Die Audit-Ausführung lieferte den Exit-Code 0.
- 31 CSV-Berichte wurden erstellt, gesammelt und mittels SHA-256 überprüft.
- Die Berichte umfassen Active Directory, Dateiserver, Backup, Wartung und Audit.

## Backup und Wiederherstellung

Eine Testdatei wurde mit Windows Server Backup erfolgreich wiederhergestellt.

- Dateigröße: 157 Bytes
- SHA-256-Integrität: Überprüft
- NTFS-Besitzer: Identisch
- NTFS-Berechtigungen: Identisch

Der Backup-Satz wurde in das Projektverzeichnis für Nachweise kopiert und seine Dateien wurden mittels SHA-256 überprüft.

Das aktuelle Backup befindet sich auf demselben physischen Host. Ein unabhängiges Backup-Ziel ist noch geplant.

## Ausstehende clientseitige Validierung

Die folgenden Tests wurden nicht durchgeführt, da die Laborumgebung derzeit keinen separaten, domänenfähigen Windows-Client im isolierten Netzwerk enthält:

- DHCP-Client-Lease
- Domänenbeitritt
- Anwendung der Gruppenrichtlinien
- SMB-Zugriff und Abteilungsisolation
- End-to-End-Clienttests

Diese Punkte sind als Einschränkungen und mögliche zukünftige Erweiterungen dokumentiert und werden nicht als abgeschlossene Tests dargestellt.

## Einschränkungen der Laborumgebung

Es handelt sich um eine isolierte Host-only-Laborumgebung. Domain Controller und File Server laufen auf derselben Windows-Server-Instanz. Dies ist eine Laborentscheidung und keine Empfehlung für den Produktivbetrieb.

Auch die Überprüfung von Windows-Server-Updates ist aufgrund der isolierten Netzwerkkonfiguration eingeschränkt.

## Projektstatus

Die definierte serverseitige Implementierung, Konfiguration, Sicherheitsbaseline, Backup- und Wiederherstellungsdemonstration, PowerShell-Automatisierung, Evidence-Sammlung, zweisprachige Dokumentation und Veröffentlichung auf GitHub sind abgeschlossen.

Clientseitige Validierung und ein unabhängiges Backup-Ziel bleiben ausdrücklich dokumentierte Einschränkungen und optionale zukünftige Erweiterungen.

## Projektziel

Nachweis praktischer Kenntnisse für die deutsche Berufsausbildung zum:

**Fachinformatiker für Systemintegration (FISI).**
