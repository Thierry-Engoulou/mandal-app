-- ---------------------------------------------------------------------------
-- M'Andal — Mathématiques, classe de 5ème
-- Chapitre 14 : Le repérage d'un point sur un quadrillage
-- Module 7 : Configurations et transformations élémentaires du plan — 6 leçons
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
  WHERE programme_id = v_programme_id AND ordre = 14;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Le repérage d''un point sur un quadrillage', 14, 'Module 7 : Configurations et transformations élémentaires du plan')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 14 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 14 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Lire et placer des coordonnées', 1, 'texte', 'Sur une droite, un seul nombre suffisait. Sur un quadrillage, il en faut **deux**.

Un repère du plan est formé de deux axes gradués perpendiculaires qui se coupent à l''**origine** $O$. L''axe horizontal porte les **abscisses**, l''axe vertical porte les **ordonnées**.

Un point $M$ est alors repéré par un **couple** de coordonnées, noté $M(x ; y)$ : d''abord l''abscisse, ensuite l''ordonnée. En 5ème, $x$ et $y$ sont des entiers naturels.

**L''ordre compte.** Le point $(3 ; 5)$ et le point $(5 ; 3)$ ne sont pas le même point. Pour ne pas te tromper, retiens que l''abscisse se lit en marchant, et l''ordonnée en montant. On avance, puis on monte.

L''origine a pour coordonnées $(0 ; 0)$.

**Exercice corrigé**

Place les points $A(2 ; 5)$, $B(5 ; 2)$ et $C(0 ; 4)$ dans un repère, puis dis ce qui distingue $A$ de $B$.

*Correction.* Pour $A$ : on avance de 2 vers la droite, puis on monte de 5.

Pour $B$ : on avance de 5, puis on monte de 2.

$A$ et $B$ sont donc **deux points différents**, symétriques par rapport à la diagonale du repère. Inverser les coordonnées change le point : c''est pourquoi on dit un couple et non une paire.

