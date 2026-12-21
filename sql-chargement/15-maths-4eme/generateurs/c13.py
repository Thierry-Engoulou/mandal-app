# -*- coding: utf-8 -*-
"""Module 12, chapitres 13 a 15 : espace, pyramide, cone de revolution."""
from build4 import texte, figure, interactif, quiz, ecrire

# ===========================================================================
# Chapitre 13 : les plans et les droites de l'espace
# ===========================================================================

ecrire(13, [
    texte("Deux droites de l'espace", """
Dans le plan, deux droites sont soit parallèles, soit sécantes. Dans l'espace, un troisième cas apparaît, et c'est la nouveauté de ce chapitre.

Deux droites sont **coplanaires** lorsqu'il existe un plan qui les contient toutes les deux. Elles sont alors parallèles ou sécantes, comme dans le plan.

Deux droites sont **non coplanaires** lorsqu'aucun plan ne les contient toutes les deux. Elles ne se coupent pas et ne sont pas parallèles : elles passent l'une au-dessus de l'autre sans se rencontrer.

Le pavé droit est l'outil idéal pour visualiser tout cela. Prends un pavé $ABCDEFGH$, avec $ABCD$ la face du bas et $EFGH$ celle du haut.

Les droites $(AB)$ et $(CD)$ sont parallèles : elles sont dans la face du bas.

Les droites $(AB)$ et $(AD)$ sont sécantes en $A$.

Les droites $(AB)$ et $(CG)$ sont **non coplanaires** : aucun plan du pavé ne les contient ensemble.

**Exercice corrigé**

Dans un pavé droit $ABCDEFGH$, quelle est la position relative de $(AE)$ et $(BC)$ ?

*Correction.* La droite $(AE)$ est une arête verticale, la droite $(BC)$ une arête horizontale de la face du bas.

Elles ne se coupent pas : $A$ n'appartient pas à $(BC)$, et $E$ est au-dessus.

Elles ne sont pas parallèles : l'une est verticale, l'autre horizontale.

Comme deux droites coplanaires sont forcément parallèles ou sécantes, ces deux-là sont **non coplanaires**.

Méthode générale : si deux droites ne se coupent pas et ne sont pas parallèles, elles sont non coplanaires. Il n'y a pas d'autre possibilité.
"""),

    interactif("Simulation : les droites d'un pavé droit", "droites-espace-pave",
               "Choisis deux arêtes du pavé et vois leur position relative. Cherche toutes les paires non coplanaires."),

    texte("Droites et plans, plans entre eux", """
**Une droite et un plan** peuvent se trouver dans trois situations.

Ils sont **sécants** : ils ont exactement un point commun, le point de percée.

Ils sont **parallèles** sans point commun : la droite passe à distance du plan.

La droite est **incluse** dans le plan : tous ses points lui appartiennent. On dit aussi qu'elle est contenue dans le plan.

**Deux plans** se trouvent dans deux situations seulement.

Ils sont **sécants** : leur intersection est une **droite**, jamais un point. C'est le point qui surprend le plus, mais il suffit de regarder deux murs qui se rejoignent dans un coin de salle : ils se coupent selon une ligne verticale.

Ils sont **parallèles** : strictement parallèles s'ils n'ont aucun point commun, ou confondus s'il s'agit du même plan.

**Exercice corrigé**

Dans un pavé droit $ABCDEFGH$, quelle est l'intersection des plans $(ABCD)$ et $(ABFE)$ ?

*Correction.* Le plan $(ABCD)$ est la face du bas, le plan $(ABFE)$ est une face verticale.

Ces deux plans ne sont pas parallèles, puisqu'ils se rencontrent.

Leur intersection n'est pas un point mais une **droite** : tous les points communs aux deux faces forment l'arête qu'elles partagent.

**L'intersection est la droite $(AB)$.**

Remarque : les plans $(ABCD)$ et $(EFGH)$, eux, sont **parallèles**, puisqu'il s'agit des deux faces opposées du pavé.
"""),

    interactif("Simulation : droites et plans de l'espace", "positions-plans-espace",
               "Sélectionne deux faces du pavé et vois leur intersection apparaître. Les faces opposées, elles, restent parallèles."),

    quiz("Quiz du chapitre 13", [
        {"question": "Deux droites de l'espace qui ne se coupent pas et ne sont pas parallèles sont :",
         "choix": ["confondues", "non coplanaires", "perpendiculaires", "impossibles"],
         "bonne": 1,
         "explication": "C'est le cas propre à l'espace : aucun plan ne les contient toutes les deux."},
        {"question": "L'intersection de deux plans sécants est :",
         "choix": ["un point", "une droite", "un plan", "vide"],
         "bonne": 1,
         "explication": "Comme deux murs qui se rejoignent dans un coin de salle : ils se coupent selon une ligne."},
        {"question": "Dans un pavé droit ABCDEFGH, les plans (ABCD) et (EFGH) sont :",
         "choix": ["sécants", "parallèles", "perpendiculaires", "confondus"],
         "bonne": 1,
         "explication": "Ce sont les deux faces opposées du pavé, donc des plans parallèles."},
        {"question": "Une droite peut être, par rapport à un plan :",
         "choix": ["seulement sécante ou parallèle", "sécante, parallèle, ou incluse dans le plan", "seulement incluse", "toujours perpendiculaire"],
         "bonne": 1,
         "explication": "Trois cas, et le troisième consiste à ce que tous les points de la droite appartiennent au plan."},
        {"question": "Dans un pavé ABCDEFGH, les droites (AE) et (BC) sont :",
         "choix": ["parallèles", "sécantes", "non coplanaires", "confondues"],
         "bonne": 2,
         "explication": "Elles ne se coupent pas et ne sont pas parallèles, donc aucun plan ne les contient ensemble."},
    ]),
])

