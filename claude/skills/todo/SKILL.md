---
name: todo
description: Session de tri de .work/todo.txt - réordonne, range les sous-parties, avec le minimum de questions.
disable-model-invocation: true
---

**Mode Ponytail désactivé pendant cette session** (y compris sa ligne de fin « ce que j'ai sauté »).

But : une TODO dans l'ordre où l'utilisateur veut travailler, avec des lignes de taille comparable. Format : `~/.claude/simplyworkflow/formats.md`.

## Entrée
Lis `.work/todo.txt`. Pour chaque ligne qui a un `> nom`, lis seulement la `Destination` et la `Reprise` de son `map.md`.

## Boucle
1. Repère ce qui demande l'utilisateur, et seulement ça :
   - ordre incertain entre deux lignes (dépendance, priorité) ;
   - ligne qui recouvre visiblement plusieurs tâches → proposer de la couper ;
   - lignes minuscules sur le même sujet → proposer de les regrouper en sous-parties ;
   - bug qui appartient à une tâche en cours → proposer de l'y rattacher.
   Ce qui se voit en surface suffit ; la vraie taille se découvre dans /open.
2. Pose ces questions en une seule série numérotée, chacune avec ta recommandation, formulée pour que « oui » l'accepte. Rien à demander → passe à 3.
3. Montre la TODO réordonnée en entier dans le chat. Attends l'accord.

## Sortie
Écris `.work/todo.txt`. Fini quand : chaque ligne d'avant est présente après, mot pour mot (marqueurs, liens et compteurs compris), sauf celles que l'utilisateur a accepté de couper ou de regrouper.
Termine par : « Réorganise à la main si besoin, puis `/open` sur la première ligne. »
