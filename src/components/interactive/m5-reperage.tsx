import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 5ème : repérage, prisme droit, sphère et boule. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

const PI = 3.14;

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ================================================================== */
/* Chapitre 13 : le repérage sur une droite                            */
/* ================================================================== */

function Droite({
  points,
  min = -8,
  max = 8,
  hauteur = 105,
}: {
  points: ReadonlyArray<{ x: number; nom: string; teinte: string }>;
  min?: number;
  max?: number;
  hauteur?: number;
}) {
  const px = (x: number) => 25 + ((x - min) / (max - min)) * 330;
  const crans = Array.from({ length: max - min + 1 }, (_, i) => min + i);
  return (
    <svg
      viewBox={`0 0 380 ${hauteur}`}
      width="100%"
      height={hauteur}
      xmlns="http://www.w3.org/2000/svg"
    >
      <line x1="15" y1="58" x2="370" y2="58" stroke="#334155" strokeWidth="2" />
      {crans.map((c) => (
        <g key={c}>
          <line
            x1={px(c)}
            y1={c === 0 ? 49 : 53}
            x2={px(c)}
            y2={c === 0 ? 67 : 63}
            stroke="#334155"
            strokeWidth="1"
          />
          <text x={px(c)} y={82} textAnchor="middle" fontSize="9" fill="#475569">
            {c}
          </text>
        </g>
      ))}
      {points.map((p) => (
        <g key={p.nom}>
          <circle cx={px(p.x)} cy={58} r={5} fill={p.teinte} />
          <text
            x={px(p.x)}
            y={38}
            textAnchor="middle"
            fontSize="10"
            fontWeight="700"
            fill={p.teinte}
          >
            {p.nom}
          </text>
        </g>
      ))}
    </svg>
  );
}

