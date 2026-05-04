# Hook UserPromptSubmit — projet Comm UEMF
# Bloque les prompts qui basculent en registre recherche/mémoire.
# Entrée : JSON sur stdin { prompt, session_id, ... }
# Sortie : exit 0 = laisser passer ; exit 2 = bloquer (stderr montré au modèle)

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
} catch {
    exit 0
}

# Normalise (supprime accents + lowercase) → patterns ASCII
$p = Remove-Diacritics $prompt

# Patterns ASCII tolérants aux accents manquants
$pattern_recherche = @(
    'memoire\s+m2',
    'memoire\s+de\s+recherche',
    '\bugc\s*[x×]\s*cgc\b',
    'hybridation.*ugc',
    'problematique\s+de\s+recherche',
    'cadre\s+theorique',
    'revue\s+de\s+litterature',
    '\bapa\s*7\b',
    'jenkins.*2006',
    'van\s+dijck',
    '\bcardon\b',
    'soutenance.*memoire',
    'directeur\s+de\s+memoire',
    'jury\s+de\s+soutenance',
    'note\s+de\s+terrain',
    'observation\s+participante',
    'posture\s+chercheur',
    'chercheur-praticien'
) -join '|'

if ($p -match $pattern_recherche) {
    $reason = @"
[Étanchéité bloquée par hook]

Ce projet est dédié à la communication opérationnelle UEMF, pas au mémoire M2.

Le prompt contient des marqueurs de registre recherche / mémoire. Cette demande relève du projet « Mémoire M2 » (dossier 02_Projet_Memoire_M2/).

Action : redirige l'utilisateur vers son autre projet et arrête ici. Si le besoin est légitimement opérationnel mais utilise un mot-clé partagé, demande à l'utilisateur de reformuler.
"@
    [Console]::Error.WriteLine($reason)
    exit 2
}

exit 0
