# -*- coding: utf-8 -*-
"""Module 10 et debut du module 11, chapitres 5 a 8."""
from build4 import texte, figure, interactif, quiz, ecrire

# ===========================================================================
# Chapitre 5 : la proportionnalité et le produit en croix
# ===========================================================================

ecrire(5, [
    texte("Le produit en croix", """
Dans un tableau de proportionnalité à deux colonnes, les quatre nombres sont liés par une égalité très commode.

Si $\\dfrac{a}{b} = \\dfrac{c}{d}$, avec $b \\neq 0$ et $d \\neq 0$, alors :

$$a \\times d = b \\times c$$

On multiplie en diagonale, et les deux produits sont égaux. C'est le **produit en croix**.

Son intérêt : il permet de retrouver une quatrième valeur quand on en connaît trois. On isole l'inconnue comme dans n'importe quelle équation.

Attention à bien ranger le tableau avant de croiser : les grandeurs de même nature doivent être sur la même ligne. Mélanger des kilos et des francs dans une même ligne fausse tout.

**Exercice corrigé**

Au marché, 3 kg de tomates coûtent 1 500 F. Combien coûtent 7 kg ?

*Correction.* Dressons le tableau, les kilos sur une ligne, les francs sur l'autre.

| Kilos | 3 | 7 |
|---|---|---|
| Prix en F | 1 500 | $x$ |

Le produit en croix donne :

$$3 \\times x = 7 \\times 1500$$

$$3x = 10\\,500$$

$$x = \\frac{10500}{3} = 3500$$

**Sept kilos coûtent 3 500 F CFA.**

Contrôle de bon sens : 7 kg, c'est un peu plus du double de 3 kg, et 3 500 F est un peu plus du double de 1 500 F. Cohérent.
"""),

    interactif("Simulation : le produit en croix", "produit-en-croix",
               "Place les trois valeurs connues dans le tableau, croise les diagonales, et isole l'inconnue."),

    texte("La linéarité d'un tableau de proportionnalité", """
Un tableau de proportionnalité se manipule colonne par colonne, et c'est souvent plus rapide que le produit en croix.

**On peut additionner deux colonnes** pour en former une nouvelle. Si 3 kg coûtent 1 500 F et 4 kg coûtent 2 000 F, alors 7 kg coûtent $1500 + 2000 = 3500$ F.

**On peut multiplier une colonne par un même nombre non nul.** Si 3 kg coûtent 1 500 F, alors 6 kg coûtent $2 \\times 1500 = 3000$ F, et 1,5 kg coûtent $1500 \\div 2 = 750$ F.

On peut aussi soustraire deux colonnes. Si 7 kg coûtent 3 500 F et 3 kg coûtent 1 500 F, alors 4 kg coûtent $3500 - 1500 = 2000$ F.

Ces gestes ne marchent **que** dans un tableau de proportionnalité. Avec des frais fixes, ils donnent des résultats faux : c'est d'ailleurs un bon test.

**Exercice corrigé**

Sachant que 5 cahiers coûtent 1 750 F, trouve le prix de 12 cahiers sans poser de division compliquée.

*Correction.* On décompose 12 en $10 + 2$.

Pour 10 cahiers, on multiplie la colonne des 5 par 2 : $2 \\times 1750 = 3500$ F.

Pour 2 cahiers, on part des 10 et on divise par 5 : $3500 \\div 5 = 700$ F.

Pour 12 cahiers, on additionne les deux colonnes : $3500 + 700 = 4200$ F.

**Douze cahiers coûtent 4 200 F CFA.**

Contrôle par le coefficient : un cahier coûte $1750 \\div 5 = 350$ F, et $350 \\times 12 = 4200$ F. Même résultat.
"""),

    interactif("Simulation : jouer avec les colonnes", "linearite-tableau",
               "Additionne, soustrais ou multiplie des colonnes pour atteindre la valeur cherchée. Essaie ensuite sur un tableau non proportionnel."),

    quiz("Quiz du chapitre 5", [
        {"question": "Si $\\dfrac{a}{b} = \\dfrac{c}{d}$, alors :",
         "choix": ["$a \\times c = b \\times d$", "$a \\times d = b \\times c$", "$a + d = b + c$", "$a \\times b = c \\times d$"],
         "bonne": 1,
         "explication": "On multiplie en diagonale : a avec d, et b avec c."},
        {"question": "3 kg de tomates coûtent 1 500 F. Combien coûtent 7 kg ?",
         "choix": ["3 500 F", "4 500 F", "2 500 F", "10 500 F"],
         "bonne": 0,
         "explication": "3x = 7 × 1 500 = 10 500, donc x = 3 500 F. La valeur 10 500 est le produit avant division."},
        {"question": "Dans un tableau de proportionnalité, on peut :",
         "choix": ["additionner deux colonnes", "ajouter un même nombre à chaque case", "additionner les deux lignes", "rien faire d'autre que le produit en croix"],
         "bonne": 0,
         "explication": "C'est la linéarité : additionner deux colonnes en forme une nouvelle, valable pour les deux lignes à la fois."},
        {"question": "Avant d'appliquer le produit en croix, il faut :",
         "choix": ["simplifier les fractions", "ranger les grandeurs de même nature sur la même ligne", "convertir en pourcentages", "calculer la moyenne"],
         "bonne": 1,
         "explication": "Mélanger des kilos et des francs sur une même ligne fausse complètement le calcul."},
        {"question": "Les règles de linéarité s'appliquent :",
         "choix": ["à tous les tableaux", "seulement aux tableaux de proportionnalité", "seulement avec des entiers", "seulement à deux colonnes"],
         "bonne": 1,
         "explication": "Avec des frais fixes, additionner deux colonnes donne un résultat faux, ce qui sert justement de test."},
    ]),
])

