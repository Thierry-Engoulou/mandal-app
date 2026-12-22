import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 4eme : calcul litteral, equations et inequations. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */

type Developpement = {
  expression: string;
  etapes: ReadonlyArray<string>;
  piege: string;
};

const DEVELOPPEMENTS: ReadonlyArray<Developpement> = [
  {
    expression: "3(2x − 5) − 2(x − 4)",
    etapes: ["3(2x − 5) = 6x − 15", "−2(x − 4) = −2x + 8", "6x − 15 − 2x + 8", "4x − 7"],
    piege: "Le −2 multiplie aussi le −4, et moins par moins donne plus : le terme est +8, pas −8.",
  },
  {
    expression: "5 − (2x − 3)",
    etapes: ["le signe moins change tous les signes intérieurs", "5 − 2x + 3", "8 − 2x"],
    piege: "Devant une parenthèse précédée d'un moins, tous les signes intérieurs changent.",
  },
  {
    expression: "(x + 3)(2x − 1)",
    etapes: ["x × 2x = 2x²", "x × (−1) = −x", "3 × 2x = 6x", "3 × (−1) = −3", "2x² + 5x − 3"],
    piege: "Quatre produits, toujours. En oublier un est l'erreur la plus fréquente.",
  },
  {
    expression: "4x(3 − x) + 2(x² − 6x)",
    etapes: ["4x(3 − x) = 12x − 4x²", "2(x² − 6x) = 2x² − 12x", "12x − 4x² + 2x² − 12x", "−2x²"],
    piege: "Les termes en x se compensent entièrement : il ne reste que le terme en x carré.",
  },
];

const DEVELOPPEMENT_VIDE: Developpement = { expression: "", etapes: [], piege: "" };

export function DevelopperDistributivite() {
  const [rang, setRang] = useState(0);
  const [etape, setEtape] = useState(0);

  const d = DEVELOPPEMENTS[rang] ?? DEVELOPPEMENT_VIDE;
  const fini = etape >= d.etapes.length;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <span className="font-mono text-xl font-bold text-foreground">{d.expression}</span>
      </div>

      <div className="space-y-1 rounded-lg border border-border p-3 font-mono text-sm">
        {d.etapes.slice(0, etape).map((e, i) => (
          <div
            key={i}
            className={i === d.etapes.length - 1 ? "font-bold text-primary" : "text-foreground"}
          >
            {e}
          </div>
        ))}
        {etape === 0 ? (
          <p className="text-muted-foreground">Clique pour dérouler le calcul.</p>
        ) : null}
      </div>

      <div className="flex gap-2">
        <button
          type="button"
          disabled={fini}
          onClick={() => setEtape((e) => e + 1)}
          className={BTN}
        >
          Étape suivante
        </button>
        <button type="button" onClick={() => setEtape(0)} className={BTN}>
          Recommencer
        </button>
      </div>

      {fini ? (
        <div className="space-y-2">
          <Verdict tone="warn">{d.piege}</Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % DEVELOPPEMENTS.length);
              setEtape(0);
            }}
            className={BTN}
          >
            Expression suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

