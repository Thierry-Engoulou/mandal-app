-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 6ème
-- Chapitre 5 : Les cercles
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
  WHERE programme_id = v_programme_id AND ordre = 5;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les cercles', 5, 'Module 3 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 5 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 5 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Le cercle : vocabulaire et construction', 1, 'texte', 'Le cercle est la figure la plus régulière de toute la géométrie, et celle qui
revient le plus souvent dans la vie : une roue, une assiette, le bord d''un
puits.

### La définition

> Le **cercle de centre O et de rayon r**, noté **C(O ; r)**, est l''ensemble
> des points du plan situés à la distance **r** du point **O**.

Relis cette phrase : tous les points du cercle sont à la **même distance** du
centre. C''est exactement ce que fait ton compas — il garde un écartement
constant pendant que la mine tourne.

### Cercle ou disque ?

Voilà une distinction qu''on néglige et qui pourtant compte.

> Le **cercle** est la **ligne** seule.
> Le **disque** est la ligne **et tout ce qu''elle entoure**.

> Le disque de centre O et de rayon r est l''ensemble des points M tels que
> **OM ≤ r**.

Si l''on te demande l''aire, c''est toujours celle du **disque** : une ligne n''a
pas d''aire.

### Le vocabulaire

> **Rayon** — le segment qui joint le centre à un point du cercle. C''est aussi
> le nombre r.
> **Corde** — un segment qui joint deux points du cercle.
> **Diamètre** — une corde qui passe par le centre. C''est la plus longue de
> toutes, et **D = 2 × r**.
> **Arc** — une portion de cercle comprise entre deux points.

Entre deux points d''un cercle il y a toujours **deux arcs** : le petit et le
grand. Quand on dit « l''arc AB », il faut préciser lequel, ou que le contexte
le dise.

### Où se trouve un point ?

Pour un point M et un cercle C(O ; r), il n''y a que trois cas :

> **OM = r** — M est **sur** le cercle.
> **OM < r** — M est **à l''intérieur**, dans le disque.
> **OM > r** — M est **à l''extérieur**.

Il suffit donc de comparer une distance à un nombre. C''est tout.

### Construire

Au compas, rien de plus simple : écartement égal au rayon, pointe sur le
centre, et on tourne.

Mais attention au piège de l''énoncé : si l''on te donne le **diamètre**, il faut
le **diviser par deux** avant d''écarter le compas. « Trace un cercle de
diamètre 8 cm » veut dire : écartement de 4 cm.

---

### Exercice corrigé

*Soit un cercle C(O ; 5 cm).*
*1. Que vaut son diamètre ?*
*2. Les points A, B et C vérifient OA = 5 cm, OB = 3 cm, OC = 7 cm. Où se
trouve chacun ?*
*3. Peut-on tracer une corde de 12 cm dans ce cercle ?*

**Corrigé.**

**1.** D = 2 × r = 2 × 5 = **10 cm**.

**2.** *OA = 5 cm = r*, donc **A est sur le cercle**.
*OB = 3 cm < 5 cm*, donc **B est à l''intérieur** du cercle.
*OC = 7 cm > 5 cm*, donc **C est à l''extérieur**.

**3.** **Non.** La plus longue corde d''un cercle est son diamètre, qui vaut ici
10 cm. Aucune corde ne peut dépasser 10 cm, donc une corde de 12 cm est
impossible.

