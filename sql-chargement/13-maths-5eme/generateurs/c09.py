# -*- coding: utf-8 -*-
"""Fin du module 7 — chapitres 9 à 12 : polygones, symétries, angles, cercle."""
from build5 import texte, figure, interactif, quiz, ecrire

# ===========================================================================
# Chapitre 9 — Les polygones
# ===========================================================================

ecrire(9, [
    texte("Reconnaître les polygones", """
Un polygone est une figure fermée formée de segments. On le nomme par son nombre de côtés.

Trois côtés : triangle. Quatre : quadrilatère. Cinq : **pentagone**. Six : **hexagone**. Huit : **octogone**.

Un polygone est **régulier** quand tous ses côtés ont la même longueur **et** tous ses angles la même mesure. Il faut les deux conditions : un losange a quatre côtés égaux mais n'est pas régulier, parce que ses angles diffèrent.

Pour un polygone régulier à $n$ côtés, l'**angle au centre** vaut :

$$\\frac{360°}{n}$$

C'est l'angle qui sépare deux sommets consécutifs vus depuis le centre. Pour l'hexagone, $360 \\div 6 = 60°$ ; pour l'octogone, $360 \\div 8 = 45°$.

Cette formule donne une méthode de construction : on trace un cercle et on reporte l'angle au centre autant de fois qu'il y a de côtés.

**Exercice corrigé**

Quel est l'angle au centre d'un pentagone régulier ? Comment le construire dans un cercle ?

*Correction.* Pour $n = 5$ :

$$\\frac{360°}{5} = 72°$$

Pour le construire, on trace un cercle de centre $O$, on place un premier point $A$ sur le cercle, puis on reporte au rapporteur un angle de 72° depuis $[OA]$ pour obtenir $B$, et ainsi de suite.

Contrôle : $5 \\times 72 = 360$. On revient exactement au point de départ, ce qui prouve que la construction se referme.
"""),

    interactif("Simulation : l'angle au centre", "polygone-regulier-5",
               "Choisis le nombre de côtés et regarde l'angle au centre se calculer. Reporte-le tout autour du cercle jusqu'à refermer le polygone."),

    texte("Les caractérisations du parallélogramme", """
Un quadrilatère est un parallélogramme lorsque ses côtés opposés sont parallèles. Mais pour **démontrer** qu'une figure en est un, tu disposes de quatre portes d'entrée, et il suffit d'en franchir une seule.

Un quadrilatère est un parallélogramme si :

ses côtés opposés sont parallèles deux à deux ;

ou ses côtés opposés sont de même longueur deux à deux ;

ou ses **diagonales se coupent en leur milieu** ;

ou ses angles opposés sont égaux — et alors deux angles consécutifs sont supplémentaires, leur somme vaut 180°.

La troisième est la plus utile en exercice : une seule vérification, sur le point d'intersection des diagonales.

Et la famille se précise : avec un angle droit, c'est un **rectangle** ; avec deux côtés consécutifs égaux, un **losange** ; avec les deux, un **carré**.

**Exercice corrigé**

$ABCD$ est un quadrilatère dont les diagonales $[AC]$ et $[BD]$ se coupent en leur milieu $O$. De plus, $AC = BD$. Quelle est la nature précise de $ABCD$ ?

*Correction.* Les diagonales se coupent en leur milieu, donc $ABCD$ est un **parallélogramme**.

De plus, ses diagonales sont de même longueur. Or un parallélogramme dont les diagonales sont égales est un **rectangle**.

$ABCD$ est donc un rectangle. Il faudrait en plus des diagonales perpendiculaires pour que ce soit un carré.
"""),

    interactif("Simulation : la famille des quadrilatères", "famille-quadrilateres-5",
               "Déforme le quadrilatère et surveille les quatre caractérisations. Le nom de la figure change dès qu'une condition s'ajoute."),

    texte("Trapèzes, axes et centres de symétrie", """
Un **trapèze** est un quadrilatère qui a au moins deux côtés opposés parallèles. Ces deux côtés s'appellent les bases.

Le **trapèze isocèle** a en plus ses deux côtés non parallèles de même longueur. Il possède alors **un axe de symétrie** : la médiatrice de ses bases.

Attention : un trapèze isocèle n'a pas de centre de symétrie. Avoir un axe et avoir un centre sont deux choses différentes.

Résumons pour les figures du programme.

Le parallélogramme a un centre de symétrie — le point d'intersection des diagonales — mais aucun axe.

Le rectangle a un centre et deux axes ; le losange, un centre et deux axes ; le carré, un centre et quatre axes.

L'hexagone régulier a un centre et six axes ; l'octogone régulier, un centre et huit axes.

**Exercice corrigé**

Combien d'axes de symétrie possède un hexagone régulier ? A-t-il un centre de symétrie ?

*Correction.* L'hexagone régulier possède **six axes de symétrie** : trois passent par deux sommets opposés, et trois par les milieux de deux côtés opposés.

Il possède aussi un **centre de symétrie**, le centre du cercle qui le circonscrit. En effet, un demi-tour autour de ce point ramène la figure sur elle-même.

Règle générale utile : un polygone régulier à $n$ côtés a $n$ axes de symétrie, et il a un centre de symétrie seulement si $n$ est **pair**. Le triangle équilatéral, avec $n = 3$, n'en a donc pas.
"""),

    interactif("Simulation : axes et centre d'un polygone", "symetries-polygones",
               "Fais tourner ou replier la figure. Compte les axes, puis vérifie si le demi-tour la ramène sur elle-même."),

    texte("Les aires du parallélogramme et du trapèze", """
Deux formules nouvelles, et dans les deux cas un découpage explique tout.

**Le parallélogramme.**

$$\\mathcal{A} = \\text{base} \\times \\text{hauteur}$$

Pourquoi ? Découpe le triangle qui dépasse à droite et glisse-le à gauche : tu obtiens un rectangle de mêmes base et hauteur. Rien n'a été ajouté ni enlevé, donc l'aire est la même.

La hauteur est le segment perpendiculaire entre les deux bases, **pas le côté oblique**. C'est l'erreur qui coûte le plus de points.

**Le trapèze.**

$$\\mathcal{A} = \\frac{(B + b) \\times h}{2}$$

où $B$ et $b$ sont les deux bases et $h$ la hauteur. Autrement dit : la moyenne des deux bases, multipliée par la hauteur.

Pourquoi ? Deux trapèzes identiques, dont l'un retourné, s'assemblent en un parallélogramme de base $B + b$ et de hauteur $h$. Le trapèze en est la moitié.

**Exercice corrigé**

Un champ a la forme d'un trapèze dont les bases mesurent 25 m et 15 m, et la hauteur 12 m. Quelle est son aire ?

*Correction.*

$$\\mathcal{A} = \\frac{(25 + 15) \\times 12}{2} = \\frac{40 \\times 12}{2} = \\frac{480}{2} = 240$$

**L'aire du champ est de 240 m².**

Contrôle de bon sens : le trapèze est compris entre un rectangle de 15 m sur 12 m (180 m²) et un de 25 m sur 12 m (300 m²). Nos 240 m² sont bien entre les deux.
"""),

    interactif("Simulation : découper pour trouver l'aire", "aires-parallelogramme-trapeze",
               "Fais glisser le triangle du parallélogramme, puis retourne un second trapèze pour fabriquer le parallélogramme. Les formules se construisent sous tes yeux."),

    quiz("Quiz du chapitre 9", [
        {"question": "Quel est l'angle au centre d'un pentagone régulier ?",
         "choix": ["60°", "72°", "45°", "108°"],
         "bonne": 1,
         "explication": "360 ÷ 5 = 72°. La valeur 108° est l'angle intérieur du pentagone, pas l'angle au centre."},
        {"question": "Un quadrilatère dont les diagonales se coupent en leur milieu est :",
         "choix": ["un trapèze", "un parallélogramme", "forcément un carré", "un polygone régulier"],
         "bonne": 1,
         "explication": "C'est l'une des quatre caractérisations du parallélogramme, et la plus rapide à vérifier."},
        {"question": "Un parallélogramme dont les diagonales sont de même longueur est :",
         "choix": ["un losange", "un rectangle", "un trapèze", "un carré"],
         "bonne": 1,
         "explication": "Des diagonales égales donnent un rectangle. Il faudrait en plus qu'elles soient perpendiculaires pour avoir un carré."},
        {"question": "Combien d'axes de symétrie a un hexagone régulier ?",
         "choix": ["3", "6", "2", "une infinité"],
         "bonne": 1,
         "explication": "Un polygone régulier à n côtés a n axes de symétrie, donc six ici."},
        {"question": "L'aire d'un trapèze de bases 25 m et 15 m et de hauteur 12 m vaut :",
         "choix": ["480 m²", "240 m²", "300 m²", "40 m²"],
         "bonne": 1,
         "explication": "(25 + 15) × 12 ÷ 2 = 240 m². Oublier de diviser par 2 donne 480."},
    ]),
])

