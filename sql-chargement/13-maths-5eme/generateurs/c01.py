# -*- coding: utf-8 -*-
"""Module 5 — chapitres 1 à 4 : arithmétique, fractions, relatifs, calcul littéral."""
from build5 import texte, figure, interactif, quiz, ecrire

# ===========================================================================
# Chapitre 1 — L'arithmétique
# ===========================================================================

ecrire(1, [
    texte("La division euclidienne", """
Quand tu partages 47 mangues entre 6 vendeuses du marché de Mokolo, chacune en reçoit 7 et il en reste 5. Tu viens de faire une division euclidienne.

Pour deux entiers naturels $a$ et $b$ avec $b \\neq 0$, il existe un seul couple d'entiers $(q ; r)$ tel que :

$$a = b \\times q + r \\quad \\text{avec} \\quad 0 \\leqslant r < b$$

On appelle $a$ le dividende, $b$ le diviseur, $q$ le quotient et $r$ le reste.

Retiens bien la condition $r < b$ : c'est elle qui rend le couple unique. Si tu trouves un reste plus grand que le diviseur, c'est que tu n'as pas poussé le partage assez loin.

Quand le reste vaut 0, on dit que $a$ est divisible par $b$, ou que $b$ est un diviseur de $a$, ou encore que $a$ est un multiple de $b$. Ces trois phrases disent la même chose.

**Exercice corrigé**

Pose la division euclidienne de 253 par 7, puis écris l'égalité qui la résume.

*Correction.* On cherche combien de fois 7 tient dans 253. $7 \\times 30 = 210$, $7 \\times 36 = 252$. On ne peut pas aller jusqu'à 37, car $7 \\times 37 = 259 > 253$. Donc $q = 36$ et $r = 253 - 252 = 1$.

$$253 = 7 \\times 36 + 1 \\quad \\text{avec} \\quad 0 \\leqslant 1 < 7$$

Vérifie toujours deux choses : l'égalité est juste, et le reste est bien plus petit que le diviseur. Ici $1 < 7$, c'est bon.
"""),

    interactif("Simulation : poser la division", "division-euclidienne-pas-a-pas",
               "Choisis un dividende et un diviseur, puis descends les chiffres un à un. Surveille le reste : il doit toujours rester plus petit que le diviseur."),

    texte("Les puissances d'un nombre", """
Écrire $2 \\times 2 \\times 2 \\times 2 \\times 2$ est long. On écrit $2^5$, et on lit « deux puissance cinq ».

Pour un entier $n$ non nul :

$$a^n = \\underbrace{a \\times a \\times \\dots \\times a}_{n \\text{ facteurs}}$$

Le nombre $a$ s'appelle la base, et $n$ l'exposant. Par convention, $a^1 = a$, et $a^0 = 1$ pour tout $a \\neq 0$.

Deux règles te serviront tout le temps :

$$a^n \\times a^m = a^{n+m} \\qquad \\text{et} \\qquad (a \\times b)^n = a^n \\times b^n$$

La première se comprend en comptant les facteurs : $2^3 \\times 2^4$, c'est trois 2 suivis de quatre 2, donc sept 2 en tout.

Attention à ne pas confondre $a^n$ et $a \\times n$. $3^4 = 81$, alors que $3 \\times 4 = 12$. L'erreur est fréquente et coûte cher.

**Exercice corrigé**

Calcule $5^3$, puis écris $5^2 \\times 5^4$ sous la forme d'une seule puissance.

*Correction.* $5^3 = 5 \\times 5 \\times 5 = 125$.

Pour le produit, on additionne les exposants : $5^2 \\times 5^4 = 5^{2+4} = 5^6$. Et si tu veux vérifier, $5^6 = 15\\,625$, qui est bien $25 \\times 625$.
"""),

    interactif("Simulation : la machine à puissances", "puissances-machine",
               "Règle la base et l'exposant, puis vérifie la règle des produits. Essaie aussi de comparer $a^n$ et $a \\times n$ : l'écart grandit vite."),

    texte("Les nombres premiers", """
Un nombre premier est un entier naturel qui a exactement deux diviseurs distincts : 1 et lui-même.

Les premiers de la liste sont 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37...

Deux remarques que les examinateurs adorent :

Le nombre 1 n'est **pas** premier. Il n'a qu'un seul diviseur, lui-même, et la définition en demande deux.

Le nombre 2 est premier, et c'est le seul nombre premier pair. Tous les autres nombres pairs se divisent par 2, ce qui leur donne un troisième diviseur.

Pour savoir si un nombre est premier, tu l'essaies avec les diviseurs premiers successifs — 2, 3, 5, 7, 11... — et tu peux t'arrêter dès que le carré du diviseur dépasse le nombre.

**Exercice corrigé**

Le nombre 91 est-il premier ?

*Correction.* Il n'est pas pair, donc 2 ne convient pas. La somme de ses chiffres est $9 + 1 = 10$, qui n'est pas multiple de 3. Il ne finit ni par 0 ni par 5, donc 5 ne convient pas. On essaie 7 : $91 = 7 \\times 13$.

Donc 91 **n'est pas premier** : il a quatre diviseurs, 1, 7, 13 et 91. C'est un piège classique, parce que 91 ressemble à un nombre premier.
"""),

    interactif("Simulation : le crible des nombres premiers", "crible-eratosthene",
               "Barre les multiples de 2, puis de 3, puis de 5, puis de 7. Ce qui reste debout dans la grille, ce sont les nombres premiers."),

    texte("Décomposer en produit de facteurs premiers", """
Tout entier naturel plus grand que 1 s'écrit d'une seule façon comme un produit de nombres premiers. C'est sa carte d'identité.

La méthode est mécanique : tu divises par le plus petit nombre premier possible, puis tu recommences avec le quotient, jusqu'à tomber sur 1.

Prenons 180. On divise par 2, puis encore par 2, puis par 3, puis par 3, puis par 5 :

$$180 = 2 \\times 2 \\times 3 \\times 3 \\times 5 = 2^2 \\times 3^2 \\times 5$$

Dispose tes calculs en deux colonnes : le nombre à gauche, le diviseur premier à droite. Tu ne te perdras pas.

**Exercice corrigé**

Décompose 504 en produit de facteurs premiers.

*Correction.* $504 \\div 2 = 252$, $252 \\div 2 = 126$, $126 \\div 2 = 63$. On ne peut plus diviser par 2, car 63 est impair. $63 \\div 3 = 21$, $21 \\div 3 = 7$, et 7 est premier.

$$504 = 2^3 \\times 3^2 \\times 7$$

Vérification : $8 \\times 9 = 72$, et $72 \\times 7 = 504$. C'est juste.
"""),

    interactif("Simulation : l'arbre des facteurs", "decomposition-facteurs-premiers",
               "Divise par le plus petit facteur premier à chaque étape, et regarde l'arbre se construire jusqu'à ce qu'il ne reste que des nombres premiers."),

    texte("Le PGDC et le PPMC", """
Le **PGDC** de deux entiers est le Plus Grand Diviseur Commun : le plus grand nombre qui divise les deux à la fois.

Le **PPMC** est le Plus Petit Multiple Commun non nul : le plus petit nombre qui est multiple des deux à la fois.

Pour les trouver, tu peux lister. Prenons 18 et 24.

Diviseurs de 18 : 1, 2, 3, 6, 9, 18. Diviseurs de 24 : 1, 2, 3, 4, 6, 8, 12, 24. Les communs sont 1, 2, 3 et 6. Donc $\\text{PGDC}(18 ; 24) = 6$.

Multiples de 18 : 18, 36, 54, 72... Multiples de 24 : 24, 48, 72... Le premier commun est 72. Donc $\\text{PPMC}(18 ; 24) = 72$.

Ces deux nombres servent tout le temps : le PGDC pour simplifier une fraction d'un seul coup, le PPMC pour réduire deux fractions au même dénominateur sans gonfler les nombres.

**Exercice corrigé**

Un commerçant de Douala veut ranger 48 savons et 36 boîtes d'allumettes dans des cartons identiques, sans mélanger et sans qu'il reste rien. Quel est le plus grand nombre de cartons possible, et que contient chaque carton ?

*Correction.* Le nombre de cartons doit diviser 48 et diviser 36 : c'est un diviseur commun. On en veut le plus grand, donc le PGDC.

Diviseurs communs de 48 et 36 : 1, 2, 3, 4, 6, 12. Donc $\\text{PGDC}(48 ; 36) = 12$.

Il peut faire **12 cartons**, contenant chacun $48 \\div 12 = 4$ savons et $36 \\div 12 = 3$ boîtes d'allumettes.
"""),

    interactif("Simulation : diviseurs et multiples communs", "pgdc-ppmc",
               "Choisis deux nombres et regarde leurs listes de diviseurs et de multiples se colorer. Le PGDC et le PPMC apparaissent là où les deux listes se rencontrent."),

    texte("Les critères de divisibilité par 4 et par 25", """
En 6ème tu as appris les critères par 2, 3, 5, 9 et 10. En 5ème, deux s'ajoutent.

**Par 4** : un nombre est divisible par 4 lorsque le nombre formé par ses **deux derniers chiffres** l'est.

Par exemple 316 : les deux derniers chiffres forment 16, et $16 = 4 \\times 4$. Donc 316 est divisible par 4. En effet $316 = 4 \\times 79$.

**Par 25** : un nombre est divisible par 25 lorsqu'il se termine par 00, 25, 50 ou 75.

Par exemple 1 375 se termine par 75, donc il est divisible par 25. En effet $1375 = 25 \\times 55$.

Pourquoi deux chiffres suffisent-ils ? Parce que 100 est divisible par 4 et par 25. Tout ce qui est devant les deux derniers chiffres est un paquet de centaines, donc déjà divisible par 4 et par 25. Seul le reste compte.

**Exercice corrigé**

Parmi 2 348, 5 150 et 9 018, lesquels sont divisibles par 4 ? par 25 ?

*Correction.* Pour 2 348 : les deux derniers chiffres forment 48, et $48 = 4 \\times 12$, donc **divisible par 4**. Il ne finit pas par 00, 25, 50 ou 75, donc pas par 25.

Pour 5 150 : 50 n'est pas divisible par 4, donc non. Mais il se termine par 50, donc **divisible par 25**.

Pour 9 018 : 18 n'est pas divisible par 4, et la fin n'est pas dans la liste du 25. Il n'est divisible ni par l'un ni par l'autre. Il est seulement pair.
"""),

    interactif("Simulation : les critères du 4 et du 25", "criteres-4-et-25",
               "Fais défiler les chiffres du nombre et regarde les deux derniers s'éclairer. Devine avant d'afficher la réponse."),

    quiz("Quiz du chapitre 1", [
        {"question": "Dans la division euclidienne de 253 par 7, quel est le reste ?",
         "choix": ["1", "3", "6", "0"], "bonne": 0,
         "explication": "253 = 7 × 36 + 1. Le reste vaut 1, et il est bien plus petit que 7."},
        {"question": "Que vaut $3^4$ ?",
         "choix": ["12", "64", "81", "27"], "bonne": 2,
         "explication": "3 × 3 × 3 × 3 = 81. Le piège est de calculer 3 × 4 = 12."},
        {"question": "Lequel de ces nombres est premier ?",
         "choix": ["1", "91", "51", "29"], "bonne": 3,
         "explication": "29 n'a que 1 et 29 comme diviseurs. 1 n'est pas premier, 91 = 7 × 13, et 51 = 3 × 17."},
        {"question": "Quelle est la décomposition de 180 en facteurs premiers ?",
         "choix": ["$2^2 \\times 3^2 \\times 5$", "$2 \\times 90$", "$3 \\times 60$", "$2^3 \\times 3 \\times 5$"],
         "bonne": 0,
         "explication": "180 = 4 × 9 × 5 = 2² × 3² × 5. Les autres propositions contiennent des nombres qui ne sont pas premiers, ou ne redonnent pas 180."},
        {"question": "Quel est le PGDC de 48 et 36 ?",
         "choix": ["6", "12", "144", "4"], "bonne": 1,
         "explication": "Les diviseurs communs sont 1, 2, 3, 4, 6 et 12. Le plus grand est 12. 144 serait le PPMC."},
        {"question": "Le nombre 1 375 est-il divisible par 25 ?",
         "choix": ["Oui, il se termine par 75", "Non, il est impair", "Oui, car 1 + 3 + 7 + 5 = 16", "Non, il ne se termine pas par 00"],
         "bonne": 0,
         "explication": "Un nombre est divisible par 25 s'il se termine par 00, 25, 50 ou 75. Ici 75 convient : 1 375 = 25 × 55. Être impair n'empêche rien, et la somme des chiffres ne sert pas pour 25."},
    ]),
])

