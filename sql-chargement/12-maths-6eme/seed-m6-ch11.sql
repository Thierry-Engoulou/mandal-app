-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 11 : La symétrie orthogonale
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
  WHERE programme_id = v_programme_id AND ordre = 11;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La symétrie orthogonale', 11, 'Module 3 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Le symétrique d''un point par rapport à une droite', 1, 'texte', 'Voici la seconde symétrie de l''année, et la plus familière : celle du
**miroir**.

### La définition

> **B est le symétrique de A par rapport à la droite (d)** si et seulement si
> **(d) est la médiatrice du segment [AB]**.

Tu reconnais la médiatrice du chapitre 4. Elle revient, et ce n''est pas un
hasard : la géométrie se construit par emboîtements.

Dire que (d) est la médiatrice de [AB], c''est dire deux choses :

> **(d) est perpendiculaire à (AB)** ;
> et **(d) passe par le milieu de [AB]**.

La droite (d) s''appelle l''**axe de symétrie**.

### L''image du pliage

Plie ta feuille le long de (d). Le point A vient se poser exactement sur B.
C''est pour cela qu''on parle de **symétrie axiale** ou de pliage.

Et c''est aussi l''image du miroir : (d) est le miroir, A est toi, B est ton
reflet.

### Les points invariants

> Si **M appartient à (d)**, alors le symétrique de M est **M lui-même**.

Cette fois, ce n''est pas un seul point qui ne bouge pas, mais **toute la
droite**. C''est la grande différence avec la symétrie centrale, où seul le
centre était invariant.

### Construire le symétrique

**À l''équerre et à la règle :**

> 1. Trace la perpendiculaire à (d) passant par A.
> 2. Elle coupe (d) en un point H.
> 3. Reporte la longueur AH de l''autre côté de H : tu obtiens A''.

**Au compas**, sans rien mesurer :

> 1. Pointe en un point de (d), trace un arc passant par A.
> 2. Recommence depuis un second point de (d).
> 3. Les deux arcs se recoupent de l''autre côté : c''est A''.

Cette seconde méthode marche parce que les points de (d) sont à égale distance
de A et de son symétrique — c''est la propriété de la médiatrice, encore elle.

---

### Exercice corrigé

*1. Le point M est sur la droite (d). Quel est son symétrique par rapport à
(d) ?*
*2. A'' est le symétrique de A par rapport à (d), et la perpendiculaire coupe
(d) en H avec AH = 2,5 cm. Que vaut AA'' ?*
*3. Quelle différence y a-t-il entre les points invariants de la symétrie
centrale et ceux de la symétrie orthogonale ?*

**Corrigé.**

**1.** C''est **M lui-même**. Tout point de l''axe est son propre symétrique :
dans le pliage, il reste sur la pliure.

**2.** H est le milieu de [AA''], donc HA = HA'' = 2,5 cm, et
AA'' = 2,5 + 2,5 = **5 cm**.

