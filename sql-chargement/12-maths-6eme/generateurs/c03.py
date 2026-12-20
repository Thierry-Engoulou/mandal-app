# -*- coding: utf-8 -*-
"""Mathématiques 6ème — chapitres 3 et 4."""
from build6 import texte, figure, interactif, quiz, ecrire

SVG_DECIMAUX = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Un nombre décimal : les rangs continuent après la virgule</text>

<rect x="60" y="40" width="200" height="24" rx="3" fill="#dbeafe" stroke="#2563eb" stroke-width="1.2"/>
<rect x="276" y="40" width="200" height="24" rx="3" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.2"/>
<text x="160" y="57" text-anchor="middle" font-size="10" font-weight="700" fill="#1e3a8a">PARTIE ENTIÈRE</text>
<text x="376" y="57" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">PARTIE DÉCIMALE</text>

<text x="88" y="82" text-anchor="middle" font-size="8" fill="#64748b">centaines</text>
<text x="156" y="82" text-anchor="middle" font-size="8" fill="#64748b">dizaines</text>
<text x="224" y="82" text-anchor="middle" font-size="8" fill="#64748b">unités</text>
<text x="310" y="82" text-anchor="middle" font-size="8" fill="#64748b">dixièmes</text>
<text x="378" y="82" text-anchor="middle" font-size="8" fill="#64748b">centièmes</text>
<text x="446" y="82" text-anchor="middle" font-size="8" fill="#64748b">millièmes</text>

<text x="88" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#cbd5e1">0</text>
<text x="156" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#1e3a8a">1</text>
<text x="224" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#1e3a8a">2</text>
<text x="252" y="112" text-anchor="middle" font-size="26" font-weight="700" fill="#b91c1c">,</text>
<text x="310" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#78350f">1</text>
<text x="378" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#78350f">8</text>
<text x="446" y="112" text-anchor="middle" font-size="22" font-weight="700" fill="#cbd5e1">0</text>

<text x="60" y="140" font-size="11" fill="#0f172a">12,18 = 12 + 0,18</text>
<text x="290" y="140" font-size="10" font-style="italic" fill="#64748b">Les deux zéros gris ne servent à rien : 012,180 = 12,18.</text>

<rect x="30" y="158" width="520" height="70" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="176" font-size="10" font-weight="700" fill="#14532d">COMPARER : D&apos;ABORD LA PARTIE ENTIÈRE, ENSUITE RANG PAR RANG</text>
<text x="44" y="194" font-size="10" fill="#166534">4,37 &gt; 3,36 — les parties entières suffisent : 4 &gt; 3.</text>
<text x="44" y="210" font-size="10" fill="#166534">2,001 &lt; 2,01 — parties entières égales ; dixièmes 0 = 0 ; centièmes 0 &lt; 1. Fini.</text>
<text x="44" y="224" font-size="8.5" font-style="italic" fill="#475569">Le piège : croire que 2,001 est plus grand parce qu&apos;il a plus de chiffres. Après la virgule, c&apos;est faux.</text>

<rect x="30" y="240" width="254" height="84" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="258" font-size="10" font-weight="700" fill="#1e3a8a">× 10, × 100, × 1000</text>
<text x="44" y="276" font-size="10" fill="#1e40af">la virgule part vers la DROITE</text>
<text x="44" y="294" font-size="11" font-style="italic" fill="#334155">3,45 × 100 = 345</text>
<text x="44" y="312" font-size="9" fill="#64748b">le nombre devient plus grand</text>

