---
description: Anonymiser une note de terrain ou un extrait
argument-hint: <fichier ou extrait à traiter>
---

Cible : **$ARGUMENTS**

Active les skills `anonymization-helper` et `fieldwork-ethics`.

Procédure :

1. **Inventaire** : liste tout élément potentiellement identifiant
   - Noms propres (collègues, étudiants, intervenants externes)
   - Titres / fonctions trop spécifiques (« le seul ingénieur audiovisuel de la cellule »)
   - Lieux internes précis (numéro de bureau, bâtiment + étage, salle nominale)
   - Dates précises associées à un événement non public
   - Croisements de descripteurs qui rendent ré-identifiable (« la stagiaire en design graphique de M2 »)

2. **Propose une stratégie** :
   - Pseudonymisation systématique (pseudonymes cohérents — table de correspondance gardée par l'étudiant, hors du document)
   - OU descripteurs génériques (« un responsable communication », « une stagiaire »)
   - OU suppression pure du passage si le détail n'apporte rien à l'analyse

3. **Produis la version anonymisée**, en marquant entre crochets chaque substitution : `[PSEUDO: Karim → "le responsable médias sociaux"]`.

4. **Rapport final** :
   - X éléments substitués
   - Y éléments supprimés
   - Z éléments à arbitrer par l'étudiant (cas limites)
   - Risque résiduel de ré-identification : faible / moyen / élevé

Rappel : la table de correspondance pseudonymes ↔ noms réels ne doit JAMAIS figurer dans un document du mémoire ni dans cette conversation. L'étudiant la conserve séparément.
