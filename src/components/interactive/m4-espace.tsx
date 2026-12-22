import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 4eme : espace, pyramide et cone de revolution. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

const PI = 3.14;

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

const SOMMETS: Record<string, readonly [number, number]> = {
  A: [80, 185],
  B: [215, 185],
  C: [280, 140],
  D: [145, 140],
  E: [80, 70],
  F: [215, 70],
  G: [280, 25],
  H: [145, 25],
};

function Cube({
  aretes = [],
  faces = [],
}: {
  aretes?: ReadonlyArray<readonly [string, string, string]>;
  faces?: ReadonlyArray<readonly [string, string]>;
}) {
  const traits: ReadonlyArray<readonly [string, string]> = [
    ["A", "B"],
    ["B", "C"],
    ["C", "D"],
    ["D", "A"],
    ["E", "F"],
    ["F", "G"],
    ["G", "H"],
    ["H", "E"],
    ["A", "E"],
    ["B", "F"],
    ["C", "G"],
    ["D", "H"],
  ];
  const nomsFaces: Record<string, ReadonlyArray<string>> = {
    ABCD: ["A", "B", "C", "D"],
    EFGH: ["E", "F", "G", "H"],
    ABFE: ["A", "B", "F", "E"],
    BCGF: ["B", "C", "G", "F"],
    CDHG: ["C", "D", "H", "G"],
    ADHE: ["A", "D", "H", "E"],
  };

  return (
    <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
      {faces.map(([nom, teinte]) => {
        const s = nomsFaces[nom] ?? [];
        return (
          <polygon
            key={nom}
            points={s.map((k) => (SOMMETS[k] ?? [0, 0]).join(",")).join(" ")}
            fill={teinte}
            fillOpacity="0.45"
            stroke={teinte}
            strokeWidth="1.6"
          />
        );
      })}
      {traits.map(([p, q]) => {
        const a = SOMMETS[p] ?? [0, 0];
        const b = SOMMETS[q] ?? [0, 0];
        const mis = aretes.find((t) => (t[0] === p && t[1] === q) || (t[0] === q && t[1] === p));
        return (
          <line
            key={`${p}${q}`}
            x1={a[0]}
            y1={a[1]}
            x2={b[0]}
            y2={b[1]}
            stroke={mis ? mis[2] : "#94a3b8"}
            strokeWidth={mis ? 3 : 1.4}
          />
        );
      })}
      {Object.keys(SOMMETS).map((k) => {
        const p = SOMMETS[k] ?? [0, 0];
        return (
          <g key={k}>
            <circle cx={p[0]} cy={p[1]} r="3.5" fill="#0f172a" />
            <text x={p[0] - 12} y={p[1] + 4} fontSize="11" fontWeight="700" fill="#0f172a">
              {k}
            </text>
          </g>
        );
      })}
    </svg>
  );
}

/* ------------------------------------------------------------------ */

type PaireDroites = { a: string; b: string; position: string; mot: string };

const PAIRES: ReadonlyArray<PaireDroites> = [
  {
    a: "AB",
    b: "CD",
    position: "parallèles",
    mot: "Les deux arêtes sont dans la face du bas et ne se rencontrent jamais : elles sont coplanaires et parallèles.",
  },
  {
    a: "AB",
    b: "AD",
    position: "sécantes",
    mot: "Elles se coupent au sommet A, donc elles sont coplanaires et sécantes.",
  },
  {
    a: "AB",
    b: "CG",
    position: "non coplanaires",
    mot: "Elles ne se coupent pas et ne sont pas parallèles : aucun plan ne les contient toutes les deux.",
  },
  {
    a: "AE",
    b: "BC",
    position: "non coplanaires",
    mot: "L'une est verticale, l'autre horizontale, et elles ne se rencontrent pas. Aucun plan ne les contient ensemble.",
  },
  {
    a: "AE",
    b: "BF",
    position: "parallèles",
    mot: "Les deux arêtes verticales de la même face sont parallèles.",
  },
  {
    a: "AB",
    b: "EF",
    position: "parallèles",
    mot: "Les deux arêtes se correspondent entre la face du bas et celle du haut.",
  },
];

const PAIRE_VIDE: PaireDroites = { a: "", b: "", position: "", mot: "" };
const POSITIONS = ["parallèles", "sécantes", "non coplanaires"] as const;