# ===========================================================================
# Chapitre 6 : les statistiques
# ===========================================================================

ecrire(6, [
    texte("Effectifs, fréquences et mode", """
Tu connais déjà l'effectif et la fréquence. En 4ème, on exprime la fréquence **en pourcentage** :

$$f\\% = \\frac{\\text{effectif}}{\\text{effectif total}} \\times 100$$

Le total des fréquences en pourcentage vaut toujours 100 %. C'est le contrôle à faire systématiquement.

Le **mode** d'une série est la modalité qui a le **plus grand effectif**. Attention à deux pièges fréquents.

Le mode est la **modalité**, pas son effectif. Si la note 7 est obtenue par 6 élèves, le mode est 7, et non 6.

Une série peut avoir **plusieurs modes**, quand deux modalités sont à égalité au sommet. On parle alors de série bimodale.

**Exercice corrigé**

Voici les notes de 20 élèves : 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1). Calcule les fréquences en pourcentage et donne le mode.

*Correction.* L'effectif total est 20.

Note 5 : $\\dfrac{3}{20} \\times 100 = 15$ %. Note 6 : 20 %. Note 7 : 30 %. Note 8 : 20 %. Note 9 : 10 %. Note 10 : 5 %.

Contrôle : $15 + 20 + 30 + 20 + 10 + 5 = 100$ %. Le tableau est juste.

Le plus grand effectif est 6, atteint pour la note 7. **Le mode est 7.**
"""),

    interactif("Simulation : fréquences en pourcentage et mode", "frequences-mode",
               "Change les effectifs et surveille le total des pourcentages. Crée une égalité au sommet pour obtenir une série bimodale."),

    texte("La moyenne d'une série", """
La **moyenne** d'une série statistique est la somme des produits valeur par effectif, divisée par l'effectif total :

$$\\overline{x} = \\frac{x_1 n_1 + x_2 n_2 + \\dots + x_p n_p}{N}$$

C'est la valeur que prendrait chaque individu si on répartissait le total équitablement.

L'erreur la plus répandue est d'additionner les valeurs sans tenir compte des effectifs. Dans l'exemple des notes, faire $\\dfrac{5+6+7+8+9+10}{6}$ donnerait 7,5, ce qui est faux : cela supposerait que chaque note a été obtenue par un seul élève.

Trois repères à distinguer : la moyenne tient compte de toutes les valeurs, le mode ne retient que la plus fréquente, et l'effectif total dit seulement combien d'individus ont été observés.

**Exercice corrigé**

Reprends les notes : 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1). Calcule la moyenne.

*Correction.* On calcule la somme des produits :

$$5 \\times 3 = 15 \\quad 6 \\times 4 = 24 \\quad 7 \\times 6 = 42 \\quad 8 \\times 4 = 32 \\quad 9 \\times 2 = 18 \\quad 10 \\times 1 = 10$$

Somme : $15 + 24 + 42 + 32 + 18 + 10 = 141$.

Effectif total : $3 + 4 + 6 + 4 + 2 + 1 = 20$.

$$\\overline{x} = \\frac{141}{20} = 7{,}05$$

**La moyenne de la classe est 7,05 sur 10.**

Contrôle de bon sens : la moyenne doit tomber entre la plus petite et la plus grande valeur, donc entre 5 et 10. C'est le cas.
"""),

    interactif("Simulation : calculer la moyenne", "moyenne-ponderee",
               "Compare la moyenne pondérée et la moyenne naïve des valeurs. L'écart montre pourquoi les effectifs comptent."),

    texte("Lire un diagramme", """
Deux représentations sont au programme.

Le **diagramme à bâtons** convient aux caractères quantitatifs discrets, comme des notes. Chaque modalité porte un bâton dont la hauteur est proportionnelle à l'effectif.

Le **diagramme à bandes**, horizontales ou verticales, convient aussi aux caractères qualitatifs. Les bandes ont toutes la même largeur, seule la longueur varie.

Pour lire un diagramme correctement, trois réflexes.

Regarde l'échelle de l'axe vertical. Un axe qui ne part pas de zéro exagère les écarts, et c'est une façon courante de tromper le lecteur.

Vérifie ce que représente la hauteur : un effectif ou une fréquence. Les deux diagrammes se ressemblent mais ne disent pas la même chose.

Additionne les effectifs pour retrouver l'effectif total, et contrôle qu'il correspond à l'énoncé.

**Exercice corrigé**

Un diagramme à bâtons montre les moyens de transport de 50 élèves : à pied 22, moto-taxi 15, bus 9, voiture 4. Quelle est la fréquence des élèves qui viennent à pied, et quel est le mode ?

*Correction.* Fréquence des élèves à pied :

$$\\frac{22}{50} \\times 100 = 44\\ \\%$$

Le plus grand effectif est 22, pour la marche à pied. **Le mode est « à pied ».**

Remarque : le caractère est qualitatif, donc on ne peut pas calculer de moyenne. On peut parler de mode, mais pas de moyenne des moyens de transport. C'est une distinction que les correcteurs vérifient.
"""),

    interactif("Simulation : lire et construire un diagramme", "diagramme-batons-bandes",
               "Passe du tableau au diagramme, change l'échelle, et vois comment un axe tronqué déforme la lecture."),

    figure("Diagramme à bâtons des notes de la classe", """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <line x1="55" y1="195" x2="375" y2="195" stroke="#334155" stroke-width="2"/>
  <line x1="55" y1="195" x2="55" y2="30" stroke="#334155" stroke-width="2"/>
  <text x="40" y="200" font-size="10" fill="#475569">0</text>
  <line x1="51" y1="168" x2="55" y2="168" stroke="#334155" stroke-width="1"/>
  <text x="40" y="172" font-size="10" fill="#475569">1</text>
  <line x1="51" y1="114" x2="55" y2="114" stroke="#334155" stroke-width="1"/>
  <text x="40" y="118" font-size="10" fill="#475569">3</text>
  <line x1="51" y1="60" x2="55" y2="60" stroke="#334155" stroke-width="1"/>
  <text x="40" y="64" font-size="10" fill="#475569">5</text>
  <rect x="85" y="114" width="26" height="81" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="135" y="87" width="26" height="108" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="185" y="33" width="26" height="162" fill="#fcd34d" stroke="#92400e" stroke-width="1.3"/>
  <rect x="235" y="87" width="26" height="108" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="285" y="141" width="26" height="54" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="335" y="168" width="26" height="27" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <text x="98" y="210" font-size="10" fill="#0f172a" text-anchor="middle">5</text>
  <text x="148" y="210" font-size="10" fill="#0f172a" text-anchor="middle">6</text>
  <text x="198" y="210" font-size="10" fill="#92400e" text-anchor="middle" font-weight="700">7</text>
  <text x="248" y="210" font-size="10" fill="#0f172a" text-anchor="middle">8</text>
  <text x="298" y="210" font-size="10" fill="#0f172a" text-anchor="middle">9</text>
  <text x="348" y="210" font-size="10" fill="#0f172a" text-anchor="middle">10</text>
  <text x="215" y="228" font-size="10" fill="#475569" text-anchor="middle">notes sur 10</text>
  <text x="198" y="27" font-size="10" fill="#92400e" text-anchor="middle" font-weight="700">mode</text>
  <text x="215" y="18" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Effectifs des 20 eleves</text>
</svg>"""),

    quiz("Quiz du chapitre 6", [
        {"question": "La fréquence en pourcentage se calcule par :",
         "choix": ["effectif ÷ 100", "(effectif ÷ effectif total) × 100", "effectif total ÷ effectif", "effectif × 100"],
         "bonne": 1,
         "explication": "On rapporte l'effectif au total, puis on multiplie par 100. La somme doit retomber sur 100 %."},
        {"question": "La note 7 est obtenue par 6 élèves, et c'est le plus grand effectif. Le mode est :",
         "choix": ["6", "7", "20", "7,05"],
         "bonne": 1,
         "explication": "Le mode est la modalité, donc la note 7, et non son effectif qui vaut 6."},
        {"question": "Avec les notes 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1), la moyenne vaut :",
         "choix": ["7,5", "7,05", "141", "20"],
         "bonne": 1,
         "explication": "141 ÷ 20 = 7,05. La valeur 7,5 vient de l'oubli des effectifs, et 141 est la somme avant division."},
        {"question": "Peut-on calculer la moyenne d'un caractère qualitatif comme le moyen de transport ?",
         "choix": ["Oui, toujours", "Non, seulement le mode", "Oui, si les effectifs sont entiers", "Oui, en numérotant les modalités"],
         "bonne": 1,
         "explication": "Une moyenne exige des valeurs numériques. Sur un caractère qualitatif, seul le mode a un sens."},
        {"question": "Un axe vertical qui ne part pas de zéro :",
         "choix": ["est interdit", "exagère les écarts entre les barres", "ne change rien", "divise les effectifs par deux"],
         "bonne": 1,
         "explication": "C'est une façon courante de tromper le lecteur : les écarts paraissent bien plus grands qu'ils ne sont."},
    ]),
])

