-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde C
-- Chapitre 12 : La géométrie dans l'espace
-- Module 20 : Géométrie dans l'espace, 6 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $s2c$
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

  -- La classe de 2nde C : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '2nde C' OR nom ILIKE '2%C' OR nom ILIKE 'Seconde C%')
  ORDER BY (nom = '2nde C') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '2nde C', '2nde C', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 2nde C n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 2nde C', 'Mathématiques — 2nde C');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 2nde C', 'Programme officiel de mathématiques, classe de 2nde C (MINESEC, Cameroun), 4 modules, 12 chapitres, 150 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 2nde C : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 12;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'La géométrie dans l''espace', 12, 'Module 20 : Géométrie dans l''espace')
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
    (v_chapitre_id, 'Les axiomes d''incidence', 1, 'texte', 'La géométrie de l''espace repose sur deux axiomes, admis sans démonstration.

**Par deux points distincts passe une unique droite.**

**Par trois points non alignés passe un unique plan.**

Le mot **non alignés** est essentiel. Si les trois points sont alignés, une infinité de plans les contiennent : imagine une porte qui tourne autour de ses gonds, tous ses plans contiennent la même droite.

Deux conséquences utiles pour déterminer un plan. Un plan est aussi défini par une droite et un point hors de cette droite, ou par deux droites sécantes, ou par deux droites parallèles distinctes.

Le repérage dans l''espace est hors programme en 2nde C.

**Exercice corrigé**

Combien de plans passent par trois points alignés ? Et par une droite et un point hors de cette droite ?

*Correction.* Par trois points alignés, il passe une **infinité** de plans. L''axiome exige des points non alignés, et c''est précisément pourquoi.

Par une droite $(d)$ et un point $A$ hors de $(d)$, il passe un **unique** plan. En effet, on peut choisir deux points distincts sur $(d)$ : avec $A$, cela fait trois points non alignés, puisque $A$ n''est pas sur $(d)$. L''axiome s''applique.', NULL, 12),
    (v_chapitre_id, 'Simulation : déterminer un plan', 2, 'interactif', '{
  "widget": "axiomes-incidence-espace",
  "consigne": "Place des points et des droites dans l''espace et vois quand le plan devient unique. Aligne les trois points pour voir l''infinité."
}', NULL, 10),
    (v_chapitre_id, 'Les positions relatives dans l''espace', 3, 'texte', 'Trois tableaux à connaître, et le pavé droit permet de tout visualiser.

**Deux droites.** Elles sont **coplanaires**, et alors sécantes ou parallèles ; ou **non coplanaires**, et alors elles ne se rencontrent jamais sans être parallèles.

**Une droite et un plan.** Trois cas. La droite est **incluse** dans le plan. Elle lui est **strictement parallèle**, sans aucun point commun. Elle lui est **sécante**, en exactement un point.

**Deux plans.** Deux cas seulement. Ils sont **parallèles**, confondus ou strictement parallèles. Ou ils sont **sécants**, et leur intersection est alors une **droite**, jamais un point.

Ce dernier point est celui que les élèves ratent le plus. Deux plans qui se coupent le font toujours selon une droite entière.

**Exercice corrigé**

Dans un cube $ABCDEFGH$, précise la position relative de la droite $(AE)$ et du plan $(BCGF)$, puis celle des plans $(ABCD)$ et $(ABFE)$.

*Correction.* La droite $(AE)$ est une arête verticale de la face avant gauche. Le plan $(BCGF)$ est la face de droite.

$(AE)$ n''a aucun point commun avec cette face, et elle est parallèle aux arêtes verticales $(BF)$ et $(CG)$ qui y sont contenues. Donc $(AE)$ est **strictement parallèle** au plan $(BCGF)$.

Pour les deux plans : $(ABCD)$ est la face du bas, $(ABFE)$ une face verticale. Ils se rencontrent, donc ils sont sécants, et leur intersection est la droite $(AB)$, qui est l''arête commune.', NULL, 12),
    (v_chapitre_id, 'Simulation : positions relatives dans le cube', 4, 'interactif', '{
  "widget": "positions-relatives-cube",
  "consigne": "Choisis deux éléments du cube, arêtes ou faces, et vois leur position relative s''afficher avec la justification."
}', NULL, 10),
    (v_chapitre_id, 'Le cube et les positions relatives', 5, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260" width="400" height="260">
  <rect x="0" y="0" width="400" height="260" fill="#ffffff"/>
  <polygon points="80,200 220,200 280,150 140,150" fill="#dbeafe" fill-opacity="0.55" stroke="#2563eb" stroke-width="1.6"/>
  <polygon points="80,80 220,80 280,30 140,30" fill="#dbeafe" fill-opacity="0.35" stroke="#2563eb" stroke-width="1.6"/>
  <line x1="80" y1="200" x2="80" y2="80" stroke="#b91c1c" stroke-width="2.4"/>
  <line x1="220" y1="200" x2="220" y2="80" stroke="#334155" stroke-width="1.6"/>
  <line x1="280" y1="150" x2="280" y2="30" stroke="#334155" stroke-width="1.6"/>
  <line x1="140" y1="150" x2="140" y2="30" stroke="#334155" stroke-width="1.6" stroke-dasharray="4 3"/>
  <polygon points="220,200 280,150 280,30 220,80" fill="#bbf7d0" fill-opacity="0.45" stroke="#14532d" stroke-width="1.6"/>
  <circle cx="80" cy="200" r="3.5" fill="#0f172a"/><text x="66" y="214" font-size="11" font-weight="700" fill="#0f172a">A</text>
  <circle cx="220" cy="200" r="3.5" fill="#0f172a"/><text x="218" y="216" font-size="11" font-weight="700" fill="#0f172a">B</text>
  <circle cx="280" cy="150" r="3.5" fill="#0f172a"/><text x="286" y="156" font-size="11" font-weight="700" fill="#0f172a">C</text>
  <circle cx="140" cy="150" r="3.5" fill="#0f172a"/><text x="126" y="146" font-size="11" font-weight="700" fill="#0f172a">D</text>
  <circle cx="80" cy="80" r="3.5" fill="#0f172a"/><text x="66" y="76" font-size="11" font-weight="700" fill="#0f172a">E</text>
  <circle cx="220" cy="80" r="3.5" fill="#0f172a"/><text x="222" y="74" font-size="11" font-weight="700" fill="#0f172a">F</text>
  <circle cx="280" cy="30" r="3.5" fill="#0f172a"/><text x="286" y="28" font-size="11" font-weight="700" fill="#0f172a">G</text>
  <circle cx="140" cy="30" r="3.5" fill="#0f172a"/><text x="126" y="26" font-size="11" font-weight="700" fill="#0f172a">H</text>
  <text x="20" y="140" font-size="10" fill="#7f1d1d">(AE)</text>
  <text x="300" y="110" font-size="10" fill="#14532d">plan (BCGF)</text>
  <text x="200" y="248" font-size="10" fill="#475569" text-anchor="middle">(AE) est strictement parallele au plan (BCGF)</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 12', 6, 'quiz', '{
  "titre": "Quiz du chapitre 12",
  "questions": [
    {
      "question": "Par trois points alignés passent :",
      "choix": [
        "un seul plan",
        "aucun plan",
        "une infinité de plans",
        "exactement deux plans"
      ],
      "bonne": 2,
      "explication": "C''est pourquoi l''axiome exige que les trois points soient non alignés."
    },
    {
      "question": "L''intersection de deux plans sécants est :",
      "choix": [
        "un point",
        "une droite",
        "un plan",
        "vide"
      ],
      "bonne": 1,
      "explication": "Deux plans qui se rencontrent le font toujours selon une droite entière."
    },
    {
      "question": "Deux droites de l''espace qui ne sont ni sécantes ni parallèles sont :",
      "choix": [
        "confondues",
        "non coplanaires",
        "perpendiculaires",
        "impossibles"
      ],
      "bonne": 1,
      "explication": "Aucun plan ne les contient toutes les deux : c''est le cas propre à l''espace."
    },
    {
      "question": "Une droite et un plan peuvent être :",
      "choix": [
        "seulement sécants",
        "sécants, strictement parallèles, ou la droite incluse dans le plan",
        "toujours parallèles",
        "toujours perpendiculaires"
      ],
      "bonne": 1,
      "explication": "Trois cas, et le troisième correspond à une droite entièrement contenue dans le plan."
    },
    {
      "question": "Un plan est déterminé de façon unique par :",
      "choix": [
        "deux points",
        "une droite et un point hors de cette droite",
        "trois points alignés",
        "un seul point"
      ],
      "bonne": 1,
      "explication": "Deux points de la droite plus le point extérieur forment trois points non alignés."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 12, La géométrie dans l''espace.';
END $s2c$;