export function DroitesEspacePave() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState("");

  const p = PAIRES[rang] ?? PAIRE_VIDE;
  const correct = choix === p.position;
  const a1 = p.a[0] ?? "A";
  const a2 = p.a[1] ?? "B";
  const b1 = p.b[0] ?? "C";
  const b2 = p.b[1] ?? "D";

  return (
    <div className="space-y-3">
      <Cube
        aretes={[
          [a1, a2, "#b91c1c"],
          [b1, b2, "#15803d"],
        ]}
      />

      <p className="text-sm font-semibold text-foreground">
        Position relative de ({p.a}) en rouge et ({p.b}) en vert ?
      </p>

      <div className="flex flex-wrap gap-2">
        {POSITIONS.map((q) => (
          <button
            key={q}
            type="button"
            onClick={() => setChoix(q)}
            className={choix === q ? BTN_ON : BTN}
          >
            {q}
          </button>
        ))}
      </div>

      {choix !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            Elles sont {p.position}. {p.mot}
          </Verdict>
          <Verdict tone="warn">
            Méthode sûre : si deux droites ne se coupent pas et ne sont pas parallèles, elles sont
            non coplanaires. Il n'y a pas d'autre possibilité dans l'espace.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % PAIRES.length);
              setChoix("");
            }}
            className={BTN}
          >
            Paire suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

type Cas = {
  titre: string;
  faces: ReadonlyArray<readonly [string, string]>;
  reponse: string;
  mot: string;
};

const CAS_PLANS: ReadonlyArray<Cas> = [
  {
    titre: "les plans (ABCD) et (ABFE)",
    faces: [
      ["ABCD", "#2563eb"],
      ["ABFE", "#15803d"],
    ],
    reponse: "sécants selon la droite (AB)",
    mot: "Deux plans qui se rencontrent le font selon une droite entière, jamais selon un point. Ici c'est leur arête commune.",
  },
  {
    titre: "les plans (ABCD) et (EFGH)",
    faces: [
      ["ABCD", "#2563eb"],
      ["EFGH", "#15803d"],
    ],
    reponse: "parallèles",
    mot: "Ce sont les deux faces opposées du pavé : elles n'ont aucun point commun.",
  },
  {
    titre: "les plans (BCGF) et (ADHE)",
    faces: [
      ["BCGF", "#2563eb"],
      ["ADHE", "#15803d"],
    ],
    reponse: "parallèles",
    mot: "Encore deux faces opposées, cette fois les faces latérales.",
  },
  {
    titre: "les plans (ABFE) et (BCGF)",
    faces: [
      ["ABFE", "#2563eb"],
      ["BCGF", "#15803d"],
    ],
    reponse: "sécants selon la droite (BF)",
    mot: "Deux faces voisines se coupent selon l'arête qu'elles partagent.",
  },
];

const CAS_VIDE: Cas = { titre: "", faces: [], reponse: "", mot: "" };

export function PositionsPlansEspace() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState<"paralleles" | "secants" | "">("");

  const c = CAS_PLANS[rang] ?? CAS_VIDE;
  const secants = c.reponse.startsWith("sécants");
  const correct = (choix === "secants") === secants && choix !== "";

  return (
    <div className="space-y-3">
      <Cube faces={c.faces} />

      <p className="text-sm font-semibold text-foreground">{c.titre}</p>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setChoix("paralleles")}
          className={choix === "paralleles" ? BTN_ON : BTN}
        >
          parallèles
        </button>
        <button
          type="button"
          onClick={() => setChoix("secants")}
          className={choix === "secants" ? BTN_ON : BTN}
        >
          sécants
        </button>
      </div>

      {choix !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            Ils sont {c.reponse}. {c.mot}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % CAS_PLANS.length);
              setChoix("");
            }}
            className={BTN}
          >
            Cas suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