export function IdentitesRemarquablesAires() {
  const [a, setA] = useState(5);
  const [b, setB] = useState(3);
  const [montre, setMontre] = useState(false);
  const [faute, setFaute] = useState(false);

  const u = 16;
  const total = (a + b) ** 2;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 320 230" width="100%" height="230" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(30,20)">
          <rect
            x="0"
            y="0"
            width={a * u}
            height={a * u}
            fill="#bfdbfe"
            stroke="#1e3a8a"
            strokeWidth="1.4"
          />
          <rect
            x={a * u}
            y="0"
            width={b * u}
            height={a * u}
            fill="#fde68a"
            stroke="#92400e"
            strokeWidth="1.4"
          />
          <rect
            x="0"
            y={a * u}
            width={a * u}
            height={b * u}
            fill="#fde68a"
            stroke="#92400e"
            strokeWidth="1.4"
          />
          <rect
            x={a * u}
            y={a * u}
            width={b * u}
            height={b * u}
            fill="#bbf7d0"
            stroke="#14532d"
            strokeWidth="1.4"
          />
          {montre ? (
            <g>
              <text
                x={(a * u) / 2}
                y={(a * u) / 2 + 5}
                textAnchor="middle"
                fontSize="13"
                fontWeight="700"
                fill="#1e3a8a"
              >
                a² = {a * a}
              </text>
              <text
                x={a * u + (b * u) / 2}
                y={(a * u) / 2 + 5}
                textAnchor="middle"
                fontSize="11"
                fontWeight="700"
                fill="#92400e"
              >
                ab
              </text>
              <text
                x={(a * u) / 2}
                y={a * u + (b * u) / 2 + 5}
                textAnchor="middle"
                fontSize="11"
                fontWeight="700"
                fill="#92400e"
              >
                ab
              </text>
              <text
                x={a * u + (b * u) / 2}
                y={a * u + (b * u) / 2 + 5}
                textAnchor="middle"
                fontSize="11"
                fontWeight="700"
                fill="#14532d"
              >
                b²
              </text>
            </g>
          ) : null}
          <text
            x={(a * u + b * u) / 2}
            y={a * u + b * u + 18}
            textAnchor="middle"
            fontSize="11"
            fill="#334155"
          >
            côté a + b = {a + b}
          </text>
        </g>
      </svg>

      <Ctrl label="valeur de a" value={a} min={1} max={8} step={1} onChange={setA} />
      <Ctrl label="valeur de b" value={b} min={1} max={6} step={1} onChange={setB} />

      <button type="button" onClick={() => setMontre((m) => !m)} className={BTN}>
        {montre ? "Cacher le découpage" : "Découper le carré"}
      </button>

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="a carré" value={String(a * a)} />
        <Stat label="2ab" value={String(2 * a * b)} />
        <Stat label="b carré" value={String(b * b)} />
      </div>

      <Verdict tone="ok">
        Le grand carré de côté {a + b} a pour aire {total}. Il se découpe en un carré {a * a}, un
        carré {b * b}, et deux rectangles de {a * b} chacun. Total : {a * a} + {2 * a * b} + {b * b}{" "}
        = {total}. C'est exactement l'identité du carré d'une somme.
      </Verdict>

      <button type="button" onClick={() => setFaute((f) => !f)} className={BTN}>
        {faute ? "Cacher" : "Et si j'écrivais a² + b² ?"}
      </button>

      {faute ? (
        <Verdict tone="bad">
          On obtiendrait {a * a} + {b * b} = {a * a + b * b}, alors que le vrai total vaut {total}.
          Il manquerait les deux rectangles jaunes, soit {2 * a * b}. C'est exactement ce que
          représente le double produit.
        </Verdict>
      ) : null}
    </div>
  );
}

type Factorisation = {
  expression: string;
  methode: "facteur" | "identite";
  resultat: string;
  mot: string;
};

const FACTORISATIONS: ReadonlyArray<Factorisation> = [
  {
    expression: "6x² + 9x",
    methode: "facteur",
    resultat: "3x(2x + 3)",
    mot: "Le facteur commun est 3x : il est présent dans les deux termes.",
  },
  {
    expression: "25x² − 16",
    methode: "identite",
    resultat: "(5x + 4)(5x − 4)",
    mot: "Différence de deux carrés, avec (5x)² et 4².",
  },
  {
    expression: "4x² + 12x + 9",
    methode: "identite",
    resultat: "(2x + 3)²",
    mot: "Carré d'une somme : le double produit 2 × 2x × 3 vaut bien 12x.",
  },
  {
    expression: "(x + 1)(x − 3) + (x + 1)(2x)",
    methode: "facteur",
    resultat: "(x + 1)(3x − 3)",
    mot: "Le facteur commun est la parenthèse (x + 1) tout entière.",
  },
  {
    expression: "x² − 10x + 25",
    methode: "identite",
    resultat: "(x − 5)²",
    mot: "Carré d'une différence : le double produit 2 × x × 5 vaut 10x.",
  },
  {
    expression: "14x³ − 21x²",
    methode: "facteur",
    resultat: "7x²(2x − 3)",
    mot: "On prend le plus grand facteur commun possible, ici 7x².",
  },
];

