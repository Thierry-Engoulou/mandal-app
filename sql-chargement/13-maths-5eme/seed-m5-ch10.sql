-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 10 : Les symétries et leurs propriétés
-- Module 7 : Configurations et transformations élémentaires du plan — 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 10;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les symétries et leurs propriétés', 10, 'Module 7 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Ce que les symétries conservent', 1, 'texte', 'La symétrie centrale et la symétrie orthogonale ont une propriété commune, et c''est la plus utile : elles **conservent** presque tout.

Elles conservent les **distances** : si $A''$ et $B''$ sont les images de $A$ et $B$, alors $A''B'' = AB$.

Elles conservent les **mesures d''angles**.

Elles conservent l''**alignement** : trois points alignés ont des images alignées.

Elles conservent le **parallélisme** et l''**orthogonalité** : deux droites parallèles ont des images parallèles.

Elles conservent donc les **formes** et les **aires**. L''image d''un cercle est un cercle de même rayon, l''image d''un triangle rectangle est un triangle rectangle.

Ce qu''elles ne conservent pas, c''est la position — et, pour la symétrie orthogonale, le **sens** : la figure est retournée, comme dans un miroir.

**Exercice corrigé**

$ABC$ est un triangle rectangle en $B$ avec $AB = 3$ cm et $BC = 4$ cm. On construit son symétrique $A''B''C''$ par rapport à un point $O$. Que peut-on dire de $A''B''C''$ sans faire aucune mesure ?

*Correction.* La symétrie centrale conserve les distances, donc $A''B'' = 3$ cm et $B''C'' = 4$ cm.

Elle conserve les mesures d''angles, donc $A''B''C''$ est **rectangle en $B''$**.

Elle conserve les aires : celle de $A''B''C''$ vaut $\dfrac{3 \times 4}{2} = 6$ cm², comme celle de $ABC$.

