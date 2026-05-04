# Guide de démarrage — COM-UEMF

Bienvenue. Ce dossier contient un système d'assistance IA configuré pour le stagiaire de la Direction Communication UEMF (et son mémoire M2 SIC).

## Tu utilises quoi ?

| Outil | Quoi faire |
|---|---|
| **Claude Code** (terminal/CLI) | → Lire `INSTALLATION_NOUVEAU_PC.md` (recommandé : harnais complet, voir plus bas) |
| **Claude.ai** (site web, projets Claude) | → Lire `INSTALLATION.md` |
| Pas sûr | **Claude Code** — le harnais project-scoped (CLAUDE.md auto, hooks d'étanchéité, slash commands, sous-agents) ne marche que là. |

## Installation express (Claude Code, Windows)

1. Installer Claude Code :
   ```powershell
   irm https://claude.ai/install.ps1 | iex
   ```
2. S'authentifier : `claude` puis `/exit`.
3. **Clic droit `install.ps1` → « Exécuter avec PowerShell »**.
   Cela synchronise les skills dans `01_Projet_Comm_UEMF/.claude/skills/` et `02_Projet_Memoire_M2/.claude/skills/` (project-scoped). Plus d'écrasement de `~/.claude/skills/` global.
4. Lancer `claude` **depuis le dossier du projet** :
   ```powershell
   cd 01_Projet_Comm_UEMF
   claude
   ```
   Le `CLAUDE.md` du projet est chargé automatiquement. Plus besoin de demander « lis INSTRUCTIONS_SYSTEME.md ».

> Pour copier aussi en global : `.\install.ps1 -Global` (avec backup automatique de l'existant).

## Structure du dossier

```
COM-UEMF/
├── GUIDE.md                          ← tu es ici
├── INSTALLATION_NOUVEAU_PC.md        ← guide Claude Code
├── INSTALLATION.md                   ← guide Claude.ai (web)
├── README.md                         ← présentation conceptuelle
├── install.ps1                       ← sync skills project-local
│
├── 00_Socle_Commun/                  ← ressources partagées
│   ├── profil_utilisateur.md
│   ├── calendrier_academique_2025_2026.md
│   ├── skills/                       ← source de vérité (1 skill multilingue)
│   └── templates/
│
├── 01_Projet_Comm_UEMF/              ← projet Direction Communication
│   ├── INSTRUCTIONS_SYSTEME.md       ← référence Claude.ai (web)
│   ├── skills/                       ← source de vérité (8 skills)
│   ├── templates/
│   └── .claude/                      ← harnais Claude Code project-scoped
│       ├── CLAUDE.md                 ← chargé auto à chaque session
│       ├── settings.json             ← permissions + hooks
│       ├── skills/                   ← copie sync depuis skills/ (via install.ps1)
│       ├── commands/                 ← /communique /couverture-conf /post-linkedin /crise
│       ├── agents/                   ← relecteur-comm
│       └── hooks/                    ← étanchéité, anti-IA, session-start
│
└── 02_Projet_Memoire_M2/             ← projet Mémoire M2 SIC (UGC × CGC)
    ├── INSTRUCTIONS_SYSTEME.md
    ├── sujet_problematique.md
    ├── skills/                       ← source de vérité (7 skills)
    ├── templates/
    └── .claude/
        ├── CLAUDE.md
        ├── settings.json
        ├── skills/                   ← sync
        ├── commands/                 ← /apa /anonymise /relecture-academique /preparer-soutenance
        ├── agents/                   ← relecteur-academique
        └── hooks/                    ← étanchéité, anti-hallucination, session-start
```

## Le harnais Claude Code en bref

### Fichiers auto-chargés

- **`.claude/CLAUDE.md`** : chargé à chaque démarrage `claude` dans le dossier projet. C'est ce qui remplace le « copie INSTRUCTIONS_SYSTEME.md à chaque session ».
- **`.claude/settings.json`** : déclare permissions (lecture/écriture limitées au projet, lecture du projet voisin **interdite**) et hooks.

### Hooks installés

| Événement | Action | Effet |
|---|---|---|
| `UserPromptSubmit` | `etancheite-*.ps1` | **Bloque** un prompt qui bascule en registre du projet voisin (mémoire dans Comm, ou comm dans Mémoire) |
| `PostToolUse` (Write/Edit) Comm | `anti-ia-check.ps1` | Alerte sur formules creuses, anti-patterns IA, livrable Niveau 1 sans marqueur de validation |
| `PostToolUse` (Write/Edit) Mémoire | `anti-hallucination-check.ps1` | Alerte sur citations APA non vérifiées, citations directes sans page, mentions non anonymisées |
| `SessionStart` | `session-start.ps1` | Affiche un rappel de contexte au démarrage |

### Slash commands

**Projet Comm** : `/communique`, `/couverture-conf`, `/post-linkedin`, `/crise`
**Projet Mémoire** : `/apa`, `/anonymise`, `/relecture-academique`, `/preparer-soutenance`

### Sous-agents

`relecteur-comm` (Comm) et `relecteur-academique` (Mémoire) — relecture sans polluer le contexte principal.

## Premier test

Projet Comm :
```
cd 01_Projet_Comm_UEMF
claude
> /post-linkedin signature partenariat avec une université espagnole
```

Projet Mémoire :
```
cd 02_Projet_Memoire_M2
claude
> /apa Jenkins, H. (2006). Convergence Culture. NYU Press.
```

## Étanchéité — comment elle est appliquée maintenant

Trois couches :

1. **Permissions** (settings.json) : `Read`, `Write`, `Edit` interdits sur le dossier du projet voisin. Claude Code refusera l'accès filesystem.
2. **Hook UserPromptSubmit** : un prompt qui mentionne des marqueurs de l'autre projet est bloqué côté harnais — le modèle voit le blocage et redirige.
3. **CLAUDE.md** : la règle est rappelée au modèle dès le démarrage.

Avant : seulement la couche 3 (déclarative). Maintenant : 3 couches dont 2 techniques.

## Mise à jour du dossier

Si tu reçois une nouvelle version :
```powershell
.\install.ps1
```
Le script sauvegarde automatiquement `.claude/skills/` existants en `*.backup-YYYYMMDD-HHMMSS` avant de re-synchroniser.

## Aide et personnalisation

- **Modifier un skill** : édite le fichier dans `XX_Projet/skills/` (source de vérité), relance `install.ps1` pour propager dans `.claude/skills/`.
- **Ajouter un skill** : nouveau `.md` (ou dossier avec `SKILL.md`) dans `XX_Projet/skills/`, puis `install.ps1`.
- **Modifier un hook** : édite directement `XX_Projet/.claude/hooks/*.ps1`. Pas de sync nécessaire.
- **Ajouter une slash command** : nouveau `.md` dans `XX_Projet/.claude/commands/`. Disponible à la session suivante.
- **Spec officielle skills Anthropic** : <https://agentskills.io/specification>

## Contact

Pour toute question sur ce système, contacte la personne qui te l'a transmis.