export function AbscisseDroiteGraduee() {
  const [x, setX] = useState(-3);
  const [unite, setUnite] = useState(1);

  const distance = Math.abs(x);
  const oppose = -x;

  return (
    <div className="space-y-3">
      <Droite
        points={[
          { x, nom: `M(${fr(x)})`, teinte: "#b91c1c" },
          { x: oppose, nom: `son opposé(${fr(oppose)})`, teinte: "#7c3aed" },
        ]}
      />

      <Ctrl label="abscisse de M" value={x} min={-8} max={8} step={1} onChange={setX} />
      <Ctrl
        label="unité de la droite (cm)"
        value={unite}
        min={1}
        max={5}
        step={1}
        onChange={setUnite}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="abscisse de M" value={fr(x)} />
        <Stat label="distance à zéro" value={String(distance)} />
        <Stat label="longueur OM" value={`${fr(distance * unite)} cm`} />
      </div>

      <Verdict tone="ok">
        La distance à zéro de {fr(x)} vaut {distance} : c'est le nombre sans son signe. Avec une
        unité de {unite} cm, la longueur OM mesure {fr(distance * unite)} cm.
      </Verdict>

      <Verdict tone="warn">
        {x === 0
          ? "M est confondu avec l'origine : son abscisse est nulle, et il est son propre opposé."
          : `${fr(x)} et ${fr(oppose)} sont opposés : ils sont à la même distance de l'origine, de part et d'autre. Et leur somme est nulle.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Change l'unité : la position relative des points ne bouge pas, seule la longueur en
        centimètres change. Un point n'a qu'une seule abscisse, et une abscisse ne désigne qu'un
        seul point.
      </p>
    </div>
  );
}

export function DistanceMilieuAbscisses() {
  const [a, setA] = useState(-4);
  const [b, setB] = useState(7);
  const [cible, setCible] = useState<"distance" | "milieu">("distance");
  const [montre, setMontre] = useState(false);

  const distance = Math.abs(b - a);
  const milieu = (a + b) / 2;
  const grand = Math.max(a, b);
  const petit = Math.min(a, b);

  return (
    <div className="space-y-3">
      <Droite
        points={[
          { x: a, nom: `A(${a})`, teinte: "#b91c1c" },
          { x: b, nom: `B(${b})`, teinte: "#15803d" },
          ...(montre && cible === "milieu"
            ? [{ x: milieu, nom: `I(${fr(milieu)})`, teinte: "#7c3aed" }]
            : []),
        ]}
      />

      <Ctrl
        label="abscisse de A"
        value={a}
        min={-8}
        max={8}
        step={1}
        onChange={(v) => {
          setA(v);
          setMontre(false);
        }}
      />
      <Ctrl
        label="abscisse de B"
        value={b}
        min={-8}
        max={8}
        step={1}
        onChange={(v) => {
          setB(v);
          setMontre(false);
        }}
      />

      <Choice<"distance" | "milieu">
        label="On cherche"
        value={cible}
        onChange={(v) => {
          setCible(v);
          setMontre(false);
        }}
        options={[
          { value: "distance", label: "la distance AB" },
          { value: "milieu", label: "l'abscisse du milieu" },
        ]}
      />

      {!montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Dérouler le calcul
        </button>
      ) : (
        <div className="space-y-2">
          {cible === "distance" ? (
            <div className="space-y-2">
              <Verdict tone="ok">
                AB = grande abscisse moins petite abscisse = {grand} − ({petit}) = {distance}.
              </Verdict>
              {petit < 0 ? (
                <Verdict tone="warn">
                  Attention au double signe moins : soustraire {petit} revient à ajouter{" "}
                  {Math.abs(petit)}. C'est l'erreur la plus courante de ce calcul.
                </Verdict>
              ) : null}
              <Stat label="distance AB" value={String(distance)} />
            </div>
          ) : (
            <div className="space-y-2">
              <Verdict tone="ok">
                Le milieu est la demi-somme : ({a} + {b}) ÷ 2 = {a + b} ÷ 2 = {fr(milieu)}.
              </Verdict>
              <Verdict tone="warn">
                Contrôle : IA = {fr(Math.abs(milieu - a))} et IB = {fr(Math.abs(b - milieu))}. Les
                deux sont égales, et chacune vaut la moitié de {distance}.
              </Verdict>
              <Stat label="abscisse du milieu" value={fr(milieu)} />
            </div>
          )}
          <button type="button" onClick={() => setMontre(false)} className={BTN}>
            Cacher
          </button>
        </div>
      )}

      <p className="text-xs text-muted-foreground">
        Une distance est toujours positive. Si tu trouves un résultat négatif, tu as soustrait à
        l'envers : change simplement le signe.
      </p>
    </div>
  );
}

const SERIES: ReadonlyArray<ReadonlyArray<number>> = [
  [-1.8, 0.3, -0.9, 2, -2.1],
  [-2.5, 3, -7, 0, -2.05],
  [-6.2, -6.02, -6.5, -5.9, -6],
  [4, -4, 1.5, -1.5, 0],
];

export function RangerDecimauxRelatifs() {
  const [rang, setRang] = useState(0);
  const [sens, setSens] = useState<"croissant" | "decroissant">("croissant");
  const [montre, setMontre] = useState(false);

  const serie = SERIES[rang] ?? [];
  const triee = [...serie].sort((x, y) => (sens === "croissant" ? x - y : y - x));
  const teintes = ["#b91c1c", "#15803d", "#2563eb", "#ca8a04", "#7c3aed"];

  return (
    <div className="space-y-3">
      <p className="text-center text-base font-semibold text-foreground">
        {serie.map((x) => fr(x)).join("   ;   ")}
      </p>

      <Droite
        points={serie.map((x, i) => ({
          x,
          nom: fr(x),
          teinte: teintes[i % teintes.length] ?? "#334155",
        }))}
      />

      <Choice<"croissant" | "decroissant">
        label="Ordre demandé"
        value={sens}
        onChange={(v) => {
          setSens(v);
          setMontre(false);
        }}
        options={[
          { value: "croissant", label: "croissant" },
          { value: "decroissant", label: "décroissant" },
        ]}
      />

      {!montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Ranger
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone="ok">
            {triee.map((x) => fr(x)).join(sens === "croissant" ? " < " : " > ")}
          </Verdict>
          <Verdict tone="warn">
            {sens === "croissant"
              ? "Il suffit de lire la droite de gauche à droite. Le plus à gauche est toujours le plus petit."
              : "Décroissant, c'est du plus grand au plus petit, donc de droite à gauche sur la droite graduée."}
          </Verdict>
          <p className="text-xs text-muted-foreground">
            Entre deux négatifs, c'est celui qui a la plus petite distance à zéro qui est le plus
            grand. Par exemple −2,05 est plus grand que −2,5, parce que 2,05 est plus petit que 2,5.
          </p>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % SERIES.length);
              setMontre(false);
            }}
            className={BTN}
          >
            Série suivante
          </button>
        </div>
      )}
    </div>
  );
}

/* ================================================================== */
/* Chapitre 14 : le repérage sur un quadrillage                        */
/* ================================================================== */

function Repere({
  points,
  segments = [],
}: {
  points: ReadonlyArray<{ x: number; y: number; nom: string; teinte: string }>;
  segments?: ReadonlyArray<readonly [number, number, number, number]>;
}) {
  const px = (x: number) => 45 + x * 32;
  const py = (y: number) => 215 - y * 30;
  return (
    <svg viewBox="0 0 380 245" width="100%" height="245" xmlns="http://www.w3.org/2000/svg">
      <g stroke="#e2e8f0" strokeWidth="1">
        {Array.from({ length: 7 }, (_, i) => i).map((i) => (
          <line key={`h${i}`} x1={45} y1={py(i)} x2={px(10)} y2={py(i)} />
        ))}
        {Array.from({ length: 11 }, (_, i) => i).map((i) => (
          <line key={`v${i}`} x1={px(i)} y1={py(0)} x2={px(i)} y2={py(6)} />
        ))}
      </g>
      <line x1={px(0)} y1={py(0)} x2={px(10) + 10} y2={py(0)} stroke="#334155" strokeWidth="2" />
      <line x1={px(0)} y1={py(0)} x2={px(0)} y2={py(6) - 10} stroke="#334155" strokeWidth="2" />
      {Array.from({ length: 11 }, (_, i) => i).map((i) => (
        <text
          key={`tx${i}`}
          x={px(i)}
          y={py(0) + 14}
          textAnchor="middle"
          fontSize="9"
          fill="#475569"
        >
          {i}
        </text>
      ))}
      {Array.from({ length: 7 }, (_, i) => i).map((i) => (
        <text
          key={`ty${i}`}
          x={px(0) - 12}
          y={py(i) + 4}
          textAnchor="middle"
          fontSize="9"
          fill="#475569"
        >
          {i}
        </text>
      ))}
      {segments.map((s, i) => (
        <line
          key={i}
          x1={px(s[0])}
          y1={py(s[1])}
          x2={px(s[2])}
          y2={py(s[3])}
          stroke="#2563eb"
          strokeWidth="2.4"
        />
      ))}
      {points.map((p) => (
        <g key={p.nom}>
          <circle cx={px(p.x)} cy={py(p.y)} r="5" fill={p.teinte} />
          <text x={px(p.x) + 8} y={py(p.y) - 7} fontSize="10" fontWeight="700" fill={p.teinte}>
            {p.nom}
          </text>
        </g>
      ))}
    </svg>
  );
}

export function CoordonneesQuadrillage() {
  const [x, setX] = useState(2);
  const [y, setY] = useState(5);
  const [inverse, setInverse] = useState(false);

  return (
    <div className="space-y-3">
      <Repere
        points={[
          { x, y, nom: `M(${x} ; ${y})`, teinte: "#b91c1c" },
          ...(inverse && x !== y ? [{ x: y, y: x, nom: `N(${y} ; ${x})`, teinte: "#15803d" }] : []),
        ]}
      />

      <Ctrl label="abscisse x (on avance)" value={x} min={0} max={10} step={1} onChange={setX} />
      <Ctrl label="ordonnée y (on monte)" value={y} min={0} max={6} step={1} onChange={setY} />

      <button
        type="button"
        onClick={() => setInverse((i) => !i)}
        className={inverse ? BTN_ON : BTN}
      >
        {inverse ? "Cacher le point aux coordonnées inversées" : "Placer aussi le point (y ; x)"}
      </button>

      <Verdict tone="ok">
        Pour placer M, on avance de {x} sur l'axe horizontal, puis on monte de {y}. L'abscisse se
        lit toujours en premier.
      </Verdict>

      {inverse ? (
        <Verdict tone={x === y ? "warn" : "bad"}>
          {x === y
            ? `Ici x et y sont égaux, donc les deux points se confondent. C'est le seul cas où l'ordre ne change rien.`
            : `(${x} ; ${y}) et (${y} ; ${x}) sont deux points différents. L'ordre compte : c'est pour cela qu'on parle d'un couple, et non d'une paire.`}
        </Verdict>
      ) : null}

      {x === 0 || y === 0 ? (
        <Verdict tone="warn">
          {x === 0 && y === 0
            ? "Les deux coordonnées sont nulles : M est à l'origine du repère."
            : x === 0
              ? "L'abscisse est nulle : on n'avance pas, donc M reste sur l'axe vertical."
              : "L'ordonnée est nulle : on ne monte pas, donc M reste sur l'axe horizontal."}
        </Verdict>
      ) : null}
    </div>
  );
}

