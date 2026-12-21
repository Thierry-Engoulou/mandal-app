import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 5ème : calcul littéral, proportionnalité, statistiques. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ================================================================== */
/* Chapitre 4 : le calcul littéral et les équations                    */
/* ================================================================== */

type Expression = { texte: string; calcul: (a: number, b: number, c: number) => number };

const EXPRESSIONS: ReadonlyArray<Expression> = [
  { texte: "2a + b − c", calcul: (a, b, c) => 2 * a + b - c },
  { texte: "3a − 2b", calcul: (a, b) => 3 * a - 2 * b },
  { texte: "a × b + c", calcul: (a, b, c) => a * b + c },
  { texte: "5(a + b)", calcul: (a, b) => 5 * (a + b) },
  { texte: "a² + c", calcul: (a, _b, c) => a * a + c },
];

const EXPRESSION_VIDE: Expression = { texte: "a", calcul: (a) => a };

export function ValeurNumerique3Lettres() {
  const [rang, setRang] = useState(0);
  const [a, setA] = useState(-3);
  const [b, setB] = useState(7);
  const [c, setC] = useState(-2);
  const [montre, setMontre] = useState(false);

  const e = EXPRESSIONS[rang] ?? EXPRESSION_VIDE;
  const valeur = e.calcul(a, b, c);

  function entre(x: number): string {
    return x < 0 ? `(${x})` : String(x);
  }

  const substitue = e.texte.replace(/a/g, entre(a)).replace(/b/g, entre(b)).replace(/c/g, entre(c));

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <div className="font-mono text-2xl font-bold text-foreground">{e.texte}</div>
        {montre ? (
          <div className="mt-2 font-mono text-lg text-muted-foreground">
            {substitue} = {valeur}
          </div>
        ) : null}
      </div>

      <Ctrl
        label="valeur de a"
        value={a}
        min={-10}
        max={10}
        step={1}
        onChange={(v) => {
          setA(v);
          setMontre(false);
        }}
      />
      <Ctrl
        label="valeur de b"
        value={b}
        min={-10}
        max={10}
        step={1}
        onChange={(v) => {
          setB(v);
          setMontre(false);
        }}
      />
      <Ctrl
        label="valeur de c"
        value={c}
        min={-10}
        max={10}
        step={1}
        onChange={(v) => {
          setC(v);
          setMontre(false);
        }}
      />

      {!montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Remplacer et calculer
        </button>
      ) : (
        <div className="space-y-2">
          <Stat label="valeur numérique" value={String(valeur)} />
          <Verdict tone="ok">
            Chaque lettre a été remplacée par sa valeur, puis le calcul a été fait en respectant les
            priorités.
          </Verdict>
          {a < 0 || b < 0 || c < 0 ? (
            <Verdict tone="warn">
              Remarque les parenthèses autour des nombres négatifs. Sans elles, 2a avec a négatif se
              lirait comme une soustraction, et le résultat serait faux.
            </Verdict>
          ) : null}
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % EXPRESSIONS.length);
              setMontre(false);
            }}
            className={BTN}
          >
            Expression suivante
          </button>
        </div>
      )}
    </div>
  );
}

const EQUATIONS: ReadonlyArray<{ a: number; b: number; type: "somme" | "produit" }> = [
  { a: 5, b: 12, type: "somme" },
  { a: 4, b: 30, type: "produit" },
  { a: 13, b: 7, type: "somme" },
  { a: 6, b: 54, type: "produit" },
  { a: 2.5, b: 9, type: "somme" },
];

const EQUATION_VIDE = { a: 1, b: 1, type: "somme" as const };

