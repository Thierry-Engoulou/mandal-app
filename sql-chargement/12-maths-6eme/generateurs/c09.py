# -*- coding: utf-8 -*-
"""Mathématiques 6ème — chapitres 9 et 10."""
from build6 import texte, figure, interactif, quiz, ecrire

SVG_RELATIFS = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 300" width="580" height="300">
<rect width="580" height="300" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La droite graduée : tout se lit dessus</text>

<line x1="40" y1="80" x2="545" y2="80" stroke="#334155" stroke-width="2"/>
<polygon points="545,80 535,76 535,84" fill="#334155"/>
<g stroke="#334155" stroke-width="1.2">
<line x1="60" y1="74" x2="60" y2="86"/><line x1="120" y1="74" x2="120" y2="86"/>
<line x1="180" y1="74" x2="180" y2="86"/><line x1="240" y1="74" x2="240" y2="86"/>
<line x1="300" y1="70" x2="300" y2="90"/><line x1="360" y1="74" x2="360" y2="86"/>
<line x1="420" y1="74" x2="420" y2="86"/><line x1="480" y1="74" x2="480" y2="86"/>
</g>
<g font-size="10" text-anchor="middle" fill="#334155">
<text x="60" y="104">−4</text><text x="120" y="104">−3</text><text x="180" y="104">−2</text>
<text x="240" y="104">−1</text><text x="300" y="104" font-weight="700">0</text><text x="360" y="104">+1</text>
<text x="420" y="104">+2</text><text x="480" y="104">+3</text>
</g>
<text x="300" y="118" text-anchor="middle" font-size="8" fill="#64748b">origine</text>

<circle cx="180" cy="80" r="4" fill="#b91c1c"/>
<circle cx="420" cy="80" r="4" fill="#15803d"/>
<text x="180" y="62" text-anchor="middle" font-size="10" font-weight="700" fill="#7f1d1d">A(−2)</text>
<text x="420" y="62" text-anchor="middle" font-size="10" font-weight="700" fill="#14532d">B(+2)</text>
<path d="M 180 46 Q 300 20 420 46" fill="none" stroke="#7c3aed" stroke-width="1.3" stroke-dasharray="4 3"/>
<text x="300" y="34" text-anchor="middle" font-size="9" font-weight="700" fill="#5b21b6">opposés : même distance à zéro, signes contraires</text>

<rect x="30" y="132" width="250" height="78" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="150" font-size="10" font-weight="700" fill="#1e3a8a">COMPARER</text>
<text x="44" y="168" font-size="9.5" fill="#1e40af">Le plus à DROITE est le plus grand. Toujours.</text>
<text x="44" y="184" font-size="9.5" fill="#1e40af">Tout négatif &lt; 0 &lt; tout positif.</text>
<text x="44" y="200" font-size="9.5" fill="#1e40af">Entre négatifs : −12 &gt; −58, car 12 &lt; 58.</text>

<rect x="296" y="132" width="254" height="78" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="310" y="150" font-size="10" font-weight="700" fill="#78350f">LE PIÈGE DES NÉGATIFS</text>
<text x="310" y="168" font-size="9.5" fill="#92400e">On croit que −58 est grand parce que 58 l&apos;est.</text>
<text x="310" y="184" font-size="9.5" fill="#92400e">C&apos;est l&apos;inverse : plus on descend, plus c&apos;est petit.</text>
<text x="310" y="200" font-size="8.5" font-style="italic" fill="#475569">Pense à une dette : devoir 58 est pire que devoir 12.</text>

