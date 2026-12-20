-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 11 : Les angles
-- Module 7 : Configurations et transformations élémentaires du plan — 8 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 11;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les angles', 11, 'Module 7 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Angles complémentaires et supplémentaires', 1, 'texte', 'Deux mots à ne jamais confondre, et une astuce pour les retenir.

Deux angles sont **complémentaires** quand la somme de leurs mesures vaut **90°**.

Deux angles sont **supplémentaires** quand la somme de leurs mesures vaut **180°**.

L''astuce : dans l''alphabet, C vient avant S, et 90 vient avant 180. Complémentaire pour le plus petit, supplémentaire pour le plus grand.

Tu rencontres déjà ces notions sans le savoir. Dans un triangle rectangle, les deux angles aigus sont complémentaires. Et deux angles adjacents qui forment un angle plat sont supplémentaires.

**Exercice corrigé**

Un angle mesure 37°. Quel est son complémentaire ? Son supplémentaire ?

*Correction.* Le complémentaire vaut $90° - 37° = 53°$.

Le supplémentaire vaut $180° - 37° = 143°$.

Vérification : $37 + 53 = 90$, et $37 + 143 = 180$. Les deux sont justes.

Remarque : un angle obtus n''a pas de complémentaire, puisqu''il dépasse déjà 90° à lui seul.', NULL, 12),
    (v_chapitre_id, 'Simulation : complémentaire ou supplémentaire', 2, 'interactif', '{
  "widget": "complementaire-supplementaire",
  "consigne": "Règle un angle et observe son complémentaire et son supplémentaire se calculer. Repère à partir de quelle mesure le complémentaire disparaît."
}', NULL, 10),
    (v_chapitre_id, 'Les angles opposés par le sommet', 3, 'texte', 'Quand deux droites se coupent, elles forment quatre angles.

Deux angles sont **opposés par le sommet** lorsqu''ils ont le même sommet et que leurs côtés sont dans le prolongement l''un de l''autre. Ils sont alors « en face » l''un de l''autre.

**Propriété : deux angles opposés par le sommet ont la même mesure.**

La démonstration tient en deux lignes. Les angles $\widehat{1}$ et $\widehat{2}$ sont adjacents et forment un angle plat, donc $\widehat{1} + \widehat{2} = 180°$. De même $\widehat{2} + \widehat{3} = 180°$. Les deux sommes étant égales, on en déduit $\widehat{1} = \widehat{3}$.

Attention à ne pas confondre avec les angles simplement adjacents, qui sont côte à côte et dont la somme vaut 180°, pas les mesures.

**Exercice corrigé**

Deux droites se coupent et forment un angle de 65°. Donne les mesures des trois autres angles.

*Correction.* L''angle opposé par le sommet à celui de 65° mesure lui aussi **65°**.

Les deux autres angles sont adjacents à celui de 65° et forment avec lui un angle plat :

$$180° - 65° = 115°$$

Ils mesurent donc **115°** chacun, et ils sont opposés par le sommet entre eux.

Contrôle : $65 + 115 + 65 + 115 = 360°$, ce qui est bien le tour complet.', NULL, 12),
    (v_chapitre_id, 'Simulation : les quatre angles de deux sécantes', 4, 'interactif', '{
  "widget": "angles-opposes-sommet",
  "consigne": "Fais pivoter l''une des deux droites. Deux couleurs apparaissent, et les angles de même couleur gardent toujours la même mesure."
}', NULL, 10),
    (v_chapitre_id, 'Deux parallèles coupées par une sécante', 5, 'texte', 'C''est la configuration la plus rentable du programme : elle sert à **calculer** des angles, mais aussi à **démontrer** que deux droites sont parallèles.

Quand deux droites sont coupées par une sécante, trois couples portent un nom.

Les angles **alternes-internes** sont entre les deux droites, de part et d''autre de la sécante.

Les angles **alternes-externes** sont à l''extérieur des deux droites, de part et d''autre de la sécante.

Les angles **correspondants** sont du même côté de la sécante, l''un à l''intérieur et l''autre à l''extérieur.

**Propriété directe.** Si les deux droites sont **parallèles**, alors les angles alternes-internes sont égaux, les alternes-externes aussi, et les correspondants aussi.

**Propriété réciproque.** Si deux de ces angles sont égaux, alors les deux droites **sont parallèles**.

C''est cette réciproque qui sert à démontrer un parallélisme sans règle ni équerre.

**Exercice corrigé**

Les droites $(d)$ et $(d'')$ sont coupées par une sécante. Un angle alterne-interne mesure 72°, l''autre mesure 72° également. Que peut-on conclure ? Et si le second mesurait 68° ?

*Correction.* Les angles alternes-internes sont égaux, donc d''après la réciproque, **$(d)$ et $(d'')$ sont parallèles**.

Si le second mesurait 68°, les angles alternes-internes seraient différents. On en conclurait que **les deux droites ne sont pas parallèles** : elles finiront par se couper, même loin de la figure.', NULL, 12),
    (v_chapitre_id, 'Simulation : alternes-internes et correspondants', 6, 'interactif', '{
  "widget": "angles-paralleles-secante",
  "consigne": "Incline l''une des deux droites et surveille les couples d''angles. Cherche le moment exact où ils redeviennent égaux : c''est le parallélisme."
}', NULL, 10),
    (v_chapitre_id, 'Les trois couples d''angles d''une sécante', 7, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 230" width="400" height="230">
  <rect x="0" y="0" width="400" height="230" fill="#ffffff"/>
  <line x1="30" y1="75" x2="370" y2="75" stroke="#334155" stroke-width="2"/>
  <line x1="30" y1="165" x2="370" y2="165" stroke="#334155" stroke-width="2"/>
  <line x1="110" y1="20" x2="290" y2="215" stroke="#b91c1c" stroke-width="2"/>
  <text x="378" y="79" font-size="11" fill="#334155">(d)</text>
  <text x="378" y="169" font-size="11" fill="#334155">(d'')</text>
  <text x="296" y="213" font-size="11" fill="#7f1d1d">sécante</text>
  <circle cx="161" cy="75" r="3.5" fill="#0f172a"/>
  <circle cx="244" cy="165" r="3.5" fill="#0f172a"/>
  <text x="172" y="96" font-size="10" fill="#1e3a8a">a</text>
  <text x="222" y="152" font-size="10" fill="#1e3a8a">a''</text>
  <text x="128" y="66" font-size="10" fill="#14532d">b</text>
  <text x="258" y="186" font-size="10" fill="#14532d">b''</text>
  <text x="178" y="66" font-size="10" fill="#92400e">c</text>
  <text x="262" y="156" font-size="10" fill="#92400e">c''</text>
  <text x="30" y="30" font-size="10" fill="#1e3a8a">a et a'' : alternes-internes</text>
  <text x="30" y="44" font-size="10" fill="#14532d">b et b'' : alternes-externes</text>
  <text x="30" y="58" font-size="10" fill="#92400e">c et c'' : correspondants</text>
  <text x="30" y="225" font-size="9" fill="#475569">Si (d) et (d'') sont parallèles, les angles de chaque couple sont égaux.</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 11', 8, 'quiz', '{
  "titre": "Quiz du chapitre 11",
  "questions": [
    {
      "question": "Deux angles complémentaires ont une somme de :",
      "choix": [
        "90°",
        "180°",
        "360°",
        "45°"
      ],
      "bonne": 0,
      "explication": "Complémentaires : 90°. Supplémentaires : 180°. C vient avant S, comme 90 avant 180."
    },
    {
      "question": "Le supplémentaire d''un angle de 37° mesure :",
      "choix": [
        "53°",
        "143°",
        "323°",
        "37°"
      ],
      "bonne": 1,
      "explication": "180 − 37 = 143°. La valeur 53° serait son complémentaire."
    },
    {
      "question": "Deux angles opposés par le sommet :",
      "choix": [
        "sont supplémentaires",
        "ont la même mesure",
        "sont complémentaires",
        "sont toujours droits"
      ],
      "bonne": 1,
      "explication": "Ils sont égaux. Ce sont les angles adjacents, eux, dont la somme vaut 180°."
    },
    {
      "question": "Deux droites se coupent en formant un angle de 65°. Les deux angles adjacents mesurent :",
      "choix": [
        "65°",
        "25°",
        "115°",
        "295°"
      ],
      "bonne": 2,
      "explication": "180 − 65 = 115°. Les quatre angles font bien 65 + 115 + 65 + 115 = 360°."
    },
    {
      "question": "Si deux angles alternes-internes sont égaux, alors :",
      "choix": [
        "les droites sont perpendiculaires",
        "les droites sont parallèles",
        "les droites sont sécantes",
        "on ne peut rien conclure"
      ],
      "bonne": 1,
      "explication": "C''est la propriété réciproque, et c''est elle qui permet de démontrer un parallélisme sans instrument."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '8 leçons ajoutées au chapitre 11, Les angles.';
END $m5$;