export function BalanceEquation5() {
  const [rang, setRang] = useState(0);
  const [etape, setEtape] = useState(0);

  const eq = EQUATIONS[rang] ?? EQUATION_VIDE;
  const solution = eq.type === "somme" ? eq.b - eq.a : eq.b / eq.a;
  const enonce =
    eq.type === "somme" ? `${fr(eq.a)} + x = ${fr(eq.b)}` : `${fr(eq.a)}x = ${fr(eq.b)}`;
  const geste =
    eq.type === "somme"
      ? `On enlève ${fr(eq.a)} des deux côtés.`
      : `On divise les deux côtés par ${fr(eq.a)}.`;

  const gaucheHaut = eq.type === "somme" ? `${fr(eq.a)} + x` : `${fr(eq.a)}x`;
  const gauche = etape === 0 ? gaucheHaut : "x";
  const droite = etape === 0 ? fr(eq.b) : fr(solution);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 150" width="100%" height="150" xmlns="http://www.w3.org/2000/svg">
        <line x1="190" y1="40" x2="190" y2="120" stroke="#334155" strokeWidth="3" />
        <polygon points="170,125 210,125 190,105" fill="#334155" />
        <line x1="70" y1="40" x2="310" y2="40" stroke="#334155" strokeWidth="3" />
        <rect
          x="35"
          y="45"
          width="100"
          height="42"
          rx="6"
          fill="#dbeafe"
          stroke="#2563eb"
          strokeWidth="1.6"
        />
        <rect
          x="245"
          y="45"
          width="100"
          height="42"
          rx="6"
          fill="#dcfce7"
          stroke="#15803d"
          strokeWidth="1.6"
        />
        <text x="85" y="72" textAnchor="middle" fontSize="17" fontWeight="700" fill="#1e3a8a">
          {gauche}
        </text>
        <text x="295" y="72" textAnchor="middle" fontSize="17" fontWeight="700" fill="#14532d">
          {droite}
        </text>
        <text x="190" y="30" textAnchor="middle" fontSize="11" fill="#475569">
          en équilibre
        </text>
      </svg>

      <p className="text-center text-lg font-semibold text-foreground">{enonce}</p>

      {etape === 0 ? (
        <div className="space-y-2">
          <Verdict tone="warn">
            Tant que tu fais la même chose des deux côtés, la balance reste en équilibre. C'est la
            seule règle.
          </Verdict>
          <button type="button" onClick={() => setEtape(1)} className={BTN}>
            {geste}
          </button>
        </div>
      ) : (
        <div className="space-y-2">
          <Verdict tone="ok">
            x = {fr(solution)}. Vérification :{" "}
            {eq.type === "somme"
              ? `${fr(eq.a)} + ${fr(solution)} = ${fr(eq.b)}`
              : `${fr(eq.a)} × ${fr(solution)} = ${fr(eq.b)}`}
            . L'égalité est vraie, donc la solution est la bonne.
          </Verdict>
          {!Number.isInteger(solution) ? (
            <Verdict tone="warn">
              La solution n'est pas un entier, et c'est normal. Ne force jamais un résultat rond.
            </Verdict>
          ) : null}
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % EQUATIONS.length);
              setEtape(0);
            }}
            className={BTN}
          >
            Équation suivante
          </button>
        </div>
      )}
    </div>
  );
}

type Probleme = {
  enonce: string;
  inconnue: string;
  bonne: string;
  pieges: ReadonlyArray<string>;
  solution: string;
};

const PROBLEMES: ReadonlyArray<Probleme> = [
  {
    enonce:
      "Au marché de Yaoundé, Awa achète 5 cahiers identiques et une règle à 300 F. Elle paie 2 550 F en tout. Quel est le prix d'un cahier ?",
    inconnue: "Soit x le prix d'un cahier, en francs CFA.",
    bonne: "5x + 300 = 2550",
    pieges: ["5(x + 300) = 2550", "x + 300 = 2550", "5x − 300 = 2550"],
    solution: "5x = 2250, donc x = 450. Un cahier coûte 450 F CFA, et 5 × 450 + 300 = 2 550 F.",
  },
  {
    enonce:
      "Un père a 38 ans de plus que son fils. La somme de leurs âges est 64 ans. Quel est l'âge du fils ?",
    inconnue: "Soit x l'âge du fils, en années.",
    bonne: "x + (x + 38) = 64",
    pieges: ["x + 38 = 64", "2x = 64 + 38", "x − 38 = 64"],
    solution:
      "2x + 38 = 64, donc 2x = 26 et x = 13. Le fils a 13 ans, le père 51 ans, et 13 + 51 = 64.",
  },
  {
    enonce:
      "Un taxi facture 500 F de prise en charge, puis 150 F par kilomètre. Une course a coûté 2 300 F. Combien de kilomètres ont été parcourus ?",
    inconnue: "Soit x le nombre de kilomètres parcourus.",
    bonne: "150x + 500 = 2300",
    pieges: ["150x = 2300 + 500", "500x + 150 = 2300", "150(x + 500) = 2300"],
    solution: "150x = 1800, donc x = 12. La course a fait 12 km, et 150 × 12 + 500 = 2 300 F.",
  },
];

