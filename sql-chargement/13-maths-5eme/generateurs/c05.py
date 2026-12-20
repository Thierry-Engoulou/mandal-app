# -*- coding: utf-8 -*-
"""Module 6 et début du module 7 — chapitres 5 à 8."""
from build5 import texte, figure, interactif, quiz, ecrire

# ===========================================================================
# Chapitre 5 — La proportionnalité
# ===========================================================================

ecrire(5, [
    texte("Reconnaître une situation de proportionnalité", """
Deux grandeurs sont proportionnelles quand on passe de l'une à l'autre en multipliant **toujours par le même nombre**. Ce nombre s'appelle le coefficient de proportionnalité.

Le test est simple : tu divises chaque valeur de la seconde ligne par celle du dessus. Si tu retrouves toujours le même quotient, c'est proportionnel.

| Kilos d'arachides | 1 | 2 | 5 | 8 |
|---|---|---|---|---|
| Prix en F CFA | 600 | 1 200 | 3 000 | 4 800 |

Ici $600 \\div 1 = 600$, $1200 \\div 2 = 600$, $3000 \\div 5 = 600$, $4800 \\div 8 = 600$. Le coefficient vaut 600 F par kilo.

Attention aux fausses proportionnalités. L'âge et la taille d'un enfant ne sont pas proportionnels : un homme de 40 ans ne mesure pas 17 mètres. De même, un prix auquel s'ajoute un transport fixe n'est plus proportionnel, parce que zéro article coûterait quand même le transport.

**Exercice corrigé**

Le tableau suivant est-il proportionnel ?

| Nombre de cahiers | 1 | 2 | 4 | 10 |
|---|---|---|---|---|
| Prix payé | 550 | 900 | 1 600 | 3 700 |

*Correction.* $550 \\div 1 = 550$ mais $900 \\div 2 = 450$. Les quotients diffèrent, donc **ce n'est pas proportionnel**.

L'explication : il y a 200 F de frais fixes, plus 350 F par cahier. On vérifie avec $350 \\times 10 + 200 = 3700$. C'est juste.
"""),

    interactif("Simulation : proportionnel ou pas ?", "proportionnalite-quotients",
               "Affiche les quotients ligne par ligne. S'ils sont tous égaux, le tableau est proportionnel ; sinon, cherche ce qui casse la régularité."),

    texte("Vitesse, masse volumique et débit", """
Trois coefficients de proportionnalité portent un nom particulier, parce qu'on les rencontre partout.

**La vitesse moyenne** est le quotient de la distance par la durée :

$$v = \\frac{d}{t}$$

Elle s'exprime en km/h ou en m/s. Un car qui fait 240 km en 3 h roule à $240 \\div 3 = 80$ km/h.

**La masse volumique** est le quotient de la masse par le volume :

$$\\rho = \\frac{m}{V}$$

Elle s'exprime en g/cm³ ou en kg/m³. L'eau a une masse volumique de 1 g/cm³.

**Le débit** est le quotient du volume écoulé par la durée :

$$D = \\frac{V}{t}$$

Il s'exprime en L/min ou en m³/h. Un robinet qui remplit un seau de 20 L en 4 min a un débit de 5 L/min.

Dans les trois cas, c'est la même idée : une grandeur rapportée à une autre. Et dans les trois cas, tu retrouves les deux autres formules en isolant : $d = v \\times t$, $m = \\rho \\times V$, $V = D \\times t$.

**Exercice corrigé**

Un taxi part de Douala à 7 h et arrive à Édéa, à 60 km, à 7 h 50. Quelle est sa vitesse moyenne en km/h ?

*Correction.* La durée est de 50 minutes, soit $\\dfrac{50}{60} = \\dfrac{5}{6}$ d'heure.

$$v = \\frac{d}{t} = \\frac{60}{\\frac{5}{6}} = 60 \\times \\frac{6}{5} = 72$$

**La vitesse moyenne est de 72 km/h.**

Le piège est d'écrire $60 \\div 50 = 1{,}2$ : on aurait mélangé des kilomètres et des minutes. Convertis toujours avant de diviser.
"""),

    interactif("Simulation : vitesse, débit, masse volumique", "coefficients-nommes",
               "Choisis la grandeur à calculer et règle les deux autres. La simulation refuse les unités incompatibles et te dit laquelle convertir."),

    texte("Pourcentages et échelles", """
Un pourcentage est une fraction de dénominateur 100. Appliquer $t\\%$ à une quantité, c'est la multiplier par $\\dfrac{t}{100}$.

$$t\\% \\text{ de } N = \\frac{N \\times t}{100}$$

Pour une remise, on soustrait ; pour une hausse, on ajoute. Une remise de 15 % sur 4 000 F : la remise vaut $\\dfrac{4000 \\times 15}{100} = 600$ F, et on paie $4000 - 600 = 3400$ F.

Une **échelle** est elle aussi un coefficient de proportionnalité. À l'échelle $\\dfrac{1}{n}$, 1 cm sur le plan représente $n$ cm en vrai.

Donc : mesure réelle $=$ mesure sur le plan $\\times\\, n$, et mesure sur le plan $=$ mesure réelle $\\div\\, n$.

Plus $n$ est grand, plus le dessin est petit : une carte au $\\dfrac{1}{1000}$ est bien plus réduite qu'un plan au $\\dfrac{1}{50}$.

**Exercice corrigé**

Sur un plan à l'échelle $\\dfrac{1}{200}$, une salle de classe mesure 4,5 cm de long. Quelle est sa longueur réelle, en mètres ?

*Correction.* Chaque centimètre du plan vaut 200 cm en vrai.

$$4{,}5 \\times 200 = 900 \\text{ cm}$$

Et $900 \\text{ cm} = 9 \\text{ m}$.

**La salle mesure 9 mètres de long.** Le résultat est crédible pour une salle de classe, ce qui est un bon signe.
"""),

    interactif("Simulation : pourcentages et échelles", "pourcentage-echelle-5",
               "Passe du plan au terrain et retour, et applique une remise ou une hausse. Les deux situations cachent le même coefficient."),

    texte("Représenter graphiquement une proportionnalité", """
Si tu portes une situation de proportionnalité sur un quadrillage, les points obtenus ont deux propriétés remarquables.

Ils sont **alignés**, et la droite qui les porte **passe par l'origine** du repère.

C'est logique : à zéro kilo d'arachides correspond zéro franc dépensé. Le point $(0 ; 0)$ fait toujours partie du nuage.

Et cela te donne un test graphique très rapide. Si les points ne sont pas alignés, ou si la droite ne vise pas l'origine, il n'y a pas proportionnalité.

C'est exactement ce qui distingue le prix avec frais de transport : les points sont bien alignés, mais la droite coupe l'axe vertical à 200 F, pas à zéro.

**Exercice corrigé**

On relève le prix payé selon le nombre de litres de pétrole acheté : 2 L pour 1 400 F, 5 L pour 3 500 F, 8 L pour 5 600 F. Les points sont-ils alignés avec l'origine ?

*Correction.* Calculons les quotients : $1400 \\div 2 = 700$, $3500 \\div 5 = 700$, $5600 \\div 8 = 700$.

Le coefficient est constant et vaut 700 F par litre, donc la situation est proportionnelle. Les trois points sont donc **alignés avec l'origine**, sur la droite d'équation « prix $= 700 \\times$ litres ».

On peut même lire un quatrième point sans calcul : pour 10 L, la droite donne 7 000 F.
"""),

    interactif("Simulation : la droite qui passe par l'origine", "graphique-proportionnalite",
               "Place les points d'un tableau sur le quadrillage. Ajoute des frais fixes et regarde la droite décoller de l'origine."),

    quiz("Quiz du chapitre 5", [
        {"question": "Comment reconnaît-on un tableau de proportionnalité ?",
         "choix": ["Les nombres augmentent", "Les quotients d'une ligne par l'autre sont tous égaux", "La première colonne vaut 1", "Les nombres sont entiers"],
         "bonne": 1,
         "explication": "C'est le seul test fiable : un coefficient unique entre les deux lignes. Des nombres qui augmentent ne suffisent pas."},
        {"question": "Un car parcourt 240 km en 3 h. Sa vitesse moyenne est :",
         "choix": ["80 km/h", "720 km/h", "243 km/h", "0,0125 km/h"],
         "bonne": 0,
         "explication": "v = d ÷ t = 240 ÷ 3 = 80 km/h. 720 viendrait d'une multiplication au lieu d'une division."},
        {"question": "Une remise de 15 % sur 4 000 F fait payer :",
         "choix": ["600 F", "3 400 F", "4 600 F", "3 985 F"],
         "bonne": 1,
         "explication": "La remise vaut 600 F, donc on paie 4 000 − 600 = 3 400 F. La réponse 600 F est la remise elle-même, pas le prix payé."},
        {"question": "Sur un plan au 1/200, 4,5 cm représentent en réalité :",
         "choix": ["90 cm", "9 m", "900 m", "2,25 cm"],
         "bonne": 1,
         "explication": "4,5 × 200 = 900 cm, soit 9 m. La conversion finale en mètres est ce qui est attendu."},
        {"question": "Sur un graphique, une situation de proportionnalité donne :",
         "choix": ["des points alignés passant par l'origine", "une courbe", "des points alignés quelconques", "des points dispersés"],
         "bonne": 0,
         "explication": "Les deux conditions comptent. Des points alignés qui ne passent pas par l'origine signalent des frais fixes."},
    ]),
])

