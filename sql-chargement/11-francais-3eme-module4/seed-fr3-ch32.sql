-- ---------------------------------------------------------------------------
-- M'Andal — Français, classe de 3ème
-- Chapitre 32 : Commenter une image et introduire une citation à l'oral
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
  WHERE programme_id = v_programme_id AND ordre = 32;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Commenter une image et introduire une citation à l''oral', 32, 'Module 4 : Bien-être et santé')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 32 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 32 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Lire une image avant d''en parler', 1, 'texte', '
Dernier chapitre du module, et c''est celui de l''expression orale. Deux
exercices qui reviennent sans cesse : **commenter une image** et **introduire
une citation**.

Commenter une image paraît facile — on la voit, donc on peut en parler. C''est
précisément le piège : on la voit si vite qu''on saute à l''interprétation sans
avoir regardé.

### Quatre étapes, et jamais dans le désordre

**ÉTAPE 1 — IDENTIFIER.** Une phrase, pas plus.

> De quelle sorte d''image s''agit-il ? Une photographie, un dessin, une
> affiche, une caricature, une publicité, une couverture ?
> Qui l''a faite, pour qui, et où la voit-on ?

Une affiche du ministère de la Santé collée dans un dispensaire ne se lit pas
comme une publicité dans un journal. Le support donne déjà la moitié de
l''intention.

**ÉTAPE 2 — DÉCRIRE.** Du **premier plan** vers l''**arrière-plan**.

> Qui ou quoi occupe le devant ? Que voit-on derrière ? Quelles couleurs ?
> D''où vient la lumière ? Y a-t-il du texte, et où est-il placé ?

Une seule consigne, et elle est dure à tenir : **décrire, pas interpréter**. Tu
ne dis pas « une femme inquiète » — *inquiète* est déjà une interprétation. Tu
dis « une femme dont les sourcils sont froncés et qui regarde hors du cadre ».

**ÉTAPE 3 — ANALYSER.** Tu cherches les **choix** de celui qui a fait l''image.

> Où l''œil va-t-il en premier, et pourquoi ?
> Qu''est-ce qui est grand, qu''est-ce qui est petit ?
> Qu''est-ce qui est au centre, qu''est-ce qui est au bord ?
> Quelles oppositions : clair et sombre, net et flou, haut et bas, plein et
> vide ?

Une image n''est jamais un accident. Chaque élément y a été placé.

**ÉTAPE 4 — INTERPRÉTER.** Et seulement maintenant.

> Que veut-elle me faire penser, ressentir, faire ?

Avec une règle absolue : **chaque affirmation s''appuie sur un détail relevé à
l''étape 2**. Pas de « cette image veut nous dire que la santé est importante »
tout seul. Mais : « La moustiquaire occupe tout le haut de l''affiche et l''enfant
dort dessous, à l''abri ; le moustique, lui, est dessiné dehors, minuscule et
repoussé dans un coin. L''affiche ne dit pas que le paludisme est grave : elle
dit qu''il est tenu à distance par un geste simple. »

### La faute qui revient toujours

Commencer par l''étape 4. L''élève regarde trois secondes, dit ce qu''il croit
comprendre, et n''a plus rien à ajouter pendant les deux minutes qui restent.

Les étapes 2 et 3 ne sont pas des préliminaires. Elles sont la matière de ton
exposé : c''est là que tu trouves ce que tu vas dire.

### Le vocabulaire minimum

Quelques mots que le jury attend, et qui ne coûtent rien à apprendre :

> **le premier plan, le second plan, l''arrière-plan** — la profondeur ;
> **le cadre, le hors-champ** — ce qu''on voit, ce qu''on devine ;
> **la composition** — comment les éléments sont disposés ;
> **le plan rapproché, le gros plan, le plan d''ensemble** — la distance ;
> **la plongée** (vue d''en haut) et la **contre-plongée** (vue d''en bas) —
> et elles ne sont jamais neutres : la plongée écrase, la contre-plongée
> grandit ;
> **le slogan, l''accroche, le logo** — pour les affiches.

---

### Exercice corrigé

*Un élève commente une affiche de prévention. Voici ce qu''il dit. Corrige son
plan.*

> *« Cette affiche veut nous dire qu''il faut se protéger du paludisme. On voit
> un enfant qui dort. C''est important de dormir sous une moustiquaire. Voilà. »*

