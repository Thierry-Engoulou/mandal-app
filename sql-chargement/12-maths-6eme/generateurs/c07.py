# -*- coding: utf-8 -*-
"""Mathématiques 6ème — chapitres 7 et 8."""
from build6 import texte, figure, interactif, quiz, ecrire

SVG_ANGLES = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Les angles, du plus fermé au plus ouvert</text>

<g stroke="#334155" stroke-width="1.8" fill="none">
<path d="M 60 120 L 60 70"/><path d="M 60 120 L 110 120"/>
<path d="M 170 120 L 170 70"/><path d="M 170 120 L 220 120"/>
<path d="M 280 120 L 280 70"/><path d="M 280 120 L 330 120"/>
<path d="M 390 120 L 365 76"/><path d="M 390 120 L 440 120"/>
<path d="M 500 120 L 450 120"/><path d="M 500 120 L 550 120"/>
</g>
<path d="M 60 110 A 10 10 0 0 0 70 120" fill="none" stroke="#2563eb" stroke-width="1.6"/>
<path d="M 170 102 A 18 18 0 0 0 188 120" fill="none" stroke="#15803d" stroke-width="1.6"/>
<rect x="280" y="108" width="12" height="12" fill="none" stroke="#b91c1c" stroke-width="1.6"/>
<path d="M 374 98 A 20 20 0 0 0 410 120" fill="none" stroke="#ca8a04" stroke-width="1.6"/>
<path d="M 480 120 A 20 20 0 0 0 520 120" fill="none" stroke="#7c3aed" stroke-width="1.6"/>

<text x="60" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#1e3a8a">aigu</text>
<text x="60" y="154" text-anchor="middle" font-size="8" fill="#64748b">0° &lt; α &lt; 90°</text>
<text x="170" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#14532d">aigu</text>
<text x="170" y="154" text-anchor="middle" font-size="8" fill="#64748b">plus ouvert</text>
<text x="286" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#7f1d1d">droit</text>
<text x="286" y="154" text-anchor="middle" font-size="8" fill="#64748b">α = 90°</text>
<text x="398" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#78350f">obtus</text>
<text x="398" y="154" text-anchor="middle" font-size="8" fill="#64748b">90° &lt; α &lt; 180°</text>
<text x="500" y="142" text-anchor="middle" font-size="9" font-weight="700" fill="#5b21b6">plat</text>
<text x="500" y="154" text-anchor="middle" font-size="8" fill="#64748b">α = 180°</text>

<rect x="30" y="172" width="250" height="68" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.2"/>
<text x="44" y="190" font-size="10" font-weight="700" fill="#0f172a">SAILLANT, RENTRANT, PLEIN</text>
<text x="44" y="208" font-size="9" fill="#334155">saillant : de 0° à 180° — ceux du dessus</text>
<text x="44" y="222" font-size="9" fill="#334155">rentrant : de 180° à 360° — l&apos;autre côté</text>
<text x="44" y="236" font-size="9" fill="#334155">plein : 360° — le tour complet</text>

<rect x="296" y="172" width="254" height="68" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.2"/>
<text x="310" y="190" font-size="10" font-weight="700" fill="#1e3a8a">LE RAPPORTEUR, EN TROIS GESTES</text>
<text x="310" y="206" font-size="9" fill="#1e40af">1. le centre du rapporteur sur le SOMMET</text>
<text x="310" y="220" font-size="9" fill="#1e40af">2. le zéro aligné sur un CÔTÉ</text>
<text x="310" y="234" font-size="9" fill="#1e40af">3. lire sur la graduation qui part de ce zéro</text>