<rect x="296" y="240" width="254" height="84" rx="6" fill="#fef2f2" stroke="#b91c1c" stroke-width="1.3"/>
<text x="310" y="258" font-size="10" font-weight="700" fill="#7f1d1d">÷ 10, ÷ 100, ÷ 1000</text>
<text x="310" y="276" font-size="10" fill="#991b1b">la virgule part vers la GAUCHE</text>
<text x="310" y="294" font-size="11" font-style="italic" fill="#334155">3,45 ÷ 100 = 0,0345</text>
<text x="310" y="312" font-size="9" fill="#64748b">le nombre devient plus petit</text>
</svg>'''

SVG_SEGMENT = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 340" width="580" height="340">
<rect width="580" height="340" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Milieu et médiatrice : deux objets à ne pas confondre</text>

<rect x="30" y="38" width="250" height="138" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="56" font-size="11" font-weight="700" fill="#1e3a8a">LE MILIEU : un POINT</text>
<line x1="60" y1="96" x2="250" y2="96" stroke="#334155" stroke-width="2.4"/>
<circle cx="60" cy="96" r="4" fill="#0f172a"/>
<circle cx="250" cy="96" r="4" fill="#0f172a"/>
<circle cx="155" cy="96" r="4.5" fill="#2563eb"/>
<text x="56" y="86" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="246" y="86" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="151" y="86" font-size="10" font-weight="700" fill="#1e3a8a">I</text>
<line x1="60" y1="110" x2="155" y2="110" stroke="#2563eb" stroke-width="1"/>
<line x1="155" y1="110" x2="250" y2="110" stroke="#2563eb" stroke-width="1"/>
<text x="107" y="124" text-anchor="middle" font-size="9" fill="#1e40af">IA</text>
<text x="202" y="124" text-anchor="middle" font-size="9" fill="#1e40af">IB</text>
<text x="44" y="146" font-size="9.5" fill="#1e40af">I ∈ [AB] et IA = IB = AB / 2</text>
<text x="44" y="164" font-size="9" font-style="italic" fill="#475569">Les deux conditions comptent : un point peut être</text>
<text x="44" y="174" font-size="9" font-style="italic" fill="#475569">à égale distance de A et B sans être sur [AB].</text>

<rect x="296" y="38" width="254" height="138" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.3"/>
<text x="310" y="56" font-size="11" font-weight="700" fill="#14532d">LA MÉDIATRICE : une DROITE</text>
<line x1="330" y1="120" x2="520" y2="120" stroke="#334155" stroke-width="2.4"/>
<circle cx="330" cy="120" r="4" fill="#0f172a"/>
<circle cx="520" cy="120" r="4" fill="#0f172a"/>
<circle cx="425" cy="120" r="4" fill="#15803d"/>
<line x1="425" y1="70" x2="425" y2="168" stroke="#15803d" stroke-width="2"/>
<rect x="425" y="110" width="10" height="10" fill="none" stroke="#b91c1c" stroke-width="1.3"/>
<text x="326" y="110" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="516" y="110" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="434" y="80" font-size="10" font-weight="700" fill="#14532d">(d)</text>
<circle cx="425" cy="78" r="3.5" fill="#15803d"/>
<text x="400" y="74" font-size="9" fill="#166534">M</text>
<line x1="330" y1="120" x2="425" y2="78" stroke="#15803d" stroke-width="0.9" stroke-dasharray="3 2"/>
<line x1="520" y1="120" x2="425" y2="78" stroke="#15803d" stroke-width="0.9" stroke-dasharray="3 2"/>
<text x="310" y="162" font-size="9.5" fill="#166534">(d) ⊥ (AB) et (d) passe par le milieu</text>
<text x="310" y="174" font-size="9" font-style="italic" fill="#475569">Tout point M de (d) vérifie MA = MB.</text>

<rect x="30" y="190" width="520" height="62" rx="6" fill="#1e293b"/>
<text x="290" y="208" text-anchor="middle" font-size="11" font-weight="700" fill="#ffffff">LA MÉDIATRICE AU COMPAS, EN TROIS GESTES</text>
<text x="48" y="228" font-size="9" fill="#cbd5e1">1. Pointe en A, un écartement plus grand que la moitié de AB : deux arcs.</text>
<text x="48" y="242" font-size="9" fill="#cbd5e1">2. Même écartement, pointe en B : deux arcs qui coupent les premiers en deux points.</text>
<text x="310" y="228" font-size="9" fill="#cbd5e1">3. La droite qui joint ces deux points est la médiatrice.</text>
<text x="310" y="242" font-size="8.5" font-style="italic" fill="#94a3b8">Si l&apos;écartement est trop petit, les arcs ne se croisent pas.</text>

<rect x="30" y="264" width="520" height="62" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="44" y="282" font-size="10" font-weight="700" fill="#78350f">LA PROPRIÉTÉ, DANS LES DEUX SENS</text>
<text x="44" y="300" font-size="9.5" fill="#92400e">Si M est sur la médiatrice de [AB], alors MA = MB.</text>
<text x="44" y="316" font-size="9.5" fill="#92400e">Et si MA = MB, alors M est sur la médiatrice de [AB].</text>
<text x="330" y="308" font-size="8.5" font-style="italic" fill="#475569">On s&apos;en sert dans un sens pour calculer,</text>
<text x="330" y="320" font-size="8.5" font-style="italic" fill="#475569">dans l&apos;autre pour démontrer.</text>
</svg>'''


