-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 15 : Le repérage d'un point sur une droite
-- Module 3 : Configurations et transformations élémentaires du plan — 4 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 15;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le repérage d''un point sur une droite', 15, 'Module 3 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Repérer un point sur une droite graduée', 1, 'texte', 'Une droite graduée permet de donner à chaque point un **numéro**. C''est l''idée
la plus féconde des mathématiques : elle relie les nombres et la géométrie.

### Le repère

> Une **droite graduée** est munie d''un **repère (O ; I)** :
> **O** est l''**origine**, d''abscisse **0** ;
> **I** est le **point unité**, d''abscisse **1** ;
> la longueur **OI** est l''**unité de graduation**.

Une fois ces deux points choisis, toute la droite est graduée : on reporte
l''unité de proche en proche, à droite et à gauche.

### L''abscisse

> Tout point M de la droite est repéré par un unique nombre relatif, son
> **abscisse**. On écrit **M(a)**, ou x_M = a.

Les points à droite de O ont une abscisse positive ; ceux à gauche, une
abscisse négative.

C''est exactement la droite graduée du chapitre 9. Elle sert maintenant à
calculer.

### Le milieu : la demi-somme

> Si A(a) et B(b), alors l''abscisse du **milieu K** de [AB] vaut :
> **x_K = (a + b) / 2**

> A(−1) et B(3) : x_K = (−1 + 3) / 2 = 2 / 2 = **1**.

C''est la **moyenne** des deux abscisses, et cela se comprend : le milieu est à
mi-chemin, donc à la valeur moyenne.

Attention aux nombres négatifs : (−5 + 1) / 2 = −4 / 2 = −2, et non −3. Fais le
calcul, ne devine pas.

### La distance entre deux points

> **AB = (plus grande abscisse) − (plus petite abscisse)**

> A(−1) et B(3) : AB = 3 − (−1) = 3 + 1 = **4**.

Une distance est toujours **positive**. Si ton calcul donne un nombre négatif,
tu as soustrait à l''envers : échange les deux nombres.

Et la **distance à l''origine** d''un point M(x) est la distance à zéro de x,
c''est-à-dire x écrit sans son signe.

### Pourquoi cela compte

Tu viens de transformer un problème de géométrie — « où est le milieu ? » — en
un calcul. C''est le début de la **géométrie analytique**, qui occupera tes
années de lycée. En 5ème tu passeras à deux dimensions, avec un couple de
coordonnées.

---

### Exercice corrigé

*Sur une droite graduée : A(−4), B(2), C(7).*
*1. Calcule AB, BC et AC.*
*2. Donne l''abscisse du milieu de [AC].*
*3. Le point D a pour abscisse −1. Est-il le milieu de [AB] ?*

**Corrigé.**

**1.** AB = 2 − (−4) = 2 + 4 = **6**.
BC = 7 − 2 = **5**.
AC = 7 − (−4) = 7 + 4 = **11**.
Vérification utile : B est entre A et C, donc AB + BC doit valoir AC.
6 + 5 = 11. C''est juste.

**2.** x = (−4 + 7) / 2 = 3 / 2 = **1,5**.