<rect x="30" y="224" width="520" height="68" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="242" font-size="10" font-weight="700" fill="#14532d">ADDITIONNER : DEUX RÈGLES, SELON LES SIGNES</text>
<text x="44" y="260" font-size="9.5" fill="#166534">Même signe → on garde le signe, on ADDITIONNE les distances à zéro.</text>
<text x="56" y="274" font-size="9" font-style="italic" fill="#475569">(−22) + (−14) = −36</text>
<text x="310" y="260" font-size="9.5" fill="#166534">Signes contraires → signe du plus fort, on SOUSTRAIT.</text>
<text x="322" y="274" font-size="9" font-style="italic" fill="#475569">(−28) + (+20) = −8</text>
</svg>'''

SVG_SYMETRIE = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 320" width="580" height="320">
<rect width="580" height="320" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La symétrie centrale : un demi-tour autour d&apos;un point</text>

<circle cx="290" cy="150" r="4.5" fill="#b91c1c"/>
<text x="290" y="140" text-anchor="middle" font-size="11" font-weight="700" fill="#7f1d1d">O</text>

<polygon points="150,100 230,88 200,160" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
<circle cx="150" cy="100" r="3.5" fill="#2563eb"/>
<circle cx="230" cy="88" r="3.5" fill="#2563eb"/>
<circle cx="200" cy="160" r="3.5" fill="#2563eb"/>
<text x="142" y="96" font-size="10" font-weight="700" fill="#1e3a8a">A</text>
<text x="234" y="84" font-size="10" font-weight="700" fill="#1e3a8a">B</text>
<text x="192" y="174" font-size="10" font-weight="700" fill="#1e3a8a">C</text>

<polygon points="430,200 350,212 380,140" fill="#dcfce7" stroke="#15803d" stroke-width="1.8"/>
<circle cx="430" cy="200" r="3.5" fill="#15803d"/>
<circle cx="350" cy="212" r="3.5" fill="#15803d"/>
<circle cx="380" cy="140" r="3.5" fill="#15803d"/>
<text x="436" y="206" font-size="10" font-weight="700" fill="#14532d">A&apos;</text>
<text x="340" y="224" font-size="10" font-weight="700" fill="#14532d">B&apos;</text>
<text x="386" y="134" font-size="10" font-weight="700" fill="#14532d">C&apos;</text>

<line x1="150" y1="100" x2="430" y2="200" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<line x1="230" y1="88" x2="350" y2="212" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<line x1="200" y1="160" x2="380" y2="140" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>

<text x="290" y="246" text-anchor="middle" font-size="10" font-weight="700" fill="#0f172a">O est le milieu de [AA&apos;], de [BB&apos;] et de [CC&apos;]</text>

<rect x="30" y="258" width="250" height="56" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.2"/>
<text x="44" y="276" font-size="10" font-weight="700" fill="#14532d">CE QUI SE CONSERVE</text>
<text x="44" y="292" font-size="9" fill="#166534">longueurs, angles, alignement, aires, périmètres</text>
<text x="44" y="306" font-size="9" fill="#166534">et la droite image est PARALLÈLE à la droite</text>

<rect x="296" y="258" width="254" height="56" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.2"/>
<text x="310" y="276" font-size="10" font-weight="700" fill="#7f1d1d">CE QUI CHANGE</text>
<text x="310" y="292" font-size="9" fill="#991b1b">le sens de parcours : la figure est retournée</text>
<text x="310" y="306" font-size="9" font-style="italic" fill="#475569">comme un demi-tour, pas comme un pliage</text>
</svg>'''