type Quadri = {
  nom: string;
  pts: ReadonlyArray<readonly [number, number]>;
  nature: string;
  mot: string;
};

const FIGURES: ReadonlyArray<Quadri> = [
  {
    nom: "A(1 ; 2) B(6 ; 2) C(6 ; 5) D(1 ; 5)",
    pts: [
      [1, 2],
      [6, 2],
      [6, 5],
      [1, 5],
    ],
    nature: "rectangle de 5 sur 3",
    mot: "Les côtés sont alternativement horizontaux de longueur 5 et verticaux de longueur 3. Ce n'est pas un carré, puisque 5 et 3 diffèrent. Son aire vaut 15 unités.",
  },
  {
    nom: "A(2 ; 1) B(6 ; 1) C(6 ; 5) D(2 ; 5)",
    pts: [
      [2, 1],
      [6, 1],
      [6, 5],
      [2, 5],
    ],
    nature: "carré de côté 4",
    mot: "Les quatre côtés mesurent 4, et les côtés consécutifs sont perpendiculaires. Son aire vaut 16 unités.",
  },
  {
    nom: "A(1 ; 1) B(5 ; 1) C(7 ; 4) D(3 ; 4)",
    pts: [
      [1, 1],
      [5, 1],
      [7, 4],
      [3, 4],
    ],
    nature: "parallélogramme",
    mot: "Les côtés opposés sont parallèles et de même longueur, mais aucun angle n'est droit. Sa base vaut 4 et sa hauteur 3, donc son aire vaut 12 unités.",
  },
  {
    nom: "A(1 ; 1) B(8 ; 1) C(6 ; 4) D(3 ; 4)",
    pts: [
      [1, 1],
      [8, 1],
      [6, 4],
      [3, 4],
    ],
    nature: "trapèze",
    mot: "Deux côtés opposés seulement sont parallèles, les horizontaux, de longueurs 7 et 3. L'aire vaut (7 + 3) × 3 ÷ 2 = 15 unités.",
  },
];