export function PyramideDenombrement() {
  const [n, setN] = useState(6);
  const [compte, setCompte] = useState<"faces" | "aretes" | "sommets">("faces");

  const faces = n + 1;
  const aretes = 2 * n;
  const sommets = n + 1;
  const euler = sommets + faces - aretes;

  const base = Array.from({ length: n }, (_, i) => {
    const a = (-90 + (i * 360) / n) * (Math.PI / 180);
    return [160 + Math.cos(a) * 80, 160 + Math.sin(a) * 30] as const;
  });
  const sommet: readonly [number, number] = [160, 35];

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 320 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={base.map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`).join(" ")}
          fill="#dbeafe"
          fillOpacity="0.7"
          stroke={compte === "faces" ? "#b91c1c" : "#2563eb"}
          strokeWidth="2"
        />
        {base.map((p, i) => (
          <line
            key={i}
            x1={p[0]}
            y1={p[1]}
            x2={sommet[0]}
            y2={sommet[1]}
            stroke={compte === "aretes" ? "#b91c1c" : "#64748b"}
            strokeWidth={compte === "aretes" ? 2 : 1.2}
          />
        ))}
        {compte === "sommets"
          ? [...base, sommet].map((p, i) => (
              <circle key={i} cx={p[0]} cy={p[1]} r="4.5" fill="#b91c1c" />
            ))
          : null}
        <circle cx={sommet[0]} cy={sommet[1]} r="3.5" fill="#0f172a" />
        <text x={sommet[0] - 4} y={sommet[1] - 9} fontSize="11" fontWeight="700" fill="#0f172a">
          S
        </text>
      </svg>

      <Ctrl
        label="nombre de côtés de la base"
        value={n}
        min={3}
        max={10}
        step={1}
        onChange={setN}
      />

      <Choice<"faces" | "aretes" | "sommets">
        label="Ce qu'on compte"
        value={compte}
        onChange={setCompte}
        options={[
          { value: "faces", label: "faces" },
          { value: "aretes", label: "arêtes" },
          { value: "sommets", label: "sommets" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="faces" value={String(faces)} />
        <Stat label="arêtes" value={String(aretes)} />
        <Stat label="sommets" value={String(sommets)} />
      </div>

      <Verdict tone="ok">
        {compte === "faces"
          ? `n + 1 = ${faces} faces : ${n} triangles latéraux, plus la base.`
          : compte === "aretes"
            ? `2n = ${aretes} arêtes : ${n} à la base et ${n} latérales.`
            : `n + 1 = ${sommets} sommets : ${n} à la base, plus le sommet de la pyramide.`}
      </Verdict>

      <Verdict tone={euler === 2 ? "warn" : "bad"}>
        Contrôle d'Euler : sommets plus faces moins arêtes = {sommets} + {faces} − {aretes} ={" "}
        {euler}. Il doit toujours valoir 2 pour un solide convexe.
      </Verdict>
    </div>
  );
}

export function VolumePyramideTiers() {
  const [aireBase, setAireBase] = useState(36);
  const [h, setH] = useState(8);
  const [versees, setVersees] = useState(0);

  const volumePrisme = aireBase * h;
  const volumePyramide = volumePrisme / 3;
  const remplissage = Math.min(versees / 3, 1);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 340 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(40,20)">
          <polygon
            points="0,160 90,160 60,35 30,35"
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="1.6"
          />
          <text x="45" y="178" textAnchor="middle" fontSize="10" fill="#1e3a8a">
            la pyramide
          </text>
        </g>
        <g transform="translate(180,20)">
          <rect
            x="0"
            y="35"
            width="90"
            height="125"
            fill="#f1f5f9"
            stroke="#334155"
            strokeWidth="1.6"
          />
          <rect
            x="0"
            y={160 - 125 * remplissage}
            width="90"
            height={125 * remplissage}
            fill="#86efac"
            opacity="0.8"
          />
          <text x="45" y="178" textAnchor="middle" fontSize="10" fill="#14532d">
            le prisme
          </text>
          <text x="45" y={155} textAnchor="middle" fontSize="10" fontWeight="700" fill="#14532d">
            {versees} / 3
          </text>
        </g>
      </svg>

      <Ctrl
        label="aire de la base (cm²)"
        value={aireBase}
        min={4}
        max={100}
        step={2}
        onChange={(v) => {
          setAireBase(v);
          setVersees(0);
        }}
      />
      <Ctrl
        label="hauteur (cm)"
        value={h}
        min={2}
        max={16}
        step={1}
        onChange={(v) => {
          setH(v);
          setVersees(0);
        }}
      />

      <div className="flex gap-2">
        <button
          type="button"
          disabled={versees >= 3}
          onClick={() => setVersees((v) => v + 1)}
          className={BTN}
        >
          Verser une pyramide
        </button>
        <button type="button" onClick={() => setVersees(0)} className={BTN}>
          Vider
        </button>
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="volume de la pyramide" value={`${fr(volumePyramide)} cm³`} />
        <Stat label="volume du prisme" value={`${volumePrisme} cm³`} />
      </div>

      <Verdict tone={versees === 3 ? "ok" : "warn"}>
        {versees === 3
          ? `Trois pyramides remplissent exactement le prisme de même base et de même hauteur. D'où le tiers dans la formule : ${aireBase} × ${h} ÷ 3 = ${fr(volumePyramide)} cm³.`
          : "Verse les trois pyramides et regarde le prisme se remplir. C'est la raison du tiers, et elle ne s'apprend pas par cœur."}
      </Verdict>
    </div>
  );
}

