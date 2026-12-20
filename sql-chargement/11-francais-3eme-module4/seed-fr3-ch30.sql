-- ---------------------------------------------------------------------------
-- M'Andal — Français, classe de 3ème
-- Chapitre 30 : Lecture méthodique : le texte explicatif et injonctif
-- Module 4 : Bien-être et santé — 9 leçons
--
-- Version allégée : 6 leçons sur 9. Les 3 simulations de ce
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
  WHERE programme_id = v_programme_id AND ordre = 30;

  IF v_chapitre_id IS NULL THEN
    INSERT INTO public.chapitres (programme_id, titre, ordre, niveau)
    VALUES (v_programme_id, 'Lecture méthodique : le texte explicatif et injonctif', 30, 'Module 4 : Bien-être et santé')
    RETURNING id INTO v_chapitre_id;
    RAISE NOTICE 'Chapitre 30 créé.';
  END IF;

  -- Les leçons. Si le chapitre en a déjà, on passe son tour sans rien toucher.
  SELECT count(*) INTO v_deja FROM public.concepts WHERE chapitre_id = v_chapitre_id;
  IF v_deja > 0 THEN
    RAISE NOTICE 'Le chapitre 30 a déjà ses % leçons, je n''y touche pas.', v_deja;
    RETURN;
  END IF;

  INSERT INTO public.concepts
    (chapitre_id, titre, ordre, type_contenu, contenu_texte, media_url, duree_minutes) VALUES
    (v_chapitre_id, 'Reconnaître un texte explicatif', 1, 'texte', '
Nous arrivons à la lecture méthodique du module, et elle porte sur deux types
de textes que le BEPC aime donner parce qu''ils sont utiles : le texte
**explicatif** et le texte **injonctif**. Les brochures de santé, les notices,
les articles de vulgarisation sont presque toujours les deux à la fois.

### Ce que fait un texte explicatif

Il répond à **pourquoi** et à **comment**. Il part d''un fait que personne ne
conteste et il en montre le mécanisme.

> *Le paludisme se transmet par la piqûre de l''anophèle femelle.*

Personne ne discute cette phrase. Le texte explicatif n''essaie pas de te
convaincre : il t''informe.

### Les cinq marques à relever

Quand on te demande de prouver qu''un texte est explicatif, tu relèves ces cinq
choses, avec un exemple du texte pour chacune.

**1. Le présent de vérité générale.** *L''anophèle **pique** la nuit.* Ce présent
ne dit pas ce qui se passe maintenant : il dit ce qui est vrai toujours.

**2. La troisième personne et le ton neutre.** Pas de *je*, pas d''opinion. Le
texte s''efface derrière son objet.

**3. Les connecteurs de cause et de conséquence.** *parce que, car, en effet,
donc, c''est pourquoi, ainsi, par conséquent.* Ce sont eux qui font la chaîne du
raisonnement.

**4. Le vocabulaire technique, les définitions, les chiffres.** *L''anophèle,
c''est-à-dire le moustique porteur du parasite…* Les reformulations entre
virgules ou après un deux-points sont la marque de celui qui explique.

**5. Les procédés d''explication.** La définition, l''exemple, la comparaison, la
reformulation, l''énumération. Chacun porte un nom, et le BEPC les demande.

### Le plan en quatre temps

Un texte explicatif bien construit suit presque toujours cet ordre :

> **1. le fait** — ce dont on parle, posé en quelques lignes ;
> **2. la cause** — pourquoi cela se produit ;
> **3. la conséquence** — ce que cela entraîne ;
> **4. la solution** — ce qu''il faut faire.

Et c''est au quatrième temps que l''**injonctif** prend le relais : le texte
cesse d''expliquer et se met à prescrire. Le changement se voit au mode des
verbes, qui passent du présent de l''indicatif à l''impératif ou à l''infinitif.

Repérer cette charnière est souvent une question de l''examen : *À partir de
quelle ligne le texte change-t-il de nature ? Justifiez.*

### Ne pas confondre avec l''argumentatif

C''est l''erreur la plus fréquente, et le chapitre 14 t''avait déjà mis en garde.

> **L''explicatif** part d''un fait admis et en montre le mécanisme. Son but est
> de faire **comprendre**.
> **L''argumentatif** part d''une opinion discutable et cherche à emporter
> l''adhésion. Son but est de faire **croire** ou de faire **changer d''avis**.

> *« Le paludisme se transmet par l''anophèle femelle. »* — explicatif.
> *« La moustiquaire devrait être gratuite pour toutes les familles. »* —
> argumentatif : on peut être d''accord ou non.

Le test : la phrase peut-elle être contestée par quelqu''un de raisonnable ? Si
oui, c''est une thèse, donc de l''argumentatif.

---

### Exercice corrigé

*Lis ce court passage et dis s''il est explicatif, injonctif ou argumentatif.
Justifie par trois marques.*

> *« La fièvre typhoïde se contracte par l''eau souillée. En effet, la bactérie
> responsable survit plusieurs semaines dans une eau non traitée. C''est
> pourquoi les zones sans adduction d''eau potable paient le plus lourd tribut à
> cette maladie. »*

**Corrigé.**

Le passage est **explicatif**. Trois marques le prouvent.

**Le présent de vérité générale** : *se contracte*, *survit*, *paient*. Aucun de
ces verbes ne renvoie à un moment particulier : ils énoncent ce qui est
toujours vrai.

**Les connecteurs de cause et de conséquence** : *en effet* introduit
l''explication du fait posé en première phrase ; *c''est pourquoi* introduit sa
conséquence. La chaîne fait-cause-conséquence est complète en trois phrases.

**Le vocabulaire technique** : *bactérie*, *eau souillée*, *adduction d''eau
potable*. Et la troisième personne est tenue d''un bout à l''autre : aucun *je*,
aucun jugement.

On pourrait hésiter avec l''argumentatif à cause de la formule *paient le plus
lourd tribut*, qui est une image. Mais une image ne fait pas une thèse : le
fait énoncé n''est contesté par personne.
', NULL, 15),
    (v_chapitre_id, 'Explicatif et injonctif : les deux moitiés d''un texte de santé', 2, 'figure', '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 356" width="580" height="356">
<rect width="580" height="356" fill="#ffffff"/>
<text x="290" y="24" text-anchor="middle" font-size="14" font-weight="700" fill="#0f172a">Expliquer, puis prescrire : les deux moitiés d&apos;un texte de santé</text>
<text x="290" y="42" text-anchor="middle" font-size="10" fill="#64748b">Une brochure de prévention fait toujours les deux, et dans cet ordre.</text>

<rect x="20" y="56" width="266" height="138" rx="6" fill="#dbeafe" stroke="#2563eb" stroke-width="1.4"/>
<text x="36" y="76" font-size="11" font-weight="700" fill="#1e3a8a">LE TEXTE EXPLICATIF</text>
<text x="36" y="92" font-size="8.5" font-style="italic" fill="#1e40af">il répond à POURQUOI et COMMENT</text>
<line x1="36" y1="100" x2="270" y2="100" stroke="#93c5fd"/>
<text x="36" y="116" font-size="8.5" fill="#1e40af">présent de vérité générale</text>
<text x="36" y="130" font-size="8.5" fill="#1e40af">3e personne, ton neutre</text>
<text x="36" y="144" font-size="8.5" fill="#1e40af">connecteurs de cause et de conséquence</text>
<text x="46" y="158" font-size="8" font-style="italic" fill="#475569">parce que · car · donc · c&apos;est pourquoi</text>
<text x="36" y="174" font-size="8.5" fill="#1e40af">vocabulaire technique, chiffres, définitions</text>
<text x="36" y="188" font-size="8" font-weight="700" fill="#2563eb">but : faire COMPRENDRE</text>

<rect x="294" y="56" width="266" height="138" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.4"/>
<text x="310" y="76" font-size="11" font-weight="700" fill="#14532d">LE TEXTE INJONCTIF</text>
<text x="310" y="92" font-size="8.5" font-style="italic" fill="#166534">il répond à QUE FAIRE</text>
<line x1="310" y1="100" x2="544" y2="100" stroke="#86efac"/>
<text x="310" y="116" font-size="8.5" fill="#166534">impératif, infinitif, futur, subjonctif</text>
<text x="310" y="130" font-size="8.5" fill="#166534">2e personne, ou aucune</text>
<text x="310" y="144" font-size="8.5" fill="#166534">connecteurs d&apos;ordre</text>
<text x="320" y="158" font-size="8" font-style="italic" fill="#475569">d&apos;abord · ensuite · puis · enfin</text>
<text x="310" y="174" font-size="8.5" fill="#166534">verbes d&apos;action, mise en page en étapes</text>
<text x="310" y="188" font-size="8" font-weight="700" fill="#15803d">but : faire AGIR</text>

<rect x="20" y="206" width="540" height="62" rx="6" fill="#fef3c7" stroke="#ca8a04" stroke-width="1.3"/>
<text x="290" y="224" text-anchor="middle" font-size="10" font-weight="700" fill="#78350f">LE PLAN D&apos;UN TEXTE EXPLICATIF, EN QUATRE TEMPS</text>
<text x="52" y="244" font-size="9" fill="#92400e">1. le FAIT</text>
<text x="188" y="244" font-size="9" fill="#92400e">2. la CAUSE</text>
<text x="324" y="244" font-size="9" fill="#92400e">3. la CONSÉQUENCE</text>
<text x="470" y="244" font-size="9" fill="#92400e">4. la SOLUTION</text>
<text x="290" y="260" text-anchor="middle" font-size="8" font-style="italic" fill="#475569">C&apos;est au quatrième temps que l&apos;injonctif prend le relais de l&apos;explicatif.</text>

<rect x="20" y="278" width="540" height="68" rx="6" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.3"/>
<text x="290" y="296" text-anchor="middle" font-size="10" font-weight="700" fill="#7f1d1d">NE PAS CONFONDRE AVEC L&apos;ARGUMENTATIF</text>
<text x="40" y="314" font-size="8.5" fill="#991b1b">L&apos;explicatif part d&apos;un fait que personne ne conteste et en montre le mécanisme.</text>
<text x="40" y="328" font-size="8.5" fill="#991b1b">L&apos;argumentatif part d&apos;une opinion discutable et cherche à emporter l&apos;adhésion.</text>
<text x="40" y="342" font-size="8" font-style="italic" fill="#475569">« Le paludisme se transmet par l&apos;anophèle femelle » explique. « La moustiquaire devrait être gratuite » argumente.</text>
</svg>', NULL, 5),
    (v_chapitre_id, 'Les procédés d''explication, et comment les nommer', 4, 'texte', '
Quand le BEPC demande « quel procédé l''auteur emploie-t-il à la ligne 7 ? », il
attend un nom précis. En voici six, et c''est assez.

### 1. La définition

L''auteur donne le sens d''un terme, souvent entre virgules, entre parenthèses ou
après un deux-point.

> *L''anophèle, **moustique porteur du parasite**, pique entre le coucher et le
> lever du soleil.*

### 2. La reformulation

Il redit la même chose en plus simple, annoncé par *c''est-à-dire, autrement
dit, en d''autres termes*.

> *Le parasite devient résistant, **c''est-à-dire que le médicament ne le tue
> plus**.*

La différence avec la définition : on ne définit pas un mot, on réexplique une
idée.

### 3. L''exemple

Il descend du général au particulier, annoncé par *par exemple, ainsi, comme,
notamment*.

> *Certaines régions sont plus touchées, **ainsi l''Extrême-Nord pendant la
> saison des pluies**.*

### 4. La comparaison

Il rapproche de quelque chose de connu pour faire voir l''inconnu.

> *Le parasite se cache dans le foie **comme une graine attend la saison**.*

### 5. L''énumération

Il liste, souvent avec des tirets ou des numéros.

> *Trois gestes protègent : dormir sous moustiquaire, vider les eaux
> stagnantes, consulter dès la fièvre.*

### 6. Le chiffre et la statistique

Il donne une mesure, et c''est le procédé le plus persuasif de tous, parce qu''il
a l''air de ne rien dire d''autre que le réel.

> *Le paludisme représente près d''un tiers des consultations.*

### La règle d''or de la réponse

Nommer le procédé ne vaut que la moitié des points. Il faut **dire à quoi il
sert dans ce texte-là**.

> *Réponse à moitié :* « C''est une comparaison. »
> *Réponse entière :* « C''est une comparaison : l''auteur rapproche le parasite
> d''une graine qui attend la saison. Elle rend visible un phénomène invisible
> et explique pourquoi la maladie peut réapparaître des mois après la piqûre. »

C''est exactement le même moule qu''au chapitre 26 pour les figures de style :
nommer, citer, expliquer le fonctionnement, dire l''effet.

### Les questions de la partie I, et comment y répondre

Au BEPC 2024 comme au BEPC 2025, les cinq questions de compréhension suivent
le même ordre d''idée. Elles vont du repérage vers l''opinion.

> **Question 1** — un relevé simple, qui se trouve dans le texte.
> **Question 2** — une cause ou une raison, avec justification.
> **Question 3** — un relevé plus fin : sentiments, qualités, champ lexical.
> **Question 4** — un procédé, ou un effet à expliquer.
> **Question 5** — ton avis, toujours. *Que pensez-vous de… ? Selon vous… ?*

Deux points chacune, et la cinquième est la seule où tu as le droit d''écrire
*je*. Le corrigé harmonisé national accepte plusieurs réponses, à condition
qu''elles soient justifiées.

---

### Exercice corrigé

*Nomme le procédé employé dans chacune de ces phrases et dis son effet.*

> 1. *« La moustiquaire imprégnée, c''est-à-dire traitée avec un insecticide,
> protège deux fois. »*
> 2. *« Un enfant de moins de cinq ans sur trois en meurt dans les zones
> rurales. »*
> 3. *« Le moustique est à la malaria ce que la mouche est au choléra. »*

**Corrigé.**

**1. Une reformulation**, introduite par *c''est-à-dire*. L''auteur sait que le
mot *imprégnée* ne parle pas à tout le monde et le réexplique en cinq mots.
Effet : le lecteur peut continuer sa lecture sans décrocher. C''est la marque du
texte qui s''adresse à un public large, non spécialiste.

On accepterait aussi « définition », puisqu''on explique un terme. Mais il
s''agit ici d''un adjectif réexpliqué, pas d''un terme technique posé puis défini :
*reformulation* est plus juste.

**2. Un chiffre, ou une statistique.** Effet : il transforme une inquiétude
vague en une mesure. Et remarque la façon dont il est présenté — *un sur trois*
plutôt qu''un pourcentage : la fraction fait voir des enfants, le pourcentage
ferait voir une donnée.

**3. Une comparaison.** L''auteur rapproche deux couples pour faire comprendre le
premier par le second. Effet : le lecteur qui sait déjà comment la mouche
transmet le choléra comprend d''un coup le rôle du moustique. La comparaison
explique l''inconnu par le connu, et c''est tout son office.
', NULL, 15),
    (v_chapitre_id, 'La méthode, du premier coup d''œil à la dernière question', 6, 'texte', '
Voici comment aborder une épreuve d''étude de texte en deux heures, dans
l''ordre. Ce n''est pas un conseil général : c''est une suite de gestes.

### Avant de lire le texte : lis les questions

Cela paraît à l''envers, et c''est pourtant ce que font tous ceux qui
réussissent. Les questions t''apprennent ce qu''il faut chercher. Tu liras le
texte en sachant que l''on te demandera un champ lexical, deux sentiments et le
mode d''un verbe.

Dix minutes de lecture des questions t''économisent trente minutes de
relectures.

### Première lecture : la carte

Lis le texte en entier, sans t''arrêter, crayon à la main. Tu cherches trois
choses seulement :

> **de quoi ça parle** — le thème, en trois mots ;
> **qui parle** — un journaliste, un médecin, un narrateur, un personnage ;
> **ce que le texte veut** — informer, expliquer, prescrire, convaincre, émouvoir.

Écris ces trois réponses dans la marge. Elles serviront aux questions 1 et 5.

### Deuxième lecture : les numéros

Numérote les lignes si l''épreuve ne l''a pas fait, et les paragraphes. Chaque
réponse devra citer une ligne. Un relevé sans numéro de ligne perd la moitié de
son point.

Souligne au passage tout ce qui saute aux yeux : les connecteurs, les verbes
d''ordre, les mots techniques, les chiffres.

### Répondre : trois règles qui rapportent des points

**Règle 1 — reprends les mots de la question dans ta réponse.** Si l''on demande
« quelles sont les conséquences », commence par « Les conséquences sont… ». Le
correcteur lit vite, et il cherche sa question.

**Règle 2 — cite entre guillemets, avec la ligne.** *« l''eau souillée »
(ligne 4)*. Toujours. C''est la justification, et c''est elle qu''on compte.

**Règle 3 — une question à deux points vaut deux éléments.** C''est la règle la
plus mécanique du barème, et elle est vérifiable sur les corrigés nationaux.
Deux sentiments demandés, un point chacun. Quatre mots d''un champ lexical, un
demi-point chacun. Si tu n''en donnes qu''un, tu perds la moitié, même si celui
que tu donnes est excellent.

### La question d''opinion

La dernière question de la partie I te demande ton avis, et elle en vaut deux
comme les autres. Trois phrases suffisent :

> ma réponse, nette, dès la première phrase ;
> une raison, tirée du texte ou de ce que tu sais ;
> un exemple concret, de préférence camerounais.

N''écris jamais « je ne sais pas » ou « cela dépend » sans trancher ensuite. Le
correcteur n''évalue pas ton opinion, il évalue si tu sais la soutenir.

### Garder dix minutes

Les dix dernières minutes sont pour la relecture, et elle a une liste :

> les accords de participe passé, surtout les pronominaux — chapitre 27 ;
> les homophones — chapitre 19 ;
> les numéros de ligne, présents partout ;
> et une question à laquelle tu n''as pas répondu, ce qui arrive plus souvent
> qu''on ne croit.

---

### Exercice corrigé

*Voici une question de BEPC et trois réponses d''élèves. Attribue les deux
points et justifie.*

> *Question : « Relevez deux conséquences du paludisme évoquées dans le
> texte. (2 pts) »*
>
> **Élève A :** « Le paludisme est très dangereux. »
> **Élève B :** « L''absentéisme scolaire et la perte de revenus. »
> **Élève C :** « Les conséquences sont l''absentéisme scolaire, "les enfants
> manquent l''école des semaines entières" (ligne 11), et la perte de revenus
> des familles, "il faut vendre une chèvre pour payer les soins" (ligne 13). »

**Corrigé.**

**Élève A : 0 point.** Aucune conséquence n''est nommée. « Dangereux » est un
jugement, pas une conséquence. Et rien n''est relevé dans le texte. C''est la
copie qui a lu le mot *paludisme* et répondu de mémoire.

**Élève B : 1 point, peut-être 1,5.** Les deux conséquences sont justes et
nommées. Mais rien n''est cité, et le barème des corrigés nationaux attache la
justification à la réponse. Selon la souplesse du correcteur, cet élève perd
un demi-point ou un point entier — et il ne saura jamais pourquoi.

**Élève C : 2 points.** Les deux conséquences sont nommées, chacune est citée
entre guillemets avec sa ligne, et la réponse reprend les mots de la question.
Elle ne contient rien de brillant : elle contient ce qui est demandé, et c''est
tout ce qu''on attend d''elle.

La différence entre B et C n''est pas une différence d''intelligence. C''est une
différence de méthode, et elle s''apprend en une heure.
', NULL, 15),
    (v_chapitre_id, 'Sujet type BEPC — Étude de texte, 20 points, corrigé', 8, 'texte', '
Voici une épreuve complète, dans la forme exacte de l''examen, avec son corrigé
et son barème. Prends une feuille, compose en deux heures, puis compare.

---

## SUJET

**Texte.** *Adapté d''une brochure de sensibilisation camerounaise, 2024.*

> (1) Chaque année, au Cameroun, le paludisme reste la première cause de
> consultation dans les formations sanitaires. (2) Près d''un tiers des malades
> qui se présentent au dispensaire viennent pour lui, et les enfants de moins
> de cinq ans paient le plus lourd tribut.
>
> (3) Le mécanisme est pourtant simple. (4) Le parasite, un *plasmodium*, ne se
> déplace pas tout seul : il voyage dans l''anophèle femelle, c''est-à-dire le
> moustique qui pique entre le coucher et le lever du soleil. (5) Une piqûre
> suffit. (6) Le parasite gagne alors le foie, où il se multiplie en silence
> pendant une à deux semaines, comme une graine qui attend sa saison. (7) C''est
> pourquoi un voyageur peut tomber malade longtemps après avoir quitté la zone
> où il a été piqué.
>
> (8) Les conséquences dépassent largement la santé. (9) Les enfants manquent
> l''école des semaines entières, les parents cessent de travailler pour les
> veiller, et il faut parfois vendre une chèvre pour payer les soins. (10) Une
> maladie que l''on soigne pour quelques milliers de francs appauvrit ainsi des
> familles entières.
>
> (11) Que faire ? (12) Dormez sous une moustiquaire imprégnée, chaque nuit, y
> compris en saison sèche. (13) Videz les récipients où l''eau stagne autour de
> la maison : un couvercle de bidon suffit à élever des centaines de larves.
> (14) Et surtout, au premier signe de fièvre, rendez-vous au centre de santé
> sans attendre trois jours.
>
> (15) L''automédication est le vrai danger. (16) Les comprimés achetés au
> marché, pris à moitié puis abandonnés dès que la fièvre tombe, ne tuent pas
> le parasite : ils l''habituent au médicament. (17) Ce sont nos traitements de
> demain que nous détruisons aujourd''hui.

---

**PARTIE I — COMPRÉHENSION DU TEXTE (10 points)**

*1. Quel est le thème de ce texte, et quel est son but ? (2 pts)*

*2. Comment le parasite du paludisme se transmet-il d''une personne à une
autre ? Justifiez par un passage du texte. (2 pts)*

*3. Relevez deux conséquences du paludisme qui ne sont pas des conséquences de
santé. (2 pts)*

*4. Expliquez le procédé employé à la phrase (6) et dites ce qu''il apporte au
texte. (2 pts)*

*5. « Ce sont nos traitements de demain que nous détruisons aujourd''hui. »
Que pensez-vous de cette phrase ? (2 pts)*

**PARTIE II — CONNAISSANCE ET MANIEMENT DE LA LANGUE (10 points)**

*1. Expliquez les mots « tribut » (2) et « automédication » (15). (2 pts)*

*2. a) Donnez la formation du mot « imprégnée » (12). (1 pt)*
*b) Donnez la nature et la fonction de ce même mot dans la phrase. (1 pt)*

*3. a) Donnez le mode et le temps du verbe « Videz » (13). (1 pt)*
*b) Réécrivez le début de cette phrase à l''infinitif de consigne. (1 pt)*

*4. a) Relevez et nommez les propositions de la phrase (7). (1 pt)*
*b) Donnez la fonction de la subordonnée. (1 pt)*

