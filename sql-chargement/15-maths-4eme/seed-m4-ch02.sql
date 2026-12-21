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
