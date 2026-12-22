import { MathText } from "@/components/math-text";
import {
  Barycentre,
  CercleTrigo,
  DeriveeTangente,
  SecondDegre,
  Statistiques,
  Suites,
  Transformations,
  Vecteurs,
} from "@/components/interactive/maths-widgets";
import {
  AnglesInscrits,
  ApplicationAffine,
  IdentitesRemarquables,
  Intervalles,
  PgcdCarreaux,
  PolygonesReguliers,
  RacineCarree,
  SectionPyramide,
  SystemeEquations,
  Thales,
  TrigoRectangle,
} from "@/components/interactive/maths3-widgets";
import {
  AffineMorceaux,
  AlgoEuclide,
  BalanceEquation,
  ComparerReels,
  CoordonneesVecteur,
  DevelopperAires,
  DiagrammesStats,
  DiviseursCommuns,
  DroiteDeuxPoints,
  EquationProduit,
  FractionIrreductible,
  FractionRationnelle,
  Polynomes,
  PuissancesRelatives,
  Radicaux,
} from "@/components/interactive/maths3-plus-widgets";
import {
  ArcsCapables,
  CubeOrthogonalite,
  DenombrementArbre,
  DistanceDroite,
  EspaceVectoriel,
  GrapheAdjacence,
  LimitesAsymptotes,
  MatriceTransformation,
  RepereEspace,
  SphereSection,
  StatsClasses,
  TangentesCercle,
} from "@/components/interactive/maths1c-widgets";
import {
  AcosBsin,
  EquationIrrationnelle,
  EquationTrigo,
  InequationTrigo,
  OperationsFonctions,
  PivotGauss,
  PolynomeDegre3,
  SommeProduitRacines,
} from "@/components/interactive/maths1c-plus-algebre";
import {
  AsymptoteOblique,
  CourbesCumulatives,
  FonctionDerivee,
  LireCourbe,
  PariteePeriodicite,
  SuiteArithmetique,
  SuiteGeometrique,
  TrianglePascal,
  VariationsDerivee,
} from "@/components/interactive/maths1c-plus-analyse";
import {
  ApplicationLineaire,
  Cocyclicite,
  DroiteParametrique,
  GrapheChaines,
  LignesNiveau,
  MatriceOperations,
  PlanEquation,
  ProjeteOrthogonal,
  SymetrieOrthogonale,
  TransformationAnalytique,
} from "@/components/interactive/maths1c-plus-geometrie";
import {
  EnergieElectrique,
  EnergieMecanique,
  IncertitudeMesure,
  LentilleMince,
  LoiHooke,
  OeilReduit,
  PointFonctionnement,
  QuantiteChaleur,
  TravailForce,
} from "@/components/interactive/physique-widgets";
import {
  ChampElectrique,
  ChampGravitation,
  DeviationElectrique,
  EquationDimensions,
  ForceLaplace,
  JustesseFidelite,
  LoisNewton,
  PenduleElastique,
  PenduleSimple,
  SatelliteOrbite,
  TirProjectile,
  VecteurFresnel,
} from "@/components/interactive/physique-tle-meca";
import {
  CapteurCaracteristique,
  CircuitRlc,
  CondensateurCharge,
  DecroissanceRadioactive,
  DiffusionCompton,
  EffetDoppler,
  FentesYoung,
  InterferencesOndes,
  NiveauxHydrogene,
  OndeProgressive,
  Photoelectrique,
  ResonanceRlc,
} from "@/components/interactive/physique-tle-ondes";
import {
  AcideAminePh,
  ChiraliteCarbone,
  ClasseAlcool,
  EsterificationEquilibre,
  OxydationAlcool,
} from "@/components/interactive/chimie-tle-orga";
import {
  AnalyseElementaire,
  CaracteresOrganiques,
  FormuleBrute,
  FormuleSimple,
  OrganiqueMineral,
  TestsElements,
} from "@/components/interactive/chimie1-analyse";
import {
  ChlorationMethane,
  CombustionAlcane,
  ConformationsEthane,
  Cyclanes,
  FamilleAlcanes,
  IsomeresAlcane,
  NomenclatureAlcane,
  PreparationMethane,
  ProprietesAlcanes,
} from "@/components/interactive/chimie1-alcanes";
import {
  CarbureAcetylene,
  CombustionInsature,
  DeshydratationAlcool,
  HydrogenationCatalyseur,
  IsomerieZE,
  Markovnikov,
  NomenclatureAlcene,
  PolymeresUsages,
  Polymerisation,
  ProprietesInsatures,
  StructureInsatures,
  TestDibrome,
} from "@/components/interactive/chimie1-insatures";
import {
  AromatiquesNomenclature,
  BenzeneAddition,
  BenzeneStructure,
  BenzeneSubstitution,
  ProprietesOxygenes,
  TestAldehydeCetone,
} from "@/components/interactive/chimie1-aromatiques";
import {
  CampingGaz,
  ComplexeArgiloHumique,
  DistillationPetrole,
  EngraisNpk,
  FamillesEngrais,
  GisementPetrole,
  IndiceOctane,
  RoleNpk,
} from "@/components/interactive/chimie1-petrole";
import {
  AcideMetal,
  ConstruirePile,
  CoupleRedox,
  MasseElectrodes,
  OxydantReducteur,
  PotentielsStandards,
  TestsIons,
} from "@/components/interactive/chimie1-redox-a";
import {
  AnodeSoluble,
  ApplicationsIndustrielles,
  Corrosion,
  CouplesNonMetalliques,
  DemiEquation,
  Electrolyse,
  ElectrolyseEau,
  Electronegativite,
  EquilibrerNo,
  Iodometrie,
  MaterielDosage,
  PointEquivalence,
  ReactionTotale,
  RedoxVoieSeche,
} from "@/components/interactive/chimie1-redox-b";
import {
  AcideFortFaible,
  CinetiqueEsterification,
  CourbeDosage,
  DosageRedox,
  EchellePh,
  EchellePka,
  FacteursCinetiques,
  NombreOxydation,
  PileDaniell,
  RedoxMetal,
  RegleGamma,
  VitesseReaction,
} from "@/components/interactive/chimie-tle-solutions";
import {
  BusOrdinateur,
  CaracteristiquesCpu,
  ComposantsUc,
  CouchesSysteme,
  DemarrageBios,
  SchemaFonctionnel,
  UnitesMesure,
} from "@/components/interactive/info1-materiel";
import {
  ArbreMaintenance,
  BoiteOutils,
  Defragmentation,
  DiagnosticPanne,
  MachineInfectee,
  MaintenanceLogicielle,
  NettoyageDisque,
  Partitionnement,
  ProtectionElectrique,
  ScanAntivirus,
  TypesMaintenance,
  TypesVirus,
} from "@/components/interactive/info1-maintenance";
import {
  AnalyseProbleme,
  ChoixTypes,
  Operateurs,
  PartiesAlgorithme,
  TraceVariables,
} from "@/components/interactive/info1-algo-a";
import {
  BouclePour,
  BoucleTantque,
  ComparerBoucles,
  ConditionsComposees,
  SelonCas,
  SiAlorsSinon,
  Tableaux,
} from "@/components/interactive/info1-algo-b";
import {
  FonctionProcedure,
  ProcedureParametres,
  Recursivite,
} from "@/components/interactive/info1-algo-c";
import {
  BaliseImage,
  BaliseLien,
  BalisesTexte,
  EditeurHtml,
  ListesHtml,
  StructurePage,
  TableauxHtml,
} from "@/components/interactive/info1-web-a";
import {
  ChampsInput,
  FeuilleStyle,
  FormulaireComplet,
  FormulaireHtml,
  PlacementsCss,
  SyntaxeCss,
} from "@/components/interactive/info1-web-b";
import {
  FormatsImage,
  InterfacePhotoshop,
  MatricielleVectorielle,
  Photomontage,
  PixelsDefinition,
  RetoucheImage,
  SonNumerique,
  VideoNumerique,
} from "@/components/interactive/info1-infographie";
import {
  CarteMere,
  FichePeripherique,
  FicheTechnique,
  PilotePeripherique,
  TypesLogiciels,
  TypesSystemes,
} from "@/components/interactive/inf7-materiel-a";
import {
  BlocAlimentation,
  CausesMaterielles,
  DiagnosticDysfonctionnement,
  DimensionnerOnduleur,
  EquipementsProtection,
  RisquesPoste,
  RolesOnduleur,
} from "@/components/interactive/inf7-materiel-b";
import {
  BulletinNotes,
  ClasseurFeuille,
  FonctionsTableur,
  MiseEnFormeCellule,
  ReferencesCellules,
  ZoneImpression,
} from "@/components/interactive/inf7-tableur";
import {
  ArchitecturesReseau,
  EtendueReseaux,
  InternetIntranetExtranet,
  PourquoiReseau,
  TopologiesLogiques,
  TopologiesPhysiques,
} from "@/components/interactive/inf7-reseau-a";
import {
  AdresseIp,
  CablesReseau,
  ClassesAdresses,
  EquipementsReseau,
  ProtocolesInternet,
  SupportsTransmission,
} from "@/components/interactive/inf7-reseau-b";
import { CarteReseau, CommandesReseau, MonterReseau } from "@/components/interactive/inf7-reseau-c";
import {
  Cardinalites,
  DecomposerSysteme,
  EntitePropriete,
  NiveauxMerise,
  ReglesGestion,
} from "@/components/interactive/inf7-merise-a";
import { ClesTables, NormaliserMcd, PassageMcdMld } from "@/components/interactive/inf7-merise-b";
import { FonctionsSgbd, ModelesBd, StructureTable } from "@/components/interactive/inf7-sgbd";
import {
  AlterDrop,
  CreateTable,
  InsertUpdateDelete,
  OperateursSql,
  RequeteSelect,
  SousLangagesSql,
} from "@/components/interactive/inf7-sql";
import {
  CreerTableAccess,
  FeuilleDonneesAccess,
  InterfaceAccess,
} from "@/components/interactive/inf7-access";
import {
  AlternativesLda,
  FamillesStructures,
  RepetitivesLda,
} from "@/components/interactive/inf7-algo-a";
import {
  CinqStructures,
  Enregistrement,
  ParcoursTableau,
  RechercheMax,
  RechercheSequentielle,
  StructureTableau,
  TraceExecution,
} from "@/components/interactive/inf7-algo-b";
import {
  ConstantesC,
  InstallerIde,
  LangagesProgrammation,
  PrintfScanf,
  StructureProgrammeC,
  VariablesC,
} from "@/components/interactive/inf7-c-a";
import {
  BouclesC,
  ErreursC,
  IfElseC,
  RechercheC,
  SwitchC,
  TableauC,
} from "@/components/interactive/inf7-c-b";
import {
  CourantsPhiloAfricaine,
  DistinguerPhilosophie,
  FrisePhiloAfricaine,
  TheseAuteurAfricaine,
} from "@/components/interactive/philo-afrique";
import {
  AnalyserSujet,
  BaremeEpreuve,
  DefinirConcept,
  PlanDissertation,
  QuatreTachesTexte,
  StructureTexte,
  ThemeProblemeThese,
} from "@/components/interactive/philo-methode";
import {
  ConnaitreAutrui,
  DouteCartesien,
  EtatDeNature,
  ImperatifCategorique,
  NotionsConscience,
  TopiquesFreud,
} from "@/components/interactive/philo-conscience";
import {
  DroitPerfectible,
  DroitPlusFort,
  LegalLegitime,
  NotionsEtat,
  QuelEtat,
  TroisContrats,
} from "@/components/interactive/philo-droit";
import {
  CasablancaMonrovia,
  CausesEtMarge,
  CroissanceDeveloppement,
  DeterminismeFatalisme,
  PeresPanafricanisme,
  TribunalCirconstances,
} from "@/components/interactive/philo-liberte";
import {
  CinqAttitudesMort,
  ComiteEthique,
  EssenceExistence,
  LaboratoireBernard,
  OpinionCroyanceScience,
  VieSansFin,
} from "@/components/interactive/philo-science";
import {
  CompterPropositions,
  ConstituantsPhrase,
  FormesDePhrase,
  JuxtapositionCoordination,
  PropositionsBepc,
  TypesDePhrases,
} from "@/components/interactive/fr3-phrase";
import {
  AccordCollectif,
  ChasseAccords,
  ImparfaitPasseSimple,
  PasseSimple,
  TempsIndicatif,
  TrouverLeSujet,
} from "@/components/interactive/fr3-accords";
import {
  ChampLexical,
  EtudeDeTexteBepc,
  FicheLecture,
  LectureMethodique,
  MontrerSentiment,
  NuancerSentiment,
} from "@/components/interactive/fr3-lecture";
import {
  CompteRenduFilm,
  PointDeVue,
  RaconterOral,
  SchemaActanciel,
  SchemaNarratif,
  VoixEtCorps,
} from "@/components/interactive/fr3-expression";
import {
  CompletiveCod,
  FonctionDuRelatif,
  IndicatifOuSubjonctif,
  PronomRelatif,
  QueRelatifOuCompletive,
  RelativeDeterminative,
} from "@/components/interactive/fr3-subordonnees";
import {
  DicteeHomophones,
  FamilleDeMots,
  FuturOuConditionnel,
  HomophoneContexte,
  SystemeHypothetique,
  ValeursConditionnel,
} from "@/components/interactive/fr3-orthographe";
import {
  DenoteConnote,
  EchelleConnotation,
  LectureArgumentative,
  MotChoisi,
  ProcederArgumentation,
  TrierArgumentation,
} from "@/components/interactive/fr3-argumenter";
import {
  ContredirePoliment,
  DebatRegle,
  InterventionOrale,
  PlanDialectique,
  RedactionArgumentee,
  TemoignageArgument,
} from "@/components/interactive/fr3-debat";
import {
  DirectIndirect,
  FormesDiscours,
  ModeCirconstancielle,
  NommerCirconstancielle,
  PonctuerDialogue,
  QuestionCinqBepc,
} from "@/components/interactive/fr3-circonstancielles";
import {
  AOuA,
  DeclencheursSubjonctif,
  DicteeGrammaticale,
  FormerSubjonctif,
  SubjonctifOuIndicatif1g,
  TestsHomophonesGram,
} from "@/components/interactive/fr3-grammatical";
import {
  AppreciatifDepreciatif,
  DegreAdhesion,
  DilemmeAndromaque,
  LireSceneTragedie,
  RelevierModalisateurs,
  StructureTragedie,
} from "@/components/interactive/fr3-tragedie";
import {
  ExprimerOpinion,
  HierarchiserArguments,
  ParagrapheArgumentatif,
  PresenterStand,
  RedigerTransition,
  RepondreQuestions,
} from "@/components/interactive/fr3-argumenter2";
import {
  AtelierSyllogisme,
  DetecteurSophismes,
  PositionsReligieuses,
  PreuvesDeDieu,
  ReligionDeuxUsages,
  VeriteValidite,
} from "@/components/interactive/philo-dieu";
import {
  AdditionnerRelatifs,
  ChiffreOuNombre,
  ComparerDecimaux,
  ComparerEntiers,
  CriteresDivisibilite,
  FractionsComparer,
  FractionsOperations,
  RelatifsDroiteGraduee,
  VirguleDecalage,
} from "@/components/interactive/m6-nombres";
import {
  ComparerSegmentsCompas,
  MediatriceEquidistance,
  MilieuSegment,
  NotationsDroite,
  ParalleleTransitivite,
  PerpendiculaireUnique,
  ReperageDroite,
} from "@/components/interactive/m6-droites";
import {
  AireTriangle,
  BissectriceCompas,
  CercleVocabulaire,
  ClasserAngles,
  ConstruireTriangle,
  DroitesDuTriangle,
  MesurerAngleRapporteur,
  PerimetreAireDisque,
  TrianglesParticuliers,
} from "@/components/interactive/m6-figures";
import {
  AiresQuadrilateres,
  AxesDeSymetrie,
  CentreDeSymetrie,
  FamilleParallelogrammes,
  SymetrieCentrale,
  SymetrieOrthogonalePliage,
} from "@/components/interactive/m6-symetries";
import {
  PatronCylindre,
  PatronPave,
  ReconnaitrePatron,
  VolumeCylindre,
  VolumePave,
} from "@/components/interactive/m6-solides";
import {
  Echelles,
  ExpressionsLitterales,
  PourcentagesConcrets,
  PrioritesOperations,
  TableauProportionnalite,
} from "@/components/interactive/m6-calcul";
import {
  CribleEratosthene,
  Criteres4Et25,
  DecompositionFacteursPremiers,
  DivisionEuclidiennePasAPas,
  FractionIrreductible5,
  FractionsMemeDenominateur,
  FractionsQuatreOperations,
  FractionsSommeDifference,
  PgdcPpmc,
  PuissancesMachine,
  RangerRelatifs5,
  RegleDesSignes,
  SommeRelatifsFlechee,
} from "@/components/interactive/m5-nombres";
import {
  BalanceEquation5,
  CoefficientsNommes,
  FrequencesStatistiques,
  GraphiqueProportionnalite,
  MiseEnEquation,
  PourcentageEchelle5,
  ProportionnaliteQuotients,
  TableauEffectifs,
  ValeurNumerique3Lettres,
  VocabulaireStatistique,
} from "@/components/interactive/m5-calcul";
import {
  AireTriangle5,
  ConstructionCompas5,
  DroitesTriangle5,
  InegaliteTriangulaire,
  MediatriceEnsemblePoints,
  SommeAnglesTriangle,
  TrianglesParticuliers5,
} from "@/components/interactive/m5-geometrie";
import {
  AiresParallelogrammeTrapeze,
  AxesCentresConfiguration,
  FamilleQuadrilateres5,
  PolygoneRegulier5,
  SymetriesConservation,
  SymetriesPolygones,
  TableauCorrespondance,
} from "@/components/interactive/m5-polygones";
import {
  AnglesOpposesSommet,
  AnglesParallelesSecante,
  CercleCirconscrit,
  CercleTangentePosition,
  ComplementaireSupplementaire,
  PositionsDeuxCercles,
} from "@/components/interactive/m5-angles";
import {
  AbscisseDroiteGraduee,
  AireSphere,
  CoordonneesQuadrillage,
  DistanceMilieuAbscisses,
  FigureSurQuadrillage,
  PatronPrismeDroit,
  PrismeDenombrement,
  RangerDecimauxRelatifs,
  SphereOuBoule,
  VolumeBoule,
  VolumePrisme,
} from "@/components/interactive/m5-reperage";
import {
  ChoisirPgdcOuPpmc,
  CritereDecimalite,
  EncadrementMultiplication,
  EnsemblesNombres,
  PgdcPpmcDecomposition,
  PuissancesRelatives4,
} from "@/components/interactive/m4-arithmetique";
import {
  DevelopperDistributivite,
  EquationPremierDegre4,
  FactoriserMethode,
  IdentitesRemarquablesAires,
  InequationSensInverse,
  MiseEnInequation,
} from "@/components/interactive/m4-calcul";
import {
  DiagrammeBatonsBandes,
  FrequencesMode,
  LineariteTableau,
  MoyennePonderee,
  ProduitEnCroix,
} from "@/components/interactive/m4-donnees";
import {
  AngleCentreArc,
  BissectriceEquidistance4,
  DistancePointDroite,
  DroiteCerclePositions,
  PointsConcoursTriangle,
  PythagoreReciproque,
  RelationMetriqueHauteur,
  TangentesPointExterieur,
  TheoremeMilieux,
} from "@/components/interactive/m4-geometrie";
import {
  CoordonneesPlan4,
  RelationChasles,
  TranslationConservation,
  TranslationVecteur,
  TypesDeReperes,
  VecteurTroisCaracteres,
  VecteursParallelogramme,
} from "@/components/interactive/m4-vecteurs";
import {
  ConeTroisLongueurs,
  DroitesEspacePave,
  PatronConeSecteur,
  PatronPyramideCarree,
  PositionsPlansEspace,
  PyramideDenombrement,
  VolumeConeTiers,
  VolumePyramideTiers,
} from "@/components/interactive/m4-espace";
import {
  EquationsFormes2a,
  FractionRationnelle2a,
  ProduitsRemarquablesDegre3,
  RadicauxConjugue,
  SystemesDeuxMethodes,
  TableauSignes2a,
  ValeurAbsolueIntervalles,
} from "@/components/interactive/s2a-nombres";
import {
  ArbresDenombrement,
  DiagrammeCirculaire2a,
  DiagrammeVenn,
  FonctionsUsuelles2a,
  ImageAntecedentCourbe,
  ProportionnaliteSituations2a,
  TableauStatistique2a,
  TauxAccroissement2a,
} from "@/components/interactive/s2a-fonctions";
import {
  EncadrementDifference2c,
  EquationsFormes2c,
  FonctionsReference2c,
  FormeCanonique2c,
  ImagesDirecteReciproque,
  LoiCompositionInterne,
  ProgrammationLineaire2c,
  StructureGroupe,
  TauxVariations2c,
  ValeurAbsolueDistance,
} from "@/components/interactive/s2c-calcul";
import {
  DispersionEcartType,
  PositionStatistique2c,
  SeriesGroupeesCumuls,
} from "@/components/interactive/s2c-statistiques";
import {
  AngleInscritCentre,
  AnglesAssocies,
  BasePlanCoordonnees,
  CercleTrigonometriqueRadian,
  DeterminantColinearite,
  QuadrilatereInscriptible,
  RelationsTrigonometriques,
} from "@/components/interactive/s2c-vecteurs";
import {
  AxiomesIncidenceEspace,
  CercleEquation2c,
  DroiteEquations2c,
  HomothetieCheminMinimum,
  IsometriesPlan,
  PositionsRelativesCube,
  ProduitScalaireExpressions,
  RelationsMetriquesTriangle,
} from "@/components/interactive/s2c-geometrie";
import {
  TrierNiveaux,
  NiveauSituation,
  TraduireNiveau,
} from "@/components/interactive/fr3-niveaux";
import { FamillesFigures, NommerFigure, EffetFigure } from "@/components/interactive/fr3-figures";
import {
  SortesPronominaux,
  TestCodCoi,
  AccorderPronominal,
} from "@/components/interactive/fr3-pronominaux";
import {
  FormerImperatif,
  PronomsImperatif,
  ImperatifNegatif,
  ValeursImperatif,
} from "@/components/interactive/fr3-imperatif";
import { FabriquerMot, RacinesSante, FamillesDeMots } from "@/components/interactive/fr3-mots";
import {
  ExplicatifOuInjonctif,
  ProcedesExplicatifs,
  MethodeEtudeTexte,
} from "@/components/interactive/fr3-explicatif";
import {
  MonterIntroduction,
  MonterConclusion,
  RecitQuiArgumente,
} from "@/components/interactive/fr3-argumentation2";
import {
  LireImage,
  IntroduireCitation,
  MinuteDevantJury,
} from "@/components/interactive/fr3-oral2";

