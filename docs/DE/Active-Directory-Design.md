# Active-Directory-Design und Konfiguration

## 1. Domäneninformationen

| Eigenschaft | Wert |
|---|---|
| Forest-Name | nordlicht.test |
| Domänenname | nordlicht.test |
| NetBIOS-Name | NORDLICHT |
| Domain Controller | NORD-DC01 |
| IP-Adresse des Domain Controllers | 192.168.100.10 |
| Forest-Funktionsebene | Windows Server 2025 |
| Domänen-Funktionsebene | Windows Server 2025 |

## 2. Struktur der Organisationseinheiten

Die Verzeichnisstruktur trennt Administrationskonten, Benutzerkonten, Arbeitsstationsinfrastruktur, Gruppen und Dienstkonten.

Hauptorganisationseinheiten:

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

Die standardmäßigen Container Users und Computers werden nicht ersetzt. Für verwaltete Objekte werden eigene Organisationseinheiten verwendet.

## 3. Benutzerkonten

Neun Benutzerkonten für die Abteilungen wurden erstellt.

| Abteilung | Benutzerkonten |
|---|---|
| IT | it.admin, it.support, it.tech01 |
| HR | hr.manager, hr.employee01, hr.employee02 |
| Finance | finance.manager, finance.employee01 |
| Management | management.director |

Das Konto it.admin ist Mitglied von GG_IT_Admins. Es besitzt keine Domain-Admin-Mitgliedschaft.

## 4. Globale Sicherheitsgruppen

| Gruppe | Zweck |
|---|---|
| GG_IT_Users | Reguläre IT-Benutzer |
| GG_IT_Admins | Administrative IT-Benutzer |
| GG_HR_Users | Mitarbeiter der Personalabteilung |
| GG_HR_Managers | Führungskräfte der Personalabteilung |
| GG_Finance_Users | Mitarbeiter der Finanzabteilung |
| GG_Finance_Managers | Führungskräfte der Finanzabteilung |
| GG_Management_Users | Mitarbeiter der Geschäftsleitung |

## 5. Domänenlokale Gruppen

| Gruppe | Zweck |
|---|---|
| DL_FS_IT_Modify | Änderungszugriff auf IT-Dateien |
| DL_FS_HR_Modify | Änderungszugriff auf HR-Dateien |
| DL_FS_Finance_Modify | Änderungszugriff auf Finanzdateien |
| DL_FS_Management_Modify | Änderungszugriff auf Management-Dateien |
| DL_FS_All_Read | Lesezugriff auf gemeinsame Dateien |

## 6. AGDLP-Berechtigungsmodell

Das AGDLP-Modell wird verwendet:

Accounts → Global Groups → Domain Local Groups → Permissions.

Die globalen Abteilungsgruppen sind Mitglieder der jeweils zugehörigen domänenlokalen Gruppen.

Alle sieben globalen Abteilungsgruppen sind Mitglieder von DL_FS_All_Read.

Dadurch wird eine zentrale und skalierbare Berechtigungsverwaltung ermöglicht.

## 7. Administrative Sicherheit

Die administrative Mitgliedschaft der IT wird von den Domain-Admin-Rechten getrennt.

Das Konto it.admin ist Mitglied von GG_IT_Admins und erhält keine uneingeschränkten administrativen Rechte für die gesamte Domäne.

## 8. Validierung

Folgende Punkte wurden mit Active-Directory-PowerShell überprüft:

- Domänen- und Forest-Informationen
- Erstellung der Organisationseinheiten
- Erstellung und Aktivierungsstatus der Benutzerkonten
- Erstellung globaler Sicherheitsgruppen
- Erstellung domänenlokaler Gruppen
- AGDLP-Gruppenverschachtelung

Clientseitige Authentifizierungs- und Zugriffstests stehen noch aus.
