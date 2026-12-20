-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 3 : Les nombres décimaux relatifs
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