const PROBLEME_VIDE: Probleme = {
  enonce: "",
  inconnue: "",
  bonne: "",
  pieges: [],
  solution: "",
};

export function MiseEnEquation() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState("");

  const p = PROBLEMES[rang] ?? PROBLEME_VIDE;
  const correct = choix === p.bonne;
  const propositions = [p.bonne, ...p.pieges];

  return (
    <div className="space-y-3">
      <p className="rounded-lg border border-border bg-secondary/40 p-4 text-sm text-foreground">
        {p.enonce}
      </p>

      <p className="text-sm font-semibold text-foreground">{p.inconnue}</p>

      <p className="text-sm text-muted-foreground">Quelle équation traduit l'énoncé ?</p>

      <div className="space-y-2">
        {propositions.map((e) => (
          <button
            key={e}
            type="button"
            onClick={() => setChoix(e)}
            className={
              choix === e
                ? "w-full rounded-lg bg-primary px-3 py-2 text-left text-sm font-semibold text-primary-foreground"
                : "w-full rounded-lg border border-border px-3 py-2 text-left text-sm text-foreground"
            }
          >
            {e}
          </button>
        ))}
      </div>

      {choix !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct
              ? `C'est la bonne traduction. ${p.solution}`
              : `Cette équation ne colle pas à l'énoncé. La bonne est ${p.bonne}. ${p.solution}`}
          </Verdict>
          <Verdict tone="warn">
            N'oublie jamais la dernière étape : répondre par une phrase, avec l'unité, et vérifier
            que le résultat a un sens.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % PROBLEMES.length);
              setChoix("");
            }}
            className={BTN}
          >
            Problème suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

/* ================================================================== */
/* Chapitre 5 : la proportionnalité                                    */
/* ================================================================== */

type Tableau = {
  titre: string;
  x: ReadonlyArray<number>;
  y: ReadonlyArray<number>;
  propo: boolean;
  mot: string;
};

const TABLEAUX: ReadonlyArray<Tableau> = [
  {
    titre: "Kilos d'arachides et prix payé",
    x: [1, 2, 5, 8],
    y: [600, 1200, 3000, 4800],
    propo: true,
    mot: "Tous les quotients valent 600 : le coefficient est 600 F par kilo.",
  },
  {
    titre: "Âge et taille d'un enfant",
    x: [2, 4, 8, 12],
    y: [85, 100, 128, 150],
    propo: false,
    mot: "Les quotients diffèrent. On ne grandit pas proportionnellement à son âge, sinon un homme de 40 ans mesurerait 17 mètres.",
  },
  {
    titre: "Durée de marche et distance, à vitesse constante",
    x: [1, 3, 4, 6],
    y: [5, 15, 20, 30],
    propo: true,
    mot: "Le coefficient vaut 5 km par heure. Doubler la durée double la distance.",
  },
  {
    titre: "Cahiers et prix, avec 200 F de transport",
    x: [1, 2, 4, 10],
    y: [550, 900, 1600, 3700],
    propo: false,
    mot: "Le transport fixe casse la proportionnalité : zéro cahier coûterait quand même 200 F.",
  },
];

const TABLEAU_VIDE: Tableau = { titre: "", x: [], y: [], propo: true, mot: "" };