*5. Réécrivez la phrase (2) en remplaçant « les enfants de moins de cinq ans »
par « la population rurale », en faisant tous les accords nécessaires. (2 pts)*

---

## CORRIGÉ

### PARTIE I

**1. Thème et but. (2 pts — 1 pt chacun)**

Le thème est **le paludisme au Cameroun** : sa transmission, ses conséquences
et sa prévention. *(1 pt)*

Le but est double, et c''est cela qu''il faut voir : le texte **explique**
d''abord le mécanisme de la maladie, puis il **prescrit** une conduite. Il est
explicatif jusqu''à la phrase (10) et devient injonctif à la phrase (12).
*(1 pt)*

*Le demi-point se perd en ne voyant qu''un seul des deux buts.*

**2. La transmission. (2 pts)**

Le parasite ne se déplace pas seul : il est transporté par **l''anophèle
femelle**, le moustique qui pique la nuit. Une seule piqûre suffit. *(1 pt)*

Justification : *« il voyage dans l''anophèle femelle, c''est-à-dire le moustique
qui pique entre le coucher et le lever du soleil » (phrase 4)*. *(1 pt)*

*Attention : répondre « par les moustiques » sans préciser « femelle » ni citer
le texte vaut un demi-point. Le texte donne l''information, il faut la prendre.*

