# Architecture du lab

## Topologie réseau

Le lab est déployé sur un réseau host-only VMware isolé (`192.168.1.0/24`), sans accès direct vers Internet pour les machines cibles.

- **Sous-réseau :** `192.168.1.0/24`
- **Passerelle / DHCP VMware :** `[À COMPLÉTER]`
- **Segmentation / Pare-feu :** `[À COMPLÉTER]`

## Machines du lab

| VM | Rôle | OS | Adresse IP |
| --- | --- | --- | --- |
| `wazuh-server` | SIEM / Manager Wazuh | `[À COMPLÉTER]` | `192.168.1.x` `[À COMPLÉTER]` |
| `ubuntu-target` | Cible Linux / Source de logs | Ubuntu `[À COMPLÉTER]` | `192.168.1.x` `[À COMPLÉTER]` |
| `windows-target` | Cible Windows + Sysmon | Windows 11 | `192.168.1.x` `[À COMPLÉTER]` |
| `[À COMPLÉTER]` | `[À COMPLÉTER]` | `[À COMPLÉTER]` | `192.168.1.x` |

## Flux de collecte Wazuh (ports 1514/1515)

- **Port `1515/TCP` (Enrôlement) :** enregistrement initial des agents (`ubuntu-target`, `windows-target`) auprès du manager Wazuh.
- **Port `1514/TCP` (Télémétrie / Événements) :** remontée chiffrée des journaux système, alertes Sysmon (`Microsoft-Windows-Sysmon/Operational`) et journaux Windows Security vers le manager Wazuh.
- **Configuration spécifique des agents :** `[À COMPLÉTER]`
