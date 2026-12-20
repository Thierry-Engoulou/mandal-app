# -*- coding: utf-8 -*-
"""Mathématiques 6ème — chapitres 5 et 6."""
from build6 import texte, figure, interactif, quiz, ecrire

SVG_CERCLE = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le vocabulaire du cercle, sur une seule figure</text>

<circle cx="170" cy="168" r="100" fill="#eff6ff" stroke="#2563eb" stroke-width="2"/>
<circle cx="170" cy="168" r="3.5" fill="#0f172a"/>
<text x="176" y="166" font-size="11" font-weight="700" fill="#0f172a">O</text>

<line x1="170" y1="168" x2="240" y2="97" stroke="#15803d" stroke-width="2"/>
<circle cx="240" cy="97" r="3.5" fill="#15803d"/>
<text x="246" y="94" font-size="10" font-weight="700" fill="#14532d">A</text>
<text x="196" y="122" font-size="10" font-weight="700" fill="#14532d">r</text>

<line x1="70" y1="168" x2="270" y2="168" stroke="#b91c1c" stroke-width="2"/>
<circle cx="70" cy="168" r="3.5" fill="#b91c1c"/>
<circle cx="270" cy="168" r="3.5" fill="#b91c1c"/>
<text x="56" y="164" font-size="10" font-weight="700" fill="#7f1d1d">M</text>
<text x="276" y="164" font-size="10" font-weight="700" fill="#7f1d1d">N</text>
<text x="118" y="186" font-size="10" font-weight="700" fill="#7f1d1d">diamètre</text>

<line x1="106" y1="245" x2="246" y2="214" stroke="#ca8a04" stroke-width="2"/>
<circle cx="106" cy="245" r="3.5" fill="#ca8a04"/>
<circle cx="246" cy="214" r="3.5" fill="#ca8a04"/>
<text x="92" y="258" font-size="10" font-weight="700" fill="#78350f">C</text>
<text x="252" y="212" font-size="10" font-weight="700" fill="#78350f">D</text>
<text x="156" y="244" font-size="10" font-weight="700" fill="#78350f">corde</text>

<path d="M 240 97 A 100 100 0 0 1 270 168" fill="none" stroke="#7c3aed" stroke-width="4"/>
<text x="286" y="130" font-size="10" font-weight="700" fill="#5b21b6">arc</text>

<rect x="300" y="46" width="250" height="110" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.2"/>
<text x="314" y="64" font-size="10" font-weight="700" fill="#0f172a">OÙ EST LE POINT ?</text>
<text x="314" y="84" font-size="9.5" fill="#334155">OM = r  →  M est SUR le cercle</text>
<text x="314" y="102" font-size="9.5" fill="#334155">OM &lt; r  →  M est À L&apos;INTÉRIEUR (dans le disque)</text>
<text x="314" y="120" font-size="9.5" fill="#334155">OM &gt; r  →  M est À L&apos;EXTÉRIEUR</text>
<text x="314" y="142" font-size="8.5" font-style="italic" fill="#64748b">Le cercle est la ligne ; le disque est la ligne et tout ce qu&apos;elle entoure.</text>

<rect x="300" y="168" width="250" height="60" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="314" y="186" font-size="10" font-weight="700" fill="#14532d">LES DEUX FORMULES</text>
<text x="314" y="204" font-size="10" fill="#166534">Périmètre du cercle : P = 2 × π × r</text>
<text x="314" y="220" font-size="10" fill="#166534">Aire du disque : S = π × r × r</text>

