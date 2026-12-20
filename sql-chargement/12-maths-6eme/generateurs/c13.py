# -*- coding: utf-8 -*-
"""Mathématiques 6ème — chapitres 13 et 14."""
from build6 import texte, figure, interactif, quiz, ecrire

SVG_PAVE = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le pavé droit, son patron, et ce qu&apos;on mesure dessus</text>

<g stroke="#334155" stroke-width="1.8" fill="none">
<rect x="50" y="76" width="120" height="76" fill="#dbeafe"/>
<path d="M 50 76 L 86 48 L 206 48 L 170 76"/>
<path d="M 206 48 L 206 124 L 170 152"/>
</g>
<g stroke="#94a3b8" stroke-width="1" stroke-dasharray="4 3" fill="none">
<path d="M 50 152 L 86 124 L 206 124"/>
<path d="M 86 48 L 86 124"/>
</g>
<text x="110" y="168" text-anchor="middle" font-size="9" fill="#1e3a8a">L</text>
<text x="192" y="92" text-anchor="middle" font-size="9" fill="#1e3a8a">l</text>
<text x="38" y="118" text-anchor="middle" font-size="9" fill="#1e3a8a">h</text>
<text x="128" y="190" text-anchor="middle" font-size="9.5" font-weight="700" fill="#0f172a">6 faces · 12 arêtes · 8 sommets</text>

<g stroke="#15803d" stroke-width="1.4" fill="#f0fdf4">
<rect x="300" y="100" width="60" height="44"/>
<rect x="360" y="100" width="40" height="44"/>
<rect x="400" y="100" width="60" height="44"/>
<rect x="460" y="100" width="40" height="44"/>
<rect x="300" y="56" width="60" height="44"/>
<rect x="300" y="144" width="60" height="44"/>
</g>
<text x="400" y="206" text-anchor="middle" font-size="9.5" font-weight="700" fill="#14532d">un patron : les 6 faces mises à plat</text>
<text x="400" y="220" text-anchor="middle" font-size="8.5" font-style="italic" fill="#475569">Les arêtes qui se colleront doivent avoir la même longueur.</text>

<rect x="30" y="236" width="250" height="80" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="254" font-size="10" font-weight="700" fill="#1e3a8a">PAVÉ DROIT (L, l, h)</text>
<text x="44" y="272" font-size="9" fill="#1e40af">Aire latérale : 2 × (L + l) × h</text>
<text x="44" y="288" font-size="9" fill="#1e40af">Aire totale : 2 × (L×l + L×h + l×h)</text>
<text x="44" y="304" font-size="9" fill="#1e40af">Volume : V = L × l × h</text>

