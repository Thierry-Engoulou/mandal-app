# -*- coding: utf-8 -*-
"""Fin du module 7 et module 8 — chapitres 13 à 16 : repérage, prisme, sphère."""
from build5 import texte, figure, interactif, quiz, ecrire

# ===========================================================================
# Chapitre 13 — Le repérage d'un point sur une droite
# ===========================================================================

ecrire(13, [
    texte("Abscisse et distance à zéro", """
Une droite graduée a trois ingrédients : une origine, notée $O$, un sens de parcours, et une unité de longueur.

Tout point $M$ de cette droite est alors repéré par un seul nombre, son **abscisse**, notée $x_M$. On écrit $M(x_M)$.

Les points situés dans le sens de parcours ont une abscisse positive, les autres une abscisse négative. L'origine a pour abscisse 0.

La **distance à zéro** de $x_M$ est la longueur $OM$. C'est le nombre sans son signe.

Deux points ayant des abscisses **opposées**, comme $-4$ et $+4$, sont à la même distance de l'origine, de part et d'autre.

**Exercice corrigé**

Sur une droite graduée d'unité 1 cm, place les points $A(-3)$, $B(2{,}5)$ et $C(-3)$. Que remarques-tu ? Donne la distance à zéro de chacun.

*Correction.* $A$ et $C$ ont la même abscisse $-3$ : ce sont donc **le même point**. Un point n'a qu'une seule abscisse, et une abscisse ne désigne qu'un seul point.

Distance à zéro de $A$ : $OA = 3$ cm. Distance à zéro de $B$ : $OB = 2{,}5$ cm.

Remarque : $A$ est plus loin de l'origine que $B$, bien que son abscisse soit plus petite. La distance ne tient pas compte du signe.
"""),

    interactif("Simulation : lire et placer une abscisse", "abscisse-droite-graduee",
               "Place des points à partir de leur abscisse, puis lis l'abscisse de points déjà posés. Change l'unité et regarde ce qui change — et ce qui ne change pas."),

    texte("La distance entre deux points", """
Pour calculer la distance entre deux points $A$ et $B$ d'une droite graduée, on soustrait les abscisses — mais toujours dans le bon sens.

$$AB = |x_B - x_A|$$

Les barres signifient « distance à zéro du résultat », c'est-à-dire sans le signe. En pratique, retiens la formule parlante :

$$AB = \\text{la plus grande abscisse} - \\text{la plus petite}$$

Une distance est **toujours positive**. Si tu trouves un résultat négatif, tu as soustrait à l'envers : change simplement le signe.

Et l'abscisse du **milieu** $I$ de $[AB]$ est la demi-somme :

$$x_I = \\frac{x_A + x_B}{2}$$

**Exercice corrigé**

Soit $A(-4)$ et $B(7)$. Calcule $AB$, puis l'abscisse du milieu $I$ de $[AB]$.

*Correction.* La plus grande abscisse est 7, la plus petite est $-4$ :

$$AB = 7 - (-4) = 7 + 4 = 11$$

Attention au double signe moins : soustraire $-4$ revient à ajouter 4. C'est l'erreur la plus courante de ce calcul.

Pour le milieu :

$$x_I = \\frac{-4 + 7}{2} = \\frac{3}{2} = 1{,}5$$

Contrôle : $I$ doit être à égale distance de $A$ et de $B$. $IA = 1{,}5 - (-4) = 5{,}5$ et $IB = 7 - 1{,}5 = 5{,}5$. C'est juste, et $5{,}5$ est bien la moitié de 11.
"""),

    interactif("Simulation : distance et milieu", "distance-milieu-abscisses",
               "Déplace A et B sur la droite. La distance et le milieu se recalculent, et le double signe moins est mis en évidence quand il apparaît."),

    texte("Ranger des décimaux relatifs sur la droite", """
La droite graduée est le meilleur outil pour ranger des nombres relatifs, parce qu'elle rend la règle évidente : **le plus petit est le plus à gauche**.

Plus besoin de se demander si $-5$ est plus grand que $-2$ : il suffit de les placer. $-5$ est à gauche de $-2$, donc $-5 < -2$.

Pour placer un décimal, découpe l'intervalle entre deux entiers. Pour $-3{,}4$, il faut aller entre $-3$ et $-4$, et plus précisément à quatre dixièmes après $-3$ en allant vers la gauche.

Un piège fréquent : entre $-2{,}5$ et $-2{,}05$, lequel est le plus grand ? Compare d'abord les distances à zéro : $2{,}5 > 2{,}05$. Donc $-2{,}5$ est plus loin à gauche, donc plus petit. Autrement dit $-2{,}5 < -2{,}05$.

**Exercice corrigé**

Range dans l'ordre décroissant : $-1{,}8$ ; $0{,}3$ ; $-0{,}9$ ; $2$ ; $-2{,}1$.

*Correction.* Décroissant signifie du plus grand au plus petit, donc de droite à gauche sur la droite graduée.

Les positifs d'abord, du plus grand : 2, puis $0{,}3$.

Puis les négatifs, du plus proche de zéro au plus éloigné : $-0{,}9$, puis $-1{,}8$, puis $-2{,}1$.

$$2 > 0{,}3 > -0{,}9 > -1{,}8 > -2{,}1$$
"""),

    interactif("Simulation : ranger sur la droite", "ranger-decimaux-relatifs",
               "Place les nombres puis range-les. Le classement se vérifie tout seul : il suffit de lire la droite de gauche à droite."),

    quiz("Quiz du chapitre 13", [
        {"question": "La distance à zéro de $-7{,}2$ vaut :",
         "choix": ["−7,2", "7,2", "0", "14,4"],
         "bonne": 1,
         "explication": "La distance à zéro est le nombre sans son signe, et elle est toujours positive."},
        {"question": "Soit $A(-4)$ et $B(7)$. Combien vaut $AB$ ?",
         "choix": ["3", "11", "−11", "28"],
         "bonne": 1,
         "explication": "AB = 7 − (−4) = 7 + 4 = 11. La réponse 3 vient d'une addition des abscisses au lieu de la soustraction."},
        {"question": "L'abscisse du milieu de [AB] avec $A(-4)$ et $B(7)$ est :",
         "choix": ["1,5", "11", "5,5", "3"],
         "bonne": 0,
         "explication": "C'est la demi-somme : (−4 + 7) ÷ 2 = 1,5. La valeur 5,5 est la moitié de la distance, pas l'abscisse."},
        {"question": "Lequel de ces nombres est le plus grand ?",
         "choix": ["−2,5", "−2,05", "−3", "−2,9"],
         "bonne": 1,
         "explication": "Entre négatifs, le plus grand est le plus proche de zéro : 2,05 est la plus petite distance à zéro."},
        {"question": "Une distance entre deux points peut-elle être négative ?",
         "choix": ["Oui, si les deux abscisses sont négatives", "Non, jamais", "Oui, si on soustrait à l'envers", "Seulement à gauche de l'origine"],
         "bonne": 1,
         "explication": "Une distance est toujours positive. Un résultat négatif signale simplement qu'on a soustrait dans le mauvais sens."},
    ]),
])

