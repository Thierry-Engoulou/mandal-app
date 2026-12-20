-- ---------------------------------------------------------------------------
-- M'Andal — Français, classe de 3ème
-- Chapitre 25 : Les niveaux de langue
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
  WHERE programme_id = v_programme_id AND ordre = 25;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Les niveaux de langue', 25, 'Module 4 : Bien-être et santé')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 25 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 25 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Les trois niveaux de langue', 1, 'texte', '
Nouveau module, nouveau thème : **le bien-être et la santé**. Et nous
commençons par une question de vocabulaire qui te servira tous les jours —
celle du **niveau de langue**.

Ce chapitre prépare la **question 1** du BEPC, et surtout le critère de
**correction linguistique** de l''épreuve d''expression écrite.

### De quoi s''agit-il ?

On ne parle pas de la même façon à son grand frère, à son professeur et au
médecin. Ce n''est pas une question de politesse seulement : c''est une question
de **registre**, ou de **niveau de langue**.

Trois niveaux, et il faut savoir les reconnaître.

> **FAMILIER** — « Je suis crevé, je tiens plus debout. »
> **COURANT** — « Je suis très fatigué, je ne tiens plus debout. »
> **SOUTENU** — « L''épuisement me gagne, et mes forces m''abandonnent. »

Trois phrases, une seule idée. Ce qui change, c''est à qui l''on s''adresse.

### Ce qui distingue chaque niveau

Quatre choses les séparent, et il faut savoir les relever.

**LE VOCABULAIRE.**
> familier : *crevé, bouffer, flic, bagnole, gosse, fringues, boulot*
> courant : *fatigué, manger, policier, voiture, enfant, vêtements, travail*
> soutenu : *épuisé, se restaurer, agent de police, automobile, bambin, habits,
> labeur*

**LA NÉGATION.**
> familier : « c''est **pas** vrai », « je sais **pas** »
> courant et soutenu : « ce **n''**est **pas** vrai », « je **ne** sais **pas** »

C''est la marque la plus visible, et la plus facile à corriger : il manque
simplement le *ne*.

**LA SYNTAXE.**
> familier : sujet redoublé — « les gens **ils** disent » ; interrogation sans
> inversion — « tu viens quand ? » ; phrases courtes et hachées
> courant : syntaxe correcte, phrases simples
> soutenu : inversion du sujet, subjonctif, phrases longues et construites

**LA PRONONCIATION, à l''oral.**
> familier : « y a », « chais pas », « t''es où »
> courant : « il y a », « je ne sais pas », « où es-tu »

### Aucun niveau n''est meilleur

C''est important, et beaucoup l''ignorent. Le familier n''est pas du « mauvais
français » : c''est le français qu''on emploie entre proches, et il a ses
beautés. Le soutenu n''est pas du « beau français » en soi : employé partout, il
devient ridicule.

**Ce qui compte, c''est que le niveau soit adapté à la situation, et tenu d''un
bout à l''autre.**

Un texte qui mélange les niveaux sans raison donne l''impression que celui qui
l''a écrit ne maîtrise pas sa langue.

> ✗ « Monsieur le Directeur, je me permets de solliciter votre bienveillance
> car franchement c''est galère. »

La première moitié est soutenue, la seconde familière. Le lecteur sursaute.

### Ce que cela veut dire pour ta copie

**Le niveau courant est le bon niveau de l''écrit scolaire.** Pas familier, pas
guindé.

Tu peux employer le soutenu **par touches** — un mot rare bien placé, une
inversion dans une phrase importante — mais pas sur toute la copie : cela
sonne faux, et cela multiplie les risques de faute.

Et tu peux employer le familier **dans un dialogue**, quand tu fais parler un
personnage. C''est même ce qu''il faut faire : un vendeur de marché qui
s''exprimerait en langage soutenu ne serait pas crédible.

> Le chauffeur haussa les épaules. « Moi je pars pas à moitié vide », dit-il.

Le narrateur est au niveau courant ; le personnage parle comme il parle. C''est
une marque de métier.

---

**Exercice corrigé**

*1. Classer ces mots par niveau : automobile, bagnole, voiture.*
*2. Récrire ces phrases en niveau courant.*
*3. Dire ce qui ne va pas dans la phrase 4, et la corriger.*

