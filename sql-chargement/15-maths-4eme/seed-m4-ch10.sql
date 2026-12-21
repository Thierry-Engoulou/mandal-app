-- ---------------------------------------------------------------------------
-- M'Andal, Mathématiques, classe de 4ème
-- Chapitre 10 : Les vecteurs
-- Module 11 : Configurations et transformations élémentaires du plan, 7 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 10;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les vecteurs', 10, 'Module 11 : Configurations et transformations élémentaires du plan')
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
    (v_chapitre_id, 'Qu''est-ce qu''un vecteur', 1, 'texte', 'Un vecteur non nul $\vec{AB}$ est défini par **trois** caractéristiques, et il faut les trois.

Sa **direction** : celle de la droite $(AB)$.

Son **sens** : de $A$ vers $B$, et non l''inverse.

Sa **longueur**, aussi appelée norme : la distance $AB$.

Le point $A$ est l''**origine** du vecteur, le point $B$ son **extrémité**. Si $A = B$, on obtient le **vecteur nul**, noté $\vec{0}$, qui n''a ni direction ni sens.

Ne confonds pas direction et sens. Deux vecteurs qui pointent en sens opposés ont la **même direction**, celle de la droite, mais des sens contraires. C''est une distinction de vocabulaire que les examinateurs vérifient.

Le **vecteur opposé** de $\vec{AB}$ est $\vec{BA}$, et on écrit $\vec{BA} = -\vec{AB}$. Leur somme est nulle :

$$\vec{AB} + \vec{BA} = \vec{0}$$

**Exercice corrigé**

$\vec{AB}$ et $\vec{CD}$ sont portés par deux droites parallèles, ont la même longueur, mais pointent en sens contraires. Que peut-on écrire ?

*Correction.* Même direction, car les droites sont parallèles. Même longueur. Sens contraires.

Ces trois constats signifient que les deux vecteurs sont **opposés** :

$$\vec{CD} = -\vec{AB}$$

On peut aussi écrire $\vec{CD} = \vec{BA}$, puisque $\vec{BA}$ est l''opposé de $\vec{AB}$.

Attention : on ne peut pas écrire $\vec{CD} = \vec{AB}$, car le sens diffère. Les longueurs, elles, sont bien égales : $CD = AB$.', NULL, 12),
    (v_chapitre_id, 'Simulation : direction, sens et longueur', 2, 'interactif', '{
  "widget": "vecteur-trois-caracteres",
  "consigne": "Change une caractéristique à la fois et observe laquelle rompt l''égalité des deux vecteurs."
}', NULL, 10),
    (v_chapitre_id, 'Égalité de vecteurs et parallélogramme', 3, 'texte', 'Voici la propriété la plus rentable du chapitre, celle qui relie les vecteurs à la géométrie que tu connais.

$$\vec{AB} = \vec{DC} \iff ABCD \text{ est un parallélogramme}$$

Attention à l''ordre des lettres. Avec $\vec{AB} = \vec{DC}$, le parallélogramme est $ABCD$. Si tu écris $\vec{AB} = \vec{CD}$, tu décris autre chose : un parallélogramme croisé.

Le parallélogramme peut être **aplati** si les quatre points sont alignés. L''égalité vectorielle reste vraie, mais la figure n''a plus d''épaisseur.

Autre propriété utile : pour tout point $M$, il existe un **unique** point $N$ tel que $\vec{AB} = \vec{MN}$. Autrement dit, un vecteur peut être reporté n''importe où, et une seule fois depuis chaque origine.

Enfin, pour le milieu :

$$I \text{ est le milieu de } [AB] \iff \vec{IA} + \vec{IB} = \vec{0}$$

**Exercice corrigé**

$ABCD$ est un parallélogramme. $E$ est le point tel que $\vec{BE} = \vec{AD}$. Quelle est la nature du quadrilatère $ABED$ ?

*Correction.* Par hypothèse, $\vec{BE} = \vec{AD}$.

Or deux vecteurs égaux de cette forme caractérisent un parallélogramme : si $\vec{AD} = \vec{BE}$, alors $ABED$ est un parallélogramme.

Vérifions l''ordre des lettres. L''égalité $\vec{AD} = \vec{BE}$ a pour origines $A$ et $B$, et pour extrémités $D$ et $E$. Le quadrilatère est donc $ABED$, en parcourant $A$, $B$, $E$, $D$.

**$ABED$ est un parallélogramme.**', NULL, 12),
    (v_chapitre_id, 'Simulation : égalité de vecteurs et parallélogramme', 4, 'interactif', '{
  "widget": "vecteurs-parallelogramme",
  "consigne": "Déplace les points jusqu''à rendre les deux vecteurs égaux, et regarde le parallélogramme se former. Teste aussi le cas aplati."
}', NULL, 10),
    (v_chapitre_id, 'La relation de Chasles', 5, 'texte', 'C''est la règle de calcul fondamentale sur les vecteurs. Pour trois points quelconques $A$, $B$ et $C$ :

$$\vec{AB} + \vec{BC} = \vec{AC}$$

Elle se retient visuellement : on va de $A$ à $B$, puis de $B$ à $C$, et au total on est allé de $A$ à $C$. Le point intermédiaire disparaît.

**Elle vaut pour tous les points**, alignés ou non, même si $B$ est très loin du segment $[AC]$. C''est ce qui en fait un outil si puissant.

L''usage courant consiste à **insérer un point** pour faire apparaître des vecteurs connus. Par exemple, pour calculer $\vec{AC}$ quand on connaît $\vec{AB}$ et $\vec{BC}$, on relie les deux par Chasles.

Un piège classique : $\vec{AB} + \vec{CB}$ ne se simplifie pas directement, car le point d''arrivée du premier n''est pas l''origine du second. Il faut d''abord écrire $\vec{CB} = -\vec{BC}$.

**Exercice corrigé**

Simplifie $\vec{AB} + \vec{BC} + \vec{CD}$, puis $\vec{AB} - \vec{AC}$.

*Correction.* Pour la première, on applique Chasles deux fois.

$$\vec{AB} + \vec{BC} = \vec{AC}$$

$$\vec{AC} + \vec{CD} = \vec{AD}$$

Donc $\vec{AB} + \vec{BC} + \vec{CD} = \vec{AD}$. Les points intermédiaires $B$ et $C$ ont disparu.

Pour la seconde, on transforme la soustraction en addition de l''opposé :

$$\vec{AB} - \vec{AC} = \vec{AB} + \vec{CA} = \vec{CA} + \vec{AB} = \vec{CB}$$

**$\vec{AB} - \vec{AC} = \vec{CB}$.** Un moyen de retenir : une différence de deux vecteurs de même origine donne le vecteur qui joint les deux extrémités, de la seconde vers la première.', NULL, 12),
    (v_chapitre_id, 'Simulation : la relation de Chasles', 6, 'interactif', '{
  "widget": "relation-chasles",
  "consigne": "Enchaîne les vecteurs bout à bout et regarde le vecteur somme apparaître. Insère un point intermédiaire pour décomposer."
}', NULL, 10),
    (v_chapitre_id, 'Quiz du chapitre 10', 7, 'quiz', '{
  "titre": "Quiz du chapitre 10",
  "questions": [
    {
      "question": "Un vecteur non nul est défini par :",
      "choix": [
        "sa longueur seulement",
        "sa direction, son sens et sa longueur",
        "son origine seulement",
        "sa direction et sa longueur"
      ],
      "bonne": 1,
      "explication": "Les trois caractéristiques sont nécessaires. Deux vecteurs opposés ont la même direction et la même longueur, mais ne sont pas égaux."
    },
    {
      "question": "$\\vec{AB} = \\vec{DC}$ signifie que :",
      "choix": [
        "ABCD est un parallélogramme",
        "ABCD est un carré",
        "A, B, C et D sont alignés",
        "AB = CD seulement"
      ],
      "bonne": 0,
      "explication": "C''est la caractérisation vectorielle du parallélogramme, en respectant l''ordre des lettres."
    },
    {
      "question": "Que vaut $\\vec{AB} + \\vec{BC}$ ?",
      "choix": [
        "$\\vec{AC}$",
        "$\\vec{CA}$",
        "$\\vec{0}$",
        "$\\vec{AB}$"
      ],
      "bonne": 0,
      "explication": "C''est la relation de Chasles : le point intermédiaire B disparaît."
    },
    {
      "question": "Que vaut $\\vec{AB} - \\vec{AC}$ ?",
      "choix": [
        "$\\vec{BC}$",
        "$\\vec{CB}$",
        "$\\vec{0}$",
        "$\\vec{AA}$"
      ],
      "bonne": 1,
      "explication": "AB − AC = AB + CA = CB. La différence de deux vecteurs de même origine joint les extrémités, de la seconde vers la première."
    },
    {
      "question": "I est le milieu de [AB] si et seulement si :",
      "choix": [
        "$\\vec{IA} = \\vec{IB}$",
        "$\\vec{IA} + \\vec{IB} = \\vec{0}$",
        "$\\vec{AI} = \\vec{BI}$",
        "$\\vec{IA} - \\vec{IB} = \\vec{0}$"
      ],
      "bonne": 1,
      "explication": "Les deux vecteurs sont opposés, donc leur somme est nulle. Écrire qu''ils sont égaux serait faux, puisqu''ils pointent en sens contraires."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '7 leçons ajoutées au chapitre 10, Les vecteurs.';
END $m4$;