# ===========================================================================
# Chapitre 14 — Le repérage d'un point sur un quadrillage
# ===========================================================================

ecrire(14, [
    texte("Lire et placer des coordonnées", """
Sur une droite, un seul nombre suffisait. Sur un quadrillage, il en faut **deux**.

Un repère du plan est formé de deux axes gradués perpendiculaires qui se coupent à l'**origine** $O$. L'axe horizontal porte les **abscisses**, l'axe vertical porte les **ordonnées**.

Un point $M$ est alors repéré par un **couple** de coordonnées, noté $M(x ; y)$ : d'abord l'abscisse, ensuite l'ordonnée. En 5ème, $x$ et $y$ sont des entiers naturels.

**L'ordre compte.** Le point $(3 ; 5)$ et le point $(5 ; 3)$ ne sont pas le même point. Pour ne pas te tromper, retiens que l'abscisse se lit en marchant, et l'ordonnée en montant. On avance, puis on monte.

L'origine a pour coordonnées $(0 ; 0)$.

**Exercice corrigé**

Place les points $A(2 ; 5)$, $B(5 ; 2)$ et $C(0 ; 4)$ dans un repère, puis dis ce qui distingue $A$ de $B$.

*Correction.* Pour $A$ : on avance de 2 vers la droite, puis on monte de 5.

Pour $B$ : on avance de 5, puis on monte de 2.

$A$ et $B$ sont donc **deux points différents**, symétriques par rapport à la diagonale du repère. Inverser les coordonnées change le point : c'est pourquoi on dit un couple et non une paire.

Pour $C(0 ; 4)$ : l'abscisse est nulle, donc le point est **sur l'axe vertical**, à 4 unités au-dessus de l'origine. Tout point de l'axe des ordonnées a une abscisse nulle.
"""),

    interactif("Simulation : lire et placer un point", "coordonnees-quadrillage",
               "Place des points à partir de leurs coordonnées, et lis celles de points déjà posés. Essaie d'inverser x et y : tu verras le point sauter ailleurs."),

    texte("Utiliser le repérage en géométrie", """
Le quadrillage n'est pas qu'un jeu de lecture : il permet de **vérifier** des propriétés sans règle ni compas.

Deux points ont la même abscisse ? Alors le segment qui les joint est **vertical**.

Deux points ont la même ordonnée ? Le segment est **horizontal**.

Pour la **longueur** d'un segment horizontal ou vertical, on soustrait les coordonnées qui changent. Entre $A(2 ; 5)$ et $B(7 ; 5)$ : $AB = 7 - 2 = 5$ unités.

Pour le **milieu** d'un segment, on prend la demi-somme de chaque coordonnée, séparément :

$$x_I = \\frac{x_A + x_B}{2} \\qquad y_I = \\frac{y_A + y_B}{2}$$

Et pour reconnaître un rectangle ou un carré, on compte les carreaux : les côtés opposés doivent être de même longueur, et les côtés consécutifs perpendiculaires, donc l'un horizontal et l'autre vertical.

**Exercice corrigé**

$A(1 ; 2)$, $B(6 ; 2)$, $C(6 ; 5)$ et $D(1 ; 5)$. Quelle est la nature de $ABCD$ ? Calcule son aire.

*Correction.* $A$ et $B$ ont la même ordonnée 2 : $[AB]$ est horizontal, de longueur $6 - 1 = 5$.

$B$ et $C$ ont la même abscisse 6 : $[BC]$ est vertical, de longueur $5 - 2 = 3$.

De même $[DC]$ est horizontal de longueur 5, et $[AD]$ est vertical de longueur 3.

Les côtés consécutifs sont donc perpendiculaires, et les côtés opposés égaux : **$ABCD$ est un rectangle** de 5 sur 3.

$$\\mathcal{A} = 5 \\times 3 = 15 \\text{ unités d'aire}$$

Ce n'est pas un carré, puisque $5 \\neq 3$.
"""),

    interactif("Simulation : des coordonnées à la figure", "figure-sur-quadrillage",
               "Pose quatre points et regarde la figure se fermer. La simulation annonce sa nature et son aire, à vérifier en comptant les carreaux."),

    figure("Un repère du plan avec trois points", """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 340 280" width="340" height="280">
  <rect x="0" y="0" width="340" height="280" fill="#ffffff"/>
  <g stroke="#e2e8f0" stroke-width="1">
    <line x1="40" y1="240" x2="320" y2="240"/><line x1="40" y1="205" x2="320" y2="205"/>
    <line x1="40" y1="170" x2="320" y2="170"/><line x1="40" y1="135" x2="320" y2="135"/>
    <line x1="40" y1="100" x2="320" y2="100"/><line x1="40" y1="65" x2="320" y2="65"/>
    <line x1="40" y1="30" x2="320" y2="30"/>
    <line x1="75" y1="20" x2="75" y2="240"/><line x1="110" y1="20" x2="110" y2="240"/>
    <line x1="145" y1="20" x2="145" y2="240"/><line x1="180" y1="20" x2="180" y2="240"/>
    <line x1="215" y1="20" x2="215" y2="240"/><line x1="250" y1="20" x2="250" y2="240"/>
    <line x1="285" y1="20" x2="285" y2="240"/>
  </g>
  <line x1="40" y1="240" x2="325" y2="240" stroke="#334155" stroke-width="2"/>
  <line x1="40" y1="240" x2="40" y2="20" stroke="#334155" stroke-width="2"/>
  <text x="30" y="255" font-size="10" fill="#475569">0</text>
  <text x="72" y="255" font-size="10" fill="#475569">1</text>
  <text x="107" y="255" font-size="10" fill="#475569">2</text>
  <text x="142" y="255" font-size="10" fill="#475569">3</text>
  <text x="177" y="255" font-size="10" fill="#475569">4</text>
  <text x="212" y="255" font-size="10" fill="#475569">5</text>
  <text x="247" y="255" font-size="10" fill="#475569">6</text>
  <text x="282" y="255" font-size="10" fill="#475569">7</text>
  <text x="28" y="209" font-size="10" fill="#475569">1</text>
  <text x="28" y="174" font-size="10" fill="#475569">2</text>
  <text x="28" y="139" font-size="10" fill="#475569">3</text>
  <text x="28" y="104" font-size="10" fill="#475569">4</text>
  <text x="28" y="69" font-size="10" fill="#475569">5</text>
  <text x="28" y="34" font-size="10" fill="#475569">6</text>
  <circle cx="110" cy="65" r="4.5" fill="#b91c1c"/>
  <text x="117" y="60" font-size="11" font-weight="700" fill="#7f1d1d">A(2 ; 5)</text>
  <circle cx="215" cy="170" r="4.5" fill="#15803d"/>
  <text x="222" y="166" font-size="11" font-weight="700" fill="#14532d">B(5 ; 2)</text>
  <circle cx="40" cy="100" r="4.5" fill="#7c3aed"/>
  <text x="47" y="95" font-size="11" font-weight="700" fill="#5b21b6">C(0 ; 4)</text>
  <text x="290" y="232" font-size="10" fill="#334155">abscisses</text>
  <text x="46" y="18" font-size="10" fill="#334155">ordonnées</text>
</svg>"""),

    quiz("Quiz du chapitre 14", [
        {"question": "Dans le couple $(3 ; 5)$, le nombre 3 est :",
         "choix": ["l'ordonnée", "l'abscisse", "la distance à zéro", "le milieu"],
         "bonne": 1,
         "explication": "L'abscisse se lit en premier, sur l'axe horizontal. On avance, puis on monte."},
        {"question": "Les points $(3 ; 5)$ et $(5 ; 3)$ sont :",
         "choix": ["le même point", "deux points différents", "toujours alignés avec l'origine", "symétriques par rapport à l'axe vertical"],
         "bonne": 1,
         "explication": "L'ordre des coordonnées compte : inverser x et y donne un autre point."},
        {"question": "Un point d'abscisse nulle se trouve :",
         "choix": ["sur l'axe horizontal", "sur l'axe vertical", "à l'origine", "en dehors du repère"],
         "bonne": 1,
         "explication": "Abscisse nulle veut dire qu'on n'avance pas : le point reste sur l'axe vertical."},
        {"question": "La longueur du segment joignant $A(2 ; 5)$ et $B(7 ; 5)$ vaut :",
         "choix": ["5", "9", "12", "2"],
         "bonne": 0,
         "explication": "Les ordonnées sont égales, donc le segment est horizontal et sa longueur est 7 − 2 = 5."},
        {"question": "$A(1 ; 2)$, $B(6 ; 2)$, $C(6 ; 5)$, $D(1 ; 5)$ forment :",
         "choix": ["un carré", "un rectangle de 5 sur 3", "un losange", "un trapèze quelconque"],
         "bonne": 1,
         "explication": "Les côtés sont alternativement horizontaux de longueur 5 et verticaux de longueur 3 : c'est un rectangle, pas un carré."},
    ]),
])

