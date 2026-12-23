# Infrastrukturdesign

## 1. Unternehmen
Die Nordlicht GmbH ist ein fiktives Unternehmen mit ungefähr 50 Mitarbeitern in den Bereichen IT, Personalwesen, Finanzen und Geschäftsleitung.

## 2. Serverarchitektur

| Komponente | Konfiguration |
|---|---|
| Server | NORD-DC01 |
| Betriebssystem | Windows Server 2025 Standard Evaluation |
| Domäne | nordlicht.test |
| NetBIOS | NORDLICHT |
| Server-IP | 192.168.100.10 |
| Subnetzmaske | 255.255.255.0 |
| DNS-Server | 192.168.100.10 |
| Netzwerk | VMware Host-only |
| Datenvolume | F: |
| Dateisystem | NTFS |

## 3. Netzwerkdesign

| Eigenschaft | Wert |
|---|---|
| Netzwerk | 192.168.100.0/24 |
| Server-IP | 192.168.100.10 |
| DHCP-Bereich | 192.168.100.100 - 192.168.100.200 |
| DNS-Server | 192.168.100.10 |
| DNS-Domäne | nordlicht.test |
| Standardgateway | Nicht konfiguriert |

Das isolierte Host-only-Netzwerk besitzt keinen Router und kein Standardgateway.

## 4. Active-Directory-Design

Der Active-Directory-Forest und die Domäne heißen nordlicht.test.

Organisationseinheiten trennen Administration, Benutzerkonten, Arbeitsstationsinfrastruktur, Gruppen und Dienstkonten.

Abteilungen:
- IT
- Personalwesen
- Finanzen
- Geschäftsleitung

## 5. Zentrale Dienste

- Active Directory Domain Services
- DNS und Reverse-Lookup
- DHCP
- Gruppenrichtlinien
- SMB-Dateiserver
- Windows Server Backup

## 6. File-Server-Struktur

Eine dedizierte 30-GB-NTFS-Festplatte ist dem Laufwerk F: zugewiesen.

    F:\NORDLICHT
    ├── Departments
    │   ├── IT
    │   ├── HR
    │   ├── Finance
    │   └── Management
    ├── Public
    └── Shared

Die Abteilungsordner verwenden eingeschränkte Berechtigungen. Public und Shared ermöglichen autorisierten Domänenbenutzern einen schreibgeschützten Zugriff.

## 7. Einschränkungen des Designs

Der Domain Controller und der File Server befinden sich aus Laborgründen auf derselben Serverinstanz.

Das Netzwerk ist isoliert und besitzt kein Standardgateway.

Die clientseitigen Tests für DHCP, Domänenbeitritt, Gruppenrichtlinien und SMB stehen noch aus.

Das aktuelle Backup befindet sich auf demselben Host und ist keine unabhängige Disaster-Recovery-Sicherung.
