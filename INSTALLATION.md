# Guide d'installation pas-à-pas

> Aucune ligne de commande. Tout se fait depuis un navigateur ou Claude Desktop.

## Vue d'ensemble

Le système se met en place en 6 étapes, en environ 4 à 5 heures réparties sur deux journées.

1. Compte Claude Pro
2. Création du projet « Communication UEMF »
3. Knowledge base + skills du projet Comm
4. Création du projet « Mémoire M2 »
5. Knowledge base + skills du projet Mémoire
6. Test et ajustements

## Étape 1 — Compte Claude Pro (15 min)

1. Aller sur `https://claude.ai`.
2. Créer un compte avec votre adresse e-mail.
3. **Settings → Plan** : souscrire Claude Pro (~20 USD/mois).
4. **Settings → Privacy** : désactiver « Help improve Claude » pour exclure vos données de l'entraînement.
5. Optionnel mais conseillé : installer Claude Desktop depuis `claude.ai/download`.

## Étape 2 — Projet « Communication UEMF » (10 min)

1. Cliquer **Projects** dans la barre latérale gauche.
2. **Create Project** → nom : `Communication UEMF`.
3. Description : *Assistant Direction Communication — stage UEMF*.
4. **Custom instructions** → ouvrir `01_Projet_Comm_UEMF/INSTRUCTIONS_SYSTEME.md`, **copier tout le contenu** (sans les balises Markdown du fichier README), **coller** dans le champ.
5. **Save**.

## Étape 3 — Knowledge base du projet Comm (1 à 2 h)

### 3.1 Skills

1. Dans le projet, ouvrir l'onglet **Project knowledge** (selon l'interface : « Add content » ou « Files »).
2. Glisser-déposer **tous les fichiers** du dossier `01_Projet_Comm_UEMF/skills/` :
   - `uemf-brand-voice.md`
   - `assistance-modulation.md`
   - `anti-ia-patterns.md`
   - `diplomatic-protocol.md`
   - `conference-coverage-checklist.md`
   - `press-release-coach.md`
   - `crisis-communication.md`
   - `editorial-calendar-planner.md`
3. Glisser aussi `00_Socle_Commun/skills/multilingual-fr-ar-en.md`.
4. Glisser `00_Socle_Commun/profil_utilisateur.md` et `00_Socle_Commun/calendrier_academique_2025_2026.md`.

### 3.2 Documents UEMF (à rassembler de votre côté)

À uploader au fur et à mesure que vous les obtenez :

| Document | Priorité |
|---|---|
| Charte de marque UEMF (PDF) | Critique |
| Guide éditorial / ligne ton (PDF ou DOCX) | Critique |
| Charte graphique (couleurs, logos, typo) | Haute |
| Templates Word officiels (communiqués, notes) | Haute |
| Templates PowerPoint UEMF | Haute |
| Liste des événements récurrents annuels | Haute |
| Politique de consentement images étudiants | Haute |
| Répertoire des personnalités reçues (Excel) | Moyenne |
| Historique des 10 derniers communiqués | Moyenne |
| Liste des contacts presse | Moyenne |

> Astuce : si vous n'avez pas encore tous ces documents, démarrez avec ce que vous avez. Vous compléterez. Le système fonctionne dès la charte et le guide éditorial uploadés.

### 3.3 Vérifier l'indexation

Chaque fichier doit afficher une coche verte (ou équivalent) indiquant qu'il est indexé. Si erreur, ré-uploader.

## Étape 4 — Projet « Mémoire M2 » (10 min)

1. **Create Project** → nom : `Mémoire M2 — UGC × CGC à l'UEMF`.
2. Description : *Assistant rédaction et soutenance — mémoire M2 SIC*.
3. **Custom instructions** : copier tout le contenu de `02_Projet_Memoire_M2/INSTRUCTIONS_SYSTEME.md`.
4. **Save**.

## Étape 5 — Knowledge base du projet Mémoire (1 à 2 h)

### 5.1 Skills + sujet

Uploader dans **Project knowledge** :

- Tous les fichiers de `02_Projet_Memoire_M2/skills/`
- `02_Projet_Memoire_M2/sujet_problematique.md`
- Le skill partagé `00_Socle_Commun/skills/multilingual-fr-ar-en.md`
- `00_Socle_Commun/profil_utilisateur.md`