<rect x="30" y="252" width="520" height="68" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="270" font-size="10" font-weight="700" fill="#14532d">LA BISSECTRICE : elle coupe l&apos;angle en deux parts égales</text>
<line x1="80" y1="310" x2="190" y2="310" stroke="#334155" stroke-width="1.6"/>
<line x1="80" y1="310" x2="160" y2="268" stroke="#334155" stroke-width="1.6"/>
<line x1="80" y1="310" x2="182" y2="286" stroke="#15803d" stroke-width="1.8"/>
<text x="188" y="286" font-size="9" font-weight="700" fill="#14532d">[OE)</text>
<text x="76" y="322" font-size="9" font-weight="700" fill="#0f172a">O</text>
<text x="240" y="290" font-size="9.5" fill="#166534">mes(AOE) = mes(EOB) = mes(AOB) / 2</text>
<text x="240" y="306" font-size="8.5" font-style="italic" fill="#475569">C&apos;est une demi-droite issue du sommet, pas une droite entière.</text>
</svg>'''

SVG_TRIANGLES = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 340" width="580" height="340">
<rect width="580" height="340" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Les quatre droites particulières, et les triangles qu&apos;on reconnaît</text>

<g font-size="9" fill="#475569">
<polygon points="60,120 150,120 110,56" fill="#eff6ff" stroke="#2563eb" stroke-width="1.6"/>
<line x1="105" y1="120" x2="105" y2="40" stroke="#b91c1c" stroke-width="1.4"/>
<circle cx="105" cy="120" r="2.5" fill="#b91c1c"/>
<rect x="105" y="110" width="9" height="9" fill="none" stroke="#b91c1c" stroke-width="1.1"/>
<text x="105" y="140" text-anchor="middle" font-weight="700" fill="#7f1d1d">médiatrice</text>
<text x="105" y="152" text-anchor="middle">par le milieu, perpendiculaire</text>

<polygon points="200,120 290,120 250,56" fill="#f0fdf4" stroke="#15803d" stroke-width="1.6"/>
<line x1="250" y1="56" x2="245" y2="120" stroke="#15803d" stroke-width="1.4"/>
<text x="245" y="140" text-anchor="middle" font-weight="700" fill="#14532d">bissectrice</text>
<text x="245" y="152" text-anchor="middle">coupe l&apos;angle en deux</text>

<polygon points="340,120 430,120 390,56" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.6"/>
<line x1="390" y1="56" x2="390" y2="120" stroke="#ca8a04" stroke-width="1.4"/>
<rect x="390" y="111" width="9" height="9" fill="none" stroke="#b91c1c" stroke-width="1.1"/>
<text x="390" y="140" text-anchor="middle" font-weight="700" fill="#78350f">hauteur</text>
<text x="390" y="152" text-anchor="middle">du sommet, perpendiculaire au côté</text>

<polygon points="470,120 560,120 520,56" fill="#fae8ff" stroke="#7c3aed" stroke-width="1.6"/>
<line x1="520" y1="56" x2="515" y2="120" stroke="#7c3aed" stroke-width="1.4"/>
<circle cx="515" cy="120" r="2.5" fill="#7c3aed"/>
<text x="515" y="140" text-anchor="middle" font-weight="700" fill="#5b21b6">médiane</text>
<text x="515" y="152" text-anchor="middle">du sommet au milieu du côté</text>
</g>

<rect x="30" y="168" width="520" height="54" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.2"/>
<text x="44" y="186" font-size="10" font-weight="700" fill="#7f1d1d">NE PAS CONFONDRE HAUTEUR ET MÉDIANE</text>
<text x="44" y="204" font-size="9" fill="#991b1b">La hauteur est PERPENDICULAIRE au côté opposé. La médiane passe par son MILIEU.</text>
<text x="44" y="216" font-size="8.5" font-style="italic" fill="#475569">Elles ne se confondent que dans un triangle isocèle, et seulement depuis le sommet principal.</text>

<g font-size="9">
<polygon points="70,300 170,300 120,236" fill="#f8fafc" stroke="#334155" stroke-width="1.6"/>
<line x1="88" y1="286" x2="98" y2="290" stroke="#2563eb" stroke-width="1.6"/>
<line x1="152" y1="286" x2="142" y2="290" stroke="#2563eb" stroke-width="1.6"/>
<text x="120" y="320" text-anchor="middle" font-weight="700" fill="#0f172a">isocèle</text>
<text x="120" y="332" text-anchor="middle" fill="#475569">2 côtés égaux, 2 angles égaux</text>

<polygon points="230,300 330,300 280,214" fill="#f8fafc" stroke="#334155" stroke-width="1.6"/>
<line x1="248" y1="278" x2="258" y2="283" stroke="#15803d" stroke-width="1.6"/>
<line x1="312" y1="278" x2="302" y2="283" stroke="#15803d" stroke-width="1.6"/>
<line x1="275" y1="300" x2="285" y2="300" stroke="#15803d" stroke-width="1.6"/>
<text x="280" y="320" text-anchor="middle" font-weight="700" fill="#0f172a">équilatéral</text>
<text x="280" y="332" text-anchor="middle" fill="#475569">3 côtés égaux, 3 angles de 60°</text>

<polygon points="400,300 520,300 400,224" fill="#f8fafc" stroke="#334155" stroke-width="1.6"/>
<rect x="400" y="290" width="10" height="10" fill="none" stroke="#b91c1c" stroke-width="1.3"/>
<text x="462" y="258" font-size="8.5" fill="#7f1d1d">hypoténuse</text>
<text x="460" y="320" text-anchor="middle" font-weight="700" fill="#0f172a">rectangle</text>
<text x="460" y="332" text-anchor="middle" fill="#475569">1 angle droit ; le plus long côté lui fait face</text>
</g>
</svg>'''


