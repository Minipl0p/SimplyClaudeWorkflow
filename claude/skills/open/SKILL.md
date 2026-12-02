---
name: open
description: Session d'ouverture d'une ligne de la TODO - décisions structurantes et découpage macro en 3 à 6 morceaux.
disable-model-invocation: true
argument-hint: [texte ou nom de la ligne]
---

**Mode Ponytail désactivé pendant cette session** (y compris sa ligne de fin « ce que j'ai sauté »).

But : transformer une ligne de TODO en chantier, vu **de haut**. On ne descend jamais dans le détail d'un morceau : c'est le travail de /archi. Formats : `~/.claude/simplyworkflow/formats.md`.

## Entrée
- Ligne : celle nommée en argument, sinon la première `-` de `À FAIRE`. Annonce-la.
- Elle a déjà un `> nom` → le chantier existe : lis son `map.md` et dis « déjà ouvert, lance `/archi` ou `/code` ». Fin.
- Lis les sous-parties de la ligne dans la TODO : ce sont des indices de découpage.
- Les faits sur le code (ce qui existe, où, comment ça marche) : envoie un sous-agent Explore qui renvoie un résumé. Ne demande jamais à l'utilisateur ce que tu peux trouver.

## Boucle
1. **Petite ligne** (un seul changement évident, rien à décider) : un seul ticket `code`, pas de question, va à la Sortie.
2. **Destination et hors périmètre** : une série de questions numérotées, chacune avec ta recommandation.
3. **Décisions structurantes** : seulement celles qui changent la forme du découpage (quelle brique porte quoi, ce qui dépend de quoi). Une série, plus une deuxième au besoin. Ce qui ne touche qu'un morceau → note-le dans `Flou` ou en ticket `décision` sous ce morceau.
4. **Découpage** : propose 3 à 6 morceaux, chacun avec ce qu'il livre et ses `Bloqué par`. Chaque morceau livre quelque chose de vérifiable (une tranche verticale, pas une couche). Un morceau déjà assez petit pour être codé d'un coup devient directement un ticket `code`. Demande si la granularité va. Itère jusqu'à l'accord.

Fini quand : chaque partie de la destination est couverte par un morceau, et chaque décision structurante est soit prise, soit notée dans `Flou`.

## Sortie
- Crée `.work/tickets/<nom>/` : `map.md` (Destination, Notes, Reprise, Décisions, Flou, Hors périmètre) et un fichier par ticket.
- Tickets `recherche` créés : lance un sous-agent par ticket, qui écrit sa réponse dans `Résultat`.
- TODO : la ligne passe `~`, reçoit `> <nom>` et le compteur `0/<n>`.
- Reprise : « ouvert ; prochaine session : `/archi 01` » (ou `/code 01` si c'est un ticket `code`).
- Termine par cette commande, précédée de `/clear`.