const FIGURE_VIDE: Quadri = { nom: "", pts: [], nature: "", mot: "" };

export function FigureSurQuadrillage() {
  const [rang, setRang] = useState(0);
  const [montre, setMontre] = useState(false);

  const f = FIGURES[rang] ?? FIGURE_VIDE;
  const noms = ["A", "B", "C", "D"];
  const teintes = ["#b91c1c", "#15803d", "#2563eb", "#ca8a04"];

  const segments = f.pts.map((p, i) => {
    const q = f.pts[(i + 1) % f.pts.length] ?? p;
    return [p[0], p[1], q[0], q[1]] as const;
  });

  return (
    <div className="space-y-3">
      <Repere
        segments={segments}
        points={f.pts.map((p, i) => ({
          x: p[0],
          y: p[1],
          nom: noms[i] ?? "",
          teinte: teintes[i] ?? "#334155",
        }))}
      />

      <p className="text-center text-sm font-semibold text-foreground">{f.nom}</p>

      {!montre ? (
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Quelle est la nature de cette figure ?
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone="ok">
            {f.nature}. {f.mot}
          </Verdict>
          <Verdict tone="warn">
            Deux points de même ordonnée donnent un segment horizontal, deux points de même abscisse
            un segment vertical. Pour la longueur, on soustrait la coordonnée qui change, et on peut
            toujours vérifier en comptant les carreaux.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % FIGURES.length);
              setMontre(false);
            }}
            className={BTN}
          >
            Figure suivante
          </button>
        </div>
      )}
    </div>
  );
}

/* ================================================================== */
/* Chapitre 15 : le prisme droit                                       */
/* ================================================================== */

function BaseReguliere(
  n: number,
  cx: number,
  cy: number,
  r: number,
): ReadonlyArray<readonly [number, number]> {
  return Array.from({ length: n }, (_, i) => {
    const a = (-90 + (i * 360) / n) * (Math.PI / 180);
    return [cx + Math.cos(a) * r, cy + Math.sin(a) * r * 0.45] as const;
  });
}

export function PrismeDenombrement() {
  const [n, setN] = useState(5);
  const [compte, setCompte] = useState<"faces" | "aretes" | "sommets">("faces");

  const haut = BaseReguliere(n, 170, 70, 75);
  const bas = haut.map((p) => [p[0], p[1] + 85] as const);

  const valeurs = { faces: n + 2, aretes: 3 * n, sommets: 2 * n };
  const formules = { faces: `n + 2 = ${n} + 2`, aretes: `3n = 3 × ${n}`, sommets: `2n = 2 × ${n}` };

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 340 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={bas.map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`).join(" ")}
          fill="#dbeafe"
          stroke={compte === "faces" ? "#b91c1c" : "#2563eb"}
          strokeWidth="2"
        />
        {haut.map((p, i) => {
          const q = bas[i] ?? p;
          return (
            <line
              key={`v${i}`}
              x1={p[0]}
              y1={p[1]}
              x2={q[0]}
              y2={q[1]}
              stroke={compte === "aretes" ? "#b91c1c" : "#64748b"}
              strokeWidth={compte === "aretes" ? 2.4 : 1.3}
            />
          );
        })}
        <polygon
          points={haut.map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`).join(" ")}
          fill="#bfdbfe"
          fillOpacity="0.9"
          stroke={compte === "faces" ? "#b91c1c" : "#2563eb"}
          strokeWidth="2"
        />
        {compte === "sommets"
          ? [...haut, ...bas].map((p, i) => (
              <circle key={`s${i}`} cx={p[0]} cy={p[1]} r="4" fill="#b91c1c" />
            ))
          : null}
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
          { value: "faces", label: "les faces" },
          { value: "aretes", label: "les arêtes" },
          { value: "sommets", label: "les sommets" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="faces" value={String(valeurs.faces)} />
        <Stat label="arêtes" value={String(valeurs.aretes)} />
        <Stat label="sommets" value={String(valeurs.sommets)} />
      </div>

      <Verdict tone="ok">
        {compte === "faces"
          ? `${formules.faces} = ${valeurs.faces} faces : ${n} rectangles latéraux, plus les deux bases.`
          : compte === "aretes"
            ? `${formules.aretes} = ${valeurs.aretes} arêtes : ${n} en haut, ${n} en bas, et ${n} verticales.`
            : `${formules.sommets} = ${valeurs.sommets} sommets : les sommets des deux bases.`}
      </Verdict>

      <Verdict tone="warn">
        Contrôle possible avec la relation d'Euler, sommets moins arêtes plus faces égale 2 :{" "}
        {valeurs.sommets} − {valeurs.aretes} + {valeurs.faces} ={" "}
        {valeurs.sommets - valeurs.aretes + valeurs.faces}.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Le pavé droit que tu connais depuis la 6ème est un prisme droit dont la base est un
        rectangle. Le cube aussi.
      </p>
    </div>
  );
}

