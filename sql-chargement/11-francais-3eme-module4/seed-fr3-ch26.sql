-- ---------------------------------------------------------------------------
-- M'Andal — Français, classe de 3ème
-- Chapitre 26 : Les figures de style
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
  WHERE programme_id = v_programme_id AND ordre = 26;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les figures de style', 26, 'Module 4 : Bien-être et santé')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 26 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 26 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les figures d''analogie : rapprocher pour faire voir', 1, 'texte', '
Les **figures de style** sont des façons particulières d''employer les mots pour
produire un effet. Elles tombent à chaque session du BEPC, et presque toujours
sous la même forme : *relevez une figure de style et expliquez son effet.*

Il y en a des dizaines. Nous allons les ranger en **quatre familles**, et tu
n''auras plus à les apprendre une par une.

### Première famille : on rapproche deux réalités

C''est la famille la plus employée, et la plus belle.

**LA COMPARAISON** rapproche deux termes à l''aide d''un **outil de
comparaison** : *comme, tel, semblable à, pareil à, ressembler à, on dirait*.

> Cet homme est fort **comme** un lion.
> Ses mains tremblaient **comme** des feuilles.

Quatre éléments à repérer, et l''examen les demande :

> le **comparé** — ce dont on parle : *cet homme*
> le **comparant** — ce à quoi on le compare : *un lion*
> l''**outil** : *comme*
> le **point commun** : *fort*

**LA MÉTAPHORE** fait le même rapprochement, **sans outil de comparaison**.

> Cet homme est **un lion**.
> Un océan de sable. La flamme de ses yeux.

C''est plus fort, parce que les deux réalités ne sont plus rapprochées : elles
sont identifiées. Le lecteur fait lui-même le chemin, et ce qu''il trouve seul
le frappe davantage.

*Une **métaphore filée** est une métaphore prolongée sur plusieurs phrases :*
> « Un pays sans forêt est un corps sans poumon : il respire encore un moment,
> puis il s''arrête. »

*Tu l''as rencontrée au chapitre 14. Le signaler quand tu la repères vaut un
point de plus.*

**LA PERSONNIFICATION** donne à une chose ou à un animal des qualités
humaines.

> La ville **étouffe**. Le vent **gémissait** dans les tôles.
> La fièvre l''a **saisi** et ne l''a plus **lâché**.

**L''ALLÉGORIE** représente une idée abstraite par une figure concrète.

> la Mort en squelette armé d''une faux
> la Justice en femme aux yeux bandés tenant une balance

### Comment les distinguer : l''outil

C''est tout ce qu''il faut regarder.

> Il y a *comme*, *tel*, *semblable à* → **comparaison**
> Il n''y en a pas → **métaphore**
> Le sujet est une chose, et le verbe est humain → **personnification**

*Erreur classique : appeler « métaphore » une comparaison. Cherche l''outil.
S''il est là, c''est une comparaison, et rien d''autre.*

### Pourquoi elles sont si efficaces

Parce qu''elles **font voir**. Et ce qui se voit convainc mieux que ce qui se
démontre — tu l''as déjà constaté au chapitre 14 avec « une ville sans caniveaux
est un corps sans veines ».

Dans le domaine de la santé, elles sont partout, et elles font travailler les
campagnes de sensibilisation :

> « Le moustique est un assassin silencieux. » — métaphore
> « La maladie s''installe comme un locataire qui ne paie pas. » — comparaison
> « Le paludisme frappe quand on dort. » — personnification

---

**Exercice corrigé**

*Identifier la figure, puis relever le comparé, le comparant et le point
commun.*

*1. « Ses mains tremblaient comme des feuilles dans le vent. »*
*2. « La fièvre est un feu qui dévore de l''intérieur. »*
*3. « La douleur le réveilla, s''assit à son chevet et attendit le jour. »*
*4. « Cet enfant est un vrai petit lion. »*

**Correction.**

*1.* **Comparaison**, reconnaissable à l''outil *comme*.

> comparé : **ses mains**
> comparant : **des feuilles dans le vent**
> outil : **comme**
> point commun : **le tremblement**

*2.* **Métaphore**. Il n''y a aucun outil de comparaison : la fièvre **est** un
feu.

> comparé : **la fièvre**
> comparant : **un feu**
> point commun : **la brûlure, la consumation**