# ===========================================================================
# Chapitre 2 — Les fractions
# ===========================================================================

ecrire(2, [
    texte("Simplifier une fraction jusqu'à l'irréductible", """
Une fraction est **irréductible** quand son numérateur et son dénominateur n'ont plus aucun diviseur commun autre que 1. Autrement dit, quand leur PGDC vaut 1.

Simplifier, c'est diviser le haut et le bas par un même nombre. La valeur de la fraction ne change pas, seule son écriture change.

$$\\frac{36}{48} = \\frac{36 \\div 12}{48 \\div 12} = \\frac{3}{4}$$

Tu peux simplifier petit à petit, ou d'un seul coup en divisant par le PGDC. Diviser par le PGDC va plus vite et tombe directement sur l'irréductible.

Une fraction irréductible est la bonne façon de présenter un résultat. Dans un devoir, une fraction non simplifiée fait perdre des points même quand le calcul est juste.

**Exercice corrigé**

Rends la fraction $\\dfrac{84}{126}$ irréductible.

*Correction.* Décomposons : $84 = 2^2 \\times 3 \\times 7$ et $126 = 2 \\times 3^2 \\times 7$. Les facteurs communs sont $2$, $3$ et $7$, donc le PGDC vaut $2 \\times 3 \\times 7 = 42$.

$$\\frac{84}{126} = \\frac{84 \\div 42}{126 \\div 42} = \\frac{2}{3}$$

Vérifie : 2 et 3 n'ont que 1 comme diviseur commun. C'est bien irréductible.
"""),

    interactif("Simulation : simplifier une fraction", "fraction-irreductible-5",
               "Divise le haut et le bas par un diviseur commun, autant de fois qu'il le faut. Le voyant passe au vert quand la fraction est irréductible."),

    texte("Comparer et encadrer des fractions", """
Pour comparer deux fractions, le plus sûr est de les ramener au même dénominateur. On prend le PPMC des deux dénominateurs.

Comparons $\\dfrac{5}{6}$ et $\\dfrac{7}{9}$. Le PPMC de 6 et 9 est 18.

$$\\frac{5}{6} = \\frac{15}{18} \\qquad \\text{et} \\qquad \\frac{7}{9} = \\frac{14}{18}$$

Comme $15 > 14$, on conclut que $\\dfrac{5}{6} > \\dfrac{7}{9}$.

**Encadrer** une fraction, c'est la coincer entre deux décimaux consécutifs. On pose la division décimale et on s'arrête à l'ordre demandé.

Pour $\\dfrac{17}{7}$, la division donne $2{,}428\\ldots$ Donc :

à l'unité près : $2 < \\dfrac{17}{7} < 3$ ; au dixième près : $2{,}4 < \\dfrac{17}{7} < 2{,}5$ ; au centième près : $2{,}42 < \\dfrac{17}{7} < 2{,}43$.

**Exercice corrigé**

Range dans l'ordre croissant : $\\dfrac{3}{4}$, $\\dfrac{5}{8}$ et $\\dfrac{2}{3}$.

*Correction.* Le PPMC de 4, 8 et 3 est 24.

$$\\frac{3}{4} = \\frac{18}{24} \\qquad \\frac{5}{8} = \\frac{15}{24} \\qquad \\frac{2}{3} = \\frac{16}{24}$$

On compare les numérateurs : $15 < 16 < 18$. Donc :

$$\\frac{5}{8} < \\frac{2}{3} < \\frac{3}{4}$$
"""),

    interactif("Simulation : au même dénominateur", "fractions-meme-denominateur",
               "Choisis deux fractions et laisse la simulation chercher le PPMC des dénominateurs. Les deux barres deviennent comparables case par case."),

    texte("Additionner et soustraire des fractions", """
On n'additionne que des parts de même taille. Il faut donc d'abord le même dénominateur.

$$\\frac{2}{5} + \\frac{1}{3} = \\frac{6}{15} + \\frac{5}{15} = \\frac{11}{15}$$

On additionne les numérateurs, on garde le dénominateur. **Jamais** on n'additionne les dénominateurs : le dénominateur est le nom de la part, pas une quantité.

La soustraction suit exactement la même règle :

$$\\frac{5}{6} - \\frac{1}{4} = \\frac{10}{12} - \\frac{3}{12} = \\frac{7}{12}$$

Et on termine toujours en simplifiant si c'est possible.

**Exercice corrigé**

Un élève de Bafoussam a dépensé $\\dfrac{1}{4}$ de son argent de poche en cahiers, puis $\\dfrac{2}{5}$ en nourriture. Quelle fraction de son argent lui reste-t-il ?

*Correction.* Il a dépensé $\\dfrac{1}{4} + \\dfrac{2}{5}$. Le PPMC de 4 et 5 est 20.

$$\\frac{1}{4} + \\frac{2}{5} = \\frac{5}{20} + \\frac{8}{20} = \\frac{13}{20}$$

Il lui reste donc $1 - \\dfrac{13}{20} = \\dfrac{20}{20} - \\dfrac{13}{20} = \\dfrac{7}{20}$ de son argent.
"""),

    interactif("Simulation : additionner deux fractions", "fractions-somme-difference",
               "Additionne ou soustrais deux fractions. Essaie d'abord sans réduire : la simulation te montre pourquoi les parts ne s'empilent pas."),

    texte("Multiplier et diviser des fractions", """
La multiplication est la plus simple des quatre opérations sur les fractions : pas besoin de même dénominateur.

$$\\frac{a}{b} \\times \\frac{c}{d} = \\frac{a \\times c}{b \\times d}$$

Par exemple $\\dfrac{2}{3} \\times \\dfrac{5}{7} = \\dfrac{10}{21}$.

Astuce : simplifie **avant** de multiplier, en croix si besoin. $\\dfrac{4}{9} \\times \\dfrac{3}{8}$ : le 4 et le 8 se simplifient par 4, le 3 et le 9 par 3. Il reste $\\dfrac{1}{3} \\times \\dfrac{1}{2} = \\dfrac{1}{6}$. Beaucoup plus court que de calculer $\\dfrac{12}{72}$.

Pour diviser, on multiplie par l'inverse :

$$\\frac{a}{b} \\div \\frac{c}{d} = \\frac{a}{b} \\times \\frac{d}{c}$$

**Exercice corrigé**

Calcule $\\dfrac{3}{4} \\div \\dfrac{9}{8}$ et donne le résultat sous forme irréductible.

*Correction.* On multiplie par l'inverse :

$$\\frac{3}{4} \\div \\frac{9}{8} = \\frac{3}{4} \\times \\frac{8}{9}$$

Simplifions avant de multiplier : 3 et 9 se simplifient par 3, 4 et 8 se simplifient par 4.

$$= \\frac{1}{1} \\times \\frac{2}{3} = \\frac{2}{3}$$
"""),

    interactif("Simulation : les quatre opérations sur les fractions", "fractions-quatre-operations",
               "Choisis l'opération et les deux fractions. La simulation montre l'étape qui change selon l'opération, et simplifie le résultat."),

    quiz("Quiz du chapitre 2", [
        {"question": "La fraction $\\dfrac{84}{126}$ rendue irréductible donne :",
         "choix": ["$\\dfrac{2}{3}$", "$\\dfrac{4}{6}$", "$\\dfrac{42}{63}$", "$\\dfrac{12}{18}$"],
         "bonne": 0,
         "explication": "Le PGDC de 84 et 126 est 42, et 84 ÷ 42 = 2, 126 ÷ 42 = 3. Les trois autres écritures valent la même chose mais se simplifient encore."},
        {"question": "Quelle est la plus grande de ces fractions ?",
         "choix": ["$\\dfrac{5}{8}$", "$\\dfrac{2}{3}$", "$\\dfrac{3}{4}$", "$\\dfrac{7}{12}$"],
         "bonne": 2,
         "explication": "Au dénominateur commun 24 : 15/24, 16/24, 18/24 et 14/24. La plus grande est 18/24, soit 3/4."},
        {"question": "Combien vaut $\\dfrac{2}{5} + \\dfrac{1}{3}$ ?",
         "choix": ["$\\dfrac{3}{8}$", "$\\dfrac{11}{15}$", "$\\dfrac{2}{15}$", "$\\dfrac{3}{15}$"],
         "bonne": 1,
         "explication": "Au dénominateur 15 : 6/15 + 5/15 = 11/15. La réponse 3/8 vient de l'erreur classique qui additionne aussi les dénominateurs."},
        {"question": "Pour diviser par une fraction, on multiplie par :",
         "choix": ["son opposé", "son inverse", "son carré", "sa moitié"],
         "bonne": 1,
         "explication": "Diviser par c/d revient à multiplier par d/c, l'inverse. L'opposé, c'est pour l'addition des relatifs."},
        {"question": "Un encadrement de $\\dfrac{17}{7}$ au dixième près est :",
         "choix": ["$2 < \\dfrac{17}{7} < 3$", "$2{,}4 < \\dfrac{17}{7} < 2{,}5$", "$2{,}42 < \\dfrac{17}{7} < 2{,}43$", "$2{,}3 < \\dfrac{17}{7} < 2{,}4$"],
         "bonne": 1,
         "explication": "17 ÷ 7 = 2,428… Au dixième près, il est coincé entre 2,4 et 2,5. Le premier encadrement est à l'unité, le troisième au centième."},
    ]),
])