> *a. « Le toubib m''a dit que j''avais chopé un truc. »*
> *b. « Y a plein de monde au dispensaire, on peut pas entrer. »*
> *c. « Mon frère il a été malade pendant trois jours. »*
> *d. « Je me permets de vous informer que mon môme est vachement souffrant. »*

**Correction.**

*1.*
> **familier** : bagnole
> **courant** : voiture
> **soutenu** : automobile

*La même série existe pour presque tous les objets du quotidien, et c''est ce
qui en fait un exercice d''examen commode.*

*2a.* Deux mots familiers — *toubib*, *chopé* — et un mot vague, *truc*.

> « Le médecin m''a dit que j''avais attrapé une infection. »

*Note que « truc » ne se remplace pas par un synonyme mais par un mot précis :
le familier est souvent imprécis, et le corriger oblige à préciser.*

*2b.* Trois marques : « y a » pour *il y a*, négation incomplète dans « on peut
pas », et « plein de » pour *beaucoup de*.

> « Il y a beaucoup de monde au dispensaire, nous ne pouvons pas entrer. »

*J''ai aussi remplacé le « on » par « nous ». À l''écrit scolaire, « on » reste
possible, mais « nous » est plus net quand il désigne un groupe précis.*

*2c.* Sujet redoublé : « mon frère il ».

> « Mon frère a été malade pendant trois jours. »

*Une seule correction, et elle ne demande aucun vocabulaire nouveau.*

*3.* Cette phrase est le cas intéressant : elle **mélange les niveaux**.

« Je me permets de vous informer que » est une formule **soutenue**, celle des
lettres administratives. « Mon môme » est **familier**, et « vachement
souffrant » aussi — avec en plus une maladresse, car *vachement* ne s''emploie
pas avec un adjectif de ce registre.

Le résultat est bancal : le lecteur comprend que l''auteur a copié le début
d''une lettre type et continué comme il parle.

> **Correction en niveau soutenu, cohérent d''un bout à l''autre :**
> « Je me permets de vous informer que mon fils est souffrant. »

> **Ou en niveau courant, tout aussi acceptable selon le destinataire :**
> « Je vous écris pour vous dire que mon fils est malade. »