**3. Deux conséquences non sanitaires. (2 pts — 1 pt chacune)**

> **L''absentéisme scolaire** : *« Les enfants manquent l''école des semaines
> entières » (phrase 9)*.
> **L''appauvrissement des familles** : *« il faut parfois vendre une chèvre
> pour payer les soins » (phrase 9)*.

On accepterait aussi *l''arrêt du travail des parents*, cité dans la même phrase.
Trois réponses sont disponibles, deux sont demandées.

**4. Le procédé de la phrase (6). (2 pts — 1 pt le nom, 1 pt l''effet)**

C''est une **comparaison** : l''auteur rapproche le parasite qui se multiplie en
silence dans le foie d''*« une graine qui attend sa saison »*. L''outil de
comparaison est *comme*. *(1 pt)*

Effet : elle rend visible un phénomène invisible. Le lecteur ne peut pas se
représenter un parasite dans un foie, mais il sait ce qu''est une graine qui
dort. La comparaison explique en outre l''incubation, et prépare la phrase (7) :
c''est elle qui rend compréhensible qu''on tombe malade longtemps après la
piqûre. *(1 pt)*

*Nommer sans dire l''effet vaut un point sur deux. C''est l''erreur la plus
fréquente de toute l''épreuve.*

**5. Question d''opinion. (2 pts)**