<rect x="300" y="240" width="250" height="76" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="314" y="258" font-size="10" font-weight="700" fill="#78350f">NE LES ÉCHANGE PAS</text>
<text x="314" y="276" font-size="9" fill="#92400e">Le périmètre est une LONGUEUR : en cm.</text>
<text x="314" y="292" font-size="9" fill="#92400e">L&apos;aire est une SURFACE : en cm².</text>
<text x="314" y="308" font-size="8.5" font-style="italic" fill="#475569">Un résultat en cm² pour un périmètre : la réponse est fausse avant même le calcul.</text>
</svg>'''

SVG_FRACTIONS = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 320" width="580" height="320">
<rect width="580" height="320" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Une fraction, c&apos;est un partage — et deux écritures peuvent dire la même part</text>

<rect x="40" y="46" width="200" height="40" fill="#ffffff" stroke="#334155" stroke-width="1.4"/>
<rect x="40" y="46" width="50" height="40" fill="#bfdbfe"/>
<line x1="90" y1="46" x2="90" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="140" y1="46" x2="140" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="190" y1="46" x2="190" y2="86" stroke="#334155" stroke-width="1"/>
<text x="140" y="106" text-anchor="middle" font-size="12" font-weight="700" fill="#1e3a8a">1/4</text>

<rect x="300" y="46" width="200" height="40" fill="#ffffff" stroke="#334155" stroke-width="1.4"/>
<rect x="300" y="46" width="50" height="40" fill="#bfdbfe"/>
<line x1="325" y1="46" x2="325" y2="86" stroke="#94a3b8" stroke-width="0.7"/>
<line x1="350" y1="46" x2="350" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="375" y1="46" x2="375" y2="86" stroke="#94a3b8" stroke-width="0.7"/>
<line x1="400" y1="46" x2="400" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="425" y1="46" x2="425" y2="86" stroke="#94a3b8" stroke-width="0.7"/>
<line x1="450" y1="46" x2="450" y2="86" stroke="#334155" stroke-width="1"/>
<line x1="475" y1="46" x2="475" y2="86" stroke="#94a3b8" stroke-width="0.7"/>
<text x="400" y="106" text-anchor="middle" font-size="12" font-weight="700" fill="#1e3a8a">2/8</text>

<text x="270" y="72" text-anchor="middle" font-size="18" font-weight="700" fill="#15803d">=</text>
<text x="290" y="130" text-anchor="middle" font-size="9.5" font-style="italic" fill="#64748b">Même part coloriée : on a seulement coupé chaque morceau en deux.</text>

<rect x="30" y="146" width="254" height="76" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="164" font-size="10" font-weight="700" fill="#1e3a8a">MULTIPLIER OU DIVISER EN HAUT ET EN BAS</text>
<text x="44" y="184" font-size="10" fill="#1e40af">(a × k) / (b × k) = a / b</text>
<text x="44" y="202" font-size="9.5" fill="#1e40af">1/4 = 2/8 = 3/12 = 25/100</text>
<text x="44" y="216" font-size="8.5" font-style="italic" fill="#475569">La valeur ne bouge pas. Seule l&apos;écriture change.</text>

<rect x="296" y="146" width="254" height="76" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.3"/>
<text x="310" y="164" font-size="10" font-weight="700" fill="#14532d">COMPARER À 1</text>
<text x="310" y="184" font-size="9.5" fill="#166534">a &lt; b  →  a/b &lt; 1   (3/5, moins d&apos;une part entière)</text>
<text x="310" y="200" font-size="9.5" fill="#166534">a = b  →  a/b = 1   (5/5, tout)</text>
<text x="310" y="216" font-size="9.5" fill="#166534">a &gt; b  →  a/b &gt; 1   (7/5, plus que tout)</text>

<rect x="30" y="236" width="520" height="76" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.3"/>
<text x="44" y="254" font-size="10" font-weight="700" fill="#7f1d1d">COMPARER DEUX FRACTIONS : LE PIÈGE DU DÉNOMINATEUR</text>
<text x="44" y="274" font-size="9.5" fill="#991b1b">Même dénominateur : le plus grand numérateur gagne.   3/7 &lt; 5/7</text>
<text x="44" y="292" font-size="9.5" fill="#991b1b">Même numérateur : le plus PETIT dénominateur gagne.   3/5 &gt; 3/8</text>
<text x="44" y="306" font-size="8.5" font-style="italic" fill="#475569">Plus on partage un gâteau, plus les parts rapetissent : 1/8 est plus petit que 1/5.</text>
</svg>'''