export function PatronPrismeDroit() {
  const [n, setN] = useState(3);
  const [cote, setCote] = useState(4);
  const [h, setH] = useState(10);
  const [plie, setPlie] = useState(false);

  const perimetre = n * cote;
  const aireBase = (n * cote * cote) / (4 * Math.tan(Math.PI / n));
  const aireLat = perimetre * h;
  const aireTot = aireLat + 2 * aireBase;
  const ech = 9;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        {!plie ? (
          <g transform="translate(30,30)">
            <rect
              x="0"
              y="35"
              width={Math.min(perimetre * ech, 310)}
              height={Math.min(h * ech, 100)}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.6"
            />
            {Array.from({ length: n - 1 }, (_, i) => i + 1).map((i) => (
              <line
                key={i}
                x1={Math.min(perimetre * ech, 310) * (i / n)}
                y1={35}
                x2={Math.min(perimetre * ech, 310) * (i / n)}
                y2={35 + Math.min(h * ech, 100)}
                stroke="#1e3a8a"
                strokeWidth="0.8"
                strokeDasharray="3 2"
              />
            ))}
            <polygon
              points={BaseReguliere(n, 40, 18, 26)
                .map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`)
                .join(" ")}
              fill="#bbf7d0"
              stroke="#14532d"
              strokeWidth="1.6"
            />
            <polygon
              points={BaseReguliere(n, 40, 155, 26)
                .map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`)
                .join(" ")}
              fill="#bbf7d0"
              stroke="#14532d"
              strokeWidth="1.6"
            />
            <text
              x={Math.min(perimetre * ech, 310) / 2}
              y="30"
              textAnchor="middle"
              fontSize="10"
              fill="#1e3a8a"
            >
              largeur = périmètre de la base = {perimetre}
            </text>
          </g>
        ) : (
          <g transform="translate(120,25)">
            <polygon
              points={BaseReguliere(n, 60, 30, 55)
                .map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`)
                .join(" ")}
              fill="#bbf7d0"
              stroke="#14532d"
              strokeWidth="1.6"
            />
            {BaseReguliere(n, 60, 30, 55).map((p, i) => (
              <line
                key={i}
                x1={p[0]}
                y1={p[1]}
                x2={p[0]}
                y2={p[1] + Math.min(h * ech, 100)}
                stroke="#1e3a8a"
                strokeWidth="1.3"
              />
            ))}
            <polygon
              points={BaseReguliere(n, 60, 30 + Math.min(h * ech, 100), 55)
                .map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`)
                .join(" ")}
              fill="#bfdbfe"
              stroke="#1e3a8a"
              strokeWidth="1.6"
            />
          </g>
        )}
      </svg>

      <Ctrl label="nombre de côtés de la base" value={n} min={3} max={8} step={1} onChange={setN} />
      <Ctrl
        label="longueur d'un côté (cm)"
        value={cote}
        min={2}
        max={9}
        step={1}
        onChange={setCote}
      />
      <Ctrl label="hauteur du prisme (cm)" value={h} min={3} max={12} step={1} onChange={setH} />

      <button type="button" onClick={() => setPlie((p) => !p)} className={BTN}>
        {plie ? "Déplier le patron" : "Plier le patron"}
      </button>

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="périmètre de la base" value={`${perimetre} cm`} />
        <Stat label="aire latérale" value={`${fr(aireLat)} cm²`} />
        <Stat label="aire totale" value={`${fr(aireTot)} cm²`} />
      </div>

      <Verdict tone="ok">
        La face latérale dépliée est un seul grand rectangle. Sa largeur est le périmètre de la
        base, {perimetre} cm, et sa hauteur celle du prisme, {h} cm. D'où l'aire latérale{" "}
        {perimetre} × {h} = {fr(aireLat)} cm².
      </Verdict>

      <Verdict tone="warn">
        L'aire totale ajoute les deux bases : {fr(aireLat)} + 2 × {fr(aireBase)} = {fr(aireTot)}{" "}
        cm². C'est la même idée que pour le cylindre, où ce qui fait le tour se déplie aussi en
        rectangle.
      </Verdict>
    </div>
  );
}