**3.** Dans la symétrie **centrale**, un **seul point** est invariant : le
centre. Dans la symétrie **orthogonale**, c''est **toute une droite** qui l''est :
l''axe. C''est la différence entre pivoter autour d''un clou et plier le long
d''une ligne.', NULL, 12),
    (v_chapitre_id, 'Le pliage, les deux symétries comparées, et les axes des figures', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 320" width="580" height="320">
<rect width="580" height="320" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">La symétrie orthogonale : un pliage le long d&apos;un axe</text>

<line x1="290" y1="40" x2="290" y2="210" stroke="#b91c1c" stroke-width="2"/>
<text x="298" y="52" font-size="11" font-weight="700" fill="#7f1d1d">(d)</text>

<polygon points="170,80 240,70 210,150" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
<circle cx="170" cy="80" r="3.5" fill="#2563eb"/>
<circle cx="240" cy="70" r="3.5" fill="#2563eb"/>
<circle cx="210" cy="150" r="3.5" fill="#2563eb"/>
<text x="160" y="76" font-size="10" font-weight="700" fill="#1e3a8a">A</text>
<text x="244" y="66" font-size="10" font-weight="700" fill="#1e3a8a">B</text>
<text x="202" y="164" font-size="10" font-weight="700" fill="#1e3a8a">C</text>

<polygon points="410,80 340,70 370,150" fill="#dcfce7" stroke="#15803d" stroke-width="1.8"/>
<circle cx="410" cy="80" r="3.5" fill="#15803d"/>
<circle cx="340" cy="70" r="3.5" fill="#15803d"/>
<circle cx="370" cy="150" r="3.5" fill="#15803d"/>
<text x="416" y="76" font-size="10" font-weight="700" fill="#14532d">A&apos;</text>
<text x="326" y="66" font-size="10" font-weight="700" fill="#14532d">B&apos;</text>
<text x="376" y="164" font-size="10" font-weight="700" fill="#14532d">C&apos;</text>

<line x1="170" y1="80" x2="410" y2="80" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<line x1="240" y1="70" x2="340" y2="70" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<line x1="210" y1="150" x2="370" y2="150" stroke="#94a3b8" stroke-width="0.9" stroke-dasharray="4 3"/>
<rect x="290" y="80" width="9" height="9" fill="none" stroke="#b91c1c" stroke-width="1.2"/>
<rect x="290" y="150" width="9" height="9" fill="none" stroke="#b91c1c" stroke-width="1.2"/>

<text x="290" y="196" text-anchor="middle" font-size="10" font-weight="700" fill="#0f172a">(d) est la médiatrice de [AA&apos;], de [BB&apos;] et de [CC&apos;]</text>

<rect x="30" y="224" width="250" height="88" rx="6" fill="#f0fdf4" stroke="#15803d" stroke-width="1.2"/>
<text x="44" y="242" font-size="10" font-weight="700" fill="#14532d">LES DEUX SYMÉTRIES, CÔTE À CÔTE</text>
<text x="44" y="260" font-size="9" fill="#166534">CENTRALE : demi-tour autour d&apos;un POINT</text>
<text x="44" y="274" font-size="9" fill="#166534">le sens de parcours est conservé</text>
<text x="44" y="292" font-size="9" fill="#166534">ORTHOGONALE : pliage le long d&apos;une DROITE</text>
<text x="44" y="306" font-size="9" fill="#166534">le sens de parcours est inversé</text>

<rect x="296" y="224" width="254" height="88" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.2"/>
<text x="310" y="242" font-size="10" font-weight="700" fill="#78350f">COMBIEN D&apos;AXES ?</text>
<text x="310" y="260" font-size="9" fill="#92400e">rectangle : 2   ·   losange : 2   ·   carré : 4</text>
<text x="310" y="274" font-size="9" fill="#92400e">triangle isocèle : 1   ·   équilatéral : 3</text>
<text x="310" y="288" font-size="9" fill="#92400e">cercle : une infinité</text>
<text x="310" y="304" font-size="8.5" font-style="italic" fill="#475569">Le parallélogramme quelconque, lui, n&apos;en a aucun.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : plier la feuille', 3, 'interactif', '{
  "widget": "symetrie-orthogonale-pliage",
  "consigne": "Une figure, un axe que tu inclines, et un curseur qui plie la feuille de 0 à 180 degrés : tu vois la figure se rabattre et venir se poser sur son image. Les perpendiculaires à l''axe s''affichent avec leur petit carré et leur milieu, et tu vérifies que l''axe est bien la médiatrice de chaque segment. Un volet compare les deux symétries sur la même figure, côte à côte : l''une retourne la figure comme un gant, l''autre lui fait faire un demi-tour, et la différence de sens de parcours saute aux yeux."
}', NULL, 10),
    (v_chapitre_id, 'Figures symétriques et axes de symétrie', 4, 'texte', 'Comme pour la symétrie centrale, on construit l''image d''une figure en
construisant l''image de ses points importants.

### Ce que la symétrie orthogonale conserve

> les **longueurs** — un segment devient un segment de même longueur ;
> les **mesures d''angles** ;
> l''**alignement** — trois points alignés restent alignés ;
> la **nature des figures** — un cercle devient un cercle de même rayon, un
> carré devient un carré ;
> les **aires** et les **périmètres**.

Autrement dit : la figure image est **superposable** à la figure de départ.

### Ce qui change

Le **sens de parcours** s''inverse. C''est l''effet miroir : lève la main droite
devant une glace, c''est la main gauche de ton reflet qui se lève.

Et c''est là toute la différence avec la symétrie centrale, qui conserve le sens.

Autre différence : le symétrique d''une droite par rapport à un **point** est
une droite **parallèle**. Par rapport à une **droite**, ce n''est en général pas
le cas — sauf si la droite de départ est parallèle ou perpendiculaire à l''axe.

### L''axe de symétrie d''une figure

> Une droite (d) est un **axe de symétrie** d''une figure si le symétrique de
> cette figure par rapport à (d) est **la figure elle-même**.

Autrement dit : si on plie le long de (d), les deux moitiés se superposent
exactement.

### Combien d''axes ?

C''est une question classique, et il faut savoir répondre sans hésiter.

> **rectangle** — 2 axes : les médiatrices des côtés. **Pas les diagonales**,
> contrairement à ce que tout le monde croit.
> **losange** — 2 axes : ses diagonales.
> **carré** — 4 axes : les deux médiatrices **et** les deux diagonales.
> **parallélogramme quelconque** — **aucun axe**. Il a un centre, mais pas
> d''axe.
> **triangle isocèle** — 1 axe : la médiatrice de la base.
> **triangle équilatéral** — 3 axes.
> **cercle** — une infinité : toute droite passant par le centre.

### Le piège du rectangle

Plie un rectangle le long d''une diagonale : les deux moitiés ne se superposent
pas. Essaie avec une feuille, tu verras tout de suite. Les coins ne tombent pas
l''un sur l''autre.

En revanche, dans un **carré**, les diagonales **sont** des axes — parce que les
quatre côtés sont égaux.

---

### Exercice corrigé

*1. Combien d''axes de symétrie possède un rectangle non carré ? Lesquels ?*
*2. Une figure a un centre de symétrie et deux axes. De quoi peut-il s''agir ?*
*3. Le symétrique d''un angle de 47° par rapport à une droite : combien
mesure-t-il ?*

**Corrigé.**

**1.** **Deux axes** : les médiatrices de ses côtés, c''est-à-dire les deux
droites qui le coupent en son milieu, l''une horizontalement, l''autre
verticalement.
Ses diagonales ne sont **pas** des axes : en pliant le long d''une diagonale,
les deux moitiés ne se superposent pas.

**2.** Un **rectangle** ou un **losange** : tous deux ont deux axes et un centre.
Le carré, lui, en a quatre. Le parallélogramme quelconque n''a qu''un centre.

**3.** **47°.** La symétrie orthogonale conserve les mesures d''angles. Seul le
sens de parcours s''inverse, et cela ne change rien à la mesure.', NULL, 12),
    (v_chapitre_id, 'Simulation : compter les axes', 5, 'interactif', '{
  "widget": "axes-de-symetrie",
  "consigne": "Une figure et une droite que tu fais pivoter autour d''elle. La simulation plie la figure en direct le long de ta droite et superpose les deux moitiés en transparence : un voyant s''allume quand elles coïncident exactement. Tu fais le tour et tu comptes. Le rectangle est le cas à essayer absolument — tu plies le long d''une diagonale, tu vois les coins se manquer, et tu comprends en trois secondes pourquoi ce n''est pas un axe. Dix figures, du parallélogramme sans axe au cercle qui en a une infinité."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 11', 6, 'quiz', '{
  "titre": "Quiz du chapitre 11",
  "questions": [
    {
      "question": "B est le symétrique de A par rapport à (d). Que peut-on dire de (d) ?",
      "choix": [
        "Elle passe par A",
        "C''est la médiatrice de [AB]",
        "Elle est parallèle à (AB)",
        "Elle passe par le milieu de [AB] seulement"
      ],
      "bonne": 1,
      "explication": "Donc (d) est perpendiculaire à (AB) ET passe par son milieu. C''est la médiatrice du chapitre 4 qui revient."
    },
    {
      "question": "Combien d''axes de symétrie possède un rectangle non carré ?",
      "choix": [
        "4",
        "2",
        "1",
        "Aucun"
      ],
      "bonne": 1,
      "explication": "Les deux médiatrices de ses côtés. Ses diagonales ne sont PAS des axes : plie une feuille rectangulaire le long d''une diagonale, les coins ne tombent pas l''un sur l''autre."
    },
    {
      "question": "Dans une symétrie orthogonale, quels points ne bougent pas ?",
      "choix": [
        "Aucun",
        "Tous les points de l''axe",
        "Un seul point",
        "Les sommets"
      ],
      "bonne": 1,
      "explication": "C''est la grande différence avec la symétrie centrale, où seul le centre est invariant. Ici, c''est toute une droite."
    },
    {
      "question": "Qu''est-ce qui distingue la symétrie centrale de la symétrie orthogonale ?",
      "choix": [
        "Rien",
        "La centrale conserve le sens de parcours, l''orthogonale l''inverse",
        "L''une conserve les longueurs, l''autre non",
        "L''une n''existe qu''en 6ème"
      ],
      "bonne": 1,
      "explication": "C''est la différence entre faire un demi-tour et se regarder dans un miroir : lève la main droite devant une glace, c''est la gauche de ton reflet qui se lève."
    },
    {
      "question": "Combien d''axes de symétrie a un parallélogramme quelconque ?",
      "choix": [
        "2",
        "Aucun",
        "1",
        "4"
      ],
      "bonne": 1,
      "explication": "Il a un centre de symétrie — le croisement de ses diagonales — mais aucun axe. Avoir un centre et avoir un axe sont deux choses différentes."
    },
    {
      "question": "Le symétrique d''un angle de 47° mesure :",
      "choix": [
        "43°",
        "47°",
        "133°",
        "94°"
      ],
      "bonne": 1,
      "explication": "La symétrie conserve les mesures d''angles. Seul le sens de parcours s''inverse, et cela ne change pas la mesure."
    },
    {
      "question": "Combien d''axes de symétrie possède un cercle ?",
      "choix": [
        "1",
        "Une infinité : toute droite passant par le centre",
        "4",
        "Aucun"
      ],
      "bonne": 1,
      "explication": "C''est la figure la plus symétrique qui soit : un centre de symétrie et une infinité d''axes."
    },
    {
      "question": "Comment construire le symétrique d''un point au compas, sans rien mesurer ?",
      "choix": [
        "C''est impossible",
        "Deux arcs tracés depuis deux points de l''axe se recoupent de l''autre côté",
        "On reporte la longueur au hasard",
        "On trace un cercle de centre A"
      ],
      "bonne": 1,
      "explication": "Cela marche parce que les points de l''axe sont à égale distance de A et de son symétrique : c''est la propriété de la médiatrice."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 11, La symétrie orthogonale.';
END $m6$;