# ===========================================================================
# Chapitre 7 : les distances et la bissectrice
# ===========================================================================

ecrire(7, [
    texte("La distance d'un point à une droite", """
La distance d'un point $A$ à une droite $(d)$ est la longueur $AH$, où $H$ est le **pied de la perpendiculaire** à $(d)$ passant par $A$.

Ce n'est pas une définition arbitraire : c'est la **plus courte** de toutes les distances de $A$ aux points de $(d)$. Tout autre point $M$ de la droite donne $AM > AH$.

Pourquoi ? Parce que le triangle $AHM$ est rectangle en $H$, et que dans un triangle rectangle, l'hypoténuse est toujours le plus long côté. Or $[AM]$ est l'hypoténuse.

La **distance entre deux droites parallèles** se définit de la même façon : on prend un point quelconque de l'une, et on mesure sa distance à l'autre. Le résultat ne dépend pas du point choisi, et c'est justement ce qui caractérise des droites parallèles.

**Exercice corrigé**

$(d)$ est une droite et $A$ un point hors de $(d)$. On place $H$, pied de la perpendiculaire issue de $A$, et un autre point $M$ de $(d)$ avec $HM = 4$ cm. Sachant que $AH = 3$ cm, calcule $AM$.

*Correction.* Le triangle $AHM$ est rectangle en $H$, puisque $(AH)$ est perpendiculaire à $(d)$.

D'après le théorème de Pythagore :

$$AM^2 = AH^2 + HM^2 = 3^2 + 4^2 = 9 + 16 = 25$$

$$AM = 5 \\text{ cm}$$

On vérifie que $AM = 5 > AH = 3$ : la distance de $A$ à la droite est bien la plus courte.
"""),

    interactif("Simulation : la plus courte distance", "distance-point-droite",
               "Fais glisser un point le long de la droite et regarde la longueur mesurée. Cherche le minimum : il tombe sur la perpendiculaire."),

    texte("La caractérisation de la bissectrice", """
En 6ème, la bissectrice était la demi-droite qui partage un angle en deux angles égaux. En 4ème, on en donne une seconde définition, bien plus utile pour démontrer.

**Un point $M$ appartient à la bissectrice d'un angle si et seulement si il est équidistant des deux côtés de cet angle.**

Équidistant des côtés signifie : à la même distance de chacune des deux droites, donc avec deux perpendiculaires de même longueur.

Compare avec ce que tu sais déjà. La médiatrice est l'ensemble des points équidistants de deux **points**. La bissectrice est l'ensemble des points équidistants de deux **droites**. Deux objets différents, même idée.

C'est cette caractérisation qui explique le cercle inscrit dans un triangle, que tu verras au chapitre suivant.

**Exercice corrigé**

Un terrain a la forme d'un angle formé par deux murs. On veut y planter un arbre à égale distance des deux murs, et à 6 m du sommet de l'angle. Où le planter, et combien y a-t-il de solutions ?

*Correction.* Être à égale distance des deux murs signifie appartenir à la **bissectrice** de l'angle qu'ils forment.

Être à 6 m du sommet $S$ signifie appartenir au **cercle** de centre $S$ et de rayon 6 m.

L'arbre se trouve donc à l'intersection de la bissectrice et de ce cercle. À l'intérieur de l'angle, il y a **une seule solution**.

Remarque : si on ne se limitait pas à l'intérieur de l'angle, la droite portant la bissectrice couperait le cercle en deux points, mais le second serait à l'extérieur du terrain.
"""),

    interactif("Simulation : la bissectrice, ensemble de points", "bissectrice-equidistance-4",
               "Déplace un point et compare ses deux distances aux côtés. Marque les positions où elles sont égales."),

    quiz("Quiz du chapitre 7", [
        {"question": "La distance d'un point A à une droite (d) est :",
         "choix": ["la distance à un point quelconque de (d)", "la longueur AH où H est le pied de la perpendiculaire", "la moyenne des distances", "toujours nulle"],
         "bonne": 1,
         "explication": "C'est la plus courte distance de A aux points de (d), et elle se mesure sur la perpendiculaire."},
        {"question": "Si AH = 3 cm et HM = 4 cm, avec H pied de la perpendiculaire, alors AM vaut :",
         "choix": ["5 cm", "7 cm", "1 cm", "12 cm"],
         "bonne": 0,
         "explication": "Le triangle AHM est rectangle en H, donc AM² = 9 + 16 = 25 et AM = 5 cm."},
        {"question": "Un point équidistant des deux côtés d'un angle appartient :",
         "choix": ["à la médiatrice", "à la bissectrice", "à la hauteur", "au cercle circonscrit"],
         "bonne": 1,
         "explication": "C'est la caractérisation de la bissectrice. La médiatrice, elle, concerne l'équidistance à deux points."},
        {"question": "La médiatrice est l'ensemble des points équidistants :",
         "choix": ["de deux droites", "de deux points", "de trois points", "d'un point et d'une droite"],
         "bonne": 1,
         "explication": "Deux points pour la médiatrice, deux droites pour la bissectrice : même idée, objets différents."},
        {"question": "La distance entre deux droites parallèles :",
         "choix": ["dépend du point choisi", "est la même partout", "est nulle", "ne se définit pas"],
         "bonne": 1,
         "explication": "C'est justement ce qui caractérise le parallélisme : l'écart reste constant tout du long."},
    ]),
])