export function VolumePrisme() {
  const [forme, setForme] = useState<"triangle" | "rectangle" | "trapeze">("triangle");
  const [aireBase, setAireBase] = useState(6);
  const [h, setH] = useState(10);
  const [tranches, setTranches] = useState(0);

  const volume = aireBase * h;
  const posees = Math.min(tranches, h);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(110,20)">
          {Array.from({ length: posees }, (_, k) => k).map((k) => (
            <g key={k} transform={`translate(0,${150 - k * 11})`}>
              {forme === "triangle" ? (
                <polygon
                  points="0,0 80,0 40,-26"
                  fill="#93c5fd"
                  fillOpacity="0.85"
                  stroke="#1e3a8a"
                  strokeWidth="0.8"
                />
              ) : forme === "rectangle" ? (
                <rect
                  x="0"
                  y="-22"
                  width="80"
                  height="22"
                  fill="#93c5fd"
                  fillOpacity="0.85"
                  stroke="#1e3a8a"
                  strokeWidth="0.8"
                />
              ) : (
                <polygon
                  points="0,0 80,0 62,-24 18,-24"
                  fill="#93c5fd"
                  fillOpacity="0.85"
                  stroke="#1e3a8a"
                  strokeWidth="0.8"
                />
              )}
            </g>
          ))}
          <g transform="translate(0,150)">
            {forme === "triangle" ? (
              <polygon points="0,0 80,0 40,-26" fill="none" stroke="#334155" strokeWidth="1.8" />
            ) : forme === "rectangle" ? (
              <rect
                x="0"
                y="-22"
                width="80"
                height="22"
                fill="none"
                stroke="#334155"
                strokeWidth="1.8"
              />
            ) : (
              <polygon
                points="0,0 80,0 62,-24 18,-24"
                fill="none"
                stroke="#334155"
                strokeWidth="1.8"
              />
            )}
          </g>
          <text x="140" y="40" fontSize="10" fill="#475569">
            tranches posées : {posees} / {h}
          </text>
        </g>
      </svg>

      <Choice<"triangle" | "rectangle" | "trapeze">
        label="Forme de la base"
        value={forme}
        onChange={(v) => {
          setForme(v);
          setTranches(0);
        }}
        options={[
          { value: "triangle", label: "triangle" },
          { value: "rectangle", label: "rectangle" },
          { value: "trapeze", label: "trapèze" },
        ]}
      />

      <Ctrl
        label="aire de la base (cm²)"
        value={aireBase}
        min={1}
        max={20}
        step={1}
        onChange={setAireBase}
      />
      <Ctrl
        label="hauteur (cm)"
        value={h}
        min={2}
        max={14}
        step={1}
        onChange={(v) => {
          setH(v);
          setTranches(0);
        }}
      />

      <div className="flex gap-2">
        <button
          type="button"
          disabled={posees >= h}
          onClick={() => setTranches((t) => t + 1)}
          className={BTN}
        >
          Poser une tranche
        </button>
        <button type="button" onClick={() => setTranches(h)} className={BTN}>
          Tout empiler
        </button>
        <button type="button" onClick={() => setTranches(0)} className={BTN}>
          Vider
        </button>
      </div>

      <Stat label="volume" value={`${volume} cm³`} />

      <Verdict tone={posees === h ? "ok" : "warn"}>
        {posees === h
          ? `Le prisme est plein : ${h} tranches identiques à la base, chacune d'aire ${aireBase} cm². Volume = aire de la base × hauteur = ${aireBase} × ${h} = ${volume} cm³.`
          : `Chaque tranche a la forme de la base et une aire de ${aireBase} cm². Continue d'empiler jusqu'à la hauteur ${h}.`}
      </Verdict>

      <Verdict tone="warn">
        Retiens la formule sous cette forme, aire de la base fois hauteur, et non longueur fois
        largeur fois hauteur. Elle vaut alors pour le pavé, le cube, le prisme à base triangulaire
        et même le cylindre, dont la base est un disque. Et 1 L = 1 dm³ = 1 000 cm³.
      </Verdict>
    </div>
  );
}

/* ================================================================== */
/* Chapitre 16 : la sphère et la boule                                 */
/* ================================================================== */

type Situation = { texte: string; reponse: "sphere" | "boule"; mot: string };