const FACTORISATION_VIDE: Factorisation = {
  expression: "",
  methode: "facteur",
  resultat: "",
  mot: "",
};

export function FactoriserMethode() {
  const [rang, setRang] = useState(0);
  const [methode, setMethode] = useState<"facteur" | "identite" | "">("");
  const [montre, setMontre] = useState(false);

  const f = FACTORISATIONS[rang] ?? FACTORISATION_VIDE;
  const correct = methode === f.methode;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <span className="font-mono text-xl font-bold text-foreground">{f.expression}</span>
        {montre ? <div className="mt-2 font-mono text-lg text-primary">= {f.resultat}</div> : null}
      </div>

      <p className="text-sm text-muted-foreground">Quelle méthode s'applique ?</p>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setMethode("facteur")}
          className={methode === "facteur" ? BTN_ON : BTN}
        >
          facteur commun
        </button>
        <button
          type="button"
          onClick={() => setMethode("identite")}
          className={methode === "identite" ? BTN_ON : BTN}
        >
          identité remarquable
        </button>
      </div>

      {methode !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {f.methode === "facteur" ? "Facteur commun. " : "Identité remarquable. "}
            {f.mot}
          </Verdict>
          <button type="button" onClick={() => setMontre(true)} className={BTN}>
            Voir la factorisation
          </button>
          {montre ? (
            <Verdict tone="warn">
              Vérifie toujours en redéveloppant : tu dois retomber exactement sur {f.expression}.
            </Verdict>
          ) : null}
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % FACTORISATIONS.length);
              setMethode("");
              setMontre(false);
            }}
            className={BTN}
          >
            Expression suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

type Geste = "ajouter" | "soustraire" | "multiplier" | "diviser";

export function EquationPremierDegre4() {
  const [gauche, setGauche] = useState({ a: 5, b: -10 });
  const [droite, setDroite] = useState({ a: 3, b: 4 });
  const [valeur, setValeur] = useState(3);
  const [journal, setJournal] = useState<ReadonlyArray<string>>([]);

  const resolu = gauche.a === 1 && gauche.b === 0 && droite.a === 0;
  const impossible = gauche.a === 0 && droite.a === 0 && gauche.b !== droite.b;

  function appliquer(geste: Geste) {
    const v = valeur;
    if (v === 0 && (geste === "multiplier" || geste === "diviser")) return;
    if (geste === "ajouter") {
      setGauche((g) => ({ ...g, b: g.b + v }));
      setDroite((d) => ({ ...d, b: d.b + v }));
      setJournal((j) => [...j, `on ajoute ${v} des deux côtés`]);
    } else if (geste === "soustraire") {
      setGauche((g) => ({ ...g, a: g.a - v }));
      setDroite((d) => ({ ...d, a: d.a - v }));
      setJournal((j) => [...j, `on retire ${v}x des deux côtés`]);
    } else if (geste === "multiplier") {
      setGauche((g) => ({ a: g.a * v, b: g.b * v }));
      setDroite((d) => ({ a: d.a * v, b: d.b * v }));
      setJournal((j) => [...j, `on multiplie les deux côtés par ${v}`]);
    } else {
      setGauche((g) => ({ a: g.a / v, b: g.b / v }));
      setDroite((d) => ({ a: d.a / v, b: d.b / v }));
      setJournal((j) => [...j, `on divise les deux côtés par ${v}`]);
    }
  }

  function membre(m: { a: number; b: number }): string {
    if (m.a === 0 && m.b === 0) return "0";
    const t = m.a === 0 ? "" : m.a === 1 ? "x" : m.a === -1 ? "−x" : `${fr(m.a)}x`;
    if (m.b === 0) return t;
    if (t === "") return fr(m.b);
    return `${t} ${m.b > 0 ? "+" : "−"} ${fr(Math.abs(m.b))}`;
  }

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-5 text-center">
        <span className="font-mono text-2xl font-bold text-foreground">
          {membre(gauche)} = {membre(droite)}
        </span>
      </div>

      <Ctrl
        label="valeur à utiliser"
        value={valeur}
        min={-12}
        max={12}
        step={1}
        onChange={setValeur}
      />

      <div className="flex flex-wrap gap-2">
        <button type="button" onClick={() => appliquer("ajouter")} className={BTN}>
          ajouter {valeur}
        </button>
        <button type="button" onClick={() => appliquer("soustraire")} className={BTN}>
          retirer {valeur}x
        </button>
        <button
          type="button"
          disabled={valeur === 0}
          onClick={() => appliquer("multiplier")}
          className={BTN}
        >
          multiplier par {valeur}
        </button>
        <button
          type="button"
          disabled={valeur === 0}
          onClick={() => appliquer("diviser")}
          className={BTN}
        >
          diviser par {valeur}
        </button>
        <button
          type="button"
          onClick={() => {
            setGauche({ a: 5, b: -10 });
            setDroite({ a: 3, b: 4 });
            setJournal([]);
          }}
          className={BTN}
        >
          Recommencer
        </button>
      </div>

      {journal.length > 0 ? (
        <div className="rounded-lg border border-border p-2 text-xs text-muted-foreground">
          {journal.map((l, i) => (
            <div key={i}>{l}</div>
          ))}
        </div>
      ) : null}

      <Verdict tone={resolu ? "ok" : impossible ? "bad" : "warn"}>
        {resolu
          ? `L'inconnue est isolée : x = ${fr(droite.b)}. Vérifie en remplaçant dans l'équation de départ, 5x − 10 = 3x + 4.`
          : impossible
            ? "Les deux membres ne contiennent plus d'inconnue et diffèrent : l'équation n'a aucune solution."
            : "Tant que tu fais la même chose des deux côtés, l'égalité tient. Vise à n'avoir qu'un x à gauche et qu'un nombre à droite."}
      </Verdict>
    </div>
  );
}