# ===========================================================================
# Chapitre 6 — Les statistiques
# ===========================================================================

ecrire(6, [
    texte("Population, caractère et modalités", """
La statistique commence par un vocabulaire précis. Trois mots, et il ne faut pas les confondre.

La **population** est l'ensemble des individus ou des objets étudiés. Ce ne sont pas forcément des personnes : ce peut être des mangues, des villages, des devoirs. Chaque élément s'appelle un individu.

Le **caractère** est la propriété qu'on observe sur chaque individu : la taille, la note, la couleur, le moyen de transport.

Les **modalités** sont les différentes valeurs que peut prendre ce caractère. Pour le caractère « moyen de transport », les modalités pourraient être « à pied », « moto-taxi », « bus », « voiture ».

Un caractère est **quantitatif** quand ses modalités sont des nombres qu'on peut compter ou mesurer — la note, la taille. Il est **qualitatif** quand ce sont des mots — la couleur, le village d'origine.

**Exercice corrigé**

On interroge les 50 élèves d'une classe de 5ème sur leur moyen de transport pour venir au collège. Identifie la population, le caractère, sa nature et ses modalités.

*Correction.* La population est l'ensemble des 50 élèves de la classe ; chaque élève est un individu, et l'effectif total vaut $N = 50$.

Le caractère est le moyen de transport. Il est **qualitatif**, puisque ses valeurs sont des mots et non des nombres.

Les modalités sont les réponses possibles : à pied, moto-taxi, bus, voiture.
"""),

    interactif("Simulation : trier le vocabulaire statistique", "vocabulaire-statistique",
               "Pour chaque enquête présentée, désigne la population, le caractère et ses modalités, puis dis si le caractère est quantitatif ou qualitatif."),

    texte("Effectifs et tableau des effectifs", """
L'**effectif** d'une modalité est le nombre d'individus qui la présentent.

La somme de tous les effectifs est l'**effectif total**, noté $N$. C'est le nombre d'individus de la population. Ce contrôle est précieux : si ta somme ne tombe pas sur $N$, tu as fait une erreur de comptage.

On présente les résultats dans un tableau des effectifs :

| Moyen de transport | à pied | moto-taxi | bus | voiture | Total |
|---|---|---|---|---|---|
| Effectif | 22 | 15 | 9 | 4 | 50 |

Pour construire ce tableau à partir de données brutes, utilise des bâtons de comptage et groupe-les par cinq. C'est la méthode la moins fatigante et la moins risquée.

**Exercice corrigé**

Voici les notes sur 10 de 20 élèves : 7, 5, 8, 7, 6, 9, 5, 7, 8, 6, 7, 10, 6, 5, 7, 8, 9, 6, 7, 8. Construis le tableau des effectifs.

*Correction.* On compte chaque note.

| Note | 5 | 6 | 7 | 8 | 9 | 10 | Total |
|---|---|---|---|---|---|---|---|
| Effectif | 3 | 4 | 6 | 4 | 2 | 1 | 20 |

Contrôle : $3 + 4 + 6 + 4 + 2 + 1 = 20$. C'est bien l'effectif total, donc aucune note n'a été oubliée.

La note la plus fréquente est 7, avec 6 élèves.
"""),

    interactif("Simulation : construire le tableau des effectifs", "tableau-effectifs",
               "Dépouille une liste de relevés avec des bâtons de comptage. La simulation refuse de valider tant que la somme des effectifs ne tombe pas sur l'effectif total."),

    texte("Les fréquences", """
L'effectif seul ne suffit pas à comparer deux groupes de tailles différentes. Dix élèves absents sur 20, ce n'est pas la même chose que dix sur 200.

La **fréquence** d'une modalité est le quotient de son effectif par l'effectif total :

$$f = \\frac{\\text{effectif de la modalité}}{N}$$

C'est un nombre compris entre 0 et 1, qu'on peut écrire en fraction, en décimal ou en pourcentage.

Deux propriétés servent de contrôle. Chaque fréquence vérifie $0 \\leqslant f \\leqslant 1$. Et la **somme de toutes les fréquences vaut exactement 1**, soit 100 %. Si tu ne tombes pas sur 1, cherche ton erreur.

**Exercice corrigé**

Reprends le tableau des moyens de transport et calcule les fréquences, en décimal et en pourcentage.

*Correction.* L'effectif total est $N = 50$.

À pied : $22 \\div 50 = 0{,}44$, soit 44 %.

Moto-taxi : $15 \\div 50 = 0{,}30$, soit 30 %.

Bus : $9 \\div 50 = 0{,}18$, soit 18 %.

Voiture : $4 \\div 50 = 0{,}08$, soit 8 %.

Contrôle : $0{,}44 + 0{,}30 + 0{,}18 + 0{,}08 = 1$, et $44 + 30 + 18 + 8 = 100$ %. Le tableau est juste.

On peut maintenant dire que presque la moitié des élèves viennent à pied, ce qu'aucun effectif brut ne faisait voir aussi vite.
"""),

    interactif("Simulation : des effectifs aux fréquences", "frequences-statistiques",
               "Change les effectifs et regarde les fréquences se recalculer. La somme affichée doit toujours tomber sur 1 : c'est ton contrôle."),

    figure("Diagramme en bâtons des moyens de transport", """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <line x1="60" y1="200" x2="370" y2="200" stroke="#334155" stroke-width="2"/>
  <line x1="60" y1="200" x2="60" y2="30" stroke="#334155" stroke-width="2"/>
  <text x="30" y="205" font-size="10" fill="#475569">0</text>
  <line x1="56" y1="150" x2="60" y2="150" stroke="#334155" stroke-width="1"/>
  <text x="30" y="154" font-size="10" fill="#475569">7</text>
  <line x1="56" y1="100" x2="60" y2="100" stroke="#334155" stroke-width="1"/>
  <text x="26" y="104" font-size="10" fill="#475569">14</text>
  <line x1="56" y1="50" x2="60" y2="50" stroke="#334155" stroke-width="1"/>
  <text x="26" y="54" font-size="10" fill="#475569">21</text>
  <rect x="85" y="43" width="46" height="157" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.4"/>
  <rect x="155" y="93" width="46" height="107" fill="#86efac" stroke="#14532d" stroke-width="1.4"/>
  <rect x="225" y="136" width="46" height="64" fill="#fcd34d" stroke="#92400e" stroke-width="1.4"/>
  <rect x="295" y="171" width="46" height="29" fill="#fca5a5" stroke="#7f1d1d" stroke-width="1.4"/>
  <text x="108" y="216" font-size="9" fill="#0f172a" text-anchor="middle">à pied</text>
  <text x="178" y="216" font-size="9" fill="#0f172a" text-anchor="middle">moto-taxi</text>
  <text x="248" y="216" font-size="9" fill="#0f172a" text-anchor="middle">bus</text>
  <text x="318" y="216" font-size="9" fill="#0f172a" text-anchor="middle">voiture</text>
  <text x="108" y="37" font-size="10" fill="#1e3a8a" text-anchor="middle">22</text>
  <text x="178" y="87" font-size="10" fill="#14532d" text-anchor="middle">15</text>
  <text x="248" y="130" font-size="10" fill="#92400e" text-anchor="middle">9</text>
  <text x="318" y="165" font-size="10" fill="#7f1d1d" text-anchor="middle">4</text>
  <text x="215" y="22" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Effectifs des 50 élèves</text>
</svg>"""),

    quiz("Quiz du chapitre 6", [
        {"question": "Dans une enquête sur les notes d'une classe, qu'appelle-t-on la population ?",
         "choix": ["les notes", "les élèves de la classe", "les modalités", "la moyenne"],
         "bonne": 1,
         "explication": "La population est l'ensemble des individus étudiés : les élèves. Les notes sont les modalités du caractère observé."},
        {"question": "Le caractère « moyen de transport » est :",
         "choix": ["quantitatif", "qualitatif", "un effectif", "une fréquence"],
         "bonne": 1,
         "explication": "Ses modalités sont des mots et non des nombres : le caractère est qualitatif."},
        {"question": "La somme des effectifs de toutes les modalités donne :",
         "choix": ["1", "100", "l'effectif total N", "la fréquence"],
         "bonne": 2,
         "explication": "C'est le contrôle de base du dépouillement : si la somme ne tombe pas sur N, un individu a été oublié ou compté deux fois."},
        {"question": "Sur 50 élèves, 22 viennent à pied. La fréquence correspondante est :",
         "choix": ["0,44", "22", "2,27", "0,22"],
         "bonne": 0,
         "explication": "f = 22 ÷ 50 = 0,44, soit 44 %. La réponse 2,27 inverse le quotient."},
        {"question": "La somme de toutes les fréquences d'un tableau vaut toujours :",
         "choix": ["N", "0", "1", "la plus grande fréquence"],
         "bonne": 2,
         "explication": "Elle vaut 1, c'est-à-dire 100 %. C'est la vérification à faire systématiquement."},
    ]),
])

