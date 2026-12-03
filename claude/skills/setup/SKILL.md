---
name: setup
description: Prépare le dossier courant pour SimplyClaudeWorkflow (CLAUDE.md, règles deny, .work/). Une fois par dossier, ou pour changer sa config.
disable-model-invocation: true
---

**Mode Ponytail désactivé pendant cette session** (y compris sa ligne de fin « ce que j'ai sauté »).

But : qu'une session lancée depuis ce dossier sache où est tout et ce qu'elle a le droit de faire, sans rien demander.
Formats des fichiers de travail : `~/.claude/simplyworkflow/formats.md`.

## 1. Explorer (lecture seule, sans rien demander)
- Déjà configuré (CLAUDE.md avec une section `## Méthode` SimplyClaudeWorkflow) → **mode mise à jour** : montre la config actuelle, demande ce qui change, pose seulement les questions concernées.
- Versions : `.git` (remote, hébergeur, public ou privé si `gh` le dit), `.p4config` ou variable `P4CONFIG`, autre.
- Projet : `*.uproject`, `package.json`, `CMakeLists.txt`, `Cargo.toml`, `pyproject.toml`, scripts, README → commandes de compilation et de test probables, skills du domaine installés qui s'y rapportent.
- Existant : `docs/`, notes `*.md`, CLAUDE.md, `.claude/settings.json`.

## 2. Questionner
Une question à la fois, chacune avec ta réponse recommandée, formulée pour que « oui » l'accepte. Saute celles que l'exploration a tranchées et dis-le en une ligne.
1. **Code** : où est-il ? → le dossier courant.
2. **Droits sur le code** : écrire directement | écrire dans un dossier à copier | lecture seule (Claude dit quoi faire). → écrire directement.
3. **Versions** : commandes permises : aucune | lecture | tout sauf publier (push, submit) | tout. → git : tout sauf push ; autre outil : aucune.
4. **Traces** : l'IA peut-elle être mentionnée dans le code, les commits, la doc ? → oui.
5. **Doc** : où va-t-elle, qui publie ? → `docs/`, Claude écrit directement.
6. **`.work/` versionné ?** → non si le dépôt est partagé ou public, oui s'il est perso.
7. **Projet** : compiler, tester, relecteur de fin de chantier (défaut : agent `relecteur`), format des commits, skills du domaine. Présente ce que tu as trouvé en un seul bloc ; l'utilisateur corrige.

## 3. Récapituler
Montre le CLAUDE.md et les règles deny que tu vas écrire. Attends l'accord.

## 4. Écrire
- **`CLAUDE.md`** du dossier, d'après le modèle ci-dessous. S'il existe : remplace seulement la section `## Méthode` et les suivantes du modèle, garde tout le reste.
- **`.claude/settings.json`** : fusionne, garde chaque règle existante.
  - code hors du dossier → `permissions.additionalDirectories: ["<chemin>"]`
  - code en lecture seule ou dossier à copier → `deny` : `Edit(//<chemin>/**)`, `Write(//<chemin>/**)`, `NotebookEdit(//<chemin>/**)`
  - doc publiée ailleurs par l'utilisateur → mêmes `deny` sur cette destination
  - outil de versions interdit → `deny` : `Bash(<outil>)`, `Bash(<outil> *)`, `PowerShell(<outil>)`, `PowerShell(<outil> *)`
  - outil en lecture seule ou sans publication → `deny` sur ses commandes d'écriture ou de publication (git : `push` ; p4 : `submit`, `edit`, `add`, `delete`…), sous les deux formes Bash et PowerShell
  - Chemins Windows : forme `//C:/chemin/**`.
- **`.work/todo.txt`** (sections `À FAIRE` et `BUGS`) et **`.work/tickets/`**, s'ils n'existent pas.
- **Dossier de doc** (réponse 5) s'il n'existe pas et que Claude a le droit d'y écrire : toute doc des sessions de ce dossier y va.
- `.work/` non versionné → ajoute `.work/` au `.gitignore`.

Fini quand : chaque réponse est traduite dans le CLAUDE.md, et chaque droit restreint a sa règle deny.

## 5. Terminer
Propose : « Définir le style de doc maintenant ? Lance `/doc style`. » Puis : « Note tes tâches dans `.work/todo.txt`, puis `/todo`. »

## Modèle de CLAUDE.md
```markdown
# <Projet>

## Méthode
Ce dossier utilise SimplyClaudeWorkflow : sessions /todo, /open, /archi, /code, /doc.
Travail dans `.work/` ; formats : `~/.claude/simplyworkflow/formats.md`.

## Emplacements
- Code : <chemin>
- Doc : <chemin> ; publication : <Claude | l'utilisateur, vers …>

## Droits
- Code : <écrire directement | écrire dans <dossier>, l'utilisateur copie ; dire quels fichiers extraire ou ajouter | lecture seule : donner les instructions>
- Versions : <…>
- Traces : <libres | aucune mention de l'IA dans le code, les commentaires, les commits, la doc>
- Une règle deny bloque une action : ne pas contourner, dire ce que tu voulais faire.

## Projet
- Compiler : <…>
- Tester : <…>
- Relecture de fin de chantier : <agent>
- Commits : <format>
- Skills du domaine : <…>
```
