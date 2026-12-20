# -*- coding: utf-8 -*-
"""Mathématiques 6ème — chapitres 15, 16 et 17."""
from build6 import texte, figure, interactif, quiz, ecrire

SVG_REPERAGE = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 250" width="580" height="250">
<rect width="580" height="250" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Repérer un point : l&apos;abscisse, le milieu, la distance</text>

<line x1="40" y1="76" x2="545" y2="76" stroke="#334155" stroke-width="2"/>
<polygon points="545,76 535,72 535,80" fill="#334155"/>
<g stroke="#334155" stroke-width="1.2">
<line x1="100" y1="70" x2="100" y2="82"/><line x1="160" y1="70" x2="160" y2="82"/>
<line x1="220" y1="66" x2="220" y2="86"/><line x1="280" y1="66" x2="280" y2="86"/>
<line x1="340" y1="70" x2="340" y2="82"/><line x1="400" y1="70" x2="400" y2="82"/>
<line x1="460" y1="70" x2="460" y2="82"/>
</g>
<g font-size="10" text-anchor="middle" fill="#334155">
<text x="100" y="100">−2</text><text x="160" y="100">−1</text>
<text x="220" y="100" font-weight="700">0</text><text x="280" y="100" font-weight="700">1</text>
<text x="340" y="100">2</text><text x="400" y="100">3</text><text x="460" y="100">4</text>
</g>
<text x="220" y="114" text-anchor="middle" font-size="8" fill="#64748b">O, origine</text>
<text x="280" y="114" text-anchor="middle" font-size="8" fill="#64748b">I, unité</text>

<circle cx="160" cy="76" r="4.5" fill="#b91c1c"/>
<circle cx="400" cy="76" r="4.5" fill="#15803d"/>
<circle cx="280" cy="76" r="4.5" fill="#7c3aed"/>
<text x="160" y="58" text-anchor="middle" font-size="10" font-weight="700" fill="#7f1d1d">A(−1)</text>
<text x="400" y="58" text-anchor="middle" font-size="10" font-weight="700" fill="#14532d">B(3)</text>
<text x="280" y="42" text-anchor="middle" font-size="10" font-weight="700" fill="#5b21b6">K(1)</text>

<line x1="160" y1="132" x2="400" y2="132" stroke="#94a3b8" stroke-width="1.4"/>
<line x1="160" y1="126" x2="160" y2="138" stroke="#94a3b8" stroke-width="1.4"/>
<line x1="400" y1="126" x2="400" y2="138" stroke="#94a3b8" stroke-width="1.4"/>
<text x="280" y="150" text-anchor="middle" font-size="9.5" fill="#475569">AB = 3 − (−1) = 4</text>

<rect x="30" y="166" width="250" height="72" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="184" font-size="10" font-weight="700" fill="#1e3a8a">LE MILIEU : la demi-somme</text>
<text x="44" y="204" font-size="10" fill="#1e40af">xK = (xA + xB) / 2</text>
<text x="44" y="222" font-size="9.5" font-style="italic" fill="#334155">K = (−1 + 3) / 2 = 2 / 2 = 1</text>

