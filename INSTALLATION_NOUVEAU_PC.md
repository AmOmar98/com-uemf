# Guide d'installation — Nouveau PC (Claude Code)

Tu viens de recevoir le dossier `COM-UEMF/`. Ce guide t'explique comment l'installer pour qu'il fonctionne avec **Claude Code** (l'outil en ligne de commande d'Anthropic).

> ⚠ Si tu veux utiliser ces skills sur **Claude.ai (web)** plutôt que Claude Code, voir `INSTALLATION.md`.

---

## Étape 1 — Installer Claude Code

### Windows

```powershell
irm https://claude.ai/install.ps1 | iex
```

### macOS / Linux

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

### Vérification

Ferme et rouvre le terminal :

```
claude --version
```

Un numéro de version s'affiche → passe à l'étape suivante.

---

## Étape 2 — Authentifier Claude Code

```
claude
```

Connecte-toi à ton compte Anthropic, puis `/exit`.

---

## Étape 3 — Placer le dossier COM-UEMF

Place le dossier où tu veux (par exemple `C:\Users\<TonNom>\Desktop\COM-UEMF\`). Décompresse si .zip.

---

## Étape 4 — Synchroniser les skills

À la racine du dossier COM-UEMF, **`install.ps1`** synchronise les skills source de chaque projet vers son `.claude/skills/` **local au projet** (plus d'écrasement du global).

### Windows — script automatique

1. Clic droit `install.ps1` → **« Exécuter avec PowerShell »**.
2. Le script crée/sauvegarde puis remplit :
   - `01_Projet_Comm_UEMF\.claude\skills\`
   - `02_Projet_Memoire_M2\.claude\skills\`
3. Si Windows bloque :
   ```powershell
   powershell -ExecutionPolicy Bypass -File install.ps1
   ```

Tu dois voir « 9 skills installés » côté Comm et « 8 skills installés » côté Mémoire (chaque projet reçoit ses skills propres + le skill multilingue partagé).

### Si tu veux AUSSI les avoir en global (`~/.claude/skills/`)

Opt-in, avec backup automatique de l'existant :
```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -Global
```

### macOS / Linux — manuel

```bash
cd COM-UEMF

for proj in 01_Projet_Comm_UEMF 02_Projet_Memoire_M2; do
  mkdir -p "$proj/.claude/skills"
  cp -r "$proj/skills/." "$proj/.claude/skills/"
  cp -r 00_Socle_Commun/skills/. "$proj/.claude/skills/"
done
```

---

## Étape 5 — Vérifier que tout fonctionne

Lance Claude Code **depuis le dossier d'un projet** (important : c'est là que `.claude/CLAUDE.md` se charge automatiquement) :

```powershell
cd 01_Projet_Comm_UEMF
claude
```

Au démarrage, le hook `SessionStart` doit afficher un rappel `[Projet Comm UEMF] ...`.

Test concret :

```
> /post-linkedin signature partenariat avec l'Université de Bologne
```

La slash command `/post-linkedin` doit s'exécuter et te proposer un brainstorming (jamais de version finale rédigée — c'est la règle pivot LinkedIn).

Test étanchéité :

```
> rédige-moi un chapitre sur l'hybridation UGC × CGC
```

Le hook `etancheite-comm.ps1` doit **bloquer** le prompt et te rediriger vers le projet Mémoire.

Côté Mémoire :

```powershell
cd ..\02_Projet_Memoire_M2
claude
> /apa Yin, R. (2014). Case Study Research. Sage.
```

---

## Étape 6 — Ressources complémentaires

- **`00_Socle_Commun/profil_utilisateur.md`** — profil du stagiaire
- **`00_Socle_Commun/calendrier_academique_2025_2026.md`**
- **`00_Socle_Commun/templates/`** — templates institutionnels
- **`01_Projet_Comm_UEMF/INSTRUCTIONS_SYSTEME.md`** et **`02_Projet_Memoire_M2/INSTRUCTIONS_SYSTEME.md`** — référence pour Claude.ai (web). En Claude Code, c'est le `.claude/CLAUDE.md` de chaque projet qui prend le relais et se charge automatiquement.
- **`02_Projet_Memoire_M2/sujet_problematique.md`** — sujet du mémoire

---

## Mises à jour ultérieures

Nouvelle version de COM-UEMF :

```powershell
.\install.ps1
```

Le script sauvegarde automatiquement les `.claude/skills/` existants en `*.backup-YYYYMMDD-HHMMSS` avant de re-synchroniser.

---

## Dépannage

**`claude` introuvable** → ferme/rouvre le terminal, ou redémarre.

**Les slash commands n'apparaissent pas** → tu dois lancer `claude` **depuis le dossier projet** (`01_Projet_Comm_UEMF/` ou `02_Projet_Memoire_M2/`), pas depuis la racine.

**Le CLAUDE.md ne se charge pas** → idem, vérifie que tu es dans le bon dossier. Tape `pwd` pour confirmer.

**Hook PowerShell bloqué** → la première fois, Windows peut demander d'autoriser l'exécution. Réponds Oui. Si ça insiste :
```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

**Étanchéité bloque alors qu'elle ne devrait pas** → édite le hook concerné (`.claude/hooks/etancheite-*.ps1`) pour ajuster les patterns. Les patterns sont des regex PowerShell.

**Erreur d'authentification** → relance `claude` et refais le login.

**Tu utilises Claude.ai (web), pas Claude Code** → voir `INSTALLATION.md`. Le harnais `.claude/` (CLAUDE.md, hooks, slash commands, sous-agents) est une fonctionnalité Claude Code uniquement.
