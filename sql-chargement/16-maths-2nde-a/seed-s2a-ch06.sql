-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 2nde A
-- Chapitre 6 : Les statistiques
-- Module 18 : Organisation et gestion des données, 6 leçons
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $s2a$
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

  -- La classe de 2nde A : elle n'existe sans doute pas encore.
  SELECT id INTO v_classe_id FROM public.classes
  WHERE etablissement_id = v_etab_id
    AND (nom = '2nde A' OR nom ILIKE '2%A' OR nom ILIKE 'Seconde A%')
  ORDER BY (nom = '2nde A') DESC
  LIMIT 1;

  IF v_classe_id IS NULL THEN
    INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
    VALUES (v_etab_id, '2nde A', '2nde A', NULL)
    RETURNING id INTO v_classe_id;
    RAISE NOTICE 'La classe de 2nde A n''existait pas : je viens de la créer.';
  END IF;

  -- Le programme. On accepte les deux orthographes, l'ancienne et la nouvelle,
  -- pour ne jamais en fabriquer un second par inadvertance.
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre IN ('Mathématiques, 2nde A', 'Mathématiques — 2nde A');

  IF v_programme_id IS NULL THEN
    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Mathématiques, 2nde A', 'Programme officiel de mathématiques, classe de 2nde A (MINESEC, Cameroun), 2 modules, 7 chapitres, 90 heures.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de mathématiques de la 2nde A : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 6;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les statistiques', 6, 'Module 18 : Organisation et gestion des données')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 6 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 6 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Effectifs, fréquences, mode et moyenne', 1, 'texte', 'Un **tableau statistique** présente, pour chaque modalité, son effectif $n_i$ et sa fréquence.

$$f_i = \frac{n_i}{N} \qquad f_i\% = \frac{n_i}{N} \times 100$$

La somme des effectifs vaut $N$, la somme des fréquences vaut 1, et la somme des pourcentages vaut 100. Trois contrôles gratuits.

Le **mode** est la modalité de plus grand effectif. C''est la modalité, pas son effectif.

La **moyenne** se calcule en tenant compte des effectifs :

$$\overline{x} = \frac{\sum n_i x_i}{N}$$

Elle n''a de sens que pour un caractère quantitatif. On ne calcule pas la moyenne d''une couleur.

**Exercice corrigé**

Dans une classe de 40 élèves, les notes sont : 8 (5 élèves), 10 (12), 12 (14), 14 (6), 16 (3). Calcule la moyenne et donne le mode.

*Correction.* Somme des produits :

$$8 \times 5 + 10 \times 12 + 12 \times 14 + 14 \times 6 + 16 \times 3 = 40 + 120 + 168 + 84 + 48 = 460$$

Effectif total : $5 + 12 + 14 + 6 + 3 = 40$. Cohérent avec l''énoncé.

$$\overline{x} = \frac{460}{40} = 11{,}5$$

**La moyenne est 11,5 sur 20.**

Le plus grand effectif est 14, pour la note 12. **Le mode est 12.**

