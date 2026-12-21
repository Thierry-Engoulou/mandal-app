-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 12 : Le repérage dans le plan
-- Module 11 : Configurations et transformations élémentaires du plan, 6 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 12;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le repérage dans le plan', 12, 'Module 11 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 12 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 12 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les différents repères du plan', 1, 'texte', 'Un **repère** du plan est la donnée de trois points non alignés $(O, I, J)$. Le point $O$ est l''origine, $(OI)$ porte l''axe des abscisses, $(OJ)$ l''axe des ordonnées.

Trois niveaux d''exigence, à distinguer.

Un repère **quelconque** : les axes peuvent se couper sous n''importe quel angle, et les unités peuvent différer.

Un repère **orthogonal** : les axes sont perpendiculaires, mais les unités peuvent encore différer. On a $(OI) \perp (OJ)$.

Un repère **orthonormé** : les axes sont perpendiculaires **et** les unités sont égales, soit $OI = OJ = 1$.

La distinction compte. Un graphique dont les axes n''ont pas la même unité déforme les figures : un cercle y paraît ovale. Pour tout ce qui touche aux distances et aux angles, il faut un repère orthonormé.

**Exercice corrigé**

Dans un repère, on lit $OI = 1$ cm, $OJ = 2$ cm, et les axes sont perpendiculaires. De quel type de repère s''agit-il ?

*Correction.* Les axes sont perpendiculaires, donc le repère est **orthogonal**.

Mais $OI \neq OJ$, puisque 1 cm diffère de 2 cm. Le repère n''est donc **pas orthonormé**.

