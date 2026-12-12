#!/usr/bin/env bash
# ==============================================================================
# AVERTISSEMENT : LAB UNIQUEMENT — RÉSEAU ISOLÉ (192.168.1.0/24)
# Ce script SIMULE un comportement de reconnaissance à haute fréquence pour tester
# les règles de détection SOC (bruit réseau inoffensif).
# Il ne contient aucun code d'exploitation réel et ne doit jamais être exécuté
# sur un réseau de production ou vers une cible externe.
# ==============================================================================

set -euo pipefail

TARGET="${1:-192.168.1.10}"
COUNT="${2:-30}"
DELAY="${3:-0.1}"

echo "[LAB] Simulation de reconnaissance rapide vers ${TARGET} (${COUNT} requêtes, délai ${DELAY}s)..."

for i in $(seq 1 "${COUNT}"); do
  ping -c 1 -W 1 "${TARGET}" >/dev/null 2>&1 || true
  curl -s --max-time 1 "http://${TARGET}/" >/dev/null 2>&1 || true
  sleep "${DELAY}"
done

echo "[LAB] Simulation terminée."
