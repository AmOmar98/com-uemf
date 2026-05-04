# Hook SessionStart — projet Mémoire M2

$ErrorActionPreference = "SilentlyContinue"
$today = Get-Date -Format "yyyy-MM-dd"

$ctx = "[Projet Mémoire M2 SIC] $today — UGC × CGC à l'UEMF. Posture chercheur-praticien. APA 7. Anti-hallucination ACTIF. Étanchéité avec projet Comm UEMF active."

$out = @{ hookSpecificOutput = @{ hookEventName = "SessionStart"; additionalContext = $ctx } } | ConvertTo-Json -Compress
[Console]::Out.WriteLine($out)
exit 0