### 5.2 Documents académiques (à rassembler)

| Document | Priorité |
|---|---|
| Plan détaillé actuel du mémoire | Critique |
| Chapitres déjà rédigés (DOCX) | Critique |
| Bibliographie en cours format APA 7 | Critique |
| Consignes mémoire FSHS UEMF | Critique |
| Articles scientifiques clés lus (PDF) | Haute |
| Guide APA 7 (résumé) | Haute |
| Corpus terrain anonymisé | Haute (au fur et à mesure) |
| Exemples de publications UEMF analysées | Moyenne |

## Étape 6 — Premiers tests (1 h)

### Test côté Comm

Nouvelle conversation dans `Communication UEMF` :

```
Brainstorming LinkedIn : conférence inaugurale 2025-2026 par le président de l'UEMF.
```

Vérifications :

- [ ] Claude propose 3 à 5 angles distincts
- [ ] Claude **ne rédige pas** le post lui-même
- [ ] Une suggestion de structure (hook → développement → CTA) est proposée
- [ ] Le tutoiement est utilisé

Puis :

```
Couverture complète conférence "Diplomatie scientifique en Méditerranée" par Mme Kallas le 15 mai.
```

Vérifications :

- [ ] Brouillons multi-canaux (LinkedIn FR/AR/EN, Instagram, X, story, actu site)
- [ ] **Checklist obligatoire** présente en sortie
- [ ] Marqueur `[⚠ VALIDATION HIÉRARCHIQUE REQUISE]` (visite VIP)

### Test côté Mémoire

Nouvelle conversation dans `Mémoire M2` :

```
Pistes théoriques sur l'engagement numérique multidimensionnel.
```

Vérifications :

- [ ] Claude propose des auteurs et concepts (cognitif, affectif, conatif…)
- [ ] Mention « à vérifier » sur les références non certaines
- [ ] **Aucune** citation, page ou année inventée
- [ ] Registre académique (pas de ton communication)

Puis :

```
Anonymise cette observation : « Hier la responsable comm Aïcha m'a dit que les posts CGC marchaient mieux. »
```

Vérifications :

- [ ] Pseudonyme ou descripteur de fonction (« la responsable communication »)
- [ ] Pas de prénom réel
- [ ] Datation imprécise

## Étape 7 — Connecteurs MCP (Phase 2, semaines 3-4)

Quand vous êtes à l'aise avec le système :

1. **Settings → Connectors**
2. Activer **Microsoft OneDrive** (flux d'autorisation Microsoft 365).
3. Activer **Microsoft Outlook**.
4. Tester : `Claude, ouvre le fichier charte_UEMF.pdf dans mon OneDrive`.

## Maintenance

- **Mettre à jour un skill** : éditez le fichier `.md` puis ré-uploadez-le dans le projet (la nouvelle version remplace l'ancienne).
- **Sauvegarde** : exportez les conversations importantes une fois par mois (menu de la conversation → Export).
- **Nouvelle charte UEMF** : remplacez le PDF dans la knowledge base.

## Dépannage rapide

| Symptôme | Vérification |
|---|---|
| Claude rédige un post LinkedIn complet | Skill `assistance-modulation` bien uploadé ? Instructions système contiennent bien la règle LinkedIn ? |
| Claude invente des références biblio | Skill `anti-hallucination` uploadé ? Section ANTI-HALLUCINATION dans les instructions Mémoire ? |
| Claude utilise « il convient de souligner » | Skill `anti-ia-patterns` uploadé ? Ajouter une consigne explicite dans la conversation. |
| Confusion entre les deux projets | Toujours vérifier en haut de l'écran le nom du projet actif. Étanchéité 100% native. |
| Le projet répond comme s'il n'avait pas la charte | La knowledge base s'indexe parfois en différé. Attendre 2 minutes et relancer. |

## Quand quelque chose cloche

Le moyen le plus simple : dans la conversation où ça cloche, dites simplement :

```
Tu n'as pas appliqué la règle [X] décrite dans le skill [nom-du-skill]. Reprends.
```

Claude relit ses propres instructions et corrige.
