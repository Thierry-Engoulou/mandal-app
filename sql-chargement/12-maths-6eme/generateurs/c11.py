# -*- coding: utf-8 -*-
"""Mathématiques 6ème — chapitres 11 et 12."""
from build6 import texte, figure, interactif, quiz, ecrire

SVG_AXIALE = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 320" width="580" height="320">
<rect width="580" height="320" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La symétrie orthogonale : un pliage le long d&apos;un axe</text>

<line x1="290" y1="40" x2="290" y2="210" stroke="#b91c1c" stroke-width="2"/>
<text x="298" y="52" font-size="11" font-weight="700" fill="#7f1d1d">(d)</text>

<polygon points="170,80 240,70 210,150" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
<circle cx="170" cy="80" r="3.5" fill="#2563eb"/>
<circle cx="240" cy="70" r="3.5" fill="#2563eb"/>
<circle cx="210" cy="150" r="3.5" fill="#2563eb"/>
<text x="160" y="76" font-size="10" font-weight="700" fill="#1e3a8a">A</text>
<text x="244" y="66" font-size="10" font-weight="700" fill="#1e3a8a">B</text>
<text x="202" y="164" font-size="10" font-weight="700" fill="#1e3a8a">C</text>

<polygon points="410,80 340,70 370,150" fill="#dcfce7" stroke="#15803d" stroke-width="1.8"/>
<circle cx="410" cy="80" r="3.5" fill="#15803d"/>
<circle cx="340" cy="70" r="3.5" fill="#15803d"/>
<circle cx="370" cy="150" r="3.5" fill="#15803d"/>
<text x="416" y="76" font-size="10" font-weight="700" fill="#14532d">A&apos;</text>
<text x="326" y="66" font-size="10" font-weight="700" fill="#14532d">B&apos;</text>
<text x="376" y="164" font-size="10" font-weight="700" fill="#14532d">C&apos;</text>

<line x1="170" y1="80" x2="410" y2="80" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<line x1="240" y1="70" x2="340" y2="70" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<line x1="210" y1="150" x2="370" y2="150" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<rect x="290" y="80" width="9" height="9" fill="none" stroke="#b91c1c" stroke-width="1.2"/>
<rect x="290" y="150" width="9" height="9" fill="none" stroke="#b91c1c" stroke-width="1.2"/>

<text x="290" y="196" text-anchor="middle" font-size="10" font-weight="700" fill="#0f172a">(d) est la médiatrice de [AA&apos;], de [BB&apos;] et de [CC&apos;]</text>

<rect x="30" y="224" width="250" height="88" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.2"/>
<text x="44" y="242" font-size="10" font-weight="700" fill="#14532d">LES DEUX SYMÉTRIES, CÔTE À CÔTE</text>
<text x="44" y="260" font-size="9" fill="#166534">CENTRALE : demi-tour autour d&apos;un POINT</text>
<text x="44" y="274" font-size="9" fill="#166534">le sens de parcours est conservé</text>
<text x="44" y="292" font-size="9" fill="#166534">ORTHOGONALE : pliage le long d&apos;une DROITE</text>
<text x="44" y="306" font-size="9" fill="#166534">le sens de parcours est inversé</text>