# ===================================================================== ch 5
ecrire(5, [

texte("Le cercle : vocabulaire et construction", """
Le cercle est la figure la plus régulière de toute la géométrie, et celle qui
revient le plus souvent dans la vie : une roue, une assiette, le bord d'un
puits.

### La définition

> Le **cercle de centre O et de rayon r**, noté **C(O ; r)**, est l'ensemble
> des points du plan situés à la distance **r** du point **O**.

Relis cette phrase : tous les points du cercle sont à la **même distance** du
centre. C'est exactement ce que fait ton compas — il garde un écartement
constant pendant que la mine tourne.

### Cercle ou disque ?

Voilà une distinction qu'on néglige et qui pourtant compte.

> Le **cercle** est la **ligne** seule.
> Le **disque** est la ligne **et tout ce qu'elle entoure**.

> Le disque de centre O et de rayon r est l'ensemble des points M tels que
> **OM ≤ r**.

Si l'on te demande l'aire, c'est toujours celle du **disque** : une ligne n'a
pas d'aire.

### Le vocabulaire

> **Rayon** — le segment qui joint le centre à un point du cercle. C'est aussi
> le nombre r.
> **Corde** — un segment qui joint deux points du cercle.
> **Diamètre** — une corde qui passe par le centre. C'est la plus longue de
> toutes, et **D = 2 × r**.
> **Arc** — une portion de cercle comprise entre deux points.

Entre deux points d'un cercle il y a toujours **deux arcs** : le petit et le
grand. Quand on dit « l'arc AB », il faut préciser lequel, ou que le contexte
le dise.

### Où se trouve un point ?

Pour un point M et un cercle C(O ; r), il n'y a que trois cas :

> **OM = r** — M est **sur** le cercle.
> **OM < r** — M est **à l'intérieur**, dans le disque.
> **OM > r** — M est **à l'extérieur**.

Il suffit donc de comparer une distance à un nombre. C'est tout.

### Construire

Au compas, rien de plus simple : écartement égal au rayon, pointe sur le
centre, et on tourne.

Mais attention au piège de l'énoncé : si l'on te donne le **diamètre**, il faut
le **diviser par deux** avant d'écarter le compas. « Trace un cercle de
diamètre 8 cm » veut dire : écartement de 4 cm.

---

### Exercice corrigé

*Soit un cercle C(O ; 5 cm).*
*1. Que vaut son diamètre ?*
*2. Les points A, B et C vérifient OA = 5 cm, OB = 3 cm, OC = 7 cm. Où se
trouve chacun ?*
*3. Peut-on tracer une corde de 12 cm dans ce cercle ?*

**Corrigé.**

**1.** D = 2 × r = 2 × 5 = **10 cm**.

**2.** *OA = 5 cm = r*, donc **A est sur le cercle**.
*OB = 3 cm < 5 cm*, donc **B est à l'intérieur** du cercle.
*OC = 7 cm > 5 cm*, donc **C est à l'extérieur**.

**3.** **Non.** La plus longue corde d'un cercle est son diamètre, qui vaut ici
10 cm. Aucune corde ne peut dépasser 10 cm, donc une corde de 12 cm est
impossible.

C'est le genre de question où l'on attend que tu dises *pourquoi*, pas
seulement *non*.
"""),

figure("Rayon, corde, diamètre, arc — et les deux formules", SVG_CERCLE),

interactif("Simulation : le vocabulaire du cercle", "cercle-vocabulaire",
 "Un cercle, un centre, et des points que tu places à la souris. La simulation "
 "affiche en direct la distance au centre et te dit si ton point est dedans, "
 "dessus ou dehors. Tu traces ensuite des segments entre tes points, et elle "
 "les nomme toute seule : rayon, corde, diamètre — en expliquant à chaque fois "
 "à quelle condition. Un volet final te fait chercher la corde la plus longue "
 "possible, et tu tombes forcément sur le diamètre."),

texte("Périmètre du cercle et aire du disque", """
Deux formules, et c'est tout le calcul du chapitre. Mais il faut savoir
laquelle sert à quoi.

### Le nombre π

Si tu mesures le tour d'une roue et que tu le divises par son diamètre, tu
trouves toujours le même nombre, quelle que soit la roue. Ce nombre s'appelle
**π**, et il vaut environ **3,14**.

C'est une découverte stupéfiante quand on y pense : le rapport entre le tour
d'un cercle et sa largeur ne dépend pas de la taille du cercle.

En 6ème, on prend **π ≈ 3,14**.

### Le périmètre

> **P = 2 × π × r** ou, ce qui revient au même, **P = π × D**

Le périmètre, c'est la longueur du tour. On l'appelle aussi la
**circonférence**. Il se mesure en **cm**, **m**, **km** — une longueur.

### L'aire du disque

> **S = π × r × r**

L'aire, c'est la surface couverte. Elle se mesure en **cm²**, **m²** — une
surface.

Attention : dans la formule de l'aire, c'est le **rayon** qui est multiplié par
lui-même, jamais le diamètre. Si l'énoncé donne le diamètre, divise d'abord.

### Comment ne jamais les confondre

Regarde l'**unité de la réponse**.

> On te demande une longueur de grillage pour entourer un bassin rond ? C'est
> un **périmètre**, la réponse sera en mètres.
> On te demande combien de peinture pour le fond du bassin ? C'est une
> **aire**, la réponse sera en mètres carrés.

Et à l'inverse : si tu trouves des cm² alors qu'on demandait un tour, tu t'es
trompé de formule, avant même d'avoir vérifié le calcul.

### Les unités d'aire

Dans le tableau des aires, **chaque case contient deux chiffres**, parce qu'on
passe d'une unité à la suivante en multipliant par 100 et non par 10.

> 1 m² = 100 dm² = 10 000 cm²

Et deux unités particulières, qu'on emploie pour les terrains :

> 1 **are** (a) = 100 m²
> 1 **hectare** (ha) = 100 ares = **10 000 m²**

Un hectare, c'est un carré de 100 mètres de côté. Retiens cette image.

---

### Exercice corrigé

*Un bassin circulaire a un diamètre de 6 m. On prend π ≈ 3,14.*
*1. Quelle longueur de margelle faut-il pour en faire le tour ?*
*2. Quelle surface le bassin occupe-t-il au sol ?*
*3. Ce bassin est au milieu d'un terrain de 1 hectare. Quelle part du terrain
occupe-t-il, en pourcentage approximatif ?*

**Corrigé.**

**1.** On demande un tour : c'est le **périmètre**.
P = π × D = 3,14 × 6 = **18,84 m**.
On pouvait aussi passer par le rayon : r = 3 m, et P = 2 × 3,14 × 3 = 18,84 m.

**2.** On demande une surface : c'est l'**aire du disque**. Il faut le rayon,
donc on divise le diamètre par deux : r = 3 m.
S = π × r × r = 3,14 × 3 × 3 = 3,14 × 9 = **28,26 m²**.

L'erreur à éviter était d'écrire 3,14 × 6 × 6, en prenant le diamètre : on
aurait trouvé 113,04 m², soit quatre fois trop.

**3.** 1 hectare = 10 000 m².
28,26 ÷ 10 000 = 0,002826, soit environ **0,28 %**.
Le bassin occupe donc moins d'un tiers de pour cent du terrain — autant dire
presque rien. C'est le genre de calcul qui donne une idée des ordres de
grandeur.
"""),

interactif("Simulation : périmètre ou aire ?", "perimetre-aire-disque",
 "Un disque dont tu fais varier le rayon avec un curseur. Deux compteurs "
 "suivent en direct le périmètre et l'aire, et deux dessins les montrent : le "
 "tour se déroule en un segment, la surface se remplit de petits carrés d'un "
 "centimètre. Tu vois alors ce qui surprend tout le monde — quand le rayon "
 "double, le périmètre double mais l'aire quadruple. Un atelier de problèmes "
 "te pose ensuite des questions concrètes, grillage ou peinture, et la "
 "simulation vérifie d'abord ton choix de formule, puis ton unité, puis ton "
 "calcul."),

quiz("Quiz du chapitre 5", [
 {"question": "Quelle est la différence entre un cercle et un disque ?",
  "choix": ["Aucune", "Le cercle est la ligne ; le disque est la ligne et tout ce qu'elle entoure", "Le disque est plus grand", "Le cercle a un centre, pas le disque"], "bonne": 1,
  "explication": "C'est pour cela qu'on parle de l'aire du DISQUE et jamais de l'aire du cercle : une ligne n'a pas d'aire."},
 {"question": "Quelle est la plus longue corde d'un cercle ?",
  "choix": ["Le rayon", "Le diamètre", "L'arc", "Cela dépend du cercle"], "bonne": 1,
  "explication": "Le diamètre est la corde qui passe par le centre, et c'est la plus longue de toutes. Dans un cercle de rayon 5 cm, aucune corde ne peut dépasser 10 cm."},
 {"question": "OM < r. Où se trouve le point M ?",
  "choix": ["Sur le cercle", "À l'intérieur, dans le disque", "À l'extérieur", "On ne peut pas savoir"], "bonne": 1,
  "explication": "Il n'y a que trois cas, et il suffit de comparer une distance à un nombre : égal pour être dessus, plus petit pour être dedans, plus grand pour être dehors."},
 {"question": "Formule du périmètre d'un cercle de rayon r :",
  "choix": ["π × r × r", "2 × π × r", "π × r / 2", "4 × π × r"], "bonne": 1,
  "explication": "Ou, ce qui revient au même, P = π × D. L'aire, elle, vaut π × r × r : c'est le rayon qui est multiplié par lui-même, jamais le diamètre."},
 {"question": "On te donne un diamètre de 6 m et on demande l'aire. Que fais-tu en premier ?",
  "choix": ["Je calcule 3,14 × 6 × 6", "Je divise par deux pour trouver le rayon : r = 3 m", "Je multiplie par deux", "J'utilise directement le diamètre"], "bonne": 1,
  "explication": "La formule de l'aire demande le rayon. Prendre le diamètre donne un résultat quatre fois trop grand — 113 m² au lieu de 28 m²."},
 {"question": "Comment savoir si un problème demande un périmètre ou une aire ?",
  "choix": ["Au hasard", "Par l'unité de la réponse : des mètres pour un tour, des mètres carrés pour une surface", "Par la taille des nombres", "Par la place de π"], "bonne": 1,
  "explication": "Du grillage pour entourer : périmètre, en mètres. De la peinture pour couvrir : aire, en mètres carrés. Trouver des cm² quand on demandait un tour, c'est s'être trompé de formule."},
 {"question": "Combien vaut un hectare ?",
  "choix": ["100 m²", "1 000 m²", "10 000 m²", "100 000 m²"], "bonne": 1,
  "explication": "Un hectare est un carré de 100 mètres de côté : 100 × 100 = 10 000 m². Et 1 are vaut 100 m²."},
 {"question": "Que vaut environ le nombre π ?",
  "choix": ["3,41", "3,14", "1,34", "3,04"], "bonne": 1,
  "explication": "C'est le rapport entre le tour d'un cercle et son diamètre, et il est le même pour tous les cercles du monde, quelle que soit leur taille."},
]),

])