Il n''y a pas de bonne réponse, mais il y a de bonnes copies. On attend une
position nette, une raison et un exemple. Exemple de réponse complète :

> Cette phrase me paraît juste, et c''est la plus grave du texte. L''auteur veut
> dire que chaque traitement mal suivi entraîne les parasites à résister au
> médicament, si bien qu''il ne soignera plus personne dans quelques années. Ce
> n''est donc pas seulement le malade d''aujourd''hui qui se met en danger, mais
> celui de demain. Je l''ai vu dans mon quartier : des voisins achètent trois
> comprimés au marché, arrêtent dès que la fièvre tombe, et recommencent la
> saison suivante. Ils croient économiser, et ils abîment un médicament qui
> appartient à tout le monde.

*Barème : 1 pt pour une position claire et argumentée, 1 pt pour un exemple ou
une justification concrète. Une réponse sans « je » ni position tranchée
plafonne à 1 point.*

### PARTIE II

**1. Sens de deux mots. (2 pts — 1 pt chacun)**

**Tribut** : ce que l''on paie, ce que l''on subit. *Payer un lourd tribut*
signifie **subir les plus grandes pertes**. Le mot vient de l''impôt que les
peuples vaincus versaient au vainqueur. *(1 pt)*

**Automédication** : le fait de **se soigner soi-même, sans avis médical**, en
choisissant et en dosant ses médicaments. *(1 pt)*