# ===================================================================== ch 7
ecrire(7, [

texte("Décrire et mesurer un angle", """
Un angle mesure une **ouverture**. Deux routes qui partent d'un même carrefour
forment un angle ; plus elles s'écartent, plus l'angle est grand.

### De quoi un angle est fait

> Un angle est formé par **deux demi-droites de même origine**. Cette origine
> est le **sommet**, et les deux demi-droites sont les **côtés**.

### La notation, et son piège

L'angle formé par [BA) et [BC) se note **ABC**, avec un petit chapeau au-dessus
des trois lettres.

> **La lettre du milieu est toujours le sommet.**

C'est la règle à ne jamais oublier. ABC et CBA désignent le même angle — on a
seulement échangé les deux côtés — mais **BAC est un autre angle**, puisque le
sommet y est A.

Quand il n'y a pas d'ambiguïté, on écrit simplement B avec un chapeau.

### La mesure

L'unité est le **degré**, noté **°**. D'où vient-elle ? D'un partage : on coupe
l'angle plat en 180 parties égales, et chacune vaut 1°.

Pourquoi 180, et pas 100 ? C'est un héritage des Babyloniens, qui comptaient en
base 60. Le nombre 360 a l'avantage d'avoir énormément de diviseurs — on peut
le partager en 2, 3, 4, 5, 6, 8, 9, 10, 12… — ce qui est bien commode.

### Le rapporteur, en trois gestes

Beaucoup d'élèves lisent le rapporteur de travers toute l'année. Les trois
gestes sont :

> 1. Place le **centre** du rapporteur — le petit trait au milieu du bord
>    droit — exactement **sur le sommet** de l'angle.
> 2. Fais tourner le rapporteur jusqu'à ce que la graduation **zéro** tombe
>    sur **l'un des côtés**.
> 3. Lis la mesure là où le **second côté** coupe le rapporteur, sur la
>    graduation **qui part de ton zéro**.

Le troisième geste est celui qui pose problème. Un rapporteur porte **deux
séries de graduations**, l'une qui monte de gauche à droite, l'autre de droite
à gauche. Il faut suivre celle qui commence à ton zéro, et pas l'autre.

Comment vérifier ? **Regarde l'angle.** S'il est manifestement plus fermé qu'un
angle droit et que tu lis 130°, tu t'es trompé de série : c'est 50°. La somme
des deux lectures fait toujours 180.

### Construire un angle

Même opération à l'envers : on trace un côté, on pose le rapporteur, on marque
un point à la graduation voulue, on relie au sommet.

---

### Exercice corrigé

*1. Dans l'angle noté MNP, quel point est le sommet ?*
*2. Un élève mesure un angle nettement plus fermé qu'un angle droit et annonce
145°. Qu'en penses-tu ?*
*3. Combien de degrés dans un demi-tour ? Dans un quart de tour ?*

**Corrigé.**

**1.** Le sommet est **N**, la lettre du milieu. Les côtés sont [NM) et [NP).
Attention : l'angle MNP et l'angle NMP ne sont pas les mêmes du tout.

**2.** Il s'est trompé de série de graduations. Un angle plus fermé qu'un angle
droit est **aigu**, donc sa mesure est inférieure à 90°. La bonne réponse se
trouve en faisant 180 − 145 = **35°**.
Le réflexe à prendre : avant de lire, décide si l'angle est aigu ou obtus. La
lecture doit confirmer, pas surprendre.

**3.** Un demi-tour est un angle plat : **180°**. Un quart de tour est un angle
droit : **90°**. Et le tour complet vaut 360°.
"""),

figure("Les angles, du plus fermé au plus ouvert, et la bissectrice", SVG_ANGLES),

interactif("Simulation : lire le rapporteur", "mesurer-angle-rapporteur",
 "Un angle et un rapporteur que tu places toi-même : il faut le centrer sur le "
 "sommet et aligner le zéro sur un côté, et la simulation refuse de donner une "
 "lecture tant que ces deux gestes ne sont pas faits. Elle affiche alors les "
 "deux séries de graduations et te demande laquelle suivre — puis compare ta "
 "réponse à la nature de l'angle pour te montrer l'erreur quand tu as pris la "
 "mauvaise. Vingt angles, dont la moitié d'obtus, parce que c'est là qu'on se "
 "trompe."),

texte("Les angles particuliers", """
Selon leur ouverture, les angles portent des noms. En savoir six suffit pour
toute la scolarité.

### Les angles saillants, de 0° à 180°

> **nul** — α = 0° : les deux côtés sont confondus.
> **aigu** — 0° < α < 90° : plus fermé qu'un angle droit.
> **droit** — α = 90° : les côtés sont perpendiculaires.
> **obtus** — 90° < α < 180° : plus ouvert qu'un angle droit.
> **plat** — α = 180° : les côtés sont dans le prolongement l'un de l'autre.

Pour ne pas confondre aigu et obtus : *aigu* est de la même famille qu'*aiguille*
et qu'*aiguiser* — c'est ce qui est pointu, donc fermé. *Obtus*, en français
courant, désigne quelqu'un de lent à comprendre : c'est l'épais, le large.

### Au-delà de 180°

> **rentrant** — 180° < α < 360° : l'angle « de l'autre côté ».
> **plein** — α = 360° : le tour complet.

Deux demi-droites découpent toujours **deux angles** : un saillant et un
rentrant, dont la somme fait 360°. Quand on parle d'un angle sans préciser, on
désigne le saillant.

### Angles adjacents

> Deux angles sont **adjacents** s'ils ont :
> le **même sommet**, un **côté commun**, et s'ils sont **de part et d'autre**
> de ce côté commun.

Les trois conditions comptent. Deux angles qui se chevauchent ont bien un
sommet et un côté communs, mais ils ne sont pas de part et d'autre : ils ne
sont pas adjacents.

L'intérêt ? Deux angles adjacents **s'additionnent** : leurs mesures
s'ajoutent pour donner celle du grand angle.

---

### Exercice corrigé

*1. Classe ces angles : 12°, 90°, 143°, 180°, 265°, 89°.*
*2. Deux angles adjacents mesurent 37° et 53°. Que vaut l'angle total, et
comment s'appelle-t-il ?*
*3. Un angle saillant mesure 115°. Que mesure l'angle rentrant qui lui
correspond ?*

**Corrigé.**

**1.** *12°* — aigu. *90°* — droit. *143°* — obtus. *180°* — plat.
*265°* — rentrant, puisqu'il dépasse 180° sans atteindre 360°.
*89°* — aigu, et de très peu : c'est pourquoi on ne juge jamais un angle droit
à l'œil, on vérifie à l'équerre.

**2.** Les angles étant adjacents, leurs mesures s'additionnent :
37 + 53 = **90°**. C'est donc un **angle droit**.

**3.** Les deux angles formés par deux demi-droites font ensemble un tour
complet : 360 − 115 = **245°**.
"""),

interactif("Simulation : reconnaître et additionner", "classer-angles",
 "Un angle que tu ouvres et fermes avec un curseur, et son nom qui change en "
 "direct : nul, aigu, droit, obtus, plat, rentrant. Les seuils de 90° et 180° "
 "s'allument au passage, pour que tu voies qu'un angle de 89° n'est pas droit. "
 "Un second atelier pose deux angles côte à côte et te demande s'ils sont "
 "adjacents — il faut vérifier les trois conditions, et la simulation te "
 "montre des cas où deux d'entre elles seulement sont remplies."),

texte("La bissectrice d'un angle", """
La bissectrice est à l'angle ce que le milieu est au segment : elle le coupe en
deux parts égales.

### La définition

> La **bissectrice** de l'angle AOB est la **demi-droite** issue du sommet O
> qui partage l'angle en **deux angles adjacents de même mesure**.

> [OE) est la bissectrice de AOB ⇔ mes(AOE) = mes(EOB) = mes(AOB) / 2

Remarque le mot **demi-droite**. Pas une droite : elle part du sommet et s'en
va d'un seul côté.

### À la règle et au rapporteur

> 1. Mesure l'angle.
> 2. Divise par deux.
> 3. Construis un angle de cette mesure à partir d'un côté.

Si AOB mesure 70°, la bissectrice fait un angle de 35° avec chaque côté.

### Au compas : trois gestes, aucune mesure

C'est la construction élégante, et celle qu'on demande au devoir.

> 1. Pointe du compas **sur le sommet O**. Trace un arc qui coupe les deux
>    côtés : tu obtiens deux points, A et B.
> 2. Pointe en A, puis pointe en B, **même écartement** : deux arcs qui se
>    coupent en un point C.
> 3. Trace la demi-droite **[OC)**.

Pourquoi cela marche-t-il ? Parce que C est à égale distance de A et de B — tu
as pris le même écartement — et que O l'est aussi, par le premier geste. La
droite (OC) est donc la médiatrice de [AB], et elle coupe l'angle en deux.

Tu viens d'utiliser, sans t'en rendre compte, la propriété de la médiatrice du
chapitre 4. C'est ainsi que la géométrie s'emboîte.

### Un usage qui vient plus tard

Dans un triangle, les trois bissectrices se coupent en un même point, et ce
point est le centre du cercle inscrit — celui qui touche les trois côtés. Tu
verras cela en 5ème. Retiens seulement, pour l'instant, que la bissectrice
n'est pas un objet décoratif.

---

### Exercice corrigé

*1. [OE) est la bissectrice de AOB, et mes(AOB) = 84°. Que vaut mes(AOE) ?*
*2. mes(AOE) = 26° et [OE) est la bissectrice de AOB. Que vaut mes(AOB) ?*
*3. Pourquoi la construction au compas ne demande-t-elle aucune mesure ?*

**Corrigé.**

**1.** mes(AOE) = mes(AOB) / 2 = 84 / 2 = **42°**.

**2.** Cette fois on remonte : mes(AOB) = 2 × mes(AOE) = 2 × 26 = **52°**.
Pense à vérifier que c'est cohérent : 52° est bien un angle aigu, et sa moitié
26° l'est aussi.

**3.** Parce qu'elle ne repose que sur des **reports d'écartement**, et jamais
sur un nombre. Le premier arc place deux points à égale distance du sommet ; les
deux arcs suivants, tracés avec le même écartement, placent un point à égale
distance de ces deux-là. Tout vient de l'égalité des distances, dont le compas
est l'instrument — il ne mesure pas, il reporte.

C'est aussi ce qui rend la construction plus précise que le rapporteur : il n'y
a aucune lecture, donc aucune erreur de lecture.
"""),

interactif("Simulation : la bissectrice au compas", "bissectrice-compas",
 "Tu construis la bissectrice geste par geste, et la simulation mesure les "
 "deux angles obtenus pour te montrer qu'ils sont égaux au dixième de degré — "
 "là où le rapporteur t'aurait donné un degré d'écart. Elle affiche aussi, à "
 "la demande, pourquoi cela marche : elle trace le segment [AB] et révèle que "
 "ta demi-droite en est la médiatrice. Un dernier volet compare les deux "
 "méthodes sur le même angle, compas contre rapporteur, et montre l'écart."),

quiz("Quiz du chapitre 7", [
 {"question": "Dans l'angle noté MNP, quel point est le sommet ?",
  "choix": ["M", "N", "P", "Les trois"], "bonne": 1,
  "explication": "La lettre du milieu est toujours le sommet. MNP et PNM désignent le même angle, mais NMP en est un autre : le sommet y est M."},
 {"question": "Un angle de 89° est :",
  "choix": ["Droit", "Aigu", "Obtus", "Plat"], "bonne": 1,
  "explication": "Il est aigu, et de très peu. C'est pourquoi on ne juge jamais un angle droit à l'œil : on le vérifie à l'équerre."},
 {"question": "Tu mesures un angle visiblement fermé et tu lis 145°. Que s'est-il passé ?",
  "choix": ["La mesure est juste", "Tu as suivi la mauvaise série de graduations : c'est 35°", "Le rapporteur est cassé", "L'angle est rentrant"], "bonne": 1,
  "explication": "Un rapporteur porte deux séries de graduations, et la somme des deux lectures fait toujours 180. Décide si l'angle est aigu ou obtus AVANT de lire."},
 {"question": "La bissectrice d'un angle est :",
  "choix": ["Une droite", "Une demi-droite issue du sommet", "Un point", "Un segment"], "bonne": 1,
  "explication": "Elle part du sommet et s'en va d'un seul côté. C'est l'équivalent, pour l'angle, de ce qu'est le milieu pour le segment."},
 {"question": "Quelles sont les TROIS conditions pour que deux angles soient adjacents ?",
  "choix": ["Même mesure, même sommet, même côté", "Même sommet, un côté commun, et de part et d'autre de ce côté", "Même côté et mesures égales", "Même sommet seulement"], "bonne": 1,
  "explication": "La troisième condition est celle qu'on oublie : deux angles qui se chevauchent ont bien un sommet et un côté communs, mais ils ne sont pas de part et d'autre."},
 {"question": "Un angle saillant mesure 115°. Que mesure l'angle rentrant correspondant ?",
  "choix": ["65°", "245°", "180°", "115°"], "bonne": 1,
  "explication": "Deux demi-droites découpent toujours deux angles dont la somme fait un tour complet : 360 − 115 = 245°."},
 {"question": "Pourquoi la construction de la bissectrice au compas est-elle plus précise ?",
  "choix": ["Le compas est un meilleur outil", "Elle ne repose que sur des reports d'écartement, sans aucune lecture de graduation", "Elle est plus rapide", "Elle n'est pas plus précise"], "bonne": 1,
  "explication": "Aucune lecture, donc aucune erreur de lecture. Le compas ne mesure pas : il reporte des distances égales."},
 {"question": "D'où vient le degré comme unité d'angle ?",
  "choix": ["Du système métrique", "Du partage de l'angle plat en 180 parties égales, héritage babylonien", "De la taille du rapporteur", "Du nombre de jours de l'année"], "bonne": 1,
  "explication": "360 a l'avantage d'avoir énormément de diviseurs — 2, 3, 4, 5, 6, 8, 9, 10, 12 — ce qui rend les partages commodes."},
]),

])


