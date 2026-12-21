# -*- coding: utf-8 -*-
"""Fin du module 11, chapitres 9 a 12 : cercle, vecteurs, translation, reperage."""
from build4 import texte, figure, interactif, quiz, ecrire

# ===========================================================================
# Chapitre 9 : le cercle
# ===========================================================================

ecrire(9, [
    texte("Positions relatives d'une droite et d'un cercle", """
Soit un cercle $\\mathcal{C}(O ; r)$ et une droite $(d)$. Tout se décide en comparant $r$ à la distance $d$ du centre à la droite, c'est-à-dire la longueur $OH$ où $H$ est le pied de la perpendiculaire.

**Si $d > r$** : la droite est **extérieure** au cercle. Aucun point commun.

**Si $d = r$** : la droite est **tangente** au cercle, en $H$. Un seul point commun, et $(d)$ est perpendiculaire à $(OH)$.

**Si $d < r$** : la droite est **sécante** au cercle. Deux points communs.

Le cas tangent est le plus riche, parce qu'il donne un angle droit gratuitement, et un angle droit ouvre la porte à Pythagore.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 5 cm. Une droite $(d)$ est telle que la distance de $O$ à $(d)$ vaut 5 cm. Un point $M$ de $(d)$ est à 13 cm de $O$. Calcule la distance de $M$ au point de contact.

*Correction.* Comme la distance du centre à la droite vaut exactement le rayon, $(d)$ est **tangente** au cercle, en un point $H$ tel que $OH = 5$ cm.

La tangente est perpendiculaire au rayon au point de contact, donc le triangle $OHM$ est rectangle en $H$.

D'après le théorème de Pythagore :

$$OM^2 = OH^2 + HM^2$$

$$13^2 = 5^2 + HM^2$$

$$HM^2 = 169 - 25 = 144 \\quad \\text{donc} \\quad HM = 12 \\text{ cm}$$

Tu reconnais le triplet $(5 ; 12 ; 13)$.
"""),

    interactif("Simulation : la droite qui s'approche du cercle", "droite-cercle-positions",
               "Rapproche la droite du centre et surveille la distance. Les trois positions se succèdent, avec leurs valeurs charnières."),

    texte("Construire les tangentes à un cercle", """
Deux constructions sont au programme.

**La tangente en un point $A$ du cercle.** C'est immédiat : on trace le rayon $[OA]$, puis la perpendiculaire à $(OA)$ passant par $A$. Une seule tangente existe en chaque point du cercle.

**Les tangentes issues d'un point $P$ extérieur.** Là, il y en a exactement **deux**, et la construction repose sur une idée élégante.

Si $T$ est un point de contact, alors l'angle $\\widehat{OTP}$ est droit. Donc $T$ voit le segment $[OP]$ sous un angle droit, donc $T$ appartient au **cercle de diamètre $[OP]$**.

D'où la méthode : on trace le cercle de diamètre $[OP]$, et il coupe le cercle de départ en deux points, qui sont les deux points de contact.

Propriété utile : les deux tangentes issues de $P$ ont la même longueur, $PT_1 = PT_2$.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 6 cm. Un point $P$ est tel que $OP = 10$ cm. Calcule la longueur des tangentes issues de $P$.

*Correction.* Soit $T$ un point de contact. Le triangle $OTP$ est rectangle en $T$, puisque la tangente est perpendiculaire au rayon.

$$OP^2 = OT^2 + TP^2$$

$$10^2 = 6^2 + TP^2$$

$$TP^2 = 100 - 36 = 64 \\quad \\text{donc} \\quad TP = 8 \\text{ cm}$$

**Les deux tangentes issues de $P$ mesurent 8 cm chacune.** Encore un triplet connu, $(6 ; 8 ; 10)$.
"""),

    interactif("Simulation : les deux tangentes depuis un point", "tangentes-point-exterieur",
               "Trace le cercle de diamètre OP et regarde apparaître les deux points de contact. Approche P du cercle : les deux tangentes se rejoignent."),

    texte("Angle au centre et longueur d'arc", """
Un **angle au centre** a son sommet au centre du cercle. Il **intercepte** un arc, celui qui est compris entre ses deux côtés.

**Propriété.** Dans un même cercle, deux angles au centre égaux interceptent deux arcs de même longueur, et réciproquement.

C'est logique : l'arc est proportionnel à l'angle. Un angle deux fois plus grand découpe un arc deux fois plus long.

D'où la formule de la **longueur d'un arc** intercepté par un angle au centre de mesure $\\alpha$ :

$$\\ell = \\frac{\\alpha}{360°} \\times 2\\pi r$$

On prend la fraction du tour complet, puis on l'applique au périmètre entier. Un angle de 360° redonne bien $2\\pi r$, et un angle de 90° donne le quart du périmètre.

**Exercice corrigé**

Dans un cercle de rayon 10 cm, un angle au centre mesure 72°. Quelle est la longueur de l'arc intercepté ?

*Correction.* Le périmètre complet vaut :

$$2 \\times 3{,}14 \\times 10 = 62{,}8 \\text{ cm}$$

L'arc correspond à la fraction $\\dfrac{72}{360} = \\dfrac{1}{5}$ du tour.

$$\\ell = \\frac{1}{5} \\times 62{,}8 = 12{,}56 \\text{ cm}$$

**L'arc mesure environ 12,56 cm.**

Contrôle de bon sens : un cinquième du tour, c'est bien ce qu'on attend pour 72°, puisque $5 \\times 72 = 360$.
"""),

    interactif("Simulation : angle au centre et arc", "angle-centre-arc",
               "Ouvre l'angle au centre et regarde l'arc s'allonger proportionnellement. La fraction du tour s'affiche à chaque instant."),

    quiz("Quiz du chapitre 9", [
        {"question": "Si la distance du centre à la droite vaut exactement le rayon, la droite est :",
         "choix": ["extérieure", "tangente", "sécante", "un diamètre"],
         "bonne": 1,
         "explication": "Un seul point commun, et la tangente est perpendiculaire au rayon en ce point."},
        {"question": "Combien de tangentes peut-on tracer depuis un point extérieur à un cercle ?",
         "choix": ["une", "deux", "trois", "une infinité"],
         "bonne": 1,
         "explication": "Exactement deux, et elles ont la même longueur depuis ce point."},
        {"question": "Avec OP = 10 cm et un rayon de 6 cm, la longueur de chaque tangente issue de P est :",
         "choix": ["4 cm", "8 cm", "16 cm", "136 cm"],
         "bonne": 1,
         "explication": "Le triangle est rectangle au point de contact : TP² = 100 − 36 = 64, donc TP = 8 cm."},
        {"question": "La longueur d'un arc intercepté par un angle au centre α vaut :",
         "choix": ["$\\alpha \\times r$", "$\\dfrac{\\alpha}{360} \\times 2\\pi r$", "$\\dfrac{\\alpha}{180} \\times \\pi r^2$", "$2\\pi r$"],
         "bonne": 1,
         "explication": "On prend la fraction du tour complet, puis on l'applique au périmètre."},
        {"question": "Dans un cercle de rayon 10 cm, un angle au centre de 72° intercepte un arc de :",
         "choix": ["12,56 cm", "62,8 cm", "7,2 cm", "31,4 cm"],
         "bonne": 0,
         "explication": "72° est le cinquième de 360°, donc l'arc vaut 62,8 ÷ 5 = 12,56 cm."},
    ]),
])