<rect x="296" y="166" width="254" height="72" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="310" y="184" font-size="10" font-weight="700" fill="#78350f">LA DISTANCE : toujours positive</text>
<text x="310" y="204" font-size="10" fill="#92400e">AB = grande abscisse − petite abscisse</text>
<text x="310" y="222" font-size="9" font-style="italic" fill="#475569">Un résultat négatif signifie qu&apos;on a soustrait à l&apos;envers.</text>
</svg>'''

SVG_PROPORTION = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 270" width="580" height="270">
<rect width="580" height="270" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le tableau de proportionnalité, et ce qu&apos;on en tire</text>

<g stroke="#334155" stroke-width="1.2" fill="none">
<rect x="60" y="42" width="90" height="28"/><rect x="150" y="42" width="90" height="28"/>
<rect x="240" y="42" width="90" height="28"/><rect x="330" y="42" width="90" height="28"/>
<rect x="60" y="70" width="90" height="28"/><rect x="150" y="70" width="90" height="28"/>
<rect x="240" y="70" width="90" height="28"/><rect x="330" y="70" width="90" height="28"/>
</g>
<rect x="60" y="42" width="90" height="28" fill="#f1f5f9"/>
<rect x="60" y="70" width="90" height="28" fill="#f1f5f9"/>
<g font-size="10" text-anchor="middle" fill="#0f172a">
<text x="105" y="61">kg de riz</text><text x="195" y="61">1</text><text x="285" y="61">3</text><text x="375" y="61">5</text>
<text x="105" y="89">prix (F)</text><text x="195" y="89">650</text><text x="285" y="89">1 950</text><text x="375" y="89">3 250</text>
</g>
<path d="M 195 36 Q 240 14 285 36" fill="none" stroke="#15803d" stroke-width="1.2"/>
<text x="240" y="12" text-anchor="middle" font-size="9" fill="#14532d">× 3</text>
<path d="M 195 104 Q 240 126 285 104" fill="none" stroke="#15803d" stroke-width="1.2"/>
<text x="240" y="138" text-anchor="middle" font-size="9" fill="#14532d">× 3</text>
<text x="450" y="61" font-size="9.5" fill="#1e3a8a">coefficient : × 650</text>
<text x="450" y="89" font-size="9.5" fill="#1e3a8a">dans l&apos;autre sens : ÷ 650</text>

<rect x="30" y="152" width="250" height="52" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="170" font-size="10" font-weight="700" fill="#14532d">LA QUATRIÈME PROPORTIONNELLE</text>
<text x="44" y="188" font-size="9.5" fill="#166534">tableau [[a, c], [b, x]] → x = (b × c) / a</text>
<text x="44" y="200" font-size="8.5" font-style="italic" fill="#475569">On multiplie les deux qui se font face, on divise par le troisième.</text>

<rect x="296" y="152" width="254" height="52" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="310" y="170" font-size="10" font-weight="700" fill="#1e3a8a">POURCENTAGE ET ÉCHELLE</text>
<text x="310" y="188" font-size="9.5" fill="#1e40af">t % de Q = (t / 100) × Q</text>
<text x="310" y="200" font-size="9.5" fill="#1e40af">Échelle = distance sur le plan / distance réelle</text>

<rect x="30" y="216" width="520" height="46" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.2"/>
<text x="44" y="234" font-size="10" font-weight="700" fill="#7f1d1d">POUR UNE ÉCHELLE, LES DEUX DISTANCES DOIVENT ÊTRE DANS LA MÊME UNITÉ</text>
<text x="44" y="252" font-size="9" fill="#991b1b">3 cm sur un plan pour 150 m en vrai → 3 cm pour 15 000 cm → échelle 1 / 5 000.</text>
</svg>'''


