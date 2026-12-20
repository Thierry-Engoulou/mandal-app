-- ---------------------------------------------------------------------------
-- M'Andal — Français, classe de 3ème
-- Chapitre 31 : Introduire et conclure une argumentation, raconter pour argumenter
-- Module 4 : Bien-être et santé — 8 leçons
--
-- Version allégée : 5 leçons sur 8. Les 3 simulations de ce
-- chapitre attendent que leurs composants React soient réécrits ; elles
-- seront posées plus tard par un script de complément.
--
-- Ce fichier n'a besoin de rien d'autre pour tourner. Si la matière, la classe,
-- le programme ou le chapitre n'existent pas encore, il les crée lui-même au
-- passage.
--
-- Lancez-le quand vous voulez, dans l'ordre que vous voulez, et autant de fois
-- que vous voulez : quand le chapitre a déjà ses leçons, le script s'en rend
-- compte et n'ajoute rien.
-- ---------------------------------------------------------------------------
DO $fr3$
DECLARE
  v_matiere_id uuid;
  v_classe_id uuid;
  v_etab_id uuid;
  v_programme_id uuid;
  v_chapitre_id uuid;
  v_nb_etabs int;
  v_deja int;
BEGIN
  -- La matière Français : on ne la crée qu'une fois pour toutes.
  INSERT INTO public.matieres (nom) VALUES ('Français') ON CONFLICT (nom) DO NOTHING;
  SELECT id INTO v_matiere_id FROM public.matieres WHERE nom = 'Français';

  -- L'établissement, on le retrouve à partir des classes déjà en base.
  SELECT count(DISTINCT etablissement_id) INTO v_nb_etabs FROM public.classes;
  IF v_nb_etabs <> 1 THEN
    RAISE EXCEPTION 'Je ne sais pas à quel établissement rattacher cette classe : j''en trouve % dans la table des classes, et il m''en faudrait exactement un.', v_nb_etabs;
  END IF;
  SELECT etablissement_id INTO v_etab_id FROM public.classes LIMIT 1;

  -- Le programme de Français de la 3ème existe-t-il déjà ?
  SELECT p.id INTO v_programme_id FROM public.programmes p
  WHERE p.titre = 'Français — 3ème';

  -- Non : on le crée, et la classe avec si besoin.
  IF v_programme_id IS NULL THEN
    -- La classe a pu être écrite de plusieurs façons : 3ème, 3e, Troisième.
    SELECT id INTO v_classe_id FROM public.classes
    WHERE etablissement_id = v_etab_id
      AND (nom = '3ème' OR nom ILIKE '3%me' OR nom ILIKE 'Troisi%me' OR nom = '3e')
    ORDER BY (nom = '3ème') DESC
    LIMIT 1;

    IF v_classe_id IS NULL THEN
      INSERT INTO public.classes (etablissement_id, nom, niveau, filiere)
      VALUES (v_etab_id, '3ème', '3ème', NULL)
      RETURNING id INTO v_classe_id;
      RAISE NOTICE 'La classe de 3ème n''existait pas : je viens de la créer.';
    END IF;

    INSERT INTO public.programmes (matiere_id, classe_id, etablissement_id, titre, description)
    VALUES (v_matiere_id, v_classe_id, v_etab_id, 'Français — 3ème',
            'Programme officiel de Français 1ère langue, classe de 3ème (MINESEC, Cameroun) — 5 modules, 40 chapitres.')
    RETURNING id INTO v_programme_id;
    RAISE NOTICE 'Programme de Français de la 3ème : créé.';
  END IF;

  -- Le chapitre lui-même.
  SELECT id INTO v_chapitre_id FROM public.chapitres
  WHERE programme_id = v_programme_id AND ordre = 31;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Introduire et conclure une argumentation, raconter pour argumenter', 31, 'Module 4 : Bien-être et santé')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 31 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 31 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'L''introduction, en trois mouvements', 1, 'texte', '
