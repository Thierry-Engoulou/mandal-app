# -*- coding: utf-8 -*-
"""2nde C, modules 17 et 18 : calcul dans R, equations, fonctions, groupe, statistiques."""
from build2c import texte, figure, interactif, quiz, ecrire

ecrire(1, [
    texte("Radicaux, ordre et encadrements", """
L'ensemble $\\mathbb{R}$ contient tous les précédents, $\\mathbb{N} \\subset \\mathbb{Z} \\subset \\mathbb{D} \\subset \\mathbb{Q} \\subset \\mathbb{R}$, et sa construction est hors programme.

**Les radicaux.** Pour $a \\geqslant 0$ et $b \\geqslant 0$ :

$$\\sqrt{ab} = \\sqrt{a}\\sqrt{b} \\qquad \\sqrt{\\frac{a}{b}} = \\frac{\\sqrt{a}}{\\sqrt{b}} \\quad (b>0)$$

$$\\sqrt{a^{2n}} = a^n \\qquad \\sqrt{a^{2n+1}} = a^n\\sqrt{a}$$

Pour supprimer un radical au dénominateur, on multiplie par l'**expression conjuguée** :

$$\\frac{1}{\\sqrt{a}+\\sqrt{b}} = \\frac{\\sqrt{a}-\\sqrt{b}}{a-b}$$

**L'ordre.** La méthode sûre est le signe de la différence : $a \\leqslant b \\iff a - b \\leqslant 0$.

Pour $a$ et $b$ **positifs** seulement :

$$a \\leqslant b \\iff a^2 \\leqslant b^2 \\iff \\sqrt{a} \\leqslant \\sqrt{b}$$

**Les encadrements.** Pour une somme, on ajoute les bornes correspondantes. Pour une **différence**, on n'enlève pas les bornes : on ajoute l'opposé, donc on **croise** les bornes. Pour un produit ou un quotient de nombres positifs, on multiplie ou divise les bornes correspondantes.

**Exercice corrigé**

On sait que $2 \\leqslant x \\leqslant 3$ et $5 \\leqslant y \\leqslant 7$. Encadre $x - y$.

*Correction.* On écrit la soustraction comme une addition de l'opposé : $x - y = x + (-y)$.

De $5 \\leqslant y \\leqslant 7$, on déduit en multipliant par $-1$, donc en inversant :

$$-7 \\leqslant -y \\leqslant -5$$

On ajoute alors les deux encadrements, bornes correspondantes :

$$2 + (-7) \\leqslant x - y \\leqslant 3 + (-5)$$

$$-5 \\leqslant x - y \\leqslant -2$$

L'erreur à éviter serait d'écrire $2-5 \\leqslant x-y \\leqslant 3-7$, soit $-3 \\leqslant x-y \\leqslant -4$, un encadrement absurde puisque la borne de gauche dépasse celle de droite.
"""),

    interactif("Simulation : encadrer une différence", "encadrement-difference-2c",
               "Compare la méthode correcte, par ajout de l'opposé, et l'erreur classique. L'encadrement absurde apparaît aussitôt."),

    texte("Intervalles, valeur absolue et puissances", """
**Les intervalles.** Bornés : $[a;b]$, $]a;b[$, $[a;b[$, $]a;b]$. Non bornés : $]-\\infty;a]$, $[a;+\\infty[$. L'infini porte toujours un crochet ouvert.

**La valeur absolue** :

$$|x| = x \\text{ si } x \\geqslant 0 \\qquad |x| = -x \\text{ si } x < 0$$

Trois propriétés à retenir : $|-x| = |x|$, puis $\\sqrt{x^2} = |x|$, et enfin $\\sqrt{(a-b\\sqrt{c})^2} = |a-b\\sqrt{c}|$.

Cette dernière est un classique d'examen. Il faut déterminer le signe de $a - b\\sqrt{c}$ avant d'enlever les barres.

Interprétation géométrique utile : $|x - a|$ est la **distance** entre $x$ et $a$ sur la droite réelle. Donc $|x-a| \\leqslant r$ signifie que $x$ est à une distance au plus $r$ de $a$, soit $a - r \\leqslant x \\leqslant a + r$.

**Les puissances** d'exposant entier relatif suivent les règles connues, avec $a^{-n} = \\dfrac{1}{a^n}$ et $a^0 = 1$. L'**écriture scientifique** s'écrit $\\pm a \\times 10^n$ avec $1 \\leqslant a < 10$.

**Exercice corrigé**

Écris $A = \\sqrt{(3 - 2\\sqrt{3})^2}$ sans radical ni valeur absolue.

*Correction.* D'après la propriété, $A = |3 - 2\\sqrt{3}|$.

Déterminons le signe de $3 - 2\\sqrt{3}$. On compare $3$ et $2\\sqrt{3}$. Comme les deux sont positifs, on peut comparer leurs carrés :

$$3^2 = 9 \\qquad (2\\sqrt{3})^2 = 4 \\times 3 = 12$$

Comme $9 < 12$, on a $3 < 2\\sqrt{3}$, donc $3 - 2\\sqrt{3}$ est **négatif**.

$$A = -(3 - 2\\sqrt{3}) = 2\\sqrt{3} - 3$$
"""),

    interactif("Simulation : valeur absolue comme distance", "valeur-absolue-distance",
               "Lis une valeur absolue comme une distance sur la droite réelle, et traduis une inégalité en intervalle."),

    quiz("Quiz du chapitre 1", [
        {"question": "$\\sqrt{x^2}$ vaut :",
         "choix": ["$x$", "$|x|$", "$-x$", "$x^2$"], "bonne": 1,
         "explication": "Une racine carrée est toujours positive, d'où la valeur absolue."},
        {"question": "Si $2 \\leqslant x \\leqslant 3$ et $5 \\leqslant y \\leqslant 7$, alors $x - y$ est encadré par :",
         "choix": ["$-3$ et $-4$", "$-5$ et $-2$", "$-2$ et $-5$", "$7$ et $10$"], "bonne": 1,
         "explication": "On ajoute l'opposé : de −7 ≤ −y ≤ −5, on obtient −5 ≤ x − y ≤ −2."},
        {"question": "$|x - a| \\leqslant r$ signifie que :",
         "choix": ["$x \\leqslant a + r$ seulement", "$a - r \\leqslant x \\leqslant a + r$", "$x \\geqslant a$", "$x = a$"], "bonne": 1,
         "explication": "C'est l'interprétation en distance : x est à une distance au plus r de a."},
        {"question": "Le nombre $3 - 2\\sqrt{3}$ est :",
         "choix": ["positif", "négatif", "nul", "on ne peut pas savoir"], "bonne": 1,
         "explication": "9 < 12, donc 3 < 2 racine de 3, et la différence est négative."},
        {"question": "Dans l'écriture scientifique $a \\times 10^n$, on doit avoir :",
         "choix": ["$0 < a < 1$", "$1 \\leqslant a < 10$", "$a$ entier", "$n > 0$"], "bonne": 1,
         "explication": "Le coefficient a doit comporter exactement un chiffre non nul avant la virgule."},
    ]),
])