# ===========================================================================
# Chapitre 10 — Les symétries et leurs propriétés
# ===========================================================================

ecrire(10, [
    texte("Ce que les symétries conservent", """
La symétrie centrale et la symétrie orthogonale ont une propriété commune, et c'est la plus utile : elles **conservent** presque tout.

Elles conservent les **distances** : si $A'$ et $B'$ sont les images de $A$ et $B$, alors $A'B' = AB$.

Elles conservent les **mesures d'angles**.

Elles conservent l'**alignement** : trois points alignés ont des images alignées.

Elles conservent le **parallélisme** et l'**orthogonalité** : deux droites parallèles ont des images parallèles.

Elles conservent donc les **formes** et les **aires**. L'image d'un cercle est un cercle de même rayon, l'image d'un triangle rectangle est un triangle rectangle.

Ce qu'elles ne conservent pas, c'est la position — et, pour la symétrie orthogonale, le **sens** : la figure est retournée, comme dans un miroir.

**Exercice corrigé**

$ABC$ est un triangle rectangle en $B$ avec $AB = 3$ cm et $BC = 4$ cm. On construit son symétrique $A'B'C'$ par rapport à un point $O$. Que peut-on dire de $A'B'C'$ sans faire aucune mesure ?

*Correction.* La symétrie centrale conserve les distances, donc $A'B' = 3$ cm et $B'C' = 4$ cm.

Elle conserve les mesures d'angles, donc $A'B'C'$ est **rectangle en $B'$**.

Elle conserve les aires : celle de $A'B'C'$ vaut $\\dfrac{3 \\times 4}{2} = 6$ cm², comme celle de $ABC$.

Aucune mesure n'a été nécessaire : tout découle des propriétés de conservation. C'est exactement ce que le correcteur attend.
"""),

    interactif("Simulation : ce qui se conserve", "symetries-conservation",
               "Construis l'image d'une figure, puis mesure longueurs, angles et aire des deux côtés. Cherche ce qui change : il n'y a presque rien."),

    texte("Le tableau de correspondance", """
Quand une figure est transformée, le plus sûr est d'écrire un **tableau de correspondance** : chaque élément de la figure de départ, et son image.

| Figure de départ | $A$ | $B$ | $C$ | $[AB]$ | $(AC)$ | $\\widehat{ABC}$ |
|---|---|---|---|---|---|---|
| Image | $A'$ | $B'$ | $C'$ | $[A'B']$ | $(A'C')$ | $\\widehat{A'B'C'}$ |

Ce tableau n'est pas une formalité : c'est l'outil qui permet de **justifier** une propriété. Une rédaction d'examen ressemble à ceci.

« Par la symétrie de centre $O$, $[AB]$ a pour image $[A'B']$. Or la symétrie centrale conserve les distances. Donc $A'B' = AB = 5$ cm. »

Trois phrases : ce qui se correspond, la propriété utilisée, la conclusion. C'est ce triplet que le barème récompense.

**Exercice corrigé**

$ABCD$ est un parallélogramme. On note $A'$, $B'$, $C'$ et $D'$ les images de ses sommets par la symétrie de centre $O$. Démontre que $A'B'C'D'$ est aussi un parallélogramme.

*Correction.* Dressons le tableau : $(AB)$ a pour image $(A'B')$, et $(DC)$ a pour image $(D'C')$.

Or $ABCD$ est un parallélogramme, donc $(AB)$ et $(DC)$ sont parallèles.

Et la symétrie centrale conserve le parallélisme. Donc $(A'B')$ et $(D'C')$ sont parallèles.

Le même raisonnement appliqué à $(AD)$ et $(BC)$ montre que $(A'D')$ et $(B'C')$ sont parallèles.

Les côtés opposés de $A'B'C'D'$ sont donc parallèles deux à deux : **$A'B'C'D'$ est un parallélogramme**.
"""),

    interactif("Simulation : rédiger une justification", "tableau-correspondance",
               "Assemble la justification en trois morceaux : la correspondance, la propriété de conservation, la conclusion. Les morceaux mal placés sont refusés."),

    texte("Reconnaître axes et centres d'une configuration", """
Devant une figure, pose-toi deux questions.

**Y a-t-il un axe ?** Imagine que tu replies la feuille. Si les deux moitiés se superposent exactement, le pli est un axe de symétrie.

**Y a-t-il un centre ?** Imagine que tu fais tourner la figure d'un demi-tour autour d'un point. Si elle retombe sur elle-même, ce point est un centre de symétrie.

Les deux sont indépendants. Le parallélogramme a un centre sans axe ; le trapèze isocèle et le triangle isocèle ont un axe sans centre ; le rectangle a les deux ; le triangle quelconque n'a ni l'un ni l'autre.

Un repère rapide : si une figure a un centre de symétrie, alors chaque point a son « vis-à-vis » de l'autre côté du centre, à la même distance. Cherche les paires.

**Exercice corrigé**

Pour chacune de ces figures, dis si elle possède un axe de symétrie, un centre, les deux ou aucun : un losange, un triangle isocèle non équilatéral, un parallélogramme quelconque.

*Correction.* Le **losange** possède deux axes — ses diagonales — et un centre, leur point d'intersection. Il a donc les deux.

Le **triangle isocèle** possède un axe, la médiatrice de sa base. Mais aucun centre : un demi-tour le mettrait la pointe en bas.

Le **parallélogramme quelconque** possède un centre, l'intersection de ses diagonales, mais aucun axe. C'est le cas qui surprend le plus.
"""),

    interactif("Simulation : axe, centre, ou ni l'un ni l'autre", "axes-centres-configuration",
               "Pour chaque figure, essaie le pli puis le demi-tour. Parie avant de tester, et compare."),

    quiz("Quiz du chapitre 10", [
        {"question": "Les symétries conservent toutes ces grandeurs, sauf :",
         "choix": ["les longueurs", "les mesures d'angles", "la position des points", "les aires"],
         "bonne": 2,
         "explication": "C'est justement la position qui change : tout le reste est conservé."},
        {"question": "L'image d'un triangle rectangle par une symétrie centrale est :",
         "choix": ["un triangle rectangle de mêmes dimensions", "un triangle quelconque", "un triangle plus petit", "un triangle isocèle"],
         "bonne": 0,
         "explication": "Les distances et les angles sont conservés, donc la figure image est superposable à la figure de départ."},
        {"question": "Dans une justification, après avoir dressé le tableau de correspondance, il faut :",
         "choix": ["mesurer la figure", "citer la propriété de conservation utilisée", "refaire le dessin", "calculer l'aire"],
         "bonne": 1,
         "explication": "Correspondance, propriété, conclusion : c'est ce triplet que le barème récompense, et la mesure ne démontre rien."},
        {"question": "Le parallélogramme quelconque possède :",
         "choix": ["un centre et deux axes", "un centre, mais aucun axe", "deux axes, mais aucun centre", "ni centre ni axe"],
         "bonne": 1,
         "explication": "Son centre est l'intersection des diagonales. Il faudrait un angle droit ou des côtés égaux pour obtenir des axes."},
        {"question": "Le triangle isocèle non équilatéral possède :",
         "choix": ["un axe, mais aucun centre", "un centre, mais aucun axe", "trois axes", "un centre et un axe"],
         "bonne": 0,
         "explication": "Son axe est la médiatrice de sa base. Un demi-tour le retournerait, donc il n'a pas de centre."},
    ]),
])

