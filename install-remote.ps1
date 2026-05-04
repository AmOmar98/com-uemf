# Installation distante de COM-UEMF en une commande PowerShell.
# Usage :
#   irm https://raw.githubusercontent.com/AmOmar98/com-uemf/main/install-remote.ps1 | iex
#
# Variables d'environnement optionnelles avant d'invoquer :
#   $env:COM_UEMF_DEST   = chemin d'installation (défaut : $HOME\Desktop\COM-UEMF)
#   $env:COM_UEMF_REF    = branche/tag git (défaut : main)
#   $env:COM_UEMF_GLOBAL = "1" pour copier aussi vers ~/.claude/skills (défaut : non)

$ErrorActionPreference = "Stop"

$repo = "AmOmar98/com-uemf"
$ref  = if ($env:COM_UEMF_REF)  { $env:COM_UEMF_REF }  else { "main" }
$dest = if ($env:COM_UEMF_DEST) { $env:COM_UEMF_DEST } else { Join-Path $HOME "Desktop\COM-UEMF" }
$useGlobal = ($env:COM_UEMF_GLOBAL -eq "1")

Write-Host ""
Write-Host "=== COM-UEMF — installation distante ===" -ForegroundColor Cyan
Write-Host "Repo  : $repo ($ref)"
Write-Host "Cible : $dest"
Write-Host ""

# Backup si destination existe
if (Test-Path $dest) {
    $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $backup = "$dest.backup-$stamp"
    Write-Host "Cible existante → backup vers : $backup" -ForegroundColor Yellow
    Move-Item $dest $backup
}

$gitOk = $false
try { $null = Get-Command git -ErrorAction Stop; $gitOk = $true } catch { $gitOk = $false }

if ($gitOk) {
    Write-Host "git détecté → clone..." -ForegroundColor Gray
    git clone --depth 1 --branch $ref "https://github.com/$repo.git" $dest
} else {
    Write-Host "git absent → téléchargement zip..." -ForegroundColor Gray
    $zip = Join-Path $env:TEMP "com-uemf-$ref.zip"
    $extract = Join-Path $env:TEMP "com-uemf-extract-$([guid]::NewGuid())"
    Invoke-WebRequest "https://github.com/$repo/archive/refs/heads/$ref.zip" -OutFile $zip
    Expand-Archive -Path $zip -DestinationPath $extract -Force
    $inner = Get-ChildItem $extract -Directory | Select-Object -First 1
    Move-Item $inner.FullName $dest
    Remove-Item $zip -Force -ErrorAction SilentlyContinue
    Remove-Item $extract -Recurse -Force -ErrorAction SilentlyContinue
}

Set-Location $dest

# Lance l'installer projet-local
$installArgs = @()
if ($useGlobal) { $installArgs += "-Global" }

& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $dest "install.ps1") @installArgs

Write-Host ""
Write-Host "Installation terminée. Pour démarrer :" -ForegroundColor Cyan
Write-Host "  cd `"$dest\01_Projet_Comm_UEMF`" ; claude"
Write-Host "  cd `"$dest\02_Projet_Memoire_M2`" ; claude"
Write-Host ""
