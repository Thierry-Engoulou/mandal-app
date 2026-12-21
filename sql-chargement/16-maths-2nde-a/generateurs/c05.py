# -*- coding: utf-8 -*-
"""2nde A, module 18 : proportionnalite, statistiques, denombrement."""
from build2a import texte, figure, interactif, quiz, ecrire

ecrire(5, [
    texte("Reconnaître et modéliser une proportionnalité", """
Une situation est proportionnelle lorsqu'on passe d'une grandeur à l'autre en multipliant toujours par le même nombre, le **coefficient de proportionnalité**.

Le test reste le même qu'au collège : tous les quotients d'une ligne par l'autre doivent être égaux.

Cinq familles de problèmes relèvent de la proportionnalité, et il faut les reconnaître.

**Les partages proportionnels.** Répartir une somme proportionnellement à des parts.

**Les pourcentages.** Appliquer un taux, calculer une remise, une hausse.

**Les taux de variation.** Mesurer une évolution en pourcentage.

**Les échelles.** Passer du plan au terrain et retour.

**Les vitesses, débits et masses volumiques.** Une grandeur rapportée à une autre.

Le **taux de variation** mérite une formule. Si une quantité passe de $V_1$ à $V_2$ :

$$t = \\frac{V_2 - V_1}{V_1} \\times 100$$

Un taux positif est une hausse, un taux négatif une baisse.

**Exercice corrigé**

Un commerçant de Garoua partage un bénéfice de 180 000 F entre trois associés, proportionnellement à leurs apports de 200 000 F, 300 000 F et 400 000 F. Combien reçoit chacun ?

*Correction.* Le total des apports vaut $200 + 300 + 400 = 900$ milliers de francs.

Le coefficient de proportionnalité est :

$$k = \\frac{180\\,000}{900\\,000} = 0{,}2$$

Chaque associé reçoit son apport multiplié par 0,2 :

Premier : $200\\,000 \\times 0{,}2 = 40\\,000$ F.

Deuxième : $300\\,000 \\times 0{,}2 = 60\\,000$ F.

Troisième : $400\\,000 \\times 0{,}2 = 80\\,000$ F.

Contrôle : $40\\,000 + 60\\,000 + 80\\,000 = 180\\,000$ F. Le total est bien respecté.
"""),

    interactif("Simulation : partages, pourcentages et taux", "proportionnalite-situations-2a",
               "Choisis la situation, règle les données, et vois le coefficient commun apparaître. Le taux de variation se calcule au passage."),

    quiz("Quiz du chapitre 5", [
        {"question": "Le taux de variation d'une quantité passant de $V_1$ à $V_2$ vaut :",
         "choix": ["$\\dfrac{V_2 - V_1}{V_1} \\times 100$", "$\\dfrac{V_1 - V_2}{V_2} \\times 100$", "$V_2 - V_1$", "$\\dfrac{V_2}{V_1}$"],
         "bonne": 0,
         "explication": "On rapporte la variation à la valeur de départ, puis on exprime en pourcentage."},
        {"question": "Un bénéfice de 180 000 F partagé proportionnellement à des apports de 200 000, 300 000 et 400 000 F donne au premier :",
         "choix": ["60 000 F", "40 000 F", "80 000 F", "20 000 F"],
         "bonne": 1,
         "explication": "Le coefficient vaut 180 000 ÷ 900 000 = 0,2, et 200 000 × 0,2 = 40 000 F."},
        {"question": "Comment reconnaît-on une situation de proportionnalité ?",
         "choix": ["les nombres augmentent", "tous les quotients d'une ligne par l'autre sont égaux", "les nombres sont entiers", "il y a deux lignes"],
         "bonne": 1,
         "explication": "Un coefficient unique entre les deux grandeurs est le seul test fiable."},
        {"question": "Une vitesse moyenne est :",
         "choix": ["une somme", "un coefficient de proportionnalité entre distance et durée", "une différence", "un pourcentage"],
         "bonne": 1,
         "explication": "C'est la distance rapportée à la durée, donc un coefficient de proportionnalité."},
        {"question": "Un taux de variation négatif signifie :",
         "choix": ["une hausse", "une baisse", "aucune variation", "une erreur de calcul"],
         "bonne": 1,
         "explication": "La valeur d'arrivée est inférieure à celle de départ."},
    ]),
])

