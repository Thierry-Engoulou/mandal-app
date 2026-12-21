# -*- coding: utf-8 -*-
"""2nde C, modules 19 et 20 : vecteurs, angles, trigonometrie, produit scalaire,
droites et cercles, transformations, espace."""
from build2c import texte, figure, interactif, quiz, ecrire

ecrire(6, [
    texte("Combinaisons linéaires et base du plan", """
Une **combinaison linéaire** de deux vecteurs $\\vec{u}$ et $\\vec{v}$ est un vecteur de la forme :

$$\\vec{w} = \\alpha \\vec{u} + \\beta \\vec{v}$$

où $\\alpha$ et $\\beta$ sont des réels.

Un couple $(\\vec{i}, \\vec{j})$ de vecteurs **non colinéaires** forme une **base du plan**. Sa propriété fondamentale : tout vecteur $\\vec{u}$ du plan s'écrit **de manière unique** :

$$\\vec{u} = x\\vec{i} + y\\vec{j}$$

Le couple $(x ; y)$ s'appelle les **coordonnées** de $\\vec{u}$ dans cette base.

Deux mots comptent. **Non colinéaires** : deux vecteurs portés par la même direction ne peuvent pas engendrer tout le plan. **Unique** : c'est ce qui permet d'identifier les coordonnées terme à terme dans une égalité vectorielle.

Une base est **orthonormée** lorsque $\\vec{i} \\perp \\vec{j}$ et $\\|\\vec{i}\\| = \\|\\vec{j}\\| = 1$. Dans une telle base seulement :

$$\\|\\vec{u}\\| = \\sqrt{x^2 + y^2}$$

**Exercice corrigé**

Dans une base orthonormée, $\\vec{u}(3 ; -4)$ et $\\vec{v}(-1 ; 2)$. Calcule $\\|\\vec{u}\\|$ puis les coordonnées de $\\vec{w} = 2\\vec{u} - 3\\vec{v}$.

*Correction.* Pour la norme :

$$\\|\\vec{u}\\| = \\sqrt{3^2 + (-4)^2} = \\sqrt{9+16} = \\sqrt{25} = 5$$

Pour la combinaison, on calcule coordonnée par coordonnée.

Abscisse : $2 \\times 3 - 3 \\times (-1) = 6 + 3 = 9$.

Ordonnée : $2 \\times (-4) - 3 \\times 2 = -8 - 6 = -14$.

$$\\vec{w}(9 ; -14)$$
"""),

    interactif("Simulation : base du plan et coordonnées", "base-plan-coordonnees",
               "Décompose un vecteur sur deux vecteurs de base. Rends-les colinéaires et vois la décomposition devenir impossible."),

    texte("Le déterminant et la colinéarité", """
Le **déterminant** de deux vecteurs $\\vec{u}(x ; y)$ et $\\vec{v}(x' ; y')$ est le nombre :

$$\\det(\\vec{u}, \\vec{v}) = xy' - x'y$$

On le calcule en croix, comme un produit en croix dont on prend la différence.

**Propriété fondamentale** :

$$\\vec{u} \\text{ et } \\vec{v} \\text{ sont colinéaires} \\iff \\det(\\vec{u}, \\vec{v}) = 0$$

C'est l'outil le plus rapide pour tester un alignement ou un parallélisme.

Pour montrer que trois points $A$, $B$ et $C$ sont **alignés**, il suffit de vérifier que $\\det(\\vec{AB}, \\vec{AC}) = 0$.

Pour montrer que deux droites $(AB)$ et $(CD)$ sont **parallèles**, on vérifie que $\\det(\\vec{AB}, \\vec{CD}) = 0$.

Attention à l'ordre dans le calcul : $xy' - x'y$, et non $xy' - xy'$. Une inversion donne le résultat opposé, mais la nullité, elle, ne change pas.

**Exercice corrigé**

Les points $A(1 ; 2)$, $B(4 ; 3)$ et $C(10 ; 5)$ sont-ils alignés ?

*Correction.* Calculons les deux vecteurs.

$$\\vec{AB}(4-1 ; 3-2) = \\vec{AB}(3 ; 1)$$

$$\\vec{AC}(10-1 ; 5-2) = \\vec{AC}(9 ; 3)$$

Le déterminant vaut :

$$\\det(\\vec{AB}, \\vec{AC}) = 3 \\times 3 - 9 \\times 1 = 9 - 9 = 0$$

Le déterminant est nul, donc les vecteurs sont colinéaires, donc **les trois points sont alignés**.

On le voit aussi directement : $\\vec{AC} = 3\\vec{AB}$.
"""),

    interactif("Simulation : le déterminant et l'alignement", "determinant-colinearite",
               "Déplace trois points et surveille le déterminant. Il s'annule exactement au moment de l'alignement."),

    quiz("Quiz du chapitre 6", [
        {"question": "Un couple de vecteurs forme une base du plan lorsqu'ils sont :",
         "choix": ["colinéaires", "non colinéaires", "orthogonaux", "de norme 1"], "bonne": 1,
         "explication": "Deux vecteurs colinéaires ne peuvent pas engendrer tout le plan."},
        {"question": "Dans une base orthonormée, la norme de $\\vec{u}(3 ; -4)$ vaut :",
         "choix": ["5", "7", "1", "25"], "bonne": 0,
         "explication": "La racine de 9 + 16 vaut 5. C'est le triplet (3 ; 4 ; 5)."},
        {"question": "Le déterminant de $\\vec{u}(x ; y)$ et $\\vec{v}(x' ; y')$ vaut :",
         "choix": ["$xx' + yy'$", "$xy' - x'y$", "$xy + x'y'$", "$xx' - yy'$"], "bonne": 1,
         "explication": "On calcule en croix et on prend la différence. La première expression est le produit scalaire."},
        {"question": "Deux vecteurs sont colinéaires si et seulement si leur déterminant est :",
         "choix": ["positif", "négatif", "nul", "égal à 1"], "bonne": 2,
         "explication": "C'est le test le plus rapide pour l'alignement et le parallélisme."},
        {"question": "Les coordonnées de $2\\vec{u} - 3\\vec{v}$ avec $\\vec{u}(3;-4)$ et $\\vec{v}(-1;2)$ sont :",
         "choix": ["$(9 ; -14)$", "$(3 ; -2)$", "$(9 ; -2)$", "$(3 ; -14)$"], "bonne": 0,
         "explication": "On calcule coordonnée par coordonnée : 6 + 3 = 9 et −8 − 6 = −14."},
    ]),
])

