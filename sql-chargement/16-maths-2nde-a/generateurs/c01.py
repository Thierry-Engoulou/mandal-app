# -*- coding: utf-8 -*-
"""2nde A, module 17 : calculs dans R, calcul litteral, equations, fonctions."""
from build2a import texte, figure, interactif, quiz, ecrire

ecrire(1, [
    texte("L'ensemble ℝ et les radicaux", """
L'ensemble des nombres réels se note $\\mathbb{R}$. Il contient tous les ensembles que tu connais :

$$\\mathbb{N} \\subset \\mathbb{Z} \\subset \\mathbb{D} \\subset \\mathbb{Q} \\subset \\mathbb{R}$$

Il contient en plus les nombres **irrationnels**, qui ne s'écrivent pas comme une fraction. Les plus célèbres sont $\\sqrt{2}$ et $\\pi$.

**Les radicaux.** Pour $a \\geqslant 0$ et $b \\geqslant 0$ :

$$\\sqrt{ab} = \\sqrt{a} \\times \\sqrt{b} \\qquad \\sqrt{\\frac{a}{b}} = \\frac{\\sqrt{a}}{\\sqrt{b}} \\quad (b > 0)$$

Attention, il n'existe **aucune** règle pour $\\sqrt{a + b}$. Écrire $\\sqrt{9+16} = 3+4$ est faux : le vrai résultat est $\\sqrt{25} = 5$.

**Rendre rationnel un dénominateur.** On multiplie haut et bas par l'**expression conjuguée** :

$$\\frac{1}{\\sqrt{a} + \\sqrt{b}} = \\frac{\\sqrt{a} - \\sqrt{b}}{a - b}$$

Cela marche grâce à l'identité $(x+y)(x-y) = x^2 - y^2$, qui fait disparaître les racines.

**Exercice corrigé**

Simplifie $\\sqrt{50}$, puis rends rationnel le dénominateur de $\\dfrac{3}{\\sqrt{5} - \\sqrt{2}}$.

*Correction.* Pour $\\sqrt{50}$, on cherche le plus grand carré parfait qui divise 50 : c'est 25.

$$\\sqrt{50} = \\sqrt{25 \\times 2} = \\sqrt{25} \\times \\sqrt{2} = 5\\sqrt{2}$$

Pour le quotient, on multiplie par le conjugué $\\sqrt{5} + \\sqrt{2}$ :

$$\\frac{3}{\\sqrt{5}-\\sqrt{2}} = \\frac{3(\\sqrt{5}+\\sqrt{2})}{(\\sqrt{5}-\\sqrt{2})(\\sqrt{5}+\\sqrt{2})} = \\frac{3(\\sqrt{5}+\\sqrt{2})}{5-2} = \\frac{3(\\sqrt{5}+\\sqrt{2})}{3} = \\sqrt{5}+\\sqrt{2}$$
"""),

    interactif("Simulation : simplifier un radical", "radicaux-conjugue",
               "Extrais les carrés parfaits, puis fais disparaître la racine du dénominateur par l'expression conjuguée."),

    texte("Ordre, intervalles et valeur absolue", """
**Comparer.** Pour comparer deux réels, le plus sûr est d'étudier le signe de leur différence :

$$a \\leqslant b \\iff a - b \\leqslant 0$$

Ajouter un même nombre ne change pas le sens. Multiplier par $c$ conserve le sens si $c > 0$, et **l'inverse** si $c < 0$.

Pour $a$ et $b$ positifs :

$$a \\leqslant b \\iff a^2 \\leqslant b^2 \\iff \\sqrt{a} \\leqslant \\sqrt{b}$$

Cette équivalence est fausse si l'un des deux est négatif : $-5 \\leqslant 2$, mais $25 \\geqslant 4$.

**Les intervalles** notent des ensembles de réels. Un crochet tourné vers l'intérieur inclut la borne, tourné vers l'extérieur il l'exclut. $[a ; b]$ est fermé, $]a ; b[$ est ouvert, et l'infini s'écrit toujours avec un crochet ouvert : $]-\\infty ; a]$.

**La valeur absolue** se définit par :

$$|x| = x \\text{ si } x \\geqslant 0 \\qquad |x| = -x \\text{ si } x < 0$$

Propriétés : $|-x| = |x|$ et surtout $\\sqrt{x^2} = |x|$, et non $x$. C'est l'erreur la plus fréquente du chapitre.

**Exercice corrigé**

Écris sans valeur absolue $A = |3 - \\pi|$ et $B = \\sqrt{(2 - \\sqrt{5})^2}$.

*Correction.* On sait que $\\pi \\approx 3{,}14$, donc $3 - \\pi$ est **négatif**. Donc :

$$A = -(3 - \\pi) = \\pi - 3$$

Pour $B$, on applique $\\sqrt{x^2} = |x|$ :

$$B = |2 - \\sqrt{5}|$$

Or $\\sqrt{5} \\approx 2{,}24$, donc $2 - \\sqrt{5}$ est négatif :

$$B = \\sqrt{5} - 2$$

Dans les deux cas, le réflexe est le même : déterminer le signe de l'expression avant d'enlever les barres.
"""),

    interactif("Simulation : valeur absolue et intervalles", "valeur-absolue-intervalles",
               "Place un nombre sur la droite et lis sa valeur absolue comme une distance à zéro. Les intervalles se colorent."),

    quiz("Quiz du chapitre 1", [
        {"question": "Que vaut $\\sqrt{50}$ sous forme simplifiée ?",
         "choix": ["$5\\sqrt{2}$", "$25\\sqrt{2}$", "$2\\sqrt{5}$", "$10\\sqrt{5}$"], "bonne": 0,
         "explication": "50 = 25 × 2, et la racine de 25 vaut 5. Donc 5 racine de 2."},
        {"question": "$\\sqrt{9 + 16}$ vaut :",
         "choix": ["7", "5", "25", "3 + 4"], "bonne": 1,
         "explication": "Il n'existe aucune règle pour la racine d'une somme : il faut calculer 9 + 16 = 25, puis la racine, soit 5."},
        {"question": "$\\sqrt{x^2}$ est égal à :",
         "choix": ["$x$", "$|x|$", "$-x$", "$x^2$"], "bonne": 1,
         "explication": "La racine carrée est toujours positive, donc le résultat est la valeur absolue de x."},
        {"question": "Si $c < 0$ et $a \\leqslant b$, alors :",
         "choix": ["$ac \\leqslant bc$", "$ac \\geqslant bc$", "$ac = bc$", "on ne peut rien dire"], "bonne": 1,
         "explication": "Multiplier par un nombre négatif inverse le sens de l'inégalité."},
        {"question": "$|3 - \\pi|$ vaut :",
         "choix": ["$3 - \\pi$", "$\\pi - 3$", "$\\pi + 3$", "0"], "bonne": 1,
         "explication": "Comme π dépasse 3, la quantité 3 − π est négative, et sa valeur absolue est son opposé."},
    ]),
])