<rect x="296" y="224" width="254" height="88" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.2"/>
<text x="310" y="242" font-size="10" font-weight="700" fill="#78350f">COMBIEN D&apos;AXES ?</text>
<text x="310" y="260" font-size="9" fill="#92400e">rectangle : 2   ·   losange : 2   ·   carré : 4</text>
<text x="310" y="274" font-size="9" fill="#92400e">triangle isocèle : 1   ·   équilatéral : 3</text>
<text x="310" y="288" font-size="9" fill="#92400e">cercle : une infinité</text>
<text x="310" y="304" font-size="8.5" font-style="italic" fill="#475569">Le parallélogramme quelconque, lui, n&apos;en a aucun.</text>
</svg>'''

SVG_QUADRI = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La famille des parallélogrammes</text>

<g stroke-width="1.8">
<polygon points="50,100 160,100 130,46 20,46" fill="#eff6ff" stroke="#2563eb"/>
<polygon points="200,100 310,100 310,46 200,46" fill="#f0fdf4" stroke="#15803d"/>
<polygon points="390,73 425,40 460,73 425,106" fill="#fef3c7" stroke="#ca8a04"/>
<polygon points="500,100 560,100 560,40 500,40" fill="#fae8ff" stroke="#7c3aed"/>
</g>
<text x="90" y="120" text-anchor="middle" font-size="10" font-weight="700" fill="#1e3a8a">parallélogramme</text>
<text x="255" y="120" text-anchor="middle" font-size="10" font-weight="700" fill="#14532d">rectangle</text>
<text x="425" y="124" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">losange</text>
<text x="530" y="120" text-anchor="middle" font-size="10" font-weight="700" fill="#5b21b6">carré</text>

<text x="90" y="136" text-anchor="middle" font-size="8" fill="#64748b">côtés opposés parallèles</text>
<text x="255" y="136" text-anchor="middle" font-size="8" fill="#64748b">+ 4 angles droits</text>
<text x="425" y="140" text-anchor="middle" font-size="8" fill="#64748b">+ 4 côtés égaux</text>
<text x="530" y="136" text-anchor="middle" font-size="8" fill="#64748b">les deux à la fois</text>

<path d="M 160 148 L 255 148 L 255 160" fill="none" stroke="#94a3b8" stroke-width="1"/>
<path d="M 425 148 L 530 148 L 530 160" fill="none" stroke="#94a3b8" stroke-width="1"/>
<path d="M 255 160 L 530 160" fill="none" stroke="#94a3b8" stroke-width="1"/>

<rect x="30" y="172" width="520" height="70" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.2"/>
<text x="44" y="190" font-size="10" font-weight="700" fill="#0f172a">LES DIAGONALES RACONTENT TOUT</text>
<text x="44" y="208" font-size="9" fill="#334155">parallélogramme : elles se coupent en leur MILIEU</text>
<text x="300" y="208" font-size="9" fill="#334155">rectangle : en plus, elles sont de MÊME LONGUEUR</text>
<text x="44" y="224" font-size="9" fill="#334155">losange : en plus, elles sont PERPENDICULAIRES</text>
<text x="300" y="224" font-size="9" fill="#334155">carré : milieu, même longueur ET perpendiculaires</text>
<text x="44" y="238" font-size="8.5" font-style="italic" fill="#64748b">Pour reconnaître un quadrilatère, regarde d&apos;abord ses diagonales : elles suffisent presque toujours.</text>

<rect x="30" y="254" width="520" height="68" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="272" font-size="10" font-weight="700" fill="#14532d">PÉRIMÈTRES ET AIRES</text>
<text x="44" y="290" font-size="9" fill="#166534">parallélogramme : P = 2(a + b)   ·   A = base × hauteur</text>
<text x="310" y="290" font-size="9" fill="#166534">rectangle : P = 2(L + l)   ·   A = L × l</text>
<text x="44" y="306" font-size="9" fill="#166534">losange : P = 4c   ·   A = (D × d) / 2</text>
<text x="310" y="306" font-size="9" fill="#166534">carré : P = 4c   ·   A = c × c</text>
<text x="44" y="318" font-size="8" font-style="italic" fill="#475569">Pour le parallélogramme, la hauteur n&apos;est pas le côté : c&apos;est la distance entre les deux bases.</text>
</svg>'''