Aucune mesure n''a été nécessaire : tout découle des propriétés de conservation. C''est exactement ce que le correcteur attend.', NULL, 12),
    (v_chapitre_id, 'Simulation : ce qui se conserve', 2, 'interactif', '{
  "widget": "symetries-conservation",
  "consigne": "Construis l''image d''une figure, puis mesure longueurs, angles et aire des deux côtés. Cherche ce qui change : il n''y a presque rien."
}', NULL, 10),
    (v_chapitre_id, 'Le tableau de correspondance', 3, 'texte', 'Quand une figure est transformée, le plus sûr est d''écrire un **tableau de correspondance** : chaque élément de la figure de départ, et son image.

| Figure de départ | $A$ | $B$ | $C$ | $[AB]$ | $(AC)$ | $\widehat{ABC}$ |
|---|---|---|---|---|---|---|
| Image | $A''$ | $B''$ | $C''$ | $[A''B'']$ | $(A''C'')$ | $\widehat{A''B''C''}$ |

Ce tableau n''est pas une formalité : c''est l''outil qui permet de **justifier** une propriété. Une rédaction d''examen ressemble à ceci.

« Par la symétrie de centre $O$, $[AB]$ a pour image $[A''B'']$. Or la symétrie centrale conserve les distances. Donc $A''B'' = AB = 5$ cm. »

Trois phrases : ce qui se correspond, la propriété utilisée, la conclusion. C''est ce triplet que le barème récompense.

**Exercice corrigé**

$ABCD$ est un parallélogramme. On note $A''$, $B''$, $C''$ et $D''$ les images de ses sommets par la symétrie de centre $O$. Démontre que $A''B''C''D''$ est aussi un parallélogramme.

*Correction.* Dressons le tableau : $(AB)$ a pour image $(A''B'')$, et $(DC)$ a pour image $(D''C'')$.

Or $ABCD$ est un parallélogramme, donc $(AB)$ et $(DC)$ sont parallèles.

Et la symétrie centrale conserve le parallélisme. Donc $(A''B'')$ et $(D''C'')$ sont parallèles.

Le même raisonnement appliqué à $(AD)$ et $(BC)$ montre que $(A''D'')$ et $(B''C'')$ sont parallèles.

Les côtés opposés de $A''B''C''D''$ sont donc parallèles deux à deux : **$A''B''C''D''$ est un parallélogramme**.', NULL, 12),
    (v_chapitre_id, 'Simulation : rédiger une justification', 4, 'interactif', '{
  "widget": "tableau-correspondance",
  "consigne": "Assemble la justification en trois morceaux : la correspondance, la propriété de conservation, la conclusion. Les morceaux mal placés sont refusés."
}', NULL, 10),
    (v_chapitre_id, 'Reconnaître axes et centres d''une configuration', 5, 'texte', 'Devant une figure, pose-toi deux questions.

**Y a-t-il un axe ?** Imagine que tu replies la feuille. Si les deux moitiés se superposent exactement, le pli est un axe de symétrie.

**Y a-t-il un centre ?** Imagine que tu fais tourner la figure d''un demi-tour autour d''un point. Si elle retombe sur elle-même, ce point est un centre de symétrie.

Les deux sont indépendants. Le parallélogramme a un centre sans axe ; le trapèze isocèle et le triangle isocèle ont un axe sans centre ; le rectangle a les deux ; le triangle quelconque n''a ni l''un ni l''autre.

Un repère rapide : si une figure a un centre de symétrie, alors chaque point a son « vis-à-vis » de l''autre côté du centre, à la même distance. Cherche les paires.

**Exercice corrigé**

Pour chacune de ces figures, dis si elle possède un axe de symétrie, un centre, les deux ou aucun : un losange, un triangle isocèle non équilatéral, un parallélogramme quelconque.

*Correction.* Le **losange** possède deux axes — ses diagonales — et un centre, leur point d''intersection. Il a donc les deux.

Le **triangle isocèle** possède un axe, la médiatrice de sa base. Mais aucun centre : un demi-tour le mettrait la pointe en bas.

Le **parallélogramme quelconque** possède un centre, l''intersection de ses diagonales, mais aucun axe. C''est le cas qui surprend le plus.', NULL, 12),
    (v_chapitre_id, 'Simulation : axe, centre, ou ni l''un ni l''autre', 6, 'interactif', '{
  "widget": "axes-centres-configuration",
  "consigne": "Pour chaque figure, essaie le pli puis le demi-tour. Parie avant de tester, et compare."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 10', 7, 'quiz', '{
  "titre": "Quiz du chapitre 10",
  "questions": [
    {
      "question": "Les symétries conservent toutes ces grandeurs, sauf :",
      "choix": [
        "les longueurs",
        "les mesures d''angles",
        "la position des points",
        "les aires"
      ],
      "bonne": 2,
      "explication": "C''est justement la position qui change : tout le reste est conservé."
    },
    {
      "question": "L''image d''un triangle rectangle par une symétrie centrale est :",
      "choix": [
        "un triangle rectangle de mêmes dimensions",
        "un triangle quelconque",
        "un triangle plus petit",
        "un triangle isocèle"
      ],
      "bonne": 0,
      "explication": "Les distances et les angles sont conservés, donc la figure image est superposable à la figure de départ."
    },
    {
      "question": "Dans une justification, après avoir dressé le tableau de correspondance, il faut :",
      "choix": [
        "mesurer la figure",
        "citer la propriété de conservation utilisée",
        "refaire le dessin",
        "calculer l''aire"
      ],
      "bonne": 1,
      "explication": "Correspondance, propriété, conclusion : c''est ce triplet que le barème récompense, et la mesure ne démontre rien."
    },
    {
      "question": "Le parallélogramme quelconque possède :",
      "choix": [
        "un centre et deux axes",
        "un centre, mais aucun axe",
        "deux axes, mais aucun centre",
        "ni centre ni axe"
      ],
      "bonne": 1,
      "explication": "Son centre est l''intersection des diagonales. Il faudrait un angle droit ou des côtés égaux pour obtenir des axes."
    },
    {
      "question": "Le triangle isocèle non équilatéral possède :",
      "choix": [
        "un axe, mais aucun centre",
        "un centre, mais aucun axe",
        "trois axes",
        "un centre et un axe"
      ],
      "bonne": 0,
      "explication": "Son axe est la médiatrice de sa base. Un demi-tour le retournerait, donc il n''a pas de centre."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 10, Les symétries et leurs propriétés.';
END $m5$;