# ===========================================================================
# Chapitre 7 — Les distances et la médiatrice
# ===========================================================================

ecrire(7, [
    texte("L'inégalité triangulaire", """
Pour trois points $A$, $B$ et $C$ du plan, on a toujours :

$$AC \\leqslant AB + BC$$

Autrement dit, le chemin direct de $A$ à $C$ n'est jamais plus long que le détour par $B$. La ligne droite est le plus court chemin.

Le cas d'égalité est le plus intéressant. On a $AC = AB + BC$ **si et seulement si** le point $B$ appartient au segment $[AC]$. Si $B$ est ailleurs, l'inégalité est stricte.

Cette propriété sert à savoir si un triangle est constructible. Pour trois longueurs données, le triangle existe seulement si **la plus grande est plus petite que la somme des deux autres**. Sinon les deux arcs de cercle ne se rencontrent jamais.

**Exercice corrigé**

Peut-on construire un triangle de côtés 3 cm, 4 cm et 9 cm ?

*Correction.* La plus grande longueur est 9 cm. La somme des deux autres vaut $3 + 4 = 7$ cm.

Comme $9 > 7$, l'inégalité triangulaire n'est pas respectée : **ce triangle n'existe pas**.

En traçant, tu verrais les deux arcs rester chacun de leur côté, trop courts pour se croiser. En revanche, avec 3 cm, 4 cm et 6 cm, on aurait $6 < 3 + 4 = 7$, et le triangle serait constructible.
"""),

    interactif("Simulation : l'inégalité triangulaire", "inegalite-triangulaire",
               "Règle les trois longueurs et regarde les arcs se rapprocher ou s'éloigner. Cherche le moment exact où le triangle cesse d'exister."),

    texte("Caractériser un segment et une médiatrice", """
Deux caractérisations à connaître par cœur, parce qu'elles servent à **justifier** et pas seulement à constater.

**Le segment.** Un point $M$ appartient au segment $[AB]$ si et seulement si :

$$MA + MB = AB$$

C'est le cas d'égalité de l'inégalité triangulaire. Si la somme dépasse $AB$, le point est en dehors du segment.

**La médiatrice.** Un point $M$ appartient à la médiatrice de $[AB]$ si et seulement si :

$$MA = MB$$

La médiatrice est donc **l'ensemble de tous les points à égale distance de $A$ et de $B$**. C'est sa vraie définition, bien plus utile que « la perpendiculaire au milieu », qui n'en est qu'une conséquence.

Pour la construire à la règle et au compas : tu prends un écartement plus grand que la moitié de $AB$, tu traces un arc depuis $A$, puis le même depuis $B$. Les deux arcs se coupent en deux points, et la droite qui les joint est la médiatrice.

**Exercice corrigé**

$A$ et $B$ sont deux points tels que $AB = 7$ cm. Un point $M$ vérifie $MA = 4$ cm et $MB = 3$ cm. Que peux-tu dire de $M$ ? Et si $MA = MB = 5$ cm ?

*Correction.* Premier cas : $MA + MB = 4 + 3 = 7 = AB$. L'égalité est atteinte, donc **$M$ appartient au segment $[AB]$**.

Second cas : $MA = MB = 5$ cm, donc $M$ est à égale distance de $A$ et de $B$ : **$M$ appartient à la médiatrice de $[AB]$**.

Remarque : il n'est pas sur $[AB]$, car $5 + 5 = 10 \\neq 7$. Il est au-dessus ou au-dessous du segment.
"""),

    interactif("Simulation : la médiatrice, ensemble de points", "mediatrice-ensemble-points",
               "Déplace le point M et surveille MA et MB. Marque tous les endroits où les deux distances sont égales : la médiatrice se dessine d'elle-même."),

    texte("Construire à la règle et au compas", """
Trois constructions reposent sur le même geste : reporter un écartement.

**La médiatrice d'un segment.** Deux arcs de même rayon, depuis chaque extrémité. La droite qui joint leurs deux intersections est la médiatrice.

**Le milieu d'un segment.** C'est le point où la médiatrice coupe le segment. On ne mesure pas : on construit, et c'est bien plus précis.

**Reporter une longueur.** On ouvre le compas sur $[AB]$, et on pose la pointe où l'on veut. L'écartement ne change pas pendant le déplacement : c'est tout l'intérêt du compas.

Une règle de présentation qui rapporte des points à l'examen : **laisse les traits de construction visibles**. Un correcteur doit voir les arcs. Une figure propre mais sans traces de compas ne prouve rien.

**Exercice corrigé**

Construis un point $M$ tel que $MA = MB$ et $MA = 5$ cm, avec $AB = 7$ cm.

*Correction.* Puisque $MA = MB$, le point $M$ est sur la médiatrice de $[AB]$. On la construit d'abord, avec deux arcs de rayon supérieur à 3,5 cm.

Puisque $MA = 5$ cm, le point $M$ est aussi sur le cercle de centre $A$ et de rayon 5 cm. On trace ce cercle.

$M$ est donc à l'intersection de la médiatrice et de ce cercle. Il y a **deux solutions**, une de chaque côté du segment — et il faut le dire, c'est ce qu'attend le correcteur.
"""),

    interactif("Simulation : construire au compas", "construction-compas-5",
               "Enchaîne les trois gestes : reporter une longueur, trouver un milieu, tracer une médiatrice. Les traits de construction restent affichés."),

    quiz("Quiz du chapitre 7", [
        {"question": "Peut-on construire un triangle de côtés 3 cm, 4 cm et 9 cm ?",
         "choix": ["Oui", "Non, car 9 > 3 + 4", "Oui, mais il sera plat", "On ne peut pas savoir"],
         "bonne": 1,
         "explication": "La plus grande longueur doit rester inférieure à la somme des deux autres. Ici 9 > 7, donc les arcs ne se croisent pas."},
        {"question": "Si $MA + MB = AB$, que peut-on dire du point M ?",
         "choix": ["Il est sur la médiatrice de [AB]", "Il appartient au segment [AB]", "Il est le milieu de [AB]", "Il est en dehors de [AB]"],
         "bonne": 1,
         "explication": "C'est le cas d'égalité de l'inégalité triangulaire : il caractérise exactement l'appartenance au segment. Le milieu vérifierait en plus MA = MB."},
        {"question": "La médiatrice de [AB] est l'ensemble des points M tels que :",
         "choix": ["MA + MB = AB", "MA = MB", "MA = AB", "MA × MB = AB"],
         "bonne": 1,
         "explication": "L'équidistance est la définition même de la médiatrice. Être perpendiculaire au milieu en est la conséquence."},
        {"question": "Pour tracer une médiatrice au compas, l'écartement doit être :",
         "choix": ["égal à AB", "supérieur à la moitié de AB", "inférieur à la moitié de AB", "quelconque"],
         "bonne": 1,
         "explication": "En dessous de la moitié de AB, les deux arcs restent chacun de leur côté et ne se coupent jamais."},
        {"question": "Combien y a-t-il de points M vérifiant MA = MB = 5 cm, avec AB = 7 cm ?",
         "choix": ["aucun", "un seul", "deux", "une infinité"],
         "bonne": 2,
         "explication": "Le cercle de centre A et de rayon 5 cm coupe la médiatrice en deux points, un de chaque côté du segment."},
    ]),
])