const SITUATIONS: ReadonlyArray<Situation> = [
  {
    texte: "Calculer la peinture nécessaire pour recouvrir un ballon.",
    reponse: "sphere",
    mot: "Recouvrir, c'est couvrir une surface : c'est une aire, en cm².",
  },
  {
    texte: "Calculer la quantité de verre contenue dans une bille.",
    reponse: "boule",
    mot: "La matière remplit l'objet : c'est un volume, en cm³.",
  },
  {
    texte: "Calculer la contenance d'un réservoir sphérique en litres.",
    reponse: "boule",
    mot: "Contenir renvoie au volume plein, donc à la boule, puis on convertit en litres.",
  },
  {
    texte: "Calculer le cuir nécessaire pour fabriquer l'enveloppe d'un ballon.",
    reponse: "sphere",
    mot: "L'enveloppe est la surface extérieure, donc la sphère.",
  },
  {
    texte: "Calculer la masse d'une mangue, connaissant sa masse volumique.",
    reponse: "boule",
    mot: "Peser suppose de connaître le volume, donc la boule.",
  },
];

const SITUATION_VIDE: Situation = { texte: "", reponse: "sphere", mot: "" };

export function SphereOuBoule() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState<"sphere" | "boule" | "">("");

  const s = SITUATIONS[rang] ?? SITUATION_VIDE;
  const correct = choix === s.reponse;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 320 160" width="100%" height="160" xmlns="http://www.w3.org/2000/svg">
        <g>
          <circle cx="90" cy="80" r="52" fill="none" stroke="#2563eb" strokeWidth="3" />
          <ellipse
            cx="90"
            cy="80"
            rx="52"
            ry="17"
            fill="none"
            stroke="#2563eb"
            strokeWidth="1"
            strokeDasharray="4 3"
          />
          <text x="90" y="150" textAnchor="middle" fontSize="11" fontWeight="700" fill="#1e3a8a">
            la sphère : la surface
          </text>
        </g>
        <g>
          <circle cx="230" cy="80" r="52" fill="#86efac" stroke="#14532d" strokeWidth="2" />
          <ellipse
            cx="230"
            cy="80"
            rx="52"
            ry="17"
            fill="none"
            stroke="#14532d"
            strokeWidth="1"
            strokeDasharray="4 3"
          />
          <text x="230" y="150" textAnchor="middle" fontSize="11" fontWeight="700" fill="#14532d">
            la boule : le volume plein
          </text>
        </g>
      </svg>

      <p className="rounded-lg border border-border bg-secondary/40 p-4 text-sm text-foreground">
        {s.texte}
      </p>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setChoix("sphere")}
          className={choix === "sphere" ? BTN_ON : BTN}
        >
          la sphère (une aire)
        </button>
        <button
          type="button"
          onClick={() => setChoix("boule")}
          className={choix === "boule" ? BTN_ON : BTN}
        >
          la boule (un volume)
        </button>
      </div>

      {choix !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            C'est {s.reponse === "sphere" ? "la sphère" : "la boule"}. {s.mot}
          </Verdict>
          <Verdict tone="warn">
            Le réflexe : recouvrir, peindre, emballer renvoient à la sphère et à une aire en cm².
            Remplir, contenir, peser renvoient à la boule et à un volume en cm³.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % SITUATIONS.length);
              setChoix("");
            }}
            className={BTN}
          >
            Situation suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

export function AireSphere() {
  const [r, setR] = useState(11);
  const [donnee, setDonnee] = useState<"rayon" | "diametre">("rayon");

  const rayon = donnee === "rayon" ? r : r / 2;
  const aire = 4 * PI * rayon * rayon;
  const grandCercle = PI * rayon * rayon;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 170" width="100%" height="170" xmlns="http://www.w3.org/2000/svg">
        <circle
          cx="80"
          cy="85"
          r={Math.min(rayon * 5, 62)}
          fill="#dbeafe"
          stroke="#2563eb"
          strokeWidth="2.4"
        />
        <line
          x1="80"
          y1="85"
          x2={80 + Math.min(rayon * 5, 62)}
          y2="85"
          stroke="#b91c1c"
          strokeWidth="2"
        />
        <text
          x={80 + Math.min(rayon * 5, 62) / 2}
          y="79"
          textAnchor="middle"
          fontSize="9"
          fill="#7f1d1d"
        >
          r = {fr(rayon)}
        </text>
        {[0, 1, 2, 3].map((i) => (
          <circle
            key={i}
            cx={200 + (i % 2) * 70}
            cy={55 + Math.floor(i / 2) * 65}
            r={Math.min(rayon * 2.2, 28)}
            fill="#bbf7d0"
            stroke="#14532d"
            strokeWidth="1.4"
          />
        ))}
        <text x="235" y="165" textAnchor="middle" fontSize="10" fill="#14532d">
          quatre fois le grand cercle
        </text>
      </svg>

      <Choice<"rayon" | "diametre">
        label="La donnée de l'énoncé"
        value={donnee}
        onChange={setDonnee}
        options={[
          { value: "rayon", label: "le rayon" },
          { value: "diametre", label: "le diamètre" },
        ]}
      />

      <Ctrl
        label={donnee === "rayon" ? "rayon (cm)" : "diamètre (cm)"}
        value={r}
        min={1}
        max={30}
        step={1}
        onChange={setR}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="rayon utilisé" value={`${fr(rayon)} cm`} />
        <Stat label="aire du grand cercle" value={`${fr(grandCercle)} cm²`} />
        <Stat label="aire de la sphère" value={`${fr(aire)} cm²`} />
      </div>

      <Verdict tone="ok">
        Aire = 4 × π × r × r = 4 × 3,14 × {fr(rayon)} × {fr(rayon)} = {fr(aire)} cm². C'est
        exactement quatre fois l'aire du grand cercle.
      </Verdict>

      <Verdict tone="warn">
        {donnee === "diametre"
          ? `L'énoncé donne le diamètre : il faut d'abord le diviser par deux. Utiliser ${r} au lieu de ${fr(rayon)} donnerait quatre fois trop.`
          : "Attention au carré : si le rayon double, l'aire est multipliée par quatre, pas par deux. Essaie avec r = 2 puis r = 4."}
      </Verdict>
    </div>
  );
}