C''est le genre de question où l''on attend que tu dises *pourquoi*, pas
seulement *non*.', NULL, 12),
    (v_chapitre_id, 'Rayon, corde, diamètre, arc — et les deux formules', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="22" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Le vocabulaire du cercle, sur une seule figure</text>

<circle cx="170" cy="168" r="100" fill="#eff6ff" stroke="#2563eb" stroke-width="2"/>
<circle cx="170" cy="168" r="3.5" fill="#0f172a"/>
<text x="176" y="166" font-size="11" font-weight="700" fill="#0f172a">O</text>

<line x1="170" y1="168" x2="240" y2="97" stroke="#15803d" stroke-width="2"/>
<circle cx="240" cy="97" r="3.5" fill="#15803d"/>
<text x="246" y="94" font-size="10" font-weight="700" fill="#14532d">A</text>
<text x="196" y="122" font-size="10" font-weight="700" fill="#14532d">r</text>

<line x1="70" y1="168" x2="270" y2="168" stroke="#b91c1c" stroke-width="2"/>
<circle cx="70" cy="168" r="3.5" fill="#b91c1c"/>
<circle cx="270" cy="168" r="3.5" fill="#b91c1c"/>
<text x="56" y="164" font-size="10" font-weight="700" fill="#7f1d1d">M</text>
<text x="276" y="164" font-size="10" font-weight="700" fill="#7f1d1d">N</text>
<text x="118" y="186" font-size="10" font-weight="700" fill="#7f1d1d">diamètre</text>

<line x1="106" y1="245" x2="246" y2="214" stroke="#ca8a04" stroke-width="2"/>
<circle cx="106" cy="245" r="3.5" fill="#ca8a04"/>
<circle cx="246" cy="214" r="3.5" fill="#ca8a04"/>
<text x="92" y="258" font-size="10" font-weight="700" fill="#78350f">C</text>
<text x="252" y="212" font-size="10" font-weight="700" fill="#78350f">D</text>
<text x="156" y="244" font-size="10" font-weight="700" fill="#78350f">corde</text>

<path d="M 240 97 A 100 100 0 0 1 270 168" fill="none" stroke="#7c3aed" stroke-width="4"/>
<text x="286" y="130" font-size="10" font-weight="700" fill="#5b21b6">arc</text>

<rect x="300" y="46" width="250" height="110" rx="6" fill="#f1f5f9" stroke="#475569" stroke-width="1.2"/>
<text x="314" y="64" font-size="10" font-weight="700" fill="#0f172a">OÙ EST LE POINT ?</text>
<text x="314" y="84" font-size="9.5" fill="#334155">OM = r  →  M est SUR le cercle</text>
<text x="314" y="102" font-size="9.5" fill="#334155">OM &lt; r  →  M est À L&apos;INTÉRIEUR (dans le disque)</text>
<text x="314" y="120" font-size="9.5" fill="#334155">OM &gt; r  →  M est À L&apos;EXTÉRIEUR</text>
<text x="314" y="142" font-size="8.5" font-style="italic" fill="#64748b">Le cercle est la ligne ; le disque est la ligne et tout ce qu&apos;elle entoure.</text>

<rect x="300" y="168" width="250" height="60" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="314" y="186" font-size="10" font-weight="700" fill="#14532d">LES DEUX FORMULES</text>
<text x="314" y="204" font-size="10" fill="#166534">Périmètre du cercle : P = 2 × π × r</text>
<text x="314" y="220" font-size="10" fill="#166534">Aire du disque : S = π × r × r</text>

<rect x="300" y="240" width="250" height="76" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="314" y="258" font-size="10" font-weight="700" fill="#78350f">NE LES ÉCHANGE PAS</text>
<text x="314" y="276" font-size="9" fill="#92400e">Le périmètre est une LONGUEUR : en cm.</text>
<text x="314" y="292" font-size="9" fill="#92400e">L&apos;aire est une SURFACE : en cm².</text>
<text x="314" y="308" font-size="8.5" font-style="italic" fill="#475569">Un résultat en cm² pour un périmètre : la réponse est fausse avant même le calcul.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Simulation : le vocabulaire du cercle', 3, 'interactif', '{
  "widget": "cercle-vocabulaire",
  "consigne": "Un cercle, un centre, et des points que tu places à la souris. La simulation affiche en direct la distance au centre et te dit si ton point est dedans, dessus ou dehors. Tu traces ensuite des segments entre tes points, et elle les nomme toute seule : rayon, corde, diamètre — en expliquant à chaque fois à quelle condition. Un volet final te fait chercher la corde la plus longue possible, et tu tombes forcément sur le diamètre."
}', NULL, 10),
    (v_chapitre_id, 'Périmètre du cercle et aire du disque', 4, 'texte', 'Deux formules, et c''est tout le calcul du chapitre. Mais il faut savoir
laquelle sert à quoi.

### Le nombre π

Si tu mesures le tour d''une roue et que tu le divises par son diamètre, tu
trouves toujours le même nombre, quelle que soit la roue. Ce nombre s''appelle
**π**, et il vaut environ **3,14**.

C''est une découverte stupéfiante quand on y pense : le rapport entre le tour
d''un cercle et sa largeur ne dépend pas de la taille du cercle.

En 6ème, on prend **π ≈ 3,14**.

### Le périmètre

> **P = 2 × π × r** ou, ce qui revient au même, **P = π × D**

Le périmètre, c''est la longueur du tour. On l''appelle aussi la
**circonférence**. Il se mesure en **cm**, **m**, **km** — une longueur.

### L''aire du disque

> **S = π × r × r**

L''aire, c''est la surface couverte. Elle se mesure en **cm²**, **m²** — une
surface.

Attention : dans la formule de l''aire, c''est le **rayon** qui est multiplié par
lui-même, jamais le diamètre. Si l''énoncé donne le diamètre, divise d''abord.

### Comment ne jamais les confondre

Regarde l''**unité de la réponse**.

> On te demande une longueur de grillage pour entourer un bassin rond ? C''est
> un **périmètre**, la réponse sera en mètres.
> On te demande combien de peinture pour le fond du bassin ? C''est une
> **aire**, la réponse sera en mètres carrés.

Et à l''inverse : si tu trouves des cm² alors qu''on demandait un tour, tu t''es
trompé de formule, avant même d''avoir vérifié le calcul.

### Les unités d''aire

Dans le tableau des aires, **chaque case contient deux chiffres**, parce qu''on
passe d''une unité à la suivante en multipliant par 100 et non par 10.

> 1 m² = 100 dm² = 10 000 cm²

Et deux unités particulières, qu''on emploie pour les terrains :

> 1 **are** (a) = 100 m²
> 1 **hectare** (ha) = 100 ares = **10 000 m²**

Un hectare, c''est un carré de 100 mètres de côté. Retiens cette image.

---

### Exercice corrigé

*Un bassin circulaire a un diamètre de 6 m. On prend π ≈ 3,14.*
*1. Quelle longueur de margelle faut-il pour en faire le tour ?*
*2. Quelle surface le bassin occupe-t-il au sol ?*
*3. Ce bassin est au milieu d''un terrain de 1 hectare. Quelle part du terrain
occupe-t-il, en pourcentage approximatif ?*

**Corrigé.**

**1.** On demande un tour : c''est le **périmètre**.
P = π × D = 3,14 × 6 = **18,84 m**.
On pouvait aussi passer par le rayon : r = 3 m, et P = 2 × 3,14 × 3 = 18,84 m.

**2.** On demande une surface : c''est l''**aire du disque**. Il faut le rayon,
donc on divise le diamètre par deux : r = 3 m.
S = π × r × r = 3,14 × 3 × 3 = 3,14 × 9 = **28,26 m²**.

L''erreur à éviter était d''écrire 3,14 × 6 × 6, en prenant le diamètre : on
aurait trouvé 113,04 m², soit quatre fois trop.

**3.** 1 hectare = 10 000 m².
28,26 ÷ 10 000 = 0,002826, soit environ **0,28 %**.
Le bassin occupe donc moins d''un tiers de pour cent du terrain — autant dire
presque rien. C''est le genre de calcul qui donne une idée des ordres de
grandeur.', NULL, 12),
    (v_chapitre_id, 'Simulation : périmètre ou aire ?', 5, 'interactif', '{
  "widget": "perimetre-aire-disque",
  "consigne": "Un disque dont tu fais varier le rayon avec un curseur. Deux compteurs suivent en direct le périmètre et l''aire, et deux dessins les montrent : le tour se déroule en un segment, la surface se remplit de petits carrés d''un centimètre. Tu vois alors ce qui surprend tout le monde — quand le rayon double, le périmètre double mais l''aire quadruple. Un atelier de problèmes te pose ensuite des questions concrètes, grillage ou peinture, et la simulation vérifie d''abord ton choix de formule, puis ton unité, puis ton calcul."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 5', 6, 'quiz', '{
  "titre": "Quiz du chapitre 5",
  "questions": [
    {
      "question": "Quelle est la différence entre un cercle et un disque ?",
      "choix": [
        "Aucune",
        "Le cercle est la ligne ; le disque est la ligne et tout ce qu''elle entoure",
        "Le disque est plus grand",
        "Le cercle a un centre, pas le disque"
      ],
      "bonne": 1,
      "explication": "C''est pour cela qu''on parle de l''aire du DISQUE et jamais de l''aire du cercle : une ligne n''a pas d''aire."
    },
    {
      "question": "Quelle est la plus longue corde d''un cercle ?",
      "choix": [
        "Le rayon",
        "Le diamètre",
        "L''arc",
        "Cela dépend du cercle"
      ],
      "bonne": 1,
      "explication": "Le diamètre est la corde qui passe par le centre, et c''est la plus longue de toutes. Dans un cercle de rayon 5 cm, aucune corde ne peut dépasser 10 cm."
    },
    {
      "question": "OM < r. Où se trouve le point M ?",
      "choix": [
        "Sur le cercle",
        "À l''intérieur, dans le disque",
        "À l''extérieur",
        "On ne peut pas savoir"
      ],
      "bonne": 1,
      "explication": "Il n''y a que trois cas, et il suffit de comparer une distance à un nombre : égal pour être dessus, plus petit pour être dedans, plus grand pour être dehors."
    },
    {
      "question": "Formule du périmètre d''un cercle de rayon r :",
      "choix": [
        "π × r × r",
        "2 × π × r",
        "π × r / 2",
        "4 × π × r"
      ],
      "bonne": 1,
      "explication": "Ou, ce qui revient au même, P = π × D. L''aire, elle, vaut π × r × r : c''est le rayon qui est multiplié par lui-même, jamais le diamètre."
    },
    {
      "question": "On te donne un diamètre de 6 m et on demande l''aire. Que fais-tu en premier ?",
      "choix": [
        "Je calcule 3,14 × 6 × 6",
        "Je divise par deux pour trouver le rayon : r = 3 m",
        "Je multiplie par deux",
        "J''utilise directement le diamètre"
      ],
      "bonne": 1,
      "explication": "La formule de l''aire demande le rayon. Prendre le diamètre donne un résultat quatre fois trop grand — 113 m² au lieu de 28 m²."
    },
    {
      "question": "Comment savoir si un problème demande un périmètre ou une aire ?",
      "choix": [
        "Au hasard",
        "Par l''unité de la réponse : des mètres pour un tour, des mètres carrés pour une surface",
        "Par la taille des nombres",
        "Par la place de π"
      ],
      "bonne": 1,
      "explication": "Du grillage pour entourer : périmètre, en mètres. De la peinture pour couvrir : aire, en mètres carrés. Trouver des cm² quand on demandait un tour, c''est s''être trompé de formule."
    },
    {
      "question": "Combien vaut un hectare ?",
      "choix": [
        "100 m²",
        "1 000 m²",
        "10 000 m²",
        "100 000 m²"
      ],
      "bonne": 1,
      "explication": "Un hectare est un carré de 100 mètres de côté : 100 × 100 = 10 000 m². Et 1 are vaut 100 m²."
    },
    {
      "question": "Que vaut environ le nombre π ?",
      "choix": [
        "3,41",
        "3,14",
        "1,34",
        "3,04"
      ],
      "bonne": 1,
      "explication": "C''est le rapport entre le tour d''un cercle et son diamètre, et il est le même pour tous les cercles du monde, quelle que soit leur taille."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 5, Les cercles.';
END $m6$;
