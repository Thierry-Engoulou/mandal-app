-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 6 : Les statistiques
-- Module 10 : Organisation et gestion des données, 8 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 6;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les statistiques', 6, 'Module 10 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Effectifs, fréquences et mode', 1, 'texte', 'Tu connais déjà l''effectif et la fréquence. En 4ème, on exprime la fréquence **en pourcentage** :

$$f\% = \frac{\text{effectif}}{\text{effectif total}} \times 100$$

Le total des fréquences en pourcentage vaut toujours 100 %. C''est le contrôle à faire systématiquement.

Le **mode** d''une série est la modalité qui a le **plus grand effectif**. Attention à deux pièges fréquents.

Le mode est la **modalité**, pas son effectif. Si la note 7 est obtenue par 6 élèves, le mode est 7, et non 6.

Une série peut avoir **plusieurs modes**, quand deux modalités sont à égalité au sommet. On parle alors de série bimodale.

**Exercice corrigé**

Voici les notes de 20 élèves : 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1). Calcule les fréquences en pourcentage et donne le mode.

*Correction.* L''effectif total est 20.

Note 5 : $\dfrac{3}{20} \times 100 = 15$ %. Note 6 : 20 %. Note 7 : 30 %. Note 8 : 20 %. Note 9 : 10 %. Note 10 : 5 %.

Contrôle : $15 + 20 + 30 + 20 + 10 + 5 = 100$ %. Le tableau est juste.

Le plus grand effectif est 6, atteint pour la note 7. **Le mode est 7.**', NULL, 12),
    (v_chapitre_id, 'Simulation : fréquences en pourcentage et mode', 2, 'interactif', '{
  "widget": "frequences-mode",
  "consigne": "Change les effectifs et surveille le total des pourcentages. Crée une égalité au sommet pour obtenir une série bimodale."
}', NULL, 10),
    (v_chapitre_id, 'La moyenne d''une série', 3, 'texte', 'La **moyenne** d''une série statistique est la somme des produits valeur par effectif, divisée par l''effectif total :

$$\overline{x} = \frac{x_1 n_1 + x_2 n_2 + \dots + x_p n_p}{N}$$

C''est la valeur que prendrait chaque individu si on répartissait le total équitablement.

L''erreur la plus répandue est d''additionner les valeurs sans tenir compte des effectifs. Dans l''exemple des notes, faire $\dfrac{5+6+7+8+9+10}{6}$ donnerait 7,5, ce qui est faux : cela supposerait que chaque note a été obtenue par un seul élève.

Trois repères à distinguer : la moyenne tient compte de toutes les valeurs, le mode ne retient que la plus fréquente, et l''effectif total dit seulement combien d''individus ont été observés.

**Exercice corrigé**

Reprends les notes : 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1). Calcule la moyenne.

*Correction.* On calcule la somme des produits :

$$5 \times 3 = 15 \quad 6 \times 4 = 24 \quad 7 \times 6 = 42 \quad 8 \times 4 = 32 \quad 9 \times 2 = 18 \quad 10 \times 1 = 10$$

Somme : $15 + 24 + 42 + 32 + 18 + 10 = 141$.

Effectif total : $3 + 4 + 6 + 4 + 2 + 1 = 20$.

$$\overline{x} = \frac{141}{20} = 7{,}05$$

**La moyenne de la classe est 7,05 sur 10.**