ecrire(2, [
    texte("Équations du premier degré et formes associées", """
Quatre formes, chacune avec sa méthode et ses pièges.

$$ax + b = 0 \\iff x = -\\frac{b}{a} \\quad (a \\neq 0)$$

$$(ax+b)(cx+d) = 0 \\iff ax+b = 0 \\text{ ou } cx+d = 0$$

$$|ax+b| = c \\iff ax+b = c \\text{ ou } ax+b = -c \\quad (c \\geqslant 0)$$

Si $c < 0$, l'équation avec valeur absolue n'a **aucune solution**.

$$\\frac{ax+b}{cx+d} = 0 \\iff ax+b = 0 \\quad \\text{et} \\quad cx+d \\neq 0$$

Un quotient est nul quand son **numérateur** est nul, jamais son dénominateur. Il faut écarter la valeur interdite dès le départ, et vérifier que la solution trouvée ne tombe pas dessus.

**Exercice corrigé**

Résous $\\dfrac{2x-6}{x+1} = 0$.

*Correction.* Valeur interdite : $x + 1 = 0$, donc $x \\neq -1$.

Le quotient est nul quand le numérateur l'est :

$$2x - 6 = 0 \\implies x = 3$$

On vérifie que $3 \\neq -1$ : la solution est acceptable.

$$S = \\{3\\}$$

Si la solution trouvée avait été $-1$, il aurait fallu la rejeter et conclure $S = \\varnothing$. C'est le réflexe que le barème vérifie.
"""),

    interactif("Simulation : les quatre formes d'équations", "equations-formes-2c",
               "Choisis la forme, repère les valeurs interdites, puis résous. Les cas sans solution sont signalés."),

    texte("Le second degré par la forme canonique", """
En 2nde C, le discriminant est hors programme. On résout le second degré par la **forme canonique**, qui ramène tout à une différence de deux carrés.

$$ax^2 + bx + c = a\\left[\\left(x + \\frac{b}{2a}\\right)^2 - \\frac{b^2-4ac}{4a^2}\\right]$$

La méthode est plus simple qu'elle n'en a l'air. On met $a$ en facteur, on complète le carré, et on reconnaît $A^2 - B^2$, qu'on factorise en $(A-B)(A+B)$.

Trois cas apparaissent naturellement. Si la quantité retranchée est **positive**, la factorisation donne deux racines. Si elle est **nulle**, il y a une racine double. Si elle est **négative**, le carré ne se factorise pas et il n'y a aucune racine réelle.

Une fois factorisé, on dresse le **tableau de signes du trinôme** pour résoudre les inéquations.

**Exercice corrigé**

Résous $x^2 - 6x + 5 = 0$ par la forme canonique.

*Correction.* On complète le carré. Le terme en $x$ vaut $-6x$, donc on pense à $(x-3)^2 = x^2 - 6x + 9$.

$$x^2 - 6x + 5 = (x-3)^2 - 9 + 5 = (x-3)^2 - 4$$

On reconnaît une différence de deux carrés, avec $A = x-3$ et $B = 2$ :

$$(x-3)^2 - 2^2 = \\big[(x-3)-2\\big]\\big[(x-3)+2\\big] = (x-5)(x-1)$$

L'équation devient $(x-5)(x-1) = 0$, d'où :

$$S = \\{1 ; 5\\}$$

Vérification : $1 - 6 + 5 = 0$, et $25 - 30 + 5 = 0$. Les deux conviennent.
"""),

    interactif("Simulation : la forme canonique", "forme-canonique-2c",
               "Complète le carré étape par étape, puis factorise la différence de deux carrés. Les trois cas apparaissent selon le signe."),

    texte("Systèmes et programmation linéaire", """
Un **système linéaire** dans $\\mathbb{R}^2$ se résout par substitution ou par combinaison linéaire. Le déterminant et les systèmes à paramètres sont hors programme.

Les **systèmes d'inéquations** se résolvent graphiquement. Chaque inéquation correspond à un demi-plan limité par une droite frontière, et on hachure ce qui ne convient pas. La zone blanche restante s'appelle le **polygone des contraintes**.

La **programmation linéaire** va plus loin : on cherche le maximum ou le minimum d'une expression sur ce polygone.

**Propriété clé** : l'optimum est toujours atteint en un **sommet** du polygone des contraintes. Il suffit donc de calculer la valeur de l'expression en chaque sommet, et de comparer. On n'explore jamais l'intérieur.

C'est ce qui rend la méthode praticable à la main, et c'est aussi le point que les correcteurs attendent explicitement dans la rédaction.

**Exercice corrigé**

Un artisan de Bafoussam fabrique des tabourets et des tables. Les contraintes donnent le polygone de sommets $(0;0)$, $(0;4)$, $(3;3)$ et $(5;0)$. Le bénéfice vaut $B = 2x + 3y$ en milliers de francs. Où est le maximum ?

*Correction.* On calcule $B$ en chaque sommet.

En $(0;0)$ : $B = 0$.

En $(0;4)$ : $B = 0 + 12 = 12$.

En $(3;3)$ : $B = 6 + 9 = 15$.

En $(5;0)$ : $B = 10 + 0 = 10$.

Le plus grand est 15, atteint en $(3;3)$.

**Le bénéfice maximal vaut 15 000 F, pour 3 tabourets et 3 tables.**
"""),

    interactif("Simulation : programmation linéaire", "programmation-lineaire-2c",
               "Hachure les demi-plans, lis le polygone des contraintes, puis compare la valeur de l'objectif en chaque sommet."),

    quiz("Quiz du chapitre 2", [
        {"question": "Un quotient $\\dfrac{ax+b}{cx+d}$ est nul lorsque :",
         "choix": ["le dénominateur est nul", "le numérateur est nul et le dénominateur ne l'est pas", "les deux sont nuls", "jamais"], "bonne": 1,
         "explication": "Un quotient s'annule avec son numérateur, et le dénominateur doit rester non nul."},
        {"question": "La forme canonique de $x^2 - 6x + 5$ est :",
         "choix": ["$(x-3)^2 - 4$", "$(x-3)^2 + 4$", "$(x-6)^2 + 5$", "$(x+3)^2 - 4$"], "bonne": 0,
         "explication": "(x − 3)² = x² − 6x + 9, et il faut retirer 4 pour retrouver le 5."},
        {"question": "Les solutions de $x^2 - 6x + 5 = 0$ sont :",
         "choix": ["1 et 5", "−1 et −5", "2 et 3", "il n'y en a pas"], "bonne": 0,
         "explication": "La factorisation donne (x − 5)(x − 1) = 0."},
        {"question": "En programmation linéaire, l'optimum est atteint :",
         "choix": ["au centre du polygone", "en un sommet du polygone des contraintes", "n'importe où", "hors du polygone"], "bonne": 1,
         "explication": "C'est ce qui rend la méthode praticable : il suffit de comparer la valeur en chaque sommet."},
        {"question": "L'équation $|2x+1| = -3$ :",
         "choix": ["a une solution", "a deux solutions", "n'a aucune solution", "a une infinité de solutions"], "bonne": 2,
         "explication": "Une valeur absolue ne peut pas être négative."},
    ]),
])

