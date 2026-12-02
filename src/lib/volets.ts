// Sous-catégories des volets Citoyenneté et Culture : chaque rubrique s'ouvre
// au clic (menu dépliant) et détaille quelques points clés.

export type Point = { titre: string; texte: string };
export type RubriqueVolet = { id: string; titre: string; resume: string; points: Point[] };

export const RUBRIQUES_CITOYENNETE: RubriqueVolet[] = [
  {
    id: "constitution",
    titre: "La Constitution et les institutions",
    resume: "Le texte fondamental de l'État et l'organisation des pouvoirs.",
    points: [
      {
        titre: "La Constitution du Cameroun",
        texte:
          "Loi fondamentale du 18 janvier 1996, révisée en 2008. Elle fixe les principes de la République, les droits des citoyens et l'organisation des pouvoirs.",
      },
      {
        titre: "Les trois pouvoirs",
        texte:
          "Le pouvoir exécutif (le Président de la République et le Gouvernement), le pouvoir législatif (le Parlement : Assemblée nationale et Sénat) et le pouvoir judiciaire (les cours et tribunaux, avec la Cour suprême).",
      },
      {
        titre: "Les symboles de la République",
        texte:
          "Le drapeau vert, rouge, jaune frappé d'une étoile, l'hymne national et la devise « Paix, Travail, Patrie ». Le français et l'anglais sont les deux langues officielles.",
      },
      {
        titre: "La décentralisation",
        texte:
          "Les régions et les communes sont des collectivités territoriales décentralisées : elles gèrent des affaires locales au plus près des habitants.",
      },
    ],
  },
  {
    id: "droits-devoirs",
    titre: "Droits et devoirs",
    resume: "Ce que la loi garantit à chacun, et ce qu'elle attend de chacun.",
    points: [
      {
        titre: "Les droits de l'enfant",
        texte:
          "Droit à l'éducation, à la santé, à la protection contre la violence et l'exploitation, droit d'être entendu. Ils sont reconnus par la Convention des Nations unies relative aux droits de l'enfant, ratifiée par le Cameroun.",
      },
      {
        titre: "Les droits de l'élève",
        texte:
          "Être respecté, être évalué de façon juste, être informé du règlement intérieur et pouvoir s'exprimer par les délégués de classe.",
      },
      {
        titre: "Les devoirs du citoyen",
        texte:
          "Respecter les lois et les autres, protéger les biens publics, payer l'impôt une fois adulte, défendre la patrie et participer à la vie de la nation.",
      },
      {
        titre: "Les devoirs de l'élève",
        texte:
          "Assiduité, ponctualité, travail personnel, respect des enseignants, des camarades et du matériel de l'établissement.",
      },
    ],
  },
  {
    id: "corruption",
    titre: "Lutte contre la corruption",
    resume: "Reconnaître la corruption, refuser d'y participer et la signaler.",
    points: [
      {
        titre: "Qu'est-ce que la corruption ?",
        texte:
          "Donner, proposer ou accepter un avantage (argent, cadeau, faveur) pour obtenir ce à quoi on n'a pas droit, ou pour qu'une personne manque à son devoir.",
      },
      {
        titre: "À l'école aussi",
        texte:
          "Acheter une note, un sujet d'examen ou une place dans un établissement est de la corruption. La réussite se construit par le travail.",
      },
      {
        titre: "Les institutions chargées de la combattre",
        texte:
          "La Commission nationale anti-corruption (CONAC), créée en 2006, reçoit les dénonciations et mène des actions de prévention. Les tribunaux sanctionnent les infractions.",
      },
      {
        titre: "Les bons réflexes",
        texte:
          "Refuser, garder des preuves, en parler à un adulte de confiance et signaler les faits aux autorités compétentes.",
      },
    ],
  },
  {
    id: "vivre-ensemble",
    titre: "Vivre-ensemble et engagement civique",
    resume: "Tolérance, participation à la vie de la communauté et élections.",
    points: [
      {
        titre: "Le vivre-ensemble",
        texte:
          "Le Cameroun réunit de nombreux peuples, langues et religions. Le respect des différences et le dialogue garantissent la paix sociale.",
      },
      {
        titre: "S'engager dans sa communauté",
        texte:
          "Bénévolat, clubs scolaires, associations de quartier, actions de salubrité : chacun peut agir pour le bien commun.",
      },
      {
        titre: "Comprendre les élections",
        texte:
          "Le vote est secret et personnel. Au Cameroun, on devient électeur à 20 ans révolus, après inscription sur les listes électorales. Les élections sont organisées par ELECAM.",
      },
    ],
  },
];