# ===================================================================== ch 8
ecrire(8, [

texte("Le vocabulaire du triangle et sa construction", """
Le triangle est la figure la plus importante de toute la géométrie. Trois
points, trois segments, et pourtant des siècles de mathématiques.

### Ce qu'est un triangle

> Un **triangle** est le polygone formé par **trois points non alignés** reliés
> deux à deux.

Le mot *non alignés* est essentiel : si les trois points sont sur une même
droite, il n'y a pas de triangle, juste un segment.

Le triangle ABC a :

> **3 sommets** : A, B et C ;
> **3 côtés** : [AB], [BC] et [AC] ;
> **3 angles** : BAC, ABC et ACB.

L'ordre des lettres ne change rien : ABC, BCA, CAB désignent le même triangle.

### Construire un triangle

Deux situations reviennent sans cesse.

**On connaît les trois côtés.** Par exemple AB = 6 cm, AC = 4 cm, BC = 5 cm.

> 1. Trace le plus grand côté, [AB] de 6 cm. Toujours le plus grand en
>    premier : cela évite les mauvaises surprises.
> 2. Pointe du compas en A, écartement 4 cm : trace un arc.
> 3. Pointe en B, écartement 5 cm : trace un arc qui coupe le premier.
> 4. Le point d'intersection est C. Relie.

**On connaît deux côtés et l'angle entre eux.** Par exemple AB = 5 cm,
AC = 3 cm, et l'angle en A vaut 50°.

> 1. Trace [AB].
> 2. Au rapporteur, construis un angle de 50° en A.
> 3. Reporte 3 cm sur le second côté : tu obtiens C.
> 4. Relie B et C.

### Quand le triangle est impossible

Essaie de construire un triangle avec 3 cm, 4 cm et 9 cm. Les deux arcs ne se
croiseront jamais : 3 + 4 = 7, et 7 est plus petit que 9.

> Pour qu'un triangle existe, **le plus grand côté doit être plus petit que la
> somme des deux autres**.

Tu verras cela en 5ème sous le nom d'**inégalité triangulaire**. Pour l'instant,
retiens seulement le réflexe : avant de construire, vérifie que c'est possible.

### Le périmètre

> **P = AB + BC + AC**

C'est la somme des trois côtés. Rien de plus.

---

### Exercice corrigé

*1. Peut-on construire un triangle de côtés 7 cm, 3 cm et 3 cm ?*
*2. Un triangle a pour périmètre 24 cm, et deux de ses côtés mesurent 9 cm et
7 cm. Que vaut le troisième ?*
*3. Dans quel ordre construit-on un triangle dont on connaît les trois côtés ?*

**Corrigé.**

**1.** **Non.** Le plus grand côté est 7, et la somme des deux autres vaut
3 + 3 = 6. Or 7 > 6 : les deux arcs de compas, partant des extrémités du
segment de 7 cm avec des écartements de 3 cm, resteraient trop courts pour se
rencontrer.

**2.** Le périmètre est la somme des trois côtés :
9 + 7 + x = 24, donc x = 24 − 16 = **8 cm**.
Vérifie au passage que le triangle est possible : le plus grand côté est 9, et
7 + 8 = 15 > 9. C'est bon.

**3.** On commence par **le plus grand côté**, qu'on trace à la règle. Puis on
place les deux autres au compas, en traçant un arc depuis chaque extrémité.
Commencer par le plus grand garantit que les arcs se croisent bien de part et
d'autre, si le triangle est possible.
"""),

interactif("Simulation : construire un triangle au compas", "construire-triangle",
 "Trois longueurs que tu choisis, et une construction qui se fait geste par "
 "geste : le premier côté à la règle, puis deux arcs de compas. Quand tu "
 "demandes un triangle impossible, la simulation trace quand même les arcs et "
 "te les montre se manquer — c'est la meilleure façon de comprendre pourquoi "
 "le plus grand côté doit rester plus petit que la somme des deux autres. Un "
 "second atelier construit à partir de deux côtés et de l'angle entre eux."),

texte("Les triangles particuliers", """
Certains triangles ont des régularités qui leur valent un nom et des propriétés
à part.

### Le triangle isocèle

> Un triangle **isocèle en A** a **deux côtés de même longueur** : AB = AC.

Le sommet A s'appelle le **sommet principal**, et [BC] la **base**.

Et voici la propriété qui sert tout le temps :

> Un triangle isocèle a **deux angles de même mesure** : les deux **angles à la
> base**, ABC et ACB.

Elle marche dans les deux sens. Si deux angles d'un triangle sont égaux, le
triangle est isocèle — et tu peux en déduire une égalité de longueurs.

### Le triangle équilatéral

> Un triangle **équilatéral** a ses **trois côtés de même longueur**.

Et par conséquent ses trois angles sont égaux. Comme ils font ensemble 180°,
chacun vaut **60°**. Toujours. Un triangle équilatéral de 2 cm de côté et un de
200 m de côté ont exactement les mêmes angles.

Remarque qu'un triangle équilatéral est un cas particulier d'isocèle : il est
isocèle depuis n'importe lequel de ses trois sommets.

### Le triangle rectangle

> Un triangle **rectangle en A** a un **angle droit** en A.

Le côté opposé à l'angle droit s'appelle l'**hypoténuse**, et c'est toujours le
**plus long côté** du triangle.

Pourquoi le plus long ? Parce qu'il fait face au plus grand angle. C'est une
règle générale dans tout triangle : au plus grand angle correspond le plus
grand côté.

### Le triangle rectangle isocèle

Il cumule les deux : un angle droit, et les deux côtés de l'angle droit égaux.
Ses deux angles aigus valent alors 45° chacun.

### Et le quatrième nom

Un triangle qui n'a aucune de ces particularités est dit **quelconque** ou
**scalène**. Ce n'est pas un défaut : c'est simplement le cas général.

---

### Exercice corrigé

*1. Dans un triangle isocèle en A, l'angle en B mesure 50°. Que vaut l'angle
en C ?*
*2. Un triangle a deux côtés de 5 cm et un de 5 cm. Comment s'appelle-t-il, et
que valent ses angles ?*
*3. Dans un triangle rectangle, quel côté est le plus long, et pourquoi ?*

**Corrigé.**

**1.** Le triangle est isocèle **en A**, donc le sommet principal est A et la
base est [BC]. Les angles à la base sont ceux en B et en C, et ils sont égaux.
Donc l'angle en C mesure **50°**.
On pourrait même aller plus loin : les trois angles font 180°, donc celui en A
vaut 180 − 50 − 50 = 80°. Tu démontreras cette somme en 5ème.

**2.** Trois côtés de 5 cm : le triangle est **équilatéral**. Ses trois angles
mesurent donc **60°** chacun, quelle que soit la taille du triangle.

**3.** C'est l'**hypoténuse**, le côté opposé à l'angle droit. La raison tient
en une phrase : dans tout triangle, au plus grand angle correspond le plus
grand côté — et l'angle droit, qui mesure 90°, est forcément le plus grand des
trois, puisque les deux autres doivent se partager les 90° restants.
"""),

interactif("Simulation : reconnaître un triangle", "triangles-particuliers",
 "Un triangle dont tu déplaces les trois sommets à la souris. La simulation "
 "affiche en direct les trois longueurs et les trois angles, et annonce la "
 "nature du triangle dès qu'il en prend une : isocèle, équilatéral, rectangle, "
 "rectangle isocèle. Les égalités s'allument au moment exact où elles "
 "deviennent vraies, et tu vois les angles à la base rester égaux pendant que "
 "tu déformes un isocèle. Un volet à part te fait chercher : trouve un triangle "
 "rectangle isocèle, puis un équilatéral — et tu découvres qu'il n'y a qu'une "
 "forme possible pour le second."),

texte("Les quatre droites particulières du triangle", """
Dans un triangle, on trace quatre familles de droites. Il y en a trois de
chaque famille, une par sommet ou par côté. Les confondre est l'erreur la plus
fréquente de l'année — alors prenons le temps.

### La hauteur

> La **hauteur** issue d'un sommet est la droite qui **passe par ce sommet** et
> qui est **perpendiculaire au côté opposé**.

Le mot important est *perpendiculaire*. La hauteur ne passe pas forcément par
le milieu du côté.

Et attention : dans un triangle obtus, la hauteur peut tomber **en dehors** du
triangle. C'est normal, et c'est pourquoi on dit « perpendiculaire au support
du côté opposé ».

### La médiane

> La **médiane** issue d'un sommet est la droite qui **passe par ce sommet** et
> par le **milieu du côté opposé**.

Le mot important est *milieu*. La médiane n'est pas perpendiculaire au côté, en
général.

**Hauteur et médiane ne se confondent que dans un cas** : dans un triangle
isocèle, et seulement depuis le sommet principal. Partout ailleurs, ce sont
deux droites différentes.

### La médiatrice d'un côté

> La **médiatrice** d'un côté est la droite **perpendiculaire à ce côté** et
> passant par son **milieu**.

C'est exactement la définition du chapitre 4, appliquée à un côté du triangle.
Remarque qu'elle ne passe pas par un sommet, en général : elle n'est pas « issue
d'un sommet », elle est « relative à un côté ».

### La bissectrice d'un angle

> La **bissectrice** d'un angle du triangle partage cet angle en deux angles
> égaux.

C'est la définition du chapitre 7.

### Un tableau pour ne plus se tromper

> **hauteur** — part d'un sommet, **perpendiculaire** au côté opposé
> **médiane** — part d'un sommet, passe par le **milieu** du côté opposé
> **médiatrice** — relative à un **côté** : perpendiculaire **et** par le milieu
> **bissectrice** — relative à un **angle** : le coupe en deux

Deux questions suffisent à identifier n'importe laquelle : *part-elle d'un
sommet ?* et *passe-t-elle par un milieu, ou est-elle perpendiculaire, ou les
deux ?*

### Ce qui vient ensuite

Chaque famille de trois droites est **concourante** : les trois hauteurs se
coupent en un même point, les trois médianes aussi, et ainsi de suite. Ces
quatre points ont des noms et des propriétés remarquables, que tu étudieras en
4ème. Pour l'instant, sache les tracer et les nommer.

---

### Exercice corrigé

*Dans un triangle ABC, on trace la droite (d) qui passe par A et par le milieu
de [BC].*
*1. Comment s'appelle (d) ?*
*2. Si de plus (d) est perpendiculaire à (BC), que peut-on dire du triangle ?*
*3. Combien de hauteurs un triangle possède-t-il ?*

**Corrigé.**

**1.** Elle part d'un sommet et passe par le milieu du côté opposé : c'est la
**médiane** issue de A.

**2.** Si cette médiane est en plus perpendiculaire à (BC), alors elle est à la
fois médiane et hauteur. Or **cela n'arrive que dans un triangle isocèle, depuis
le sommet principal**. Donc le triangle est **isocèle en A**, c'est-à-dire que
AB = AC.
Remarque au passage que (d) est alors aussi la médiatrice de [BC], et la
bissectrice de l'angle en A : les quatre droites se confondent. C'est la
situation la plus riche du chapitre.

**3.** **Trois** : une par sommet. Et de même pour les médianes, les médiatrices
et les bissectrices. Un triangle porte donc douze droites particulières en tout,
si on les trace toutes.
"""),

interactif("Simulation : hauteur ou médiane ?", "droites-du-triangle",
 "Un triangle et quatre interrupteurs : hauteurs, médianes, médiatrices, "
 "bissectrices. Tu les allumes séparément ou ensemble, et tu déformes le "
 "triangle à la souris. Deux choses se voient alors qu'aucun dessin de livre ne "
 "montre : la hauteur qui sort du triangle quand l'angle devient obtus, et les "
 "quatre droites qui se superposent d'un coup quand le triangle devient "
 "isocèle. Un quiz de reconnaissance termine : une droite s'affiche seule, et "
 "tu dois dire laquelle c'est en posant les deux bonnes questions."),

texte("Périmètre et aire d'un triangle", """
Deux formules, dont une qui demande un peu d'attention.

### Le périmètre

> **P = AB + BC + AC**

La somme des trois côtés. C'est une longueur : le résultat est en cm, m, km.

### L'aire

> **A = (base × hauteur) / 2**

Et voici ce qu'il faut comprendre : **la base et la hauteur vont ensemble**.

> Si tu prends [BC] comme base, la hauteur est celle **issue de A**,
> c'est-à-dire la perpendiculaire à (BC) passant par A.

On ne peut pas prendre une base d'un côté et une hauteur d'ailleurs. C'est
l'erreur qui coûte le plus de points dans les calculs d'aire.

En revanche, **n'importe lequel des trois côtés peut servir de base** — à
condition de prendre la hauteur qui lui correspond. Les trois calculs donnent
le même résultat, ce qui est un bon moyen de vérifier.

### Pourquoi divise-t-on par deux ?

Parce qu'un triangle est la **moitié d'un rectangle**. Trace un rectangle, puis
l'une de ses diagonales : tu obtiens deux triangles rectangles identiques.
L'aire du rectangle est base × hauteur ; celle de chaque triangle en est la
moitié.

Et cela vaut aussi pour les triangles qui ne sont pas rectangles, par un
découpage un peu plus malin que tu verras plus tard.

### Le cas du triangle rectangle

> Dans un triangle rectangle, **les deux côtés de l'angle droit** sont l'un la
> base, l'autre la hauteur.

C'est pratique : pas besoin de tracer quoi que ce soit, les deux longueurs sont
déjà là.

> Triangle rectangle de côtés 3 cm et 4 cm autour de l'angle droit :
> A = (3 × 4) / 2 = **6 cm²**.

L'hypoténuse ne sert pas dans ce calcul. Les élèves qui la prennent comme base
se trompent, parce que la hauteur relative à l'hypoténuse est une autre
longueur, qu'on ne connaît pas.

### L'unité

Une aire est une **surface** : elle se mesure en **cm²**, **m²**. Si ta réponse
est en cm, tu as calculé un périmètre sans le vouloir.

---

### Exercice corrigé

*1. Un triangle a pour côtés 6 cm, 8 cm et 10 cm. Calcule son périmètre.*
*2. Ce triangle est rectangle (vérifie-le plus tard, en 4ème). Calcule son aire.*
*3. Un triangle a une base de 7 cm et une aire de 21 cm². Que vaut la hauteur
relative à cette base ?*

**Corrigé.**

**1.** P = 6 + 8 + 10 = **24 cm**.

**2.** Les deux côtés de l'angle droit sont 6 cm et 8 cm — l'hypoténuse est le
plus long, donc 10 cm, et elle ne sert pas ici.
A = (6 × 8) / 2 = 48 / 2 = **24 cm²**.
Remarque la coïncidence amusante : le périmètre vaut 24 cm et l'aire 24 cm².
Ce sont deux grandeurs différentes, et le fait qu'elles portent le même nombre
ne veut rien dire — leurs unités ne sont pas les mêmes.

**3.** On remonte la formule : A = (base × hauteur) / 2, donc
21 = (7 × h) / 2, donc 7 × h = 42, donc **h = 6 cm**.
"""),

interactif("Simulation : la base et sa hauteur", "aire-triangle",
 "Un triangle dont tu choisis la base en cliquant sur un côté : la hauteur "
 "correspondante apparaît aussitôt, et le calcul se fait sous tes yeux. Tu "
 "essaies les trois côtés l'un après l'autre et tu constates que l'aire ne "
 "change pas — alors que la base et la hauteur, elles, changent à chaque fois. "
 "Si tu tentes d'associer une base avec la mauvaise hauteur, la simulation "
 "dessine le rectangle que ton calcul mesure vraiment, et tu vois qu'il ne "
 "correspond à rien. Un volet final déforme le triangle en gardant base et "
 "hauteur fixes : l'aire reste constante, ce qui surprend toujours."),

quiz("Quiz du chapitre 8", [
 {"question": "Quelle est la différence entre une hauteur et une médiane ?",
  "choix": ["Aucune", "La hauteur est perpendiculaire au côté opposé ; la médiane passe par son milieu", "La hauteur part d'un côté, la médiane d'un sommet", "La médiane est perpendiculaire"], "bonne": 1,
  "explication": "Les deux partent d'un sommet, mais l'une est perpendiculaire et l'autre passe par le milieu. Elles ne se confondent que dans un triangle isocèle, depuis le sommet principal."},
 {"question": "Peut-on construire un triangle de côtés 7 cm, 3 cm et 3 cm ?",
  "choix": ["Oui", "Non : 3 + 3 = 6, et 6 est plus petit que 7", "Oui, mais il est très plat", "On ne peut pas savoir sans essayer"], "bonne": 1,
  "explication": "Les deux arcs de compas, partant des extrémités du segment de 7 cm avec des écartements de 3 cm, resteraient trop courts pour se rencontrer."},
 {"question": "Combien mesurent les angles d'un triangle équilatéral ?",
  "choix": ["90° chacun", "60° chacun", "45° chacun", "Cela dépend de sa taille"], "bonne": 1,
  "explication": "Les trois angles sont égaux et font ensemble 180°. Un équilatéral de 2 cm de côté et un de 200 m ont exactement les mêmes angles."},
 {"question": "Dans un triangle rectangle, quel côté est l'hypoténuse ?",
  "choix": ["Le plus court", "Celui qui est opposé à l'angle droit, et c'est le plus long", "N'importe lequel", "Celui qui est horizontal"], "bonne": 1,
  "explication": "Dans tout triangle, au plus grand angle correspond le plus grand côté. L'angle droit étant le plus grand des trois, le côté qui lui fait face est le plus long."},
 {"question": "Pour calculer l'aire d'un triangle, quelle hauteur prend-on ?",
  "choix": ["La plus grande", "Celle qui correspond à la base choisie", "N'importe laquelle", "Toujours celle issue du sommet du haut"], "bonne": 1,
  "explication": "La base et la hauteur vont ensemble. N'importe quel côté peut servir de base, à condition de prendre SA hauteur : les trois calculs donnent alors le même résultat."},
 {"question": "Triangle rectangle de côtés 3 cm et 4 cm autour de l'angle droit. Son aire ?",
  "choix": ["12 cm²", "6 cm²", "7 cm²", "10 cm²"], "bonne": 1,
  "explication": "(3 × 4) / 2 = 6 cm². Les deux côtés de l'angle droit servent de base et de hauteur ; l'hypoténuse ne sert pas dans ce calcul."},
 {"question": "Pourquoi divise-t-on par deux dans la formule de l'aire ?",
  "choix": ["Par convention", "Parce qu'un triangle est la moitié d'un rectangle de même base et de même hauteur", "Parce qu'il y a deux dimensions", "Pour simplifier le calcul"], "bonne": 1,
  "explication": "Trace un rectangle et l'une de ses diagonales : tu obtiens deux triangles identiques. L'aire de chacun est la moitié de celle du rectangle."},
 {"question": "Dans un triangle isocèle en A, l'angle en B vaut 50°. Que vaut l'angle en C ?",
  "choix": ["40°", "50°", "80°", "130°"], "bonne": 1,
  "explication": "A est le sommet principal, donc [BC] est la base, et les deux angles à la base sont égaux. On pourrait même en déduire l'angle en A : 180 − 50 − 50 = 80°."},
]),

])
