-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 4 : Le calcul littéral et les équations
-- Module 5 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions — 7 leçons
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
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 5ème', 'Programme officiel de mathématiques, classe de 5ème (MINESEC, Cameroun) — 4 modules, 16 chapitres, 100 heures.')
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