# ===================================================================== ch 3
ecrire(3, [

texte("Lire, écrire et comparer les nombres décimaux", """
Tous les nombres ne sont pas entiers. Un sac de riz pèse 4,5 kg, une course
dure 12,38 secondes, un terrain mesure 7,25 mètres. Ces nombres-là s'appellent
des **nombres décimaux**.

### Ce qu'est un nombre décimal

Un nombre décimal a une **partie entière** et une **partie décimale**, séparées
par une **virgule**.

> 12,18 = 12 + 0,18

La partie entière est 12, la partie décimale est 0,18. L'ensemble de ces
nombres se note **𝔻**, et il contient tous les entiers naturels : 7 est un
décimal dont la partie décimale est nulle.

### Les rangs après la virgule

Avant la virgule, tu connais : unités, dizaines, centaines. Après la virgule,
cela continue, mais en descendant :

> 1er rang : les **dixièmes**
> 2e rang : les **centièmes**
> 3e rang : les **millièmes**
> 4e rang : les **dix-millièmes**

Dans 12,18 : le chiffre des dixièmes est 1, celui des centièmes est 8.

### Les zéros inutiles

> On ne change pas un nombre décimal en ajoutant ou en supprimant des zéros
> **à gauche de la partie entière** ou **à droite de la partie décimale**.

> 022,40 = 22,4

Mais attention : le zéro de 2,05 n'est pas inutile du tout. Il est **entre**
deux chiffres significatifs, et l'enlever donnerait 2,5, qui est un autre
nombre.

### Comparer : la règle en deux temps

**Temps 1 — on compare les parties entières.**

> 4,37 > 3,36 parce que 4 > 3. Et c'est fini, on ne regarde pas plus loin.

**Temps 2 — si elles sont égales, on compare rang par rang après la virgule.**

> 2,001 et 2,01 : parties entières égales. Dixièmes : 0 et 0, égaux.
> Centièmes : 0 et 1. Donc **2,001 < 2,01**.

Voici le piège, et il attrape presque tout le monde : on croit que 2,001 est
plus grand **parce qu'il a plus de chiffres**. C'est vrai avant la virgule,
c'est faux après. Trois chiffres après la virgule ne font pas un grand nombre.

Une astuce pour s'en sortir : **complète avec des zéros** pour avoir autant de
chiffres des deux côtés.

> 2,001 et 2,010 — maintenant on compare 001 et 010, et c'est limpide.

---

### Exercice corrigé

*1. Dans 305,079 : donne le chiffre des centièmes et celui des dizaines.*
*2. Range dans l'ordre croissant : 5,7 ; 5,07 ; 5,77 ; 5,707 ; 5,1.*
*3. Simplifie l'écriture : 030,500 ; 7,0 ; 0,80.*

**Corrigé.**

**1.** Les centièmes sont au deuxième rang après la virgule : 305,0**7**9 → le
chiffre des centièmes est **7**. Les dizaines sont au deuxième rang avant la
virgule : 3**0**5,079 → le chiffre des dizaines est **0**.

**2.** On complète tout le monde à trois décimales :
5,700 ; 5,070 ; 5,770 ; 5,707 ; 5,100.
Les parties entières sont toutes égales à 5. On compare donc les décimales :
070 < 100 < 700 < 707 < 770.
D'où : **5,07 < 5,1 < 5,7 < 5,707 < 5,77**.

**3.** *030,500 = 30,5* — le zéro de gauche et les deux zéros de droite ne
servent à rien.
*7,0 = 7* — un décimal dont la partie décimale est nulle est un entier.
*0,80 = 0,8* — mais le zéro **avant** la virgule, lui, reste : on écrit 0,8 et
non ,8.
"""),

figure("Les rangs décimaux, la comparaison et le décalage de la virgule", SVG_DECIMAUX),

interactif("Simulation : comparer rang par rang", "comparer-decimaux",
 "Deux décimaux s'affichent l'un sous l'autre, alignés sur leur virgule. Tu "
 "avances rang par rang : la simulation allume les deux chiffres comparés et "
 "s'arrête dès que la décision est prise. Un bouton « compléter par des zéros » "
 "aligne les écritures et montre pourquoi 2,001 est plus petit que 2,01. Seize "
 "paires, dont huit choisies pour que le nombre qui a le plus de chiffres soit "
 "le plus petit — c'est exactement le piège du devoir."),

texte("Calculer avec les nombres décimaux", """
Les quatre opérations fonctionnent comme sur les entiers. Il n'y a que **la
virgule** à surveiller, et chaque opération a sa propre règle.

### Addition et soustraction : aligner les virgules

> On pose les nombres **les virgules l'une sous l'autre**, et on complète par
> des zéros si besoin.

```
   12,40
 +  3,75
 -------
   16,15
```

L'erreur est d'aligner les derniers chiffres, par réflexe. Alors 12,4 + 3,75
donne n'importe quoi. **La virgule commande l'alignement, pas le bord droit.**

### Multiplication : on compte les décimales

> On multiplie **sans tenir compte des virgules**, puis on place la virgule au
> résultat de sorte qu'il ait **autant de chiffres après la virgule que les
> deux facteurs réunis**.

> 2,5 × 1,2 : on calcule 25 × 12 = 300.
> 2,5 a une décimale, 1,2 en a une : total deux décimales.
> Donc le résultat est 3,00, c'est-à-dire **3**.

Ne cherche pas à aligner quoi que ce soit : en multiplication, l'alignement des
virgules n'a aucune importance.

### Multiplier et diviser par 10, 100, 1000

C'est le calcul le plus utile de l'année, parce qu'il sert dans toutes les
conversions.

> **Multiplier** par 10, 100, 1000 : la virgule se déplace de 1, 2 ou 3 rangs
> **vers la droite**.
> *3,45 × 100 = 345*
>
> **Diviser** par 10, 100, 1000 : la virgule se déplace de 1, 2 ou 3 rangs
> **vers la gauche**.
> *3,45 ÷ 100 = 0,0345*

Et par 0,1 ; 0,01 ; 0,001, c'est l'inverse : multiplier par 0,1 revient à
diviser par 10.

Comment ne jamais se tromper de sens ? **Demande-toi si le résultat doit être
plus grand ou plus petit.** 3,45 × 100 doit être beaucoup plus grand : la
virgule va donc vers la droite. C'est plus sûr que d'apprendre le sens par
cœur.

### Diviser par un nombre à virgule

On ne sait pas diviser par 1,5. Mais on sait diviser par 15.

> On **multiplie le dividende et le diviseur par 10, 100 ou 1000** jusqu'à ce
> que le diviseur devienne entier. Le quotient ne change pas.

> 7,5 ÷ 1,5 = 75 ÷ 15 = 5

C'est permis parce qu'on agrandit les deux nombres dans la même proportion :
le résultat de la division ne bouge pas.

---

### Exercice corrigé

*1. Pose et calcule : 14,8 + 3,07 et 20 − 6,35.*
*2. Calcule 0,4 × 0,25 sans poser l'opération.*
*3. Convertis 2 430 g en kilogrammes, puis 0,07 km en mètres.*
*4. Calcule 9,6 ÷ 0,8.*

**Corrigé.**

**1.** On aligne les virgules et on complète :
14,80 + 3,07 = **17,87**.
20,00 − 6,35 = **13,65**. Remarque qu'on écrit 20,00 pour pouvoir soustraire :
sans ces zéros, la soustraction ne se pose pas.

**2.** On calcule 4 × 25 = 100. Les facteurs ont une et deux décimales, soit
trois en tout. Le résultat s'écrit donc avec trois décimales : 0,100.
Soit **0,1**.

**3.** 1 kg = 1000 g, donc on divise par 1000 : la virgule part de trois rangs
vers la gauche. 2 430 g = **2,43 kg**.
1 km = 1000 m, donc on multiplie par 1000 : trois rangs vers la droite.
0,07 km = **70 m**.
Dans les deux cas, pose-toi la question du sens : 2 430 grammes, c'est peu de
kilos, donc le nombre doit diminuer.

**4.** Le diviseur 0,8 n'est pas entier : on multiplie les deux par 10.
9,6 ÷ 0,8 = 96 ÷ 8 = **12**.
"""),

interactif("Simulation : la virgule qui se déplace", "virgule-decalage",
 "Un nombre décimal, et des boutons × 10, × 100, ÷ 10, ÷ 100. À chaque clic, "
 "la virgule glisse sous tes yeux, d'un cran à la fois, et une jauge montre si "
 "le nombre grandit ou diminue — pour que tu attrapes le réflexe de vérifier "
 "le sens avant de bouger la virgule. Un atelier de conversions enchaîne "
 "ensuite : grammes en kilogrammes, centimètres en mètres, et la simulation "
 "t'oblige à dire d'abord si le nombre doit grandir ou rapetisser."),

quiz("Quiz du chapitre 3", [
 {"question": "Quel est le plus grand : 2,001 ou 2,01 ?",
  "choix": ["2,001, car il a plus de chiffres", "2,01", "Ils sont égaux", "On ne peut pas comparer"], "bonne": 1,
  "explication": "Complète par des zéros pour voir : 2,001 et 2,010. On compare alors 001 et 010. Après la virgule, avoir plus de chiffres ne rend pas plus grand."},
 {"question": "Dans 305,079, quel est le chiffre des centièmes ?",
  "choix": ["0", "7", "9", "5"], "bonne": 1,
  "explication": "Après la virgule, les rangs descendent : dixièmes, centièmes, millièmes. Le deuxième chiffre après la virgule est donc celui des centièmes."},
 {"question": "Pour poser 12,4 + 3,75, comment aligne-t-on ?",
  "choix": ["Sur les derniers chiffres, à droite", "Sur les virgules, l'une sous l'autre", "Sur les premiers chiffres, à gauche", "Peu importe"], "bonne": 1,
  "explication": "La virgule commande l'alignement. Aligner sur le bord droit par réflexe fait additionner des dixièmes avec des centièmes."},
 {"question": "2,5 × 1,2 : combien de chiffres après la virgule dans le résultat ?",
  "choix": ["Un", "Deux", "Trois", "Aucun"], "bonne": 1,
  "explication": "On additionne les décimales des deux facteurs : 1 + 1 = 2. On calcule 25 × 12 = 300, puis on place la virgule : 3,00, soit 3."},
 {"question": "3,45 × 100 vaut :",
  "choix": ["0,0345", "345", "34,5", "3450"], "bonne": 1,
  "explication": "Multiplier par 100 déplace la virgule de deux rangs vers la droite. Le vrai réflexe est de se demander d'abord si le résultat doit être plus grand : oui, donc la virgule va à droite."},
 {"question": "Combien vaut 030,500 ?",
  "choix": ["30,5", "305", "3,05", "30 500"], "bonne": 1,
  "explication": "Le zéro à gauche de la partie entière et les zéros à droite de la partie décimale ne servent à rien. Mais le zéro de 2,05, lui, est entre deux chiffres : l'enlever changerait le nombre."},
 {"question": "Comment divise-t-on 9,6 par 0,8 ?",
  "choix": ["On déplace la virgule du résultat", "On multiplie les deux nombres par 10 : 96 ÷ 8 = 12", "On divise d'abord par 8 puis par 10", "C'est impossible"], "bonne": 1,
  "explication": "On agrandit les deux nombres dans la même proportion, donc le quotient ne change pas. On s'arrête dès que le diviseur est entier."},
 {"question": "2 430 g, combien de kilogrammes ?",
  "choix": ["24,30 kg", "2,43 kg", "243 kg", "0,243 kg"], "bonne": 1,
  "explication": "1 kg = 1000 g, donc on divise par 1000 : trois rangs vers la gauche. Et le bon sens confirme : 2 430 grammes, c'est un peu plus de deux kilos."},
]),

])


