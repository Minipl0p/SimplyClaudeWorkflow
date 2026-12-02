---
name: doc
description: Session de doc - `/doc style` définit le style et le public ; `/doc <chantier>` ou `/doc <sujet>` écrit une doc dans ce style.
disable-model-invocation: true
argument-hint: [style | nom du chantier | sujet]
---

**Mode Ponytail désactivé pendant cette session** (y compris sa ligne de fin « ce que j'ai sauté »).

But : une doc que son public comprend sans aide, écrite comme les notes existantes. Formats : `~/.claude/simplyworkflow/formats.md`.

Argument `style`, ou `.work/doc-style.md` absent → **Style**. Sinon → **Écriture**.

## Style
1. Lis 2 à 3 notes existantes à l'endroit de la doc (section `Emplacements` du CLAUDE.md), et celles que l'utilisateur désigne.
2. Questions en une série numérotée, chacune avec ta recommandation tirée de ces notes : le ou les publics, ce qu'ils savent et cherchent, où et comment publier, le format type, le ton.
3. Montre `.work/doc-style.md`, attends l'accord, écris-le.
Fini quand : chaque section du format est remplie et au moins une note modèle est citée.

## Écriture
### Entrée
- Lis `.work/doc-style.md` et les notes modèles qu'il cite.
- Chantier nommé (`.work/tickets/<nom>/`) : lis `map.md` et les `Résultat` des tickets, puis le code des fichiers qu'ils citent. Sinon : le sujet donné, et le code qu'il désigne.
- Cherche les notes existantes sur le même sujet : on complète une note plutôt que d'en créer une seconde.

### Boucle
1. Propose en une série : le public visé parmi ceux du style, ce que le lecteur doit retenir, le plan (titres seulement), nouvelle note ou note existante à compléter. Chaque question avec ta recommandation.
2. Écris à l'endroit prévu par le CLAUDE.md, au format et au ton du style, en respectant la règle des traces. Publication par l'utilisateur → indique en tête où publier, sous la forme prévue par le style.
3. L'utilisateur relit, tu corriges.

Fini quand : chaque décision de `map.md` qui concerne le public est expliquée ou volontairement écartée, et l'utilisateur valide.

### Sortie
- Chantier : ajoute une ligne `Doc : <chemin>` dans `Notes` de `map.md`.
- Publication par l'utilisateur → dis-lui quoi publier et où.
