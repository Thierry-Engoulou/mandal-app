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
