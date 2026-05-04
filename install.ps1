# Installation des skills COM-UEMF — version project-scoped
# Synchronise les skills source de chaque projet dans son propre .claude/skills/.
# Plus d'écrasement du global ~/.claude/skills/ (destructif).
#
# Usage : clic droit -> "Exécuter avec PowerShell"
#        ou : powershell -ExecutionPolicy Bypass -File install.ps1
#
# Options :
#   -Global  : copie aussi vers ~/.claude/skills/ (avec backup automatique). Off par défaut.

[CmdletBinding()]
param(
    [switch]$Global
)

$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

Write-Host ""
Write-Host "=== Installation des skills COM-UEMF (project-scoped) ===" -ForegroundColor Cyan
Write-Host ""

# Mapping projet → (source skills, destination .claude/skills)
$projects = @(
    @{ Name = "Comm UEMF";  Src = "01_Projet_Comm_UEMF\skills";  Dest = "01_Projet_Comm_UEMF\.claude\skills" },
    @{ Name = "Mémoire M2"; Src = "02_Projet_Memoire_M2\skills"; Dest = "02_Projet_Memoire_M2\.claude\skills" }
)

$shared_src = "00_Socle_Commun\skills"

foreach ($p in $projects) {
    if (-not (Test-Path $p.Src)) {
        Write-Host "ERREUR : dossier source introuvable : $($p.Src)" -ForegroundColor Red
        Read-Host "Appuie sur Entrée pour fermer"
        exit 1
    }
}

if (-not (Test-Path $shared_src)) {
    Write-Host "ERREUR : dossier socle commun introuvable : $shared_src" -ForegroundColor Red
    Read-Host "Appuie sur Entrée pour fermer"
    exit 1
}

# Sync project-local
foreach ($p in $projects) {
    Write-Host "[$($p.Name)]" -ForegroundColor Yellow
    Write-Host "  source  : $($p.Src)" -ForegroundColor Gray
    Write-Host "  cible   : $($p.Dest)" -ForegroundColor Gray

    # Backup si destination non vide
    if (Test-Path $p.Dest) {
        $items = Get-ChildItem $p.Dest -ErrorAction SilentlyContinue
        if ($items.Count -gt 0) {
            $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
            $backup = "$($p.Dest).backup-$stamp"
            Write-Host "  backup  : $backup" -ForegroundColor Gray
            Move-Item $p.Dest $backup
        }
    }

    New-Item -ItemType Directory -Force -Path $p.Dest | Out-Null

    # Copie skills propres au projet
    Copy-Item -Recurse -Force "$($p.Src)\*" $p.Dest

    # Copie skills du socle commun (multilingue, etc.)
    Copy-Item -Recurse -Force "$shared_src\*" $p.Dest

    $count = (Get-ChildItem $p.Dest).Count
    Write-Host "  -> $count skills installés" -ForegroundColor Green
    Write-Host ""
}

# Global (opt-in)
if ($Global) {
    Write-Host "[Mode -Global] Copie additionnelle vers ~/.claude/skills/" -ForegroundColor Yellow
    Write-Host "ATTENTION : tes skills globaux existants seront sauvegardés puis remplacés." -ForegroundColor Yellow
    $reply = Read-Host "Continuer ? (o/N)"
    if ($reply -eq "o" -or $reply -eq "O") {
        $global_dest = Join-Path $env:USERPROFILE ".claude\skills"
        if ((Test-Path $global_dest) -and (Get-ChildItem $global_dest -ErrorAction SilentlyContinue).Count -gt 0) {
            $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
            $global_backup = "$global_dest.backup-$stamp"
            Write-Host "  backup global : $global_backup" -ForegroundColor Gray
            Move-Item $global_dest $global_backup
        }
        New-Item -ItemType Directory -Force -Path $global_dest | Out-Null
        foreach ($p in $projects) { Copy-Item -Recurse -Force "$($p.Src)\*" $global_dest -ErrorAction SilentlyContinue }
        Copy-Item -Recurse -Force "$shared_src\*" $global_dest -ErrorAction SilentlyContinue
        Write-Host "  -> global installé dans $global_dest" -ForegroundColor Green
    } else {
        Write-Host "  Mode -Global annulé." -ForegroundColor Yellow
    }
    Write-Host ""
}

# Vérifie Claude Code installé
$claudeOk = $false
try { $null = Get-Command claude -ErrorAction Stop; $claudeOk = $true } catch { $claudeOk = $false }

if ($claudeOk) {
    Write-Host "Claude Code détecté." -ForegroundColor Green
    Write-Host ""
    Write-Host "Pour démarrer :" -ForegroundColor Cyan
    Write-Host "  cd 01_Projet_Comm_UEMF ; claude   # projet Communication"
    Write-Host "  cd 02_Projet_Memoire_M2 ; claude   # projet Mémoire"
    Write-Host ""
    Write-Host "Le CLAUDE.md de chaque projet est chargé automatiquement (plus besoin de demander)." -ForegroundColor Gray
} else {
    Write-Host "ATTENTION : Claude Code n'est pas installé." -ForegroundColor Yellow
    Write-Host "  irm https://claude.ai/install.ps1 | iex" -ForegroundColor Cyan
}

Write-Host ""
Read-Host "Appuie sur Entrée pour fermer"
