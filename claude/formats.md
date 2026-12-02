# Formats des fichiers de travail

Source unique : tous les skills SimplyClaudeWorkflow lisent et écrivent ces fichiers selon ce document.
Tout vit dans `.work/` à la racine du dossier de travail.

## `.work/todo.txt` — la carte de l'utilisateur

Texte brut, indenté par tabulations. L'utilisateur l'édite à la main à tout moment : relis-le à chaque session.

```
À FAIRE
	~ EOS : filet, propriétaire changé    > eos-filet    3/7
	- Ban / Unban
		- fichier global des bannis
	- Sauvegardes automatiques et Quitter

BUGS
	- la touche inventaire ne ferme pas
```

- Deux sections seulement : `À FAIRE` et `BUGS`.
- Premier caractère de la ligne (après l'indentation) : `-` à faire, `~` en cours, `x` fait.
- Une tabulation de plus = sous-partie de la ligne au-dessus.
- `> nom` : lien vers le ticket `.work/tickets/<nom>/`. Une ligne se repère par ce nom (ou par son texte s'il n'y en a pas), jamais par sa position.
- `3/7` : tickets `code` et `action` faits / total du chantier, tenu à jour par /code.
- Écriture : une modification ciblée par ligne (marqueur, lien, compteur). Ajout d'une ligne : à la fin de sa section. Seul /todo réordonne, et il garde chaque ligne mot pour mot.

## `.work/tickets/<nom>/` — un chantier par ligne de TODO

Lu par l'IA seulement. Un dossier par ligne ouverte avec /open.

```
.work/tickets/eos-filet/
	map.md
	01-detecter-changement.md
	02-depart-invites.md
	02.1-rpc-depart.md
	02.2-message-ecran.md
```

### `map.md` — l'index du chantier (≤ 60 lignes)

Chargé une fois par session. Ne liste pas les tickets : on les trouve en parcourant le dossier.

```markdown
# <Ligne de la TODO>

## Destination
<à quoi on reconnaît que c'est fini, 1-2 lignes>

## Notes
<skills à consulter, contraintes propres au chantier>

## Reprise
<où on en est et la prochaine session à lancer, ≤ 5 lignes, réécrite à chaque fin de session>

## Décisions
- <décision en une ligne> (<date>)
- [02 Départ des invités](02-depart-invites.md) : <résumé de la réponse>

## Flou
<ce qu'on voit venir sans pouvoir encore le formuler en ticket>

## Hors périmètre
- <travail écarté> : <pourquoi>
```

Une décision vit à un seul endroit : prise en session → une ligne dans `Décisions` ; issue d'un ticket `décision` → sa réponse dans le ticket, un résumé et un lien ici.

### `NN-nom.md` — un ticket

Numérotation hiérarchique : les enfants de `02` sont `02.1`, `02.2`… sans limite de profondeur.

```markdown
Type: morceau | décision | recherche | code | action
Statut: à faire | en cours | fait
Parent: 02
Bloqué par: 01, 02.1

## Quoi
<la question à trancher, ou ce que le ticket livre>

## Test
<comment vérifier que c'est fini>

## Résultat
<ajouté à la fin : la réponse, ou ce qui a été fait, les fichiers touchés, les faits utiles pour la suite>
```

Types, et la session qui les traite :
- `morceau` : trop gros pour être codé d'un coup → /archi le découpe en enfants.
- `décision` : une question d'architecture à trancher avec l'utilisateur → /archi.
- `recherche` : un fait à trouver (doc, API, code du moteur) → un sous-agent, sans l'utilisateur.
- `code` : un changement qu'on code et comprend d'un coup, testable seul → /code.
- `action` : ce que seul l'utilisateur peut faire (éditeur, outil de versions) → /code le guide pas à pas.

Règles :
- **Prenable** : `à faire`, et chaque ticket de `Bloqué par` est `fait`. La **frontière** = les tickets prenables ; le plus petit numéro passe d'abord.
- Un parent passe `fait` quand tous ses enfants sont `fait`.
- **Fin de chantier** : tous les tickets `fait`.

## `.work/doc-style.md` — le guide de style de la doc

Écrit par `/doc style`, lu par chaque `/doc`.

```markdown
## Public
<qui lit, ce qu'il sait déjà, ce qu'il cherche>

## Où et comment publier
<dossier de préparation, destination finale, qui publie, en-tête éventuel>

## Format
<structure type d'une note, longueur, titres, frontmatter, liens>

## Ton
<registre, personne, ce qu'on évite>

## Modèles
- <chemin d'une note existante à imiter>
```
