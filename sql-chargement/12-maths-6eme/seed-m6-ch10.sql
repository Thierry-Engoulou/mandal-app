-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 10 : Les figures symétriques par rapport à un point
-- Module 3 : Configurations et transformations élémentaires du plan — 6 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 10;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les figures symétriques par rapport à un point', 10, 'Module 3 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Le symétrique d''un point par rapport à un point', 1, 'texte', 'Une **symétrie** transforme une figure en une autre, qui lui ressemble
exactement. Il en existe deux sortes en 6ème ; voici la première.

### La définition

> **A'' est le symétrique de A par rapport à O** si et seulement si **O est le
> milieu du segment [AA'']**.

Tout tient dans cette phrase. Le point O s''appelle le **centre de symétrie**.

Et puisque O est le milieu, deux choses sont vraies à la fois :

> les points **A, O et A'' sont alignés**, dans cet ordre ;
> et **OA = OA''**.

Il faut les deux. Un point à la même distance de O, mais pas aligné, n''est pas
le symétrique.

### Une autre façon de le dire

La symétrie centrale est un **demi-tour** autour de O. Prends ta feuille,
plante une punaise en O, et fais faire un demi-tour à la feuille : chaque point
arrive exactement sur son symétrique.

C''est l''image à garder, parce qu''elle explique tout le reste.

### Le point invariant

> Le symétrique de **O par rapport à O** est **O lui-même**.

C''est le seul point qui ne bouge pas. On dit qu''il est **invariant**. Logique :
dans un demi-tour, seul le centre reste en place.

### Construire le symétrique

**À la règle graduée :**

> 1. Trace la demi-droite [AO).
> 2. Mesure OA.
> 3. Reporte cette même longueur **au-delà de O** : tu obtiens A''.

**Au compas :**

> 1. Trace la droite (AO).
> 2. Pointe en O, écartement OA, et marque le point de l''autre côté.

Le piège, dans les deux cas, est de reporter la longueur **du mauvais côté**.
A'' doit être **au-delà** de O, pas entre A et O.

### Un exemple que tu connais déjà

Dans un cercle de centre O, les deux extrémités d''un diamètre [MN] sont
symétriques par rapport à O — puisque O est, par définition, le milieu de tout
diamètre.

---

### Exercice corrigé

*1. A'' est le symétrique de A par rapport à O, et OA = 3,5 cm. Que vaut AA'' ?*
*2. Les points M, O, N sont alignés avec OM = 4 cm et ON = 4 cm. Peut-on
affirmer que N est le symétrique de M par rapport à O ?*
*3. Quel est le symétrique de O par rapport à O ?*

**Corrigé.**

**1.** O est le milieu de [AA''], donc OA = OA'' = 3,5 cm, et
AA'' = 3,5 + 3,5 = **7 cm**.

**2.** Il faut vérifier les deux conditions. L''alignement est donné. Et les deux
distances sont égales. Mais il manque une précision : **M et N doivent être de
part et d''autre de O**. S''ils étaient du même côté, ils seraient confondus.
L''énoncé disant « M, O, N alignés » dans cet ordre, O est bien entre les deux :
**oui, N est le symétrique de M par rapport à O**.

