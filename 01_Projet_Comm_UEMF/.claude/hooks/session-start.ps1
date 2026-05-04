# Hook SessionStart — projet Comm UEMF
# Affiche un rappel de contexte au démarrage de la session.

$ErrorActionPreference = "SilentlyContinue"

$today = Get-Date -Format "yyyy-MM-dd"
$cal_path = Join-Path $PSScriptRoot "..\..\..\00_Socle_Commun\calendrier_academique_2025_2026.md"

$ctx = "[Projet Comm UEMF] $today — assistance opérationnelle (charte, presse, conférences). Étanchéité avec projet Mémoire active."

if (Test-Path $cal_path) {
    $ctx += " Calendrier académique : 00_Socle_Commun/calendrier_academique_2025_2026.md."
}

# JSON output : additionalContext injecté dans le contexte modèle
$out = @{ hookSpecificOutput = @{ hookEventName = "SessionStart"; additionalContext = $ctx } } | ConvertTo-Json -Compress
[Console]::Out.WriteLine($out)
exit 0