ecrire(3, [
    texte("Généralités sur les fonctions", """
Une fonction $f$ est définie par son **ensemble de définition** $D_f$ et par la règle qui associe à chaque $x$ son image $f(x)$.

Deux fonctions sont **égales sur un intervalle** si elles ont le même ensemble de définition et les mêmes images en tout point. Attention : $f(x) = \\dfrac{x^2-1}{x-1}$ et $g(x) = x+1$ ne sont pas égales, car elles n'ont pas le même ensemble de définition.

On distingue deux lectures graphiques.

L'**image directe** d'un intervalle $[a;b]$ est l'ensemble des $f(x)$ pour $x$ dans $[a;b]$. On lit de l'axe des abscisses vers celui des ordonnées.

L'**image réciproque** d'un intervalle est l'ensemble des $x$ dont l'image y tombe. On lit dans l'autre sens.

**Exercice corrigé**

Soit $f(x) = \\sqrt{x - 2}$. Donne son ensemble de définition, puis l'image directe de l'intervalle $[2 ; 11]$.

*Correction.* La racine carrée exige un radicande positif :

$$x - 2 \\geqslant 0 \\implies x \\geqslant 2 \\implies D_f = [2 ; +\\infty[$$

Pour l'image directe, la fonction racine est croissante, donc on calcule les images des deux bornes.

$$f(2) = \\sqrt{0} = 0 \\qquad f(11) = \\sqrt{9} = 3$$

Comme $f$ est croissante sur $[2;11]$, l'image directe est $[0 ; 3]$.

Remarque : la croissance est ce qui permet de se contenter des bornes. Sur un intervalle où la fonction change de sens, il faudrait découper.
"""),

    interactif("Simulation : image directe et image réciproque", "images-directe-reciproque",
               "Colore un intervalle sur un axe et vois son image apparaître sur l'autre. Les deux lectures se font en sens contraires."),

    texte("Taux d'accroissement et variations", """
Pour $x_1 \\neq x_2$ dans un intervalle $I$ :

$$T = \\frac{f(x_2) - f(x_1)}{x_2 - x_1}$$

Si $T \\geqslant 0$ pour tous les couples de $I$, alors $f$ est **croissante** sur $I$. Si $T \\leqslant 0$, elle est **décroissante** sur $I$.

Géométriquement, $T$ est la pente du segment joignant les deux points de la courbe. Une pente positive monte, une pente négative descend.

Le mot important est **sur $I$**. Une fonction n'est jamais croissante dans l'absolu : elle l'est sur un intervalle, et peut changer de sens ailleurs.

Le **tableau de variations** résume tout : les intervalles en haut, les flèches de sens au milieu, les valeurs aux bornes aux extrémités des flèches.

**Exercice corrigé**

Soit $f(x) = \\dfrac{1}{x}$ sur $]0 ; +\\infty[$. Calcule le taux d'accroissement entre $x_1$ et $x_2$ et conclus.

*Correction.*

$$T = \\frac{\\dfrac{1}{x_2} - \\dfrac{1}{x_1}}{x_2 - x_1} = \\frac{\\dfrac{x_1 - x_2}{x_1 x_2}}{x_2 - x_1}$$

Or $x_1 - x_2 = -(x_2 - x_1)$, donc :

$$T = \\frac{-(x_2-x_1)}{x_1 x_2 (x_2 - x_1)} = \\frac{-1}{x_1 x_2}$$

Sur $]0;+\\infty[$, les deux abscisses sont positives, donc $x_1 x_2 > 0$, donc $T < 0$.

**La fonction inverse est décroissante sur $]0 ; +\\infty[$.** Elle l'est aussi sur $]-\\infty ; 0[$, mais pas sur la réunion des deux : entre $-1$ et $1$, elle passe de $-1$ à $1$, ce qui semblerait croissant.
"""),

    interactif("Simulation : taux d'accroissement et tableau", "taux-variations-2c",
               "Déplace deux points sur la courbe, lis la pente, et construis le tableau de variations intervalle par intervalle."),

    texte("Les fonctions de référence", """
Six allures à reconnaître immédiatement.

$x \\mapsto ax+b$, la fonction **affine**, dont la courbe est une **droite** de pente $a$.

Les fonctions **affines par intervalle**, dont la courbe est faite de morceaux de droites raccordés. La valeur absolue d'une affine en est le cas le plus courant, avec son allure en V.

$x \\mapsto ax^2$, dont la courbe est une **parabole** de sommet l'origine, tournée vers le haut si $a>0$.

$x \\mapsto \\sqrt{ax}$, définie seulement là où $ax \\geqslant 0$, dont la courbe part de l'origine et monte de plus en plus lentement.

$x \\mapsto \\dfrac{a}{x}$, dont la courbe est une **hyperbole** en deux branches, non définie en zéro.

$x \\mapsto ax^3$, dont la courbe est une **cubique**, symétrique par rapport à l'origine, croissante sur tout $\\mathbb{R}$ si $a>0$.

Une différence utile entre $x^2$ et $x^3$ : le carré est toujours positif et la parabole remonte des deux côtés, alors que le cube garde le signe de $x$ et la cubique traverse l'origine en continuant de monter.

**Exercice corrigé**

Donne l'ensemble de définition de $f(x) = \\sqrt{6 - 2x}$ et décris l'allure de sa courbe.

*Correction.* Le radicande doit être positif :

$$6 - 2x \\geqslant 0 \\implies -2x \\geqslant -6 \\implies x \\leqslant 3$$

Attention, la division par $-2$ inverse le sens.

$$D_f = \\,]-\\infty ; 3]$$

La courbe est une demi-branche de racine, mais **retournée** : elle part du point $(3 ; 0)$ et monte vers la gauche, puisque le coefficient de $x$ sous le radical est négatif.
"""),

    interactif("Simulation : les six fonctions de référence", "fonctions-reference-2c",
               "Fais varier le coefficient et reconnais chaque allure. Compare la parabole et la cubique sur le même repère."),

    quiz("Quiz du chapitre 3", [
        {"question": "L'ensemble de définition de $f(x) = \\sqrt{x-2}$ est :",
         "choix": ["$\\mathbb{R}$", "$[2 ; +\\infty[$", "$]-\\infty ; 2]$", "$\\mathbb{R}$ privé de 2"], "bonne": 1,
         "explication": "Le radicande doit être positif, donc x au moins égal à 2."},
        {"question": "Le taux d'accroissement de $x \\mapsto \\dfrac{1}{x}$ vaut :",
         "choix": ["$\\dfrac{1}{x_1 x_2}$", "$\\dfrac{-1}{x_1 x_2}$", "$x_1 x_2$", "1"], "bonne": 1,
         "explication": "Après simplification, le taux vaut l'opposé de l'inverse du produit, donc la fonction décroît sur chaque intervalle."},
        {"question": "L'ensemble de définition de $f(x) = \\sqrt{6-2x}$ est :",
         "choix": ["$[3 ; +\\infty[$", "$]-\\infty ; 3]$", "$\\mathbb{R}$", "$[0 ; 3]$"], "bonne": 1,
         "explication": "6 − 2x ≥ 0 donne x ≤ 3, car la division par −2 inverse le sens."},
        {"question": "La courbe de $x \\mapsto ax^3$ est :",
         "choix": ["une parabole", "une cubique symétrique par rapport à l'origine", "une hyperbole", "une droite"], "bonne": 1,
         "explication": "Contrairement au carré, le cube garde le signe de x, et la courbe traverse l'origine."},
        {"question": "Deux fonctions sont égales sur un intervalle si :",
         "choix": ["elles ont la même formule", "elles ont le même ensemble de définition et les mêmes images", "elles ont la même courbe en un point", "elles ont le même nom"], "bonne": 1,
         "explication": "Deux formules qui se simplifient l'une en l'autre peuvent avoir des ensembles de définition différents."},
    ]),
])

