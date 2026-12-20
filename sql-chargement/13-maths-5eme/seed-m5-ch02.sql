-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 2 : Les fractions
-- Module 5 : Relations et opérations fondamentales dans l'ensemble des nombres décimaux et des fractions — 9 leçons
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