ecrire(7, [
    texte("L'angle inscrit et l'angle au centre", """
Dans un cercle, un **angle inscrit** a son sommet **sur** le cercle, et un **angle au centre** a son sommet au centre.

**Théorème de l'angle inscrit.** Un angle inscrit vaut la **moitié** de l'angle au centre qui intercepte le même arc.

$$\\widehat{\\text{inscrit}} = \\frac{1}{2} \\widehat{\\text{au centre}}$$

Conséquence immédiate : deux angles inscrits qui interceptent le **même arc** sont **égaux**, où que soient leurs sommets sur le cercle. C'est ce qui rend le théorème si utile.

Autre conséquence, que tu connais déjà : un angle inscrit qui intercepte un **demi-cercle** vaut 90°, puisque l'angle au centre correspondant est un angle plat. C'est pourquoi un triangle inscrit dans un cercle dont un côté est un diamètre est rectangle.

**L'angle entre une corde et une demi-tangente** a la même mesure que l'angle inscrit interceptant le même arc. C'est le cas limite où l'un des côtés de l'angle inscrit devient tangent.

**Exercice corrigé**

Dans un cercle de centre $O$, l'angle au centre $\\widehat{AOB}$ mesure 110°. Quelle est la mesure de l'angle inscrit $\\widehat{AMB}$, pour $M$ sur le grand arc ?

*Correction.* L'angle inscrit $\\widehat{AMB}$ et l'angle au centre $\\widehat{AOB}$ interceptent le même arc $AB$.

D'après le théorème de l'angle inscrit :

$$\\widehat{AMB} = \\frac{110°}{2} = 55°$$

Et cette mesure ne dépend pas de la position de $M$ sur ce grand arc : tous les points donnent 55°.

Remarque : si $M$ était sur le **petit** arc, l'angle au centre à considérer serait l'angle rentrant $360 - 110 = 250°$, et l'angle inscrit vaudrait 125°. Les deux positions donnent des angles supplémentaires.
"""),

    interactif("Simulation : l'angle inscrit", "angle-inscrit-centre",
               "Fais glisser le sommet de l'angle inscrit sur le cercle. Sa mesure ne bouge pas tant qu'il intercepte le même arc."),

    texte("Quadrilatère inscriptible et polygones réguliers", """
**Quadrilatère inscriptible.** Un quadrilatère convexe est inscriptible dans un cercle si et seulement si ses **angles opposés sont supplémentaires** :

$$\\widehat{A} + \\widehat{C} = 180° \\qquad \\widehat{B} + \\widehat{D} = 180°$$

C'est une conséquence directe du théorème de l'angle inscrit. Pour un quadrilatère **croisé**, la condition devient l'égalité de deux angles opposés.

Ce critère sert dans les deux sens : pour calculer un angle quand on sait que le quadrilatère est inscriptible, et pour démontrer qu'il l'est quand on connaît les angles.

**Polygones réguliers.** Pour un polygone régulier à $n$ côtés, avec $n \\leqslant 12$ au programme, l'angle au centre vaut :

$$\\alpha = \\frac{360°}{n}$$

La construction se fait à la règle et au compas pour certains cas, ou au rapporteur en reportant l'angle au centre $n$ fois.

Les cas constructibles au compas seul sont le triangle équilatéral, le carré, l'hexagone, l'octogone et le dodécagone, par bissections successives.

**Exercice corrigé**

Dans un quadrilatère $ABCD$ inscrit dans un cercle, $\\widehat{A} = 75°$ et $\\widehat{B} = 95°$. Calcule $\\widehat{C}$ et $\\widehat{D}$.

*Correction.* Le quadrilatère est inscrit, donc ses angles opposés sont supplémentaires.

$$\\widehat{C} = 180° - \\widehat{A} = 180° - 75° = 105°$$

$$\\widehat{D} = 180° - \\widehat{B} = 180° - 95° = 85°$$

Contrôle : la somme des quatre angles d'un quadrilatère vaut 360°.

$$75 + 95 + 105 + 85 = 360$$

C'est juste.
"""),

    interactif("Simulation : quadrilatère inscriptible et polygones", "quadrilatere-inscriptible",
               "Déforme le quadrilatère et surveille la somme des angles opposés. Construis ensuite un polygone régulier par report de l'angle au centre."),

    quiz("Quiz du chapitre 7", [
        {"question": "Un angle inscrit vaut :",
         "choix": ["le double de l'angle au centre", "la moitié de l'angle au centre", "autant que l'angle au centre", "90 degrés toujours"], "bonne": 1,
         "explication": "C'est le théorème de l'angle inscrit, à condition qu'ils interceptent le même arc."},
        {"question": "Si l'angle au centre vaut 110°, l'angle inscrit interceptant le même arc vaut :",
         "choix": ["220°", "55°", "110°", "70°"], "bonne": 1,
         "explication": "La moitié de 110 vaut 55 degrés, et cela ne dépend pas de la position du sommet sur l'arc."},
        {"question": "Deux angles inscrits interceptant le même arc sont :",
         "choix": ["supplémentaires", "égaux", "complémentaires", "opposés"], "bonne": 1,
         "explication": "Ils valent tous deux la moitié du même angle au centre."},
        {"question": "Un quadrilatère convexe est inscriptible si et seulement si :",
         "choix": ["ses côtés sont égaux", "ses angles opposés sont supplémentaires", "ses diagonales sont égales", "il a un centre de symétrie"], "bonne": 1,
         "explication": "La somme de deux angles opposés doit valoir 180 degrés."},
        {"question": "L'angle au centre d'un polygone régulier à n côtés vaut :",
         "choix": ["$\\dfrac{180}{n}$", "$\\dfrac{360}{n}$", "$180 - \\dfrac{360}{n}$", "$n \\times 360$"], "bonne": 1,
         "explication": "Les n angles au centre se partagent le tour complet."},
    ]),
])