export function ProportionnaliteQuotients() {
  const [rang, setRang] = useState(0);
  const [pari, setPari] = useState<"oui" | "non" | "">("");
  const [quotients, setQuotients] = useState(false);

  const t = TABLEAUX[rang] ?? TABLEAU_VIDE;
  const correct = (pari === "oui") === t.propo && pari !== "";

  return (
    <div className="space-y-3">
      <p className="text-sm font-semibold text-foreground">{t.titre}</p>

      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-sm">
          <tbody>
            <tr className="border-b border-border">
              {t.x.map((v) => (
                <td key={`x${v}`} className="px-3 py-2 font-semibold text-foreground">
                  {v}
                </td>
              ))}
            </tr>
            <tr className={quotients ? "border-b border-border" : undefined}>
              {t.y.map((v, i) => (
                <td key={`y${i}`} className="px-3 py-2 text-foreground">
                  {v}
                </td>
              ))}
            </tr>
            {quotients ? (
              <tr>
                {t.y.map((v, i) => (
                  <td key={`q${i}`} className="px-3 py-2 text-xs font-semibold text-primary">
                    {fr(v / (t.x[i] ?? 1))}
                  </td>
                ))}
              </tr>
            ) : null}
          </tbody>
        </table>
      </div>

      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => setPari("oui")}
          className={pari === "oui" ? BTN_ON : BTN}
        >
          proportionnel
        </button>
        <button
          type="button"
          onClick={() => setPari("non")}
          className={pari === "non" ? BTN_ON : BTN}
        >
          pas proportionnel
        </button>
        <button type="button" onClick={() => setQuotients((q) => !q)} className={BTN}>
          {quotients ? "Cacher les quotients" : "Calculer les quotients"}
        </button>
      </div>

      {pari !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {t.propo ? "C'est proportionnel. " : "Ce n'est pas proportionnel. "}
            {t.mot}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % TABLEAUX.length);
              setPari("");
              setQuotients(false);
            }}
            className={BTN}
          >
            Tableau suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

type Grandeur = "vitesse" | "masse" | "debit";

export function CoefficientsNommes() {
  const [grandeur, setGrandeur] = useState<Grandeur>("vitesse");
  const [haut, setHaut] = useState(240);
  const [bas, setBas] = useState(3);

  const config: Record<
    Grandeur,
    {
      nom: string;
      formule: string;
      hautLabel: string;
      basLabel: string;
      unite: string;
      exemple: string;
    }
  > = {
    vitesse: {
      nom: "vitesse moyenne",
      formule: "v = d ÷ t",
      hautLabel: "distance (km)",
      basLabel: "durée (h)",
      unite: "km/h",
      exemple: "Un car qui fait 240 km en 3 h roule à 80 km/h.",
    },
    masse: {
      nom: "masse volumique",
      formule: "ρ = m ÷ V",
      hautLabel: "masse (g)",
      basLabel: "volume (cm³)",
      unite: "g/cm³",
      exemple: "L'eau a une masse volumique de 1 g par centimètre cube.",
    },
    debit: {
      nom: "débit",
      formule: "D = V ÷ t",
      hautLabel: "volume (L)",
      basLabel: "durée (min)",
      unite: "L/min",
      exemple: "Un robinet qui remplit un seau de 20 L en 4 min a un débit de 5 L/min.",
    },
  };

  const c = config[grandeur];
  const valeur = bas === 0 ? 0 : haut / bas;

  return (
    <div className="space-y-3">
      <Choice<Grandeur>
        label="Grandeur à calculer"
        value={grandeur}
        onChange={setGrandeur}
        options={[
          { value: "vitesse", label: "vitesse" },
          { value: "masse", label: "masse volumique" },
          { value: "debit", label: "débit" },
        ]}
      />

      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <div className="font-mono text-xl font-bold text-foreground">{c.formule}</div>
        <div className="mt-2 text-2xl font-bold text-primary">
          {fr(valeur)} {c.unite}
        </div>
      </div>

      <Ctrl label={c.hautLabel} value={haut} min={1} max={500} step={1} onChange={setHaut} />
      <Ctrl label={c.basLabel} value={bas} min={1} max={60} step={1} onChange={setBas} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label={c.nom} value={`${fr(valeur)} ${c.unite}`} />
        <Stat
          label="formule inverse"
          value={`${c.hautLabel.split(" ")[0]} = ${fr(valeur)} × ${bas}`}
        />
      </div>

      <Verdict tone="ok">
        {c.exemple} Dans les trois cas c'est la même idée : une grandeur rapportée à une autre,
        c'est-à-dire un coefficient de proportionnalité.
      </Verdict>

      <Verdict tone="warn">
        Convertis toujours avant de diviser. Une distance en kilomètres divisée par une durée en
        minutes ne donne pas des km/h, et c'est le piège le plus fréquent de ce chapitre.
      </Verdict>
    </div>
  );
}