export function PatronPyramideCarree() {
  const [cote, setCote] = useState(6);
  const [hauteur, setHauteur] = useState(8);
  const [plie, setPlie] = useState(false);

  const demi = cote / 2;
  const apotheme = Math.sqrt(hauteur * hauteur + demi * demi);
  const aireBase = cote * cote;
  const aireLat = (4 * cote * apotheme) / 2;
  const ech = 11;
  const c = cote * ech;
  const a = apotheme * ech;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 340 230" width="100%" height="230" xmlns="http://www.w3.org/2000/svg">
        {!plie ? (
          <g transform={`translate(${170 - c / 2},${115 - c / 2})`}>
            <rect
              x="0"
              y="0"
              width={c}
              height={c}
              fill="#bbf7d0"
              stroke="#14532d"
              strokeWidth="1.5"
            />
            <polygon
              points={`0,0 ${c},0 ${c / 2},${-a}`}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.4"
            />
            <polygon
              points={`0,${c} ${c},${c} ${c / 2},${c + a}`}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.4"
            />
            <polygon
              points={`0,0 0,${c} ${-a},${c / 2}`}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.4"
            />
            <polygon
              points={`${c},0 ${c},${c} ${c + a},${c / 2}`}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.4"
            />
          </g>
        ) : (
          <g transform="translate(110,40)">
            <polygon
              points={`0,150 ${c},150 ${c + 35},120 35,120`}
              fill="#bbf7d0"
              stroke="#14532d"
              strokeWidth="1.5"
            />
            <polygon
              points={`0,150 ${c},150 ${c / 2 + 18},${150 - hauteur * ech}`}
              fill="#bfdbfe"
              fillOpacity="0.85"
              stroke="#1e3a8a"
              strokeWidth="1.4"
            />
            <polygon
              points={`${c},150 ${c + 35},120 ${c / 2 + 18},${150 - hauteur * ech}`}
              fill="#93c5fd"
              fillOpacity="0.85"
              stroke="#1e3a8a"
              strokeWidth="1.4"
            />
            <line
              x1={c / 2 + 18}
              y1={150 - hauteur * ech}
              x2={c / 2 + 18}
              y2="135"
              stroke="#b91c1c"
              strokeWidth="1.3"
              strokeDasharray="4 3"
            />
          </g>
        )}
      </svg>

      <Ctrl
        label="côté de la base (cm)"
        value={cote}
        min={2}
        max={10}
        step={1}
        onChange={setCote}
      />
      <Ctrl
        label="hauteur de la pyramide (cm)"
        value={hauteur}
        min={2}
        max={12}
        step={1}
        onChange={setHauteur}
      />

      <button type="button" onClick={() => setPlie((p) => !p)} className={BTN}>
        {plie ? "Déplier le patron" : "Plier le patron"}
      </button>

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="apothème" value={`${fr(apotheme)} cm`} />
        <Stat label="aire latérale" value={`${fr(aireLat)} cm²`} />
        <Stat label="aire totale" value={`${fr(aireLat + aireBase)} cm²`} />
      </div>

      <Verdict tone="ok">
        L'apothème se calcule par Pythagore, à partir de la hauteur {hauteur} et de la demi-arête{" "}
        {fr(demi)} : sa valeur est {fr(apotheme)} cm. C'est elle qu'il faut reporter comme hauteur
        de chacun des quatre triangles.
      </Verdict>

      <Verdict tone="warn">
        Ne confonds pas la hauteur de la pyramide et l'apothème. L'apothème est toujours la plus
        grande des deux, puisqu'elle en est l'hypoténuse. Sans ce calcul, le patron ne se referme
        pas.
      </Verdict>
    </div>
  );
}

