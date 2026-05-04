# Hook PostToolUse (Write|Edit) — projet Comm UEMF
# Scanne le fichier modifié pour détecter des anti-patterns IA et alerter le modèle.
# N'EST PAS BLOQUANT : exit 0 toujours. Sortie sur stderr = visible au modèle (additionalContext).

$ErrorActionPreference = "Stop"

try {
    $input_raw = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($input_raw)) { exit 0 }
    $payload = $input_raw | ConvertFrom-Json
    $tool_input = $payload.tool_input
    $file_path = [string]$tool_input.file_path
    if ([string]::IsNullOrWhiteSpace($file_path)) { exit 0 }
    if (-not (Test-Path $file_path)) { exit 0 }
} catch { exit 0 }

# Skip non-text files
$ext = [System.IO.Path]::GetExtension($file_path).ToLower()
if ($ext -notin @('.md', '.txt', '.html', '.docx', '')) { exit 0 }

try {
    $content = Get-Content $file_path -Raw -ErrorAction Stop
} catch { exit 0 }

$findings = @()

$patterns = @{
    "Formules creuses" = '(il convient de souligner|force est de constater|à l''heure où|dans un monde de plus en plus|plus que jamais|à l''ère du numérique)'
    "Adverbes en cascade" = '\b(absolument|véritablement|particulièrement|indéniablement|incontestablement)\b'
    "Conclusions emphatiques" = '\b(en somme|in fine|ainsi donc|au final)\b'
    "Faux dialectique" = 'certes[^.]{1,80}\bmais\b'
    "Métaphores cliché" = '(à l''aune de|le fil rouge|la pierre angulaire|à la croisée des chemins|le maillon essentiel)'
    "Sur-emphase" = '(véritablement révolutionnaire|absolument essentiel|incontournable)'
    "Ouverture servile" = '(?m)^(Absolument\s*!|Excellente question\s*!|Tout à fait\s*!|Voici\s*!)'
}

foreach ($name in $patterns.Keys) {
    $rx = $patterns[$name]
    $matches = [regex]::Matches($content, $rx, 'IgnoreCase')
    if ($matches.Count -gt 0) {
        $samples = ($matches | Select-Object -First 2 | ForEach-Object { '"' + $_.Value + '"' }) -join ', '
        $count = $matches.Count
        $findings += "  - $name ($count x) : $samples"
    }
}

# Détecter livrable Niveau 1 sans marqueur de validation
if ($content -imatch '(communiqué.+presse|visite.+ministre|visite.+ambassadeur|crise|panneau|brochure)' -and $content -notmatch 'VALIDATION\s+HIÉRARCHIQUE\s+REQUISE') {
    $findings += "  - Niveau 1 probable sans marqueur [VALIDATION HIÉRARCHIQUE REQUISE]"
}

if ($findings.Count -gt 0) {
    $msg = @"
[anti-ia-check] Fichier : $file_path
Patterns à reconsidérer avant version finale :
$($findings -join "`n")
Référence : skill anti-ia-patterns.
"@
    [Console]::Error.WriteLine($msg)
}

exit 0
