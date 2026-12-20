# -*- coding: utf-8 -*-
"""Mathématiques 6ème — chapitres 1 et 2."""
from build6 import texte, figure, interactif, quiz, ecrire

SVG_RANGS = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Lire un grand nombre : on le découpe par tranches de trois</text>

<rect x="30" y="42" width="160" height="26" rx="4" fill="#dbeafe" stroke="#2563eb" stroke-width="1.2"/>
<rect x="196" y="42" width="160" height="26" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="1.2"/>
<rect x="362" y="42" width="188" height="26" rx="4" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.2"/>
<text x="110" y="60" text-anchor="middle" font-size="10" font-weight="700" fill="#1e3a8a">MILLIARDS</text>
<text x="276" y="60" text-anchor="middle" font-size="10" font-weight="700" fill="#14532d">MILLIONS</text>
<text x="456" y="60" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">MILLE et UNITÉS</text>

<text x="60" y="96" font-size="8" fill="#64748b">c</text>
<text x="110" y="96" font-size="8" fill="#64748b">d</text>
<text x="160" y="96" font-size="8" fill="#64748b">u</text>
<text x="226" y="96" font-size="8" fill="#64748b">c</text>
<text x="276" y="96" font-size="8" fill="#64748b">d</text>
<text x="326" y="96" font-size="8" fill="#64748b">u</text>
<text x="392" y="96" font-size="8" fill="#64748b">c</text>
<text x="430" y="96" font-size="8" fill="#64748b">d</text>
<text x="468" y="96" font-size="8" fill="#64748b">u</text>
<text x="506" y="96" font-size="8" fill="#64748b">c d u</text>

<text x="60" y="122" font-size="20" font-weight="700" fill="#cbd5e1">0</text>
<text x="110" y="122" font-size="20" font-weight="700" fill="#cbd5e1">0</text>
<text x="160" y="122" font-size="20" font-weight="700" fill="#1e3a8a">2</text>
<text x="226" y="122" font-size="20" font-weight="700" fill="#14532d">4</text>
<text x="276" y="122" font-size="20" font-weight="700" fill="#14532d">0</text>
<text x="326" y="122" font-size="20" font-weight="700" fill="#14532d">7</text>
<text x="392" y="122" font-size="20" font-weight="700" fill="#78350f">3</text>
<text x="430" y="122" font-size="20" font-weight="700" fill="#78350f">1</text>
<text x="468" y="122" font-size="20" font-weight="700" fill="#78350f">5</text>

<text x="30" y="152" font-size="11" fill="#0f172a">On écrit :</text>
<text x="100" y="152" font-size="13" font-weight="700" fill="#0f172a">2 407 315</text>
<text x="30" y="172" font-size="11" fill="#0f172a">On lit :</text>
<text x="100" y="172" font-size="12" fill="#334155">deux-millions-quatre-cent-sept-mille-trois-cent-quinze</text>

<rect x="30" y="190" width="520" height="56" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.2"/>
<text x="44" y="208" font-size="10" font-weight="700" fill="#0f172a">LE PIÈGE QUI REVIENT À CHAQUE DEVOIR</text>
<text x="44" y="224" font-size="9" fill="#334155">Le CHIFFRE des dizaines de 8 562, c&apos;est 6. Le NOMBRE de dizaines, c&apos;est 856.</text>
<text x="44" y="238" font-size="9" font-style="italic" fill="#64748b">Le chiffre est une case ; le nombre est tout ce qu&apos;il y a à gauche de cette case, la case comprise.</text>