ecrire(2, [
    texte("Les produits remarquables de degré 2 et 3", """
Aux trois identités de 4ème s'ajoutent, en 2nde A, celles de degré 3.

$$(a+b)^2 = a^2 + 2ab + b^2 \\qquad (a-b)^2 = a^2 - 2ab + b^2 \\qquad (a+b)(a-b) = a^2-b^2$$

$$(a+b)^3 = a^3 + 3a^2b + 3ab^2 + b^3$$

$$(a-b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$$

$$a^3 - b^3 = (a-b)(a^2 + ab + b^2)$$

Pour les cubes, remarque le rythme des coefficients : 1, 3, 3, 1. Et dans $(a-b)^3$, les signes alternent.

La dernière identité est la plus utile pour factoriser : une différence de deux cubes se factorise toujours, contrairement à une somme de deux carrés.

**Exercice corrigé**

Développe $(2x + 1)^3$, puis factorise $8x^3 - 27$.

*Correction.* Avec $a = 2x$ et $b = 1$ :

$$(2x+1)^3 = (2x)^3 + 3(2x)^2(1) + 3(2x)(1)^2 + 1^3 = 8x^3 + 12x^2 + 6x + 1$$

Pour la factorisation, on reconnaît $8x^3 = (2x)^3$ et $27 = 3^3$, donc $a = 2x$ et $b = 3$ :

$$8x^3 - 27 = (2x - 3)\\big[(2x)^2 + (2x)(3) + 3^2\\big] = (2x-3)(4x^2 + 6x + 9)$$
"""),

    interactif("Simulation : développer et factoriser", "produits-remarquables-degre3",
               "Choisis l'identité, puis assemble le développement terme à terme. Le contrôle se fait en redéveloppant."),

    texte("Simplifier une fraction rationnelle", """
Une **fraction rationnelle** est un quotient de deux polynômes. Pour la simplifier, on factorise le numérateur et le dénominateur, puis on supprime le facteur commun.

Mais attention : **il faut toujours préciser la condition d'existence**, c'est-à-dire les valeurs qui annulent le dénominateur. Elles sont interdites, et la simplification ne les fait pas disparaître.

Si l'on écrit $\\dfrac{x^2-4}{x-2} = x+2$, cela n'est vrai que pour $x \\neq 2$. En $x = 2$, le membre de gauche n'existe pas, alors que celui de droite vaudrait 4.

Oublier cette condition coûte des points à chaque devoir, et c'est la première chose que le correcteur cherche.

**Exercice corrigé**

Simplifie $F = \\dfrac{x^2 - 9}{x^2 + 6x + 9}$ en précisant sa condition d'existence.

*Correction.* Factorisons les deux membres.

Numérateur : $x^2 - 9 = (x-3)(x+3)$, une différence de deux carrés.

Dénominateur : $x^2 + 6x + 9 = (x+3)^2$, car le double produit $2 \\times x \\times 3$ vaut bien $6x$.

Le dénominateur s'annule pour $x = -3$, donc la **condition d'existence est $x \\neq -3$**.

Pour $x \\neq -3$ :

$$F = \\frac{(x-3)(x+3)}{(x+3)^2} = \\frac{x-3}{x+3}$$
"""),

    interactif("Simulation : simplifier avec condition d'existence", "fraction-rationnelle-2a",
               "Factorise les deux membres, repère les valeurs interdites, puis simplifie. La simulation refuse une simplification sans condition."),

    quiz("Quiz du chapitre 2", [
        {"question": "Le développement de $(a+b)^3$ est :",
         "choix": ["$a^3 + b^3$", "$a^3 + 3a^2b + 3ab^2 + b^3$", "$a^3 + 2ab + b^3$", "$a^3 + 3ab + b^3$"], "bonne": 1,
         "explication": "Les coefficients suivent le rythme 1, 3, 3, 1."},
        {"question": "La factorisation de $8x^3 - 27$ est :",
         "choix": ["$(2x-3)(4x^2+6x+9)$", "$(2x-3)^3$", "$(2x-3)(2x+3)$", "elle est impossible"], "bonne": 0,
         "explication": "C'est une différence de deux cubes, avec a = 2x et b = 3."},
        {"question": "En simplifiant $\\dfrac{x^2-4}{x-2}$, il faut préciser :",
         "choix": ["$x \\neq 0$", "$x \\neq 2$", "$x \\neq -2$", "rien du tout"], "bonne": 1,
         "explication": "Le dénominateur s'annule en 2, donc cette valeur est interdite et la simplification ne vaut que pour x différent de 2."},
        {"question": "Dans $(a-b)^3$, le terme en $a^2b$ est :",
         "choix": ["$+3a^2b$", "$-3a^2b$", "$+a^2b$", "il n'y en a pas"], "bonne": 1,
         "explication": "Les signes alternent dans le développement du cube d'une différence."},
        {"question": "$x^2 + 6x + 9$ se factorise en :",
         "choix": ["$(x+3)(x-3)$", "$(x+3)^2$", "$(x+6)(x+3)$", "$(x+9)^2$"], "bonne": 1,
         "explication": "Le double produit 2 × x × 3 vaut 6x : c'est le carré d'une somme."},
    ]),
])

