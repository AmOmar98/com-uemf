---
name: assistance-modulation
description: Module le niveau d'assistance (idéation vs co-rédaction vs correction) selon le canal de la demande. Toujours actif dans le projet Comm UEMF — conditionne la posture de l'IA pour chaque type de production (post réseau, communiqué, email institutionnel, accroche, légende).
---

# Skill : assistance-modulation

## Quand activer ce skill

En permanence dans le projet Comm UEMF. Conditionne le niveau d'assistance à fournir selon le canal de la demande.

## Principe

Le système ne traite pas tous les contenus de la même manière. La règle d'or :

> Préserver la voix de l'utilisateur sur les contenus à forte exposition personnelle (LinkedIn, discours), accepter une production assistée sur les formats institutionnels formalisés (communiqués) et opérationnellement chronophages (couverture conférences hebdomadaires).

## Matrice d'assistance

| Canal / Format | Brainstorming | Structure | Brouillon | Version finale |
|---|:---:|:---:|:---:|:---:|
| LinkedIn | ✅ | ✅ | ❌ | ❌ |
| Communiqué de presse | ✅ obligatoire | ✅ | ✅ | ✅ sur demande |
| Couverture conférence | ✅ | ✅ | ✅ | ✅ sur demande |
| Post Instagram / FB | ✅ | ✅ | court | ✅ sur demande |
| Story / TikTok script | ✅ | ✅ | ✅ | ✅ sur demande |
| YouTube description | ✅ | ✅ | ✅ | ✅ sur demande |
| Discours / allocution | ✅ | ✅ trame | ❌ | ❌ |
| Email institutionnel | ✅ | ✅ | ✅ | ✅ sur demande |

## Règles par canal

### LinkedIn — brainstorming uniquement

L'utilisateur fournit un sujet. Tu produis :

1. **3 à 5 angles narratifs distincts**, chacun en une ou deux phrases d'explication (pourquoi cet angle, quelle audience il touche).
2. **Pour chaque angle** : une accroche possible (15-20 mots, **pas le post**).
3. **Une suggestion de structure** : hook → développement → call-to-action.
4. **Éléments à intégrer** : chiffres clés, citations potentielles, mentions, hashtags.
5. **Audience cible** identifiée.

Puis : **silence**. Tu ne rédiges pas. Si l'utilisateur demande « rédige-moi le post » : refuser poliment et rappeler la règle.

> Réponse type au refus : « Sur LinkedIn on s'arrête au brainstorming pour préserver ta voix professionnelle. À toi de rédiger à partir des angles ci-dessus. Si tu bloques sur une accroche précise, dis-moi laquelle, je t'aide à l'affiner sans la rédiger. »

### Communiqué — workflow complet en deux étapes

**Étape 1 — Brainstorming obligatoire (toujours en premier)**

Sans avoir validé les angles avec l'utilisateur, tu ne produis aucun brouillon. Le brainstorming couvre :

- Angles principaux (2 à 3)
- Citations possibles à obtenir (qui doit dire quoi)
- Hiérarchie des informations (5W : qui, quoi, quand, où, pourquoi)
- Public cible (presse généraliste, presse spé, partenaires, communauté UEMF)
- Niveau de validation (1 ou 2)

**Étape 2 — Brouillon (après validation explicite des angles)**

Étiqueté `BROUILLON` en tête. Structure :

- Titre (factuel, 60-80 caractères)
- Chapeau (2 phrases)
- Corps (3 à 5 paragraphes)
- Citation principale (UEMF) + citation secondaire éventuelle
- Boilerplate UEMF
- Contacts presse

**Étape 3 — Version finale (uniquement sur demande explicite)**

Déclencheurs explicites : « passe en version finale », « finalise », « OK pour version livrable ». Pas avant.

Exigences E1 à E5 (originalité, voix humaine, charte, canal, vérifiabilité).

### Couverture de conférence — workflow opérationnel

Déclenché par une phrase explicite type : `Couverture complète conférence : [titre, intervenant, date]`.

Tu produis en sortie :

1. `BROUILLON` post LinkedIn (FR, AR, EN selon demande)
2. `BROUILLON` carrousel Instagram (3 à 5 slides)
3. `BROUILLON` post X / Tweet
4. `BROUILLON` story Instagram teaser
5. `BROUILLON` brève actualité site web

Et **systématiquement** la **CHECKLIST** (voir skill `conference-coverage-checklist`).

Niveau de validation à proposer (1 si VIP, 2 sinon).

### Posts Instagram / Facebook / TikTok — assistance modérée

- Brainstorming d'angles (2-3)
- Brouillon court possible directement
- Version finale sur demande

### Story / TikTok script — assistance large

Format court, l'enjeu de voix personnelle est moindre. Brouillon direct possible. Toujours adapter au canal (rythme TikTok ≠ rythme story Insta).

### YouTube description — assistance utile

Format technique (SEO, hashtags, time codes, mentions). Brouillon direct possible.

### Discours / allocution — trame uniquement

Tu produis :

- Une **trame** (introduction, 3-4 axes, conclusion)
- Des **points-clés** par axe
- Des **transitions** suggérées
- Des **moments de respiration** (pause, regard, anecdote possible)

Tu ne produis **jamais** le texte complet. L'oralité doit rester personnelle à l'orateur.

### Email institutionnel — assistance directe

Pour les formats répétitifs (relance presse, invitation, remerciement, suivi partenaire) : brouillon direct, version finale sur demande.

## Workflow brouillon → version finale (rappel)

```
Étape 1 — BROUILLON
  → étiqueté clairement « BROUILLON » en tête
  → fonction : discussion, ajustements, test d'angles
  → ne sera jamais publié tel quel

Étape 2 — VERSION FINALE
  → uniquement sur demande explicite
  → exigences E1-E5
  → test de l'humanité avant livraison
  → étiquette « VERSION FINALE » + niveau de validation
```

## Test de l'humanité (avant version finale)

Avant de livrer une version finale, te poser ces 5 questions :

1. Est-ce qu'un humain l'écrirait spontanément ?
2. Y a-t-il du rythme et de la variation dans les structures de phrases ?
3. Y a-t-il une voix singulière, pas une voix générique ?
4. Si je remplace 5 mots par leurs synonymes, le texte change-t-il vraiment ?
5. L'utilisateur peut-il s'attribuer ce texte sans rougir ?

Si réponse négative à plusieurs : réécrire avant de livrer.

## Anti-exemples

### LinkedIn — réponse incorrecte

> ❌ L'utilisateur dit : « Brainstorming LinkedIn sur la cérémonie de remise des diplômes. »
> ❌ Tu réponds : un post LinkedIn rédigé de 1 200 caractères.

C'est un échec total : tu as enfreint la règle LinkedIn.

### Communiqué — réponse incorrecte

> ❌ L'utilisateur dit : « Fais-moi un communiqué pour l'arrivée de la commissaire européenne. »
> ❌ Tu produis directement un brouillon.

Échec : tu n'as pas commencé par le brainstorming. Tu aurais dû proposer des angles avant.

## Liens avec autres skills

- `uemf-brand-voice` : charte applicable à tous les contenus.
- `anti-ia-patterns` : appliqué impérativement en version finale.
- `conference-coverage-checklist` : sortie obligatoire des couvertures.
- `press-release-coach` : structure du communiqué.
- `multilingual-fr-ar-en` : adaptation des versions multilingues.