<rect x="30" y="258" width="520" height="62" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.2"/>
<text x="44" y="276" font-size="10" font-weight="700" fill="#7f1d1d">ÉCRIRE EN LETTRES : TROIS RÈGLES, ET PAS UNE DE PLUS</text>
<text x="44" y="292" font-size="9" fill="#991b1b">« mille » ne prend jamais de s — deux-mille, cent-mille.</text>
<text x="44" y="304" font-size="9" fill="#991b1b">« million » et « milliard » en prennent un — deux-millions, trois-milliards.</text>
<text x="44" y="316" font-size="9" fill="#991b1b">« vingt » et « cent » n&apos;en prennent que multipliés ET en fin de nombre — quatre-vingts, mais quatre-vingt-trois.</text>
</svg>'''

SVG_DROITES = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 340" width="580" height="340">
<rect width="580" height="340" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Droite, demi-droite, segment : trois objets, trois notations</text>

<line x1="40" y1="70" x2="250" y2="70" stroke="#2563eb" stroke-width="2"/>
<polygon points="40,70 50,66 50,74" fill="#2563eb"/>
<polygon points="250,70 240,66 240,74" fill="#2563eb"/>
<circle cx="100" cy="70" r="3.5" fill="#0f172a"/>
<circle cx="190" cy="70" r="3.5" fill="#0f172a"/>
<text x="98" y="60" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="188" y="60" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="145" y="92" text-anchor="middle" font-size="11" font-weight="700" fill="#1e3a8a">(AB)</text>
<text x="145" y="106" text-anchor="middle" font-size="9" fill="#475569">la droite : illimitée des deux côtés</text>

<line x1="330" y1="70" x2="540" y2="70" stroke="#15803d" stroke-width="2"/>
<polygon points="540,70 530,66 530,74" fill="#15803d"/>
<circle cx="360" cy="70" r="3.5" fill="#0f172a"/>
<circle cx="460" cy="70" r="3.5" fill="#0f172a"/>
<text x="358" y="60" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="458" y="60" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="435" y="92" text-anchor="middle" font-size="11" font-weight="700" fill="#14532d">[AB)</text>
<text x="435" y="106" text-anchor="middle" font-size="9" fill="#475569">la demi-droite : arrêtée en A</text>

<line x1="160" y1="140" x2="260" y2="140" stroke="#ca8a04" stroke-width="3"/>
<circle cx="160" cy="140" r="3.5" fill="#0f172a"/>
<circle cx="260" cy="140" r="3.5" fill="#0f172a"/>
<text x="158" y="130" font-size="10" font-weight="700" fill="#0f172a">A</text>
<text x="258" y="130" font-size="10" font-weight="700" fill="#0f172a">B</text>
<text x="210" y="162" text-anchor="middle" font-size="11" font-weight="700" fill="#78350f">[AB]</text>
<text x="210" y="176" text-anchor="middle" font-size="9" fill="#475569">le segment : arrêté des deux côtés</text>

<text x="330" y="146" font-size="11" font-weight="700" fill="#0f172a">AB</text>
<text x="360" y="146" font-size="10" fill="#334155">sans crochet ni parenthèse :</text>
<text x="360" y="162" font-size="10" fill="#334155">c&apos;est la LONGUEUR, un nombre.</text>
<text x="360" y="178" font-size="9" font-style="italic" fill="#64748b">AB = 4 cm a un sens ; [AB] = 4 cm n&apos;en a pas.</text>

<rect x="30" y="196" width="250" height="134" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="214" font-size="10" font-weight="700" fill="#1e3a8a">PERPENDICULAIRES</text>
<line x1="70" y1="246" x2="190" y2="246" stroke="#334155" stroke-width="1.8"/>
<line x1="130" y1="226" x2="130" y2="300" stroke="#334155" stroke-width="1.8"/>
<rect x="130" y="236" width="10" height="10" fill="none" stroke="#b91c1c" stroke-width="1.4"/>
<text x="196" y="250" font-size="10" fill="#1e40af">(d) ⊥ (d&apos;)</text>
<text x="44" y="320" font-size="9" fill="#1e40af">Par un point, il passe UNE SEULE perpendiculaire.</text>

<rect x="296" y="196" width="254" height="134" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.3"/>
<text x="310" y="214" font-size="10" font-weight="700" fill="#14532d">PARALLÈLES</text>
<line x1="330" y1="240" x2="520" y2="240" stroke="#334155" stroke-width="1.8"/>
<line x1="330" y1="272" x2="520" y2="272" stroke="#334155" stroke-width="1.8"/>
<text x="528" y="244" font-size="10" fill="#166534">(d)</text>
<text x="528" y="276" font-size="10" fill="#166534">(d&apos;)</text>
<text x="310" y="300" font-size="9" fill="#166534">Deux droites perpendiculaires à une même</text>
<text x="310" y="312" font-size="9" fill="#166534">troisième sont parallèles entre elles.</text>
<text x="310" y="324" font-size="9" fill="#166534">Par un point, il passe UNE SEULE parallèle.</text>
</svg>'''