Pour $C(0 ; 4)$ : l''abscisse est nulle, donc le point est **sur l''axe vertical**, à 4 unités au-dessus de l''origine. Tout point de l''axe des ordonnées a une abscisse nulle.', NULL, 12),
    (v_chapitre_id, 'Simulation : lire et placer un point', 2, 'interactif', '{
  "widget": "coordonnees-quadrillage",
  "consigne": "Place des points à partir de leurs coordonnées, et lis celles de points déjà posés. Essaie d''inverser x et y : tu verras le point sauter ailleurs."
}', NULL, 10),
    (v_chapitre_id, 'Utiliser le repérage en géométrie', 3, 'texte', 'Le quadrillage n''est pas qu''un jeu de lecture : il permet de **vérifier** des propriétés sans règle ni compas.

Deux points ont la même abscisse ? Alors le segment qui les joint est **vertical**.

Deux points ont la même ordonnée ? Le segment est **horizontal**.

Pour la **longueur** d''un segment horizontal ou vertical, on soustrait les coordonnées qui changent. Entre $A(2 ; 5)$ et $B(7 ; 5)$ : $AB = 7 - 2 = 5$ unités.

Pour le **milieu** d''un segment, on prend la demi-somme de chaque coordonnée, séparément :

$$x_I = \frac{x_A + x_B}{2} \qquad y_I = \frac{y_A + y_B}{2}$$

Et pour reconnaître un rectangle ou un carré, on compte les carreaux : les côtés opposés doivent être de même longueur, et les côtés consécutifs perpendiculaires, donc l''un horizontal et l''autre vertical.

**Exercice corrigé**

$A(1 ; 2)$, $B(6 ; 2)$, $C(6 ; 5)$ et $D(1 ; 5)$. Quelle est la nature de $ABCD$ ? Calcule son aire.

*Correction.* $A$ et $B$ ont la même ordonnée 2 : $[AB]$ est horizontal, de longueur $6 - 1 = 5$.

$B$ et $C$ ont la même abscisse 6 : $[BC]$ est vertical, de longueur $5 - 2 = 3$.

De même $[DC]$ est horizontal de longueur 5, et $[AD]$ est vertical de longueur 3.

Les côtés consécutifs sont donc perpendiculaires, et les côtés opposés égaux : **$ABCD$ est un rectangle** de 5 sur 3.

$$\mathcal{A} = 5 \times 3 = 15 \text{ unités d''aire}$$

Ce n''est pas un carré, puisque $5 \neq 3$.', NULL, 12),
    (v_chapitre_id, 'Simulation : des coordonnées à la figure', 4, 'interactif', '{
  "widget": "figure-sur-quadrillage",
  "consigne": "Pose quatre points et regarde la figure se fermer. La simulation annonce sa nature et son aire, à vérifier en comptant les carreaux."
}', NULL, 10),
    (v_chapitre_id, 'Un repère du plan avec trois points', 5, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 340 280" width="340" height="280">
  <rect x="0" y="0" width="340" height="280" fill="#ffffff"/>
  <g stroke="#e2e8f0" stroke-width="1">
    <line x1="40" y1="240" x2="320" y2="240"/><line x1="40" y1="205" x2="320" y2="205"/>
    <line x1="40" y1="170" x2="320" y2="170"/><line x1="40" y1="135" x2="320" y2="135"/>
    <line x1="40" y1="100" x2="320" y2="100"/><line x1="40" y1="65" x2="320" y2="65"/>
    <line x1="40" y1="30" x2="320" y2="30"/>
    <line x1="75" y1="20" x2="75" y2="240"/><line x1="110" y1="20" x2="110" y2="240"/>
    <line x1="145" y1="20" x2="145" y2="240"/><line x1="180" y1="20" x2="180" y2="240"/>
    <line x1="215" y1="20" x2="215" y2="240"/><line x1="250" y1="20" x2="250" y2="240"/>
    <line x1="285" y1="20" x2="285" y2="240"/>
  </g>
  <line x1="40" y1="240" x2="325" y2="240" stroke="#334155" stroke-width="2"/>
  <line x1="40" y1="240" x2="40" y2="20" stroke="#334155" stroke-width="2"/>
  <text x="30" y="255" font-size="10" fill="#475569">0</text>
  <text x="72" y="255" font-size="10" fill="#475569">1</text>
  <text x="107" y="255" font-size="10" fill="#475569">2</text>
  <text x="142" y="255" font-size="10" fill="#475569">3</text>
  <text x="177" y="255" font-size="10" fill="#475569">4</text>
  <text x="212" y="255" font-size="10" fill="#475569">5</text>
  <text x="247" y="255" font-size="10" fill="#475569">6</text>
  <text x="282" y="255" font-size="10" fill="#475569">7</text>
  <text x="28" y="209" font-size="10" fill="#475569">1</text>
  <text x="28" y="174" font-size="10" fill="#475569">2</text>
  <text x="28" y="139" font-size="10" fill="#475569">3</text>
  <text x="28" y="104" font-size="10" fill="#475569">4</text>
  <text x="28" y="69" font-size="10" fill="#475569">5</text>
  <text x="28" y="34" font-size="10" fill="#475569">6</text>
  <circle cx="110" cy="65" r="4.5" fill="#b91c1c"/>
  <text x="117" y="60" font-size="11" font-weight="700" fill="#7f1d1d">A(2 ; 5)</text>
  <circle cx="215" cy="170" r="4.5" fill="#15803d"/>
  <text x="222" y="166" font-size="11" font-weight="700" fill="#14532d">B(5 ; 2)</text>
  <circle cx="40" cy="100" r="4.5" fill="#7c3aed"/>
  <text x="47" y="95" font-size="11" font-weight="700" fill="#5b21b6">C(0 ; 4)</text>
  <text x="290" y="232" font-size="10" fill="#334155">abscisses</text>
  <text x="46" y="18" font-size="10" fill="#334155">ordonnées</text>
</svg>', NULL, 6),
    (v_chapitre_id, 'Quiz du chapitre 14', 6, 'quiz', '{
  "titre": "Quiz du chapitre 14",
  "questions": [
    {
      "question": "Dans le couple $(3 ; 5)$, le nombre 3 est :",
      "choix": [
        "l''ordonnée",
        "l''abscisse",
        "la distance à zéro",
        "le milieu"
      ],
      "bonne": 1,
      "explication": "L''abscisse se lit en premier, sur l''axe horizontal. On avance, puis on monte."
    },
    {
      "question": "Les points $(3 ; 5)$ et $(5 ; 3)$ sont :",
      "choix": [
        "le même point",
        "deux points différents",
        "toujours alignés avec l''origine",
        "symétriques par rapport à l''axe vertical"
      ],
      "bonne": 1,
      "explication": "L''ordre des coordonnées compte : inverser x et y donne un autre point."
    },
    {
      "question": "Un point d''abscisse nulle se trouve :",
      "choix": [
        "sur l''axe horizontal",
        "sur l''axe vertical",
        "à l''origine",
        "en dehors du repère"
      ],
      "bonne": 1,
      "explication": "Abscisse nulle veut dire qu''on n''avance pas : le point reste sur l''axe vertical."
    },
    {
      "question": "La longueur du segment joignant $A(2 ; 5)$ et $B(7 ; 5)$ vaut :",
      "choix": [
        "5",
        "9",
        "12",
        "2"
      ],
      "bonne": 0,
      "explication": "Les ordonnées sont égales, donc le segment est horizontal et sa longueur est 7 − 2 = 5."
    },
    {
      "question": "$A(1 ; 2)$, $B(6 ; 2)$, $C(6 ; 5)$, $D(1 ; 5)$ forment :",
      "choix": [
        "un carré",
        "un rectangle de 5 sur 3",
        "un losange",
        "un trapèze quelconque"
      ],
      "bonne": 1,
      "explication": "Les côtés sont alternativement horizontaux de longueur 5 et verticaux de longueur 3 : c''est un rectangle, pas un carré."
    }
  ]
}', NULL, 8);

  RAISE NOTICE '6 leçons ajoutées au chapitre 14, Le repérage d''un point sur un quadrillage.';
END $m5$;