Contrôle de bon sens : la moyenne doit tomber entre la plus petite et la plus grande valeur, donc entre 5 et 10. C''est le cas.', NULL, 12),
    (v_chapitre_id, 'Simulation : calculer la moyenne', 4, 'interactif', '{
  "widget": "moyenne-ponderee",
  "consigne": "Compare la moyenne pondérée et la moyenne naïve des valeurs. L''écart montre pourquoi les effectifs comptent."
}', NULL, 10),
    (v_chapitre_id, 'Lire un diagramme', 5, 'texte', 'Deux représentations sont au programme.

Le **diagramme à bâtons** convient aux caractères quantitatifs discrets, comme des notes. Chaque modalité porte un bâton dont la hauteur est proportionnelle à l''effectif.

Le **diagramme à bandes**, horizontales ou verticales, convient aussi aux caractères qualitatifs. Les bandes ont toutes la même largeur, seule la longueur varie.

Pour lire un diagramme correctement, trois réflexes.

Regarde l''échelle de l''axe vertical. Un axe qui ne part pas de zéro exagère les écarts, et c''est une façon courante de tromper le lecteur.

Vérifie ce que représente la hauteur : un effectif ou une fréquence. Les deux diagrammes se ressemblent mais ne disent pas la même chose.

Additionne les effectifs pour retrouver l''effectif total, et contrôle qu''il correspond à l''énoncé.

**Exercice corrigé**

Un diagramme à bâtons montre les moyens de transport de 50 élèves : à pied 22, moto-taxi 15, bus 9, voiture 4. Quelle est la fréquence des élèves qui viennent à pied, et quel est le mode ?

*Correction.* Fréquence des élèves à pied :

$$\frac{22}{50} \times 100 = 44\ \%$$

Le plus grand effectif est 22, pour la marche à pied. **Le mode est « à pied ».**

Remarque : le caractère est qualitatif, donc on ne peut pas calculer de moyenne. On peut parler de mode, mais pas de moyenne des moyens de transport. C''est une distinction que les correcteurs vérifient.', NULL, 12),
    (v_chapitre_id, 'Simulation : lire et construire un diagramme', 6, 'interactif', '{
  "widget": "diagramme-batons-bandes",
  "consigne": "Passe du tableau au diagramme, change l''échelle, et vois comment un axe tronqué déforme la lecture."
}', NULL, 10),
    (v_chapitre_id, 'Diagramme à bâtons des notes de la classe', 7, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <line x1="55" y1="195" x2="375" y2="195" stroke="#334155" stroke-width="2"/>
  <line x1="55" y1="195" x2="55" y2="30" stroke="#334155" stroke-width="2"/>
  <text x="40" y="200" font-size="10" fill="#475569">0</text>
  <line x1="51" y1="168" x2="55" y2="168" stroke="#334155" stroke-width="1"/>
  <text x="40" y="172" font-size="10" fill="#475569">1</text>
  <line x1="51" y1="114" x2="55" y2="114" stroke="#334155" stroke-width="1"/>
  <text x="40" y="118" font-size="10" fill="#475569">3</text>
  <line x1="51" y1="60" x2="55" y2="60" stroke="#334155" stroke-width="1"/>
  <text x="40" y="64" font-size="10" fill="#475569">5</text>
  <rect x="85" y="114" width="26" height="81" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="135" y="87" width="26" height="108" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="185" y="33" width="26" height="162" fill="#fcd34d" stroke="#92400e" stroke-width="1.3"/>
  <rect x="235" y="87" width="26" height="108" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="285" y="141" width="26" height="54" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <rect x="335" y="168" width="26" height="27" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.3"/>
  <text x="98" y="210" font-size="10" fill="#0f172a" text-anchor="middle">5</text>
  <text x="148" y="210" font-size="10" fill="#0f172a" text-anchor="middle">6</text>
  <text x="198" y="210" font-size="10" fill="#92400e" text-anchor="middle" font-weight="700">7</text>
  <text x="248" y="210" font-size="10" fill="#0f172a" text-anchor="middle">8</text>
  <text x="298" y="210" font-size="10" fill="#0f172a" text-anchor="middle">9</text>
  <text x="348" y="210" font-size="10" fill="#0f172a" text-anchor="middle">10</text>
  <text x="215" y="228" font-size="10" fill="#475569" text-anchor="middle">notes sur 10</text>
  <text x="198" y="27" font-size="10" fill="#92400e" text-anchor="middle" font-weight="700">mode</text>
  <text x="215" y="18" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Effectifs des 20 eleves</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 6', 8, 'quiz', '{
  "titre": "Quiz du chapitre 6",
  "questions": [
    {
      "question": "La fréquence en pourcentage se calcule par :",
      "choix": [
        "effectif ÷ 100",
        "(effectif ÷ effectif total) × 100",
        "effectif total ÷ effectif",
        "effectif × 100"
      ],
      "bonne": 1,
      "explication": "On rapporte l''effectif au total, puis on multiplie par 100. La somme doit retomber sur 100 %."
    },
    {
      "question": "La note 7 est obtenue par 6 élèves, et c''est le plus grand effectif. Le mode est :",
      "choix": [
        "6",
        "7",
        "20",
        "7,05"
      ],
      "bonne": 1,
      "explication": "Le mode est la modalité, donc la note 7, et non son effectif qui vaut 6."
    },
    {
      "question": "Avec les notes 5 (3 élèves), 6 (4), 7 (6), 8 (4), 9 (2), 10 (1), la moyenne vaut :",
      "choix": [
        "7,5",
        "7,05",
        "141",
        "20"
      ],
      "bonne": 1,
      "explication": "141 ÷ 20 = 7,05. La valeur 7,5 vient de l''oubli des effectifs, et 141 est la somme avant division."
    },
    {
      "question": "Peut-on calculer la moyenne d''un caractère qualitatif comme le moyen de transport ?",
      "choix": [
        "Oui, toujours",
        "Non, seulement le mode",
        "Oui, si les effectifs sont entiers",
        "Oui, en numérotant les modalités"
      ],
      "bonne": 1,
      "explication": "Une moyenne exige des valeurs numériques. Sur un caractère qualitatif, seul le mode a un sens."
    },
    {
      "question": "Un axe vertical qui ne part pas de zéro :",
      "choix": [
        "est interdit",
        "exagère les écarts entre les barres",
        "ne change rien",
        "divise les effectifs par deux"
      ],
      "bonne": 1,
      "explication": "C''est une façon courante de tromper le lecteur : les écarts paraissent bien plus grands qu''ils ne sont."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 6, Les statistiques.';
END $m4$;