# ===========================================================================
# Chapitre 10 : les vecteurs
# ===========================================================================

ecrire(10, [
    texte("Qu'est-ce qu'un vecteur", """
Un vecteur non nul $\\vec{AB}$ est défini par **trois** caractéristiques, et il faut les trois.

Sa **direction** : celle de la droite $(AB)$.

Son **sens** : de $A$ vers $B$, et non l'inverse.

Sa **longueur**, aussi appelée norme : la distance $AB$.

Le point $A$ est l'**origine** du vecteur, le point $B$ son **extrémité**. Si $A = B$, on obtient le **vecteur nul**, noté $\\vec{0}$, qui n'a ni direction ni sens.

Ne confonds pas direction et sens. Deux vecteurs qui pointent en sens opposés ont la **même direction**, celle de la droite, mais des sens contraires. C'est une distinction de vocabulaire que les examinateurs vérifient.

Le **vecteur opposé** de $\\vec{AB}$ est $\\vec{BA}$, et on écrit $\\vec{BA} = -\\vec{AB}$. Leur somme est nulle :

$$\\vec{AB} + \\vec{BA} = \\vec{0}$$

**Exercice corrigé**

$\\vec{AB}$ et $\\vec{CD}$ sont portés par deux droites parallèles, ont la même longueur, mais pointent en sens contraires. Que peut-on écrire ?

*Correction.* Même direction, car les droites sont parallèles. Même longueur. Sens contraires.

Ces trois constats signifient que les deux vecteurs sont **opposés** :

$$\\vec{CD} = -\\vec{AB}$$

On peut aussi écrire $\\vec{CD} = \\vec{BA}$, puisque $\\vec{BA}$ est l'opposé de $\\vec{AB}$.

Attention : on ne peut pas écrire $\\vec{CD} = \\vec{AB}$, car le sens diffère. Les longueurs, elles, sont bien égales : $CD = AB$.
"""),

    interactif("Simulation : direction, sens et longueur", "vecteur-trois-caracteres",
               "Change une caractéristique à la fois et observe laquelle rompt l'égalité des deux vecteurs."),

    texte("Égalité de vecteurs et parallélogramme", """
Voici la propriété la plus rentable du chapitre, celle qui relie les vecteurs à la géométrie que tu connais.

$$\\vec{AB} = \\vec{DC} \\iff ABCD \\text{ est un parallélogramme}$$

Attention à l'ordre des lettres. Avec $\\vec{AB} = \\vec{DC}$, le parallélogramme est $ABCD$. Si tu écris $\\vec{AB} = \\vec{CD}$, tu décris autre chose : un parallélogramme croisé.

Le parallélogramme peut être **aplati** si les quatre points sont alignés. L'égalité vectorielle reste vraie, mais la figure n'a plus d'épaisseur.

Autre propriété utile : pour tout point $M$, il existe un **unique** point $N$ tel que $\\vec{AB} = \\vec{MN}$. Autrement dit, un vecteur peut être reporté n'importe où, et une seule fois depuis chaque origine.

Enfin, pour le milieu :

$$I \\text{ est le milieu de } [AB] \\iff \\vec{IA} + \\vec{IB} = \\vec{0}$$

**Exercice corrigé**

$ABCD$ est un parallélogramme. $E$ est le point tel que $\\vec{BE} = \\vec{AD}$. Quelle est la nature du quadrilatère $ABED$ ?

*Correction.* Par hypothèse, $\\vec{BE} = \\vec{AD}$.

Or deux vecteurs égaux de cette forme caractérisent un parallélogramme : si $\\vec{AD} = \\vec{BE}$, alors $ABED$ est un parallélogramme.

Vérifions l'ordre des lettres. L'égalité $\\vec{AD} = \\vec{BE}$ a pour origines $A$ et $B$, et pour extrémités $D$ et $E$. Le quadrilatère est donc $ABED$, en parcourant $A$, $B$, $E$, $D$.

**$ABED$ est un parallélogramme.**
"""),

    interactif("Simulation : égalité de vecteurs et parallélogramme", "vecteurs-parallelogramme",
               "Déplace les points jusqu'à rendre les deux vecteurs égaux, et regarde le parallélogramme se former. Teste aussi le cas aplati."),

    texte("La relation de Chasles", """
C'est la règle de calcul fondamentale sur les vecteurs. Pour trois points quelconques $A$, $B$ et $C$ :

$$\\vec{AB} + \\vec{BC} = \\vec{AC}$$

Elle se retient visuellement : on va de $A$ à $B$, puis de $B$ à $C$, et au total on est allé de $A$ à $C$. Le point intermédiaire disparaît.

**Elle vaut pour tous les points**, alignés ou non, même si $B$ est très loin du segment $[AC]$. C'est ce qui en fait un outil si puissant.

L'usage courant consiste à **insérer un point** pour faire apparaître des vecteurs connus. Par exemple, pour calculer $\\vec{AC}$ quand on connaît $\\vec{AB}$ et $\\vec{BC}$, on relie les deux par Chasles.

Un piège classique : $\\vec{AB} + \\vec{CB}$ ne se simplifie pas directement, car le point d'arrivée du premier n'est pas l'origine du second. Il faut d'abord écrire $\\vec{CB} = -\\vec{BC}$.

**Exercice corrigé**

Simplifie $\\vec{AB} + \\vec{BC} + \\vec{CD}$, puis $\\vec{AB} - \\vec{AC}$.

*Correction.* Pour la première, on applique Chasles deux fois.

$$\\vec{AB} + \\vec{BC} = \\vec{AC}$$

$$\\vec{AC} + \\vec{CD} = \\vec{AD}$$

Donc $\\vec{AB} + \\vec{BC} + \\vec{CD} = \\vec{AD}$. Les points intermédiaires $B$ et $C$ ont disparu.

Pour la seconde, on transforme la soustraction en addition de l'opposé :

$$\\vec{AB} - \\vec{AC} = \\vec{AB} + \\vec{CA} = \\vec{CA} + \\vec{AB} = \\vec{CB}$$

**$\\vec{AB} - \\vec{AC} = \\vec{CB}$.** Un moyen de retenir : une différence de deux vecteurs de même origine donne le vecteur qui joint les deux extrémités, de la seconde vers la première.
"""),

    interactif("Simulation : la relation de Chasles", "relation-chasles",
               "Enchaîne les vecteurs bout à bout et regarde le vecteur somme apparaître. Insère un point intermédiaire pour décomposer."),

    quiz("Quiz du chapitre 10", [
        {"question": "Un vecteur non nul est défini par :",
         "choix": ["sa longueur seulement", "sa direction, son sens et sa longueur", "son origine seulement", "sa direction et sa longueur"],
         "bonne": 1,
         "explication": "Les trois caractéristiques sont nécessaires. Deux vecteurs opposés ont la même direction et la même longueur, mais ne sont pas égaux."},
        {"question": "$\\vec{AB} = \\vec{DC}$ signifie que :",
         "choix": ["ABCD est un parallélogramme", "ABCD est un carré", "A, B, C et D sont alignés", "AB = CD seulement"],
         "bonne": 0,
         "explication": "C'est la caractérisation vectorielle du parallélogramme, en respectant l'ordre des lettres."},
        {"question": "Que vaut $\\vec{AB} + \\vec{BC}$ ?",
         "choix": ["$\\vec{AC}$", "$\\vec{CA}$", "$\\vec{0}$", "$\\vec{AB}$"],
         "bonne": 0,
         "explication": "C'est la relation de Chasles : le point intermédiaire B disparaît."},
        {"question": "Que vaut $\\vec{AB} - \\vec{AC}$ ?",
         "choix": ["$\\vec{BC}$", "$\\vec{CB}$", "$\\vec{0}$", "$\\vec{AA}$"],
         "bonne": 1,
         "explication": "AB − AC = AB + CA = CB. La différence de deux vecteurs de même origine joint les extrémités, de la seconde vers la première."},
        {"question": "I est le milieu de [AB] si et seulement si :",
         "choix": ["$\\vec{IA} = \\vec{IB}$", "$\\vec{IA} + \\vec{IB} = \\vec{0}$", "$\\vec{AI} = \\vec{BI}$", "$\\vec{IA} - \\vec{IB} = \\vec{0}$"],
         "bonne": 1,
         "explication": "Les deux vecteurs sont opposés, donc leur somme est nulle. Écrire qu'ils sont égaux serait faux, puisqu'ils pointent en sens contraires."},
    ]),
])

