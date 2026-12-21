-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 15 : Le cône de révolution
-- Module 12 : Solides de l'espace, 8 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 15;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le cône de révolution', 15, 'Module 12 : Solides de l''espace')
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
    (v_chapitre_id, 'Décrire un cône de révolution', 1, 'texte', 'Un **cône de révolution** s''obtient en faisant tourner un triangle rectangle autour d''un de ses côtés de l''angle droit.

Il est défini par trois longueurs, liées entre elles.

Le **rayon** $r$ de sa base circulaire.

La **hauteur** $h$, distance du sommet $S$ au centre de la base.

La **génératrice** $g$, distance du sommet à un point du bord de la base.

Ces trois longueurs forment un triangle rectangle, d''où la relation fondamentale :

$$g^2 = r^2 + h^2$$

La génératrice est l''hypoténuse, donc toujours la plus longue des trois. Si tu trouves une génératrice plus courte que la hauteur, c''est que tu as confondu deux grandeurs.

**Exercice corrigé**

Un cône a un rayon de 6 cm et une hauteur de 8 cm. Calcule sa génératrice.

*Correction.* D''après la relation fondamentale :

$$g^2 = r^2 + h^2 = 6^2 + 8^2 = 36 + 64 = 100$$

$$g = 10 \text{ cm}$$

**La génératrice mesure 10 cm.** On retrouve le triplet $(6 ; 8 ; 10)$.

Contrôle : $g = 10$ est bien supérieur à $h = 8$ et à $r = 6$. L''hypoténuse est la plus longue, comme attendu.', NULL, 12),
    (v_chapitre_id, 'Simulation : rayon, hauteur et génératrice', 2, 'interactif', '{
  "widget": "cone-trois-longueurs",
  "consigne": "Règle deux des trois longueurs et la troisième se calcule. Le triangle rectangle reste visible dans le cône."
}', NULL, 10),
    (v_chapitre_id, 'Le patron du cône', 3, 'texte', 'Le patron d''un cône se compose de deux pièces : le **disque de base**, de rayon $r$, et un **secteur circulaire** pour la surface latérale.

Ce secteur a pour rayon la **génératrice** $g$, et non le rayon de la base. C''est l''erreur la plus courante.

Son angle au centre se calcule par :

$$\alpha = 360° \times \frac{r}{g}$$

Pourquoi ? Parce que l''arc du secteur doit, une fois enroulé, correspondre exactement au périmètre du disque de base. L''arc vaut $\dfrac{\alpha}{360} \times 2\pi g$, et le périmètre de la base vaut $2\pi r$. En égalant les deux, on trouve la formule.

Plus le cône est pointu, plus $r$ est petit devant $g$, et plus le secteur est étroit.

**Exercice corrigé**

Un cône a un rayon de 6 cm et une génératrice de 10 cm. Quel est l''angle au centre du secteur de son patron ?

*Correction.*

$$\alpha = 360° \times \frac{6}{10} = 360° \times 0{,}6 = 216°$$

**L''angle au centre mesure 216 degrés.**

Vérification : l''arc du secteur mesure $\dfrac{216}{360} \times 2 \times 3{,}14 \times 10 = 0{,}6 \times 62{,}8 = 37{,}68$ cm.

Le périmètre de la base mesure $2 \times 3{,}14 \times 6 = 37{,}68$ cm.

Les deux coïncident, donc le patron se referme exactement.', NULL, 12),
    (v_chapitre_id, 'Simulation : le patron du cône', 4, 'interactif', '{
  "widget": "patron-cone-secteur",
  "consigne": "Enroule et déroule le secteur. Vérifie que la longueur de son arc égale le périmètre du disque de base."
}', NULL, 10),
    (v_chapitre_id, 'Aires et volume du cône', 5, 'texte', 'Trois formules, et chacune a sa logique.

**L''aire latérale** est celle du secteur circulaire :

$$\mathcal{A}_{\text{lat}} = \pi \times r \times g$$

Remarque qu''elle fait intervenir $r$ **et** $g$, pas la hauteur.

**L''aire totale** ajoute le disque de base :

$$\mathcal{A}_{\text{tot}} = \pi r g + \pi r^2$$

**Le volume** suit la même logique que la pyramide, puisqu''un cône est une pyramide dont la base est un disque :

$$\mathcal{V} = \frac{\pi r^2 h}{3}$$

C''est donc le tiers du cylindre de même base et de même hauteur. Et ici c''est bien la **hauteur** qui intervient, pas la génératrice.

Un réflexe qui évite beaucoup d''erreurs : pour une aire latérale, c''est la génératrice ; pour un volume, c''est la hauteur.

**Exercice corrigé**

Un cône a un rayon de 6 cm, une hauteur de 8 cm et une génératrice de 10 cm. Calcule son aire totale et son volume.

*Correction.* Aire latérale :

$$\mathcal{A}_{\text{lat}} = 3{,}14 \times 6 \times 10 = 188{,}4 \text{ cm}^2$$

Aire de la base :

$$\pi r^2 = 3{,}14 \times 36 = 113{,}04 \text{ cm}^2$$

Aire totale : $188{,}4 + 113{,}04 = 301{,}44$ cm².

Volume :

$$\mathcal{V} = \frac{3{,}14 \times 36 \times 8}{3} = \frac{904{,}32}{3} = 301{,}44 \text{ cm}^3$$

Curiosité de cet exercice : l''aire totale et le volume donnent le même nombre, 301,44. Ce n''est qu''une coïncidence due aux valeurs choisies, et les unités diffèrent, cm² d''un côté, cm³ de l''autre.', NULL, 12),
    (v_chapitre_id, 'Simulation : le cône, tiers du cylindre', 6, 'interactif', '{
  "widget": "volume-cone-tiers",
  "consigne": "Verse trois cônes dans un cylindre de même base et de même hauteur, puis compare aire latérale et aire totale."
}', NULL, 10),
    (v_chapitre_id, 'Le cône de révolution et son patron', 7, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 230" width="400" height="230">
  <rect x="0" y="0" width="400" height="230" fill="#ffffff"/>
  <g>
    <path d="M 90 40 L 145 165 A 55 16 0 0 1 35 165 Z" fill="#dbeafe" stroke="#2563eb" stroke-width="1.8"/>
    <ellipse cx="90" cy="165" rx="55" ry="16" fill="#bfdbfe" stroke="#2563eb" stroke-width="1.8"/>
    <line x1="90" y1="40" x2="90" y2="165" stroke="#15803d" stroke-width="1.6" stroke-dasharray="4 3"/>
    <line x1="90" y1="165" x2="145" y2="165" stroke="#b91c1c" stroke-width="1.6"/>
    <line x1="90" y1="40" x2="145" y2="165" stroke="#92400e" stroke-width="1.8"/>
    <text x="94" y="108" font-size="10" fill="#14532d">h = 8</text>
    <text x="104" y="180" font-size="10" fill="#7f1d1d">r = 6</text>
    <text x="126" y="96" font-size="10" fill="#92400e">g = 10</text>
    <text x="86" y="32" font-size="11" font-weight="700" fill="#0f172a">S</text>
  </g>
  <g>
    <path d="M 290 120 L 380 120 A 90 90 0 1 1 217 68 Z" fill="#fde68a" stroke="#92400e" stroke-width="1.8"/>
    <circle cx="290" cy="120" r="3.5" fill="#0f172a"/>
    <text x="296" y="116" font-size="9" fill="#0f172a">O</text>
    <text x="330" y="134" font-size="9" fill="#92400e">g = 10</text>
    <text x="243" y="196" font-size="10" font-weight="700" fill="#92400e">alpha = 216 degres</text>
    <ellipse cx="300" cy="212" rx="26" ry="8" fill="#bfdbfe" stroke="#2563eb" stroke-width="1.4"/>
    <text x="332" y="216" font-size="9" fill="#1e3a8a">disque de base</text>
  </g>
  <text x="200" y="20" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Le cone et son patron</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 15', 8, 'quiz', '{
  "titre": "Quiz du chapitre 15",
  "questions": [
    {
      "question": "Dans un cône, la relation entre rayon, hauteur et génératrice est :",
      "choix": [
        "$g = r + h$",
        "$g^2 = r^2 + h^2$",
        "$h^2 = r^2 + g^2$",
        "$r^2 = g^2 + h^2$"
      ],
      "bonne": 1,
      "explication": "La génératrice est l''hypoténuse du triangle rectangle formé par le rayon et la hauteur."
    },
    {
      "question": "Un cône de rayon 6 cm et de hauteur 8 cm a une génératrice de :",
      "choix": [
        "10 cm",
        "14 cm",
        "2 cm",
        "100 cm"
      ],
      "bonne": 0,
      "explication": "g² = 36 + 64 = 100, donc g = 10 cm. C''est le triplet (6 ; 8 ; 10)."
    },
    {
      "question": "L''angle au centre du secteur du patron vaut :",
      "choix": [
        "$360 \\times \\dfrac{g}{r}$",
        "$360 \\times \\dfrac{r}{g}$",
        "$180 \\times \\dfrac{r}{g}$",
        "$360 \\times \\dfrac{h}{g}$"
      ],
      "bonne": 1,
      "explication": "L''arc du secteur doit égaler le périmètre de la base, ce qui donne cette fraction du tour."
    },
    {
      "question": "L''aire latérale d''un cône vaut :",
      "choix": [
        "$\\pi r h$",
        "$\\pi r g$",
        "$\\pi r^2$",
        "$2\\pi r g$"
      ],
      "bonne": 1,
      "explication": "Pour une aire latérale, c''est la génératrice qui intervient, jamais la hauteur."
    },
    {
      "question": "Le volume d''un cône vaut :",
      "choix": [
        "$\\pi r^2 h$",
        "$\\dfrac{\\pi r^2 h}{3}$",
        "$\\dfrac{\\pi r^2 g}{3}$",
        "$\\pi r g h$"
      ],
      "bonne": 1,
      "explication": "C''est le tiers du cylindre de même base et de même hauteur, et c''est bien la hauteur qui intervient."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 15, Le cône de révolution.';
END $m4$;