ecrire(8, [
    texte("Le cercle trigonométrique et le radian", """
Le **cercle trigonométrique** est le cercle de centre $O$ et de rayon 1, muni d'un sens direct, celui inverse des aiguilles d'une montre.

Le **radian** est une unité d'angle définie par :

$$\\pi \\text{ rad} = 180°$$

D'où les conversions usuelles : $90° = \\dfrac{\\pi}{2}$, $60° = \\dfrac{\\pi}{3}$, $45° = \\dfrac{\\pi}{4}$, $30° = \\dfrac{\\pi}{6}$.

L'intérêt du radian apparaît dans la **longueur d'un arc**. Pour un cercle de rayon $R$ et un angle $\\alpha$ **en radians** :

$$\\ell = R\\alpha$$

Formule remarquablement simple, qui ne vaut qu'en radians. En degrés, il faudrait repasser par la fraction du tour.

La **mesure principale** d'un angle orienté est celle qui appartient à l'intervalle $]-\\pi ; \\pi]$. Pour la trouver, on ajoute ou on retire des multiples de $2\\pi$ jusqu'à tomber dans cet intervalle.

**Exercice corrigé**

Donne la mesure principale de l'angle $\\dfrac{25\\pi}{6}$, puis la longueur d'un arc de rayon 6 cm intercepté par un angle de $\\dfrac{\\pi}{3}$.

*Correction.* On retire des multiples de $2\\pi = \\dfrac{12\\pi}{6}$ :

$$\\frac{25\\pi}{6} - \\frac{12\\pi}{6} = \\frac{13\\pi}{6} \\qquad \\frac{13\\pi}{6} - \\frac{12\\pi}{6} = \\frac{\\pi}{6}$$

Comme $\\dfrac{\\pi}{6}$ appartient à $]-\\pi ; \\pi]$, c'est la **mesure principale**.

Pour l'arc :

$$\\ell = R\\alpha = 6 \\times \\frac{\\pi}{3} = 2\\pi \\approx 6{,}28 \\text{ cm}$$
"""),

    interactif("Simulation : du degré au radian", "cercle-trigonometrique-radian",
               "Fais tourner le point sur le cercle et lis l'angle en degrés et en radians. La mesure principale se calcule au passage."),

    texte("Les relations trigonométriques fondamentales", """
Pour un réel $x$ dont le point image sur le cercle trigonométrique est $M$, on définit $\\cos x$ comme l'abscisse de $M$, et $\\sin x$ comme son ordonnée.

Comme $M$ est sur le cercle de rayon 1, le théorème de Pythagore donne immédiatement la relation fondamentale :

$$\\cos^2 x + \\sin^2 x = 1$$

La **tangente** se définit, lorsque $\\cos x \\neq 0$, par :

$$\\tan x = \\frac{\\sin x}{\\cos x}$$

Et en divisant la relation fondamentale par $\\cos^2 x$, on obtient :

$$1 + \\tan^2 x = \\frac{1}{\\cos^2 x}$$

Ces trois relations permettent de calculer l'une des trois fonctions à partir d'une autre, à condition de connaître le **signe** cherché, que donne le quadrant.

**Exercice corrigé**

On sait que $\\sin x = \\dfrac{3}{5}$ et que $x$ appartient au premier quadrant. Calcule $\\cos x$ et $\\tan x$.

*Correction.* D'après la relation fondamentale :

$$\\cos^2 x = 1 - \\sin^2 x = 1 - \\frac{9}{25} = \\frac{16}{25}$$

Donc $\\cos x = \\pm \\dfrac{4}{5}$. Dans le premier quadrant, le cosinus est **positif** :

$$\\cos x = \\frac{4}{5}$$

Puis :

$$\\tan x = \\frac{\\sin x}{\\cos x} = \\frac{3/5}{4/5} = \\frac{3}{4}$$

L'étape du signe est celle que les correcteurs vérifient : sans le quadrant, on ne peut pas conclure.
"""),

    interactif("Simulation : cosinus, sinus et tangente", "relations-trigonometriques",
               "Déplace le point sur le cercle et lis les trois valeurs. La relation fondamentale reste vraie partout."),

    texte("Les angles associés", """
Six transformations de $x$ donnent des relations à connaître. Elles se lisent toutes sur le cercle trigonométrique, par symétrie.

**$-x$**, symétrique par rapport à l'axe des abscisses :

$$\\cos(-x) = \\cos x \\qquad \\sin(-x) = -\\sin x$$

**$\\pi - x$**, symétrique par rapport à l'axe des ordonnées :

$$\\cos(\\pi - x) = -\\cos x \\qquad \\sin(\\pi - x) = \\sin x$$

**$\\pi + x$**, symétrique par rapport à l'origine :

$$\\cos(\\pi + x) = -\\cos x \\qquad \\sin(\\pi + x) = -\\sin x$$

**$x + 2\\pi$**, un tour complet, ne change rien :

$$\\cos(x + 2\\pi) = \\cos x \\qquad \\sin(x+2\\pi) = \\sin x$$

**$\\dfrac{\\pi}{2} - x$**, qui échange les deux :

$$\\cos\\left(\\frac{\\pi}{2}-x\\right) = \\sin x \\qquad \\sin\\left(\\frac{\\pi}{2}-x\\right) = \\cos x$$

**$\\dfrac{\\pi}{2} + x$** :

$$\\cos\\left(\\frac{\\pi}{2}+x\\right) = -\\sin x \\qquad \\sin\\left(\\frac{\\pi}{2}+x\\right) = \\cos x$$

Ne les apprends pas par cœur : dessine le cercle, place le point, et lis le signe et la coordonnée. C'est plus sûr et plus rapide.

**Exercice corrigé**

Sachant que $\\cos\\dfrac{\\pi}{3} = \\dfrac{1}{2}$, calcule $\\cos\\dfrac{2\\pi}{3}$ et $\\sin\\dfrac{5\\pi}{6}$.

*Correction.* Pour le premier, on remarque que $\\dfrac{2\\pi}{3} = \\pi - \\dfrac{\\pi}{3}$ :

$$\\cos\\frac{2\\pi}{3} = -\\cos\\frac{\\pi}{3} = -\\frac{1}{2}$$

Pour le second, $\\dfrac{5\\pi}{6} = \\pi - \\dfrac{\\pi}{6}$, et le sinus se conserve :

$$\\sin\\frac{5\\pi}{6} = \\sin\\frac{\\pi}{6} = \\frac{1}{2}$$
"""),

    interactif("Simulation : les angles associés", "angles-associes",
               "Choisis la transformation et vois le point image se déplacer par symétrie. Les signes se lisent sur les coordonnées."),

    quiz("Quiz du chapitre 8", [
        {"question": "Combien vaut $\\pi$ radians en degrés ?",
         "choix": ["90°", "180°", "360°", "60°"], "bonne": 1,
         "explication": "C'est la définition du radian, et toutes les conversions en découlent."},
        {"question": "La longueur d'un arc de rayon R et d'angle α en radians vaut :",
         "choix": ["$R + \\alpha$", "$R\\alpha$", "$\\dfrac{\\alpha}{360} \\times 2\\pi R$", "$\\dfrac{R}{\\alpha}$"], "bonne": 1,
         "explication": "C'est l'intérêt du radian. La troisième formule est la version en degrés."},
        {"question": "La mesure principale appartient à l'intervalle :",
         "choix": ["$[0 ; 2\\pi[$", "$]-\\pi ; \\pi]$", "$[-\\pi ; \\pi[$", "$[0 ; \\pi]$"], "bonne": 1,
         "explication": "On ajoute ou retire des multiples de 2π jusqu'à tomber dans cet intervalle."},
        {"question": "Si $\\sin x = \\dfrac{3}{5}$ et x est dans le premier quadrant, alors $\\cos x$ vaut :",
         "choix": ["$\\dfrac{4}{5}$", "$-\\dfrac{4}{5}$", "$\\dfrac{2}{5}$", "$\\dfrac{16}{25}$"], "bonne": 0,
         "explication": "Le carré vaut 16/25, et le cosinus est positif dans le premier quadrant."},
        {"question": "$\\cos(\\pi - x)$ vaut :",
         "choix": ["$\\cos x$", "$-\\cos x$", "$\\sin x$", "$-\\sin x$"], "bonne": 1,
         "explication": "La symétrie par rapport à l'axe des ordonnées change le signe de l'abscisse."},
    ]),
])

