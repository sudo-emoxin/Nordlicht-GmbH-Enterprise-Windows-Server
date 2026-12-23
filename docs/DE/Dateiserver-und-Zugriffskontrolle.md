# Dateiserver und Zugriffskontrolle

## 1. Dateiserverübersicht

Die Windows-Server-Dateiserverrolle stellt zentralen Speicherplatz für Abteilungen und gemeinsame Daten bereit.

| Eigenschaft | Wert |
|---|---|
| Server | NORD-DC01 |
| Domäne | nordlicht.test |
| Datenvolume | F: |
| Dateiserver-Stammverzeichnis | F:\NORDLICHT |
| Dateisystem | NTFS |

## 2. Verzeichnisstruktur

Folgende Verzeichnisstruktur wurde erstellt:

- F:\NORDLICHT\Departments\IT
- F:\NORDLICHT\Departments\HR
- F:\NORDLICHT\Departments\Finance
- F:\NORDLICHT\Departments\Management
- F:\NORDLICHT\Public
- F:\NORDLICHT\Shared

## 3. SMB-Freigaben

Folgende SMB-Freigaben wurden konfiguriert:

| Freigabe | Pfad | Zugriffsgruppe |
|---|---|---|
| IT$ | Departments\IT | DL_FS_IT_Modify |
| HR$ | Departments\HR | DL_FS_HR_Modify |
| Finance$ | Departments\Finance | DL_FS_Finance_Modify |
| Management$ | Departments\Management | DL_FS_Management_Modify |
| Public | Public | DL_FS_All_Read |
| Shared | Shared | DL_FS_All_Read |

Die Abteilungsfreigaben verwenden ausgeblendete administrative Freigabenamen mit `$` am Ende.

Access-Based Enumeration ist für alle Freigaben aktiviert.
Der SMB-Cachingmodus ist auf None gesetzt.

## 4. NTFS-Berechtigungen

Das Stammverzeichnis gewährt folgende Berechtigungen:

- SYSTEM: Vollzugriff
- BUILTIN\Administrators: Vollzugriff
- NORDLICHT\Domain Admins: Vollzugriff
- NORDLICHT\DL_FS_All_Read: Lesen und Ausführen

Die Abteilungsverzeichnisse verwenden geschützte ACLs und getrennte Zugriffsgruppen.

Jedes Abteilungsverzeichnis gewährt:

- SYSTEM: Vollzugriff
- BUILTIN\Administrators: Vollzugriff
- NORDLICHT\Domain Admins: Vollzugriff
- Der jeweiligen Modify-Gruppe der Abteilung: Ändern

Die Berechtigungen der Abteilungen sind voneinander isoliert.

Public und Shared erben die Berechtigungen des Stammverzeichnisses und stellen Lesezugriff über DL_FS_All_Read bereit.

## 5. SMB-Freigabeberechtigungen

Abteilungsfreigaben gewähren:

- NORDLICHT\Domain Admins: Vollzugriff
- Der jeweiligen Modify-Gruppe: Ändern

Public und Shared gewähren:

- NORDLICHT\Domain Admins: Vollzugriff
- NORDLICHT\DL_FS_All_Read: Lesen

Der effektive Zugriff ergibt sich aus der Kombination von Freigabe- und NTFS-Berechtigungen.

## 6. SMB-Sicherheit

Folgende SMB-Sicherheitseinstellungen wurden konfiguriert:

- SMB1: Deaktiviert
- SMB2: Aktiviert
- SMB-Signierung: Erforderlich
- SMB-Verschlüsselung: Nicht aktiviert

## 7. Berechtigungsmodell

Das Projekt verwendet das AGDLP-Modell:

Benutzerkonten sind Mitglied von Global Groups.
Global Groups sind Mitglied von Domain Local Groups.
Domain Local Groups erhalten die Berechtigungen für Ressourcen.

Dadurch werden die Verwaltung von Benutzeridentitäten und Ressourcenzugriffen voneinander getrennt.

## 8. Validierung und Sicherung

Folgende Arbeiten wurden abgeschlossen:

- Erstellung der Abteilungsverzeichnisse
- Konfiguration der NTFS-ACLs
- Erstellung der SMB-Freigaben
- Konfiguration der Freigabeberechtigungen
- Konfiguration von Access-Based Enumeration
- Sicherung der NTFS-ACLs vor Berechtigungsänderungen
- Dateiserver-Backup und Wiederherstellungstest

Eine Testdatei wurde erfolgreich wiederhergestellt.
Die ursprüngliche und die wiederhergestellte Datei hatten identische SHA-256-Hashes.

Clientseitige Zugriffstests und Tests zur Abteilungsisolation stehen noch aus.

## 9. Einschränkungen der Laborumgebung

Der Dateiserver wird in dieser Laborumgebung auf demselben System wie der Domänencontroller betrieben.

Dies ist eine vereinfachte Laborarchitektur für das Portfolio und keine empfohlene Produktionsarchitektur.