Contrôle de bon sens : la moyenne tombe entre 8 et 16, et proche du mode. Cohérent.', NULL, 12),
    (v_chapitre_id, 'Simulation : tableau statistique complet', 2, 'interactif', '{
  "widget": "tableau-statistique-2a",
  "consigne": "Remplis les effectifs et regarde fréquences, pourcentages, mode et moyenne se calculer. Les trois contrôles s''affichent."
}', NULL, 10),
    (v_chapitre_id, 'Les diagrammes circulaires', 3, 'texte', 'Quatre représentations sont au programme : le diagramme à **bâtons**, à **bandes**, **circulaire**, **semi-circulaire**, et le **pictogramme**.

Le diagramme circulaire répartit un disque entier entre les modalités. Chaque secteur a un angle proportionnel à la fréquence :

$$\alpha = f \times 360°$$

Pour un diagramme **semi-circulaire**, le disque est remplacé par un demi-disque :

$$\alpha = f \times 180°$$

Le contrôle est immédiat : la somme des angles doit faire exactement 360°, ou 180° pour le semi-circulaire. Si tu ne tombes pas juste, une fréquence est fausse.

Un **pictogramme** remplace les barres par des dessins répétés, chacun valant un nombre fixe d''individus. Il faut toujours indiquer la valeur d''un motif, sinon le lecteur ne peut rien conclure.

**Exercice corrigé**

Sur 40 élèves, 16 préfèrent le football, 12 le handball, 8 le basket et 4 l''athlétisme. Calcule les angles du diagramme circulaire.

*Correction.* Les fréquences valent :

Football : $\dfrac{16}{40} = 0{,}4$, donc $\alpha = 0{,}4 \times 360 = 144°$.

Handball : $\dfrac{12}{40} = 0{,}3$, donc $\alpha = 108°$.

Basket : $\dfrac{8}{40} = 0{,}2$, donc $\alpha = 72°$.

Athlétisme : $\dfrac{4}{40} = 0{,}1$, donc $\alpha = 36°$.

Contrôle : $144 + 108 + 72 + 36 = 360°$. Le disque est exactement rempli.', NULL, 12),
    (v_chapitre_id, 'Simulation : construire un diagramme circulaire', 4, 'interactif', '{
  "widget": "diagramme-circulaire-2a",
  "consigne": "Change les effectifs et vois les secteurs se redécouper. La somme des angles reste bloquée sur 360 degrés."
}', NULL, 10),
    (v_chapitre_id, 'Diagramme circulaire des sports préférés', 5, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <path d="M 140 120 L 140 40 A 80 80 0 0 1 187 185 Z" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.4"/>
  <path d="M 140 120 L 187 185 A 80 80 0 0 1 62 161 Z" fill="#86efac" stroke="#14532d" stroke-width="1.4"/>
  <path d="M 140 120 L 62 161 A 80 80 0 0 1 64 70 Z" fill="#fcd34d" stroke="#92400e" stroke-width="1.4"/>
  <path d="M 140 120 L 64 70 A 80 80 0 0 1 140 40 Z" fill="#fca5a5" stroke="#7f1d1d" stroke-width="1.4"/>
  <circle cx="140" cy="120" r="3" fill="#0f172a"/>
  <rect x="250" y="55" width="14" height="14" fill="#93c5fd" stroke="#1e3a8a"/>
  <text x="272" y="67" font-size="11" fill="#0f172a">Football, 144 degres</text>
  <rect x="250" y="85" width="14" height="14" fill="#86efac" stroke="#14532d"/>
  <text x="272" y="97" font-size="11" fill="#0f172a">Handball, 108 degres</text>
  <rect x="250" y="115" width="14" height="14" fill="#fcd34d" stroke="#92400e"/>
  <text x="272" y="127" font-size="11" fill="#0f172a">Basket, 72 degres</text>
  <rect x="250" y="145" width="14" height="14" fill="#fca5a5" stroke="#7f1d1d"/>
  <text x="272" y="157" font-size="11" fill="#0f172a">Athletisme, 36 degres</text>
  <text x="250" y="186" font-size="10" fill="#475569">total : 360 degres</text>
  <text x="140" y="222" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">40 eleves interroges</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 6', 6, 'quiz', '{
  "titre": "Quiz du chapitre 6",
  "questions": [
    {
      "question": "Dans un diagramme circulaire, l''angle d''un secteur vaut :",
      "choix": [
        "fréquence × 180°",
        "fréquence × 360°",
        "effectif × 360°",
        "effectif ÷ 360"
      ],
      "bonne": 1,
      "explication": "Le disque entier représente le total, donc 360 degrés. Pour un semi-circulaire, ce serait 180 degrés."
    },
    {
      "question": "Sur 40 élèves, 16 préfèrent le football. L''angle du secteur vaut :",
      "choix": [
        "144°",
        "160°",
        "40°",
        "16°"
      ],
      "bonne": 0,
      "explication": "La fréquence vaut 0,4, et 0,4 × 360 = 144 degrés."
    },
    {
      "question": "Avec les notes 8 (5 élèves), 10 (12), 12 (14), 14 (6), 16 (3), la moyenne vaut :",
      "choix": [
        "12",
        "11,5",
        "460",
        "60"
      ],
      "bonne": 1,
      "explication": "460 ÷ 40 = 11,5. La valeur 460 est la somme des produits avant division."
    },
    {
      "question": "Dans un pictogramme, il faut toujours préciser :",
      "choix": [
        "la couleur",
        "la valeur d''un motif",
        "l''effectif total seulement",
        "le mode"
      ],
      "bonne": 1,
      "explication": "Sans la valeur d''un motif, le lecteur ne peut tirer aucune conclusion chiffrée."
    },
    {
      "question": "Le contrôle d''un diagramme circulaire est :",
      "choix": [
        "que la somme des angles fasse 360°",
        "que les secteurs soient égaux",
        "que l''effectif total soit 100",
        "qu''il y ait quatre secteurs"
      ],
      "bonne": 0,
      "explication": "Si la somme ne tombe pas sur 360 degrés, une fréquence a été mal calculée."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 6, Les statistiques.';
END $s2a$;