*On peut arriver au second par le découpage : auto- « soi-même » + médication
« fait de donner des médicaments ».*

**2. Le mot « imprégnée ». (2 pts)**

**a) Formation. (1 pt)** *Imprégnée* est formé par **dérivation** : préfixe
*im-*, variante de *in-* devant un *p*, qui marque ici la pénétration ; radical
*prégn-*, et suffixe *-é* du participe passé, auquel s''ajoute le *-e* de
l''accord au féminin.

*On accepte une réponse qui identifie le préfixe et le suffixe sans l''étymologie
du radical.*

**b) Nature et fonction. (1 pt)** C''est un **participe passé employé comme
adjectif qualificatif**, **épithète** du nom *moustiquaire*.

*C''est ici que le chapitre 29 se paie : la question a) demande la formation, la
question b) demande la nature et la fonction. Ce ne sont pas les mêmes
réponses, et chaque année des copies donnent deux fois la même.*

**3. Le verbe « Videz ». (2 pts)**

**a) Mode et temps. (1 pt — 0,5 chacun)** **Impératif présent**, deuxième
personne du pluriel.

**b) Réécriture à l''infinitif de consigne. (1 pt)** *« **Vider** les récipients
où l''eau stagne autour de la maison. »*

*Le sujet disparaît complètement, et le verbe ne porte plus aucune marque de
personne : c''est ce qui rend la consigne impersonnelle, comme sur une notice.*