# ===================================================================== ch 15
ecrire(15, [

texte("Repérer un point sur une droite graduée", """
Une droite graduée permet de donner à chaque point un **numéro**. C'est l'idée
la plus féconde des mathématiques : elle relie les nombres et la géométrie.

### Le repère

> Une **droite graduée** est munie d'un **repère (O ; I)** :
> **O** est l'**origine**, d'abscisse **0** ;
> **I** est le **point unité**, d'abscisse **1** ;
> la longueur **OI** est l'**unité de graduation**.

Une fois ces deux points choisis, toute la droite est graduée : on reporte
l'unité de proche en proche, à droite et à gauche.

### L'abscisse

> Tout point M de la droite est repéré par un unique nombre relatif, son
> **abscisse**. On écrit **M(a)**, ou x_M = a.

Les points à droite de O ont une abscisse positive ; ceux à gauche, une
abscisse négative.

C'est exactement la droite graduée du chapitre 9. Elle sert maintenant à
calculer.

### Le milieu : la demi-somme

> Si A(a) et B(b), alors l'abscisse du **milieu K** de [AB] vaut :
> **x_K = (a + b) / 2**

> A(−1) et B(3) : x_K = (−1 + 3) / 2 = 2 / 2 = **1**.

C'est la **moyenne** des deux abscisses, et cela se comprend : le milieu est à
mi-chemin, donc à la valeur moyenne.

Attention aux nombres négatifs : (−5 + 1) / 2 = −4 / 2 = −2, et non −3. Fais le
calcul, ne devine pas.

### La distance entre deux points

> **AB = (plus grande abscisse) − (plus petite abscisse)**

> A(−1) et B(3) : AB = 3 − (−1) = 3 + 1 = **4**.

Une distance est toujours **positive**. Si ton calcul donne un nombre négatif,
tu as soustrait à l'envers : échange les deux nombres.

Et la **distance à l'origine** d'un point M(x) est la distance à zéro de x,
c'est-à-dire x écrit sans son signe.

### Pourquoi cela compte

Tu viens de transformer un problème de géométrie — « où est le milieu ? » — en
un calcul. C'est le début de la **géométrie analytique**, qui occupera tes
années de lycée. En 5ème tu passeras à deux dimensions, avec un couple de
coordonnées.

---

### Exercice corrigé

*Sur une droite graduée : A(−4), B(2), C(7).*
*1. Calcule AB, BC et AC.*
*2. Donne l'abscisse du milieu de [AC].*
*3. Le point D a pour abscisse −1. Est-il le milieu de [AB] ?*

**Corrigé.**

**1.** AB = 2 − (−4) = 2 + 4 = **6**.
BC = 7 − 2 = **5**.
AC = 7 − (−4) = 7 + 4 = **11**.
Vérification utile : B est entre A et C, donc AB + BC doit valoir AC.
6 + 5 = 11. C'est juste.

**2.** x = (−4 + 7) / 2 = 3 / 2 = **1,5**.

**3.** Le milieu de [AB] a pour abscisse (−4 + 2) / 2 = −2 / 2 = **−1**.
Or D a précisément pour abscisse −1. Donc **oui, D est le milieu de [AB]**.
"""),

figure("La droite graduée : abscisse, milieu et distance", SVG_REPERAGE),

interactif("Simulation : abscisses, milieux, distances", "reperage-droite",
 "Une droite graduée sur laquelle tu poses des points et lis leurs abscisses. "
 "Dès que tu en as deux, la simulation calcule la distance et place le milieu, "
 "en affichant le détail du calcul — y compris la soustraction d'un négatif, "
 "qui est le point difficile. Tu peux aussi faire l'inverse : elle te donne "
 "une abscisse de milieu et un point, et tu cherches l'autre. Et si tu "
 "soustrais à l'envers, elle te montre le résultat négatif et te demande si "
 "une distance peut l'être."),

quiz("Quiz du chapitre 15", [
 {"question": "A(−1) et B(3). Quelle est l'abscisse du milieu de [AB] ?",
  "choix": ["2", "1", "4", "−2"], "bonne": 1,
  "explication": "x = (−1 + 3) / 2 = 1. C'est la moyenne des deux abscisses, et cela se comprend : le milieu est à mi-chemin, donc à la valeur moyenne."},
 {"question": "A(−1) et B(3). Que vaut la distance AB ?",
  "choix": ["2", "4", "−4", "3"], "bonne": 1,
  "explication": "AB = 3 − (−1) = 3 + 1 = 4. Une distance est toujours positive : un résultat négatif signifie qu'on a soustrait à l'envers."},
 {"question": "Que représente le point I dans un repère (O ; I) ?",
  "choix": ["L'origine", "Le point d'abscisse 1, qui fixe l'unité de graduation", "Le milieu", "Un point quelconque"], "bonne": 1,
  "explication": "O a pour abscisse 0, I a pour abscisse 1, et la longueur OI sert d'unité. Une fois ces deux points choisis, toute la droite est graduée."},
 {"question": "Quelle est l'abscisse du milieu de A(−5) et B(1) ?",
  "choix": ["−3", "−2", "−4", "3"], "bonne": 1,
  "explication": "(−5 + 1) / 2 = −4 / 2 = −2. Avec des négatifs, il faut poser le calcul : l'intuition se trompe souvent."},
 {"question": "Un point a une abscisse négative. Où se trouve-t-il ?",
  "choix": ["À droite de l'origine", "À gauche de l'origine", "Sur l'origine", "On ne peut pas savoir"], "bonne": 1,
  "explication": "Les abscisses croissent de gauche à droite, et l'origine vaut 0. Tout ce qui est à sa gauche est donc négatif."},
 {"question": "A, B, C sont alignés dans cet ordre. Quelle égalité doit se vérifier ?",
  "choix": ["AB = BC", "AB + BC = AC", "AC + BC = AB", "AB × BC = AC"], "bonne": 1,
  "explication": "C'est la propriété du chapitre 4, qui sert ici de vérification : si tes trois distances ne s'additionnent pas, l'une d'elles est fausse."},
]),

])


