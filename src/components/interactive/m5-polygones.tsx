import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 5ème : polygones, quadrilatères, symétries. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 1): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ================================================================== */
/* Chapitre 9 : les polygones                                          */
/* ================================================================== */

const NOMS_POLYGONES: Record<number, string> = {
  3: "triangle",
  4: "quadrilatère",
  5: "pentagone",
  6: "hexagone",
  7: "heptagone",
  8: "octogone",
  9: "ennéagone",
  10: "décagone",
  12: "dodécagone",
};

export function PolygoneRegulier5() {
  const [n, setN] = useState(5);
  const [poses, setPoses] = useState(0);

  const angleCentre = 360 / n;
  const cx = 150;
  const cy = 115;
  const r = 85;
  const sommets = Array.from({ length: n }, (_, i) => {
    const a = (-90 + i * angleCentre) * (Math.PI / 180);
    return { x: cx + Math.cos(a) * r, y: cy + Math.sin(a) * r };
  });
  const montres = sommets.slice(0, Math.min(poses + 1, n));
  const ferme = poses >= n;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 300 230" width="100%" height="230" xmlns="http://www.w3.org/2000/svg">
        <circle
          cx={cx}
          cy={cy}
          r={r}
          fill="none"
          stroke="#cbd5e1"
          strokeWidth="1.2"
          strokeDasharray="4 3"
        />
        <circle cx={cx} cy={cy} r="3.5" fill="#0f172a" />
        <text x={cx + 6} y={cy - 5} fontSize="10" fill="#0f172a">
          O
        </text>

        {ferme ? (
          <polygon
            points={sommets.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(" ")}
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="2.2"
          />
        ) : (
          montres.map((p, i) => {
            const q = montres[i + 1];
            return q ? (
              <line
                key={i}
                x1={p.x}
                y1={p.y}
                x2={q.x}
                y2={q.y}
                stroke="#2563eb"
                strokeWidth="2.2"
              />
            ) : null;
          })
        )}

        {montres.map((p, i) => (
          <g key={i}>
            <line
              x1={cx}
              y1={cy}
              x2={p.x}
              y2={p.y}
              stroke="#b91c1c"
              strokeWidth="1"
              strokeDasharray="3 2"
            />
            <circle cx={p.x} cy={p.y} r="4" fill="#b91c1c" />
          </g>
        ))}

        <text x={cx} y="215" textAnchor="middle" fontSize="12" fontWeight="700" fill="#1e3a8a">
          {NOMS_POLYGONES[n] ?? `polygone à ${n} côtés`} régulier
        </text>
      </svg>

      <Ctrl
        label="nombre de côtés"
        value={n}
        min={3}
        max={12}
        step={1}
        onChange={(v) => {
          setN(v);
          setPoses(0);
        }}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="angle au centre" value={`${fr(angleCentre)}°`} />
        <Stat label="angles reportés" value={`${poses} / ${n}`} />
        <Stat label="total reporté" value={`${fr(poses * angleCentre)}°`} />
      </div>

      <div className="flex gap-2">
        <button
          type="button"
          disabled={ferme}
          onClick={() => setPoses((p) => p + 1)}
          className={BTN}
        >
          Reporter l'angle au centre
        </button>
        <button type="button" onClick={() => setPoses(0)} className={BTN}>
          Recommencer
        </button>
      </div>

      <Verdict tone={ferme ? "ok" : "warn"}>
        {ferme
          ? `${n} × ${fr(angleCentre)} = 360 degrés : la construction se referme exactement sur le point de départ. C'est la preuve que l'angle au centre vaut bien 360 divisé par n.`
          : `Reporte l'angle de ${fr(angleCentre)} degrés tout autour du cercle. Il faudra ${n} reports pour refermer la figure.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Un polygone est régulier quand tous ses côtés ont la même longueur et tous ses angles la
        même mesure. Les deux conditions comptent : un losange a quatre côtés égaux mais n'est pas
        régulier.
      </p>
    </div>
  );
}

export function FamilleQuadrilateres5() {
  const [angle, setAngle] = useState(60);
  const [cote, setCote] = useState(150);
  const [diagonales, setDiagonales] = useState(false);

  const h = 95;
  const rad = (angle * Math.PI) / 180;
  const dx = Math.cos(rad) * h;
  const dy = Math.sin(rad) * h;
  const x0 = 60;
  const y0 = 180;

  const pts = [
    { x: x0, y: y0 },
    { x: x0 + cote, y: y0 },
    { x: x0 + cote + dx, y: y0 - dy },
    { x: x0 + dx, y: y0 - dy },
  ];
  const p0 = pts[0] ?? { x: 0, y: 0 };
  const p1 = pts[1] ?? p0;
  const p2 = pts[2] ?? p0;
  const p3 = pts[3] ?? p0;
  const centre = { x: (p0.x + p2.x) / 2, y: (p0.y + p2.y) / 2 };

  const droit = Math.abs(angle - 90) < 3;
  const egal = Math.abs(cote - h) < 8;
  const nom = droit && egal ? "carré" : droit ? "rectangle" : egal ? "losange" : "parallélogramme";

  const diag1 = Math.hypot(p2.x - p0.x, p2.y - p0.y);
  const diag2 = Math.hypot(p3.x - p1.x, p3.y - p1.y);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={pts.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(" ")}
          fill="#dbeafe"
          stroke="#2563eb"
          strokeWidth="2.4"
        />
        {diagonales ? (
          <g>
            <line
              x1={p0.x}
              y1={p0.y}
              x2={p2.x}
              y2={p2.y}
              stroke="#b91c1c"
              strokeWidth="1.6"
              strokeDasharray="5 3"
            />
            <line
              x1={p1.x}
              y1={p1.y}
              x2={p3.x}
              y2={p3.y}
              stroke="#15803d"
              strokeWidth="1.6"
              strokeDasharray="5 3"
            />
            <circle cx={centre.x} cy={centre.y} r="4.5" fill="#7c3aed" />
          </g>
        ) : null}
        {droit ? (
          <rect
            x={x0}
            y={y0 - 12}
            width="12"
            height="12"
            fill="none"
            stroke="#b91c1c"
            strokeWidth="1.4"
          />
        ) : null}
        <text x="300" y="30" fontSize="13" fontWeight="700" fill="#1e3a8a">
          {nom}
        </text>
      </svg>

      <Ctrl label="angle (degrés)" value={angle} min={30} max={150} step={1} onChange={setAngle} />
      <Ctrl
        label="longueur du grand côté"
        value={cote}
        min={60}
        max={200}
        step={2}
        onChange={setCote}
      />

      <button type="button" onClick={() => setDiagonales((d) => !d)} className={BTN}>
        {diagonales ? "Cacher les diagonales" : "Montrer les diagonales"}
      </button>

      {diagonales ? (
        <div className="grid gap-2 sm:grid-cols-3">
          <Stat label="première diagonale" value={String(Math.round(diag1))} />
          <Stat label="seconde diagonale" value={String(Math.round(diag2))} />
          <Stat label="même milieu ?" value="oui" />
        </div>
      ) : null}

      <Verdict tone="ok">
        Tout part du parallélogramme. Un angle droit en fait un rectangle, des côtés consécutifs
        égaux en font un losange, les deux ensemble en font un carré. Un carré est donc aussi un
        rectangle, aussi un losange et aussi un parallélogramme, jamais l'inverse.
      </Verdict>

      <Verdict tone="warn">
        {diagonales
          ? droit && egal
            ? "Les diagonales sont égales et perpendiculaires : c'est la signature du carré."
            : droit
              ? "Les diagonales sont de même longueur : un parallélogramme dont les diagonales sont égales est un rectangle."
              : egal
                ? "Les diagonales sont perpendiculaires : un parallélogramme dont les diagonales sont perpendiculaires est un losange."
                : "Les diagonales se coupent en leur milieu, et cela suffit à prouver qu'il s'agit d'un parallélogramme. C'est la caractérisation la plus rapide à vérifier."
          : "Pour démontrer qu'une figure est un parallélogramme, quatre portes d'entrée existent, et une seule suffit. La plus commode est celle des diagonales."}
      </Verdict>
    </div>
  );
}

type FormeSym =
  | "parallelogramme"
  | "rectangle"
  | "losange"
  | "carre"
  | "trapeze-isocele"
  | "hexagone"
  | "triangle-isocele";

const AXES_FORME: Record<FormeSym, number> = {
  parallelogramme: 0,
  rectangle: 2,
  losange: 2,
  carre: 4,
  "trapeze-isocele": 1,
  hexagone: 6,
  "triangle-isocele": 1,
};

const CENTRE_FORME: Record<FormeSym, boolean> = {
  parallelogramme: true,
  rectangle: true,
  losange: true,
  carre: true,
  "trapeze-isocele": false,
  hexagone: true,
  "triangle-isocele": false,
};

const TRACE_FORME: Record<FormeSym, string> = {
  parallelogramme: "70,60 230,60 190,160 30,160",
  rectangle: "50,60 230,60 230,160 50,160",
  losange: "140,40 225,110 140,180 55,110",
  carre: "80,45 200,45 200,165 80,165",
  "trapeze-isocele": "95,60 185,60 225,160 55,160",
  hexagone: "140,35 205,72 205,148 140,185 75,148 75,72",
  "triangle-isocele": "140,40 215,170 65,170",
};

export function SymetriesPolygones() {
  const [forme, setForme] = useState<FormeSym>("parallelogramme");
  const [tourne, setTourne] = useState(false);
  const [axes, setAxes] = useState(false);

  const nbAxes = AXES_FORME[forme];
  const aCentre = CENTRE_FORME[forme];

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 280 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <g transform={tourne ? "rotate(180 140 110)" : undefined}>
          <polygon points={TRACE_FORME[forme]} fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
          <circle cx="155" cy="80" r="4" fill="#b91c1c" />
        </g>
        {axes && nbAxes > 0
          ? Array.from({ length: nbAxes }, (_, i) => {
              const a = (i * 180) / nbAxes;
              const r = (a * Math.PI) / 180;
              return (
                <line
                  key={i}
                  x1={140 - Math.cos(r) * 95}
                  y1={110 - Math.sin(r) * 95}
                  x2={140 + Math.cos(r) * 95}
                  y2={110 + Math.sin(r) * 95}
                  stroke="#b91c1c"
                  strokeWidth="1.4"
                  strokeDasharray="6 3"
                />
              );
            })
          : null}
        <circle cx="140" cy="110" r="3.5" fill="#0f172a" />
      </svg>

      <Choice<FormeSym>
        label="Figure"
        value={forme}
        onChange={(v) => {
          setForme(v);
          setTourne(false);
          setAxes(false);
        }}
        options={[
          { value: "parallelogramme", label: "parallélogramme" },
          { value: "rectangle", label: "rectangle" },
          { value: "losange", label: "losange" },
          { value: "carre", label: "carré" },
        ]}
      />
      <Choice<FormeSym>
        label="Ou bien"
        value={forme}
        onChange={(v) => {
          setForme(v);
          setTourne(false);
          setAxes(false);
        }}
        options={[
          { value: "trapeze-isocele", label: "trapèze isocèle" },
          { value: "hexagone", label: "hexagone régulier" },
          { value: "triangle-isocele", label: "triangle isocèle" },
        ]}
      />

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setTourne((t) => !t)}
          className={tourne ? BTN_ON : BTN}
        >
          Faire le demi-tour
        </button>
        <button type="button" onClick={() => setAxes((a) => !a)} className={axes ? BTN_ON : BTN}>
          Montrer les axes
        </button>
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="axes de symétrie" value={String(nbAxes)} />
        <Stat label="centre de symétrie" value={aCentre ? "oui" : "non"} />
      </div>

      <Verdict tone="ok">
        {aCentre
          ? "Le demi-tour ramène le contour sur lui-même : cette figure a un centre de symétrie. Le point rouge, lui, change de place, puisque c'est un point de la figure et non la figure."
          : "Le demi-tour ne ramène pas le contour sur lui-même : cette figure n'a pas de centre de symétrie."}
      </Verdict>

      <Verdict tone="warn">
        Avoir un axe et avoir un centre sont deux choses indépendantes. Le parallélogramme a un
        centre sans aucun axe, le triangle isocèle a un axe sans centre. Et un polygone régulier à n
        côtés a n axes, mais un centre seulement si n est pair.
      </Verdict>
    </div>
  );
}

export function AiresParallelogrammeTrapeze() {
  const [figure, setFigure] = useState<"parallelogramme" | "trapeze">("parallelogramme");
  const [B, setB] = useState(10);
  const [b, setb] = useState(6);
  const [h, setH] = useState(5);
  const [decoupe, setDecoupe] = useState(false);
  const [retourne, setRetourne] = useState(false);

  const ech = 22;
  const aire = figure === "parallelogramme" ? B * h : ((B + b) * h) / 2;
  const decalage = 40;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        {figure === "parallelogramme" ? (
          <g>
            <polygon
              points={`40,180 ${40 + B * ech},180 ${40 + B * ech + (decoupe ? 0 : decalage)},${180 - h * ech} ${40 + (decoupe ? 0 : decalage)},${180 - h * ech}`}
              fill="#dbeafe"
              stroke="#2563eb"
              strokeWidth="2"
            />
            {!decoupe ? (
              <g>
                <line
                  x1={40 + decalage}
                  y1={180 - h * ech}
                  x2={40 + decalage}
                  y2="180"
                  stroke="#b91c1c"
                  strokeWidth="1.6"
                  strokeDasharray="4 3"
                />
                <text x={44 + decalage} y={180 - (h * ech) / 2} fontSize="10" fill="#7f1d1d">
                  h = {h}
                </text>
              </g>
            ) : null}
            <text x={40 + (B * ech) / 2} y="196" textAnchor="middle" fontSize="10" fill="#1e3a8a">
              base = {B}
            </text>
          </g>
        ) : (
          <g>
            <polygon
              points={`40,180 ${40 + B * ech},180 ${40 + ((B + b) * ech) / 2},${180 - h * ech} ${40 + ((B - b) * ech) / 2},${180 - h * ech}`}
              fill="#dbeafe"
              stroke="#2563eb"
              strokeWidth="2"
            />
            {retourne ? (
              <polygon
                points={`${40 + B * ech},180 ${40 + B * ech + b * ech},180 ${40 + ((B + b) * ech) / 2 + ((B - b) * ech) / 2 + b * ech - b * ech},${180 - h * ech} ${40 + ((B + b) * ech) / 2},${180 - h * ech}`}
                fill="#dcfce7"
                stroke="#15803d"
                strokeWidth="2"
                opacity="0.85"
              />
            ) : null}
            <text x={40 + (B * ech) / 2} y="196" textAnchor="middle" fontSize="10" fill="#1e3a8a">
              grande base = {B}
            </text>
            <text
              x={40 + (B * ech) / 2}
              y={176 - h * ech}
              textAnchor="middle"
              fontSize="10"
              fill="#1e3a8a"
            >
              petite base = {b}
            </text>
          </g>
        )}
      </svg>

      <Choice<"parallelogramme" | "trapeze">
        label="Figure"
        value={figure}
        onChange={(v) => {
          setFigure(v);
          setDecoupe(false);
          setRetourne(false);
        }}
        options={[
          { value: "parallelogramme", label: "parallélogramme" },
          { value: "trapeze", label: "trapèze" },
        ]}
      />

      <Ctrl
        label={figure === "trapeze" ? "grande base B" : "base"}
        value={B}
        min={4}
        max={13}
        step={1}
        onChange={setB}
      />
      {figure === "trapeze" ? (
        <Ctrl label="petite base b" value={b} min={1} max={12} step={1} onChange={setb} />
      ) : null}
      <Ctrl label="hauteur h" value={h} min={2} max={7} step={1} onChange={setH} />

      <Stat label="aire" value={`${fr(aire)} unités d'aire`} />

      {figure === "parallelogramme" ? (
        <div className="space-y-2">
          <button type="button" onClick={() => setDecoupe((d) => !d)} className={BTN}>
            {decoupe
              ? "Remettre le triangle à droite"
              : "Découper le triangle et le glisser à gauche"}
          </button>
          <Verdict tone={decoupe ? "ok" : "warn"}>
            {decoupe
              ? `Le parallélogramme est devenu un rectangle de mêmes base et hauteur. Rien n'a été ajouté ni enlevé, donc son aire valait déjà base × hauteur, soit ${B} × ${h} = ${fr(aire)}.`
              : "La hauteur est le trait rouge, perpendiculaire aux deux bases, jamais le côté oblique. C'est l'erreur qui coûte le plus de points."}
          </Verdict>
        </div>
      ) : (
        <div className="space-y-2">
          <button type="button" onClick={() => setRetourne((r) => !r)} className={BTN}>
            {retourne ? "Enlever le second trapèze" : "Ajouter un second trapèze retourné"}
          </button>
          <Verdict tone={retourne ? "ok" : "warn"}>
            {retourne
              ? `Les deux trapèzes forment un parallélogramme de base ${B} + ${b} = ${B + b} et de hauteur ${h}. Le trapèze en est la moitié, d'où la formule (B + b) × h ÷ 2 = ${fr(aire)}.`
              : `L'aire vaut (${B} + ${b}) × ${h} ÷ 2 = ${fr(aire)}, autrement dit la moyenne des deux bases multipliée par la hauteur. Ajoute un second trapèze retourné pour voir pourquoi.`}
          </Verdict>
        </div>
      )}
    </div>
  );
}

