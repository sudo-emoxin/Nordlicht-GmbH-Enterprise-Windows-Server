# PowerShell-Automatisierung und Wartung

## 1. Überblick
Dieses Dokument beschreibt die für NORD-DC01 implementierten PowerShell-Automatisierungs- und Wartungswerkzeuge.

## 2. Automatisierungsskripte
- Get-ADInventory.ps1: Erfasst Active-Directory-OUs, Benutzer und Gruppen.
- Get-FileServerInventory.ps1: Erfasst SMB-Freigaben, Freigabeberechtigungen, NTFS-Berechtigungen und SMB-Konfiguration.
- Get-BackupInventory.ps1: Erfasst Sicherungsversionen und Sicherungsstatus.
- Get-ServerHealth.ps1: Erfasst System-, Datenträger-, Dienst- und Ereignisprotokollinformationen.
- Invoke-NordlichtAudit.ps1: Führt alle vier Inventarisierungsskripte aus und erstellt einen zentralen Auditbericht.

## 3. Zentrales Audit
Das Audit-Skript führt jedes Inventarisierungsskript nacheinander in einem separaten PowerShell-Prozess aus. Es protokolliert Ausführungsstatus, Start- und Endzeit, Dauer sowie Fehlerdetails. ExecutionPolicy Bypass gilt nur für untergeordnete Prozesse und ändert die dauerhafte Richtlinie des Servers nicht.

## 4. Ausführung
Ausführung auf NORD-DC01:
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "\\vmware-host\Shared Folders\NordlichtProject\scripts\Maintenance\Invoke-NordlichtAudit.ps1"

Standard-Ausgabeverzeichnis: C:\NORDLICHT-Reports\Audit

## 5. Verifizierte Ergebnisse
Das Audit wurde am 22. Dezember 2026 erfolgreich abgeschlossen.
- Active Directory Inventory: SUCCESS
- File Server Inventory: SUCCESS
- Backup Inventory: SUCCESS
- Server Health: SUCCESS
- Prozess-Exitcode: 0
- Auditbericht: Nordlicht-Audit-20261222-142851.csv

Der Zustandsbericht erfasste 2 Datenträger ohne Datenträgerwarnungen, 8 von 8 erforderliche laufende Dienste und 131 aktuelle Ereignisse: 1 kritisches Ereignis, 41 Fehler und 89 Warnungen. Eine erfolgreiche Skriptausführung bedeutet nicht, dass alle Ereignisprotokollbefunde behoben wurden.

## 6. Integrität der Evidence-Dateien
Insgesamt wurden 31 CSV-Berichte in das Evidence-Verzeichnis des Projekts kopiert und mit SHA256 überprüft:
- AD Inventory: 6 Dateien
- File Server Inventory: 8 Dateien
- Backup Inventory: 6 Dateien
- Maintenance Health: 10 Dateien
- Central Audit: 1 Datei
- Gesamt: 31 überprüft, 0 Abweichungen.

## 7. Betriebshinweise
Berichte können sensible Infrastrukturinformationen enthalten. Die Skripte erfassen und dokumentieren Informationen, beheben jedoch keine erkannten Probleme automatisch. Kritische Ereignisse und Fehler müssen gesondert untersucht werden.

## 8. Wartungsempfehlungen
1. Das Audit regelmäßig ausführen.
2. Kritische Ereignisse und Fehler untersuchen.
3. Datierte Berichte aufbewahren.
4. Die Integrität der Berichte nach Übertragungen überprüfen.
5. Skripte nach Infrastrukturänderungen und Windows-Updates überprüfen.