Voici la rubrique d''expression écrite du module. Tu sais depuis le chapitre 23
hiérarchiser tes arguments et rédiger une transition. Il te manque les deux
bouts : **l''entrée et la sortie**.

Six phrases en tout. Elles représentent moins d''un dixième de ta copie, et le
correcteur s''en sert pour décider, avant même d''avoir lu le développement, s''il
a affaire à une copie construite ou à un empilement d''idées.

### Mouvement 1 : le sujet amené

Tu ne te jettes pas sur le sujet. Tu arrives par quelque chose de concret qui
y mène.

Quatre entrées possibles, et toutes se valent :

> **un fait d''actualité** — *Le gouvernement a distribué des moustiquaires
> gratuites dans toutes les régions l''an dernier.*
> **une observation** — *Dans la plupart des quartiers, les ordures s''entassent
> à deux pas des maisons.*
> **un chiffre** — *Près d''un enfant sur trois quitte l''école avant la classe
> de troisième.*
> **une citation**, si elle est vraiment liée au sujet.

Et quatre entrées à ne jamais écrire, parce que le correcteur les a lues cent
fois dans la journée :

> *Depuis la nuit des temps…* — non. Rien de ce que tu traiteras ne remonte à
> la nuit des temps.
> *De nos jours, le monde évolue…* — non. Cela ne dit rien.
> *L''homme est un être social…* — non, sauf si le sujet porte là-dessus.
> *Tout le monde sait que…* — non. Si tout le monde le sait, pourquoi écrire ?

### Mouvement 2 : le sujet posé

Tu reformules la question **avec tes mots**, et tu annonces ta position.

Deux erreurs à éviter. La première est de recopier le sujet mot pour mot : le
correcteur voit immédiatement que tu n''as rien compris si tu te contentes de
répéter. La seconde est de ne pas annoncer ta thèse : une argumentation dont on
ignore où elle va est illisible.

> *Faut-il, pour autant, interdire la vente de médicaments au marché ? Je crois
> qu''une interdiction seule ne réglerait rien, et qu''elle pourrait même
> aggraver la situation.*

### Mouvement 3 : le sujet divisé

Tu annonces tes parties. Deux ou trois, pas davantage.

> *Nous verrons d''abord pourquoi cette vente prospère, avant d''examiner ce
> qu''une interdiction produirait réellement.*

Et attention : il doit y avoir **autant de parties annoncées que de parties
écrites**. Annoncer trois parties et n''en écrire que deux est une faute lourde,
et elle se voit sans lire.

### Ce que l''introduction ne contient jamais

> **aucun argument.** Tu annonces, tu ne développes pas.
> **aucun exemple.** Il appartient au développement.
> **aucune conclusion.** Tu n''as encore rien démontré.

Une introduction fait de six à huit lignes. Au-delà, tu as commencé le
développement sans t''en rendre compte.

---

### Exercice corrigé

*Voici deux introductions pour le sujet : « La télévision est-elle un danger
pour les élèves ? » Compare-les.*

> **A.** *Depuis la nuit des temps, l''homme a toujours cherché à se divertir.
> De nos jours, la télévision est partout. Est-elle un danger pour les élèves ?
> Nous allons voir cela.*
>
> **B.** *Dans beaucoup de familles de Yaoundé, le poste reste allumé du retour
> de l''école jusqu''au coucher. Faut-il y voir une menace pour la réussite
> scolaire ? Je crois que le danger ne vient pas de la télévision elle-même,
> mais du temps qu''elle prend. Nous examinerons d''abord ce qu''elle apporte
> réellement aux élèves, puis ce qu''elle leur enlève.*

**Corrigé.**

**L''introduction A ne vaut presque rien**, et il faut savoir dire pourquoi.
Le sujet amené est une formule creuse, deux fois : *depuis la nuit des temps*
puis *de nos jours*. Le sujet posé recopie la question du sujet sans la
reformuler. Et le sujet divisé n''existe pas : *nous allons voir cela* n''annonce
aucune partie. Sur quatre lignes, trois sont vides.