export function VolumeBoule() {
  const [r, setR] = useState(3);
  const [unite, setUnite] = useState<"cm3" | "litres">("cm3");
  const [comparer, setComparer] = useState(false);

  const volume = (4 / 3) * PI * r * r * r;
  const cube = (2 * r) ** 3;
  const doubleVolume = (4 / 3) * PI * (2 * r) ** 3;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 190" width="100%" height="190" xmlns="http://www.w3.org/2000/svg">
        {comparer ? (
          <rect
            x={95 - Math.min(r * 13, 70)}
            y={95 - Math.min(r * 13, 70)}
            width={Math.min(r * 26, 140)}
            height={Math.min(r * 26, 140)}
            fill="none"
            stroke="#ca8a04"
            strokeWidth="1.6"
            strokeDasharray="5 3"
          />
        ) : null}
        <circle
          cx="95"
          cy="95"
          r={Math.min(r * 13, 70)}
          fill="#93c5fd"
          stroke="#1e3a8a"
          strokeWidth="2"
        />
        <ellipse
          cx="95"
          cy="95"
          rx={Math.min(r * 13, 70)}
          ry={Math.min(r * 4.5, 24)}
          fill="none"
          stroke="#1e3a8a"
          strokeWidth="1"
          strokeDasharray="4 3"
        />
        <line
          x1="95"
          y1="95"
          x2={95 + Math.min(r * 13, 70)}
          y2="95"
          stroke="#b91c1c"
          strokeWidth="2"
        />
        <text
          x={95 + Math.min(r * 13, 70) / 2}
          y="89"
          textAnchor="middle"
          fontSize="9"
          fill="#7f1d1d"
        >
          r = {r}
        </text>
        <text x="215" y="60" fontSize="11" fill="#1e3a8a">
          volume = {fr(volume)} cm³
        </text>
        {comparer ? (
          <text x="215" y="80" fontSize="11" fill="#92400e">
            cube qui la contient = {fr(cube)} cm³
          </text>
        ) : null}
        <text x="215" y="105" fontSize="11" fill="#14532d">
          soit {fr(volume / 1000, 3)} litre{volume / 1000 >= 2 ? "s" : ""}
        </text>
      </svg>

      <Ctrl label="rayon (cm)" value={r} min={1} max={12} step={1} onChange={setR} />

      <Choice<"cm3" | "litres">
        label="Unité affichée"
        value={unite}
        onChange={setUnite}
        options={[
          { value: "cm3", label: "cm³" },
          { value: "litres", label: "litres" },
        ]}
      />

      <button
        type="button"
        onClick={() => setComparer((c) => !c)}
        className={comparer ? BTN_ON : BTN}
      >
        {comparer ? "Cacher le cube" : "Comparer au cube qui la contient"}
      </button>

      <Stat
        label="volume de la boule"
        value={unite === "cm3" ? `${fr(volume)} cm³` : `${fr(volume / 1000, 3)} L`}
      />

      <Verdict tone="ok">
        Volume = 4/3 × π × r × r × r. Calcule d'abord {r} × {r} × {r} = {r ** 3}, multiplie par
        3,14, multiplie par 4, puis divise par 3. En quatre temps, dans cet ordre, on ne se trompe
        pas.
      </Verdict>

      <Verdict tone="warn">
        Si le rayon double et passe à {2 * r}, le volume passe à {fr(doubleVolume)} cm³, soit huit
        fois plus. C'est parce que le volume dépend du rayon au cube. Une mangue deux fois plus
        large pèse huit fois plus lourd, à matière égale.
      </Verdict>

      {comparer ? (
        <p className="text-xs text-muted-foreground">
          La boule occupe {fr((volume / cube) * 100, 0)} % du cube qui la contient, et cette
          proportion ne change jamais, quel que soit le rayon. C'est un bon contrôle de bon sens
          pour vérifier un calcul.
        </p>
      ) : null}
    </div>
  );
}