# ===========================================================================
# Chapitre 14 : la pyramide
# ===========================================================================

ecrire(14, [
    texte("Décrire une pyramide", """
Une **pyramide** est un solide formé d'une **base polygonale** et de **faces latérales triangulaires** ayant toutes un sommet commun, appelé le **sommet de la pyramide**.

Si la base a $n$ côtés, on compte facilement.

Faces : $n$ faces latérales, plus la base, soit $n + 1$.

Arêtes : $n$ arêtes de base, plus $n$ arêtes latérales, soit $2n$.

Sommets : $n$ sommets de base, plus le sommet de la pyramide, soit $n + 1$.

La **hauteur** $h$ de la pyramide est la distance du sommet au plan de la base. Ce n'est pas la longueur d'une arête latérale, et c'est une confusion fréquente.

La **formule d'Euler** permet de contrôler le dénombrement sur tout solide convexe :

$$S + F = A + 2$$

soit Sommets plus Faces égale Arêtes plus 2.

**Exercice corrigé**

Une pyramide a une base hexagonale. Compte ses faces, ses arêtes et ses sommets, puis vérifie la formule d'Euler.

*Correction.* Ici $n = 6$.

Faces : $6 + 1 = 7$, soit six triangles et un hexagone.

Arêtes : $2 \\times 6 = 12$.

Sommets : $6 + 1 = 7$.

Vérification d'Euler :

$$S + F = 7 + 7 = 14 \\qquad A + 2 = 12 + 2 = 14$$

Les deux membres sont égaux, donc le dénombrement est juste.
"""),

    interactif("Simulation : dénombrer une pyramide", "pyramide-denombrement",
               "Change le nombre de côtés de la base et compte à la main avant de comparer aux formules. Euler sert de contrôle."),

    texte("Aires et volume d'une pyramide régulière", """
Une pyramide est **régulière** lorsque sa base est un polygone régulier et que son sommet se projette au centre de la base. Les faces latérales sont alors des triangles isocèles identiques.

L'**apothème** de la pyramide est la hauteur d'une face latérale, mesurée depuis le sommet jusqu'au milieu d'une arête de base. Ne la confonds ni avec la hauteur de la pyramide, ni avec une arête latérale.

$$\\mathcal{A}_{\\text{lat}} = \\frac{\\mathcal{P}_{\\text{base}} \\times \\text{apothème}}{2}$$

$$\\mathcal{A}_{\\text{tot}} = \\mathcal{A}_{\\text{lat}} + \\mathcal{A}_{\\text{base}}$$

Pour le **volume**, une formule à retenir absolument :

$$\\mathcal{V} = \\frac{\\mathcal{A}_{\\text{base}} \\times h}{3}$$

Le tiers n'est pas arbitraire. Trois pyramides de même base et de même hauteur remplissent exactement un prisme de cette base et de cette hauteur. Une pyramide occupe donc le tiers du prisme qui la contient.

**Exercice corrigé**

Une pyramide régulière a une base carrée de 6 cm de côté, une hauteur de 8 cm et une apothème de 8,54 cm. Calcule son aire totale et son volume.

*Correction.* Aire de la base : $6 \\times 6 = 36$ cm². Périmètre de la base : $4 \\times 6 = 24$ cm.

$$\\mathcal{A}_{\\text{lat}} = \\frac{24 \\times 8{,}54}{2} = \\frac{204{,}96}{2} = 102{,}48 \\text{ cm}^2$$

$$\\mathcal{A}_{\\text{tot}} = 102{,}48 + 36 = 138{,}48 \\text{ cm}^2$$

Pour le volume :

$$\\mathcal{V} = \\frac{36 \\times 8}{3} = \\frac{288}{3} = 96 \\text{ cm}^3$$

Contrôle de bon sens : le prisme de même base et de même hauteur ferait $36 \\times 8 = 288$ cm³, et notre pyramide en fait bien le tiers.
"""),

    interactif("Simulation : la pyramide, tiers du prisme", "volume-pyramide-tiers",
               "Verse trois pyramides dans un prisme de même base et de même hauteur. Le prisme se remplit exactement."),

    texte("Le patron d'une pyramide régulière à base carrée", """
Le patron se compose du **carré de base** et de **quatre triangles isocèles** identiques, rabattus sur les côtés du carré.

Chaque triangle a pour base un côté du carré, et pour hauteur l'**apothème** de la pyramide.

Pour le construire, il faut donc connaître deux longueurs : le côté $c$ du carré, et l'apothème $a$.

Si l'énoncé ne donne que la hauteur $h$ de la pyramide, on calcule l'apothème par Pythagore. Le triangle formé par la hauteur, la demi-arête de base et l'apothème est rectangle :

$$a^2 = h^2 + \\left(\\frac{c}{2}\\right)^2$$

C'est l'étape que beaucoup d'élèves oublient, et sans elle le patron ne se referme pas.

**Exercice corrigé**

Une pyramide régulière à base carrée a un côté de base de 6 cm et une hauteur de 8 cm. Calcule l'apothème nécessaire pour tracer le patron.

*Correction.* La demi-arête de base vaut $6 \\div 2 = 3$ cm.

Le triangle rectangle est formé par la hauteur de 8 cm et cette demi-arête de 3 cm.

$$a^2 = 8^2 + 3^2 = 64 + 9 = 73$$

$$a = \\sqrt{73} \\approx 8{,}54 \\text{ cm}$$

**L'apothème mesure environ 8,54 cm.** C'est cette longueur qu'il faut reporter comme hauteur de chacun des quatre triangles du patron.

Remarque : l'apothème est plus grande que la hauteur de la pyramide, ce qui est normal puisqu'elle en est l'hypoténuse.
"""),

    interactif("Simulation : le patron de la pyramide", "patron-pyramide-carree",
               "Déplie et replie la pyramide, et calcule l'apothème par Pythagore avant de tracer les quatre triangles."),

    quiz("Quiz du chapitre 14", [
        {"question": "Une pyramide à base hexagonale possède combien d'arêtes ?",
         "choix": ["6", "7", "12", "18"],
         "bonne": 2,
         "explication": "2n = 12 arêtes : six à la base et six latérales."},
        {"question": "La formule d'Euler s'écrit :",
         "choix": ["$S + F = A + 2$", "$S + A = F + 2$", "$S = F + A$", "$S \\times F = A$"],
         "bonne": 0,
         "explication": "Sommets plus Faces égale Arêtes plus 2, et elle sert de contrôle de dénombrement."},
        {"question": "Le volume d'une pyramide vaut :",
         "choix": ["aire de la base × hauteur", "(aire de la base × hauteur) ÷ 2", "(aire de la base × hauteur) ÷ 3", "périmètre × hauteur"],
         "bonne": 2,
         "explication": "Trois pyramides de même base et de même hauteur remplissent exactement le prisme correspondant."},
        {"question": "Une pyramide de base carrée 6 cm et de hauteur 8 cm a pour volume :",
         "choix": ["288 cm³", "96 cm³", "144 cm³", "48 cm³"],
         "bonne": 1,
         "explication": "(36 × 8) ÷ 3 = 96 cm³. La valeur 288 cm³ serait celle du prisme."},
        {"question": "L'apothème d'une pyramide régulière est :",
         "choix": ["la hauteur de la pyramide", "la hauteur d'une face latérale", "une arête latérale", "le côté de la base"],
         "bonne": 1,
         "explication": "Elle sert à calculer l'aire latérale et à tracer le patron, et elle se calcule par Pythagore à partir de la hauteur."},
    ]),
])