ecrire(4, [
    texte("Loi de composition interne et propriétés", """
Une **loi de composition interne** sur un ensemble $E$ est une opération qui, à deux éléments de $E$, associe un élément **de $E$**. Le mot interne est essentiel : le résultat ne doit pas sortir de l'ensemble.

Par exemple, l'addition est interne sur $\\mathbb{N}$, mais la soustraction ne l'est pas, puisque $3 - 5$ sort de $\\mathbb{N}$.

Quatre propriétés se vérifient ensuite.

**Associativité** : $(x * y) * z = x * (y * z)$. On peut regrouper comme on veut.

**Élément neutre** $e$ : $x * e = e * x = x$ pour tout $x$. Il ne change rien.

**Symétrique** $x'$ de $x$ : $x * x' = x' * x = e$. Chaque élément a son annulateur.

**Commutativité** : $x * y = y * x$. L'ordre n'importe pas.

Les trois premières se vérifient dans l'ordre, car le symétrique n'a de sens que si le neutre existe.

**Exercice corrigé**

Sur $\\mathbb{R}$, on définit $x * y = x + y - 3$. Cette loi est-elle interne, associative, commutative ? A-t-elle un élément neutre ?

*Correction.* **Interne** : la somme et la différence de réels restent réelles, donc oui.

**Commutative** : $y * x = y + x - 3 = x + y - 3 = x * y$. Oui.

**Associative** : $(x*y)*z = (x+y-3) + z - 3 = x+y+z-6$. Et $x*(y*z) = x + (y+z-3) - 3 = x+y+z-6$. Les deux coïncident, donc oui.

**Neutre** : on cherche $e$ tel que $x * e = x$, soit $x + e - 3 = x$, donc $e = 3$.

**L'élément neutre est 3**, et non 0. C'est le piège de l'exercice.
"""),

    interactif("Simulation : vérifier les propriétés d'une loi", "loi-composition-interne",
               "Choisis une loi et teste chaque propriété sur des exemples. Un seul contre-exemple suffit à la rejeter."),

    texte("La structure de groupe", """
Un ensemble $G$ muni d'une loi $*$ est un **groupe** lorsque quatre conditions sont réunies.

La loi est **interne** sur $G$.

Elle est **associative**.

Il existe un **élément neutre** $e$.

Tout élément admet un **symétrique** dans $G$.

Si de plus la loi est **commutative**, le groupe est dit commutatif, ou **abélien**.

Deux exemples fondamentaux à connaître : $(\\mathbb{R}, +)$, dont le neutre est 0 et le symétrique de $x$ est $-x$ ; et $(\\mathbb{R}^*, \\times)$, dont le neutre est 1 et le symétrique de $x$ est $\\dfrac{1}{x}$.

Pourquoi faut-il écarter zéro dans le second ? Parce que zéro n'a pas d'inverse. C'est la seule raison, et c'est une question d'examen fréquente.

Dans un groupe, l'**équation** $a * x = b$ a une solution unique :

$$x = a^{-1} * b$$

où $a^{-1}$ désigne le symétrique de $a$.

**Exercice corrigé**

Dans le groupe $(\\mathbb{R}^*, \\times)$, résous l'équation $5x = 3$. Puis dis pourquoi $(\\mathbb{R}, \\times)$ n'est pas un groupe.

*Correction.* Le symétrique de 5 pour la multiplication est $\\dfrac{1}{5}$. Donc :

$$x = \\frac{1}{5} \\times 3 = \\frac{3}{5}$$

Pour la seconde question : dans $(\\mathbb{R}, \\times)$, la loi est bien interne, associative, commutative, et 1 est élément neutre.

Mais **l'élément 0 n'a pas de symétrique** : il n'existe aucun réel $x$ tel que $0 \\times x = 1$.

La quatrième condition échoue donc, et $(\\mathbb{R}, \\times)$ **n'est pas un groupe**. En retirant zéro, on obtient bien un groupe.
"""),

    interactif("Simulation : est-ce un groupe ?", "structure-groupe",
               "Teste les quatre conditions sur plusieurs ensembles et lois. Cherche celle qui échoue, et pourquoi."),

    quiz("Quiz du chapitre 4", [
        {"question": "Une loi est interne sur E lorsque :",
         "choix": ["elle est commutative", "le résultat reste dans E", "elle a un neutre", "elle est associative"], "bonne": 1,
         "explication": "C'est la définition même : l'opération ne doit pas faire sortir de l'ensemble."},
        {"question": "Pour la loi $x * y = x + y - 3$ sur $\\mathbb{R}$, l'élément neutre est :",
         "choix": ["0", "3", "−3", "1"], "bonne": 1,
         "explication": "On résout x + e − 3 = x, ce qui donne e = 3, et non 0."},
        {"question": "Un groupe est dit abélien lorsque :",
         "choix": ["la loi est interne", "la loi est commutative", "le neutre est 0", "tout élément est son propre symétrique"], "bonne": 1,
         "explication": "La commutativité est la condition supplémentaire qui rend un groupe abélien."},
        {"question": "Pourquoi $(\\mathbb{R}, \\times)$ n'est-il pas un groupe ?",
         "choix": ["la loi n'est pas associative", "il n'y a pas de neutre", "zéro n'a pas de symétrique", "la loi n'est pas interne"], "bonne": 2,
         "explication": "Aucun réel multiplié par 0 ne donne 1, donc la condition du symétrique échoue."},
        {"question": "Dans un groupe, la solution de $a * x = b$ est :",
         "choix": ["$x = b * a$", "$x = a^{-1} * b$", "$x = b - a$", "il n'y a pas toujours de solution"], "bonne": 1,
         "explication": "On compose à gauche par le symétrique de a, ce qui isole x."},
    ]),
])