Conséquence concrète : dans ce repère, un carré de côté 1 serait dessiné comme un rectangle, et on ne pourrait pas y lire correctement les distances.', NULL, 12),
    (v_chapitre_id, 'Simulation : quel type de repère ?', 2, 'interactif', '{
  "widget": "types-de-reperes",
  "consigne": "Change l''angle des axes et leurs unités, et vois le nom du repère changer. Observe ce que devient un cercle quand les unités diffèrent."
}', NULL, 10),
    (v_chapitre_id, 'Lire et placer des coordonnées', 3, 'texte', 'Dans un repère, tout point $M$ est repéré par un **couple** de coordonnées $(x ; y)$ : $x$ est son **abscisse**, lue sur l''axe horizontal, et $y$ son **ordonnée**, lue sur l''axe vertical.

En 4ème, contrairement à la 5ème, les coordonnées peuvent être **négatives** ou **décimales**. Le plan se divise alors en quatre quarts, selon les signes.

En haut à droite, $x > 0$ et $y > 0$. En haut à gauche, $x < 0$ et $y > 0$. En bas à gauche, les deux sont négatifs. En bas à droite, $x > 0$ et $y < 0$.

Deux repères utiles. Un point de l''axe des abscisses a une ordonnée nulle, donc la forme $(x ; 0)$. Un point de l''axe des ordonnées a une abscisse nulle, donc la forme $(0 ; y)$. L''origine est $(0 ; 0)$.

**Exercice corrigé**

Place les points $A(3 ; 2)$, $B(-2 ; 4)$, $C(-3 ; -1)$ et $D(4 ; 0)$, puis indique dans quel quart se trouve chacun.

*Correction.* $A(3 ; 2)$ : les deux coordonnées sont positives, donc $A$ est en haut à droite.

$B(-2 ; 4)$ : abscisse négative, ordonnée positive, donc $B$ est en haut à gauche.

$C(-3 ; -1)$ : les deux sont négatives, donc $C$ est en bas à gauche.

$D(4 ; 0)$ : l''ordonnée est nulle, donc $D$ n''est dans aucun quart : il est **sur l''axe des abscisses**, à 4 unités à droite de l''origine.

Ce dernier cas est celui qu''on oublie le plus souvent dans les copies.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre quarts du plan', 4, 'interactif', '{
  "widget": "coordonnees-plan-4",
  "consigne": "Place des points à coordonnées négatives et décimales, et repère le quart correspondant aux signes."
}', NULL, 10),
    (v_chapitre_id, 'Un repère orthonormé et quatre points', 5, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 360 300" width="360" height="300">
  <rect x="0" y="0" width="360" height="300" fill="#ffffff"/>
  <g stroke="#e2e8f0" stroke-width="1">
    <line x1="30" y1="40" x2="330" y2="40"/><line x1="30" y1="80" x2="330" y2="80"/>
    <line x1="30" y1="120" x2="330" y2="120"/><line x1="30" y1="200" x2="330" y2="200"/>
    <line x1="30" y1="240" x2="330" y2="240"/><line x1="30" y1="280" x2="330" y2="280"/>
    <line x1="70" y1="20" x2="70" y2="290"/><line x1="110" y1="20" x2="110" y2="290"/>
    <line x1="150" y1="20" x2="150" y2="290"/><line x1="230" y1="20" x2="230" y2="290"/>
    <line x1="270" y1="20" x2="270" y2="290"/><line x1="310" y1="20" x2="310" y2="290"/>
  </g>
  <line x1="25" y1="160" x2="340" y2="160" stroke="#334155" stroke-width="2"/>
  <line x1="190" y1="18" x2="190" y2="292" stroke="#334155" stroke-width="2"/>
  <text x="180" y="176" font-size="10" fill="#475569">O</text>
  <text x="332" y="153" font-size="10" fill="#475569">x</text>
  <text x="196" y="26" font-size="10" fill="#475569">y</text>
  <text x="228" y="175" font-size="9" fill="#64748b">1</text>
  <text x="268" y="175" font-size="9" fill="#64748b">2</text>
  <text x="308" y="175" font-size="9" fill="#64748b">3</text>
  <text x="146" y="175" font-size="9" fill="#64748b">-1</text>
  <text x="106" y="175" font-size="9" fill="#64748b">-2</text>
  <text x="66" y="175" font-size="9" fill="#64748b">-3</text>
  <text x="178" y="124" font-size="9" fill="#64748b">1</text>
  <text x="178" y="84" font-size="9" fill="#64748b">2</text>
  <text x="178" y="44" font-size="9" fill="#64748b">3</text>
  <text x="174" y="204" font-size="9" fill="#64748b">-1</text>
  <circle cx="310" cy="80" r="5" fill="#b91c1c"/>
  <text x="318" y="74" font-size="11" font-weight="700" fill="#7f1d1d">A(3 ; 2)</text>
  <circle cx="110" cy="40" r="5" fill="#15803d"/>
  <text x="56" y="32" font-size="11" font-weight="700" fill="#14532d">B(-2 ; 4)</text>
  <circle cx="70" cy="200" r="5" fill="#2563eb"/>
  <text x="28" y="218" font-size="11" font-weight="700" fill="#1e3a8a">C(-3 ; -1)</text>
  <circle cx="190" cy="160" r="4" fill="#0f172a"/>
  <text x="240" y="290" font-size="9" fill="#475569">repere orthonorme : axes perpendiculaires, memes unites</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 12', 6, 'quiz', '{
  "titre": "Quiz du chapitre 12",
  "questions": [
    {
      "question": "Un repère est orthonormé lorsque :",
      "choix": [
        "les axes sont perpendiculaires",
        "les axes sont perpendiculaires et OI = OJ = 1",
        "l''origine est en bas à gauche",
        "les coordonnées sont entières"
      ],
      "bonne": 1,
      "explication": "Il faut les deux conditions. Avec seulement la perpendicularité, le repère est orthogonal."
    },
    {
      "question": "Le point $(-2 ; 4)$ se situe :",
      "choix": [
        "en haut à droite",
        "en haut à gauche",
        "en bas à gauche",
        "en bas à droite"
      ],
      "bonne": 1,
      "explication": "Abscisse négative, donc à gauche. Ordonnée positive, donc en haut."
    },
    {
      "question": "Un point de l''axe des abscisses a pour coordonnées :",
      "choix": [
        "$(0 ; y)$",
        "$(x ; 0)$",
        "$(0 ; 0)$",
        "$(x ; x)$"
      ],
      "bonne": 1,
      "explication": "Son ordonnée est nulle, puisqu''il ne monte pas. C''est le cas le plus souvent oublié dans les copies."
    },
    {
      "question": "Dans un repère orthogonal non orthonormé, un cercle apparaît :",
      "choix": [
        "comme un cercle",
        "déformé, ovale",
        "comme un carré",
        "comme une droite"
      ],
      "bonne": 1,
      "explication": "Les unités différentes étirent une direction plus que l''autre, ce qui déforme la figure."
    },
    {
      "question": "Combien de points non alignés définissent un repère du plan ?",
      "choix": [
        "un",
        "deux",
        "trois",
        "quatre"
      ],
      "bonne": 2,
      "explication": "Un repère (O, I, J) est formé de trois points non alignés : l''origine et un point sur chaque axe."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 12, Le repérage dans le plan.';
END $m4$;