/**
 * Leçons de type "interactif" : des simulations que l'élève manipule directement
 * dans le site, sans dépendre d'un site extérieur ni d'une bonne connexion.
 * Le contenu de la leçon est un petit JSON : { "widget": "...", "consigne": "..." }.
 */

export const INTERACTIFS = [
  {
    value: "cercle-trigo",
    label: "Cercle trigonométrique",
    description: "Déplacer M sur le cercle et lire cos, sin et tan en direct.",
  },
  {
    value: "second-degre",
    label: "Parabole et discriminant",
    description: "Régler a, b, c et voir Δ, les racines et le sommet changer.",
  },
  {
    value: "derivee-tangente",
    label: "De la sécante à la tangente",
    description: "Faire tendre h vers 0 et voir apparaître le nombre dérivé.",
  },
  {
    value: "vecteurs",
    label: "Vecteurs : somme et produit scalaire",
    description: "Tirer deux vecteurs, lire la somme, la norme et l'angle.",
  },
  {
    value: "barycentre",
    label: "Barycentre de trois points",
    description: "Changer les poids α, β, γ et suivre le point G.",
  },
  {
    value: "suites",
    label: "Suites arithmétiques et géométriques",
    description: "Comparer les deux types de suites terme par terme.",
  },
  {
    value: "statistiques",
    label: "Série statistique à construire",
    description: "Modifier les effectifs et observer moyenne, médiane et écart-type.",
  },
  {
    value: "transformations",
    label: "Translation, rotation, homothétie",
    description: "Transformer une figure et comparer avec l'originale.",
  },
  {
    value: "pgcd-carreaux",
    label: "PGCD : carreler une pièce",
    description: "Algorithme d'Euclide et plus grand carreau possible, sans aucune coupe.",
  },
  {
    value: "racine-carree",
    label: "Racine carrée : le côté d'un carré",
    description: "Voir la racine carrée comme une longueur, et l'encadrer entre deux entiers.",
  },
  {
    value: "intervalles",
    label: "Intervalles de ℝ",
    description: "Crochets ouverts ou fermés, et test d'appartenance sur la droite graduée.",
  },
  {
    value: "identites-remarquables",
    label: "Identités remarquables par les aires",
    description: "Comprendre (a+b)², (a−b)² et (a−b)(a+b) en découpant un carré.",
  },
  {
    value: "application-affine",
    label: "Application linéaire et affine",
    description: "Régler a et b, lire une image et un antécédent sur la droite.",
  },
  {
    value: "systeme-equations",
    label: "Système de deux équations",
    description: "Deux droites : point d'intersection, parallèles ou confondues.",
  },
  {
    value: "thales",
    label: "Propriété de Thalès",
    description: "Déplacer la parallèle et voir les trois rapports rester égaux.",
  },
  {
    value: "trigo-rectangle",
    label: "Trigonométrie dans le triangle rectangle",
    description: "Cosinus, sinus et tangente d'un angle aigu, avec les côtés nommés.",
  },
  {
    value: "angles-inscrits",
    label: "Angles inscrits et angle au centre",
    description: "Déplacer M sur le cercle : l'angle inscrit ne bouge pas.",
  },
  {
    value: "polygones-reguliers",
    label: "Polygones réguliers",
    description: "De 3 à 12 côtés : angle au centre, apothème, périmètre et aire.",
  },
  {
    value: "section-pyramide",
    label: "Section d'une pyramide ou d'un cône",
    description: "Coupe parallèle à la base : les rapports k, k² et k³.",
  },
  {
    value: "diviseurs-communs",
    label: "Diviseurs communs, PGCD et PPCM",
    description: "Lister les diviseurs et les multiples de deux nombres, et repérer les communs.",
  },
  {
    value: "algo-euclide",
    label: "Les deux algorithmes du PGCD",
    description:
      "Comparer les divisions d'Euclide et les soustractions successives, étape par étape.",
  },
  {
    value: "fraction-irreductible",
    label: "Rendre une fraction irréductible",
    description: "Simplifier par les facteurs premiers, ou d'un coup par le PGCD.",
  },
  {
    value: "radicaux",
    label: "Simplifier un radical",
    description:
      "Sortir le plus grand carré du radical, et voir la racine comme le côté d'un carré.",
  },
  {
    value: "comparer-reels",
    label: "Encadrer un nombre réel",
    description: "Serrer √2, π ou 7/3 entre deux décimaux, de l'unité au millième.",
  },
  {
    value: "puissances-relatives",
    label: "Puissances d'exposant entier relatif",
    description: "Vérifier les règles de calcul en changeant la base et les deux exposants.",
  },
  {
    value: "developper-reduire",
    label: "Développer par les aires",
    description: "Voir (ax+b)(cx+d) comme l'aire d'un rectangle découpé en quatre morceaux.",
  },
  {
    value: "polynomes",
    label: "Polynôme : degré, valeur, racine",
    description: "Régler les coefficients, calculer P(x) et chercher une racine sur la courbe.",
  },
  {
    value: "fraction-rationnelle",
    label: "Fraction rationnelle et valeur interdite",
    description: "Repérer la valeur qui annule le dénominateur et celle qui annule la fraction.",
  },
  {
    value: "balance-equation",
    label: "La balance : résoudre ax + b = c",
    description: "Équilibrer les deux plateaux pour comprendre les deux étapes de la résolution.",
  },
  {
    value: "equation-produit",
    label: "Équation produit et équation quotient",
    description: "Un produit nul, une fraction nulle : où sont les solutions, où est le piège.",
  },
  {
    value: "affine-morceaux",
    label: "Forfait téléphonique : affine par morceaux",
    description: "Partie constante puis partie croissante, sur un cas concret en FCFA.",
  },
  {
    value: "diagrammes-stats",
    label: "Trois diagrammes pour une série",
    description: "Mêmes données en bâtons, en histogramme et en secteurs circulaires.",
  },
  {
    value: "coordonnees-vecteur",
    label: "Coordonnées d'un vecteur",
    description: "Lire les coordonnées de AB, calculer sa norme et tester la colinéarité.",
  },
  {
    value: "droite-deux-points",
    label: "Droite passant par deux points",
    description: "Coefficient directeur, équation, et position par rapport à une seconde droite.",
  },
  {
    value: "denombrement-arbre",
    label: "Dénombrement : l'arbre de choix",
    description: "p-uplets, arrangements et combinaisons, avec toutes les listes affichées.",
  },
  {
    value: "graphe-adjacence",
    label: "Graphes : sommets, arêtes et matrice",
    description: "Créer des arêtes, lire les degrés, tester la connexité et la chaîne eulérienne.",
  },
  {
    value: "stats-classes",
    label: "Série statistique regroupée en classes",
    description: "Histogramme, effectifs cumulés, médiane lue graphiquement, quartiles.",
  },
  {
    value: "limites-asymptotes",
    label: "Limites et asymptotes",
    description: "Fonction homographique : asymptote verticale, horizontale et limites.",
  },
  {
    value: "arcs-capables",
    label: "Arcs capables",
    description: "L'ensemble des points qui voient un segment sous un angle donné.",
  },
  {
    value: "matrice-transformation",
    label: "Matrice 2×2 et application linéaire",
    description: "Image d'une figure, images de i et j, déterminant et aire.",
  },
  {
    value: "espace-vectoriel",
    label: "Combinaison linéaire, famille libre ou liée",
    description: "Régler α et β, voir le plan engendré ou la droite d'une famille liée.",
  },
  {
    value: "distance-droite",
    label: "Distance d'un point à une droite",
    description: "Vecteur normal, projeté orthogonal et formule de la distance.",
  },
  {
    value: "tangentes-cercle",
    label: "Tangentes à un cercle issues d'un point",
    description: "Deux tangentes, une seule ou aucune, et la longueur √(OP² − R²).",
  },
  {
    value: "cube-orthogonalite",
    label: "Orthogonalité dans l'espace",
    description: "Sur un cube : droites orthogonales, droite perpendiculaire à un plan.",
  },
  {
    value: "repere-espace",
    label: "Repère de l'espace",
    description: "Placer un point par ses trois coordonnées et calculer OM.",
  },
  {
    value: "sphere-section",
    label: "Sphère coupée par un plan",
    description: "Section sécante, tangente ou vide, et le rayon r = √(R² − d²).",
  },
  {
    value: "incertitude-mesure",
    label: "Incertitude sur une mesure",
    description: "Encadrement d'une mesure, incertitude absolue et relative.",
  },
  {
    value: "loi-hooke",
    label: "Loi de Hooke et limite élastique",
    description: "Allongement d'un ressort, et ce qui se passe quand le modèle ne tient plus.",
  },
  {
    value: "travail-force",
    label: "Travail d'une force",
    description: "W = F·d·cos α : force motrice, résistante ou de travail nul.",
  },
  {
    value: "energie-mecanique",
    label: "Énergie mécanique sur une piste",
    description: "Conversion cinétique et potentielle, avec ou sans frottement.",
  },
  {
    value: "quantite-chaleur",
    label: "Chaleur et changements d'état",
    description: "Courbe de chauffage de l'eau, de la glace à la vapeur.",
  },
  {
    value: "lentille-mince",
    label: "Lentille mince",
    description: "Tracé des rayons, position et nature de l'image, grandissement.",
  },
  {
    value: "oeil-reduit",
    label: "L'œil réduit et l'accommodation",
    description: "Œil normal, myope ou hypermétrope, et image sur la rétine.",
  },
  {
    value: "point-fonctionnement",
    label: "Générateur, récepteur, point de fonctionnement",
    description: "Croisement des deux caractéristiques, rendement et pertes.",
  },
  {
    value: "energie-electrique",
    label: "Énergie consommée et facture",
    description: "Du watt au kilowattheure, puis au coût en FCFA.",
  },
  {
    value: "justesse-fidelite",
    label: "Justesse et fidélité d'un appareil",
    description: "Un tir sur cible : erreurs systématiques et erreurs aléatoires séparées.",
  },
  {
    value: "equation-dimensions",
    label: "Équations aux dimensions",
    description: "Tester l'homogénéité d'une relation, terme par terme.",
  },
  {
    value: "champ-gravitation",
    label: "Champ de gravitation",
    description: "Le vecteur champ autour d'une planète, et la loi en 1/r².",
  },
  {
    value: "champ-electrique",
    label: "Champ électrique de deux charges",
    description: "Lignes de champ, sonde mobile, et recherche du point où E est nul.",
  },
  {
    value: "force-laplace",
    label: "Force de Laplace",
    description: "F = B·I·ℓ·sin α, avec le sens donné par la règle des trois doigts.",
  },
  {
    value: "lois-newton",
    label: "Plan incliné et lois de Newton",
    description: "Bilan des forces, seuil de glissement et accélération g·sin α.",
  },
  {
    value: "tir-projectile",
    label: "Tir d'un projectile",
    description: "Parabole, flèche, portée, et l'angle de 45° qui porte le plus loin.",
  },
  {
    value: "deviation-electrique",
    label: "Déviation d'un électron",
    description: "Parabole entre les plaques, droite après, et condition de sortie.",
  },
  {
    value: "satellite-orbite",
    label: "Satellite en orbite",
    description: "Vitesse, période, orbite géostationnaire et troisième loi de Kepler.",
  },
  {
    value: "vecteur-fresnel",
    label: "Vecteurs de Fresnel",
    description: "Addition de deux sinusoïdes transformée en addition de vecteurs.",
  },
  {
    value: "pendule-elastique",
    label: "Pendule élastique",
    description: "Masse et ressort : période, isochronisme et échange des énergies.",
  },
  {
    value: "pendule-simple",
    label: "Pendule simple",
    description: "T = 2π√(ℓ/g), et la limite de l'approximation des petites oscillations.",
  },
  {
    value: "condensateur-charge",
    label: "Charge et décharge d'un condensateur",
    description: "Exponentielle, constante de temps RC, les 63 % et les 37 %.",
  },
  {
    value: "circuit-rlc",
    label: "Oscillations libres d'un circuit RLC",
    description: "Formule de Thomson, amortissement et passage au régime critique.",
  },
  {
    value: "resonance-rlc",
    label: "Résonance d'un circuit RLC",
    description: "Courbe d'intensité, impédance, déphasage et facteur de qualité.",
  },
  {
    value: "capteur-caracteristique",
    label: "Caractéristique d'un capteur",
    description: "Thermistance, photorésistance, Pt100 : linéaire ou non, et seuil de bascule.",
  },
  {
    value: "onde-progressive",
    label: "Onde progressive sur une corde",
    description: "λ = v/N, points en phase et en opposition de phase.",
  },
  {
    value: "interferences-ondes",
    label: "Interférences de deux sources",
    description: "Hyperboles, différence de marche, lignes ventrales et nodales.",
  },
  {
    value: "fentes-young",
    label: "Fentes de Young",
    description: "Franges, interfrange i = λD/a, et la frange centrale blanche.",
  },
  {
    value: "effet-doppler",
    label: "Effet Doppler",
    description: "Fronts d'onde serrés devant, écartés derrière, et le mur du son.",
  },
  {
    value: "niveaux-hydrogene",
    label: "Niveaux d'énergie de l'hydrogène",
    description: "Transitions, énergie du photon, séries de Lyman et de Balmer.",
  },
  {
    value: "photoelectrique",
    label: "Effet photoélectrique",
    description:
      "Seuil, travail d'extraction, et le rôle respectif de la couleur et de l'intensité.",
  },
  {
    value: "diffusion-compton",
    label: "Diffusion Compton",
    description: "Choc photon-électron, décalage Δλ et dépendance à l'angle.",
  },
  {
    value: "decroissance-radioactive",
    label: "Décroissance radioactive",
    description: "Courbe exponentielle, demi-vie, et un échantillon de 100 noyaux.",
  },
  {
    value: "classe-alcool",
    label: "Classe d'un alcool",
    description: "Compter les voisins carbonés : primaire, secondaire ou tertiaire.",
  },
  {
    value: "oxydation-alcool",
    label: "Oxydation ménagée d'un alcool",
    description: "Produit obtenu selon la classe, et tests 2,4-DNPH, Tollens, papier pH.",
  },
  {
    value: "esterification-equilibre",
    label: "Équilibre d'estérification",
    description: "Rendements de 67, 60 et 5 %, et ce qui déplace vraiment l'équilibre.",
  },
  {
    value: "acide-amine-ph",
    label: "Les trois formes d'un acide α-aminé",
    description: "Cation, zwitterion, anion, et le point isoélectrique.",
  },
  {
    value: "chiralite-carbone",
    label: "Chiralité d'un carbone",
    description: "Quatre groupes différents, énantiomères et image dans un miroir.",
  },
  {
    value: "echelle-pka",
    label: "Échelle des pKa",
    description: "Comparer la force des acides et des bases sur un même axe.",
  },
  {
    value: "regle-gamma",
    label: "Règle du gamma",
    description: "Prévoir la réaction entre deux couples et calculer sa constante.",
  },
  {
    value: "echelle-ph",
    label: "Échelle des pH du quotidien",
    description: "Du jus de citron à la soude, avec les concentrations correspondantes.",
  },
  {
    value: "acide-fort-faible",
    label: "Acide fort et acide faible",
    description: "pH en fonction de la concentration, et taux d'ionisation.",
  },
  {
    value: "courbe-dosage",
    label: "Courbe de dosage acido-basique",
    description: "Saut de pH, équivalence, demi-équivalence et choix de l'indicateur.",
  },
  {
    value: "vitesse-reaction",
    label: "Vitesse et méthode des tangentes",
    description: "Lire une vitesse instantanée et placer le temps de demi-réaction.",
  },
  {
    value: "facteurs-cinetiques",
    label: "Les facteurs cinétiques",
    description:
      "Température, concentration, catalyseur, surface : la pente change, pas le palier.",
  },
  {
    value: "cinetique-esterification",
    label: "Cinétique de l'estérification",
    description: "Estérification et hydrolyse aboutissent au même équilibre.",
  },
  {
    value: "redox-metal",
    label: "Réactivité des métaux",
    description: "Quel métal déplace quel ion, et pourquoi, d'après les potentiels.",
  },
  {
    value: "nombre-oxydation",
    label: "Nombre d'oxydation",
    description: "Calcul détaillé, puis oxydation ou réduction selon la variation.",
  },
  {
    value: "pile-daniell",
    label: "Pile et force électromotrice",
    description: "Pôles, sens des électrons, f.é.m. et rôle du pont salin.",
  },
  {
    value: "dosage-redox",
    label: "Dosage d'oxydoréduction",
    description: "Permanganate et fer II, avec le coefficient 5 à ne pas oublier.",
  },
  {
    value: "somme-produit-racines",
    label: "Somme, produit et factorisation",
    description: "Deviner les racines d'un trinôme sans calculer le discriminant.",
  },
  {
    value: "equation-irrationnelle",
    label: "Équation irrationnelle et solutions parasites",
    description: "Voir pourquoi élever au carré ajoute des solutions qu'il faut écarter.",
  },
  {
    value: "polynome-degre3",
    label: "Polynôme de degré 3",
    description: "Racine évidente, factorisation, puis trinôme restant.",
  },
  {
    value: "pivot-gauss",
    label: "Le pivot de Gauss, étape par étape",
    description: "Suivre l'élimination des inconnues sur un système de trois équations.",
  },
  {
    value: "equation-trigo",
    label: "Résoudre cos x = a, sin x = a, tan x = a",
    description: "Lire les solutions directement sur le cercle trigonométrique.",
  },
  {
    value: "acos-bsin",
    label: "Réduire a cos x + b sin x",
    description: "Transformer une somme de sinusoïdes en une seule, d'amplitude R.",
  },
  {
    value: "inequation-trigo",
    label: "Inéquation trigonométrique",
    description: "L'arc solution, tracé sur le cercle, avec ses deux bornes.",
  },
  {
    value: "operations-fonctions",
    label: "Somme, produit, quotient et composée",
    description:
      "Construire une nouvelle fonction à partir de deux autres, et trouver son domaine.",
  },
  {
    value: "lire-courbe",
    label: "Lire une courbe",
    description: "Image, antécédents, variations et extremums, à lire sur le graphique.",
  },
  {
    value: "parite-periodicite",
    label: "Parité, imparité, périodicité",
    description: "Reconnaître les symétries qui permettent de réduire l'étude.",
  },
  {
    value: "fonction-derivee",
    label: "La fonction dérivée à côté de sa courbe",
    description: "Voir la pente de la tangente devenir l'ordonnée de la dérivée.",
  },
  {
    value: "variations-derivee",
    label: "Signe de la dérivée et sens de variation",
    description: "Les zones de croissance et de décroissance, et les extremums.",
  },
  {
    value: "asymptote-oblique",
    label: "L'asymptote oblique",
    description: "Mesurer l'écart entre la courbe et sa droite asymptote.",
  },
  {
    value: "suite-arithmetique",
    label: "Suite arithmétique",
    description: "Des points alignés, une raison constante et la somme des termes.",
  },
  {
    value: "suite-geometrique",
    label: "Suite géométrique",
    description: "Multiplier par q à chaque rang : convergence ou explosion.",
  },
  {
    value: "courbes-cumulatives",
    label: "Courbes cumulatives et médiane",
    description: "Lire la médiane d'une série groupée à l'intersection des deux courbes.",
  },
  {
    value: "triangle-pascal",
    label: "Triangle de Pascal et binôme",
    description: "Chaque case, somme des deux du dessus, donne un coefficient du binôme.",
  },
  {
    value: "graphe-chaines",
    label: "Chaînes, cycles et connexité",
    description: "Relier des villes et tester la connexité du graphe obtenu.",
  },
  {
    value: "lignes-niveau",
    label: "Les lignes de niveau",
    description: "MA² + MB², MA/MB et le produit scalaire : trois familles de cercles.",
  },
  {
    value: "cocyclicite",
    label: "Cocyclicité et angle inscrit",
    description: "Quatre points voient-ils le même segment sous le même angle ?",
  },
  {
    value: "symetrie-orthogonale",
    label: "La symétrie orthogonale",
    description: "Le milieu sur l'axe, la perpendicularité, et l'orientation retournée.",
  },
  {
    value: "transformation-analytique",
    label: "Expressions analytiques des transformations",
    description: "Translation, rotation et homothétie, lues sur les coordonnées.",
  },
  {
    value: "matrice-operations",
    label: "Somme, produit et déterminant de matrices",
    description: "Vérifier que le produit de deux matrices n'est pas commutatif.",
  },
  {
    value: "application-lineaire",
    label: "Une application linéaire et sa matrice",
    description: "Les colonnes sont les images des vecteurs de base, le déterminant est une aire.",
  },
  {
    value: "droite-parametrique",
    label: "Droite de l'espace, en paramétrique",
    description: "Faire varier t et voir le point balayer la droite.",
  },
  {
    value: "plan-equation",
    label: "Équation cartésienne d'un plan",
    description: "Le vecteur normal, le test d'appartenance et la distance d'un point.",
  },
  {
    value: "projete-orthogonal",
    label: "Le projeté orthogonal",
    description: "Projeter un point sur un plan ou sur une droite de l'espace.",
  },
  {
    value: "organique-mineral",
    label: "Organique ou minéral ?",
    description: "Chauffer six échantillons et trier les deux familles, pièges compris.",
  },
  {
    value: "caracteres-organiques",
    label: "Les quatre caractères",
    description: "Comparer un composé organique et le sel face à quatre tests.",
  },
  {
    value: "tests-elements",
    label: "Les trois tests d'identification",
    description: "Chercher le carbone, l'hydrogène et l'azote dans un composé.",
  },
  {
    value: "analyse-elementaire",
    label: "De la combustion aux pourcentages",
    description: "Peser le CO₂ et l'eau, en déduire la composition centésimale.",
  },
  {
    value: "formule-brute",
    label: "Trouver la formule brute",
    description: "Des pourcentages et d'une masse molaire aux indices x, y et z.",
  },
  {
    value: "formule-simple",
    label: "La formule la plus simple",
    description: "Quand la masse molaire manque : le rapport et le multiplicateur k.",
  },
  {
    value: "famille-alcanes",
    label: "Les trois écritures d'une molécule",
    description: "Brute, développée, semi-développée, sur le même alcane.",
  },
  {
    value: "nomenclature-alcane",
    label: "Construire et nommer un alcane",
    description: "Déplacer la ramification et voir la numérotation basculer.",
  },
  {
    value: "isomeres-alcane",
    label: "Compter les isomères",
    description: "Les isomères de chaîne, du propane au décane.",
  },
  {
    value: "cyclanes",
    label: "Les cyclanes et leur stabilité",
    description: "L'angle du cycle, la tension, et pourquoi le cyclohexane gagne.",
  },
  {
    value: "conformations-ethane",
    label: "Faire tourner la molécule d'éthane",
    description: "La projection de Newman et la courbe d'énergie.",
  },
  {
    value: "proprietes-alcanes",
    label: "Ébullition et ramification",
    description: "La longueur de chaîne et la compacité font le point d'ébullition.",
  },
  {
    value: "combustion-alcane",
    label: "Équilibrer une combustion",
    description: "Complète ou incomplète, avec les volumes d'air et de CO₂.",
  },
  {
    value: "chloration-methane",
    label: "La chloration du méthane",
    description: "Quatre substitutions successives, et le rôle de la lumière.",
  },
  {
    value: "preparation-methane",
    label: "Préparer le méthane au laboratoire",
    description: "Le carbure d'aluminium, les impuretés et le rendement.",
  },
  {
    value: "structure-insatures",
    label: "La géométrie des insaturés",
    description: "De l'éthane à l'acétylène : angles, longueurs et rotation.",
  },
  {
    value: "nomenclature-alcene",
    label: "Nommer un alcène ou un alcyne",
    description: "La chaîne, la position de la liaison, le plus petit indice.",
  },
  {
    value: "isomerie-ze",
    label: "Reconnaître les isomères Z et E",
    description: "Changer les quatre groupes et voir si la stéréo-isomérie existe.",
  },
  {
    value: "combustion-insature",
    label: "Combustion d'un alcène ou d'un alcyne",
    description: "Retrouver les coefficients plutôt que les apprendre par cœur.",
  },
  {
    value: "hydrogenation-catalyseur",
    label: "Hydrogéner avec Pd ou avec Ni",
    description: "Le catalyseur décide : on s'arrête à l'alcène, ou on va à l'alcane.",
  },
  {
    value: "markovnikov",
    label: "La règle de Markovnikov",
    description: "Compter les hydrogènes et prévoir le produit majoritaire.",
  },
  {
    value: "test-dibrome",
    label: "Le test au dibrome",
    description: "La décoloration qui révèle une liaison multiple, et le dosage.",
  },
  {
    value: "polymerisation",
    label: "Fabriquer un polymère",
    description: "Du monomère à la macromolécule : motif, indice et masse.",
  },
  {
    value: "polymeres-usages",
    label: "Du monomère à l'objet",
    description: "Remonter d'un sachet ou d'un tuyau jusqu'au monomère.",
  },
  {
    value: "carbure-acetylene",
    label: "La lampe à carbure",
    description: "Préparer l'acétylène, mesurer le rendement, allumer le bec.",
  },
  {
    value: "deshydratation-alcool",
    label: "Hydrater, déshydrater",
    description: "Deux réactions inverses que les conditions seules départagent.",
  },
  {
    value: "benzene-structure",
    label: "Le nuage délocalisé",
    description: "Kekulé contre le noyau benzénique, et l'expérience qui tranche.",
  },
  {
    value: "aromatiques-nomenclature",
    label: "Ortho, méta, para",
    description: "Placer les groupes sur le cycle et lire le nom qui en découle.",
  },
  {
    value: "benzene-addition",
    label: "Additionner sur le benzène",
    description: "Les conditions sévères qu'exige le noyau délocalisé.",
  },
  {
    value: "benzene-substitution",
    label: "Substituer sur le benzène",
    description: "Halogénation, nitration, Friedel et Crafts, étape par étape.",
  },
  {
    value: "test-aldehyde-cetone",
    label: "Le laboratoire d'identification",
    description: "DNPH, Schiff, Fehling, Tollens : conclure en deux tests.",
  },
  {
    value: "gisement-petrole",
    label: "Explorer un gisement",
    description: "Profondeur, géothermie, durée : les trois facteurs de formation.",
  },
  {
    value: "distillation-petrole",
    label: "La colonne à plateaux",
    description: "Six coupes de volatilité croissante à partir d'un brut.",
  },
  {
    value: "indice-octane",
    label: "Améliorer un carburant",
    description: "Ramifier, cycliser, et regarder le moteur cesser de cogner.",
  },
  {
    value: "camping-gaz",
    label: "La bouteille de gaz et la cuisine",
    description: "Le CO₂, l'eau et l'air que demande une bouteille de butane.",
  },
  {
    value: "complexe-argilo-humique",
    label: "Le sol qui retient, le sol qui lessive",
    description: "Ce que le complexe argilo-humique garde, ce que la pluie emporte.",
  },
  {
    value: "role-npk",
    label: "Nourrir une plante",
    description: "Couper l'azote, le phosphore ou le potassium et voir le résultat.",
  },
  {
    value: "engrais-npk",
    label: "Calculer un apport d'engrais",
    description: "Lire l'étiquette NPK et convertir les oxydes en éléments.",
  },
  {
    value: "familles-engrais",
    label: "Choisir le bon engrais",
    description: "Culture, sol, saison et date d'épandage font le rendement.",
  },
  {
    value: "acide-metal",
    label: "Quel métal l'acide attaque-t-il ?",
    description: "Les métaux attaqués, ceux qui résistent, et le test à la bûchette.",
  },
  {
    value: "tests-ions",
    label: "Identifier un ion métallique",
    description: "La soude, l'excès de soude et l'ammoniac pour trancher.",
  },
  {
    value: "oxydant-reducteur",
    label: "Qui prend, qui donne",
    description: "Oxydation ou réduction : installer le réflexe une fois pour toutes.",
  },
  {
    value: "couple-redox",
    label: "Construire un couple",
    description: "Plonger un métal dans les ions d'un autre et voir qui réagit.",
  },
  {
    value: "construire-pile",
    label: "Construire sa propre pile",
    description: "Les pôles, la représentation conventionnelle et la f.é.m.",
  },
  {
    value: "potentiels-standards",
    label: "Lire le tableau des potentiels",
    description: "L'échelle, le gamma et le critère de totalité.",
  },
  {
    value: "masse-electrodes",
    label: "Suivre la masse des électrodes",
    description: "Ce que le pôle négatif perd, ce que le pôle positif gagne.",
  },
  {
    value: "demi-equation",
    label: "Construire une demi-équation",
    description: "Les cinq étapes, dans l'ordre, sur quatre couples d'examen.",
  },
  {
    value: "couples-non-metalliques",
    label: "L'échelle des potentiels",
    description: "Les couples d'examen, leurs demi-équations et leurs couleurs.",
  },
  {
    value: "reaction-totale",
    label: "La réaction sera-t-elle totale ?",
    description: "Le seuil de 0,34 volt, et ce qu'il reste dans le bécher.",
  },
  {
    value: "point-equivalence",
    label: "Qu'est-ce que l'équivalence ?",
    description: "Les deux réactifs qui tombent à zéro en même temps.",
  },
  {
    value: "materiel-dosage",
    label: "Monter un dosage",
    description: "La burette, la pipette jaugée et l'agitateur, bien placés.",
  },
  {
    value: "iodometrie",
    label: "L'iodométrie et l'empois d'amidon",
    description: "Mesurer l'erreur que l'indicateur coloré fait éviter.",
  },
  {
    value: "electrolyse",
    label: "Forcer une réaction",
    description: "La tension seuil, l'anode, la cathode et la surtension.",
  },
  {
    value: "electrolyse-eau",
    label: "Électrolyser l'eau",
    description: "Deux volumes de dihydrogène pour un volume de dioxygène.",
  },
  {
    value: "anode-soluble",
    label: "Affiner le cuivre",
    description: "L'anode qui se ronge, la cathode qui grossit, la boue anodique.",
  },
  {
    value: "corrosion",
    label: "Faire rouiller, ou protéger",
    description: "L'eau, l'air, le sel, et l'anode sacrifiée en zinc.",
  },
  {
    value: "electronegativite",
    label: "Qui attire les électrons ?",
    description: "Le doublet qui penche et la liaison polarisée.",
  },
  {
    value: "redox-voie-seche",
    label: "Oxydoréduction ou pas ?",
    description: "Repérer la variation de nombre d'oxydation, pièges compris.",
  },
  {
    value: "equilibrer-no",
    label: "Équilibrer par les n.o.",
    description: "Poser alpha et bêta, puis placer les coefficients.",
  },
  {
    value: "proprietes-insatures",
    label: "Gaz, liquide ou solide ?",
    description: "L'état, la densité et la solubilité d'un alcène ou d'un alcyne.",
  },
  {
    value: "proprietes-oxygenes",
    label: "Pourquoi les alcools bouillent-ils si haut ?",
    description: "Les liaisons hydrogène, et la solubilité qui s'effondre avec la chaîne.",
  },
  {
    value: "applications-industrielles",
    label: "L'oxydoréduction dans l'industrie",
    description: "Haut fourneau, aluminothermie, alumine, eau de javel et dismutation.",
  },
  // informatique 1ere, materiel
  {
    value: "schema-fonctionnel",
    label: "Ranger les périphériques",
    description: "Entrée, sortie ou stockage : dans quel sens va l'information ?",
  },
  {
    value: "unites-mesure",
    label: "À chaque composant son unité",
    description: "Hertz, octet, pouce, ppp, et pourquoi 500 Go n'en font que 465.",
  },
  {
    value: "composants-uc",
    label: "Ouvrir l'unité centrale",
    description: "Chaque composant, son rôle, et ce qui se passe quand on le retire.",
  },
  {
    value: "caracteristiques-cpu",
    label: "Régler un processeur",
    description: "Fréquence, jeu d'instruction, mémoire : qui freine vraiment la machine ?",
  },
  {
    value: "couches-systeme",
    label: "Les quatre couches",
    description: "Une demande qui descend jusqu'au matériel, puis remonte.",
  },
  {
    value: "bus-ordinateur",
    label: "Les trois bus",
    description: "Adresses, données, contrôle : coupe l'un des trois et vois ce qui manque.",
  },
  {
    value: "demarrage-bios",
    label: "Le démarrage étape par étape",
    description: "Le BIOS, la séquence POST, et les bips quand un composant manque.",
  },
  // informatique 1ere, maintenance
  {
    value: "types-maintenance",
    label: "Corrective ou préventive ?",
    description: "Classer des situations réelles selon le moment de l'intervention.",
  },
  {
    value: "arbre-maintenance",
    label: "L'arbre de la maintenance",
    description: "Placer les cinq branches, conditionnelle et prévisionnelle comprises.",
  },
  {
    value: "maintenance-logicielle",
    label: "Corrective, évolutive ou adaptative",
    description: "Dix tickets à classer, et la question qui tranche à chaque fois.",
  },
  {
    value: "protection-electrique",
    label: "Protéger une salle informatique",
    description: "Régulateur, parasurtenseur, onduleur face à trois incidents.",
  },
  {
    value: "diagnostic-panne",
    label: "Diagnostiquer une panne",
    description: "Six machines, et le moins de vérifications possible.",
  },
  {
    value: "boite-outils",
    label: "La boîte à outils",
    description: "Remplir sa sacoche avant de partir en intervention.",
  },
  {
    value: "types-virus",
    label: "Reconnaître les types de virus",
    description: "Ver, cheval de Troie, bombe logique, macrovirus, logiciel espion.",
  },
  {
    value: "machine-infectee",
    label: "La machine est-elle infectée ?",
    description: "Virus ou autre cause : refuser de conclure trop vite.",
  },
  {
    value: "scan-antivirus",
    label: "Analyser et nettoyer",
    description: "Réparer, supprimer, quarantaine ou ignorer, et les faux positifs.",
  },
  {
    value: "defragmentation",
    label: "Défragmenter un disque",
    description: "Les fichiers se morcellent, la tête de lecture saute, le temps monte.",
  },
  {
    value: "partitionnement",
    label: "Partitionner un disque",
    description: "Et pourquoi une partition n'est pas une sauvegarde.",
  },
  {
    value: "nettoyage-disque",
    label: "Rendre sa vitesse à une machine",
    description: "Espace libéré, programmes au démarrage, temps de démarrage.",
  },
  // informatique 1ere, algo-a
  {
    value: "parties-algorithme",
    label: "Reconstituer un algorithme",
    description: "En-tête, déclarations, corps : remettre les lignes dans l'ordre.",
  },
  {
    value: "analyse-probleme",
    label: "Analyser un problème",
    description: "Entrées, traitement, sorties, avant d'écrire la moindre ligne.",
  },
  {
    value: "choix-types",
    label: "Choisir le bon type",
    description: "Entier, réel, caractère, chaîne, booléen, et les deux pièges.",
  },
  {
    value: "trace-variables",
    label: "Dérouler un algorithme",
    description: "Le tableau de trace, ligne par ligne, et l'échange avec ou sans temp.",
  },
  {
    value: "operateurs",
    label: "div, mod et les opérateurs logiques",
    description: "La division posée, le test de parité, et les tables de vérité.",
  },
  // informatique 1ere, algo-b
  {
    value: "si-alors-sinon",
    label: "Suivre le chemin d'un Si",
    description: "La branche qui s'allume, et le cas limite de l'égalité.",
  },
  {
    value: "conditions-composees",
    label: "Les mentions, et le piège de l'ordre",
    description: "Réordonner les tests et voir un 18 repartir avec « Passable ».",
  },
  {
    value: "selon-cas",
    label: "Selon ou Si imbriqués ?",
    description: "Valeurs énumérables ou intervalles : la question qui tranche.",
  },
  {
    value: "boucle-tantque",
    label: "La boucle TantQue",
    description: "Initialisation, condition, progression, et la boucle infinie.",
  },
  {
    value: "boucle-pour",
    label: "La boucle Pour",
    description: "Début, fin, pas, et pourquoi elle ne peut pas être infinie.",
  },
  {
    value: "comparer-boucles",
    label: "TantQue et Répéter côte à côte",
    description: "Test au début ou à la fin : zéro tour contre un tour.",
  },
  {
    value: "tableaux",
    label: "Parcourir un tableau",
    description: "Somme, comptage, maximum en un seul passage, et les bornes.",
  },
  // informatique 1ere, algo-c
  {
    value: "fonction-procedure",
    label: "Procédure ou fonction ?",
    description: "Le résultat se récupère-t-il dans une variable ?",
  },
  {
    value: "procedure-parametres",
    label: "Passer des paramètres",
    description: "Formels et effectifs, l'ordre, les types, les variables locales.",
  },
  {
    value: "recursivite",
    label: "La récursivité en action",
    description: "La pile des appels, le cas de base, et ce qui arrive sans lui.",
  },
  // informatique 1ere, web-a
  {
    value: "editeur-html",
    label: "Ton premier éditeur HTML",
    description: "Tu tapes, le navigateur affiche, et les fautes sont signalées.",
  },
  {
    value: "structure-page",
    label: "Construire le squelette",
    description: "Ce qui va dans le head, ce qui va dans le body.",
  },
  {
    value: "balises-texte",
    label: "Les balises de texte",
    description: "Titres, paragraphes, strong et em, et la surprise des espaces.",
  },
  {
    value: "balise-image",
    label: "Insérer une image",
    description: "Le chemin, la casse, le alt, et la déformation.",
  },
  {
    value: "balise-lien",
    label: "Fabriquer des liens",
    description: "Interne, externe, ancre, mailto, et les quatre fautes classiques.",
  },
  {
    value: "listes-html",
    label: "Construire des listes",
    description: "ul, ol, dl, et l'imbrication qui casse la numérotation.",
  },
  {
    value: "tableaux-html",
    label: "Construire un tableau",
    description: "tr, th, td, colspan, et cellpadding contre cellspacing.",
  },
  // informatique 1ere, web-b
  {
    value: "formulaire-html",
    label: "get ou post ?",
    description: "Le mot de passe dans la barre d'adresse, et le champ sans name.",
  },
  {
    value: "champs-input",
    label: "Les types de champs",
    description: "Radio contre checkbox, et le name qui regroupe.",
  },
  {
    value: "formulaire-complet",
    label: "Assembler un formulaire",
    description: "Ce qui arrive au serveur, et ce qui reste en route.",
  },
  {
    value: "syntaxe-css",
    label: "La syntaxe CSS",
    description: "Sélecteur, propriété, valeur, et le point-virgule oublié.",
  },
  {
    value: "placements-css",
    label: "La cascade",
    description: "En ligne, interne, externe : laquelle gagne, et pourquoi.",
  },
  {
    value: "feuille-style",
    label: "Habiller une page",
    description: "Couleurs, police, bordure, et padding contre margin, coloriés.",
  },
  // informatique 1ere, infographie
  {
    value: "pixels-definition",
    label: "Définition, résolution et poids",
    description: "La même image imprimée à 72 puis à 300 points par pouce.",
  },
  {
    value: "matricielle-vectorielle",
    label: "Agrandir les deux sortes d'images",
    description: "Le zoom jusqu'à 1600 % : les pixels contre la formule.",
  },
  {
    value: "formats-image",
    label: "Choisir le bon format",
    description: "Huit situations, et un JPEG réenregistré dix fois.",
  },
  {
    value: "interface-photoshop",
    label: "L'interface d'un logiciel de retouche",
    description: "Les cinq parties, et la barre d'options qui change d'outil en outil.",
  },
  {
    value: "retouche-image",
    label: "Retoucher une photographie",
    description: "Luminosité, contraste, recadrage, calques, puis l'aplatissement.",
  },
  {
    value: "photomontage",
    label: "Réussir ou rater un photomontage",
    description: "Les cinq étapes, et un mode détective pour repérer les trucages.",
  },
  {
    value: "son-numerique",
    label: "Numériser un son",
    description: "Échantillonner, quantifier, et le calcul du poids.",
  },
  {
    value: "video-numerique",
    label: "Les réglages d'une vidéo",
    description: "Définition, cadence, compression, puis codec contre conteneur.",
  },
  // inf7-materiel-a
  {
    value: "types-systemes",
    label: "Types de systèmes informatiques",
    description:
      "Classer douze situations entre système personnel, d'organisation et de contrôle-commande.",
  },
  {
    value: "fiche-peripherique",
    label: "Fiche d'un périphérique",
    description:
      "Lire les caractéristiques d'un écran et comparer matricielle, jet d'encre et laser.",
  },
  {
    value: "types-logiciels",
    label: "Catégories de logiciels",
    description:
      "Ranger dix logiciels entre base, application standard, progiciel, spécifique et procédure.",
  },
  {
    value: "carte-mere",
    label: "Dans le boîtier",
    description:
      "Cliquer chaque composant pour son rôle et ses unités, et comparer ATX, microATX et ITX.",
  },
  {
    value: "pilote-peripherique",
    label: "Périphérique qui ne répond pas",
    description: "Mener les vérifications dans l'ordre et lire le gestionnaire de périphériques.",
  },
  {
    value: "fiche-technique",
    label: "Lire une fiche technique",
    description:
      "Décoder chaque ligne d'une fiche de revendeur et choisir la machine selon l'usage.",
  },
  // inf7-materiel-b
  {
    value: "causes-materielles",
    label: "Symptôme et cause matérielle",
    description:
      "Huit machines, huit symptômes, et le thermomètre du processeur qui monte avec la poussière.",
  },
  {
    value: "diagnostic-dysfonctionnement",
    label: "Matériel ou logiciel ?",
    description: "Trancher dix pannes grâce au test de la séquence de démarrage.",
  },
  {
    value: "risques-poste",
    label: "Sécuriser une salle",
    description:
      "Choisir ses mesures dans un budget, puis faire passer une année scolaire sur la salle.",
  },
  {
    value: "bloc-alimentation",
    label: "Le bloc d'alimentation",
    description:
      "Suivre les trois tensions continues et voir la machine redémarrer quand le bloc est trop juste.",
  },
  {
    value: "equipements-protection",
    label: "Régulateur, parasurtenseur, onduleur",
    description: "Douze combinaisons d'équipement et d'épreuve : un seul appareil passe les trois.",
  },
  {
    value: "dimensionner-onduleur",
    label: "Dimensionner un onduleur",
    description:
      "Additionner les consommations, convertir en VA, et voir l'imprimante laser faire disjoncter.",
  },
  {
    value: "roles-onduleur",
    label: "Ce qu'un onduleur protège",
    description: "Cocher les trois fonctions réelles d'un onduleur, et seulement celles-là.",
  },
  // inf7-tableur
  {
    value: "classeur-feuille",
    label: "Cellule, plage et feuilles",
    description:
      "Désigner une cellule, une plage, et comparer la même référence dans trois feuilles.",
  },
  {
    value: "mise-en-forme-cellule",
    label: "Mettre en forme un bulletin",
    description:
      "Bordures, fusion, orientation, retour à la ligne, avec l'aperçu avant impression.",
  },
  {
    value: "zone-impression",
    label: "Zone d'impression et protection",
    description:
      "Définir la zone, régler l'échelle, puis protéger la feuille et essayer d'écraser une formule.",
  },
  {
    value: "references-cellules",
    label: "Références et recopie",
    description:
      "Tirer la poignée de recopie, figer avec le dollar, et relier trois feuilles à un bilan.",
  },
  {
    value: "fonctions-tableur",
    label: "Les sept fonctions du programme",
    description: "Composer ses formules et voir SOMME.SI décomposé ligne par ligne.",
  },
  {
    value: "bulletin-notes",
    label: "Construire un bulletin",
    description:
      "Écrire chaque formule du bulletin et éviter les deux fautes que le correcteur cherche.",
  },
  // inf7-reseau-a
  {
    value: "pourquoi-reseau",
    label: "Pourquoi un réseau",
    description: "Relier huit postes isolés et chiffrer ce que le réseau fait économiser en un an.",
  },
  {
    value: "etendue-reseaux",
    label: "PAN, LAN, MAN, WAN",
    description:
      "Nommer le type de réseau de dix situations, et placer chacune sur une règle d'échelle.",
  },
  {
    value: "internet-intranet-extranet",
    label: "Internet, intranet, extranet",
    description:
      "Placer chaque ressource dans sa zone, puis faire frapper chaque visiteur à la porte.",
  },
  {
    value: "topologies-physiques",
    label: "Bus, étoile, anneau",
    description: "Construire les trois topologies, couper un câble, et voir ce qui tombe.",
  },
  {
    value: "topologies-logiques",
    label: "Ethernet contre le jeton",
    description:
      "Provoquer une collision, suivre le jeton, et voir la courbe s'inverser avec la charge.",
  },
  {
    value: "architectures-reseau",
    label: "Poste à poste ou client-serveur",
    description: "Suivre une requête, ajouter des postes, puis faire tomber le serveur.",
  },
  // inf7-reseau-b
  {
    value: "supports-transmission",
    label: "Choisir le support",
    description: "Six locaux, six contraintes : paire torsadée, coaxial, fibre ou Wi-Fi.",
  },
  {
    value: "cables-reseau",
    label: "Les câbles à l'épreuve",
    description:
      "Allonger la distance, ajouter des perturbations, et ouvrir la coupe de chaque câble.",
  },
  {
    value: "equipements-reseau",
    label: "Placer les équipements",
    description: "Hub ou switch au centre, routeur en sortie, et compter les trames qui circulent.",
  },
  {
    value: "protocoles-internet",
    label: "Quel protocole pour quelle action",
    description: "Désigner le protocole, puis faire descendre le message dans la pile TCP/IP.",
  },
  {
    value: "adresse-ip",
    label: "Composer une adresse IP",
    description:
      "Séparer partie réseau et partie hôte, et dire si deux machines se parlent directement.",
  },
  {
    value: "classes-adresses",
    label: "Les classes d'adresses",
    description:
      "Lire le premier octet sur une règle graduée, puis déduire masque, réseau et diffusion.",
  },
  // inf7-reseau-c
  {
    value: "carte-reseau",
    label: "Configurer la carte réseau",
    description: "Remplir les quatre champs TCP/IPv4 et introduire les trois erreurs classiques.",
  },
  {
    value: "monter-reseau",
    label: "Monter un réseau de trois postes",
    description: "Câbler, adresser, tester, et voir refuser les plans d'adressage impossibles.",
  },
  {
    value: "commandes-reseau",
    label: "ipconfig et ping",
    description:
      "Six machines en panne, et la chaîne de diagnostic du 127.0.0.1 jusqu'au nom de domaine.",
  },
  // inf7-merise-a
  {
    value: "decomposer-systeme",
    label: "Décomposer une organisation",
    description:
      "Extraire entités, propriétés et relations d'un énoncé, et comparer deux décompositions.",
  },
  {
    value: "niveaux-merise",
    label: "Les trois niveaux de MERISE",
    description: "Classer douze décisions de projet entre conceptuel, logique et physique.",
  },
  {
    value: "regles-gestion",
    label: "Surligner les règles de gestion",
    description: "Qualifier chaque mot d'un énoncé, et voir le MCD que les règles imposent.",
  },
  {
    value: "entite-propriete",
    label: "Construire une entité",
    description: "Nommer, choisir des propriétés atomiques, et désigner un identifiant qui tient.",
  },
  {
    value: "cardinalites",
    label: "Poser les cardinalités",
    description: "Les deux questions dans l'ordre, et ce que chaque couple autorise réellement.",
  },
  // inf7-merise-b
  {
    value: "cles-tables",
    label: "Clé primaire, clé étrangère",
    description: "Désigner les clés, puis voir la base refuser les insertions fautives.",
  },
  {
    value: "passage-mcd-mld",
    label: "Du MCD au MLD",
    description:
      "Choisir la règle, faire migrer la clé, et voir une table d'association apparaître.",
  },
  {
    value: "normaliser-mcd",
    label: "Normaliser un MCD",
    description: "Six MCD, six défauts, et le dégât concret que chacun aurait causé.",
  },
  // inf7-sgbd
  {
    value: "modeles-bd",
    label: "Fichiers séparés ou base de données",
    description: "Changer une adresse et voir trois fichiers sur quatre garder l'ancienne.",
  },
  {
    value: "fonctions-sgbd",
    label: "Les fonctions d'un SGBD",
    description: "Ranger dix opérations, et voir le moteur et l'interface travailler séparément.",
  },
  {
    value: "structure-table",
    label: "Anatomie d'une table",
    description: "Nommer champs, enregistrements et clés, puis provoquer chaque contrainte.",
  },
  // inf7-sql
  {
    value: "sous-langages-sql",
    label: "LDD, LMD, LCD",
    description: "Classer douze commandes, avec les pièges ALTER/UPDATE et DELETE/DROP.",
  },
  {
    value: "create-table",
    label: "Écrire un CREATE TABLE",
    description: "Un vrai éditeur SQL qui guette les quatre fautes classiques.",
  },
  {
    value: "alter-drop",
    label: "ALTER, DELETE, DROP",
    description: "Voir ce que chaque commande change, et ce qu'un vrai SGBD ne rendra jamais.",
  },
  {
    value: "insert-update-delete",
    label: "INSERT, UPDATE, DELETE",
    description: "Remplir une table, et être prévenu avant un UPDATE sans clause WHERE.",
  },
  {
    value: "requete-select",
    label: "Écrire des SELECT",
    description:
      "Interroger une base de lycée, et voir le produit cartésien exploser sans jointure.",
  },
  {
    value: "operateurs-sql",
    label: "Construire une condition",
    description: "Comparaisons, AND, OR, BETWEEN, IN, LIKE, IS NULL, et les deux pièges.",
  },
  // inf7-access
  {
    value: "interface-access",
    label: "L'interface d'Access",
    description: "Nommer chaque partie de la fenêtre et ouvrir les cinq familles d'objets.",
  },
  {
    value: "creer-table-access",
    label: "Créer une table sous Access",
    description: "Construire la table en mode Création, puis saisir en mode Feuille de données.",
  },
  {
    value: "feuille-donnees-access",
    label: "La feuille de données",
    description: "Trier, filtrer, lire le SQL qu'Access écrit, et provoquer les quatre refus.",
  },
  // inf7-algo-a
  {
    value: "familles-structures",
    label: "Reconnaître la famille",
    description: "Douze fragments à classer, avec leur organigramme et leur chemin d'exécution.",
  },
  {
    value: "alternatives-lda",
    label: "Dérouler une alternative",
    description:
      "Réordonner les tests des mentions et voir un élève à 18 repartir avec « Passable ».",
  },
  {
    value: "repetitives-lda",
    label: "Les trois boucles",
    description: "TantQue, Répéter et Pour en parallèle, boucle infinie et variable drapeau.",
  },
  // inf7-algo-b
  {
    value: "cinq-structures",
    label: "Les cinq structures de données",
    description: "Tableau, liste, pile et file côte à côte : le LIFO et le FIFO en action.",
  },
  {
    value: "structure-tableau",
    label: "Manipuler un tableau",
    description: "Déclarer, remplir, déborder, puis passer au tableau à deux dimensions.",
  },
  {
    value: "enregistrement",
    label: "Construire un enregistrement",
    description: "Définir un type champ par champ, et voir pourquoi un tableau n'y suffit pas.",
  },
  {
    value: "parcours-tableau",
    label: "Parcourir un tableau",
    description: "Initialiser, accumuler, exploiter, et voir ce que donne un accumulateur oublié.",
  },
  {
    value: "recherche-sequentielle",
    label: "La recherche séquentielle",
    description: "Avancer case par case, suivre le drapeau, et déplacer l'incrémentation.",
  },
  {
    value: "recherche-max",
    label: "Chercher le maximum",
    description: "Initialiser par tab[1] ou par 0, et voir l'algorithme rater un maximum négatif.",
  },
  {
    value: "trace-execution",
    label: "Remplir une trace d'exécution",
    description:
      "Remplir le tableau de trace ligne par ligne, du meilleur cas à la recherche vaine.",
  },
  // inf7-c-a
  {
    value: "langages-programmation",
    label: "Du source à l'exécution",
    description: "Le même programme en quatre langages, et le compilateur contre l'interpréteur.",
  },
  {
    value: "installer-ide",
    label: "Installer un IDE",
    description: "L'installation de Code::Blocks écran par écran, avec le « no compiler found ».",
  },
  {
    value: "structure-programme-c",
    label: "Assembler un programme C",
    description:
      "Remettre les cinq parties dans l'ordre et provoquer les trois erreurs fréquentes.",
  },
  {
    value: "variables-c",
    label: "Déclarer des variables en C",
    description: "Les règles de nommage, la mémoire, et le piège de la division entière.",
  },
  {
    value: "constantes-c",
    label: "Constantes et adresses",
    description: "#define contre const, et ce que scanf fait du &, ou sans lui.",
  },
  {
    value: "printf-scanf",
    label: "printf et scanf",
    description: "Composer un format, choisir ses arguments, et voir l'affichage absurde.",
  },
  // inf7-c-b
  {
    value: "if-else-c",
    label: "if, else if en C",
    description: "Évaluer une condition, puis remplacer == par = et mettre un ; après le if.",
  },
  {
    value: "switch-c",
    label: "Le switch",
    description: "Retirer les break un par un, et voir pourquoi les mentions exigent des else if.",
  },
  {
    value: "boucles-c",
    label: "Traduire les boucles en C",
    description:
      "Construire la traduction morceau par morceau, sans oublier d'inverser le Répéter.",
  },
  {
    value: "tableau-c",
    label: "Le tableau en C",
    description: "Le décalage des indices, la case oubliée, la case fantôme et le débordement.",
  },
  {
    value: "recherche-c",
    label: "La recherche séquentielle en C",
    description: "LDA et C en parallèle, avec les trois erreurs de traduction une par une.",
  },
  {
    value: "erreurs-c",
    label: "Le chasseur d'erreurs",
    description: "Cliquer la ligne fautive, nommer sa famille, la corriger, et relancer.",
  },
  // philo-afrique
  {
    value: "distinguer-philosophie",
    label: "Proverbe, sagesse ou philosophie ?",
    description: "Les trois critères appliqués à douze énoncés, de Ptahhotep à Njoh Mouelle.",
  },
  {
    value: "these-auteur-africaine",
    label: "Attribuer une thèse à son auteur",
    description: "Six thèses sans leur nom, et les fiches des huit auteurs du chapitre.",
  },
  {
    value: "frise-philo-africaine",
    label: "La frise de la philosophie africaine",
    description: "Onze philosophes à remettre dans l'ordre, puis Thalès sur la même frise.",
  },
  {
    value: "courants-philo-africaine",
    label: "Les trois courants, et la querelle jouée",
    description: "Ethnophilosophie, critique, troisième voie, puis répondre aux objections.",
  },
  // philo-methode
  {
    value: "bareme-epreuve",
    label: "Le barème de l'épreuve, et le temps",
    description: "Répartir les 20 points, puis les 240 minutes entre les deux parties.",
  },
  {
    value: "analyser-sujet",
    label: "Analyser un sujet en six cases",
    description: "Concepts, reformulation, présupposé, thèse opposée, problème, problématique.",
  },
  {
    value: "plan-dissertation",
    label: "Construire le plan",
    description:
      "Placer douze arguments, reconnaître la forme du libellé, rédiger les transitions.",
  },
  {
    value: "quatre-taches-texte",
    label: "Les quatre tâches de la partie I",
    description:
      "Thème, problème, thèse, structure logique, et les paraphrases qui coûtent des points.",
  },
  {
    value: "definir-concept",
    label: "Définir un concept",
    description: "Genre prochain et différence spécifique, contre le cercle vicieux et l'exemple.",
  },
  {
    value: "theme-probleme-these",
    label: "Thème, problème, thèse",
    description: "Douze réponses de candidats à classer, dont quatre qui ne répondent à rien.",
  },
  {
    value: "structure-texte",
    label: "La structure logique d'un texte",
    description: "Postulat, arguments, objection, exemple, conclusion, puis le paragraphe rédigé.",
  },
  // philo-conscience
  {
    value: "notions-conscience",
    label: "Conscience psychologique, morale, inconscient",
    description: "Douze situations, et les deux sens du mot inconscient.",
  },
  {
    value: "doute-cartesien",
    label: "Mener le doute cartésien",
    description: "Les sens, le calcul, le corps, le malin génie, puis essayer de nier le cogito.",
  },
  {
    value: "topiques-freud",
    label: "Les deux topiques de Freud",
    description: "Placer les éléments, dire quelle instance parle, affronter Alain et Popper.",
  },
  {
    value: "connaitre-autrui",
    label: "Connaître autrui",
    description: "Intuition, analogie, dialogue, et la limite que Sartre et Hegel discutent.",
  },
  {
    value: "etat-de-nature",
    label: "L'état de nature : Hobbes ou Rousseau ?",
    description: "Régler les vivres, la promiscuité et l'autorité, et voir le groupe basculer.",
  },
  {
    value: "imperatif-categorique",
    label: "L'impératif catégorique à l'épreuve",
    description: "Universaliser six maximes, puis les comparer au calcul utilitariste.",
  },
  // philo-droit
  {
    value: "legal-legitime",
    label: "Légal ou légitime ?",
    description: "Douze situations sur deux axes, et les quatre cases du tableau se remplissent.",
  },
  {
    value: "droit-plus-fort",
    label: "Le droit du plus fort",
    description:
      "Déplacer le rapport de forces, voir les lois se réécrire, puis la question de Rousseau.",
  },
  {
    value: "droit-perfectible",
    label: "Un droit perfectible",
    description: "Six lois abolies, et toujours au nom d'un principe extérieur à la loi.",
  },
  {
    value: "notions-etat",
    label: "État, gouvernement, nation, pouvoir",
    description: "Quinze énoncés, dont le coup d'État qui piège presque tout le monde.",
  },
  {
    value: "trois-contrats",
    label: "Les trois contrats",
    description: "Hobbes, Locke, Rousseau : un état de nature, un contrat, un droit de révolte.",
  },
  {
    value: "quel-etat",
    label: "Quel État ?",
    description: "Quatre curseurs, trois jauges, et le verdict nomme le penseur correspondant.",
  },
  // philo-liberte
  {
    value: "determinisme-fatalisme",
    label: "Déterminisme ou fatalisme ?",
    description: "Douze propos à classer, et la conséquence pratique de chacun.",
  },
  {
    value: "causes-et-marge",
    label: "Les causes et la marge",
    description: "Activer cinq déterminismes, voir la zone des choix se rétrécir sans disparaître.",
  },
  {
    value: "tribunal-circonstances",
    label: "Le tribunal des circonstances",
    description:
      "Fixer la part de liberté de huit auteurs, et essayer les deux positions extrêmes.",
  },
  {
    value: "peres-panafricanisme",
    label: "Les pères du panafricanisme",
    description: "Diaspora ou continent, et les douze figures avec leurs ouvrages.",
  },
  {
    value: "casablanca-monrovia",
    label: "Casablanca ou Monrovia ?",
    description: "Cinq leviers à régler à la table d'Addis-Abeba, en 1963.",
  },
  {
    value: "croissance-developpement",
    label: "Croissance ou développement ?",
    description: "Répartir un budget sur vingt ans, et regarder les deux courbes diverger.",
  },
  // philo-science
  {
    value: "opinion-croyance-science",
    label: "Opinion, croyance ou science ?",
    description: "Quinze énoncés, et le critère de Popper découvert en l'appliquant.",
  },
  {
    value: "laboratoire-bernard",
    label: "Le laboratoire de Claude Bernard",
    description: "L'enquête réelle sur l'urine des lapins, en quatre étapes, sans raccourci.",
  },
  {
    value: "comite-ethique",
    label: "Le comité d'éthique",
    description: "Huit projets à autoriser ou refuser, et ce qu'ils donnent dix ans plus tard.",
  },
  {
    value: "essence-existence",
    label: "Essence ou existence d'abord ?",
    description: "Le modèle de l'artisan, puis la question que Sartre lui oppose.",
  },
  {
    value: "cinq-attitudes-mort",
    label: "Cinq philosophes au chevet",
    description: "Épicure, Platon, Spinoza, Heidegger et les traditions africaines répondent.",
  },
  {
    value: "vie-sans-fin",
    label: "Une vie sans fin",
    description: "Une liste de choses à faire, avec un temps infini puis un temps compté.",
  },
  // philo-dieu
  {
    value: "positions-religieuses",
    label: "Théisme, déisme, athéisme, agnosticisme",
    description: "Douze affirmations, dont quatre qui ne portent pas sur l'existence de Dieu.",
  },
  {
    value: "preuves-de-dieu",
    label: "Les preuves au tribunal",
    description: "Les trois preuves pas à pas, et l'endroit exact où chacune cède.",
  },
  {
    value: "religion-deux-usages",
    label: "La même religion, deux usages",
    description: "Dix situations historiques, et deux lignes qui citent le même texte.",
  },
  {
    value: "verite-validite",
    label: "Vrai, valide, ou ni l'un ni l'autre",
    description: "Douze raisonnements et deux questions indépendantes pour chacun.",
  },
  {
    value: "atelier-syllogisme",
    label: "L'atelier du syllogisme",
    description: "Vingt-cinq combinaisons, vérifiées règle par règle.",
  },
  {
    value: "detecteur-sophismes",
    label: "Le détecteur de sophismes",
    description: "Douze arguments à juger, dont trois qu'il faut savoir laisser passer.",
  },
  // fr3-phrase
  {
    value: "types-de-phrases",
    label: "Reconnaître le type d'une phrase",
    description: "Douze phrases sans leur ponctuation, et trois pièges où le signe ment.",
  },
  {
    value: "formes-de-phrase",
    label: "Transformer une phrase",
    description:
      "Négative, passive, emphatique : l'atelier surveille le « ne » oublié et le temps de l'auxiliaire.",
  },
  {
    value: "constituants-phrase",
    label: "L'atelier des deux tests",
    description: "Supprimer, déplacer, conclure : obligatoire ou facultatif, puis la fonction.",
  },
  {
    value: "compter-propositions",
    label: "Compter les propositions",
    description: "Cliquer les verbes conjugués, avec l'infinitif et le participe en embuscade.",
  },
  {
    value: "juxtaposition-coordination",
    label: "Juxtaposées ou coordonnées ?",
    description: "Les sept conjonctions, et le piège de « car » contre « parce que ».",
  },
  {
    value: "propositions-bepc",
    label: "La question 5 du BEPC",
    description: "Relever, nommer, donner la fonction, la méthode en trois gestes.",
  },
  // fr3-accords
  {
    value: "trouver-le-sujet",
    label: "Qui est-ce qui ?",
    description: "Le sujet inversé et les trois écrans qui font rater l'accord.",
  },
  {
    value: "accord-collectif",
    label: "Collectifs et pronoms relatifs",
    description: "« La plupart de », l'article défini, et l'antécédent de « qui ».",
  },
  {
    value: "chasse-accords",
    label: "La chasse aux fautes d'accord",
    description: "Trois textes fautifs, avec des verbes corrects glissés au milieu.",
  },
  {
    value: "temps-indicatif",
    label: "L'atelier des temps composés",
    description: "Trois pièces à assembler : l'auxiliaire, son temps, le participe passé.",
  },
  {
    value: "passe-simple",
    label: "Le passé simple",
    description: "Huit tableaux à remplir, ceux qui tombent à la question 4 du BEPC.",
  },
  {
    value: "imparfait-passe-simple",
    label: "Installer le décor, puis l'événement",
    description: "Le texte se colore en arrière-plan et premier plan.",
  },
  // fr3-lecture
  {
    value: "champ-lexical",
    label: "La question 2 du BEPC",
    description: "Relever un champ lexical, et le distinguer d'une famille de mots.",
  },
  {
    value: "nuancer-sentiment",
    label: "L'échelle des sentiments",
    description: "D'agacé à fou de rage : viser le mot exact, et garder les mots forts.",
  },
  {
    value: "montrer-sentiment",
    label: "Montrer au lieu de dire",
    description: "Par le corps, par l'action, par la comparaison.",
  },
  {
    value: "lecture-methodique",
    label: "Les quatre temps de la lecture",
    description: "Situer, repérer, interpréter, conclure, et l'étape que les copies sautent.",
  },
  {
    value: "fiche-lecture",
    label: "La fiche de lecture",
    description: "Six cases sur « Ville cruelle », avec les erreurs classiques.",
  },
  {
    value: "etude-de-texte-bepc",
    label: "L'épreuve d'étude de texte",
    description: "Huit questions notées au barème officiel, compréhension et langue.",
  },
  // fr3-expression
  {
    value: "schema-narratif",
    label: "Bâtir le schéma avant d'écrire",
    description: "Cinq étapes, et les proportions que les correcteurs guettent.",
  },
  {
    value: "schema-actanciel",
    label: "Remplir les six cases",
    description: "Sujet, objet, destinateur, destinataire, adjuvants, opposants.",
  },
  {
    value: "point-de-vue",
    label: "La même scène, trois points de vue",
    description: "Externe, interne, omnisciente, et la rupture à débusquer.",
  },
  {
    value: "raconter-oral",
    label: "L'atelier de l'accroche",
    description: "Entrer dans l'histoire, situer, annoncer, conclure.",
  },
  {
    value: "compte-rendu-film",
    label: "Préparer le compte rendu",
    description: "Cinq moments, cinq minutes, et la fin qu'on ne raconte pas.",
  },
  {
    value: "voix-et-corps",
    label: "La console de l'orateur",
    description: "Volume, débit, articulation, intonation, posture et silence.",
  },
  // fr3-subordonnees
  {
    value: "pronom-relatif",
    label: "Choisir le pronom relatif",
    description: "Seize phrases, et la phrase refaite qui fait apparaître la préposition.",
  },
  {
    value: "relative-determinative",
    label: "La virgule qui change tout",
    description: "Avec ou sans virgules : certains, ou tous. Et trois phrases de règlement.",
  },
  {
    value: "fonction-du-relatif",
    label: "Nature et fonction, question par question",
    description: "On cache la principale, on lit la relative seule, on recolle les morceaux.",
  },
  {
    value: "completive-cod",
    label: "La complétive et sa fonction",
    description: "Le test du remplacement par un groupe nominal, et les quatre fonctions rares.",
  },
  {
    value: "que-relatif-ou-completive",
    label: "Trier les « que »",
    description: "Vingt phrases, trois paniers, et les faux amis de la comparaison.",
  },
  {
    value: "indicatif-ou-subjonctif",
    label: "Indicatif ou subjonctif ?",
    description: "La famille du verbe principal décide, et l'oreille tranche par « être ».",
  },
  // fr3-orthographe
  {
    value: "homophone-contexte",
    label: "Le mot qui convient",
    description: "La nature d'abord, la famille ensuite : l'oreille ne sert à rien.",
  },
  {
    value: "famille-de-mots",
    label: "Remonter à la famille",
    description: "Verdir réveille le d de vert, verrier les deux r de verre.",
  },
  {
    value: "dictee-homophones",
    label: "La dictée corrigée",
    description: "Six textes, leurs homophones surlignés, et le test qui convient à chacun.",
  },
  {
    value: "futur-ou-conditionnel",
    label: "Futur ou conditionnel ?",
    description: "Vingt phrases, et le test du « il » qui sépare prendra de prendrait.",
  },
  {
    value: "valeurs-conditionnel",
    label: "La valeur du conditionnel",
    description: "Regret, reproche, irréel du passé, information non confirmée.",
  },
  {
    value: "systeme-hypothetique",
    label: "Le système hypothétique",
    description: "Trois systèmes, dix-huit phrases, et le « si j'aurais » refusé.",
  },
  // fr3-argumenter
  {
    value: "denote-connote",
    label: "Dénotation ou connotation ?",
    description: "Le dictionnaire, puis les images, dont celles propres à notre culture.",
  },
  {
    value: "echelle-connotation",
    label: "L'échelle de l'intensité",
    description: "Cinq situations de gravité croissante, et le piège de la surenchère.",
  },
  {
    value: "mot-choisi",
    label: "Réécrire dans l'autre camp",
    description: "Six textes qui basculent sans qu'un seul fait change.",
  },
  {
    value: "trier-argumentation",
    label: "Thèse, arguments et exemples",
    description: "Le général et le particulier, avec un exemple fictif pour piège.",
  },
  {
    value: "proceder-argumentation",
    label: "Nommer les procédés",
    description: "Concession, question rhétorique, analogie, absurde, autorité, ironie.",
  },
  {
    value: "lecture-argumentative",
    label: "La lecture en cinq étapes",
    description: "Du paratexte à la réponse citée, dans l'ordre de l'épreuve.",
  },
  // fr3-debat
  {
    value: "temoignage-argument",
    label: "Du récit à l'argument",
    description: "Préciser, élaguer, conclure au présent : trois passes sur un témoignage.",
  },
  {
    value: "plan-dialectique",
    label: "Construire son plan",
    description: "Le verbe de la consigne, l'ordre des arguments, la synthèse qui déplace.",
  },
  {
    value: "redaction-argumentee",
    label: "Composer et se faire corriger",
    description: "Brouillon imposé, panneau du correcteur, et les cinq fautes qui coûtent.",
  },
  {
    value: "intervention-orale",
    label: "Construire son intervention",
    description: "Quatre blocs, deux minutes, les silences, et le traqueur de tics.",
  },
  {
    value: "contredire-poliment",
    label: "Remonter l'échelle",
    description: "Vingt répliques, l'attaque de la personne et l'homme de paille.",
  },
  {
    value: "debat-regle",
    label: "Le débat réglé",
    description: "Modérateur : temps de parole, reprises, conclusion sans donner son avis.",
  },
  // fr3-circonstancielles
  {
    value: "nommer-circonstancielle",
    label: "Nommer la circonstancielle",
    description: "Les sept sens, la conjonction qui les annonce, et le test du déplacement.",
  },
  {
    value: "mode-circonstancielle",
    label: "Indicatif ou subjonctif après la conjonction",
    description: "Fait accompli ou non réalisé : toute la règle tient à cette question.",
  },
  {
    value: "question-cinq-bepc",
    label: "La question 5, en entier",
    description: "Cinq gestes imposés, et les faux verbes refusés un par un.",
  },
  {
    value: "ponctuer-dialogue",
    label: "Ponctuer un dialogue",
    description: "Deux-points, guillemets, tirets, virgules d'incise, et les verbes de parole.",
  },
  {
    value: "direct-indirect",
    label: "Du direct à l'indirect",
    description: "Quatre changements dans l'ordre, et le piège de l'introducteur au présent.",
  },
  {
    value: "formes-discours",
    label: "Les quatre formes du même épisode",
    description: "Direct, indirect, indirect libre, narrativisé, et ce que chacune fait au récit.",
  },
  // fr3-grammatical
  {
    value: "tests-homophones-gram",
    label: "Le test de chaque couple",
    description: "Treize couples, treize remplacements, et ta liste personnelle à la fin.",
  },
  {
    value: "a-ou-a",
    label: "Le « a » et le « on n' »",
    description: "Les mots de négation surlignés, et le « n' » qu'on entend enfin.",
  },
  {
    value: "dictee-grammaticale",
    label: "La dictée grammaticale",
    description: "Huit textes, le test appliqué devant toi, et un cas que rien ne tranche.",
  },
  {
    value: "former-subjonctif",
    label: "Fabriquer le subjonctif",
    description: "Les trois gestes imposés, et les sept irréguliers à part.",
  },
  {
    value: "subjonctif-ou-indicatif-1g",
    label: "Subjonctif ou indicatif au 1er groupe",
    description: "Le même verbe, la même personne, et un i qui change tout.",
  },
  {
    value: "declencheurs-subjonctif",
    label: "Les sept déclencheurs",
    description: "Vingt-huit phrases, et les six faux déclencheurs montés contre les vrais.",
  },
  // fr3-tragedie
  {
    value: "relever-modalisateurs",
    label: "Relever les modalisateurs",
    description: "Dix textes, et les adverbes qui n'en sont pas.",
  },
  {
    value: "degre-adhesion",
    label: "Le curseur du degré d'adhésion",
    description: "Sept crans, de « je garantis » à « je rapporte sans y croire ».",
  },
  {
    value: "appreciatif-depreciatif",
    label: "Appréciatif, dépréciatif, neutre",
    description: "Vingt-quatre mots à ranger, dont une ironie qui retourne le jugement.",
  },
  {
    value: "structure-tragedie",
    label: "La structure de la tragédie",
    description: "Les cinq actes, les trois unités, et les neuf termes du théâtre.",
  },
  {
    value: "dilemme-andromaque",
    label: "Le dilemme d'Andromaque",
    description: "Deux portes, aucune tenable, puis la troisième, que Racine a inventée.",
  },
  {
    value: "lire-scene-tragedie",
    label: "Lire une scène de tragédie",
    description: "Sept temps, de la situation de la scène au moule de réponse.",
  },
  // fr3-argumenter2
  {
    value: "hierarchiser-arguments",
    label: "Hiérarchiser ses arguments",
    description: "Éliminer d'abord, classer ensuite, et entendre l'ordre inverse.",
  },
  {
    value: "rediger-transition",
    label: "Rédiger la transition",
    description: "Trois temps vérifiés, et le piège du résumé déguisé.",
  },
  {
    value: "paragraphe-argumentatif",
    label: "Bâtir le paragraphe",
    description: "Argument, explication, exemple, mini-conclusion, et six à réparer.",
  },
  {
    value: "exprimer-opinion",
    label: "L'échelle de l'engagement",
    description: "Adapter ce qu'on affirme à ce qu'on sait, et quitter le registre familier.",
  },
  {
    value: "presenter-stand",
    label: "La console du stand",
    description: "Les trois choses à faire retenir, les quatre temps, et l'affiche de sept mots.",
  },
  {
    value: "repondre-questions",
    label: "La salle de questions",
    description: "Quatre gestes imposés, et dix questions dont deux sans réponse.",
  },
  // maths 6eme, nombres
  {
    value: "chiffre-ou-nombre",
    label: "Le chiffre et le nombre d'un rang",
    description: "Surligner une seule case ou tout le bloc de gauche, et voir la différence.",
  },
  {
    value: "comparer-entiers",
    label: "Comparer deux entiers",
    description: "D'abord compter les chiffres, puis comparer rang par rang.",
  },
  {
    value: "criteres-divisibilite",
    label: "Les critères de divisibilité",
    description: "Parier sur 2, 3, 5, 9 et 10, puis appliquer chaque critère.",
  },
  {
    value: "comparer-decimaux",
    label: "Comparer deux décimaux",
    description: "Compléter par des zéros pour que les deux écritures s'alignent.",
  },
  {
    value: "virgule-decalage",
    label: "La virgule qui se déplace",
    description: "Multiplier et diviser par 10 et 100, en prévoyant le sens avant d'agir.",
  },
  {
    value: "fractions-comparer",
    label: "Comparer des fractions",
    description: "Deux barres partagées : même numérateur, ou même dénominateur.",
  },
  {
    value: "fractions-operations",
    label: "Additionner des fractions",
    description:
      "Réduire au même dénominateur, et voir pourquoi on n'additionne pas les dénominateurs.",
  },
  {
    value: "relatifs-droite-graduee",
    label: "Les relatifs sur la droite graduée",
    description: "Abscisse, opposé, distance à zéro et milieu, sur une même droite.",
  },
  {
    value: "additionner-relatifs",
    label: "Additionner des relatifs",
    description: "Prévoir le signe avant de calculer : mêmes signes, ou signes contraires.",
  },
  // maths 6eme, droites et segments
  {
    value: "notations-droite",
    label: "La bonne notation",
    description:
      "Droite, demi-droite, segment ou longueur : parenthèses, crochets, ou rien du tout.",
  },
  {
    value: "perpendiculaire-unique",
    label: "La perpendiculaire est unique",
    description: "Chercher l'angle droit, puis essayer d'en poser une seconde.",
  },
  {
    value: "parallele-transitivite",
    label: "Le parallélisme se transmet",
    description: "Deux droites perpendiculaires à une même troisième sont parallèles entre elles.",
  },
  {
    value: "comparer-segments-compas",
    label: "Comparer deux segments au compas",
    description: "Prendre un écartement et le reporter, sans jamais mesurer.",
  },
  {
    value: "milieu-segment",
    label: "Où est le milieu ?",
    description: "Les deux conditions à la fois : sur le segment, et à égale distance.",
  },
  {
    value: "mediatrice-equidistance",
    label: "La médiatrice au compas",
    description: "Deux arcs qui se croisent, et tous les points à égale distance de A et de B.",
  },
  {
    value: "reperage-droite",
    label: "Repérage sur une droite graduée",
    description: "Distance entre deux abscisses, et abscisse du milieu.",
  },
  // maths 6eme, cercle, angles, triangles
  {
    value: "cercle-vocabulaire",
    label: "Le vocabulaire du cercle",
    description: "Rayon, diamètre, corde, et un point dedans, dessus ou dehors.",
  },
  {
    value: "perimetre-aire-disque",
    label: "Périmètre ou aire du disque",
    description: "Entourer d'un grillage ou peindre le fond : des cm, ou des cm².",
  },
  {
    value: "mesurer-angle-rapporteur",
    label: "Lire le rapporteur",
    description:
      "Annoncer la nature de l'angle avant de lire, pour attraper la mauvaise graduation.",
  },
  {
    value: "classer-angles",
    label: "Classer les angles",
    description: "Nul, aigu, droit, obtus, plat, rentrant, plein.",
  },
  {
    value: "bissectrice-compas",
    label: "La bissectrice au compas",
    description: "Trois gestes, et les deux moitiés sont égales sans rien avoir mesuré.",
  },
  {
    value: "construire-triangle",
    label: "Construire un triangle",
    description: "Trois longueurs, deux arcs, et le cas où aucun triangle n'est possible.",
  },
  {
    value: "triangles-particuliers",
    label: "Reconnaître un triangle",
    description: "Déplacer un sommet pour obtenir isocèle, rectangle, puis équilatéral.",
  },
  {
    value: "droites-du-triangle",
    label: "Les droites du triangle",
    description: "Hauteur, médiane, médiatrice et bissectrice, et ce qui les distingue.",
  },
  {
    value: "aire-triangle",
    label: "La base et sa hauteur",
    description: "Changer de base : la hauteur change aussi, mais l'aire ne bouge pas.",
  },
  // maths 6eme, symétries et quadrilatères
  {
    value: "symetrie-centrale",
    label: "La symétrie centrale",
    description: "Le centre est le milieu de chaque segment, et la figure fait un demi-tour.",
  },
  {
    value: "centre-de-symetrie",
    label: "Un centre de symétrie ?",
    description: "Faire tourner d'un demi-tour et regarder si le contour retombe sur lui-même.",
  },
  {
    value: "symetrie-orthogonale-pliage",
    label: "La symétrie orthogonale",
    description: "Replier la feuille sur l'axe et vérifier que tout se superpose.",
  },
  {
    value: "axes-de-symetrie",
    label: "Combien d'axes de symétrie ?",
    description: "Du parallélogramme qui n'en a aucun au cercle qui en a une infinité.",
  },
  {
    value: "famille-parallelogrammes",
    label: "La famille des parallélogrammes",
    description: "Un angle droit, des côtés égaux, et le nom de la figure change.",
  },
  {
    value: "aires-quadrilateres",
    label: "L'aire des quadrilatères",
    description:
      "Rectangle, parallélogramme, losange et trapèze, avec le découpage qui explique la formule.",
  },
  // maths 6eme, solides de l'espace
  {
    value: "patron-pave",
    label: "Le patron du pavé droit",
    description: "Six faces égales deux à deux, dépliées puis repliées.",
  },
  {
    value: "volume-pave",
    label: "Le volume du pavé",
    description: "Poser les couches de cubes une à une, et compter.",
  },
  {
    value: "reconnaitre-patron",
    label: "Est-ce un patron de cube ?",
    description: "Six carrés ne suffisent pas : encore faut-il qu'ils soient bien placés.",
  },
  {
    value: "patron-cylindre",
    label: "Le patron du cylindre",
    description:
      "Dérouler la face latérale : sa largeur est le périmètre du disque, pas le diamètre.",
  },
  {
    value: "volume-cylindre",
    label: "Le volume du cylindre",
    description: "Aire de la base fois hauteur, et la conversion en litres.",
  },
  // maths 6eme, calcul et proportionnalité
  {
    value: "priorites-operations",
    label: "Les priorités opératoires",
    description: "Deux résultats possibles, un seul juste, et le calcul déroulé étape par étape.",
  },
  {
    value: "expressions-litterales",
    label: "Une expression littérale",
    description: "Une seule formule qui répond à une infinité de cas.",
  },
  {
    value: "tableau-proportionnalite",
    label: "Le tableau de proportionnalité",
    description: "Calculer les quotients pour trancher, au lieu de deviner.",
  },
  {
    value: "pourcentages-concrets",
    label: "Les pourcentages",
    description: "Part, remise et hausse, sur des prix du marché.",
  },
  {
    value: "echelles",
    label: "Les échelles",
    description: "Du plan au terrain et retour, en multipliant ou en divisant.",
  },
  // maths 5eme, arithmetique et fractions
  {
    value: "division-euclidienne-pas-a-pas",
    label: "Poser la division euclidienne",
    description: "Le quotient, le reste, et la condition qui rend le couple unique.",
  },
  {
    value: "puissances-machine",
    label: "La machine à puissances",
    description: "La base, l'exposant, et l'écart avec une simple multiplication.",
  },
  {
    value: "crible-eratosthene",
    label: "Le crible des nombres premiers",
    description: "Barrer les multiples de 2, 3, 5 et 7, et voir ce qui reste debout.",
  },
  {
    value: "decomposition-facteurs-premiers",
    label: "L'arbre des facteurs premiers",
    description: "Diviser par le plus petit facteur premier jusqu'à tomber sur 1.",
  },
  {
    value: "pgdc-ppmc",
    label: "Diviseurs et multiples communs",
    description: "Les deux listes se colorent, et le PGDC comme le PPMC apparaissent.",
  },
  {
    value: "criteres-4-et-25",
    label: "Les critères du 4 et du 25",
    description: "Seuls les deux derniers chiffres comptent, et on voit pourquoi.",
  },
  {
    value: "fraction-irreductible-5",
    label: "Simplifier une fraction",
    description: "Diviser le haut et le bas jusqu'à l'irréductible, avec le PGDC affiché.",
  },
  {
    value: "fractions-meme-denominateur",
    label: "Au même dénominateur",
    description: "Deux barres redécoupées par le PPMC, donc comparables case par case.",
  },
  {
    value: "fractions-somme-difference",
    label: "Additionner deux fractions",
    description: "Réduire d'abord, et voir pourquoi on n'additionne pas les dénominateurs.",
  },
  {
    value: "fractions-quatre-operations",
    label: "Les quatre opérations sur les fractions",
    description: "L'étape qui change selon l'opération, et la simplification finale.",
  },
  {
    value: "ranger-relatifs-5",
    label: "Ranger des relatifs",
    description: "Les placer sur la droite graduée, puis lire le classement de gauche à droite.",
  },
  {
    value: "somme-relatifs-flechee",
    label: "La somme des relatifs en flèches",
    description: "Deux flèches qui s'enchaînent, et le point d'arrivée donne le résultat.",
  },
  {
    value: "regle-des-signes",
    label: "La règle des signes",
    description: "Prévoir le signe d'un produit ou d'un quotient avant de calculer.",
  },
  // maths 5eme, calcul litteral, proportionnalite et statistiques
  {
    value: "valeur-numerique-3-lettres",
    label: "La valeur numérique",
    description:
      "Trois lettres à remplacer, parenthèses comprises quand les nombres sont négatifs.",
  },
  {
    value: "balance-equation-5",
    label: "La balance des équations",
    description: "Faire la même chose des deux côtés jusqu'à isoler l'inconnue.",
  },
  {
    value: "mise-en-equation",
    label: "De l'énoncé à l'équation",
    description: "Choisir la bonne traduction parmi plusieurs, les pièges compris.",
  },
  {
    value: "proportionnalite-quotients",
    label: "Proportionnel ou pas",
    description: "Calculer les quotients pour trancher, au lieu de deviner.",
  },
  {
    value: "coefficients-nommes",
    label: "Vitesse, débit, masse volumique",
    description: "Trois coefficients portant un nom, et le piège des unités.",
  },
  {
    value: "pourcentage-echelle-5",
    label: "Pourcentages et échelles",
    description: "Part, remise, hausse, puis le passage du plan au terrain.",
  },
  {
    value: "graphique-proportionnalite",
    label: "La droite qui passe par l'origine",
    description: "Ajouter des frais fixes et regarder la droite décoller de l'origine.",
  },
  {
    value: "vocabulaire-statistique",
    label: "Le vocabulaire statistique",
    description: "Population, caractère, modalités, et la nature du caractère.",
  },
  {
    value: "tableau-effectifs",
    label: "Construire le tableau des effectifs",
    description: "Dépouiller une liste de relevés, avec le contrôle de la somme.",
  },
  {
    value: "frequences-statistiques",
    label: "Des effectifs aux fréquences",
    description: "La somme des fréquences doit toujours tomber sur 1.",
  },
  // maths 5eme, distances et triangles
  {
    value: "inegalite-triangulaire",
    label: "L'inégalité triangulaire",
    description: "Chercher le moment exact où le triangle cesse d'exister.",
  },
  {
    value: "mediatrice-ensemble-points",
    label: "La médiatrice, ensemble de points",
    description: "Marquer tous les points à égale distance de A et de B, et voir la droite naître.",
  },
  {
    value: "construction-compas-5",
    label: "Construire au compas",
    description: "Reporter une longueur, trouver un milieu, tracer une médiatrice.",
  },
  {
    value: "somme-angles-triangle",
    label: "Les 180 degrés du triangle",
    description: "Déformer le triangle : les angles changent, leur somme non.",
  },
  {
    value: "triangles-particuliers-5",
    label: "Reconnaître un triangle",
    description: "Isocèle, équilatéral, rectangle, et les cas qui se cumulent.",
  },
  {
    value: "aire-triangle-5",
    label: "La base et sa hauteur",
    description: "Changer de base : la hauteur suit, mais l'aire ne bouge pas.",
  },
  {
    value: "droites-triangle-5",
    label: "Les droites du triangle",
    description: "Hauteur, médiane, médiatrice et bissectrice, et ce qui les distingue.",
  },
  // maths 5eme, polygones et symetries
  {
    value: "polygone-regulier-5",
    label: "L'angle au centre",
    description: "Reporter l'angle tout autour du cercle jusqu'à refermer le polygone.",
  },
  {
    value: "famille-quadrilateres-5",
    label: "La famille des quadrilatères",
    description: "Les quatre caractérisations du parallélogramme, diagonales comprises.",
  },
  {
    value: "symetries-polygones",
    label: "Axes et centre d'une figure",
    description: "Le pli puis le demi-tour, sur sept figures du programme.",
  },
  {
    value: "aires-parallelogramme-trapeze",
    label: "Découper pour trouver l'aire",
    description: "Le triangle qu'on glisse, et le trapèze qu'on retourne.",
  },
  {
    value: "symetries-conservation",
    label: "Ce que les symétries conservent",
    description: "Longueurs, angles et aires mesurés des deux côtés.",
  },
  {
    value: "tableau-correspondance",
    label: "Rédiger une justification",
    description: "Correspondance, propriété, conclusion, dans cet ordre imposé.",
  },
  {
    value: "axes-centres-configuration",
    label: "Axe, centre, ou ni l'un ni l'autre",
    description: "Parier avant de tester, sur cinq figures classiques.",
  },
  // maths 5eme, angles et cercle
  {
    value: "complementaire-supplementaire",
    label: "Complémentaire ou supplémentaire",
    description: "Les deux seuils, 90 et 180, et le cas où le complémentaire n'existe pas.",
  },
  {
    value: "angles-opposes-sommet",
    label: "Les quatre angles de deux sécantes",
    description: "Deux couleurs, et l'égalité des angles opposés par le sommet.",
  },
  {
    value: "angles-paralleles-secante",
    label: "Alternes-internes et correspondants",
    description: "Incliner une droite jusqu'à rompre l'égalité des angles.",
  },
  {
    value: "cercle-circonscrit",
    label: "Le cercle circonscrit",
    description: "Les trois médiatrices concourantes, et le cas du triangle rectangle.",
  },
  {
    value: "positions-deux-cercles",
    label: "Deux cercles qui se rapprochent",
    description: "Les cinq positions relatives et leurs deux valeurs charnières.",
  },
  {
    value: "cercle-tangente-position",
    label: "Dedans, dessus, dehors",
    description: "La position d'un point, et la tangente perpendiculaire au rayon.",
  },
  // maths 5eme, reperage et solides
  {
    value: "abscisse-droite-graduee",
    label: "Abscisse et distance à zéro",
    description: "L'opposé, la distance à zéro, et l'effet du changement d'unité.",
  },
  {
    value: "distance-milieu-abscisses",
    label: "Distance et milieu",
    description: "Le calcul déroulé, avec le piège du double signe moins.",
  },
  {
    value: "ranger-decimaux-relatifs",
    label: "Ranger sur la droite",
    description: "Ordre croissant ou décroissant, vérifié par la lecture de la droite.",
  },
  {
    value: "coordonnees-quadrillage",
    label: "Lire et placer un point",
    description: "On avance puis on monte, et inverser les coordonnées change le point.",
  },
  {
    value: "figure-sur-quadrillage",
    label: "Des coordonnées à la figure",
    description: "Reconnaître un rectangle, un carré, un parallélogramme ou un trapèze.",
  },
  {
    value: "prisme-denombrement",
    label: "Compter les faces, arêtes et sommets",
    description: "Les trois formules, contrôlées par la relation d'Euler.",
  },
  {
    value: "patron-prisme-droit",
    label: "Déplier le prisme",
    description: "La largeur du grand rectangle est le périmètre de la base.",
  },
  {
    value: "volume-prisme",
    label: "Empiler les tranches",
    description: "Aire de la base fois hauteur, quelle que soit la forme de la base.",
  },
  {
    value: "sphere-ou-boule",
    label: "Sphère ou boule",
    description: "Recouvrir ou remplir, une aire ou un volume.",
  },
  {
    value: "aire-sphere",
    label: "Quatre fois le grand cercle",
    description: "La formule de l'aire, et le piège du diamètre donné à la place du rayon.",
  },
  {
    value: "volume-boule",
    label: "Le volume au cube",
    description: "Doubler le rayon multiplie le volume par huit.",
  },
  // maths 4eme, arithmetique et rationnels
  {
    value: "pgdc-ppmc-decomposition",
    label: "PGDC et PPMC par décomposition",
    description:
      "Comparer les exposants des facteurs premiers, le plus petit pour le PGDC, le plus grand pour le PPMC.",
  },
  {
    value: "choisir-pgdc-ou-ppmc",
    label: "PGDC ou PPMC ?",
    description: "Reconnaître l'outil à partir de l'énoncé, avant tout calcul.",
  },
  {
    value: "ensembles-nombres",
    label: "À quel ensemble appartient ce nombre ?",
    description: "Ranger un nombre dans le plus petit ensemble qui le contient, de N à Q.",
  },
  {
    value: "critere-decimalite",
    label: "Cette fraction est-elle décimale ?",
    description: "Simplifier d'abord, décomposer le dénominateur, puis conclure.",
  },
  {
    value: "puissances-relatives-4",
    label: "Puissances et écriture scientifique",
    description: "Exposants négatifs et déplacement de la virgule.",
  },
  {
    value: "encadrement-multiplication",
    label: "Encadrer en multipliant",
    description: "Le coefficient négatif fait basculer les deux bornes.",
  },
  // maths 4eme, calcul litteral et equations
  {
    value: "developper-distributivite",
    label: "Développer terme à terme",
    description: "Le calcul déroulé pas à pas, avec le piège des signes.",
  },
  {
    value: "identites-remarquables-aires",
    label: "Les identités par les aires",
    description: "Découper le carré de côté a plus b et voir apparaître le double produit.",
  },
  {
    value: "factoriser-methode",
    label: "Factoriser pas à pas",
    description: "Choisir entre facteur commun et identité remarquable.",
  },
  {
    value: "equation-premier-degre-4",
    label: "Résoudre pas à pas",
    description: "Faire la même chose des deux côtés jusqu'à isoler l'inconnue.",
  },
  {
    value: "inequation-sens-inverse",
    label: "L'inégalité qui bascule",
    description:
      "Diviser par un nombre négatif inverse le sens, et la zone solution change de côté.",
  },
  {
    value: "mise-en-inequation",
    label: "Traduire un énoncé",
    description: "Repérer les mots qui imposent le sens de l'inégalité.",
  },
  // maths 4eme, proportionnalite et statistiques
  {
    value: "produit-en-croix",
    label: "Le produit en croix",
    description: "Croiser les diagonales d'un tableau et isoler l'inconnue.",
  },
  {
    value: "linearite-tableau",
    label: "Jouer avec les colonnes",
    description: "Additionner ou multiplier des colonnes pour atteindre la valeur cherchée.",
  },
  {
    value: "frequences-mode",
    label: "Fréquences et mode",
    description: "Le mode est la modalité, pas son effectif, et la série peut être bimodale.",
  },
  {
    value: "moyenne-ponderee",
    label: "Calculer la moyenne",
    description: "Comparer la moyenne pondérée et la moyenne naïve des valeurs.",
  },
  {
    value: "diagramme-batons-bandes",
    label: "Lire et construire un diagramme",
    description: "Voir comment un axe tronqué déforme la lecture.",
  },
  // maths 4eme, distances, triangles et cercle
  {
    value: "distance-point-droite",
    label: "La plus courte distance",
    description: "Déplacer un point sur la droite et chercher le minimum.",
  },
  {
    value: "bissectrice-equidistance-4",
    label: "La bissectrice, ensemble de points",
    description: "Marquer les points équidistants des deux côtés de l'angle.",
  },
  {
    value: "theoreme-milieux",
    label: "Le théorème des milieux",
    description: "Le rapport entre IJ et BC reste bloqué sur un demi.",
  },
  {
    value: "points-concours-triangle",
    label: "Les quatre points de concours",
    description: "Chaque famille de droites et le point qu'elle détermine.",
  },
  {
    value: "pythagore-reciproque",
    label: "Pythagore et sa réciproque",
    description: "Calculer les deux membres séparément, puis comparer.",
  },
  {
    value: "relation-metrique-hauteur",
    label: "La relation AB fois AC",
    description: "Calculer l'aire de deux façons et en déduire la hauteur.",
  },
  {
    value: "droite-cercle-positions",
    label: "La droite qui s'approche du cercle",
    description: "Extérieure, tangente ou sécante selon la distance au centre.",
  },
  {
    value: "tangentes-point-exterieur",
    label: "Les deux tangentes depuis un point",
    description: "Le cercle de diamètre OP donne les points de contact.",
  },
  {
    value: "angle-centre-arc",
    label: "Angle au centre et arc",
    description: "La longueur de l'arc est proportionnelle à l'angle.",
  },
  // maths 4eme, vecteurs, translation et reperage
  {
    value: "vecteur-trois-caracteres",
    label: "Direction, sens et longueur",
    description:
      "Les trois caractéristiques doivent coïncider pour que deux vecteurs soient égaux.",
  },
  {
    value: "vecteurs-parallelogramme",
    label: "Égalité de vecteurs et parallélogramme",
    description: "Deux vecteurs égaux donnent un parallélogramme, ordre des lettres compris.",
  },
  {
    value: "relation-chasles",
    label: "La relation de Chasles",
    description: "Enchaîner deux vecteurs et voir le point intermédiaire disparaître.",
  },
  {
    value: "translation-vecteur",
    label: "Glisser une figure",
    description: "Comparer une translation et une symétrie sur le sens de parcours.",
  },
  {
    value: "translation-conservation",
    label: "Ce que la translation conserve",
    description: "Longueurs, angles et cercles mesurés avant et après.",
  },
  {
    value: "types-de-reperes",
    label: "Quel type de repère ?",
    description: "Quelconque, orthogonal ou orthonormé, et ce que devient un cercle.",
  },
  {
    value: "coordonnees-plan-4",
    label: "Les quatre quarts du plan",
    description: "Coordonnées négatives et points posés sur les axes.",
  },
  // maths 4eme, espace, pyramide et cone
  {
    value: "droites-espace-pave",
    label: "Les droites d'un pavé droit",
    description: "Repérer les paires non coplanaires, propres à l'espace.",
  },
  {
    value: "positions-plans-espace",
    label: "Droites et plans de l'espace",
    description: "Deux plans sécants se coupent selon une droite, jamais selon un point.",
  },
  {
    value: "pyramide-denombrement",
    label: "Dénombrer une pyramide",
    description: "Faces, arêtes et sommets, contrôlés par la formule d'Euler.",
  },
  {
    value: "volume-pyramide-tiers",
    label: "La pyramide, tiers du prisme",
    description: "Verser trois pyramides dans le prisme correspondant.",
  },
  {
    value: "patron-pyramide-carree",
    label: "Le patron de la pyramide",
    description: "Calculer l'apothème par Pythagore avant de tracer les triangles.",
  },
  {
    value: "cone-trois-longueurs",
    label: "Rayon, hauteur et génératrice",
    description: "Les trois longueurs forment un triangle rectangle.",
  },
  {
    value: "patron-cone-secteur",
    label: "Le patron du cône",
    description: "L'arc du secteur doit égaler le périmètre du disque de base.",
  },
  {
    value: "volume-cone-tiers",
    label: "Le cône, tiers du cylindre",
    description: "Aire latérale avec la génératrice, volume avec la hauteur.",
  },
  // maths 2nde A, calcul dans R et equations
  {
    value: "radicaux-conjugue",
    label: "Simplifier un radical",
    description: "Extraire les carrés parfaits et supprimer la racine du dénominateur.",
  },
  {
    value: "valeur-absolue-intervalles",
    label: "Valeur absolue et intervalles",
    description: "La distance à zéro, et les crochets ouverts ou fermés.",
  },
  {
    value: "produits-remarquables-degre3",
    label: "Les produits remarquables",
    description: "Les identités de degré 2 et 3, vérifiées sur des valeurs.",
  },
  {
    value: "fraction-rationnelle-2a",
    label: "Simplifier avec condition d'existence",
    description: "Factoriser, écarter les valeurs interdites, puis simplifier.",
  },
  {
    value: "equations-formes-2a",
    label: "Produit, valeur absolue, quotient",
    description: "Chaque forme a sa méthode et ses pièges.",
  },
  {
    value: "tableau-signes-2a",
    label: "Dresser un tableau de signes",
    description: "Placer les racines et lire la solution d'une inéquation produit.",
  },
  {
    value: "systemes-deux-methodes",
    label: "Résoudre un système",
    description: "Substitution ou combinaison, avec les deux droites visualisées.",
  },
  // maths 2nde A, fonctions, donnees et denombrement
  {
    value: "fonctions-usuelles-2a",
    label: "Les cinq fonctions usuelles",
    description: "Droite, V, parabole, racine et hyperbole.",
  },
  {
    value: "image-antecedent-courbe",
    label: "Lire images et antécédents",
    description: "Deux lectures en sens contraires sur la même courbe.",
  },
  {
    value: "taux-accroissement-2a",
    label: "Le taux d'accroissement",
    description: "La pente du segment donne le sens de variation.",
  },
  {
    value: "proportionnalite-situations-2a",
    label: "Partages, pourcentages et taux",
    description: "Quatre situations, un seul coefficient à reconnaître.",
  },
  {
    value: "tableau-statistique-2a",
    label: "Tableau statistique complet",
    description: "Effectifs, fréquences, mode et moyenne, avec leurs contrôles.",
  },
  {
    value: "diagramme-circulaire-2a",
    label: "Construire un diagramme circulaire",
    description: "Chaque angle vaut la fréquence multipliée par le tour complet.",
  },
  {
    value: "diagramme-venn",
    label: "Le diagramme de Venn",
    description: "Remplir l'intersection d'abord pour éviter les doubles comptages.",
  },
  {
    value: "arbres-denombrement",
    label: "Arbre de choix et arbre des parties",
    description: "Multiplier les possibilités, ou compter les sous-ensembles.",
  },
  // maths 2nde C, calcul dans R, equations, fonctions et groupe
  {
    value: "encadrement-difference-2c",
    label: "Encadrer une différence",
    description: "Ajouter l'opposé, et voir l'erreur classique donner un encadrement absurde.",
  },
  {
    value: "valeur-absolue-distance",
    label: "La valeur absolue comme distance",
    description: "Une inégalité devient directement un intervalle centré.",
  },
  {
    value: "equations-formes-2c",
    label: "Les formes d'équations",
    description: "Produit nul, valeur absolue, quotient nul et valeurs interdites.",
  },
  {
    value: "forme-canonique-2c",
    label: "La forme canonique",
    description: "Compléter le carré, puis factoriser une différence de deux carrés.",
  },
  {
    value: "programmation-lineaire-2c",
    label: "Programmation linéaire",
    description: "L'optimum est toujours atteint en un sommet du polygone.",
  },
  {
    value: "images-directe-reciproque",
    label: "Image directe et image réciproque",
    description: "Deux lectures en sens contraires sur un intervalle.",
  },
  {
    value: "taux-variations-2c",
    label: "Taux d'accroissement et variations",
    description: "Le calcul littéral du taux de la fonction inverse.",
  },
  {
    value: "fonctions-reference-2c",
    label: "Les six fonctions de référence",
    description: "Comparer la parabole et la cubique sur le même repère.",
  },
  {
    value: "loi-composition-interne",
    label: "Vérifier les propriétés d'une loi",
    description: "Un contre-exemple suffit à rejeter une propriété.",
  },
  {
    value: "structure-groupe",
    label: "Est-ce un groupe ?",
    description: "Les quatre conditions, et celle qui échoue dans chaque cas.",
  },
  // maths 2nde C, series groupees et dispersion
  {
    value: "series-groupees-cumuls",
    label: "Classes, centres et cumuls",
    description: "Histogramme et effectifs cumulés, avec leurs contrôles.",
  },
  {
    value: "position-statistique-2c",
    label: "Mode, moyenne et médiane",
    description: "Une valeur extrême déplace la moyenne mais pas la médiane.",
  },
  {
    value: "dispersion-ecart-type",
    label: "La dispersion d'une série",
    description: "Deux séries de même moyenne que l'écart-type distingue.",
  },
  // maths 2nde C, vecteurs, angles et trigonometrie
  {
    value: "base-plan-coordonnees",
    label: "Base du plan et coordonnées",
    description: "Deux vecteurs colinéaires ne forment pas une base.",
  },
  {
    value: "determinant-colinearite",
    label: "Le déterminant et l'alignement",
    description: "Il s'annule exactement au moment de l'alignement.",
  },
  {
    value: "angle-inscrit-centre",
    label: "L'angle inscrit",
    description: "Il vaut la moitié de l'angle au centre, où que soit son sommet sur l'arc.",
  },
  {
    value: "quadrilatere-inscriptible",
    label: "Quadrilatère inscriptible",
    description: "Les angles opposés restent supplémentaires.",
  },
  {
    value: "cercle-trigonometrique-radian",
    label: "Du degré au radian",
    description: "La longueur d'un arc devient simple en radians.",
  },
  {
    value: "relations-trigonometriques",
    label: "Cosinus, sinus et tangente",
    description: "La relation fondamentale reste vraie partout sur le cercle.",
  },
  {
    value: "angles-associes",
    label: "Les angles associés",
    description: "Lire les signes sur le cercle plutôt qu'apprendre les formules.",
  },
  // maths 2nde C, produit scalaire, droites, cercles et espace
  {
    value: "produit-scalaire-expressions",
    label: "Les quatre expressions",
    description: "Le même couple de vecteurs calculé de quatre façons.",
  },
  {
    value: "relations-metriques-triangle",
    label: "Al-Kashi et la loi des sinus",
    description: "Avec un angle droit, Al-Kashi redevient Pythagore.",
  },
  {
    value: "droite-equations-2c",
    label: "Paramétrique et cartésienne",
    description: "Le paramètre parcourt la droite, les coefficients donnent le normal.",
  },
  {
    value: "cercle-equation-2c",
    label: "Équation de cercle et intersections",
    description: "Compléter les carrés, puis couper par une droite.",
  },
  {
    value: "isometries-plan",
    label: "Les quatre isométries",
    description: "Points fixes et sens de parcours les distinguent.",
  },
  {
    value: "homothetie-chemin-minimum",
    label: "Homothétie et chemin minimum",
    description: "Les aires suivent le carré du rapport, et la symétrie redresse un chemin.",
  },
  {
    value: "axiomes-incidence-espace",
    label: "Déterminer un plan",
    description: "Trois points alignés laissent passer une infinité de plans.",
  },
  {
    value: "positions-relatives-cube",
    label: "Positions relatives dans le cube",
    description: "Droites, droites et plans, et plans entre eux.",
  },
  // fr3-niveaux
  {
    value: "trier-niveaux-langue",
    label: "Trier par niveau de langue",
    description: "La même idée dite en familier, en courant et en soutenu.",
  },
  {
    value: "niveau-selon-situation",
    label: "Le niveau que la situation demande",
    description: "Cinq situations, et le niveau de langue qui convient à chacune.",
  },
  {
    value: "traduire-niveau-langue",
    label: "Faire monter ou descendre une phrase",
    description: "Changer de niveau sans changer le sens.",
  },
  // fr3-figures
  {
    value: "familles-figures",
    label: "Les quatre familles de figures",
    description: "Douze figures de style à ranger dans leur famille.",
  },
  {
    value: "nommer-la-figure",
    label: "Nommer la figure",
    description: "Comparaison ou métaphore, litote ou euphémisme : les tests qui tranchent.",
  },
  {
    value: "effet-de-la-figure",
    label: "Le moule de réponse en quatre mouvements",
    description: "Je nomme, je cite, j'explique comment, je dis l'effet.",
  },
  // fr3-pronominaux
  {
    value: "sortes-pronominaux",
    label: "Les quatre sortes de pronominaux",
    description: "Réfléchi, réciproque, essentiellement pronominal, de sens passif.",
  },
  {
    value: "test-cod-coi",
    label: "Le test qui décide : COD ou COI",
    description: "Deux phrases presque identiques, deux accords différents.",
  },
  {
    value: "accorder-pronominal",
    label: "Accorder le participe passé",
    description: "Dix phrases par paires, pour ne plus hésiter.",
  },
  // fr3-imperatif
  {
    value: "former-imperatif",
    label: "Fabriquer l'impératif",
    description: "Le s qui tombe, le s qui revient, et les quatre irréguliers.",
  },
  {
    value: "pronoms-imperatif",
    label: "La place des pronoms",
    description: "Derrière à l'affirmatif, devant à la négative.",
  },
  {
    value: "imperatif-negatif",
    label: "Passer un ordre à la forme négative",
    description: "Le pronom change de côté, et le trait d'union s'efface.",
  },
  {
    value: "valeurs-imperatif",
    label: "Ce que l'impératif veut dire",
    description:
      "Ordre, conseil, interdiction ou prière : la question qui suit toujours celle du mode.",
  },
  // fr3-mots
  {
    value: "fabriquer-un-mot",
    label: "Les trois façons de fabriquer un mot",
    description: "Dérivation, composition, emprunt, et le test qui les sépare.",
  },
  {
    value: "racines-sante",
    label: "Les racines savantes de la santé",
    description: "Décoder un mot médical inconnu sans dictionnaire.",
  },
  {
    value: "familles-de-mots",
    label: "Vraies et fausses familles",
    description: "Dent et dentiste, dent et dentelle : l'œil se trompe souvent.",
  },
  // fr3-explicatif
  {
    value: "explicatif-ou-injonctif",
    label: "Explicatif ou injonctif",
    description: "Huit extraits d'une brochure de santé à départager.",
  },
  {
    value: "procedes-explicatifs",
    label: "Nommer les procédés d'explication",
    description: "Définition, exemple, comparaison, cause, reformulation, chiffres.",
  },
  {
    value: "methode-etude-texte",
    label: "La méthode, dans l'ordre",
    description: "Les six gestes de la lecture méthodique, le jour de l'examen.",
  },
  // fr3-argumentation2
  {
    value: "monter-introduction",
    label: "Monter une introduction",
    description: "Sujet amené, sujet posé, sujet divisé.",
  },
  {
    value: "monter-conclusion",
    label: "Monter une conclusion",
    description: "Bilan, réponse, ouverture, et les ouvertures qui ne servent à rien.",
  },
  {
    value: "recit-qui-argumente",
    label: "Raconter pour argumenter",
    description: "Le récit doit avoir un point, et il faut le dire.",
  },
  // fr3-oral2
  {
    value: "lire-une-image",
    label: "Commenter une image en quatre étapes",
    description: "Identifier, décrire, analyser, interpréter, et jamais dans le désordre.",
  },
  {
    value: "introduire-citation",
    label: "Introduire une citation",
    description: "Les quatre temps d'une citation bien employée, à l'écrit comme à l'oral.",
  },
  {
    value: "minute-devant-jury",
    label: "Tenir une minute devant un jury",
    description: "Cinq moments, soixante secondes, montre en main.",
  },
] as const;