export const RUBRIQUES_CULTURE: RubriqueVolet[] = [
  {
    id: "histoire",
    titre: "Histoire de l'Afrique",
    resume: "Des grandes civilisations du continent aux indépendances.",
    points: [
      {
        titre: "Les grands royaumes et empires",
        texte:
          "L'Égypte ancienne, Koush, Aksoum, les empires du Ghana, du Mali et Songhaï : des civilisations qui ont marqué l'histoire du monde.",
      },
      {
        titre: "Les royaumes du Cameroun",
        texte:
          "Le royaume bamoun, les chefferies de l'Ouest, les lamidats du Nord, les peuples de la côte et de la forêt : une grande diversité d'organisations politiques avant la colonisation.",
      },
      {
        titre: "La colonisation",
        texte:
          "Le Cameroun devient protectorat allemand en 1884. Après la Première Guerre mondiale, il est placé sous tutelle de la France et du Royaume-Uni.",
      },
      {
        titre: "Les indépendances",
        texte:
          "Le Cameroun sous administration française accède à l'indépendance le 1er janvier 1960. La réunification avec le Southern Cameroons intervient le 1er octobre 1961.",
      },
    ],
  },
  {
    id: "traditions-orales",
    titre: "Traditions orales",
    resume:
      "Contes, proverbes, épopées et langues : un savoir transmis de génération en génération.",
    points: [
      {
        titre: "Contes et proverbes",
        texte:
          "Ils transmettent des valeurs (courage, honnêteté, solidarité) et une sagesse pratique, souvent à travers des personnages animaux comme la tortue ou le lièvre.",
      },
      {
        titre: "Les épopées",
        texte:
          "Le mvet, chanté chez les peuples fang-beti, raconte de longues épopées au son d'un instrument du même nom. En Afrique de l'Ouest, les griots gardent la mémoire des familles et des royaumes.",
      },
      {
        titre: "Les langues",
        texte:
          "Le Cameroun compte plus de 250 langues nationales. Les connaître et les parler, c'est garder vivant le patrimoine.",
      },
    ],
  },
  {
    id: "arts",
    titre: "Arts",
    resume: "Artisanat, musique, danse et écriture.",
    points: [
      {
        titre: "Arts et artisanat",
        texte:
          "Sculpture sur bois, masques, perlage, tissage, poterie et travail du bronze : des savoir-faire reconnus dans le monde entier.",
      },
      {
        titre: "Musique et danse",
        texte:
          "Makossa, bikutsi, assiko, ambassa bey : la musique camerounaise est riche et variée. Chaque région a ses danses traditionnelles.",
      },
      {
        titre: "Une écriture camerounaise",
        texte:
          "À la fin du XIXe siècle, le sultan Njoya crée une écriture pour la langue bamoun, utilisée pour consigner l'histoire et les savoirs du royaume.",
      },
    ],
  },
  {
    id: "grandes-figures",
    titre: "Grandes figures",
    resume: "Des femmes et des hommes qui inspirent.",
    points: [
      {
        titre: "Au Cameroun",
        texte:
          "Le sultan Njoya, Rudolf Douala Manga Bell, Ruben Um Nyobè, l'écrivain Mongo Beti, le musicien Manu Dibango, et bien d'autres.",
      },
      {
        titre: "En Afrique",
        texte:
          "Soundiata Keïta, fondateur de l'empire du Mali, Kwame Nkrumah, Nelson Mandela, la prix Nobel de la paix Wangari Maathai.",
      },
      {
        titre: "Pourquoi les connaître ?",
        texte:
          "Leur parcours montre que l'audace, le travail et l'engagement permettent de changer les choses. Ils aident à construire une identité africaine positive.",
      },
    ],
  },
];