**Corrigé.**

Trois choses à dire, et la dernière est la plus utile.

**Il a commencé par l''étape 4.** *Cette affiche veut nous dire* est une
interprétation, et elle arrive en première phrase. Tout ce qui suit ne peut
plus que la répéter.

**Il n''a pas identifié l''image.** Qui l''a faite ? Un ministère, une ONG, un
laboratoire ? Où est-elle affichée ? Une phrase manquait, et elle aurait donné
le cadre de tout le reste.

**Il n''a pas décrit.** « On voit un enfant qui dort » est tout ce qu''il a relevé
en trois phrases. Or c''est là qu''était sa matière : la taille de la
moustiquaire, sa place dans le cadre, les couleurs, le moustique s''il y en a
un, le slogan, le logo, le visage de l''enfant.

**Plan corrigé, en quatre phrases :**

> *« C''est une affiche de sensibilisation, éditée par le ministère de la Santé,
> et on la voit dans les dispensaires. Au premier plan, un enfant dort sur une
> natte, sous une moustiquaire blanche qui occupe tout le haut de l''image ; à
> l''arrière-plan, la nuit, et un moustique dessiné très petit, à l''extérieur du
> voile. Le regard va d''abord à la moustiquaire, parce qu''elle est claire sur
> un fond sombre et qu''elle couvre plus de la moitié de la surface. L''affiche
> ne cherche donc pas à faire peur : elle montre la protection plutôt que le
> danger, et c''est ce qui la distingue des affiches qui montrent des malades. »*