export type InteractifKey = (typeof INTERACTIFS)[number]["value"];

export const INTERACTIF_SPEC_PLACEHOLDER = `{
  "widget": "cercle-trigo",
  "consigne": "Place le point M à 60°, puis vérifie que cos x = 1/2."
}`;

const WIDGETS: Record<string, typeof CercleTrigo> = {
  "somme-produit-racines": SommeProduitRacines,
  "equation-irrationnelle": EquationIrrationnelle,
  "polynome-degre3": PolynomeDegre3,
  "pivot-gauss": PivotGauss,
  "equation-trigo": EquationTrigo,
  "acos-bsin": AcosBsin,
  "inequation-trigo": InequationTrigo,
  "operations-fonctions": OperationsFonctions,
  "lire-courbe": LireCourbe,
  "parite-periodicite": PariteePeriodicite,
  "fonction-derivee": FonctionDerivee,
  "variations-derivee": VariationsDerivee,
  "asymptote-oblique": AsymptoteOblique,
  "suite-arithmetique": SuiteArithmetique,
  "suite-geometrique": SuiteGeometrique,
  "courbes-cumulatives": CourbesCumulatives,
  "triangle-pascal": TrianglePascal,
  "graphe-chaines": GrapheChaines,
  "lignes-niveau": LignesNiveau,
  cocyclicite: Cocyclicite,
  "symetrie-orthogonale": SymetrieOrthogonale,
  "transformation-analytique": TransformationAnalytique,
  "matrice-operations": MatriceOperations,
  "application-lineaire": ApplicationLineaire,
  "droite-parametrique": DroiteParametrique,
  "plan-equation": PlanEquation,
  "projete-orthogonal": ProjeteOrthogonal,
  "cercle-trigo": CercleTrigo,
  "second-degre": SecondDegre,
  "derivee-tangente": DeriveeTangente,
  vecteurs: Vecteurs,
  barycentre: Barycentre,
  suites: Suites,
  statistiques: Statistiques,
  transformations: Transformations,
  "pgcd-carreaux": PgcdCarreaux,
  "racine-carree": RacineCarree,
  intervalles: Intervalles,
  "identites-remarquables": IdentitesRemarquables,
  "application-affine": ApplicationAffine,
  "systeme-equations": SystemeEquations,
  thales: Thales,
  "trigo-rectangle": TrigoRectangle,
  "angles-inscrits": AnglesInscrits,
  "polygones-reguliers": PolygonesReguliers,
  "section-pyramide": SectionPyramide,
  "diviseurs-communs": DiviseursCommuns,
  "algo-euclide": AlgoEuclide,
  "fraction-irreductible": FractionIrreductible,
  radicaux: Radicaux,
  "comparer-reels": ComparerReels,
  "puissances-relatives": PuissancesRelatives,
  "developper-reduire": DevelopperAires,
  polynomes: Polynomes,
  "fraction-rationnelle": FractionRationnelle,
  "balance-equation": BalanceEquation,
  "equation-produit": EquationProduit,
  "affine-morceaux": AffineMorceaux,
  "diagrammes-stats": DiagrammesStats,
  "coordonnees-vecteur": CoordonneesVecteur,
  "droite-deux-points": DroiteDeuxPoints,
  "denombrement-arbre": DenombrementArbre,
  "graphe-adjacence": GrapheAdjacence,
  "stats-classes": StatsClasses,
  "limites-asymptotes": LimitesAsymptotes,
  "arcs-capables": ArcsCapables,
  "matrice-transformation": MatriceTransformation,
  "espace-vectoriel": EspaceVectoriel,
  "distance-droite": DistanceDroite,
  "tangentes-cercle": TangentesCercle,
  "cube-orthogonalite": CubeOrthogonalite,
  "repere-espace": RepereEspace,
  "sphere-section": SphereSection,
  "incertitude-mesure": IncertitudeMesure,
  "loi-hooke": LoiHooke,
  "travail-force": TravailForce,
  "energie-mecanique": EnergieMecanique,
  "quantite-chaleur": QuantiteChaleur,
  "lentille-mince": LentilleMince,
  "oeil-reduit": OeilReduit,
  "point-fonctionnement": PointFonctionnement,
  "energie-electrique": EnergieElectrique,
  "justesse-fidelite": JustesseFidelite,
  "equation-dimensions": EquationDimensions,
  "champ-gravitation": ChampGravitation,
  "champ-electrique": ChampElectrique,
  "force-laplace": ForceLaplace,
  "lois-newton": LoisNewton,
  "tir-projectile": TirProjectile,
  "deviation-electrique": DeviationElectrique,
  "satellite-orbite": SatelliteOrbite,
  "vecteur-fresnel": VecteurFresnel,
  "pendule-elastique": PenduleElastique,
  "pendule-simple": PenduleSimple,
  "condensateur-charge": CondensateurCharge,
  "circuit-rlc": CircuitRlc,
  "resonance-rlc": ResonanceRlc,
  "capteur-caracteristique": CapteurCaracteristique,
  "onde-progressive": OndeProgressive,
  "interferences-ondes": InterferencesOndes,
  "fentes-young": FentesYoung,
  "effet-doppler": EffetDoppler,
  "niveaux-hydrogene": NiveauxHydrogene,
  photoelectrique: Photoelectrique,
  "diffusion-compton": DiffusionCompton,
  "decroissance-radioactive": DecroissanceRadioactive,
  "classe-alcool": ClasseAlcool,
  "oxydation-alcool": OxydationAlcool,
  "esterification-equilibre": EsterificationEquilibre,
  "acide-amine-ph": AcideAminePh,
  "chiralite-carbone": ChiraliteCarbone,
  "echelle-pka": EchellePka,
  "regle-gamma": RegleGamma,
  "echelle-ph": EchellePh,
  "acide-fort-faible": AcideFortFaible,
  "courbe-dosage": CourbeDosage,
  "vitesse-reaction": VitesseReaction,
  "facteurs-cinetiques": FacteursCinetiques,
  "cinetique-esterification": CinetiqueEsterification,
  "redox-metal": RedoxMetal,
  "nombre-oxydation": NombreOxydation,
  "pile-daniell": PileDaniell,
  "dosage-redox": DosageRedox,
  // chimie1-analyse
  "organique-mineral": OrganiqueMineral,
  "caracteres-organiques": CaracteresOrganiques,
  "tests-elements": TestsElements,
  "analyse-elementaire": AnalyseElementaire,
  "formule-brute": FormuleBrute,
  "formule-simple": FormuleSimple,
  // chimie1-alcanes
  "famille-alcanes": FamilleAlcanes,
  "nomenclature-alcane": NomenclatureAlcane,
  "isomeres-alcane": IsomeresAlcane,
  cyclanes: Cyclanes,
  "conformations-ethane": ConformationsEthane,
  "proprietes-alcanes": ProprietesAlcanes,
  "combustion-alcane": CombustionAlcane,
  "chloration-methane": ChlorationMethane,
  "preparation-methane": PreparationMethane,
  // chimie1-insatures
  "structure-insatures": StructureInsatures,
  "nomenclature-alcene": NomenclatureAlcene,
  "isomerie-ze": IsomerieZE,
  "combustion-insature": CombustionInsature,
  "hydrogenation-catalyseur": HydrogenationCatalyseur,
  markovnikov: Markovnikov,
  "test-dibrome": TestDibrome,
  polymerisation: Polymerisation,
  "polymeres-usages": PolymeresUsages,
  "carbure-acetylene": CarbureAcetylene,
  "deshydratation-alcool": DeshydratationAlcool,
  // chimie1-aromatiques
  "benzene-structure": BenzeneStructure,
  "aromatiques-nomenclature": AromatiquesNomenclature,
  "benzene-addition": BenzeneAddition,
  "benzene-substitution": BenzeneSubstitution,
  "test-aldehyde-cetone": TestAldehydeCetone,
  // chimie1-petrole
  "gisement-petrole": GisementPetrole,
  "distillation-petrole": DistillationPetrole,
  "indice-octane": IndiceOctane,
  "camping-gaz": CampingGaz,
  "complexe-argilo-humique": ComplexeArgiloHumique,
  "role-npk": RoleNpk,
  "engrais-npk": EngraisNpk,
  "familles-engrais": FamillesEngrais,
  // chimie1-redox-a
  "acide-metal": AcideMetal,
  "tests-ions": TestsIons,
  "oxydant-reducteur": OxydantReducteur,
  "couple-redox": CoupleRedox,
  "construire-pile": ConstruirePile,
  "potentiels-standards": PotentielsStandards,
  "masse-electrodes": MasseElectrodes,
  // chimie1-redox-b
  "demi-equation": DemiEquation,
  "couples-non-metalliques": CouplesNonMetalliques,
  "reaction-totale": ReactionTotale,
  "point-equivalence": PointEquivalence,
  "materiel-dosage": MaterielDosage,
  iodometrie: Iodometrie,
  electrolyse: Electrolyse,
  "electrolyse-eau": ElectrolyseEau,
  "anode-soluble": AnodeSoluble,
  corrosion: Corrosion,
  electronegativite: Electronegativite,
  "redox-voie-seche": RedoxVoieSeche,
  "equilibrer-no": EquilibrerNo,
  "proprietes-insatures": ProprietesInsatures,
  "proprietes-oxygenes": ProprietesOxygenes,
  "applications-industrielles": ApplicationsIndustrielles,
  // info1-materiel
  "schema-fonctionnel": SchemaFonctionnel,
  "unites-mesure": UnitesMesure,
  "composants-uc": ComposantsUc,
  "caracteristiques-cpu": CaracteristiquesCpu,
  "couches-systeme": CouchesSysteme,
  "bus-ordinateur": BusOrdinateur,
  "demarrage-bios": DemarrageBios,
  // info1-maintenance
  "types-maintenance": TypesMaintenance,
  "arbre-maintenance": ArbreMaintenance,
  "maintenance-logicielle": MaintenanceLogicielle,
  "protection-electrique": ProtectionElectrique,
  "diagnostic-panne": DiagnosticPanne,
  "boite-outils": BoiteOutils,
  "types-virus": TypesVirus,
  "machine-infectee": MachineInfectee,
  "scan-antivirus": ScanAntivirus,
  defragmentation: Defragmentation,
  partitionnement: Partitionnement,
  "nettoyage-disque": NettoyageDisque,
  // info1-algo-a
  "parties-algorithme": PartiesAlgorithme,
  "analyse-probleme": AnalyseProbleme,
  "choix-types": ChoixTypes,
  "trace-variables": TraceVariables,
  operateurs: Operateurs,
  // info1-algo-b
  "si-alors-sinon": SiAlorsSinon,
  "conditions-composees": ConditionsComposees,
  "selon-cas": SelonCas,
  "boucle-tantque": BoucleTantque,
  "boucle-pour": BouclePour,
  "comparer-boucles": ComparerBoucles,
  tableaux: Tableaux,
  // info1-algo-c
  "fonction-procedure": FonctionProcedure,
  "procedure-parametres": ProcedureParametres,
  recursivite: Recursivite,
  // info1-web-a
  "editeur-html": EditeurHtml,
  "structure-page": StructurePage,
  "balises-texte": BalisesTexte,
  "balise-image": BaliseImage,
  "balise-lien": BaliseLien,
  "listes-html": ListesHtml,
  "tableaux-html": TableauxHtml,
  // info1-web-b
  "formulaire-html": FormulaireHtml,
  "champs-input": ChampsInput,
  "formulaire-complet": FormulaireComplet,
  "syntaxe-css": SyntaxeCss,
  "placements-css": PlacementsCss,
  "feuille-style": FeuilleStyle,
  // info1-infographie
  "pixels-definition": PixelsDefinition,
  "matricielle-vectorielle": MatricielleVectorielle,
  "formats-image": FormatsImage,
  "interface-photoshop": InterfacePhotoshop,
  "retouche-image": RetoucheImage,
  photomontage: Photomontage,
  "son-numerique": SonNumerique,
  "video-numerique": VideoNumerique,
  // inf7-materiel-a
  "types-systemes": TypesSystemes,
  "fiche-peripherique": FichePeripherique,
  "types-logiciels": TypesLogiciels,
  "carte-mere": CarteMere,
  "pilote-peripherique": PilotePeripherique,
  "fiche-technique": FicheTechnique,
  // inf7-materiel-b
  "causes-materielles": CausesMaterielles,
  "diagnostic-dysfonctionnement": DiagnosticDysfonctionnement,
  "risques-poste": RisquesPoste,
  "bloc-alimentation": BlocAlimentation,
  "equipements-protection": EquipementsProtection,
  "dimensionner-onduleur": DimensionnerOnduleur,
  "roles-onduleur": RolesOnduleur,
  // inf7-tableur
  "classeur-feuille": ClasseurFeuille,
  "mise-en-forme-cellule": MiseEnFormeCellule,
  "zone-impression": ZoneImpression,
  "references-cellules": ReferencesCellules,
  "fonctions-tableur": FonctionsTableur,
  "bulletin-notes": BulletinNotes,
  // inf7-reseau-a
  "pourquoi-reseau": PourquoiReseau,
  "etendue-reseaux": EtendueReseaux,
  "internet-intranet-extranet": InternetIntranetExtranet,
  "topologies-physiques": TopologiesPhysiques,
  "topologies-logiques": TopologiesLogiques,
  "architectures-reseau": ArchitecturesReseau,
  // inf7-reseau-b
  "supports-transmission": SupportsTransmission,
  "cables-reseau": CablesReseau,
  "equipements-reseau": EquipementsReseau,
  "protocoles-internet": ProtocolesInternet,
  "adresse-ip": AdresseIp,
  "classes-adresses": ClassesAdresses,
  // inf7-reseau-c
  "carte-reseau": CarteReseau,
  "monter-reseau": MonterReseau,
  "commandes-reseau": CommandesReseau,
  // inf7-merise-a
  "decomposer-systeme": DecomposerSysteme,
  "niveaux-merise": NiveauxMerise,
  "regles-gestion": ReglesGestion,
  "entite-propriete": EntitePropriete,
  cardinalites: Cardinalites,
  // inf7-merise-b
  "cles-tables": ClesTables,
  "passage-mcd-mld": PassageMcdMld,
  "normaliser-mcd": NormaliserMcd,
  // inf7-sgbd
  "modeles-bd": ModelesBd,
  "fonctions-sgbd": FonctionsSgbd,
  "structure-table": StructureTable,
  // inf7-sql
  "sous-langages-sql": SousLangagesSql,
  "create-table": CreateTable,
  "alter-drop": AlterDrop,
  "insert-update-delete": InsertUpdateDelete,
  "requete-select": RequeteSelect,
  "operateurs-sql": OperateursSql,
  // inf7-access
  "interface-access": InterfaceAccess,
  "creer-table-access": CreerTableAccess,
  "feuille-donnees-access": FeuilleDonneesAccess,
  // inf7-algo-a
  "familles-structures": FamillesStructures,
  "alternatives-lda": AlternativesLda,
  "repetitives-lda": RepetitivesLda,
  // inf7-algo-b
  "cinq-structures": CinqStructures,
  "structure-tableau": StructureTableau,
  enregistrement: Enregistrement,
  "parcours-tableau": ParcoursTableau,
  "recherche-sequentielle": RechercheSequentielle,
  "recherche-max": RechercheMax,
  "trace-execution": TraceExecution,
  // inf7-c-a
  "langages-programmation": LangagesProgrammation,
  "installer-ide": InstallerIde,
  "structure-programme-c": StructureProgrammeC,
  "variables-c": VariablesC,
  "constantes-c": ConstantesC,
  "printf-scanf": PrintfScanf,
  // inf7-c-b
  "if-else-c": IfElseC,
  "switch-c": SwitchC,
  "boucles-c": BouclesC,
  "tableau-c": TableauC,
  "recherche-c": RechercheC,
  "erreurs-c": ErreursC,
  // philo-afrique
  "distinguer-philosophie": DistinguerPhilosophie,
  "these-auteur-africaine": TheseAuteurAfricaine,
  "frise-philo-africaine": FrisePhiloAfricaine,
  "courants-philo-africaine": CourantsPhiloAfricaine,
  // philo-methode
  "bareme-epreuve": BaremeEpreuve,
  "analyser-sujet": AnalyserSujet,
  "plan-dissertation": PlanDissertation,
  "quatre-taches-texte": QuatreTachesTexte,
  "definir-concept": DefinirConcept,
  "theme-probleme-these": ThemeProblemeThese,
  "structure-texte": StructureTexte,
  // philo-conscience
  "notions-conscience": NotionsConscience,
  "doute-cartesien": DouteCartesien,
  "topiques-freud": TopiquesFreud,
  "connaitre-autrui": ConnaitreAutrui,
  "etat-de-nature": EtatDeNature,
  "imperatif-categorique": ImperatifCategorique,
  // philo-droit
  "legal-legitime": LegalLegitime,
  "droit-plus-fort": DroitPlusFort,
  "droit-perfectible": DroitPerfectible,
  "notions-etat": NotionsEtat,
  "trois-contrats": TroisContrats,
  "quel-etat": QuelEtat,
  // philo-liberte
  "determinisme-fatalisme": DeterminismeFatalisme,
  "causes-et-marge": CausesEtMarge,
  "tribunal-circonstances": TribunalCirconstances,
  "peres-panafricanisme": PeresPanafricanisme,
  "casablanca-monrovia": CasablancaMonrovia,
  "croissance-developpement": CroissanceDeveloppement,
  // philo-science
  "opinion-croyance-science": OpinionCroyanceScience,
  "laboratoire-bernard": LaboratoireBernard,
  "comite-ethique": ComiteEthique,
  "essence-existence": EssenceExistence,
  "cinq-attitudes-mort": CinqAttitudesMort,
  "vie-sans-fin": VieSansFin,
  // philo-dieu
  "positions-religieuses": PositionsReligieuses,
  "preuves-de-dieu": PreuvesDeDieu,
  "religion-deux-usages": ReligionDeuxUsages,
  "verite-validite": VeriteValidite,
  "atelier-syllogisme": AtelierSyllogisme,
  "detecteur-sophismes": DetecteurSophismes,
  // fr3-phrase
  "types-de-phrases": TypesDePhrases,
  "formes-de-phrase": FormesDePhrase,
  "constituants-phrase": ConstituantsPhrase,
  "compter-propositions": CompterPropositions,
  "juxtaposition-coordination": JuxtapositionCoordination,
  "propositions-bepc": PropositionsBepc,
  // fr3-accords
  "trouver-le-sujet": TrouverLeSujet,
  "accord-collectif": AccordCollectif,
  "chasse-accords": ChasseAccords,
  "temps-indicatif": TempsIndicatif,
  "passe-simple": PasseSimple,
  "imparfait-passe-simple": ImparfaitPasseSimple,
  // fr3-lecture
  "champ-lexical": ChampLexical,
  "nuancer-sentiment": NuancerSentiment,
  "montrer-sentiment": MontrerSentiment,
  "lecture-methodique": LectureMethodique,
  "fiche-lecture": FicheLecture,
  "etude-de-texte-bepc": EtudeDeTexteBepc,
  // fr3-expression
  "schema-narratif": SchemaNarratif,
  "schema-actanciel": SchemaActanciel,
  "point-de-vue": PointDeVue,
  "raconter-oral": RaconterOral,
  "compte-rendu-film": CompteRenduFilm,
  "voix-et-corps": VoixEtCorps,
  // fr3-subordonnees
  "pronom-relatif": PronomRelatif,
  "relative-determinative": RelativeDeterminative,
  "fonction-du-relatif": FonctionDuRelatif,
  "completive-cod": CompletiveCod,
  "que-relatif-ou-completive": QueRelatifOuCompletive,
  "indicatif-ou-subjonctif": IndicatifOuSubjonctif,
  // fr3-orthographe
  "homophone-contexte": HomophoneContexte,
  "famille-de-mots": FamilleDeMots,
  "dictee-homophones": DicteeHomophones,
  "futur-ou-conditionnel": FuturOuConditionnel,
  "valeurs-conditionnel": ValeursConditionnel,
  "systeme-hypothetique": SystemeHypothetique,
  // fr3-argumenter
  "denote-connote": DenoteConnote,
  "echelle-connotation": EchelleConnotation,
  "mot-choisi": MotChoisi,
  "trier-argumentation": TrierArgumentation,
  "proceder-argumentation": ProcederArgumentation,
  "lecture-argumentative": LectureArgumentative,
  // fr3-debat
  "temoignage-argument": TemoignageArgument,
  "plan-dialectique": PlanDialectique,
  "redaction-argumentee": RedactionArgumentee,
  "intervention-orale": InterventionOrale,
  "contredire-poliment": ContredirePoliment,
  "debat-regle": DebatRegle,
  // fr3-circonstancielles
  "nommer-circonstancielle": NommerCirconstancielle,
  "mode-circonstancielle": ModeCirconstancielle,
  "question-cinq-bepc": QuestionCinqBepc,
  "ponctuer-dialogue": PonctuerDialogue,
  "direct-indirect": DirectIndirect,
  "formes-discours": FormesDiscours,
  // fr3-grammatical
  "tests-homophones-gram": TestsHomophonesGram,
  "a-ou-a": AOuA,
  "dictee-grammaticale": DicteeGrammaticale,
  "former-subjonctif": FormerSubjonctif,
  "subjonctif-ou-indicatif-1g": SubjonctifOuIndicatif1g,
  "declencheurs-subjonctif": DeclencheursSubjonctif,
  // fr3-tragedie
  "relever-modalisateurs": RelevierModalisateurs,
  "degre-adhesion": DegreAdhesion,
  "appreciatif-depreciatif": AppreciatifDepreciatif,
  "structure-tragedie": StructureTragedie,
  "dilemme-andromaque": DilemmeAndromaque,
  "lire-scene-tragedie": LireSceneTragedie,
  // fr3-argumenter2
  "hierarchiser-arguments": HierarchiserArguments,
  "rediger-transition": RedigerTransition,
  "paragraphe-argumentatif": ParagrapheArgumentatif,
  "exprimer-opinion": ExprimerOpinion,
  "presenter-stand": PresenterStand,
  "repondre-questions": RepondreQuestions,
  // maths 6eme, nombres
  "chiffre-ou-nombre": ChiffreOuNombre,
  "comparer-entiers": ComparerEntiers,
  "criteres-divisibilite": CriteresDivisibilite,
  "comparer-decimaux": ComparerDecimaux,
  "virgule-decalage": VirguleDecalage,
  "fractions-comparer": FractionsComparer,
  "fractions-operations": FractionsOperations,
  "relatifs-droite-graduee": RelatifsDroiteGraduee,
  "additionner-relatifs": AdditionnerRelatifs,
  // maths 6eme, droites et segments
  "notations-droite": NotationsDroite,
  "perpendiculaire-unique": PerpendiculaireUnique,
  "parallele-transitivite": ParalleleTransitivite,
  "comparer-segments-compas": ComparerSegmentsCompas,
  "milieu-segment": MilieuSegment,
  "mediatrice-equidistance": MediatriceEquidistance,
  "reperage-droite": ReperageDroite,
  // maths 6eme, cercle, angles, triangles
  "cercle-vocabulaire": CercleVocabulaire,
  "perimetre-aire-disque": PerimetreAireDisque,
  "mesurer-angle-rapporteur": MesurerAngleRapporteur,
  "classer-angles": ClasserAngles,
  "bissectrice-compas": BissectriceCompas,
  "construire-triangle": ConstruireTriangle,
  "triangles-particuliers": TrianglesParticuliers,
  "droites-du-triangle": DroitesDuTriangle,
  "aire-triangle": AireTriangle,
  // maths 6eme, symétries et quadrilatères
  "symetrie-centrale": SymetrieCentrale,
  "centre-de-symetrie": CentreDeSymetrie,
  "symetrie-orthogonale-pliage": SymetrieOrthogonalePliage,
  "axes-de-symetrie": AxesDeSymetrie,
  "famille-parallelogrammes": FamilleParallelogrammes,
  "aires-quadrilateres": AiresQuadrilateres,
  // maths 6eme, solides de l'espace
  "patron-pave": PatronPave,
  "volume-pave": VolumePave,
  "reconnaitre-patron": ReconnaitrePatron,
  "patron-cylindre": PatronCylindre,
  "volume-cylindre": VolumeCylindre,
  // maths 6eme, calcul et proportionnalité
  "priorites-operations": PrioritesOperations,
  "expressions-litterales": ExpressionsLitterales,
  "tableau-proportionnalite": TableauProportionnalite,
  "pourcentages-concrets": PourcentagesConcrets,
  echelles: Echelles,
  // maths 5eme, arithmetique et fractions
  "division-euclidienne-pas-a-pas": DivisionEuclidiennePasAPas,
  "puissances-machine": PuissancesMachine,
  "crible-eratosthene": CribleEratosthene,
  "decomposition-facteurs-premiers": DecompositionFacteursPremiers,
  "pgdc-ppmc": PgdcPpmc,
  "criteres-4-et-25": Criteres4Et25,
  "fraction-irreductible-5": FractionIrreductible5,
  "fractions-meme-denominateur": FractionsMemeDenominateur,
  "fractions-somme-difference": FractionsSommeDifference,
  "fractions-quatre-operations": FractionsQuatreOperations,
  "ranger-relatifs-5": RangerRelatifs5,
  "somme-relatifs-flechee": SommeRelatifsFlechee,
  "regle-des-signes": RegleDesSignes,
  // maths 5eme, calcul litteral, proportionnalite et statistiques
  "valeur-numerique-3-lettres": ValeurNumerique3Lettres,
  "balance-equation-5": BalanceEquation5,
  "mise-en-equation": MiseEnEquation,
  "proportionnalite-quotients": ProportionnaliteQuotients,
  "coefficients-nommes": CoefficientsNommes,
  "pourcentage-echelle-5": PourcentageEchelle5,
  "graphique-proportionnalite": GraphiqueProportionnalite,
  "vocabulaire-statistique": VocabulaireStatistique,
  "tableau-effectifs": TableauEffectifs,
  "frequences-statistiques": FrequencesStatistiques,
  // maths 5eme, distances et triangles
  "inegalite-triangulaire": InegaliteTriangulaire,
  "mediatrice-ensemble-points": MediatriceEnsemblePoints,
  "construction-compas-5": ConstructionCompas5,
  "somme-angles-triangle": SommeAnglesTriangle,
  "triangles-particuliers-5": TrianglesParticuliers5,
  "aire-triangle-5": AireTriangle5,
  "droites-triangle-5": DroitesTriangle5,
  // maths 5eme, polygones et symetries
  "polygone-regulier-5": PolygoneRegulier5,
  "famille-quadrilateres-5": FamilleQuadrilateres5,
  "symetries-polygones": SymetriesPolygones,
  "aires-parallelogramme-trapeze": AiresParallelogrammeTrapeze,
  "symetries-conservation": SymetriesConservation,
  "tableau-correspondance": TableauCorrespondance,
  "axes-centres-configuration": AxesCentresConfiguration,
  // maths 5eme, angles et cercle
  "complementaire-supplementaire": ComplementaireSupplementaire,
  "angles-opposes-sommet": AnglesOpposesSommet,
  "angles-paralleles-secante": AnglesParallelesSecante,
  "cercle-circonscrit": CercleCirconscrit,
  "positions-deux-cercles": PositionsDeuxCercles,
  "cercle-tangente-position": CercleTangentePosition,
  // maths 5eme, reperage et solides
  "abscisse-droite-graduee": AbscisseDroiteGraduee,
  "distance-milieu-abscisses": DistanceMilieuAbscisses,
  "ranger-decimaux-relatifs": RangerDecimauxRelatifs,
  "coordonnees-quadrillage": CoordonneesQuadrillage,
  "figure-sur-quadrillage": FigureSurQuadrillage,
  "prisme-denombrement": PrismeDenombrement,
  "patron-prisme-droit": PatronPrismeDroit,
  "volume-prisme": VolumePrisme,
  "sphere-ou-boule": SphereOuBoule,
  "aire-sphere": AireSphere,
  "volume-boule": VolumeBoule,
  // maths 4eme, arithmetique et rationnels
  "pgdc-ppmc-decomposition": PgdcPpmcDecomposition,
  "choisir-pgdc-ou-ppmc": ChoisirPgdcOuPpmc,
  "ensembles-nombres": EnsemblesNombres,
  "critere-decimalite": CritereDecimalite,
  "puissances-relatives-4": PuissancesRelatives4,
  "encadrement-multiplication": EncadrementMultiplication,
  // maths 4eme, calcul litteral et equations
  "developper-distributivite": DevelopperDistributivite,
  "identites-remarquables-aires": IdentitesRemarquablesAires,
  "factoriser-methode": FactoriserMethode,
  "equation-premier-degre-4": EquationPremierDegre4,
  "inequation-sens-inverse": InequationSensInverse,
  "mise-en-inequation": MiseEnInequation,
  // maths 4eme, proportionnalite et statistiques
  "produit-en-croix": ProduitEnCroix,
  "linearite-tableau": LineariteTableau,
  "frequences-mode": FrequencesMode,
  "moyenne-ponderee": MoyennePonderee,
  "diagramme-batons-bandes": DiagrammeBatonsBandes,
  // maths 4eme, distances, triangles et cercle
  "distance-point-droite": DistancePointDroite,
  "bissectrice-equidistance-4": BissectriceEquidistance4,
  "theoreme-milieux": TheoremeMilieux,
  "points-concours-triangle": PointsConcoursTriangle,
  "pythagore-reciproque": PythagoreReciproque,
  "relation-metrique-hauteur": RelationMetriqueHauteur,
  "droite-cercle-positions": DroiteCerclePositions,
  "tangentes-point-exterieur": TangentesPointExterieur,
  "angle-centre-arc": AngleCentreArc,
  // maths 4eme, vecteurs, translation et reperage
  "vecteur-trois-caracteres": VecteurTroisCaracteres,
  "vecteurs-parallelogramme": VecteursParallelogramme,
  "relation-chasles": RelationChasles,
  "translation-vecteur": TranslationVecteur,
  "translation-conservation": TranslationConservation,
  "types-de-reperes": TypesDeReperes,
  "coordonnees-plan-4": CoordonneesPlan4,
  // maths 4eme, espace, pyramide et cone
  "droites-espace-pave": DroitesEspacePave,
  "positions-plans-espace": PositionsPlansEspace,
  "pyramide-denombrement": PyramideDenombrement,
  "volume-pyramide-tiers": VolumePyramideTiers,
  "patron-pyramide-carree": PatronPyramideCarree,
  "cone-trois-longueurs": ConeTroisLongueurs,
  "patron-cone-secteur": PatronConeSecteur,
  "volume-cone-tiers": VolumeConeTiers,
  // maths 2nde A, calcul dans R et equations
  "radicaux-conjugue": RadicauxConjugue,
  "valeur-absolue-intervalles": ValeurAbsolueIntervalles,
  "produits-remarquables-degre3": ProduitsRemarquablesDegre3,
  "fraction-rationnelle-2a": FractionRationnelle2a,
  "equations-formes-2a": EquationsFormes2a,
  "tableau-signes-2a": TableauSignes2a,
  "systemes-deux-methodes": SystemesDeuxMethodes,
  // maths 2nde A, fonctions, donnees et denombrement
  "fonctions-usuelles-2a": FonctionsUsuelles2a,
  "image-antecedent-courbe": ImageAntecedentCourbe,
  "taux-accroissement-2a": TauxAccroissement2a,
  "proportionnalite-situations-2a": ProportionnaliteSituations2a,
  "tableau-statistique-2a": TableauStatistique2a,
  "diagramme-circulaire-2a": DiagrammeCirculaire2a,
  "diagramme-venn": DiagrammeVenn,
  "arbres-denombrement": ArbresDenombrement,
  // maths 2nde C, calcul dans R, equations, fonctions et groupe
  "encadrement-difference-2c": EncadrementDifference2c,
  "valeur-absolue-distance": ValeurAbsolueDistance,
  "equations-formes-2c": EquationsFormes2c,
  "forme-canonique-2c": FormeCanonique2c,
  "programmation-lineaire-2c": ProgrammationLineaire2c,
  "images-directe-reciproque": ImagesDirecteReciproque,
  "taux-variations-2c": TauxVariations2c,
  "fonctions-reference-2c": FonctionsReference2c,
  "loi-composition-interne": LoiCompositionInterne,
  "structure-groupe": StructureGroupe,
  // maths 2nde C, series groupees et dispersion
  "series-groupees-cumuls": SeriesGroupeesCumuls,
  "position-statistique-2c": PositionStatistique2c,
  "dispersion-ecart-type": DispersionEcartType,
  // maths 2nde C, vecteurs, angles et trigonometrie
  "base-plan-coordonnees": BasePlanCoordonnees,
  "determinant-colinearite": DeterminantColinearite,
  "angle-inscrit-centre": AngleInscritCentre,
  "quadrilatere-inscriptible": QuadrilatereInscriptible,
  "cercle-trigonometrique-radian": CercleTrigonometriqueRadian,
  "relations-trigonometriques": RelationsTrigonometriques,
  "angles-associes": AnglesAssocies,
  // maths 2nde C, produit scalaire, droites, cercles et espace
  "produit-scalaire-expressions": ProduitScalaireExpressions,
  "relations-metriques-triangle": RelationsMetriquesTriangle,
  "droite-equations-2c": DroiteEquations2c,
  "cercle-equation-2c": CercleEquation2c,
  "isometries-plan": IsometriesPlan,
  "homothetie-chemin-minimum": HomothetieCheminMinimum,
  "axiomes-incidence-espace": AxiomesIncidenceEspace,
  "positions-relatives-cube": PositionsRelativesCube,
  // fr3-niveaux
  "trier-niveaux-langue": TrierNiveaux,
  "niveau-selon-situation": NiveauSituation,
  "traduire-niveau-langue": TraduireNiveau,
  // fr3-figures
  "familles-figures": FamillesFigures,
  "nommer-la-figure": NommerFigure,
  "effet-de-la-figure": EffetFigure,
  // fr3-pronominaux
  "sortes-pronominaux": SortesPronominaux,
  "test-cod-coi": TestCodCoi,
  "accorder-pronominal": AccorderPronominal,
  // fr3-imperatif
  "former-imperatif": FormerImperatif,
  "pronoms-imperatif": PronomsImperatif,
  "imperatif-negatif": ImperatifNegatif,
  "valeurs-imperatif": ValeursImperatif,
  // fr3-mots
  "fabriquer-un-mot": FabriquerMot,
  "racines-sante": RacinesSante,
  "familles-de-mots": FamillesDeMots,
  // fr3-explicatif
  "explicatif-ou-injonctif": ExplicatifOuInjonctif,
  "procedes-explicatifs": ProcedesExplicatifs,
  "methode-etude-texte": MethodeEtudeTexte,
  // fr3-argumentation2
  "monter-introduction": MonterIntroduction,
  "monter-conclusion": MonterConclusion,
  "recit-qui-argumente": RecitQuiArgumente,
  // fr3-oral2
  "lire-une-image": LireImage,
  "introduire-citation": IntroduireCitation,
  "minute-devant-jury": MinuteDevantJury,
};

