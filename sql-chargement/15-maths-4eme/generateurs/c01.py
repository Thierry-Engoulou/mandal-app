# -*- coding: utf-8 -*-
"""Module 9, chapitres 1 a 4 : arithmetique, rationnels, calcul litteral, equations."""
from build4 import texte, figure, interactif, quiz, ecrire

# ===========================================================================
# Chapitre 1 : l'arithmétique
# ===========================================================================

ecrire(1, [
    texte("Le PGDC et le PPMC par décomposition", """
En 5ème, tu cherchais le PGDC et le PPMC en listant les diviseurs et les multiples. Cela marche, mais devient vite long. La décomposition en facteurs premiers donne la réponse directement.

Rappel : tout entier naturel supérieur ou égal à 2 s'écrit d'une seule façon, à l'ordre près, comme un produit de facteurs premiers.

**Pour le PGDC** : on prend les facteurs premiers **communs** aux deux décompositions, chacun affecté de son **plus petit** exposant.

**Pour le PPMC** : on prend **tous** les facteurs premiers présents dans au moins une décomposition, chacun affecté de son **plus grand** exposant.

Prenons 180 et 168.

$$180 = 2^2 \\times 3^2 \\times 5 \\qquad 168 = 2^3 \\times 3 \\times 7$$

Communs : 2 et 3. Plus petits exposants : $2^2$ et $3^1$. Donc $\\text{PGDC} = 4 \\times 3 = 12$.

Tous les facteurs : 2, 3, 5 et 7. Plus grands exposants : $2^3$, $3^2$, $5$, $7$. Donc $\\text{PPMC} = 8 \\times 9 \\times 5 \\times 7 = 2520$.

**Exercice corrigé**

Calcule le PGDC et le PPMC de 84 et 126 par décomposition.

*Correction.* Décomposons :

$$84 = 2^2 \\times 3 \\times 7 \\qquad 126 = 2 \\times 3^2 \\times 7$$

PGDC : facteurs communs 2, 3 et 7, avec les plus petits exposants, soit $2^1 \\times 3^1 \\times 7 = 42$.

PPMC : tous les facteurs, avec les plus grands exposants, soit $2^2 \\times 3^2 \\times 7 = 252$.

Contrôle : $\\text{PGDC} \\times \\text{PPMC} = 42 \\times 252 = 10\\,584$, et $84 \\times 126 = 10\\,584$. Les deux produits sont toujours égaux, c'est une vérification gratuite.
"""),

    interactif("Simulation : PGDC et PPMC par décomposition", "pgdc-ppmc-decomposition",
               "Décompose deux nombres, puis choisis les facteurs à garder. La simulation refuse les mauvais exposants et explique pourquoi."),

    texte("Résoudre un problème avec le PGDC ou le PPMC", """
La difficulté n'est pas de calculer, mais de savoir lequel des deux utiliser. Une question simple suffit à trancher.

**On découpe, on partage, on répartit en paquets identiques** sans reste : c'est un **PGDC**. On cherche le plus grand nombre qui divise plusieurs quantités.

**Des événements se répètent et on cherche quand ils coïncideront** : c'est un **PPMC**. On cherche le plus petit nombre qui est multiple de plusieurs durées.

Retiens le repère : le PGDC est toujours plus petit que les nombres de départ, le PPMC toujours plus grand. Si ton résultat ne va pas dans ce sens, tu t'es trompé d'outil.

**Exercice corrigé**

Deux cars quittent la gare de Douala. Le premier part toutes les 18 minutes, le second toutes les 24 minutes. Ils partent ensemble à 6 h. À quelle heure repartiront-ils ensemble pour la première fois ?

*Correction.* On cherche un instant qui soit à la fois multiple de 18 et de 24, et le plus petit possible : c'est le PPMC.

$$18 = 2 \\times 3^2 \\qquad 24 = 2^3 \\times 3$$

PPMC $= 2^3 \\times 3^2 = 8 \\times 9 = 72$ minutes, soit 1 h 12 min.

**Ils repartiront ensemble à 7 h 12.**

Contrôle : $72 = 18 \\times 4$ et $72 = 24 \\times 3$. Les deux divisions tombent juste.
"""),

    interactif("Simulation : PGDC ou PPMC ?", "choisir-pgdc-ou-ppmc",
               "Lis le problème et choisis l'outil avant de calculer. La simulation te montre ce que donnerait le mauvais choix."),

    quiz("Quiz du chapitre 1", [
        {"question": "Avec $84 = 2^2 \\times 3 \\times 7$ et $126 = 2 \\times 3^2 \\times 7$, le PGDC vaut :",
         "choix": ["42", "252", "14", "252 × 42"], "bonne": 0,
         "explication": "On garde les facteurs communs avec leur plus petit exposant : 2 × 3 × 7 = 42. La valeur 252 est le PPMC."},
        {"question": "Pour le PPMC par décomposition, on prend :",
         "choix": ["les facteurs communs, plus petit exposant", "tous les facteurs, plus grand exposant", "le produit des deux nombres", "les facteurs communs, plus grand exposant"],
         "bonne": 1,
         "explication": "Le PPMC doit être multiple des deux nombres, donc il lui faut tous les facteurs, chacun au maximum de sa puissance."},
        {"question": "Deux cars partent toutes les 18 et 24 minutes. Ils repartiront ensemble après :",
         "choix": ["6 minutes", "72 minutes", "42 minutes", "432 minutes"],
         "bonne": 1,
         "explication": "C'est le PPMC de 18 et 24, soit 72 minutes. La valeur 6 est leur PGDC, et 432 est leur produit."},
        {"question": "Pour répartir des objets en paquets identiques sans reste, on utilise :",
         "choix": ["le PPMC", "le PGDC", "la moyenne", "la somme"],
         "bonne": 1,
         "explication": "Le nombre de paquets doit diviser chaque quantité : c'est un diviseur commun, et on en veut le plus grand."},
        {"question": "Quelle relation permet de vérifier un calcul de PGDC et de PPMC ?",
         "choix": ["PGDC + PPMC = a + b", "PGDC × PPMC = a × b", "PGDC = PPMC ÷ 2", "PPMC = PGDC²"],
         "bonne": 1,
         "explication": "Le produit du PGDC par le PPMC est toujours égal au produit des deux nombres. C'est une vérification rapide et gratuite."},
    ]),
])

