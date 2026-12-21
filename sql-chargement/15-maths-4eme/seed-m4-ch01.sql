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