Même durée, et quatre fois plus de contenu. Il n''a pas fallu plus
d''intelligence : il a fallu l''ordre.
', NULL, 15),
    (v_chapitre_id, 'Commenter une image, et introduire une citation', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 350" width="580" height="350">
<rect width="580" height="350" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Commenter une image : quatre étapes, et toujours dans cet ordre</text>

<rect x="20" y="40" width="130" height="126" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.3"/>
<text x="85" y="60" text-anchor="middle" font-size="10" font-weight="700" fill="#1e3a8a">1. IDENTIFIER</text>
<text x="32" y="80" font-size="8" fill="#1e40af">quelle sorte d&apos;image ?</text>
<text x="32" y="94" font-size="8" fill="#1e40af">affiche, photo, dessin,</text>
<text x="32" y="106" font-size="8" fill="#1e40af">caricature, publicité</text>
<text x="32" y="124" font-size="8" fill="#1e40af">qui l&apos;a faite ?</text>
<text x="32" y="136" font-size="8" fill="#1e40af">pour qui ? où la voit-on ?</text>
<text x="32" y="156" font-size="8" font-style="italic" fill="#475569">une phrase suffit</text>

<rect x="158" y="40" width="130" height="126" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.3"/>
<text x="223" y="60" text-anchor="middle" font-size="10" font-weight="700" fill="#14532d">2. DÉCRIRE</text>
<text x="170" y="80" font-size="8" fill="#166534">du premier plan</text>
<text x="170" y="92" font-size="8" fill="#166534">vers l&apos;arrière-plan</text>
<text x="170" y="110" font-size="8" fill="#166534">qui ? quoi ? où ?</text>
<text x="170" y="124" font-size="8" fill="#166534">les couleurs, la lumière</text>
<text x="170" y="138" font-size="8" fill="#166534">le texte s&apos;il y en a</text>
<text x="170" y="156" font-size="8" font-weight="700" fill="#15803d">décrire, pas interpréter</text>

<rect x="296" y="40" width="130" height="126" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="361" y="60" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">3. ANALYSER</text>
<text x="308" y="80" font-size="8" fill="#92400e">où va l&apos;œil en premier ?</text>
<text x="308" y="94" font-size="8" fill="#92400e">qu&apos;est-ce qui est grand ?</text>
<text x="308" y="106" font-size="8" fill="#92400e">qu&apos;est-ce qui est au centre ?</text>
<text x="308" y="124" font-size="8" fill="#92400e">quelles oppositions ?</text>
<text x="308" y="138" font-size="8" fill="#92400e">clair/sombre, grand/petit</text>
<text x="308" y="156" font-size="8" font-style="italic" fill="#475569">les choix du créateur</text>

<rect x="434" y="40" width="126" height="126" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="1.3"/>
<text x="497" y="60" text-anchor="middle" font-size="10" font-weight="700" fill="#831843">4. INTERPRÉTER</text>
<text x="446" y="80" font-size="8" fill="#9d174d">que veut-elle me faire</text>
<text x="446" y="92" font-size="8" fill="#9d174d">penser, ressentir, faire ?</text>
<text x="446" y="110" font-size="8" fill="#9d174d">chaque affirmation</text>
<text x="446" y="124" font-size="8" fill="#9d174d">s&apos;appuie sur un détail</text>
<text x="446" y="138" font-size="8" fill="#9d174d">relevé à l&apos;étape 2</text>
<text x="446" y="156" font-size="8" font-weight="700" fill="#be185d">et seulement là</text>

<rect x="20" y="182" width="540" height="72" rx="6" fill="#1e293b"/>
<text x="290" y="202" text-anchor="middle" font-size="11" font-weight="700" fill="#ffffff">LA FAUTE QUI REVIENT TOUJOURS</text>
<text x="290" y="222" text-anchor="middle" font-size="9" fill="#cbd5e1">Commencer par l&apos;étape 4. « Cette affiche veut nous dire que la santé est importante » — et rien d&apos;autre.</text>
<text x="290" y="240" text-anchor="middle" font-size="9" font-style="italic" fill="#94a3b8">On ne peut pas prouver une interprétation qu&apos;on n&apos;a pas préparée par une description.</text>

<rect x="20" y="266" width="540" height="80" rx="6" fill="#eff6ff" stroke="#2563eb" stroke-width="1.3"/>
<text x="290" y="284" text-anchor="middle" font-size="10" font-weight="700" fill="#1e3a8a">INTRODUIRE UNE CITATION À L&apos;ORAL : QUATRE ÉLÉMENTS</text>
<text x="52" y="304" font-size="8.5" fill="#1e40af">1. QUI l&apos;a dit</text>
<text x="190" y="304" font-size="8.5" fill="#1e40af">2. QUAND, ou dans quel livre</text>
<text x="400" y="304" font-size="8.5" fill="#1e40af">3. les mots EXACTS</text>
<text x="52" y="322" font-size="8.5" fill="#1e40af">4. POURQUOI elle vient ici — et c&apos;est le seul des quatre que tout le monde oublie</text>
<text x="290" y="340" text-anchor="middle" font-size="8" font-style="italic" fill="#475569">Une citation lâchée sans rattachement ne prouve rien : elle décore.</text>
</svg>', NULL, 5),
    (v_chapitre_id, 'Introduire une citation, à l''oral comme à l''écrit', 4, 'texte', '
Une citation bien amenée vaut des points. Une citation lâchée au milieu d''un
paragraphe n''en vaut aucun, et donne même l''impression qu''on récite.

### Les quatre éléments

> **1. QUI l''a dit.** Le nom, et si tu le sais, ce qu''était cette personne.
> **2. QUAND, ou dans quel ouvrage.** Une date, un titre, une circonstance.
> **3. LES MOTS EXACTS**, entre guillemets à l''écrit, marqués par une pause à
> l''oral.
> **4. POURQUOI elle vient ici.** Ce qu''elle apporte à ton propos.

Les trois premiers, tout le monde les donne. **Le quatrième est celui que tout
le monde oublie**, et c''est le seul qui compte vraiment.

> *Citation non rattachée :* « Comme disait Nelson Mandela, "l''éducation est
> l''arme la plus puissante pour changer le monde". » — et l''élève passe à autre
> chose. La citation décore.
>
> *Citation rattachée :* « Nelson Mandela, qui avait passé vingt-sept ans en
> prison avant de devenir président, disait que "l''éducation est l''arme la plus
> puissante pour changer le monde". Il ne parlait pas de diplômes : il parlait
> d''une arme, c''est-à-dire d''un moyen de se défendre. Et c''est bien ce dont il
> s''agit ici : un élève qui comprend comment se transmet une maladie n''a plus
> besoin qu''on le protège. »

Deux phrases de plus, et la citation sert enfin à quelque chose.

### Les formules d''introduction

Varie-les. Répéter *comme disait* trois fois dans un exposé s''entend.

> *Comme l''écrivait X dans…*
> *X affirmait que…*
> *Pour reprendre la formule de X…*
> *C''est ce que rappelait X lorsqu''il disait…*
> *X a eu cette phrase, que je trouve juste :…*

### Trois règles de probité

**On ne déforme pas.** Si tu n''es pas sûr des mots exacts, ne mets pas de
guillemets : écris *X a dit en substance que…*. Un correcteur qui connaît la
citation et la voit déformée entre guillemets ne te fera plus confiance.

**On n''invente pas d''auteur.** Attribuer une phrase à un grand nom parce que
cela fait sérieux est le genre de risque qui ne rapporte rien et peut coûter
cher.

**On ne cite pas ce qu''on ne comprend pas.** Une citation qu''on ne peut pas
expliquer en une phrase est une citation qu''il ne faut pas employer.

### À l''oral, trois gestes en plus

**La pause.** Avant et après la citation, un silence d''une seconde. C''est lui
qui remplace les guillemets. Sans pause, le jury n''entend pas que tu cites.

**Le changement de voix.** Très léger : un peu plus lent, un peu plus net. Pas
une imitation.

**Le regard.** Tu peux lire une citation sur ta fiche — personne ne te demande
de la savoir par cœur — mais tu relèves les yeux juste après, pour la phrase de
rattachement. C''est elle que le jury doit recevoir en te regardant.

---

### Exercice corrigé

*Un élève veut employer cette citation dans un exposé sur l''hygiène :
« Mieux vaut prévenir que guérir. » Voici sa phrase. Améliore-la.*

> *« Comme on dit, mieux vaut prévenir que guérir, donc il faut se laver les
> mains. »*

**Corrigé.**

Quatre défauts, et chacun a sa correction.

**Aucun auteur.** *Comme on dit* n''est pas une source. Ici, il se trouve que
c''est un proverbe : il faut alors le dire — *un proverbe que tout le monde
connaît* — plutôt que de faire croire à une citation d''auteur.

**Aucune pause marquée.** À l''écrit, les guillemets manquent ; à l''oral, la
citation se noierait dans la phrase.

**Aucun rattachement.** *Donc il faut se laver les mains* n''explique pas le
lien : ce *donc* saute l''étape où l''on dit ce que la citation apporte.

**Le proverbe n''est pas expliqué.** Que veut dire *prévenir* ici, concrètement ?

**Version améliorée :**

> *« Il existe un proverbe que tout le monde connaît : "mieux vaut prévenir que
> guérir." On le répète si souvent qu''on ne l''entend plus. Pourtant il dit une
> chose précise : qu''un geste qui coûte dix secondes aujourd''hui évite un
> traitement qui coûtera dix jours demain. Se laver les mains avant de manger,
> c''est exactement cela — dix secondes contre dix jours. »*

Le proverbe est annoncé, cité, expliqué, puis rattaché au sujet par un exemple
chiffré. Et remarque la troisième phrase : *on le répète si souvent qu''on ne
l''entend plus*. Reconnaître qu''une citation est usée et lui redonner son sens
est l''une des choses qui impressionnent le plus un jury.
', NULL, 15),
    (v_chapitre_id, 'Tenir une minute devant un jury', 6, 'texte', '
L''épreuve orale du BEPC est courte. Tu passes quelques minutes, souvent moins
que tu ne crois, et ce qui se joue tient dans les trente premières secondes.

### Ce que le jury évalue réellement

Trois choses, dans cet ordre d''importance :

> **est-ce que c''est organisé ?** On doit entendre un plan, même minuscule.
> **est-ce que c''est appuyé ?** Chaque affirmation doit reposer sur quelque
> chose — un détail de l''image, un chiffre, un fait.
> **est-ce que c''est audible ?** Le débit, le volume, le regard.

Remarque l''ordre : la langue vient après l''organisation. Un exposé bien
construit avec deux fautes d''accord vaut mieux qu''un exposé impeccable qui
part dans tous les sens.

### Le plan en une minute

Pour commenter une image en une minute, voici la répartition qui marche :

> **10 secondes** — j''identifie : quelle image, de qui, pour qui.
> **25 secondes** — je décris : premier plan, arrière-plan, couleurs, texte.
> **15 secondes** — j''analyse : ce qui attire l''œil, et pourquoi.
> **10 secondes** — j''interprète : ce que l''image veut, appuyé sur un détail.

Soixante secondes. Si tu dépasses, c''est presque toujours la description qui a
débordé : on peut décrire une image pendant dix minutes.

### Les cinq défauts qui s''entendent

**Le débit.** Le trac fait parler vite. Compte mentalement une seconde avant de
commencer : cela suffit souvent à poser le rythme.

**Les « euh ».** Ils ne se corrigent pas en décidant de ne plus en faire. Ils se
corrigent en acceptant le silence : un silence d''une seconde s''entend bien
mieux qu''un *euh* d''une seconde.

**Le regard sur la feuille.** Tu as le droit d''avoir une fiche. Tu n''as pas le
droit de la lire. Écris dessus des mots, pas des phrases : des phrases, on les
lit ; des mots, on les développe.

**La voix qui tombe en fin de phrase.** Très fréquent, et cela donne
l''impression que tu n''y crois pas toi-même. Garde le volume jusqu''au point.

**La conclusion absente.** Beaucoup d''exposés s''arrêtent parce que le temps est
écoulé. Garde dix secondes pour une dernière phrase qui referme : *« Voilà
pourquoi je pense que cette affiche est efficace. »*

### Préparer en cinq minutes

Si l''on te laisse cinq minutes de préparation, ne rédige rien. Écris sur ta
fiche :

> une ligne pour chacune des quatre étapes ;
> trois ou quatre **mots-clés** par étape, pas davantage ;
> ta première phrase, celle-là rédigée en entier — c''est la seule ;
> ta dernière phrase, rédigée aussi.

Première et dernière phrases rédigées, le reste en mots-clés : c''est la fiche
qui donne à la fois de la sécurité et de la liberté.

### Et si le jury pose une question ?

Trois règles, vues au chapitre 24, et elles valent toujours :

> **laisse finir la question** avant de répondre ;
> **reformule-la** en une demi-phrase, pour vérifier que tu as compris et pour
> te donner le temps de penser ;
> **si tu ne sais pas, dis-le**, et propose ce que tu sais à la place. Inventer
> s''entend immédiatement, et coûte plus cher que l''aveu.

---

### Exercice corrigé

*Voici la fiche de préparation d''un élève pour commenter une affiche de
vaccination. Dis ce qui ne va pas, et refais-la.*

> *« Cette affiche est une affiche sur la vaccination qui a été faite par le
> ministère de la Santé du Cameroun pour inciter les mamans à faire vacciner
> leurs enfants contre les maladies de l''enfance comme la rougeole et la
> poliomyélite qui peuvent être très graves et même mortelles si on ne fait
> rien… »*

**Corrigé.**

**Le défaut est unique, et il est fatal : c''est une fiche rédigée.** L''élève va
la lire, le jury l''entendra, et il perdra le regard et le naturel d''un coup.

Deux défauts secondaires suivent du premier. La phrase n''en finit pas — cinq
propositions coordonnées, aucun point — ce qui est le signe d''une rédaction
faite au fil de la pensée. Et l''étape de description est absente : on ne sait
toujours pas ce qu''on voit sur l''affiche.

**Fiche refaite :**

> *Première phrase (rédigée) :* « C''est une affiche de vaccination du ministère
> de la Santé, du genre qu''on voit à l''entrée des centres de santé. »
>
> *Décrire :* mère — enfant sur le bras — carnet jaune — infirmière à droite —
> fond clair — slogan en haut.
>
> *Analyser :* l''œil va au carnet, le seul objet jaune — infirmière plus petite
> que la mère — personne ne pleure.
>
> *Interpréter :* montre un geste ordinaire, pas un acte médical — rassure
> plutôt qu''alerte.
>
> *Dernière phrase (rédigée) :* « L''affiche ne cherche pas à faire peur : elle
> cherche à rendre le geste banal, et c''est sans doute plus efficace. »

Deux phrases écrites, quinze mots-clés. L''élève a tout ce qu''il lui faut, et
rien à lire.
', NULL, 15),
    (v_chapitre_id, 'Quiz du chapitre 32', 8, 'quiz', '{
  "titre": "Vérifie que tu as compris",
  "questions": [
    {
      "question": "Quelles sont les quatre étapes du commentaire d''image, dans l''ordre ?",
      "choix": [
        "Interpréter, décrire, analyser, conclure",
        "Identifier, décrire, analyser, interpréter",
        "Décrire, interpréter, identifier, analyser",
        "Regarder, aimer, expliquer, juger"
      ],
      "bonne": 1,
      "explication": "L''ordre n''est pas décoratif : les étapes 2 et 3 fournissent la matière de l''étape 4. Commencer par interpréter laisse sans rien à dire pour le reste du temps."
    },
    {
      "question": "« Une femme inquiète » : pourquoi cette expression n''a-t-elle pas sa place dans la description ?",
      "choix": [
        "Elle est trop courte",
        "« Inquiète » est déjà une interprétation : on décrit des sourcils froncés et un regard hors cadre, et on interprète après",
        "Elle est familière",
        "Elle est au féminin"
      ],
      "bonne": 1,
      "explication": "Décrire, c''est dire ce qu''on voit. Interpréter, c''est dire ce que cela signifie. Mélanger les deux fait perdre la preuve sur laquelle l''interprétation devait s''appuyer."
    },
    {
      "question": "Que fait une contre-plongée à son sujet ?",
      "choix": [
        "Elle l''écrase",
        "Elle le grandit : la vue d''en bas donne de la puissance, là où la plongée écrase",
        "Rien de particulier",
        "Elle le floute"
      ],
      "bonne": 1,
      "explication": "Aucun angle de prise de vue n''est neutre, et le jury attend ce vocabulaire : premier plan, arrière-plan, cadre, composition, plongée, contre-plongée, gros plan."
    },
    {
      "question": "Quels sont les quatre éléments d''une citation bien introduite ?",
      "choix": [
        "Le nom, la date, les guillemets, la page",
        "Qui l''a dit, quand ou dans quel ouvrage, les mots exacts, et pourquoi elle vient ici",
        "L''auteur, le titre, l''éditeur, l''année",
        "Une pause, un regard, un geste, un silence"
      ],
      "bonne": 1,
      "explication": "Le quatrième est celui que tout le monde oublie, et c''est le seul qui compte vraiment : sans rattachement, la citation décore et ne prouve rien."
    },
    {
      "question": "Tu n''es pas sûr des mots exacts d''une citation. Que fais-tu ?",
      "choix": [
        "Tu l''écris quand même entre guillemets",
        "Tu écris « X a dit en substance que… », sans guillemets",
        "Tu l''inventes",
        "Tu changes de citation sans rien dire"
      ],
      "bonne": 1,
      "explication": "Un correcteur qui connaît la citation et la voit déformée entre guillemets ne te fera plus confiance sur le reste de la copie. Et on ne cite jamais ce qu''on ne peut pas expliquer en une phrase."
    },
    {
      "question": "À l''oral, qu''est-ce qui remplace les guillemets ?",
      "choix": [
        "Un geste de la main",
        "Une pause d''une seconde avant et après, et un très léger changement de voix",
        "Le mot « citation »",
        "Rien, on ne peut pas citer à l''oral"
      ],
      "bonne": 1,
      "explication": "Sans la pause, le jury n''entend pas que tu cites. Et tu relèves les yeux juste après, pour la phrase de rattachement : c''est elle que le jury doit recevoir en te regardant."
    },
    {
      "question": "Qu''est-ce que le jury évalue en premier dans un exposé oral ?",
      "choix": [
        "La correction de la langue",
        "L''organisation : on doit entendre un plan, même minuscule",
        "La beauté de la voix",
        "La longueur"
      ],
      "bonne": 1,
      "explication": "L''ordre est : organisé, appuyé, audible. Un exposé bien construit avec deux fautes d''accord vaut mieux qu''un exposé impeccable qui part dans tous les sens."
    },
    {
      "question": "Comment faut-il préparer sa fiche en cinq minutes ?",
      "choix": [
        "En rédigeant tout l''exposé",
        "En notant des mots-clés pour chaque étape, et en rédigeant seulement la première et la dernière phrase",
        "En n''écrivant rien",
        "En recopiant le sujet"
      ],
      "bonne": 1,
      "explication": "Des phrases, on les lit ; des mots, on les développe. Première et dernière phrases rédigées donnent la sécurité, les mots-clés donnent la liberté."
    }
  ]
}', NULL, 5);

  RAISE NOTICE '5 leçons ajoutées au chapitre 32, Commenter une image et introduire une citation à l''oral.';
END $fr3$;
