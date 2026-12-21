-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 7 : Le dénombrement
-- Module 18 : Organisation et gestion des données, 5 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $s2a$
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

  -- La classe de 2nde A : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '2nde A' OR nom ILIKE '2%A' OR nom ILIKE 'Seconde A%')
  ORDER BY (nom = '2nde A') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '2nde A', '2nde A', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 2nde A n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 2nde A', 'Mathématiques — 2nde A');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 2nde A', 'Programme officiel de mathématiques, classe de 2nde A (MINESEC, Cameroun), 2 modules, 7 chapitres, 90 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 2nde A : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 7;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le dénombrement', 7, 'Module 18 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Le diagramme de Venn', 1, 'texte', 'Dénombrer, c''est compter sans oublier ni compter deux fois. Le **diagramme de Venn** est l''outil qui évite les doubles comptages.

On représente chaque ensemble par un ovale, et leur partie commune par le chevauchement.

La formule fondamentale est :

$$\text{Card}(A \cup B) = \text{Card}(A) + \text{Card}(B) - \text{Card}(A \cap B)$$

Pourquoi soustraire ? Parce que les éléments de l''intersection ont été comptés **deux fois**, une fois dans $A$ et une fois dans $B$. On les retire une fois pour rétablir le compte.

Méthode pratique : remplis toujours **l''intersection en premier**, puis complète chaque zone par soustraction. En partant des bords, on se trompe presque à coup sûr.

**Exercice corrigé**

Dans une classe de 50 élèves, 30 font de l''anglais, 25 de l''espagnol, et 12 font les deux. Combien n''en font aucune des deux ?

*Correction.* Calculons d''abord le nombre d''élèves qui font au moins une langue :

$$\text{Card}(A \cup E) = 30 + 25 - 12 = 43$$

Les autres n''en font aucune :

$$50 - 43 = 7$$

**Sept élèves ne font aucune des deux langues.**

Détail des zones : anglais seul, $30 - 12 = 18$. Espagnol seul, $25 - 12 = 13$. Les deux, 12. Aucune, 7.

Contrôle : $18 + 13 + 12 + 7 = 50$. Toutes les zones reconstituent l''effectif.', NULL, 12),
    (v_chapitre_id, 'Simulation : le diagramme de Venn', 2, 'interactif', '{
  "widget": "diagramme-venn",
  "consigne": "Remplis l''intersection d''abord, puis les autres zones. La simulation signale les doubles comptages."
}', NULL, 10),
    (v_chapitre_id, 'Tableaux à double entrée et arbres de choix', 3, 'texte', 'Deux autres outils complètent le dénombrement.

**Le tableau à double entrée** croise deux critères. Chaque case compte les individus qui ont à la fois la modalité de sa ligne et celle de sa colonne. Les totaux en marge servent de contrôle : chaque ligne et chaque colonne doit se recomposer.

**L''arbre de choix** sert aux expériences en plusieurs étapes, trois au maximum au programme. À chaque étape, on trace une branche par possibilité.

Le nombre total d''issues est le **produit** du nombre de possibilités à chaque étape. Si tu as 3 choix, puis 4, puis 2, le total vaut $3 \times 4 \times 2 = 24$.

**L''arbre des parties** sert à dénombrer tous les sous-ensembles d''un ensemble fini. Pour chaque élément, deux possibilités : on le prend, ou on ne le prend pas. D''où le résultat :

$$\text{un ensemble à } n \text{ éléments possède } 2^n \text{ parties}$$

N''oublie pas que l''ensemble vide et l''ensemble entier comptent parmi ces parties.

**Exercice corrigé**

Un élève compose sa tenue avec 3 chemises, 4 pantalons et 2 paires de chaussures. Combien de tenues différentes peut-il former ? Et combien de parties possède un ensemble de 5 éléments ?

*Correction.* L''arbre a trois étages. À chaque chemise correspondent 4 pantalons, et à chaque couple correspondent 2 paires de chaussures.

$$3 \times 4 \times 2 = 24$$

**Il peut former 24 tenues différentes.**

Pour les parties d''un ensemble à 5 éléments :

$$2^5 = 32$$

**Il possède 32 parties**, en comptant l''ensemble vide et l''ensemble lui-même.', NULL, 12),
    (v_chapitre_id, 'Simulation : arbre de choix et arbre des parties', 4, 'interactif', '{
  "widget": "arbres-denombrement",
  "consigne": "Construis l''arbre étage par étage et compte les issues. Vérifie que le produit des possibilités donne le même résultat."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 7', 5, 'quiz', '{
  "titre": "Quiz du chapitre 7",
  "questions": [
    {
      "question": "La formule du cardinal d''une réunion est :",
      "choix": [
        "Card(A) + Card(B)",
        "Card(A) + Card(B) − Card(A ∩ B)",
        "Card(A) × Card(B)",
        "Card(A) − Card(B)"
      ],
      "bonne": 1,
      "explication": "Les éléments de l''intersection ont été comptés deux fois, il faut les retirer une fois."
    },
    {
      "question": "Sur 50 élèves, 30 font anglais, 25 espagnol et 12 les deux. Combien n''en font aucune ?",
      "choix": [
        "7",
        "5",
        "13",
        "18"
      ],
      "bonne": 0,
      "explication": "30 + 25 − 12 = 43 font au moins une langue, donc 50 − 43 = 7 n''en font aucune."
    },
    {
      "question": "Avec 3 chemises, 4 pantalons et 2 paires de chaussures, le nombre de tenues est :",
      "choix": [
        "9",
        "24",
        "12",
        "14"
      ],
      "bonne": 1,
      "explication": "On multiplie les possibilités de chaque étape : 3 × 4 × 2 = 24."
    },
    {
      "question": "Un ensemble à 5 éléments possède combien de parties ?",
      "choix": [
        "5",
        "10",
        "25",
        "32"
      ],
      "bonne": 3,
      "explication": "2 puissance 5 = 32, en comptant l''ensemble vide et l''ensemble entier."
    },
    {
      "question": "Pour remplir un diagramme de Venn, on commence par :",
      "choix": [
        "les zones extérieures",
        "l''intersection",
        "le total",
        "peu importe"
      ],
      "bonne": 1,
      "explication": "En partant de l''intersection, chaque autre zone s''obtient par simple soustraction sans risque de double comptage."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '5 leçons ajoutées au chapitre 7, Le dénombrement.';
END $s2a$;
