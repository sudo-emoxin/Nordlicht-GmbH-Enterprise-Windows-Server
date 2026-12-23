# DNS- und DHCP-Konfiguration

## 1. DNS-Server

Die Windows-Server-DNS-Rolle stellt die Namensauflösung für die Active-Directory-Domäne bereit.

| Eigenschaft | Wert |
|---|---|
| DNS-Server | NORD-DC01 |
| DNS-IP | 192.168.100.10 |
| Forward-Lookup-Zone | nordlicht.test |
| Reverse-Lookup-Zone | 100.168.192.in-addr.arpa |
| Zonentyps | Primärzone, Active Directory-integriert |

## 2. DNS-Zonen

Folgende DNS-Zonen wurden überprüft:

- nordlicht.test
- _msdcs.nordlicht.test
- 100.168.192.in-addr.arpa

Die Zonen nordlicht.test und _msdcs.nordlicht.test sind in Active Directory integriert.

## 3. DNS-Validierung

Folgende DNS-Einträge konnten erfolgreich aufgelöst werden:

- NORD-DC01.nordlicht.test
- _ldap._tcp.dc._msdcs.nordlicht.test
- _kerberos._tcp.nordlicht.test

Der Servername wird zur IP-Adresse 192.168.100.10 aufgelöst.

## 4. DHCP-Server

Die DHCP-Rolle wurde installiert und in Active Directory autorisiert.

| Eigenschaft | Wert |
|---|---|
| DHCP-Server | NORD-DC01 |
| Server-IP | 192.168.100.10 |
| Bereichsname | NORDLICHT-LAN |
| Netzwerk | 192.168.100.0/24 |
| Startadresse | 192.168.100.100 |
| Endadresse | 192.168.100.200 |
| Bereichsstatus | Aktiv |
| Lease-Dauer | 8 Tage |

## 5. DHCP-Bereichsoptionen

| Option | Wert |
|---|---|
| 006 DNS-Server | 192.168.100.10 |
| 015 DNS-Domänenname | nordlicht.test |
| 051 Lease-Dauer | 691200 Sekunden |
| 003 Router | Nicht konfiguriert |

Die Standardgateway-Option wird bewusst nicht konfiguriert, da das Host-only-Netzwerk keinen Router besitzt.

## 6. DHCP-Sicherheit und Bindung

Der DHCP-Server ist in Active Directory autorisiert.

Die DHCP-Bindung ist auf der Serverschnittstelle mit der Adresse 192.168.100.10 aktiviert.

## 7. Validierungsstatus

DNS-Zonen, wichtige AD-Einträge, DHCP-Autorisierung, Bereichskonfiguration und DHCP-Optionen wurden serverseitig überprüft.

Die tatsächliche Vergabe einer Client-Lease und die DNS-Registrierung eines Clients stehen noch aus, bis ein Windows-Client verbunden wird.