export function PourcentageEchelle5() {
  const [mode, setMode] = useState<"pourcentage" | "echelle">("pourcentage");
  const [total, setTotal] = useState(4000);
  const [taux, setTaux] = useState(15);
  const [sens, setSens] = useState<"part" | "remise" | "hausse">("remise");
  const [denominateur, setDenominateur] = useState(200);
  const [surPlan, setSurPlan] = useState(4.5);

  const part = (total * taux) / 100;
  const resultat = sens === "remise" ? total - part : sens === "hausse" ? total + part : part;
  const reelCm = surPlan * denominateur;
  const reelM = reelCm / 100;

  return (
    <div className="space-y-3">
      <Choice<"pourcentage" | "echelle">
        label="Situation"
        value={mode}
        onChange={setMode}
        options={[
          { value: "pourcentage", label: "pourcentage" },
          { value: "echelle", label: "échelle" },
        ]}
      />

      {mode === "pourcentage" ? (
        <div className="space-y-3">
          <svg viewBox="0 0 320 60" width="100%" height="60" xmlns="http://www.w3.org/2000/svg">
            <rect
              x="10"
              y="15"
              width="300"
              height="30"
              fill="#f1f5f9"
              stroke="#64748b"
              strokeWidth="1.2"
            />
            <rect x="10" y="15" width={(300 * taux) / 100} height="30" fill="#93c5fd" />
            <text x="160" y="35" textAnchor="middle" fontSize="12" fontWeight="700" fill="#0f172a">
              {taux} %
            </text>
          </svg>

          <Ctrl
            label="montant de départ (F)"
            value={total}
            min={500}
            max={20000}
            step={500}
            onChange={setTotal}
          />
          <Ctrl label="pourcentage" value={taux} min={1} max={100} step={1} onChange={setTaux} />

          <Choice<"part" | "remise" | "hausse">
            label="La question"
            value={sens}
            onChange={setSens}
            options={[
              { value: "part", label: "combien font t % ?" },
              { value: "remise", label: "prix après remise" },
              { value: "hausse", label: "prix après hausse" },
            ]}
          />

          <div className="grid gap-2 sm:grid-cols-2">
            <Stat label={`${taux} % de ${total}`} value={`${fr(part)} F`} />
            <Stat
              label={sens === "part" ? "la part" : sens === "remise" ? "à payer" : "nouveau prix"}
              value={`${fr(resultat)} F`}
            />
          </div>

          <Verdict tone="ok">
            {taux} % de {total} = ({total} × {taux}) ÷ 100 = {fr(part)} F.
            {sens === "remise"
              ? ` On paie donc ${fr(resultat)} F, soit ${100 - taux} % du prix de départ.`
              : sens === "hausse"
                ? ` Le nouveau prix est ${fr(resultat)} F, soit ${100 + taux} % du prix de départ.`
                : ""}
          </Verdict>
        </div>
      ) : (
        <div className="space-y-3">
          <svg viewBox="0 0 380 110" width="100%" height="110" xmlns="http://www.w3.org/2000/svg">
            <rect
              x="20"
              y="25"
              width={Math.min(surPlan * 10, 120)}
              height={Math.min(surPlan * 6, 70)}
              fill="#dbeafe"
              stroke="#2563eb"
              strokeWidth="1.6"
            />
            <text x="20" y="18" fontSize="10" fill="#1e3a8a">
              sur le plan : {fr(surPlan)} cm
            </text>
            <rect
              x="200"
              y="25"
              width={Math.min(reelM * 9, 160)}
              height={Math.min(reelM * 5, 70)}
              fill="#dcfce7"
              stroke="#15803d"
              strokeWidth="1.6"
            />
            <text x="200" y="18" fontSize="10" fill="#14532d">
              en vrai : {reelM < 1 ? `${fr(reelCm)} cm` : `${fr(reelM)} m`}
            </text>
          </svg>

          <Ctrl
            label="échelle 1 sur"
            value={denominateur}
            min={10}
            max={2000}
            step={10}
            onChange={setDenominateur}
          />
          <Ctrl
            label="mesure sur le plan (cm)"
            value={surPlan}
            min={0.5}
            max={14}
            step={0.5}
            onChange={setSurPlan}
          />

          <div className="grid gap-2 sm:grid-cols-2">
            <Stat label="échelle" value={`1 / ${denominateur}`} />
            <Stat label="mesure réelle" value={reelM < 1 ? `${fr(reelCm)} cm` : `${fr(reelM)} m`} />
          </div>

          <Verdict tone="ok">
            À l'échelle 1 sur {denominateur}, 1 cm du plan représente {denominateur} cm en vrai.
            Donc {fr(surPlan)} × {denominateur} = {fr(reelCm)} cm, soit {fr(reelM)} m. Pour revenir
            au plan, on divise par {denominateur}.
          </Verdict>

          <Verdict tone="warn">
            Plus le dénominateur est grand, plus le dessin est petit. Une carte au 1 sur 1 000 est
            bien plus réduite qu'un plan au 1 sur 50.
          </Verdict>
        </div>
      )}
    </div>
  );
}

