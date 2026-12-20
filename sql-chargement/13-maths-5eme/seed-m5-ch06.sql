-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 6 : Les statistiques
-- Module 6 : Organisation et gestion des données — 8 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 6;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les statistiques', 6, 'Module 6 : Organisation et gestion des données')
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
    (v_chapitre_id, 'Population, caractère et modalités', 1, 'texte', 'La statistique commence par un vocabulaire précis. Trois mots, et il ne faut pas les confondre.

La **population** est l''ensemble des individus ou des objets étudiés. Ce ne sont pas forcément des personnes : ce peut être des mangues, des villages, des devoirs. Chaque élément s''appelle un individu.

Le **caractère** est la propriété qu''on observe sur chaque individu : la taille, la note, la couleur, le moyen de transport.

Les **modalités** sont les différentes valeurs que peut prendre ce caractère. Pour le caractère « moyen de transport », les modalités pourraient être « à pied », « moto-taxi », « bus », « voiture ».

Un caractère est **quantitatif** quand ses modalités sont des nombres qu''on peut compter ou mesurer — la note, la taille. Il est **qualitatif** quand ce sont des mots — la couleur, le village d''origine.

**Exercice corrigé**

On interroge les 50 élèves d''une classe de 5ème sur leur moyen de transport pour venir au collège. Identifie la population, le caractère, sa nature et ses modalités.

*Correction.* La population est l''ensemble des 50 élèves de la classe ; chaque élève est un individu, et l''effectif total vaut $N = 50$.

Le caractère est le moyen de transport. Il est **qualitatif**, puisque ses valeurs sont des mots et non des nombres.

Les modalités sont les réponses possibles : à pied, moto-taxi, bus, voiture.', NULL, 12),
    (v_chapitre_id, 'Simulation : trier le vocabulaire statistique', 2, 'interactif', '{
  "widget": "vocabulaire-statistique",
  "consigne": "Pour chaque enquête présentée, désigne la population, le caractère et ses modalités, puis dis si le caractère est quantitatif ou qualitatif."
}', NULL, 10),
    (v_chapitre_id, 'Effectifs et tableau des effectifs', 3, 'texte', 'L''**effectif** d''une modalité est le nombre d''individus qui la présentent.

La somme de tous les effectifs est l''**effectif total**, noté $N$. C''est le nombre d''individus de la population. Ce contrôle est précieux : si ta somme ne tombe pas sur $N$, tu as fait une erreur de comptage.

On présente les résultats dans un tableau des effectifs :

| Moyen de transport | à pied | moto-taxi | bus | voiture | Total |
|---|---|---|---|---|---|
| Effectif | 22 | 15 | 9 | 4 | 50 |

Pour construire ce tableau à partir de données brutes, utilise des bâtons de comptage et groupe-les par cinq. C''est la méthode la moins fatigante et la moins risquée.

**Exercice corrigé**

Voici les notes sur 10 de 20 élèves : 7, 5, 8, 7, 6, 9, 5, 7, 8, 6, 7, 10, 6, 5, 7, 8, 9, 6, 7, 8. Construis le tableau des effectifs.

*Correction.* On compte chaque note.

| Note | 5 | 6 | 7 | 8 | 9 | 10 | Total |
|---|---|---|---|---|---|---|---|
| Effectif | 3 | 4 | 6 | 4 | 2 | 1 | 20 |

Contrôle : $3 + 4 + 6 + 4 + 2 + 1 = 20$. C''est bien l''effectif total, donc aucune note n''a été oubliée.

La note la plus fréquente est 7, avec 6 élèves.', NULL, 12),
    (v_chapitre_id, 'Simulation : construire le tableau des effectifs', 4, 'interactif', '{
  "widget": "tableau-effectifs",
  "consigne": "Dépouille une liste de relevés avec des bâtons de comptage. La simulation refuse de valider tant que la somme des effectifs ne tombe pas sur l''effectif total."
}', NULL, 10),
    (v_chapitre_id, 'Les fréquences', 5, 'texte', 'L''effectif seul ne suffit pas à comparer deux groupes de tailles différentes. Dix élèves absents sur 20, ce n''est pas la même chose que dix sur 200.

La **fréquence** d''une modalité est le quotient de son effectif par l''effectif total :

$$f = \frac{\text{effectif de la modalité}}{N}$$

C''est un nombre compris entre 0 et 1, qu''on peut écrire en fraction, en décimal ou en pourcentage.

Deux propriétés servent de contrôle. Chaque fréquence vérifie $0 \leqslant f \leqslant 1$. Et la **somme de toutes les fréquences vaut exactement 1**, soit 100 %. Si tu ne tombes pas sur 1, cherche ton erreur.

**Exercice corrigé**

Reprends le tableau des moyens de transport et calcule les fréquences, en décimal et en pourcentage.

*Correction.* L''effectif total est $N = 50$.

À pied : $22 \div 50 = 0{,}44$, soit 44 %.

Moto-taxi : $15 \div 50 = 0{,}30$, soit 30 %.

Bus : $9 \div 50 = 0{,}18$, soit 18 %.

Voiture : $4 \div 50 = 0{,}08$, soit 8 %.

Contrôle : $0{,}44 + 0{,}30 + 0{,}18 + 0{,}08 = 1$, et $44 + 30 + 18 + 8 = 100$ %. Le tableau est juste.

On peut maintenant dire que presque la moitié des élèves viennent à pied, ce qu''aucun effectif brut ne faisait voir aussi vite.', NULL, 12),
    (v_chapitre_id, 'Simulation : des effectifs aux fréquences', 6, 'interactif', '{
  "widget": "frequences-statistiques",
  "consigne": "Change les effectifs et regarde les fréquences se recalculer. La somme affichée doit toujours tomber sur 1 : c''est ton contrôle."
}', NULL, 10),
    (v_chapitre_id, 'Diagramme en bâtons des moyens de transport', 7, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240" width="400" height="240">
  <rect x="0" y="0" width="400" height="240" fill="#ffffff"/>
  <line x1="60" y1="200" x2="370" y2="200" stroke="#334155" stroke-width="2"/>
  <line x1="60" y1="200" x2="60" y2="30" stroke="#334155" stroke-width="2"/>
  <text x="30" y="205" font-size="10" fill="#475569">0</text>
  <line x1="56" y1="150" x2="60" y2="150" stroke="#334155" stroke-width="1"/>
  <text x="30" y="154" font-size="10" fill="#475569">7</text>
  <line x1="56" y1="100" x2="60" y2="100" stroke="#334155" stroke-width="1"/>
  <text x="26" y="104" font-size="10" fill="#475569">14</text>
  <line x1="56" y1="50" x2="60" y2="50" stroke="#334155" stroke-width="1"/>
  <text x="26" y="54" font-size="10" fill="#475569">21</text>
  <rect x="85" y="43" width="46" height="157" fill="#93c5fd" stroke="#1e3a8a" stroke-width="1.4"/>
  <rect x="155" y="93" width="46" height="107" fill="#86efac" stroke="#14532d" stroke-width="1.4"/>
  <rect x="225" y="136" width="46" height="64" fill="#fcd34d" stroke="#92400e" stroke-width="1.4"/>
  <rect x="295" y="171" width="46" height="29" fill="#fca5a5" stroke="#7f1d1d" stroke-width="1.4"/>
  <text x="108" y="216" font-size="9" fill="#0f172a" text-anchor="middle">à pied</text>
  <text x="178" y="216" font-size="9" fill="#0f172a" text-anchor="middle">moto-taxi</text>
  <text x="248" y="216" font-size="9" fill="#0f172a" text-anchor="middle">bus</text>
  <text x="318" y="216" font-size="9" fill="#0f172a" text-anchor="middle">voiture</text>
  <text x="108" y="37" font-size="10" fill="#1e3a8a" text-anchor="middle">22</text>
  <text x="178" y="87" font-size="10" fill="#14532d" text-anchor="middle">15</text>
  <text x="248" y="130" font-size="10" fill="#92400e" text-anchor="middle">9</text>
  <text x="318" y="165" font-size="10" fill="#7f1d1d" text-anchor="middle">4</text>
  <text x="215" y="22" font-size="11" font-weight="700" fill="#0f172a" text-anchor="middle">Effectifs des 50 élèves</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 6', 8, 'quiz', '{
  "titre": "Quiz du chapitre 6",
  "questions": [
    {
      "question": "Dans une enquête sur les notes d''une classe, qu''appelle-t-on la population ?",
      "choix": [
        "les notes",
        "les élèves de la classe",
        "les modalités",
        "la moyenne"
      ],
      "bonne": 1,
      "explication": "La population est l''ensemble des individus étudiés : les élèves. Les notes sont les modalités du caractère observé."
    },
    {
      "question": "Le caractère « moyen de transport » est :",
      "choix": [
        "quantitatif",
        "qualitatif",
        "un effectif",
        "une fréquence"
      ],
      "bonne": 1,
      "explication": "Ses modalités sont des mots et non des nombres : le caractère est qualitatif."
    },
    {
      "question": "La somme des effectifs de toutes les modalités donne :",
      "choix": [
        "1",
        "100",
        "l''effectif total N",
        "la fréquence"
      ],
      "bonne": 2,
      "explication": "C''est le contrôle de base du dépouillement : si la somme ne tombe pas sur N, un individu a été oublié ou compté deux fois."
    },
    {
      "question": "Sur 50 élèves, 22 viennent à pied. La fréquence correspondante est :",
      "choix": [
        "0,44",
        "22",
        "2,27",
        "0,22"
      ],
      "bonne": 0,
      "explication": "f = 22 ÷ 50 = 0,44, soit 44 %. La réponse 2,27 inverse le quotient."
    },
    {
      "question": "La somme de toutes les fréquences d''un tableau vaut toujours :",
      "choix": [
        "N",
        "0",
        "1",
        "la plus grande fréquence"
      ],
      "bonne": 2,
      "explication": "Elle vaut 1, c''est-à-dire 100 %. C''est la vérification à faire systématiquement."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 6, Les statistiques.';
END $m5$;
