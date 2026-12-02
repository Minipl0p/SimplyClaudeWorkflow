---
name: code
description: Session de code d'un ticket - on code, l'utilisateur teste, on corrige, on explique ; clôt le chantier à la fin.
disable-model-invocation: true
argument-hint: [numéro du ticket, ex. 02.1]
---

But : un ticket fait et compris par l'utilisateur. Après `/code`, la session est un échange libre jusqu'à ce que le test passe. Formats : `~/.claude/simplyworkflow/formats.md`.

## Entrée
- Chantier : celui de la ligne `~` de la TODO (plusieurs → demande). Lis son `map.md`, surtout `Reprise` et `Décisions`.
- Ticket : celui en argument, sinon le premier `code` ou `action` de la frontière. Annonce son numéro et son titre. Lis-le, ainsi que son parent.
- C'est un `morceau`, ou il ne se comprend pas d'une seule lecture → dis « lance `/archi <n°>` ». Fin.
- Une décision manque → pose-la, note-la dans `Décisions`, continue.

## Boucle
1. **Lire** le code concerné. Vérifie dans sa source toute API pas encore utilisée dans le projet.
2. **Coder** selon les `Droits` du CLAUDE.md (écrire directement, écrire dans le dossier à copier en disant quels fichiers extraire ou ajouter, ou donner les instructions). Skill `ponytail:ponytail` disponible → charge-le et applique-le. Sinon, le plus petit changement complet :
   - réutilise ce qui existe dans le projet, puis la bibliothèque standard, puis une dépendance déjà là ;
   - aucune abstraction, option ou code « pour plus tard » que le ticket ne demande pas ;
   - va au bout : chaque appelant, test ou fichier que le changement touche ;
   - commentaire seulement pour le pourquoi que le code ne montre pas ;
   - logique non triviale (branche, boucle, analyse) → un petit test, si le projet sait en lancer.
   Ticket `action` : guide l'utilisateur pas à pas, une étape vérifiable à la fois.
3. **Expliquer** : le principe, puis le déroulé sur un exemple concret. Détaille ce qui est nouveau pour l'utilisateur, une ligne pour le reste.
4. **Vérifier** : dis comment compiler et tester (section `Projet` du CLAUDE.md). Lance-le toi-même si les droits le permettent, sinon attends son retour.
5. **Ça ne marche pas** : lis l'erreur ou le symptôme, trouve la cause avant de corriger, recommence en 4.
6. **Hors sujet** : un bug sans rapport → ligne à la fin de `BUGS` dans la TODO ; du travail en plus pour ce chantier → nouveau ticket ou `Flou`. Dis-le en une ligne et reste sur le ticket.

Fini quand : le test du ticket passe, constaté par toi ou confirmé par l'utilisateur. S'il n'a pas pu tester, le ticket reste `en cours` et la Reprise le dit.

## Sortie
- Ticket `fait`, avec dans `Résultat` : ce qui a été fait, les fichiers touchés, les faits utiles pour la suite. Parents dont tous les enfants sont faits → `fait`.
- TODO : compteur de la ligne à jour.
- Reprise de `map.md` : où on en est, la prochaine commande.
- **Chantier pas fini** : propose le ticket suivant de la frontière (`/code <n°>` ou `/archi <n°>`), avec `/clear` avant si la session est longue.
- **Chantier fini** :
  1. Lance le relecteur nommé dans le CLAUDE.md (défaut : agent `relecteur`), avec le dossier du chantier. Montre ses remarques ; corrige celles que l'utilisateur retient.
  2. Propose le message de commit (ou de changelist) au format du CLAUDE.md, en respectant la règle des traces.
  3. TODO : la ligne passe `x`.
  4. Termine par : « `/clear` puis `/doc <nom>` ».