# ===========================================================================
# Chapitre 2 : les nombres rationnels
# ===========================================================================

ecrire(2, [
    texte("L'ensemble ℚ et les inclusions", """
Un nombre **rationnel** est un nombre qui peut s'écrire sous la forme $\\dfrac{a}{b}$, avec $a$ entier relatif et $b$ entier relatif non nul. L'ensemble de ces nombres se note $\\mathbb{Q}$.

Tu connais déjà plusieurs ensembles, et ils s'emboîtent les uns dans les autres :

$$\\mathbb{N} \\subset \\mathbb{Z} \\subset \\mathbb{D} \\subset \\mathbb{Q}$$

$\\mathbb{N}$ contient les entiers naturels, $\\mathbb{Z}$ y ajoute les négatifs, $\\mathbb{D}$ les décimaux, et $\\mathbb{Q}$ toutes les fractions.

Chaque inclusion est **stricte** : il existe des éléments du grand qui ne sont pas dans le petit. Par exemple $-3$ est dans $\\mathbb{Z}$ mais pas dans $\\mathbb{N}$, et $\\dfrac{1}{3}$ est dans $\\mathbb{Q}$ mais pas dans $\\mathbb{D}$.

L'**opposé** de $\\dfrac{a}{b}$ est $-\\dfrac{a}{b}$, et leur somme est nulle. L'**inverse** de $\\dfrac{a}{b}$, quand $a \\neq 0$, est $\\dfrac{b}{a}$, et leur produit vaut 1. Ne confonds pas les deux.

**Exercice corrigé**

Pour chacun de ces nombres, indique le plus petit ensemble qui le contient : $5$ ; $-7$ ; $0{,}25$ ; $\\dfrac{2}{3}$.

*Correction.* $5$ est un entier naturel, donc $5 \\in \\mathbb{N}$.

$-7$ est un entier relatif mais pas naturel, donc $-7 \\in \\mathbb{Z}$.

$0{,}25$ s'écrit avec un nombre fini de décimales, donc $0{,}25 \\in \\mathbb{D}$. On peut aussi l'écrire $\\dfrac{1}{4}$.

$\\dfrac{2}{3} = 0{,}666\\ldots$ a une écriture décimale illimitée, donc $\\dfrac{2}{3} \\in \\mathbb{Q}$ seulement.

Remarque : tous ces nombres appartiennent à $\\mathbb{Q}$, puisque c'est le plus grand des quatre.
"""),

    interactif("Simulation : à quel ensemble appartient ce nombre ?", "ensembles-nombres",
               "Range chaque nombre dans le plus petit ensemble qui le contient, et regarde les inclusions s'emboîter."),

    texte("Le critère de décimalité", """
Voici une question qui tombe souvent : comment savoir si une fraction donne un nombre décimal, sans poser la division ?

**Critère.** Une fraction **irréductible** $\\dfrac{a}{b}$ représente un nombre décimal si et seulement si la décomposition de $b$ en facteurs premiers ne contient **que des 2 et des 5**, autrement dit $b = 2^n \\times 5^m$.

Deux précautions. La fraction doit d'abord être rendue irréductible, sinon le critère se trompe. Et il faut examiner le **dénominateur**, jamais le numérateur.

Pourquoi 2 et 5 ? Parce que notre écriture décimale repose sur les puissances de 10, et $10 = 2 \\times 5$.

**Exercice corrigé**

Parmi $\\dfrac{7}{40}$, $\\dfrac{5}{12}$ et $\\dfrac{9}{15}$, lesquelles sont décimales ?

*Correction.* Pour $\\dfrac{7}{40}$ : la fraction est irréductible, et $40 = 2^3 \\times 5$. Il n'y a que des 2 et des 5, donc **elle est décimale**. En effet $\\dfrac{7}{40} = 0{,}175$.

Pour $\\dfrac{5}{12}$ : irréductible, et $12 = 2^2 \\times 3$. Le facteur 3 interdit, donc **elle n'est pas décimale**. En effet $\\dfrac{5}{12} = 0{,}41666\\ldots$

Pour $\\dfrac{9}{15}$ : attention, elle n'est pas irréductible. $\\dfrac{9}{15} = \\dfrac{3}{5}$, et $5 = 5^1$. Donc **elle est décimale**, et vaut $0{,}6$. Appliquer le critère sur 15, qui contient un 3, aurait donné une réponse fausse.
"""),

    interactif("Simulation : cette fraction est-elle décimale ?", "critere-decimalite",
               "Simplifie d'abord, décompose le dénominateur, puis conclus. La simulation montre ce qui arrive si on oublie de simplifier."),

    texte("Les puissances à exposant entier relatif", """
En 5ème, l'exposant était un entier naturel. En 4ème, il peut être négatif.

Pour $a \\neq 0$ et $n$ entier naturel non nul :

$$a^0 = 1 \\qquad a^{-n} = \\frac{1}{a^n}$$

Un exposant négatif ne rend pas le nombre négatif : il le renvoie au dénominateur. Ainsi $2^{-3} = \\dfrac{1}{2^3} = \\dfrac{1}{8} = 0{,}125$, qui est bien positif.

Les règles de calcul valent alors pour tous les exposants relatifs :

$$a^n \\times a^m = a^{n+m} \\qquad \\frac{a^n}{a^m} = a^{n-m} \\qquad (a^n)^m = a^{n \\times m} \\qquad \\left(\\frac{a}{b}\\right)^n = \\frac{a^n}{b^n}$$

**L'écriture scientifique** d'un décimal non nul est son écriture sous la forme $\\pm a \\times 10^n$, avec $1 \\leqslant a < 10$ et $n$ entier relatif. Elle sert à manipuler les très grands et les très petits nombres.

**Exercice corrigé**

Écris $0{,}000\\,42$ et $38\\,500$ en écriture scientifique, puis calcule $\\dfrac{10^5 \\times 10^{-2}}{10^{-4}}$.

*Correction.* Pour $0{,}000\\,42$, on déplace la virgule de 4 rangs vers la droite pour obtenir 4,2, donc on compense par $10^{-4}$ :

$$0{,}000\\,42 = 4{,}2 \\times 10^{-4}$$

Pour $38\\,500$, on déplace la virgule de 4 rangs vers la gauche :

$$38\\,500 = 3{,}85 \\times 10^{4}$$

Pour le calcul : au numérateur, $10^5 \\times 10^{-2} = 10^{5-2} = 10^3$. Puis $\\dfrac{10^3}{10^{-4}} = 10^{3-(-4)} = 10^7$.

Attention au double signe moins dans la soustraction des exposants : c'est l'erreur classique.
"""),

    interactif("Simulation : puissances et écriture scientifique", "puissances-relatives-4",
               "Déplace la virgule et regarde l'exposant compenser. Les règles de calcul se vérifient sur chaque étape."),

    texte("Troncature, arrondi et encadrement", """
Trois notions voisines, à ne pas confondre.

La **troncature d'ordre $n$** coupe l'écriture après la $n$-ième décimale, sans rien regarder ensuite.

L'**arrondi d'ordre $n$** choisit la valeur la plus proche à $10^{-n}$ près. On regarde le chiffre suivant : s'il vaut 5 ou plus, on arrondit par excès, sinon par défaut.

Pour $\\pi \\approx 3{,}14159$ : la troncature d'ordre 3 vaut $3{,}141$, l'arrondi d'ordre 3 vaut $3{,}142$.

Pour l'**encadrement**, deux règles à retenir.

Si $a \\leqslant x \\leqslant b$ et $c \\leqslant y \\leqslant d$, alors :

$$a + c \\leqslant x + y \\leqslant b + d$$

Et pour multiplier par un entier $k$ : le sens des inégalités est **conservé si $k > 0$**, et **inversé si $k < 0$**. C'est la règle la plus souvent oubliée.

**Exercice corrigé**

On sait que $2{,}3 \\leqslant x \\leqslant 2{,}4$. Encadre $5x$, puis $-5x$.

*Correction.* Pour $5x$, le coefficient 5 est positif, donc le sens est conservé :

$$5 \\times 2{,}3 \\leqslant 5x \\leqslant 5 \\times 2{,}4 \\quad \\text{soit} \\quad 11{,}5 \\leqslant 5x \\leqslant 12$$

Pour $-5x$, le coefficient est négatif, donc le sens s'inverse :

$$-5 \\times 2{,}4 \\leqslant -5x \\leqslant -5 \\times 2{,}3 \\quad \\text{soit} \\quad -12 \\leqslant -5x \\leqslant -11{,}5$$

Contrôle de bon sens : $-12$ est bien plus petit que $-11{,}5$. Si tu obtiens un encadrement où la borne de gauche dépasse celle de droite, tu as oublié d'inverser.
"""),

    interactif("Simulation : encadrer en multipliant", "encadrement-multiplication",
               "Change le coefficient, y compris en négatif, et regarde les deux bornes échanger leurs places."),

    quiz("Quiz du chapitre 2", [
        {"question": "Quelle est la bonne chaîne d'inclusions ?",
         "choix": ["$\\mathbb{Q} \\subset \\mathbb{D} \\subset \\mathbb{Z} \\subset \\mathbb{N}$", "$\\mathbb{N} \\subset \\mathbb{Z} \\subset \\mathbb{D} \\subset \\mathbb{Q}$", "$\\mathbb{Z} \\subset \\mathbb{N} \\subset \\mathbb{D} \\subset \\mathbb{Q}$", "$\\mathbb{N} \\subset \\mathbb{D} \\subset \\mathbb{Z} \\subset \\mathbb{Q}$"],
         "bonne": 1,
         "explication": "Chaque ensemble ajoute de nouveaux nombres au précédent, des naturels jusqu'aux rationnels."},
        {"question": "La fraction $\\dfrac{5}{12}$ est-elle décimale ?",
         "choix": ["Oui", "Non, car 12 contient le facteur 3", "Oui, car 12 est pair", "On ne peut pas savoir"],
         "bonne": 1,
         "explication": "Le dénominateur doit ne contenir que des 2 et des 5. Le facteur 3 l'en empêche, et 5/12 = 0,41666…"},
        {"question": "Que vaut $2^{-3}$ ?",
         "choix": ["−8", "−6", "0,125", "6"], "bonne": 2,
         "explication": "Un exposant négatif renvoie au dénominateur : 1/2³ = 1/8 = 0,125. Le résultat reste positif."},
        {"question": "L'écriture scientifique de 0,000 42 est :",
         "choix": ["$4{,}2 \\times 10^{-4}$", "$42 \\times 10^{-5}$", "$4{,}2 \\times 10^{4}$", "$0{,}42 \\times 10^{-3}$"],
         "bonne": 0,
         "explication": "Il faut 1 ≤ a < 10, donc a = 4,2. Les écritures avec 42 ou 0,42 ne respectent pas cette condition."},
        {"question": "Si $2{,}3 \\leqslant x \\leqslant 2{,}4$, alors $-5x$ est encadré par :",
         "choix": ["$-11{,}5$ et $-12$", "$-12$ et $-11{,}5$", "$11{,}5$ et $12$", "$-2{,}3$ et $-2{,}4$"],
         "bonne": 1,
         "explication": "Multiplier par un nombre négatif inverse le sens des inégalités, et la borne de gauche doit rester la plus petite."},
    ]),
])