**L''introduction B remplit les trois mouvements.** Le sujet amené est une
observation concrète et située — *Yaoundé*, *du retour de l''école au coucher*.
Le sujet posé reformule avec d''autres mots — *menace pour la réussite
scolaire* — et annonce une thèse nuancée, qui déplace la question du support
vers le temps. Le sujet divisé annonce deux parties, et l''on sait exactement ce
qu''on va lire.

Remarque la longueur : B fait six lignes, A en fait quatre. La bonne
introduction n''est pas beaucoup plus longue. Elle est pleine.
', NULL, 15),
    (v_chapitre_id, 'Introduction, conclusion, et le récit qui argumente', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 356" width="580" height="356">
<rect width="580" height="356" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">L&apos;introduction et la conclusion : trois mouvements chacune</text>
<text x="290" y="42" text-anchor="middle" font-size="10" fill="#64748b">Six phrases en tout, et elles valent un quart de la note d&apos;expression écrite.</text>

<rect x="20" y="56" width="266" height="152" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.4"/>
<text x="36" y="76" font-size="11" font-weight="700" fill="#1e3a8a">L&apos;INTRODUCTION</text>
<line x1="36" y1="84" x2="270" y2="84" stroke="#93c5fd"/>
<text x="36" y="102" font-size="9.5" font-weight="700" fill="#1e40af">1. LE SUJET AMENÉ</text>
<text x="36" y="116" font-size="8.5" fill="#1e40af">un fait d&apos;actualité, une observation,</text>
<text x="36" y="128" font-size="8.5" fill="#1e40af">un constat — jamais « depuis la nuit des temps »</text>
<text x="36" y="148" font-size="9.5" font-weight="700" fill="#1e40af">2. LE SUJET POSÉ</text>
<text x="36" y="162" font-size="8.5" fill="#1e40af">la question exacte, reformulée avec tes mots,</text>
<text x="36" y="174" font-size="8.5" fill="#1e40af">et ta thèse annoncée</text>
<text x="36" y="192" font-size="9.5" font-weight="700" fill="#1e40af">3. LE SUJET DIVISÉ</text>
<text x="36" y="204" font-size="8.5" fill="#1e40af">l&apos;annonce des deux ou trois parties</text>

<rect x="294" y="56" width="266" height="152" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.4"/>
<text x="310" y="76" font-size="11" font-weight="700" fill="#14532d">LA CONCLUSION</text>
<line x1="310" y1="84" x2="544" y2="84" stroke="#86efac"/>
<text x="310" y="102" font-size="9.5" font-weight="700" fill="#166534">1. LE BILAN</text>
<text x="310" y="116" font-size="8.5" fill="#166534">ce que les parties ont établi, en deux lignes,</text>
<text x="310" y="128" font-size="8.5" fill="#166534">sans réciter le plan</text>
<text x="310" y="148" font-size="9.5" font-weight="700" fill="#166534">2. LA RÉPONSE</text>
<text x="310" y="162" font-size="8.5" fill="#166534">la réponse nette à la question posée</text>
<text x="310" y="174" font-size="8.5" fill="#166534">dans le sujet posé — la boucle se ferme</text>
<text x="310" y="192" font-size="9.5" font-weight="700" fill="#166534">3. L&apos;OUVERTURE</text>
<text x="310" y="204" font-size="8.5" fill="#166534">une question voisine, précise, pas décorative</text>

<rect x="20" y="222" width="540" height="56" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.3"/>
<text x="290" y="240" text-anchor="middle" font-size="10" font-weight="700" fill="#7f1d1d">LES QUATRE AMORCES QUI COÛTENT DES POINTS</text>
<text x="40" y="258" font-size="8.5" fill="#991b1b">« Depuis la nuit des temps… » · « De nos jours, le monde évolue… »</text>
<text x="40" y="272" font-size="8.5" fill="#991b1b">« L&apos;homme est un être social… » · « Tout le monde sait que… »</text>

<rect x="20" y="288" width="540" height="58" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="290" y="306" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">RACONTER POUR ARGUMENTER : LE RÉCIT DOIT AVOIR UN POINT</text>
<text x="40" y="324" font-size="8.5" fill="#92400e">L&apos;anecdote n&apos;est pas un argument. Elle devient un argument quand on dit ce qu&apos;elle prouve.</text>
<text x="40" y="338" font-size="8" font-style="italic" fill="#475569">Un récit de six lignes suivi d&apos;une phrase de rattachement vaut mieux qu&apos;un récit de quinze lignes qui s&apos;arrête.</text>
</svg>', NULL, 5),
    (v_chapitre_id, 'La conclusion, et l''ouverture qui ne soit pas décorative', 4, 'texte', '
La conclusion est le dernier endroit où tu peux gagner des points, et le
premier où l''on en perd par fatigue. Trois mouvements, comme l''introduction, et
dans l''ordre inverse de celle-ci : on part du particulier pour élargir.

### Mouvement 1 : le bilan

Tu rappelles ce que tes parties ont **établi**, pas ce qu''elles
**contenaient**.

> *Réciter le plan :* « Dans une première partie, nous avons vu les avantages.
> Dans une deuxième partie, nous avons vu les inconvénients. » — c''est un
> sommaire, pas un bilan.
>
> *Faire le bilan :* « La télévision apporte donc aux élèves une ouverture que
> l''école seule ne donne pas, mais elle la leur fait payer en heures de
> sommeil et de travail. »

La différence tient à un mot : un bilan contient un **donc**.

### Mouvement 2 : la réponse

Tu réponds à la question posée dans ton sujet posé. Nettement. Sans ajouter
d''argument nouveau — il est trop tard, personne ne te croira.

> *Le danger n''est donc pas la télévision, mais l''absence de règle autour
> d''elle.*

C''est ici que la boucle se ferme : ta conclusion doit répondre à la question
exacte que ton introduction a posée. Si les deux ne se parlent pas, le devoir
part dans le vide.

### Mouvement 3 : l''ouverture

Une question voisine, qui prolonge sans changer de sujet.

> *Une bonne ouverture :* « Reste à savoir qui, de l''école ou de la famille,
> doit apprendre à l''enfant à éteindre le poste. »
> *Une ouverture creuse :* « L''avenir nous le dira. » — cela ne dit rien.
> *Une ouverture hors sujet :* « Et qu''en sera-t-il de l''intelligence
> artificielle ? » — on a changé de sujet.

L''ouverture n''est pas obligatoire dans tous les barèmes, mais elle rapporte
toujours quand elle est juste. Et elle coûte quand elle est plaquée. Si tu n''en
as pas de bonne, arrête-toi à la réponse : une conclusion en deux mouvements
nets vaut mieux qu''une conclusion en trois dont le dernier est creux.

### Le calendrier d''une copie

Pour une expression écrite de deux heures :

> **15 minutes** — brouillon : tes arguments, ton plan, ton introduction
> rédigée entièrement au brouillon ;
> **1 h 15** — le développement, au propre directement ;
> **15 minutes** — la conclusion, rédigée au brouillon puis recopiée ;
> **15 minutes** — la relecture.

Rédiger l''introduction au brouillon n''est pas du temps perdu : c''est elle qui
fixe ton plan. Et rédiger la conclusion au brouillon évite la phrase bancale
écrite dans la panique des dernières minutes.

---

### Exercice corrigé

*Voici trois conclusions pour le même devoir. Classe-les et justifie.*

> **A.** *En conclusion, nous avons vu que la télévision a des avantages et
> des inconvénients. Chacun est libre de penser ce qu''il veut. L''avenir nous le
> dira.*
>
> **B.** *La télévision apporte donc aux élèves une ouverture que l''école ne
> donne pas, mais elle la leur fait payer en heures de sommeil. Le danger n''est
> pas l''appareil : c''est l''absence de règle autour de lui. Reste à savoir qui,
> de l''école ou de la famille, doit apprendre à l''enfant à éteindre le poste.*
>
> **C.** *La télévision apporte donc une ouverture, mais elle coûte du temps.
> Le danger n''est pas l''appareil mais l''absence de règle. D''ailleurs, il
> faudrait aussi parler du téléphone portable, qui est bien pire, et des
> réseaux sociaux qui occupent les enfants toute la nuit.*

**Corrigé.**

**B est la meilleure, et de loin.** Les trois mouvements y sont, chacun en une
phrase. Le bilan contient un *donc* et énonce un résultat, pas un sommaire. La
réponse est nette et déplace le problème — ce qui prouve qu''une réflexion a eu
lieu. L''ouverture pose une question précise, qui reste dans le sujet et qu''on
pourrait traiter.

**C vient ensuite, mais elle se gâte.** Bilan et réponse sont bons, aussi bons
que ceux de B. Mais le troisième mouvement n''est pas une ouverture : c''est un
nouvel argument, introduit par *d''ailleurs*, et même deux. Le correcteur y lit
un devoir qui ne sait pas s''arrêter, et il se demande pourquoi ces idées
n''étaient pas dans le développement.

**A ne vaut rien.** *Nous avons vu que* annonce un sommaire. *Des avantages et
des inconvénients* ne conclut rien : c''est exactement ce qu''on savait avant de
commencer. *Chacun est libre de penser ce qu''il veut* annule le devoir entier :
si toutes les opinions se valent, pourquoi avoir argumenté pendant deux pages ?
Et *l''avenir nous le dira* est l''ouverture vide par excellence.
', NULL, 15),
    (v_chapitre_id, 'Raconter pour argumenter', 6, 'texte', '
Le programme réunit deux choses dans ce chapitre, et ce n''est pas un hasard :
**le récit est un argument**, à condition de savoir le refermer.

### Pourquoi une histoire convainc

Un argument abstrait s''oublie. Une histoire reste. Si tu veux montrer que
l''automédication est dangereuse, tu peux écrire :

> *L''automédication présente des risques importants pour la santé publique.*

C''est vrai, et personne ne le retiendra. Ou tu peux écrire :

> *Mon voisin a acheté trois comprimés au marché pour sa fille qui avait de la
> fièvre. Au troisième jour, la fièvre était tombée, il a arrêté le
> traitement. Six semaines plus tard, la fille est revenue malade, et les mêmes
> comprimés ne faisaient plus rien.*

Tu n''as pas affirmé : tu as fait voir. Et le lecteur conclut lui-même, ce qui
est toujours plus efficace que de conclure à sa place.

### Les trois règles du récit argumentatif

**Règle 1 — le récit doit être court.** Six à huit lignes. Au-delà, le lecteur
oublie pourquoi tu racontes. Garde ce qui sert la démonstration, coupe le
reste : les noms, les détails pittoresques, les dialogues.

**Règle 2 — le récit doit avoir un point.** C''est la règle qui décide de tout.
Un récit qui s''arrête à sa dernière phrase n''est qu''une anecdote. Il devient un
argument quand tu **dis ce qu''il prouve**.

> *…et les mêmes comprimés ne faisaient plus rien.* **Ce que montre cette
> histoire, c''est qu''un traitement interrompu ne guérit pas à moitié : il
> fabrique un parasite que l''on ne sait plus soigner.**

Cette phrase de rattachement n''est pas facultative. C''est elle qui transforme
une histoire en preuve.

**Règle 3 — le récit doit être vraisemblable.** Tu as le droit d''inventer, dans
une copie de BEPC, un voisin, une cousine, un camarade de classe. Tu n''as pas
le droit d''inventer un fait invraisemblable ou un chiffre faux. Un correcteur
sent immédiatement l''exemple fabriqué pour les besoins de la cause.

### Où placer le récit

Trois places possibles, et chacune a un effet différent.

> **en sujet amené**, dans l''introduction : il accroche, et il ancre le devoir
> dans le réel dès la première ligne ;
> **dans une partie**, comme exemple : c''est la place la plus fréquente, après
> l''argument qu''il illustre ;
> **en conclusion**, rarement : il laisse une image dans la tête du lecteur,
> mais il ne doit alors rien ajouter à la démonstration.

### Les temps du récit dans un devoir argumentatif

Attention à ce détail, qui coûte des points de langue : le devoir est au
**présent**, le récit au **passé composé** ou au **passé simple**, et le retour
à l''argumentation se fait au **présent**.

> *L''automédication **est** dangereuse. Mon voisin **a acheté** trois
> comprimés… la fièvre **était** tombée… Ce que montre cette histoire, c''est
> qu''un traitement interrompu **fabrique** un parasite résistant.*

Trois systèmes de temps dans un paragraphe, et chacun à sa place. C''est exactement
ce que le critère de correction linguistique vérifie.

---

### Exercice corrigé

*Voici un récit d''élève. Dis ce qui lui manque et réécris la fin.*

> *Thèse défendue : il faut laver les mains avant chaque repas.*
>
> *« Un jour, pendant les vacances, nous étions chez ma grand-mère au village.
> Il faisait très chaud et nous avions joué toute la journée au football
> derrière la case. Mon petit frère, qui a sept ans, est rentré en courant
> parce que le repas était prêt. Il s''est assis et il a mangé le couscous avec
> les doigts sans se laver les mains. Ma grand-mère n''a rien vu parce qu''elle
> servait les autres. Le soir, il a eu mal au ventre et il a vomi deux fois. »*

**Corrigé.**

**Ce qui va.** L''histoire est concrète, située, vraisemblable. Les temps sont
corrects : imparfait pour le décor, passé composé pour les actions.

**Ce qui manque, et c''est l''essentiel : la phrase de rattachement.** Le récit
s''arrête sur le vomissement, et le lecteur doit deviner tout seul le lien avec
la thèse. Dans une copie de BEPC, ce qui n''est pas écrit n''est pas compté.

**Ce qui est en trop.** *Ma grand-mère n''a rien vu parce qu''elle servait les
autres* n''ajoute rien à la démonstration : cela désigne une responsable, alors
que le sujet porte sur l''hygiène. *Il faisait très chaud* non plus. Deux lignes
à couper, qui laisseront la place au rattachement.

**Fin réécrite :**

> *« …Le soir, il a eu mal au ventre et il a vomi deux fois. Ce que montre
> cette histoire, c''est qu''il ne suffit pas de savoir qu''il faut se laver les
> mains : encore faut-il que quelqu''un le rappelle au moment où l''on s''assoit.
> Un geste d''hygiène qui dépend de la seule mémoire d''un enfant de sept ans
> n''est pas un geste acquis. »*

Trois lignes de plus, et l''anecdote est devenue un argument. Remarque le retour
au présent : *montre*, *suffit*, *dépend*, *est*. On a quitté le récit.
', NULL, 15),
    (v_chapitre_id, 'Quiz du chapitre 31', 8, 'quiz', '{
  "titre": "Vérifie que tu as compris",
  "questions": [
    {
      "question": "Quels sont les trois mouvements d''une introduction ?",
      "choix": [
        "Thèse, antithèse, synthèse",
        "Le sujet amené, le sujet posé, le sujet divisé",
        "Bilan, réponse, ouverture",
        "Qui, quoi, pourquoi"
      ],
      "bonne": 1,
      "explication": "Bilan, réponse et ouverture sont les trois mouvements de la conclusion. L''introduction amène, pose et divise."
    },
    {
      "question": "Pourquoi ne jamais commencer par « Depuis la nuit des temps » ?",
      "choix": [
        "C''est trop long",
        "Parce que la formule est creuse : rien de ce que tu traiteras ne remonte à la nuit des temps, et le correcteur l''a lue cent fois dans la journée",
        "Parce que c''est du niveau familier",
        "Parce que c''est au passé"
      ],
      "bonne": 1,
      "explication": "Trois autres sont à bannir pour la même raison : « de nos jours, le monde évolue », « l''homme est un être social », « tout le monde sait que »."
    },
    {
      "question": "Que doit contenir le sujet posé ?",
      "choix": [
        "Le sujet recopié mot pour mot",
        "La question reformulée avec tes mots, et ta thèse annoncée",
        "Un premier argument",
        "Un exemple"
      ],
      "bonne": 1,
      "explication": "Recopier le libellé montre qu''on ne l''a pas compris. Et une argumentation dont on ignore où elle va est illisible : la thèse s''annonce dès l''introduction."
    },
    {
      "question": "Qu''est-ce qui distingue un bilan d''un sommaire, en conclusion ?",
      "choix": [
        "Rien",
        "Le bilan dit ce que les parties ont établi et contient un « donc » ; le sommaire se contente de réciter le plan",
        "Le bilan est plus long",
        "Le sommaire est interdit"
      ],
      "bonne": 1,
      "explication": "« Dans une première partie, nous avons vu… » est un sommaire. « La télévision apporte donc une ouverture, mais elle la fait payer en heures de sommeil » est un bilan."
    },
    {
      "question": "Qu''est-ce qu''une mauvaise ouverture ?",
      "choix": [
        "Une question précise sur un sujet voisin",
        "« L''avenir nous le dira », qui ne dit rien — ou un nouvel argument introduit par « d''ailleurs »",
        "Une question qu''on pourrait traiter",
        "Une ouverture courte"
      ],
      "bonne": 1,
      "explication": "Si tu n''as pas de bonne ouverture, arrête-toi à la réponse : une conclusion en deux mouvements nets vaut mieux qu''une conclusion en trois dont le dernier est creux."
    },
    {
      "question": "Qu''est-ce qui transforme une anecdote en argument ?",
      "choix": [
        "Sa longueur",
        "La phrase de rattachement, qui dit ce que l''histoire prouve",
        "Le fait qu''elle soit vraie",
        "Les noms des personnages"
      ],
      "bonne": 1,
      "explication": "Un récit qui s''arrête à sa dernière phrase n''est qu''une anecdote. « Ce que montre cette histoire, c''est que… » est la phrase qui en fait une preuve, et dans une copie, ce qui n''est pas écrit n''est pas compté."
    },
    {
      "question": "Quelle doit être la longueur d''un récit dans un devoir argumentatif ?",
      "choix": [
        "Une page",
        "Six à huit lignes : au-delà, le lecteur oublie pourquoi tu racontes",
        "Trois mots",
        "Aussi long que possible"
      ],
      "bonne": 1,
      "explication": "On garde ce qui sert la démonstration et on coupe le reste — les noms, les détails pittoresques, les dialogues. La place gagnée sert au rattachement."
    },
    {
      "question": "Quels temps emploie-t-on dans un paragraphe qui raconte pour argumenter ?",
      "choix": [
        "Le présent partout",
        "Présent pour l''argumentation, imparfait pour le décor, passé composé ou passé simple pour les actions, puis retour au présent",
        "Le passé simple partout",
        "Le futur"
      ],
      "bonne": 1,
      "explication": "Trois systèmes de temps dans un seul paragraphe, chacun à sa place. C''est exactement ce que vérifie le critère de correction linguistique."
    }
  ]
}', NULL, 5);

  RAISE NOTICE '5 leçons ajoutées au chapitre 31, Introduire et conclure une argumentation, raconter pour argumenter.';
END $fr3$;