# ===========================================================================
# Chapitre 3 — Les nombres décimaux relatifs
# ===========================================================================

ecrire(3, [
    texte("Comparer et ranger des relatifs", """
Un nombre relatif porte un signe : $+$ ou $-$. On écrit souvent le $+$ sans le marquer.

Sur une droite graduée, ranger des relatifs est facile : **le plus petit est toujours le plus à gauche**.

Deux conséquences à ne jamais oublier :

Tout nombre négatif est plus petit que tout nombre positif. Donc $-100 < 0{,}5$, même si 100 « paraît » plus grand.

Entre deux négatifs, c'est celui qui a la **plus petite distance à zéro** qui est le plus grand. Donc $-3 > -8$, parce que $-3$ est plus près de zéro.

La **distance à zéro** d'un nombre est sa valeur sans le signe. Celle de $-7{,}2$ est $7{,}2$, celle de $+7{,}2$ aussi.

L'**opposé** d'un nombre $x$ est noté $-x$ : c'est le nombre situé à la même distance de zéro, de l'autre côté. Et $x + (-x) = 0$.

**Exercice corrigé**

Range dans l'ordre croissant : $-2{,}5$ ; $3$ ; $-7$ ; $0$ ; $-2{,}05$.

*Correction.* Les négatifs d'abord, du plus éloigné de zéro au plus proche : $-7$, puis $-2{,}5$, puis $-2{,}05$. Attention ici : $2{,}5 > 2{,}05$, donc $-2{,}5 < -2{,}05$. Ensuite 0, puis 3.

$$-7 < -2{,}5 < -2{,}05 < 0 < 3$$
"""),

    interactif("Simulation : ranger des relatifs", "ranger-relatifs-5",
               "Place les nombres sur la droite graduée, puis range-les. Le classement se vérifie tout seul sur la droite."),

    texte("Additionner et soustraire des relatifs", """
**Addition.** Deux cas seulement.

Si les deux nombres ont le **même signe** : on garde le signe et on additionne les distances à zéro. $(-4) + (-6) = -10$.

S'ils sont de **signes contraires** : on prend le signe du plus éloigné de zéro et on soustrait les distances. $(-9) + (+4) = -5$, car 9 l'emporte sur 4 et 9 porte le signe moins.

**Soustraction.** C'est là que tout se joue : soustraire un nombre revient à **additionner son opposé**.

$$a - b = a + (-b)$$

Donc $5 - (-3) = 5 + 3 = 8$. Et $-2 - (+7) = -2 + (-7) = -9$.

Transforme systématiquement toute soustraction en addition avant de calculer. Tu n'auras plus qu'une règle à appliquer au lieu de deux.

**Exercice corrigé**

Calcule $A = -8{,}5 - (-3) + (-2{,}5)$.

*Correction.* On transforme la soustraction : $-(-3)$ devient $+3$.

$$A = -8{,}5 + 3 + (-2{,}5)$$

On additionne de gauche à droite. $-8{,}5 + 3$ : signes contraires, 8,5 l'emporte, donc $-5{,}5$. Puis $-5{,}5 + (-2{,}5)$ : même signe, on additionne les distances, $-8$.

$$A = -8$$
"""),

    interactif("Simulation : la somme des relatifs", "somme-relatifs-flechee",
               "Chaque nombre devient une flèche sur la droite graduée. Les flèches s'enchaînent, et le point d'arrivée est le résultat."),

    texte("Multiplier et diviser des relatifs", """
Pour le produit et le quotient, une seule règle, la **règle des signes** :

Deux nombres de **même signe** donnent un résultat **positif**. Deux nombres de **signes contraires** donnent un résultat **négatif**.

$$(-4) \\times (-3) = +12 \\qquad (-4) \\times (+3) = -12$$

Cette règle vaut aussi pour la division : $(-20) \\div (-4) = +5$ et $(-20) \\div (+4) = -5$.

Quand il y a plusieurs facteurs, compte simplement les signes moins. Un nombre **pair** de moins donne un résultat positif ; un nombre **impair** donne un résultat négatif.

Cela explique la règle des puissances : $a^n$ est positif si $a > 0$, ou si $n$ est pair. Il est négatif seulement si $a < 0$ **et** $n$ impair. Par exemple $(-2)^4 = +16$ mais $(-2)^3 = -8$.

**Exercice corrigé**

Calcule $B = (-2) \\times (+5) \\times (-3) \\times (-1)$, puis $(-3)^4$.

*Correction.* Comptons les signes moins dans $B$ : il y en a trois, donc un nombre impair, donc le résultat sera négatif. Les distances à zéro donnent $2 \\times 5 \\times 3 \\times 1 = 30$.

$$B = -30$$

Pour $(-3)^4$ : l'exposant 4 est pair, donc le résultat est positif. $3^4 = 81$, donc $(-3)^4 = +81$.

Attention à ne pas confondre $(-3)^4 = 81$ et $-3^4 = -81$ : dans le second, seul le 3 est élevé à la puissance.
"""),

    interactif("Simulation : la règle des signes", "regle-des-signes",
               "Pose une multiplication ou une division, choisis les signes, et prévois le signe du résultat avant de le dévoiler."),

    quiz("Quiz du chapitre 3", [
        {"question": "Quel est le plus petit de ces nombres ?",
         "choix": ["$-2{,}05$", "$-2{,}5$", "$0$", "$-1{,}9$"],
         "bonne": 1,
         "explication": "Entre deux négatifs, le plus petit est celui qui est le plus loin de zéro. 2,5 > 2,05 > 1,9, donc −2,5 est le plus petit."},
        {"question": "Combien vaut $5 - (-3)$ ?",
         "choix": ["2", "8", "−8", "−2"], "bonne": 1,
         "explication": "Soustraire −3 revient à ajouter 3 : 5 + 3 = 8. Le double signe moins devient un plus."},
        {"question": "Combien vaut $(-4) \\times (-3)$ ?",
         "choix": ["−12", "+12", "−7", "+7"], "bonne": 1,
         "explication": "Deux nombres de même signe donnent un produit positif : +12. La réponse −7 confondrait produit et somme."},
        {"question": "Le produit $(-2) \\times (+5) \\times (-3) \\times (-1)$ est :",
         "choix": ["positif, car il y a des parenthèses", "négatif, car il y a trois signes moins", "nul", "positif, car il y a quatre facteurs"],
         "bonne": 1,
         "explication": "Trois signes moins, c'est un nombre impair : le résultat est négatif. Il vaut −30."},
        {"question": "Que vaut $(-3)^4$ ?",
         "choix": ["−81", "+81", "−12", "+12"], "bonne": 1,
         "explication": "L'exposant 4 est pair, donc le résultat est positif : +81. Attention, −3⁴ sans parenthèses vaudrait −81."},
    ]),
])