# ===========================================================================
# Chapitre 15 : le cône de révolution
# ===========================================================================

ecrire(15, [
    texte("Décrire un cône de révolution", """
Un **cône de révolution** s'obtient en faisant tourner un triangle rectangle autour d'un de ses côtés de l'angle droit.

Il est défini par trois longueurs, liées entre elles.

Le **rayon** $r$ de sa base circulaire.

La **hauteur** $h$, distance du sommet $S$ au centre de la base.

La **génératrice** $g$, distance du sommet à un point du bord de la base.

Ces trois longueurs forment un triangle rectangle, d'où la relation fondamentale :

$$g^2 = r^2 + h^2$$

La génératrice est l'hypoténuse, donc toujours la plus longue des trois. Si tu trouves une génératrice plus courte que la hauteur, c'est que tu as confondu deux grandeurs.

**Exercice corrigé**

Un cône a un rayon de 6 cm et une hauteur de 8 cm. Calcule sa génératrice.

*Correction.* D'après la relation fondamentale :

$$g^2 = r^2 + h^2 = 6^2 + 8^2 = 36 + 64 = 100$$

$$g = 10 \\text{ cm}$$

**La génératrice mesure 10 cm.** On retrouve le triplet $(6 ; 8 ; 10)$.

Contrôle : $g = 10$ est bien supérieur à $h = 8$ et à $r = 6$. L'hypoténuse est la plus longue, comme attendu.
"""),

    interactif("Simulation : rayon, hauteur et génératrice", "cone-trois-longueurs",
               "Règle deux des trois longueurs et la troisième se calcule. Le triangle rectangle reste visible dans le cône."),

    texte("Le patron du cône", """
Le patron d'un cône se compose de deux pièces : le **disque de base**, de rayon $r$, et un **secteur circulaire** pour la surface latérale.

Ce secteur a pour rayon la **génératrice** $g$, et non le rayon de la base. C'est l'erreur la plus courante.

Son angle au centre se calcule par :

$$\\alpha = 360° \\times \\frac{r}{g}$$

Pourquoi ? Parce que l'arc du secteur doit, une fois enroulé, correspondre exactement au périmètre du disque de base. L'arc vaut $\\dfrac{\\alpha}{360} \\times 2\\pi g$, et le périmètre de la base vaut $2\\pi r$. En égalant les deux, on trouve la formule.

Plus le cône est pointu, plus $r$ est petit devant $g$, et plus le secteur est étroit.

**Exercice corrigé**

Un cône a un rayon de 6 cm et une génératrice de 10 cm. Quel est l'angle au centre du secteur de son patron ?

*Correction.*

$$\\alpha = 360° \\times \\frac{6}{10} = 360° \\times 0{,}6 = 216°$$

**L'angle au centre mesure 216 degrés.**

Vérification : l'arc du secteur mesure $\\dfrac{216}{360} \\times 2 \\times 3{,}14 \\times 10 = 0{,}6 \\times 62{,}8 = 37{,}68$ cm.

Le périmètre de la base mesure $2 \\times 3{,}14 \\times 6 = 37{,}68$ cm.

Les deux coïncident, donc le patron se referme exactement.
"""),

    interactif("Simulation : le patron du cône", "patron-cone-secteur",
               "Enroule et déroule le secteur. Vérifie que la longueur de son arc égale le périmètre du disque de base."),

    texte("Aires et volume du cône", """
Trois formules, et chacune a sa logique.

**L'aire latérale** est celle du secteur circulaire :

$$\\mathcal{A}_{\\text{lat}} = \\pi \\times r \\times g$$

Remarque qu'elle fait intervenir $r$ **et** $g$, pas la hauteur.

**L'aire totale** ajoute le disque de base :

$$\\mathcal{A}_{\\text{tot}} = \\pi r g + \\pi r^2$$

**Le volume** suit la même logique que la pyramide, puisqu'un cône est une pyramide dont la base est un disque :

$$\\mathcal{V} = \\frac{\\pi r^2 h}{3}$$

C'est donc le tiers du cylindre de même base et de même hauteur. Et ici c'est bien la **hauteur** qui intervient, pas la génératrice.

Un réflexe qui évite beaucoup d'erreurs : pour une aire latérale, c'est la génératrice ; pour un volume, c'est la hauteur.

**Exercice corrigé**

Un cône a un rayon de 6 cm, une hauteur de 8 cm et une génératrice de 10 cm. Calcule son aire totale et son volume.

*Correction.* Aire latérale :

$$\\mathcal{A}_{\\text{lat}} = 3{,}14 \\times 6 \\times 10 = 188{,}4 \\text{ cm}^2$$

Aire de la base :

$$\\pi r^2 = 3{,}14 \\times 36 = 113{,}04 \\text{ cm}^2$$

Aire totale : $188{,}4 + 113{,}04 = 301{,}44$ cm².

Volume :

$$\\mathcal{V} = \\frac{3{,}14 \\times 36 \\times 8}{3} = \\frac{904{,}32}{3} = 301{,}44 \\text{ cm}^3$$

Curiosité de cet exercice : l'aire totale et le volume donnent le même nombre, 301,44. Ce n'est qu'une coïncidence due aux valeurs choisies, et les unités diffèrent, cm² d'un côté, cm³ de l'autre.
"""),

    interactif("Simulation : le cône, tiers du cylindre", "volume-cone-tiers",
               "Verse trois cônes dans un cylindre de même base et de même hauteur, puis compare aire latérale et aire totale."),

    figure("Le cône de révolution et son patron", """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 230" width="400" height="230">
  <rect x="0" y="0" width="400" height="230" fill="#ffffff"/>
  <g>
    <path d="M 90 40 L 145 165 A 55 16 0 0 1 35 165 Z" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
    <ellipse cx="90" cy="165" rx="55" ry="16" fill="#bfdbfe" stroke="#2563eb" stroke-width="1.8"/>
    <line x1="90" y1="40" x2="90" y2="165" stroke="#15803d" stroke-width="1.6" stroke-dasharray="4 3"/>
    <line x1="90" y1="165" x2="145" y2="165" stroke="#b91c1c" stroke-width="1.6"/>
    <line x1="90" y1="40" x2="145" y2="165" stroke="#92400e" stroke-width="1.8"/>
    <text x="94" y="108" font-size="10" fill="#14532d">h = 8</text>
    <text x="104" y="180" font-size="10" fill="#7f1d1d">r = 6</text>
    <text x="126" y="96" font-size="10" fill="#92400e">g = 10</text>
    <text x="86" y="32" font-size="11" font-weight="700" fill="#0f172a">S</text>
  </g>
  <g>
    <path d="M 290 120 L 380 120 A 90 90 0 1 1 217 68 Z" fill="#fde68a" stroke="#92400e" stroke-width="1.8"/>
    <circle cx="290" cy="120" r="3.5" fill="#0f172a"/>
    <text x="296" y="116" font-size="9" fill="#0f172a">O</text>
    <text x="330" y="134" font-size="9" fill="#92400e">g = 10</text>
    <text x="243" y="196" font-size="10" font-weight="700" fill="#92400e">alpha = 216 degres</text>
    <ellipse cx="300" cy="212" rx="26" ry="8" fill="#bfdbfe" stroke="#2563eb" stroke-width="1.4"/>
    <text x="332" y="216" font-size="9" fill="#1e3a8a">disque de base</text>
  </g>
  <text x="200" y="20" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Le cone et son patron</text>
</svg>"""),

    quiz("Quiz du chapitre 15", [
        {"question": "Dans un cône, la relation entre rayon, hauteur et génératrice est :",
         "choix": ["$g = r + h$", "$g^2 = r^2 + h^2$", "$h^2 = r^2 + g^2$", "$r^2 = g^2 + h^2$"],
         "bonne": 1,
         "explication": "La génératrice est l'hypoténuse du triangle rectangle formé par le rayon et la hauteur."},
        {"question": "Un cône de rayon 6 cm et de hauteur 8 cm a une génératrice de :",
         "choix": ["10 cm", "14 cm", "2 cm", "100 cm"],
         "bonne": 0,
         "explication": "g² = 36 + 64 = 100, donc g = 10 cm. C'est le triplet (6 ; 8 ; 10)."},
        {"question": "L'angle au centre du secteur du patron vaut :",
         "choix": ["$360 \\times \\dfrac{g}{r}$", "$360 \\times \\dfrac{r}{g}$", "$180 \\times \\dfrac{r}{g}$", "$360 \\times \\dfrac{h}{g}$"],
         "bonne": 1,
         "explication": "L'arc du secteur doit égaler le périmètre de la base, ce qui donne cette fraction du tour."},
        {"question": "L'aire latérale d'un cône vaut :",
         "choix": ["$\\pi r h$", "$\\pi r g$", "$\\pi r^2$", "$2\\pi r g$"],
         "bonne": 1,
         "explication": "Pour une aire latérale, c'est la génératrice qui intervient, jamais la hauteur."},
        {"question": "Le volume d'un cône vaut :",
         "choix": ["$\\pi r^2 h$", "$\\dfrac{\\pi r^2 h}{3}$", "$\\dfrac{\\pi r^2 g}{3}$", "$\\pi r g h$"],
         "bonne": 1,
         "explication": "C'est le tiers du cylindre de même base et de même hauteur, et c'est bien la hauteur qui intervient."},
    ]),
])