export function ConeTroisLongueurs() {
  const [r, setR] = useState(6);
  const [h, setH] = useState(8);

  const g = Math.sqrt(r * r + h * h);
  const ech = 11;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 340 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(130,25)">
          <path
            d={`M 0 ${-h * ech + 160} L ${r * ech} 160 A ${r * ech} ${r * ech * 0.28} 0 0 1 ${-r * ech} 160 Z`}
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="1.8"
          />
          <ellipse
            cx="0"
            cy="160"
            rx={r * ech}
            ry={r * ech * 0.28}
            fill="#bfdbfe"
            stroke="#2563eb"
            strokeWidth="1.6"
          />
          <line
            x1="0"
            y1={160 - h * ech}
            x2="0"
            y2="160"
            stroke="#15803d"
            strokeWidth="1.8"
            strokeDasharray="4 3"
          />
          <line x1="0" y1="160" x2={r * ech} y2="160" stroke="#b91c1c" strokeWidth="1.8" />
          <line x1="0" y1={160 - h * ech} x2={r * ech} y2="160" stroke="#92400e" strokeWidth="2" />
          <rect
            x="0"
            y="148"
            width="12"
            height="12"
            fill="none"
            stroke="#15803d"
            strokeWidth="1.1"
          />
          <text x="6" y={160 - (h * ech) / 2} fontSize="10" fill="#14532d">
            h = {h}
          </text>
          <text x={(r * ech) / 2 - 6} y="176" fontSize="10" fill="#7f1d1d">
            r = {r}
          </text>
          <text x={(r * ech) / 2 + 14} y={160 - (h * ech) / 2} fontSize="10" fill="#92400e">
            g = {fr(g)}
          </text>
        </g>
      </svg>

      <Ctrl label="rayon r (cm)" value={r} min={1} max={10} step={1} onChange={setR} />
      <Ctrl label="hauteur h (cm)" value={h} min={1} max={12} step={1} onChange={setH} />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="rayon" value={String(r)} />
        <Stat label="hauteur" value={String(h)} />
        <Stat label="génératrice" value={fr(g)} />
      </div>

      <Verdict tone="ok">
        Les trois longueurs forment un triangle rectangle, d'où g² = r² + h² = {r * r} + {h * h} ={" "}
        {r * r + h * h}, et g = {fr(g)} cm.
      </Verdict>

      <Verdict tone="warn">
        La génératrice est l'hypoténuse, donc toujours la plus longue des trois. Si tu trouves une
        génératrice plus courte que la hauteur, tu as confondu deux grandeurs.
      </Verdict>
    </div>
  );
}

export function PatronConeSecteur() {
  const [r, setR] = useState(6);
  const [g, setG] = useState(10);
  const [enroule, setEnroule] = useState(0);

  const alpha = g === 0 ? 0 : 360 * (r / g);
  const arc = (alpha / 360) * 2 * PI * g;
  const perimetre = 2 * PI * r;
  const coherent = Math.abs(arc - perimetre) < 0.01;
  const rad = (alpha * Math.PI) / 180;
  const ouvert = 1 - enroule / 100;
  const radAffiche = rad * ouvert + 0.0001;
  const grand = radAffiche > Math.PI ? 1 : 0;
  const rp = 78;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 340 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(150,105)">
          <path
            d={`M 0 0 L ${rp} 0 A ${rp} ${rp} 0 ${grand} 0 ${Math.cos(radAffiche) * rp} ${-Math.sin(radAffiche) * rp} Z`}
            fill="#fde68a"
            stroke="#92400e"
            strokeWidth="1.8"
          />
          <circle cx="0" cy="0" r="3.5" fill="#0f172a" />
          <text x="6" y="-6" fontSize="10" fill="#0f172a">
            S
          </text>
          <text x={rp / 2} y="14" fontSize="10" fill="#92400e">
            g = {g}
          </text>
        </g>
        <ellipse
          cx="290"
          cy="175"
          rx={r * 4}
          ry={r * 1.3}
          fill="#bfdbfe"
          stroke="#2563eb"
          strokeWidth="1.5"
        />
        <text x="290" y="200" textAnchor="middle" fontSize="9" fill="#1e3a8a">
          disque de base
        </text>
        <text x="150" y="208" textAnchor="middle" fontSize="11" fontWeight="700" fill="#92400e">
          angle au centre : {fr(alpha, 1)} degrés
        </text>
      </svg>

      <Ctrl
        label="rayon de la base (cm)"
        value={r}
        min={1}
        max={9}
        step={1}
        onChange={(v) => setR(Math.min(v, g - 1))}
      />
      <Ctrl
        label="génératrice (cm)"
        value={g}
        min={2}
        max={14}
        step={1}
        onChange={(v) => setG(Math.max(v, r + 1))}
      />
      <Ctrl
        label="enrouler le secteur (%)"
        value={enroule}
        min={0}
        max={90}
        step={5}
        onChange={setEnroule}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="angle au centre" value={`${fr(alpha, 1)}°`} />
        <Stat label="longueur de l'arc" value={`${fr(arc)} cm`} />
        <Stat label="périmètre de la base" value={`${fr(perimetre)} cm`} />
      </div>

      <Verdict tone={coherent ? "ok" : "warn"}>
        L'arc du secteur mesure {fr(arc)} cm, et le périmètre du disque de base {fr(perimetre)} cm.
        Les deux coïncident, donc le patron se referme exactement. C'est de cette égalité que vient
        la formule de l'angle, 360 fois r sur g.
      </Verdict>

      <Verdict tone="warn">
        Le rayon du secteur est la génératrice, pas le rayon de la base. C'est l'erreur la plus
        courante quand on trace un patron de cône.
      </Verdict>
    </div>
  );
}