# ===========================================================================
# Chapitre 8 — Les triangles
# ===========================================================================

ecrire(8, [
    texte("La somme des angles d'un triangle", """
Dans **tout** triangle, la somme des mesures des trois angles vaut 180°.

$$\\widehat{A} + \\widehat{B} + \\widehat{C} = 180°$$

Cette propriété ne dépend ni de la forme ni de la taille du triangle. Elle est vraie pour un petit triangle allongé comme pour un grand triangle régulier.

Tu peux la vérifier toi-même : découpe un triangle en papier, arrache ses trois coins et pose-les côte à côte sur une ligne. Ils forment un angle plat.

Deux conséquences utiles.

Un triangle ne peut pas avoir deux angles droits : il resterait 0° pour le troisième. Il ne peut pas non plus avoir deux angles obtus.

Dans un triangle rectangle, les deux angles aigus sont **complémentaires** : leur somme vaut 90°, puisque l'angle droit occupe déjà 90° sur les 180.

**Exercice corrigé**

Dans un triangle $ABC$, $\\widehat{A} = 47°$ et $\\widehat{B} = 68°$. Calcule $\\widehat{C}$.

*Correction.* La somme des trois angles vaut 180°, donc :

$$\\widehat{C} = 180° - 47° - 68° = 180° - 115° = 65°$$

$$\\widehat{C} = 65°$$

Contrôle : $47 + 68 + 65 = 180$. C'est juste. Et comme aucun angle ne dépasse 90°, le triangle est acutangle.
"""),

    interactif("Simulation : les 180 degrés", "somme-angles-triangle",
               "Déforme le triangle en déplaçant ses sommets. Les trois mesures changent, mais leur somme reste bloquée sur 180°."),

    texte("Les triangles particuliers", """
Trois formes reviennent sans cesse, chacune avec ses propriétés caractéristiques.

**Le triangle isocèle** a deux côtés de même longueur. Ses deux angles à la base sont alors égaux, et réciproquement : deux angles égaux entraînent deux côtés égaux.

**Le triangle équilatéral** a ses trois côtés de même longueur. Ses trois angles valent donc chacun $180° \\div 3 = 60°$, quelle que soit sa taille.

**Le triangle rectangle** a un angle droit. Son plus long côté, opposé à l'angle droit, s'appelle l'hypoténuse. Et ses deux angles aigus sont complémentaires.

Un triangle peut cumuler : un triangle rectangle isocèle a un angle de 90° et deux angles de 45°.

**Exercice corrigé**

Un triangle $ABC$ est isocèle en $A$, et $\\widehat{A} = 40°$. Calcule les deux autres angles.

*Correction.* Isocèle en $A$ signifie que $AB = AC$, donc les angles à la base, $\\widehat{B}$ et $\\widehat{C}$, sont égaux.

Il reste $180° - 40° = 140°$ à partager entre eux, à parts égales :

$$\\widehat{B} = \\widehat{C} = \\frac{140°}{2} = 70°$$

Contrôle : $40 + 70 + 70 = 180$. C'est juste.

Attention au piège : l'angle au sommet n'est pas forcément celui qui est donné. Lis toujours en quel sommet le triangle est isocèle.
"""),

    interactif("Simulation : reconnaître un triangle", "triangles-particuliers-5",
               "Déplace un sommet jusqu'à obtenir un isocèle, un rectangle, puis un rectangle isocèle. Les mesures confirment ou démentent ton œil."),

    texte("Construire un triangle et calculer son aire", """
En 5ème, une construction nouvelle s'ajoute : connaissant **un côté et les deux angles qui lui sont adjacents**.

La méthode : tu traces le côté à la règle, puis tu reportes chaque angle au rapporteur depuis chacune de ses extrémités. Les deux demi-droites obtenues se coupent au troisième sommet.

Cela marche toujours, à une condition : la somme des deux angles donnés doit rester inférieure à 180°. Sinon les deux demi-droites s'éloignent l'une de l'autre et ne se rencontrent jamais.

Pour l'**aire**, la formule est :

$$\\mathcal{A} = \\frac{\\text{base} \\times \\text{hauteur}}{2}$$

La hauteur est le segment perpendiculaire mené du sommet opposé à la base. Ce n'est pas le côté oblique : c'est l'erreur la plus fréquente.

Et tu peux choisir n'importe lequel des trois côtés comme base, à condition de prendre la hauteur qui lui correspond. Le résultat sera le même : c'est un excellent moyen de vérifier un calcul.

**Exercice corrigé**

Construis le triangle $ABC$ tel que $BC = 6$ cm, $\\widehat{B} = 50°$ et $\\widehat{C} = 60°$. Quelle est la mesure de $\\widehat{A}$ ? Puis calcule l'aire sachant que la hauteur issue de $A$ mesure 3,5 cm.

*Correction.* On trace $[BC]$ de 6 cm. Depuis $B$, on reporte 50° ; depuis $C$, on reporte 60°. Les deux demi-droites se coupent en $A$.

L'angle restant vaut $\\widehat{A} = 180° - 50° - 60° = 70°$.

Pour l'aire, avec $[BC]$ comme base :

$$\\mathcal{A} = \\frac{6 \\times 3{,}5}{2} = \\frac{21}{2} = 10{,}5 \\text{ cm}^2$$
"""),

    interactif("Simulation : la base et sa hauteur", "aire-triangle-5",
               "Change de base et regarde la hauteur correspondante bouger. L'aire, elle, ne bouge pas : c'est ton contrôle de calcul."),

    texte("Les droites particulières du triangle", """
Quatre familles de droites, qu'il ne faut pas confondre. Deux partent d'un sommet, deux se rapportent à un côté ou à un angle.

La **hauteur** part d'un sommet et tombe perpendiculairement sur le côté opposé. Dans un triangle obtusangle, elle peut tomber en dehors du triangle, et c'est normal.

La **médiane** part d'un sommet et rejoint le **milieu** du côté opposé. Elle n'est pas perpendiculaire, sauf cas particulier.

La **médiatrice** se rapporte à un **côté** : elle lui est perpendiculaire et passe par son milieu. Elle ne passe pas forcément par un sommet.

La **bissectrice** se rapporte à un **angle** : elle le partage en deux angles égaux.

Un bon réflexe pour ne plus les confondre : demande-toi d'abord si la droite part d'un sommet ou se rapporte à un côté.

Dans un triangle isocèle en $A$, les quatre droites issues de $A$ se confondent. C'est le seul cas où cela arrive, et cela sert souvent à démontrer.

**Exercice corrigé**

Dans un triangle $ABC$, la droite $(d)$ passe par $A$ et coupe $[BC]$ en son milieu $I$. Est-ce une médiane, une médiatrice ou une hauteur ?

*Correction.* Elle part du sommet $A$ et rejoint le milieu du côté opposé : c'est donc une **médiane**.

Ce n'est pas une médiatrice, car une médiatrice n'a aucune raison de passer par $A$. Et ce n'est une hauteur que si, en plus, $(AI)$ est perpendiculaire à $(BC)$ — ce qui n'arriverait que si le triangle était isocèle en $A$.
"""),

    interactif("Simulation : hauteur, médiane, médiatrice, bissectrice", "droites-triangle-5",
               "Choisis la droite à tracer et déplace le sommet. Repère le moment où les quatre se confondent : il te dira quelle est la forme du triangle."),

    quiz("Quiz du chapitre 8", [
        {"question": "Dans un triangle, $\\widehat{A} = 47°$ et $\\widehat{B} = 68°$. Combien vaut $\\widehat{C}$ ?",
         "choix": ["65°", "115°", "75°", "45°"],
         "bonne": 0,
         "explication": "180 − 47 − 68 = 65°. La réponse 115° est la somme des deux angles donnés, pas le troisième."},
        {"question": "Dans un triangle équilatéral, chaque angle mesure :",
         "choix": ["45°", "60°", "90°", "cela dépend de la taille"],
         "bonne": 1,
         "explication": "180 ÷ 3 = 60°, et cela ne dépend jamais de la taille du triangle."},
        {"question": "Un triangle isocèle en A a $\\widehat{A} = 40°$. Les angles à la base valent :",
         "choix": ["40°", "70°", "100°", "140°"],
         "bonne": 1,
         "explication": "Il reste 140° à partager entre deux angles égaux, soit 70° chacun."},
        {"question": "L'aire d'un triangle de base 6 cm et de hauteur 3,5 cm vaut :",
         "choix": ["21 cm²", "10,5 cm²", "9,5 cm²", "10,5 cm"],
         "bonne": 1,
         "explication": "(6 × 3,5) ÷ 2 = 10,5 cm². Oublier de diviser par 2 donne 21, et l'unité d'une aire est le cm²."},
        {"question": "Une droite qui part d'un sommet et rejoint le milieu du côté opposé est :",
         "choix": ["une hauteur", "une médiane", "une médiatrice", "une bissectrice"],
         "bonne": 1,
         "explication": "C'est la définition de la médiane. La médiatrice se rapporte à un côté, pas à un sommet."},
    ]),
])