# ===========================================================================
# Chapitre 11 : la translation
# ===========================================================================

ecrire(11, [
    texte("Définir une translation", """
La **translation de vecteur $\\vec{u}$** est la transformation qui, à tout point $M$, associe le point $M'$ tel que :

$$\\vec{MM'} = \\vec{u}$$

Autrement dit, tous les points sont déplacés de la même façon : même direction, même sens, même longueur. C'est un glissement, sans rotation ni retournement.

C'est la différence avec les symétries que tu connais. La symétrie orthogonale retourne la figure comme un miroir, la symétrie centrale lui fait faire un demi-tour, mais la translation la fait seulement glisser. Elle garde donc son sens de parcours.

La translation de vecteur $\\vec{0}$ laisse tous les points en place : c'est la transformation identique.

**Exercice corrigé**

$ABCD$ est un parallélogramme. Quelle est l'image de $A$ par la translation de vecteur $\\vec{AB}$ ? Et celle de $D$ ?

*Correction.* Par définition, l'image de $A$ est le point $A'$ tel que $\\vec{AA'} = \\vec{AB}$. Donc $A' = B$ : **l'image de $A$ est $B$**.

Pour $D$ : l'image est le point $D'$ tel que $\\vec{DD'} = \\vec{AB}$.

Or $ABCD$ est un parallélogramme, donc $\\vec{AB} = \\vec{DC}$. Donc $\\vec{DD'} = \\vec{DC}$, ce qui donne $D' = C$.

**L'image de $D$ est $C$.** Autrement dit, la translation de vecteur $\\vec{AB}$ transforme le segment $[AD]$ en $[BC]$.
"""),

    interactif("Simulation : glisser une figure", "translation-vecteur",
               "Règle le vecteur de translation et regarde la figure glisser. Compare avec une symétrie : le sens de parcours ne s'inverse pas."),

    texte("Ce que la translation conserve", """
La translation conserve beaucoup de choses, et c'est ce qui la rend utile pour démontrer.

Elle conserve l'**alignement** : trois points alignés ont des images alignées.

Elle conserve les **longueurs** : $A'B' = AB$.

Elle conserve les **mesures d'angles**.

Elle conserve les **cercles** : l'image d'un cercle est un cercle de **même rayon**, dont le centre est l'image du centre.

Elle conserve le **parallélisme**, et mieux encore : une droite et son image sont **parallèles entre elles**. C'est une propriété propre à la translation, que la symétrie centrale partage mais pas la symétrie orthogonale.

Conséquence pratique : l'image d'une figure est toujours superposable à la figure de départ, sans avoir besoin de la retourner.

**Exercice corrigé**

Un cercle de centre $O$ et de rayon 4 cm a pour image, par une translation de vecteur $\\vec{u}$, un cercle de centre $O'$. Que peut-on dire de ce cercle image, et de la distance $OO'$ ?

*Correction.* La translation conserve les cercles et leur rayon. Donc l'image est un **cercle de centre $O'$ et de rayon 4 cm**, identique au premier.

Le centre $O'$ est l'image de $O$, donc $\\vec{OO'} = \\vec{u}$.

La distance $OO'$ est donc égale à la **longueur du vecteur $\\vec{u}$**.

Remarque : si cette longueur dépasse 8 cm, soit deux fois le rayon, les deux cercles n'ont aucun point commun. S'il vaut exactement 8 cm, ils sont tangents extérieurement.
"""),

    interactif("Simulation : ce que la translation conserve", "translation-conservation",
               "Mesure longueurs, angles et rayons avant et après. Cherche ce qui change : seule la position bouge."),

    quiz("Quiz du chapitre 11", [
        {"question": "L'image de M par la translation de vecteur $\\vec{u}$ est le point M' tel que :",
         "choix": ["$\\vec{MM'} = \\vec{u}$", "$\\vec{M'M} = \\vec{u}$", "$MM' = u$", "$\\vec{MM'} = -\\vec{u}$"],
         "bonne": 0,
         "explication": "Le vecteur part de M et arrive en M', dans le sens du vecteur de translation."},
        {"question": "ABCD est un parallélogramme. L'image de D par la translation de vecteur $\\vec{AB}$ est :",
         "choix": ["A", "B", "C", "D"],
         "bonne": 2,
         "explication": "Dans un parallélogramme, AB = DC, donc l'image de D est C."},
        {"question": "L'image d'un cercle par une translation est :",
         "choix": ["un cercle de même rayon", "un cercle plus grand", "une droite", "un point"],
         "bonne": 0,
         "explication": "La translation conserve les longueurs, donc le rayon ne change pas. Seul le centre se déplace."},
        {"question": "Une droite et son image par une translation sont :",
         "choix": ["perpendiculaires", "parallèles", "sécantes", "confondues seulement"],
         "bonne": 1,
         "explication": "C'est une propriété propre à la translation. Elles peuvent même être confondues si le vecteur a la direction de la droite."},
        {"question": "Quelle différence entre une translation et une symétrie orthogonale ?",
         "choix": ["aucune", "la translation ne retourne pas la figure", "la translation change les longueurs", "la symétrie conserve plus de choses"],
         "bonne": 1,
         "explication": "La translation fait glisser et garde le sens de parcours, là où la symétrie orthogonale retourne la figure comme un miroir."},
    ]),
])