export function InequationSensInverse() {
  const [coefficient, setCoefficient] = useState(-3);
  const [second, setSecond] = useState(-6);

  const solution = second / coefficient;
  const inverse = coefficient < 0;
  const sens = inverse ? "≥" : "≤";

  const px = (v: number) => 30 + ((v + 10) / 20) * 320;

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <div className="font-mono text-xl font-bold text-foreground">
          {coefficient}x ≤ {second}
        </div>
        <div className="mt-2 font-mono text-lg text-primary">
          x {sens} {fr(solution)}
        </div>
      </div>

      <svg viewBox="0 0 380 90" width="100%" height="90" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1="50" x2="370" y2="50" stroke="#334155" strokeWidth="1.8" />
        {Array.from({ length: 11 }, (_, i) => -10 + i * 2).map((c) => (
          <g key={c}>
            <line x1={px(c)} y1="45" x2={px(c)} y2="55" stroke="#334155" strokeWidth="1" />
            <text x={px(c)} y="70" textAnchor="middle" fontSize="9" fill="#475569">
              {c}
            </text>
          </g>
        ))}
        {inverse ? (
          <rect
            x={px(solution)}
            y="36"
            width={370 - px(solution)}
            height="14"
            fill="#86efac"
            opacity="0.75"
          />
        ) : (
          <rect x="20" y="36" width={px(solution) - 20} height="14" fill="#86efac" opacity="0.75" />
        )}
        <circle cx={px(solution)} cy="50" r="5" fill="#15803d" />
        <text
          x={px(solution)}
          y="28"
          textAnchor="middle"
          fontSize="10"
          fontWeight="700"
          fill="#14532d"
        >
          {fr(solution)}
        </text>
      </svg>

      <Ctrl
        label="coefficient de x"
        value={coefficient}
        min={-8}
        max={8}
        step={1}
        onChange={(v) => setCoefficient(v === 0 ? 1 : v)}
      />
      <Ctrl label="second membre" value={second} min={-20} max={20} step={1} onChange={setSecond} />

      <Verdict tone={inverse ? "warn" : "ok"}>
        {inverse
          ? `Le coefficient ${coefficient} est négatif, donc la division inverse le sens : le ≤ devient ≥. La zone verte bascule de l'autre côté.`
          : `Le coefficient ${coefficient} est positif, donc le sens est conservé.`}
      </Verdict>

      <Verdict tone="bad">
        Fais varier le coefficient de positif à négatif en passant par zéro, et regarde la zone
        solution basculer d'un coup. C'est exactement l'erreur que l'on commet en oubliant
        d'inverser.
      </Verdict>
    </div>
  );
}