# ===================================================================== ch 1
ecrire(1, [

texte("Lire et écrire les nombres entiers naturels", """
Bienvenue en 6ème. Nous commençons par ce que tu crois déjà savoir : **compter**.
Et tu vas voir qu'il y a là-dedans deux ou trois choses qui font perdre des
points toute l'année si on ne les règle pas tout de suite.

### L'ensemble ℕ

Les nombres qui servent à compter des objets entiers — un cahier, deux
mangues, trois élèves — s'appellent les **entiers naturels**. On les range dans
un sac qu'on note **ℕ** :

> ℕ = {0 ; 1 ; 2 ; 3 ; 4 ; …}

Deux choses à retenir sur ce sac :

> **0 est le plus petit** entier naturel ;
> **il n'y a pas de plus grand** : quel que soit le nombre que tu trouves, tu
> peux toujours lui ajouter 1.

Pour dire qu'un nombre est dans le sac, on écrit **∈** : *5 ∈ ℕ* se lit « 5
appartient à ℕ ». Et s'il n'y est pas, **∉** : *2,5 ∉ ℕ*, puisque 2,5 n'est pas
entier.

### Lire un grand nombre

Pour lire 2407315, personne ne regarde les chiffres un par un. On **découpe
par tranches de trois, en partant de la droite** :

> 2 407 315 → *deux-millions-quatre-cent-sept-mille-trois-cent-quinze*

Chaque tranche a son nom : unités, milliers, millions, milliards.

### Le chiffre et le nombre : ne les confonds jamais

Voilà le piège qui tombe à tous les devoirs. Prenons **8 562**.

> Le **chiffre** des dizaines, c'est **6**. C'est la case des dizaines, et il y
> a un 6 dedans.
> Le **nombre** de dizaines, c'est **856**. Parce que dans 8562, il y a 856
> paquets de dix, et il reste 2.

Une image pour ne plus se tromper : le chiffre, c'est **ce qu'il y a dans la
case**. Le nombre, c'est **tout ce qui est à gauche, la case comprise**.

### Écrire en lettres : trois règles

L'orthographe des nombres se joue sur trois règles, et pas une de plus.

> **« mille » ne prend jamais de s.** *deux-mille*, *cent-mille*, *neuf-cent-mille*.
> **« million » et « milliard » en prennent un** quand il y en a plusieurs :
> *deux-millions*, *trois-milliards*.
> **« vingt » et « cent » prennent un s** seulement s'ils sont multipliés
> **et** s'ils terminent le nombre : *quatre-vingts*, *deux-cents* — mais
> *quatre-vingt-trois*, *deux-cent-cinq*.

Et depuis la réforme de l'orthographe, on met un **trait d'union partout** :
*trois-cent-vingt-et-un*.

### Décomposer un nombre

> 8 562 = 8 000 + 500 + 60 + 2
> ou encore : 8 562 = (8 × 1000) + (5 × 100) + (6 × 10) + 2

Cette écriture te servira en calcul mental, et plus tard en calcul littéral.

---

### Exercice corrigé

*1. Dans 47 318, donne le chiffre des centaines, puis le nombre de centaines.*
*2. Écris en lettres : 180, 300, 4 082, 90 000.*
*3. Décompose 6 405.*

**Corrigé.**

**1.** Les centaines, c'est la troisième case en partant de la droite :
4**7** **3** 1 8 → le **chiffre** des centaines est **3**.
Le **nombre** de centaines, c'est tout ce qui est à gauche, la case comprise :
**473**. Vérifie : 473 × 100 = 47 300, et il reste 18. Donc 47 318 = 47 300 + 18.
C'est juste.

**2.** *cent-quatre-vingts* — « vingt » est multiplié (9 × 20) et termine le
nombre, donc il prend un s.
*trois-cents* — « cent » est multiplié et termine : s.
*quatre-mille-quatre-vingt-deux* — « mille » jamais de s ; « vingt » est
multiplié mais ne termine pas le nombre, donc pas de s.
*quatre-vingt-dix-mille* — ici « vingt » ne termine pas, et « mille » n'en prend
jamais.

**3.** 6 405 = 6 000 + 400 + 5. Attention : il n'y a **aucune dizaine**, et on
n'écrit donc rien pour elles — mais le zéro reste indispensable dans l'écriture
en chiffres, sinon on lirait 645.
"""),

figure("Les rangs, les tranches, et l'écriture en lettres", SVG_RANGS),

interactif("Simulation : le chiffre et le nombre de dizaines", "chiffre-ou-nombre",
 "Un nombre s'affiche avec ses cases. On te demande tantôt le chiffre d'un "
 "rang, tantôt le nombre d'unités de ce rang — et la simulation surligne ce "
 "que ta réponse désigne : une seule case pour le chiffre, tout le bloc de "
 "gauche pour le nombre. Elle vérifie ensuite ta réponse par la multiplication, "
 "pour que tu voies pourquoi c'est vrai. Vingt nombres, dont six avec des zéros "
 "au milieu, qui sont les plus traîtres."),

texte("Comparer et ranger les entiers naturels", """
Comparer deux entiers, c'est dire lequel est le plus grand. Il n'y a que **deux
règles**, et elles se suivent dans cet ordre.

### Règle 1 : on compte les chiffres

> Le plus grand est celui qui a **le plus de chiffres**.

> 10 011 > 9 113, parce que le premier a cinq chiffres et le second quatre.

C'est tout. Inutile de regarder les chiffres eux-mêmes : un nombre à cinq
chiffres dépasse toujours un nombre à quatre chiffres.

Attention cependant : cela ne vaut que si l'on n'a pas écrit de zéros inutiles
devant. *00 42* n'est pas un nombre à quatre chiffres, c'est 42.

### Règle 2 : à nombre de chiffres égal, on compare de gauche à droite

> On compare les chiffres **de même rang**, en partant de la gauche. Dès
> qu'une différence apparaît, c'est fini.

> 43 **6** 21 et 43 **6** 18 : les trois premiers chiffres sont égaux. Au
> quatrième, 2 contre 1 : donc 43 621 > 43 618.

Insiste sur « dès qu'une différence apparaît » : tu n'as pas besoin de regarder
la suite. Beaucoup d'élèves comparent le dernier chiffre et se trompent.

### Les signes

> **<** se lit « est strictement inférieur à »
> **>** se lit « est strictement supérieur à »
> **=** se lit « est égal à »

Un moyen de ne jamais les confondre : **la pointe est du côté du plus petit**.
La bouche grande ouverte mange le plus grand.

### Ranger

> Dans l'ordre **croissant**, du plus petit au plus grand : 7 < 12 < 35 < 108.
> Dans l'ordre **décroissant**, du plus grand au plus petit : 108 > 35 > 12 > 7.

Le mot *croissant* contient l'idée de croître, de grandir. Si tu hésites, pense
à une plante qui pousse.

### Encadrer

**Encadrer** un nombre, c'est le coincer entre deux autres.

> 20 < 23 < 24

On dit que 23 est encadré par 20 et 24. L'encadrement le plus serré par deux
entiers consécutifs serait 22 < 23 < 24.

C'est une idée que tu retrouveras toute ta scolarité, jusqu'en Terminale.

---

### Exercice corrigé

*1. Compare : 9 999 et 10 000 ; 3 456 et 3 465 ; 70 801 et 70 810.*
*2. Range dans l'ordre croissant : 405 ; 45 ; 450 ; 4 050 ; 54.*
*3. Encadre 1 307 entre deux centaines consécutives.*

**Corrigé.**

**1.** *9 999 < 10 000* — quatre chiffres contre cinq, la règle 1 suffit.
*3 456 < 3 465* — les deux premiers chiffres sont égaux ; au troisième, 5 contre
6. Donc le second est plus grand. Remarque qu'on s'arrête là : inutile de
regarder le dernier chiffre.
*70 801 < 70 810* — égaux jusqu'au troisième chiffre ; au quatrième, 0 contre 1.

**2.** On compte d'abord les chiffres : 45 et 54 en ont deux ; 405 et 450 en ont
trois ; 4 050 en a quatre. Donc les deux à deux chiffres viennent en premier,
puis les deux à trois chiffres, puis le dernier.
*45 < 54 < 405 < 450 < 4 050.*

**3.** Les centaines qui entourent 1 307 sont 1 300 et 1 400.
*1 300 < 1 307 < 1 400.*
"""),

interactif("Simulation : comparer sans se tromper", "comparer-entiers",
 "Deux nombres s'affichent, et la simulation t'oblige à appliquer les règles "
 "dans l'ordre : elle compte d'abord les chiffres, et ne te laisse comparer "
 "rang par rang que si les deux nombres en ont autant. Quand tu compares, elle "
 "allume les chiffres un à un de gauche à droite et s'arrête net à la première "
 "différence — pour que tu voies qu'il est inutile de lire la suite. Un second "
 "atelier te fait ranger six nombres par glisser-déposer."),

texte("Multiples, diviseurs et critères de divisibilité", """
Nous passons aux opérations, et surtout à ce qu'elles nous apprennent sur les
nombres.

### Multiples et diviseurs : un seul mot pour deux

Quand **a = b × k**, avec a, b et k entiers et b non nul, on dit deux choses à
la fois :

> **a est un multiple de b**
> **b est un diviseur de a**

> 35 = 7 × 5, donc 35 est un multiple de 7, et 7 est un diviseur de 35.

C'est une seule situation vue des deux bouts. Le multiple est le grand, le
diviseur est le petit.

Trois cas particuliers à connaître :

> **0 est multiple de tous les entiers** (0 = b × 0).
> **1 divise tous les entiers** (a = 1 × a).
> **0 ne divise aucun entier** : on ne divise jamais par zéro.

### Les critères de divisibilité

Ce sont des raccourcis : ils te disent si une division tombe juste **sans faire
la division**.

> **Par 2** — le chiffre des unités est pair : 0, 2, 4, 6 ou 8.
> *128 se termine par 8 : divisible par 2.*
>
> **Par 5** — le chiffre des unités est 0 ou 5.
> *735 se termine par 5 : divisible par 5.*
>
> **Par 10, 100, 1000** — le nombre se termine par 0, 00, 000.
> *450 se termine par 0 : divisible par 10.*
>
> **Par 3** — la **somme des chiffres** est un multiple de 3.
> *126 : 1 + 2 + 6 = 9, et 9 est multiple de 3. Donc 126 est divisible par 3.*
>
> **Par 9** — la somme des chiffres est un multiple de 9.
> *729 : 7 + 2 + 9 = 18, multiple de 9. Donc 729 est divisible par 9.*

Remarque la parenté entre 3 et 9 : même méthode, seuil différent. Et remarque
que tout nombre divisible par 9 l'est aussi par 3 — mais pas l'inverse : 126
est divisible par 3 et pas par 9, puisque 9 n'est pas multiple de 9… si,
justement. Prends plutôt 123 : 1 + 2 + 3 = 6, multiple de 3 mais pas de 9.

### Compter des entiers consécutifs

Des entiers **consécutifs** sont des entiers qui se suivent : 7, 8, 9.

Combien y a-t-il d'entiers de 7 à 15 **inclus** ? Beaucoup répondent 8, en
faisant 15 − 7. C'est faux.

> **Nombre d'entiers de a à b inclus : (b − a) + 1.**
> De 7 à 15 : (15 − 7) + 1 = **9** entiers.

Compte-les pour vérifier : 7, 8, 9, 10, 11, 12, 13, 14, 15. Neuf.

Et si on les veut **strictement entre** a et b, c'est-à-dire sans les bornes :

> **(b − a) − 1.** Strictement entre 7 et 15 : (15 − 7) − 1 = **7** entiers.

Ce « plus un » qui s'oublie porte un nom chez les professeurs : l'**erreur du
poteau**. Pour une clôture de 10 mètres avec un poteau tous les mètres, il faut
11 poteaux, pas 10.

---

### Exercice corrigé

*1. Parmi 2, 3, 5, 9 : par lesquels 4 230 est-il divisible ?*
*2. Combien y a-t-il d'entiers de 48 à 97 inclus ?*
*3. Trouve tous les diviseurs de 24.*

**Corrigé.**

**1.** *Par 2* : le chiffre des unités est 0, qui est pair. **Oui.**
*Par 5* : le chiffre des unités est 0. **Oui.**
*Par 3* : 4 + 2 + 3 + 0 = 9, multiple de 3. **Oui.**
*Par 9* : la même somme vaut 9, multiple de 9. **Oui.**
4 230 est donc divisible par les quatre. Et puisqu'il se termine par 0, il est
aussi divisible par 10.

**2.** (97 − 48) + 1 = 49 + 1 = **50 entiers**. N'oublie pas le plus un.

**3.** On essaie les entiers dans l'ordre, et on s'arrête quand on repasse sur
un diviseur déjà trouvé.
1 × 24, 2 × 12, 3 × 8, 4 × 6. Puis 5 ne divise pas 24, et 6 nous ramène à 4 :
on a fait le tour.
Les diviseurs de 24 sont : **1, 2, 3, 4, 6, 8, 12, 24**. Huit diviseurs, qui
vont par paires.
"""),

interactif("Simulation : les critères de divisibilité", "criteres-divisibilite",
 "Un nombre s'affiche et cinq boutons : 2, 3, 5, 9, 10. Tu paries sur chacun, "
 "puis la simulation applique le critère sous tes yeux — elle isole le chiffre "
 "des unités, ou additionne les chiffres un à un — avant de poser la division "
 "pour prouver qu'elle tombe juste. Un atelier à part te fait construire des "
 "nombres : on te demande un nombre de quatre chiffres divisible par 3 et par 5 "
 "à la fois, et tu cherches."),

quiz("Quiz du chapitre 1", [
 {"question": "Dans le nombre 8 562, quel est le NOMBRE de dizaines ?",
  "choix": ["6", "856", "62", "8"], "bonne": 1,
  "explication": "Le chiffre des dizaines est 6 — c'est ce qu'il y a dans la case. Le nombre de dizaines est 856 — c'est tout ce qui est à gauche, la case comprise. Vérifie : 856 × 10 = 8 560, et il reste 2."},
 {"question": "Comment écrit-on 300 en lettres ?",
  "choix": ["trois-cent", "trois-cents", "trois-cent-zéro", "troix-cents"], "bonne": 1,
  "explication": "« Cent » est multiplié (3 × 100) et il termine le nombre : il prend donc un s. Mais dans « trois-cent-cinq », il ne termine plus le nombre et perd son s."},
 {"question": "« Mille » prend-il un s au pluriel ?",
  "choix": ["Oui, comme million", "Non, jamais", "Seulement après 100", "Seulement en fin de nombre"], "bonne": 1,
  "explication": "« Mille » est invariable, toujours. « Million » et « milliard », eux, sont des noms et prennent un s : deux-millions, trois-milliards."},
 {"question": "Pour comparer 10 011 et 9 113, que fait-on en premier ?",
  "choix": ["On compare les premiers chiffres : 1 contre 9", "On compte les chiffres : cinq contre quatre, donc 10 011 est le plus grand", "On compare les derniers chiffres", "On additionne les chiffres"], "bonne": 1,
  "explication": "La première règle règle la question sans regarder un seul chiffre. On ne compare rang par rang que si les deux nombres ont autant de chiffres l'un que l'autre."},
 {"question": "Combien y a-t-il d'entiers de 7 à 15 inclus ?",
  "choix": ["8", "9", "7", "10"], "bonne": 1,
  "explication": "(15 − 7) + 1 = 9. C'est le « plus un » qu'on oublie — la même erreur qui fait poser 10 poteaux au lieu de 11 pour une clôture de 10 mètres."},
 {"question": "126 est-il divisible par 3 ?",
  "choix": ["Non, il se termine par 6", "Oui : 1 + 2 + 6 = 9, et 9 est un multiple de 3", "Oui, car il est pair", "On ne peut pas savoir sans poser la division"], "bonne": 1,
  "explication": "Le critère de divisibilité par 3 porte sur la somme des chiffres, jamais sur le dernier chiffre. Le dernier chiffre ne renseigne que sur 2, 5 et 10."},
 {"question": "35 = 7 × 5. Que peut-on dire ?",
  "choix": ["7 est un multiple de 35", "35 est un multiple de 7, et 7 est un diviseur de 35", "35 est un diviseur de 7", "5 est un multiple de 35"], "bonne": 1,
  "explication": "C'est une seule situation vue des deux bouts : le multiple est le grand, le diviseur est le petit."},
 {"question": "Quel est le plus petit entier naturel, et le plus grand ?",
  "choix": ["1 et l'infini", "0, et il n'y a pas de plus grand", "0 et 1 000 000", "Il n'y a ni plus petit ni plus grand"], "bonne": 1,
  "explication": "0 est bien le plus petit. Et quel que soit le nombre que tu trouves, tu peux toujours lui ajouter 1 : il n'existe donc pas de plus grand entier naturel."},
]),

])