# ===========================================================================
# Chapitre 15 — Le prisme droit
# ===========================================================================

ecrire(15, [
    texte("Décrire un prisme droit", """
Un **prisme droit** est un solide formé de deux **bases** polygonales, parallèles et superposables, reliées par des **faces latérales rectangulaires** perpendiculaires aux bases.

Si la base a $n$ côtés, tu peux tout compter sans dessiner.

Nombre de faces latérales : $n$, une par côté de la base.

Nombre total de faces : $n + 2$, en ajoutant les deux bases.

Nombre d'arêtes : $3n$ — $n$ sur chaque base, et $n$ arêtes latérales.

Nombre de sommets : $2n$, les sommets des deux bases.

La **hauteur** du prisme est la distance entre les deux bases, c'est-à-dire la longueur d'une arête latérale.

Remarque utile : le pavé droit que tu connais depuis la 6ème est un prisme droit dont la base est un rectangle. Le cube aussi.

**Exercice corrigé**

Un prisme droit a pour base un pentagone. Combien a-t-il de faces, d'arêtes et de sommets ?

*Correction.* La base a $n = 5$ côtés.

Faces : $n + 2 = 5 + 2 = 7$ faces, dont 5 rectangulaires et 2 pentagonales.

Arêtes : $3n = 3 \\times 5 = 15$ arêtes.

Sommets : $2n = 2 \\times 5 = 10$ sommets.

Contrôle possible avec la relation d'Euler, $S - A + F = 2$ : $10 - 15 + 7 = 2$. C'est juste.
"""),

    interactif("Simulation : compter les faces, arêtes et sommets", "prisme-denombrement",
               "Change le nombre de côtés de la base et regarde le solide se transformer. Compte à la main, puis compare aux formules."),

    texte("Les aires du prisme droit", """
Déplie le prisme et tout devient simple. Son patron est fait de deux bases identiques, et d'un grand rectangle qui fait le tour.

**L'aire latérale** est l'aire de ce grand rectangle. Sa largeur est le périmètre de la base, sa hauteur est celle du prisme :

$$\\mathcal{A}_{\\text{lat}} = \\mathcal{P}_{\\text{base}} \\times h$$

**L'aire totale** ajoute les deux bases :

$$\\mathcal{A}_{\\text{tot}} = \\mathcal{A}_{\\text{lat}} + 2 \\times \\mathcal{A}_{\\text{base}}$$

C'est la même idée que pour le cylindre : ce qui fait le tour se déplie en rectangle, et ce qui ferme se compte deux fois.

**Exercice corrigé**

Un prisme droit a pour base un triangle de côtés 3 cm, 4 cm et 5 cm, d'aire 6 cm². Sa hauteur est de 10 cm. Calcule son aire latérale, puis son aire totale.

*Correction.* Le périmètre de la base vaut $3 + 4 + 5 = 12$ cm.

$$\\mathcal{A}_{\\text{lat}} = 12 \\times 10 = 120 \\text{ cm}^2$$

$$\\mathcal{A}_{\\text{tot}} = 120 + 2 \\times 6 = 120 + 12 = 132 \\text{ cm}^2$$

**L'aire totale est de 132 cm².**

Remarque : le triangle de côtés 3, 4 et 5 est rectangle, et son aire vaut bien $\\dfrac{3 \\times 4}{2} = 6$ cm².
"""),

    interactif("Simulation : déplier le prisme", "patron-prisme-droit",
               "Déplie et replie le prisme. La largeur du grand rectangle est le périmètre de la base : vérifie-le en comptant."),

    texte("Le volume du prisme droit", """
Le volume d'un prisme droit obéit à la règle la plus générale de la géométrie dans l'espace :

$$\\mathcal{V} = \\mathcal{A}_{\\text{base}} \\times h$$

L'idée est la même que pour le pavé : on empile des tranches identiques, toutes de la forme de la base. Il y en a autant que la hauteur l'autorise.

Cette formule marche pour le pavé droit, pour le cube, pour le prisme à base triangulaire, et même pour le cylindre — dont la base est un disque. C'est pour cela qu'il vaut mieux la retenir sous cette forme que sous la forme « longueur fois largeur fois hauteur », qui ne vaut que pour le pavé.

Attention aux unités. Une aire est en cm², un volume en cm³. Et pour les contenances : $1 \\text{ L} = 1 \\text{ dm}^3 = 1000 \\text{ cm}^3$.

**Exercice corrigé**

Une rigole en béton a la forme d'un prisme droit dont la base est un trapèze d'aire 0,45 m². Elle mesure 12 m de long. Quel volume de terre a-t-il fallu creuser, et combien cela fait-il de litres ?

*Correction.* Ici la hauteur du prisme est sa longueur, 12 m.

$$\\mathcal{V} = 0{,}45 \\times 12 = 5{,}4 \\text{ m}^3$$

Pour les litres : $1 \\text{ m}^3 = 1000 \\text{ L}$, donc

$$5{,}4 \\text{ m}^3 = 5400 \\text{ L}$$

**Il a fallu creuser 5,4 m³, soit 5 400 litres.**
"""),

    interactif("Simulation : empiler les tranches", "volume-prisme",
               "Choisis la forme de la base, puis empile les tranches une à une. Le volume se construit en même temps que le solide."),

    quiz("Quiz du chapitre 15", [
        {"question": "Un prisme droit dont la base a 5 côtés possède combien de faces ?",
         "choix": ["5", "7", "10", "15"],
         "bonne": 1,
         "explication": "n + 2 = 5 + 2 = 7 faces : cinq rectangles latéraux et deux pentagones."},
        {"question": "Combien d'arêtes a un prisme droit à base pentagonale ?",
         "choix": ["10", "12", "15", "20"],
         "bonne": 2,
         "explication": "3n = 15 arêtes : cinq en haut, cinq en bas, cinq verticales."},
        {"question": "L'aire latérale d'un prisme droit vaut :",
         "choix": ["aire de la base × hauteur", "périmètre de la base × hauteur", "2 × aire de la base", "périmètre × périmètre"],
         "bonne": 1,
         "explication": "La face latérale dépliée est un rectangle de largeur égale au périmètre de la base."},
        {"question": "Le volume d'un prisme droit vaut :",
         "choix": ["périmètre de la base × hauteur", "aire de la base × hauteur", "aire totale × hauteur", "longueur × largeur × hauteur"],
         "bonne": 1,
         "explication": "Aire de la base fois hauteur, car on empile des tranches identiques à la base. La dernière formule ne vaut que pour le pavé."},
        {"question": "Un prisme de base 0,45 m² et de longueur 12 m a un volume de :",
         "choix": ["5,4 m³", "54 m³", "5,4 m²", "0,0375 m³"],
         "bonne": 0,
         "explication": "0,45 × 12 = 5,4 m³, soit 5 400 litres. Un volume s'exprime en m³, pas en m²."},
    ]),
])