export function GraphiqueProportionnalite() {
  const [coefficient, setCoefficient] = useState(700);
  const [fixe, setFixe] = useState(0);

  const xs = [0, 2, 4, 6, 8, 10];
  const maxY = coefficient * 10 + fixe;
  const px = (x: number) => 50 + (x / 10) * 290;
  const py = (y: number) => 185 - (y / Math.max(maxY, 1)) * 150;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 220" width="100%" height="220" xmlns="http://www.w3.org/2000/svg">
        <line x1="50" y1="185" x2="350" y2="185" stroke="#334155" strokeWidth="1.8" />
        <line x1="50" y1="185" x2="50" y2="25" stroke="#334155" strokeWidth="1.8" />
        <circle cx="50" cy="185" r="3.5" fill="#0f172a" />
        <text x="30" y="198" fontSize="9" fill="#475569">
          O
        </text>
        <text x="300" y="205" fontSize="9" fill="#475569">
          litres
        </text>
        <text x="56" y="20" fontSize="9" fill="#475569">
          prix
        </text>

        <line
          x1={px(0)}
          y1={py(fixe)}
          x2={px(10)}
          y2={py(coefficient * 10 + fixe)}
          stroke="#2563eb"
          strokeWidth="2"
          strokeDasharray="5 3"
        />
        {xs.map((x) => (
          <circle key={x} cx={px(x)} cy={py(coefficient * x + fixe)} r="4.5" fill="#b91c1c" />
        ))}
        {fixe > 0 ? (
          <g>
            <circle cx={px(0)} cy={py(fixe)} r="4.5" fill="#ca8a04" />
            <text x={px(0) + 7} y={py(fixe) - 6} fontSize="9" fill="#92400e">
              {fixe} F dès zéro litre
            </text>
          </g>
        ) : null}
      </svg>

      <Ctrl
        label="prix du litre (F)"
        value={coefficient}
        min={100}
        max={1200}
        step={50}
        onChange={setCoefficient}
      />
      <Ctrl label="frais fixes (F)" value={fixe} min={0} max={3000} step={100} onChange={setFixe} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="points alignés ?" value="oui" />
        <Stat label="la droite passe par l'origine ?" value={fixe === 0 ? "oui" : "non"} />
      </div>

      <Verdict tone={fixe === 0 ? "ok" : "bad"}>
        {fixe === 0
          ? "Les deux conditions sont réunies : points alignés et droite passant par l'origine. La situation est proportionnelle, et à zéro litre correspond zéro franc."
          : `La droite coupe l'axe vertical à ${fixe} F, pas à zéro. Les points sont bien alignés, mais il n'y a pas proportionnalité : il faut payer ${fixe} F même sans rien acheter.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        C'est le test graphique le plus rapide. Les points alignés ne suffisent pas : il faut aussi
        que la droite vise l'origine.
      </p>
    </div>
  );
}

/* ================================================================== */
/* Chapitre 6 : les statistiques                                       */
/* ================================================================== */

type Enquete = {
  situation: string;
  population: string;
  caractere: string;
  nature: "quantitatif" | "qualitatif";
  modalites: string;
};

const ENQUETES: ReadonlyArray<Enquete> = [
  {
    situation:
      "On interroge les 50 élèves d'une classe de 5ème sur leur moyen de transport pour venir au collège.",
    population: "les 50 élèves de la classe",
    caractere: "le moyen de transport",
    nature: "qualitatif",
    modalites: "à pied, moto-taxi, bus, voiture",
  },
  {
    situation: "On relève la note sur 10 obtenue par chacun des 20 élèves d'un groupe.",
    population: "les 20 élèves du groupe",
    caractere: "la note sur 10",
    nature: "quantitatif",
    modalites: "5, 6, 7, 8, 9, 10",
  },
  {
    situation: "Un commerçant note la couleur de chacun des 80 pagnes de son stock.",
    population: "les 80 pagnes du stock",
    caractere: "la couleur",
    nature: "qualitatif",
    modalites: "les couleurs rencontrées",
  },
  {
    situation: "On pèse chacune des 35 mangues d'un panier.",
    population: "les 35 mangues du panier",
    caractere: "la masse",
    nature: "quantitatif",
    modalites: "les masses mesurées",
  },
];

const ENQUETE_VIDE: Enquete = {
  situation: "",
  population: "",
  caractere: "",
  nature: "qualitatif",
  modalites: "",
};

export function VocabulaireStatistique() {
  const [rang, setRang] = useState(0);
  const [nature, setNature] = useState<"quantitatif" | "qualitatif" | "">("");
  const [montre, setMontre] = useState(false);

  const e = ENQUETES[rang] ?? ENQUETE_VIDE;
  const correct = nature === e.nature;

  return (
    <div className="space-y-3">
      <p className="rounded-lg border border-border bg-secondary/40 p-4 text-sm text-foreground">
        {e.situation}
      </p>

      <p className="text-sm text-muted-foreground">
        Le caractère observé est-il quantitatif ou qualitatif ?
      </p>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setNature("quantitatif")}
          className={nature === "quantitatif" ? BTN_ON : BTN}
        >
          quantitatif
        </button>
        <button
          type="button"
          onClick={() => setNature("qualitatif")}
          className={nature === "qualitatif" ? BTN_ON : BTN}
        >
          qualitatif
        </button>
        <button
          type="button"
          disabled={nature === ""}
          onClick={() => setMontre(true)}
          className={BTN}
        >
          Vérifier
        </button>
      </div>

      {montre ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            Le caractère est {e.nature}, parce que ses modalités sont{" "}
            {e.nature === "quantitatif"
              ? "des nombres qu'on peut compter ou mesurer"
              : "des mots et non des nombres"}
            .
          </Verdict>
          <div className="grid gap-2 sm:grid-cols-3">
            <Stat label="population" value={e.population} />
            <Stat label="caractère" value={e.caractere} />
            <Stat label="modalités" value={e.modalites} />
          </div>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % ENQUETES.length);
              setNature("");
              setMontre(false);
            }}
            className={BTN}
          >
            Enquête suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

const RELEVES: ReadonlyArray<number> = [
  7, 5, 8, 7, 6, 9, 5, 7, 8, 6, 7, 10, 6, 5, 7, 8, 9, 6, 7, 8,
];
const NOTES = [5, 6, 7, 8, 9, 10] as const;

export function TableauEffectifs() {
  const [comptes, setComptes] = useState<Record<number, number>>({});
  const [verifie, setVerifie] = useState(false);

  const vrais: Record<number, number> = {};
  NOTES.forEach((n) => {
    vrais[n] = RELEVES.filter((r) => r === n).length;
  });
  const total = Object.values(comptes).reduce((s, v) => s + v, 0);
  const juste = NOTES.every((n) => (comptes[n] ?? 0) === vrais[n]);

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-3">
        <p className="mb-1 text-xs font-semibold text-foreground">Les 20 notes relevées</p>
        <p className="font-mono text-sm text-foreground">{RELEVES.join("  ")}</p>
      </div>

      <p className="text-sm text-muted-foreground">
        Compte chaque note, puis vérifie que la somme tombe sur 20.
      </p>

      <div className="space-y-2">
        {NOTES.map((n) => (
          <div key={n} className="flex items-center gap-3">
            <span className="w-16 text-sm font-semibold text-foreground">note {n}</span>
            <button
              type="button"
              disabled={verifie}
              onClick={() => setComptes((c) => ({ ...c, [n]: Math.max((c[n] ?? 0) - 1, 0) }))}
              className={BTN}
            >
              −
            </button>
            <span className="w-8 text-center font-mono text-sm text-foreground">
              {comptes[n] ?? 0}
            </span>
            <button
              type="button"
              disabled={verifie}
              onClick={() => setComptes((c) => ({ ...c, [n]: (c[n] ?? 0) + 1 }))}
              className={BTN}
            >
              +
            </button>
            {verifie ? (
              <span
                className={
                  (comptes[n] ?? 0) === vrais[n]
                    ? "text-xs text-emerald-600"
                    : "text-xs text-rose-600"
                }
              >
                {(comptes[n] ?? 0) === vrais[n] ? "juste" : `c'est ${vrais[n]}`}
              </span>
            ) : null}
          </div>
        ))}
      </div>

      <Stat label="somme des effectifs" value={`${total} / 20`} />

      {!verifie ? (
        <button
          type="button"
          disabled={total !== RELEVES.length}
          onClick={() => setVerifie(true)}
          className={BTN}
        >
          {total === RELEVES.length
            ? "Vérifier le dépouillement"
            : "La somme doit d'abord tomber sur 20"}
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone={juste ? "ok" : "bad"}>
            {juste
              ? "Dépouillement exact. La note la plus fréquente est 7, avec 6 élèves."
              : "La somme tombait bien sur 20, mais la répartition est fausse : un relevé a été compté dans la mauvaise case."}
          </Verdict>
          <Verdict tone="warn">
            Le contrôle de la somme attrape les oublis, pas les erreurs de case. Utilise des bâtons
            de comptage groupés par cinq, c'est la méthode la moins risquée.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setComptes({});
              setVerifie(false);
            }}
            className={BTN}
          >
            Recommencer
          </button>
        </div>
      )}
    </div>
  );
}