ecrire(3, [
    texte("Équations se ramenant au premier degré", """
Quatre formes au programme, et chacune a sa méthode.

**L'équation produit.** $(ax+b)(cx+d) = 0$ équivaut à $ax+b = 0$ **ou** $cx+d = 0$. Un produit est nul si et seulement si l'un de ses facteurs l'est. Il y a donc en général deux solutions.

**L'équation avec valeur absolue.** $|ax+b| = c$. Si $c \\geqslant 0$, elle équivaut à $ax+b = c$ ou $ax+b = -c$. Si $c < 0$, il n'y a **aucune solution**, puisqu'une valeur absolue est toujours positive.

**L'équation quotient.** $\\dfrac{ax+b}{cx+d} = e$ équivaut à $ax+b = e(cx+d)$, **à condition que** $cx+d \\neq 0$. Il faut écarter la valeur interdite avant de commencer, et vérifier à la fin que la solution trouvée ne tombe pas dessus.

**Exercice corrigé**

Résous $(2x-6)(x+4) = 0$ puis $|3x - 1| = 5$.

*Correction.* Pour l'équation produit :

$$2x - 6 = 0 \\quad \\text{ou} \\quad x + 4 = 0$$

$$x = 3 \\quad \\text{ou} \\quad x = -4$$

Les solutions sont $3$ et $-4$.

Pour la valeur absolue, comme $5 \\geqslant 0$ :

$$3x - 1 = 5 \\quad \\text{ou} \\quad 3x - 1 = -5$$

$$x = 2 \\quad \\text{ou} \\quad x = -\\frac{4}{3}$$

Vérification pour $x = -\\dfrac{4}{3}$ : $3 \\times \\left(-\\dfrac{4}{3}\\right) - 1 = -4 - 1 = -5$, et $|-5| = 5$. C'est juste.
"""),

    interactif("Simulation : équation produit, valeur absolue, quotient", "equations-formes-2a",
               "Choisis la forme et déroule la méthode. La simulation signale les valeurs interdites et les cas sans solution."),

    texte("Le tableau de signes et les inéquations", """
Pour résoudre une inéquation produit ou quotient, on ne développe pas. On dresse un **tableau de signes**.

La méthode tient en quatre temps.

**Un.** Tout ramener à un membre, l'autre valant zéro.

**Deux.** Factoriser ce membre.

**Trois.** Chercher les valeurs qui annulent chaque facteur, et les ranger dans l'ordre croissant.

**Quatre.** Dresser le tableau, ligne par facteur, puis une ligne de produit ou de quotient.

Pour le signe de $ax+b$ : il est du signe de $a$ **après** la racine $-\\dfrac{b}{a}$, et du signe contraire avant.

Pour un quotient, la valeur qui annule le dénominateur est une **double barre** dans le tableau : elle est toujours exclue de la solution.

**Exercice corrigé**

Résous $(x-2)(x+3) \\leqslant 0$.

*Correction.* Le membre de droite est déjà nul et le membre de gauche déjà factorisé.

Les racines sont $x = 2$ et $x = -3$. On les range : $-3$ puis $2$.

Pour $x < -3$ : $x-2$ est négatif, $x+3$ est négatif, donc le produit est **positif**.

Pour $-3 < x < 2$ : $x-2$ est négatif, $x+3$ est positif, donc le produit est **négatif**.

Pour $x > 2$ : les deux sont positifs, donc le produit est **positif**.

On cherche où le produit est négatif ou nul, donc :

$$S = [-3 ; 2]$$

Les crochets sont fermés, car l'inégalité est large et les racines annulent le produit.
"""),

    interactif("Simulation : dresser un tableau de signes", "tableau-signes-2a",
               "Place les racines, remplis chaque ligne, et lis la solution. La double barre apparaît pour les quotients."),

    texte("Les systèmes dans ℝ²", """
Un **système linéaire** de deux équations à deux inconnues se résout par deux méthodes.

**La substitution.** On isole une inconnue dans une équation, et on la remplace dans l'autre. Pratique quand un coefficient vaut 1.

**La combinaison linéaire.** On multiplie les équations pour que les coefficients d'une inconnue soient opposés, puis on additionne. Pratique dans tous les autres cas.

Trois issues possibles. Une solution unique, le cas général. Aucune solution, si les droites sont parallèles. Une infinité, si les deux équations décrivent la même droite.

**Pour les systèmes d'inéquations**, on travaille graphiquement. Chaque inéquation correspond à un **demi-plan** limité par une droite frontière. On hachure ce qui ne convient pas, et la zone restée blanche est l'ensemble des solutions.

**Exercice corrigé**

Résous le système $\\begin{cases} 2x + y = 7 \\\\ 3x - y = 8 \\end{cases}$

*Correction.* Les coefficients de $y$ sont déjà opposés : $+1$ et $-1$. On additionne les deux équations membre à membre :

$$(2x + 3x) + (y - y) = 7 + 8$$

$$5x = 15 \\quad \\text{donc} \\quad x = 3$$

On reporte dans la première équation :

$$2 \\times 3 + y = 7 \\quad \\text{donc} \\quad y = 1$$

**La solution est le couple $(3 ; 1)$.**

Vérification dans la seconde équation : $3 \\times 3 - 1 = 8$. C'est juste. Vérifier dans l'équation qui n'a pas servi au report est le bon réflexe.
"""),

    interactif("Simulation : résoudre un système", "systemes-deux-methodes",
               "Compare la substitution et la combinaison sur le même système, puis visualise les deux droites et leur point d'intersection."),

    quiz("Quiz du chapitre 3", [
        {"question": "Les solutions de $(2x-6)(x+4) = 0$ sont :",
         "choix": ["3 et −4", "3 et 4", "−3 et 4", "6 et −4"], "bonne": 0,
         "explication": "Un produit est nul quand l'un des facteurs l'est : 2x − 6 = 0 donne 3, et x + 4 = 0 donne −4."},
        {"question": "L'équation $|3x - 1| = -5$ :",
         "choix": ["a deux solutions", "a une solution", "n'a aucune solution", "a une infinité de solutions"], "bonne": 2,
         "explication": "Une valeur absolue est toujours positive ou nulle, donc elle ne peut jamais valoir −5."},
        {"question": "La solution de $(x-2)(x+3) \\leqslant 0$ est :",
         "choix": ["$]-\\infty ; -3] \\cup [2 ; +\\infty[$", "$[-3 ; 2]$", "$]-3 ; 2[$", "$[2 ; 3]$"], "bonne": 1,
         "explication": "Le produit est négatif entre les deux racines, et les crochets sont fermés car l'inégalité est large."},
        {"question": "Dans un tableau de signes d'un quotient, la valeur qui annule le dénominateur :",
         "choix": ["fait partie de la solution", "est marquée par une double barre et exclue", "ne change rien", "annule tout le quotient"], "bonne": 1,
         "explication": "C'est une valeur interdite : le quotient n'existe pas en ce point."},
        {"question": "La solution du système $2x + y = 7$ et $3x - y = 8$ est :",
         "choix": ["$(3 ; 1)$", "$(1 ; 3)$", "$(5 ; -3)$", "il n'y a pas de solution"], "bonne": 0,
         "explication": "En additionnant, 5x = 15 donc x = 3, puis y = 1. On vérifie dans la seconde équation."},
    ]),
])