# ===========================================================================
# Chapitre 3 : le calcul littéral
# ===========================================================================

ecrire(3, [
    texte("Développer avec la distributivité", """
**Développer**, c'est transformer un produit en somme.

La règle de base est la distributivité :

$$a(b + c) = ab + ac \\qquad a(b - c) = ab - ac$$

Pour un produit de deux sommes, on multiplie chaque terme du premier par chaque terme du second :

$$(a + b)(c + d) = ac + ad + bc + bd$$

Quatre produits, toujours, et dans cet ordre si tu veux éviter d'en oublier un.

Attention aux signes. Devant une parenthèse précédée d'un $-$, **tous** les signes intérieurs changent :

$$5 - (2x - 3) = 5 - 2x + 3 = 8 - 2x$$

Précédée d'un $+$, on garde les signes tels quels. C'est la source d'erreur numéro un du chapitre.

**Exercice corrigé**

Développe et réduis $A = 3(2x - 5) - 2(x - 4)$.

*Correction.* On développe chaque produit :

$$3(2x - 5) = 6x - 15$$

$$-2(x - 4) = -2x + 8$$

Remarque le $+8$ : le $-2$ multiplie le $-4$, et moins par moins donne plus.

$$A = 6x - 15 - 2x + 8$$

On regroupe les termes en $x$ d'un côté, les nombres de l'autre :

$$A = (6x - 2x) + (-15 + 8) = 4x - 7$$
"""),

    interactif("Simulation : développer terme à terme", "developper-distributivite",
               "Chaque flèche montre un produit à effectuer. La simulation signale les termes oubliés et les signes mal recopiés."),

    texte("Les identités remarquables", """
Trois développements reviennent si souvent qu'il faut les connaître par cœur :

$$(a + b)^2 = a^2 + 2ab + b^2$$

$$(a - b)^2 = a^2 - 2ab + b^2$$

$$(a + b)(a - b) = a^2 - b^2$$

La première et la deuxième ne diffèrent que par le signe du double produit. La troisième n'a pas de double produit du tout : il se simplifie.

**L'erreur à ne jamais commettre** est d'écrire $(a+b)^2 = a^2 + b^2$. Essaie avec $a = 3$ et $b = 4$ : $(3+4)^2 = 49$, alors que $9 + 16 = 25$. Il manque $2ab = 24$.

Tu peux comprendre la première avec une aire. Un carré de côté $a+b$ se découpe en un carré $a^2$, un carré $b^2$, et deux rectangles de dimensions $a$ et $b$. D'où les deux $ab$.

**Exercice corrigé**

Développe $(3x + 5)^2$ et $(2x - 7)(2x + 7)$.

*Correction.* Pour le premier, on identifie $a = 3x$ et $b = 5$ :

$$(3x+5)^2 = (3x)^2 + 2 \\times 3x \\times 5 + 5^2 = 9x^2 + 30x + 25$$

Attention : $(3x)^2 = 9x^2$, et non $3x^2$. Le carré porte aussi sur le 3.

Pour le second, on reconnaît la troisième identité, avec $a = 2x$ et $b = 7$ :

$$(2x-7)(2x+7) = (2x)^2 - 7^2 = 4x^2 - 49$$
"""),

    interactif("Simulation : les identités remarquables par les aires", "identites-remarquables-aires",
               "Découpe le carré de côté a plus b et compte les morceaux. Le double produit apparaît tout seul."),

    texte("Factoriser", """
**Factoriser**, c'est l'inverse de développer : transformer une somme en produit.

Deux méthodes, et il faut savoir laquelle s'applique.

**Le facteur commun.** On repère ce qui est présent dans chaque terme et on le met en évidence :

$$6x^2 + 9x = 3x(2x + 3)$$

Le facteur commun peut être un nombre, une lettre, ou une parenthèse entière :

$$(x+1)(x-3) + (x+1)(2x) = (x+1)\\big[(x-3) + 2x\\big] = (x+1)(3x-3)$$

**L'identité remarquable lue à l'envers.** Si tu reconnais $a^2 - b^2$, tu écris $(a+b)(a-b)$. Si tu reconnais $a^2 + 2ab + b^2$, tu écris $(a+b)^2$.

Un réflexe utile : vérifie toujours ta factorisation en redéveloppant. Tu dois retomber sur l'expression de départ.

**Exercice corrigé**

Factorise $B = 25x^2 - 16$ et $C = 4x^2 + 12x + 9$.

*Correction.* Pour $B$ : on reconnaît une différence de deux carrés, car $25x^2 = (5x)^2$ et $16 = 4^2$.

$$B = (5x)^2 - 4^2 = (5x + 4)(5x - 4)$$

Vérification : $(5x+4)(5x-4) = 25x^2 - 20x + 20x - 16 = 25x^2 - 16$. C'est juste.

Pour $C$ : on a $4x^2 = (2x)^2$ et $9 = 3^2$. Le double produit devrait valoir $2 \\times 2x \\times 3 = 12x$, et c'est bien ce qu'on lit.

$$C = (2x + 3)^2$$
"""),

    interactif("Simulation : factoriser pas à pas", "factoriser-methode",
               "Choisis d'abord la méthode, facteur commun ou identité, puis construis la factorisation. Le contrôle se fait en redéveloppant."),

    quiz("Quiz du chapitre 3", [
        {"question": "Que vaut $5 - (2x - 3)$ ?",
         "choix": ["$2 - 2x$", "$8 - 2x$", "$5 - 2x - 3$", "$8 + 2x$"],
         "bonne": 1,
         "explication": "Le signe moins devant la parenthèse change tous les signes intérieurs : 5 − 2x + 3 = 8 − 2x."},
        {"question": "Le développement de $(a + b)^2$ est :",
         "choix": ["$a^2 + b^2$", "$a^2 + 2ab + b^2$", "$a^2 - 2ab + b^2$", "$2a + 2b$"],
         "bonne": 1,
         "explication": "Le double produit 2ab ne doit jamais être oublié. Avec a = 3 et b = 4, on a 49 et non 25."},
        {"question": "Que vaut $(3x + 5)^2$ ?",
         "choix": ["$9x^2 + 25$", "$3x^2 + 30x + 25$", "$9x^2 + 30x + 25$", "$9x^2 + 15x + 25$"],
         "bonne": 2,
         "explication": "(3x)² = 9x², le double produit vaut 2 × 3x × 5 = 30x, et 5² = 25."},
        {"question": "La factorisation de $25x^2 - 16$ est :",
         "choix": ["$(5x + 4)(5x - 4)$", "$(5x - 4)^2$", "$(25x - 16)(x + 1)$", "$5x(5x - 16)$"],
         "bonne": 0,
         "explication": "C'est une différence de deux carrés : (5x)² − 4², qui se factorise en (5x + 4)(5x − 4)."},
        {"question": "Comment vérifier une factorisation ?",
         "choix": ["En remplaçant x par 0 seulement", "En redéveloppant pour retrouver l'expression de départ", "En simplifiant par x", "On ne peut pas la vérifier"],
         "bonne": 1,
         "explication": "Redévelopper est le contrôle complet, et il ne coûte que quelques secondes."},
    ]),
])