const MODALITES = ["à pied", "moto-taxi", "bus", "voiture"] as const;

export function FrequencesStatistiques() {
  const [effectifs, setEffectifs] = useState<ReadonlyArray<number>>([22, 15, 9, 4]);

  const total = effectifs.reduce((s, v) => s + v, 0);
  const frequences = effectifs.map((e) => (total === 0 ? 0 : e / total));
  const sommeFrequences = frequences.reduce((s, v) => s + v, 0);

  function regler(i: number, v: number) {
    setEffectifs((e) => e.map((x, j) => (j === i ? v : x)));
  }

  return (
    <div className="space-y-3">
      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-sm">
          <thead>
            <tr className="border-b border-border">
              <th className="px-2 py-2 text-left text-xs text-muted-foreground">modalité</th>
              {MODALITES.map((m) => (
                <th key={m} className="px-2 py-2 text-xs font-semibold text-foreground">
                  {m}
                </th>
              ))}
              <th className="px-2 py-2 text-xs text-muted-foreground">total</th>
            </tr>
          </thead>
          <tbody>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">effectif</td>
              {effectifs.map((e, i) => (
                <td key={i} className="px-2 py-2 text-foreground">
                  {e}
                </td>
              ))}
              <td className="px-2 py-2 font-semibold text-foreground">{total}</td>
            </tr>
            <tr className="border-b border-border">
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">fréquence</td>
              {frequences.map((f, i) => (
                <td key={i} className="px-2 py-2 text-xs text-foreground">
                  {fr(f, 3)}
                </td>
              ))}
              <td className="px-2 py-2 text-xs font-semibold text-primary">
                {fr(sommeFrequences, 3)}
              </td>
            </tr>
            <tr>
              <td className="px-2 py-2 text-left text-xs text-muted-foreground">en pourcentage</td>
              {frequences.map((f, i) => (
                <td key={i} className="px-2 py-2 text-xs text-foreground">
                  {fr(f * 100, 1)} %
                </td>
              ))}
              <td className="px-2 py-2 text-xs font-semibold text-primary">
                {fr(sommeFrequences * 100, 1)} %
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      {MODALITES.map((m, i) => (
        <Ctrl
          key={m}
          label={`effectif de "${m}"`}
          value={effectifs[i] ?? 0}
          min={0}
          max={60}
          step={1}
          onChange={(v) => regler(i, v)}
        />
      ))}

      <Verdict tone={Math.abs(sommeFrequences - 1) < 0.0005 ? "ok" : "warn"}>
        La somme des fréquences vaut {fr(sommeFrequences, 3)}. Elle doit toujours tomber sur 1,
        c'est-à-dire 100 %. C'est ton contrôle : si tu ne tombes pas sur 1, cherche ton erreur.
      </Verdict>

      <Verdict tone="warn">
        L'effectif seul ne permet pas de comparer deux groupes de tailles différentes. Dix élèves
        absents sur 20, ce n'est pas la même chose que dix sur 200. La fréquence règle ce problème.
      </Verdict>
    </div>
  );
}