<rect x="296" y="236" width="254" height="80" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="310" y="254" font-size="10" font-weight="700" fill="#78350f">VOLUME ET CAPACITÉ</text>
<text x="310" y="272" font-size="9" fill="#92400e">1 L = 1 dm³   ·   1 mL = 1 cm³</text>
<text x="310" y="288" font-size="9" fill="#92400e">1 m³ = 1 000 dm³ = 1 000 L</text>
<text x="310" y="304" font-size="8.5" font-style="italic" fill="#475569">Dans le tableau des volumes, chaque case contient TROIS chiffres.</text>
</svg>'''

SVG_CYLINDRE = '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 300" width="580" height="300">
<rect width="580" height="300" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le cylindre : deux disques et un rectangle enroulé</text>

<ellipse cx="110" cy="66" rx="52" ry="18" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
<path d="M 58 66 L 58 176" stroke="#2563eb" stroke-width="1.8" fill="none"/>
<path d="M 162 66 L 162 176" stroke="#2563eb" stroke-width="1.8" fill="none"/>
<path d="M 58 176 A 52 18 0 0 0 162 176" fill="none" stroke="#2563eb" stroke-width="1.8"/>
<path d="M 58 176 A 52 18 0 0 1 162 176" fill="none" stroke="#94a3b8" stroke-width="1" stroke-dasharray="4 3"/>
<line x1="110" y1="66" x2="110" y2="176" stroke="#b91c1c" stroke-width="1.2" stroke-dasharray="4 3"/>
<line x1="110" y1="66" x2="162" y2="66" stroke="#15803d" stroke-width="1.6"/>
<text x="136" y="60" font-size="9" font-weight="700" fill="#14532d">r</text>
<text x="118" y="126" font-size="9" font-weight="700" fill="#7f1d1d">h</text>
<text x="110" y="206" text-anchor="middle" font-size="9.5" font-weight="700" fill="#1e3a8a">le solide</text>

<circle cx="250" cy="76" r="26" fill="#f0fdf4" stroke="#15803d" stroke-width="1.5"/>
<circle cx="250" cy="178" r="26" fill="#f0fdf4" stroke="#15803d" stroke-width="1.5"/>
<rect x="296" y="76" width="180" height="102" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.5"/>
<text x="386" y="132" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">2 × π × r</text>
<text x="488" y="132" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">h</text>
<line x1="296" y1="192" x2="476" y2="192" stroke="#ca8a04" stroke-width="1"/>
<line x1="490" y1="76" x2="490" y2="178" stroke="#ca8a04" stroke-width="1"/>
<text x="360" y="206" text-anchor="middle" font-size="9.5" font-weight="700" fill="#78350f">le patron</text>
<text x="360" y="220" text-anchor="middle" font-size="8.5" font-style="italic" fill="#475569">La longueur du rectangle est le TOUR du disque.</text>

<rect x="30" y="236" width="520" height="56" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="44" y="254" font-size="10" font-weight="700" fill="#14532d">LES TROIS FORMULES</text>
<text x="44" y="272" font-size="9.5" fill="#166534">Aire latérale : A = 2 × π × r × h</text>
<text x="230" y="272" font-size="9.5" fill="#166534">Aire totale : + 2 × π × r × r</text>
<text x="420" y="272" font-size="9.5" fill="#166534">Volume : V = π × r × r × h</text>
<text x="44" y="286" font-size="8.5" font-style="italic" fill="#475569">Toutes les trois se déduisent du patron : l&apos;aire latérale est celle du rectangle, et le volume est l&apos;aire de la base par la hauteur.</text>
</svg>'''