# ===================================================================== ch 9
ecrire(9, [

texte("Les nombres relatifs et leur comparaison", """
Jusqu'ici, tous tes nombres étaient positifs. Mais il arrive qu'on ait besoin
d'aller **en dessous de zéro** : une température de −3 °C, une dette de
5 000 francs, un sous-sol au niveau −2.

### Positifs et négatifs

> Les **nombres relatifs** comprennent les nombres **positifs** — précédés de +
> ou de rien — et les nombres **négatifs**, précédés de **−**.

> +7 ou 7, +2,5, 0 sont positifs.
> −7, −2,5 sont négatifs.

Le zéro est à part : il n'est ni positif ni négatif, ou plutôt il est les deux.

Deux ensembles nouveaux :

> **ℤ** — les entiers relatifs : …, −3, −2, −1, 0, +1, +2, +3, …
> **𝔻** — les décimaux relatifs : −36,7 ; +21,8 ; 0 …

Et les inclusions : **ℕ ⊂ ℤ ⊂ 𝔻**. Chaque sac contient le précédent.

### La distance à zéro

> La **distance à zéro** d'un nombre relatif est ce nombre **écrit sans son
> signe**. Elle est toujours positive.

> La distance à zéro de −8,5 est 8,5.
> Celle de +18 est 18.

Sur une droite graduée, c'est littéralement la distance qui sépare le point de
l'origine. D'où le nom.

### Les opposés

> Deux nombres sont **opposés** s'ils ont la **même distance à zéro** et des
> **signes contraires**.

> L'opposé de +4,2 est −4,2. L'opposé de −7 est +7.
> Et leur somme est toujours **nulle** : (+a) + (−a) = 0.

Sur la droite graduée, deux opposés sont symétriques par rapport à l'origine —
ce qui annonce joliment le chapitre suivant.

### Comparer : une seule règle

> Sur une droite graduée, **le nombre le plus à droite est le plus grand**.

Tout découle de là. Mais il faut en tirer trois conséquences, parce que c'est
là qu'on se trompe.

> **Tout nombre négatif est inférieur à 0**, et donc inférieur à tout nombre
> positif. *−100 < 1*, même si 100 est plus grand que 1.
>
> **Entre deux positifs**, le plus grand est celui qui a la plus grande
> distance à zéro. C'est l'ordre que tu connais.
>
> **Entre deux négatifs, c'est l'inverse** : le plus grand est celui qui a la
> **plus petite** distance à zéro. *−12 > −58*, parce que 12 < 58.

### Pourquoi le dernier cas surprend

Parce qu'on regarde le nombre et pas le signe. On voit 58, on le trouve grand,
on conclut.

Le remède est une image. Pense à une **dette** : devoir 58 000 francs est pire
que devoir 12 000. Donc −58 est « pire », c'est-à-dire plus petit, que −12.
Ou pense au **froid** : −12 °C est plus chaud que −58 °C.

---

### Exercice corrigé

*1. Donne la distance à zéro et l'opposé de : −9 ; +3,5 ; 0.*
*2. Compare : −7 et +2 ; −15 et −9 ; −0,5 et −0,8.*
*3. Range dans l'ordre croissant : −4 ; +1 ; −12 ; 0 ; +7 ; −0,5.*

**Corrigé.**

**1.** *−9* : distance à zéro **9**, opposé **+9**.
*+3,5* : distance à zéro **3,5**, opposé **−3,5**.
*0* : distance à zéro **0**, et son opposé est **0** lui-même — c'est le seul
nombre qui est son propre opposé.

**2.** *−7 < +2* — un négatif est toujours plus petit qu'un positif.
*−15 < −9* — entre deux négatifs, c'est celui qui a la plus petite distance à
zéro qui l'emporte, donc −9 est le plus grand.
*−0,5 > −0,8* — même raisonnement : 0,5 < 0,8, donc −0,5 est le plus grand.

**3.** On place mentalement sur la droite graduée, et on lit de gauche à
droite :
**−12 < −4 < −0,5 < 0 < +1 < +7**.
"""),

figure("La droite graduée, les opposés, et les deux règles d'addition", SVG_RELATIFS),

interactif("Simulation : la droite graduée", "relatifs-droite-graduee",
 "Une droite graduée sur laquelle tu places des points et tu lis leur abscisse. "
 "La simulation affiche la distance à zéro comme une longueur dessinée, et "
 "place l'opposé de chaque point d'un clic — tu vois les deux se répondre de "
 "part et d'autre de l'origine. Un atelier de comparaison te donne des paires "
 "à ranger, et il insiste sur les couples de deux négatifs : quand tu te "
 "trompes, il te montre les deux points sur la droite plutôt que de te dire "
 "simplement faux."),

texte("Additionner des nombres relatifs", """
L'addition des relatifs tient en **deux règles**, selon que les signes sont les
mêmes ou non.

### Règle 1 — même signe

> On **garde le signe commun** et on **additionne** les distances à zéro.

> (+13) + (+8,6) = **+21,6**
> (−22) + (−14) = **−36**

C'est intuitif : deux dettes s'ajoutent, deux gains s'ajoutent.

### Règle 2 — signes contraires

> On **garde le signe de celui qui a la plus grande distance à zéro**, et on
> **soustrait** la plus petite distance de la plus grande.

> (−28) + (+20) : les distances sont 28 et 20. La plus grande est 28, et elle
> porte le signe −. On fait 28 − 20 = 8, et on met le signe : **−8**.
>
> (+17,43) + (−5,16) : distances 17,43 et 5,16. La plus grande porte le signe +.
> 17,43 − 5,16 = 12,27, donc **+12,27**.

L'image de la dette fonctionne encore : tu dois 28 000 et tu gagnes 20 000 ; il
te reste une dette de 8 000.

### Le cas des opposés

> (+a) + (−a) = **0**

C'est la règle 2 poussée à son terme : les deux distances sont égales, la
soustraction donne zéro, et le signe n'a plus d'importance.

### La méthode en trois questions

Quand tu hésites, pose-toi ces trois questions dans l'ordre :

> 1. Les signes sont-ils les mêmes ?
> 2. Si oui → j'additionne et je garde le signe.
> 3. Si non → je repère la plus grande distance, je soustrais, et je prends
>    **son** signe.

Écris ces trois lignes dans ta marge pendant quelques devoirs. Au bout d'un
moment, tu ne les écriras plus.

### Vérifier son résultat

Le signe du résultat doit être **celui du plus fort**. Si tu additionnes −30 et
+4 et que tu trouves un résultat positif, c'est faux avant même de vérifier le
calcul : 30 l'emporte sur 4, donc le résultat est négatif.

Ce réflexe-là te sauvera plus souvent que la règle elle-même.

---

### Exercice corrigé

*1. Calcule : (−8) + (−5) ; (+12) + (−7) ; (−4,5) + (+9) ; (−6) + (+6).*
*2. Une température est de −3 °C au lever du jour. Elle monte de 11 degrés dans
la matinée, puis redescend de 5 degrés le soir. Quelle est la température du
soir ?*

**Corrigé.**

**1.** *(−8) + (−5)* : même signe, on additionne les distances et on garde le
signe : **−13**.
*(+12) + (−7)* : signes contraires. Distances 12 et 7 ; la plus grande est 12,
de signe +. 12 − 7 = 5. Résultat : **+5**.
*(−4,5) + (+9)* : distances 4,5 et 9 ; la plus grande est 9, de signe +.
9 − 4,5 = 4,5. Résultat : **+4,5**.
*(−6) + (+6)* : des opposés. Résultat : **0**.

**2.** Monter de 11 degrés, c'est ajouter +11. Redescendre de 5, c'est ajouter
−5.
(−3) + (+11) = +8, puis (+8) + (−5) = **+3**.
La température du soir est de **+3 °C**.
Vérifie que c'est plausible : on est monté de 11 puis redescendu de 5, soit
+6 au total depuis −3. On arrive bien à +3.
"""),

interactif("Simulation : additionner des relatifs", "additionner-relatifs",
 "Deux nombres relatifs figurés par des flèches sur une droite graduée : les "
 "positives vers la droite, les négatives vers la gauche. Tu les mets bout à "
 "bout et tu lis le résultat — l'addition devient un déplacement, et les deux "
 "règles apparaissent d'elles-mêmes selon que les flèches vont dans le même "
 "sens ou se font face. La simulation te demande le signe du résultat AVANT le "
 "calcul, parce que c'est ce réflexe-là qui sauve au devoir. Un atelier de "
 "températures et de dettes applique ensuite tout cela à des situations "
 "concrètes."),

quiz("Quiz du chapitre 9", [
 {"question": "Quel est le plus grand : −12 ou −58 ?",
  "choix": ["−58, car 58 est plus grand que 12", "−12", "Ils sont égaux", "On ne peut pas comparer deux négatifs"], "bonne": 1,
  "explication": "Entre deux négatifs, c'est celui qui a la PLUS PETITE distance à zéro qui l'emporte. Pense à une dette : devoir 58 est pire que devoir 12."},
 {"question": "Quelle est la distance à zéro de −8,5 ?",
  "choix": ["−8,5", "8,5", "0", "8"], "bonne": 1,
  "explication": "C'est le nombre écrit sans son signe, et elle est toujours positive. Sur une droite graduée, c'est littéralement la distance qui sépare le point de l'origine."},
 {"question": "Combien font (−22) + (−14) ?",
  "choix": ["−8", "−36", "+36", "+8"], "bonne": 1,
  "explication": "Mêmes signes : on garde le signe commun et on additionne les distances à zéro. Deux dettes s'ajoutent."},
 {"question": "Combien font (−28) + (+20) ?",
  "choix": ["+48", "−8", "−48", "+8"], "bonne": 1,
  "explication": "Signes contraires : on prend le signe du plus fort — ici 28, qui est négatif — et on soustrait 28 − 20 = 8. Tu dois 28 et tu gagnes 20 : il reste une dette de 8."},
 {"question": "Quel est l'opposé de +4,2 ?",
  "choix": ["4,2", "−4,2", "1/4,2", "0"], "bonne": 1,
  "explication": "Même distance à zéro, signe contraire. Et leur somme est toujours nulle. Sur la droite graduée, deux opposés sont symétriques par rapport à l'origine."},
 {"question": "Avant de calculer (−30) + (+4), quel sera le signe du résultat ?",
  "choix": ["Positif", "Négatif, car 30 l'emporte sur 4", "On ne peut pas le savoir d'avance", "Nul"], "bonne": 1,
  "explication": "Le signe du résultat est celui du plus fort. Ce réflexe permet de repérer une erreur avant même d'avoir vérifié le calcul."},
 {"question": "Quel nombre est son propre opposé ?",
  "choix": ["1", "0", "−1", "Aucun"], "bonne": 1,
  "explication": "Sa distance à zéro vaut 0, et il n'a pas de signe. C'est le seul nombre dans ce cas."},
 {"question": "Quelle inclusion est correcte ?",
  "choix": ["𝔻 ⊂ ℤ ⊂ ℕ", "ℕ ⊂ ℤ ⊂ 𝔻", "ℤ ⊂ ℕ ⊂ 𝔻", "ℕ ⊂ 𝔻 ⊂ ℤ"], "bonne": 1,
  "explication": "Chaque sac contient le précédent : les entiers naturels sont des entiers relatifs, qui sont eux-mêmes des décimaux relatifs."},
]),

])