/* ================================================================== */
/* Chapitre 10 : les symétries et leurs propriétés                     */
/* ================================================================== */

type Pt = { x: number; y: number };

const TRIANGLE: ReadonlyArray<Pt> = [
  { x: 70, y: 55 },
  { x: 70, y: 125 },
  { x: 160, y: 125 },
];

function cheminPts(pts: ReadonlyArray<Pt>): string {
  return (
    pts.map((p, i) => `${i === 0 ? "M" : "L"} ${p.x.toFixed(1)} ${p.y.toFixed(1)}`).join(" ") + " Z"
  );
}

export function SymetriesConservation() {
  const [type, setType] = useState<"centrale" | "orthogonale">("centrale");
  const [mesure, setMesure] = useState<"longueurs" | "angles" | "aire">("longueurs");

  const cx = 250;
  const cy = 95;
  const axe = 210;
  const image =
    type === "centrale"
      ? TRIANGLE.map((p) => ({ x: 2 * cx - p.x, y: 2 * cy - p.y }))
      : TRIANGLE.map((p) => ({ x: 2 * axe - p.x, y: p.y }));

  const p0 = TRIANGLE[0] ?? { x: 0, y: 0 };
  const p1 = TRIANGLE[1] ?? p0;
  const p2 = TRIANGLE[2] ?? p0;
  const ab = Math.hypot(p1.x - p0.x, p1.y - p0.y);
  const bc = Math.hypot(p2.x - p1.x, p2.y - p1.y);
  const aire = Math.abs((p1.x - p0.x) * (p2.y - p0.y) - (p2.x - p0.x) * (p1.y - p0.y)) / 2;

  const lignes: Record<typeof mesure, ReadonlyArray<readonly [string, string, string]>> = {
    longueurs: [
      ["AB", String(Math.round(ab)), String(Math.round(ab))],
      ["BC", String(Math.round(bc)), String(Math.round(bc))],
    ],
    angles: [
      ["angle en B", "90°", "90°"],
      ["angle en A", "38°", "38°"],
    ],
    aire: [["aire", String(Math.round(aire)), String(Math.round(aire))]],
  };

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 190" width="100%" height="190" xmlns="http://www.w3.org/2000/svg">
        {type === "orthogonale" ? (
          <line x1={axe} y1="10" x2={axe} y2="180" stroke="#b91c1c" strokeWidth="2" />
        ) : (
          <circle cx={cx} cy={cy} r="5" fill="#b91c1c" />
        )}
        <path d={cheminPts(TRIANGLE)} fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
        <path d={cheminPts(image)} fill="#dcfce7" stroke="#15803d" strokeWidth="2" />
        <text x="72" y="48" fontSize="11" fontWeight="700" fill="#1e3a8a">
          A
        </text>
        <text x="58" y="132" fontSize="11" fontWeight="700" fill="#1e3a8a">
          B
        </text>
        <text x="164" y="136" fontSize="11" fontWeight="700" fill="#1e3a8a">
          C
        </text>
      </svg>

      <Choice<"centrale" | "orthogonale">
        label="Symétrie"
        value={type}
        onChange={setType}
        options={[
          { value: "centrale", label: "centrale (demi-tour)" },
          { value: "orthogonale", label: "orthogonale (miroir)" },
        ]}
      />

      <Choice<"longueurs" | "angles" | "aire">
        label="Ce qu'on mesure"
        value={mesure}
        onChange={setMesure}
        options={[
          { value: "longueurs", label: "longueurs" },
          { value: "angles", label: "angles" },
          { value: "aire", label: "aire" },
        ]}
      />

      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-center text-sm">
          <thead>
            <tr className="border-b border-border">
              <th className="px-3 py-2 text-xs text-muted-foreground">grandeur</th>
              <th className="px-3 py-2 text-xs font-semibold text-foreground">figure bleue</th>
              <th className="px-3 py-2 text-xs font-semibold text-foreground">son image</th>
            </tr>
          </thead>
          <tbody>
            {lignes[mesure].map((l) => (
              <tr key={l[0]}>
                <td className="px-3 py-2 text-xs text-muted-foreground">{l[0]}</td>
                <td className="px-3 py-2 text-foreground">{l[1]}</td>
                <td className="px-3 py-2 text-foreground">{l[2]}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      <Verdict tone="ok">
        Les deux colonnes sont identiques. Les symétries conservent les longueurs, les angles, les
        aires, l'alignement, le parallélisme et l'orthogonalité. La seule chose qui change, c'est la
        position.
      </Verdict>

      <Verdict tone="warn">
        {type === "orthogonale"
          ? "La symétrie orthogonale retourne la figure comme un miroir : le sens de parcours des sommets s'inverse."
          : "La symétrie centrale fait tourner la figure d'un demi-tour. Ce n'est pas un miroir, et c'est la confusion la plus courante au BEPC."}
      </Verdict>
    </div>
  );
}

type Morceau = { texte: string; role: "correspondance" | "propriete" | "conclusion" | "piege" };

const MORCEAUX: ReadonlyArray<Morceau> = [
  {
    texte: "Par la symétrie de centre O, le segment [AB] a pour image [A'B'].",
    role: "correspondance",
  },
  { texte: "Or la symétrie centrale conserve les distances.", role: "propriete" },
  { texte: "Donc A'B' = AB = 5 cm.", role: "conclusion" },
  { texte: "Je mesure [A'B'] sur la figure et je trouve 5 cm.", role: "piege" },
];

const ORDRE: ReadonlyArray<Morceau["role"]> = ["correspondance", "propriete", "conclusion"];

export function TableauCorrespondance() {
  const [choisis, setChoisis] = useState<ReadonlyArray<number>>([]);

  const attendu = ORDRE[choisis.length];
  const fini = choisis.length === ORDRE.length;

  function proposer(i: number) {
    const m = MORCEAUX[i];
    if (!m) return;
    if (m.role === attendu) setChoisis((c) => [...c, i]);
  }

  const dernierRefus = (i: number) => {
    const m = MORCEAUX[i];
    return m ? m.role !== attendu && !choisis.includes(i) : false;
  };

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-3 text-sm">
        <p className="mb-2 text-xs font-semibold text-foreground">La rédaction en cours</p>
        {choisis.length === 0 ? (
          <p className="text-muted-foreground">
            Rien encore. Commence par dire ce qui correspond à quoi.
          </p>
        ) : (
          choisis.map((i) => (
            <p key={i} className="text-foreground">
              {MORCEAUX[i]?.texte ?? ""}
            </p>
          ))
        )}
      </div>

      <p className="text-sm text-muted-foreground">
        {fini
          ? "La justification est complète."
          : attendu === "correspondance"
            ? "Étape 1 : la correspondance."
            : attendu === "propriete"
              ? "Étape 2 : la propriété de conservation."
              : "Étape 3 : la conclusion."}
      </p>

      <div className="space-y-2">
        {MORCEAUX.map((m, i) => (
          <button
            key={i}
            type="button"
            disabled={choisis.includes(i) || fini}
            onClick={() => proposer(i)}
            className={
              choisis.includes(i)
                ? "w-full rounded-lg border border-emerald-500/40 bg-emerald-500/10 px-3 py-2 text-left text-xs text-foreground"
                : "w-full rounded-lg border border-border px-3 py-2 text-left text-xs text-foreground"
            }
          >
            {m.texte}
            {dernierRefus(i) && m.role === "piege" ? (
              <span className="block pt-1 text-[11px] text-rose-600">
                Mesurer ne démontre rien : une mesure peut être fausse, et elle ne vaut que pour
                cette figure.
              </span>
            ) : null}
          </button>
        ))}
      </div>

      {fini ? (
        <div className="space-y-2">
          <Verdict tone="ok">
            Correspondance, propriété, conclusion. C'est ce triplet que le barème récompense, et il
            vaut pour toutes les justifications de géométrie.
          </Verdict>
          <button type="button" onClick={() => setChoisis([])} className={BTN}>
            Recommencer
          </button>
        </div>
      ) : (
        <Verdict tone="warn">
          Les morceaux posés dans le désordre sont refusés. L'ordre fait partie de la démonstration.
        </Verdict>
      )}
    </div>
  );
}

type Cas = { nom: string; axes: number; centre: boolean; trace: string; mot: string };

const CAS: ReadonlyArray<Cas> = [
  {
    nom: "le losange",
    axes: 2,
    centre: true,
    trace: "140,35 220,110 140,185 60,110",
    mot: "Ses deux axes sont ses diagonales, et son centre est leur point d'intersection.",
  },
  {
    nom: "le triangle isocèle",
    axes: 1,
    centre: false,
    trace: "140,38 215,175 65,175",
    mot: "Son axe est la médiatrice de sa base. Un demi-tour le mettrait la pointe en bas, donc pas de centre.",
  },
  {
    nom: "le parallélogramme quelconque",
    axes: 0,
    centre: true,
    trace: "75,65 235,65 200,165 40,165",
    mot: "Il a un centre, l'intersection des diagonales, mais aucun axe. C'est le cas qui surprend le plus.",
  },
  {
    nom: "le rectangle",
    axes: 2,
    centre: true,
    trace: "50,65 230,65 230,165 50,165",
    mot: "Deux axes, les médiatrices de ses côtés, et un centre. Attention, ses diagonales ne sont pas des axes.",
  },
  {
    nom: "le triangle quelconque",
    axes: 0,
    centre: false,
    trace: "90,45 240,110 60,175",
    mot: "Ni axe ni centre, et c'est le cas le plus fréquent.",
  },
];

const CAS_VIDE: Cas = { nom: "", axes: 0, centre: false, trace: "", mot: "" };

export function AxesCentresConfiguration() {
  const [rang, setRang] = useState(0);
  const [pariAxe, setPariAxe] = useState<boolean | null>(null);
  const [pariCentre, setPariCentre] = useState<boolean | null>(null);
  const [verifie, setVerifie] = useState(false);

  const c = CAS[rang] ?? CAS_VIDE;
  const axeOk = pariAxe === c.axes > 0;
  const centreOk = pariCentre === c.centre;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 280 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <polygon points={c.trace} fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
        {verifie && c.axes > 0
          ? Array.from({ length: c.axes }, (_, i) => {
              const a = (i * 180) / c.axes;
              const r = (a * Math.PI) / 180;
              return (
                <line
                  key={i}
                  x1={140 - Math.cos(r) * 100}
                  y1={110 - Math.sin(r) * 100}
                  x2={140 + Math.cos(r) * 100}
                  y2={110 + Math.sin(r) * 100}
                  stroke="#b91c1c"
                  strokeWidth="1.4"
                  strokeDasharray="6 3"
                />
              );
            })
          : null}
        {verifie && c.centre ? <circle cx="140" cy="110" r="5" fill="#7c3aed" /> : null}
      </svg>

      <p className="text-sm font-semibold text-foreground">{c.nom}</p>

      <div className="grid gap-2 sm:grid-cols-2">
        <Choice<"oui" | "non">
          label="un axe de symétrie ?"
          value={pariAxe === null ? "non" : pariAxe ? "oui" : "non"}
          onChange={(v) => setPariAxe(v === "oui")}
          options={[
            { value: "oui", label: "oui" },
            { value: "non", label: "non" },
          ]}
        />
        <Choice<"oui" | "non">
          label="un centre de symétrie ?"
          value={pariCentre === null ? "non" : pariCentre ? "oui" : "non"}
          onChange={(v) => setPariCentre(v === "oui")}
          options={[
            { value: "oui", label: "oui" },
            { value: "non", label: "non" },
          ]}
        />
      </div>

      {!verifie ? (
        <button
          type="button"
          disabled={pariAxe === null || pariCentre === null}
          onClick={() => setVerifie(true)}
          className={BTN}
        >
          Vérifier
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone={axeOk && centreOk ? "ok" : "bad"}>
            {c.axes === 0 ? "Aucun axe" : c.axes === 1 ? "Un axe" : `${c.axes} axes`}, et{" "}
            {c.centre ? "un centre" : "aucun centre"}. {c.mot}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % CAS.length);
              setPariAxe(null);
              setPariCentre(null);
              setVerifie(false);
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