**3.** C''est **O lui-même**. C''est le seul point invariant de la symétrie
centrale — le centre du demi-tour ne bouge pas.', NULL, 12),
    (v_chapitre_id, 'La symétrie centrale : ce qui se conserve, ce qui change', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 320" width="580" height="320">
<rect width="580" height="320" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La symétrie centrale : un demi-tour autour d&apos;un point</text>

<circle cx="290" cy="150" r="4.5" fill="#b91c1c"/>
<text x="290" y="140" text-anchor="middle" font-size="11" font-weight="700" fill="#7f1d1d">O</text>

<polygon points="150,100 230,88 200,160" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
<circle cx="150" cy="100" r="3.5" fill="#2563eb"/>
<circle cx="230" cy="88" r="3.5" fill="#2563eb"/>
<circle cx="200" cy="160" r="3.5" fill="#2563eb"/>
<text x="142" y="96" font-size="10" font-weight="700" fill="#1e3a8a">A</text>
<text x="234" y="84" font-size="10" font-weight="700" fill="#1e3a8a">B</text>
<text x="192" y="174" font-size="10" font-weight="700" fill="#1e3a8a">C</text>

<polygon points="430,200 350,212 380,140" fill="#dcfce7" stroke="#15803d" stroke-width="1.8"/>
<circle cx="430" cy="200" r="3.5" fill="#15803d"/>
<circle cx="350" cy="212" r="3.5" fill="#15803d"/>
<circle cx="380" cy="140" r="3.5" fill="#15803d"/>
<text x="436" y="206" font-size="10" font-weight="700" fill="#14532d">A&apos;</text>
<text x="340" y="224" font-size="10" font-weight="700" fill="#14532d">B&apos;</text>
<text x="386" y="134" font-size="10" font-weight="700" fill="#14532d">C&apos;</text>

<line x1="150" y1="100" x2="430" y2="200" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<line x1="230" y1="88" x2="350" y2="212" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<line x1="200" y1="160" x2="380" y2="140" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>

<text x="290" y="246" text-anchor="middle" font-size="10" font-weight="700" fill="#0f172a">O est le milieu de [AA&apos;], de [BB&apos;] et de [CC&apos;]</text>

<rect x="30" y="258" width="250" height="56" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.2"/>
<text x="44" y="276" font-size="10" font-weight="700" fill="#14532d">CE QUI SE CONSERVE</text>
<text x="44" y="292" font-size="9" fill="#166534">longueurs, angles, alignement, aires, périmètres</text>
<text x="44" y="306" font-size="9" fill="#166534">et la droite image est PARALLÈLE à la droite</text>

<rect x="296" y="258" width="254" height="56" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.2"/>
<text x="310" y="276" font-size="10" font-weight="700" fill="#7f1d1d">CE QUI CHANGE</text>
<text x="310" y="292" font-size="9" fill="#991b1b">le sens de parcours : la figure est retournée</text>
<text x="310" y="306" font-size="9" font-style="italic" fill="#475569">comme un demi-tour, pas comme un pliage</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : le demi-tour', 3, 'interactif', '{
  "widget": "symetrie-centrale",
  "consigne": "Une figure, un centre que tu déplaces, et un curseur qui fait tourner la figure de 0 à 180 degrés autour de ce centre. À mi-chemin tu la vois passer par des positions intermédiaires ; à 180 degrés, elle est exactement sur son symétrique. Les segments [AA''], [BB''], [CC''] s''affichent avec leur milieu marqué, et tu constates qu''ils passent tous par le centre. Un atelier de construction te fait ensuite placer les symétriques toi-même, et la simulation refuse le point posé du mauvais côté du centre — l''erreur la plus fréquente."
}', NULL, 10),
    (v_chapitre_id, 'Figures symétriques et centre de symétrie', 4, 'texte', 'Ce qui vaut pour un point vaut pour une figure entière : il suffit de
construire le symétrique de chacun de ses points.

### Construire le symétrique d''une figure

En pratique, on ne construit pas tous les points — ce serait infini. On
construit **les points importants** et on relie.

> Pour un segment [AB] : on construit A'' et B'', puis on trace [A''B''].
> Pour un triangle : on construit les trois sommets.
> Pour un cercle : on construit le symétrique du centre, et on garde le même
> rayon.

C''est possible parce que la symétrie **conserve les formes**. Voyons cela.

### Ce que la symétrie centrale conserve

> Le symétrique d''une **droite** est une **droite parallèle** à la première.
> Le symétrique d''un **segment** est un segment de **même longueur**.
> Le symétrique d''un **angle** est un angle de **même mesure**.
> Le symétrique de **trois points alignés** est fait de trois points alignés.
> Deux figures symétriques ont le même **périmètre** et la même **aire**.

En somme : tout se conserve, sauf la position.

### Ce qui change

Le **sens de parcours**. Si tu lis A, B, C dans le sens des aiguilles d''une
montre sur la figure de départ, tu liras A'', B'', C'' dans le même sens sur
l''image — contrairement à ce qui se passera avec la symétrie orthogonale du
chapitre suivant, où le sens s''inverse.

C''est la différence entre faire un demi-tour et se regarder dans un miroir.

### Le centre de symétrie d''une figure

> Une figure a un **centre de symétrie O** si son symétrique par rapport à O
> est **elle-même**.

Autrement dit, la figure retombe sur elle-même après un demi-tour.

Des exemples que tu connais :

> le **cercle** — son centre ;
> le **segment** — son milieu ;
> le **rectangle**, le **losange**, le **carré** — le point de croisement des
> diagonales ;
> le **parallélogramme** — également.

Et des figures qui n''en ont pas : le triangle, quel qu''il soit. Essaie : aucun
point ne permet à un triangle de retomber sur lui-même après un demi-tour.

### Comment chercher un centre de symétrie

Prends deux points de la figure qui se correspondent manifestement, et trace le
segment qui les joint. Le centre, s''il existe, est son milieu. Vérifie ensuite
avec une autre paire.

---

### Exercice corrigé

*1. Le symétrique d''un cercle de rayon 3 cm par rapport à un point O : quel est
son rayon ?*
*2. Un triangle a pour périmètre 15 cm. Que vaut le périmètre de son symétrique ?*
*3. Parmi ces figures, lesquelles ont un centre de symétrie : un carré, un
triangle équilatéral, un losange, un cercle ?*

**Corrigé.**

**1.** **3 cm.** La symétrie conserve les longueurs, donc le rayon ne change
pas. Seul le centre se déplace : il va en O'', symétrique du centre initial.

**2.** **15 cm.** Le périmètre est une somme de longueurs, et toutes les
longueurs sont conservées. L''aire aussi serait inchangée.

**3.** *Le carré* — oui, le croisement de ses diagonales.
*Le triangle équilatéral* — **non**. Il a bien trois axes de symétrie, dont nous
parlerons au chapitre suivant, mais aucun centre : après un demi-tour, la
pointe se retrouverait en bas.
*Le losange* — oui, le croisement des diagonales.
*Le cercle* — oui, son centre. Et c''est même la figure la plus symétrique qui
soit : elle a un centre et une infinité d''axes.', NULL, 12),
    (v_chapitre_id, 'Simulation : chercher le centre', 5, 'interactif', '{
  "widget": "centre-de-symetrie",
  "consigne": "Une galerie de figures — carré, losange, triangle équilatéral, hexagone, lettre S, parallélogramme — et un point que tu promènes. À chaque position, la simulation calcule le symétrique de la figure et le superpose en transparence : quand les deux coïncident exactement, un voyant s''allume. Tu cherches le centre par tâtonnement, puis la simulation te montre la méthode rapide — joindre deux points qui se correspondent et prendre le milieu. Certaines figures n''ont pas de centre, et tu peux chercher longtemps : c''est voulu."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 10', 6, 'quiz', '{
  "titre": "Quiz du chapitre 10",
  "questions": [
    {
      "question": "A'' est le symétrique de A par rapport à O. Que peut-on dire de O ?",
      "choix": [
        "O est à égale distance de A et A'' seulement",
        "O est le milieu de [AA'']",
        "O est sur la médiatrice de [AA'']",
        "O est confondu avec A"
      ],
      "bonne": 1,
      "explication": "Toute la définition tient là : A, O, A'' alignés ET OA = OA''. Il faut les deux conditions, et c''est exactement ce que dit « milieu »."
    },
    {
      "question": "Quel point ne bouge pas dans une symétrie centrale de centre O ?",
      "choix": [
        "Aucun",
        "Le point O lui-même",
        "Tous les points de la figure",
        "Les sommets"
      ],
      "bonne": 1,
      "explication": "On dit qu''il est invariant. C''est logique : dans un demi-tour, seul le centre reste en place."
    },
    {
      "question": "Le symétrique d''une droite par rapport à un point est :",
      "choix": [
        "La même droite",
        "Une droite parallèle à la première",
        "Une droite perpendiculaire",
        "Un segment"
      ],
      "bonne": 1,
      "explication": "C''est une particularité de la symétrie centrale. Toutes les autres grandeurs — longueurs, angles, aires — se conservent aussi."
    },
    {
      "question": "Un triangle de périmètre 15 cm. Quel est le périmètre de son symétrique ?",
      "choix": [
        "7,5 cm",
        "15 cm",
        "30 cm",
        "Cela dépend du centre"
      ],
      "bonne": 1,
      "explication": "La symétrie conserve toutes les longueurs, donc leur somme aussi. L''aire est également inchangée. Seule la position change."
    },
    {
      "question": "Quelle figure n''a PAS de centre de symétrie ?",
      "choix": [
        "Le carré",
        "Le triangle équilatéral",
        "Le losange",
        "Le cercle"
      ],
      "bonne": 1,
      "explication": "Il a trois axes de symétrie, mais aucun centre : après un demi-tour, sa pointe se retrouverait en bas. Aucun triangle n''a de centre de symétrie."
    },
    {
      "question": "Comment construit-on le symétrique d''un cercle ?",
      "choix": [
        "On construit le symétrique de chaque point",
        "On construit le symétrique du centre et on garde le même rayon",
        "On double le rayon",
        "C''est impossible"
      ],
      "bonne": 1,
      "explication": "Puisque les longueurs se conservent, le rayon ne change pas. On ne construit jamais tous les points d''une figure : seulement les points importants."
    },
    {
      "question": "Où se trouve le centre de symétrie d''un segment [AB] ?",
      "choix": [
        "En A",
        "En son milieu",
        "Sur sa médiatrice, n''importe où",
        "Il n''en a pas"
      ],
      "bonne": 1,
      "explication": "Après un demi-tour autour de son milieu, le segment retombe exactement sur lui-même — A prend la place de B, et réciproquement."
    },
    {
      "question": "Quelle image décrit le mieux la symétrie centrale ?",
      "choix": [
        "Un pliage",
        "Un demi-tour autour d''une punaise plantée au centre",
        "Un glissement",
        "Un agrandissement"
      ],
      "bonne": 1,
      "explication": "Le pliage, c''est la symétrie orthogonale, et elle inverse le sens de parcours. Le demi-tour, lui, le conserve : c''est toute la différence entre tourner et se regarder dans un miroir."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 10, Les figures symétriques par rapport à un point.';
END $m6$;