ecrire(9, [
    texte("Les quatre expressions du produit scalaire", """
Le produit scalaire de deux vecteurs est un **nombre**, pas un vecteur. Il s'exprime de quatre façons, et savoir choisir la bonne fait gagner beaucoup de temps.

**Expression trigonométrique**, quand on connaît longueurs et angles :

$$\\vec{u} \\cdot \\vec{v} = \\|\\vec{u}\\| \\times \\|\\vec{v}\\| \\times \\cos(\\vec{u}, \\vec{v})$$

**Expression par projeté orthogonal**, en présence d'angles droits, avec $H$ le projeté de $C$ sur $(AB)$ :

$$\\vec{AB} \\cdot \\vec{AC} = \\vec{AB} \\cdot \\vec{AH}$$

**Expression par les normes**, pour les calculs purement métriques :

$$\\vec{u} \\cdot \\vec{v} = \\frac{1}{2}\\left[\\|\\vec{u}\\|^2 + \\|\\vec{v}\\|^2 - \\|\\vec{u}-\\vec{v}\\|^2\\right]$$

**Expression analytique**, en base orthonormée, quand on a les coordonnées :

$$\\vec{u} \\cdot \\vec{v} = xx' + yy'$$

Deux propriétés essentielles :

$$\\vec{u} \\perp \\vec{v} \\iff \\vec{u} \\cdot \\vec{v} = 0 \\qquad \\vec{u}^{\\,2} = \\|\\vec{u}\\|^2$$

**Exercice corrigé**

Dans une base orthonormée, $\\vec{u}(3 ; -2)$ et $\\vec{v}(4 ; 6)$. Calcule leur produit scalaire et conclus.

*Correction.* L'expression analytique est la plus directe ici :

$$\\vec{u} \\cdot \\vec{v} = 3 \\times 4 + (-2) \\times 6 = 12 - 12 = 0$$

Le produit scalaire est nul, donc **les deux vecteurs sont orthogonaux**.

Remarque : ne confonds pas avec le déterminant, $3 \\times 6 - 4 \\times (-2) = 18 + 8 = 26$, qui n'est pas nul. Les vecteurs sont donc orthogonaux mais pas colinéaires, ce qui est cohérent.
"""),

    interactif("Simulation : les quatre expressions", "produit-scalaire-expressions",
               "Le même couple de vecteurs calculé de quatre façons. Les quatre résultats coïncident toujours."),

    texte("Les relations métriques dans un triangle", """
Le produit scalaire donne trois relations qui achèvent l'étude du triangle. On note $a = BC$, $b = AC$, $c = AB$, $\\mathcal{A}$ l'aire et $R$ le rayon du cercle circonscrit.

**Théorème d'Al-Kashi**, qui généralise Pythagore à tout triangle :

$$a^2 = b^2 + c^2 - 2bc\\cos\\widehat{A}$$

Quand $\\widehat{A} = 90°$, le cosinus s'annule et on retrouve exactement Pythagore. C'est la bonne façon de retenir la formule.

**Aire et loi des sinus** :

$$\\mathcal{A} = \\frac{1}{2}bc\\sin\\widehat{A} \\qquad \\frac{a}{\\sin\\widehat{A}} = \\frac{b}{\\sin\\widehat{B}} = \\frac{c}{\\sin\\widehat{C}} = \\frac{abc}{2\\mathcal{A}} = 2R$$

**Théorème de la médiane**, avec $A'$ milieu de $[BC]$ :

$$AB^2 + AC^2 = 2AA'^2 + \\frac{BC^2}{2} \\qquad \\vec{AB} \\cdot \\vec{AC} = AA'^2 - \\frac{BC^2}{4}$$

Le choix de la formule dépend des données. Deux côtés et l'angle entre eux : Al-Kashi. Un côté et deux angles : loi des sinus. Une médiane : théorème de la médiane.

**Exercice corrigé**

Dans un triangle, $b = 5$ cm, $c = 8$ cm et $\\widehat{A} = 60°$. Calcule $a$.

*Correction.* On connaît deux côtés et l'angle compris entre eux : c'est Al-Kashi.

$$a^2 = 5^2 + 8^2 - 2 \\times 5 \\times 8 \\times \\cos 60°$$

Or $\\cos 60° = \\dfrac{1}{2}$ :

$$a^2 = 25 + 64 - 80 \\times \\frac{1}{2} = 89 - 40 = 49$$

$$a = 7 \\text{ cm}$$

Contrôle de bon sens : $a = 7$ est compris entre $8 - 5 = 3$ et $8 + 5 = 13$, comme l'exige l'inégalité triangulaire.
"""),

    interactif("Simulation : Al-Kashi et la loi des sinus", "relations-metriques-triangle",
               "Déforme le triangle et surveille les deux formules. Rends l'angle droit et Al-Kashi redevient Pythagore."),

    quiz("Quiz du chapitre 9", [
        {"question": "Le produit scalaire de deux vecteurs est :",
         "choix": ["un vecteur", "un nombre", "un angle", "une longueur toujours positive"], "bonne": 1,
         "explication": "C'est un nombre réel, qui peut d'ailleurs être négatif."},
        {"question": "En base orthonormée, le produit scalaire de $\\vec{u}(x;y)$ et $\\vec{v}(x';y')$ vaut :",
         "choix": ["$xy' - x'y$", "$xx' + yy'$", "$xx' - yy'$", "$xy + x'y'$"], "bonne": 1,
         "explication": "La première expression est le déterminant, qui teste la colinéarité, pas l'orthogonalité."},
        {"question": "$\\vec{u}(3;-2)$ et $\\vec{v}(4;6)$ sont :",
         "choix": ["colinéaires", "orthogonaux", "égaux", "opposés"], "bonne": 1,
         "explication": "Leur produit scalaire vaut 12 − 12 = 0."},
        {"question": "Dans un triangle avec b = 5, c = 8 et l'angle A de 60°, le côté a vaut :",
         "choix": ["7 cm", "9 cm", "13 cm", "3 cm"], "bonne": 0,
         "explication": "Al-Kashi donne a² = 25 + 64 − 40 = 49, donc a = 7 cm."},
        {"question": "Le théorème d'Al-Kashi se réduit à Pythagore quand :",
         "choix": ["le triangle est isocèle", "l'angle A vaut 90°", "le triangle est équilatéral", "jamais"], "bonne": 1,
         "explication": "Le cosinus de 90 degrés est nul, et le terme correctif disparaît."},
    ]),
])

