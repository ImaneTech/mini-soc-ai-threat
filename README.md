# mini-soc-ai-threat

Projet académique — ENSAJ, cours SOC Analyst 2026/2027 (3e année Cybersécurité et Confiance Numérique).

> **Avertissement :** Lab pédagogique isolé, réseau host-only, aucune cible réelle. Scénario inspiré de menaces documentées fin 2026 (voir [Sources](#sources)).

## Architecture

L'environnement repose sur un réseau host-only VMware (`192.168.1.0/24`) hébergeant un serveur SIEM Wazuh, une machine cible Ubuntu (`ubuntu-target`) et une machine cible Windows 11 (`windows-target` équipée de Sysmon).

Pour plus de détails sur la topologie et les flux de collecte, voir [docs/architecture.md](docs/architecture.md).

## Scénario d'attaque simulé

Le scénario simule une attaque en plusieurs phases : un agent IA autonome génère un bruit de reconnaissance à vitesse anormale pour saturer et distraire le SOC, pendant qu'un accès réel exploite un LOLBin (`certutil`) puis efface le journal Security Windows (Event ID `1102`) pour masquer ses traces. Un faux positif (script d'administration légitime) est également intégré pour illustrer la mise en place d'une règle d'exclusion documentée.

Le déroulement détaillé en 4 actes est disponible dans [docs/scenario.md](docs/scenario.md).

## Détection

Les règles de détection personnalisées et génériques se trouvent dans le répertoire `detection/` :

- **[detection/local_rules.xml](detection/local_rules.xml)** :
  - `100xxx` (à définir) — Reconnaissance à fréquence anormale (`T1110.001` / bruit automatisé)
  - `100xxx` (à définir) — Corrélation exécution `certutil` (`T1105`) et effacement du journal Security Windows Event ID `1102` (`T1070.001`)
  - `100xxx` (à définir) — Règle d'exclusion (niveau `0`) pour faux positif d'administration légitime
- **[detection/sigma/office_spawn_shell.yml](detection/sigma/office_spawn_shell.yml)** :
  - Règle Sigma standard détectant le lancement d'un interpréteur de commandes par une application Microsoft Office.

## Investigation et réponse

- **Investigation** : chronologie des événements, analyse de l'incident, priorisation des alertes et évaluation de l'impact dans [docs/investigation.md](docs/investigation.md).
- **Réponse à incident** : confinement (Active Response), éradication, remédiation et leçons apprises dans [docs/response.md](docs/response.md).

## Sources

Ce scénario pédagogique s'inspire de menaces documentées fin 2026 :

- **CVE-2026-142748 ("NemesIIS")** — vulnérabilité et chaîne d'exploitation associée.
- **Rapport Google Threat Intelligence Q4 2026** — analyse des comportements autonomes de type `exploit_agent`.

## Auteurs

- [NOM BINÔME 1]
- [NOM BINÔME 2]