ecrire(6, [
    texte("Effectifs, fréquences, mode et moyenne", """
Un **tableau statistique** présente, pour chaque modalité, son effectif $n_i$ et sa fréquence.

$$f_i = \\frac{n_i}{N} \\qquad f_i\\% = \\frac{n_i}{N} \\times 100$$

La somme des effectifs vaut $N$, la somme des fréquences vaut 1, et la somme des pourcentages vaut 100. Trois contrôles gratuits.

Le **mode** est la modalité de plus grand effectif. C'est la modalité, pas son effectif.

La **moyenne** se calcule en tenant compte des effectifs :

$$\\overline{x} = \\frac{\\sum n_i x_i}{N}$$

Elle n'a de sens que pour un caractère quantitatif. On ne calcule pas la moyenne d'une couleur.

**Exercice corrigé**

Dans une classe de 40 élèves, les notes sont : 8 (5 élèves), 10 (12), 12 (14), 14 (6), 16 (3). Calcule la moyenne et donne le mode.

*Correction.* Somme des produits :

$$8 \\times 5 + 10 \\times 12 + 12 \\times 14 + 14 \\times 6 + 16 \\times 3 = 40 + 120 + 168 + 84 + 48 = 460$$

Effectif total : $5 + 12 + 14 + 6 + 3 = 40$. Cohérent avec l'énoncé.

$$\\overline{x} = \\frac{460}{40} = 11{,}5$$

**La moyenne est 11,5 sur 20.**

Le plus grand effectif est 14, pour la note 12. **Le mode est 12.**

Contrôle de bon sens : la moyenne tombe entre 8 et 16, et proche du mode. Cohérent.
"""),

    interactif("Simulation : tableau statistique complet", "tableau-statistique-2a",
               "Remplis les effectifs et regarde fréquences, pourcentages, mode et moyenne se calculer. Les trois contrôles s'affichent."),

    texte("Les diagrammes circulaires", """
Quatre représentations sont au programme : le diagramme à **bâtons**, à **bandes**, **circulaire**, **semi-circulaire**, et le **pictogramme**.

Le diagramme circulaire répartit un disque entier entre les modalités. Chaque secteur a un angle proportionnel à la fréquence :

$$\\alpha = f \\times 360°$$

Pour un diagramme **semi-circulaire**, le disque est remplacé par un demi-disque :

$$\\alpha = f \\times 180°$$

Le contrôle est immédiat : la somme des angles doit faire exactement 360°, ou 180° pour le semi-circulaire. Si tu ne tombes pas juste, une fréquence est fausse.

Un **pictogramme** remplace les barres par des dessins répétés, chacun valant un nombre fixe d'individus. Il faut toujours indiquer la valeur d'un motif, sinon le lecteur ne peut rien conclure.

**Exercice corrigé**

Sur 40 élèves, 16 préfèrent le football, 12 le handball, 8 le basket et 4 l'athlétisme. Calcule les angles du diagramme circulaire.

*Correction.* Les fréquences valent :

Football : $\\dfrac{16}{40} = 0{,}4$, donc $\\alpha = 0{,}4 \\times 360 = 144°$.

Handball : $\\dfrac{12}{40} = 0{,}3$, donc $\\alpha = 108°$.

Basket : $\\dfrac{8}{40} = 0{,}2$, donc $\\alpha = 72°$.

Athlétisme : $\\dfrac{4}{40} = 0{,}1$, donc $\\alpha = 36°$.

Contrôle : $144 + 108 + 72 + 36 = 360°$. Le disque est exactement rempli.
"""),

    interactif("Simulation : construire un diagramme circulaire", "diagramme-circulaire-2a",
               "Change les effectifs et vois les secteurs se redécouper. La somme des angles reste bloquée sur 360 degrés."),

    figure("Diagramme circulaire des sports préférés", """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <path d="M 140 120 L 140 40 A 80 80 0 0 1 187 185 Z" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.4"/>
  <path d="M 140 120 L 187 185 A 80 80 0 0 1 62 161 Z" fill="#86efac" stroke="#14532d" stroke-width="1.4"/>
  <path d="M 140 120 L 62 161 A 80 80 0 0 1 64 70 Z" fill="#fcd34d" stroke="#92400e" stroke-width="1.4"/>
  <path d="M 140 120 L 64 70 A 80 80 0 0 1 140 40 Z" fill="#fca5a5" stroke="#7f1d1d" stroke-width="1.4"/>
  <circle cx="140" cy="120" r="3" fill="#0f172a"/>
  <rect x="250" y="55" width="14" height="14" fill="#93c5fd" stroke="#1e3a8a"/>
  <text x="272" y="67" font-size="11" fill="#0f172a">Football, 144 degres</text>
  <rect x="250" y="85" width="14" height="14" fill="#86efac" stroke="#14532d"/>
  <text x="272" y="97" font-size="11" fill="#0f172a">Handball, 108 degres</text>
  <rect x="250" y="115" width="14" height="14" fill="#fcd34d" stroke="#92400e"/>
  <text x="272" y="127" font-size="11" fill="#0f172a">Basket, 72 degres</text>
  <rect x="250" y="145" width="14" height="14" fill="#fca5a5" stroke="#7f1d1d"/>
  <text x="272" y="157" font-size="11" fill="#0f172a">Athletisme, 36 degres</text>
  <text x="250" y="186" font-size="10" fill="#475569">total : 360 degres</text>
  <text x="140" y="222" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">40 eleves interroges</text>
</svg>"""),

    quiz("Quiz du chapitre 6", [
        {"question": "Dans un diagramme circulaire, l'angle d'un secteur vaut :",
         "choix": ["fréquence × 180°", "fréquence × 360°", "effectif × 360°", "effectif ÷ 360"],
         "bonne": 1,
         "explication": "Le disque entier représente le total, donc 360 degrés. Pour un semi-circulaire, ce serait 180 degrés."},
        {"question": "Sur 40 élèves, 16 préfèrent le football. L'angle du secteur vaut :",
         "choix": ["144°", "160°", "40°", "16°"],
         "bonne": 0,
         "explication": "La fréquence vaut 0,4, et 0,4 × 360 = 144 degrés."},
        {"question": "Avec les notes 8 (5 élèves), 10 (12), 12 (14), 14 (6), 16 (3), la moyenne vaut :",
         "choix": ["12", "11,5", "460", "60"],
         "bonne": 1,
         "explication": "460 ÷ 40 = 11,5. La valeur 460 est la somme des produits avant division."},
        {"question": "Dans un pictogramme, il faut toujours préciser :",
         "choix": ["la couleur", "la valeur d'un motif", "l'effectif total seulement", "le mode"],
         "bonne": 1,
         "explication": "Sans la valeur d'un motif, le lecteur ne peut tirer aucune conclusion chiffrée."},
        {"question": "Le contrôle d'un diagramme circulaire est :",
         "choix": ["que la somme des angles fasse 360°", "que les secteurs soient égaux", "que l'effectif total soit 100", "qu'il y ait quatre secteurs"],
         "bonne": 0,
         "explication": "Si la somme ne tombe pas sur 360 degrés, une fréquence a été mal calculée."},
    ]),
])