ecrire(10, [
    texte("Représenter une droite dans le plan", """
Une droite $(D)$ passant par $A(x_0 ; y_0)$ et de vecteur directeur $\\vec{u}(a ; b)$ se décrit de deux façons.

**La représentation paramétrique** suit le mouvement d'un point le long de la droite :

$$\\begin{cases} x = x_0 + at \\\\ y = y_0 + bt \\end{cases} \\quad t \\in \\mathbb{R}$$

Chaque valeur du paramètre $t$ donne un point de la droite, et $t = 0$ redonne $A$.

**L'équation cartésienne** s'écrit :

$$ux + vy + w = 0$$

Deux lectures immédiates : le vecteur $(-v ; u)$ est un **vecteur directeur**, et le vecteur $(u ; v)$ est un **vecteur normal**, c'est-à-dire perpendiculaire à la droite.

Pour passer du paramétrique au cartésien, on élimine $t$ entre les deux équations.

**Exercice corrigé**

Donne une équation cartésienne de la droite passant par $A(1 ; 2)$ et de vecteur directeur $\\vec{u}(3 ; -1)$.

*Correction.* Méthode par le déterminant : un point $M(x ; y)$ appartient à la droite si et seulement si $\\vec{AM}$ et $\\vec{u}$ sont colinéaires.

$$\\vec{AM}(x-1 ; y-2)$$

$$\\det(\\vec{AM}, \\vec{u}) = (x-1)(-1) - 3(y-2) = 0$$

$$-x + 1 - 3y + 6 = 0$$

$$-x - 3y + 7 = 0 \\quad \\text{ou} \\quad x + 3y - 7 = 0$$

Vérification avec $A$ : $1 + 3 \\times 2 - 7 = 0$. Le point appartient bien à la droite.

Contrôle du vecteur directeur : avec $u = 1$ et $v = 3$, le directeur est $(-3 ; 1)$, qui est bien colinéaire à $(3 ; -1)$.
"""),

    interactif("Simulation : paramétrique et cartésienne", "droite-equations-2c",
               "Fais varier le paramètre et vois le point parcourir la droite. L'équation cartésienne se déduit en éliminant t."),

    texte("L'équation d'un cercle", """
Le cercle de centre $\\Omega(a ; b)$ et de rayon $R$ a pour équation :

$$(x-a)^2 + (y-b)^2 = R^2$$

C'est simplement la traduction de $\\Omega M = R$, élevée au carré pour supprimer la racine.

En développant, on obtient la **forme développée** :

$$x^2 + y^2 - 2ax - 2by + c = 0$$

Pour retrouver le centre et le rayon à partir de cette forme, on complète les carrés en $x$ et en $y$. Si le second membre obtenu est négatif, l'équation ne décrit aucun cercle.

**Caractérisation par le diamètre.** Le cercle de diamètre $[AB]$ est l'ensemble des points $M$ tels que :

$$\\vec{MA} \\cdot \\vec{MB} = 0$$

C'est la traduction vectorielle du fait qu'un angle inscrit dans un demi-cercle est droit.

**L'intersection d'une droite et d'un cercle** se trouve en résolvant le système de leurs deux équations, par substitution. On obtient une équation du second degré, dont le nombre de solutions donne la position relative : deux points, un seul, ou aucun.

**Exercice corrigé**

Détermine le centre et le rayon du cercle d'équation $x^2 + y^2 - 6x + 4y - 12 = 0$.

*Correction.* On complète les carrés.

Pour $x$ : $x^2 - 6x = (x-3)^2 - 9$.

Pour $y$ : $y^2 + 4y = (y+2)^2 - 4$.

L'équation devient :

$$(x-3)^2 - 9 + (y+2)^2 - 4 - 12 = 0$$

$$(x-3)^2 + (y+2)^2 = 25$$

**Le centre est $\\Omega(3 ; -2)$ et le rayon vaut $\\sqrt{25} = 5$.**

Attention au signe : dans $(y+2)^2$, l'ordonnée du centre est $-2$, et non $+2$.
"""),

    interactif("Simulation : équation de cercle et intersections", "cercle-equation-2c",
               "Complète les carrés pour retrouver centre et rayon, puis coupe le cercle par une droite et compte les points."),

    quiz("Quiz du chapitre 10", [
        {"question": "Dans l'équation $ux + vy + w = 0$, un vecteur normal est :",
         "choix": ["$(u ; v)$", "$(-v ; u)$", "$(w ; 0)$", "$(v ; u)$"], "bonne": 0,
         "explication": "Le couple des coefficients donne le vecteur normal, et (−v ; u) donne le directeur."},
        {"question": "Une équation cartésienne de la droite passant par $A(1;2)$ de directeur $\\vec{u}(3;-1)$ est :",
         "choix": ["$x + 3y - 7 = 0$", "$3x - y + 1 = 0$", "$x - 3y + 5 = 0$", "$3x + y - 5 = 0$"], "bonne": 0,
         "explication": "On annule le déterminant de AM et de u, et on vérifie que A satisfait l'équation."},
        {"question": "L'équation d'un cercle de centre $\\Omega(a;b)$ et de rayon R est :",
         "choix": ["$(x-a)^2 + (y-b)^2 = R$", "$(x-a)^2 + (y-b)^2 = R^2$", "$(x+a)^2 + (y+b)^2 = R^2$", "$x^2 + y^2 = R^2$"], "bonne": 1,
         "explication": "C'est la traduction de la distance au centre, élevée au carré."},
        {"question": "Le cercle $x^2 + y^2 - 6x + 4y - 12 = 0$ a pour centre :",
         "choix": ["$(3 ; -2)$", "$(-3 ; 2)$", "$(6 ; -4)$", "$(3 ; 2)$"], "bonne": 0,
         "explication": "En complétant les carrés, on obtient (x − 3)² + (y + 2)² = 25, donc le centre est (3 ; −2)."},
        {"question": "Le cercle de diamètre [AB] est l'ensemble des M tels que :",
         "choix": ["$MA = MB$", "$\\vec{MA} \\cdot \\vec{MB} = 0$", "$MA + MB = AB$", "$\\det(\\vec{MA}, \\vec{MB}) = 0$"], "bonne": 1,
         "explication": "C'est la traduction vectorielle de l'angle droit inscrit dans un demi-cercle."},
    ]),
])

