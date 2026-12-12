# Scénario d'attaque simulé

> **Cadre :** Simulation pédagogique en réseau isolé (`192.168.1.0/24`). Aucun code d'exploitation réel n'est utilisé.

## Acte 1 — Bruit (reconnaissance à vitesse anormale)

- **Objectif :** Générer un volume élevé de requêtes de reconnaissance en un temps très court (comportement de type agent autonome) afin de saturer la file d'alertes et distraire l'analyste SOC.
- **Commandes utilisées :** `[À COMPLÉTER — ex. exécution de scripts/simulate_fast_scan.sh vers 192.168.1.x]`
- **IOC attendu :** Rafale de connexions/requêtes répétées depuis une même source IP dans un intervalle très court, déclenchant une alerte de fréquence anormale.

## Acte 2 — Accès et exécution (LOLBin)

- **Objectif :** Profiter du bruit généré à l'Acte 1 pour exécuter discrètement un binaire légitime détourné (LOLBin `certutil.exe`) sur `windows-target` afin de simuler un transfert ou une exécution secondaire (`T1105`).
- **Commandes utilisées :** `[À COMPLÉTER — ex. commande certutil simulée]`
- **IOC attendu :** Événement Sysmon ProcessCreate (Event ID `1`) montrant `certutil.exe` avec des arguments suspects, et/ou événement réseau associé.

## Acte 3 — Camouflage (effacement des traces)

- **Objectif :** Effacer le journal d'événements Windows Security afin de masquer les traces de l'activité précédente (`T1070.001`).
- **Commandes utilisées :** `[À COMPLÉTER — ex. exécution de scripts/simulate_cleanup.ps1]`
- **IOC attendu :** Événement Windows Security Event ID `1102` (*The audit log was cleared*), corrélé avec l'exécution récente de `certutil.exe`.

## Acte 4 — Faux positif documenté

- **Objectif :** Simuler l'exécution d'un script d'administration légitime déclenchant initialement une alerte, puis documenter sa mise en liste blanche via une règle d'exclusion de niveau `0`.
- **Commandes utilisées :** `[À COMPLÉTER — ex. script d'administration légitime]`
- **IOC attendu :** Alerte initiale identifiée comme bénigne après vérification, puis supprimée proprement dans `detection/local_rules.xml`.