export function VolumeConeTiers() {
  const [r, setR] = useState(6);
  const [h, setH] = useState(8);
  const [versees, setVersees] = useState(0);

  const g = Math.sqrt(r * r + h * h);
  const aireLat = PI * r * g;
  const aireTot = aireLat + PI * r * r;
  const volume = (PI * r * r * h) / 3;
  const cylindre = PI * r * r * h;
  const remplissage = Math.min(versees / 3, 1);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 340 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(45,25)">
          <path
            d="M 40 10 L 80 140 A 40 12 0 0 1 0 140 Z"
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="1.6"
          />
          <ellipse
            cx="40"
            cy="140"
            rx="40"
            ry="12"
            fill="#bfdbfe"
            stroke="#2563eb"
            strokeWidth="1.5"
          />
          <text x="40" y="168" textAnchor="middle" fontSize="10" fill="#1e3a8a">
            le cône
          </text>
        </g>
        <g transform="translate(195,25)">
          <ellipse
            cx="45"
            cy="10"
            rx="45"
            ry="13"
            fill="#f1f5f9"
            stroke="#334155"
            strokeWidth="1.5"
          />
          <rect
            x="0"
            y="10"
            width="90"
            height="130"
            fill="#f8fafc"
            stroke="#334155"
            strokeWidth="1.5"
          />
          <rect
            x="0"
            y={140 - 130 * remplissage}
            width="90"
            height={130 * remplissage}
            fill="#86efac"
            opacity="0.8"
          />
          <ellipse
            cx="45"
            cy="140"
            rx="45"
            ry="13"
            fill="#e2e8f0"
            stroke="#334155"
            strokeWidth="1.5"
          />
          <text x="45" y="168" textAnchor="middle" fontSize="10" fill="#14532d">
            le cylindre, {versees} / 3
          </text>
        </g>
      </svg>

      <Ctrl
        label="rayon (cm)"
        value={r}
        min={1}
        max={10}
        step={1}
        onChange={(v) => {
          setR(v);
          setVersees(0);
        }}
      />
      <Ctrl
        label="hauteur (cm)"
        value={h}
        min={2}
        max={14}
        step={1}
        onChange={(v) => {
          setH(v);
          setVersees(0);
        }}
      />

      <div className="flex gap-2">
        <button
          type="button"
          disabled={versees >= 3}
          onClick={() => setVersees((v) => v + 1)}
          className={BTN}
        >
          Verser un cône
        </button>
        <button type="button" onClick={() => setVersees(0)} className={BTN}>
          Vider
        </button>
      </div>

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="aire latérale" value={`${fr(aireLat)} cm²`} />
        <Stat label="aire totale" value={`${fr(aireTot)} cm²`} />
        <Stat label="volume" value={`${fr(volume)} cm³`} />
      </div>

      <Verdict tone={versees === 3 ? "ok" : "warn"}>
        {versees === 3
          ? `Trois cônes remplissent exactement le cylindre de même base et de même hauteur. Le volume vaut donc ${fr(cylindre)} ÷ 3 = ${fr(volume)} cm³.`
          : "Verse les trois cônes dans le cylindre et regarde-le se remplir pile."}
      </Verdict>

      <Verdict tone="warn">
        Réflexe qui évite bien des erreurs : pour une aire latérale, c'est la génératrice, ici{" "}
        {fr(g)} cm. Pour un volume, c'est la hauteur, ici {h} cm.
      </Verdict>
    </div>
  );
}
