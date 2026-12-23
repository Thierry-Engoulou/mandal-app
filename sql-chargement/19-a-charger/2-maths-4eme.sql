-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 1 : L'arithmétique : PGDC et PPMC par décomposition
-- Module 9 : Relations et opérations fondamentales dans l'ensemble des nombres rationnels, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 1;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'L''arithmétique : PGDC et PPMC par décomposition', 1, 'Module 9 : Relations et opérations fondamentales dans l''ensemble des nombres rationnels')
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
    (v_chapitre_id, 'Le PGDC et le PPMC par décomposition', 1, 'texte', 'En 5ème, tu cherchais le PGDC et le PPMC en listant les diviseurs et les multiples. Cela marche, mais devient vite long. La décomposition en facteurs premiers donne la réponse directement.

Rappel : tout entier naturel supérieur ou égal à 2 s''écrit d''une seule façon, à l''ordre près, comme un produit de facteurs premiers.

**Pour le PGDC** : on prend les facteurs premiers **communs** aux deux décompositions, chacun affecté de son **plus petit** exposant.

**Pour le PPMC** : on prend **tous** les facteurs premiers présents dans au moins une décomposition, chacun affecté de son **plus grand** exposant.

Prenons 180 et 168.

$$180 = 2^2 \times 3^2 \times 5 \qquad 168 = 2^3 \times 3 \times 7$$

Communs : 2 et 3. Plus petits exposants : $2^2$ et $3^1$. Donc $\text{PGDC} = 4 \times 3 = 12$.

Tous les facteurs : 2, 3, 5 et 7. Plus grands exposants : $2^3$, $3^2$, $5$, $7$. Donc $\text{PPMC} = 8 \times 9 \times 5 \times 7 = 2520$.

**Exercice corrigé**

Calcule le PGDC et le PPMC de 84 et 126 par décomposition.

*Correction.* Décomposons :

$$84 = 2^2 \times 3 \times 7 \qquad 126 = 2 \times 3^2 \times 7$$

PGDC : facteurs communs 2, 3 et 7, avec les plus petits exposants, soit $2^1 \times 3^1 \times 7 = 42$.

PPMC : tous les facteurs, avec les plus grands exposants, soit $2^2 \times 3^2 \times 7 = 252$.

Contrôle : $\text{PGDC} \times \text{PPMC} = 42 \times 252 = 10\,584$, et $84 \times 126 = 10\,584$. Les deux produits sont toujours égaux, c''est une vérification gratuite.', NULL, 12),
    (v_chapitre_id, 'Simulation : PGDC et PPMC par décomposition', 2, 'interactif', '{
  "widget": "pgdc-ppmc-decomposition",
  "consigne": "Décompose deux nombres, puis choisis les facteurs à garder. La simulation refuse les mauvais exposants et explique pourquoi."
}', NULL, 10),
    (v_chapitre_id, 'Résoudre un problème avec le PGDC ou le PPMC', 3, 'texte', 'La difficulté n''est pas de calculer, mais de savoir lequel des deux utiliser. Une question simple suffit à trancher.

**On découpe, on partage, on répartit en paquets identiques** sans reste : c''est un **PGDC**. On cherche le plus grand nombre qui divise plusieurs quantités.

**Des événements se répètent et on cherche quand ils coïncideront** : c''est un **PPMC**. On cherche le plus petit nombre qui est multiple de plusieurs durées.

Retiens le repère : le PGDC est toujours plus petit que les nombres de départ, le PPMC toujours plus grand. Si ton résultat ne va pas dans ce sens, tu t''es trompé d''outil.

**Exercice corrigé**

Deux cars quittent la gare de Douala. Le premier part toutes les 18 minutes, le second toutes les 24 minutes. Ils partent ensemble à 6 h. À quelle heure repartiront-ils ensemble pour la première fois ?

*Correction.* On cherche un instant qui soit à la fois multiple de 18 et de 24, et le plus petit possible : c''est le PPMC.

$$18 = 2 \times 3^2 \qquad 24 = 2^3 \times 3$$

PPMC $= 2^3 \times 3^2 = 8 \times 9 = 72$ minutes, soit 1 h 12 min.

**Ils repartiront ensemble à 7 h 12.**

Contrôle : $72 = 18 \times 4$ et $72 = 24 \times 3$. Les deux divisions tombent juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : PGDC ou PPMC ?', 4, 'interactif', '{
  "widget": "choisir-pgdc-ou-ppmc",
  "consigne": "Lis le problème et choisis l''outil avant de calculer. La simulation te montre ce que donnerait le mauvais choix."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 1', 5, 'quiz', '{
  "titre": "Quiz du chapitre 1",
  "questions": [
    {
      "question": "Avec $84 = 2^2 \\times 3 \\times 7$ et $126 = 2 \\times 3^2 \\times 7$, le PGDC vaut :",
      "choix": [
        "42",
        "252",
        "14",
        "252 × 42"
      ],
      "bonne": 0,
      "explication": "On garde les facteurs communs avec leur plus petit exposant : 2 × 3 × 7 = 42. La valeur 252 est le PPMC."
    },
    {
      "question": "Pour le PPMC par décomposition, on prend :",
      "choix": [
        "les facteurs communs, plus petit exposant",
        "tous les facteurs, plus grand exposant",
        "le produit des deux nombres",
        "les facteurs communs, plus grand exposant"
      ],
      "bonne": 1,
      "explication": "Le PPMC doit être multiple des deux nombres, donc il lui faut tous les facteurs, chacun au maximum de sa puissance."
    },
    {
      "question": "Deux cars partent toutes les 18 et 24 minutes. Ils repartiront ensemble après :",
      "choix": [
        "6 minutes",
        "72 minutes",
        "42 minutes",
        "432 minutes"
      ],
      "bonne": 1,
      "explication": "C''est le PPMC de 18 et 24, soit 72 minutes. La valeur 6 est leur PGDC, et 432 est leur produit."
    },
    {
      "question": "Pour répartir des objets en paquets identiques sans reste, on utilise :",
      "choix": [
        "le PPMC",
        "le PGDC",
        "la moyenne",
        "la somme"
      ],
      "bonne": 1,
      "explication": "Le nombre de paquets doit diviser chaque quantité : c''est un diviseur commun, et on en veut le plus grand."
    },
    {
      "question": "Quelle relation permet de vérifier un calcul de PGDC et de PPMC ?",
      "choix": [
        "PGDC + PPMC = a + b",
        "PGDC × PPMC = a × b",
        "PGDC = PPMC ÷ 2",
        "PPMC = PGDC²"
      ],
      "bonne": 1,
      "explication": "Le produit du PGDC par le PPMC est toujours égal au produit des deux nombres. C''est une vérification rapide et gratuite."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 1, L''arithmétique : PGDC et PPMC par décomposition.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 2 : Les nombres rationnels
-- Module 9 : Relations et opérations fondamentales dans l'ensemble des nombres rationnels, 9 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 2;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les nombres rationnels', 2, 'Module 9 : Relations et opérations fondamentales dans l''ensemble des nombres rationnels')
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
    (v_chapitre_id, 'L''ensemble ℚ et les inclusions', 1, 'texte', 'Un nombre **rationnel** est un nombre qui peut s''écrire sous la forme $\dfrac{a}{b}$, avec $a$ entier relatif et $b$ entier relatif non nul. L''ensemble de ces nombres se note $\mathbb{Q}$.

Tu connais déjà plusieurs ensembles, et ils s''emboîtent les uns dans les autres :

$$\mathbb{N} \subset \mathbb{Z} \subset \mathbb{D} \subset \mathbb{Q}$$

$\mathbb{N}$ contient les entiers naturels, $\mathbb{Z}$ y ajoute les négatifs, $\mathbb{D}$ les décimaux, et $\mathbb{Q}$ toutes les fractions.

Chaque inclusion est **stricte** : il existe des éléments du grand qui ne sont pas dans le petit. Par exemple $-3$ est dans $\mathbb{Z}$ mais pas dans $\mathbb{N}$, et $\dfrac{1}{3}$ est dans $\mathbb{Q}$ mais pas dans $\mathbb{D}$.

L''**opposé** de $\dfrac{a}{b}$ est $-\dfrac{a}{b}$, et leur somme est nulle. L''**inverse** de $\dfrac{a}{b}$, quand $a \neq 0$, est $\dfrac{b}{a}$, et leur produit vaut 1. Ne confonds pas les deux.

**Exercice corrigé**

Pour chacun de ces nombres, indique le plus petit ensemble qui le contient : $5$ ; $-7$ ; $0{,}25$ ; $\dfrac{2}{3}$.

*Correction.* $5$ est un entier naturel, donc $5 \in \mathbb{N}$.

$-7$ est un entier relatif mais pas naturel, donc $-7 \in \mathbb{Z}$.

$0{,}25$ s''écrit avec un nombre fini de décimales, donc $0{,}25 \in \mathbb{D}$. On peut aussi l''écrire $\dfrac{1}{4}$.

$\dfrac{2}{3} = 0{,}666\ldots$ a une écriture décimale illimitée, donc $\dfrac{2}{3} \in \mathbb{Q}$ seulement.

Remarque : tous ces nombres appartiennent à $\mathbb{Q}$, puisque c''est le plus grand des quatre.', NULL, 12),
    (v_chapitre_id, 'Simulation : à quel ensemble appartient ce nombre ?', 2, 'interactif', '{
  "widget": "ensembles-nombres",
  "consigne": "Range chaque nombre dans le plus petit ensemble qui le contient, et regarde les inclusions s''emboîter."
}', NULL, 10),
    (v_chapitre_id, 'Le critère de décimalité', 3, 'texte', 'Voici une question qui tombe souvent : comment savoir si une fraction donne un nombre décimal, sans poser la division ?

**Critère.** Une fraction **irréductible** $\dfrac{a}{b}$ représente un nombre décimal si et seulement si la décomposition de $b$ en facteurs premiers ne contient **que des 2 et des 5**, autrement dit $b = 2^n \times 5^m$.

Deux précautions. La fraction doit d''abord être rendue irréductible, sinon le critère se trompe. Et il faut examiner le **dénominateur**, jamais le numérateur.

Pourquoi 2 et 5 ? Parce que notre écriture décimale repose sur les puissances de 10, et $10 = 2 \times 5$.

**Exercice corrigé**

Parmi $\dfrac{7}{40}$, $\dfrac{5}{12}$ et $\dfrac{9}{15}$, lesquelles sont décimales ?

*Correction.* Pour $\dfrac{7}{40}$ : la fraction est irréductible, et $40 = 2^3 \times 5$. Il n''y a que des 2 et des 5, donc **elle est décimale**. En effet $\dfrac{7}{40} = 0{,}175$.

Pour $\dfrac{5}{12}$ : irréductible, et $12 = 2^2 \times 3$. Le facteur 3 interdit, donc **elle n''est pas décimale**. En effet $\dfrac{5}{12} = 0{,}41666\ldots$

Pour $\dfrac{9}{15}$ : attention, elle n''est pas irréductible. $\dfrac{9}{15} = \dfrac{3}{5}$, et $5 = 5^1$. Donc **elle est décimale**, et vaut $0{,}6$. Appliquer le critère sur 15, qui contient un 3, aurait donné une réponse fausse.', NULL, 12),
    (v_chapitre_id, 'Simulation : cette fraction est-elle décimale ?', 4, 'interactif', '{
  "widget": "critere-decimalite",
  "consigne": "Simplifie d''abord, décompose le dénominateur, puis conclus. La simulation montre ce qui arrive si on oublie de simplifier."
}', NULL, 10),
    (v_chapitre_id, 'Les puissances à exposant entier relatif', 5, 'texte', 'En 5ème, l''exposant était un entier naturel. En 4ème, il peut être négatif.

Pour $a \neq 0$ et $n$ entier naturel non nul :

$$a^0 = 1 \qquad a^{-n} = \frac{1}{a^n}$$

Un exposant négatif ne rend pas le nombre négatif : il le renvoie au dénominateur. Ainsi $2^{-3} = \dfrac{1}{2^3} = \dfrac{1}{8} = 0{,}125$, qui est bien positif.

Les règles de calcul valent alors pour tous les exposants relatifs :

$$a^n \times a^m = a^{n+m} \qquad \frac{a^n}{a^m} = a^{n-m} \qquad (a^n)^m = a^{n \times m} \qquad \left(\frac{a}{b}\right)^n = \frac{a^n}{b^n}$$

**L''écriture scientifique** d''un décimal non nul est son écriture sous la forme $\pm a \times 10^n$, avec $1 \leqslant a < 10$ et $n$ entier relatif. Elle sert à manipuler les très grands et les très petits nombres.

**Exercice corrigé**

Écris $0{,}000\,42$ et $38\,500$ en écriture scientifique, puis calcule $\dfrac{10^5 \times 10^{-2}}{10^{-4}}$.

*Correction.* Pour $0{,}000\,42$, on déplace la virgule de 4 rangs vers la droite pour obtenir 4,2, donc on compense par $10^{-4}$ :

$$0{,}000\,42 = 4{,}2 \times 10^{-4}$$

Pour $38\,500$, on déplace la virgule de 4 rangs vers la gauche :

$$38\,500 = 3{,}85 \times 10^{4}$$

Pour le calcul : au numérateur, $10^5 \times 10^{-2} = 10^{5-2} = 10^3$. Puis $\dfrac{10^3}{10^{-4}} = 10^{3-(-4)} = 10^7$.

Attention au double signe moins dans la soustraction des exposants : c''est l''erreur classique.', NULL, 12),
    (v_chapitre_id, 'Simulation : puissances et écriture scientifique', 6, 'interactif', '{
  "widget": "puissances-relatives-4",
  "consigne": "Déplace la virgule et regarde l''exposant compenser. Les règles de calcul se vérifient sur chaque étape."
}', NULL, 10),
    (v_chapitre_id, 'Troncature, arrondi et encadrement', 7, 'texte', 'Trois notions voisines, à ne pas confondre.

La **troncature d''ordre $n$** coupe l''écriture après la $n$-ième décimale, sans rien regarder ensuite.

L''**arrondi d''ordre $n$** choisit la valeur la plus proche à $10^{-n}$ près. On regarde le chiffre suivant : s''il vaut 5 ou plus, on arrondit par excès, sinon par défaut.

Pour $\pi \approx 3{,}14159$ : la troncature d''ordre 3 vaut $3{,}141$, l''arrondi d''ordre 3 vaut $3{,}142$.

Pour l''**encadrement**, deux règles à retenir.

Si $a \leqslant x \leqslant b$ et $c \leqslant y \leqslant d$, alors :

$$a + c \leqslant x + y \leqslant b + d$$

Et pour multiplier par un entier $k$ : le sens des inégalités est **conservé si $k > 0$**, et **inversé si $k < 0$**. C''est la règle la plus souvent oubliée.

**Exercice corrigé**

On sait que $2{,}3 \leqslant x \leqslant 2{,}4$. Encadre $5x$, puis $-5x$.

*Correction.* Pour $5x$, le coefficient 5 est positif, donc le sens est conservé :

$$5 \times 2{,}3 \leqslant 5x \leqslant 5 \times 2{,}4 \quad \text{soit} \quad 11{,}5 \leqslant 5x \leqslant 12$$

Pour $-5x$, le coefficient est négatif, donc le sens s''inverse :

$$-5 \times 2{,}4 \leqslant -5x \leqslant -5 \times 2{,}3 \quad \text{soit} \quad -12 \leqslant -5x \leqslant -11{,}5$$

Contrôle de bon sens : $-12$ est bien plus petit que $-11{,}5$. Si tu obtiens un encadrement où la borne de gauche dépasse celle de droite, tu as oublié d''inverser.', NULL, 12),
    (v_chapitre_id, 'Simulation : encadrer en multipliant', 8, 'interactif', '{
  "widget": "encadrement-multiplication",
  "consigne": "Change le coefficient, y compris en négatif, et regarde les deux bornes échanger leurs places."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 2', 9, 'quiz', '{
  "titre": "Quiz du chapitre 2",
  "questions": [
    {
      "question": "Quelle est la bonne chaîne d''inclusions ?",
      "choix": [
        "$\\mathbb{Q} \\subset \\mathbb{D} \\subset \\mathbb{Z} \\subset \\mathbb{N}$",
        "$\\mathbb{N} \\subset \\mathbb{Z} \\subset \\mathbb{D} \\subset \\mathbb{Q}$",
        "$\\mathbb{Z} \\subset \\mathbb{N} \\subset \\mathbb{D} \\subset \\mathbb{Q}$",
        "$\\mathbb{N} \\subset \\mathbb{D} \\subset \\mathbb{Z} \\subset \\mathbb{Q}$"
      ],
      "bonne": 1,
      "explication": "Chaque ensemble ajoute de nouveaux nombres au précédent, des naturels jusqu''aux rationnels."
    },
    {
      "question": "La fraction $\\dfrac{5}{12}$ est-elle décimale ?",
      "choix": [
        "Oui",
        "Non, car 12 contient le facteur 3",
        "Oui, car 12 est pair",
        "On ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "Le dénominateur doit ne contenir que des 2 et des 5. Le facteur 3 l''en empêche, et 5/12 = 0,41666…"
    },
    {
      "question": "Que vaut $2^{-3}$ ?",
      "choix": [
        "−8",
        "−6",
        "0,125",
        "6"
      ],
      "bonne": 2,
      "explication": "Un exposant négatif renvoie au dénominateur : 1/2³ = 1/8 = 0,125. Le résultat reste positif."
    },
    {
      "question": "L''écriture scientifique de 0,000 42 est :",
      "choix": [
        "$4{,}2 \\times 10^{-4}$",
        "$42 \\times 10^{-5}$",
        "$4{,}2 \\times 10^{4}$",
        "$0{,}42 \\times 10^{-3}$"
      ],
      "bonne": 0,
      "explication": "Il faut 1 ≤ a < 10, donc a = 4,2. Les écritures avec 42 ou 0,42 ne respectent pas cette condition."
    },
    {
      "question": "Si $2{,}3 \\leqslant x \\leqslant 2{,}4$, alors $-5x$ est encadré par :",
      "choix": [
        "$-11{,}5$ et $-12$",
        "$-12$ et $-11{,}5$",
        "$11{,}5$ et $12$",
        "$-2{,}3$ et $-2{,}4$"
      ],
      "bonne": 1,
      "explication": "Multiplier par un nombre négatif inverse le sens des inégalités, et la borne de gauche doit rester la plus petite."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '9 leçons ajoutées au chapitre 2, Les nombres rationnels.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 3 : Le calcul littéral : développer et factoriser
-- Module 9 : Relations et opérations fondamentales dans l'ensemble des nombres rationnels, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 3;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le calcul littéral : développer et factoriser', 3, 'Module 9 : Relations et opérations fondamentales dans l''ensemble des nombres rationnels')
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
    (v_chapitre_id, 'Développer avec la distributivité', 1, 'texte', '**Développer**, c''est transformer un produit en somme.

La règle de base est la distributivité :

$$a(b + c) = ab + ac \qquad a(b - c) = ab - ac$$

Pour un produit de deux sommes, on multiplie chaque terme du premier par chaque terme du second :

$$(a + b)(c + d) = ac + ad + bc + bd$$

Quatre produits, toujours, et dans cet ordre si tu veux éviter d''en oublier un.

Attention aux signes. Devant une parenthèse précédée d''un $-$, **tous** les signes intérieurs changent :

$$5 - (2x - 3) = 5 - 2x + 3 = 8 - 2x$$

Précédée d''un $+$, on garde les signes tels quels. C''est la source d''erreur numéro un du chapitre.

**Exercice corrigé**

Développe et réduis $A = 3(2x - 5) - 2(x - 4)$.

*Correction.* On développe chaque produit :

$$3(2x - 5) = 6x - 15$$

$$-2(x - 4) = -2x + 8$$

Remarque le $+8$ : le $-2$ multiplie le $-4$, et moins par moins donne plus.

$$A = 6x - 15 - 2x + 8$$

On regroupe les termes en $x$ d''un côté, les nombres de l''autre :

$$A = (6x - 2x) + (-15 + 8) = 4x - 7$$', NULL, 12),
    (v_chapitre_id, 'Simulation : développer terme à terme', 2, 'interactif', '{
  "widget": "developper-distributivite",
  "consigne": "Chaque flèche montre un produit à effectuer. La simulation signale les termes oubliés et les signes mal recopiés."
}', NULL, 10),
    (v_chapitre_id, 'Les identités remarquables', 3, 'texte', 'Trois développements reviennent si souvent qu''il faut les connaître par cœur :

$$(a + b)^2 = a^2 + 2ab + b^2$$

$$(a - b)^2 = a^2 - 2ab + b^2$$

$$(a + b)(a - b) = a^2 - b^2$$

La première et la deuxième ne diffèrent que par le signe du double produit. La troisième n''a pas de double produit du tout : il se simplifie.

**L''erreur à ne jamais commettre** est d''écrire $(a+b)^2 = a^2 + b^2$. Essaie avec $a = 3$ et $b = 4$ : $(3+4)^2 = 49$, alors que $9 + 16 = 25$. Il manque $2ab = 24$.

Tu peux comprendre la première avec une aire. Un carré de côté $a+b$ se découpe en un carré $a^2$, un carré $b^2$, et deux rectangles de dimensions $a$ et $b$. D''où les deux $ab$.

**Exercice corrigé**

Développe $(3x + 5)^2$ et $(2x - 7)(2x + 7)$.

*Correction.* Pour le premier, on identifie $a = 3x$ et $b = 5$ :

$$(3x+5)^2 = (3x)^2 + 2 \times 3x \times 5 + 5^2 = 9x^2 + 30x + 25$$

Attention : $(3x)^2 = 9x^2$, et non $3x^2$. Le carré porte aussi sur le 3.

Pour le second, on reconnaît la troisième identité, avec $a = 2x$ et $b = 7$ :

$$(2x-7)(2x+7) = (2x)^2 - 7^2 = 4x^2 - 49$$', NULL, 12),
    (v_chapitre_id, 'Simulation : les identités remarquables par les aires', 4, 'interactif', '{
  "widget": "identites-remarquables-aires",
  "consigne": "Découpe le carré de côté a plus b et compte les morceaux. Le double produit apparaît tout seul."
}', NULL, 10),
    (v_chapitre_id, 'Factoriser', 5, 'texte', '**Factoriser**, c''est l''inverse de développer : transformer une somme en produit.

Deux méthodes, et il faut savoir laquelle s''applique.

**Le facteur commun.** On repère ce qui est présent dans chaque terme et on le met en évidence :

$$6x^2 + 9x = 3x(2x + 3)$$

Le facteur commun peut être un nombre, une lettre, ou une parenthèse entière :

$$(x+1)(x-3) + (x+1)(2x) = (x+1)\big[(x-3) + 2x\big] = (x+1)(3x-3)$$

**L''identité remarquable lue à l''envers.** Si tu reconnais $a^2 - b^2$, tu écris $(a+b)(a-b)$. Si tu reconnais $a^2 + 2ab + b^2$, tu écris $(a+b)^2$.

Un réflexe utile : vérifie toujours ta factorisation en redéveloppant. Tu dois retomber sur l''expression de départ.

**Exercice corrigé**

Factorise $B = 25x^2 - 16$ et $C = 4x^2 + 12x + 9$.

*Correction.* Pour $B$ : on reconnaît une différence de deux carrés, car $25x^2 = (5x)^2$ et $16 = 4^2$.

$$B = (5x)^2 - 4^2 = (5x + 4)(5x - 4)$$

Vérification : $(5x+4)(5x-4) = 25x^2 - 20x + 20x - 16 = 25x^2 - 16$. C''est juste.

Pour $C$ : on a $4x^2 = (2x)^2$ et $9 = 3^2$. Le double produit devrait valoir $2 \times 2x \times 3 = 12x$, et c''est bien ce qu''on lit.

$$C = (2x + 3)^2$$', NULL, 12),
    (v_chapitre_id, 'Simulation : factoriser pas à pas', 6, 'interactif', '{
  "widget": "factoriser-methode",
  "consigne": "Choisis d''abord la méthode, facteur commun ou identité, puis construis la factorisation. Le contrôle se fait en redéveloppant."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 3', 7, 'quiz', '{
  "titre": "Quiz du chapitre 3",
  "questions": [
    {
      "question": "Que vaut $5 - (2x - 3)$ ?",
      "choix": [
        "$2 - 2x$",
        "$8 - 2x$",
        "$5 - 2x - 3$",
        "$8 + 2x$"
      ],
      "bonne": 1,
      "explication": "Le signe moins devant la parenthèse change tous les signes intérieurs : 5 − 2x + 3 = 8 − 2x."
    },
    {
      "question": "Le développement de $(a + b)^2$ est :",
      "choix": [
        "$a^2 + b^2$",
        "$a^2 + 2ab + b^2$",
        "$a^2 - 2ab + b^2$",
        "$2a + 2b$"
      ],
      "bonne": 1,
      "explication": "Le double produit 2ab ne doit jamais être oublié. Avec a = 3 et b = 4, on a 49 et non 25."
    },
    {
      "question": "Que vaut $(3x + 5)^2$ ?",
      "choix": [
        "$9x^2 + 25$",
        "$3x^2 + 30x + 25$",
        "$9x^2 + 30x + 25$",
        "$9x^2 + 15x + 25$"
      ],
      "bonne": 2,
      "explication": "(3x)² = 9x², le double produit vaut 2 × 3x × 5 = 30x, et 5² = 25."
    },
    {
      "question": "La factorisation de $25x^2 - 16$ est :",
      "choix": [
        "$(5x + 4)(5x - 4)$",
        "$(5x - 4)^2$",
        "$(25x - 16)(x + 1)$",
        "$5x(5x - 16)$"
      ],
      "bonne": 0,
      "explication": "C''est une différence de deux carrés : (5x)² − 4², qui se factorise en (5x + 4)(5x − 4)."
    },
    {
      "question": "Comment vérifier une factorisation ?",
      "choix": [
        "En remplaçant x par 0 seulement",
        "En redéveloppant pour retrouver l''expression de départ",
        "En simplifiant par x",
        "On ne peut pas la vérifier"
      ],
      "bonne": 1,
      "explication": "Redévelopper est le contrôle complet, et il ne coûte que quelques secondes."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 3, Le calcul littéral : développer et factoriser.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 4 : Les équations et inéquations du premier degré
-- Module 9 : Relations et opérations fondamentales dans l'ensemble des nombres rationnels, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 4;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les équations et inéquations du premier degré', 4, 'Module 9 : Relations et opérations fondamentales dans l''ensemble des nombres rationnels')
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
    (v_chapitre_id, 'Résoudre une équation du premier degré', 1, 'texte', 'Une équation du premier degré à une inconnue s''écrit, après transformation :

$$ax + b = 0 \quad \text{avec } a \neq 0$$

Sa solution unique est :

$$x = -\frac{b}{a}$$

En pratique, on procède par étapes. On développe s''il y a des parenthèses. On regroupe les termes en $x$ d''un côté et les nombres de l''autre. On divise par le coefficient de $x$.

Le principe reste celui de la balance : ce qu''on fait d''un côté, on le fait de l''autre.

Et on **vérifie toujours** en remplaçant $x$ par la valeur trouvée dans l''équation de départ.

**Exercice corrigé**

Résous $5(x - 2) = 3x + 4$.

*Correction.* On développe le membre de gauche :

$$5x - 10 = 3x + 4$$

On enlève $3x$ des deux côtés :

$$2x - 10 = 4$$

On ajoute 10 des deux côtés :

$$2x = 14$$

On divise par 2 :

$$x = 7$$

Vérification : à gauche, $5(7-2) = 5 \times 5 = 25$. À droite, $3 \times 7 + 4 = 25$. Les deux membres sont égaux, donc $x = 7$ est bien la solution.', NULL, 12),
    (v_chapitre_id, 'Simulation : résoudre pas à pas', 2, 'interactif', '{
  "widget": "equation-premier-degre-4",
  "consigne": "Choisis l''opération à faire des deux côtés. La simulation refuse les gestes qui rompent l''égalité."
}', NULL, 10),
    (v_chapitre_id, 'Résoudre une inéquation du premier degré', 3, 'texte', 'Une inéquation ressemble à une équation, mais avec $<$, $>$, $\leqslant$ ou $\geqslant$ à la place du signe égal.

On la résout de la même façon, **avec une règle en plus, et elle est capitale** :

Quand on **multiplie ou divise les deux membres par un nombre négatif**, il faut **inverser le sens** de l''inégalité.

Additionner ou soustraire ne change jamais le sens. Seules la multiplication et la division par un négatif l''inversent.

La solution n''est pas un nombre unique, mais un **ensemble** de nombres. On le représente sur une droite graduée, en hachurant la partie qui ne convient pas.

**Exercice corrigé**

Résous $-3x + 7 \leqslant 1$, puis représente les solutions.

*Correction.* On enlève 7 des deux côtés :

$$-3x \leqslant -6$$

On divise par $-3$. Le diviseur est négatif, donc **on inverse le sens** :

$$x \geqslant 2$$

Les solutions sont tous les nombres supérieurs ou égaux à 2.

Vérification avec une valeur : prenons $x = 5$, qui est dans l''ensemble. $-3 \times 5 + 7 = -8$, et $-8 \leqslant 1$. C''est vrai.

Prenons $x = 0$, qui n''y est pas. $-3 \times 0 + 7 = 7$, et $7 \leqslant 1$ est faux. Cohérent.', NULL, 12),
    (v_chapitre_id, 'Simulation : l''inégalité qui bascule', 4, 'interactif', '{
  "widget": "inequation-sens-inverse",
  "consigne": "Divise par un nombre positif puis par un nombre négatif, et regarde le sens de l''inégalité basculer."
}', NULL, 10),
    (v_chapitre_id, 'Mettre un problème en équation ou en inéquation', 5, 'texte', 'C''est l''exercice le plus rentable du chapitre. La méthode tient toujours en quatre temps.

**Un.** Nomme l''inconnue avec précision, et donne son unité. « Soit $x$ le nombre de… »

**Deux.** Traduis l''énoncé. Un mot comme « au moins » donne $\geqslant$, « au plus » donne $\leqslant$, « dépasse » donne $>$.

**Trois.** Résous.

**Quatre.** Réponds par une phrase, et contrôle que le résultat a un sens. Un nombre d''élèves ne peut être ni négatif, ni décimal.

Ce dernier point compte pour les inéquations : si la solution est $x \geqslant 7{,}5$ et que $x$ est un nombre entier d''objets, la réponse concrète est $x \geqslant 8$.

**Exercice corrigé**

Un vendeur de Bafoussam achète un carton de savons 12 000 F. Il veut gagner au moins 3 000 F en revendant les 40 savons. À quel prix minimum doit-il vendre chaque savon ?

*Correction.* Soit $x$ le prix de vente d''un savon, en francs CFA.

La recette totale est $40x$. Le bénéfice est la recette moins l''achat, soit $40x - 12000$. Il doit valoir au moins 3 000 F :

$$40x - 12000 \geqslant 3000$$

$$40x \geqslant 15000$$

$$x \geqslant 375$$

**Il doit vendre chaque savon au moins 375 F CFA.**

Contrôle : à 375 F, la recette vaut $40 \times 375 = 15\,000$ F, et le bénéfice $15\,000 - 12\,000 = 3\,000$ F. C''est exactement le minimum voulu.', NULL, 12),
    (v_chapitre_id, 'Simulation : traduire un énoncé', 6, 'interactif', '{
  "widget": "mise-en-inequation",
  "consigne": "Repère les mots qui imposent le sens de l''inégalité, puis assemble l''inéquation. Les traductions fausses sont expliquées."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 4', 7, 'quiz', '{
  "titre": "Quiz du chapitre 4",
  "questions": [
    {
      "question": "La solution de $5(x - 2) = 3x + 4$ est :",
      "choix": [
        "7",
        "3",
        "−7",
        "2"
      ],
      "bonne": 0,
      "explication": "5x − 10 = 3x + 4, donc 2x = 14 et x = 7. On vérifie : les deux membres valent 25."
    },
    {
      "question": "En divisant les deux membres d''une inéquation par un nombre négatif, il faut :",
      "choix": [
        "ne rien changer",
        "inverser le sens de l''inégalité",
        "changer le signe du résultat",
        "diviser aussi par le signe"
      ],
      "bonne": 1,
      "explication": "C''est la règle propre aux inéquations, et la source d''erreur la plus fréquente du chapitre."
    },
    {
      "question": "La solution de $-3x + 7 \\leqslant 1$ est :",
      "choix": [
        "$x \\leqslant 2$",
        "$x \\geqslant 2$",
        "$x \\leqslant -2$",
        "$x \\geqslant -2$"
      ],
      "bonne": 1,
      "explication": "−3x ≤ −6, et la division par −3 inverse le sens : x ≥ 2."
    },
    {
      "question": "Dans un énoncé, l''expression « au moins » se traduit par :",
      "choix": [
        "$<$",
        "$>$",
        "$\\geqslant$",
        "$\\leqslant$"
      ],
      "bonne": 2,
      "explication": "« Au moins 3 000 F » signifie 3 000 F ou plus, donc supérieur ou égal."
    },
    {
      "question": "Une inéquation a pour solution $x \\geqslant 7{,}5$, et x est un nombre entier d''objets. La réponse concrète est :",
      "choix": [
        "$x \\geqslant 7{,}5$",
        "$x \\geqslant 7$",
        "$x \\geqslant 8$",
        "il n''y a pas de solution"
      ],
      "bonne": 2,
      "explication": "7 ne convient pas car 7 < 7,5. Le premier entier qui convient est 8, et le contexte impose de le dire."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 4, Les équations et inéquations du premier degré.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 5 : La proportionnalité et le produit en croix
-- Module 10 : Organisation et gestion des données, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 5;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La proportionnalité et le produit en croix', 5, 'Module 10 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Le produit en croix', 1, 'texte', 'Dans un tableau de proportionnalité à deux colonnes, les quatre nombres sont liés par une égalité très commode.

Si $\dfrac{a}{b} = \dfrac{c}{d}$, avec $b \neq 0$ et $d \neq 0$, alors :

$$a \times d = b \times c$$

On multiplie en diagonale, et les deux produits sont égaux. C''est le **produit en croix**.

Son intérêt : il permet de retrouver une quatrième valeur quand on en connaît trois. On isole l''inconnue comme dans n''importe quelle équation.

Attention à bien ranger le tableau avant de croiser : les grandeurs de même nature doivent être sur la même ligne. Mélanger des kilos et des francs dans une même ligne fausse tout.

**Exercice corrigé**

Au marché, 3 kg de tomates coûtent 1 500 F. Combien coûtent 7 kg ?

*Correction.* Dressons le tableau, les kilos sur une ligne, les francs sur l''autre.

| Kilos | 3 | 7 |
|---|---|---|
| Prix en F | 1 500 | $x$ |

Le produit en croix donne :

$$3 \times x = 7 \times 1500$$

$$3x = 10\,500$$

$$x = \frac{10500}{3} = 3500$$

**Sept kilos coûtent 3 500 F CFA.**

Contrôle de bon sens : 7 kg, c''est un peu plus du double de 3 kg, et 3 500 F est un peu plus du double de 1 500 F. Cohérent.', NULL, 12),
    (v_chapitre_id, 'Simulation : le produit en croix', 2, 'interactif', '{
  "widget": "produit-en-croix",
  "consigne": "Place les trois valeurs connues dans le tableau, croise les diagonales, et isole l''inconnue."
}', NULL, 10),
    (v_chapitre_id, 'La linéarité d''un tableau de proportionnalité', 3, 'texte', 'Un tableau de proportionnalité se manipule colonne par colonne, et c''est souvent plus rapide que le produit en croix.

**On peut additionner deux colonnes** pour en former une nouvelle. Si 3 kg coûtent 1 500 F et 4 kg coûtent 2 000 F, alors 7 kg coûtent $1500 + 2000 = 3500$ F.

**On peut multiplier une colonne par un même nombre non nul.** Si 3 kg coûtent 1 500 F, alors 6 kg coûtent $2 \times 1500 = 3000$ F, et 1,5 kg coûtent $1500 \div 2 = 750$ F.

On peut aussi soustraire deux colonnes. Si 7 kg coûtent 3 500 F et 3 kg coûtent 1 500 F, alors 4 kg coûtent $3500 - 1500 = 2000$ F.

Ces gestes ne marchent **que** dans un tableau de proportionnalité. Avec des frais fixes, ils donnent des résultats faux : c''est d''ailleurs un bon test.

**Exercice corrigé**

Sachant que 5 cahiers coûtent 1 750 F, trouve le prix de 12 cahiers sans poser de division compliquée.

*Correction.* On décompose 12 en $10 + 2$.

Pour 10 cahiers, on multiplie la colonne des 5 par 2 : $2 \times 1750 = 3500$ F.

Pour 2 cahiers, on part des 10 et on divise par 5 : $3500 \div 5 = 700$ F.

Pour 12 cahiers, on additionne les deux colonnes : $3500 + 700 = 4200$ F.

**Douze cahiers coûtent 4 200 F CFA.**

Contrôle par le coefficient : un cahier coûte $1750 \div 5 = 350$ F, et $350 \times 12 = 4200$ F. Même résultat.', NULL, 12),
    (v_chapitre_id, 'Simulation : jouer avec les colonnes', 4, 'interactif', '{
  "widget": "linearite-tableau",
  "consigne": "Additionne, soustrais ou multiplie des colonnes pour atteindre la valeur cherchée. Essaie ensuite sur un tableau non proportionnel."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 5', 5, 'quiz', '{
  "titre": "Quiz du chapitre 5",
  "questions": [
    {
      "question": "Si $\\dfrac{a}{b} = \\dfrac{c}{d}$, alors :",
      "choix": [
        "$a \\times c = b \\times d$",
        "$a \\times d = b \\times c$",
        "$a + d = b + c$",
        "$a \\times b = c \\times d$"
      ],
      "bonne": 1,
      "explication": "On multiplie en diagonale : a avec d, et b avec c."
    },
    {
      "question": "3 kg de tomates coûtent 1 500 F. Combien coûtent 7 kg ?",
      "choix": [
        "3 500 F",
        "4 500 F",
        "2 500 F",
        "10 500 F"
      ],
      "bonne": 0,
      "explication": "3x = 7 × 1 500 = 10 500, donc x = 3 500 F. La valeur 10 500 est le produit avant division."
    },
    {
      "question": "Dans un tableau de proportionnalité, on peut :",
      "choix": [
        "additionner deux colonnes",
        "ajouter un même nombre à chaque case",
        "additionner les deux lignes",
        "rien faire d''autre que le produit en croix"
      ],
      "bonne": 0,
      "explication": "C''est la linéarité : additionner deux colonnes en forme une nouvelle, valable pour les deux lignes à la fois."
    },
    {
      "question": "Avant d''appliquer le produit en croix, il faut :",
      "choix": [
        "simplifier les fractions",
        "ranger les grandeurs de même nature sur la même ligne",
        "convertir en pourcentages",
        "calculer la moyenne"
      ],
      "bonne": 1,
      "explication": "Mélanger des kilos et des francs sur une même ligne fausse complètement le calcul."
    },
    {
      "question": "Les règles de linéarité s''appliquent :",
      "choix": [
        "à tous les tableaux",
        "seulement aux tableaux de proportionnalité",
        "seulement avec des entiers",
        "seulement à deux colonnes"
      ],
      "bonne": 1,
      "explication": "Avec des frais fixes, additionner deux colonnes donne un résultat faux, ce qui sert justement de test."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 5, La proportionnalité et le produit en croix.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 6 : Les statistiques
-- Module 10 : Organisation et gestion des données, 8 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 6;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les statistiques', 6, 'Module 10 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Effectifs, fréquences et mode', 1, 'texte', 'Tu connais déjà l''effectif et la fréquence. En 4ème, on exprime la fréquence **en pourcentage** :

$$f\% = \frac{\text{effectif}}{\text{effectif total}} \times 100$$

Le total des fréquences en pourcentage vaut toujours 100 %. C''est le contrôle à faire systématiquement.

Le **mode** d''une série est la modalité qui a le **plus grand effectif**. Attention à deux pièges fréquents.

Le mode est la **modalité**, pas son effectif. Si la note 7 est obtenue par 6 élèves, le mode est 7, et non 6.

Une série peut avoir **plusieurs modes**, quand deux modalités sont à égalité au sommet. On parle alors de série bimodale.

**Exercice corrigé**

Voici les notes de 20 élèves : 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1). Calcule les fréquences en pourcentage et donne le mode.

*Correction.* L''effectif total est 20.

Note 5 : $\dfrac{3}{20} \times 100 = 15$ %. Note 6 : 20 %. Note 7 : 30 %. Note 8 : 20 %. Note 9 : 10 %. Note 10 : 5 %.

Contrôle : $15 + 20 + 30 + 20 + 10 + 5 = 100$ %. Le tableau est juste.

Le plus grand effectif est 6, atteint pour la note 7. **Le mode est 7.**', NULL, 12),
    (v_chapitre_id, 'Simulation : fréquences en pourcentage et mode', 2, 'interactif', '{
  "widget": "frequences-mode",
  "consigne": "Change les effectifs et surveille le total des pourcentages. Crée une égalité au sommet pour obtenir une série bimodale."
}', NULL, 10),
    (v_chapitre_id, 'La moyenne d''une série', 3, 'texte', 'La **moyenne** d''une série statistique est la somme des produits valeur par effectif, divisée par l''effectif total :

$$\overline{x} = \frac{x_1 n_1 + x_2 n_2 + \dots + x_p n_p}{N}$$

C''est la valeur que prendrait chaque individu si on répartissait le total équitablement.

L''erreur la plus répandue est d''additionner les valeurs sans tenir compte des effectifs. Dans l''exemple des notes, faire $\dfrac{5+6+7+8+9+10}{6}$ donnerait 7,5, ce qui est faux : cela supposerait que chaque note a été obtenue par un seul élève.

Trois repères à distinguer : la moyenne tient compte de toutes les valeurs, le mode ne retient que la plus fréquente, et l''effectif total dit seulement combien d''individus ont été observés.

**Exercice corrigé**

Reprends les notes : 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1). Calcule la moyenne.

*Correction.* On calcule la somme des produits :

$$5 \times 3 = 15 \quad 6 \times 4 = 24 \quad 7 \times 6 = 42 \quad 8 \times 4 = 32 \quad 9 \times 2 = 18 \quad 10 \times 1 = 10$$

Somme : $15 + 24 + 42 + 32 + 18 + 10 = 141$.

Effectif total : $3 + 4 + 6 + 4 + 2 + 1 = 20$.

$$\overline{x} = \frac{141}{20} = 7{,}05$$

**La moyenne de la classe est 7,05 sur 10.**

Contrôle de bon sens : la moyenne doit tomber entre la plus petite et la plus grande valeur, donc entre 5 et 10. C''est le cas.', NULL, 12),
    (v_chapitre_id, 'Simulation : calculer la moyenne', 4, 'interactif', '{
  "widget": "moyenne-ponderee",
  "consigne": "Compare la moyenne pondérée et la moyenne naïve des valeurs. L''écart montre pourquoi les effectifs comptent."
}', NULL, 10),
    (v_chapitre_id, 'Lire un diagramme', 5, 'texte', 'Deux représentations sont au programme.

Le **diagramme à bâtons** convient aux caractères quantitatifs discrets, comme des notes. Chaque modalité porte un bâton dont la hauteur est proportionnelle à l''effectif.

Le **diagramme à bandes**, horizontales ou verticales, convient aussi aux caractères qualitatifs. Les bandes ont toutes la même largeur, seule la longueur varie.

Pour lire un diagramme correctement, trois réflexes.

Regarde l''échelle de l''axe vertical. Un axe qui ne part pas de zéro exagère les écarts, et c''est une façon courante de tromper le lecteur.

Vérifie ce que représente la hauteur : un effectif ou une fréquence. Les deux diagrammes se ressemblent mais ne disent pas la même chose.

Additionne les effectifs pour retrouver l''effectif total, et contrôle qu''il correspond à l''énoncé.

**Exercice corrigé**

Un diagramme à bâtons montre les moyens de transport de 50 élèves : à pied 22, moto-taxi 15, bus 9, voiture 4. Quelle est la fréquence des élèves qui viennent à pied, et quel est le mode ?

*Correction.* Fréquence des élèves à pied :

$$\frac{22}{50} \times 100 = 44\ \%$$

Le plus grand effectif est 22, pour la marche à pied. **Le mode est « à pied ».**

Remarque : le caractère est qualitatif, donc on ne peut pas calculer de moyenne. On peut parler de mode, mais pas de moyenne des moyens de transport. C''est une distinction que les correcteurs vérifient.', NULL, 12),
    (v_chapitre_id, 'Simulation : lire et construire un diagramme', 6, 'interactif', '{
  "widget": "diagramme-batons-bandes",
  "consigne": "Passe du tableau au diagramme, change l''échelle, et vois comment un axe tronqué déforme la lecture."
}', NULL, 10),
    (v_chapitre_id, 'Diagramme à bâtons des notes de la classe', 7, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <line x1="55" y1="195" x2="375" y2="195" stroke="#334155" stroke-width="2"/>
  <line x1="55" y1="195" x2="55" y2="30" stroke="#334155" stroke-width="2"/>
  <text x="40" y="200" font-size="10" fill="#475569">0</text>
  <line x1="51" y1="168" x2="55" y2="168" stroke="#334155" stroke-width="1"/>
  <text x="40" y="172" font-size="10" fill="#475569">1</text>
  <line x1="51" y1="114" x2="55" y2="114" stroke="#334155" stroke-width="1"/>
  <text x="40" y="118" font-size="10" fill="#475569">3</text>
  <line x1="51" y1="60" x2="55" y2="60" stroke="#334155" stroke-width="1"/>
  <text x="40" y="64" font-size="10" fill="#475569">5</text>
  <rect x="85" y="114" width="26" height="81" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="135" y="87" width="26" height="108" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="185" y="33" width="26" height="162" fill="#fcd34d" stroke="#92400e" stroke-width="1.3"/>
  <rect x="235" y="87" width="26" height="108" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="285" y="141" width="26" height="54" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="335" y="168" width="26" height="27" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <text x="98" y="210" font-size="10" fill="#0f172a" text-anchor="middle">5</text>
  <text x="148" y="210" font-size="10" fill="#0f172a" text-anchor="middle">6</text>
  <text x="198" y="210" font-size="10" fill="#92400e" text-anchor="middle" font-weight="700">7</text>
  <text x="248" y="210" font-size="10" fill="#0f172a" text-anchor="middle">8</text>
  <text x="298" y="210" font-size="10" fill="#0f172a" text-anchor="middle">9</text>
  <text x="348" y="210" font-size="10" fill="#0f172a" text-anchor="middle">10</text>
  <text x="215" y="228" font-size="10" fill="#475569" text-anchor="middle">notes sur 10</text>
  <text x="198" y="27" font-size="10" fill="#92400e" text-anchor="middle" font-weight="700">mode</text>
  <text x="215" y="18" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Effectifs des 20 eleves</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 6', 8, 'quiz', '{
  "titre": "Quiz du chapitre 6",
  "questions": [
    {
      "question": "La fréquence en pourcentage se calcule par :",
      "choix": [
        "effectif ÷ 100",
        "(effectif ÷ effectif total) × 100",
        "effectif total ÷ effectif",
        "effectif × 100"
      ],
      "bonne": 1,
      "explication": "On rapporte l''effectif au total, puis on multiplie par 100. La somme doit retomber sur 100 %."
    },
    {
      "question": "La note 7 est obtenue par 6 élèves, et c''est le plus grand effectif. Le mode est :",
      "choix": [
        "6",
        "7",
        "20",
        "7,05"
      ],
      "bonne": 1,
      "explication": "Le mode est la modalité, donc la note 7, et non son effectif qui vaut 6."
    },
    {
      "question": "Avec les notes 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1), la moyenne vaut :",
      "choix": [
        "7,5",
        "7,05",
        "141",
        "20"
      ],
      "bonne": 1,
      "explication": "141 ÷ 20 = 7,05. La valeur 7,5 vient de l''oubli des effectifs, et 141 est la somme avant division."
    },
    {
      "question": "Peut-on calculer la moyenne d''un caractère qualitatif comme le moyen de transport ?",
      "choix": [
        "Oui, toujours",
        "Non, seulement le mode",
        "Oui, si les effectifs sont entiers",
        "Oui, en numérotant les modalités"
      ],
      "bonne": 1,
      "explication": "Une moyenne exige des valeurs numériques. Sur un caractère qualitatif, seul le mode a un sens."
    },
    {
      "question": "Un axe vertical qui ne part pas de zéro :",
      "choix": [
        "est interdit",
        "exagère les écarts entre les barres",
        "ne change rien",
        "divise les effectifs par deux"
      ],
      "bonne": 1,
      "explication": "C''est une façon courante de tromper le lecteur : les écarts paraissent bien plus grands qu''ils ne sont."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 6, Les statistiques.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 7 : Les distances et la bissectrice
-- Module 11 : Configurations et transformations élémentaires du plan, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les distances et la bissectrice', 7, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'La distance d''un point à une droite', 1, 'texte', 'La distance d''un point $A$ à une droite $(d)$ est la longueur $AH$, où $H$ est le **pied de la perpendiculaire** à $(d)$ passant par $A$.

Ce n''est pas une définition arbitraire : c''est la **plus courte** de toutes les distances de $A$ aux points de $(d)$. Tout autre point $M$ de la droite donne $AM > AH$.

Pourquoi ? Parce que le triangle $AHM$ est rectangle en $H$, et que dans un triangle rectangle, l''hypoténuse est toujours le plus long côté. Or $[AM]$ est l''hypoténuse.

La **distance entre deux droites parallèles** se définit de la même façon : on prend un point quelconque de l''une, et on mesure sa distance à l''autre. Le résultat ne dépend pas du point choisi, et c''est justement ce qui caractérise des droites parallèles.

**Exercice corrigé**

$(d)$ est une droite et $A$ un point hors de $(d)$. On place $H$, pied de la perpendiculaire issue de $A$, et un autre point $M$ de $(d)$ avec $HM = 4$ cm. Sachant que $AH = 3$ cm, calcule $AM$.

*Correction.* Le triangle $AHM$ est rectangle en $H$, puisque $(AH)$ est perpendiculaire à $(d)$.

D''après le théorème de Pythagore :

$$AM^2 = AH^2 + HM^2 = 3^2 + 4^2 = 9 + 16 = 25$$

$$AM = 5 \text{ cm}$$

On vérifie que $AM = 5 > AH = 3$ : la distance de $A$ à la droite est bien la plus courte.', NULL, 12),
    (v_chapitre_id, 'Simulation : la plus courte distance', 2, 'interactif', '{
  "widget": "distance-point-droite",
  "consigne": "Fais glisser un point le long de la droite et regarde la longueur mesurée. Cherche le minimum : il tombe sur la perpendiculaire."
}', NULL, 10),
    (v_chapitre_id, 'La caractérisation de la bissectrice', 3, 'texte', 'En 6ème, la bissectrice était la demi-droite qui partage un angle en deux angles égaux. En 4ème, on en donne une seconde définition, bien plus utile pour démontrer.

**Un point $M$ appartient à la bissectrice d''un angle si et seulement si il est équidistant des deux côtés de cet angle.**

Équidistant des côtés signifie : à la même distance de chacune des deux droites, donc avec deux perpendiculaires de même longueur.

Compare avec ce que tu sais déjà. La médiatrice est l''ensemble des points équidistants de deux **points**. La bissectrice est l''ensemble des points équidistants de deux **droites**. Deux objets différents, même idée.

C''est cette caractérisation qui explique le cercle inscrit dans un triangle, que tu verras au chapitre suivant.

**Exercice corrigé**

Un terrain a la forme d''un angle formé par deux murs. On veut y planter un arbre à égale distance des deux murs, et à 6 m du sommet de l''angle. Où le planter, et combien y a-t-il de solutions ?

*Correction.* Être à égale distance des deux murs signifie appartenir à la **bissectrice** de l''angle qu''ils forment.

Être à 6 m du sommet $S$ signifie appartenir au **cercle** de centre $S$ et de rayon 6 m.

L''arbre se trouve donc à l''intersection de la bissectrice et de ce cercle. À l''intérieur de l''angle, il y a **une seule solution**.

Remarque : si on ne se limitait pas à l''intérieur de l''angle, la droite portant la bissectrice couperait le cercle en deux points, mais le second serait à l''extérieur du terrain.', NULL, 12),
    (v_chapitre_id, 'Simulation : la bissectrice, ensemble de points', 4, 'interactif', '{
  "widget": "bissectrice-equidistance-4",
  "consigne": "Déplace un point et compare ses deux distances aux côtés. Marque les positions où elles sont égales."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 5, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "La distance d''un point A à une droite (d) est :",
      "choix": [
        "la distance à un point quelconque de (d)",
        "la longueur AH où H est le pied de la perpendiculaire",
        "la moyenne des distances",
        "toujours nulle"
      ],
      "bonne": 1,
      "explication": "C''est la plus courte distance de A aux points de (d), et elle se mesure sur la perpendiculaire."
    },
    {
      "question": "Si AH = 3 cm et HM = 4 cm, avec H pied de la perpendiculaire, alors AM vaut :",
      "choix": [
        "5 cm",
        "7 cm",
        "1 cm",
        "12 cm"
      ],
      "bonne": 0,
      "explication": "Le triangle AHM est rectangle en H, donc AM² = 9 + 16 = 25 et AM = 5 cm."
    },
    {
      "question": "Un point équidistant des deux côtés d''un angle appartient :",
      "choix": [
        "à la médiatrice",
        "à la bissectrice",
        "à la hauteur",
        "au cercle circonscrit"
      ],
      "bonne": 1,
      "explication": "C''est la caractérisation de la bissectrice. La médiatrice, elle, concerne l''équidistance à deux points."
    },
    {
      "question": "La médiatrice est l''ensemble des points équidistants :",
      "choix": [
        "de deux droites",
        "de deux points",
        "de trois points",
        "d''un point et d''une droite"
      ],
      "bonne": 1,
      "explication": "Deux points pour la médiatrice, deux droites pour la bissectrice : même idée, objets différents."
    },
    {
      "question": "La distance entre deux droites parallèles :",
      "choix": [
        "dépend du point choisi",
        "est la même partout",
        "est nulle",
        "ne se définit pas"
      ],
      "bonne": 1,
      "explication": "C''est justement ce qui caractérise le parallélisme : l''écart reste constant tout du long."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 7, Les distances et la bissectrice.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 8 : Les triangles : milieux, droites concourantes et Pythagore
-- Module 11 : Configurations et transformations élémentaires du plan, 8 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 8;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les triangles : milieux, droites concourantes et Pythagore', 8, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Le théorème des milieux', 1, 'texte', 'Deux énoncés à ne pas confondre, car ils ne servent pas à la même chose.

**Théorème direct.** Dans un triangle $ABC$, si $I$ est le milieu de $[AB]$ et $J$ le milieu de $[AC]$, alors :

$$(IJ) \parallel (BC) \qquad \text{et} \qquad IJ = \frac{BC}{2}$$

Deux conclusions d''un coup : le parallélisme et la longueur.

**Réciproque.** Dans un triangle $ABC$, la droite qui passe par le milieu $I$ de $[AB]$ et qui est parallèle à $(BC)$ coupe $[AC]$ en son milieu.

Le direct part de **deux milieux** et conclut sur le parallélisme. La réciproque part d''**un milieu et du parallélisme** et conclut sur le second milieu.

Dans une rédaction, annonce toujours lequel tu utilises, et vérifie que ses hypothèses sont bien réunies. C''est ce que le barème attend.

**Exercice corrigé**

Dans un triangle $ABC$, $I$ est le milieu de $[AB]$ et $J$ celui de $[AC]$. On sait que $BC = 9$ cm. Calcule $IJ$ et justifie que $(IJ)$ et $(BC)$ sont parallèles.

*Correction.* $I$ et $J$ sont les milieux de deux côtés du triangle $ABC$.

Or, d''après le théorème des milieux, la droite qui joint les milieux de deux côtés est parallèle au troisième côté, et sa longueur en est la moitié.

Donc $(IJ)$ est parallèle à $(BC)$, et :

$$IJ = \frac{BC}{2} = \frac{9}{2} = 4{,}5 \text{ cm}$$

Remarque la forme de la rédaction : les hypothèses, puis la propriété, puis la conclusion. Ce sont les trois temps que le correcteur cherche.', NULL, 12),
    (v_chapitre_id, 'Simulation : le théorème des milieux', 2, 'interactif', '{
  "widget": "theoreme-milieux",
  "consigne": "Déplace les sommets et surveille le rapport entre IJ et BC. Il reste bloqué sur un demi."
}', NULL, 10),
    (v_chapitre_id, 'Les quatre droites concourantes du triangle', 3, 'texte', 'Les quatre familles de droites que tu connais ont chacune un point de concours, et chacun porte un nom.

Les **médiatrices** se coupent au **centre du cercle circonscrit**. Il est équidistant des trois sommets, et c''est pour cela que le cercle passe par eux.

Les **bissectrices** se coupent au **centre du cercle inscrit**. Il est équidistant des trois côtés, et c''est pour cela que le cercle est tangent à chacun.

Les **hauteurs** se coupent à l''**orthocentre**. Il peut se trouver à l''extérieur du triangle, ce qui surprend souvent.

Les **médianes** se coupent au **centre de gravité**, noté $G$. Il se situe aux deux tiers de chaque médiane à partir du sommet.

Ce dernier point est le plus précis, donc le plus souvent demandé. Si $A$ est un sommet et $M$ le milieu du côté opposé, alors :

$$AG = \frac{2}{3} AM \qquad \text{et} \qquad GM = \frac{1}{3} AM$$

**Exercice corrigé**

Dans un triangle $ABC$, $M$ est le milieu de $[BC]$ et $G$ le centre de gravité. On sait que $AM = 12$ cm. Calcule $AG$ et $GM$.

*Correction.* Le centre de gravité se situe aux deux tiers de la médiane à partir du sommet.

$$AG = \frac{2}{3} \times 12 = 8 \text{ cm}$$

$$GM = \frac{1}{3} \times 12 = 4 \text{ cm}$$

Contrôle : $AG + GM = 8 + 4 = 12 = AM$. Les deux morceaux reconstituent bien la médiane, et $AG$ est le double de $GM$.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre points de concours', 4, 'interactif', '{
  "widget": "points-concours-triangle",
  "consigne": "Affiche chaque famille de droites et son point de concours. Rends le triangle obtusangle pour voir l''orthocentre sortir."
}', NULL, 10),
    (v_chapitre_id, 'Le théorème de Pythagore', 5, 'texte', '**Théorème direct.** Si $ABC$ est un triangle rectangle en $A$, alors :

$$BC^2 = AB^2 + AC^2$$

Le côté $[BC]$, opposé à l''angle droit, est l''**hypoténuse**. C''est toujours le plus long, et c''est lui qui est seul de son côté dans l''égalité.

**Réciproque.** Si dans un triangle $ABC$ on a $BC^2 = AB^2 + AC^2$, alors $ABC$ est rectangle en $A$.

Le direct sert à **calculer une longueur** quand on sait déjà que le triangle est rectangle. La réciproque sert à **démontrer qu''un triangle est rectangle**. Ne les échange pas.

Quelques **triplets pythagoriciens** à reconnaître de loin : $(3 ; 4 ; 5)$, $(5 ; 12 ; 13)$, $(6 ; 8 ; 10)$, $(8 ; 15 ; 17)$. Ils reviennent souvent dans les exercices.

Et une autre relation métrique, utile quand on connaît la hauteur. Si $H$ est le pied de la hauteur issue de $A$ :

$$AB \times AC = BC \times AH$$

Elle vient du calcul de l''aire par deux chemins différents.

**Exercice corrigé**

Un triangle a pour côtés 9 cm, 12 cm et 15 cm. Est-il rectangle ?

*Correction.* Le plus long côté est 15 cm : s''il y a un angle droit, ce côté en est l''hypoténuse.

Calculons séparément les deux membres.

$$15^2 = 225$$

$$9^2 + 12^2 = 81 + 144 = 225$$

Les deux résultats sont égaux, donc d''après la **réciproque** du théorème de Pythagore, le triangle **est rectangle**, et l''angle droit est opposé au côté de 15 cm.

Remarque : $(9 ; 12 ; 15)$ est le triplet $(3 ; 4 ; 5)$ multiplié par 3.', NULL, 12),
    (v_chapitre_id, 'Simulation : Pythagore et sa réciproque', 6, 'interactif', '{
  "widget": "pythagore-reciproque",
  "consigne": "Calcule les deux membres séparément et compare. Déforme le triangle pour voir l''égalité se rompre."
}', NULL, 10),
    (v_chapitre_id, 'Simulation : la relation métrique AB fois AC', 7, 'interactif', '{
  "widget": "relation-metrique-hauteur",
  "consigne": "Vérifie que le produit des côtés de l''angle droit égale le produit de l''hypoténuse par la hauteur, en calculant l''aire de deux façons."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 8', 8, 'quiz', '{
  "titre": "Quiz du chapitre 8",
  "questions": [
    {
      "question": "I et J sont les milieux de [AB] et [AC], et BC = 9 cm. Alors IJ vaut :",
      "choix": [
        "9 cm",
        "4,5 cm",
        "18 cm",
        "3 cm"
      ],
      "bonne": 1,
      "explication": "Le segment des milieux vaut la moitié du troisième côté, soit 4,5 cm."
    },
    {
      "question": "Le point de concours des bissectrices est :",
      "choix": [
        "l''orthocentre",
        "le centre du cercle inscrit",
        "le centre du cercle circonscrit",
        "le centre de gravité"
      ],
      "bonne": 1,
      "explication": "Les bissectrices donnent des points équidistants des trois côtés, donc le centre du cercle tangent aux trois côtés."
    },
    {
      "question": "Si AM = 12 cm est une médiane et G le centre de gravité, alors AG vaut :",
      "choix": [
        "4 cm",
        "6 cm",
        "8 cm",
        "12 cm"
      ],
      "bonne": 2,
      "explication": "G est aux deux tiers depuis le sommet : AG = 2/3 × 12 = 8 cm, et GM = 4 cm."
    },
    {
      "question": "Un triangle a pour côtés 9, 12 et 15 cm. Il est :",
      "choix": [
        "rectangle",
        "isocèle",
        "équilatéral",
        "quelconque"
      ],
      "bonne": 0,
      "explication": "15² = 225 et 9² + 12² = 225. D''après la réciproque de Pythagore, il est rectangle."
    },
    {
      "question": "Pour démontrer qu''un triangle est rectangle, on utilise :",
      "choix": [
        "le théorème direct de Pythagore",
        "la réciproque de Pythagore",
        "le théorème des milieux",
        "la relation métrique"
      ],
      "bonne": 1,
      "explication": "Le direct calcule une longueur dans un triangle déjà connu comme rectangle. La réciproque, elle, prouve l''angle droit."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 8, Les triangles : milieux, droites concourantes et Pythagore.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 9 : Le cercle
-- Module 11 : Configurations et transformations élémentaires du plan, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 9;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le cercle', 9, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Positions relatives d''une droite et d''un cercle', 1, 'texte', 'Soit un cercle $\mathcal{C}(O ; r)$ et une droite $(d)$. Tout se décide en comparant $r$ à la distance $d$ du centre à la droite, c''est-à-dire la longueur $OH$ où $H$ est le pied de la perpendiculaire.

**Si $d > r$** : la droite est **extérieure** au cercle. Aucun point commun.

**Si $d = r$** : la droite est **tangente** au cercle, en $H$. Un seul point commun, et $(d)$ est perpendiculaire à $(OH)$.

**Si $d < r$** : la droite est **sécante** au cercle. Deux points communs.

Le cas tangent est le plus riche, parce qu''il donne un angle droit gratuitement, et un angle droit ouvre la porte à Pythagore.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 5 cm. Une droite $(d)$ est telle que la distance de $O$ à $(d)$ vaut 5 cm. Un point $M$ de $(d)$ est à 13 cm de $O$. Calcule la distance de $M$ au point de contact.

*Correction.* Comme la distance du centre à la droite vaut exactement le rayon, $(d)$ est **tangente** au cercle, en un point $H$ tel que $OH = 5$ cm.

La tangente est perpendiculaire au rayon au point de contact, donc le triangle $OHM$ est rectangle en $H$.

D''après le théorème de Pythagore :

$$OM^2 = OH^2 + HM^2$$

$$13^2 = 5^2 + HM^2$$

$$HM^2 = 169 - 25 = 144 \quad \text{donc} \quad HM = 12 \text{ cm}$$

Tu reconnais le triplet $(5 ; 12 ; 13)$.', NULL, 12),
    (v_chapitre_id, 'Simulation : la droite qui s''approche du cercle', 2, 'interactif', '{
  "widget": "droite-cercle-positions",
  "consigne": "Rapproche la droite du centre et surveille la distance. Les trois positions se succèdent, avec leurs valeurs charnières."
}', NULL, 10),
    (v_chapitre_id, 'Construire les tangentes à un cercle', 3, 'texte', 'Deux constructions sont au programme.

**La tangente en un point $A$ du cercle.** C''est immédiat : on trace le rayon $[OA]$, puis la perpendiculaire à $(OA)$ passant par $A$. Une seule tangente existe en chaque point du cercle.

**Les tangentes issues d''un point $P$ extérieur.** Là, il y en a exactement **deux**, et la construction repose sur une idée élégante.

Si $T$ est un point de contact, alors l''angle $\widehat{OTP}$ est droit. Donc $T$ voit le segment $[OP]$ sous un angle droit, donc $T$ appartient au **cercle de diamètre $[OP]$**.

D''où la méthode : on trace le cercle de diamètre $[OP]$, et il coupe le cercle de départ en deux points, qui sont les deux points de contact.

Propriété utile : les deux tangentes issues de $P$ ont la même longueur, $PT_1 = PT_2$.

**Exercice corrigé**

Un cercle a pour centre $O$ et pour rayon 6 cm. Un point $P$ est tel que $OP = 10$ cm. Calcule la longueur des tangentes issues de $P$.

*Correction.* Soit $T$ un point de contact. Le triangle $OTP$ est rectangle en $T$, puisque la tangente est perpendiculaire au rayon.

$$OP^2 = OT^2 + TP^2$$

$$10^2 = 6^2 + TP^2$$

$$TP^2 = 100 - 36 = 64 \quad \text{donc} \quad TP = 8 \text{ cm}$$

**Les deux tangentes issues de $P$ mesurent 8 cm chacune.** Encore un triplet connu, $(6 ; 8 ; 10)$.', NULL, 12),
    (v_chapitre_id, 'Simulation : les deux tangentes depuis un point', 4, 'interactif', '{
  "widget": "tangentes-point-exterieur",
  "consigne": "Trace le cercle de diamètre OP et regarde apparaître les deux points de contact. Approche P du cercle : les deux tangentes se rejoignent."
}', NULL, 10),
    (v_chapitre_id, 'Angle au centre et longueur d''arc', 5, 'texte', 'Un **angle au centre** a son sommet au centre du cercle. Il **intercepte** un arc, celui qui est compris entre ses deux côtés.

**Propriété.** Dans un même cercle, deux angles au centre égaux interceptent deux arcs de même longueur, et réciproquement.

C''est logique : l''arc est proportionnel à l''angle. Un angle deux fois plus grand découpe un arc deux fois plus long.

D''où la formule de la **longueur d''un arc** intercepté par un angle au centre de mesure $\alpha$ :

$$\ell = \frac{\alpha}{360°} \times 2\pi r$$

On prend la fraction du tour complet, puis on l''applique au périmètre entier. Un angle de 360° redonne bien $2\pi r$, et un angle de 90° donne le quart du périmètre.

**Exercice corrigé**

Dans un cercle de rayon 10 cm, un angle au centre mesure 72°. Quelle est la longueur de l''arc intercepté ?

*Correction.* Le périmètre complet vaut :

$$2 \times 3{,}14 \times 10 = 62{,}8 \text{ cm}$$

L''arc correspond à la fraction $\dfrac{72}{360} = \dfrac{1}{5}$ du tour.

$$\ell = \frac{1}{5} \times 62{,}8 = 12{,}56 \text{ cm}$$

**L''arc mesure environ 12,56 cm.**

Contrôle de bon sens : un cinquième du tour, c''est bien ce qu''on attend pour 72°, puisque $5 \times 72 = 360$.', NULL, 12),
    (v_chapitre_id, 'Simulation : angle au centre et arc', 6, 'interactif', '{
  "widget": "angle-centre-arc",
  "consigne": "Ouvre l''angle au centre et regarde l''arc s''allonger proportionnellement. La fraction du tour s''affiche à chaque instant."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 9', 7, 'quiz', '{
  "titre": "Quiz du chapitre 9",
  "questions": [
    {
      "question": "Si la distance du centre à la droite vaut exactement le rayon, la droite est :",
      "choix": [
        "extérieure",
        "tangente",
        "sécante",
        "un diamètre"
      ],
      "bonne": 1,
      "explication": "Un seul point commun, et la tangente est perpendiculaire au rayon en ce point."
    },
    {
      "question": "Combien de tangentes peut-on tracer depuis un point extérieur à un cercle ?",
      "choix": [
        "une",
        "deux",
        "trois",
        "une infinité"
      ],
      "bonne": 1,
      "explication": "Exactement deux, et elles ont la même longueur depuis ce point."
    },
    {
      "question": "Avec OP = 10 cm et un rayon de 6 cm, la longueur de chaque tangente issue de P est :",
      "choix": [
        "4 cm",
        "8 cm",
        "16 cm",
        "136 cm"
      ],
      "bonne": 1,
      "explication": "Le triangle est rectangle au point de contact : TP² = 100 − 36 = 64, donc TP = 8 cm."
    },
    {
      "question": "La longueur d''un arc intercepté par un angle au centre α vaut :",
      "choix": [
        "$\\alpha \\times r$",
        "$\\dfrac{\\alpha}{360} \\times 2\\pi r$",
        "$\\dfrac{\\alpha}{180} \\times \\pi r^2$",
        "$2\\pi r$"
      ],
      "bonne": 1,
      "explication": "On prend la fraction du tour complet, puis on l''applique au périmètre."
    },
    {
      "question": "Dans un cercle de rayon 10 cm, un angle au centre de 72° intercepte un arc de :",
      "choix": [
        "12,56 cm",
        "62,8 cm",
        "7,2 cm",
        "31,4 cm"
      ],
      "bonne": 0,
      "explication": "72° est le cinquième de 360°, donc l''arc vaut 62,8 ÷ 5 = 12,56 cm."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 9, Le cercle.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 10 : Les vecteurs
-- Module 11 : Configurations et transformations élémentaires du plan, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 10;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les vecteurs', 10, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Qu''est-ce qu''un vecteur', 1, 'texte', 'Un vecteur non nul $\vec{AB}$ est défini par **trois** caractéristiques, et il faut les trois.

Sa **direction** : celle de la droite $(AB)$.

Son **sens** : de $A$ vers $B$, et non l''inverse.

Sa **longueur**, aussi appelée norme : la distance $AB$.

Le point $A$ est l''**origine** du vecteur, le point $B$ son **extrémité**. Si $A = B$, on obtient le **vecteur nul**, noté $\vec{0}$, qui n''a ni direction ni sens.

Ne confonds pas direction et sens. Deux vecteurs qui pointent en sens opposés ont la **même direction**, celle de la droite, mais des sens contraires. C''est une distinction de vocabulaire que les examinateurs vérifient.

Le **vecteur opposé** de $\vec{AB}$ est $\vec{BA}$, et on écrit $\vec{BA} = -\vec{AB}$. Leur somme est nulle :

$$\vec{AB} + \vec{BA} = \vec{0}$$

**Exercice corrigé**

$\vec{AB}$ et $\vec{CD}$ sont portés par deux droites parallèles, ont la même longueur, mais pointent en sens contraires. Que peut-on écrire ?

*Correction.* Même direction, car les droites sont parallèles. Même longueur. Sens contraires.

Ces trois constats signifient que les deux vecteurs sont **opposés** :

$$\vec{CD} = -\vec{AB}$$

On peut aussi écrire $\vec{CD} = \vec{BA}$, puisque $\vec{BA}$ est l''opposé de $\vec{AB}$.

Attention : on ne peut pas écrire $\vec{CD} = \vec{AB}$, car le sens diffère. Les longueurs, elles, sont bien égales : $CD = AB$.', NULL, 12),
    (v_chapitre_id, 'Simulation : direction, sens et longueur', 2, 'interactif', '{
  "widget": "vecteur-trois-caracteres",
  "consigne": "Change une caractéristique à la fois et observe laquelle rompt l''égalité des deux vecteurs."
}', NULL, 10),
    (v_chapitre_id, 'Égalité de vecteurs et parallélogramme', 3, 'texte', 'Voici la propriété la plus rentable du chapitre, celle qui relie les vecteurs à la géométrie que tu connais.

$$\vec{AB} = \vec{DC} \iff ABCD \text{ est un parallélogramme}$$

Attention à l''ordre des lettres. Avec $\vec{AB} = \vec{DC}$, le parallélogramme est $ABCD$. Si tu écris $\vec{AB} = \vec{CD}$, tu décris autre chose : un parallélogramme croisé.

Le parallélogramme peut être **aplati** si les quatre points sont alignés. L''égalité vectorielle reste vraie, mais la figure n''a plus d''épaisseur.

Autre propriété utile : pour tout point $M$, il existe un **unique** point $N$ tel que $\vec{AB} = \vec{MN}$. Autrement dit, un vecteur peut être reporté n''importe où, et une seule fois depuis chaque origine.

Enfin, pour le milieu :

$$I \text{ est le milieu de } [AB] \iff \vec{IA} + \vec{IB} = \vec{0}$$

**Exercice corrigé**

$ABCD$ est un parallélogramme. $E$ est le point tel que $\vec{BE} = \vec{AD}$. Quelle est la nature du quadrilatère $ABED$ ?

*Correction.* Par hypothèse, $\vec{BE} = \vec{AD}$.

Or deux vecteurs égaux de cette forme caractérisent un parallélogramme : si $\vec{AD} = \vec{BE}$, alors $ABED$ est un parallélogramme.

Vérifions l''ordre des lettres. L''égalité $\vec{AD} = \vec{BE}$ a pour origines $A$ et $B$, et pour extrémités $D$ et $E$. Le quadrilatère est donc $ABED$, en parcourant $A$, $B$, $E$, $D$.

**$ABED$ est un parallélogramme.**', NULL, 12),
    (v_chapitre_id, 'Simulation : égalité de vecteurs et parallélogramme', 4, 'interactif', '{
  "widget": "vecteurs-parallelogramme",
  "consigne": "Déplace les points jusqu''à rendre les deux vecteurs égaux, et regarde le parallélogramme se former. Teste aussi le cas aplati."
}', NULL, 10),
    (v_chapitre_id, 'La relation de Chasles', 5, 'texte', 'C''est la règle de calcul fondamentale sur les vecteurs. Pour trois points quelconques $A$, $B$ et $C$ :

$$\vec{AB} + \vec{BC} = \vec{AC}$$

Elle se retient visuellement : on va de $A$ à $B$, puis de $B$ à $C$, et au total on est allé de $A$ à $C$. Le point intermédiaire disparaît.

**Elle vaut pour tous les points**, alignés ou non, même si $B$ est très loin du segment $[AC]$. C''est ce qui en fait un outil si puissant.

L''usage courant consiste à **insérer un point** pour faire apparaître des vecteurs connus. Par exemple, pour calculer $\vec{AC}$ quand on connaît $\vec{AB}$ et $\vec{BC}$, on relie les deux par Chasles.

Un piège classique : $\vec{AB} + \vec{CB}$ ne se simplifie pas directement, car le point d''arrivée du premier n''est pas l''origine du second. Il faut d''abord écrire $\vec{CB} = -\vec{BC}$.

**Exercice corrigé**

Simplifie $\vec{AB} + \vec{BC} + \vec{CD}$, puis $\vec{AB} - \vec{AC}$.

*Correction.* Pour la première, on applique Chasles deux fois.

$$\vec{AB} + \vec{BC} = \vec{AC}$$

$$\vec{AC} + \vec{CD} = \vec{AD}$$

Donc $\vec{AB} + \vec{BC} + \vec{CD} = \vec{AD}$. Les points intermédiaires $B$ et $C$ ont disparu.

Pour la seconde, on transforme la soustraction en addition de l''opposé :

$$\vec{AB} - \vec{AC} = \vec{AB} + \vec{CA} = \vec{CA} + \vec{AB} = \vec{CB}$$

**$\vec{AB} - \vec{AC} = \vec{CB}$.** Un moyen de retenir : une différence de deux vecteurs de même origine donne le vecteur qui joint les deux extrémités, de la seconde vers la première.', NULL, 12),
    (v_chapitre_id, 'Simulation : la relation de Chasles', 6, 'interactif', '{
  "widget": "relation-chasles",
  "consigne": "Enchaîne les vecteurs bout à bout et regarde le vecteur somme apparaître. Insère un point intermédiaire pour décomposer."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 10', 7, 'quiz', '{
  "titre": "Quiz du chapitre 10",
  "questions": [
    {
      "question": "Un vecteur non nul est défini par :",
      "choix": [
        "sa longueur seulement",
        "sa direction, son sens et sa longueur",
        "son origine seulement",
        "sa direction et sa longueur"
      ],
      "bonne": 1,
      "explication": "Les trois caractéristiques sont nécessaires. Deux vecteurs opposés ont la même direction et la même longueur, mais ne sont pas égaux."
    },
    {
      "question": "$\\vec{AB} = \\vec{DC}$ signifie que :",
      "choix": [
        "ABCD est un parallélogramme",
        "ABCD est un carré",
        "A, B, C et D sont alignés",
        "AB = CD seulement"
      ],
      "bonne": 0,
      "explication": "C''est la caractérisation vectorielle du parallélogramme, en respectant l''ordre des lettres."
    },
    {
      "question": "Que vaut $\\vec{AB} + \\vec{BC}$ ?",
      "choix": [
        "$\\vec{AC}$",
        "$\\vec{CA}$",
        "$\\vec{0}$",
        "$\\vec{AB}$"
      ],
      "bonne": 0,
      "explication": "C''est la relation de Chasles : le point intermédiaire B disparaît."
    },
    {
      "question": "Que vaut $\\vec{AB} - \\vec{AC}$ ?",
      "choix": [
        "$\\vec{BC}$",
        "$\\vec{CB}$",
        "$\\vec{0}$",
        "$\\vec{AA}$"
      ],
      "bonne": 1,
      "explication": "AB − AC = AB + CA = CB. La différence de deux vecteurs de même origine joint les extrémités, de la seconde vers la première."
    },
    {
      "question": "I est le milieu de [AB] si et seulement si :",
      "choix": [
        "$\\vec{IA} = \\vec{IB}$",
        "$\\vec{IA} + \\vec{IB} = \\vec{0}$",
        "$\\vec{AI} = \\vec{BI}$",
        "$\\vec{IA} - \\vec{IB} = \\vec{0}$"
      ],
      "bonne": 1,
      "explication": "Les deux vecteurs sont opposés, donc leur somme est nulle. Écrire qu''ils sont égaux serait faux, puisqu''ils pointent en sens contraires."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 10, Les vecteurs.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 11 : La translation
-- Module 11 : Configurations et transformations élémentaires du plan, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 11;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La translation', 11, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Définir une translation', 1, 'texte', 'La **translation de vecteur $\vec{u}$** est la transformation qui, à tout point $M$, associe le point $M''$ tel que :

$$\vec{MM''} = \vec{u}$$

Autrement dit, tous les points sont déplacés de la même façon : même direction, même sens, même longueur. C''est un glissement, sans rotation ni retournement.

C''est la différence avec les symétries que tu connais. La symétrie orthogonale retourne la figure comme un miroir, la symétrie centrale lui fait faire un demi-tour, mais la translation la fait seulement glisser. Elle garde donc son sens de parcours.

La translation de vecteur $\vec{0}$ laisse tous les points en place : c''est la transformation identique.

**Exercice corrigé**

$ABCD$ est un parallélogramme. Quelle est l''image de $A$ par la translation de vecteur $\vec{AB}$ ? Et celle de $D$ ?

*Correction.* Par définition, l''image de $A$ est le point $A''$ tel que $\vec{AA''} = \vec{AB}$. Donc $A'' = B$ : **l''image de $A$ est $B$**.

Pour $D$ : l''image est le point $D''$ tel que $\vec{DD''} = \vec{AB}$.

Or $ABCD$ est un parallélogramme, donc $\vec{AB} = \vec{DC}$. Donc $\vec{DD''} = \vec{DC}$, ce qui donne $D'' = C$.

**L''image de $D$ est $C$.** Autrement dit, la translation de vecteur $\vec{AB}$ transforme le segment $[AD]$ en $[BC]$.', NULL, 12),
    (v_chapitre_id, 'Simulation : glisser une figure', 2, 'interactif', '{
  "widget": "translation-vecteur",
  "consigne": "Règle le vecteur de translation et regarde la figure glisser. Compare avec une symétrie : le sens de parcours ne s''inverse pas."
}', NULL, 10),
    (v_chapitre_id, 'Ce que la translation conserve', 3, 'texte', 'La translation conserve beaucoup de choses, et c''est ce qui la rend utile pour démontrer.

Elle conserve l''**alignement** : trois points alignés ont des images alignées.

Elle conserve les **longueurs** : $A''B'' = AB$.

Elle conserve les **mesures d''angles**.

Elle conserve les **cercles** : l''image d''un cercle est un cercle de **même rayon**, dont le centre est l''image du centre.

Elle conserve le **parallélisme**, et mieux encore : une droite et son image sont **parallèles entre elles**. C''est une propriété propre à la translation, que la symétrie centrale partage mais pas la symétrie orthogonale.

Conséquence pratique : l''image d''une figure est toujours superposable à la figure de départ, sans avoir besoin de la retourner.

**Exercice corrigé**

Un cercle de centre $O$ et de rayon 4 cm a pour image, par une translation de vecteur $\vec{u}$, un cercle de centre $O''$. Que peut-on dire de ce cercle image, et de la distance $OO''$ ?

*Correction.* La translation conserve les cercles et leur rayon. Donc l''image est un **cercle de centre $O''$ et de rayon 4 cm**, identique au premier.

Le centre $O''$ est l''image de $O$, donc $\vec{OO''} = \vec{u}$.

La distance $OO''$ est donc égale à la **longueur du vecteur $\vec{u}$**.

Remarque : si cette longueur dépasse 8 cm, soit deux fois le rayon, les deux cercles n''ont aucun point commun. S''il vaut exactement 8 cm, ils sont tangents extérieurement.', NULL, 12),
    (v_chapitre_id, 'Simulation : ce que la translation conserve', 4, 'interactif', '{
  "widget": "translation-conservation",
  "consigne": "Mesure longueurs, angles et rayons avant et après. Cherche ce qui change : seule la position bouge."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 11', 5, 'quiz', '{
  "titre": "Quiz du chapitre 11",
  "questions": [
    {
      "question": "L''image de M par la translation de vecteur $\\vec{u}$ est le point M'' tel que :",
      "choix": [
        "$\\vec{MM''} = \\vec{u}$",
        "$\\vec{M''M} = \\vec{u}$",
        "$MM'' = u$",
        "$\\vec{MM''} = -\\vec{u}$"
      ],
      "bonne": 0,
      "explication": "Le vecteur part de M et arrive en M'', dans le sens du vecteur de translation."
    },
    {
      "question": "ABCD est un parallélogramme. L''image de D par la translation de vecteur $\\vec{AB}$ est :",
      "choix": [
        "A",
        "B",
        "C",
        "D"
      ],
      "bonne": 2,
      "explication": "Dans un parallélogramme, AB = DC, donc l''image de D est C."
    },
    {
      "question": "L''image d''un cercle par une translation est :",
      "choix": [
        "un cercle de même rayon",
        "un cercle plus grand",
        "une droite",
        "un point"
      ],
      "bonne": 0,
      "explication": "La translation conserve les longueurs, donc le rayon ne change pas. Seul le centre se déplace."
    },
    {
      "question": "Une droite et son image par une translation sont :",
      "choix": [
        "perpendiculaires",
        "parallèles",
        "sécantes",
        "confondues seulement"
      ],
      "bonne": 1,
      "explication": "C''est une propriété propre à la translation. Elles peuvent même être confondues si le vecteur a la direction de la droite."
    },
    {
      "question": "Quelle différence entre une translation et une symétrie orthogonale ?",
      "choix": [
        "aucune",
        "la translation ne retourne pas la figure",
        "la translation change les longueurs",
        "la symétrie conserve plus de choses"
      ],
      "bonne": 1,
      "explication": "La translation fait glisser et garde le sens de parcours, là où la symétrie orthogonale retourne la figure comme un miroir."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 11, La translation.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 12 : Le repérage dans le plan
-- Module 11 : Configurations et transformations élémentaires du plan, 6 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 12;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le repérage dans le plan', 12, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Les différents repères du plan', 1, 'texte', 'Un **repère** du plan est la donnée de trois points non alignés $(O, I, J)$. Le point $O$ est l''origine, $(OI)$ porte l''axe des abscisses, $(OJ)$ l''axe des ordonnées.

Trois niveaux d''exigence, à distinguer.

Un repère **quelconque** : les axes peuvent se couper sous n''importe quel angle, et les unités peuvent différer.

Un repère **orthogonal** : les axes sont perpendiculaires, mais les unités peuvent encore différer. On a $(OI) \perp (OJ)$.

Un repère **orthonormé** : les axes sont perpendiculaires **et** les unités sont égales, soit $OI = OJ = 1$.

La distinction compte. Un graphique dont les axes n''ont pas la même unité déforme les figures : un cercle y paraît ovale. Pour tout ce qui touche aux distances et aux angles, il faut un repère orthonormé.

**Exercice corrigé**

Dans un repère, on lit $OI = 1$ cm, $OJ = 2$ cm, et les axes sont perpendiculaires. De quel type de repère s''agit-il ?

*Correction.* Les axes sont perpendiculaires, donc le repère est **orthogonal**.

Mais $OI \neq OJ$, puisque 1 cm diffère de 2 cm. Le repère n''est donc **pas orthonormé**.

Conséquence concrète : dans ce repère, un carré de côté 1 serait dessiné comme un rectangle, et on ne pourrait pas y lire correctement les distances.', NULL, 12),
    (v_chapitre_id, 'Simulation : quel type de repère ?', 2, 'interactif', '{
  "widget": "types-de-reperes",
  "consigne": "Change l''angle des axes et leurs unités, et vois le nom du repère changer. Observe ce que devient un cercle quand les unités diffèrent."
}', NULL, 10),
    (v_chapitre_id, 'Lire et placer des coordonnées', 3, 'texte', 'Dans un repère, tout point $M$ est repéré par un **couple** de coordonnées $(x ; y)$ : $x$ est son **abscisse**, lue sur l''axe horizontal, et $y$ son **ordonnée**, lue sur l''axe vertical.

En 4ème, contrairement à la 5ème, les coordonnées peuvent être **négatives** ou **décimales**. Le plan se divise alors en quatre quarts, selon les signes.

En haut à droite, $x > 0$ et $y > 0$. En haut à gauche, $x < 0$ et $y > 0$. En bas à gauche, les deux sont négatifs. En bas à droite, $x > 0$ et $y < 0$.

Deux repères utiles. Un point de l''axe des abscisses a une ordonnée nulle, donc la forme $(x ; 0)$. Un point de l''axe des ordonnées a une abscisse nulle, donc la forme $(0 ; y)$. L''origine est $(0 ; 0)$.

**Exercice corrigé**

Place les points $A(3 ; 2)$, $B(-2 ; 4)$, $C(-3 ; -1)$ et $D(4 ; 0)$, puis indique dans quel quart se trouve chacun.

*Correction.* $A(3 ; 2)$ : les deux coordonnées sont positives, donc $A$ est en haut à droite.

$B(-2 ; 4)$ : abscisse négative, ordonnée positive, donc $B$ est en haut à gauche.

$C(-3 ; -1)$ : les deux sont négatives, donc $C$ est en bas à gauche.

$D(4 ; 0)$ : l''ordonnée est nulle, donc $D$ n''est dans aucun quart : il est **sur l''axe des abscisses**, à 4 unités à droite de l''origine.

Ce dernier cas est celui qu''on oublie le plus souvent dans les copies.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre quarts du plan', 4, 'interactif', '{
  "widget": "coordonnees-plan-4",
  "consigne": "Place des points à coordonnées négatives et décimales, et repère le quart correspondant aux signes."
}', NULL, 10),
    (v_chapitre_id, 'Un repère orthonormé et quatre points', 5, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 360 300" width="360" height="300">
  <rect x="0" y="0" width="360" height="300" fill="#ffffff"/>
  <g stroke="#e2e8f0" stroke-width="1">
    <line x1="30" y1="40" x2="330" y2="40"/><line x1="30" y1="80" x2="330" y2="80"/>
    <line x1="30" y1="120" x2="330" y2="120"/><line x1="30" y1="200" x2="330" y2="200"/>
    <line x1="30" y1="240" x2="330" y2="240"/><line x1="30" y1="280" x2="330" y2="280"/>
    <line x1="70" y1="20" x2="70" y2="290"/><line x1="110" y1="20" x2="110" y2="290"/>
    <line x1="150" y1="20" x2="150" y2="290"/><line x1="230" y1="20" x2="230" y2="290"/>
    <line x1="270" y1="20" x2="270" y2="290"/><line x1="310" y1="20" x2="310" y2="290"/>
  </g>
  <line x1="25" y1="160" x2="340" y2="160" stroke="#334155" stroke-width="2"/>
  <line x1="190" y1="18" x2="190" y2="292" stroke="#334155" stroke-width="2"/>
  <text x="180" y="176" font-size="10" fill="#475569">O</text>
  <text x="332" y="153" font-size="10" fill="#475569">x</text>
  <text x="196" y="26" font-size="10" fill="#475569">y</text>
  <text x="228" y="175" font-size="9" fill="#64748b">1</text>
  <text x="268" y="175" font-size="9" fill="#64748b">2</text>
  <text x="308" y="175" font-size="9" fill="#64748b">3</text>
  <text x="146" y="175" font-size="9" fill="#64748b">-1</text>
  <text x="106" y="175" font-size="9" fill="#64748b">-2</text>
  <text x="66" y="175" font-size="9" fill="#64748b">-3</text>
  <text x="178" y="124" font-size="9" fill="#64748b">1</text>
  <text x="178" y="84" font-size="9" fill="#64748b">2</text>
  <text x="178" y="44" font-size="9" fill="#64748b">3</text>
  <text x="174" y="204" font-size="9" fill="#64748b">-1</text>
  <circle cx="310" cy="80" r="5" fill="#b91c1c"/>
  <text x="318" y="74" font-size="11" font-weight="700" fill="#7f1d1d">A(3 ; 2)</text>
  <circle cx="110" cy="40" r="5" fill="#15803d"/>
  <text x="56" y="32" font-size="11" font-weight="700" fill="#14532d">B(-2 ; 4)</text>
  <circle cx="70" cy="200" r="5" fill="#2563eb"/>
  <text x="28" y="218" font-size="11" font-weight="700" fill="#1e3a8a">C(-3 ; -1)</text>
  <circle cx="190" cy="160" r="4" fill="#0f172a"/>
  <text x="240" y="290" font-size="9" fill="#475569">repere orthonorme : axes perpendiculaires, memes unites</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 12', 6, 'quiz', '{
  "titre": "Quiz du chapitre 12",
  "questions": [
    {
      "question": "Un repère est orthonormé lorsque :",
      "choix": [
        "les axes sont perpendiculaires",
        "les axes sont perpendiculaires et OI = OJ = 1",
        "l''origine est en bas à gauche",
        "les coordonnées sont entières"
      ],
      "bonne": 1,
      "explication": "Il faut les deux conditions. Avec seulement la perpendicularité, le repère est orthogonal."
    },
    {
      "question": "Le point $(-2 ; 4)$ se situe :",
      "choix": [
        "en haut à droite",
        "en haut à gauche",
        "en bas à gauche",
        "en bas à droite"
      ],
      "bonne": 1,
      "explication": "Abscisse négative, donc à gauche. Ordonnée positive, donc en haut."
    },
    {
      "question": "Un point de l''axe des abscisses a pour coordonnées :",
      "choix": [
        "$(0 ; y)$",
        "$(x ; 0)$",
        "$(0 ; 0)$",
        "$(x ; x)$"
      ],
      "bonne": 1,
      "explication": "Son ordonnée est nulle, puisqu''il ne monte pas. C''est le cas le plus souvent oublié dans les copies."
    },
    {
      "question": "Dans un repère orthogonal non orthonormé, un cercle apparaît :",
      "choix": [
        "comme un cercle",
        "déformé, ovale",
        "comme un carré",
        "comme une droite"
      ],
      "bonne": 1,
      "explication": "Les unités différentes étirent une direction plus que l''autre, ce qui déforme la figure."
    },
    {
      "question": "Combien de points non alignés définissent un repère du plan ?",
      "choix": [
        "un",
        "deux",
        "trois",
        "quatre"
      ],
      "bonne": 2,
      "explication": "Un repère (O, I, J) est formé de trois points non alignés : l''origine et un point sur chaque axe."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 12, Le repérage dans le plan.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 13 : Les plans et les droites de l'espace
-- Module 12 : Solides de l'espace, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 13;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les plans et les droites de l''espace', 13, 'Module 12 : Solides de l''espace')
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
    (v_chapitre_id, 'Deux droites de l''espace', 1, 'texte', 'Dans le plan, deux droites sont soit parallèles, soit sécantes. Dans l''espace, un troisième cas apparaît, et c''est la nouveauté de ce chapitre.

Deux droites sont **coplanaires** lorsqu''il existe un plan qui les contient toutes les deux. Elles sont alors parallèles ou sécantes, comme dans le plan.

Deux droites sont **non coplanaires** lorsqu''aucun plan ne les contient toutes les deux. Elles ne se coupent pas et ne sont pas parallèles : elles passent l''une au-dessus de l''autre sans se rencontrer.

Le pavé droit est l''outil idéal pour visualiser tout cela. Prends un pavé $ABCDEFGH$, avec $ABCD$ la face du bas et $EFGH$ celle du haut.

Les droites $(AB)$ et $(CD)$ sont parallèles : elles sont dans la face du bas.

Les droites $(AB)$ et $(AD)$ sont sécantes en $A$.

Les droites $(AB)$ et $(CG)$ sont **non coplanaires** : aucun plan du pavé ne les contient ensemble.

**Exercice corrigé**

Dans un pavé droit $ABCDEFGH$, quelle est la position relative de $(AE)$ et $(BC)$ ?

*Correction.* La droite $(AE)$ est une arête verticale, la droite $(BC)$ une arête horizontale de la face du bas.

Elles ne se coupent pas : $A$ n''appartient pas à $(BC)$, et $E$ est au-dessus.

Elles ne sont pas parallèles : l''une est verticale, l''autre horizontale.

Comme deux droites coplanaires sont forcément parallèles ou sécantes, ces deux-là sont **non coplanaires**.

Méthode générale : si deux droites ne se coupent pas et ne sont pas parallèles, elles sont non coplanaires. Il n''y a pas d''autre possibilité.', NULL, 12),
    (v_chapitre_id, 'Simulation : les droites d''un pavé droit', 2, 'interactif', '{
  "widget": "droites-espace-pave",
  "consigne": "Choisis deux arêtes du pavé et vois leur position relative. Cherche toutes les paires non coplanaires."
}', NULL, 10),
    (v_chapitre_id, 'Droites et plans, plans entre eux', 3, 'texte', '**Une droite et un plan** peuvent se trouver dans trois situations.

Ils sont **sécants** : ils ont exactement un point commun, le point de percée.

Ils sont **parallèles** sans point commun : la droite passe à distance du plan.

La droite est **incluse** dans le plan : tous ses points lui appartiennent. On dit aussi qu''elle est contenue dans le plan.

**Deux plans** se trouvent dans deux situations seulement.

Ils sont **sécants** : leur intersection est une **droite**, jamais un point. C''est le point qui surprend le plus, mais il suffit de regarder deux murs qui se rejoignent dans un coin de salle : ils se coupent selon une ligne verticale.

Ils sont **parallèles** : strictement parallèles s''ils n''ont aucun point commun, ou confondus s''il s''agit du même plan.

**Exercice corrigé**

Dans un pavé droit $ABCDEFGH$, quelle est l''intersection des plans $(ABCD)$ et $(ABFE)$ ?

*Correction.* Le plan $(ABCD)$ est la face du bas, le plan $(ABFE)$ est une face verticale.

Ces deux plans ne sont pas parallèles, puisqu''ils se rencontrent.

Leur intersection n''est pas un point mais une **droite** : tous les points communs aux deux faces forment l''arête qu''elles partagent.

**L''intersection est la droite $(AB)$.**

Remarque : les plans $(ABCD)$ et $(EFGH)$, eux, sont **parallèles**, puisqu''il s''agit des deux faces opposées du pavé.', NULL, 12),
    (v_chapitre_id, 'Simulation : droites et plans de l''espace', 4, 'interactif', '{
  "widget": "positions-plans-espace",
  "consigne": "Sélectionne deux faces du pavé et vois leur intersection apparaître. Les faces opposées, elles, restent parallèles."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 13', 5, 'quiz', '{
  "titre": "Quiz du chapitre 13",
  "questions": [
    {
      "question": "Deux droites de l''espace qui ne se coupent pas et ne sont pas parallèles sont :",
      "choix": [
        "confondues",
        "non coplanaires",
        "perpendiculaires",
        "impossibles"
      ],
      "bonne": 1,
      "explication": "C''est le cas propre à l''espace : aucun plan ne les contient toutes les deux."
    },
    {
      "question": "L''intersection de deux plans sécants est :",
      "choix": [
        "un point",
        "une droite",
        "un plan",
        "vide"
      ],
      "bonne": 1,
      "explication": "Comme deux murs qui se rejoignent dans un coin de salle : ils se coupent selon une ligne."
    },
    {
      "question": "Dans un pavé droit ABCDEFGH, les plans (ABCD) et (EFGH) sont :",
      "choix": [
        "sécants",
        "parallèles",
        "perpendiculaires",
        "confondus"
      ],
      "bonne": 1,
      "explication": "Ce sont les deux faces opposées du pavé, donc des plans parallèles."
    },
    {
      "question": "Une droite peut être, par rapport à un plan :",
      "choix": [
        "seulement sécante ou parallèle",
        "sécante, parallèle, ou incluse dans le plan",
        "seulement incluse",
        "toujours perpendiculaire"
      ],
      "bonne": 1,
      "explication": "Trois cas, et le troisième consiste à ce que tous les points de la droite appartiennent au plan."
    },
    {
      "question": "Dans un pavé ABCDEFGH, les droites (AE) et (BC) sont :",
      "choix": [
        "parallèles",
        "sécantes",
        "non coplanaires",
        "confondues"
      ],
      "bonne": 2,
      "explication": "Elles ne se coupent pas et ne sont pas parallèles, donc aucun plan ne les contient ensemble."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 13, Les plans et les droites de l''espace.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 14 : La pyramide
-- Module 12 : Solides de l'espace, 7 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 14;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La pyramide', 14, 'Module 12 : Solides de l''espace')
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
    (v_chapitre_id, 'Décrire une pyramide', 1, 'texte', 'Une **pyramide** est un solide formé d''une **base polygonale** et de **faces latérales triangulaires** ayant toutes un sommet commun, appelé le **sommet de la pyramide**.

Si la base a $n$ côtés, on compte facilement.

Faces : $n$ faces latérales, plus la base, soit $n + 1$.

Arêtes : $n$ arêtes de base, plus $n$ arêtes latérales, soit $2n$.

Sommets : $n$ sommets de base, plus le sommet de la pyramide, soit $n + 1$.

La **hauteur** $h$ de la pyramide est la distance du sommet au plan de la base. Ce n''est pas la longueur d''une arête latérale, et c''est une confusion fréquente.

La **formule d''Euler** permet de contrôler le dénombrement sur tout solide convexe :

$$S + F = A + 2$$

soit Sommets plus Faces égale Arêtes plus 2.

**Exercice corrigé**

Une pyramide a une base hexagonale. Compte ses faces, ses arêtes et ses sommets, puis vérifie la formule d''Euler.

*Correction.* Ici $n = 6$.

Faces : $6 + 1 = 7$, soit six triangles et un hexagone.

Arêtes : $2 \times 6 = 12$.

Sommets : $6 + 1 = 7$.

Vérification d''Euler :

$$S + F = 7 + 7 = 14 \qquad A + 2 = 12 + 2 = 14$$

Les deux membres sont égaux, donc le dénombrement est juste.', NULL, 12),
    (v_chapitre_id, 'Simulation : dénombrer une pyramide', 2, 'interactif', '{
  "widget": "pyramide-denombrement",
  "consigne": "Change le nombre de côtés de la base et compte à la main avant de comparer aux formules. Euler sert de contrôle."
}', NULL, 10),
    (v_chapitre_id, 'Aires et volume d''une pyramide régulière', 3, 'texte', 'Une pyramide est **régulière** lorsque sa base est un polygone régulier et que son sommet se projette au centre de la base. Les faces latérales sont alors des triangles isocèles identiques.

L''**apothème** de la pyramide est la hauteur d''une face latérale, mesurée depuis le sommet jusqu''au milieu d''une arête de base. Ne la confonds ni avec la hauteur de la pyramide, ni avec une arête latérale.

$$\mathcal{A}_{\text{lat}} = \frac{\mathcal{P}_{\text{base}} \times \text{apothème}}{2}$$

$$\mathcal{A}_{\text{tot}} = \mathcal{A}_{\text{lat}} + \mathcal{A}_{\text{base}}$$

Pour le **volume**, une formule à retenir absolument :

$$\mathcal{V} = \frac{\mathcal{A}_{\text{base}} \times h}{3}$$

Le tiers n''est pas arbitraire. Trois pyramides de même base et de même hauteur remplissent exactement un prisme de cette base et de cette hauteur. Une pyramide occupe donc le tiers du prisme qui la contient.

**Exercice corrigé**

Une pyramide régulière a une base carrée de 6 cm de côté, une hauteur de 8 cm et une apothème de 8,54 cm. Calcule son aire totale et son volume.

*Correction.* Aire de la base : $6 \times 6 = 36$ cm². Périmètre de la base : $4 \times 6 = 24$ cm.

$$\mathcal{A}_{\text{lat}} = \frac{24 \times 8{,}54}{2} = \frac{204{,}96}{2} = 102{,}48 \text{ cm}^2$$

$$\mathcal{A}_{\text{tot}} = 102{,}48 + 36 = 138{,}48 \text{ cm}^2$$

Pour le volume :

$$\mathcal{V} = \frac{36 \times 8}{3} = \frac{288}{3} = 96 \text{ cm}^3$$

Contrôle de bon sens : le prisme de même base et de même hauteur ferait $36 \times 8 = 288$ cm³, et notre pyramide en fait bien le tiers.', NULL, 12),
    (v_chapitre_id, 'Simulation : la pyramide, tiers du prisme', 4, 'interactif', '{
  "widget": "volume-pyramide-tiers",
  "consigne": "Verse trois pyramides dans un prisme de même base et de même hauteur. Le prisme se remplit exactement."
}', NULL, 10),
    (v_chapitre_id, 'Le patron d''une pyramide régulière à base carrée', 5, 'texte', 'Le patron se compose du **carré de base** et de **quatre triangles isocèles** identiques, rabattus sur les côtés du carré.

Chaque triangle a pour base un côté du carré, et pour hauteur l''**apothème** de la pyramide.

Pour le construire, il faut donc connaître deux longueurs : le côté $c$ du carré, et l''apothème $a$.

Si l''énoncé ne donne que la hauteur $h$ de la pyramide, on calcule l''apothème par Pythagore. Le triangle formé par la hauteur, la demi-arête de base et l''apothème est rectangle :

$$a^2 = h^2 + \left(\frac{c}{2}\right)^2$$

C''est l''étape que beaucoup d''élèves oublient, et sans elle le patron ne se referme pas.

**Exercice corrigé**

Une pyramide régulière à base carrée a un côté de base de 6 cm et une hauteur de 8 cm. Calcule l''apothème nécessaire pour tracer le patron.

*Correction.* La demi-arête de base vaut $6 \div 2 = 3$ cm.

Le triangle rectangle est formé par la hauteur de 8 cm et cette demi-arête de 3 cm.

$$a^2 = 8^2 + 3^2 = 64 + 9 = 73$$

$$a = \sqrt{73} \approx 8{,}54 \text{ cm}$$

**L''apothème mesure environ 8,54 cm.** C''est cette longueur qu''il faut reporter comme hauteur de chacun des quatre triangles du patron.

Remarque : l''apothème est plus grande que la hauteur de la pyramide, ce qui est normal puisqu''elle en est l''hypoténuse.', NULL, 12),
    (v_chapitre_id, 'Simulation : le patron de la pyramide', 6, 'interactif', '{
  "widget": "patron-pyramide-carree",
  "consigne": "Déplie et replie la pyramide, et calcule l''apothème par Pythagore avant de tracer les quatre triangles."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 14', 7, 'quiz', '{
  "titre": "Quiz du chapitre 14",
  "questions": [
    {
      "question": "Une pyramide à base hexagonale possède combien d''arêtes ?",
      "choix": [
        "6",
        "7",
        "12",
        "18"
      ],
      "bonne": 2,
      "explication": "2n = 12 arêtes : six à la base et six latérales."
    },
    {
      "question": "La formule d''Euler s''écrit :",
      "choix": [
        "$S + F = A + 2$",
        "$S + A = F + 2$",
        "$S = F + A$",
        "$S \\times F = A$"
      ],
      "bonne": 0,
      "explication": "Sommets plus Faces égale Arêtes plus 2, et elle sert de contrôle de dénombrement."
    },
    {
      "question": "Le volume d''une pyramide vaut :",
      "choix": [
        "aire de la base × hauteur",
        "(aire de la base × hauteur) ÷ 2",
        "(aire de la base × hauteur) ÷ 3",
        "périmètre × hauteur"
      ],
      "bonne": 2,
      "explication": "Trois pyramides de même base et de même hauteur remplissent exactement le prisme correspondant."
    },
    {
      "question": "Une pyramide de base carrée 6 cm et de hauteur 8 cm a pour volume :",
      "choix": [
        "288 cm³",
        "96 cm³",
        "144 cm³",
        "48 cm³"
      ],
      "bonne": 1,
      "explication": "(36 × 8) ÷ 3 = 96 cm³. La valeur 288 cm³ serait celle du prisme."
    },
    {
      "question": "L''apothème d''une pyramide régulière est :",
      "choix": [
        "la hauteur de la pyramide",
        "la hauteur d''une face latérale",
        "une arête latérale",
        "le côté de la base"
      ],
      "bonne": 1,
      "explication": "Elle sert à calculer l''aire latérale et à tracer le patron, et elle se calcule par Pythagore à partir de la hauteur."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 14, La pyramide.';
END $m4$;

-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 15 : Le cône de révolution
-- Module 12 : Solides de l'espace, 8 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $m4$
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

  -- La classe de 4ème : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '4ème' OR nom ILIKE '4%me' OR nom = '4e' OR nom ILIKE 'Quatri%me')
  ORDER BY (nom = '4ème') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '4ème', '4ème', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 4ème n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 4ème', 'Mathématiques — 4ème');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 4ème', 'Programme officiel de mathématiques, classe de 4ème (MINESEC, Cameroun), 4 modules, 15 chapitres, 100 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 4ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 15;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le cône de révolution', 15, 'Module 12 : Solides de l''espace')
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
    (v_chapitre_id, 'Décrire un cône de révolution', 1, 'texte', 'Un **cône de révolution** s''obtient en faisant tourner un triangle rectangle autour d''un de ses côtés de l''angle droit.

Il est défini par trois longueurs, liées entre elles.

Le **rayon** $r$ de sa base circulaire.

La **hauteur** $h$, distance du sommet $S$ au centre de la base.

La **génératrice** $g$, distance du sommet à un point du bord de la base.

Ces trois longueurs forment un triangle rectangle, d''où la relation fondamentale :

$$g^2 = r^2 + h^2$$

La génératrice est l''hypoténuse, donc toujours la plus longue des trois. Si tu trouves une génératrice plus courte que la hauteur, c''est que tu as confondu deux grandeurs.

**Exercice corrigé**

Un cône a un rayon de 6 cm et une hauteur de 8 cm. Calcule sa génératrice.

*Correction.* D''après la relation fondamentale :

$$g^2 = r^2 + h^2 = 6^2 + 8^2 = 36 + 64 = 100$$

$$g = 10 \text{ cm}$$

**La génératrice mesure 10 cm.** On retrouve le triplet $(6 ; 8 ; 10)$.

Contrôle : $g = 10$ est bien supérieur à $h = 8$ et à $r = 6$. L''hypoténuse est la plus longue, comme attendu.', NULL, 12),
    (v_chapitre_id, 'Simulation : rayon, hauteur et génératrice', 2, 'interactif', '{
  "widget": "cone-trois-longueurs",
  "consigne": "Règle deux des trois longueurs et la troisième se calcule. Le triangle rectangle reste visible dans le cône."
}', NULL, 10),
    (v_chapitre_id, 'Le patron du cône', 3, 'texte', 'Le patron d''un cône se compose de deux pièces : le **disque de base**, de rayon $r$, et un **secteur circulaire** pour la surface latérale.

Ce secteur a pour rayon la **génératrice** $g$, et non le rayon de la base. C''est l''erreur la plus courante.

Son angle au centre se calcule par :

$$\alpha = 360° \times \frac{r}{g}$$

Pourquoi ? Parce que l''arc du secteur doit, une fois enroulé, correspondre exactement au périmètre du disque de base. L''arc vaut $\dfrac{\alpha}{360} \times 2\pi g$, et le périmètre de la base vaut $2\pi r$. En égalant les deux, on trouve la formule.

Plus le cône est pointu, plus $r$ est petit devant $g$, et plus le secteur est étroit.

**Exercice corrigé**

Un cône a un rayon de 6 cm et une génératrice de 10 cm. Quel est l''angle au centre du secteur de son patron ?

*Correction.*

$$\alpha = 360° \times \frac{6}{10} = 360° \times 0{,}6 = 216°$$

**L''angle au centre mesure 216 degrés.**

Vérification : l''arc du secteur mesure $\dfrac{216}{360} \times 2 \times 3{,}14 \times 10 = 0{,}6 \times 62{,}8 = 37{,}68$ cm.

Le périmètre de la base mesure $2 \times 3{,}14 \times 6 = 37{,}68$ cm.

Les deux coïncident, donc le patron se referme exactement.', NULL, 12),
    (v_chapitre_id, 'Simulation : le patron du cône', 4, 'interactif', '{
  "widget": "patron-cone-secteur",
  "consigne": "Enroule et déroule le secteur. Vérifie que la longueur de son arc égale le périmètre du disque de base."
}', NULL, 10),
    (v_chapitre_id, 'Aires et volume du cône', 5, 'texte', 'Trois formules, et chacune a sa logique.

**L''aire latérale** est celle du secteur circulaire :

$$\mathcal{A}_{\text{lat}} = \pi \times r \times g$$

Remarque qu''elle fait intervenir $r$ **et** $g$, pas la hauteur.

**L''aire totale** ajoute le disque de base :

$$\mathcal{A}_{\text{tot}} = \pi r g + \pi r^2$$

**Le volume** suit la même logique que la pyramide, puisqu''un cône est une pyramide dont la base est un disque :

$$\mathcal{V} = \frac{\pi r^2 h}{3}$$

C''est donc le tiers du cylindre de même base et de même hauteur. Et ici c''est bien la **hauteur** qui intervient, pas la génératrice.

Un réflexe qui évite beaucoup d''erreurs : pour une aire latérale, c''est la génératrice ; pour un volume, c''est la hauteur.

**Exercice corrigé**

Un cône a un rayon de 6 cm, une hauteur de 8 cm et une génératrice de 10 cm. Calcule son aire totale et son volume.

*Correction.* Aire latérale :

$$\mathcal{A}_{\text{lat}} = 3{,}14 \times 6 \times 10 = 188{,}4 \text{ cm}^2$$

Aire de la base :

$$\pi r^2 = 3{,}14 \times 36 = 113{,}04 \text{ cm}^2$$

Aire totale : $188{,}4 + 113{,}04 = 301{,}44$ cm².

Volume :

$$\mathcal{V} = \frac{3{,}14 \times 36 \times 8}{3} = \frac{904{,}32}{3} = 301{,}44 \text{ cm}^3$$

Curiosité de cet exercice : l''aire totale et le volume donnent le même nombre, 301,44. Ce n''est qu''une coïncidence due aux valeurs choisies, et les unités diffèrent, cm² d''un côté, cm³ de l''autre.', NULL, 12),
    (v_chapitre_id, 'Simulation : le cône, tiers du cylindre', 6, 'interactif', '{
  "widget": "volume-cone-tiers",
  "consigne": "Verse trois cônes dans un cylindre de même base et de même hauteur, puis compare aire latérale et aire totale."
}', NULL, 10),
    (v_chapitre_id, 'Le cône de révolution et son patron', 7, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 230" width="400" height="230">
  <rect x="0" y="0" width="400" height="230" fill="#ffffff"/>
  <g>
    <path d="M 90 40 L 145 165 A 55 16 0 0 1 35 165 Z" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
    <ellipse cx="90" cy="165" rx="55" ry="16" fill="#bfdbfe" stroke="#2563eb" stroke-width="1.8"/>
    <line x1="90" y1="40" x2="90" y2="165" stroke="#15803d" stroke-width="1.6" stroke-dasharray="4 3"/>
    <line x1="90" y1="165" x2="145" y2="165" stroke="#b91c1c" stroke-width="1.6"/>
    <line x1="90" y1="40" x2="145" y2="165" stroke="#92400e" stroke-width="1.8"/>
    <text x="94" y="108" font-size="10" fill="#14532d">h = 8</text>
    <text x="104" y="180" font-size="10" fill="#7f1d1d">r = 6</text>
    <text x="126" y="96" font-size="10" fill="#92400e">g = 10</text>
    <text x="86" y="32" font-size="11" font-weight="700" fill="#0f172a">S</text>
  </g>
  <g>
    <path d="M 290 120 L 380 120 A 90 90 0 1 1 217 68 Z" fill="#fde68a" stroke="#92400e" stroke-width="1.8"/>
    <circle cx="290" cy="120" r="3.5" fill="#0f172a"/>
    <text x="296" y="116" font-size="9" fill="#0f172a">O</text>
    <text x="330" y="134" font-size="9" fill="#92400e">g = 10</text>
    <text x="243" y="196" font-size="10" font-weight="700" fill="#92400e">alpha = 216 degres</text>
    <ellipse cx="300" cy="212" rx="26" ry="8" fill="#bfdbfe" stroke="#2563eb" stroke-width="1.4"/>
    <text x="332" y="216" font-size="9" fill="#1e3a8a">disque de base</text>
  </g>
  <text x="200" y="20" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Le cone et son patron</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 15', 8, 'quiz', '{
  "titre": "Quiz du chapitre 15",
  "questions": [
    {
      "question": "Dans un cône, la relation entre rayon, hauteur et génératrice est :",
      "choix": [
        "$g = r + h$",
        "$g^2 = r^2 + h^2$",
        "$h^2 = r^2 + g^2$",
        "$r^2 = g^2 + h^2$"
      ],
      "bonne": 1,
      "explication": "La génératrice est l''hypoténuse du triangle rectangle formé par le rayon et la hauteur."
    },
    {
      "question": "Un cône de rayon 6 cm et de hauteur 8 cm a une génératrice de :",
      "choix": [
        "10 cm",
        "14 cm",
        "2 cm",
        "100 cm"
      ],
      "bonne": 0,
      "explication": "g² = 36 + 64 = 100, donc g = 10 cm. C''est le triplet (6 ; 8 ; 10)."
    },
    {
      "question": "L''angle au centre du secteur du patron vaut :",
      "choix": [
        "$360 \\times \\dfrac{g}{r}$",
        "$360 \\times \\dfrac{r}{g}$",
        "$180 \\times \\dfrac{r}{g}$",
        "$360 \\times \\dfrac{h}{g}$"
      ],
      "bonne": 1,
      "explication": "L''arc du secteur doit égaler le périmètre de la base, ce qui donne cette fraction du tour."
    },
    {
      "question": "L''aire latérale d''un cône vaut :",
      "choix": [
        "$\\pi r h$",
        "$\\pi r g$",
        "$\\pi r^2$",
        "$2\\pi r g$"
      ],
      "bonne": 1,
      "explication": "Pour une aire latérale, c''est la génératrice qui intervient, jamais la hauteur."
    },
    {
      "question": "Le volume d''un cône vaut :",
      "choix": [
        "$\\pi r^2 h$",
        "$\\dfrac{\\pi r^2 h}{3}$",
        "$\\dfrac{\\pi r^2 g}{3}$",
        "$\\pi r g h$"
      ],
      "bonne": 1,
      "explication": "C''est le tiers du cylindre de même base et de même hauteur, et c''est bien la hauteur qui intervient."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 15, Le cône de révolution.';
END $m4$;