ecrire(5, [
    texte("Séries groupées en classes et effectifs cumulés", """
Quand les valeurs sont nombreuses, on les regroupe en **classes de même amplitude**, par exemple $[0;5[$, $[5;10[$, et ainsi de suite.

Le **centre de classe** est la moyenne de ses deux bornes. Il représente toute la classe dans les calculs.

Les **effectifs cumulés croissants** s'obtiennent en additionnant au fur et à mesure. Le dernier doit valoir $N$, et c'est le contrôle.

Les **effectifs cumulés décroissants** partent de $N$ et diminuent. Le dernier doit valoir l'effectif de la dernière classe.

On fait de même avec les **fréquences cumulées**, dont la dernière croissante vaut 1, soit 100 %.

Pour représenter une série groupée, on utilise un **histogramme** : des rectangles accolés, sans espace entre eux, puisque les classes sont continues. C'est ce qui le distingue du diagramme à bâtons.

**Exercice corrigé**

Les tailles de 40 élèves se répartissent ainsi : $[150;160[$ : 6 ; $[160;170[$ : 14 ; $[170;180[$ : 15 ; $[180;190[$ : 5. Donne les centres de classes et les effectifs cumulés croissants.

*Correction.* Les centres sont les milieux : 155, 165, 175 et 185.

Effectifs cumulés croissants :

Jusqu'à 160 : 6. Jusqu'à 170 : $6+14 = 20$. Jusqu'à 180 : $20+15 = 35$. Jusqu'à 190 : $35+5 = 40$.

Le dernier vaut bien $N = 40$, donc le cumul est juste.
"""),

    interactif("Simulation : classes, centres et cumuls", "series-groupees-cumuls",
               "Construis le tableau complet d'une série groupée, avec centres, cumuls croissants et décroissants, et leurs contrôles."),

    texte("Mode, moyenne et médiane", """
Trois caractéristiques de position, qui ne disent pas la même chose.

Le **mode**, ou la **classe modale** pour une série groupée, est la valeur ou la classe de plus grand effectif.

La **moyenne** se calcule avec les centres de classes :

$$\\overline{x} = \\frac{\\sum n_i x_i}{N}$$

La **médiane** $Me$ est la valeur correspondant à l'effectif cumulé $\\dfrac{N}{2}$. Elle partage la série en deux moitiés : autant d'individus en dessous qu'au-dessus.

La différence entre moyenne et médiane est importante. La moyenne est sensible aux valeurs extrêmes, la médiane ne l'est pas. Dans un village où une personne gagne mille fois plus que les autres, la moyenne des revenus est trompeuse, la médiane reste représentative.

**Exercice corrigé**

Reprends les tailles : $[150;160[$ : 6 ; $[160;170[$ : 14 ; $[170;180[$ : 15 ; $[180;190[$ : 5. Donne la classe modale et calcule la moyenne.

*Correction.* Le plus grand effectif est 15, donc la **classe modale est $[170;180[$**.

Pour la moyenne, on utilise les centres :

$$155 \\times 6 + 165 \\times 14 + 175 \\times 15 + 185 \\times 5 = 930 + 2310 + 2625 + 925 = 6790$$

$$\\overline{x} = \\frac{6790}{40} = 169{,}75 \\text{ cm}$$

Pour la médiane : $\\dfrac{N}{2} = 20$, et l'effectif cumulé atteint exactement 20 à la borne 170. La **médiane vaut 170 cm**.

Moyenne et médiane sont proches ici, ce qui indique une série assez symétrique.
"""),

    interactif("Simulation : mode, moyenne et médiane", "position-statistique-2c",
               "Ajoute une valeur extrême et regarde la moyenne se déplacer alors que la médiane reste stable."),

    texte("Écart-moyen, variance et écart-type", """
Les caractéristiques de position ne suffisent pas. Deux séries peuvent avoir la même moyenne et être très différentes : l'une groupée, l'autre dispersée. D'où les caractéristiques de **dispersion**.

L'**écart-moyen** est la moyenne des écarts à la moyenne, pris en valeur absolue :

$$e_m = \\frac{\\sum n_i |x_i - \\overline{x}|}{N}$$

La **variance** utilise les carrés plutôt que les valeurs absolues, ce qui la rend plus commode à calculer :

$$V = \\frac{\\sum n_i x_i^2}{N} - \\overline{x}^2$$

Cette formule est celle qu'il faut utiliser en pratique : on calcule la moyenne des carrés, puis on retire le carré de la moyenne.

L'**écart-type** est la racine carrée de la variance :

$$\\sigma = \\sqrt{V}$$

Son intérêt : il s'exprime dans la **même unité** que les données, contrairement à la variance qui est en unité au carré. Un écart-type petit signifie une série groupée autour de sa moyenne, un écart-type grand une série dispersée.

**Exercice corrigé**

Une série a pour moyenne 10, et la moyenne des carrés vaut 116. Calcule la variance et l'écart-type.

*Correction.*

$$V = 116 - 10^2 = 116 - 100 = 16$$

$$\\sigma = \\sqrt{16} = 4$$

**La variance vaut 16 et l'écart-type 4.**

Contrôle de bon sens : la variance est toujours positive, puisque la moyenne des carrés dépasse toujours le carré de la moyenne. Si tu trouves une variance négative, c'est qu'il y a une erreur de calcul.
"""),

    interactif("Simulation : la dispersion d'une série", "dispersion-ecart-type",
               "Compare deux séries de même moyenne mais de dispersions différentes. L'écart-type les distingue aussitôt."),

    quiz("Quiz du chapitre 5", [
        {"question": "Pour une série groupée, la moyenne se calcule avec :",
         "choix": ["les bornes inférieures", "les centres de classes", "les effectifs cumulés", "les fréquences seulement"], "bonne": 1,
         "explication": "Le centre de classe représente toute la classe dans les calculs."},
        {"question": "La médiane correspond à l'effectif cumulé :",
         "choix": ["$N$", "$N/2$", "$N/4$", "le plus grand"], "bonne": 1,
         "explication": "Elle partage la série en deux moitiés d'effectifs égaux."},
        {"question": "La variance se calcule par :",
         "choix": ["moyenne des carrés moins carré de la moyenne", "carré de la moyenne moins moyenne des carrés", "racine de la moyenne", "somme des écarts"], "bonne": 0,
         "explication": "C'est la formule pratique, et elle donne toujours un résultat positif."},
        {"question": "Si la moyenne vaut 10 et la moyenne des carrés 116, l'écart-type vaut :",
         "choix": ["16", "4", "106", "2"], "bonne": 1,
         "explication": "La variance vaut 116 − 100 = 16, et l'écart-type en est la racine, soit 4."},
        {"question": "Quel est l'intérêt de l'écart-type par rapport à la variance ?",
         "choix": ["il est plus petit", "il s'exprime dans la même unité que les données", "il est toujours entier", "il est plus facile à calculer"], "bonne": 1,
         "explication": "La variance est en unité au carré, ce qui la rend difficile à interpréter directement."},
    ]),
])