# ===================================================================== ch 2
ecrire(2, [

texte("La droite, la demi-droite et le segment", """
Nous passons à la géométrie, et nous commençons par l'objet le plus simple de
tous : **la droite**. Simple à dessiner, mais avec un vocabulaire qu'il faut
tenir exactement, sous peine de perdre des points pendant six ans.

### Ce qu'est une droite

Une droite est une ligne **parfaitement rectiligne et illimitée des deux
côtés**. Sur ta feuille tu n'en dessines qu'un morceau, forcément — mais tu
dois l'imaginer qui continue au-delà du bord.

Deux propriétés fondent toute la géométrie du plan :

> **Par un point passe une infinité de droites.** Pose ton crayon sur un point
> et fais-le pivoter : chaque position est une droite différente.
>
> **Par deux points distincts passe une et une seule droite.** Dès que tu as
> deux points, la droite est fixée. On la note **(AB)** — ou (BA), c'est la
> même.

Cette seconde propriété explique pourquoi, pour tracer une droite, on a besoin
de deux points et pas d'un seul.

### Appartenance et alignement

> **A ∈ (D)** se lit « A appartient à (D) », c'est-à-dire que le point A est
> sur la droite.
> **A ∉ (D)** se lit « n'appartient pas ».

Trois points qui sont sur une même droite sont dits **alignés**. C'est un mot
qu'on te demandera souvent de justifier.

### Demi-droite et segment

Un point O posé sur une droite la coupe en deux morceaux illimités d'un seul
côté : ce sont les **demi-droites** d'origine O.

> **[OA)** se lit « la demi-droite d'origine O passant par A ». Le crochet
> marque le bout fermé, la parenthèse le bout ouvert.

Et si on arrête des deux côtés, on obtient un **segment** :

> **[AB]**, le segment d'extrémités A et B.

### Les quatre notations qu'il ne faut jamais mélanger

Voilà le tableau à savoir par cœur. Il reviendra jusqu'en Terminale.

> **(AB)** — la droite. Illimitée.
> **[AB)** — la demi-droite d'origine A passant par B.
> **[AB]** — le segment. Un ensemble de points.
> **AB** — la longueur du segment. **Un nombre.**

La dernière est la plus maltraitée. *AB = 5 cm* a un sens : la longueur vaut 5
centimètres. *[AB] = 5 cm* n'en a aucun : un ensemble de points n'est pas une
longueur. C'est comme dire qu'une route est égale à trois kilomètres.

### Le régionnement du plan

Une droite partage le plan en **deux demi-plans**, dont elle est la frontière.
Si tu ajoutes un point A qui n'est pas sur la droite, le plan se lit en trois
parties : la droite elle-même, le demi-plan qui contient A, et celui qui ne le
contient pas.

---

### Exercice corrigé

*Sur une figure, trois points A, B et C sont alignés dans cet ordre, et un
point D est en dehors de la droite.*
*1. Écris trois façons de nommer la droite qui porte A, B et C.*
*2. Que vaut l'expression « [AC] = 7 cm » ? Corrige-la.*
*3. Le point D appartient-il à (AB) ? Écris-le avec le bon symbole.*

**Corrigé.**

**1.** Puisque les trois points sont alignés, ils sont tous sur la même droite,
et deux points quelconques suffisent à la nommer : **(AB)**, **(AC)** ou
**(BC)**. On pourrait aussi écrire (BA), (CA), (CB) : l'ordre ne change rien.

**2.** L'expression est **fausse**. [AC] désigne le segment, c'est-à-dire un
ensemble de points, et un ensemble de points ne peut pas valoir 7 centimètres.
Il fallait écrire **AC = 7 cm**, sans crochets, puisqu'on parle de la longueur.

**3.** D n'est pas sur la droite, donc **D ∉ (AB)**. Et remarque qu'on peut
aussi dire : les points A, B et D ne sont **pas alignés**.
"""),

figure("Droite, demi-droite, segment, et les deux positions relatives", SVG_DROITES),

interactif("Simulation : la bonne notation", "notations-droite",
 "Une figure s'affiche avec des points, et la simulation te demande de "
 "désigner tantôt une droite, tantôt une demi-droite, tantôt un segment, "
 "tantôt une longueur. Tu composes la notation toi-même en choisissant les "
 "crochets et les parenthèses, et elle colorie sur la figure ce que tu viens "
 "d'écrire — illimité, arrêté d'un côté, arrêté des deux. Quand tu écris "
 "« [AB] = 5 cm », elle te montre pourquoi la phrase n'a pas de sens plutôt "
 "que de se contenter d'un faux."),

texte("Droites sécantes et droites perpendiculaires", """
Deux droites du plan ne peuvent se trouver que dans deux situations : ou bien
elles se croisent, ou bien elles ne se croisent pas. Commençons par le premier
cas.

### Droites sécantes

> Deux droites sont **sécantes** si elles ont **un seul point commun**.

Ce point s'appelle leur **point d'intersection**. On dit que (D) et (L) sont
sécantes en O.

Et pourquoi un seul ? Parce que si elles en avaient deux, elles seraient
confondues : rappelle-toi qu'il ne passe qu'une seule droite par deux points.

Quand **plus de deux droites** passent par un même point, on dit qu'elles sont
**concourantes** en ce point. Le mot reviendra au chapitre sur les triangles.

### Droites perpendiculaires

> Deux droites sécantes qui forment un **angle droit** sont dites
> **perpendiculaires**. On note **(D) ⊥ (L)**.

L'angle droit se marque sur la figure par un petit carré. Sans ce carré, rien
ne dit sur un dessin que l'angle est droit — et le correcteur ne peut pas le
deviner. Marque-le toujours.

### La propriété d'unicité

> **Par un point donné, il passe une et une seule droite perpendiculaire à une
> droite donnée.**

Et cela vaut que le point soit **sur** la droite ou **en dehors**. C'est ce qui
rend la construction possible : tu poses ton équerre, et il n'y a qu'une
réponse.

### Construire, à l'équerre

Pour tracer la perpendiculaire à (D) passant par A :

> 1. Pose un côté de l'angle droit de l'équerre **le long de** (D).
> 2. Fais glisser l'équerre le long de la droite jusqu'à ce que l'autre côté
>    passe par A.
> 3. Trace le long de ce second côté.
> 4. **Marque le petit carré** au point d'intersection.

L'erreur classique est de poser l'équerre à l'œil sans la faire coulisser. On
obtient alors une droite presque perpendiculaire, et presque ne compte pas.

---

### Exercice corrigé

*Les droites (AB) et (CD) sont sécantes en I. La droite (EF) est perpendiculaire
à (AB) en I également.*
*1. Combien de droites passent par I dans cette figure ? Comment les appelle-t-on ?*
*2. Peut-on tracer une seconde perpendiculaire à (AB) passant par I ?*
*3. Que faut-il dessiner sur la figure pour que l'on voie l'angle droit ?*

**Corrigé.**

**1.** Trois droites passent par I : (AB), (CD) et (EF). Comme elles sont plus
de deux à passer par le même point, on dit qu'elles sont **concourantes en I**.

**2.** **Non.** La propriété d'unicité l'interdit : par un point donné il ne
passe qu'une seule perpendiculaire à une droite donnée. Toute autre droite
passant par I et coupant (AB) formerait un angle qui ne serait pas droit.

**3.** Un **petit carré** à l'intersection de (AB) et (EF), au point I. Sans
lui, la figure ne dit pas que l'angle est droit — même si tu l'as tracé
parfaitement à l'équerre.
"""),

interactif("Simulation : construire la perpendiculaire", "perpendiculaire-unique",
 "Une droite, un point, et une équerre que tu déplaces à la souris. Tu dois la "
 "poser le long de la droite puis la faire coulisser jusqu'au point — la "
 "simulation refuse de tracer tant que l'équerre n'est pas réellement appuyée "
 "sur la droite, et c'est là qu'est le geste. Un second volet te laisse essayer "
 "de tracer une deuxième perpendiculaire par le même point : elle se superpose "
 "toujours à la première, et tu vois l'unicité au lieu de l'apprendre."),

texte("Droites parallèles", """
Reste le second cas : deux droites qui **ne se croisent pas**.

### Définition

> Deux droites sont **parallèles** lorsqu'elles n'ont aucun point commun, ou
> lorsqu'elles sont confondues. On note **(D) ∥ (D')**.

Le cas des droites confondues surprend toujours. Il est pourtant commode : il
évite d'avoir à écrire « parallèles ou confondues » à chaque phrase. Quand on
veut exclure ce cas, on dit **strictement parallèles**.

Et surtout, retiens que des droites parallèles **ne se rapprochent jamais**.
Elles gardent partout le même écart. Deux droites qui se rapprochent finiront
par se couper, même si c'est très loin de ta feuille.

### La propriété qui sert à construire

> **Si deux droites sont perpendiculaires à une même troisième droite, alors
> elles sont parallèles entre elles.**

C'est elle qu'on utilise pour tracer une parallèle à l'équerre : on trace une
perpendiculaire, puis une perpendiculaire à cette perpendiculaire.

> Si (D) ⊥ (L) et (D') ⊥ (L), alors (D) ∥ (D').

### La propriété qui sert à démontrer

> **Si deux droites sont parallèles, toute droite parallèle à l'une est
> parallèle à l'autre.** Et de même pour « sécante » et « perpendiculaire ».

Autrement dit, le parallélisme se transmet. Si (D) ∥ (D') et (D') ∥ (D''), alors
(D) ∥ (D''). On s'en sert sans cesse en démonstration.

### L'unicité, encore

> **Par un point donné, il passe une et une seule droite parallèle à une droite
> donnée.**

Cette propriété porte un nom célèbre — on l'appelle l'axiome d'Euclide — et
elle est si peu évidente que des mathématiciens ont passé deux mille ans à
essayer de la démontrer. Sans y parvenir, d'ailleurs : elle est vraie dans le
plan, et fausse sur une sphère.

### Résumons les positions relatives

Deux droites du plan sont donc dans l'un de ces cas, et dans un seul :

> **sécantes** — un point commun, dont le cas particulier des
> **perpendiculaires** ;
> **strictement parallèles** — aucun point commun ;
> **confondues** — tous les points communs.

---

### Exercice corrigé

*On sait que (d1) ⊥ (d3), que (d2) ⊥ (d3), et que (d4) ∥ (d1).*
*1. Que peut-on dire de (d1) et (d2) ? Justifie.*
*2. Que peut-on dire de (d4) et (d2) ? Justifie.*
*3. Quelle est la position de (d4) par rapport à (d3) ?*

**Corrigé.**

**1.** (d1) et (d2) sont toutes deux perpendiculaires à (d3). Or **si deux
droites sont perpendiculaires à une même troisième, elles sont parallèles entre
elles**. Donc **(d1) ∥ (d2)**.

**2.** On sait que (d4) ∥ (d1), et on vient de montrer que (d1) ∥ (d2). Or **si
deux droites sont parallèles, toute droite parallèle à l'une est parallèle à
l'autre**. Donc **(d4) ∥ (d2)**.

**3.** (d4) ∥ (d1), et (d1) ⊥ (d3). Or **si deux droites sont parallèles, toute
droite perpendiculaire à l'une est perpendiculaire à l'autre**. Donc
**(d4) ⊥ (d3)**.

Remarque la forme de ces trois réponses : on cite ce qu'on sait, puis la
propriété, puis la conclusion. C'est le modèle de toute démonstration de
géométrie, et tu l'écriras des centaines de fois.
"""),

interactif("Simulation : le parallélisme se transmet", "parallele-transitivite",
 "Quatre droites que tu peux faire pivoter, et un tableau qui affiche en temps "
 "réel leur position relative deux à deux. Tu fixes une perpendicularité, puis "
 "une autre, et tu vois le parallélisme apparaître tout seul dans le tableau. "
 "La simulation te propose ensuite des énoncés comme celui de l'exercice et te "
 "demande de choisir la propriété qui conclut — elle refuse la bonne réponse "
 "obtenue avec la mauvaise propriété, parce qu'au devoir c'est la justification "
 "qu'on compte."),

quiz("Quiz du chapitre 2", [
 {"question": "Combien de droites passent par deux points distincts A et B ?",
  "choix": ["Une infinité", "Une seule", "Deux", "Aucune"], "bonne": 1,
  "explication": "Par UN point il passe une infinité de droites ; dès qu'on en a deux, la droite est fixée. C'est pour cela qu'il faut deux points pour tracer une droite."},
 {"question": "Que désigne l'écriture AB, sans crochet ni parenthèse ?",
  "choix": ["La droite passant par A et B", "La longueur du segment [AB], c'est-à-dire un nombre", "Le segment d'extrémités A et B", "La demi-droite d'origine A"], "bonne": 1,
  "explication": "« AB = 5 cm » a un sens ; « [AB] = 5 cm » n'en a aucun, car un ensemble de points n'est pas une longueur."},
 {"question": "Comment note-t-on la demi-droite d'origine O passant par A ?",
  "choix": ["(OA)", "[OA)", "[OA]", "OA"], "bonne": 1,
  "explication": "Le crochet marque le bout fermé — l'origine — et la parenthèse le bout ouvert, celui qui continue sans fin."},
 {"question": "Deux droites sécantes ont combien de points communs ?",
  "choix": ["Aucun", "Un seul", "Deux", "Une infinité"], "bonne": 1,
  "explication": "Si elles en avaient deux, elles seraient confondues : il ne passe qu'une seule droite par deux points."},
 {"question": "(d1) et (d2) sont toutes deux perpendiculaires à (d3). Que conclut-on ?",
  "choix": ["(d1) et (d2) sont perpendiculaires", "(d1) et (d2) sont parallèles", "(d1) et (d2) sont sécantes", "On ne peut rien dire"], "bonne": 1,
  "explication": "C'est la propriété qui sert à construire une parallèle à l'équerre : on trace une perpendiculaire, puis une perpendiculaire à cette perpendiculaire."},
 {"question": "Que faut-il dessiner pour indiquer un angle droit sur une figure ?",
  "choix": ["Une flèche", "Un petit carré au point d'intersection", "Un point plus gros", "Rien, cela se voit"], "bonne": 1,
  "explication": "Sans le petit carré, rien ne dit sur un dessin que l'angle est droit, même s'il a été tracé parfaitement à l'équerre. Le correcteur ne peut pas le deviner."},
 {"question": "Combien de parallèles à une droite donnée passent par un point donné ?",
  "choix": ["Une infinité", "Une seule", "Deux", "Aucune"], "bonne": 1,
  "explication": "C'est l'axiome d'Euclide. Il est si peu évident que des mathématiciens ont cherché deux mille ans à le démontrer : il est vrai dans le plan, et faux sur une sphère."},
 {"question": "Deux droites parallèles peuvent-elles se rapprocher peu à peu ?",
  "choix": ["Oui, lentement", "Non : elles gardent partout le même écart", "Oui, si elles sont très longues", "Cela dépend du dessin"], "bonne": 1,
  "explication": "Deux droites qui se rapprochent finiront par se couper, même très loin de ta feuille. Elles sont donc sécantes, pas parallèles."},
]),

])