type Enonce = {
  texte: string;
  inconnue: string;
  bonne: string;
  pieges: ReadonlyArray<string>;
  solution: string;
};

const ENONCES: ReadonlyArray<Enonce> = [
  {
    texte:
      "Un vendeur de Bafoussam achète un carton de savons 12 000 F. Il veut gagner au moins 3 000 F en revendant les 40 savons. À quel prix minimum vendre chaque savon ?",
    inconnue: "Soit x le prix de vente d'un savon, en francs CFA.",
    bonne: "40x − 12000 ≥ 3000",
    pieges: ["40x + 12000 ≥ 3000", "40x − 12000 ≤ 3000", "x − 12000 ≥ 3000"],
    solution: "40x ≥ 15 000, donc x ≥ 375. Il doit vendre chaque savon au moins 375 F.",
  },
  {
    texte:
      "Un taxi facture 500 F de prise en charge, puis 150 F par kilomètre. Un client dispose de 3 000 F. Quelle distance au plus peut-il parcourir ?",
    inconnue: "Soit x le nombre de kilomètres parcourus.",
    bonne: "150x + 500 ≤ 3000",
    pieges: ["150x + 500 ≥ 3000", "500x + 150 ≤ 3000", "150x − 500 ≤ 3000"],
    solution:
      "150x ≤ 2 500, donc x ≤ 16,67. Comme la distance se compte en kilomètres entiers facturés, il peut aller jusqu'à 16 km.",
  },
  {
    texte:
      "Une classe organise une fête. La salle coûte 25 000 F, et chaque élève apporte 1 500 F. Combien faut-il d'élèves au minimum pour couvrir la salle ?",
    inconnue: "Soit x le nombre d'élèves participants.",
    bonne: "1500x ≥ 25000",
    pieges: ["1500x ≤ 25000", "1500 + x ≥ 25000", "25000x ≥ 1500"],
    solution: "x ≥ 16,67. Comme un nombre d'élèves est entier, il en faut au moins 17.",
  },
];

const ENONCE_VIDE: Enonce = { texte: "", inconnue: "", bonne: "", pieges: [], solution: "" };

export function MiseEnInequation() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState("");

  const e = ENONCES[rang] ?? ENONCE_VIDE;
  const correct = choix === e.bonne;
  const propositions = [e.bonne, ...e.pieges];

  return (
    <div className="space-y-3">
      <p className="rounded-lg border border-border bg-secondary/40 p-4 text-sm text-foreground">
        {e.texte}
      </p>

      <p className="text-sm font-semibold text-foreground">{e.inconnue}</p>

      <div className="space-y-2">
        {propositions.map((p) => (
          <button
            key={p}
            type="button"
            onClick={() => setChoix(p)}
            className={
              choix === p
                ? "w-full rounded-lg bg-primary px-3 py-2 text-left font-mono text-sm font-semibold text-primary-foreground"
                : "w-full rounded-lg border border-border px-3 py-2 text-left font-mono text-sm text-foreground"
            }
          >
            {p}
          </button>
        ))}
      </div>

      {choix !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct
              ? `Bonne traduction. ${e.solution}`
              : `Non. La bonne traduction est ${e.bonne}. ${e.solution}`}
          </Verdict>
          <Verdict tone="warn">
            Repère les mots qui imposent le sens. « Au moins » donne un supérieur ou égal, « au plus
            » un inférieur ou égal, « dépasse » un supérieur strict.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % ENONCES.length);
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
