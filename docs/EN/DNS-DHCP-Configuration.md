# DNS and DHCP Configuration

## 1. DNS Server

The Windows Server DNS role provides name resolution for the Active Directory domain.

| Property | Value |
|---|---|
| DNS Server | NORD-DC01 |
| DNS IP | 192.168.100.10 |
| Forward Zone | nordlicht.test |
| Reverse Zone | 100.168.192.in-addr.arpa |
| Zone Type | Primary, Active Directory Integrated |

## 2. DNS Zones

The following DNS zones were verified:

- nordlicht.test
- _msdcs.nordlicht.test
- 100.168.192.in-addr.arpa

The domain and _msdcs zones are Active Directory-integrated.

## 3. DNS Validation

The following records were successfully resolved:

- NORD-DC01.nordlicht.test
- _ldap._tcp.dc._msdcs.nordlicht.test
- _kerberos._tcp.nordlicht.test

The server hostname resolves to 192.168.100.10.

## 4. DHCP Server

The DHCP role was installed and authorized in Active Directory.

| Property | Value |
|---|---|
| DHCP Server | NORD-DC01 |
| Server IP | 192.168.100.10 |
| Scope Name | NORDLICHT-LAN |
| Network | 192.168.100.0/24 |
| Start Address | 192.168.100.100 |
| End Address | 192.168.100.200 |
| Scope State | Active |
| Lease Duration | 8 days |

## 5. DHCP Scope Options

| Option | Value |
|---|---|
| 006 DNS Servers | 192.168.100.10 |
| 015 DNS Domain Name | nordlicht.test |
| 051 Lease Duration | 691200 seconds |
| 003 Router | Not configured |

The default gateway option is intentionally omitted because the Host-only network has no router.

## 6. DHCP Security and Binding

The DHCP server is authorized in Active Directory.

The DHCP binding is enabled on the server interface with address 192.168.100.10.

## 7. Validation Status

Server-side DNS zones, important AD records, DHCP authorization, scope configuration, and DHCP options were verified.

Actual client lease assignment and client DNS registration remain pending until a Windows client is connected.