ecrire(11, [
    texte("Les isométries du plan", """
Une **isométrie** est une transformation qui conserve les distances. Quatre sont au programme.

La **symétrie orthogonale** d'axe $(d)$ : chaque point a pour image son symétrique par pliage. Elle retourne la figure.

La **symétrie centrale** de centre $O$ : c'est la rotation d'un demi-tour autour de $O$.

La **translation** de vecteur $\\vec{u}$ : tous les points glissent de la même façon.

La **rotation** de centre $O$ et d'angle $\\theta$, dans le plan orienté : chaque point tourne de $\\theta$ autour de $O$, en conservant sa distance au centre.

Toutes conservent les distances, les angles, l'alignement, le parallélisme, les aires et les cercles. Elles diffèrent par ce qu'elles laissent fixe : un axe entier pour la symétrie orthogonale, un seul point pour la symétrie centrale et la rotation, aucun point pour une translation non nulle.

**Exercice corrigé**

Quelle transformation envoie un triangle sur un triangle superposable, sans le retourner, et en laissant un seul point fixe ?

*Correction.* Conserver les distances sans retourner la figure écarte la **symétrie orthogonale**, qui inverse le sens de parcours.

Laisser un point fixe écarte la **translation**, qui n'en laisse aucun si son vecteur est non nul.

Restent la **rotation** et la **symétrie centrale**, cette dernière étant d'ailleurs la rotation d'angle $180°$.

La réponse est donc une **rotation** de centre ce point fixe.
"""),

    interactif("Simulation : les quatre isométries", "isometries-plan",
               "Applique chaque transformation à la même figure et compare. Repère les points fixes et le sens de parcours."),

    texte("L'homothétie et ses usages", """
L'**homothétie** de centre $O$ et de rapport $k$, avec $k \\neq 0$, associe à tout point $M$ le point $M'$ tel que :

$$\\vec{OM'} = k\\,\\vec{OM}$$

Elle n'est pas une isométrie : elle **multiplie les longueurs par $|k|$**. Les aires, elles, sont multipliées par $k^2$.

Elle conserve en revanche les angles, l'alignement et le parallélisme. Une droite et son image sont toujours parallèles.

Le signe de $k$ compte. Si $k > 0$, l'image est du même côté du centre. Si $k < 0$, elle est de l'autre côté, et la figure est retournée par le centre. Pour $k = -1$, on retrouve exactement la symétrie centrale.

Ces transformations servent à trois choses au programme : construire des images, déterminer des **lieux géométriques**, et résoudre des problèmes de **chemin minimum**, d'alignement ou de position de droites.

Le problème du chemin minimum est le plus élégant. Pour trouver le plus court chemin d'un point $A$ à un point $B$ en touchant une droite $(d)$, on remplace $B$ par son symétrique $B'$ par rapport à $(d)$. Le chemin le plus court passe alors par l'intersection de $[AB']$ avec $(d)$, puisqu'une ligne droite est le plus court chemin.

**Exercice corrigé**

Une homothétie de centre $O$ et de rapport $k = 3$ transforme un triangle d'aire 5 cm². Quelle est l'aire du triangle image ?

*Correction.* L'homothétie multiplie les longueurs par $|k| = 3$.

Les aires, elles, sont multipliées par $k^2$, puisqu'une aire est un produit de deux longueurs :

$$\\mathcal{A}' = 3^2 \\times 5 = 9 \\times 5 = 45 \\text{ cm}^2$$

**L'aire du triangle image est de 45 cm².**

L'erreur à éviter serait de multiplier par 3, ce qui donnerait 15 cm². Le facteur est bien le carré du rapport.
"""),

    interactif("Simulation : homothétie et chemin minimum", "homothetie-chemin-minimum",
               "Change le rapport, y compris en négatif, et regarde la figure grandir ou se retourner. Résous ensuite un chemin minimum par symétrie."),

    quiz("Quiz du chapitre 11", [
        {"question": "Laquelle de ces transformations retourne la figure ?",
         "choix": ["la translation", "la symétrie orthogonale", "la rotation", "l'homothétie de rapport positif"], "bonne": 1,
         "explication": "Elle agit comme un miroir et inverse le sens de parcours des sommets."},
        {"question": "La symétrie centrale est aussi :",
         "choix": ["une translation", "une rotation d'angle 180°", "une homothétie de rapport 2", "une symétrie orthogonale"], "bonne": 1,
         "explication": "C'est le demi-tour autour du centre, et c'est aussi l'homothétie de rapport −1."},
        {"question": "Une homothétie de rapport k multiplie les aires par :",
         "choix": ["$k$", "$k^2$", "$2k$", "$|k|$"], "bonne": 1,
         "explication": "Une aire est un produit de deux longueurs, chacune multipliée par k."},
        {"question": "Une homothétie de rapport 3 transforme un triangle d'aire 5 cm². L'aire image vaut :",
         "choix": ["15 cm²", "45 cm²", "8 cm²", "5 cm²"], "bonne": 1,
         "explication": "9 × 5 = 45 cm². Multiplier par 3 seulement est l'erreur classique."},
        {"question": "Pour trouver le plus court chemin de A à B en touchant une droite (d), on utilise :",
         "choix": ["une translation", "le symétrique de B par rapport à (d)", "une homothétie", "la médiatrice de [AB]"], "bonne": 1,
         "explication": "Le chemin devient alors une ligne droite, qui est le plus court chemin."},
    ]),
])