# ===================================================================== ch 16
ecrire(16, [

texte("Les règles de priorité des opérations", """
Combien font **2 + 3 × 4** ? Si tu calcules de gauche à droite, tu trouves 20.
C'est faux. La bonne réponse est **14**.

### Pourquoi un ordre

Parce que sans règle, une même expression aurait plusieurs résultats, et les
mathématiques ne pourraient rien dire. On a donc fixé un ordre, le même pour
tout le monde, et toutes les calculatrices du monde le respectent.

### L'ordre, en trois étages

> **1. Les parenthèses**, en commençant par les plus intérieures.
> **2. Les multiplications et les divisions**, de gauche à droite.
> **3. Les additions et les soustractions**, de gauche à droite.

> 2 + 3 × 4 : on fait d'abord 3 × 4 = 12, puis 2 + 12 = **14**.

### « De gauche à droite » compte

Dans un même étage, on avance de gauche à droite. Ce n'est pas un détail.

> 12 ÷ 3 × 2 : on fait 12 ÷ 3 = 4, puis 4 × 2 = **8**.
> Si l'on faisait 3 × 2 d'abord, on trouverait 12 ÷ 6 = 2. C'est faux.

Même chose pour la soustraction :

> 10 − 3 − 2 = 7 − 2 = **5**, et non 10 − 1 = 9.

### Les parenthèses changent tout

> (2 + 3) × 4 = 5 × 4 = **20**
> 2 + 3 × 4 = 2 + 12 = **14**

Les parenthèses servent précisément à forcer un autre ordre. Quand tu rédiges,
mets-en dès qu'il y a un doute : elles ne coûtent rien et évitent les
malentendus.

### Comment présenter un calcul

Écris **une égalité par ligne**, et ne change qu'une chose à chaque ligne.

```
A = 5 + 2 × (8 − 3)
A = 5 + 2 × 5
A = 5 + 10
A = 15
```

C'est ainsi que le correcteur suit ton raisonnement — et que tu retrouves ton
erreur quand il y en a une. Un calcul fait « dans la tête » et dont seul le
résultat apparaît ne vaut presque rien, même s'il est juste.

### La distributivité

> **k × (a + b) = k × a + k × b**

> 7 × 102 = 7 × (100 + 2) = 700 + 14 = **714**

C'est une propriété, et c'est aussi une technique de calcul mental redoutable.
Tu la retrouveras en 5ème sous le nom de **développement**.

---

### Exercice corrigé

*Calcule en détaillant.*
*1. A = 7 + 2 × 5*
*2. B = (7 + 2) × 5*
*3. C = 20 − 4 × 3 + 1*
*4. D = 36 ÷ 6 ÷ 3*
*5. Calcule 8 × 99 par la distributivité.*

**Corrigé.**

**1.** A = 7 + 2 × 5 → la multiplication d'abord.
A = 7 + 10 = **17**.

**2.** B = (7 + 2) × 5 → la parenthèse d'abord.
B = 9 × 5 = **45**.

**3.** C = 20 − 4 × 3 + 1 → la multiplication d'abord, puis de gauche à droite.
C = 20 − 12 + 1 = 8 + 1 = **9**.
L'erreur serait de faire 12 + 1 = 13 puis 20 − 13 = 7 : addition et
soustraction sont au même étage, donc on va de gauche à droite.

**4.** D = 36 ÷ 6 ÷ 3 → même étage, de gauche à droite.
D = 6 ÷ 3 = **2**.
En commençant par 6 ÷ 3 = 2, on aurait trouvé 36 ÷ 2 = 18. Faux.

**5.** 8 × 99 = 8 × (100 − 1) = 800 − 8 = **792**.
Beaucoup plus rapide que de poser la multiplication.
"""),

interactif("Simulation : dans quel ordre ?", "priorites-operations",
 "Une expression s'affiche, et tu dois cliquer sur l'opération à effectuer en "
 "premier. La simulation l'entoure, la calcule, réécrit l'expression, et "
 "recommence — tu construis ainsi la suite d'égalités ligne par ligne, exactement "
 "comme on la rédige au devoir. Quand tu te trompes, elle calcule aussi dans "
 "TON ordre et affiche les deux résultats côte à côte : voir 20 et 14 pour la "
 "même expression vaut toutes les explications. Vingt expressions, dont six "
 "avec des parenthèses imbriquées."),

texte("Les expressions littérales", """
Jusqu'ici, tes calculs ne contenaient que des nombres. Il est temps d'y mettre
des **lettres**.

### Ce qu'est une expression littérale

> Une **expression littérale** contient des nombres **et des lettres**, ces
> lettres représentant des nombres.

> 2a + 3 ; 5x − 3a ; a + 4

À quoi cela sert ? À écrire une règle valable pour tous les nombres à la fois.

> « Le périmètre d'un carré est quatre fois son côté » s'écrit **P = 4 × c**.

Une seule ligne remplace une infinité de cas particuliers. C'est tout le
pouvoir de l'algèbre.

### Les conventions d'écriture

Pour alléger, on supprime le signe × dans deux cas :

> **entre un nombre et une lettre** : 4 × c s'écrit **4c** ;
> **entre deux lettres** : a × b s'écrit **ab**.

Mais on ne le supprime **jamais entre deux nombres** : 4 × 5 ne peut pas
s'écrire 45.

Et le nombre se place **devant** la lettre : on écrit 4c, pas c4.

### Calculer la valeur numérique

> **Remplacer chaque lettre par sa valeur, puis calculer** en respectant les
> priorités.

> Si a = 2,5, alors a + 4 = 2,5 + 4 = **6,5**.
> Si x = 3, alors 4x = 4 × 3 = **12**.

Le geste qui évite toutes les erreurs : **rétablis le signe ×** avant de
remplacer.

> 4x avec x = 3 → 4 × 3 = 12.

Sans ce geste, on écrit « 43 » et on perd le point.

### Un cas à surveiller

> Si a = 5, combien vaut 2a ? **10**, et non 25.

C'est l'erreur la plus répandue du chapitre. Le 2 **multiplie** a, il ne se
colle pas devant.

### Calculer plus vite grâce aux propriétés

L'**associativité** et la **commutativité** permettent de regrouper
astucieusement :

> 17 + 36 + 3 = (17 + 3) + 36 = 20 + 36 = **56**
> 25 × 7 × 4 = (25 × 4) × 7 = 100 × 7 = **700**

On cherche les paires qui donnent des nombres ronds. C'est un réflexe de calcul
mental qui fait gagner beaucoup de temps aux devoirs.

---

### Exercice corrigé

*1. Écris sans le signe × : 3 × y ; a × b ; 7 × (m + 2).*
*2. Calcule 5x − 2 pour x = 4, puis pour x = 0,5.*
*3. Calcule astucieusement : 48 + 27 + 52 et 2 × 17 × 5.*
*4. Un élève écrit : « pour a = 3, 2a = 23 ». Corrige.*

**Corrigé.**

**1.** *3 × y = 3y.*
*a × b = ab.*
*7 × (m + 2) = 7(m + 2)* — on garde les parenthèses, elles sont
indispensables.

**2.** *Pour x = 4* : 5x − 2 = 5 × 4 − 2 = 20 − 2 = **18**.
*Pour x = 0,5* : 5 × 0,5 − 2 = 2,5 − 2 = **0,5**.
Remarque qu'on rétablit le signe × à chaque fois avant de remplacer.

**3.** *48 + 27 + 52* : on repère que 48 + 52 = 100.
= (48 + 52) + 27 = 100 + 27 = **127**.
*2 × 17 × 5* : on repère que 2 × 5 = 10.
= (2 × 5) × 17 = 10 × 17 = **170**.

**4.** Son erreur est d'avoir **collé** le 2 devant le 3 au lieu de multiplier.
L'écriture 2a signifie 2 × a. Donc pour a = 3 :
2a = 2 × 3 = **6**.
Le remède est toujours le même : **rétablir le signe ×** avant de remplacer la
lettre.
"""),

interactif("Simulation : remplacer la lettre", "expressions-litterales",
 "Une expression littérale et un curseur qui fait varier la valeur de la "
 "lettre. Le calcul se refait à chaque cran, et la simulation affiche "
 "obligatoirement l'étape intermédiaire où le signe × est rétabli — c'est le "
 "geste qui empêche d'écrire 23 pour 2a quand a vaut 3. Un second atelier "
 "porte sur le calcul astucieux : on te donne une somme ou un produit de trois "
 "nombres, et tu regroupes toi-même ; la simulation chronomètre et compare au "
 "calcul posé bêtement."),

quiz("Quiz du chapitre 16", [
 {"question": "Combien font 2 + 3 × 4 ?",
  "choix": ["20", "14", "24", "9"], "bonne": 1,
  "explication": "La multiplication passe avant l'addition : 3 × 4 = 12, puis 2 + 12 = 14. Toutes les calculatrices du monde appliquent cet ordre."},
 {"question": "Combien font 12 ÷ 3 × 2 ?",
  "choix": ["2", "8", "72", "18"], "bonne": 1,
  "explication": "Multiplication et division sont au même étage : on va de gauche à droite. 12 ÷ 3 = 4, puis 4 × 2 = 8."},
 {"question": "Si a = 3, combien vaut 2a ?",
  "choix": ["23", "6", "5", "32"], "bonne": 1,
  "explication": "2a signifie 2 × a. Le remède à cette erreur, la plus répandue du chapitre : rétablis le signe × avant de remplacer la lettre."},
 {"question": "Comment écrit-on 3 × y sans le signe × ?",
  "choix": ["y3", "3y", "3 y", "On ne peut pas"], "bonne": 1,
  "explication": "Le nombre se place devant la lettre. On supprime le × entre un nombre et une lettre, ou entre deux lettres — mais jamais entre deux nombres."},
 {"question": "Combien font 10 − 3 − 2 ?",
  "choix": ["9", "5", "11", "15"], "bonne": 1,
  "explication": "Addition et soustraction sont au même étage : de gauche à droite. 10 − 3 = 7, puis 7 − 2 = 5. Faire 3 − 2 d'abord donnerait 9, et c'est faux."},
 {"question": "Comment calculer 8 × 99 rapidement ?",
  "choix": ["En posant la multiplication", "8 × (100 − 1) = 800 − 8 = 792", "8 × 100 = 800", "C'est impossible de tête"], "bonne": 1,
  "explication": "C'est la distributivité, et c'est aussi une technique de calcul mental. Tu la retrouveras en 5ème sous le nom de développement."},
 {"question": "Pourquoi écrit-on une égalité par ligne dans un calcul ?",
  "choix": ["Pour remplir la page", "Pour que le correcteur suive le raisonnement et qu'on retrouve son erreur", "C'est facultatif", "Pour faire plus joli"], "bonne": 1,
  "explication": "Un calcul fait dans la tête et dont seul le résultat apparaît ne vaut presque rien, même s'il est juste. On ne change qu'une chose par ligne."},
 {"question": "Calcule astucieusement 48 + 27 + 52.",
  "choix": ["On ne peut pas", "(48 + 52) + 27 = 127", "48 + (27 + 52) = 127, sans astuce", "Il faut poser l'addition"], "bonne": 1,
  "explication": "On cherche les paires qui donnent des nombres ronds : 48 + 52 = 100. C'est l'associativité et la commutativité mises au travail."},
]),

])