# ===========================================================================
# Chapitre 12 : le repérage dans le plan
# ===========================================================================

ecrire(12, [
    texte("Les différents repères du plan", """
Un **repère** du plan est la donnée de trois points non alignés $(O, I, J)$. Le point $O$ est l'origine, $(OI)$ porte l'axe des abscisses, $(OJ)$ l'axe des ordonnées.

Trois niveaux d'exigence, à distinguer.

Un repère **quelconque** : les axes peuvent se couper sous n'importe quel angle, et les unités peuvent différer.

Un repère **orthogonal** : les axes sont perpendiculaires, mais les unités peuvent encore différer. On a $(OI) \\perp (OJ)$.

Un repère **orthonormé** : les axes sont perpendiculaires **et** les unités sont égales, soit $OI = OJ = 1$.

La distinction compte. Un graphique dont les axes n'ont pas la même unité déforme les figures : un cercle y paraît ovale. Pour tout ce qui touche aux distances et aux angles, il faut un repère orthonormé.

**Exercice corrigé**

Dans un repère, on lit $OI = 1$ cm, $OJ = 2$ cm, et les axes sont perpendiculaires. De quel type de repère s'agit-il ?

*Correction.* Les axes sont perpendiculaires, donc le repère est **orthogonal**.

Mais $OI \\neq OJ$, puisque 1 cm diffère de 2 cm. Le repère n'est donc **pas orthonormé**.

Conséquence concrète : dans ce repère, un carré de côté 1 serait dessiné comme un rectangle, et on ne pourrait pas y lire correctement les distances.
"""),

    interactif("Simulation : quel type de repère ?", "types-de-reperes",
               "Change l'angle des axes et leurs unités, et vois le nom du repère changer. Observe ce que devient un cercle quand les unités diffèrent."),

    texte("Lire et placer des coordonnées", """
Dans un repère, tout point $M$ est repéré par un **couple** de coordonnées $(x ; y)$ : $x$ est son **abscisse**, lue sur l'axe horizontal, et $y$ son **ordonnée**, lue sur l'axe vertical.

En 4ème, contrairement à la 5ème, les coordonnées peuvent être **négatives** ou **décimales**. Le plan se divise alors en quatre quarts, selon les signes.

En haut à droite, $x > 0$ et $y > 0$. En haut à gauche, $x < 0$ et $y > 0$. En bas à gauche, les deux sont négatifs. En bas à droite, $x > 0$ et $y < 0$.

Deux repères utiles. Un point de l'axe des abscisses a une ordonnée nulle, donc la forme $(x ; 0)$. Un point de l'axe des ordonnées a une abscisse nulle, donc la forme $(0 ; y)$. L'origine est $(0 ; 0)$.

**Exercice corrigé**

Place les points $A(3 ; 2)$, $B(-2 ; 4)$, $C(-3 ; -1)$ et $D(4 ; 0)$, puis indique dans quel quart se trouve chacun.

*Correction.* $A(3 ; 2)$ : les deux coordonnées sont positives, donc $A$ est en haut à droite.

$B(-2 ; 4)$ : abscisse négative, ordonnée positive, donc $B$ est en haut à gauche.

$C(-3 ; -1)$ : les deux sont négatives, donc $C$ est en bas à gauche.

$D(4 ; 0)$ : l'ordonnée est nulle, donc $D$ n'est dans aucun quart : il est **sur l'axe des abscisses**, à 4 unités à droite de l'origine.

Ce dernier cas est celui qu'on oublie le plus souvent dans les copies.
"""),

    interactif("Simulation : les quatre quarts du plan", "coordonnees-plan-4",
               "Place des points à coordonnées négatives et décimales, et repère le quart correspondant aux signes."),

    figure("Un repère orthonormé et quatre points", """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 360 300" width="360" height="300">
  <rect x="0" y="0" width="360" height="300" fill="#ffffff"/>
  <g stroke="#e2e8f0" stroke-width="1">
    <line x1="30" y1="40" x2="330" y2="40"/><line x1="30" y1="80" x2="330" y2="80"/>
    <line x1="30" y1="120" x2="330" y2="120"/><line x1="30" y1="200" x2="330" y2="200"/>
    <line x1="30" y1="240" x2="330" y2="240"/><line x1="30" y1="280" x2="330" y2="280"/>
    <line x1="70" y1="20" x2="70" y2="290"/><line x1="110" y1="20" x2="110" y2="290"/>
    <line x1="150" y1="20" x2="150" y2="290"/><line x1="230" y1="20" x2="230" y2="290"/>
    <line x1="270" y1="20" x2="270" y2="290"/><line x1="310" y1="20" x2="310" y2="290"/>
  </g>
  <line x1="25" y1="160" x2="340" y2="160" stroke="#334155" stroke-width="2"/>
  <line x1="190" y1="18" x2="190" y2="292" stroke="#334155" stroke-width="2"/>
  <text x="180" y="176" font-size="10" fill="#475569">O</text>
  <text x="332" y="153" font-size="10" fill="#475569">x</text>
  <text x="196" y="26" font-size="10" fill="#475569">y</text>
  <text x="228" y="175" font-size="9" fill="#64748b">1</text>
  <text x="268" y="175" font-size="9" fill="#64748b">2</text>
  <text x="308" y="175" font-size="9" fill="#64748b">3</text>
  <text x="146" y="175" font-size="9" fill="#64748b">-1</text>
  <text x="106" y="175" font-size="9" fill="#64748b">-2</text>
  <text x="66" y="175" font-size="9" fill="#64748b">-3</text>
  <text x="178" y="124" font-size="9" fill="#64748b">1</text>
  <text x="178" y="84" font-size="9" fill="#64748b">2</text>
  <text x="178" y="44" font-size="9" fill="#64748b">3</text>
  <text x="174" y="204" font-size="9" fill="#64748b">-1</text>
  <circle cx="310" cy="80" r="5" fill="#b91c1c"/>
  <text x="318" y="74" font-size="11" font-weight="700" fill="#7f1d1d">A(3 ; 2)</text>
  <circle cx="110" cy="40" r="5" fill="#15803d"/>
  <text x="56" y="32" font-size="11" font-weight="700" fill="#14532d">B(-2 ; 4)</text>
  <circle cx="70" cy="200" r="5" fill="#2563eb"/>
  <text x="28" y="218" font-size="11" font-weight="700" fill="#1e3a8a">C(-3 ; -1)</text>
  <circle cx="190" cy="160" r="4" fill="#0f172a"/>
  <text x="240" y="290" font-size="9" fill="#475569">repere orthonorme : axes perpendiculaires, memes unites</text>
</svg>"""),

    quiz("Quiz du chapitre 12", [
        {"question": "Un repère est orthonormé lorsque :",
         "choix": ["les axes sont perpendiculaires", "les axes sont perpendiculaires et OI = OJ = 1", "l'origine est en bas à gauche", "les coordonnées sont entières"],
         "bonne": 1,
         "explication": "Il faut les deux conditions. Avec seulement la perpendicularité, le repère est orthogonal."},
        {"question": "Le point $(-2 ; 4)$ se situe :",
         "choix": ["en haut à droite", "en haut à gauche", "en bas à gauche", "en bas à droite"],
         "bonne": 1,
         "explication": "Abscisse négative, donc à gauche. Ordonnée positive, donc en haut."},
        {"question": "Un point de l'axe des abscisses a pour coordonnées :",
         "choix": ["$(0 ; y)$", "$(x ; 0)$", "$(0 ; 0)$", "$(x ; x)$"],
         "bonne": 1,
         "explication": "Son ordonnée est nulle, puisqu'il ne monte pas. C'est le cas le plus souvent oublié dans les copies."},
        {"question": "Dans un repère orthogonal non orthonormé, un cercle apparaît :",
         "choix": ["comme un cercle", "déformé, ovale", "comme un carré", "comme une droite"],
         "bonne": 1,
         "explication": "Les unités différentes étirent une direction plus que l'autre, ce qui déforme la figure."},
        {"question": "Combien de points non alignés définissent un repère du plan ?",
         "choix": ["un", "deux", "trois", "quatre"],
         "bonne": 2,
         "explication": "Un repère (O, I, J) est formé de trois points non alignés : l'origine et un point sur chaque axe."},
    ]),
])