# ===================================================================== ch 11
ecrire(11, [

texte("Le symétrique d'un point par rapport à une droite", """
Voici la seconde symétrie de l'année, et la plus familière : celle du
**miroir**.

### La définition

> **B est le symétrique de A par rapport à la droite (d)** si et seulement si
> **(d) est la médiatrice du segment [AB]**.

Tu reconnais la médiatrice du chapitre 4. Elle revient, et ce n'est pas un
hasard : la géométrie se construit par emboîtements.

Dire que (d) est la médiatrice de [AB], c'est dire deux choses :

> **(d) est perpendiculaire à (AB)** ;
> et **(d) passe par le milieu de [AB]**.

La droite (d) s'appelle l'**axe de symétrie**.

### L'image du pliage

Plie ta feuille le long de (d). Le point A vient se poser exactement sur B.
C'est pour cela qu'on parle de **symétrie axiale** ou de pliage.

Et c'est aussi l'image du miroir : (d) est le miroir, A est toi, B est ton
reflet.

### Les points invariants

> Si **M appartient à (d)**, alors le symétrique de M est **M lui-même**.

Cette fois, ce n'est pas un seul point qui ne bouge pas, mais **toute la
droite**. C'est la grande différence avec la symétrie centrale, où seul le
centre était invariant.

### Construire le symétrique

**À l'équerre et à la règle :**

> 1. Trace la perpendiculaire à (d) passant par A.
> 2. Elle coupe (d) en un point H.
> 3. Reporte la longueur AH de l'autre côté de H : tu obtiens A'.

**Au compas**, sans rien mesurer :

> 1. Pointe en un point de (d), trace un arc passant par A.
> 2. Recommence depuis un second point de (d).
> 3. Les deux arcs se recoupent de l'autre côté : c'est A'.

Cette seconde méthode marche parce que les points de (d) sont à égale distance
de A et de son symétrique — c'est la propriété de la médiatrice, encore elle.

---

### Exercice corrigé

*1. Le point M est sur la droite (d). Quel est son symétrique par rapport à
(d) ?*
*2. A' est le symétrique de A par rapport à (d), et la perpendiculaire coupe
(d) en H avec AH = 2,5 cm. Que vaut AA' ?*
*3. Quelle différence y a-t-il entre les points invariants de la symétrie
centrale et ceux de la symétrie orthogonale ?*

**Corrigé.**

**1.** C'est **M lui-même**. Tout point de l'axe est son propre symétrique :
dans le pliage, il reste sur la pliure.

**2.** H est le milieu de [AA'], donc HA = HA' = 2,5 cm, et
AA' = 2,5 + 2,5 = **5 cm**.

**3.** Dans la symétrie **centrale**, un **seul point** est invariant : le
centre. Dans la symétrie **orthogonale**, c'est **toute une droite** qui l'est :
l'axe. C'est la différence entre pivoter autour d'un clou et plier le long
d'une ligne.
"""),

figure("Le pliage, les deux symétries comparées, et les axes des figures", SVG_AXIALE),

interactif("Simulation : plier la feuille", "symetrie-orthogonale-pliage",
 "Une figure, un axe que tu inclines, et un curseur qui plie la feuille de 0 à "
 "180 degrés : tu vois la figure se rabattre et venir se poser sur son image. "
 "Les perpendiculaires à l'axe s'affichent avec leur petit carré et leur "
 "milieu, et tu vérifies que l'axe est bien la médiatrice de chaque segment. "
 "Un volet compare les deux symétries sur la même figure, côte à côte : "
 "l'une retourne la figure comme un gant, l'autre lui fait faire un demi-tour, "
 "et la différence de sens de parcours saute aux yeux."),

texte("Figures symétriques et axes de symétrie", """
Comme pour la symétrie centrale, on construit l'image d'une figure en
construisant l'image de ses points importants.

### Ce que la symétrie orthogonale conserve

> les **longueurs** — un segment devient un segment de même longueur ;
> les **mesures d'angles** ;
> l'**alignement** — trois points alignés restent alignés ;
> la **nature des figures** — un cercle devient un cercle de même rayon, un
> carré devient un carré ;
> les **aires** et les **périmètres**.

Autrement dit : la figure image est **superposable** à la figure de départ.

### Ce qui change

Le **sens de parcours** s'inverse. C'est l'effet miroir : lève la main droite
devant une glace, c'est la main gauche de ton reflet qui se lève.

Et c'est là toute la différence avec la symétrie centrale, qui conserve le sens.

Autre différence : le symétrique d'une droite par rapport à un **point** est
une droite **parallèle**. Par rapport à une **droite**, ce n'est en général pas
le cas — sauf si la droite de départ est parallèle ou perpendiculaire à l'axe.

### L'axe de symétrie d'une figure

> Une droite (d) est un **axe de symétrie** d'une figure si le symétrique de
> cette figure par rapport à (d) est **la figure elle-même**.

Autrement dit : si on plie le long de (d), les deux moitiés se superposent
exactement.

### Combien d'axes ?

C'est une question classique, et il faut savoir répondre sans hésiter.

> **rectangle** — 2 axes : les médiatrices des côtés. **Pas les diagonales**,
> contrairement à ce que tout le monde croit.
> **losange** — 2 axes : ses diagonales.
> **carré** — 4 axes : les deux médiatrices **et** les deux diagonales.
> **parallélogramme quelconque** — **aucun axe**. Il a un centre, mais pas
> d'axe.
> **triangle isocèle** — 1 axe : la médiatrice de la base.
> **triangle équilatéral** — 3 axes.
> **cercle** — une infinité : toute droite passant par le centre.

### Le piège du rectangle

Plie un rectangle le long d'une diagonale : les deux moitiés ne se superposent
pas. Essaie avec une feuille, tu verras tout de suite. Les coins ne tombent pas
l'un sur l'autre.

En revanche, dans un **carré**, les diagonales **sont** des axes — parce que les
quatre côtés sont égaux.

---

### Exercice corrigé

*1. Combien d'axes de symétrie possède un rectangle non carré ? Lesquels ?*
*2. Une figure a un centre de symétrie et deux axes. De quoi peut-il s'agir ?*
*3. Le symétrique d'un angle de 47° par rapport à une droite : combien
mesure-t-il ?*

**Corrigé.**

**1.** **Deux axes** : les médiatrices de ses côtés, c'est-à-dire les deux
droites qui le coupent en son milieu, l'une horizontalement, l'autre
verticalement.
Ses diagonales ne sont **pas** des axes : en pliant le long d'une diagonale,
les deux moitiés ne se superposent pas.

**2.** Un **rectangle** ou un **losange** : tous deux ont deux axes et un centre.
Le carré, lui, en a quatre. Le parallélogramme quelconque n'a qu'un centre.

**3.** **47°.** La symétrie orthogonale conserve les mesures d'angles. Seul le
sens de parcours s'inverse, et cela ne change rien à la mesure.
"""),

interactif("Simulation : compter les axes", "axes-de-symetrie",
 "Une figure et une droite que tu fais pivoter autour d'elle. La simulation "
 "plie la figure en direct le long de ta droite et superpose les deux moitiés "
 "en transparence : un voyant s'allume quand elles coïncident exactement. Tu "
 "fais le tour et tu comptes. Le rectangle est le cas à essayer absolument — "
 "tu plies le long d'une diagonale, tu vois les coins se manquer, et tu "
 "comprends en trois secondes pourquoi ce n'est pas un axe. Dix figures, du "
 "parallélogramme sans axe au cercle qui en a une infinité."),

quiz("Quiz du chapitre 11", [
 {"question": "B est le symétrique de A par rapport à (d). Que peut-on dire de (d) ?",
  "choix": ["Elle passe par A", "C'est la médiatrice de [AB]", "Elle est parallèle à (AB)", "Elle passe par le milieu de [AB] seulement"], "bonne": 1,
  "explication": "Donc (d) est perpendiculaire à (AB) ET passe par son milieu. C'est la médiatrice du chapitre 4 qui revient."},
 {"question": "Combien d'axes de symétrie possède un rectangle non carré ?",
  "choix": ["4", "2", "1", "Aucun"], "bonne": 1,
  "explication": "Les deux médiatrices de ses côtés. Ses diagonales ne sont PAS des axes : plie une feuille rectangulaire le long d'une diagonale, les coins ne tombent pas l'un sur l'autre."},
 {"question": "Dans une symétrie orthogonale, quels points ne bougent pas ?",
  "choix": ["Aucun", "Tous les points de l'axe", "Un seul point", "Les sommets"], "bonne": 1,
  "explication": "C'est la grande différence avec la symétrie centrale, où seul le centre est invariant. Ici, c'est toute une droite."},
 {"question": "Qu'est-ce qui distingue la symétrie centrale de la symétrie orthogonale ?",
  "choix": ["Rien", "La centrale conserve le sens de parcours, l'orthogonale l'inverse", "L'une conserve les longueurs, l'autre non", "L'une n'existe qu'en 6ème"], "bonne": 1,
  "explication": "C'est la différence entre faire un demi-tour et se regarder dans un miroir : lève la main droite devant une glace, c'est la gauche de ton reflet qui se lève."},
 {"question": "Combien d'axes de symétrie a un parallélogramme quelconque ?",
  "choix": ["2", "Aucun", "1", "4"], "bonne": 1,
  "explication": "Il a un centre de symétrie — le croisement de ses diagonales — mais aucun axe. Avoir un centre et avoir un axe sont deux choses différentes."},
 {"question": "Le symétrique d'un angle de 47° mesure :",
  "choix": ["43°", "47°", "133°", "94°"], "bonne": 1,
  "explication": "La symétrie conserve les mesures d'angles. Seul le sens de parcours s'inverse, et cela ne change pas la mesure."},
 {"question": "Combien d'axes de symétrie possède un cercle ?",
  "choix": ["1", "Une infinité : toute droite passant par le centre", "4", "Aucun"], "bonne": 1,
  "explication": "C'est la figure la plus symétrique qui soit : un centre de symétrie et une infinité d'axes."},
 {"question": "Comment construire le symétrique d'un point au compas, sans rien mesurer ?",
  "choix": ["C'est impossible", "Deux arcs tracés depuis deux points de l'axe se recoupent de l'autre côté", "On reporte la longueur au hasard", "On trace un cercle de centre A"], "bonne": 1,
  "explication": "Cela marche parce que les points de l'axe sont à égale distance de A et de son symétrique : c'est la propriété de la médiatrice."},
]),

])