# ===================================================================== ch 10
ecrire(10, [

texte("Le symétrique d'un point par rapport à un point", """
Une **symétrie** transforme une figure en une autre, qui lui ressemble
exactement. Il en existe deux sortes en 6ème ; voici la première.

### La définition

> **A' est le symétrique de A par rapport à O** si et seulement si **O est le
> milieu du segment [AA']**.

Tout tient dans cette phrase. Le point O s'appelle le **centre de symétrie**.

Et puisque O est le milieu, deux choses sont vraies à la fois :

> les points **A, O et A' sont alignés**, dans cet ordre ;
> et **OA = OA'**.

Il faut les deux. Un point à la même distance de O, mais pas aligné, n'est pas
le symétrique.

### Une autre façon de le dire

La symétrie centrale est un **demi-tour** autour de O. Prends ta feuille,
plante une punaise en O, et fais faire un demi-tour à la feuille : chaque point
arrive exactement sur son symétrique.

C'est l'image à garder, parce qu'elle explique tout le reste.

### Le point invariant

> Le symétrique de **O par rapport à O** est **O lui-même**.

C'est le seul point qui ne bouge pas. On dit qu'il est **invariant**. Logique :
dans un demi-tour, seul le centre reste en place.

### Construire le symétrique

**À la règle graduée :**

> 1. Trace la demi-droite [AO).
> 2. Mesure OA.
> 3. Reporte cette même longueur **au-delà de O** : tu obtiens A'.

**Au compas :**

> 1. Trace la droite (AO).
> 2. Pointe en O, écartement OA, et marque le point de l'autre côté.

Le piège, dans les deux cas, est de reporter la longueur **du mauvais côté**.
A' doit être **au-delà** de O, pas entre A et O.

### Un exemple que tu connais déjà

Dans un cercle de centre O, les deux extrémités d'un diamètre [MN] sont
symétriques par rapport à O — puisque O est, par définition, le milieu de tout
diamètre.

---

### Exercice corrigé

*1. A' est le symétrique de A par rapport à O, et OA = 3,5 cm. Que vaut AA' ?*
*2. Les points M, O, N sont alignés avec OM = 4 cm et ON = 4 cm. Peut-on
affirmer que N est le symétrique de M par rapport à O ?*
*3. Quel est le symétrique de O par rapport à O ?*

**Corrigé.**

**1.** O est le milieu de [AA'], donc OA = OA' = 3,5 cm, et
AA' = 3,5 + 3,5 = **7 cm**.

**2.** Il faut vérifier les deux conditions. L'alignement est donné. Et les deux
distances sont égales. Mais il manque une précision : **M et N doivent être de
part et d'autre de O**. S'ils étaient du même côté, ils seraient confondus.
L'énoncé disant « M, O, N alignés » dans cet ordre, O est bien entre les deux :
**oui, N est le symétrique de M par rapport à O**.

**3.** C'est **O lui-même**. C'est le seul point invariant de la symétrie
centrale — le centre du demi-tour ne bouge pas.
"""),

figure("La symétrie centrale : ce qui se conserve, ce qui change", SVG_SYMETRIE),

interactif("Simulation : le demi-tour", "symetrie-centrale",
 "Une figure, un centre que tu déplaces, et un curseur qui fait tourner la "
 "figure de 0 à 180 degrés autour de ce centre. À mi-chemin tu la vois passer "
 "par des positions intermédiaires ; à 180 degrés, elle est exactement sur son "
 "symétrique. Les segments [AA'], [BB'], [CC'] s'affichent avec leur milieu "
 "marqué, et tu constates qu'ils passent tous par le centre. Un atelier de "
 "construction te fait ensuite placer les symétriques toi-même, et la "
 "simulation refuse le point posé du mauvais côté du centre — l'erreur la plus "
 "fréquente."),

texte("Figures symétriques et centre de symétrie", """
Ce qui vaut pour un point vaut pour une figure entière : il suffit de
construire le symétrique de chacun de ses points.

### Construire le symétrique d'une figure

En pratique, on ne construit pas tous les points — ce serait infini. On
construit **les points importants** et on relie.

> Pour un segment [AB] : on construit A' et B', puis on trace [A'B'].
> Pour un triangle : on construit les trois sommets.
> Pour un cercle : on construit le symétrique du centre, et on garde le même
> rayon.

C'est possible parce que la symétrie **conserve les formes**. Voyons cela.

### Ce que la symétrie centrale conserve

> Le symétrique d'une **droite** est une **droite parallèle** à la première.
> Le symétrique d'un **segment** est un segment de **même longueur**.
> Le symétrique d'un **angle** est un angle de **même mesure**.
> Le symétrique de **trois points alignés** est fait de trois points alignés.
> Deux figures symétriques ont le même **périmètre** et la même **aire**.

En somme : tout se conserve, sauf la position.

### Ce qui change

Le **sens de parcours**. Si tu lis A, B, C dans le sens des aiguilles d'une
montre sur la figure de départ, tu liras A', B', C' dans le même sens sur
l'image — contrairement à ce qui se passera avec la symétrie orthogonale du
chapitre suivant, où le sens s'inverse.

C'est la différence entre faire un demi-tour et se regarder dans un miroir.

### Le centre de symétrie d'une figure

> Une figure a un **centre de symétrie O** si son symétrique par rapport à O
> est **elle-même**.

Autrement dit, la figure retombe sur elle-même après un demi-tour.

Des exemples que tu connais :

> le **cercle** — son centre ;
> le **segment** — son milieu ;
> le **rectangle**, le **losange**, le **carré** — le point de croisement des
> diagonales ;
> le **parallélogramme** — également.

Et des figures qui n'en ont pas : le triangle, quel qu'il soit. Essaie : aucun
point ne permet à un triangle de retomber sur lui-même après un demi-tour.

### Comment chercher un centre de symétrie

Prends deux points de la figure qui se correspondent manifestement, et trace le
segment qui les joint. Le centre, s'il existe, est son milieu. Vérifie ensuite
avec une autre paire.

---

### Exercice corrigé

*1. Le symétrique d'un cercle de rayon 3 cm par rapport à un point O : quel est
son rayon ?*
*2. Un triangle a pour périmètre 15 cm. Que vaut le périmètre de son symétrique ?*
*3. Parmi ces figures, lesquelles ont un centre de symétrie : un carré, un
triangle équilatéral, un losange, un cercle ?*

**Corrigé.**

**1.** **3 cm.** La symétrie conserve les longueurs, donc le rayon ne change
pas. Seul le centre se déplace : il va en O', symétrique du centre initial.

**2.** **15 cm.** Le périmètre est une somme de longueurs, et toutes les
longueurs sont conservées. L'aire aussi serait inchangée.

**3.** *Le carré* — oui, le croisement de ses diagonales.
*Le triangle équilatéral* — **non**. Il a bien trois axes de symétrie, dont nous
parlerons au chapitre suivant, mais aucun centre : après un demi-tour, la
pointe se retrouverait en bas.
*Le losange* — oui, le croisement des diagonales.
*Le cercle* — oui, son centre. Et c'est même la figure la plus symétrique qui
soit : elle a un centre et une infinité d'axes.
"""),

interactif("Simulation : chercher le centre", "centre-de-symetrie",
 "Une galerie de figures — carré, losange, triangle équilatéral, hexagone, "
 "lettre S, parallélogramme — et un point que tu promènes. À chaque position, "
 "la simulation calcule le symétrique de la figure et le superpose en "
 "transparence : quand les deux coïncident exactement, un voyant s'allume. Tu "
 "cherches le centre par tâtonnement, puis la simulation te montre la méthode "
 "rapide — joindre deux points qui se correspondent et prendre le milieu. "
 "Certaines figures n'ont pas de centre, et tu peux chercher longtemps : c'est "
 "voulu."),

quiz("Quiz du chapitre 10", [
 {"question": "A' est le symétrique de A par rapport à O. Que peut-on dire de O ?",
  "choix": ["O est à égale distance de A et A' seulement", "O est le milieu de [AA']", "O est sur la médiatrice de [AA']", "O est confondu avec A"], "bonne": 1,
  "explication": "Toute la définition tient là : A, O, A' alignés ET OA = OA'. Il faut les deux conditions, et c'est exactement ce que dit « milieu »."},
 {"question": "Quel point ne bouge pas dans une symétrie centrale de centre O ?",
  "choix": ["Aucun", "Le point O lui-même", "Tous les points de la figure", "Les sommets"], "bonne": 1,
  "explication": "On dit qu'il est invariant. C'est logique : dans un demi-tour, seul le centre reste en place."},
 {"question": "Le symétrique d'une droite par rapport à un point est :",
  "choix": ["La même droite", "Une droite parallèle à la première", "Une droite perpendiculaire", "Un segment"], "bonne": 1,
  "explication": "C'est une particularité de la symétrie centrale. Toutes les autres grandeurs — longueurs, angles, aires — se conservent aussi."},
 {"question": "Un triangle de périmètre 15 cm. Quel est le périmètre de son symétrique ?",
  "choix": ["7,5 cm", "15 cm", "30 cm", "Cela dépend du centre"], "bonne": 1,
  "explication": "La symétrie conserve toutes les longueurs, donc leur somme aussi. L'aire est également inchangée. Seule la position change."},
 {"question": "Quelle figure n'a PAS de centre de symétrie ?",
  "choix": ["Le carré", "Le triangle équilatéral", "Le losange", "Le cercle"], "bonne": 1,
  "explication": "Il a trois axes de symétrie, mais aucun centre : après un demi-tour, sa pointe se retrouverait en bas. Aucun triangle n'a de centre de symétrie."},
 {"question": "Comment construit-on le symétrique d'un cercle ?",
  "choix": ["On construit le symétrique de chaque point", "On construit le symétrique du centre et on garde le même rayon", "On double le rayon", "C'est impossible"], "bonne": 1,
  "explication": "Puisque les longueurs se conservent, le rayon ne change pas. On ne construit jamais tous les points d'une figure : seulement les points importants."},
 {"question": "Où se trouve le centre de symétrie d'un segment [AB] ?",
  "choix": ["En A", "En son milieu", "Sur sa médiatrice, n'importe où", "Il n'en a pas"], "bonne": 1,
  "explication": "Après un demi-tour autour de son milieu, le segment retombe exactement sur lui-même — A prend la place de B, et réciproquement."},
 {"question": "Quelle image décrit le mieux la symétrie centrale ?",
  "choix": ["Un pliage", "Un demi-tour autour d'une punaise plantée au centre", "Un glissement", "Un agrandissement"], "bonne": 1,
  "explication": "Le pliage, c'est la symétrie orthogonale, et elle inverse le sens de parcours. Le demi-tour, lui, le conserve : c'est toute la différence entre tourner et se regarder dans un miroir."},
]),

])