# ===================================================================== ch 6
ecrire(6, [

texte("Comprendre, comparer et simplifier les fractions", """
Une fraction raconte un **partage**. Si tu coupes une galette en 4 parts égales
et que tu en prends 1, tu as pris **1/4** de la galette.

### L'écriture

> **a/b**, où **a** est le **numérateur** et **b** le **dénominateur**, avec
> **b ≠ 0**.

Les deux mots s'expliquent tout seuls :

> le **dénominateur** donne le **nom** de la part — des quarts, des
> huitièmes ;
> le **numérateur** **dénombre** : il dit combien on en prend.

Et le dénominateur ne peut pas être nul : partager en zéro parts n'a aucun
sens.

Tout entier naturel est une fraction : **7 = 7/1**.

### Des fractions égales

> On ne change pas la valeur d'une fraction en multipliant **ou** en divisant
> le numérateur **et** le dénominateur par un même nombre non nul.
>
> **(a × k) / (b × k) = a / b**

> 1/4 = 2/8 = 3/12 = 25/100

Sur un dessin, cela se voit : couper chaque quart en deux donne huit morceaux,
et il en faut deux pour faire le même quart. La part coloriée n'a pas bougé.

Le mot important est **et** : si tu multiplies seulement en haut, tu changes le
nombre.

### Simplifier

> **Simplifier** une fraction, c'est diviser le haut et le bas par un même
> nombre. Quand on ne peut plus, la fraction est **irréductible**.

> 18/24 = 9/12 = 3/4 — en divisant par 2, puis par 3.

On peut aussi y aller d'un coup en divisant par 6. Les deux chemins mènent au
même endroit ; le plus court demande de repérer le plus grand diviseur commun,
ce que tu feras en 5ème.

### Comparer à 1

C'est le premier réflexe, et il évite bien des erreurs.

> **a < b** → la fraction est **plus petite que 1** : 3/5.
> **a = b** → elle **vaut 1** : 5/5.
> **a > b** → elle est **plus grande que 1** : 7/5.

Ainsi, sans aucun calcul, tu sais que 3/5 < 7/5 : la première est en dessous de
1, la seconde au-dessus.

### Comparer deux fractions

Deux cas simples, et il faut se méfier du second.

> **Même dénominateur** : la plus grande est celle qui a le **plus grand
> numérateur**. 3/7 < 5/7.
>
> **Même numérateur** : la plus grande est celle qui a le **plus petit
> dénominateur**. 3/5 > 3/8.

Le second surprend, et pourtant c'est du bon sens : plus tu partages un gâteau,
plus les parts sont petites. Un huitième est moins qu'un cinquième.

Et si ni l'un ni l'autre n'est commun ? On **réduit au même dénominateur** :

> 2/3 et 3/4 → 8/12 et 9/12. Donc 2/3 < 3/4.

### Les fractions décimales

> Une **fraction décimale** a pour dénominateur 10, 100, 1000…

Elles font le pont avec le chapitre précédent :

> 4,15 = 415/100 et 2,35 = 235/100

Tout nombre décimal peut s'écrire ainsi. Il suffit de compter les chiffres
après la virgule pour savoir combien de zéros mettre au dénominateur.

---

### Exercice corrigé

*1. Simplifie : 18/24, 35/42, 100/250.*
*2. Compare sans calculer : 4/9 et 7/9 ; 5/6 et 5/11 ; 3/8 et 1.*
*3. Écris 0,375 sous forme de fraction, puis simplifie.*

**Corrigé.**

**1.** *18/24* : on divise par 6 → **3/4**. Irréductible, car 3 et 4 n'ont pas
de diviseur commun autre que 1.
*35/42* : on divise par 7 → **5/6**.
*100/250* : on divise par 50 → **2/5**. On pouvait aussi diviser par 10 puis par
5 : 10/25, puis 2/5.

**2.** *4/9 < 7/9* — même dénominateur, le plus grand numérateur l'emporte.
*5/6 > 5/11* — même numérateur, le plus **petit** dénominateur l'emporte : des
sixièmes sont plus gros que des onzièmes.
*3/8 < 1* — le numérateur est plus petit que le dénominateur.

**3.** 0,375 a trois chiffres après la virgule, donc le dénominateur est 1000 :
**375/1000**.
On simplifie par 125 : **3/8**. Ou par étapes : par 5 → 75/200, encore par 5 →
15/40, encore par 5 → 3/8.
"""),

figure("Fractions égales, comparaison à 1, et le piège du dénominateur", SVG_FRACTIONS),

interactif("Simulation : des parts qui changent de nom", "fractions-comparer",
 "Une barre que tu découpes en autant de parts que tu veux, et une part "
 "coloriée. Quand tu redécoupes, la simulation montre la fraction changer "
 "d'écriture sans que la part bouge — 1/4 devient 2/8 sous tes yeux. Un second "
 "volet affiche deux barres côte à côte pour comparer : tu vois d'un coup "
 "pourquoi 1/8 est plus petit que 1/5, et le réflexe du dénominateur se prend "
 "tout seul. Quatorze comparaisons, dont six à même numérateur — ce sont celles "
 "qu'on rate."),

texte("Calculer avec les fractions", """
Les quatre opérations sur les fractions, en 6ème, se limitent à l'essentiel. Et
chacune a sa règle, qui ne ressemble pas aux autres : c'est ce qui rend ce
chapitre piégeux.

### Addition et soustraction : il faut le même dénominateur

> **a/c + b/c = (a + b)/c** et **a/c − b/c = (a − b)/c**

**On additionne les numérateurs, et on garde le dénominateur.**

> 2/7 + 3/7 = 5/7

Pourquoi garder le dénominateur ? Parce que deux septièmes plus trois septièmes
font cinq septièmes, comme deux mangues plus trois mangues font cinq mangues.
Le dénominateur est le nom de la part, il ne s'additionne pas.

> **L'erreur à ne jamais commettre : 2/7 + 3/7 = 5/14.** Si tu ajoutes les
> dénominateurs, tu changes la taille des parts en cours de route.

Et si les dénominateurs **diffèrent**, il faut d'abord les rendre égaux :

> 1/2 + 1/3 → 3/6 + 2/6 = 5/6

### Multiplication : tout droit

> **(a/b) × (c/d) = (a × c) / (b × d)**

On multiplie les numérateurs entre eux, les dénominateurs entre eux. C'est la
seule opération où l'on travaille « en ligne ».

> (2/3) × (4/5) = 8/15

Et pour un entier : **a × (c/d) = (a × c)/d**, puisque l'entier a vaut a/1.

> 3 × (2/7) = 6/7

### Division : on retourne et on multiplie

> **Diviser par une fraction revient à multiplier par son inverse.**
>
> **(a/b) ÷ (c/d) = (a/b) × (d/c)**

L'**inverse** de c/d est d/c : on retourne la fraction.

> (2/3) ÷ (4/5) = (2/3) × (5/4) = 10/12 = 5/6

### Simplifier à la fin — ou avant

Un résultat se donne toujours sous forme irréductible. Et il est souvent plus
facile de simplifier **avant** de multiplier :

> (4/9) × (3/8) : plutôt que de calculer 12/72, on remarque que 4 et 8 se
> divisent par 4, et que 3 et 9 se divisent par 3. Il reste (1/3) × (1/2) = 1/6.

Même résultat, et des nombres bien plus petits.

---

### Exercice corrigé

*1. Calcule : 3/8 + 2/8 ; 5/6 − 1/6 ; 1/4 + 1/3.*
*2. Calcule et simplifie : (3/5) × (10/9).*
*3. Calcule : (7/4) ÷ (7/2).*
*4. Un élève écrit 1/2 + 1/2 = 2/4. Explique-lui son erreur.*

**Corrigé.**

**1.** *3/8 + 2/8 = 5/8* — même dénominateur, on additionne les numérateurs.
*5/6 − 1/6 = 4/6 = 2/3* — on simplifie le résultat.
*1/4 + 1/3* — dénominateurs différents. On réduit au même : 3/12 + 4/12 =
**7/12**.

**2.** On simplifie avant : 3 et 9 se divisent par 3 ; 10 et 5 se divisent par
5. Il reste (1/1) × (2/3) = **2/3**.
En calculant tout droit on aurait eu 30/45, qu'il aurait fallu simplifier par
15 pour retrouver 2/3. Même réponse, plus de travail.

**3.** On retourne la seconde : (7/4) × (2/7) = 14/28 = **1/2**.
En simplifiant avant : les deux 7 s'en vont, il reste (1/4) × (2/1) = 2/4 =
1/2.

**4.** Son résultat vaut moins que ce qu'il a additionné, ce qui est déjà
suspect : une moitié plus une moitié ne peut pas faire un demi.
Son erreur est d'avoir additionné les dénominateurs. Le dénominateur donne le
**nom** de la part — des demis — et ce nom ne change pas quand on compte des
parts. Un demi plus un demi font deux demis, c'est-à-dire **2/2 = 1**. Ce qui
est bien ce que dit le bon sens : deux moitiés font un entier.
"""),

interactif("Simulation : additionner sans se tromper de parts", "fractions-operations",
 "Deux fractions représentées par des barres coloriées. Quand tu additionnes, "
 "la simulation essaie d'abord d'empiler les parts et te montre qu'elles ne "
 "s'emboîtent pas tant que les dénominateurs diffèrent — puis elle redécoupe "
 "les deux barres au même dénominateur, et l'addition devient évidente. Si tu "
 "additionnes les dénominateurs, elle dessine le résultat que tu obtiendrais "
 "et le compare au vrai : voir 1/2 + 1/2 donner moins qu'une moitié suffit "
 "pour ne plus jamais recommencer. Multiplication et division ont leur propre "
 "atelier, avec la simplification avant calcul."),

quiz("Quiz du chapitre 6", [
 {"question": "Combien font 2/7 + 3/7 ?",
  "choix": ["5/14", "5/7", "6/7", "5/49"], "bonne": 1,
  "explication": "On additionne les numérateurs et on garde le dénominateur. Deux septièmes plus trois septièmes font cinq septièmes, comme deux mangues plus trois mangues font cinq mangues."},
 {"question": "Quelle fraction est la plus grande : 3/5 ou 3/8 ?",
  "choix": ["3/8", "3/5", "Elles sont égales", "On ne peut pas comparer"], "bonne": 1,
  "explication": "Même numérateur : c'est le PLUS PETIT dénominateur qui l'emporte. Plus on partage un gâteau, plus les parts rapetissent."},
 {"question": "Pourquoi 1/4 et 2/8 sont-elles égales ?",
  "choix": ["Par hasard", "Parce qu'on a multiplié le numérateur ET le dénominateur par 2", "Parce que 1 + 4 = 2 + 8 − 5", "Elles ne sont pas égales"], "bonne": 1,
  "explication": "Couper chaque quart en deux donne huit morceaux, et il en faut deux pour faire le même quart. La part coloriée n'a pas bougé, seule l'écriture a changé."},
 {"question": "Comment divise-t-on par une fraction ?",
  "choix": ["On divise les numérateurs entre eux", "On multiplie par son inverse, c'est-à-dire la fraction retournée", "On additionne les dénominateurs", "On ne peut pas"], "bonne": 1,
  "explication": "(a/b) ÷ (c/d) = (a/b) × (d/c). L'inverse de c/d est d/c : on retourne la fraction."},
 {"question": "Que vaut (2/3) × (4/5) ?",
  "choix": ["6/8", "8/15", "8/8", "2/15"], "bonne": 1,
  "explication": "Pour la multiplication seulement, on travaille en ligne : numérateurs entre eux, dénominateurs entre eux. C'est la seule opération qui fonctionne ainsi."},
 {"question": "Pourquoi le dénominateur ne peut-il pas être nul ?",
  "choix": ["Par convention", "Parce que partager en zéro parts n'a aucun sens", "Parce que zéro est pair", "Il peut l'être"], "bonne": 1,
  "explication": "Le dénominateur dit en combien de parts on partage. Zéro part ne veut rien dire, et c'est pourquoi on ne divise jamais par zéro."},
 {"question": "Comment écrit-on 0,375 en fraction ?",
  "choix": ["375/10", "375/1000, qui se simplifie en 3/8", "0,375/1", "3/75"], "bonne": 1,
  "explication": "Trois chiffres après la virgule, donc trois zéros au dénominateur. Puis on simplifie par 125 — ou par 5 trois fois de suite."},
 {"question": "Une fraction est dite irréductible quand :",
  "choix": ["Son numérateur vaut 1", "On ne peut plus la simplifier", "Son dénominateur est premier", "Elle est plus petite que 1"], "bonne": 1,
  "explication": "C'est-à-dire quand le numérateur et le dénominateur n'ont plus aucun diviseur commun autre que 1. Un résultat se donne toujours sous cette forme."},
]),

])