ecrire(12, [
    texte("Les axiomes d'incidence", """
La géométrie de l'espace repose sur deux axiomes, admis sans démonstration.

**Par deux points distincts passe une unique droite.**

**Par trois points non alignés passe un unique plan.**

Le mot **non alignés** est essentiel. Si les trois points sont alignés, une infinité de plans les contiennent : imagine une porte qui tourne autour de ses gonds, tous ses plans contiennent la même droite.

Deux conséquences utiles pour déterminer un plan. Un plan est aussi défini par une droite et un point hors de cette droite, ou par deux droites sécantes, ou par deux droites parallèles distinctes.

Le repérage dans l'espace est hors programme en 2nde C.

**Exercice corrigé**

Combien de plans passent par trois points alignés ? Et par une droite et un point hors de cette droite ?

*Correction.* Par trois points alignés, il passe une **infinité** de plans. L'axiome exige des points non alignés, et c'est précisément pourquoi.

Par une droite $(d)$ et un point $A$ hors de $(d)$, il passe un **unique** plan. En effet, on peut choisir deux points distincts sur $(d)$ : avec $A$, cela fait trois points non alignés, puisque $A$ n'est pas sur $(d)$. L'axiome s'applique.
"""),

    interactif("Simulation : déterminer un plan", "axiomes-incidence-espace",
               "Place des points et des droites dans l'espace et vois quand le plan devient unique. Aligne les trois points pour voir l'infinité."),

    texte("Les positions relatives dans l'espace", """
Trois tableaux à connaître, et le pavé droit permet de tout visualiser.

**Deux droites.** Elles sont **coplanaires**, et alors sécantes ou parallèles ; ou **non coplanaires**, et alors elles ne se rencontrent jamais sans être parallèles.

**Une droite et un plan.** Trois cas. La droite est **incluse** dans le plan. Elle lui est **strictement parallèle**, sans aucun point commun. Elle lui est **sécante**, en exactement un point.

**Deux plans.** Deux cas seulement. Ils sont **parallèles**, confondus ou strictement parallèles. Ou ils sont **sécants**, et leur intersection est alors une **droite**, jamais un point.

Ce dernier point est celui que les élèves ratent le plus. Deux plans qui se coupent le font toujours selon une droite entière.

**Exercice corrigé**

Dans un cube $ABCDEFGH$, précise la position relative de la droite $(AE)$ et du plan $(BCGF)$, puis celle des plans $(ABCD)$ et $(ABFE)$.

*Correction.* La droite $(AE)$ est une arête verticale de la face avant gauche. Le plan $(BCGF)$ est la face de droite.

$(AE)$ n'a aucun point commun avec cette face, et elle est parallèle aux arêtes verticales $(BF)$ et $(CG)$ qui y sont contenues. Donc $(AE)$ est **strictement parallèle** au plan $(BCGF)$.

Pour les deux plans : $(ABCD)$ est la face du bas, $(ABFE)$ une face verticale. Ils se rencontrent, donc ils sont sécants, et leur intersection est la droite $(AB)$, qui est l'arête commune.
"""),

    interactif("Simulation : positions relatives dans le cube", "positions-relatives-cube",
               "Choisis deux éléments du cube, arêtes ou faces, et vois leur position relative s'afficher avec la justification."),

    figure("Le cube et les positions relatives", """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260" width="400" height="260">
  <rect x="0" y="0" width="400" height="260" fill="#ffffff"/>
  <polygon points="80,200 220,200 280,150 140,150" fill="#dbeafe" fill-opacity="0.55" stroke="#2563eb" stroke-width="1.6"/>
  <polygon points="80,80 220,80 280,30 140,30" fill="#dbeafe" fill-opacity="0.35" stroke="#2563eb" stroke-width="1.6"/>
  <line x1="80" y1="200" x2="80" y2="80" stroke="#b91c1c" stroke-width="2.4"/>
  <line x1="220" y1="200" x2="220" y2="80" stroke="#334155" stroke-width="1.6"/>
  <line x1="280" y1="150" x2="280" y2="30" stroke="#334155" stroke-width="1.6"/>
  <line x1="140" y1="150" x2="140" y2="30" stroke="#334155" stroke-width="1.6" stroke-dasharray="4 3"/>
  <polygon points="220,200 280,150 280,30 220,80" fill="#bbf7d0" fill-opacity="0.45" stroke="#14532d" stroke-width="1.6"/>
  <circle cx="80" cy="200" r="3.5" fill="#0f172a"/><text x="66" y="214" font-size="11" font-weight="700" fill="#0f172a">A</text>
  <circle cx="220" cy="200" r="3.5" fill="#0f172a"/><text x="218" y="216" font-size="11" font-weight="700" fill="#0f172a">B</text>
  <circle cx="280" cy="150" r="3.5" fill="#0f172a"/><text x="286" y="156" font-size="11" font-weight="700" fill="#0f172a">C</text>
  <circle cx="140" cy="150" r="3.5" fill="#0f172a"/><text x="126" y="146" font-size="11" font-weight="700" fill="#0f172a">D</text>
  <circle cx="80" cy="80" r="3.5" fill="#0f172a"/><text x="66" y="76" font-size="11" font-weight="700" fill="#0f172a">E</text>
  <circle cx="220" cy="80" r="3.5" fill="#0f172a"/><text x="222" y="74" font-size="11" font-weight="700" fill="#0f172a">F</text>
  <circle cx="280" cy="30" r="3.5" fill="#0f172a"/><text x="286" y="28" font-size="11" font-weight="700" fill="#0f172a">G</text>
  <circle cx="140" cy="30" r="3.5" fill="#0f172a"/><text x="126" y="26" font-size="11" font-weight="700" fill="#0f172a">H</text>
  <text x="20" y="140" font-size="10" fill="#7f1d1d">(AE)</text>
  <text x="300" y="110" font-size="10" fill="#14532d">plan (BCGF)</text>
  <text x="200" y="248" font-size="10" fill="#475569" text-anchor="middle">(AE) est strictement parallele au plan (BCGF)</text>
</svg>"""),

    quiz("Quiz du chapitre 12", [
        {"question": "Par trois points alignés passent :",
         "choix": ["un seul plan", "aucun plan", "une infinité de plans", "exactement deux plans"], "bonne": 2,
         "explication": "C'est pourquoi l'axiome exige que les trois points soient non alignés."},
        {"question": "L'intersection de deux plans sécants est :",
         "choix": ["un point", "une droite", "un plan", "vide"], "bonne": 1,
         "explication": "Deux plans qui se rencontrent le font toujours selon une droite entière."},
        {"question": "Deux droites de l'espace qui ne sont ni sécantes ni parallèles sont :",
         "choix": ["confondues", "non coplanaires", "perpendiculaires", "impossibles"], "bonne": 1,
         "explication": "Aucun plan ne les contient toutes les deux : c'est le cas propre à l'espace."},
        {"question": "Une droite et un plan peuvent être :",
         "choix": ["seulement sécants", "sécants, strictement parallèles, ou la droite incluse dans le plan", "toujours parallèles", "toujours perpendiculaires"], "bonne": 1,
         "explication": "Trois cas, et le troisième correspond à une droite entièrement contenue dans le plan."},
        {"question": "Un plan est déterminé de façon unique par :",
         "choix": ["deux points", "une droite et un point hors de cette droite", "trois points alignés", "un seul point"], "bonne": 1,
         "explication": "Deux points de la droite plus le point extérieur forment trois points non alignés."},
    ]),
])