# ===================================================================== ch 12
ecrire(12, [

texte("La famille des parallélogrammes", """
Quatre figures, et une seule famille. Comprendre comment elles s'emboîtent évite
d'apprendre quatre listes de propriétés.

### Le parallélogramme

> Un **parallélogramme** est un quadrilatère dont les **côtés opposés sont
> parallèles deux à deux**.

De cette seule définition découlent trois propriétés :

> ses **côtés opposés sont de même longueur** : AB = CD et AD = BC ;
> ses **diagonales se coupent en leur milieu** ;
> ses **angles opposés ont la même mesure**.

Et il possède un **centre de symétrie** : le point où ses diagonales se
croisent. C'est la figure du chapitre précédent.

### Le rectangle

> Un **rectangle** est un parallélogramme qui a **quatre angles droits**.

Il garde donc tout ce qu'a le parallélogramme, et il ajoute :

> ses **diagonales sont de même longueur**.

### Le losange

> Un **losange** est un parallélogramme qui a **quatre côtés de même longueur**.

Il garde tout, et il ajoute :

> ses **diagonales sont perpendiculaires**.

### Le carré

> Un **carré** est à la fois un rectangle **et** un losange.

Donc : quatre angles droits, quatre côtés égaux, et des diagonales qui sont à
la fois de même longueur **et** perpendiculaires, et qui se coupent en leur
milieu.

Le carré est le plus riche de la famille. Tout ce qui est vrai pour les trois
autres est vrai pour lui.

### Les diagonales racontent tout

Voilà le tableau à retenir, parce qu'il permet de reconnaître une figure sans
mesurer un seul côté.

> **se coupent en leur milieu** → parallélogramme
> **+ même longueur** → rectangle
> **+ perpendiculaires** → losange
> **+ les deux** → carré

C'est la méthode la plus rapide pour identifier un quadrilatère sur une figure,
et celle qu'on attend dans les démonstrations.

### Construire le quatrième sommet

On connaît A, B et C, et on veut D tel que ABCD soit un parallélogramme. Deux
méthodes :

> **Au compas** : pointe en C, écartement AB ; pointe en A, écartement BC. Les
> arcs se coupent en D.
> **Par le milieu** : on trace [AC], on en prend le milieu O, et D est le
> symétrique de B par rapport à O.

La seconde est plus élégante, et elle réutilise la symétrie centrale.

Attention à l'ordre des lettres : dans ABCD, les côtés sont [AB], [BC], [CD] et
[DA]. Les diagonales sont [AC] et [BD]. Si tu places D au mauvais endroit, tu
obtiens un quadrilatère croisé.

---

### Exercice corrigé

*1. Un quadrilatère a ses diagonales qui se coupent en leur milieu et sont
perpendiculaires. Qu'est-ce que c'est ?*
*2. Un losange peut-il avoir un angle droit ? Si oui, comment l'appelle-t-on ?*
*3. Dans un parallélogramme ABCD, l'angle en A mesure 65°. Que vaut l'angle
en C ? Et celui en B ?*

**Corrigé.**

**1.** « Se coupent en leur milieu » donne le parallélogramme.
« Perpendiculaires » ajoute le losange.
C'est donc un **losange**. Et si elles étaient en plus de même longueur, ce
serait un carré.

**2.** **Oui.** Un losange avec un angle droit a forcément ses quatre angles
droits — car les angles opposés sont égaux et les angles consécutifs sont
supplémentaires. C'est donc un **carré** : à la fois losange et rectangle.

**3.** L'angle en **C** est opposé à celui en A, donc il vaut **65°**.
Les angles **consécutifs** d'un parallélogramme sont supplémentaires — ils font
180° ensemble, car les côtés sont parallèles. Donc l'angle en **B** vaut
180 − 65 = **115°**. Et celui en D vaut également 115°.
Vérification : 65 + 115 + 65 + 115 = 360°, ce qui est bien la somme des angles
d'un quadrilatère.
"""),

figure("Les quatre quadrilatères, leurs diagonales et leurs formules", SVG_QUADRI),

interactif("Simulation : la famille des quadrilatères", "famille-parallelogrammes",
 "Un quadrilatère dont tu déplaces les quatre sommets. La simulation surveille "
 "en direct les côtés, les angles et surtout les diagonales, et affiche le nom "
 "de la figure dès qu'elle en mérite un — parallélogramme, puis rectangle, puis "
 "carré quand tu continues à l'ajuster. Un panneau montre les trois tests des "
 "diagonales qui s'allument un à un : milieu, même longueur, perpendiculaires. "
 "Un second atelier te donne trois sommets et te fait placer le quatrième, par "
 "le compas ou par la symétrie centrale, au choix."),

texte("Périmètres et aires des quadrilatères", """
Quatre figures, quatre couples de formules. La difficulté n'est pas de les
retenir, mais de ne pas confondre la **hauteur** avec un **côté**.

### Le parallélogramme

> **P = 2 × (a + b)** où a et b sont deux côtés consécutifs
> **A = base × hauteur**

Et voici le point délicat : la **hauteur** d'un parallélogramme n'est **pas**
le côté oblique. C'est la **distance entre la base et le côté opposé**,
mesurée perpendiculairement.

Si tu prends le côté oblique comme hauteur, tu trouves une aire trop grande.
C'est l'erreur n° 1 du chapitre.

### Le rectangle

> **P = 2 × (L + l)**
> **A = L × l**

Ici, pas de piège : la hauteur **est** un côté, puisque les angles sont droits.

### Le losange

> **P = 4 × c**
> **A = (D × d) / 2** où D et d sont les deux diagonales

La formule avec les diagonales est la plus commode. Mais puisqu'un losange est
un parallélogramme, la formule base × hauteur marche aussi — à condition
d'avoir la hauteur, ce qui est rarement le cas.

### Le carré

> **P = 4 × c**
> **A = c × c**

### Comment choisir sa formule

Regarde **ce que l'énoncé te donne**.

> Deux diagonales ? → formule du losange.
> Une base et une hauteur ? → base × hauteur.
> Longueur et largeur ? → rectangle.

Et vérifie toujours l'unité : une aire est en cm², un périmètre en cm.

---

### Exercice corrigé

*1. Un parallélogramme a une base de 8 cm, un côté oblique de 5 cm et une
hauteur de 4 cm. Calcule son périmètre et son aire.*
*2. Un losange a des diagonales de 6 cm et 8 cm. Quelle est son aire ?*
*3. Un carré et un rectangle ont le même périmètre, 24 cm. Le rectangle mesure
8 cm de long. Lequel a la plus grande aire ?*

**Corrigé.**

**1.** *Périmètre* : les côtés consécutifs sont 8 cm et 5 cm.
P = 2 × (8 + 5) = 2 × 13 = **26 cm**.
*Aire* : A = base × hauteur = 8 × 4 = **32 cm²**.
L'erreur à éviter était de calculer 8 × 5 = 40 cm², en prenant le côté oblique
pour la hauteur. Remarque que 5 cm, c'est plus que 4 cm : le côté oblique est
toujours plus long que la hauteur, sauf dans un rectangle où ils sont égaux.

**2.** A = (D × d) / 2 = (8 × 6) / 2 = 48 / 2 = **24 cm²**.

**3.** *Le carré* : P = 4c = 24, donc c = 6 cm, et A = 6 × 6 = **36 cm²**.
*Le rectangle* : P = 2 × (L + l) = 24, donc L + l = 12. Avec L = 8, on a
l = 4 cm, et A = 8 × 4 = **32 cm²**.
C'est donc le **carré** qui a la plus grande aire.

Ce résultat est général et vaut la peine d'être retenu : **à périmètre égal,
c'est le carré qui enferme la plus grande surface** parmi tous les rectangles.
C'est pour cela qu'un éleveur qui a cent mètres de grillage a intérêt à faire
un enclos carré.
"""),

interactif("Simulation : la hauteur n'est pas le côté", "aires-quadrilateres",
 "Un parallélogramme que tu déformes en poussant son sommet : la base ne bouge "
 "pas, la hauteur non plus, et l'aire reste constante pendant que le côté "
 "oblique s'allonge. C'est la manipulation qui règle définitivement la "
 "confusion entre hauteur et côté. La simulation montre à côté le rectangle de "
 "même aire, obtenu en découpant un triangle et en le reportant de l'autre "
 "côté. Un atelier de problèmes te fait ensuite choisir la bonne formule selon "
 "les données, et vérifie l'unité de ta réponse avant le calcul."),

quiz("Quiz du chapitre 12", [
 {"question": "Les diagonales d'un quadrilatère se coupent en leur milieu et sont perpendiculaires. C'est :",
  "choix": ["Un rectangle", "Un losange", "Un trapèze", "Un carré forcément"], "bonne": 1,
  "explication": "« Milieu » donne le parallélogramme, « perpendiculaires » ajoute le losange. Il faudrait qu'elles soient en plus de même longueur pour avoir un carré."},
 {"question": "Quelle est l'aire d'un parallélogramme de base 8 cm, côté oblique 5 cm et hauteur 4 cm ?",
  "choix": ["40 cm²", "32 cm²", "20 cm²", "26 cm²"], "bonne": 1,
  "explication": "A = base × hauteur = 8 × 4. Prendre le côté oblique (5 cm) pour la hauteur donnerait 40 cm², et c'est l'erreur n° 1 du chapitre."},
 {"question": "Aire d'un losange de diagonales 6 cm et 8 cm :",
  "choix": ["48 cm²", "24 cm²", "14 cm²", "28 cm²"], "bonne": 1,
  "explication": "A = (D × d) / 2 = 48 / 2 = 24 cm². C'est la formule la plus commode, car on connaît rarement la hauteur d'un losange."},
 {"question": "Un losange ayant un angle droit est :",
  "choix": ["Impossible", "Un carré", "Un rectangle non carré", "Un trapèze"], "bonne": 1,
  "explication": "Un angle droit entraîne les quatre, puisque les angles opposés sont égaux et les consécutifs supplémentaires. Losange plus rectangle égale carré."},
 {"question": "Dans un parallélogramme, l'angle en A vaut 65°. Que vaut l'angle en B ?",
  "choix": ["65°", "115°", "25°", "90°"], "bonne": 1,
  "explication": "Les angles consécutifs sont supplémentaires : 180 − 65 = 115°. Ce sont les angles OPPOSÉS qui sont égaux — celui en C vaut donc 65°."},
 {"question": "À périmètre égal, quel rectangle enferme la plus grande aire ?",
  "choix": ["Le plus allongé", "Le carré", "Cela ne dépend pas de la forme", "Le plus plat"], "bonne": 1,
  "explication": "Avec 24 cm de périmètre : le carré de 6 cm de côté fait 36 cm², le rectangle 8 × 4 n'en fait que 32. Un éleveur avec cent mètres de grillage a intérêt à faire un enclos carré."},
 {"question": "Quel quadrilatère a un centre de symétrie mais aucun axe ?",
  "choix": ["Le carré", "Le parallélogramme quelconque", "Le losange", "Le rectangle"], "bonne": 1,
  "explication": "Le croisement de ses diagonales est bien un centre, mais aucun pliage ne superpose ses deux moitiés. Avoir un centre et avoir un axe sont deux choses distinctes."},
 {"question": "Pour reconnaître rapidement un quadrilatère, que regarde-t-on en premier ?",
  "choix": ["La longueur des côtés", "Les diagonales : milieu, longueur, perpendicularité", "Les angles un par un", "Son aire"], "bonne": 1,
  "explication": "Trois tests sur les diagonales suffisent à distinguer les quatre figures, et c'est ce qu'on attend dans les démonstrations."},
]),

])
