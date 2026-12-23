-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 1 : L'arithmétique : division euclidienne, puissances et nombres premiers
-- Module 5 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions, 13 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 1;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'L''arithmétique : division euclidienne, puissances et nombres premiers', 1, 'Module 5 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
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
    (v_chapitre_id, 'La division euclidienne', 1, 'texte', 'Quand tu partages 47 mangues entre 6 vendeuses du marché de Mokolo, chacune en reçoit 7 et il en reste 5. Tu viens de faire une division euclidienne.

Pour deux entiers naturels $a$ et $b$ avec $b \neq 0$, il existe un seul couple d''entiers $(q ; r)$ tel que :

$$a = b \times q + r \quad \text{avec} \quad 0 \leqslant r < b$$

On appelle $a$ le dividende, $b$ le diviseur, $q$ le quotient et $r$ le reste.

Retiens bien la condition $r < b$ : c''est elle qui rend le couple unique. Si tu trouves un reste plus grand que le diviseur, c''est que tu n''as pas poussé le partage assez loin.

Quand le reste vaut 0, on dit que $a$ est divisible par $b$, ou que $b$ est un diviseur de $a$, ou encore que $a$ est un multiple de $b$. Ces trois phrases disent la même chose.

**Exercice corrigé**

Pose la division euclidienne de 253 par 7, puis écris l''égalité qui la résume.

*Correction.* On cherche combien de fois 7 tient dans 253. $7 \times 30 = 210$, $7 \times 36 = 252$. On ne peut pas aller jusqu''à 37, car $7 \times 37 = 259 > 253$. Donc $q = 36$ et $r = 253 - 252 = 1$.

$$253 = 7 \times 36 + 1 \quad \text{avec} \quad 0 \leqslant 1 < 7$$

Vérifie toujours deux choses : l''égalité est juste, et le reste est bien plus petit que le diviseur. Ici $1 < 7$, c''est bon.', NULL, 12),
    (v_chapitre_id, 'Simulation : poser la division', 2, 'interactif', '{
  "widget": "division-euclidienne-pas-a-pas",
  "consigne": "Choisis un dividende et un diviseur, puis descends les chiffres un à un. Surveille le reste : il doit toujours rester plus petit que le diviseur."
}', NULL, 10),
    (v_chapitre_id, 'Les puissances d''un nombre', 3, 'texte', 'Écrire $2 \times 2 \times 2 \times 2 \times 2$ est long. On écrit $2^5$, et on lit « deux puissance cinq ».

Pour un entier $n$ non nul :

$$a^n = \underbrace{a \times a \times \dots \times a}_{n \text{ facteurs}}$$

Le nombre $a$ s''appelle la base, et $n$ l''exposant. Par convention, $a^1 = a$, et $a^0 = 1$ pour tout $a \neq 0$.

Deux règles te serviront tout le temps :

$$a^n \times a^m = a^{n+m} \qquad \text{et} \qquad (a \times b)^n = a^n \times b^n$$

La première se comprend en comptant les facteurs : $2^3 \times 2^4$, c''est trois 2 suivis de quatre 2, donc sept 2 en tout.

Attention à ne pas confondre $a^n$ et $a \times n$. $3^4 = 81$, alors que $3 \times 4 = 12$. L''erreur est fréquente et coûte cher.

**Exercice corrigé**

Calcule $5^3$, puis écris $5^2 \times 5^4$ sous la forme d''une seule puissance.

*Correction.* $5^3 = 5 \times 5 \times 5 = 125$.

Pour le produit, on additionne les exposants : $5^2 \times 5^4 = 5^{2+4} = 5^6$. Et si tu veux vérifier, $5^6 = 15\,625$, qui est bien $25 \times 625$.', NULL, 12),
    (v_chapitre_id, 'Simulation : la machine à puissances', 4, 'interactif', '{
  "widget": "puissances-machine",
  "consigne": "Règle la base et l''exposant, puis vérifie la règle des produits. Essaie aussi de comparer $a^n$ et $a \\times n$ : l''écart grandit vite."
}', NULL, 10),
    (v_chapitre_id, 'Les nombres premiers', 5, 'texte', 'Un nombre premier est un entier naturel qui a exactement deux diviseurs distincts : 1 et lui-même.

Les premiers de la liste sont 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37...

Deux remarques que les examinateurs adorent :

Le nombre 1 n''est **pas** premier. Il n''a qu''un seul diviseur, lui-même, et la définition en demande deux.

Le nombre 2 est premier, et c''est le seul nombre premier pair. Tous les autres nombres pairs se divisent par 2, ce qui leur donne un troisième diviseur.

Pour savoir si un nombre est premier, tu l''essaies avec les diviseurs premiers successifs (2, 3, 5, 7, 11...) et tu peux t''arrêter dès que le carré du diviseur dépasse le nombre.

**Exercice corrigé**

Le nombre 91 est-il premier ?

*Correction.* Il n''est pas pair, donc 2 ne convient pas. La somme de ses chiffres est $9 + 1 = 10$, qui n''est pas multiple de 3. Il ne finit ni par 0 ni par 5, donc 5 ne convient pas. On essaie 7 : $91 = 7 \times 13$.

Donc 91 **n''est pas premier** : il a quatre diviseurs, 1, 7, 13 et 91. C''est un piège classique, parce que 91 ressemble à un nombre premier.', NULL, 12),
    (v_chapitre_id, 'Simulation : le crible des nombres premiers', 6, 'interactif', '{
  "widget": "crible-eratosthene",
  "consigne": "Barre les multiples de 2, puis de 3, puis de 5, puis de 7. Ce qui reste debout dans la grille, ce sont les nombres premiers."
}', NULL, 10),
    (v_chapitre_id, 'Décomposer en produit de facteurs premiers', 7, 'texte', 'Tout entier naturel plus grand que 1 s''écrit d''une seule façon comme un produit de nombres premiers. C''est sa carte d''identité.

La méthode est mécanique : tu divises par le plus petit nombre premier possible, puis tu recommences avec le quotient, jusqu''à tomber sur 1.

Prenons 180. On divise par 2, puis encore par 2, puis par 3, puis par 3, puis par 5 :

$$180 = 2 \times 2 \times 3 \times 3 \times 5 = 2^2 \times 3^2 \times 5$$

Dispose tes calculs en deux colonnes : le nombre à gauche, le diviseur premier à droite. Tu ne te perdras pas.

**Exercice corrigé**

Décompose 504 en produit de facteurs premiers.

*Correction.* $504 \div 2 = 252$, $252 \div 2 = 126$, $126 \div 2 = 63$. On ne peut plus diviser par 2, car 63 est impair. $63 \div 3 = 21$, $21 \div 3 = 7$, et 7 est premier.

$$504 = 2^3 \times 3^2 \times 7$$

Vérification : $8 \times 9 = 72$, et $72 \times 7 = 504$. C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''arbre des facteurs', 8, 'interactif', '{
  "widget": "decomposition-facteurs-premiers",
  "consigne": "Divise par le plus petit facteur premier à chaque étape, et regarde l''arbre se construire jusqu''à ce qu''il ne reste que des nombres premiers."
}', NULL, 10),
    (v_chapitre_id, 'Le PGDC et le PPMC', 9, 'texte', 'Le **PGDC** de deux entiers est le Plus Grand Diviseur Commun : le plus grand nombre qui divise les deux à la fois.

Le **PPMC** est le Plus Petit Multiple Commun non nul : le plus petit nombre qui est multiple des deux à la fois.

Pour les trouver, tu peux lister. Prenons 18 et 24.

Diviseurs de 18 : 1, 2, 3, 6, 9, 18. Diviseurs de 24 : 1, 2, 3, 4, 6, 8, 12, 24. Les communs sont 1, 2, 3 et 6. Donc $\text{PGDC}(18 ; 24) = 6$.

Multiples de 18 : 18, 36, 54, 72... Multiples de 24 : 24, 48, 72... Le premier commun est 72. Donc $\text{PPMC}(18 ; 24) = 72$.

Ces deux nombres servent tout le temps : le PGDC pour simplifier une fraction d''un seul coup, le PPMC pour réduire deux fractions au même dénominateur sans gonfler les nombres.

**Exercice corrigé**

Un commerçant de Douala veut ranger 48 savons et 36 boîtes d''allumettes dans des cartons identiques, sans mélanger et sans qu''il reste rien. Quel est le plus grand nombre de cartons possible, et que contient chaque carton ?

*Correction.* Le nombre de cartons doit diviser 48 et diviser 36 : c''est un diviseur commun. On en veut le plus grand, donc le PGDC.

Diviseurs communs de 48 et 36 : 1, 2, 3, 4, 6, 12. Donc $\text{PGDC}(48 ; 36) = 12$.

Il peut faire **12 cartons**, contenant chacun $48 \div 12 = 4$ savons et $36 \div 12 = 3$ boîtes d''allumettes.', NULL, 12),
    (v_chapitre_id, 'Simulation : diviseurs et multiples communs', 10, 'interactif', '{
  "widget": "pgdc-ppmc",
  "consigne": "Choisis deux nombres et regarde leurs listes de diviseurs et de multiples se colorer. Le PGDC et le PPMC apparaissent là où les deux listes se rencontrent."
}', NULL, 10),
    (v_chapitre_id, 'Les critères de divisibilité par 4 et par 25', 11, 'texte', 'En 6ème tu as appris les critères par 2, 3, 5, 9 et 10. En 5ème, deux s''ajoutent.

**Par 4** : un nombre est divisible par 4 lorsque le nombre formé par ses **deux derniers chiffres** l''est.

Par exemple 316 : les deux derniers chiffres forment 16, et $16 = 4 \times 4$. Donc 316 est divisible par 4. En effet $316 = 4 \times 79$.

**Par 25** : un nombre est divisible par 25 lorsqu''il se termine par 00, 25, 50 ou 75.

Par exemple 1 375 se termine par 75, donc il est divisible par 25. En effet $1375 = 25 \times 55$.

Pourquoi deux chiffres suffisent-ils ? Parce que 100 est divisible par 4 et par 25. Tout ce qui est devant les deux derniers chiffres est un paquet de centaines, donc déjà divisible par 4 et par 25. Seul le reste compte.

**Exercice corrigé**

Parmi 2 348, 5 150 et 9 018, lesquels sont divisibles par 4 ? par 25 ?

*Correction.* Pour 2 348 : les deux derniers chiffres forment 48, et $48 = 4 \times 12$, donc **divisible par 4**. Il ne finit pas par 00, 25, 50 ou 75, donc pas par 25.

Pour 5 150 : 50 n''est pas divisible par 4, donc non. Mais il se termine par 50, donc **divisible par 25**.

Pour 9 018 : 18 n''est pas divisible par 4, et la fin n''est pas dans la liste du 25. Il n''est divisible ni par l''un ni par l''autre. Il est seulement pair.', NULL, 12),
    (v_chapitre_id, 'Simulation : les critères du 4 et du 25', 12, 'interactif', '{
  "widget": "criteres-4-et-25",
  "consigne": "Fais défiler les chiffres du nombre et regarde les deux derniers s''éclairer. Devine avant d''afficher la réponse."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 1', 13, 'quiz', '{
  "titre": "Quiz du chapitre 1",
  "questions": [
    {
      "question": "Dans la division euclidienne de 253 par 7, quel est le reste ?",
      "choix": [
        "1",
        "3",
        "6",
        "0"
      ],
      "bonne": 0,
      "explication": "253 = 7 × 36 + 1. Le reste vaut 1, et il est bien plus petit que 7."
    },
    {
      "question": "Que vaut $3^4$ ?",
      "choix": [
        "12",
        "64",
        "81",
        "27"
      ],
      "bonne": 2,
      "explication": "3 × 3 × 3 × 3 = 81. Le piège est de calculer 3 × 4 = 12."
    },
    {
      "question": "Lequel de ces nombres est premier ?",
      "choix": [
        "1",
        "91",
        "51",
        "29"
      ],
      "bonne": 3,
      "explication": "29 n''a que 1 et 29 comme diviseurs. 1 n''est pas premier, 91 = 7 × 13, et 51 = 3 × 17."
    },
    {
      "question": "Quelle est la décomposition de 180 en facteurs premiers ?",
      "choix": [
        "$2^2 \\times 3^2 \\times 5$",
        "$2 \\times 90$",
        "$3 \\times 60$",
        "$2^3 \\times 3 \\times 5$"
      ],
      "bonne": 0,
      "explication": "180 = 4 × 9 × 5 = 2² × 3² × 5. Les autres propositions contiennent des nombres qui ne sont pas premiers, ou ne redonnent pas 180."
    },
    {
      "question": "Quel est le PGDC de 48 et 36 ?",
      "choix": [
        "6",
        "12",
        "144",
        "4"
      ],
      "bonne": 1,
      "explication": "Les diviseurs communs sont 1, 2, 3, 4, 6 et 12. Le plus grand est 12. 144 serait le PPMC."
    },
    {
      "question": "Le nombre 1 375 est-il divisible par 25 ?",
      "choix": [
        "Oui, il se termine par 75",
        "Non, il est impair",
        "Oui, car 1 + 3 + 7 + 5 = 16",
        "Non, il ne se termine pas par 00"
      ],
      "bonne": 0,
      "explication": "Un nombre est divisible par 25 s''il se termine par 00, 25, 50 ou 75. Ici 75 convient : 1 375 = 25 × 55. Être impair n''empêche rien, et la somme des chiffres ne sert pas pour 25."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '13 leçons ajoutées au chapitre 1, L''arithmétique : division euclidienne, puissances et nombres premiers.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 2 : Les fractions
-- Module 5 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions, 9 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 2;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les fractions', 2, 'Module 5 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 2 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 2 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Simplifier une fraction jusqu''à l''irréductible', 1, 'texte', 'Une fraction est **irréductible** quand son numérateur et son dénominateur n''ont plus aucun diviseur commun autre que 1. Autrement dit, quand leur PGDC vaut 1.

Simplifier, c''est diviser le haut et le bas par un même nombre. La valeur de la fraction ne change pas, seule son écriture change.

$$\frac{36}{48} = \frac{36 \div 12}{48 \div 12} = \frac{3}{4}$$

Tu peux simplifier petit à petit, ou d''un seul coup en divisant par le PGDC. Diviser par le PGDC va plus vite et tombe directement sur l''irréductible.

Une fraction irréductible est la bonne façon de présenter un résultat. Dans un devoir, une fraction non simplifiée fait perdre des points même quand le calcul est juste.

**Exercice corrigé**

Rends la fraction $\dfrac{84}{126}$ irréductible.

*Correction.* Décomposons : $84 = 2^2 \times 3 \times 7$ et $126 = 2 \times 3^2 \times 7$. Les facteurs communs sont $2$, $3$ et $7$, donc le PGDC vaut $2 \times 3 \times 7 = 42$.

$$\frac{84}{126} = \frac{84 \div 42}{126 \div 42} = \frac{2}{3}$$

Vérifie : 2 et 3 n''ont que 1 comme diviseur commun. C''est bien irréductible.', NULL, 12),
    (v_chapitre_id, 'Simulation : simplifier une fraction', 2, 'interactif', '{
  "widget": "fraction-irreductible-5",
  "consigne": "Divise le haut et le bas par un diviseur commun, autant de fois qu''il le faut. Le voyant passe au vert quand la fraction est irréductible."
}', NULL, 10),
    (v_chapitre_id, 'Comparer et encadrer des fractions', 3, 'texte', 'Pour comparer deux fractions, le plus sûr est de les ramener au même dénominateur. On prend le PPMC des deux dénominateurs.

Comparons $\dfrac{5}{6}$ et $\dfrac{7}{9}$. Le PPMC de 6 et 9 est 18.

$$\frac{5}{6} = \frac{15}{18} \qquad \text{et} \qquad \frac{7}{9} = \frac{14}{18}$$

Comme $15 > 14$, on conclut que $\dfrac{5}{6} > \dfrac{7}{9}$.

**Encadrer** une fraction, c''est la coincer entre deux décimaux consécutifs. On pose la division décimale et on s''arrête à l''ordre demandé.

Pour $\dfrac{17}{7}$, la division donne $2{,}428\ldots$ Donc :

à l''unité près : $2 < \dfrac{17}{7} < 3$ ; au dixième près : $2{,}4 < \dfrac{17}{7} < 2{,}5$ ; au centième près : $2{,}42 < \dfrac{17}{7} < 2{,}43$.

**Exercice corrigé**

Range dans l''ordre croissant : $\dfrac{3}{4}$, $\dfrac{5}{8}$ et $\dfrac{2}{3}$.

*Correction.* Le PPMC de 4, 8 et 3 est 24.

$$\frac{3}{4} = \frac{18}{24} \qquad \frac{5}{8} = \frac{15}{24} \qquad \frac{2}{3} = \frac{16}{24}$$

On compare les numérateurs : $15 < 16 < 18$. Donc :

$$\frac{5}{8} < \frac{2}{3} < \frac{3}{4}$$', NULL, 12),
    (v_chapitre_id, 'Simulation : au même dénominateur', 4, 'interactif', '{
  "widget": "fractions-meme-denominateur",
  "consigne": "Choisis deux fractions et laisse la simulation chercher le PPMC des dénominateurs. Les deux barres deviennent comparables case par case."
}', NULL, 10),
    (v_chapitre_id, 'Additionner et soustraire des fractions', 5, 'texte', 'On n''additionne que des parts de même taille. Il faut donc d''abord le même dénominateur.

$$\frac{2}{5} + \frac{1}{3} = \frac{6}{15} + \frac{5}{15} = \frac{11}{15}$$

On additionne les numérateurs, on garde le dénominateur. **Jamais** on n''additionne les dénominateurs : le dénominateur est le nom de la part, pas une quantité.

La soustraction suit exactement la même règle :

$$\frac{5}{6} - \frac{1}{4} = \frac{10}{12} - \frac{3}{12} = \frac{7}{12}$$

Et on termine toujours en simplifiant si c''est possible.

**Exercice corrigé**

Un élève de Bafoussam a dépensé $\dfrac{1}{4}$ de son argent de poche en cahiers, puis $\dfrac{2}{5}$ en nourriture. Quelle fraction de son argent lui reste-t-il ?

*Correction.* Il a dépensé $\dfrac{1}{4} + \dfrac{2}{5}$. Le PPMC de 4 et 5 est 20.

$$\frac{1}{4} + \frac{2}{5} = \frac{5}{20} + \frac{8}{20} = \frac{13}{20}$$

Il lui reste donc $1 - \dfrac{13}{20} = \dfrac{20}{20} - \dfrac{13}{20} = \dfrac{7}{20}$ de son argent.', NULL, 12),
    (v_chapitre_id, 'Simulation : additionner deux fractions', 6, 'interactif', '{
  "widget": "fractions-somme-difference",
  "consigne": "Additionne ou soustrais deux fractions. Essaie d''abord sans réduire : la simulation te montre pourquoi les parts ne s''empilent pas."
}', NULL, 10),
    (v_chapitre_id, 'Multiplier et diviser des fractions', 7, 'texte', 'La multiplication est la plus simple des quatre opérations sur les fractions : pas besoin de même dénominateur.

$$\frac{a}{b} \times \frac{c}{d} = \frac{a \times c}{b \times d}$$

Par exemple $\dfrac{2}{3} \times \dfrac{5}{7} = \dfrac{10}{21}$.

Astuce : simplifie **avant** de multiplier, en croix si besoin. $\dfrac{4}{9} \times \dfrac{3}{8}$ : le 4 et le 8 se simplifient par 4, le 3 et le 9 par 3. Il reste $\dfrac{1}{3} \times \dfrac{1}{2} = \dfrac{1}{6}$. Beaucoup plus court que de calculer $\dfrac{12}{72}$.

Pour diviser, on multiplie par l''inverse :

$$\frac{a}{b} \div \frac{c}{d} = \frac{a}{b} \times \frac{d}{c}$$

**Exercice corrigé**

Calcule $\dfrac{3}{4} \div \dfrac{9}{8}$ et donne le résultat sous forme irréductible.

*Correction.* On multiplie par l''inverse :

$$\frac{3}{4} \div \frac{9}{8} = \frac{3}{4} \times \frac{8}{9}$$

Simplifions avant de multiplier : 3 et 9 se simplifient par 3, 4 et 8 se simplifient par 4.

$$= \frac{1}{1} \times \frac{2}{3} = \frac{2}{3}$$', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre opérations sur les fractions', 8, 'interactif', '{
  "widget": "fractions-quatre-operations",
  "consigne": "Choisis l''opération et les deux fractions. La simulation montre l''étape qui change selon l''opération, et simplifie le résultat."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 2', 9, 'quiz', '{
  "titre": "Quiz du chapitre 2",
  "questions": [
    {
      "question": "La fraction $\\dfrac{84}{126}$ rendue irréductible donne :",
      "choix": [
        "$\\dfrac{2}{3}$",
        "$\\dfrac{4}{6}$",
        "$\\dfrac{42}{63}$",
        "$\\dfrac{12}{18}$"
      ],
      "bonne": 0,
      "explication": "Le PGDC de 84 et 126 est 42, et 84 ÷ 42 = 2, 126 ÷ 42 = 3. Les trois autres écritures valent la même chose mais se simplifient encore."
    },
    {
      "question": "Quelle est la plus grande de ces fractions ?",
      "choix": [
        "$\\dfrac{5}{8}$",
        "$\\dfrac{2}{3}$",
        "$\\dfrac{3}{4}$",
        "$\\dfrac{7}{12}$"
      ],
      "bonne": 2,
      "explication": "Au dénominateur commun 24 : 15/24, 16/24, 18/24 et 14/24. La plus grande est 18/24, soit 3/4."
    },
    {
      "question": "Combien vaut $\\dfrac{2}{5} + \\dfrac{1}{3}$ ?",
      "choix": [
        "$\\dfrac{3}{8}$",
        "$\\dfrac{11}{15}$",
        "$\\dfrac{2}{15}$",
        "$\\dfrac{3}{15}$"
      ],
      "bonne": 1,
      "explication": "Au dénominateur 15 : 6/15 + 5/15 = 11/15. La réponse 3/8 vient de l''erreur classique qui additionne aussi les dénominateurs."
    },
    {
      "question": "Pour diviser par une fraction, on multiplie par :",
      "choix": [
        "son opposé",
        "son inverse",
        "son carré",
        "sa moitié"
      ],
      "bonne": 1,
      "explication": "Diviser par c/d revient à multiplier par d/c, l''inverse. L''opposé, c''est pour l''addition des relatifs."
    },
    {
      "question": "Un encadrement de $\\dfrac{17}{7}$ au dixième près est :",
      "choix": [
        "$2 < \\dfrac{17}{7} < 3$",
        "$2{,}4 < \\dfrac{17}{7} < 2{,}5$",
        "$2{,}42 < \\dfrac{17}{7} < 2{,}43$",
        "$2{,}3 < \\dfrac{17}{7} < 2{,}4$"
      ],
      "bonne": 1,
      "explication": "17 ÷ 7 = 2,428… Au dixième près, il est coincé entre 2,4 et 2,5. Le premier encadrement est à l''unité, le troisième au centième."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 2, Les fractions.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 3 : Les nombres décimaux relatifs
-- Module 5 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 3;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les nombres décimaux relatifs', 3, 'Module 5 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 3 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 3 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Comparer et ranger des relatifs', 1, 'texte', 'Un nombre relatif porte un signe : $+$ ou $-$. On écrit souvent le $+$ sans le marquer.

Sur une droite graduée, ranger des relatifs est facile : **le plus petit est toujours le plus à gauche**.

Deux conséquences à ne jamais oublier :

Tout nombre négatif est plus petit que tout nombre positif. Donc $-100 < 0{,}5$, même si 100 « paraît » plus grand.

Entre deux négatifs, c''est celui qui a la **plus petite distance à zéro** qui est le plus grand. Donc $-3 > -8$, parce que $-3$ est plus près de zéro.

La **distance à zéro** d''un nombre est sa valeur sans le signe. Celle de $-7{,}2$ est $7{,}2$, celle de $+7{,}2$ aussi.

L''**opposé** d''un nombre $x$ est noté $-x$ : c''est le nombre situé à la même distance de zéro, de l''autre côté. Et $x + (-x) = 0$.

**Exercice corrigé**

Range dans l''ordre croissant : $-2{,}5$ ; $3$ ; $-7$ ; $0$ ; $-2{,}05$.

*Correction.* Les négatifs d''abord, du plus éloigné de zéro au plus proche : $-7$, puis $-2{,}5$, puis $-2{,}05$. Attention ici : $2{,}5 > 2{,}05$, donc $-2{,}5 < -2{,}05$. Ensuite 0, puis 3.

$$-7 < -2{,}5 < -2{,}05 < 0 < 3$$', NULL, 12),
    (v_chapitre_id, 'Simulation : ranger des relatifs', 2, 'interactif', '{
  "widget": "ranger-relatifs-5",
  "consigne": "Place les nombres sur la droite graduée, puis range-les. Le classement se vérifie tout seul sur la droite."
}', NULL, 10),
    (v_chapitre_id, 'Additionner et soustraire des relatifs', 3, 'texte', '**Addition.** Deux cas seulement.

Si les deux nombres ont le **même signe** : on garde le signe et on additionne les distances à zéro. $(-4) + (-6) = -10$.

S''ils sont de **signes contraires** : on prend le signe du plus éloigné de zéro et on soustrait les distances. $(-9) + (+4) = -5$, car 9 l''emporte sur 4 et 9 porte le signe moins.

**Soustraction.** C''est là que tout se joue : soustraire un nombre revient à **additionner son opposé**.

$$a - b = a + (-b)$$

Donc $5 - (-3) = 5 + 3 = 8$. Et $-2 - (+7) = -2 + (-7) = -9$.

Transforme systématiquement toute soustraction en addition avant de calculer. Tu n''auras plus qu''une règle à appliquer au lieu de deux.

**Exercice corrigé**

Calcule $A = -8{,}5 - (-3) + (-2{,}5)$.

*Correction.* On transforme la soustraction : $-(-3)$ devient $+3$.

$$A = -8{,}5 + 3 + (-2{,}5)$$

On additionne de gauche à droite. $-8{,}5 + 3$ : signes contraires, 8,5 l''emporte, donc $-5{,}5$. Puis $-5{,}5 + (-2{,}5)$ : même signe, on additionne les distances, $-8$.

$$A = -8$$', NULL, 12),
    (v_chapitre_id, 'Simulation : la somme des relatifs', 4, 'interactif', '{
  "widget": "somme-relatifs-flechee",
  "consigne": "Chaque nombre devient une flèche sur la droite graduée. Les flèches s''enchaînent, et le point d''arrivée est le résultat."
}', NULL, 10),
    (v_chapitre_id, 'Multiplier et diviser des relatifs', 5, 'texte', 'Pour le produit et le quotient, une seule règle, la **règle des signes** :

Deux nombres de **même signe** donnent un résultat **positif**. Deux nombres de **signes contraires** donnent un résultat **négatif**.

$$(-4) \times (-3) = +12 \qquad (-4) \times (+3) = -12$$

Cette règle vaut aussi pour la division : $(-20) \div (-4) = +5$ et $(-20) \div (+4) = -5$.

Quand il y a plusieurs facteurs, compte simplement les signes moins. Un nombre **pair** de moins donne un résultat positif ; un nombre **impair** donne un résultat négatif.

Cela explique la règle des puissances : $a^n$ est positif si $a > 0$, ou si $n$ est pair. Il est négatif seulement si $a < 0$ **et** $n$ impair. Par exemple $(-2)^4 = +16$ mais $(-2)^3 = -8$.

**Exercice corrigé**

Calcule $B = (-2) \times (+5) \times (-3) \times (-1)$, puis $(-3)^4$.

*Correction.* Comptons les signes moins dans $B$ : il y en a trois, donc un nombre impair, donc le résultat sera négatif. Les distances à zéro donnent $2 \times 5 \times 3 \times 1 = 30$.

$$B = -30$$

Pour $(-3)^4$ : l''exposant 4 est pair, donc le résultat est positif. $3^4 = 81$, donc $(-3)^4 = +81$.

Attention à ne pas confondre $(-3)^4 = 81$ et $-3^4 = -81$ : dans le second, seul le 3 est élevé à la puissance.', NULL, 12),
    (v_chapitre_id, 'Simulation : la règle des signes', 6, 'interactif', '{
  "widget": "regle-des-signes",
  "consigne": "Pose une multiplication ou une division, choisis les signes, et prévois le signe du résultat avant de le dévoiler."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 3', 7, 'quiz', '{
  "titre": "Quiz du chapitre 3",
  "questions": [
    {
      "question": "Quel est le plus petit de ces nombres ?",
      "choix": [
        "$-2{,}05$",
        "$-2{,}5$",
        "$0$",
        "$-1{,}9$"
      ],
      "bonne": 1,
      "explication": "Entre deux négatifs, le plus petit est celui qui est le plus loin de zéro. 2,5 > 2,05 > 1,9, donc −2,5 est le plus petit."
    },
    {
      "question": "Combien vaut $5 - (-3)$ ?",
      "choix": [
        "2",
        "8",
        "−8",
        "−2"
      ],
      "bonne": 1,
      "explication": "Soustraire −3 revient à ajouter 3 : 5 + 3 = 8. Le double signe moins devient un plus."
    },
    {
      "question": "Combien vaut $(-4) \\times (-3)$ ?",
      "choix": [
        "−12",
        "+12",
        "−7",
        "+7"
      ],
      "bonne": 1,
      "explication": "Deux nombres de même signe donnent un produit positif : +12. La réponse −7 confondrait produit et somme."
    },
    {
      "question": "Le produit $(-2) \\times (+5) \\times (-3) \\times (-1)$ est :",
      "choix": [
        "positif, car il y a des parenthèses",
        "négatif, car il y a trois signes moins",
        "nul",
        "positif, car il y a quatre facteurs"
      ],
      "bonne": 1,
      "explication": "Trois signes moins, c''est un nombre impair : le résultat est négatif. Il vaut −30."
    },
    {
      "question": "Que vaut $(-3)^4$ ?",
      "choix": [
        "−81",
        "+81",
        "−12",
        "+12"
      ],
      "bonne": 1,
      "explication": "L''exposant 4 est pair, donc le résultat est positif : +81. Attention, −3⁴ sans parenthèses vaudrait −81."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 3, Les nombres décimaux relatifs.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 4 : Le calcul littéral et les équations
-- Module 5 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 4;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le calcul littéral et les équations', 4, 'Module 5 : Relations et opérations fondamentales dans l''ensemble des nombres décimaux et des fractions')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 4 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 4 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Calculer la valeur d''une expression littérale', 1, 'texte', 'Une expression littérale est un calcul où des lettres remplacent des nombres. En 5ème, tu peux rencontrer jusqu''à trois lettres, par exemple $2a + b - c$.

Calculer sa **valeur numérique**, c''est remplacer chaque lettre par le nombre donné, puis effectuer le calcul en respectant les priorités.

Deux conventions d''écriture à maîtriser :

Le signe $\times$ se sous-entend devant une lettre ou une parenthèse : $2a$ veut dire $2 \times a$, et $3(x+1)$ veut dire $3 \times (x+1)$. Mais il ne se sous-entend **jamais** entre deux nombres : $2 \times 5$ ne s''écrit pas $25$.

Quand tu remplaces, **remets les parenthèses** autour des nombres négatifs. Si $a = -3$, alors $2a$ s''écrit $2 \times (-3)$, et non $2-3$.

**Exercice corrigé**

Calcule $E = 2a + b - c$ pour $a = -3$, $b = 7$ et $c = -2$.

*Correction.* On remplace, avec les parenthèses :

$$E = 2 \times (-3) + 7 - (-2)$$

On fait d''abord la multiplication : $2 \times (-3) = -6$.

$$E = -6 + 7 - (-2) = -6 + 7 + 2 = 3$$

$$E = 3$$', NULL, 12),
    (v_chapitre_id, 'Simulation : la valeur numérique', 2, 'interactif', '{
  "widget": "valeur-numerique-3-lettres",
  "consigne": "Règle $a$, $b$ et $c$, y compris sur des valeurs négatives, et regarde la substitution se faire terme à terme avant le calcul."
}', NULL, 10),
    (v_chapitre_id, 'Résoudre une équation du premier degré', 3, 'texte', 'Une équation est une égalité où une lettre, appelée l''inconnue, remplace un nombre qu''on cherche. **Résoudre**, c''est trouver la ou les valeurs qui rendent l''égalité vraie.

Deux formes à connaître par cœur.

$$a + x = b \iff x = b - a$$

$$a \times x = b \iff x = \frac{b}{a} \quad (a \neq 0)$$

L''idée est toujours la même : on fait l''opération **inverse** de celle qui gêne. Ce qui s''ajoute d''un côté se soustrait de l''autre ; ce qui multiplie d''un côté divise de l''autre.

Et on termine **toujours** par une vérification : on remplace $x$ par la valeur trouvée dans l''équation de départ, et on contrôle que les deux membres sont égaux.

**Exercice corrigé**

Résous $5 + x = 12$, puis $4x = 30$.

*Correction.* Première équation : $x = 12 - 5 = 7$.

Vérification : $5 + 7 = 12$. C''est juste, donc $x = 7$.

Seconde équation : $x = \dfrac{30}{4} = \dfrac{15}{2} = 7{,}5$.

Vérification : $4 \times 7{,}5 = 30$. C''est juste, donc $x = 7{,}5$.

Remarque : la solution n''est pas toujours un entier. Ne force pas un résultat « rond ».', NULL, 12),
    (v_chapitre_id, 'Simulation : la balance des équations', 4, 'interactif', '{
  "widget": "balance-equation-5",
  "consigne": "L''équation est une balance en équilibre. Enlève ou ajoute la même chose des deux côtés jusqu''à isoler $x$, sans jamais pencher la balance."
}', NULL, 10),
    (v_chapitre_id, 'Mettre un problème en équation', 5, 'texte', 'C''est l''exercice le plus rentable du chapitre, et celui qui tombe le plus souvent.

La méthode tient en quatre temps.

**Un.** Choisis l''inconnue et nomme-la clairement : « Soit $x$ le nombre de… ». Précise toujours de quoi il s''agit, avec son unité.

**Deux.** Traduis l''énoncé phrase par phrase en une égalité.

**Trois.** Résous l''équation.

**Quatre.** Réponds à la question posée par une phrase, et vérifie que le résultat a un sens. Un nombre de personnes ne peut pas être négatif ni décimal.

**Exercice corrigé**

Au marché de Yaoundé, Awa achète 5 cahiers identiques et une règle à 300 F. Elle paie 2 550 F en tout. Quel est le prix d''un cahier ?

*Correction.* Soit $x$ le prix d''un cahier, en francs CFA.

Les 5 cahiers coûtent $5x$, la règle coûte 300 F, et le total vaut 2 550 F :

$$5x + 300 = 2550$$

On enlève 300 des deux côtés :

$$5x = 2550 - 300 = 2250$$

On divise par 5 :

$$x = \frac{2250}{5} = 450$$

Vérification : $5 \times 450 + 300 = 2250 + 300 = 2550$. C''est bien le total payé.

**Un cahier coûte 450 F CFA.**', NULL, 12),
    (v_chapitre_id, 'Simulation : de l''énoncé à l''équation', 6, 'interactif', '{
  "widget": "mise-en-equation",
  "consigne": "Lis le problème, choisis l''inconnue, puis assemble l''équation morceau par morceau. La simulation refuse les traductions qui ne collent pas à l''énoncé."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 4', 7, 'quiz', '{
  "titre": "Quiz du chapitre 4",
  "questions": [
    {
      "question": "Pour $a = -3$, que vaut $2a$ ?",
      "choix": [
        "−6",
        "−1",
        "6",
        "−23"
      ],
      "bonne": 0,
      "explication": "2a signifie 2 × a, donc 2 × (−3) = −6. La réponse −1 vient de l''erreur qui lit « 2 − 3 »."
    },
    {
      "question": "La solution de $5 + x = 12$ est :",
      "choix": [
        "17",
        "7",
        "−7",
        "2,4"
      ],
      "bonne": 1,
      "explication": "On enlève 5 des deux côtés : x = 12 − 5 = 7. La réponse 17 vient d''une addition au lieu d''une soustraction."
    },
    {
      "question": "La solution de $4x = 30$ est :",
      "choix": [
        "26",
        "120",
        "7,5",
        "34"
      ],
      "bonne": 2,
      "explication": "x = 30 ÷ 4 = 7,5. Une solution n''est pas toujours entière, et il ne faut pas l''arrondir."
    },
    {
      "question": "Awa achète 5 cahiers et une règle à 300 F, et paie 2 550 F. Quelle équation traduit la situation ?",
      "choix": [
        "$5x + 300 = 2550$",
        "$5x - 300 = 2550$",
        "$x + 300 = 2550$",
        "$5(x + 300) = 2550$"
      ],
      "bonne": 0,
      "explication": "Les cinq cahiers coûtent 5x, auxquels s''ajoute la règle à 300 F. La dernière proposition ferait payer la règle cinq fois."
    },
    {
      "question": "Après avoir résolu une équation, que faut-il toujours faire ?",
      "choix": [
        "Arrondir le résultat",
        "Vérifier en remplaçant l''inconnue dans l''équation de départ",
        "Changer le signe",
        "Simplifier par l''inconnue"
      ],
      "bonne": 1,
      "explication": "La vérification est la seule façon d''attraper une erreur de calcul, et elle ne coûte que quelques secondes."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 4, Le calcul littéral et les équations.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 5 : La proportionnalité
-- Module 6 : Organisation et gestion des données, 9 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 5;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La proportionnalité', 5, 'Module 6 : Organisation et gestion des données')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 5 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 5 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Reconnaître une situation de proportionnalité', 1, 'texte', 'Deux grandeurs sont proportionnelles quand on passe de l''une à l''autre en multipliant **toujours par le même nombre**. Ce nombre s''appelle le coefficient de proportionnalité.

Le test est simple : tu divises chaque valeur de la seconde ligne par celle du dessus. Si tu retrouves toujours le même quotient, c''est proportionnel.

| Kilos d''arachides | 1 | 2 | 5 | 8 |
|---|---|---|---|---|
| Prix en F CFA | 600 | 1 200 | 3 000 | 4 800 |

Ici $600 \div 1 = 600$, $1200 \div 2 = 600$, $3000 \div 5 = 600$, $4800 \div 8 = 600$. Le coefficient vaut 600 F par kilo.

Attention aux fausses proportionnalités. L''âge et la taille d''un enfant ne sont pas proportionnels : un homme de 40 ans ne mesure pas 17 mètres. De même, un prix auquel s''ajoute un transport fixe n''est plus proportionnel, parce que zéro article coûterait quand même le transport.

**Exercice corrigé**

Le tableau suivant est-il proportionnel ?

| Nombre de cahiers | 1 | 2 | 4 | 10 |
|---|---|---|---|---|
| Prix payé | 550 | 900 | 1 600 | 3 700 |

*Correction.* $550 \div 1 = 550$ mais $900 \div 2 = 450$. Les quotients diffèrent, donc **ce n''est pas proportionnel**.

L''explication : il y a 200 F de frais fixes, plus 350 F par cahier. On vérifie avec $350 \times 10 + 200 = 3700$. C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : proportionnel ou pas ?', 2, 'interactif', '{
  "widget": "proportionnalite-quotients",
  "consigne": "Affiche les quotients ligne par ligne. S''ils sont tous égaux, le tableau est proportionnel ; sinon, cherche ce qui casse la régularité."
}', NULL, 10),
    (v_chapitre_id, 'Vitesse, masse volumique et débit', 3, 'texte', 'Trois coefficients de proportionnalité portent un nom particulier, parce qu''on les rencontre partout.

**La vitesse moyenne** est le quotient de la distance par la durée :

$$v = \frac{d}{t}$$

Elle s''exprime en km/h ou en m/s. Un car qui fait 240 km en 3 h roule à $240 \div 3 = 80$ km/h.

**La masse volumique** est le quotient de la masse par le volume :

$$\rho = \frac{m}{V}$$

Elle s''exprime en g/cm³ ou en kg/m³. L''eau a une masse volumique de 1 g/cm³.

**Le débit** est le quotient du volume écoulé par la durée :

$$D = \frac{V}{t}$$

Il s''exprime en L/min ou en m³/h. Un robinet qui remplit un seau de 20 L en 4 min a un débit de 5 L/min.

Dans les trois cas, c''est la même idée : une grandeur rapportée à une autre. Et dans les trois cas, tu retrouves les deux autres formules en isolant : $d = v \times t$, $m = \rho \times V$, $V = D \times t$.

**Exercice corrigé**

Un taxi part de Douala à 7 h et arrive à Édéa, à 60 km, à 7 h 50. Quelle est sa vitesse moyenne en km/h ?

*Correction.* La durée est de 50 minutes, soit $\dfrac{50}{60} = \dfrac{5}{6}$ d''heure.

$$v = \frac{d}{t} = \frac{60}{\frac{5}{6}} = 60 \times \frac{6}{5} = 72$$

**La vitesse moyenne est de 72 km/h.**

Le piège est d''écrire $60 \div 50 = 1{,}2$ : on aurait mélangé des kilomètres et des minutes. Convertis toujours avant de diviser.', NULL, 12),
    (v_chapitre_id, 'Simulation : vitesse, débit, masse volumique', 4, 'interactif', '{
  "widget": "coefficients-nommes",
  "consigne": "Choisis la grandeur à calculer et règle les deux autres. La simulation refuse les unités incompatibles et te dit laquelle convertir."
}', NULL, 10),
    (v_chapitre_id, 'Pourcentages et échelles', 5, 'texte', 'Un pourcentage est une fraction de dénominateur 100. Appliquer $t\%$ à une quantité, c''est la multiplier par $\dfrac{t}{100}$.

$$t\% \text{ de } N = \frac{N \times t}{100}$$

Pour une remise, on soustrait ; pour une hausse, on ajoute. Une remise de 15 % sur 4 000 F : la remise vaut $\dfrac{4000 \times 15}{100} = 600$ F, et on paie $4000 - 600 = 3400$ F.

Une **échelle** est elle aussi un coefficient de proportionnalité. À l''échelle $\dfrac{1}{n}$, 1 cm sur le plan représente $n$ cm en vrai.

Donc : mesure réelle $=$ mesure sur le plan $\times\, n$, et mesure sur le plan $=$ mesure réelle $\div\, n$.

Plus $n$ est grand, plus le dessin est petit : une carte au $\dfrac{1}{1000}$ est bien plus réduite qu''un plan au $\dfrac{1}{50}$.

**Exercice corrigé**

Sur un plan à l''échelle $\dfrac{1}{200}$, une salle de classe mesure 4,5 cm de long. Quelle est sa longueur réelle, en mètres ?

*Correction.* Chaque centimètre du plan vaut 200 cm en vrai.

$$4{,}5 \times 200 = 900 \text{ cm}$$

Et $900 \text{ cm} = 9 \text{ m}$.

**La salle mesure 9 mètres de long.** Le résultat est crédible pour une salle de classe, ce qui est un bon signe.', NULL, 12),
    (v_chapitre_id, 'Simulation : pourcentages et échelles', 6, 'interactif', '{
  "widget": "pourcentage-echelle-5",
  "consigne": "Passe du plan au terrain et retour, et applique une remise ou une hausse. Les deux situations cachent le même coefficient."
}', NULL, 10),
    (v_chapitre_id, 'Représenter graphiquement une proportionnalité', 7, 'texte', 'Si tu portes une situation de proportionnalité sur un quadrillage, les points obtenus ont deux propriétés remarquables.

Ils sont **alignés**, et la droite qui les porte **passe par l''origine** du repère.

C''est logique : à zéro kilo d''arachides correspond zéro franc dépensé. Le point $(0 ; 0)$ fait toujours partie du nuage.

Et cela te donne un test graphique très rapide. Si les points ne sont pas alignés, ou si la droite ne vise pas l''origine, il n''y a pas proportionnalité.

C''est exactement ce qui distingue le prix avec frais de transport : les points sont bien alignés, mais la droite coupe l''axe vertical à 200 F, pas à zéro.

**Exercice corrigé**

On relève le prix payé selon le nombre de litres de pétrole acheté : 2 L pour 1 400 F, 5 L pour 3 500 F, 8 L pour 5 600 F. Les points sont-ils alignés avec l''origine ?

*Correction.* Calculons les quotients : $1400 \div 2 = 700$, $3500 \div 5 = 700$, $5600 \div 8 = 700$.

Le coefficient est constant et vaut 700 F par litre, donc la situation est proportionnelle. Les trois points sont donc **alignés avec l''origine**, sur la droite d''équation « prix $= 700 \times$ litres ».

On peut même lire un quatrième point sans calcul : pour 10 L, la droite donne 7 000 F.', NULL, 12),
    (v_chapitre_id, 'Simulation : la droite qui passe par l''origine', 8, 'interactif', '{
  "widget": "graphique-proportionnalite",
  "consigne": "Place les points d''un tableau sur le quadrillage. Ajoute des frais fixes et regarde la droite décoller de l''origine."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 5', 9, 'quiz', '{
  "titre": "Quiz du chapitre 5",
  "questions": [
    {
      "question": "Comment reconnaît-on un tableau de proportionnalité ?",
      "choix": [
        "Les nombres augmentent",
        "Les quotients d''une ligne par l''autre sont tous égaux",
        "La première colonne vaut 1",
        "Les nombres sont entiers"
      ],
      "bonne": 1,
      "explication": "C''est le seul test fiable : un coefficient unique entre les deux lignes. Des nombres qui augmentent ne suffisent pas."
    },
    {
      "question": "Un car parcourt 240 km en 3 h. Sa vitesse moyenne est :",
      "choix": [
        "80 km/h",
        "720 km/h",
        "243 km/h",
        "0,0125 km/h"
      ],
      "bonne": 0,
      "explication": "v = d ÷ t = 240 ÷ 3 = 80 km/h. 720 viendrait d''une multiplication au lieu d''une division."
    },
    {
      "question": "Une remise de 15 % sur 4 000 F fait payer :",
      "choix": [
        "600 F",
        "3 400 F",
        "4 600 F",
        "3 985 F"
      ],
      "bonne": 1,
      "explication": "La remise vaut 600 F, donc on paie 4 000 − 600 = 3 400 F. La réponse 600 F est la remise elle-même, pas le prix payé."
    },
    {
      "question": "Sur un plan au 1/200, 4,5 cm représentent en réalité :",
      "choix": [
        "90 cm",
        "9 m",
        "900 m",
        "2,25 cm"
      ],
      "bonne": 1,
      "explication": "4,5 × 200 = 900 cm, soit 9 m. La conversion finale en mètres est ce qui est attendu."
    },
    {
      "question": "Sur un graphique, une situation de proportionnalité donne :",
      "choix": [
        "des points alignés passant par l''origine",
        "une courbe",
        "des points alignés quelconques",
        "des points dispersés"
      ],
      "bonne": 0,
      "explication": "Les deux conditions comptent. Des points alignés qui ne passent pas par l''origine signalent des frais fixes."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 5, La proportionnalité.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 6 : Les statistiques
-- Module 6 : Organisation et gestion des données, 8 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 6;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les statistiques', 6, 'Module 6 : Organisation et gestion des données')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 6 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 6 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Population, caractère et modalités', 1, 'texte', 'La statistique commence par un vocabulaire précis. Trois mots, et il ne faut pas les confondre.

La **population** est l''ensemble des individus ou des objets étudiés. Ce ne sont pas forcément des personnes : ce peut être des mangues, des villages, des devoirs. Chaque élément s''appelle un individu.

Le **caractère** est la propriété qu''on observe sur chaque individu : la taille, la note, la couleur, le moyen de transport.

Les **modalités** sont les différentes valeurs que peut prendre ce caractère. Pour le caractère « moyen de transport », les modalités pourraient être « à pied », « moto-taxi », « bus », « voiture ».

Un caractère est **quantitatif** quand ses modalités sont des nombres qu''on peut compter ou mesurer (la note, la taille. Il est **qualitatif** quand ce sont des mots) la couleur, le village d''origine.

**Exercice corrigé**

On interroge les 50 élèves d''une classe de 5ème sur leur moyen de transport pour venir au collège. Identifie la population, le caractère, sa nature et ses modalités.

*Correction.* La population est l''ensemble des 50 élèves de la classe ; chaque élève est un individu, et l''effectif total vaut $N = 50$.

Le caractère est le moyen de transport. Il est **qualitatif**, puisque ses valeurs sont des mots et non des nombres.

Les modalités sont les réponses possibles : à pied, moto-taxi, bus, voiture.', NULL, 12),
    (v_chapitre_id, 'Simulation : trier le vocabulaire statistique', 2, 'interactif', '{
  "widget": "vocabulaire-statistique",
  "consigne": "Pour chaque enquête présentée, désigne la population, le caractère et ses modalités, puis dis si le caractère est quantitatif ou qualitatif."
}', NULL, 10),
    (v_chapitre_id, 'Effectifs et tableau des effectifs', 3, 'texte', 'L''**effectif** d''une modalité est le nombre d''individus qui la présentent.

La somme de tous les effectifs est l''**effectif total**, noté $N$. C''est le nombre d''individus de la population. Ce contrôle est précieux : si ta somme ne tombe pas sur $N$, tu as fait une erreur de comptage.

On présente les résultats dans un tableau des effectifs :

| Moyen de transport | à pied | moto-taxi | bus | voiture | Total |
|---|---|---|---|---|---|
| Effectif | 22 | 15 | 9 | 4 | 50 |

Pour construire ce tableau à partir de données brutes, utilise des bâtons de comptage et groupe-les par cinq. C''est la méthode la moins fatigante et la moins risquée.

**Exercice corrigé**

Voici les notes sur 10 de 20 élèves : 7, 5, 8, 7, 6, 9, 5, 7, 8, 6, 7, 10, 6, 5, 7, 8, 9, 6, 7, 8. Construis le tableau des effectifs.

*Correction.* On compte chaque note.

| Note | 5 | 6 | 7 | 8 | 9 | 10 | Total |
|---|---|---|---|---|---|---|---|
| Effectif | 3 | 4 | 6 | 4 | 2 | 1 | 20 |

Contrôle : $3 + 4 + 6 + 4 + 2 + 1 = 20$. C''est bien l''effectif total, donc aucune note n''a été oubliée.

La note la plus fréquente est 7, avec 6 élèves.', NULL, 12),
    (v_chapitre_id, 'Simulation : construire le tableau des effectifs', 4, 'interactif', '{
  "widget": "tableau-effectifs",
  "consigne": "Dépouille une liste de relevés avec des bâtons de comptage. La simulation refuse de valider tant que la somme des effectifs ne tombe pas sur l''effectif total."
}', NULL, 10),
    (v_chapitre_id, 'Les fréquences', 5, 'texte', 'L''effectif seul ne suffit pas à comparer deux groupes de tailles différentes. Dix élèves absents sur 20, ce n''est pas la même chose que dix sur 200.

La **fréquence** d''une modalité est le quotient de son effectif par l''effectif total :

$$f = \frac{\text{effectif de la modalité}}{N}$$

C''est un nombre compris entre 0 et 1, qu''on peut écrire en fraction, en décimal ou en pourcentage.

Deux propriétés servent de contrôle. Chaque fréquence vérifie $0 \leqslant f \leqslant 1$. Et la **somme de toutes les fréquences vaut exactement 1**, soit 100 %. Si tu ne tombes pas sur 1, cherche ton erreur.

**Exercice corrigé**

Reprends le tableau des moyens de transport et calcule les fréquences, en décimal et en pourcentage.

*Correction.* L''effectif total est $N = 50$.

À pied : $22 \div 50 = 0{,}44$, soit 44 %.

Moto-taxi : $15 \div 50 = 0{,}30$, soit 30 %.

Bus : $9 \div 50 = 0{,}18$, soit 18 %.

Voiture : $4 \div 50 = 0{,}08$, soit 8 %.

Contrôle : $0{,}44 + 0{,}30 + 0{,}18 + 0{,}08 = 1$, et $44 + 30 + 18 + 8 = 100$ %. Le tableau est juste.

On peut maintenant dire que presque la moitié des élèves viennent à pied, ce qu''aucun effectif brut ne faisait voir aussi vite.', NULL, 12),
    (v_chapitre_id, 'Simulation : des effectifs aux fréquences', 6, 'interactif', '{
  "widget": "frequences-statistiques",
  "consigne": "Change les effectifs et regarde les fréquences se recalculer. La somme affichée doit toujours tomber sur 1 : c''est ton contrôle."
}', NULL, 10),
    (v_chapitre_id, 'Diagramme en bâtons des moyens de transport', 7, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <line x1="60" y1="200" x2="370" y2="200" stroke="#334155" stroke-width="2"/>
  <line x1="60" y1="200" x2="60" y2="30" stroke="#334155" stroke-width="2"/>
  <text x="30" y="205" font-size="10" fill="#475569">0</text>
  <line x1="56" y1="150" x2="60" y2="150" stroke="#334155" stroke-width="1"/>
  <text x="30" y="154" font-size="10" fill="#475569">7</text>
  <line x1="56" y1="100" x2="60" y2="100" stroke="#334155" stroke-width="1"/>
  <text x="26" y="104" font-size="10" fill="#475569">14</text>
  <line x1="56" y1="50" x2="60" y2="50" stroke="#334155" stroke-width="1"/>
  <text x="26" y="54" font-size="10" fill="#475569">21</text>
  <rect x="85" y="43" width="46" height="157" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.4"/>
  <rect x="155" y="93" width="46" height="107" fill="#86efac" stroke="#14532d" stroke-width="1.4"/>
  <rect x="225" y="136" width="46" height="64" fill="#fcd34d" stroke="#92400e" stroke-width="1.4"/>
  <rect x="295" y="171" width="46" height="29" fill="#fca5a5" stroke="#7f1d1d" stroke-width="1.4"/>
  <text x="108" y="216" font-size="9" fill="#0f172a" text-anchor="middle">à pied</text>
  <text x="178" y="216" font-size="9" fill="#0f172a" text-anchor="middle">moto-taxi</text>
  <text x="248" y="216" font-size="9" fill="#0f172a" text-anchor="middle">bus</text>
  <text x="318" y="216" font-size="9" fill="#0f172a" text-anchor="middle">voiture</text>
  <text x="108" y="37" font-size="10" fill="#1e3a8a" text-anchor="middle">22</text>
  <text x="178" y="87" font-size="10" fill="#14532d" text-anchor="middle">15</text>
  <text x="248" y="130" font-size="10" fill="#92400e" text-anchor="middle">9</text>
  <text x="318" y="165" font-size="10" fill="#7f1d1d" text-anchor="middle">4</text>
  <text x="215" y="22" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Effectifs des 50 élèves</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 6', 8, 'quiz', '{
  "titre": "Quiz du chapitre 6",
  "questions": [
    {
      "question": "Dans une enquête sur les notes d''une classe, qu''appelle-t-on la population ?",
      "choix": [
        "les notes",
        "les élèves de la classe",
        "les modalités",
        "la moyenne"
      ],
      "bonne": 1,
      "explication": "La population est l''ensemble des individus étudiés : les élèves. Les notes sont les modalités du caractère observé."
    },
    {
      "question": "Le caractère « moyen de transport » est :",
      "choix": [
        "quantitatif",
        "qualitatif",
        "un effectif",
        "une fréquence"
      ],
      "bonne": 1,
      "explication": "Ses modalités sont des mots et non des nombres : le caractère est qualitatif."
    },
    {
      "question": "La somme des effectifs de toutes les modalités donne :",
      "choix": [
        "1",
        "100",
        "l''effectif total N",
        "la fréquence"
      ],
      "bonne": 2,
      "explication": "C''est le contrôle de base du dépouillement : si la somme ne tombe pas sur N, un individu a été oublié ou compté deux fois."
    },
    {
      "question": "Sur 50 élèves, 22 viennent à pied. La fréquence correspondante est :",
      "choix": [
        "0,44",
        "22",
        "2,27",
        "0,22"
      ],
      "bonne": 0,
      "explication": "f = 22 ÷ 50 = 0,44, soit 44 %. La réponse 2,27 inverse le quotient."
    },
    {
      "question": "La somme de toutes les fréquences d''un tableau vaut toujours :",
      "choix": [
        "N",
        "0",
        "1",
        "la plus grande fréquence"
      ],
      "bonne": 2,
      "explication": "Elle vaut 1, c''est-à-dire 100 %. C''est la vérification à faire systématiquement."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 6, Les statistiques.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 7 : Les distances et la médiatrice
-- Module 7 : Configurations et transformations élémentaires du plan, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les distances et la médiatrice', 7, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 7 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 7 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'L''inégalité triangulaire', 1, 'texte', 'Pour trois points $A$, $B$ et $C$ du plan, on a toujours :

$$AC \leqslant AB + BC$$

Autrement dit, le chemin direct de $A$ à $C$ n''est jamais plus long que le détour par $B$. La ligne droite est le plus court chemin.

Le cas d''égalité est le plus intéressant. On a $AC = AB + BC$ **si et seulement si** le point $B$ appartient au segment $[AC]$. Si $B$ est ailleurs, l''inégalité est stricte.

Cette propriété sert à savoir si un triangle est constructible. Pour trois longueurs données, le triangle existe seulement si **la plus grande est plus petite que la somme des deux autres**. Sinon les deux arcs de cercle ne se rencontrent jamais.

**Exercice corrigé**

Peut-on construire un triangle de côtés 3 cm, 4 cm et 9 cm ?

*Correction.* La plus grande longueur est 9 cm. La somme des deux autres vaut $3 + 4 = 7$ cm.

Comme $9 > 7$, l''inégalité triangulaire n''est pas respectée : **ce triangle n''existe pas**.

En traçant, tu verrais les deux arcs rester chacun de leur côté, trop courts pour se croiser. En revanche, avec 3 cm, 4 cm et 6 cm, on aurait $6 < 3 + 4 = 7$, et le triangle serait constructible.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''inégalité triangulaire', 2, 'interactif', '{
  "widget": "inegalite-triangulaire",
  "consigne": "Règle les trois longueurs et regarde les arcs se rapprocher ou s''éloigner. Cherche le moment exact où le triangle cesse d''exister."
}', NULL, 10),
    (v_chapitre_id, 'Caractériser un segment et une médiatrice', 3, 'texte', 'Deux caractérisations à connaître par cœur, parce qu''elles servent à **justifier** et pas seulement à constater.

**Le segment.** Un point $M$ appartient au segment $[AB]$ si et seulement si :

$$MA + MB = AB$$

C''est le cas d''égalité de l''inégalité triangulaire. Si la somme dépasse $AB$, le point est en dehors du segment.

**La médiatrice.** Un point $M$ appartient à la médiatrice de $[AB]$ si et seulement si :

$$MA = MB$$

La médiatrice est donc **l''ensemble de tous les points à égale distance de $A$ et de $B$**. C''est sa vraie définition, bien plus utile que « la perpendiculaire au milieu », qui n''en est qu''une conséquence.

Pour la construire à la règle et au compas : tu prends un écartement plus grand que la moitié de $AB$, tu traces un arc depuis $A$, puis le même depuis $B$. Les deux arcs se coupent en deux points, et la droite qui les joint est la médiatrice.

**Exercice corrigé**

$A$ et $B$ sont deux points tels que $AB = 7$ cm. Un point $M$ vérifie $MA = 4$ cm et $MB = 3$ cm. Que peux-tu dire de $M$ ? Et si $MA = MB = 5$ cm ?

*Correction.* Premier cas : $MA + MB = 4 + 3 = 7 = AB$. L''égalité est atteinte, donc **$M$ appartient au segment $[AB]$**.

Second cas : $MA = MB = 5$ cm, donc $M$ est à égale distance de $A$ et de $B$ : **$M$ appartient à la médiatrice de $[AB]$**.

Remarque : il n''est pas sur $[AB]$, car $5 + 5 = 10 \neq 7$. Il est au-dessus ou au-dessous du segment.', NULL, 12),
    (v_chapitre_id, 'Simulation : la médiatrice, ensemble de points', 4, 'interactif', '{
  "widget": "mediatrice-ensemble-points",
  "consigne": "Déplace le point M et surveille MA et MB. Marque tous les endroits où les deux distances sont égales : la médiatrice se dessine d''elle-même."
}', NULL, 10),
    (v_chapitre_id, 'Construire à la règle et au compas', 5, 'texte', 'Trois constructions reposent sur le même geste : reporter un écartement.

**La médiatrice d''un segment.** Deux arcs de même rayon, depuis chaque extrémité. La droite qui joint leurs deux intersections est la médiatrice.

**Le milieu d''un segment.** C''est le point où la médiatrice coupe le segment. On ne mesure pas : on construit, et c''est bien plus précis.

**Reporter une longueur.** On ouvre le compas sur $[AB]$, et on pose la pointe où l''on veut. L''écartement ne change pas pendant le déplacement : c''est tout l''intérêt du compas.

Une règle de présentation qui rapporte des points à l''examen : **laisse les traits de construction visibles**. Un correcteur doit voir les arcs. Une figure propre mais sans traces de compas ne prouve rien.

**Exercice corrigé**

Construis un point $M$ tel que $MA = MB$ et $MA = 5$ cm, avec $AB = 7$ cm.

*Correction.* Puisque $MA = MB$, le point $M$ est sur la médiatrice de $[AB]$. On la construit d''abord, avec deux arcs de rayon supérieur à 3,5 cm.

Puisque $MA = 5$ cm, le point $M$ est aussi sur le cercle de centre $A$ et de rayon 5 cm. On trace ce cercle.

$M$ est donc à l''intersection de la médiatrice et de ce cercle. Il y a **deux solutions**, une de chaque côté du segment, et il faut le dire, c''est ce qu''attend le correcteur.', NULL, 12),
    (v_chapitre_id, 'Simulation : construire au compas', 6, 'interactif', '{
  "widget": "construction-compas-5",
  "consigne": "Enchaîne les trois gestes : reporter une longueur, trouver un milieu, tracer une médiatrice. Les traits de construction restent affichés."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 7, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "Peut-on construire un triangle de côtés 3 cm, 4 cm et 9 cm ?",
      "choix": [
        "Oui",
        "Non, car 9 > 3 + 4",
        "Oui, mais il sera plat",
        "On ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "La plus grande longueur doit rester inférieure à la somme des deux autres. Ici 9 > 7, donc les arcs ne se croisent pas."
    },
    {
      "question": "Si $MA + MB = AB$, que peut-on dire du point M ?",
      "choix": [
        "Il est sur la médiatrice de [AB]",
        "Il appartient au segment [AB]",
        "Il est le milieu de [AB]",
        "Il est en dehors de [AB]"
      ],
      "bonne": 1,
      "explication": "C''est le cas d''égalité de l''inégalité triangulaire : il caractérise exactement l''appartenance au segment. Le milieu vérifierait en plus MA = MB."
    },
    {
      "question": "La médiatrice de [AB] est l''ensemble des points M tels que :",
      "choix": [
        "MA + MB = AB",
        "MA = MB",
        "MA = AB",
        "MA × MB = AB"
      ],
      "bonne": 1,
      "explication": "L''équidistance est la définition même de la médiatrice. Être perpendiculaire au milieu en est la conséquence."
    },
    {
      "question": "Pour tracer une médiatrice au compas, l''écartement doit être :",
      "choix": [
        "égal à AB",
        "supérieur à la moitié de AB",
        "inférieur à la moitié de AB",
        "quelconque"
      ],
      "bonne": 1,
      "explication": "En dessous de la moitié de AB, les deux arcs restent chacun de leur côté et ne se coupent jamais."
    },
    {
      "question": "Combien y a-t-il de points M vérifiant MA = MB = 5 cm, avec AB = 7 cm ?",
      "choix": [
        "aucun",
        "un seul",
        "deux",
        "une infinité"
      ],
      "bonne": 2,
      "explication": "Le cercle de centre A et de rayon 5 cm coupe la médiatrice en deux points, un de chaque côté du segment."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 7, Les distances et la médiatrice.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 8 : Les triangles
-- Module 7 : Configurations et transformations élémentaires du plan, 9 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 8;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les triangles', 8, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 8 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 8 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'La somme des angles d''un triangle', 1, 'texte', 'Dans **tout** triangle, la somme des mesures des trois angles vaut 180°.

$$\widehat{A} + \widehat{B} + \widehat{C} = 180°$$

Cette propriété ne dépend ni de la forme ni de la taille du triangle. Elle est vraie pour un petit triangle allongé comme pour un grand triangle régulier.

Tu peux la vérifier toi-même : découpe un triangle en papier, arrache ses trois coins et pose-les côte à côte sur une ligne. Ils forment un angle plat.

Deux conséquences utiles.

Un triangle ne peut pas avoir deux angles droits : il resterait 0° pour le troisième. Il ne peut pas non plus avoir deux angles obtus.

Dans un triangle rectangle, les deux angles aigus sont **complémentaires** : leur somme vaut 90°, puisque l''angle droit occupe déjà 90° sur les 180.

**Exercice corrigé**

Dans un triangle $ABC$, $\widehat{A} = 47°$ et $\widehat{B} = 68°$. Calcule $\widehat{C}$.

*Correction.* La somme des trois angles vaut 180°, donc :

$$\widehat{C} = 180° - 47° - 68° = 180° - 115° = 65°$$

$$\widehat{C} = 65°$$

Contrôle : $47 + 68 + 65 = 180$. C''est juste. Et comme aucun angle ne dépasse 90°, le triangle est acutangle.', NULL, 12),
    (v_chapitre_id, 'Simulation : les 180 degrés', 2, 'interactif', '{
  "widget": "somme-angles-triangle",
  "consigne": "Déforme le triangle en déplaçant ses sommets. Les trois mesures changent, mais leur somme reste bloquée sur 180°."
}', NULL, 10),
    (v_chapitre_id, 'Les triangles particuliers', 3, 'texte', 'Trois formes reviennent sans cesse, chacune avec ses propriétés caractéristiques.

**Le triangle isocèle** a deux côtés de même longueur. Ses deux angles à la base sont alors égaux, et réciproquement : deux angles égaux entraînent deux côtés égaux.

**Le triangle équilatéral** a ses trois côtés de même longueur. Ses trois angles valent donc chacun $180° \div 3 = 60°$, quelle que soit sa taille.

**Le triangle rectangle** a un angle droit. Son plus long côté, opposé à l''angle droit, s''appelle l''hypoténuse. Et ses deux angles aigus sont complémentaires.

Un triangle peut cumuler : un triangle rectangle isocèle a un angle de 90° et deux angles de 45°.

**Exercice corrigé**

Un triangle $ABC$ est isocèle en $A$, et $\widehat{A} = 40°$. Calcule les deux autres angles.

*Correction.* Isocèle en $A$ signifie que $AB = AC$, donc les angles à la base, $\widehat{B}$ et $\widehat{C}$, sont égaux.

Il reste $180° - 40° = 140°$ à partager entre eux, à parts égales :

$$\widehat{B} = \widehat{C} = \frac{140°}{2} = 70°$$

Contrôle : $40 + 70 + 70 = 180$. C''est juste.

Attention au piège : l''angle au sommet n''est pas forcément celui qui est donné. Lis toujours en quel sommet le triangle est isocèle.', NULL, 12),
    (v_chapitre_id, 'Simulation : reconnaître un triangle', 4, 'interactif', '{
  "widget": "triangles-particuliers-5",
  "consigne": "Déplace un sommet jusqu''à obtenir un isocèle, un rectangle, puis un rectangle isocèle. Les mesures confirment ou démentent ton œil."
}', NULL, 10),
    (v_chapitre_id, 'Construire un triangle et calculer son aire', 5, 'texte', 'En 5ème, une construction nouvelle s''ajoute : connaissant **un côté et les deux angles qui lui sont adjacents**.

La méthode : tu traces le côté à la règle, puis tu reportes chaque angle au rapporteur depuis chacune de ses extrémités. Les deux demi-droites obtenues se coupent au troisième sommet.

Cela marche toujours, à une condition : la somme des deux angles donnés doit rester inférieure à 180°. Sinon les deux demi-droites s''éloignent l''une de l''autre et ne se rencontrent jamais.

Pour l''**aire**, la formule est :

$$\mathcal{A} = \frac{\text{base} \times \text{hauteur}}{2}$$

La hauteur est le segment perpendiculaire mené du sommet opposé à la base. Ce n''est pas le côté oblique : c''est l''erreur la plus fréquente.

Et tu peux choisir n''importe lequel des trois côtés comme base, à condition de prendre la hauteur qui lui correspond. Le résultat sera le même : c''est un excellent moyen de vérifier un calcul.

**Exercice corrigé**

Construis le triangle $ABC$ tel que $BC = 6$ cm, $\widehat{B} = 50°$ et $\widehat{C} = 60°$. Quelle est la mesure de $\widehat{A}$ ? Puis calcule l''aire sachant que la hauteur issue de $A$ mesure 3,5 cm.

*Correction.* On trace $[BC]$ de 6 cm. Depuis $B$, on reporte 50° ; depuis $C$, on reporte 60°. Les deux demi-droites se coupent en $A$.

L''angle restant vaut $\widehat{A} = 180° - 50° - 60° = 70°$.

Pour l''aire, avec $[BC]$ comme base :

$$\mathcal{A} = \frac{6 \times 3{,}5}{2} = \frac{21}{2} = 10{,}5 \text{ cm}^2$$', NULL, 12),
    (v_chapitre_id, 'Simulation : la base et sa hauteur', 6, 'interactif', '{
  "widget": "aire-triangle-5",
  "consigne": "Change de base et regarde la hauteur correspondante bouger. L''aire, elle, ne bouge pas : c''est ton contrôle de calcul."
}', NULL, 10),
    (v_chapitre_id, 'Les droites particulières du triangle', 7, 'texte', 'Quatre familles de droites, qu''il ne faut pas confondre. Deux partent d''un sommet, deux se rapportent à un côté ou à un angle.

La **hauteur** part d''un sommet et tombe perpendiculairement sur le côté opposé. Dans un triangle obtusangle, elle peut tomber en dehors du triangle, et c''est normal.

La **médiane** part d''un sommet et rejoint le **milieu** du côté opposé. Elle n''est pas perpendiculaire, sauf cas particulier.

La **médiatrice** se rapporte à un **côté** : elle lui est perpendiculaire et passe par son milieu. Elle ne passe pas forcément par un sommet.

La **bissectrice** se rapporte à un **angle** : elle le partage en deux angles égaux.

Un bon réflexe pour ne plus les confondre : demande-toi d''abord si la droite part d''un sommet ou se rapporte à un côté.

Dans un triangle isocèle en $A$, les quatre droites issues de $A$ se confondent. C''est le seul cas où cela arrive, et cela sert souvent à démontrer.

**Exercice corrigé**

Dans un triangle $ABC$, la droite $(d)$ passe par $A$ et coupe $[BC]$ en son milieu $I$. Est-ce une médiane, une médiatrice ou une hauteur ?

*Correction.* Elle part du sommet $A$ et rejoint le milieu du côté opposé : c''est donc une **médiane**.

Ce n''est pas une médiatrice, car une médiatrice n''a aucune raison de passer par $A$. Et ce n''est une hauteur que si, en plus, $(AI)$ est perpendiculaire à $(BC)$, ce qui n''arriverait que si le triangle était isocèle en $A$.', NULL, 12),
    (v_chapitre_id, 'Simulation : hauteur, médiane, médiatrice, bissectrice', 8, 'interactif', '{
  "widget": "droites-triangle-5",
  "consigne": "Choisis la droite à tracer et déplace le sommet. Repère le moment où les quatre se confondent : il te dira quelle est la forme du triangle."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 8', 9, 'quiz', '{
  "titre": "Quiz du chapitre 8",
  "questions": [
    {
      "question": "Dans un triangle, $\\widehat{A} = 47°$ et $\\widehat{B} = 68°$. Combien vaut $\\widehat{C}$ ?",
      "choix": [
        "65°",
        "115°",
        "75°",
        "45°"
      ],
      "bonne": 0,
      "explication": "180 − 47 − 68 = 65°. La réponse 115° est la somme des deux angles donnés, pas le troisième."
    },
    {
      "question": "Dans un triangle équilatéral, chaque angle mesure :",
      "choix": [
        "45°",
        "60°",
        "90°",
        "cela dépend de la taille"
      ],
      "bonne": 1,
      "explication": "180 ÷ 3 = 60°, et cela ne dépend jamais de la taille du triangle."
    },
    {
      "question": "Un triangle isocèle en A a $\\widehat{A} = 40°$. Les angles à la base valent :",
      "choix": [
        "40°",
        "70°",
        "100°",
        "140°"
      ],
      "bonne": 1,
      "explication": "Il reste 140° à partager entre deux angles égaux, soit 70° chacun."
    },
    {
      "question": "L''aire d''un triangle de base 6 cm et de hauteur 3,5 cm vaut :",
      "choix": [
        "21 cm²",
        "10,5 cm²",
        "9,5 cm²",
        "10,5 cm"
      ],
      "bonne": 1,
      "explication": "(6 × 3,5) ÷ 2 = 10,5 cm². Oublier de diviser par 2 donne 21, et l''unité d''une aire est le cm²."
    },
    {
      "question": "Une droite qui part d''un sommet et rejoint le milieu du côté opposé est :",
      "choix": [
        "une hauteur",
        "une médiane",
        "une médiatrice",
        "une bissectrice"
      ],
      "bonne": 1,
      "explication": "C''est la définition de la médiane. La médiatrice se rapporte à un côté, pas à un sommet."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 8, Les triangles.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 9 : Les polygones
-- Module 7 : Configurations et transformations élémentaires du plan, 9 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 9;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les polygones', 9, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 9 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 9 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Reconnaître les polygones', 1, 'texte', 'Un polygone est une figure fermée formée de segments. On le nomme par son nombre de côtés.

Trois côtés : triangle. Quatre : quadrilatère. Cinq : **pentagone**. Six : **hexagone**. Huit : **octogone**.

Un polygone est **régulier** quand tous ses côtés ont la même longueur **et** tous ses angles la même mesure. Il faut les deux conditions : un losange a quatre côtés égaux mais n''est pas régulier, parce que ses angles diffèrent.

Pour un polygone régulier à $n$ côtés, l''**angle au centre** vaut :

$$\frac{360°}{n}$$

C''est l''angle qui sépare deux sommets consécutifs vus depuis le centre. Pour l''hexagone, $360 \div 6 = 60°$ ; pour l''octogone, $360 \div 8 = 45°$.

Cette formule donne une méthode de construction : on trace un cercle et on reporte l''angle au centre autant de fois qu''il y a de côtés.

**Exercice corrigé**

Quel est l''angle au centre d''un pentagone régulier ? Comment le construire dans un cercle ?

*Correction.* Pour $n = 5$ :

$$\frac{360°}{5} = 72°$$

Pour le construire, on trace un cercle de centre $O$, on place un premier point $A$ sur le cercle, puis on reporte au rapporteur un angle de 72° depuis $[OA]$ pour obtenir $B$, et ainsi de suite.

Contrôle : $5 \times 72 = 360$. On revient exactement au point de départ, ce qui prouve que la construction se referme.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''angle au centre', 2, 'interactif', '{
  "widget": "polygone-regulier-5",
  "consigne": "Choisis le nombre de côtés et regarde l''angle au centre se calculer. Reporte-le tout autour du cercle jusqu''à refermer le polygone."
}', NULL, 10),
    (v_chapitre_id, 'Les caractérisations du parallélogramme', 3, 'texte', 'Un quadrilatère est un parallélogramme lorsque ses côtés opposés sont parallèles. Mais pour **démontrer** qu''une figure en est un, tu disposes de quatre portes d''entrée, et il suffit d''en franchir une seule.

Un quadrilatère est un parallélogramme si :

ses côtés opposés sont parallèles deux à deux ;

ou ses côtés opposés sont de même longueur deux à deux ;

ou ses **diagonales se coupent en leur milieu** ;

ou ses angles opposés sont égaux, et alors deux angles consécutifs sont supplémentaires, leur somme vaut 180°.

La troisième est la plus utile en exercice : une seule vérification, sur le point d''intersection des diagonales.

Et la famille se précise : avec un angle droit, c''est un **rectangle** ; avec deux côtés consécutifs égaux, un **losange** ; avec les deux, un **carré**.

**Exercice corrigé**

$ABCD$ est un quadrilatère dont les diagonales $[AC]$ et $[BD]$ se coupent en leur milieu $O$. De plus, $AC = BD$. Quelle est la nature précise de $ABCD$ ?

*Correction.* Les diagonales se coupent en leur milieu, donc $ABCD$ est un **parallélogramme**.

De plus, ses diagonales sont de même longueur. Or un parallélogramme dont les diagonales sont égales est un **rectangle**.

$ABCD$ est donc un rectangle. Il faudrait en plus des diagonales perpendiculaires pour que ce soit un carré.', NULL, 12),
    (v_chapitre_id, 'Simulation : la famille des quadrilatères', 4, 'interactif', '{
  "widget": "famille-quadrilateres-5",
  "consigne": "Déforme le quadrilatère et surveille les quatre caractérisations. Le nom de la figure change dès qu''une condition s''ajoute."
}', NULL, 10),
    (v_chapitre_id, 'Trapèzes, axes et centres de symétrie', 5, 'texte', 'Un **trapèze** est un quadrilatère qui a au moins deux côtés opposés parallèles. Ces deux côtés s''appellent les bases.

Le **trapèze isocèle** a en plus ses deux côtés non parallèles de même longueur. Il possède alors **un axe de symétrie** : la médiatrice de ses bases.

Attention : un trapèze isocèle n''a pas de centre de symétrie. Avoir un axe et avoir un centre sont deux choses différentes.

Résumons pour les figures du programme.

Le parallélogramme a un centre de symétrie (le point d''intersection des diagonales) mais aucun axe.

Le rectangle a un centre et deux axes ; le losange, un centre et deux axes ; le carré, un centre et quatre axes.

L''hexagone régulier a un centre et six axes ; l''octogone régulier, un centre et huit axes.

**Exercice corrigé**

Combien d''axes de symétrie possède un hexagone régulier ? A-t-il un centre de symétrie ?

*Correction.* L''hexagone régulier possède **six axes de symétrie** : trois passent par deux sommets opposés, et trois par les milieux de deux côtés opposés.

Il possède aussi un **centre de symétrie**, le centre du cercle qui le circonscrit. En effet, un demi-tour autour de ce point ramène la figure sur elle-même.

Règle générale utile : un polygone régulier à $n$ côtés a $n$ axes de symétrie, et il a un centre de symétrie seulement si $n$ est **pair**. Le triangle équilatéral, avec $n = 3$, n''en a donc pas.', NULL, 12),
    (v_chapitre_id, 'Simulation : axes et centre d''un polygone', 6, 'interactif', '{
  "widget": "symetries-polygones",
  "consigne": "Fais tourner ou replier la figure. Compte les axes, puis vérifie si le demi-tour la ramène sur elle-même."
}', NULL, 10),
    (v_chapitre_id, 'Les aires du parallélogramme et du trapèze', 7, 'texte', 'Deux formules nouvelles, et dans les deux cas un découpage explique tout.

**Le parallélogramme.**

$$\mathcal{A} = \text{base} \times \text{hauteur}$$

Pourquoi ? Découpe le triangle qui dépasse à droite et glisse-le à gauche : tu obtiens un rectangle de mêmes base et hauteur. Rien n''a été ajouté ni enlevé, donc l''aire est la même.

La hauteur est le segment perpendiculaire entre les deux bases, **pas le côté oblique**. C''est l''erreur qui coûte le plus de points.

**Le trapèze.**

$$\mathcal{A} = \frac{(B + b) \times h}{2}$$

où $B$ et $b$ sont les deux bases et $h$ la hauteur. Autrement dit : la moyenne des deux bases, multipliée par la hauteur.

Pourquoi ? Deux trapèzes identiques, dont l''un retourné, s''assemblent en un parallélogramme de base $B + b$ et de hauteur $h$. Le trapèze en est la moitié.

**Exercice corrigé**

Un champ a la forme d''un trapèze dont les bases mesurent 25 m et 15 m, et la hauteur 12 m. Quelle est son aire ?

*Correction.*

$$\mathcal{A} = \frac{(25 + 15) \times 12}{2} = \frac{40 \times 12}{2} = \frac{480}{2} = 240$$

**L''aire du champ est de 240 m².**

Contrôle de bon sens : le trapèze est compris entre un rectangle de 15 m sur 12 m (180 m²) et un de 25 m sur 12 m (300 m²). Nos 240 m² sont bien entre les deux.', NULL, 12),
    (v_chapitre_id, 'Simulation : découper pour trouver l''aire', 8, 'interactif', '{
  "widget": "aires-parallelogramme-trapeze",
  "consigne": "Fais glisser le triangle du parallélogramme, puis retourne un second trapèze pour fabriquer le parallélogramme. Les formules se construisent sous tes yeux."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 9', 9, 'quiz', '{
  "titre": "Quiz du chapitre 9",
  "questions": [
    {
      "question": "Quel est l''angle au centre d''un pentagone régulier ?",
      "choix": [
        "60°",
        "72°",
        "45°",
        "108°"
      ],
      "bonne": 1,
      "explication": "360 ÷ 5 = 72°. La valeur 108° est l''angle intérieur du pentagone, pas l''angle au centre."
    },
    {
      "question": "Un quadrilatère dont les diagonales se coupent en leur milieu est :",
      "choix": [
        "un trapèze",
        "un parallélogramme",
        "forcément un carré",
        "un polygone régulier"
      ],
      "bonne": 1,
      "explication": "C''est l''une des quatre caractérisations du parallélogramme, et la plus rapide à vérifier."
    },
    {
      "question": "Un parallélogramme dont les diagonales sont de même longueur est :",
      "choix": [
        "un losange",
        "un rectangle",
        "un trapèze",
        "un carré"
      ],
      "bonne": 1,
      "explication": "Des diagonales égales donnent un rectangle. Il faudrait en plus qu''elles soient perpendiculaires pour avoir un carré."
    },
    {
      "question": "Combien d''axes de symétrie a un hexagone régulier ?",
      "choix": [
        "3",
        "6",
        "2",
        "une infinité"
      ],
      "bonne": 1,
      "explication": "Un polygone régulier à n côtés a n axes de symétrie, donc six ici."
    },
    {
      "question": "L''aire d''un trapèze de bases 25 m et 15 m et de hauteur 12 m vaut :",
      "choix": [
        "480 m²",
        "240 m²",
        "300 m²",
        "40 m²"
      ],
      "bonne": 1,
      "explication": "(25 + 15) × 12 ÷ 2 = 240 m². Oublier de diviser par 2 donne 480."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 9, Les polygones.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 10 : Les symétries et leurs propriétés
-- Module 7 : Configurations et transformations élémentaires du plan, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 10;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les symétries et leurs propriétés', 10, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 10 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 10 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Ce que les symétries conservent', 1, 'texte', 'La symétrie centrale et la symétrie orthogonale ont une propriété commune, et c''est la plus utile : elles **conservent** presque tout.

Elles conservent les **distances** : si $A''$ et $B''$ sont les images de $A$ et $B$, alors $A''B'' = AB$.

Elles conservent les **mesures d''angles**.

Elles conservent l''**alignement** : trois points alignés ont des images alignées.

Elles conservent le **parallélisme** et l''**orthogonalité** : deux droites parallèles ont des images parallèles.

Elles conservent donc les **formes** et les **aires**. L''image d''un cercle est un cercle de même rayon, l''image d''un triangle rectangle est un triangle rectangle.

Ce qu''elles ne conservent pas, c''est la position, et, pour la symétrie orthogonale, le **sens** : la figure est retournée, comme dans un miroir.

**Exercice corrigé**

$ABC$ est un triangle rectangle en $B$ avec $AB = 3$ cm et $BC = 4$ cm. On construit son symétrique $A''B''C''$ par rapport à un point $O$. Que peut-on dire de $A''B''C''$ sans faire aucune mesure ?

*Correction.* La symétrie centrale conserve les distances, donc $A''B'' = 3$ cm et $B''C'' = 4$ cm.

Elle conserve les mesures d''angles, donc $A''B''C''$ est **rectangle en $B''$**.

Elle conserve les aires : celle de $A''B''C''$ vaut $\dfrac{3 \times 4}{2} = 6$ cm², comme celle de $ABC$.

Aucune mesure n''a été nécessaire : tout découle des propriétés de conservation. C''est exactement ce que le correcteur attend.', NULL, 12),
    (v_chapitre_id, 'Simulation : ce qui se conserve', 2, 'interactif', '{
  "widget": "symetries-conservation",
  "consigne": "Construis l''image d''une figure, puis mesure longueurs, angles et aire des deux côtés. Cherche ce qui change : il n''y a presque rien."
}', NULL, 10),
    (v_chapitre_id, 'Le tableau de correspondance', 3, 'texte', 'Quand une figure est transformée, le plus sûr est d''écrire un **tableau de correspondance** : chaque élément de la figure de départ, et son image.

| Figure de départ | $A$ | $B$ | $C$ | $[AB]$ | $(AC)$ | $\widehat{ABC}$ |
|---|---|---|---|---|---|---|
| Image | $A''$ | $B''$ | $C''$ | $[A''B'']$ | $(A''C'')$ | $\widehat{A''B''C''}$ |

Ce tableau n''est pas une formalité : c''est l''outil qui permet de **justifier** une propriété. Une rédaction d''examen ressemble à ceci.

« Par la symétrie de centre $O$, $[AB]$ a pour image $[A''B'']$. Or la symétrie centrale conserve les distances. Donc $A''B'' = AB = 5$ cm. »

Trois phrases : ce qui se correspond, la propriété utilisée, la conclusion. C''est ce triplet que le barème récompense.

**Exercice corrigé**

$ABCD$ est un parallélogramme. On note $A''$, $B''$, $C''$ et $D''$ les images de ses sommets par la symétrie de centre $O$. Démontre que $A''B''C''D''$ est aussi un parallélogramme.

*Correction.* Dressons le tableau : $(AB)$ a pour image $(A''B'')$, et $(DC)$ a pour image $(D''C'')$.

Or $ABCD$ est un parallélogramme, donc $(AB)$ et $(DC)$ sont parallèles.

Et la symétrie centrale conserve le parallélisme. Donc $(A''B'')$ et $(D''C'')$ sont parallèles.

Le même raisonnement appliqué à $(AD)$ et $(BC)$ montre que $(A''D'')$ et $(B''C'')$ sont parallèles.

Les côtés opposés de $A''B''C''D''$ sont donc parallèles deux à deux : **$A''B''C''D''$ est un parallélogramme**.', NULL, 12),
    (v_chapitre_id, 'Simulation : rédiger une justification', 4, 'interactif', '{
  "widget": "tableau-correspondance",
  "consigne": "Assemble la justification en trois morceaux : la correspondance, la propriété de conservation, la conclusion. Les morceaux mal placés sont refusés."
}', NULL, 10),
    (v_chapitre_id, 'Reconnaître axes et centres d''une configuration', 5, 'texte', 'Devant une figure, pose-toi deux questions.

**Y a-t-il un axe ?** Imagine que tu replies la feuille. Si les deux moitiés se superposent exactement, le pli est un axe de symétrie.

**Y a-t-il un centre ?** Imagine que tu fais tourner la figure d''un demi-tour autour d''un point. Si elle retombe sur elle-même, ce point est un centre de symétrie.

Les deux sont indépendants. Le parallélogramme a un centre sans axe ; le trapèze isocèle et le triangle isocèle ont un axe sans centre ; le rectangle a les deux ; le triangle quelconque n''a ni l''un ni l''autre.

Un repère rapide : si une figure a un centre de symétrie, alors chaque point a son « vis-à-vis » de l''autre côté du centre, à la même distance. Cherche les paires.

**Exercice corrigé**

Pour chacune de ces figures, dis si elle possède un axe de symétrie, un centre, les deux ou aucun : un losange, un triangle isocèle non équilatéral, un parallélogramme quelconque.

*Correction.* Le **losange** possède deux axes (ses diagonales) et un centre, leur point d''intersection. Il a donc les deux.

Le **triangle isocèle** possède un axe, la médiatrice de sa base. Mais aucun centre : un demi-tour le mettrait la pointe en bas.

Le **parallélogramme quelconque** possède un centre, l''intersection de ses diagonales, mais aucun axe. C''est le cas qui surprend le plus.', NULL, 12),
    (v_chapitre_id, 'Simulation : axe, centre, ou ni l''un ni l''autre', 6, 'interactif', '{
  "widget": "axes-centres-configuration",
  "consigne": "Pour chaque figure, essaie le pli puis le demi-tour. Parie avant de tester, et compare."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 10', 7, 'quiz', '{
  "titre": "Quiz du chapitre 10",
  "questions": [
    {
      "question": "Les symétries conservent toutes ces grandeurs, sauf :",
      "choix": [
        "les longueurs",
        "les mesures d''angles",
        "la position des points",
        "les aires"
      ],
      "bonne": 2,
      "explication": "C''est justement la position qui change : tout le reste est conservé."
    },
    {
      "question": "L''image d''un triangle rectangle par une symétrie centrale est :",
      "choix": [
        "un triangle rectangle de mêmes dimensions",
        "un triangle quelconque",
        "un triangle plus petit",
        "un triangle isocèle"
      ],
      "bonne": 0,
      "explication": "Les distances et les angles sont conservés, donc la figure image est superposable à la figure de départ."
    },
    {
      "question": "Dans une justification, après avoir dressé le tableau de correspondance, il faut :",
      "choix": [
        "mesurer la figure",
        "citer la propriété de conservation utilisée",
        "refaire le dessin",
        "calculer l''aire"
      ],
      "bonne": 1,
      "explication": "Correspondance, propriété, conclusion : c''est ce triplet que le barème récompense, et la mesure ne démontre rien."
    },
    {
      "question": "Le parallélogramme quelconque possède :",
      "choix": [
        "un centre et deux axes",
        "un centre, mais aucun axe",
        "deux axes, mais aucun centre",
        "ni centre ni axe"
      ],
      "bonne": 1,
      "explication": "Son centre est l''intersection des diagonales. Il faudrait un angle droit ou des côtés égaux pour obtenir des axes."
    },
    {
      "question": "Le triangle isocèle non équilatéral possède :",
      "choix": [
        "un axe, mais aucun centre",
        "un centre, mais aucun axe",
        "trois axes",
        "un centre et un axe"
      ],
      "bonne": 0,
      "explication": "Son axe est la médiatrice de sa base. Un demi-tour le retournerait, donc il n''a pas de centre."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 10, Les symétries et leurs propriétés.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 11 : Les angles
-- Module 7 : Configurations et transformations élémentaires du plan, 8 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 11;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les angles', 11, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 11 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 11 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Angles complémentaires et supplémentaires', 1, 'texte', 'Deux mots à ne jamais confondre, et une astuce pour les retenir.

Deux angles sont **complémentaires** quand la somme de leurs mesures vaut **90°**.

Deux angles sont **supplémentaires** quand la somme de leurs mesures vaut **180°**.

L''astuce : dans l''alphabet, C vient avant S, et 90 vient avant 180. Complémentaire pour le plus petit, supplémentaire pour le plus grand.

Tu rencontres déjà ces notions sans le savoir. Dans un triangle rectangle, les deux angles aigus sont complémentaires. Et deux angles adjacents qui forment un angle plat sont supplémentaires.

**Exercice corrigé**

Un angle mesure 37°. Quel est son complémentaire ? Son supplémentaire ?

*Correction.* Le complémentaire vaut $90° - 37° = 53°$.

Le supplémentaire vaut $180° - 37° = 143°$.

Vérification : $37 + 53 = 90$, et $37 + 143 = 180$. Les deux sont justes.

Remarque : un angle obtus n''a pas de complémentaire, puisqu''il dépasse déjà 90° à lui seul.', NULL, 12),
    (v_chapitre_id, 'Simulation : complémentaire ou supplémentaire', 2, 'interactif', '{
  "widget": "complementaire-supplementaire",
  "consigne": "Règle un angle et observe son complémentaire et son supplémentaire se calculer. Repère à partir de quelle mesure le complémentaire disparaît."
}', NULL, 10),
    (v_chapitre_id, 'Les angles opposés par le sommet', 3, 'texte', 'Quand deux droites se coupent, elles forment quatre angles.

Deux angles sont **opposés par le sommet** lorsqu''ils ont le même sommet et que leurs côtés sont dans le prolongement l''un de l''autre. Ils sont alors « en face » l''un de l''autre.

**Propriété : deux angles opposés par le sommet ont la même mesure.**

La démonstration tient en deux lignes. Les angles $\widehat{1}$ et $\widehat{2}$ sont adjacents et forment un angle plat, donc $\widehat{1} + \widehat{2} = 180°$. De même $\widehat{2} + \widehat{3} = 180°$. Les deux sommes étant égales, on en déduit $\widehat{1} = \widehat{3}$.

Attention à ne pas confondre avec les angles simplement adjacents, qui sont côte à côte et dont la somme vaut 180°, pas les mesures.

**Exercice corrigé**

Deux droites se coupent et forment un angle de 65°. Donne les mesures des trois autres angles.

*Correction.* L''angle opposé par le sommet à celui de 65° mesure lui aussi **65°**.

Les deux autres angles sont adjacents à celui de 65° et forment avec lui un angle plat :

$$180° - 65° = 115°$$

Ils mesurent donc **115°** chacun, et ils sont opposés par le sommet entre eux.

Contrôle : $65 + 115 + 65 + 115 = 360°$, ce qui est bien le tour complet.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre angles de deux sécantes', 4, 'interactif', '{
  "widget": "angles-opposes-sommet",
  "consigne": "Fais pivoter l''une des deux droites. Deux couleurs apparaissent, et les angles de même couleur gardent toujours la même mesure."
}', NULL, 10),
    (v_chapitre_id, 'Deux parallèles coupées par une sécante', 5, 'texte', 'C''est la configuration la plus rentable du programme : elle sert à **calculer** des angles, mais aussi à **démontrer** que deux droites sont parallèles.

Quand deux droites sont coupées par une sécante, trois couples portent un nom.

Les angles **alternes-internes** sont entre les deux droites, de part et d''autre de la sécante.

Les angles **alternes-externes** sont à l''extérieur des deux droites, de part et d''autre de la sécante.

Les angles **correspondants** sont du même côté de la sécante, l''un à l''intérieur et l''autre à l''extérieur.

**Propriété directe.** Si les deux droites sont **parallèles**, alors les angles alternes-internes sont égaux, les alternes-externes aussi, et les correspondants aussi.

**Propriété réciproque.** Si deux de ces angles sont égaux, alors les deux droites **sont parallèles**.

C''est cette réciproque qui sert à démontrer un parallélisme sans règle ni équerre.

**Exercice corrigé**

Les droites $(d)$ et $(d'')$ sont coupées par une sécante. Un angle alterne-interne mesure 72°, l''autre mesure 72° également. Que peut-on conclure ? Et si le second mesurait 68° ?

*Correction.* Les angles alternes-internes sont égaux, donc d''après la réciproque, **$(d)$ et $(d'')$ sont parallèles**.

Si le second mesurait 68°, les angles alternes-internes seraient différents. On en conclurait que **les deux droites ne sont pas parallèles** : elles finiront par se couper, même loin de la figure.', NULL, 12),
    (v_chapitre_id, 'Simulation : alternes-internes et correspondants', 6, 'interactif', '{
  "widget": "angles-paralleles-secante",
  "consigne": "Incline l''une des deux droites et surveille les couples d''angles. Cherche le moment exact où ils redeviennent égaux : c''est le parallélisme."
}', NULL, 10),
    (v_chapitre_id, 'Les trois couples d''angles d''une sécante', 7, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 230" width="400" height="230">
  <rect x="0" y="0" width="400" height="230" fill="#ffffff"/>
  <line x1="30" y1="75" x2="370" y2="75" stroke="#334155" stroke-width="2"/>
  <line x1="30" y1="165" x2="370" y2="165" stroke="#334155" stroke-width="2"/>
  <line x1="110" y1="20" x2="290" y2="215" stroke="#b91c1c" stroke-width="2"/>
  <text x="378" y="79" font-size="11" fill="#334155">(d)</text>
  <text x="378" y="169" font-size="11" fill="#334155">(d'')</text>
  <text x="296" y="213" font-size="11" fill="#7f1d1d">sécante</text>
  <circle cx="161" cy="75" r="3.5" fill="#0f172a"/>
  <circle cx="244" cy="165" r="3.5" fill="#0f172a"/>
  <text x="172" y="96" font-size="10" fill="#1e3a8a">a</text>
  <text x="222" y="152" font-size="10" fill="#1e3a8a">a''</text>
  <text x="128" y="66" font-size="10" fill="#14532d">b</text>
  <text x="258" y="186" font-size="10" fill="#14532d">b''</text>
  <text x="178" y="66" font-size="10" fill="#92400e">c</text>
  <text x="262" y="156" font-size="10" fill="#92400e">c''</text>
  <text x="30" y="30" font-size="10" fill="#1e3a8a">a et a'' : alternes-internes</text>
  <text x="30" y="44" font-size="10" fill="#14532d">b et b'' : alternes-externes</text>
  <text x="30" y="58" font-size="10" fill="#92400e">c et c'' : correspondants</text>
  <text x="30" y="225" font-size="9" fill="#475569">Si (d) et (d'') sont parallèles, les angles de chaque couple sont égaux.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 11', 8, 'quiz', '{
  "titre": "Quiz du chapitre 11",
  "questions": [
    {
      "question": "Deux angles complémentaires ont une somme de :",
      "choix": [
        "90°",
        "180°",
        "360°",
        "45°"
      ],
      "bonne": 0,
      "explication": "Complémentaires : 90°. Supplémentaires : 180°. C vient avant S, comme 90 avant 180."
    },
    {
      "question": "Le supplémentaire d''un angle de 37° mesure :",
      "choix": [
        "53°",
        "143°",
        "323°",
        "37°"
      ],
      "bonne": 1,
      "explication": "180 − 37 = 143°. La valeur 53° serait son complémentaire."
    },
    {
      "question": "Deux angles opposés par le sommet :",
      "choix": [
        "sont supplémentaires",
        "ont la même mesure",
        "sont complémentaires",
        "sont toujours droits"
      ],
      "bonne": 1,
      "explication": "Ils sont égaux. Ce sont les angles adjacents, eux, dont la somme vaut 180°."
    },
    {
      "question": "Deux droites se coupent en formant un angle de 65°. Les deux angles adjacents mesurent :",
      "choix": [
        "65°",
        "25°",
        "115°",
        "295°"
      ],
      "bonne": 2,
      "explication": "180 − 65 = 115°. Les quatre angles font bien 65 + 115 + 65 + 115 = 360°."
    },
    {
      "question": "Si deux angles alternes-internes sont égaux, alors :",
      "choix": [
        "les droites sont perpendiculaires",
        "les droites sont parallèles",
        "les droites sont sécantes",
        "on ne peut rien conclure"
      ],
      "bonne": 1,
      "explication": "C''est la propriété réciproque, et c''est elle qui permet de démontrer un parallélisme sans instrument."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 11, Les angles.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 12 : Le cercle
-- Module 7 : Configurations et transformations élémentaires du plan, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 12;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le cercle', 12, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 12 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 12 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Le cercle circonscrit à un triangle', 1, 'texte', 'Le **cercle circonscrit** à un triangle est le cercle qui passe par ses trois sommets.

Tout triangle en possède un, et un seul. Pour en trouver le centre, on utilise la caractérisation de la médiatrice.

Le centre doit être à égale distance de $A$ et de $B$ : il est donc sur la médiatrice de $[AB]$. Il doit aussi être à égale distance de $B$ et de $C$ : il est donc sur la médiatrice de $[BC]$.

Le centre est donc le **point d''intersection des médiatrices** des côtés. Et comme il est alors automatiquement à égale distance de $A$ et de $C$, la troisième médiatrice y passe aussi : les trois médiatrices d''un triangle sont concourantes.

Le rayon est la distance de ce centre à n''importe lequel des trois sommets.

**Cas particulier à connaître.** Dans un triangle **rectangle**, le centre du cercle circonscrit est le **milieu de l''hypoténuse**. L''hypoténuse en est donc un diamètre.

**Exercice corrigé**

$ABC$ est un triangle rectangle en $A$, avec $BC = 10$ cm. Où se trouve le centre de son cercle circonscrit, et quel est son rayon ?

*Correction.* Le triangle est rectangle en $A$, donc son hypoténuse est $[BC]$, le côté opposé à l''angle droit.

Le centre du cercle circonscrit est donc le **milieu $O$ de $[BC]$**.

Le rayon vaut la moitié de l''hypoténuse :

$$r = \frac{BC}{2} = \frac{10}{2} = 5 \text{ cm}$$

Et l''on a $OA = OB = OC = 5$ cm, ce qui donne au passage une propriété utile : dans un triangle rectangle, la médiane issue de l''angle droit mesure la moitié de l''hypoténuse.', NULL, 12),
    (v_chapitre_id, 'Simulation : le cercle circonscrit', 2, 'interactif', '{
  "widget": "cercle-circonscrit",
  "consigne": "Déplace les sommets et regarde les trois médiatrices se croiser en un seul point. Rends le triangle rectangle : le centre glisse sur l''hypoténuse."
}', NULL, 10),
    (v_chapitre_id, 'Les positions relatives de deux cercles', 3, 'texte', 'Deux cercles $\mathcal{C}(O ; r)$ et $\mathcal{C}''(O'' ; r'')$, avec $r \geqslant r''$, peuvent se placer de cinq façons. Tout se décide en comparant la distance $OO''$ aux deux sommes et différences des rayons.

**Disjoints extérieurement** : $OO'' > r + r''$. Ils sont l''un à côté de l''autre, sans se toucher. Aucun point commun.

**Tangents extérieurement** : $OO'' = r + r''$. Ils se touchent en un seul point, et chacun reste à l''extérieur de l''autre.

**Sécants** : $r - r'' < OO'' < r + r''$. Ils se coupent en deux points.

**Tangents intérieurement** : $OO'' = r - r''$. Le petit touche le grand de l''intérieur, en un seul point.

**Disjoints intérieurement** : $OO'' < r - r''$. Le petit est entièrement à l''intérieur du grand, sans le toucher.

La méthode est toujours la même : calcule $r + r''$, calcule $r - r''$, et place $OO''$ par rapport à ces deux nombres.

**Exercice corrigé**

Deux cercles ont pour rayons $r = 7$ cm et $r'' = 3$ cm, et leurs centres sont distants de $OO'' = 10$ cm. Quelle est leur position relative ? Et si $OO'' = 5$ cm ?

*Correction.* Calculons les repères : $r + r'' = 10$ cm et $r - r'' = 4$ cm.

Premier cas : $OO'' = 10 = r + r''$. Les cercles sont **tangents extérieurement** : ils se touchent en un seul point.

Second cas : $OO'' = 5$ cm. On a $4 < 5 < 10$, donc $r - r'' < OO'' < r + r''$. Les cercles sont **sécants** : ils se coupent en deux points.', NULL, 12),
    (v_chapitre_id, 'Simulation : deux cercles qui se rapprochent', 4, 'interactif', '{
  "widget": "positions-deux-cercles",
  "consigne": "Fais varier la distance entre les centres et les deux rayons. Les cinq positions défilent, et les valeurs charnières s''affichent."
}', NULL, 10),
    (v_chapitre_id, 'Tangente et vocabulaire du cercle', 5, 'texte', 'Révisons et complétons le vocabulaire.

Le **rayon** relie le centre à un point du cercle. Le **diamètre** traverse le cercle en passant par le centre, et vaut deux fois le rayon.

Une **corde** joint deux points du cercle sans passer forcément par le centre. Le diamètre est la plus longue des cordes.

Un **arc** est une portion du cercle entre deux points.

Une **tangente** est une droite qui touche le cercle en un seul point. Propriété essentielle : **la tangente est perpendiculaire au rayon** mené au point de contact.

Pour un point $M$ et un cercle de centre $O$ et de rayon $r$, trois positions : $M$ est à l''intérieur si $OM < r$, sur le cercle si $OM = r$, à l''extérieur si $OM > r$.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 6 cm. La droite $(d)$ est tangente au cercle en $T$. Que vaut $OT$, et quel est l''angle entre $(OT)$ et $(d)$ ?

*Correction.* Le point $T$ appartient au cercle, donc $OT$ est un rayon :

$$OT = 6 \text{ cm}$$

La tangente étant perpendiculaire au rayon mené au point de contact, l''angle entre $(OT)$ et $(d)$ est un **angle droit**, soit 90°.

Conséquence pratique : $T$ est le point de $(d)$ le plus proche de $O$. Tout autre point de la tangente est à plus de 6 cm du centre, donc à l''extérieur du cercle.', NULL, 12),
    (v_chapitre_id, 'Simulation : dedans, dessus, dehors', 6, 'interactif', '{
  "widget": "cercle-tangente-position",
  "consigne": "Déplace un point et une droite autour du cercle. Surveille la distance au centre et l''angle au point de contact."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 12', 7, 'quiz', '{
  "titre": "Quiz du chapitre 12",
  "questions": [
    {
      "question": "Le centre du cercle circonscrit à un triangle est le point d''intersection :",
      "choix": [
        "des médianes",
        "des hauteurs",
        "des médiatrices",
        "des bissectrices"
      ],
      "bonne": 2,
      "explication": "Le centre doit être à égale distance des trois sommets, ce qui est exactement la caractérisation des médiatrices."
    },
    {
      "question": "Dans un triangle rectangle, le centre du cercle circonscrit est :",
      "choix": [
        "le sommet de l''angle droit",
        "le milieu de l''hypoténuse",
        "le centre de gravité",
        "en dehors du triangle"
      ],
      "bonne": 1,
      "explication": "L''hypoténuse est un diamètre du cercle circonscrit, donc son milieu en est le centre."
    },
    {
      "question": "Un triangle rectangle a une hypoténuse de 10 cm. Le rayon de son cercle circonscrit vaut :",
      "choix": [
        "10 cm",
        "5 cm",
        "20 cm",
        "on ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "Le rayon est la moitié de l''hypoténuse : 5 cm."
    },
    {
      "question": "Deux cercles de rayons 7 cm et 3 cm ont leurs centres distants de 10 cm. Ils sont :",
      "choix": [
        "sécants",
        "tangents extérieurement",
        "disjoints extérieurement",
        "tangents intérieurement"
      ],
      "bonne": 1,
      "explication": "OO'' = 10 = 7 + 3, exactement la somme des rayons : les cercles se touchent en un seul point, de l''extérieur."
    },
    {
      "question": "Une tangente à un cercle est perpendiculaire :",
      "choix": [
        "à une corde",
        "au diamètre horizontal",
        "au rayon mené au point de contact",
        "à toutes les cordes"
      ],
      "bonne": 2,
      "explication": "C''est la propriété fondamentale de la tangente, et elle fait du point de contact le point le plus proche du centre."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 12, Le cercle.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 13 : Le repérage d'un point sur une droite
-- Module 7 : Configurations et transformations élémentaires du plan, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 13;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le repérage d''un point sur une droite', 13, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 13 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 13 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Abscisse et distance à zéro', 1, 'texte', 'Une droite graduée a trois ingrédients : une origine, notée $O$, un sens de parcours, et une unité de longueur.

Tout point $M$ de cette droite est alors repéré par un seul nombre, son **abscisse**, notée $x_M$. On écrit $M(x_M)$.

Les points situés dans le sens de parcours ont une abscisse positive, les autres une abscisse négative. L''origine a pour abscisse 0.

La **distance à zéro** de $x_M$ est la longueur $OM$. C''est le nombre sans son signe.

Deux points ayant des abscisses **opposées**, comme $-4$ et $+4$, sont à la même distance de l''origine, de part et d''autre.

**Exercice corrigé**

Sur une droite graduée d''unité 1 cm, place les points $A(-3)$, $B(2{,}5)$ et $C(-3)$. Que remarques-tu ? Donne la distance à zéro de chacun.

*Correction.* $A$ et $C$ ont la même abscisse $-3$ : ce sont donc **le même point**. Un point n''a qu''une seule abscisse, et une abscisse ne désigne qu''un seul point.

Distance à zéro de $A$ : $OA = 3$ cm. Distance à zéro de $B$ : $OB = 2{,}5$ cm.

Remarque : $A$ est plus loin de l''origine que $B$, bien que son abscisse soit plus petite. La distance ne tient pas compte du signe.', NULL, 12),
    (v_chapitre_id, 'Simulation : lire et placer une abscisse', 2, 'interactif', '{
  "widget": "abscisse-droite-graduee",
  "consigne": "Place des points à partir de leur abscisse, puis lis l''abscisse de points déjà posés. Change l''unité et regarde ce qui change, et ce qui ne change pas."
}', NULL, 10),
    (v_chapitre_id, 'La distance entre deux points', 3, 'texte', 'Pour calculer la distance entre deux points $A$ et $B$ d''une droite graduée, on soustrait les abscisses, mais toujours dans le bon sens.

$$AB = |x_B - x_A|$$

Les barres signifient « distance à zéro du résultat », c''est-à-dire sans le signe. En pratique, retiens la formule parlante :

$$AB = \text{la plus grande abscisse} - \text{la plus petite}$$

Une distance est **toujours positive**. Si tu trouves un résultat négatif, tu as soustrait à l''envers : change simplement le signe.

Et l''abscisse du **milieu** $I$ de $[AB]$ est la demi-somme :

$$x_I = \frac{x_A + x_B}{2}$$

**Exercice corrigé**

Soit $A(-4)$ et $B(7)$. Calcule $AB$, puis l''abscisse du milieu $I$ de $[AB]$.

*Correction.* La plus grande abscisse est 7, la plus petite est $-4$ :

$$AB = 7 - (-4) = 7 + 4 = 11$$

Attention au double signe moins : soustraire $-4$ revient à ajouter 4. C''est l''erreur la plus courante de ce calcul.

Pour le milieu :

$$x_I = \frac{-4 + 7}{2} = \frac{3}{2} = 1{,}5$$

Contrôle : $I$ doit être à égale distance de $A$ et de $B$. $IA = 1{,}5 - (-4) = 5{,}5$ et $IB = 7 - 1{,}5 = 5{,}5$. C''est juste, et $5{,}5$ est bien la moitié de 11.', NULL, 12),
    (v_chapitre_id, 'Simulation : distance et milieu', 4, 'interactif', '{
  "widget": "distance-milieu-abscisses",
  "consigne": "Déplace A et B sur la droite. La distance et le milieu se recalculent, et le double signe moins est mis en évidence quand il apparaît."
}', NULL, 10),
    (v_chapitre_id, 'Ranger des décimaux relatifs sur la droite', 5, 'texte', 'La droite graduée est le meilleur outil pour ranger des nombres relatifs, parce qu''elle rend la règle évidente : **le plus petit est le plus à gauche**.

Plus besoin de se demander si $-5$ est plus grand que $-2$ : il suffit de les placer. $-5$ est à gauche de $-2$, donc $-5 < -2$.

Pour placer un décimal, découpe l''intervalle entre deux entiers. Pour $-3{,}4$, il faut aller entre $-3$ et $-4$, et plus précisément à quatre dixièmes après $-3$ en allant vers la gauche.

Un piège fréquent : entre $-2{,}5$ et $-2{,}05$, lequel est le plus grand ? Compare d''abord les distances à zéro : $2{,}5 > 2{,}05$. Donc $-2{,}5$ est plus loin à gauche, donc plus petit. Autrement dit $-2{,}5 < -2{,}05$.

**Exercice corrigé**

Range dans l''ordre décroissant : $-1{,}8$ ; $0{,}3$ ; $-0{,}9$ ; $2$ ; $-2{,}1$.

*Correction.* Décroissant signifie du plus grand au plus petit, donc de droite à gauche sur la droite graduée.

Les positifs d''abord, du plus grand : 2, puis $0{,}3$.

Puis les négatifs, du plus proche de zéro au plus éloigné : $-0{,}9$, puis $-1{,}8$, puis $-2{,}1$.

$$2 > 0{,}3 > -0{,}9 > -1{,}8 > -2{,}1$$', NULL, 12),
    (v_chapitre_id, 'Simulation : ranger sur la droite', 6, 'interactif', '{
  "widget": "ranger-decimaux-relatifs",
  "consigne": "Place les nombres puis range-les. Le classement se vérifie tout seul : il suffit de lire la droite de gauche à droite."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 13', 7, 'quiz', '{
  "titre": "Quiz du chapitre 13",
  "questions": [
    {
      "question": "La distance à zéro de $-7{,}2$ vaut :",
      "choix": [
        "−7,2",
        "7,2",
        "0",
        "14,4"
      ],
      "bonne": 1,
      "explication": "La distance à zéro est le nombre sans son signe, et elle est toujours positive."
    },
    {
      "question": "Soit $A(-4)$ et $B(7)$. Combien vaut $AB$ ?",
      "choix": [
        "3",
        "11",
        "−11",
        "28"
      ],
      "bonne": 1,
      "explication": "AB = 7 − (−4) = 7 + 4 = 11. La réponse 3 vient d''une addition des abscisses au lieu de la soustraction."
    },
    {
      "question": "L''abscisse du milieu de [AB] avec $A(-4)$ et $B(7)$ est :",
      "choix": [
        "1,5",
        "11",
        "5,5",
        "3"
      ],
      "bonne": 0,
      "explication": "C''est la demi-somme : (−4 + 7) ÷ 2 = 1,5. La valeur 5,5 est la moitié de la distance, pas l''abscisse."
    },
    {
      "question": "Lequel de ces nombres est le plus grand ?",
      "choix": [
        "−2,5",
        "−2,05",
        "−3",
        "−2,9"
      ],
      "bonne": 1,
      "explication": "Entre négatifs, le plus grand est le plus proche de zéro : 2,05 est la plus petite distance à zéro."
    },
    {
      "question": "Une distance entre deux points peut-elle être négative ?",
      "choix": [
        "Oui, si les deux abscisses sont négatives",
        "Non, jamais",
        "Oui, si on soustrait à l''envers",
        "Seulement à gauche de l''origine"
      ],
      "bonne": 1,
      "explication": "Une distance est toujours positive. Un résultat négatif signale simplement qu''on a soustrait dans le mauvais sens."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 13, Le repérage d''un point sur une droite.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 14 : Le repérage d'un point sur un quadrillage
-- Module 7 : Configurations et transformations élémentaires du plan, 6 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 14;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le repérage d''un point sur un quadrillage', 14, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 14 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 14 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Lire et placer des coordonnées', 1, 'texte', 'Sur une droite, un seul nombre suffisait. Sur un quadrillage, il en faut **deux**.

Un repère du plan est formé de deux axes gradués perpendiculaires qui se coupent à l''**origine** $O$. L''axe horizontal porte les **abscisses**, l''axe vertical porte les **ordonnées**.

Un point $M$ est alors repéré par un **couple** de coordonnées, noté $M(x ; y)$ : d''abord l''abscisse, ensuite l''ordonnée. En 5ème, $x$ et $y$ sont des entiers naturels.

**L''ordre compte.** Le point $(3 ; 5)$ et le point $(5 ; 3)$ ne sont pas le même point. Pour ne pas te tromper, retiens que l''abscisse se lit en marchant, et l''ordonnée en montant. On avance, puis on monte.

L''origine a pour coordonnées $(0 ; 0)$.

**Exercice corrigé**

Place les points $A(2 ; 5)$, $B(5 ; 2)$ et $C(0 ; 4)$ dans un repère, puis dis ce qui distingue $A$ de $B$.

*Correction.* Pour $A$ : on avance de 2 vers la droite, puis on monte de 5.

Pour $B$ : on avance de 5, puis on monte de 2.

$A$ et $B$ sont donc **deux points différents**, symétriques par rapport à la diagonale du repère. Inverser les coordonnées change le point : c''est pourquoi on dit un couple et non une paire.

Pour $C(0 ; 4)$ : l''abscisse est nulle, donc le point est **sur l''axe vertical**, à 4 unités au-dessus de l''origine. Tout point de l''axe des ordonnées a une abscisse nulle.', NULL, 12),
    (v_chapitre_id, 'Simulation : lire et placer un point', 2, 'interactif', '{
  "widget": "coordonnees-quadrillage",
  "consigne": "Place des points à partir de leurs coordonnées, et lis celles de points déjà posés. Essaie d''inverser x et y : tu verras le point sauter ailleurs."
}', NULL, 10),
    (v_chapitre_id, 'Utiliser le repérage en géométrie', 3, 'texte', 'Le quadrillage n''est pas qu''un jeu de lecture : il permet de **vérifier** des propriétés sans règle ni compas.

Deux points ont la même abscisse ? Alors le segment qui les joint est **vertical**.

Deux points ont la même ordonnée ? Le segment est **horizontal**.

Pour la **longueur** d''un segment horizontal ou vertical, on soustrait les coordonnées qui changent. Entre $A(2 ; 5)$ et $B(7 ; 5)$ : $AB = 7 - 2 = 5$ unités.

Pour le **milieu** d''un segment, on prend la demi-somme de chaque coordonnée, séparément :

$$x_I = \frac{x_A + x_B}{2} \qquad y_I = \frac{y_A + y_B}{2}$$

Et pour reconnaître un rectangle ou un carré, on compte les carreaux : les côtés opposés doivent être de même longueur, et les côtés consécutifs perpendiculaires, donc l''un horizontal et l''autre vertical.

**Exercice corrigé**

$A(1 ; 2)$, $B(6 ; 2)$, $C(6 ; 5)$ et $D(1 ; 5)$. Quelle est la nature de $ABCD$ ? Calcule son aire.

*Correction.* $A$ et $B$ ont la même ordonnée 2 : $[AB]$ est horizontal, de longueur $6 - 1 = 5$.

$B$ et $C$ ont la même abscisse 6 : $[BC]$ est vertical, de longueur $5 - 2 = 3$.

De même $[DC]$ est horizontal de longueur 5, et $[AD]$ est vertical de longueur 3.

Les côtés consécutifs sont donc perpendiculaires, et les côtés opposés égaux : **$ABCD$ est un rectangle** de 5 sur 3.

$$\mathcal{A} = 5 \times 3 = 15 \text{ unités d''aire}$$

Ce n''est pas un carré, puisque $5 \neq 3$.', NULL, 12),
    (v_chapitre_id, 'Simulation : des coordonnées à la figure', 4, 'interactif', '{
  "widget": "figure-sur-quadrillage",
  "consigne": "Pose quatre points et regarde la figure se fermer. La simulation annonce sa nature et son aire, à vérifier en comptant les carreaux."
}', NULL, 10),
    (v_chapitre_id, 'Un repère du plan avec trois points', 5, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 340 280" width="340" height="280">
  <rect x="0" y="0" width="340" height="280" fill="#ffffff"/>
  <g stroke="#e2e8f0" stroke-width="1">
    <line x1="40" y1="240" x2="320" y2="240"/><line x1="40" y1="205" x2="320" y2="205"/>
    <line x1="40" y1="170" x2="320" y2="170"/><line x1="40" y1="135" x2="320" y2="135"/>
    <line x1="40" y1="100" x2="320" y2="100"/><line x1="40" y1="65" x2="320" y2="65"/>
    <line x1="40" y1="30" x2="320" y2="30"/>
    <line x1="75" y1="20" x2="75" y2="240"/><line x1="110" y1="20" x2="110" y2="240"/>
    <line x1="145" y1="20" x2="145" y2="240"/><line x1="180" y1="20" x2="180" y2="240"/>
    <line x1="215" y1="20" x2="215" y2="240"/><line x1="250" y1="20" x2="250" y2="240"/>
    <line x1="285" y1="20" x2="285" y2="240"/>
  </g>
  <line x1="40" y1="240" x2="325" y2="240" stroke="#334155" stroke-width="2"/>
  <line x1="40" y1="240" x2="40" y2="20" stroke="#334155" stroke-width="2"/>
  <text x="30" y="255" font-size="10" fill="#475569">0</text>
  <text x="72" y="255" font-size="10" fill="#475569">1</text>
  <text x="107" y="255" font-size="10" fill="#475569">2</text>
  <text x="142" y="255" font-size="10" fill="#475569">3</text>
  <text x="177" y="255" font-size="10" fill="#475569">4</text>
  <text x="212" y="255" font-size="10" fill="#475569">5</text>
  <text x="247" y="255" font-size="10" fill="#475569">6</text>
  <text x="282" y="255" font-size="10" fill="#475569">7</text>
  <text x="28" y="209" font-size="10" fill="#475569">1</text>
  <text x="28" y="174" font-size="10" fill="#475569">2</text>
  <text x="28" y="139" font-size="10" fill="#475569">3</text>
  <text x="28" y="104" font-size="10" fill="#475569">4</text>
  <text x="28" y="69" font-size="10" fill="#475569">5</text>
  <text x="28" y="34" font-size="10" fill="#475569">6</text>
  <circle cx="110" cy="65" r="4.5" fill="#b91c1c"/>
  <text x="117" y="60" font-size="11" font-weight="700" fill="#7f1d1d">A(2 ; 5)</text>
  <circle cx="215" cy="170" r="4.5" fill="#15803d"/>
  <text x="222" y="166" font-size="11" font-weight="700" fill="#14532d">B(5 ; 2)</text>
  <circle cx="40" cy="100" r="4.5" fill="#7c3aed"/>
  <text x="47" y="95" font-size="11" font-weight="700" fill="#5b21b6">C(0 ; 4)</text>
  <text x="290" y="232" font-size="10" fill="#334155">abscisses</text>
  <text x="46" y="18" font-size="10" fill="#334155">ordonnées</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 14', 6, 'quiz', '{
  "titre": "Quiz du chapitre 14",
  "questions": [
    {
      "question": "Dans le couple $(3 ; 5)$, le nombre 3 est :",
      "choix": [
        "l''ordonnée",
        "l''abscisse",
        "la distance à zéro",
        "le milieu"
      ],
      "bonne": 1,
      "explication": "L''abscisse se lit en premier, sur l''axe horizontal. On avance, puis on monte."
    },
    {
      "question": "Les points $(3 ; 5)$ et $(5 ; 3)$ sont :",
      "choix": [
        "le même point",
        "deux points différents",
        "toujours alignés avec l''origine",
        "symétriques par rapport à l''axe vertical"
      ],
      "bonne": 1,
      "explication": "L''ordre des coordonnées compte : inverser x et y donne un autre point."
    },
    {
      "question": "Un point d''abscisse nulle se trouve :",
      "choix": [
        "sur l''axe horizontal",
        "sur l''axe vertical",
        "à l''origine",
        "en dehors du repère"
      ],
      "bonne": 1,
      "explication": "Abscisse nulle veut dire qu''on n''avance pas : le point reste sur l''axe vertical."
    },
    {
      "question": "La longueur du segment joignant $A(2 ; 5)$ et $B(7 ; 5)$ vaut :",
      "choix": [
        "5",
        "9",
        "12",
        "2"
      ],
      "bonne": 0,
      "explication": "Les ordonnées sont égales, donc le segment est horizontal et sa longueur est 7 − 2 = 5."
    },
    {
      "question": "$A(1 ; 2)$, $B(6 ; 2)$, $C(6 ; 5)$, $D(1 ; 5)$ forment :",
      "choix": [
        "un carré",
        "un rectangle de 5 sur 3",
        "un losange",
        "un trapèze quelconque"
      ],
      "bonne": 1,
      "explication": "Les côtés sont alternativement horizontaux de longueur 5 et verticaux de longueur 3 : c''est un rectangle, pas un carré."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 14, Le repérage d''un point sur un quadrillage.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 15 : Le prisme droit
-- Module 8 : Solides de l'espace, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 15;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le prisme droit', 15, 'Module 8 : Solides de l''espace')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 15 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 15 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Décrire un prisme droit', 1, 'texte', 'Un **prisme droit** est un solide formé de deux **bases** polygonales, parallèles et superposables, reliées par des **faces latérales rectangulaires** perpendiculaires aux bases.

Si la base a $n$ côtés, tu peux tout compter sans dessiner.

Nombre de faces latérales : $n$, une par côté de la base.

Nombre total de faces : $n + 2$, en ajoutant les deux bases.

Nombre d''arêtes : $3n$, $n$ sur chaque base, et $n$ arêtes latérales.

Nombre de sommets : $2n$, les sommets des deux bases.

La **hauteur** du prisme est la distance entre les deux bases, c''est-à-dire la longueur d''une arête latérale.

Remarque utile : le pavé droit que tu connais depuis la 6ème est un prisme droit dont la base est un rectangle. Le cube aussi.

**Exercice corrigé**

Un prisme droit a pour base un pentagone. Combien a-t-il de faces, d''arêtes et de sommets ?

*Correction.* La base a $n = 5$ côtés.

Faces : $n + 2 = 5 + 2 = 7$ faces, dont 5 rectangulaires et 2 pentagonales.

Arêtes : $3n = 3 \times 5 = 15$ arêtes.

Sommets : $2n = 2 \times 5 = 10$ sommets.

Contrôle possible avec la relation d''Euler, $S - A + F = 2$ : $10 - 15 + 7 = 2$. C''est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : compter les faces, arêtes et sommets', 2, 'interactif', '{
  "widget": "prisme-denombrement",
  "consigne": "Change le nombre de côtés de la base et regarde le solide se transformer. Compte à la main, puis compare aux formules."
}', NULL, 10),
    (v_chapitre_id, 'Les aires du prisme droit', 3, 'texte', 'Déplie le prisme et tout devient simple. Son patron est fait de deux bases identiques, et d''un grand rectangle qui fait le tour.

**L''aire latérale** est l''aire de ce grand rectangle. Sa largeur est le périmètre de la base, sa hauteur est celle du prisme :

$$\mathcal{A}_{\text{lat}} = \mathcal{P}_{\text{base}} \times h$$

**L''aire totale** ajoute les deux bases :

$$\mathcal{A}_{\text{tot}} = \mathcal{A}_{\text{lat}} + 2 \times \mathcal{A}_{\text{base}}$$

C''est la même idée que pour le cylindre : ce qui fait le tour se déplie en rectangle, et ce qui ferme se compte deux fois.

**Exercice corrigé**

Un prisme droit a pour base un triangle de côtés 3 cm, 4 cm et 5 cm, d''aire 6 cm². Sa hauteur est de 10 cm. Calcule son aire latérale, puis son aire totale.

*Correction.* Le périmètre de la base vaut $3 + 4 + 5 = 12$ cm.

$$\mathcal{A}_{\text{lat}} = 12 \times 10 = 120 \text{ cm}^2$$

$$\mathcal{A}_{\text{tot}} = 120 + 2 \times 6 = 120 + 12 = 132 \text{ cm}^2$$

**L''aire totale est de 132 cm².**

Remarque : le triangle de côtés 3, 4 et 5 est rectangle, et son aire vaut bien $\dfrac{3 \times 4}{2} = 6$ cm².', NULL, 12),
    (v_chapitre_id, 'Simulation : déplier le prisme', 4, 'interactif', '{
  "widget": "patron-prisme-droit",
  "consigne": "Déplie et replie le prisme. La largeur du grand rectangle est le périmètre de la base : vérifie-le en comptant."
}', NULL, 10),
    (v_chapitre_id, 'Le volume du prisme droit', 5, 'texte', 'Le volume d''un prisme droit obéit à la règle la plus générale de la géométrie dans l''espace :

$$\mathcal{V} = \mathcal{A}_{\text{base}} \times h$$

L''idée est la même que pour le pavé : on empile des tranches identiques, toutes de la forme de la base. Il y en a autant que la hauteur l''autorise.

Cette formule marche pour le pavé droit, pour le cube, pour le prisme à base triangulaire, et même pour le cylindre, dont la base est un disque. C''est pour cela qu''il vaut mieux la retenir sous cette forme que sous la forme « longueur fois largeur fois hauteur », qui ne vaut que pour le pavé.

Attention aux unités. Une aire est en cm², un volume en cm³. Et pour les contenances : $1 \text{ L} = 1 \text{ dm}^3 = 1000 \text{ cm}^3$.

**Exercice corrigé**

Une rigole en béton a la forme d''un prisme droit dont la base est un trapèze d''aire 0,45 m². Elle mesure 12 m de long. Quel volume de terre a-t-il fallu creuser, et combien cela fait-il de litres ?

*Correction.* Ici la hauteur du prisme est sa longueur, 12 m.

$$\mathcal{V} = 0{,}45 \times 12 = 5{,}4 \text{ m}^3$$

Pour les litres : $1 \text{ m}^3 = 1000 \text{ L}$, donc

$$5{,}4 \text{ m}^3 = 5400 \text{ L}$$

**Il a fallu creuser 5,4 m³, soit 5 400 litres.**', NULL, 12),
    (v_chapitre_id, 'Simulation : empiler les tranches', 6, 'interactif', '{
  "widget": "volume-prisme",
  "consigne": "Choisis la forme de la base, puis empile les tranches une à une. Le volume se construit en même temps que le solide."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 15', 7, 'quiz', '{
  "titre": "Quiz du chapitre 15",
  "questions": [
    {
      "question": "Un prisme droit dont la base a 5 côtés possède combien de faces ?",
      "choix": [
        "5",
        "7",
        "10",
        "15"
      ],
      "bonne": 1,
      "explication": "n + 2 = 5 + 2 = 7 faces : cinq rectangles latéraux et deux pentagones."
    },
    {
      "question": "Combien d''arêtes a un prisme droit à base pentagonale ?",
      "choix": [
        "10",
        "12",
        "15",
        "20"
      ],
      "bonne": 2,
      "explication": "3n = 15 arêtes : cinq en haut, cinq en bas, cinq verticales."
    },
    {
      "question": "L''aire latérale d''un prisme droit vaut :",
      "choix": [
        "aire de la base × hauteur",
        "périmètre de la base × hauteur",
        "2 × aire de la base",
        "périmètre × périmètre"
      ],
      "bonne": 1,
      "explication": "La face latérale dépliée est un rectangle de largeur égale au périmètre de la base."
    },
    {
      "question": "Le volume d''un prisme droit vaut :",
      "choix": [
        "périmètre de la base × hauteur",
        "aire de la base × hauteur",
        "aire totale × hauteur",
        "longueur × largeur × hauteur"
      ],
      "bonne": 1,
      "explication": "Aire de la base fois hauteur, car on empile des tranches identiques à la base. La dernière formule ne vaut que pour le pavé."
    },
    {
      "question": "Un prisme de base 0,45 m² et de longueur 12 m a un volume de :",
      "choix": [
        "5,4 m³",
        "54 m³",
        "5,4 m²",
        "0,0375 m³"
      ],
      "bonne": 0,
      "explication": "0,45 × 12 = 5,4 m³, soit 5 400 litres. Un volume s''exprime en m³, pas en m²."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 15, Le prisme droit.';
END $m5$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 5ème
-- Chapitre 16 : La sphère et la boule
-- Module 8 : Solides de l'espace, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m5$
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

  -- La classe de 5ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '5ème' OR nom ILIKE '5%me' OR nom = '5e' OR nom ILIKE 'Cinqui%me')
  ORDER BY (nom = '5ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '5ème', '5ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 5ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 5ème', 'Mathématiques — 5ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun), 4 modules, 16 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 5ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 16;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La sphère et la boule', 16, 'Module 8 : Solides de l''espace')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 16 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 16 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'La sphère et la boule : deux objets différents', 1, 'texte', 'C''est la distinction centrale du chapitre, et elle revient à chaque examen.

La **sphère** $\mathcal{S}(O ; r)$ est l''ensemble des points $M$ de l''espace tels que $OM = r$. C''est une **surface**, comme la peau d''un ballon. Elle est creuse.

La **boule** $\mathcal{B}(O ; r)$ est l''ensemble des points $M$ tels que $OM \leqslant r$. C''est un **volume plein**, comme une bille ou une mangue.

Le rapport entre les deux est exactement celui du cercle et du disque, mais dans l''espace.

Vocabulaire associé : le **centre** $O$, le **rayon** $r$, et le **diamètre** qui vaut $2r$ et passe par le centre.

Un plan qui coupe une sphère donne un **cercle**. Si le plan passe par le centre, ce cercle a le même rayon que la sphère : c''est un **grand cercle**. Sur la Terre, l''équateur est un grand cercle.

**Exercice corrigé**

Une bille a un rayon de 1,2 cm. Si l''on parle de la quantité de verre qu''elle contient, parle-t-on de la sphère ou de la boule ? Et si l''on parle de la peinture pour la recouvrir ?

*Correction.* La quantité de verre est une quantité de matière qui remplit l''objet : c''est un **volume**, donc on parle de la **boule**.

La peinture recouvre seulement la surface extérieure : c''est une **aire**, donc on parle de la **sphère**.

Retiens le réflexe : recouvrir, peindre, emballer renvoient à la sphère et à une aire en cm². Remplir, contenir, peser renvoient à la boule et à un volume en cm³.', NULL, 12),
    (v_chapitre_id, 'Simulation : sphère ou boule ?', 2, 'interactif', '{
  "widget": "sphere-ou-boule",
  "consigne": "Pour chaque situation proposée, choisis entre la surface et le volume. La simulation montre la coupe du solide pour t''aider à trancher."
}', NULL, 10),
    (v_chapitre_id, 'L''aire de la sphère', 3, 'texte', 'L''aire d''une sphère de rayon $r$ est donnée par :

$$\mathcal{A} = 4 \times \pi \times r^2$$

Elle s''exprime en unités d''aire : cm², m².

Une façon de la retenir : c''est exactement **quatre fois l''aire du grand cercle**, qui vaut $\pi r^2$. Un fabricant de ballons doit donc découper l''équivalent de quatre disques pour en couvrir un seul.

Attention au carré : c''est $r^2$, pas $r$. Si le rayon double, l''aire est multipliée par **quatre**, pas par deux.

En 5ème, on prend $\pi \approx 3{,}14$ sauf indication contraire, et on précise toujours qu''il s''agit d''une valeur approchée.

**Exercice corrigé**

Un ballon a un diamètre de 22 cm. Quelle est l''aire de sa surface, arrondie au cm² ?

*Correction.* Le rayon est la moitié du diamètre :

$$r = \frac{22}{2} = 11 \text{ cm}$$

$$\mathcal{A} = 4 \times 3{,}14 \times 11^2 = 4 \times 3{,}14 \times 121$$

$$\mathcal{A} = 12{,}56 \times 121 = 1519{,}76 \text{ cm}^2$$

**L''aire vaut environ 1 520 cm².**

Le piège de cet exercice est d''utiliser 22 au lieu de 11 : on trouverait quatre fois trop. Lis toujours si l''énoncé donne le rayon ou le diamètre.', NULL, 12),
    (v_chapitre_id, 'Simulation : quatre fois le grand cercle', 4, 'interactif', '{
  "widget": "aire-sphere",
  "consigne": "Fais varier le rayon et compare l''aire de la sphère à celle de son grand cercle. Le rapport reste bloqué sur 4."
}', NULL, 10),
    (v_chapitre_id, 'Le volume de la boule', 5, 'texte', 'Le volume d''une boule de rayon $r$ est :

$$\mathcal{V} = \frac{4}{3} \times \pi \times r^3$$

Il s''exprime en unités de volume : cm³, m³, et se convertit en litres avec $1 \text{ L} = 1000 \text{ cm}^3$.

Cette fois c''est $r^3$, le rayon au cube. Conséquence spectaculaire : si le rayon double, le volume est multiplié par **huit**. C''est pourquoi une mangue deux fois plus large pèse huit fois plus lourd, à matière égale.

Méthode de calcul sans se tromper : calcule d''abord $r^3$, multiplie par $\pi$, multiplie par 4, puis divise par 3. En quatre temps, dans cet ordre.

**Exercice corrigé**

Un réservoir sphérique a un rayon de 1,5 m. Quel est son volume en m³, puis en litres ?

*Correction.* Calculons $r^3$ d''abord :

$$1{,}5^3 = 1{,}5 \times 1{,}5 \times 1{,}5 = 3{,}375$$

Puis :

$$\mathcal{V} = \frac{4}{3} \times 3{,}14 \times 3{,}375 = \frac{4 \times 3{,}14 \times 3{,}375}{3} = \frac{42{,}39}{3} = 14{,}13$$

Le volume vaut environ **14,13 m³**.

Pour les litres : $1 \text{ m}^3 = 1000 \text{ L}$, donc le réservoir contient environ **14 130 litres**.

Contrôle de bon sens : une sphère de 3 m de diamètre tient dans un cube de 3 m d''arête, qui fait 27 m³. Nos 14 m³ représentent un peu plus de la moitié, ce qui est l''ordre de grandeur attendu.', NULL, 12),
    (v_chapitre_id, 'Simulation : le volume au cube', 6, 'interactif', '{
  "widget": "volume-boule",
  "consigne": "Double le rayon et regarde le volume être multiplié par huit. Compare aussi la boule au cube qui la contient."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 16', 7, 'quiz', '{
  "titre": "Quiz du chapitre 16",
  "questions": [
    {
      "question": "La sphère $\\mathcal{S}(O ; r)$ est l''ensemble des points M tels que :",
      "choix": [
        "$OM \\leqslant r$",
        "$OM = r$",
        "$OM < r$",
        "$OM \\geqslant r$"
      ],
      "bonne": 1,
      "explication": "La sphère est la surface, donc l''égalité stricte. L''inégalité large décrit la boule, qui est pleine."
    },
    {
      "question": "Pour calculer la peinture nécessaire à recouvrir un ballon, on calcule :",
      "choix": [
        "le volume de la boule",
        "l''aire de la sphère",
        "le périmètre du grand cercle",
        "le diamètre"
      ],
      "bonne": 1,
      "explication": "Recouvrir est une question de surface, donc d''aire, exprimée en cm²."
    },
    {
      "question": "L''aire d''une sphère de rayon r vaut :",
      "choix": [
        "$\\pi r^2$",
        "$4\\pi r^2$",
        "$\\frac{4}{3}\\pi r^3$",
        "$2\\pi r$"
      ],
      "bonne": 1,
      "explication": "C''est quatre fois l''aire du grand cercle. La troisième formule est le volume de la boule."
    },
    {
      "question": "Un ballon de diamètre 22 cm a une aire d''environ :",
      "choix": [
        "1 520 cm²",
        "6 079 cm²",
        "380 cm²",
        "1 520 cm³"
      ],
      "bonne": 0,
      "explication": "Le rayon vaut 11 cm, et 4 × 3,14 × 121 ≈ 1 520 cm². Utiliser 22 au lieu de 11 donnerait quatre fois trop."
    },
    {
      "question": "Si le rayon d''une boule double, son volume est multiplié par :",
      "choix": [
        "2",
        "4",
        "8",
        "6"
      ],
      "bonne": 2,
      "explication": "Le volume dépend de r³, et 2³ = 8. L''aire, elle, dépend de r² et serait multipliée par 4."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 16, La sphère et la boule.';
END $m5$;

