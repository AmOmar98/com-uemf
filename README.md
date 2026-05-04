# Système d'assistance IA — UEMF

Pack de configuration pour deux projets Claude (Anthropic) au service d'un stagiaire de la Direction Communication de l'UEMF, simultanément étudiant en M2 SIC, dont le mémoire porte sur l'UEMF elle-même.

## Installation en une commande (Windows, PowerShell)

```powershell
irm https://raw.githubusercontent.com/AmOmar98/com-uemf/main/install-remote.ps1 | iex
```

Cela télécharge le repo dans `~\Desktop\COM-UEMF\` et synchronise les skills dans le `.claude/skills/` de chaque projet (project-scoped, plus d'écrasement du global).

Variantes :

```powershell
# installer aussi en global (~/.claude/skills/), avec backup automatique
$env:COM_UEMF_GLOBAL = "1"; irm https://raw.githubusercontent.com/AmOmar98/com-uemf/main/install-remote.ps1 | iex

# choisir un autre dossier d'installation
$env:COM_UEMF_DEST = "D:\Travail\COM-UEMF"; irm https://raw.githubusercontent.com/AmOmar98/com-uemf/main/install-remote.ps1 | iex
```

Ensuite : `cd Desktop\COM-UEMF\01_Projet_Comm_UEMF ; claude`. Le `CLAUDE.md` et les hooks se chargent automatiquement.

> Sans Claude Code installé ? Lance d'abord : `irm https://claude.ai/install.ps1 | iex`.

Ce dossier contient tout ce qu'il faut pour mettre en place le système décrit dans `PRD_UEMF_v2.md` :

- Les **instructions système** à coller dans les deux projets Claude
- Les **skills** (modules d'instructions au format Markdown) à uploader dans la knowledge base de chaque projet
- Les **templates** institutionnels de base
- Le **profil utilisateur** et les ressources partagées
- Un **guide d'installation** pas-à-pas pour profil non-technique

## Arborescence

```
COM-UEMF/
├── README.md                       ← ce fichier
├── INSTALLATION.md                 ← guide d'installation pas-à-pas
│
├── 00_Socle_Commun/                ← ressources partagées par les 2 projets
│   ├── profil_utilisateur.md
│   ├── calendrier_academique_2025_2026.md
│   ├── skills/
│   │   └── multilingual-fr-ar-en.md
│   └── templates/
│       └── communique_type.md
│
├── 01_Projet_Comm_UEMF/            ← projet stage Direction Communication
│   ├── README.md
│   ├── INSTRUCTIONS_SYSTEME.md     ← à coller dans « Custom instructions »
│   ├── skills/
│   │   ├── uemf-brand-voice.md
│   │   ├── assistance-modulation.md
│   │   ├── anti-ia-patterns.md
│   │   ├── diplomatic-protocol.md
│   │   ├── conference-coverage-checklist.md
│   │   ├── press-release-coach.md
│   │   ├── crisis-communication.md
│   │   └── editorial-calendar-planner.md
│   └── templates/
│       └── checklist_conference.md
│
└── 02_Projet_Memoire_M2/           ← projet académique mémoire UGC × CGC
    ├── README.md
    ├── INSTRUCTIONS_SYSTEME.md
    ├── sujet_problematique.md
    ├── skills/
    │   ├── academic-writing-fr.md
    │   ├── apa-7-formatter.md
    │   ├── ugc-cgc-research.md
    │   ├── fieldwork-ethics.md
    │   ├── anonymization-helper.md
    │   ├── anti-hallucination.md
    │   └── thesis-defense-prep.md
    └── templates/
        └── note_terrain_anonymisee.md
```

## Comment l'utiliser

1. Lire `INSTALLATION.md` (15 minutes).
2. Créer deux projets sur Claude.ai : « Communication UEMF » et « Mémoire M2 ».
3. Pour chaque projet, copier le contenu de `INSTRUCTIONS_SYSTEME.md` dans le champ « Custom instructions ».
4. Uploader le contenu du dossier `skills/` correspondant dans la knowledge base du projet.
5. Ajouter le skill partagé `multilingual-fr-ar-en.md` dans les deux projets.
6. Compléter la knowledge base avec vos documents UEMF (charte de marque, guide éditorial, etc.).
7. Tester avec une vraie tâche.

## Principe directeur

Le système est un **assistant à l'idéation et à la co-rédaction**, pas un générateur de contenu prêt à publier. Sa philosophie est modulée par canal — voir le skill `assistance-modulation.md`.

## Étanchéité des deux projets

Les projets Claude sont architecturalement indépendants. Le projet Comm UEMF ne voit jamais le projet Mémoire, et inversement. Cette étanchéité protège la posture chercheur-praticien de l'utilisateur — voir la section 8 du PRD.

## Maintenance

Les skills sont des fichiers Markdown éditables. Pour ajuster une règle, modifiez le fichier `.md` correspondant et ré-uploadez-le dans le projet Claude (cela remplace l'ancienne version).

## Référence

Tout le détail conceptuel se trouve dans `PRD_UEMF_v2.md` (à la racine de Downloads). Ce dossier en est l'implémentation pratique.