# ===================================================================== ch 4
ecrire(4, [

texte("Mesurer et comparer des segments", """
Tu sais depuis le chapitre 2 ce qu'est un segment et comment on le note.
Occupons-nous maintenant de sa **longueur**.

### Longueur et distance

> La **longueur** du segment [AB] est la distance entre A et B. On la note
> **AB**, sans crochets, et c'est un **nombre**.

Rappelle-toi la différence : [AB] est un ensemble de points, AB est un nombre
de centimètres.

### Les conversions

Elles tombent à tous les devoirs, et elles se règlent avec le tableau des
longueurs :

> **km — hm — dam — m — dm — cm — mm**

Chaque case vaut dix fois la suivante. Donc :

> 1 km = 10 hm = 100 dam = 1 000 m = 10 000 dm = 100 000 cm = 1 000 000 mm

Pour convertir, compte les sauts de case et déplace la virgule d'autant de
rangs. De m vers cm, il y a deux sauts vers la droite : 3,5 m = 350 cm.

Et vérifie toujours par le bon sens : un mètre fait beaucoup de centimètres,
donc le nombre doit grandir.

### Comparer deux segments au compas

Pour savoir lequel de [AB] et [CD] est le plus long, tu n'as pas besoin de
règle graduée.

> Pointe du compas en A, mine en B : tu as « pris » la longueur AB.
> Reporte-la en partant de C : si la mine tombe avant D, alors AB < CD ; si elle
> tombe après, AB > CD ; si elle tombe sur D, les segments sont **superposables**.

> Deux segments [AB] et [EF] sont **superposables** si et seulement si AB = EF.

C'est un geste qu'on sous-estime et qui sert partout : le compas ne mesure pas,
il **reporte**. C'est beaucoup plus précis qu'une règle.

### Un point sur un segment

> Si un point M appartient au segment [AB], alors **MA + MB = AB**.

Et la réciproque est vraie aussi : si MA + MB = AB, alors M est sur [AB]. Cela
sert à démontrer qu'un point est bien entre deux autres.

Attention : si M n'est pas sur le segment, alors MA + MB **est plus grand** que
AB. Tu le vérifieras au chapitre sur les triangles, sous le nom d'inégalité
triangulaire.

---

### Exercice corrigé

*1. Convertis : 3,5 m en cm ; 420 mm en m ; 0,04 km en dm.*
*2. Sur un segment [AB] de 12 cm, un point M vérifie MA = 5 cm. Que vaut MB ?*
*3. Un point N vérifie NA = 7 cm et NB = 8 cm, avec AB = 12 cm. N est-il sur
[AB] ?*

**Corrigé.**

**1.** De m à cm : deux sauts à droite. **3,5 m = 350 cm.**
De mm à m : trois sauts à gauche. **420 mm = 0,42 m.**
De km à dm : quatre sauts à droite. **0,04 km = 400 dm.** Vérifie : 0,04 km =
40 m, et 40 m = 400 dm. C'est bien cela.

**2.** M est sur [AB], donc MA + MB = AB.
5 + MB = 12, donc **MB = 7 cm**.

**3.** Si N était sur [AB], on aurait NA + NB = AB, c'est-à-dire 7 + 8 = 12.
Or 7 + 8 = 15, et 15 ≠ 12.
Donc **N n'est pas sur le segment [AB]**. Il est ailleurs dans le plan, et la
somme de ses distances aux deux extrémités dépasse la longueur du segment.
"""),

interactif("Simulation : comparer au compas", "comparer-segments-compas",
 "Deux segments de longueurs différentes, et un compas que tu manipules : tu "
 "poses la pointe, tu écartes jusqu'à la seconde extrémité, puis tu reportes "
 "ailleurs. La simulation montre l'écartement conservé pendant le déplacement, "
 "et te fait conclure : plus court, plus long, superposable. Un second atelier "
 "fait l'inverse — on te donne une longueur à reporter trois fois bout à bout, "
 "pour construire un segment triple sans jamais mesurer."),

texte("Le milieu d'un segment", """
Le milieu est le point qui coupe un segment en deux parts égales. Simple — à
condition de retenir qu'il y a **deux conditions**, et non une seule.

### La définition complète

> **I est le milieu de [AB]** si et seulement si :
> **I appartient à [AB]**, et **IA = IB**.

Les deux conditions comptent. Un point peut être à égale distance de A et de B
sans être le milieu : tous les points de la médiatrice le sont, et ils ne sont
pas sur le segment. Nous y venons dans la leçon suivante.

Et une conséquence qui sert tout le temps :

> **IA = IB = AB / 2**

### Construire le milieu

**À la règle graduée** : tu mesures AB, tu divises par deux, tu reportes cette
longueur depuis A.

> Si AB = 9 cm, le milieu est à 4,5 cm de A.

**Au compas** : tu construis la médiatrice (leçon suivante), et le point où
elle coupe le segment est le milieu. C'est plus long, mais c'est plus précis,
et cela ne demande aucune division.

### Pourquoi « le » milieu et non « un » milieu

Parce qu'il n'y en a qu'un. Si deux points I et J vérifiaient les deux
conditions, ils seraient à la même distance de A sur le même segment, donc
confondus. On dit que le milieu est **unique**, et c'est pour cela qu'on écrit
*le* milieu.

### Un usage immédiat

Le milieu sert à caractériser bien des figures que tu verras cette année :

> le **centre d'un cercle** est le milieu de chacun de ses diamètres ;
> le **centre de symétrie** d'une figure est le milieu de chaque segment
> joignant un point à son symétrique ;
> les **diagonales d'un parallélogramme** se coupent en leur milieu.

Chaque fois, c'est la même définition qui revient.

---

### Exercice corrigé

*1. [AB] mesure 13 cm. I est le milieu de [AB]. Que vaut IA ?*
*2. K est le milieu de [MN] et KM = 3,7 cm. Que vaut MN ?*
*3. Sur une droite, A, I et B sont placés dans cet ordre avec AI = 4 cm et
IB = 4 cm. Peut-on affirmer que I est le milieu de [AB] ? Et si l'ordre était
A, B, I ?*

**Corrigé.**

**1.** IA = AB / 2 = 13 / 2 = **6,5 cm**. Remarque que la réponse n'est pas un
entier, et c'est normal : il n'y a aucune raison pour qu'un milieu tombe sur
un nombre rond.

**2.** KM est la moitié de MN, donc MN = 2 × KM = 2 × 3,7 = **7,4 cm**.

**3.** *Premier cas* : les points sont dans l'ordre A, I, B, donc I appartient
bien à [AB] ; et AI = IB. Les deux conditions sont remplies : **oui, I est le
milieu**.

*Second cas* : si l'ordre est A, B, I, alors I n'est pas entre A et B, donc
**I n'appartient pas à [AB]**. La première condition tombe, et I n'est pas le
milieu — même si les deux distances étaient égales. D'ailleurs elles ne le
seraient pas : vérifie avec AI + IB.
"""),

interactif("Simulation : où est le milieu ?", "milieu-segment",
 "Un segment et un point que tu déplaces le long d'une droite. Deux compteurs "
 "affichent IA et IB en temps réel, et un voyant ne s'allume que lorsque les "
 "DEUX conditions sont réunies : le point sur le segment, et les deux distances "
 "égales. Tu peux sortir le point du segment et voir le voyant rester éteint "
 "alors que les distances se rapprochent — c'est tout l'intérêt de la "
 "manipulation. Six segments, dont deux où le milieu ne tombe pas sur une "
 "graduation entière."),

texte("La médiatrice d'un segment", """
Nous terminons par un objet que tu utiliseras pendant six ans : la
**médiatrice**.

### La définition

> La **médiatrice** d'un segment [AB] est la **droite** qui passe par le milieu
> de [AB] et qui est **perpendiculaire** à (AB).

Deux conditions, là encore : passer par le milieu, et être perpendiculaire.

Et une différence capitale avec le milieu :

> le **milieu** est un **point** ;
> la **médiatrice** est une **droite**.

Confondre les deux est l'erreur la plus fréquente du chapitre. Si on te demande
la médiatrice et que tu donnes un point, la réponse est fausse quand bien même
le point serait juste.

### La propriété, dans les deux sens

C'est elle qui rend la médiatrice si utile.

> **Sens direct.** Si M appartient à la médiatrice de [AB], alors **MA = MB**.
>
> **Sens réciproque.** Si **MA = MB**, alors M appartient à la médiatrice de
> [AB].

Autrement dit, la médiatrice est **l'ensemble de tous les points situés à égale
distance de A et de B**. Pas un de plus, pas un de moins.

On se sert du premier sens pour **calculer** une longueur, et du second pour
**démontrer** qu'un point est sur la médiatrice.

### La construction au compas

Trois gestes, et aucune mesure.

> 1. Pointe du compas en A, écartement **plus grand que la moitié de AB**.
>    Trace deux arcs, un de chaque côté du segment.
> 2. **Sans changer l'écartement**, pointe en B. Trace deux arcs qui coupent les
>    premiers en deux points.
> 3. Trace la droite qui joint ces deux points : c'est la médiatrice.

Si l'écartement est trop petit, les arcs ne se croisent pas : c'est le seul
incident possible, et il se répare en écartant davantage.

Pourquoi cela marche ? Parce que les deux points d'intersection sont, par
construction, à égale distance de A et de B. Ils sont donc sur la médiatrice,
d'après le sens réciproque de la propriété. Et deux points suffisent à tracer
une droite.

### À quoi cela sert, concrètement

> Trouver un point à égale distance de deux villages pour y creuser un puits.
> Construire le centre du cercle qui passe par trois points.
> Démontrer qu'un triangle est isocèle.

Tu feras les trois cette année ou la prochaine.

---

### Exercice corrigé

*1. (d) est la médiatrice de [AB]. Le point M est sur (d) et MA = 6 cm. Que
vaut MB ?*
*2. On sait que PA = PB = 5 cm. Que peut-on en déduire sur P ?*
*3. Pourquoi faut-il, au compas, un écartement plus grand que la moitié de AB ?*

**Corrigé.**

**1.** M est sur la médiatrice de [AB], donc d'après le sens direct de la
propriété, **MA = MB**. Donc **MB = 6 cm**.

**2.** PA = PB signifie que P est à égale distance de A et de B. D'après le sens
réciproque, **P appartient à la médiatrice de [AB]**.
Attention à ne pas conclure que P est le milieu : on n'a aucune raison de
penser que P est sur le segment. Il est quelque part sur la médiatrice, et
c'est tout ce qu'on peut dire.

**3.** Parce qu'avec un écartement inférieur à la moitié de AB, les deux arcs
tracés depuis A et les deux arcs tracés depuis B **ne se rencontrent pas** :
ils restent chacun de leur côté, trop courts pour se croiser. Il n'y a alors
aucun point d'intersection, donc aucune droite à tracer.
"""),

figure("Le milieu, la médiatrice, et la construction au compas", SVG_SEGMENT),

interactif("Simulation : la médiatrice au compas", "mediatrice-equidistance",
 "Tu construis la médiatrice geste par geste : écartement du compas, arcs "
 "depuis A, arcs depuis B, puis la droite. La simulation te laisse choisir un "
 "écartement trop petit pour que tu voies les arcs se manquer, et comprennes "
 "la condition au lieu de l'apprendre. Une fois la droite tracée, tu promènes "
 "un point M dessus : deux compteurs affichent MA et MB, et ils restent égaux "
 "où que tu ailles. Un dernier volet pose la question dans l'autre sens — on "
 "te donne des points et leurs distances, et tu dis lesquels sont sur la "
 "médiatrice."),

quiz("Quiz du chapitre 4", [
 {"question": "La médiatrice d'un segment, c'est :",
  "choix": ["Un point", "Une droite", "Un segment", "Une longueur"], "bonne": 1,
  "explication": "C'est l'erreur la plus fréquente du chapitre : le milieu est un POINT, la médiatrice est une DROITE. Donner un point quand on demande la médiatrice est faux, même si le point est juste."},
 {"question": "Quelles sont les DEUX conditions pour que I soit le milieu de [AB] ?",
  "choix": ["IA = IB seulement", "I appartient à [AB] ET IA = IB", "I est sur (AB) seulement", "IA + IB = AB seulement"], "bonne": 1,
  "explication": "Tous les points de la médiatrice vérifient IA = IB sans être le milieu, parce qu'ils ne sont pas sur le segment. Les deux conditions comptent."},
 {"question": "M est sur la médiatrice de [AB] et MA = 6 cm. Que vaut MB ?",
  "choix": ["3 cm", "6 cm", "12 cm", "On ne peut pas savoir"], "bonne": 1,
  "explication": "La médiatrice est l'ensemble des points à égale distance des deux extrémités. Où que soit M sur cette droite, MA = MB."},
 {"question": "On sait que PA = PB. Que peut-on en déduire ?",
  "choix": ["P est le milieu de [AB]", "P appartient à la médiatrice de [AB]", "P appartient au segment [AB]", "Rien du tout"], "bonne": 1,
  "explication": "C'est le sens réciproque de la propriété. Conclure que P est le milieu serait aller trop loin : rien ne dit que P est sur le segment."},
 {"question": "Au compas, pourquoi l'écartement doit-il dépasser la moitié de AB ?",
  "choix": ["Pour que le tracé soit plus beau", "Sinon les arcs tracés depuis A et depuis B ne se croisent pas", "Pour respecter l'échelle", "Ce n'est pas obligatoire"], "bonne": 1,
  "explication": "Avec un écartement trop petit, les arcs restent chacun de leur côté. Sans point d'intersection, il n'y a aucune droite à tracer."},
 {"question": "M appartient à [AB]. Quelle égalité est toujours vraie ?",
  "choix": ["MA = MB", "MA + MB = AB", "MA − MB = AB", "MA × MB = AB"], "bonne": 1,
  "explication": "Et la réciproque est vraie aussi : si MA + MB = AB, alors M est sur le segment. Si M est ailleurs, la somme dépasse AB."},
 {"question": "3,5 m, combien de centimètres ?",
  "choix": ["35 cm", "350 cm", "3 500 cm", "0,035 cm"], "bonne": 1,
  "explication": "De m à cm, il y a deux sauts de case vers la droite. Et le bon sens confirme : un mètre fait beaucoup de centimètres, donc le nombre doit grandir."},
 {"question": "Que signifie « deux segments superposables » ?",
  "choix": ["Ils sont parallèles", "Ils ont la même longueur", "Ils ont le même milieu", "Ils se coupent"], "bonne": 1,
  "explication": "[AB] et [EF] sont superposables si et seulement si AB = EF. C'est ce qu'on vérifie au compas, sans jamais mesurer : le compas ne mesure pas, il reporte."},
]),

])