*Et la métaphore est ici filée par la relative « qui dévore de l''intérieur » :
le feu continue d''agir dans la phrase. On peut le signaler.*

*3.* **Personnification**. La douleur reçoit trois verbes humains : *réveilla*,
*s''assit*, *attendit*. Elle est traitée comme une personne qui entre dans la
chambre et veille le malade.

*L''effet est remarquable : en donnant un corps à la douleur, l''auteur la rend
présente, et il dit la longueur de la nuit sans jamais employer le mot « nuit
longue ».*

*4.* **Métaphore**, et non comparaison — beaucoup d''élèves s''y trompent à cause
du mot *vrai*.

> comparé : **cet enfant**
> comparant : **un petit lion**
> point commun : **le courage, ou la vivacité**

*Attention : « vrai » n''est pas un outil de comparaison. Les outils sont :
comme, tel, semblable à, pareil à, ressembler à, on dirait, ainsi que. Si tu
n''en trouves aucun, c''est une métaphore.*
', NULL, 26),
    (v_chapitre_id, 'Figure : les quatre familles de figures', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 340" width="580" height="340">
<rect width="580" height="340" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Les quatre familles de figures de style</text>

<rect x="20" y="40" width="268" height="82" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.4"/>
<text x="36" y="58" font-size="10" font-weight="700" fill="#1e3a8a">1. LES FIGURES D&apos;ANALOGIE</text>
<text x="36" y="74" font-size="8.5" fill="#1e40af">on rapproche deux réalités</text>
<text x="36" y="88" font-size="8.5" fill="#1e40af">comparaison · métaphore · personnification</text>
<text x="36" y="104" font-size="8" font-style="italic" fill="#475569">« cet homme est un lion » — métaphore</text>
<text x="36" y="116" font-size="8" font-style="italic" fill="#475569">« comme un lion » — comparaison</text>

<rect x="296" y="40" width="264" height="82" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.4"/>
<text x="312" y="58" font-size="10" font-weight="700" fill="#14532d">2. LES FIGURES D&apos;INSISTANCE</text>
<text x="312" y="74" font-size="8.5" fill="#166534">on amplifie, on répète</text>
<text x="312" y="88" font-size="8.5" fill="#166534">hyperbole · anaphore · gradation · accumulation</text>
<text x="312" y="104" font-size="8" font-style="italic" fill="#475569">« je meurs de faim » — hyperbole</text>
<text x="312" y="116" font-size="8" font-style="italic" fill="#475569">« il court, il vole, il disparaît » — gradation</text>

<rect x="20" y="130" width="268" height="82" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.4"/>
<text x="36" y="148" font-size="10" font-weight="700" fill="#78350f">3. LES FIGURES D&apos;ATTÉNUATION</text>
<text x="36" y="164" font-size="8.5" fill="#92400e">on adoucit, on dit moins</text>
<text x="36" y="178" font-size="8.5" fill="#92400e">euphémisme · litote</text>
<text x="36" y="194" font-size="8" font-style="italic" fill="#475569">« il nous a quittés » — euphémisme</text>
<text x="36" y="206" font-size="8" font-style="italic" fill="#475569">« ce n&apos;est pas mauvais » — litote</text>

<rect x="296" y="130" width="264" height="82" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="1.4"/>
<text x="312" y="148" font-size="10" font-weight="700" fill="#831843">4. LES FIGURES D&apos;OPPOSITION</text>
<text x="312" y="164" font-size="8.5" fill="#9d174d">on rapproche deux contraires</text>
<text x="312" y="178" font-size="8.5" fill="#9d174d">antithèse · oxymore · chiasme · ironie</text>
<text x="312" y="194" font-size="8" font-style="italic" fill="#475569">« une obscure clarté » — oxymore</text>
<text x="312" y="206" font-size="8" font-style="italic" fill="#475569">« la vie et la mort » — antithèse</text>

<rect x="20" y="224" width="540" height="100" rx="6" fill="#1e293b"/>
<text x="290" y="244" text-anchor="middle" font-size="11" font-weight="700" fill="#ffffff">LE MOULE DE RÉPONSE, QUATRE MOUVEMENTS</text>
<text x="44" y="264" font-size="9" fill="#cbd5e1">1. je NOMME la figure</text>
<text x="300" y="264" font-size="9" fill="#cbd5e1">3. j&apos;explique COMMENT elle fonctionne</text>
<text x="44" y="282" font-size="9" fill="#cbd5e1">2. je CITE entre guillemets, avec la ligne</text>
<text x="300" y="282" font-size="9" fill="#cbd5e1">4. je dis l&apos;EFFET produit sur le lecteur</text>
<line x1="44" y1="292" x2="536" y2="292" stroke="#475569"/>
<text x="290" y="310" text-anchor="middle" font-size="9" font-style="italic" fill="#94a3b8">Nommer sans dire l&apos;effet ne vaut que la moitié des points. C&apos;est l&apos;erreur la plus fréquente.</text>
</svg>', NULL, 5),
    (v_chapitre_id, 'Les trois autres familles', 4, 'texte', '
### Deuxième famille : on insiste

Ces figures servent à **amplifier**, à faire porter.

**L''HYPERBOLE** exagère volontairement.
> Je **meurs** de faim. Un travail **titanesque**. Il y avait **mille** personnes.

Tu la connais depuis le chapitre 13. Elle est partout dans la publicité et
dans la conversation, et elle affaiblit celui qui en abuse.

**L''ANAPHORE** répète le même mot ou groupe de mots en début de phrase ou de
vers.
> **Rien** n''a été fait. **Rien** n''a été promis. **Rien** ne viendra.

C''est la figure des discours, et elle est très efficace : la répétition
martèle, et elle crée un rythme que l''auditeur retient.

**LA GRADATION** présente des termes d''intensité croissante.
> Il court, il vole, il disparaît.
> C''était gênant, puis pénible, puis insupportable.

*Attention : si l''intensité décroît, on parle de **gradation descendante**, et
c''est souvent ironique.*

**L''ACCUMULATION** entasse des termes de même nature.
> Les sachets, les bouteilles, les cartons, les boîtes, les chiffons : tout
> finissait dans le caniveau.

Elle donne une impression de profusion, et parfois d''écrasement.

**LA RÉPÉTITION** simple, enfin, qui insiste sans position fixe.
> Il faut agir. Agir vite. Agir maintenant.

### Troisième famille : on atténue

Ces figures servent à **dire moins pour dire mieux**.

**L''EUPHÉMISME** adoucit une réalité pénible.
> *il nous a quittés* pour *il est mort*
> *un établissement pénitentiaire* pour *une prison*

Tu le connais aussi depuis le chapitre 13. Rappelle-toi qu''il est tantôt une
délicatesse, tantôt un masque.

**LA LITOTE** dit peu pour faire entendre beaucoup. Elle emploie presque
toujours une négation.
> « Ce n''est pas mauvais. » → c''est très bon
> « Je ne te déteste pas. » → je t''aime bien
> « Il n''est pas sot. » → il est intelligent

*La litote est l''inverse exact de l''hyperbole : l''une exagère, l''autre réduit.
Et toutes deux produisent un effet plus fort que le mot direct.*

### Quatrième famille : on oppose

**L''ANTITHÈSE** rapproche deux termes contraires dans la même phrase.
> La **vie** et la **mort**. Ici le **silence**, là-bas le **vacarme**.

**L''OXYMORE** réunit deux termes contradictoires dans la **même expression**.
> une **obscure clarté** · un **silence assourdissant** · une **douce violence**

*La différence est de distance : l''antithèse oppose deux groupes ; l''oxymore
colle les deux mots l''un contre l''autre. C''est une question d''examen très
posée.*

**LE CHIASME** croise deux groupes en miroir, selon le schéma A-B-B-A.
> « Il faut **manger** pour **vivre** et non **vivre** pour **manger**. »

**L''IRONIE** dit le contraire de ce qu''on pense.
> « Quelle efficacité remarquable », après six semaines sans ramassage.

Tu l''as vue au chapitre 14, et au chapitre 21 dans les relevés de modalisation.

### Deux figures qui ne rentrent dans aucune famille

Elles tombent, il faut les connaître.

**LA MÉTONYMIE** désigne une chose par un mot qui lui est lié.
> boire **un verre** *(le contenant pour le contenu)*
> lire **un Mongo Beti** *(l''auteur pour l''œuvre)*
> **Yaoundé** a décidé *(le lieu pour l''institution)*

**LA PÉRIPHRASE** remplace un mot par un groupe qui le décrit.
> *le roi des animaux* pour le lion
> *la capitale politique* pour Yaoundé
> *le mal du siècle* pour une maladie dont on ne veut pas prononcer le nom

---

**Exercice corrigé**

*Nommer la figure employée dans chaque phrase.*

*1. « Le dispensaire manquait de tout : de lits, de gants, de gaze, de
médicaments, de personnel. »*
*2. « Ce traitement n''est pas inefficace. »*
*3. « Une douleur douce l''envahit. »*
*4. « On soigne pour vivre, on ne vit pas pour soigner. »*
*5. « Il a fallu attendre un siècle avant qu''on nous reçoive. »*
*6. « Yaoundé a débloqué les fonds. »*
*7. « Attendre, c''était pénible ; attendre sans nouvelles, c''était
insupportable ; attendre en sachant, c''était impossible. »*

**Correction.**

*1.* **Accumulation.** Cinq compléments de même nature entassés après les
deux-points. L''effet est l''écrasement : le lecteur sent le vide du dispensaire
par la longueur même de la liste.

*2.* **Litote.** « N''est pas inefficace » signifie en réalité « est très
efficace ». Note la double négation — *ne pas* + *in-* — qui est la marque
habituelle de cette figure.

*3.* **Oxymore.** *Douleur* et *douce* se contredisent, et ils sont collés l''un
à l''autre. Si l''auteur avait écrit « la douleur était là, et pourtant quelque
chose de doux l''accompagnait », ce serait une antithèse : les deux termes
seraient séparés.

*4.* **Chiasme.** Le schéma est A-B-B-A : *soigne* — *vivre* — *vit* —
*soigner*. Les deux verbes se croisent en miroir.

*L''effet du chiasme est de faire entendre un renversement de priorité, et c''est
pourquoi on l''emploie tant dans les maximes.*

*5.* **Hyperbole.** Personne n''a attendu cent ans. L''exagération dit
l''impatience mieux qu''une mesure exacte.

*6.* **Métonymie.** *Yaoundé* est un lieu, et c''est le gouvernement qui a
débloqué les fonds. On désigne l''institution par la ville où elle siège.

*7.* **Gradation**, doublée d''une **anaphore**.

La gradation est dans l''intensité : *pénible*, puis *insupportable*, puis
*impossible*. L''anaphore est dans la répétition de « attendre » en tête de
chaque groupe.

*Quand deux figures se superposent, signale-les toutes les deux : c''est ce que
fait une bonne copie, et cela vaut le point entier.*
', NULL, 28),
    (v_chapitre_id, 'Nommer la figure ne suffit pas : dire l''effet', 6, 'texte', '
Dernière leçon, et c''est celle qui fait la différence entre un point et deux.

### Ce que l''examen demande vraiment

La question est presque toujours formulée ainsi :

> *Relevez une figure de style et expliquez l''effet qu''elle produit.*

Deux verbes : **relever** et **expliquer**. Un élève qui ne fait que relever
perd la moitié des points — à chaque question, à chaque session.

### Le moule de réponse, en quatre mouvements

> **1. Je NOMME la figure.**
> **2. Je CITE entre guillemets, avec la ligne.**
> **3. J''explique COMMENT elle fonctionne** — quel rapprochement, quelle
> exagération, quelle opposition.
> **4. Je dis l''EFFET produit** sur le lecteur.

Voici le moule rempli :

> « L''auteur emploie une métaphore : "la fièvre est un feu qui dévore de
> l''intérieur" (l. 7). Il identifie la maladie au feu, sans outil de
> comparaison, et il file l''image par le verbe "dévore". L''effet est de rendre
> sensible une douleur qu''on ne peut pas voir : le lecteur, qui connaît la
> brûlure, comprend aussitôt ce que le malade éprouve. »

Quatre phrases. Nom, citation, mécanisme, effet.

### Comment trouver l''effet quand on ne le voit pas

C''est la difficulté réelle. Voici des pistes par famille, et elles marchent
presque toujours.

**Une figure d''ANALOGIE** sert à **faire voir** quelque chose d''abstrait,
d''invisible ou d''inconnu, en l''appuyant sur quelque chose de connu.

> Demande-toi : *qu''est-ce que le lecteur comprend mieux grâce à ce
> rapprochement ?*

**Une figure d''INSISTANCE** sert à **imposer**, à **marteler**, à créer un
**rythme**.

> Demande-toi : *qu''est-ce que l''auteur veut que je retienne ?*

**Une figure d''ATTÉNUATION** sert à **ménager** le lecteur, ou au contraire à
**masquer** une réalité.

> Demande-toi : *qui cette douceur protège-t-elle — le lecteur, ou celui qui
> parle ?*

**Une figure d''OPPOSITION** sert à **faire ressortir un écart**, à montrer une
contradiction, ou à **renverser** une idée reçue.

> Demande-toi : *quels sont les deux termes opposés, et lequel l''emporte ?*

### Ce qu''il ne faut jamais écrire

**« Cela donne du rythme au texte. »**

C''est la phrase que tous les élèves écrivent, et elle ne dit rien. Un rythme
pour quoi faire ? Quel effet sur le lecteur ?

**« Cela embellit le texte. »**

Une figure n''est pas un ornement. Elle fait quelque chose : elle fait voir,
elle convainc, elle émeut, elle accuse.

**« C''est joli. »**

Ce n''est pas une analyse.

### Les figures dans un texte de santé publique

Puisque c''est le thème du module, regardons comment elles travaillent là.

> « Le moustique est un assassin silencieux. »

*Métaphore.* Effet : elle transforme un insecte minuscule, qu''on ne prend pas
au sérieux, en criminel. Le lecteur qui écrasait distraitement un moustique
comprend qu''il a affaire à une cause de mort. **La figure change le statut de
l''objet**, et c''est tout l''enjeu d''une campagne.

> « Une moustiquaire. Un geste. Une vie. »

*Accumulation ternaire et gradation.* Effet : trois groupes nominaux très
courts, de plus en plus importants — un objet, un geste, une vie. La montée
fait sentir que le petit effort du début débouche sur l''enjeu maximal.

> « Il n''est pas inutile de se laver les mains. »

*Litote.* Effet : elle évite de faire la leçon. Dire « lavez-vous les mains »
serait un ordre ; dire que ce n''est pas inutile laisse au lecteur l''impression
de conclure lui-même. **L''atténuation est ici une stratégie de persuasion.**

---

**Exercice corrigé**

*Pour chaque figure, rédiger la réponse complète en quatre mouvements.*

*1. « La maladie s''est installée chez lui comme un locataire qui ne paie pas. »
(l. 4)*
*2. « Rien n''a été prévu. Rien n''a été commandé. Rien n''est arrivé. » (l. 11)*
*3. « Le dispensaire du quartier : deux lits, un infirmier, et toute la misère
du monde. » (l. 2)*

**Correction.**

*1.*

> L''auteur emploie une **comparaison** : « la maladie s''est installée chez lui
> comme un locataire qui ne paie pas » (l. 4). Il rapproche la maladie d''un
> locataire indélicat par l''outil « comme », le point commun étant l''idée de
> s''installer durablement sans contrepartie.
>
> **L''effet** est double. D''une part, la comparaison rend concrète une maladie
> chronique qu''on ne voit pas : elle lui donne un corps et une adresse. D''autre
> part, le choix du locataire qui ne paie pas suggère que le malade subit une
> injustice, et non une fatalité — ce qui prépare le lecteur à admettre qu''on
> peut agir contre elle.

*2.*

> L''auteur emploie une **anaphore** : le mot « Rien » ouvre les trois phrases
> successives (l. 11). S''y ajoute une **gradation** dans l''enchaînement
> logique : prévoir, commander, recevoir — trois étapes dont aucune n''a eu
> lieu.
>
> **L''effet** est celui d''un martèlement. La répétition impose au lecteur le
> constat d''un échec total, et la brièveté des trois phrases, toutes
> construites de la même façon, imite la sécheresse d''un procès-verbal.
> L''auteur n''accuse personne nommément : il laisse l''accumulation le faire à sa
> place.

*3.*

> L''auteur emploie une **hyperbole** dans le dernier groupe : « toute la misère
> du monde » (l. 2). Elle est d''autant plus sensible qu''elle est précédée de
> deux chiffres très précis — « deux lits, un infirmier ».
>
> **L''effet** vient de ce contraste : après deux éléments comptables, le
> troisième est démesuré et incomptable. La phrase fait ainsi passer le lecteur
> du dénombrement à l''accablement en trois groupes nominaux, et sans un seul
> verbe.
>
> *On peut ajouter qu''il s''agit aussi d''une **gradation**, et que l''absence de
> verbe — une phrase nominale — accentue l''impression de constat brut.*

*Observe ce qui fait la valeur de ces trois réponses : aucune ne dit « cela
donne du rythme ». Chacune dit ce que le lecteur comprend, ressent ou conclut.
C''est cela, l''effet.*
', NULL, 28),
    (v_chapitre_id, 'Quiz du chapitre 26', 8, 'quiz', '{
  "titre": "Vérifie que tu as compris",
  "questions": [
    {
      "question": "Comment distinguer une comparaison d''une métaphore ?",
      "choix": [
        "Par la longueur",
        "Par l''OUTIL de comparaison — comme, tel, semblable à, pareil à : s''il est là c''est une comparaison, sinon c''est une métaphore",
        "Par le sujet",
        "Par la ponctuation"
      ],
      "bonne": 1,
      "explication": "Attention : « vrai » et « véritable » ne sont PAS des outils de comparaison. « Cet enfant est un vrai petit lion » est une métaphore."
    },
    {
      "question": "Pourquoi la métaphore est-elle plus forte que la comparaison ?",
      "choix": [
        "Elle est plus courte",
        "Parce que les deux réalités ne sont plus rapprochées mais identifiées : le lecteur fait lui-même le chemin, et ce qu''il trouve seul le frappe davantage",
        "Elle est plus rare",
        "Elle est plus ancienne"
      ],
      "bonne": 1,
      "explication": "« Cet homme est un lion » ne compare pas : il affirme. Et une métaphore filée, prolongée sur plusieurs phrases, est encore plus forte."
    },
    {
      "question": "Quelle différence entre une antithèse et un oxymore ?",
      "choix": [
        "Aucune",
        "Une question de distance : l''antithèse oppose deux GROUPES dans la phrase, l''oxymore colle deux mots contradictoires l''un contre l''autre",
        "L''antithèse est plus longue",
        "L''oxymore est une faute"
      ],
      "bonne": 1,
      "explication": "« La vie et la mort » est une antithèse ; « une obscure clarté » est un oxymore. C''est une question d''examen très posée."
    },
    {
      "question": "Qu''est-ce qu''une litote ?",
      "choix": [
        "Une exagération",
        "Dire peu pour faire entendre beaucoup, presque toujours par une négation : « ce n''est pas mauvais » signifie « c''est très bon »",
        "Une répétition",
        "Une comparaison"
      ],
      "bonne": 1,
      "explication": "La litote est l''inverse exact de l''hyperbole : l''une exagère, l''autre réduit — et toutes deux produisent un effet plus fort que le mot direct."
    },
    {
      "question": "Qu''est-ce qu''un chiasme ?",
      "choix": [
        "Une répétition en début de phrase",
        "Un croisement en miroir, selon le schéma A-B-B-A : « il faut manger pour vivre et non vivre pour manger »",
        "Une accumulation",
        "Une personnification"
      ],
      "bonne": 1,
      "explication": "Son effet est de faire entendre un renversement de priorité, et c''est pourquoi on l''emploie tant dans les maximes."
    },
    {
      "question": "Que demande vraiment la question « relevez une figure et expliquez son effet » ?",
      "choix": [
        "Juste nommer la figure",
        "Quatre mouvements : nommer, citer avec la ligne, expliquer COMMENT elle fonctionne, dire l''EFFET produit sur le lecteur",
        "Recopier le passage",
        "Donner son avis"
      ],
      "bonne": 1,
      "explication": "Un élève qui ne fait que relever perd la moitié des points — à chaque question, à chaque session."
    },
    {
      "question": "Quelle phrase ne faut-il jamais écrire pour décrire l''effet d''une figure ?",
      "choix": [
        "« Le lecteur comprend mieux… »",
        "« Cela donne du rythme au texte » — c''est la phrase que tous les élèves écrivent, et elle ne dit rien",
        "« L''auteur veut faire voir… »",
        "« L''effet est de… »"
      ],
      "bonne": 1,
      "explication": "Un rythme pour quoi faire ? Une figure n''est pas un ornement : elle fait voir, elle convainc, elle émeut, elle accuse."
    }
  ]
}', NULL, 5);

  RAISE NOTICE '5 leçons ajoutées au chapitre 26, Les figures de style.';
END $fr3$;
