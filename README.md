# SimplyClaudeWorkflow

Une méthode de travail avec Claude Code, valable pour tout projet, inspirée des skills de [Matt Pocock](https://github.com/mattpocock/skills) mais plus légère.

L'idée : on part d'une to do liste écrite à la main, et on **zoome niveau par niveau** jusqu'à du code compris. Chaque niveau pose ses propres questions, laisse une trace écrite et ne charge que ce dont il a besoin.

- **Tu gardes la main** : l'IA questionne, recommande et explique ; les décisions d'architecture restent les tiennes.
- **Chaque `/commande` ouvre une session** : après l'avoir tapée, on échange librement jusqu'à ce que son objectif soit atteint. En sortant, elle écrit où on en est et donne la commande suivante.
- **Peu de tokens** : sessions courtes, `/clear` entre deux, la trace écrite suffit pour reprendre.
- **Rien d'actif par défaut** : la méthode ne s'applique qu'aux dossiers passés par `/setup`.

## Installation

```powershell
git clone https://github.com/Minipl0p/SimplyClaudeWorkflow.git
cd SimplyClaudeWorkflow
./install.ps1
```

Le script (Windows, PowerShell 7, sans droits admin) :
- relie chaque skill de `claude/skills/` dans `~/.claude/skills/` (jonctions : une modification du dépôt est prise en compte directement) ;
- relie `claude/` en `~/.claude/simplyworkflow/` (pour `formats.md`) ;
- copie les agents dans `~/.claude/agents/` (à relancer après une modification d'agent) ;
- sauvegarde dans `~/.claude/backups/` tout skill existant du même nom, ainsi que les anciens `next` et `pause`.

Il se relance sans risque. Relancer Claude Code ensuite.

## Le flux

```
.work/todo.txt (à la main) → /todo → /open → /archi → /code → /doc
```

| Session | Niveau | Ce qu'elle fait |
|---|---|---|
| `/setup` | dossier | Une fois par dossier. Demande où sont le code et la doc, les droits de Claude (écriture, outil de versions, traces), puis écrit `CLAUDE.md`, les règles `deny` de `.claude/settings.json` et `.work/`. |
| `/todo` | liste | Réordonne la TODO et range les sous-parties, avec le minimum de questions. |
| `/open` | ligne | Ouvre une ligne en chantier : destination, décisions structurantes, découpage macro en 3 à 6 morceaux. Ne descend jamais dans le détail. |
| `/archi` | morceau | Conception fine d'un morceau et découpage en tickets codables. Relançable sur un enfant trop gros : profondeur libre. |
| `/code` | ticket | On code (au plus simple), tu testes, on corrige, explication. Les bugs hors sujet partent dans la TODO. En fin de chantier : relecture par l'agent `relecteur` et message de commit. |
| `/doc` | chantier | `/doc style` une fois (public, format, ton, notes modèles), puis `/doc <chantier>` après chaque chantier fini. |

## Les fichiers de travail

Tout vit dans `.work/` à la racine du dossier de travail. Format complet : [`claude/formats.md`](claude/formats.md).

**`.work/todo.txt`** : la carte, à toi. Texte brut, indenté par tabulations, édité à la main quand tu veux.

```
À FAIRE
	~ EOS : filet, propriétaire changé    > eos-filet    3/7
	- Ban / Unban
		- fichier global des bannis

BUGS
	- la touche inventaire ne ferme pas
```

`-` à faire, `~` en cours, `x` fait ; une tabulation = sous-partie ; `> nom` = lien vers le ticket ; `3/7` = avancement.

**`.work/tickets/<nom>/`** : un chantier par ligne ouverte, lu par l'IA. `map.md` sert d'index (destination, reprise, décisions, flou, hors périmètre) et chaque ticket a son fichier (`01-…md`, `02.1-…md`) avec un type : `morceau`, `décision`, `recherche`, `code` ou `action`.

**`.work/doc-style.md`** : le guide de style de la doc.

## Cas particulier : code ailleurs, en lecture seule

`/setup` gère le cas où Claude doit travailler à côté du dépôt sans y laisser de trace : le dossier de travail est séparé, le dépôt est ajouté en `additionalDirectories`, et des règles `deny` bloquent l'écriture et les commandes de l'outil de versions. Le code est alors écrit dans un dossier à copier, ou donné en instructions.

## Contenu du dépôt

```
claude/
  formats.md          formats de todo.txt, des tickets, du guide de style
  skills/<session>/   un skill par session
  agents/relecteur.md relecture de fin de chantier
install.ps1
```

## À venir

- Config Neovim simple pour lire et déboguer le code.
- Terminal qui relie les sessions Claude et Neovim.
- Lecture des notes Markdown avec Obsidian.
