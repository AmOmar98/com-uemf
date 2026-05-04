# Hook UserPromptSubmit — projet Mémoire M2
# Bloque les prompts qui basculent en registre communication opérationnelle UEMF.

$ErrorActionPreference = "Stop"
[Console]::InputEncoding = [System.Text.Encoding]::UTF8

function Remove-Diacritics([string]$s) {
    if ([string]::IsNullOrEmpty($s)) { return $s }
    $norm = $s.Normalize([Text.NormalizationForm]::FormD)
    $sb = New-Object System.Text.StringBuilder
    foreach ($c in $norm.ToCharArray()) {
        $cat = [Globalization.CharUnicodeInfo]::GetUnicodeCategory($c)
        if ($cat -ne [Globalization.UnicodeCategory]::NonSpacingMark) { [void]$sb.Append($c) }
    }
    return $sb.ToString().ToLowerInvariant()
}

try {
    $input_raw = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($input_raw)) { exit 0 }
    $payload = $input_raw | ConvertFrom-Json
    $prompt = [string]$payload.prompt
    if ([string]::IsNullOrWhiteSpace($prompt)) { exit 0 }
} catch { exit 0 }

$p = Remove-Diacritics $prompt

# Patterns ASCII tolérants aux accents manquants
$pattern_comm = @(
    'redige[rz]?\s+(un|le|mon|une|la|ma)?\s*(communique|post|story|tweet|carrousel|caption)',
    'ecri[stre]+\s+(un|le|mon|une|la|ma)?\s*(communique|post|story|tweet)',
    'couverture\s+(de\s+(la|cette))?\s*conference',
    'post\s+linkedin\b',
    'post\s+instagram\b',
    'post\s+facebook\b',
    'communique\s+de\s+presse',
    'crise\s+(comm(unication)?|presse|reputation|image)',
    'brouillon\s+(de\s+)?(communique|post|article|story)',
    'version\s+finale.*(communique|post|story)',
    'hashtags?\s+(uemf|insta|linkedin)',
    'visite\s+(officielle|du\s+ministre|de\s+l[''"]?ambassadeur|du\s+commissaire)',
    'couverture\s+(complete|conference)',
    'livrable\s+(comm|presse|conference)',
    'angle.*(linkedin|instagram|facebook|tweet)'
) -join '|'

if ($p -match $pattern_comm) {
    $reason = @"
[Étanchéité bloquée par hook]

Ce projet est dédié au mémoire M2 SIC, pas à la communication opérationnelle UEMF.

Le prompt demande une production de communication (communiqué, post, couverture, livrable opérationnel). Cette demande relève du projet « Communication UEMF » (dossier 01_Projet_Comm_UEMF/).

Action : redirige l'utilisateur vers son autre projet et arrête ici. Reste sur le cadre mémoire.
"@
    [Console]::Error.WriteLine($reason)
    exit 2
}

exit 0
