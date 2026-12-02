---
name: archi
description: Session de conception d'un morceau - tranche ses décisions et le découpe en tickets codables.
disable-model-invocation: true
argument-hint: [numéro du ticket, ex. 02]
---

**Mode Ponytail désactivé pendant cette session** (y compris sa ligne de fin « ce que j'ai sauté »).

But : un morceau conçu et découpé jusqu'à des tickets que /code fait d'un coup. Profondeur libre : un enfant encore trop gros reste un `morceau`, à repasser dans /archi. Formats : `~/.claude/simplyworkflow/formats.md`.

## Entrée
- Chantier : celui de la ligne `~` de la TODO (s'il y en a plusieurs, demande lequel). Lis son `map.md`.
- Ticket : celui en argument, sinon le premier `morceau` ou `décision` de la frontière. Annonce-le. Lis-le, ainsi que son parent.
- Lis le code concerné (sous-agent Explore si la zone est large). Vérifie dans sa source toute API pas encore utilisée dans le projet.

## Boucle
1. **Décisions du morceau** : questions en séries numérotées, chacune avec ta recommandation. Ne pose que celles qui bloquent CE morceau. Une notion d'architecture nouvelle pour l'utilisateur : explique-la en 2-3 phrases, avec les skills du domaine nommés dans le CLAUDE.md.
2. Une question qui remet en cause la structure du chantier (un autre morceau, la destination) → arrête-toi, dis-le, propose de corriger `map.md` et les tickets touchés.
3. **Découpage** en enfants (`02.1`, `02.2`…) : chacun dit le fichier touché et son test. Type `code` = un changement compris d'une seule lecture et testable seul ; sinon `morceau`. Ordre : celui qui permet de tester le plus tôt. Demande si la granularité va.

Fini quand : chaque décision du morceau est prise (ou devenue un ticket `décision` enfant), et chaque enfant a un type, un test et ses `Bloqué par`.

## Sortie
- Écris les enfants. Le morceau passe `en cours`. Un ticket `décision` traité passe `fait` avec sa réponse dans `Résultat`, et un résumé avec lien dans `Décisions` de `map.md`.
- `Flou` : retire ce qui est devenu un ticket.
- Tâche découverte hors du chantier → ajoute-la à la fin de `À FAIRE` dans la TODO et dis-le.
- TODO : mets à jour le compteur de la ligne.
- Reprise : où on en est, et la prochaine commande (`/code 02.1` ou `/archi 02.3`).
- Termine par cette commande, précédée de `/clear`.