ecrire(4, [
    texte("Fonction, image et antécédent", """
Une **fonction** $f$ associe à un nombre $x$ au plus un nombre, noté $f(x)$.

L'**ensemble de définition** $D_f$ est l'ensemble des valeurs de $x$ pour lesquelles $f(x)$ existe. Deux interdits à connaître : on ne divise jamais par zéro, et on ne prend jamais la racine carrée d'un nombre négatif.

$f(x)$ s'appelle l'**image** de $x$. Inversement, si $f(a) = b$, alors $a$ est un **antécédent** de $b$.

La différence compte. Un nombre a **au plus une image**, mais il peut avoir **plusieurs antécédents**, ou aucun. Sur une courbe, on lit une image en partant de l'axe des abscisses, et un antécédent en partant de l'axe des ordonnées.

La **courbe représentative** $\\mathcal{C}_f$ est l'ensemble des points de coordonnées $(x ; f(x))$.

**Exercice corrigé**

Soit $f(x) = \\dfrac{2x+1}{x-3}$. Donne son ensemble de définition, puis calcule $f(5)$ et cherche l'antécédent de 2.

*Correction.* Le dénominateur ne doit pas s'annuler : $x - 3 \\neq 0$, donc $x \\neq 3$.

$$D_f = \\mathbb{R} \\setminus \\{3\\} = ]-\\infty ; 3[ \\,\\cup\\, ]3 ; +\\infty[$$

Image de 5 :

$$f(5) = \\frac{2 \\times 5 + 1}{5 - 3} = \\frac{11}{2} = 5{,}5$$

Antécédent de 2 : on résout $f(x) = 2$.

$$\\frac{2x+1}{x-3} = 2 \\implies 2x + 1 = 2(x-3) = 2x - 6 \\implies 1 = -6$$

C'est impossible, donc **2 n'a aucun antécédent** par $f$.
"""),

    interactif("Simulation : lire images et antécédents", "image-antecedent-courbe",
               "Lis une image en partant de l'axe horizontal, un antécédent en partant de l'axe vertical. Cherche un nombre à deux antécédents."),

    texte("Le taux d'accroissement et le sens de variation", """
Pour savoir si une fonction monte ou descend sur un intervalle, on calcule son **taux d'accroissement**. Pour $x_1 \\neq x_2$ :

$$T = \\frac{f(x_2) - f(x_1)}{x_2 - x_1}$$

C'est la variation des images divisée par la variation des abscisses, autrement dit la pente du segment qui joint les deux points de la courbe.

**Si $T \\geqslant 0$** pour tous les couples d'un intervalle $I$, alors $f$ est **croissante** sur $I$.

**Si $T \\leqslant 0$**, alors $f$ est **décroissante** sur $I$.

Attention : la variation se dit toujours **sur un intervalle**. Une même fonction peut être décroissante puis croissante. Dire qu'une fonction est croissante sans préciser où n'a pas de sens.

**Exercice corrigé**

Soit $f(x) = x^2$. Calcule le taux d'accroissement entre $-3$ et $-1$, puis entre 1 et 3. Conclus.

*Correction.* Entre $-3$ et $-1$ :

$$T = \\frac{f(-1) - f(-3)}{-1 - (-3)} = \\frac{1 - 9}{2} = \\frac{-8}{2} = -4$$

Le taux est négatif, donc $f$ **décroît** sur cet intervalle.

Entre 1 et 3 :

$$T = \\frac{f(3) - f(1)}{3 - 1} = \\frac{9 - 1}{2} = 4$$

Le taux est positif, donc $f$ **croît** sur cet intervalle.

Conclusion : la fonction carré décroît sur $]-\\infty ; 0]$ puis croît sur $[0 ; +\\infty[$. C'est bien ce que montre la parabole, avec son sommet en zéro.
"""),

    interactif("Simulation : le taux d'accroissement", "taux-accroissement-2a",
               "Place deux points sur la courbe et lis la pente du segment. Le signe du taux donne le sens de variation."),

    texte("Les fonctions usuelles", """
Cinq familles sont au programme, chacune avec une allure à reconnaître du premier coup d'œil.

**La fonction affine** $x \\mapsto ax + b$. Sa courbe est une **droite**. Le nombre $a$ est le coefficient directeur : la fonction croît si $a > 0$, décroît si $a < 0$, et est constante si $a = 0$. Le nombre $b$ est l'ordonnée à l'origine.

**La valeur absolue d'une affine** $x \\mapsto |ax+b|$. Sa courbe est faite de deux demi-droites formant un **V**, dont la pointe touche l'axe des abscisses au point où $ax+b$ s'annule.

**La fonction carré** $x \\mapsto ax^2$. Sa courbe est une **parabole**, tournée vers le haut si $a > 0$, vers le bas si $a < 0$.

**La fonction racine** $x \\mapsto \\sqrt{ax}$. Sa courbe est une demi-branche qui part de l'origine et monte de plus en plus lentement.

**La fonction inverse** $x \\mapsto \\dfrac{a}{x}$. Sa courbe est une **hyperbole**, en deux morceaux, et elle n'est pas définie en zéro.

**Exercice corrigé**

Décris l'allure de la courbe de $f(x) = |2x - 4|$ et donne les coordonnées de sa pointe.

*Correction.* La fonction est la valeur absolue d'une affine, donc sa courbe est un **V**.

La pointe se trouve là où l'expression intérieure s'annule :

$$2x - 4 = 0 \\implies x = 2$$

En ce point, $f(2) = |0| = 0$. La pointe a donc pour coordonnées $(2 ; 0)$, et elle touche l'axe des abscisses.

Pour $x \\geqslant 2$, la courbe suit la droite $y = 2x-4$, de pente $+2$. Pour $x < 2$, elle suit $y = -(2x-4) = -2x+4$, de pente $-2$. Les deux pentes sont opposées, ce qui donne la symétrie du V.
"""),

    interactif("Simulation : les cinq fonctions usuelles", "fonctions-usuelles-2a",
               "Change les coefficients et reconnais chaque allure : droite, V, parabole, racine, hyperbole."),

    quiz("Quiz du chapitre 4", [
        {"question": "L'ensemble de définition de $f(x) = \\dfrac{2x+1}{x-3}$ est :",
         "choix": ["$\\mathbb{R}$", "$\\mathbb{R}$ privé de 3", "$\\mathbb{R}$ privé de 0", "$[3 ; +\\infty[$"], "bonne": 1,
         "explication": "Le dénominateur s'annule en 3, et on ne divise jamais par zéro."},
        {"question": "Un nombre peut avoir :",
         "choix": ["plusieurs images", "plusieurs antécédents", "ni image ni antécédent jamais", "exactement un antécédent toujours"], "bonne": 1,
         "explication": "Une fonction associe au plus une image à chaque nombre, mais un même nombre peut être atteint par plusieurs antécédents."},
        {"question": "Si le taux d'accroissement est négatif sur un intervalle, la fonction y est :",
         "choix": ["croissante", "décroissante", "constante", "nulle"], "bonne": 1,
         "explication": "Un taux négatif signifie que les images baissent quand x augmente."},
        {"question": "La courbe de $x \\mapsto |2x-4|$ est :",
         "choix": ["une droite", "un V dont la pointe est en $(2 ; 0)$", "une parabole", "une hyperbole"], "bonne": 1,
         "explication": "La pointe se trouve là où l'expression intérieure s'annule, soit en x = 2."},
        {"question": "La courbe de $x \\mapsto \\dfrac{a}{x}$ s'appelle :",
         "choix": ["une parabole", "une hyperbole", "une droite", "une sinusoïde"], "bonne": 1,
         "explication": "Elle est en deux morceaux et n'est pas définie en zéro."},
    ]),
])