*Les deux sont bonnes. Ce qui ne l''était pas, c''est le mélange.*
', NULL, 26),
    (v_chapitre_id, 'Figure : les trois niveaux de langue', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 330" width="580" height="330">
<rect width="580" height="330" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Les trois niveaux de langue : une même idée, trois façons de la dire</text>
<text x="290" y="42" text-anchor="middle" font-size="10" fill="#64748b">« Je suis fatigué » — et le niveau se choisit selon à qui l&apos;on parle.</text>

<rect x="20" y="56" width="540" height="78" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5"/>
<text x="38" y="76" font-size="11" font-weight="700" fill="#7f1d1d">FAMILIER — entre proches, à l&apos;oral</text>
<text x="38" y="94" font-size="10" font-style="italic" fill="#991b1b">« Je suis crevé, je tiens plus debout. »</text>
<text x="38" y="112" font-size="8.5" fill="#991b1b">vocabulaire relâché · négation incomplète · sujet redoublé · phrases courtes, hachées</text>
<text x="38" y="126" font-size="8.5" font-weight="700" fill="#b91c1c">à l&apos;écrit scolaire : jamais, sauf dans un dialogue</text>

<rect x="20" y="142" width="540" height="78" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5"/>
<text x="38" y="162" font-size="11" font-weight="700" fill="#14532d">COURANT — partout, et c&apos;est celui de ta copie</text>
<text x="38" y="180" font-size="10" font-style="italic" fill="#166534">« Je suis très fatigué, je ne tiens plus debout. »</text>
<text x="38" y="198" font-size="8.5" fill="#166534">vocabulaire ordinaire · négation complète · syntaxe correcte · phrases simples et nettes</text>
<text x="38" y="212" font-size="8.5" font-weight="700" fill="#15803d">à l&apos;écrit scolaire : c&apos;est le bon niveau</text>

<rect x="20" y="228" width="540" height="78" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.5"/>
<text x="38" y="248" font-size="11" font-weight="700" fill="#1e3a8a">SOUTENU — littérature, discours, écrits officiels</text>
<text x="38" y="266" font-size="10" font-style="italic" fill="#1e40af">« L&apos;épuisement me gagne, et mes forces m&apos;abandonnent. »</text>
<text x="38" y="284" font-size="8.5" fill="#1e40af">vocabulaire rare · subjonctif · inversion du sujet · phrases longues et construites</text>
<text x="38" y="298" font-size="8.5" font-weight="700" fill="#2563eb">à l&apos;écrit scolaire : par touches, jamais sur toute la copie</text>

<text x="290" y="322" text-anchor="middle" font-size="9" font-style="italic" fill="#475569">Aucun niveau n&apos;est meilleur. Ce qui compte, c&apos;est qu&apos;il soit adapté — et tenu d&apos;un bout à l&apos;autre.</text>
</svg>', NULL, 5),
    (v_chapitre_id, 'Adapter le niveau à la situation', 4, 'texte', '
Savoir reconnaître les trois niveaux ne suffit pas. Il faut savoir **lequel
choisir**, et c''est une compétence sociale autant que scolaire.

### Qui parle, à qui, dans quelle situation

Trois questions, et elles décident.

**À qui je m''adresse ?**
> un camarade → familier ou courant
> un professeur, un adulte qu''on ne connaît pas → courant
> une administration, un jury, une autorité → courant soigné ou soutenu

**Dans quel cadre ?**
> une conversation, un message → courant, voire familier
> un exposé, un examen oral → courant soigné
> une lettre officielle, un discours → soutenu

**Par quel canal ?**
> à l''oral entre proches, on relâche naturellement
> à l''écrit, on soutient toujours un peu plus qu''à l''oral

### Le cas de la lettre

C''est l''exercice que l''examen demande le plus souvent après la rédaction
argumentative, et le niveau y est noté.

**Une lettre à un ami** — niveau courant, voire quelques touches familières.
> « Cher Paul, j''espère que tu vas bien. Je t''écris parce que j''ai une nouvelle
> à t''annoncer. »

**Une lettre administrative** — niveau soutenu, et des formules consacrées.
> « Monsieur le Directeur,
> J''ai l''honneur de solliciter de votre haute bienveillance l''autorisation
> de… »

Les formules de la lettre administrative sont figées, et il faut les
connaître.

> *pour ouvrir* : « J''ai l''honneur de… », « Je me permets de… », « Je viens par
> la présente… »
> *pour conclure* : « Dans l''attente d''une suite favorable… », « Veuillez
> agréer, Monsieur le Directeur, l''expression de ma considération
> distinguée. »

*Attention : on n''écrit jamais « Cher Monsieur le Directeur », ni « Salut
Monsieur ». Et la formule finale reprend exactement l''appellation du début.*

### La marque la plus visible de toutes

Si tu ne devais surveiller qu''une chose, ce serait celle-ci : **la négation
complète**.

> « c''est pas » → « ce n''est pas »
> « j''ai pas » → « je n''ai pas »
> « on sait pas » → « nous ne savons pas »
> « y a rien » → « il n''y a rien »

À l''oral courant, tout le monde laisse tomber le *ne*, y compris les
professeurs. À l''écrit, il est obligatoire, et son absence se voit à chaque
ligne.

*Compte les négations de ta prochaine rédaction. S''il y en a douze, tu as douze
occasions de faute — et douze occasions de bien faire.*

### Le piège du français d''Afrique centrale

Certaines tournures très courantes chez nous appartiennent au registre familier
ou régional, et le correcteur du BEPC les sanctionne. Les voici, avec leur
équivalent en français courant.

> « Je viens **de** venir. » → « Je viens d''arriver. »
> « Tu **as** comment ? » → « Comment vas-tu ? »
> « C''est **comment** ? » → « Comment ça va ? » *(à l''oral entre amis, c''est
> parfait ; à l''écrit, non)*
> « On **est** ensemble. » → formule de politesse orale, à ne pas écrire
> « Il m''a **dit que quoi** ? » → « Que m''a-t-il dit ? »
> « **Même** moi je ne sais pas. » → « Moi non plus, je ne sais pas. »
> « Il a **gagné** un enfant. » → « Il a eu un enfant. »
> « **Donne-moi** un peu ! » → « Peux-tu m''en donner ? »

**Ces tournures ne sont pas fautives : elles sont régionales.** Elles font
partie du français camerounais, elles sont parfaitement claires entre nous, et
il n''y a aucune honte à les employer.

Mais le BEPC est corrigé selon la norme du français écrit standard. Il faut
donc savoir **basculer** — exactement comme on bascule entre le pidgin et le
français selon la personne à qui l''on parle.

*C''est une compétence, pas une soumission. Celui qui maîtrise les deux est plus
libre que celui qui n''en maîtrise qu''un.*

---

**Exercice corrigé**

*1. Rédiger le début et la fin d''une lettre au directeur de l''établissement
pour demander une autorisation d''absence.*

*2. Réécrire ces phrases du français camerounais oral en français écrit
standard.*

> *a. « Je viens de venir, j''ai pas trouvé le médecin. »*
> *b. « Tu as comment ? On est ensemble hein. »*
> *c. « Même mon frère il sait pas c''est quoi. »*

**Correction.**

*1. La lettre.*

> **Monsieur le Directeur,**
>
> J''ai l''honneur de solliciter de votre haute bienveillance une autorisation
> d''absence pour la journée du vendredi 14 mars.
>
> *(le motif, en deux ou trois phrases)*
>
> Dans l''attente d''une suite favorable, je vous prie d''agréer, Monsieur le
> Directeur, l''expression de ma considération distinguée.

*Quatre points à vérifier systématiquement :*

> l''appellation seule sur sa ligne, suivie d''une virgule ;
> la formule d''ouverture consacrée ;
> la formule finale, qui **reprend exactement** l''appellation du début ;
> aucun « cher », aucun « salut », aucune abréviation.

*2a.* Deux choses : « je viens de venir » est un calque de nos langues, et la
négation est incomplète.

> « Je viens d''arriver, et je n''ai pas trouvé le médecin. »

*2b.* « Tu as comment » et « on est ensemble » sont des formules orales
camerounaises. Elles n''ont pas d''équivalent exact à l''écrit standard — c''est
d''ailleurs ce qui fait leur valeur — mais on peut rendre l''intention.

> « Comment vas-tu ? Je pense à toi. »

*« On est ensemble » dit quelque chose que le français standard n''a pas de mot
pour dire : la solidarité, le fait de ne pas laisser l''autre seul. C''est une
richesse de notre français, et je te conseille de la garder à l''oral. Simplement,
elle ne s''écrit pas dans une copie de BEPC.*

*2c.* Trois marques : « même » employé comme en nos langues, le sujet redoublé,
la négation incomplète, et « c''est quoi » pour *ce que c''est*.

> « Mon frère lui-même ne sait pas ce que c''est. »
> *ou* « Même mon frère ne sait pas de quoi il s''agit. »

*Quatre corrections dans une phrase de huit mots. C''est beaucoup — et c''est
pourquoi ce chapitre existe.*
', NULL, 28),
    (v_chapitre_id, 'Le niveau de langue en lecture méthodique', 6, 'texte', '
Dernière leçon du chapitre, et c''est l''usage qu''en fait l''examen.

### La question posée

On te demandera : *relevez le niveau de langue employé par l''auteur, ou par
tel personnage, et dites ce qu''il révèle.* Deux points.

Et la seconde partie de la question est la plus importante : **ce qu''il
révèle**. Un relevé sans interprétation ne vaut que la moitié des points.

### Ce que le niveau de langue révèle

**Dans un dialogue, il caractérise le personnage.**

Un auteur qui fait parler un marchand en langage familier et un médecin en
langage soutenu dit quelque chose sur chacun sans l''écrire. C''est un procédé
de **caractérisation indirecte**, et il est très efficace.

> « — Faut pas rester là, ça va tomber.
> — Je vous saurais gré de bien vouloir préciser votre pensée. »

En deux répliques, on sait tout des deux personnages — et de ce qui les
sépare.

**Il peut aussi révéler un rapport de force.**

Celui qui parle en registre soutenu face à quelqu''un qui parle familièrement
peut chercher à **impressionner**, ou simplement à **tenir à distance**. Un
médecin qui emploie des mots techniques devant un malade inquiet ne cherche pas
toujours à informer : parfois, il cherche à ne pas être questionné.

*C''est une remarque fine, et elle se remarque dans une copie.*

**Une rupture de niveau est toujours un signal.**

Quand un personnage qui parlait correctement se met soudain à parler
familièrement, c''est que quelque chose a changé : la colère, la fatigue,
l''émotion, ou la chute d''un masque.

> « Monsieur, je vous assure que tout est en ordre. Enfin quoi, vous allez pas
> me faire ça ! »

La seconde phrase trahit l''affolement. L''auteur n''a pas eu besoin d''écrire
« il paniqua ».

### Le moule de réponse

> « L''auteur emploie un niveau de langue familier pour le personnage du
> chauffeur, comme le montrent la négation incomplète "je pars pas" (l. 12) et
> le mot "bagnole" (l. 14). Ce choix le caractérise sans que le narrateur ait
> besoin de le décrire : nous entendons un homme simple, direct, qui n''a pas
> fait d''études. On notera en revanche que le narrateur, lui, reste au niveau
> courant, ce qui crée une distance entre le point de vue du récit et celui du
> personnage. »

Niveau nommé, deux marques citées avec la ligne, effet de caractérisation,
remarque sur le contraste. Quatre éléments, deux points.

### Attention à ne pas juger

Voici une erreur que beaucoup d''élèves commettent, et qui agace les
correcteurs.

> ✗ « Le chauffeur parle mal. »
> ✗ « Ce personnage est inculte. »

**Un niveau de langue n''est pas une valeur morale.** L''auteur n''a pas écrit
cela pour mépriser son personnage — souvent, c''est le contraire : il lui donne
sa vraie voix, et c''est une marque de respect.

Écris plutôt :

> ✓ « Le niveau familier donne au personnage une voix reconnaissable, et le
> rend présent. »

---

**Exercice corrigé**

*Lire ce dialogue, relever les niveaux de langue, et dire ce qu''ils révèlent.*

> *(1) — Bonjour. Vous avez de la fièvre depuis combien de temps ?*
> *(2) — Trois jours, docteur. Mais ça va, hein, c''est rien.*
> *(3) — Nous allons tout de même procéder à un examen. Vos symptômes évoquent
> un accès palustre, et il serait imprudent de différer.*
> *(4) — Un quoi ?*
> *(5) — Le paludisme, madame.*
> *(6) — Ah ! Le palu. Fallait le dire.*

**Correction.**

*Les niveaux relevés.*

**Le médecin** emploie le niveau **soutenu** : « procéder à un examen »,
« évoquent un accès palustre », « il serait imprudent de différer » (l. 3). On
relève un vocabulaire technique — *accès palustre* —, une tournure
impersonnelle avec conditionnel, et le verbe rare *différer* au lieu de
*attendre*.

**La patiente** emploie le niveau **familier** : « ça va, hein », « c''est
rien » avec négation incomplète (l. 2), « Fallait le dire » avec omission du
sujet *il* (l. 6).

*Ce que cela révèle.*

**D''abord, la distance entre les deux.** Ils parlent de la même maladie et ne
se comprennent pas : la patiente doit demander « un quoi ? » (l. 4). Le niveau
de langue est ici un **obstacle à la communication**, et c''est tout le sujet du
passage.

**Ensuite, ce que fait le médecin.** À la ligne 5, il bascule : « le paludisme,
madame ». Il abandonne son registre technique pour un mot que tout le monde
connaît. C''est un **ajustement**, et il montre que le médecin sait s''adapter —
seulement il ne l''a pas fait d''emblée.

**Enfin, la dernière réplique.** « Ah ! Le palu. Fallait le dire. » La patiente
emploie l''abréviation familière, et son reproche est léger mais réel : elle
signale qu''on aurait pu lui parler simplement dès le début.

*Et voici l''interprétation qui vaut le second point : le dialogue ne se moque
d''aucun des deux. Il montre qu''un vocabulaire trop technique peut empêcher un
malade de comprendre sa propre maladie — et c''est un vrai problème de santé
publique, pas une question de bonne éducation.*

*Garde-toi bien d''écrire que « la dame parle mal ». Elle parle exactement comme
il faut pour se faire comprendre. C''est le médecin qui, pendant trois
répliques, a parlé pour ne pas l''être.*
', NULL, 26),
    (v_chapitre_id, 'Quiz du chapitre 25', 8, 'quiz', '{
  "titre": "Vérifie que tu as compris",
  "questions": [
    {
      "question": "Quels sont les trois niveaux de langue ?",
      "choix": [
        "Bon, moyen, mauvais",
        "Familier, courant, soutenu",
        "Oral, écrit, littéraire",
        "Simple, complexe, savant"
      ],
      "bonne": 1,
      "explication": "« Je suis crevé », « je suis très fatigué », « l''épuisement me gagne » : une seule idée, et ce qui change est la personne à qui l''on s''adresse."
    },
    {
      "question": "Quel niveau est le bon pour une copie de BEPC ?",
      "choix": [
        "Le soutenu, toujours",
        "Le courant — avec le soutenu par touches, et le familier seulement dans les dialogues",
        "Le familier, c''est plus naturel",
        "Peu importe"
      ],
      "bonne": 1,
      "explication": "Le soutenu employé sur toute la copie sonne faux et multiplie les risques de faute. Mais un vendeur de marché qui s''exprimerait en langage soutenu ne serait pas crédible non plus."
    },
    {
      "question": "Quelle est la marque la plus visible du niveau familier à l''écrit ?",
      "choix": [
        "Le vocabulaire",
        "La négation incomplète : « c''est pas » au lieu de « ce n''est pas »",
        "La longueur des phrases",
        "Les points d''exclamation"
      ],
      "bonne": 1,
      "explication": "À l''oral, tout le monde laisse tomber le « ne », y compris les professeurs. À l''écrit, il est obligatoire, et son absence se voit à chaque ligne."
    },
    {
      "question": "Que dire de tournures comme « je viens de venir » ou « on est ensemble » ?",
      "choix": [
        "Ce sont des fautes",
        "Ce sont des tournures RÉGIONALES, parfaitement claires entre nous — mais le BEPC se corrige selon la norme écrite standard, et il faut savoir basculer",
        "Il faut les oublier",
        "Elles sont soutenues"
      ],
      "bonne": 1,
      "explication": "« On est ensemble » dit quelque chose que le français standard n''a pas de mot pour dire. C''est une richesse : garde-la à l''oral, et sache basculer à l''écrit. Celui qui maîtrise les deux est plus libre."
    },
    {
      "question": "Qu''est-ce qui ne va pas dans « Je me permets de vous informer que mon môme est vachement souffrant » ?",
      "choix": [
        "Rien",
        "Le MÉLANGE des niveaux : une ouverture soutenue suivie d''un vocabulaire familier. Le lecteur sursaute",
        "C''est trop court",
        "Il manque une virgule"
      ],
      "bonne": 1,
      "explication": "Ce qui compte, c''est que le niveau soit adapté à la situation ET tenu d''un bout à l''autre."
    },
    {
      "question": "Dans un récit, à quoi sert de faire parler un personnage en langage familier ?",
      "choix": [
        "À le ridiculiser",
        "À le caractériser sans que le narrateur ait besoin de le décrire : c''est de la caractérisation indirecte",
        "À faire plus court",
        "À remplir la page"
      ],
      "bonne": 1,
      "explication": "En deux répliques, on sait tout des deux personnages — et de ce qui les sépare. Souvent, donner à un personnage sa vraie voix est une marque de respect."
    },
    {
      "question": "Que signale une rupture de niveau de langue chez un personnage ?",
      "choix": [
        "Une faute de l''auteur",
        "Un changement : la colère, la fatigue, l''émotion, ou la chute d''un masque",
        "Rien du tout",
        "La fin du dialogue"
      ],
      "bonne": 1,
      "explication": "« Monsieur, je vous assure que tout est en ordre. Enfin quoi, vous allez pas me faire ça ! » : la seconde phrase trahit l''affolement, sans que l''auteur ait eu besoin d''écrire « il paniqua »."
    }
  ]
}', NULL, 5);

  RAISE NOTICE '5 leçons ajoutées au chapitre 25, Les niveaux de langue.';
END $fr3$;