# ===================================================================== ch 13
ecrire(13, [

texte("Décrire un cube et un pavé droit", """
Nous quittons le plan pour l'**espace**. Les figures y ont trois dimensions, et
le vocabulaire change.

### Le pavé droit

> Un **pavé droit**, ou **parallélépipède rectangle**, est un solide dont les
> **six faces sont des rectangles**.

Une boîte d'allumettes, une brique, une salle de classe : ce sont des pavés
droits.

Il possède :

> **6 faces**, **12 arêtes**, **8 sommets**.

Et trois propriétés qui viennent des rectangles :

> les **faces opposées** sont parallèles et de même aire ;
> les faces **adjacentes** sont perpendiculaires ;
> les arêtes sont **parallèles et égales quatre par quatre**.

Ses trois dimensions portent des noms : la **longueur L**, la **largeur l**, la
**hauteur h**.

### Le cube

> Un **cube** est un pavé droit dont les **six faces sont des carrés**.

Il a donc lui aussi 6 faces, 12 arêtes et 8 sommets — mais ses **douze arêtes
sont de même longueur**, qu'on note **c** ou **a**.

Le cube est au pavé droit ce que le carré est au rectangle : un cas
particulier, plus régulier.

### Les perspectives

Sur ta feuille, on dessine un solide **en perspective cavalière** : les faces
cachées sont en **pointillés**, les arêtes parallèles dans la réalité restent
parallèles sur le dessin.

Attention : sur un dessin en perspective, **les angles droits ne paraissent pas
droits** et **les longueurs égales ne paraissent pas égales**. C'est le prix à
payer pour représenter trois dimensions sur deux. Il faut donc raisonner sur ce
qu'on sait du solide, pas sur ce qu'on voit du dessin.

### Compter sans se tromper

Pour compter les arêtes d'un pavé : il y en a **4 horizontales en haut**, **4
horizontales en bas**, et **4 verticales**. Total : 12.

Pour les sommets : **4 en haut**, **4 en bas**. Total : 8.

---

### Exercice corrigé

*1. Combien d'arêtes d'un pavé droit mesurent la même longueur que la hauteur ?*
*2. Une salle de classe mesure 8 m sur 6 m, et 3 m de haut. Combien de faces
sont des carrés ?*
*3. Pourquoi, sur un dessin en perspective, un cube ne ressemble-t-il pas à un
cube ?*

**Corrigé.**

**1.** Les arêtes sont égales quatre par quatre. Les quatre arêtes verticales
ont pour longueur la hauteur. Donc **4 arêtes**, dont la hauteur elle-même — ou
3 autres si l'on ne compte pas celle dont on parle.

**2.** Les faces sont : le sol et le plafond (8 × 6), deux murs (8 × 3), et deux
murs (6 × 3). **Aucune n'est un carré**, puisque dans chaque couple les deux
dimensions diffèrent.

**3.** Parce qu'on représente trois dimensions sur une feuille qui n'en a que
deux. La perspective cavalière déforme volontairement : elle incline la
troisième dimension et la raccourcit. Les angles droits deviennent obliques et
les longueurs égales se dessinent inégales.
C'est pourquoi il ne faut jamais mesurer sur un dessin en perspective : on
raisonne sur les propriétés du solide.
"""),

figure("Le pavé droit, son patron, et les formules", SVG_PAVE),

interactif("Simulation : dépliez le pavé", "patron-pave",
 "Un pavé droit en perspective que tu fais tourner, et un bouton qui le déplie "
 "en patron sous tes yeux, face après face. Tu peux ensuite replier et voir "
 "quelles arêtes se rejoignent : la simulation les colore par paires, ce qui "
 "montre pourquoi deux arêtes à coller doivent avoir la même longueur. Un "
 "atelier te propose onze patrons de cube — certains se replient, d'autres pas "
 "— et tu paries avant de vérifier par l'animation. C'est l'exercice de devoir "
 "par excellence."),

texte("Aires et volume du pavé droit", """
Trois grandeurs se calculent sur un solide, et il ne faut pas les confondre.

### L'aire latérale

> C'est l'aire des **quatre faces verticales**, sans le dessus ni le dessous.
>
> **A_latérale = 2 × (L + l) × h**

D'où vient cette formule ? Les quatre faces latérales mises bout à bout forment
un rectangle dont la hauteur est h et dont la longueur est le **périmètre de la
base**, c'est-à-dire 2 × (L + l). C'est exactement ce que montre le patron.

### L'aire totale

> C'est l'aire latérale **plus les deux bases**.
>
> **A_totale = 2 × (L×l + L×h + l×h)**

Autrement dit : les six faces vont par paires, et on additionne les trois aires
différentes, chacune comptée deux fois.

### Le volume

> **V = L × l × h**

Le volume mesure **l'espace intérieur**. On l'exprime en **cm³**, **dm³**,
**m³**.

Pourquoi ce produit ? Imagine le pavé rempli de petits cubes de 1 cm d'arête :
il y en a L sur la longueur, l sur la largeur, h en hauteur. Soit L × l × h
petits cubes.

### Le cube

Tout se simplifie, puisque les trois dimensions sont égales :

> **A_latérale = 4 × c × c**
> **A_totale = 6 × c × c**
> **V = c × c × c**

### Volume et capacité

Voilà le lien le plus utile de la leçon :

> **1 L = 1 dm³** et **1 mL = 1 cm³**
> **1 m³ = 1 000 dm³ = 1 000 L**

Un litre d'eau remplit exactement un cube de 10 cm d'arête. Retiens cette
image : elle permet de retrouver toutes les conversions.

Et attention au tableau des volumes : **chaque case contient trois chiffres**,
parce qu'on passe d'une unité à la suivante en multipliant par 1 000.

### L'unité trahit l'erreur

> aire → **cm²**
> volume → **cm³**

Si l'on te demande combien de litres contient une citerne et que ta réponse est
en cm², tu as calculé une aire. Vérifie l'unité avant de rendre.

---

### Exercice corrigé

*Une citerne a la forme d'un pavé droit de 2 m de long, 1,5 m de large et 1 m
de haut.*
*1. Quel est son volume en m³ ?*
*2. Combien de litres peut-elle contenir ?*
*3. On veut la peindre à l'extérieur, fond compris. Quelle surface faut-il
peindre ?*

**Corrigé.**

**1.** V = L × l × h = 2 × 1,5 × 1 = **3 m³**.

**2.** 1 m³ = 1 000 L, donc 3 m³ = **3 000 litres**.
Pour fixer les idées : c'est trois mille bouteilles d'un litre.

**3.** On demande toute la surface extérieure : c'est l'**aire totale**.
A = 2 × (L×l + L×h + l×h)
A = 2 × (2×1,5 + 2×1 + 1,5×1)
A = 2 × (3 + 2 + 1,5) = 2 × 6,5 = **13 m²**.

Remarque les unités : le volume est en m³, la surface à peindre en m². Si l'on
avait demandé la peinture des seules parois verticales, on aurait pris l'aire
latérale : 2 × (2 + 1,5) × 1 = 7 m².
"""),

interactif("Simulation : remplir de petits cubes", "volume-pave",
 "Un pavé droit dont tu règles les trois dimensions, et qui se remplit de "
 "petits cubes d'un centimètre d'arête : tu les vois s'empiler rangée par "
 "rangée, étage par étage, et le compteur suit. Le produit L × l × h cesse "
 "d'être une formule et devient un dénombrement. Un second volet verse de "
 "l'eau dans le pavé et affiche la contenance en litres, pour que "
 "l'équivalence entre le décimètre cube et le litre se voie au lieu de "
 "s'apprendre. Un dernier atelier compare aire et volume sur le même solide, "
 "avec les unités."),

texte("Construire et reconnaître un patron", """
Un **patron** est la figure plane qui, pliée, redonne le solide.

### Ce qu'est un patron

> Le patron d'un pavé droit est une figure plane composée de ses **six faces
> juxtaposées**, qui se replient le long des arêtes sans chevauchement et sans
> trou.

Il permet de fabriquer réellement le solide en carton. Pour cela, on ajoute des
**languettes** — des marges de collage — mais elles ne font pas partie du
patron au sens mathématique.

### Comment en tracer un

Une méthode qui marche toujours :

> 1. Trace une **face centrale** : un rectangle L × l.
> 2. Construis **de part et d'autre de ses quatre côtés** les quatre faces
>    latérales, de largeur h.
> 3. Ajoute la **sixième face**, identique à la première, sur l'un des côtés
>    extérieurs.

Tu obtiens une croix. C'est le patron le plus simple, mais ce n'est pas le
seul.

### La condition de validité

> Les arêtes destinées à se coller par pliage doivent avoir **exactement la
> même longueur**.

C'est le seul vrai critère. Quand un patron proposé ne marche pas, c'est
toujours que deux arêtes à coller ne correspondent pas — ou que deux faces se
chevaucheraient.

### Les patrons du cube

Le cube a **onze patrons différents**, à rotation près. C'est un résultat
surprenant et qui vaut la peine d'être connu : on pourrait croire qu'il n'y en
a qu'un ou deux.

Comment reconnaître un patron valide sans le découper ?

> Compte d'abord les faces : s'il n'y en a pas exactement **six**, c'est
> éliminé.
> Repère ensuite les faces qui deviendront **opposées** : dans une bande de
> quatre carrés alignés, le premier et le troisième sont opposés, le deuxième
> et le quatrième aussi.
> Vérifie qu'aucune position n'est occupée deux fois.

Avec un peu d'habitude, cela se voit. Au début, découpe : c'est en pliant qu'on
apprend.

---

### Exercice corrigé

*1. Combien de faces un patron de pavé droit doit-il comporter ?*
*2. Un patron de pavé droit a deux faces de 4 cm × 3 cm, deux de 4 cm × 2 cm,
et deux de 3 cm × 2 cm. Quelles sont les dimensions du pavé ?*
*3. À quoi servent les languettes, et font-elles partie du patron ?*

**Corrigé.**

**1.** **Six**, ni plus ni moins. Un patron à cinq faces laisserait un trou ; à
sept, deux faces se chevaucheraient.

**2.** Les six faces vont par paires, et chaque paire correspond à deux des
trois dimensions. On lit : 4 et 3, 4 et 2, 3 et 2.
Les trois dimensions sont donc **4 cm, 3 cm et 2 cm**.
Vérification : les trois paires possibles de ces trois nombres sont bien
(4 ; 3), (4 ; 2) et (3 ; 2). Tout concorde.

**3.** Les languettes sont des **marges de collage** : elles permettent de
fixer les faces entre elles quand on fabrique le solide en carton. Elles sont
indispensables en travaux pratiques, mais **ne font pas partie du patron au
sens mathématique** — le patron est l'ensemble des six faces, et rien d'autre.
"""),

interactif("Simulation : ce patron se replie-t-il ?", "reconnaitre-patron",
 "Une série de figures en six carrés, et pour chacune une seule question : "
 "est-ce un patron de cube ? Tu paries, puis la simulation replie la figure "
 "devant toi — et quand cela rate, elle te montre exactement l'endroit où deux "
 "faces se chevauchent ou bien où il reste un trou. Elle te donne aussi la "
 "méthode pour répondre sans plier : compter les faces, puis repérer celles "
 "qui deviendront opposées. Dix-huit figures, dont les onze vrais patrons du "
 "cube mélangés à sept imposteurs."),

quiz("Quiz du chapitre 13", [
 {"question": "Combien d'arêtes possède un pavé droit ?",
  "choix": ["8", "12", "6", "4"], "bonne": 1,
  "explication": "Quatre horizontales en haut, quatre en bas, et quatre verticales. Il a aussi 6 faces et 8 sommets — comme le cube, qui n'est qu'un pavé particulier."},
 {"question": "Volume d'un pavé de 2 m × 1,5 m × 1 m :",
  "choix": ["4,5 m³", "3 m³", "13 m³", "6,5 m³"], "bonne": 1,
  "explication": "V = L × l × h. Imagine-le rempli de petits cubes d'un mètre d'arête : il y en a 2 sur la longueur, 1,5 sur la largeur et 1 en hauteur."},
 {"question": "Combien de litres dans 3 m³ ?",
  "choix": ["30 L", "3 000 L", "300 L", "3 L"], "bonne": 1,
  "explication": "1 m³ = 1 000 dm³ = 1 000 L. Un litre remplit exactement un cube de 10 cm d'arête : c'est l'image qui permet de retrouver toutes les conversions."},
 {"question": "Combien de patrons différents le cube possède-t-il ?",
  "choix": ["1", "11", "6", "Une infinité"], "bonne": 1,
  "explication": "C'est un résultat surprenant : on en imagine un ou deux, il y en a onze à rotation près."},
 {"question": "Quelle est la condition pour qu'un patron se replie correctement ?",
  "choix": ["Qu'il soit symétrique", "Que les arêtes destinées à se coller aient la même longueur", "Qu'il tienne sur une feuille", "Qu'il ait la forme d'une croix"], "bonne": 1,
  "explication": "C'est le seul vrai critère. Quand un patron ne marche pas, c'est toujours que deux arêtes à coller ne correspondent pas, ou que deux faces se chevaucheraient."},
 {"question": "Sur un dessin en perspective cavalière, peut-on mesurer les longueurs ?",
  "choix": ["Oui, toujours", "Non : la perspective déforme volontairement les longueurs et les angles", "Oui, sauf les arêtes cachées", "Seulement les arêtes verticales"], "bonne": 1,
  "explication": "On représente trois dimensions sur une feuille qui n'en a que deux : c'est le prix à payer. On raisonne sur les propriétés du solide, jamais sur le dessin."},
 {"question": "On veut peindre toute la surface extérieure d'une caisse. Que calcule-t-on ?",
  "choix": ["Le volume", "L'aire totale", "L'aire latérale", "Le périmètre"], "bonne": 1,
  "explication": "L'aire latérale ne compte que les quatre faces verticales. Pour tout l'extérieur, il faut y ajouter le dessus et le dessous."},
 {"question": "Quelle unité pour un volume ?",
  "choix": ["cm", "cm³", "cm²", "Peu importe"], "bonne": 1,
  "explication": "Une longueur en cm, une aire en cm², un volume en cm³. Si l'on te demande des litres et que ta réponse est en cm², tu as calculé une aire."},
]),

])