**4. Les propositions de la phrase (7). (2 pts)**

**a) Relevé et nature. (1 pt — 0,5 chacune)**

> *« C''est pourquoi un voyageur peut tomber malade longtemps »* →
> **proposition principale**.
> *« après avoir quitté la zone où il a été piqué »* → la difficulté est ici :
> *après avoir quitté* est un **infinitif**, il ne forme pas de proposition
> subordonnée. La vraie subordonnée de la phrase est *« où il a été piqué »*,
> **proposition subordonnée relative**, introduite par le pronom relatif *où*.

**b) Fonction de la subordonnée. (1 pt)** *« où il a été piqué »* est
**complément de l''antécédent *la zone***, c''est-à-dire **épithète** de ce nom.

*Ce piège est exactement celui du chapitre 17 : un infinitif ou un participe ne
crée pas de proposition, parce qu''il n''y a pas de verbe conjugué. Entoure les
verbes conjugués d''abord, et tu ne te tromperas pas.*

**5. Réécriture avec accords. (2 pts)**

> *« Près d''un tiers des malades qui se présentent au dispensaire viennent pour
> lui, et **la population rurale paie** le plus lourd tribut. »*

*Barème : 1 pt pour l''accord du verbe au singulier — « paie » et non « paient »
—, 1 pt pour n''avoir rien changé d''autre. L''erreur attendue est de laisser le
verbe au pluriel par contamination du début de phrase.*