# ===========================================================================
# Chapitre 11 — Les angles
# ===========================================================================

ecrire(11, [
    texte("Angles complémentaires et supplémentaires", """
Deux mots à ne jamais confondre, et une astuce pour les retenir.

Deux angles sont **complémentaires** quand la somme de leurs mesures vaut **90°**.

Deux angles sont **supplémentaires** quand la somme de leurs mesures vaut **180°**.

L'astuce : dans l'alphabet, C vient avant S, et 90 vient avant 180. Complémentaire pour le plus petit, supplémentaire pour le plus grand.

Tu rencontres déjà ces notions sans le savoir. Dans un triangle rectangle, les deux angles aigus sont complémentaires. Et deux angles adjacents qui forment un angle plat sont supplémentaires.

**Exercice corrigé**

Un angle mesure 37°. Quel est son complémentaire ? Son supplémentaire ?

*Correction.* Le complémentaire vaut $90° - 37° = 53°$.

Le supplémentaire vaut $180° - 37° = 143°$.

Vérification : $37 + 53 = 90$, et $37 + 143 = 180$. Les deux sont justes.

Remarque : un angle obtus n'a pas de complémentaire, puisqu'il dépasse déjà 90° à lui seul.
"""),

    interactif("Simulation : complémentaire ou supplémentaire", "complementaire-supplementaire",
               "Règle un angle et observe son complémentaire et son supplémentaire se calculer. Repère à partir de quelle mesure le complémentaire disparaît."),

    texte("Les angles opposés par le sommet", """
Quand deux droites se coupent, elles forment quatre angles.

Deux angles sont **opposés par le sommet** lorsqu'ils ont le même sommet et que leurs côtés sont dans le prolongement l'un de l'autre. Ils sont alors « en face » l'un de l'autre.

**Propriété : deux angles opposés par le sommet ont la même mesure.**

La démonstration tient en deux lignes. Les angles $\\widehat{1}$ et $\\widehat{2}$ sont adjacents et forment un angle plat, donc $\\widehat{1} + \\widehat{2} = 180°$. De même $\\widehat{2} + \\widehat{3} = 180°$. Les deux sommes étant égales, on en déduit $\\widehat{1} = \\widehat{3}$.

Attention à ne pas confondre avec les angles simplement adjacents, qui sont côte à côte et dont la somme vaut 180°, pas les mesures.

**Exercice corrigé**

Deux droites se coupent et forment un angle de 65°. Donne les mesures des trois autres angles.

*Correction.* L'angle opposé par le sommet à celui de 65° mesure lui aussi **65°**.

Les deux autres angles sont adjacents à celui de 65° et forment avec lui un angle plat :

$$180° - 65° = 115°$$

Ils mesurent donc **115°** chacun, et ils sont opposés par le sommet entre eux.

Contrôle : $65 + 115 + 65 + 115 = 360°$, ce qui est bien le tour complet.
"""),

    interactif("Simulation : les quatre angles de deux sécantes", "angles-opposes-sommet",
               "Fais pivoter l'une des deux droites. Deux couleurs apparaissent, et les angles de même couleur gardent toujours la même mesure."),

    texte("Deux parallèles coupées par une sécante", """
C'est la configuration la plus rentable du programme : elle sert à **calculer** des angles, mais aussi à **démontrer** que deux droites sont parallèles.

Quand deux droites sont coupées par une sécante, trois couples portent un nom.

Les angles **alternes-internes** sont entre les deux droites, de part et d'autre de la sécante.

Les angles **alternes-externes** sont à l'extérieur des deux droites, de part et d'autre de la sécante.

Les angles **correspondants** sont du même côté de la sécante, l'un à l'intérieur et l'autre à l'extérieur.

**Propriété directe.** Si les deux droites sont **parallèles**, alors les angles alternes-internes sont égaux, les alternes-externes aussi, et les correspondants aussi.

**Propriété réciproque.** Si deux de ces angles sont égaux, alors les deux droites **sont parallèles**.

C'est cette réciproque qui sert à démontrer un parallélisme sans règle ni équerre.

**Exercice corrigé**

Les droites $(d)$ et $(d')$ sont coupées par une sécante. Un angle alterne-interne mesure 72°, l'autre mesure 72° également. Que peut-on conclure ? Et si le second mesurait 68° ?

*Correction.* Les angles alternes-internes sont égaux, donc d'après la réciproque, **$(d)$ et $(d')$ sont parallèles**.

Si le second mesurait 68°, les angles alternes-internes seraient différents. On en conclurait que **les deux droites ne sont pas parallèles** : elles finiront par se couper, même loin de la figure.
"""),

    interactif("Simulation : alternes-internes et correspondants", "angles-paralleles-secante",
               "Incline l'une des deux droites et surveille les couples d'angles. Cherche le moment exact où ils redeviennent égaux : c'est le parallélisme."),

    figure("Les trois couples d'angles d'une sécante", """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 230" width="400" height="230">
  <rect x="0" y="0" width="400" height="230" fill="#ffffff"/>
  <line x1="30" y1="75" x2="370" y2="75" stroke="#334155" stroke-width="2"/>
  <line x1="30" y1="165" x2="370" y2="165" stroke="#334155" stroke-width="2"/>
  <line x1="110" y1="20" x2="290" y2="215" stroke="#b91c1c" stroke-width="2"/>
  <text x="378" y="79" font-size="11" fill="#334155">(d)</text>
  <text x="378" y="169" font-size="11" fill="#334155">(d')</text>
  <text x="296" y="213" font-size="11" fill="#7f1d1d">sécante</text>
  <circle cx="161" cy="75" r="3.5" fill="#0f172a"/>
  <circle cx="244" cy="165" r="3.5" fill="#0f172a"/>
  <text x="172" y="96" font-size="10" fill="#1e3a8a">a</text>
  <text x="222" y="152" font-size="10" fill="#1e3a8a">a'</text>
  <text x="128" y="66" font-size="10" fill="#14532d">b</text>
  <text x="258" y="186" font-size="10" fill="#14532d">b'</text>
  <text x="178" y="66" font-size="10" fill="#92400e">c</text>
  <text x="262" y="156" font-size="10" fill="#92400e">c'</text>
  <text x="30" y="30" font-size="10" fill="#1e3a8a">a et a' : alternes-internes</text>
  <text x="30" y="44" font-size="10" fill="#14532d">b et b' : alternes-externes</text>
  <text x="30" y="58" font-size="10" fill="#92400e">c et c' : correspondants</text>
  <text x="30" y="225" font-size="9" fill="#475569">Si (d) et (d') sont parallèles, les angles de chaque couple sont égaux.</text>
</svg>"""),

    quiz("Quiz du chapitre 11", [
        {"question": "Deux angles complémentaires ont une somme de :",
         "choix": ["90°", "180°", "360°", "45°"],
         "bonne": 0,
         "explication": "Complémentaires : 90°. Supplémentaires : 180°. C vient avant S, comme 90 avant 180."},
        {"question": "Le supplémentaire d'un angle de 37° mesure :",
         "choix": ["53°", "143°", "323°", "37°"],
         "bonne": 1,
         "explication": "180 − 37 = 143°. La valeur 53° serait son complémentaire."},
        {"question": "Deux angles opposés par le sommet :",
         "choix": ["sont supplémentaires", "ont la même mesure", "sont complémentaires", "sont toujours droits"],
         "bonne": 1,
         "explication": "Ils sont égaux. Ce sont les angles adjacents, eux, dont la somme vaut 180°."},
        {"question": "Deux droites se coupent en formant un angle de 65°. Les deux angles adjacents mesurent :",
         "choix": ["65°", "25°", "115°", "295°"],
         "bonne": 2,
         "explication": "180 − 65 = 115°. Les quatre angles font bien 65 + 115 + 65 + 115 = 360°."},
        {"question": "Si deux angles alternes-internes sont égaux, alors :",
         "choix": ["les droites sont perpendiculaires", "les droites sont parallèles", "les droites sont sécantes", "on ne peut rien conclure"],
         "bonne": 1,
         "explication": "C'est la propriété réciproque, et c'est elle qui permet de démontrer un parallélisme sans instrument."},
    ]),
])