ecrire(7, [
    texte("Le diagramme de Venn", """
Dénombrer, c'est compter sans oublier ni compter deux fois. Le **diagramme de Venn** est l'outil qui évite les doubles comptages.

On représente chaque ensemble par un ovale, et leur partie commune par le chevauchement.

La formule fondamentale est :

$$\\text{Card}(A \\cup B) = \\text{Card}(A) + \\text{Card}(B) - \\text{Card}(A \\cap B)$$

Pourquoi soustraire ? Parce que les éléments de l'intersection ont été comptés **deux fois**, une fois dans $A$ et une fois dans $B$. On les retire une fois pour rétablir le compte.

Méthode pratique : remplis toujours **l'intersection en premier**, puis complète chaque zone par soustraction. En partant des bords, on se trompe presque à coup sûr.

**Exercice corrigé**

Dans une classe de 50 élèves, 30 font de l'anglais, 25 de l'espagnol, et 12 font les deux. Combien n'en font aucune des deux ?

*Correction.* Calculons d'abord le nombre d'élèves qui font au moins une langue :

$$\\text{Card}(A \\cup E) = 30 + 25 - 12 = 43$$

Les autres n'en font aucune :

$$50 - 43 = 7$$

**Sept élèves ne font aucune des deux langues.**

Détail des zones : anglais seul, $30 - 12 = 18$. Espagnol seul, $25 - 12 = 13$. Les deux, 12. Aucune, 7.

Contrôle : $18 + 13 + 12 + 7 = 50$. Toutes les zones reconstituent l'effectif.
"""),

    interactif("Simulation : le diagramme de Venn", "diagramme-venn",
               "Remplis l'intersection d'abord, puis les autres zones. La simulation signale les doubles comptages."),

    texte("Tableaux à double entrée et arbres de choix", """
Deux autres outils complètent le dénombrement.

**Le tableau à double entrée** croise deux critères. Chaque case compte les individus qui ont à la fois la modalité de sa ligne et celle de sa colonne. Les totaux en marge servent de contrôle : chaque ligne et chaque colonne doit se recomposer.

**L'arbre de choix** sert aux expériences en plusieurs étapes, trois au maximum au programme. À chaque étape, on trace une branche par possibilité.

Le nombre total d'issues est le **produit** du nombre de possibilités à chaque étape. Si tu as 3 choix, puis 4, puis 2, le total vaut $3 \\times 4 \\times 2 = 24$.

**L'arbre des parties** sert à dénombrer tous les sous-ensembles d'un ensemble fini. Pour chaque élément, deux possibilités : on le prend, ou on ne le prend pas. D'où le résultat :

$$\\text{un ensemble à } n \\text{ éléments possède } 2^n \\text{ parties}$$

N'oublie pas que l'ensemble vide et l'ensemble entier comptent parmi ces parties.

**Exercice corrigé**

Un élève compose sa tenue avec 3 chemises, 4 pantalons et 2 paires de chaussures. Combien de tenues différentes peut-il former ? Et combien de parties possède un ensemble de 5 éléments ?

*Correction.* L'arbre a trois étages. À chaque chemise correspondent 4 pantalons, et à chaque couple correspondent 2 paires de chaussures.

$$3 \\times 4 \\times 2 = 24$$

**Il peut former 24 tenues différentes.**

Pour les parties d'un ensemble à 5 éléments :

$$2^5 = 32$$

**Il possède 32 parties**, en comptant l'ensemble vide et l'ensemble lui-même.
"""),

    interactif("Simulation : arbre de choix et arbre des parties", "arbres-denombrement",
               "Construis l'arbre étage par étage et compte les issues. Vérifie que le produit des possibilités donne le même résultat."),

    quiz("Quiz du chapitre 7", [
        {"question": "La formule du cardinal d'une réunion est :",
         "choix": ["Card(A) + Card(B)", "Card(A) + Card(B) − Card(A ∩ B)", "Card(A) × Card(B)", "Card(A) − Card(B)"],
         "bonne": 1,
         "explication": "Les éléments de l'intersection ont été comptés deux fois, il faut les retirer une fois."},
        {"question": "Sur 50 élèves, 30 font anglais, 25 espagnol et 12 les deux. Combien n'en font aucune ?",
         "choix": ["7", "5", "13", "18"],
         "bonne": 0,
         "explication": "30 + 25 − 12 = 43 font au moins une langue, donc 50 − 43 = 7 n'en font aucune."},
        {"question": "Avec 3 chemises, 4 pantalons et 2 paires de chaussures, le nombre de tenues est :",
         "choix": ["9", "24", "12", "14"],
         "bonne": 1,
         "explication": "On multiplie les possibilités de chaque étape : 3 × 4 × 2 = 24."},
        {"question": "Un ensemble à 5 éléments possède combien de parties ?",
         "choix": ["5", "10", "25", "32"],
         "bonne": 3,
         "explication": "2 puissance 5 = 32, en comptant l'ensemble vide et l'ensemble entier."},
        {"question": "Pour remplir un diagramme de Venn, on commence par :",
         "choix": ["les zones extérieures", "l'intersection", "le total", "peu importe"],
         "bonne": 1,
         "explication": "En partant de l'intersection, chaque autre zone s'obtient par simple soustraction sans risque de double comptage."},
    ]),
])
