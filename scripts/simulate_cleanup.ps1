<#
.SYNOPSIS
    Simulation pédagogique d'effacement du journal Security Windows (Event ID 1102).

.DESCRIPTION
    AVERTISSEMENT : LAB UNIQUEMENT — RÉSEAU ISOLÉ (192.168.1.0/24).
    Ce script SIMULE la phase de camouflage (effacement des traces) afin de tester
    la détection Wazuh / Sysmon sur Event ID 1102.
    À exécuter uniquement sur la VM windows-target du lab pédagogique.
#>

Write-Warning "LAB UNIQUEMENT : cette action va effacer le journal Windows Security et générer un Event ID 1102."
$confirmation = Read-Host "Taper 'OUI' pour confirmer l'exécution dans le lab"

if ($confirmation -ne "OUI") {
    Write-Host "Exécution annulée."
    exit 0
}

wevtutil cl Security
Write-Host "[LAB] Journal Security effacé (Event ID 1102 généré)."