# ===========================================================================
# Chapitre 12 — Le cercle
# ===========================================================================

ecrire(12, [
    texte("Le cercle circonscrit à un triangle", """
Le **cercle circonscrit** à un triangle est le cercle qui passe par ses trois sommets.

Tout triangle en possède un, et un seul. Pour en trouver le centre, on utilise la caractérisation de la médiatrice.

Le centre doit être à égale distance de $A$ et de $B$ : il est donc sur la médiatrice de $[AB]$. Il doit aussi être à égale distance de $B$ et de $C$ : il est donc sur la médiatrice de $[BC]$.

Le centre est donc le **point d'intersection des médiatrices** des côtés. Et comme il est alors automatiquement à égale distance de $A$ et de $C$, la troisième médiatrice y passe aussi : les trois médiatrices d'un triangle sont concourantes.

Le rayon est la distance de ce centre à n'importe lequel des trois sommets.

**Cas particulier à connaître.** Dans un triangle **rectangle**, le centre du cercle circonscrit est le **milieu de l'hypoténuse**. L'hypoténuse en est donc un diamètre.

**Exercice corrigé**

$ABC$ est un triangle rectangle en $A$, avec $BC = 10$ cm. Où se trouve le centre de son cercle circonscrit, et quel est son rayon ?

*Correction.* Le triangle est rectangle en $A$, donc son hypoténuse est $[BC]$, le côté opposé à l'angle droit.

Le centre du cercle circonscrit est donc le **milieu $O$ de $[BC]$**.

Le rayon vaut la moitié de l'hypoténuse :

$$r = \\frac{BC}{2} = \\frac{10}{2} = 5 \\text{ cm}$$

Et l'on a $OA = OB = OC = 5$ cm, ce qui donne au passage une propriété utile : dans un triangle rectangle, la médiane issue de l'angle droit mesure la moitié de l'hypoténuse.
"""),

    interactif("Simulation : le cercle circonscrit", "cercle-circonscrit",
               "Déplace les sommets et regarde les trois médiatrices se croiser en un seul point. Rends le triangle rectangle : le centre glisse sur l'hypoténuse."),

    texte("Les positions relatives de deux cercles", """
Deux cercles $\\mathcal{C}(O ; r)$ et $\\mathcal{C}'(O' ; r')$, avec $r \\geqslant r'$, peuvent se placer de cinq façons. Tout se décide en comparant la distance $OO'$ aux deux sommes et différences des rayons.

**Disjoints extérieurement** : $OO' > r + r'$. Ils sont l'un à côté de l'autre, sans se toucher. Aucun point commun.

**Tangents extérieurement** : $OO' = r + r'$. Ils se touchent en un seul point, et chacun reste à l'extérieur de l'autre.

**Sécants** : $r - r' < OO' < r + r'$. Ils se coupent en deux points.

**Tangents intérieurement** : $OO' = r - r'$. Le petit touche le grand de l'intérieur, en un seul point.

**Disjoints intérieurement** : $OO' < r - r'$. Le petit est entièrement à l'intérieur du grand, sans le toucher.

La méthode est toujours la même : calcule $r + r'$, calcule $r - r'$, et place $OO'$ par rapport à ces deux nombres.

**Exercice corrigé**

Deux cercles ont pour rayons $r = 7$ cm et $r' = 3$ cm, et leurs centres sont distants de $OO' = 10$ cm. Quelle est leur position relative ? Et si $OO' = 5$ cm ?

*Correction.* Calculons les repères : $r + r' = 10$ cm et $r - r' = 4$ cm.

Premier cas : $OO' = 10 = r + r'$. Les cercles sont **tangents extérieurement** : ils se touchent en un seul point.

Second cas : $OO' = 5$ cm. On a $4 < 5 < 10$, donc $r - r' < OO' < r + r'$. Les cercles sont **sécants** : ils se coupent en deux points.
"""),

    interactif("Simulation : deux cercles qui se rapprochent", "positions-deux-cercles",
               "Fais varier la distance entre les centres et les deux rayons. Les cinq positions défilent, et les valeurs charnières s'affichent."),

    texte("Tangente et vocabulaire du cercle", """
Révisons et complétons le vocabulaire.

Le **rayon** relie le centre à un point du cercle. Le **diamètre** traverse le cercle en passant par le centre, et vaut deux fois le rayon.

Une **corde** joint deux points du cercle sans passer forcément par le centre. Le diamètre est la plus longue des cordes.

Un **arc** est une portion du cercle entre deux points.

Une **tangente** est une droite qui touche le cercle en un seul point. Propriété essentielle : **la tangente est perpendiculaire au rayon** mené au point de contact.

Pour un point $M$ et un cercle de centre $O$ et de rayon $r$, trois positions : $M$ est à l'intérieur si $OM < r$, sur le cercle si $OM = r$, à l'extérieur si $OM > r$.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 6 cm. La droite $(d)$ est tangente au cercle en $T$. Que vaut $OT$, et quel est l'angle entre $(OT)$ et $(d)$ ?

*Correction.* Le point $T$ appartient au cercle, donc $OT$ est un rayon :

$$OT = 6 \\text{ cm}$$

La tangente étant perpendiculaire au rayon mené au point de contact, l'angle entre $(OT)$ et $(d)$ est un **angle droit**, soit 90°.

Conséquence pratique : $T$ est le point de $(d)$ le plus proche de $O$. Tout autre point de la tangente est à plus de 6 cm du centre, donc à l'extérieur du cercle.
"""),

    interactif("Simulation : dedans, dessus, dehors", "cercle-tangente-position",
               "Déplace un point et une droite autour du cercle. Surveille la distance au centre et l'angle au point de contact."),

    quiz("Quiz du chapitre 12", [
        {"question": "Le centre du cercle circonscrit à un triangle est le point d'intersection :",
         "choix": ["des médianes", "des hauteurs", "des médiatrices", "des bissectrices"],
         "bonne": 2,
         "explication": "Le centre doit être à égale distance des trois sommets, ce qui est exactement la caractérisation des médiatrices."},
        {"question": "Dans un triangle rectangle, le centre du cercle circonscrit est :",
         "choix": ["le sommet de l'angle droit", "le milieu de l'hypoténuse", "le centre de gravité", "en dehors du triangle"],
         "bonne": 1,
         "explication": "L'hypoténuse est un diamètre du cercle circonscrit, donc son milieu en est le centre."},
        {"question": "Un triangle rectangle a une hypoténuse de 10 cm. Le rayon de son cercle circonscrit vaut :",
         "choix": ["10 cm", "5 cm", "20 cm", "on ne peut pas savoir"],
         "bonne": 1,
         "explication": "Le rayon est la moitié de l'hypoténuse : 5 cm."},
        {"question": "Deux cercles de rayons 7 cm et 3 cm ont leurs centres distants de 10 cm. Ils sont :",
         "choix": ["sécants", "tangents extérieurement", "disjoints extérieurement", "tangents intérieurement"],
         "bonne": 1,
         "explication": "OO' = 10 = 7 + 3, exactement la somme des rayons : les cercles se touchent en un seul point, de l'extérieur."},
        {"question": "Une tangente à un cercle est perpendiculaire :",
         "choix": ["à une corde", "au diamètre horizontal", "au rayon mené au point de contact", "à toutes les cordes"],
         "bonne": 2,
         "explication": "C'est la propriété fondamentale de la tangente, et elle fait du point de contact le point le plus proche du centre."},
    ]),
])
