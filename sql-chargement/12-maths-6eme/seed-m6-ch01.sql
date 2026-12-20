-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 1 : L'ensemble ℕ des nombres entiers naturels
-- Module 1 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions — 8 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m6$
DECLARE
  v_matiere_id uuid;
  v_classe_id uuid;
  v_etab_id uuid;
  v_programme_id uuid;
  v_chapitre_id uuid;
  v_nb_etabs int;
  v_deja int;
BEGIN
  -- La matière, on ne la crée qu'une fois pour toutes.
  INSERT INTO public.matieres (nom) VALUES ('Mathématiques') ON CONFLICT (nom) DO NOTHING;
  SELECT id INTO v_matiere_id FROM public.matieres WHERE nom = 'Mathématiques';

  -- L'établissement, on le retrouve à partir des classes déjà en base.
  SELECT count(DISTINCT etablissement_id) INTO v_nb_etabs FROM public.classes;
  IF v_nb_etabs <> 1 THEN
    RAISE EXCEPTION 'Je ne sais pas à quel établissement rattacher cette classe : j''en trouve % dans la table des classes, et il m''en faudrait exactement un.', v_nb_etabs;
  END IF;
  SELECT etablissement_id INTO v_etab_id FROM public.classes LIMIT 1;

  -- La classe de 6ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '6ème' OR nom ILIKE '6%me' OR nom = '6e' OR nom ILIKE 'Sixi%me')
  ORDER BY (nom = '6ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '6ème', '6ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 6ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 6ème', 'Mathématiques — 6ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 6ème', 'Programme officiel de mathématiques, classe de 6ème (MINESEC, Cameroun) — 4 modules, 17 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 6ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 1;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'L''ensemble ℕ des nombres entiers naturels', 1, 'Module 1 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 1 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 1 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Lire et écrire les nombres entiers naturels', 1, 'texte', 'Bienvenue en 6ème. Nous commençons par ce que tu crois déjà savoir : **compter**.
Et tu vas voir qu''il y a là-dedans deux ou trois choses qui font perdre des
points toute l''année si on ne les règle pas tout de suite.

### L''ensemble ℕ

Les nombres qui servent à compter des objets entiers — un cahier, deux
mangues, trois élèves — s''appellent les **entiers naturels**. On les range dans
un sac qu''on note **ℕ** :

> ℕ = {0 ; 1 ; 2 ; 3 ; 4 ; …}

Deux choses à retenir sur ce sac :

> **0 est le plus petit** entier naturel ;
> **il n''y a pas de plus grand** : quel que soit le nombre que tu trouves, tu
> peux toujours lui ajouter 1.

Pour dire qu''un nombre est dans le sac, on écrit **∈** : *5 ∈ ℕ* se lit « 5
appartient à ℕ ». Et s''il n''y est pas, **∉** : *2,5 ∉ ℕ*, puisque 2,5 n''est pas
entier.

### Lire un grand nombre

Pour lire 2407315, personne ne regarde les chiffres un par un. On **découpe
par tranches de trois, en partant de la droite** :

> 2 407 315 → *deux-millions-quatre-cent-sept-mille-trois-cent-quinze*

Chaque tranche a son nom : unités, milliers, millions, milliards.

### Le chiffre et le nombre : ne les confonds jamais

Voilà le piège qui tombe à tous les devoirs. Prenons **8 562**.

> Le **chiffre** des dizaines, c''est **6**. C''est la case des dizaines, et il y
> a un 6 dedans.
> Le **nombre** de dizaines, c''est **856**. Parce que dans 8562, il y a 856
> paquets de dix, et il reste 2.

Une image pour ne plus se tromper : le chiffre, c''est **ce qu''il y a dans la
case**. Le nombre, c''est **tout ce qui est à gauche, la case comprise**.

### Écrire en lettres : trois règles

L''orthographe des nombres se joue sur trois règles, et pas une de plus.

> **« mille » ne prend jamais de s.** *deux-mille*, *cent-mille*, *neuf-cent-mille*.
> **« million » et « milliard » en prennent un** quand il y en a plusieurs :
> *deux-millions*, *trois-milliards*.
> **« vingt » et « cent » prennent un s** seulement s''ils sont multipliés
> **et** s''ils terminent le nombre : *quatre-vingts*, *deux-cents* — mais
> *quatre-vingt-trois*, *deux-cent-cinq*.

Et depuis la réforme de l''orthographe, on met un **trait d''union partout** :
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

**1.** Les centaines, c''est la troisième case en partant de la droite :
4**7** **3** 1 8 → le **chiffre** des centaines est **3**.
Le **nombre** de centaines, c''est tout ce qui est à gauche, la case comprise :
**473**. Vérifie : 473 × 100 = 47 300, et il reste 18. Donc 47 318 = 47 300 + 18.
C''est juste.

**2.** *cent-quatre-vingts* — « vingt » est multiplié (9 × 20) et termine le
nombre, donc il prend un s.
*trois-cents* — « cent » est multiplié et termine : s.
*quatre-mille-quatre-vingt-deux* — « mille » jamais de s ; « vingt » est
multiplié mais ne termine pas le nombre, donc pas de s.
*quatre-vingt-dix-mille* — ici « vingt » ne termine pas, et « mille » n''en prend
jamais.

**3.** 6 405 = 6 000 + 400 + 5. Attention : il n''y a **aucune dizaine**, et on
n''écrit donc rien pour elles — mais le zéro reste indispensable dans l''écriture
en chiffres, sinon on lirait 645.', NULL, 12),
    (v_chapitre_id, 'Les rangs, les tranches, et l''écriture en lettres', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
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
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : le chiffre et le nombre de dizaines', 3, 'interactif', '{
  "widget": "chiffre-ou-nombre",
  "consigne": "Un nombre s''affiche avec ses cases. On te demande tantôt le chiffre d''un rang, tantôt le nombre d''unités de ce rang — et la simulation surligne ce que ta réponse désigne : une seule case pour le chiffre, tout le bloc de gauche pour le nombre. Elle vérifie ensuite ta réponse par la multiplication, pour que tu voies pourquoi c''est vrai. Vingt nombres, dont six avec des zéros au milieu, qui sont les plus traîtres."
}', NULL, 10),
    (v_chapitre_id, 'Comparer et ranger les entiers naturels', 4, 'texte', 'Comparer deux entiers, c''est dire lequel est le plus grand. Il n''y a que **deux
règles**, et elles se suivent dans cet ordre.

### Règle 1 : on compte les chiffres

> Le plus grand est celui qui a **le plus de chiffres**.

> 10 011 > 9 113, parce que le premier a cinq chiffres et le second quatre.

C''est tout. Inutile de regarder les chiffres eux-mêmes : un nombre à cinq
chiffres dépasse toujours un nombre à quatre chiffres.

Attention cependant : cela ne vaut que si l''on n''a pas écrit de zéros inutiles
devant. *00 42* n''est pas un nombre à quatre chiffres, c''est 42.

### Règle 2 : à nombre de chiffres égal, on compare de gauche à droite

> On compare les chiffres **de même rang**, en partant de la gauche. Dès
> qu''une différence apparaît, c''est fini.

> 43 **6** 21 et 43 **6** 18 : les trois premiers chiffres sont égaux. Au
> quatrième, 2 contre 1 : donc 43 621 > 43 618.

Insiste sur « dès qu''une différence apparaît » : tu n''as pas besoin de regarder
la suite. Beaucoup d''élèves comparent le dernier chiffre et se trompent.

### Les signes

> **<** se lit « est strictement inférieur à »
> **>** se lit « est strictement supérieur à »
> **=** se lit « est égal à »

Un moyen de ne jamais les confondre : **la pointe est du côté du plus petit**.
La bouche grande ouverte mange le plus grand.

### Ranger

> Dans l''ordre **croissant**, du plus petit au plus grand : 7 < 12 < 35 < 108.
> Dans l''ordre **décroissant**, du plus grand au plus petit : 108 > 35 > 12 > 7.

Le mot *croissant* contient l''idée de croître, de grandir. Si tu hésites, pense
à une plante qui pousse.

### Encadrer

**Encadrer** un nombre, c''est le coincer entre deux autres.

> 20 < 23 < 24

On dit que 23 est encadré par 20 et 24. L''encadrement le plus serré par deux
entiers consécutifs serait 22 < 23 < 24.

C''est une idée que tu retrouveras toute ta scolarité, jusqu''en Terminale.

---

### Exercice corrigé

*1. Compare : 9 999 et 10 000 ; 3 456 et 3 465 ; 70 801 et 70 810.*
*2. Range dans l''ordre croissant : 405 ; 45 ; 450 ; 4 050 ; 54.*
*3. Encadre 1 307 entre deux centaines consécutives.*

**Corrigé.**

**1.** *9 999 < 10 000* — quatre chiffres contre cinq, la règle 1 suffit.
*3 456 < 3 465* — les deux premiers chiffres sont égaux ; au troisième, 5 contre
6. Donc le second est plus grand. Remarque qu''on s''arrête là : inutile de
regarder le dernier chiffre.
*70 801 < 70 810* — égaux jusqu''au troisième chiffre ; au quatrième, 0 contre 1.

**2.** On compte d''abord les chiffres : 45 et 54 en ont deux ; 405 et 450 en ont
trois ; 4 050 en a quatre. Donc les deux à deux chiffres viennent en premier,
puis les deux à trois chiffres, puis le dernier.
*45 < 54 < 405 < 450 < 4 050.*

**3.** Les centaines qui entourent 1 307 sont 1 300 et 1 400.
*1 300 < 1 307 < 1 400.*', NULL, 12),
    (v_chapitre_id, 'Simulation : comparer sans se tromper', 5, 'interactif', '{
  "widget": "comparer-entiers",
  "consigne": "Deux nombres s''affichent, et la simulation t''oblige à appliquer les règles dans l''ordre : elle compte d''abord les chiffres, et ne te laisse comparer rang par rang que si les deux nombres en ont autant. Quand tu compares, elle allume les chiffres un à un de gauche à droite et s''arrête net à la première différence — pour que tu voies qu''il est inutile de lire la suite. Un second atelier te fait ranger six nombres par glisser-déposer."
}', NULL, 10),
    (v_chapitre_id, 'Multiples, diviseurs et critères de divisibilité', 6, 'texte', 'Nous passons aux opérations, et surtout à ce qu''elles nous apprennent sur les
nombres.

### Multiples et diviseurs : un seul mot pour deux

Quand **a = b × k**, avec a, b et k entiers et b non nul, on dit deux choses à
la fois :

> **a est un multiple de b**
> **b est un diviseur de a**

> 35 = 7 × 5, donc 35 est un multiple de 7, et 7 est un diviseur de 35.

C''est une seule situation vue des deux bouts. Le multiple est le grand, le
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
que tout nombre divisible par 9 l''est aussi par 3 — mais pas l''inverse : 126
est divisible par 3 et pas par 9, puisque 9 n''est pas multiple de 9… si,
justement. Prends plutôt 123 : 1 + 2 + 3 = 6, multiple de 3 mais pas de 9.

### Compter des entiers consécutifs

Des entiers **consécutifs** sont des entiers qui se suivent : 7, 8, 9.

Combien y a-t-il d''entiers de 7 à 15 **inclus** ? Beaucoup répondent 8, en
faisant 15 − 7. C''est faux.

> **Nombre d''entiers de a à b inclus : (b − a) + 1.**
> De 7 à 15 : (15 − 7) + 1 = **9** entiers.

Compte-les pour vérifier : 7, 8, 9, 10, 11, 12, 13, 14, 15. Neuf.

Et si on les veut **strictement entre** a et b, c''est-à-dire sans les bornes :

> **(b − a) − 1.** Strictement entre 7 et 15 : (15 − 7) − 1 = **7** entiers.

Ce « plus un » qui s''oublie porte un nom chez les professeurs : l''**erreur du
poteau**. Pour une clôture de 10 mètres avec un poteau tous les mètres, il faut
11 poteaux, pas 10.

---

### Exercice corrigé

*1. Parmi 2, 3, 5, 9 : par lesquels 4 230 est-il divisible ?*
*2. Combien y a-t-il d''entiers de 48 à 97 inclus ?*
*3. Trouve tous les diviseurs de 24.*

**Corrigé.**

**1.** *Par 2* : le chiffre des unités est 0, qui est pair. **Oui.**
*Par 5* : le chiffre des unités est 0. **Oui.**
*Par 3* : 4 + 2 + 3 + 0 = 9, multiple de 3. **Oui.**
*Par 9* : la même somme vaut 9, multiple de 9. **Oui.**
4 230 est donc divisible par les quatre. Et puisqu''il se termine par 0, il est
aussi divisible par 10.

**2.** (97 − 48) + 1 = 49 + 1 = **50 entiers**. N''oublie pas le plus un.

**3.** On essaie les entiers dans l''ordre, et on s''arrête quand on repasse sur
un diviseur déjà trouvé.
1 × 24, 2 × 12, 3 × 8, 4 × 6. Puis 5 ne divise pas 24, et 6 nous ramène à 4 :
on a fait le tour.
Les diviseurs de 24 sont : **1, 2, 3, 4, 6, 8, 12, 24**. Huit diviseurs, qui
vont par paires.', NULL, 12),
    (v_chapitre_id, 'Simulation : les critères de divisibilité', 7, 'interactif', '{
  "widget": "criteres-divisibilite",
  "consigne": "Un nombre s''affiche et cinq boutons : 2, 3, 5, 9, 10. Tu paries sur chacun, puis la simulation applique le critère sous tes yeux — elle isole le chiffre des unités, ou additionne les chiffres un à un — avant de poser la division pour prouver qu''elle tombe juste. Un atelier à part te fait construire des nombres : on te demande un nombre de quatre chiffres divisible par 3 et par 5 à la fois, et tu cherches."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 1', 8, 'quiz', '{
  "titre": "Quiz du chapitre 1",
  "questions": [
    {
      "question": "Dans le nombre 8 562, quel est le NOMBRE de dizaines ?",
      "choix": [
        "6",
        "856",
        "62",
        "8"
      ],
      "bonne": 1,
      "explication": "Le chiffre des dizaines est 6 — c''est ce qu''il y a dans la case. Le nombre de dizaines est 856 — c''est tout ce qui est à gauche, la case comprise. Vérifie : 856 × 10 = 8 560, et il reste 2."
    },
    {
      "question": "Comment écrit-on 300 en lettres ?",
      "choix": [
        "trois-cent",
        "trois-cents",
        "trois-cent-zéro",
        "troix-cents"
      ],
      "bonne": 1,
      "explication": "« Cent » est multiplié (3 × 100) et il termine le nombre : il prend donc un s. Mais dans « trois-cent-cinq », il ne termine plus le nombre et perd son s."
    },
    {
      "question": "« Mille » prend-il un s au pluriel ?",
      "choix": [
        "Oui, comme million",
        "Non, jamais",
        "Seulement après 100",
        "Seulement en fin de nombre"
      ],
      "bonne": 1,
      "explication": "« Mille » est invariable, toujours. « Million » et « milliard », eux, sont des noms et prennent un s : deux-millions, trois-milliards."
    },
    {
      "question": "Pour comparer 10 011 et 9 113, que fait-on en premier ?",
      "choix": [
        "On compare les premiers chiffres : 1 contre 9",
        "On compte les chiffres : cinq contre quatre, donc 10 011 est le plus grand",
        "On compare les derniers chiffres",
        "On additionne les chiffres"
      ],
      "bonne": 1,
      "explication": "La première règle règle la question sans regarder un seul chiffre. On ne compare rang par rang que si les deux nombres ont autant de chiffres l''un que l''autre."
    },
    {
      "question": "Combien y a-t-il d''entiers de 7 à 15 inclus ?",
      "choix": [
        "8",
        "9",
        "7",
        "10"
      ],
      "bonne": 1,
      "explication": "(15 − 7) + 1 = 9. C''est le « plus un » qu''on oublie — la même erreur qui fait poser 10 poteaux au lieu de 11 pour une clôture de 10 mètres."
    },
    {
      "question": "126 est-il divisible par 3 ?",
      "choix": [
        "Non, il se termine par 6",
        "Oui : 1 + 2 + 6 = 9, et 9 est un multiple de 3",
        "Oui, car il est pair",
        "On ne peut pas savoir sans poser la division"
      ],
      "bonne": 1,
      "explication": "Le critère de divisibilité par 3 porte sur la somme des chiffres, jamais sur le dernier chiffre. Le dernier chiffre ne renseigne que sur 2, 5 et 10."
    },
    {
      "question": "35 = 7 × 5. Que peut-on dire ?",
      "choix": [
        "7 est un multiple de 35",
        "35 est un multiple de 7, et 7 est un diviseur de 35",
        "35 est un diviseur de 7",
        "5 est un multiple de 35"
      ],
      "bonne": 1,
      "explication": "C''est une seule situation vue des deux bouts : le multiple est le grand, le diviseur est le petit."
    },
    {
      "question": "Quel est le plus petit entier naturel, et le plus grand ?",
      "choix": [
        "1 et l''infini",
        "0, et il n''y a pas de plus grand",
        "0 et 1 000 000",
        "Il n''y a ni plus petit ni plus grand"
      ],
      "bonne": 1,
      "explication": "0 est bien le plus petit. Et quel que soit le nombre que tu trouves, tu peux toujours lui ajouter 1 : il n''existe donc pas de plus grand entier naturel."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 1, L''ensemble ℕ des nombres entiers naturels.';
END $m6$;