# ===================================================================== ch 14
ecrire(14, [

texte("Décrire un cylindre de révolution", """
Après le pavé, le solide rond : la boîte de conserve, le seau, le tuyau.

### Comment on l'engendre

> Un **cylindre de révolution** est le solide obtenu en faisant **tourner un
> rectangle autour de l'un de ses côtés**.

Ce côté devient l'**axe de révolution**. D'où le nom : le rectangle fait une
révolution complète, et balaie le cylindre.

### Ses éléments

> **deux bases** : des disques parallèles et identiques, de rayon **r** ;
> une **surface latérale** courbe ;
> une **hauteur h** : la distance entre les centres des deux bases ;
> un **axe** : la droite qui joint ces deux centres.

Remarque qu'il n'a **ni sommet ni arête** au sens du pavé. Les deux cercles qui
bordent les bases ne sont pas des arêtes : ce sont des courbes.

### Le patron : la grande surprise

C'est ici que le chapitre devient intéressant.

> Le patron d'un cylindre est fait de **deux disques** de rayon r, et d'un
> **rectangle**.

Un rectangle, oui. Prends une étiquette de boîte de conserve et décolle-la :
c'est un rectangle parfait.

Et ses dimensions ?

> sa **largeur** est la hauteur **h** du cylindre ;
> sa **longueur** est le **périmètre du disque de base**, soit **2 × π × r**.

Autrement dit, le rectangle doit faire exactement le tour du disque. C'est de
là que viendra la formule de l'aire latérale.

### Construire le patron

> 1. Trace un rectangle de largeur h et de longueur 2 × π × r. Calcule cette
>    longueur avant de tracer.
> 2. Trace deux disques de rayon r, l'un contre le grand côté du haut, l'autre
>    contre celui du bas.

L'erreur classique est de tracer un rectangle de longueur égale au **diamètre**
au lieu du périmètre : le patron est alors bien trop court et l'étiquette ne
fait pas le tour.

---

### Exercice corrigé

*Un cylindre a un rayon de 3 cm et une hauteur de 10 cm. On prend π ≈ 3,14.*
*1. Quelles sont les dimensions du rectangle de son patron ?*
*2. Combien de disques faut-il tracer, et de quel rayon ?*
*3. Un élève trace un rectangle de 6 cm sur 10 cm. Quelle erreur a-t-il faite ?*

**Corrigé.**

**1.** La largeur du rectangle est la hauteur du cylindre : **10 cm**.
Sa longueur est le périmètre du disque de base :
2 × π × r = 2 × 3,14 × 3 = **18,84 cm**.
Le rectangle mesure donc **18,84 cm sur 10 cm**.

**2.** **Deux disques**, de rayon **3 cm** chacun — les deux bases.

**3.** Il a pris le **diamètre** (2 × 3 = 6 cm) au lieu du **périmètre**
(18,84 cm). Son rectangle est donc trois fois trop court : enroulé autour du
disque, il n'en ferait même pas le tiers du tour.
Le réflexe à prendre : la longueur du rectangle, c'est **le tour** du disque,
donc il y a un π dedans.
"""),

figure("Le cylindre, son patron, et les trois formules", SVG_CYLINDRE),

interactif("Simulation : dérouler l'étiquette", "patron-cylindre",
 "Un cylindre dont tu règles le rayon et la hauteur, et un curseur qui déroule "
 "sa surface latérale comme on décolle une étiquette de boîte de conserve. Tu "
 "vois le rectangle apparaître, et sa longueur se mesurer exactement sur le "
 "tour du disque — le périmètre et le grand côté s'affichent côte à côte pour "
 "qu'on voie qu'ils sont égaux. Si tu construis un rectangle trop court, la "
 "simulation l'enroule quand même et te montre le trou qui reste. Un volet "
 "annexe fait tourner le rectangle autour de son côté pour engendrer le "
 "cylindre, à l'envers."),

texte("Aires et volume du cylindre", """
Trois formules, et toutes les trois se lisent sur le patron.

### L'aire latérale

> **A_latérale = 2 × π × r × h**

C'est simplement l'aire du rectangle du patron : longueur × largeur, soit
(2 × π × r) × h.

Rien à apprendre par cœur, donc, si tu as compris le patron.

### L'aire totale

> **A_totale = 2 × π × r × h + 2 × π × r × r**

L'aire latérale, plus les **deux disques** de base. Chaque disque vaut π × r × r,
et il y en a deux.

### Le volume

> **V = π × r × r × h**

C'est **l'aire de la base multipliée par la hauteur**. La même idée que pour le
pavé droit, où l'on faisait (L × l) × h : l'aire du fond, multipliée par la
hauteur.

Cette règle vaut pour tous les solides droits : **volume = aire de la base ×
hauteur**. Retiens-la, elle te servira pour le prisme en 5ème.

### Choisir la bonne formule

Comme toujours, l'énoncé dit ce qu'il veut :

> **« Combien de peinture pour le tour ? »** → aire latérale, en m².
> **« Combien d'étiquette, de couvercle et de fond ? »** → aire totale, en m².
> **« Combien de litres ? »** → volume, en dm³ ou en litres.

### Le piège du diamètre

Comme pour le cercle, si l'énoncé donne le **diamètre**, il faut le diviser par
deux avant tout calcul. Un seau de 40 cm de diamètre a un rayon de 20 cm, et
c'est 20 qui entre dans les formules.

---

### Exercice corrigé

*Un seau cylindrique a un diamètre de 30 cm et une hauteur de 40 cm. On prend
π ≈ 3,14.*
*1. Quel est son volume en cm³ ?*
*2. Combien de litres contient-il ?*
*3. Quelle est l'aire de sa surface latérale ?*

**Corrigé.**

**1.** D'abord le rayon : r = 30 / 2 = 15 cm.
V = π × r × r × h = 3,14 × 15 × 15 × 40
V = 3,14 × 225 × 40 = 3,14 × 9 000 = **28 260 cm³**.

**2.** 1 L = 1 dm³ = 1 000 cm³.
28 260 ÷ 1 000 = **28,26 litres**.
Un seau de 28 litres : c'est plausible pour un seau de cette taille, ce qui est
un bon signe.

**3.** A_latérale = 2 × π × r × h = 2 × 3,14 × 15 × 40
A = 6,28 × 600 = **3 768 cm²**.

Remarque les trois unités : cm³ pour le volume, litres pour la capacité, cm²
pour l'aire. Une réponse dans la mauvaise unité est une réponse fausse.
"""),

interactif("Simulation : le seau qui se remplit", "volume-cylindre",
 "Un cylindre dont tu règles le rayon et la hauteur, et de l'eau qui monte "
 "dedans pendant qu'un compteur affiche les litres. La simulation dessine à "
 "côté le disque de base pavé de petits carrés et montre que le volume n'est "
 "rien d'autre que cette aire répétée sur toute la hauteur. Un atelier de "
 "problèmes concrets suit — un fût, une citerne, un tuyau — et il commence "
 "toujours par te demander si l'énoncé donne le rayon ou le diamètre, parce "
 "que c'est là que se perdent la plupart des points."),

quiz("Quiz du chapitre 14", [
 {"question": "Quelle est la forme de la surface latérale d'un cylindre, une fois dépliée ?",
  "choix": ["Un disque", "Un rectangle", "Un triangle", "Un secteur de cercle"], "bonne": 1,
  "explication": "Décolle l'étiquette d'une boîte de conserve : c'est un rectangle parfait. Le secteur de cercle, lui, est le patron latéral du cône, que tu verras en 4ème."},
 {"question": "Quelle est la longueur du rectangle dans le patron d'un cylindre ?",
  "choix": ["Le diamètre de la base", "Le périmètre de la base, soit 2 × π × r", "Le rayon", "La hauteur"], "bonne": 1,
  "explication": "Le rectangle doit faire exactement le tour du disque. Prendre le diamètre donne un rectangle trois fois trop court."},
 {"question": "Volume d'un cylindre de rayon r et de hauteur h :",
  "choix": ["2 × π × r × h", "π × r × r × h", "π × r × h", "2 × π × r × r"], "bonne": 1,
  "explication": "C'est l'aire de la base multipliée par la hauteur. La règle vaut pour tous les solides droits : volume = aire de la base × hauteur."},
 {"question": "Un seau a 30 cm de diamètre. Que vaut r dans les formules ?",
  "choix": ["30 cm", "15 cm", "60 cm", "3,14 cm"], "bonne": 1,
  "explication": "Le rayon est la moitié du diamètre. Oublier de diviser est l'erreur qui coûte le plus de points dans tout ce chapitre."},
 {"question": "Comment un cylindre de révolution est-il engendré ?",
  "choix": ["En empilant des disques", "En faisant tourner un rectangle autour de l'un de ses côtés", "En pliant un rectangle", "En découpant un cône"], "bonne": 1,
  "explication": "D'où le mot « révolution » : le rectangle fait un tour complet et balaie le solide. Le côté autour duquel il tourne devient l'axe."},
 {"question": "28 260 cm³, combien de litres ?",
  "choix": ["282,6 L", "28,26 L", "2 826 L", "2,826 L"], "bonne": 1,
  "explication": "1 L = 1 dm³ = 1 000 cm³, donc on divise par 1 000. Et le bon sens confirme : 28 litres, c'est plausible pour un seau."},
 {"question": "Combien d'arêtes possède un cylindre ?",
  "choix": ["2", "Aucune : les cercles des bases sont des courbes, pas des arêtes", "12", "1"], "bonne": 1,
  "explication": "Il n'a ni sommet ni arête au sens du pavé droit. C'est un solide rond, et son vocabulaire est différent."},
 {"question": "D'où vient la formule de l'aire latérale, 2 × π × r × h ?",
  "choix": ["Il faut l'apprendre par cœur", "C'est l'aire du rectangle du patron : sa longueur 2πr multipliée par sa largeur h", "C'est l'aire des deux disques", "C'est le volume divisé par r"], "bonne": 1,
  "explication": "Les trois formules du cylindre se lisent sur le patron. Comprendre le patron dispense de les retenir."},
]),

])