# ===========================================================================
# Chapitre 8 : les triangles
# ===========================================================================

ecrire(8, [
    texte("Le théorème des milieux", """
Deux énoncés à ne pas confondre, car ils ne servent pas à la même chose.

**Théorème direct.** Dans un triangle $ABC$, si $I$ est le milieu de $[AB]$ et $J$ le milieu de $[AC]$, alors :

$$(IJ) \\parallel (BC) \\qquad \\text{et} \\qquad IJ = \\frac{BC}{2}$$

Deux conclusions d'un coup : le parallélisme et la longueur.

**Réciproque.** Dans un triangle $ABC$, la droite qui passe par le milieu $I$ de $[AB]$ et qui est parallèle à $(BC)$ coupe $[AC]$ en son milieu.

Le direct part de **deux milieux** et conclut sur le parallélisme. La réciproque part d'**un milieu et du parallélisme** et conclut sur le second milieu.

Dans une rédaction, annonce toujours lequel tu utilises, et vérifie que ses hypothèses sont bien réunies. C'est ce que le barème attend.

**Exercice corrigé**

Dans un triangle $ABC$, $I$ est le milieu de $[AB]$ et $J$ celui de $[AC]$. On sait que $BC = 9$ cm. Calcule $IJ$ et justifie que $(IJ)$ et $(BC)$ sont parallèles.

*Correction.* $I$ et $J$ sont les milieux de deux côtés du triangle $ABC$.

Or, d'après le théorème des milieux, la droite qui joint les milieux de deux côtés est parallèle au troisième côté, et sa longueur en est la moitié.

Donc $(IJ)$ est parallèle à $(BC)$, et :

$$IJ = \\frac{BC}{2} = \\frac{9}{2} = 4{,}5 \\text{ cm}$$

Remarque la forme de la rédaction : les hypothèses, puis la propriété, puis la conclusion. Ce sont les trois temps que le correcteur cherche.
"""),

    interactif("Simulation : le théorème des milieux", "theoreme-milieux",
               "Déplace les sommets et surveille le rapport entre IJ et BC. Il reste bloqué sur un demi."),

    texte("Les quatre droites concourantes du triangle", """
Les quatre familles de droites que tu connais ont chacune un point de concours, et chacun porte un nom.

Les **médiatrices** se coupent au **centre du cercle circonscrit**. Il est équidistant des trois sommets, et c'est pour cela que le cercle passe par eux.

Les **bissectrices** se coupent au **centre du cercle inscrit**. Il est équidistant des trois côtés, et c'est pour cela que le cercle est tangent à chacun.

Les **hauteurs** se coupent à l'**orthocentre**. Il peut se trouver à l'extérieur du triangle, ce qui surprend souvent.

Les **médianes** se coupent au **centre de gravité**, noté $G$. Il se situe aux deux tiers de chaque médiane à partir du sommet.

Ce dernier point est le plus précis, donc le plus souvent demandé. Si $A$ est un sommet et $M$ le milieu du côté opposé, alors :

$$AG = \\frac{2}{3} AM \\qquad \\text{et} \\qquad GM = \\frac{1}{3} AM$$

**Exercice corrigé**

Dans un triangle $ABC$, $M$ est le milieu de $[BC]$ et $G$ le centre de gravité. On sait que $AM = 12$ cm. Calcule $AG$ et $GM$.

*Correction.* Le centre de gravité se situe aux deux tiers de la médiane à partir du sommet.

$$AG = \\frac{2}{3} \\times 12 = 8 \\text{ cm}$$

$$GM = \\frac{1}{3} \\times 12 = 4 \\text{ cm}$$

Contrôle : $AG + GM = 8 + 4 = 12 = AM$. Les deux morceaux reconstituent bien la médiane, et $AG$ est le double de $GM$.
"""),

    interactif("Simulation : les quatre points de concours", "points-concours-triangle",
               "Affiche chaque famille de droites et son point de concours. Rends le triangle obtusangle pour voir l'orthocentre sortir."),

    texte("Le théorème de Pythagore", """
**Théorème direct.** Si $ABC$ est un triangle rectangle en $A$, alors :

$$BC^2 = AB^2 + AC^2$$

Le côté $[BC]$, opposé à l'angle droit, est l'**hypoténuse**. C'est toujours le plus long, et c'est lui qui est seul de son côté dans l'égalité.

**Réciproque.** Si dans un triangle $ABC$ on a $BC^2 = AB^2 + AC^2$, alors $ABC$ est rectangle en $A$.

Le direct sert à **calculer une longueur** quand on sait déjà que le triangle est rectangle. La réciproque sert à **démontrer qu'un triangle est rectangle**. Ne les échange pas.

Quelques **triplets pythagoriciens** à reconnaître de loin : $(3 ; 4 ; 5)$, $(5 ; 12 ; 13)$, $(6 ; 8 ; 10)$, $(8 ; 15 ; 17)$. Ils reviennent souvent dans les exercices.

Et une autre relation métrique, utile quand on connaît la hauteur. Si $H$ est le pied de la hauteur issue de $A$ :

$$AB \\times AC = BC \\times AH$$

Elle vient du calcul de l'aire par deux chemins différents.

**Exercice corrigé**

Un triangle a pour côtés 9 cm, 12 cm et 15 cm. Est-il rectangle ?

*Correction.* Le plus long côté est 15 cm : s'il y a un angle droit, ce côté en est l'hypoténuse.

Calculons séparément les deux membres.

$$15^2 = 225$$

$$9^2 + 12^2 = 81 + 144 = 225$$

Les deux résultats sont égaux, donc d'après la **réciproque** du théorème de Pythagore, le triangle **est rectangle**, et l'angle droit est opposé au côté de 15 cm.

Remarque : $(9 ; 12 ; 15)$ est le triplet $(3 ; 4 ; 5)$ multiplié par 3.
"""),

    interactif("Simulation : Pythagore et sa réciproque", "pythagore-reciproque",
               "Calcule les deux membres séparément et compare. Déforme le triangle pour voir l'égalité se rompre."),

    interactif("Simulation : la relation métrique AB fois AC", "relation-metrique-hauteur",
               "Vérifie que le produit des côtés de l'angle droit égale le produit de l'hypoténuse par la hauteur, en calculant l'aire de deux façons."),

    quiz("Quiz du chapitre 8", [
        {"question": "I et J sont les milieux de [AB] et [AC], et BC = 9 cm. Alors IJ vaut :",
         "choix": ["9 cm", "4,5 cm", "18 cm", "3 cm"],
         "bonne": 1,
         "explication": "Le segment des milieux vaut la moitié du troisième côté, soit 4,5 cm."},
        {"question": "Le point de concours des bissectrices est :",
         "choix": ["l'orthocentre", "le centre du cercle inscrit", "le centre du cercle circonscrit", "le centre de gravité"],
         "bonne": 1,
         "explication": "Les bissectrices donnent des points équidistants des trois côtés, donc le centre du cercle tangent aux trois côtés."},
        {"question": "Si AM = 12 cm est une médiane et G le centre de gravité, alors AG vaut :",
         "choix": ["4 cm", "6 cm", "8 cm", "12 cm"],
         "bonne": 2,
         "explication": "G est aux deux tiers depuis le sommet : AG = 2/3 × 12 = 8 cm, et GM = 4 cm."},
        {"question": "Un triangle a pour côtés 9, 12 et 15 cm. Il est :",
         "choix": ["rectangle", "isocèle", "équilatéral", "quelconque"],
         "bonne": 0,
         "explication": "15² = 225 et 9² + 12² = 225. D'après la réciproque de Pythagore, il est rectangle."},
        {"question": "Pour démontrer qu'un triangle est rectangle, on utilise :",
         "choix": ["le théorème direct de Pythagore", "la réciproque de Pythagore", "le théorème des milieux", "la relation métrique"],
         "bonne": 1,
         "explication": "Le direct calcule une longueur dans un triangle déjà connu comme rectangle. La réciproque, elle, prouve l'angle droit."},
    ]),
])
