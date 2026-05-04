# Hook PostToolUse (Write|Edit) — projet Mémoire M2
# Détecte des citations APA et des références potentiellement non vérifiées.
# Non bloquant : émet des alertes sur stderr (visibles au modèle).

$ErrorActionPreference = "Stop"

try {
    $input_raw = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($input_raw)) { exit 0 }
    $payload = $input_raw | ConvertFrom-Json
    $tool_input = $payload.tool_input
    $file_path = [string]$tool_input.file_path
    if ([string]::IsNullOrWhiteSpace($file_path) -or -not (Test-Path $file_path)) { exit 0 }
} catch { exit 0 }

$ext = [System.IO.Path]::GetExtension($file_path).ToLower()
if ($ext -notin @('.md', '.txt', '.tex', '.docx', '')) { exit 0 }

try {
    $content = Get-Content $file_path -Raw -ErrorAction Stop
} catch { exit 0 }

$findings = @()

# Détection citations APA in-text : (Auteur, AAAA) ou (Auteur, AAAA, p. X)
$citations = [regex]::Matches($content, '\(([A-ZÀ-Ÿ][a-zà-ÿ\-]+(?:\s+(?:et|&)\s+[A-ZÀ-Ÿ][a-zà-ÿ\-]+)?(?:\s+et\s+al\.)?),\s*(\d{4})(?:,\s*p\.?\s*\d+)?\)')
$verifies_count = ([regex]::Matches($content, 'à\s+vérifier', 'IgnoreCase')).Count

if ($citations.Count -gt 0 -and $verifies_count -eq 0) {
    $samples = ($citations | Select-Object -First 3 | ForEach-Object { $_.Value }) -join ', '
    $findings += "  - $($citations.Count) citation(s) APA détectée(s) sans aucun marqueur ""à vérifier"" dans le fichier. Échantillon : $samples"
}

# Détection liste références (section Bibliographie / Références) sans DOI ni URL
if ($content -imatch '(?m)^#{1,3}\s*(Références|Bibliographie)') {
    if ($content -inotmatch '(doi\.org|https?://)') {
        $findings += "  - Section Références/Bibliographie sans aucun DOI ni URL — sources difficilement vérifiables"
    }
}

# Citations directes (entre guillemets) longues sans page
$quotes = [regex]::Matches($content, '«[^»]{40,}»')
foreach ($q in $quotes) {
    # Cherche "p. X" dans les 80 caractères qui suivent la citation
    $after_idx = $q.Index + $q.Length
    $window_len = [Math]::Min(120, $content.Length - $after_idx)
    if ($window_len -le 0) { continue }
    $window = $content.Substring($after_idx, $window_len)
    if ($window -inotmatch 'p\.?\s*\d+') {
        $findings += "  - Citation directe sans numéro de page : « ... " + $q.Value.Substring(1, [Math]::Min(40, $q.Value.Length - 2)) + "... »"
        break
    }
}

# Anti-patterns IA (registre académique)
$ia_patterns = '(il convient de souligner|force est de constater|à l''aune de|in fine|en somme|ainsi donc|pierre angulaire|fil rouge|certes[^.]{1,80}\bmais\b)'
$ia_matches = [regex]::Matches($content, $ia_patterns, 'IgnoreCase')
if ($ia_matches.Count -gt 0) {
    $samples = ($ia_matches | Select-Object -First 2 | ForEach-Object { '"' + $_.Value + '"' }) -join ', '
    $findings += "  - $($ia_matches.Count) anti-pattern(s) IA dans un registre académique : $samples"
}

# Mention non anonymisée potentielle (prénom Nom dans terrain/)
if ($file_path -match 'terrain' -or $file_path -match 'note') {
    $names = [regex]::Matches($content, '\b(M\.|Mme|Mlle|Dr|Pr)\s+[A-ZÀ-Ÿ][a-zà-ÿ]+\b')
    if ($names.Count -gt 0) {
        $findings += "  - $($names.Count) mention(s) potentiellement identifiante(s) dans un fichier terrain — vérifier anonymisation (skill anonymization-helper)"
    }
}

if ($findings.Count -gt 0) {
    $msg = @"
[anti-hallucination-check] Fichier : $file_path
$($findings -join "`n")
Référence : skills anti-hallucination, apa-7-formatter, anonymization-helper.
"@
    [Console]::Error.WriteLine($msg)
}

exit 0