**3.** Le milieu de [AB] a pour abscisse (−4 + 2) / 2 = −2 / 2 = **−1**.
Or D a précisément pour abscisse −1. Donc **oui, D est le milieu de [AB]**.', NULL, 12),
    (v_chapitre_id, 'La droite graduée : abscisse, milieu et distance', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 250" width="580" height="250">
<rect width="580" height="250" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Repérer un point : l&apos;abscisse, le milieu, la distance</text>

<line x1="40" y1="76" x2="545" y2="76" stroke="#334155" stroke-width="2"/>
<polygon points="545,76 535,72 535,80" fill="#334155"/>
<g stroke="#334155" stroke-width="1.2">
<line x1="100" y1="70" x2="100" y2="82"/><line x1="160" y1="70" x2="160" y2="82"/>
<line x1="220" y1="66" x2="220" y2="86"/><line x1="280" y1="66" x2="280" y2="86"/>
<line x1="340" y1="70" x2="340" y2="82"/><line x1="400" y1="70" x2="400" y2="82"/>
<line x1="460" y1="70" x2="460" y2="82"/>
</g>
<g font-size="10" text-anchor="middle" fill="#334155">
<text x="100" y="100">−2</text><text x="160" y="100">−1</text>
<text x="220" y="100" font-weight="700">0</text><text x="280" y="100" font-weight="700">1</text>
<text x="340" y="100">2</text><text x="400" y="100">3</text><text x="460" y="100">4</text>
</g>
<text x="220" y="114" text-anchor="middle" font-size="8" fill="#64748b">O, origine</text>
<text x="280" y="114" text-anchor="middle" font-size="8" fill="#64748b">I, unité</text>

<circle cx="160" cy="76" r="4.5" fill="#b91c1c"/>
<circle cx="400" cy="76" r="4.5" fill="#15803d"/>
<circle cx="280" cy="76" r="4.5" fill="#7c3aed"/>
<text x="160" y="58" text-anchor="middle" font-size="10" font-weight="700" fill="#7f1d1d">A(−1)</text>
<text x="400" y="58" text-anchor="middle" font-size="10" font-weight="700" fill="#14532d">B(3)</text>
<text x="280" y="42" text-anchor="middle" font-size="10" font-weight="700" fill="#5b21b6">K(1)</text>

<line x1="160" y1="132" x2="400" y2="132" stroke="#94a3b8" stroke-width="1.4"/>
<line x1="160" y1="126" x2="160" y2="138" stroke="#94a3b8" stroke-width="1.4"/>
<line x1="400" y1="126" x2="400" y2="138" stroke="#94a3b8" stroke-width="1.4"/>
<text x="280" y="150" text-anchor="middle" font-size="9.5" fill="#475569">AB = 3 − (−1) = 4</text>

<rect x="30" y="166" width="250" height="72" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="44" y="184" font-size="10" font-weight="700" fill="#1e3a8a">LE MILIEU : la demi-somme</text>
<text x="44" y="204" font-size="10" fill="#1e40af">xK = (xA + xB) / 2</text>
<text x="44" y="222" font-size="9.5" font-style="italic" fill="#334155">K = (−1 + 3) / 2 = 2 / 2 = 1</text>

<rect x="296" y="166" width="254" height="72" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="310" y="184" font-size="10" font-weight="700" fill="#78350f">LA DISTANCE : toujours positive</text>
<text x="310" y="204" font-size="10" fill="#92400e">AB = grande abscisse − petite abscisse</text>
<text x="310" y="222" font-size="9" font-style="italic" fill="#475569">Un résultat négatif signifie qu&apos;on a soustrait à l&apos;envers.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : abscisses, milieux, distances', 3, 'interactif', '{
  "widget": "reperage-droite",
  "consigne": "Une droite graduée sur laquelle tu poses des points et lis leurs abscisses. Dès que tu en as deux, la simulation calcule la distance et place le milieu, en affichant le détail du calcul — y compris la soustraction d''un négatif, qui est le point difficile. Tu peux aussi faire l''inverse : elle te donne une abscisse de milieu et un point, et tu cherches l''autre. Et si tu soustrais à l''envers, elle te montre le résultat négatif et te demande si une distance peut l''être."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 15', 4, 'quiz', '{
  "titre": "Quiz du chapitre 15",
  "questions": [
    {
      "question": "A(−1) et B(3). Quelle est l''abscisse du milieu de [AB] ?",
      "choix": [
        "2",
        "1",
        "4",
        "−2"
      ],
      "bonne": 1,
      "explication": "x = (−1 + 3) / 2 = 1. C''est la moyenne des deux abscisses, et cela se comprend : le milieu est à mi-chemin, donc à la valeur moyenne."
    },
    {
      "question": "A(−1) et B(3). Que vaut la distance AB ?",
      "choix": [
        "2",
        "4",
        "−4",
        "3"
      ],
      "bonne": 1,
      "explication": "AB = 3 − (−1) = 3 + 1 = 4. Une distance est toujours positive : un résultat négatif signifie qu''on a soustrait à l''envers."
    },
    {
      "question": "Que représente le point I dans un repère (O ; I) ?",
      "choix": [
        "L''origine",
        "Le point d''abscisse 1, qui fixe l''unité de graduation",
        "Le milieu",
        "Un point quelconque"
      ],
      "bonne": 1,
      "explication": "O a pour abscisse 0, I a pour abscisse 1, et la longueur OI sert d''unité. Une fois ces deux points choisis, toute la droite est graduée."
    },
    {
      "question": "Quelle est l''abscisse du milieu de A(−5) et B(1) ?",
      "choix": [
        "−3",
        "−2",
        "−4",
        "3"
      ],
      "bonne": 1,
      "explication": "(−5 + 1) / 2 = −4 / 2 = −2. Avec des négatifs, il faut poser le calcul : l''intuition se trompe souvent."
    },
    {
      "question": "Un point a une abscisse négative. Où se trouve-t-il ?",
      "choix": [
        "À droite de l''origine",
        "À gauche de l''origine",
        "Sur l''origine",
        "On ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "Les abscisses croissent de gauche à droite, et l''origine vaut 0. Tout ce qui est à sa gauche est donc négatif."
    },
    {
      "question": "A, B, C sont alignés dans cet ordre. Quelle égalité doit se vérifier ?",
      "choix": [
        "AB = BC",
        "AB + BC = AC",
        "AC + BC = AB",
        "AB × BC = AC"
      ],
      "bonne": 1,
      "explication": "C''est la propriété du chapitre 4, qui sert ici de vérification : si tes trois distances ne s''additionnent pas, l''une d''elles est fausse."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '4 leçons ajoutées au chapitre 15, Le repérage d''un point sur une droite.';
END $m6$;