# ===================================================================== ch 17
ecrire(17, [

texte("Reconnaître et compléter un tableau de proportionnalité", """
Dernier chapitre de l'année, et sans doute le plus utile dans la vie courante :
la **proportionnalité**.

### L'idée

Deux grandeurs sont proportionnelles quand, en multipliant l'une par un nombre,
l'autre est multipliée par le même nombre.

> Si 1 kg de riz coûte 650 F, alors 3 kg coûtent 3 × 650 = 1 950 F.

Le prix est proportionnel à la masse. En revanche, l'âge d'une personne n'est
pas proportionnel à sa taille : un enfant de 10 ans ne mesure pas le double
d'un enfant de 5 ans.

### Le tableau

> Un **tableau de proportionnalité** est un tableau où l'on passe de la
> première ligne à la seconde en multipliant **toujours par le même nombre non
> nul**, appelé **coefficient de proportionnalité**.

| kg de riz | 1 | 3 | 5 |
|---|---|---|---|
| prix (F) | 650 | 1 950 | 3 250 |

Le coefficient est **650** : on multiplie la masse par 650 pour obtenir le
prix. Dans l'autre sens, on divise par 650.

### Comment vérifier qu'un tableau est proportionnel

> On calcule les **quotients** d'une ligne par l'autre, colonne par colonne.
> S'ils sont tous égaux, le tableau est proportionnel.

> 650 ÷ 1 = 650 ; 1 950 ÷ 3 = 650 ; 3 250 ÷ 5 = 650. Égaux : c'est
> proportionnel.

Un seul quotient différent suffit à dire que non. C'est un test rapide et sûr.

### La quatrième proportionnelle

C'est le nom savant de « trouver le nombre manquant ».

> Dans le tableau [[a, c], [b, x]], on a **x = (b × c) / a**.

En pratique : **on multiplie les deux nombres qui se font face en diagonale, et
on divise par le troisième**. C'est ce qu'on appelle aussi la **règle de
trois**.

> 4 cahiers coûtent 1 200 F. Combien coûtent 7 cahiers ?
> x = (7 × 1 200) / 4 = 8 400 / 4 = **2 100 F**.

### Vérifier son résultat

Toujours se demander si l'ordre de grandeur est plausible. 7 cahiers coûtent
forcément **plus** que 4 cahiers. Si tu trouves moins, tu as inversé la
division.

---

### Exercice corrigé

*1. Ce tableau est-il proportionnel ? [3 ; 5 ; 8] et [12 ; 20 ; 30].*
*2. 5 mètres de tissu coûtent 7 500 F. Combien coûtent 8 mètres ?*
*3. Un maçon pose 36 parpaings en 3 heures. Combien en pose-t-il en 5 heures,
au même rythme ?*

**Corrigé.**

**1.** On calcule les quotients : 12 ÷ 3 = 4 ; 20 ÷ 5 = 4 ; 30 ÷ 8 = 3,75.
Le troisième diffère : le tableau **n'est pas proportionnel**.
Pour qu'il le soit, la dernière case devrait contenir 8 × 4 = 32.

**2.** x = (8 × 7 500) / 5 = 60 000 / 5 = **12 000 F**.
Vérifie : 8 mètres coûtent plus que 5 mètres. C'est cohérent.
On pouvait aussi passer par le prix d'un mètre : 7 500 ÷ 5 = 1 500 F le mètre,
puis 8 × 1 500 = 12 000 F. Même résultat, et parfois plus simple.

**3.** x = (5 × 36) / 3 = 180 / 3 = **60 parpaings**.
Ici le passage par l'unité est immédiat : 36 ÷ 3 = 12 parpaings par heure, donc
5 × 12 = 60.
"""),

figure("Le tableau de proportionnalité, la règle de trois, le pourcentage et l'échelle", SVG_PROPORTION),

interactif("Simulation : est-ce proportionnel ?", "tableau-proportionnalite",
 "Un tableau à deux lignes dont tu modifies les cases. La simulation calcule "
 "les quotients colonne par colonne et les affiche : tant qu'ils sont tous "
 "égaux, un voyant reste vert ; dès qu'une case rompt la régularité, il passe "
 "au rouge et la colonne fautive s'allume. Un second atelier te fait compléter "
 "des quatrièmes proportionnelles par deux chemins au choix — la règle de trois "
 "ou le passage par l'unité — et compare les deux pour que tu voies qu'ils "
 "donnent le même résultat. Les situations sont camerounaises : riz, tissu, "
 "transport, carburant."),

texte("Les pourcentages", """
Un pourcentage est une fraction de dénominateur 100. Rien de plus.

### La définition

> **t %** se lit « t pour cent » et vaut **t / 100**.

> 15 % = 15/100 = 0,15
> 50 % = 50/100 = 1/2
> 100 % = le tout

### Appliquer un pourcentage

> Prendre **t %** d'une quantité Q, c'est calculer **(t / 100) × Q**.

> 15 % de 200 = (15 / 100) × 200 = 0,15 × 200 = **30**.

Un moyen plus rapide quand les nombres s'y prêtent : 10 % de 200 font 20, donc
5 % en font 10, donc 15 % en font 30. Le calcul mental par tranches de 10 % est
très efficace.

### Calculer un pourcentage

C'est la question inverse : quelle **part** représente une quantité dans un
total ?

> **Pourcentage = (partie / total) × 100**

> Sur 40 élèves, 14 sont des filles. Quel pourcentage ?
> (14 / 40) × 100 = 0,35 × 100 = **35 %**.

### Augmenter et diminuer

> **Remise de t %** sur un prix P : nouveau prix = **P − (t/100) × P**
> **Augmentation de t %** : nouveau prix = **P + (t/100) × P**

> Un article à 8 000 F avec 25 % de remise :
> remise = (25/100) × 8 000 = 2 000 F
> nouveau prix = 8 000 − 2 000 = **6 000 F**.

Un raccourci utile : une remise de 25 % laisse 75 % du prix. On peut donc faire
directement 0,75 × 8 000 = 6 000 F.

### Un pourcentage de quoi ?

C'est la question à se poser toujours. Une remise de 20 % puis une autre de
20 % **ne font pas 40 %** : la seconde s'applique sur un prix déjà réduit.

> 10 000 F, −20 % → 8 000 F. Puis −20 % de 8 000 → 6 400 F.
> Soit une remise totale de 36 %, et non de 40 %.

Tu reverras cela en 4ème. Pour l'instant, retiens seulement que les
pourcentages ne s'additionnent pas n'importe comment.

---

### Exercice corrigé

*1. Calcule 30 % de 1 500 F.*
*2. Sur 25 élèves, 15 ont la moyenne. Quel pourcentage ?*
*3. Un vélo coûte 45 000 F. Le marchand accorde 10 % de remise. Quel est le
prix payé ?*

**Corrigé.**

**1.** (30 / 100) × 1 500 = 0,3 × 1 500 = **450 F**.
Par tranches : 10 % de 1 500 font 150, donc 30 % en font 3 × 150 = 450.

**2.** (15 / 25) × 100 = 0,6 × 100 = **60 %**.

**3.** Remise = (10 / 100) × 45 000 = **4 500 F**.
Prix payé = 45 000 − 4 500 = **40 500 F**.
Par le raccourci : une remise de 10 % laisse 90 % du prix, soit
0,9 × 45 000 = 40 500 F.
"""),

interactif("Simulation : pourcentages au marché", "pourcentages-concrets",
 "Un étal avec des articles et leurs prix, et des étiquettes de remise que tu "
 "appliques. La simulation calcule de deux façons en parallèle — la remise "
 "puis la soustraction, et le raccourci par le pourcentage restant — pour que "
 "tu voies qu'elles donnent le même prix. Un volet montre ce qui surprend "
 "tout le monde : deux remises successives de 20 % ne font pas 40 %, et la "
 "simulation déroule les deux calculs l'un après l'autre. Un dernier atelier "
 "fait le chemin inverse : on te donne un prix avant et après, tu retrouves le "
 "pourcentage."),

texte("Les échelles", """
Une carte, un plan, une maquette : à chaque fois, on représente quelque chose
de grand en petit — ou l'inverse.

### La définition

> L'**échelle** est le quotient de la **distance sur le plan** par la
> **distance réelle**, les deux étant exprimées **dans la même unité**.
>
> **Échelle = distance sur le plan / distance réelle**

C'est un coefficient de proportionnalité, exactement comme le prix au kilo.

### La règle d'or

> **Les deux distances doivent être dans la même unité avant de faire le
> quotient.**

C'est là que tout se joue, et c'est là qu'on se trompe.

> 3 cm sur un plan représentent 150 m en vrai.
> On convertit : 150 m = 15 000 cm.
> Échelle = 3 / 15 000 = **1 / 5 000**.

On lit : « un cinq-millième », ce qui veut dire que 1 cm sur le plan vaut
5 000 cm en vrai.

### Lire une échelle

> **Échelle 1 / 5 000** : la réalité est 5 000 fois plus grande que le dessin.
> **Échelle 20 / 1** ou simplement 20 : le dessin est 20 fois plus grand que la
> réalité — c'est le cas d'un schéma de fourmi ou de rouage de montre.

### Les deux calculs

> **Distance réelle = distance sur le plan × D** (pour une échelle 1/D)
> **Distance sur le plan = distance réelle ÷ D**

> Sur une carte au 1 / 25 000, deux villages sont distants de 8 cm.
> Distance réelle = 8 × 25 000 = 200 000 cm = **2 km**.

Et vérifie toujours le bon sens : la distance réelle doit être **plus grande**
que celle du plan, pour une réduction.

---

### Exercice corrigé

*1. Une maison de 12 m de long est dessinée sur 6 cm. Quelle est l'échelle ?*
*2. Sur une carte au 1 / 50 000, deux villes sont séparées de 7 cm. Quelle est
la distance réelle en kilomètres ?*
*3. On veut dessiner un terrain de 80 m au 1 / 2 000. Quelle longueur sur le
plan ?*

**Corrigé.**

**1.** On convertit d'abord : 12 m = 1 200 cm.
Échelle = 6 / 1 200 = **1 / 200**.
On lit : 1 cm sur le dessin vaut 200 cm, c'est-à-dire 2 m, en vrai.

**2.** Distance réelle = 7 × 50 000 = 350 000 cm.
On convertit : 350 000 cm = 3 500 m = **3,5 km**.
Vérification de bon sens : deux villes à 3,5 km l'une de l'autre, c'est
plausible.

**3.** Distance sur le plan = distance réelle ÷ 2 000.
80 m = 8 000 cm, donc 8 000 ÷ 2 000 = **4 cm**.
Vérification : 4 cm sur le papier pour 80 m en vrai, c'est bien une réduction.
"""),

interactif("Simulation : du plan au terrain", "echelles",
 "Un plan de maison et un curseur d'échelle. Quand tu changes l'échelle, le "
 "dessin grandit ou rétrécit et les cotes réelles se recalculent — on voit "
 "d'un coup ce que veut dire « un cinq-millième ». La simulation impose la "
 "conversion dans la même unité avant tout quotient : si tu divises des "
 "centimètres par des mètres, elle arrête le calcul et te montre pourquoi le "
 "résultat serait absurde. Un atelier de cartes du Cameroun te fait mesurer "
 "des distances entre villes et les convertir en kilomètres."),

quiz("Quiz du chapitre 17", [
 {"question": "Comment vérifie-t-on qu'un tableau est proportionnel ?",
  "choix": ["En regardant s'il est bien aligné", "En calculant les quotients colonne par colonne : ils doivent tous être égaux", "En additionnant les lignes", "En comparant les premiers nombres"], "bonne": 1,
  "explication": "Un seul quotient différent suffit à dire que non. C'est un test rapide et sûr."},
 {"question": "4 cahiers coûtent 1 200 F. Combien coûtent 7 cahiers ?",
  "choix": ["1 500 F", "2 100 F", "8 400 F", "685 F"], "bonne": 1,
  "explication": "x = (7 × 1 200) / 4 = 2 100 F. On pouvait aussi passer par l'unité : 300 F le cahier, puis 7 × 300."},
 {"question": "Que vaut 15 % de 200 ?",
  "choix": ["15", "30", "3", "1 500"], "bonne": 1,
  "explication": "(15/100) × 200 = 30. Par tranches : 10 % font 20, donc 5 % font 10, donc 15 % font 30."},
 {"question": "Sur 40 élèves, 14 sont des filles. Quel pourcentage ?",
  "choix": ["14 %", "35 %", "40 %", "26 %"], "bonne": 1,
  "explication": "(partie / total) × 100 = (14/40) × 100 = 35 %."},
 {"question": "Une remise de 20 %, puis une autre de 20 %, cela fait :",
  "choix": ["40 % de remise", "36 % de remise, car la seconde s'applique sur un prix déjà réduit", "20 % de remise", "Cela dépend du prix"], "bonne": 1,
  "explication": "10 000 F devient 8 000 F, puis 6 400 F. Les pourcentages ne s'additionnent pas : il faut toujours se demander « un pourcentage DE QUOI ? »."},
 {"question": "3 cm sur un plan pour 150 m en vrai. Quelle échelle ?",
  "choix": ["1 / 50", "1 / 5 000", "1 / 150", "3 / 150"], "bonne": 1,
  "explication": "Il faut d'abord convertir dans la même unité : 150 m = 15 000 cm. Puis 3 / 15 000 = 1 / 5 000."},
 {"question": "Sur une carte au 1 / 50 000, 7 cm représentent :",
  "choix": ["350 m", "3,5 km", "35 km", "7 km"], "bonne": 1,
  "explication": "7 × 50 000 = 350 000 cm = 3 500 m = 3,5 km. Vérifie toujours le bon sens : la distance réelle doit être plus grande que celle du plan."},
 {"question": "L'âge d'une personne et sa taille sont-ils proportionnels ?",
  "choix": ["Oui", "Non : un enfant de 10 ans ne mesure pas le double d'un enfant de 5 ans", "Oui, jusqu'à 18 ans", "On ne peut pas le savoir"], "bonne": 1,
  "explication": "Toutes les grandeurs qui augmentent ensemble ne sont pas proportionnelles pour autant. Le test des quotients permet de trancher."},
]),

])