---

### Comment les points se perdent

Sur une copie moyenne, la perte se répartit presque toujours ainsi :

> **–2 pts** : procédés nommés sans que l''effet soit dit (question I.4) ;
> **–1,5 pt** : relevés sans citation ni numéro de phrase ;
> **–1 pt** : confusion entre formation du mot et nature et fonction ;
> **–1 pt** : l''infinitif pris pour une proposition subordonnée ;
> **–1 pt** : la question d''opinion traitée en une ligne.

Soit six points et demi, sur des questions dont aucune ne demande de talent.
', NULL, 15),
    (v_chapitre_id, 'Quiz du chapitre 30', 9, 'quiz', '{
  "titre": "Vérifie que tu as compris",
  "questions": [
    {
      "question": "Quelle est la différence entre un texte explicatif et un texte argumentatif ?",
      "choix": [
        "Aucune, ce sont deux noms pour la même chose",
        "L''explicatif part d''un fait admis et en montre le mécanisme ; l''argumentatif part d''une opinion discutable et cherche à convaincre",
        "L''explicatif est plus long",
        "L''argumentatif emploie l''impératif"
      ],
      "bonne": 1,
      "explication": "Le test : la phrase peut-elle être contestée par quelqu''un de raisonnable ? « Le paludisme se transmet par l''anophèle femelle » ne peut pas l''être. « La moustiquaire devrait être gratuite » le peut."
    },
    {
      "question": "Quelles sont les cinq marques du texte explicatif ?",
      "choix": [
        "Le passé simple, le je, les adjectifs, les images, les questions",
        "Présent de vérité générale, 3e personne neutre, connecteurs de cause et de conséquence, vocabulaire technique et définitions, procédés d''explication",
        "Les tirets, les numéros, les titres, les couleurs, la mise en page",
        "L''impératif, l''infinitif, le futur, le subjonctif, les connecteurs d''ordre"
      ],
      "bonne": 1,
      "explication": "La dernière proposition décrit le texte injonctif, pas l''explicatif. Les deux cohabitent dans une brochure de santé, et repérer la charnière entre eux est souvent une question d''examen."
    },
    {
      "question": "Quel est le plan en quatre temps d''un texte explicatif ?",
      "choix": [
        "Introduction, développement, transition, conclusion",
        "Le fait, la cause, la conséquence, la solution",
        "Thèse, antithèse, synthèse, ouverture",
        "Qui, quoi, où, quand"
      ],
      "bonne": 1,
      "explication": "Et c''est au quatrième temps que l''injonctif prend le relais : les verbes passent du présent de l''indicatif à l''impératif ou à l''infinitif."
    },
    {
      "question": "« Le parasite se cache dans le foie comme une graine attend la saison. » Quel procédé ?",
      "choix": [
        "Une définition",
        "Une comparaison, qui rend visible un phénomène invisible",
        "Une énumération",
        "Une statistique"
      ],
      "bonne": 1,
      "explication": "Et la réponse complète dit aussi l''effet : le lecteur ne peut pas se représenter un parasite dans un foie, mais il sait ce qu''est une graine qui dort. Nommer sans dire l''effet vaut la moitié des points."
    },
    {
      "question": "Que faut-il lire en premier dans une épreuve d''étude de texte ?",
      "choix": [
        "Le texte, deux fois",
        "Les questions, avant le texte : elles apprennent ce qu''il faut chercher",
        "Le nom de l''auteur",
        "Le barème"
      ],
      "bonne": 1,
      "explication": "Dix minutes passées sur les questions économisent trente minutes de relectures. On lit ensuite le texte en sachant qu''on cherche un champ lexical, deux sentiments et le mode d''un verbe."
    },
    {
      "question": "Une question vaut 2 points. Combien d''éléments faut-il donner ?",
      "choix": [
        "Un seul, mais excellent",
        "Deux : le barème des corrigés nationaux attribue un point par élément",
        "Autant que possible",
        "Cela n''a pas d''importance"
      ],
      "bonne": 1,
      "explication": "C''est la règle la plus mécanique du barème, vérifiable sur les corrigés harmonisés. Deux sentiments demandés, un point chacun ; quatre mots d''un champ lexical, un demi-point chacun."
    },
    {
      "question": "« Donnez la formation du mot » et « donnez la nature et la fonction » : même réponse ?",
      "choix": [
        "Oui",
        "Non : la formation attend le procédé et le découpage, la nature et la fonction attendent la classe grammaticale et le rôle dans la phrase",
        "Oui, si le mot est un adjectif",
        "Non, mais le barème est le même"
      ],
      "bonne": 1,
      "explication": "Pour « imprégnée » : formation = dérivation, préfixe im- et suffixe du participe ; nature et fonction = participe passé employé comme adjectif, épithète de « moustiquaire »."
    },
    {
      "question": "« après avoir quitté la zone où il a été piqué » : combien de propositions subordonnées ?",
      "choix": [
        "Deux",
        "Une seule : « où il a été piqué ». « Après avoir quitté » est un infinitif et ne forme pas de proposition",
        "Aucune",
        "Trois"
      ],
      "bonne": 1,
      "explication": "Pas de verbe conjugué, pas de proposition. Le réflexe du chapitre 17 règle la question : entoure d''abord les verbes conjugués, et compte."
    },
    {
      "question": "Dans la question d''opinion de la partie I, que doit contenir une réponse complète ?",
      "choix": [
        "Une seule phrase prudente",
        "Une position nette, une raison, et un exemple concret de préférence camerounais",
        "Un résumé du texte",
        "Trois citations"
      ],
      "bonne": 1,
      "explication": "Le correcteur n''évalue pas ton opinion, il évalue si tu sais la soutenir. « Cela dépend » sans trancher ensuite plafonne à un point sur deux."
    }
  ]
}', NULL, 5);

  RAISE NOTICE '6 leçons ajoutées au chapitre 30, Lecture méthodique : le texte explicatif et injonctif.';
END $fr3$;