# ===========================================================================
# Chapitre 4 : équations et inéquations
# ===========================================================================

ecrire(4, [
    texte("Résoudre une équation du premier degré", """
Une équation du premier degré à une inconnue s'écrit, après transformation :

$$ax + b = 0 \\quad \\text{avec } a \\neq 0$$

Sa solution unique est :

$$x = -\\frac{b}{a}$$

En pratique, on procède par étapes. On développe s'il y a des parenthèses. On regroupe les termes en $x$ d'un côté et les nombres de l'autre. On divise par le coefficient de $x$.

Le principe reste celui de la balance : ce qu'on fait d'un côté, on le fait de l'autre.

Et on **vérifie toujours** en remplaçant $x$ par la valeur trouvée dans l'équation de départ.

**Exercice corrigé**

Résous $5(x - 2) = 3x + 4$.

*Correction.* On développe le membre de gauche :

$$5x - 10 = 3x + 4$$

On enlève $3x$ des deux côtés :

$$2x - 10 = 4$$

On ajoute 10 des deux côtés :

$$2x = 14$$

On divise par 2 :

$$x = 7$$

Vérification : à gauche, $5(7-2) = 5 \\times 5 = 25$. À droite, $3 \\times 7 + 4 = 25$. Les deux membres sont égaux, donc $x = 7$ est bien la solution.
"""),

    interactif("Simulation : résoudre pas à pas", "equation-premier-degre-4",
               "Choisis l'opération à faire des deux côtés. La simulation refuse les gestes qui rompent l'égalité."),

    texte("Résoudre une inéquation du premier degré", """
Une inéquation ressemble à une équation, mais avec $<$, $>$, $\\leqslant$ ou $\\geqslant$ à la place du signe égal.

On la résout de la même façon, **avec une règle en plus, et elle est capitale** :

Quand on **multiplie ou divise les deux membres par un nombre négatif**, il faut **inverser le sens** de l'inégalité.

Additionner ou soustraire ne change jamais le sens. Seules la multiplication et la division par un négatif l'inversent.

La solution n'est pas un nombre unique, mais un **ensemble** de nombres. On le représente sur une droite graduée, en hachurant la partie qui ne convient pas.

**Exercice corrigé**

Résous $-3x + 7 \\leqslant 1$, puis représente les solutions.

*Correction.* On enlève 7 des deux côtés :

$$-3x \\leqslant -6$$

On divise par $-3$. Le diviseur est négatif, donc **on inverse le sens** :

$$x \\geqslant 2$$

Les solutions sont tous les nombres supérieurs ou égaux à 2.

Vérification avec une valeur : prenons $x = 5$, qui est dans l'ensemble. $-3 \\times 5 + 7 = -8$, et $-8 \\leqslant 1$. C'est vrai.

Prenons $x = 0$, qui n'y est pas. $-3 \\times 0 + 7 = 7$, et $7 \\leqslant 1$ est faux. Cohérent.
"""),

    interactif("Simulation : l'inégalité qui bascule", "inequation-sens-inverse",
               "Divise par un nombre positif puis par un nombre négatif, et regarde le sens de l'inégalité basculer."),

    texte("Mettre un problème en équation ou en inéquation", """
C'est l'exercice le plus rentable du chapitre. La méthode tient toujours en quatre temps.

**Un.** Nomme l'inconnue avec précision, et donne son unité. « Soit $x$ le nombre de… »

**Deux.** Traduis l'énoncé. Un mot comme « au moins » donne $\\geqslant$, « au plus » donne $\\leqslant$, « dépasse » donne $>$.

**Trois.** Résous.

**Quatre.** Réponds par une phrase, et contrôle que le résultat a un sens. Un nombre d'élèves ne peut être ni négatif, ni décimal.

Ce dernier point compte pour les inéquations : si la solution est $x \\geqslant 7{,}5$ et que $x$ est un nombre entier d'objets, la réponse concrète est $x \\geqslant 8$.

**Exercice corrigé**

Un vendeur de Bafoussam achète un carton de savons 12 000 F. Il veut gagner au moins 3 000 F en revendant les 40 savons. À quel prix minimum doit-il vendre chaque savon ?

*Correction.* Soit $x$ le prix de vente d'un savon, en francs CFA.

La recette totale est $40x$. Le bénéfice est la recette moins l'achat, soit $40x - 12000$. Il doit valoir au moins 3 000 F :

$$40x - 12000 \\geqslant 3000$$

$$40x \\geqslant 15000$$

$$x \\geqslant 375$$

**Il doit vendre chaque savon au moins 375 F CFA.**

Contrôle : à 375 F, la recette vaut $40 \\times 375 = 15\\,000$ F, et le bénéfice $15\\,000 - 12\\,000 = 3\\,000$ F. C'est exactement le minimum voulu.
"""),

    interactif("Simulation : traduire un énoncé", "mise-en-inequation",
               "Repère les mots qui imposent le sens de l'inégalité, puis assemble l'inéquation. Les traductions fausses sont expliquées."),

    quiz("Quiz du chapitre 4", [
        {"question": "La solution de $5(x - 2) = 3x + 4$ est :",
         "choix": ["7", "3", "−7", "2"], "bonne": 0,
         "explication": "5x − 10 = 3x + 4, donc 2x = 14 et x = 7. On vérifie : les deux membres valent 25."},
        {"question": "En divisant les deux membres d'une inéquation par un nombre négatif, il faut :",
         "choix": ["ne rien changer", "inverser le sens de l'inégalité", "changer le signe du résultat", "diviser aussi par le signe"],
         "bonne": 1,
         "explication": "C'est la règle propre aux inéquations, et la source d'erreur la plus fréquente du chapitre."},
        {"question": "La solution de $-3x + 7 \\leqslant 1$ est :",
         "choix": ["$x \\leqslant 2$", "$x \\geqslant 2$", "$x \\leqslant -2$", "$x \\geqslant -2$"],
         "bonne": 1,
         "explication": "−3x ≤ −6, et la division par −3 inverse le sens : x ≥ 2."},
        {"question": "Dans un énoncé, l'expression « au moins » se traduit par :",
         "choix": ["$<$", "$>$", "$\\geqslant$", "$\\leqslant$"],
         "bonne": 2,
         "explication": "« Au moins 3 000 F » signifie 3 000 F ou plus, donc supérieur ou égal."},
        {"question": "Une inéquation a pour solution $x \\geqslant 7{,}5$, et x est un nombre entier d'objets. La réponse concrète est :",
         "choix": ["$x \\geqslant 7{,}5$", "$x \\geqslant 7$", "$x \\geqslant 8$", "il n'y a pas de solution"],
         "bonne": 2,
         "explication": "7 ne convient pas car 7 < 7,5. Le premier entier qui convient est 8, et le contexte impose de le dire."},
    ]),
])
