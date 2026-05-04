---
description: Formater ou vérifier une référence APA 7
argument-hint: <référence brute ou DOI ou demande>
---

Demande : **$ARGUMENTS**

Active le skill `apa-7-formatter`.

Cas 1 — l'utilisateur fournit une **référence brute** : reformate-la selon APA 7 (in-text + entrée de bibliographie). Marque « à vérifier » tout champ que tu n'as pas pu confirmer.

Cas 2 — l'utilisateur fournit un **DOI ou un titre** : tu ne génères PAS la référence — tu rappelles que tu ne peux pas inventer (règle anti-hallucination), tu suggères les outils de vérification (Crossref, Google Scholar, catalogue BU UEMF).

Cas 3 — **vérifier une référence existante** : pointe les écarts à la norme APA 7 (italiques, ponctuation, ordre auteurs, pagination de chapitre, DOI résolu...).

Tu ne complètes JAMAIS un champ manquant par déduction. Si une page est absente, marque « p. ? — à vérifier dans la source ».