type Spec = { widget?: string; consigne?: string };

/** Affiche la simulation décrite par le JSON de la leçon. */
export function InteractiveLesson({ spec }: { spec: string }) {
  let parsed: Spec | null = null;
  const brut = (spec ?? "").trim();

  if (brut.startsWith("{")) {
    try {
      parsed = JSON.parse(brut) as Spec;
    } catch {
      parsed = null;
    }
  } else if (brut.length > 0 && brut.length < 40) {
    // tolère un simple nom de simulation, sans JSON
    parsed = { widget: brut };
  }

  const key = parsed?.widget ?? "";
  const Widget = WIDGETS[key];

  if (!Widget) {
    return (
      <div className="space-y-2">
        <p className="rounded-xl border border-destructive/30 bg-destructive/5 px-3 py-2 text-sm text-destructive">
          Cette simulation n'est pas reconnue{key ? ` (« ${key} »)` : ""}.
        </p>
        <p className="text-xs text-muted-foreground">
          Simulations disponibles : {INTERACTIFS.map((i) => i.value).join(", ")}.
        </p>
      </div>
    );
  }

  return (
    <div className="space-y-3">
      {parsed?.consigne ? (
        <div className="rounded-xl border border-primary/25 bg-primary/5 px-3 py-2">
          <p className="mb-0.5 text-[11px] font-semibold uppercase tracking-wide text-primary">
            À toi de jouer
          </p>
          <MathText text={parsed.consigne} className="text-sm leading-relaxed text-foreground" />
        </div>
      ) : null}
      <Widget />
    </div>
  );
}