# ===========================================================================
# Chapitre 4 — Le calcul littéral et les équations
# ===========================================================================

ecrire(4, [
    texte("Calculer la valeur d'une expression littérale", """
Une expression littérale est un calcul où des lettres remplacent des nombres. En 5ème, tu peux rencontrer jusqu'à trois lettres, par exemple $2a + b - c$.

Calculer sa **valeur numérique**, c'est remplacer chaque lettre par le nombre donné, puis effectuer le calcul en respectant les priorités.

Deux conventions d'écriture à maîtriser :

Le signe $\\times$ se sous-entend devant une lettre ou une parenthèse : $2a$ veut dire $2 \\times a$, et $3(x+1)$ veut dire $3 \\times (x+1)$. Mais il ne se sous-entend **jamais** entre deux nombres : $2 \\times 5$ ne s'écrit pas $25$.

Quand tu remplaces, **remets les parenthèses** autour des nombres négatifs. Si $a = -3$, alors $2a$ s'écrit $2 \\times (-3)$, et non $2-3$.

**Exercice corrigé**

Calcule $E = 2a + b - c$ pour $a = -3$, $b = 7$ et $c = -2$.

*Correction.* On remplace, avec les parenthèses :

$$E = 2 \\times (-3) + 7 - (-2)$$

On fait d'abord la multiplication : $2 \\times (-3) = -6$.

$$E = -6 + 7 - (-2) = -6 + 7 + 2 = 3$$

$$E = 3$$
"""),

    interactif("Simulation : la valeur numérique", "valeur-numerique-3-lettres",
               "Règle $a$, $b$ et $c$, y compris sur des valeurs négatives, et regarde la substitution se faire terme à terme avant le calcul."),

    texte("Résoudre une équation du premier degré", """
Une équation est une égalité où une lettre, appelée l'inconnue, remplace un nombre qu'on cherche. **Résoudre**, c'est trouver la ou les valeurs qui rendent l'égalité vraie.

Deux formes à connaître par cœur.

$$a + x = b \\iff x = b - a$$

$$a \\times x = b \\iff x = \\frac{b}{a} \\quad (a \\neq 0)$$

L'idée est toujours la même : on fait l'opération **inverse** de celle qui gêne. Ce qui s'ajoute d'un côté se soustrait de l'autre ; ce qui multiplie d'un côté divise de l'autre.

Et on termine **toujours** par une vérification : on remplace $x$ par la valeur trouvée dans l'équation de départ, et on contrôle que les deux membres sont égaux.

**Exercice corrigé**

Résous $5 + x = 12$, puis $4x = 30$.

*Correction.* Première équation : $x = 12 - 5 = 7$.

Vérification : $5 + 7 = 12$. C'est juste, donc $x = 7$.

Seconde équation : $x = \\dfrac{30}{4} = \\dfrac{15}{2} = 7{,}5$.

Vérification : $4 \\times 7{,}5 = 30$. C'est juste, donc $x = 7{,}5$.

Remarque : la solution n'est pas toujours un entier. Ne force pas un résultat « rond ».
"""),

    interactif("Simulation : la balance des équations", "balance-equation-5",
               "L'équation est une balance en équilibre. Enlève ou ajoute la même chose des deux côtés jusqu'à isoler $x$, sans jamais pencher la balance."),

    texte("Mettre un problème en équation", """
C'est l'exercice le plus rentable du chapitre, et celui qui tombe le plus souvent.

La méthode tient en quatre temps.

**Un.** Choisis l'inconnue et nomme-la clairement : « Soit $x$ le nombre de… ». Précise toujours de quoi il s'agit, avec son unité.

**Deux.** Traduis l'énoncé phrase par phrase en une égalité.

**Trois.** Résous l'équation.

**Quatre.** Réponds à la question posée par une phrase, et vérifie que le résultat a un sens. Un nombre de personnes ne peut pas être négatif ni décimal.

**Exercice corrigé**

Au marché de Yaoundé, Awa achète 5 cahiers identiques et une règle à 300 F. Elle paie 2 550 F en tout. Quel est le prix d'un cahier ?

*Correction.* Soit $x$ le prix d'un cahier, en francs CFA.

Les 5 cahiers coûtent $5x$, la règle coûte 300 F, et le total vaut 2 550 F :

$$5x + 300 = 2550$$

On enlève 300 des deux côtés :

$$5x = 2550 - 300 = 2250$$

On divise par 5 :

$$x = \\frac{2250}{5} = 450$$

Vérification : $5 \\times 450 + 300 = 2250 + 300 = 2550$. C'est bien le total payé.

**Un cahier coûte 450 F CFA.**
"""),

    interactif("Simulation : de l'énoncé à l'équation", "mise-en-equation",
               "Lis le problème, choisis l'inconnue, puis assemble l'équation morceau par morceau. La simulation refuse les traductions qui ne collent pas à l'énoncé."),

    quiz("Quiz du chapitre 4", [
        {"question": "Pour $a = -3$, que vaut $2a$ ?",
         "choix": ["−6", "−1", "6", "−23"], "bonne": 0,
         "explication": "2a signifie 2 × a, donc 2 × (−3) = −6. La réponse −1 vient de l'erreur qui lit « 2 − 3 »."},
        {"question": "La solution de $5 + x = 12$ est :",
         "choix": ["17", "7", "−7", "2,4"], "bonne": 1,
         "explication": "On enlève 5 des deux côtés : x = 12 − 5 = 7. La réponse 17 vient d'une addition au lieu d'une soustraction."},
        {"question": "La solution de $4x = 30$ est :",
         "choix": ["26", "120", "7,5", "34"], "bonne": 2,
         "explication": "x = 30 ÷ 4 = 7,5. Une solution n'est pas toujours entière, et il ne faut pas l'arrondir."},
        {"question": "Awa achète 5 cahiers et une règle à 300 F, et paie 2 550 F. Quelle équation traduit la situation ?",
         "choix": ["$5x + 300 = 2550$", "$5x - 300 = 2550$", "$x + 300 = 2550$", "$5(x + 300) = 2550$"],
         "bonne": 0,
         "explication": "Les cinq cahiers coûtent 5x, auxquels s'ajoute la règle à 300 F. La dernière proposition ferait payer la règle cinq fois."},
        {"question": "Après avoir résolu une équation, que faut-il toujours faire ?",
         "choix": ["Arrondir le résultat", "Vérifier en remplaçant l'inconnue dans l'équation de départ", "Changer le signe", "Simplifier par l'inconnue"],
         "bonne": 1,
         "explication": "La vérification est la seule façon d'attraper une erreur de calcul, et elle ne coûte que quelques secondes."},
    ]),
])