# ===========================================================================
# Chapitre 16 — La sphère et la boule
# ===========================================================================

ecrire(16, [
    texte("La sphère et la boule : deux objets différents", """
C'est la distinction centrale du chapitre, et elle revient à chaque examen.

La **sphère** $\\mathcal{S}(O ; r)$ est l'ensemble des points $M$ de l'espace tels que $OM = r$. C'est une **surface**, comme la peau d'un ballon. Elle est creuse.

La **boule** $\\mathcal{B}(O ; r)$ est l'ensemble des points $M$ tels que $OM \\leqslant r$. C'est un **volume plein**, comme une bille ou une mangue.

Le rapport entre les deux est exactement celui du cercle et du disque, mais dans l'espace.

Vocabulaire associé : le **centre** $O$, le **rayon** $r$, et le **diamètre** qui vaut $2r$ et passe par le centre.

Un plan qui coupe une sphère donne un **cercle**. Si le plan passe par le centre, ce cercle a le même rayon que la sphère : c'est un **grand cercle**. Sur la Terre, l'équateur est un grand cercle.

**Exercice corrigé**

Une bille a un rayon de 1,2 cm. Si l'on parle de la quantité de verre qu'elle contient, parle-t-on de la sphère ou de la boule ? Et si l'on parle de la peinture pour la recouvrir ?

*Correction.* La quantité de verre est une quantité de matière qui remplit l'objet : c'est un **volume**, donc on parle de la **boule**.

La peinture recouvre seulement la surface extérieure : c'est une **aire**, donc on parle de la **sphère**.

Retiens le réflexe : recouvrir, peindre, emballer renvoient à la sphère et à une aire en cm². Remplir, contenir, peser renvoient à la boule et à un volume en cm³.
"""),

    interactif("Simulation : sphère ou boule ?", "sphere-ou-boule",
               "Pour chaque situation proposée, choisis entre la surface et le volume. La simulation montre la coupe du solide pour t'aider à trancher."),

    texte("L'aire de la sphère", """
L'aire d'une sphère de rayon $r$ est donnée par :

$$\\mathcal{A} = 4 \\times \\pi \\times r^2$$

Elle s'exprime en unités d'aire : cm², m².

Une façon de la retenir : c'est exactement **quatre fois l'aire du grand cercle**, qui vaut $\\pi r^2$. Un fabricant de ballons doit donc découper l'équivalent de quatre disques pour en couvrir un seul.

Attention au carré : c'est $r^2$, pas $r$. Si le rayon double, l'aire est multipliée par **quatre**, pas par deux.

En 5ème, on prend $\\pi \\approx 3{,}14$ sauf indication contraire, et on précise toujours qu'il s'agit d'une valeur approchée.

**Exercice corrigé**

Un ballon a un diamètre de 22 cm. Quelle est l'aire de sa surface, arrondie au cm² ?

*Correction.* Le rayon est la moitié du diamètre :

$$r = \\frac{22}{2} = 11 \\text{ cm}$$

$$\\mathcal{A} = 4 \\times 3{,}14 \\times 11^2 = 4 \\times 3{,}14 \\times 121$$

$$\\mathcal{A} = 12{,}56 \\times 121 = 1519{,}76 \\text{ cm}^2$$

**L'aire vaut environ 1 520 cm².**

Le piège de cet exercice est d'utiliser 22 au lieu de 11 : on trouverait quatre fois trop. Lis toujours si l'énoncé donne le rayon ou le diamètre.
"""),

    interactif("Simulation : quatre fois le grand cercle", "aire-sphere",
               "Fais varier le rayon et compare l'aire de la sphère à celle de son grand cercle. Le rapport reste bloqué sur 4."),

    texte("Le volume de la boule", """
Le volume d'une boule de rayon $r$ est :

$$\\mathcal{V} = \\frac{4}{3} \\times \\pi \\times r^3$$

Il s'exprime en unités de volume : cm³, m³, et se convertit en litres avec $1 \\text{ L} = 1000 \\text{ cm}^3$.

Cette fois c'est $r^3$, le rayon au cube. Conséquence spectaculaire : si le rayon double, le volume est multiplié par **huit**. C'est pourquoi une mangue deux fois plus large pèse huit fois plus lourd, à matière égale.

Méthode de calcul sans se tromper : calcule d'abord $r^3$, multiplie par $\\pi$, multiplie par 4, puis divise par 3. En quatre temps, dans cet ordre.

**Exercice corrigé**

Un réservoir sphérique a un rayon de 1,5 m. Quel est son volume en m³, puis en litres ?

*Correction.* Calculons $r^3$ d'abord :

$$1{,}5^3 = 1{,}5 \\times 1{,}5 \\times 1{,}5 = 3{,}375$$

Puis :

$$\\mathcal{V} = \\frac{4}{3} \\times 3{,}14 \\times 3{,}375 = \\frac{4 \\times 3{,}14 \\times 3{,}375}{3} = \\frac{42{,}39}{3} = 14{,}13$$

Le volume vaut environ **14,13 m³**.

Pour les litres : $1 \\text{ m}^3 = 1000 \\text{ L}$, donc le réservoir contient environ **14 130 litres**.

Contrôle de bon sens : une sphère de 3 m de diamètre tient dans un cube de 3 m d'arête, qui fait 27 m³. Nos 14 m³ représentent un peu plus de la moitié, ce qui est l'ordre de grandeur attendu.
"""),

    interactif("Simulation : le volume au cube", "volume-boule",
               "Double le rayon et regarde le volume être multiplié par huit. Compare aussi la boule au cube qui la contient."),

    quiz("Quiz du chapitre 16", [
        {"question": "La sphère $\\mathcal{S}(O ; r)$ est l'ensemble des points M tels que :",
         "choix": ["$OM \\leqslant r$", "$OM = r$", "$OM < r$", "$OM \\geqslant r$"],
         "bonne": 1,
         "explication": "La sphère est la surface, donc l'égalité stricte. L'inégalité large décrit la boule, qui est pleine."},
        {"question": "Pour calculer la peinture nécessaire à recouvrir un ballon, on calcule :",
         "choix": ["le volume de la boule", "l'aire de la sphère", "le périmètre du grand cercle", "le diamètre"],
         "bonne": 1,
         "explication": "Recouvrir est une question de surface, donc d'aire, exprimée en cm²."},
        {"question": "L'aire d'une sphère de rayon r vaut :",
         "choix": ["$\\pi r^2$", "$4\\pi r^2$", "$\\frac{4}{3}\\pi r^3$", "$2\\pi r$"],
         "bonne": 1,
         "explication": "C'est quatre fois l'aire du grand cercle. La troisième formule est le volume de la boule."},
        {"question": "Un ballon de diamètre 22 cm a une aire d'environ :",
         "choix": ["1 520 cm²", "6 079 cm²", "380 cm²", "1 520 cm³"],
         "bonne": 0,
         "explication": "Le rayon vaut 11 cm, et 4 × 3,14 × 121 ≈ 1 520 cm². Utiliser 22 au lieu de 11 donnerait quatre fois trop."},
        {"question": "Si le rayon d'une boule double, son volume est multiplié par :",
         "choix": ["2", "4", "8", "6"],
         "bonne": 2,
         "explication": "Le volume dépend de r³, et 2³ = 8. L'aire, elle, dépend de r² et serait multipliée par 4."},
    ]),
])
