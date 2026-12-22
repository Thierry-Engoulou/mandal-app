import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 2nde C : produit scalaire, droites et cercles, transformations, espace. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */

export function ProduitScalaireExpressions() {
  const [ux, setUx] = useState(3);
  const [uy, setUy] = useState(-2);
  const [vx, setVx] = useState(4);
  const [vy, setVy] = useState(6);

  const analytique = ux * vx + uy * vy;
  const nu = Math.hypot(ux, uy);
  const nv = Math.hypot(vx, vy);
  const cos = nu * nv === 0 ? 0 : analytique / (nu * nv);
  const angle = (Math.acos(Math.max(-1, Math.min(1, cos))) * 180) / Math.PI;
  const trigo = nu * nv * cos;
  const normeDiff = Math.hypot(ux - vx, uy - vy);
  const parNormes = (nu * nu + nv * nv - normeDiff * normeDiff) / 2;
  const projete = (analytique / (nu * nu || 1)) * (nu * nu);
  const orthogonaux = Math.abs(analytique) < 0.001;

  const ox = 160;
  const oy = 110;
  const e = 14;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 205" width="100%" height="205" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1={oy} x2="330" y2={oy} stroke="#cbd5e1" strokeWidth="1.2" />
        <line x1={ox} y1="12" x2={ox} y2="195" stroke="#cbd5e1" strokeWidth="1.2" />
        <line
          x1={ox}
          y1={oy}
          x2={ox + ux * e}
          y2={oy - uy * e}
          stroke="#2563eb"
          strokeWidth="2.6"
        />
        <line
          x1={ox}
          y1={oy}
          x2={ox + vx * e}
          y2={oy - vy * e}
          stroke="#15803d"
          strokeWidth="2.6"
        />
        <circle cx={ox} cy={oy} r="3.5" fill="#0f172a" />
        <text x={ox + ux * e + 5} y={oy - uy * e} fontSize="11" fontWeight="700" fill="#1e3a8a">
          u
        </text>
        <text x={ox + vx * e + 5} y={oy - vy * e} fontSize="11" fontWeight="700" fill="#14532d">
          v
        </text>
        {orthogonaux ? (
          <rect
            x={ox + (ux * e) / 5}
            y={oy - (uy * e) / 5 - 10}
            width="10"
            height="10"
            fill="none"
            stroke="#b91c1c"
            strokeWidth="1.2"
          />
        ) : null}
        <text x="300" y="36" fontSize="10" fill="#475569">
          angle : {fr(angle, 1)}°
        </text>
      </svg>

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl label="abscisse de u" value={ux} min={-6} max={6} step={1} onChange={setUx} />
        <Ctrl label="ordonnée de u" value={uy} min={-6} max={6} step={1} onChange={setUy} />
        <Ctrl label="abscisse de v" value={vx} min={-6} max={6} step={1} onChange={setVx} />
        <Ctrl label="ordonnée de v" value={vy} min={-6} max={6} step={1} onChange={setVy} />
      </div>

      <div className="overflow-x-auto rounded-lg border border-border">
        <table className="w-full text-left text-xs">
          <tbody>
            <tr className="border-b border-border">
              <td className="px-3 py-2 text-muted-foreground">analytique, xx' + yy'</td>
              <td className="px-3 py-2 font-mono font-semibold text-foreground">
                {fr(analytique)}
              </td>
            </tr>
            <tr className="border-b border-border">
              <td className="px-3 py-2 text-muted-foreground">
                trigonométrique, normes et cosinus
              </td>
              <td className="px-3 py-2 font-mono font-semibold text-foreground">{fr(trigo)}</td>
            </tr>
            <tr className="border-b border-border">
              <td className="px-3 py-2 text-muted-foreground">par les normes</td>
              <td className="px-3 py-2 font-mono font-semibold text-foreground">{fr(parNormes)}</td>
            </tr>
            <tr>
              <td className="px-3 py-2 text-muted-foreground">carré scalaire de u</td>
              <td className="px-3 py-2 font-mono font-semibold text-foreground">{fr(projete)}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <Verdict tone="ok">
        Les trois premières expressions donnent le même nombre, {fr(analytique)}. Le choix dépend
        des données : coordonnées connues, ou longueurs et angle, ou normes seules.
      </Verdict>

      <Verdict tone={orthogonaux ? "ok" : "warn"}>
        {orthogonaux
          ? "Le produit scalaire est nul, donc les deux vecteurs sont orthogonaux. C'est le test le plus rapide de la perpendicularité."
          : `Le produit scalaire vaut ${fr(analytique)}, différent de zéro : les vecteurs ne sont pas orthogonaux. Son signe dit si l'angle est aigu ou obtus.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Ne confonds pas avec le déterminant, qui vaut {fr(ux * vy - vx * uy)} ici et qui teste la
        colinéarité, pas l'orthogonalité.
      </p>
    </div>
  );
}

export function RelationsMetriquesTriangle() {
  const [b, setB] = useState(5);
  const [c, setC] = useState(8);
  const [angleA, setAngleA] = useState(60);

  const rad = (angleA * Math.PI) / 180;
  const a = Math.sqrt(b * b + c * c - 2 * b * c * Math.cos(rad));
  const aire = 0.5 * b * c * Math.sin(rad);
  const R = a === 0 ? 0 : a / (2 * Math.sin(rad));
  const pythagore = Math.sqrt(b * b + c * c);
  const droit = Math.abs(angleA - 90) < 1;

  const ech = 17;
  const ax = 70;
  const ay = 175;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 205" width="100%" height="205" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={`${ax},${ay} ${ax + c * ech},${ay} ${ax + Math.cos(rad) * b * ech},${ay - Math.sin(rad) * b * ech}`}
          fill="#eff6ff"
          stroke="#2563eb"
          strokeWidth="2"
        />
        {droit ? (
          <rect
            x={ax}
            y={ay - 12}
            width="12"
            height="12"
            fill="none"
            stroke="#b91c1c"
            strokeWidth="1.3"
          />
        ) : null}
        <text x={ax - 14} y={ay + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={ax + c * ech + 6} y={ay + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text
          x={ax + Math.cos(rad) * b * ech - 4}
          y={ay - Math.sin(rad) * b * ech - 9}
          fontSize="11"
          fontWeight="700"
          fill="#0f172a"
        >
          C
        </text>
        <text x={ax + (c * ech) / 2} y={ay + 18} textAnchor="middle" fontSize="10" fill="#1e3a8a">
          c = {c}
        </text>
        <text x="290" y="36" fontSize="10" fill="#475569">
          a = {fr(a)}
        </text>
        <text x="290" y="54" fontSize="10" fill="#475569">
          aire = {fr(aire)}
        </text>
      </svg>

      <Ctrl label="côté b, soit AC" value={b} min={2} max={10} step={1} onChange={setB} />
      <Ctrl label="côté c, soit AB" value={c} min={2} max={12} step={1} onChange={setC} />
      <Ctrl
        label="angle A (degrés)"
        value={angleA}
        min={15}
        max={165}
        step={1}
        onChange={setAngleA}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="côté a par Al-Kashi" value={fr(a)} />
        <Stat label="aire" value={fr(aire)} />
        <Stat label="rayon circonscrit" value={fr(R)} />
      </div>

      <Verdict tone="ok">
        Al-Kashi : a² = {b}² + {c}² − 2 × {b} × {c} × cos({angleA}°) = {fr(a * a)}, donc a = {fr(a)}
        .
      </Verdict>

      <Verdict tone={droit ? "ok" : "warn"}>
        {droit
          ? `L'angle A vaut 90 degrés, donc le cosinus s'annule et Al-Kashi redevient exactement Pythagore : a vaut ${fr(pythagore)}.`
          : `Avec un angle droit, le terme correctif disparaîtrait et a vaudrait ${fr(pythagore)}. Règle l'angle sur 90 pour le vérifier.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Choisis la formule selon les données. Deux côtés et l'angle entre eux appellent Al-Kashi. Un
        côté et deux angles appellent la loi des sinus. Une médiane appelle le théorème de la
        médiane.
      </p>
    </div>
  );
}

export function DroiteEquations2c() {
  const [x0, setX0] = useState(1);
  const [y0, setY0] = useState(2);
  const [a, setA] = useState(3);
  const [b, setB] = useState(-1);
  const [t, setT] = useState(0);

  const u = b;
  const v = -a;
  const w = -(u * x0 + v * y0);

  const px = (p: number) => 180 + p * 30;
  const py = (p: number) => 110 - p * 24;

  const mx = x0 + a * t;
  const my = y0 + b * t;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 205" width="100%" height="205" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1={py(0)} x2="358" y2={py(0)} stroke="#cbd5e1" strokeWidth="1.2" />
        <line x1={px(0)} y1="12" x2={px(0)} y2="195" stroke="#cbd5e1" strokeWidth="1.2" />
        <line
          x1={px(x0 - a * 4)}
          y1={py(y0 - b * 4)}
          x2={px(x0 + a * 4)}
          y2={py(y0 + b * 4)}
          stroke="#2563eb"
          strokeWidth="2.2"
        />
        <circle cx={px(x0)} cy={py(y0)} r="5" fill="#15803d" />
        <text x={px(x0) + 7} y={py(y0) - 7} fontSize="10" fontWeight="700" fill="#14532d">
          A
        </text>
        <circle cx={px(mx)} cy={py(my)} r="5.5" fill="#b91c1c" />
        <text x={px(mx) + 7} y={py(my) + 14} fontSize="10" fontWeight="700" fill="#7f1d1d">
          M({fr(mx, 1)} ; {fr(my, 1)})
        </text>
        <line
          x1={px(x0)}
          y1={py(y0)}
          x2={px(x0 + a)}
          y2={py(y0 + b)}
          stroke="#ca8a04"
          strokeWidth="2.4"
        />
        <text x={px(x0 + a) + 4} y={py(y0 + b)} fontSize="10" fontWeight="700" fill="#92400e">
          u
        </text>
      </svg>

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl label="abscisse de A" value={x0} min={-4} max={5} step={1} onChange={setX0} />
        <Ctrl label="ordonnée de A" value={y0} min={-3} max={4} step={1} onChange={setY0} />
        <Ctrl
          label="abscisse du directeur"
          value={a}
          min={-4}
          max={4}
          step={1}
          onChange={(x) => setA(x === 0 && b === 0 ? 1 : x)}
        />
        <Ctrl
          label="ordonnée du directeur"
          value={b}
          min={-4}
          max={4}
          step={1}
          onChange={(x) => setB(x === 0 && a === 0 ? 1 : x)}
        />
      </div>

      <Ctrl label="paramètre t" value={t} min={-3} max={3} step={0.25} onChange={setT} />

      <div className="rounded-lg border border-border bg-secondary/40 p-3 text-center font-mono text-xs text-foreground">
        <div>
          paramétrique : x = {x0} + {a}t et y = {y0} + {b}t
        </div>
        <div className="mt-1">
          cartésienne : {u}x {v >= 0 ? "+" : "−"} {Math.abs(v)}y {w >= 0 ? "+" : "−"} {Math.abs(w)}{" "}
          = 0
        </div>
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="vecteur directeur" value={`(${a} ; ${b})`} />
        <Stat label="vecteur normal" value={`(${u} ; ${v})`} />
      </div>

      <Verdict tone="ok">
        Pour t égal à zéro, le point M est confondu avec A. Chaque valeur du paramètre donne un
        point de la droite, et t parcourt tous les réels.
      </Verdict>

      <Verdict tone="warn">
        Dans l'équation cartésienne, les coefficients de x et de y donnent directement un vecteur
        normal, perpendiculaire à la droite. Le vecteur directeur s'obtient en échangeant les deux
        et en changeant un signe.
      </Verdict>
    </div>
  );
}

export function CercleEquation2c() {
  const [a, setA] = useState(3);
  const [b, setB] = useState(-2);
  const [R, setR] = useState(5);
  const [etape, setEtape] = useState(0);
  const [droiteY, setDroiteY] = useState(0);

  const c = a * a + b * b - R * R;
  const distance = Math.abs(b - droiteY);
  const points = distance > R ? 0 : distance === R ? 1 : 2;

  const px = (v: number) => 180 + v * 17;
  const py = (v: number) => 110 - v * 17;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 205" width="100%" height="205" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1={py(0)} x2="358" y2={py(0)} stroke="#cbd5e1" strokeWidth="1.2" />
        <line x1={px(0)} y1="12" x2={px(0)} y2="195" stroke="#cbd5e1" strokeWidth="1.2" />
        <circle cx={px(a)} cy={py(b)} r={R * 17} fill="#eff6ff" stroke="#2563eb" strokeWidth="2" />
        <circle cx={px(a)} cy={py(b)} r="4" fill="#b91c1c" />
        <text x={px(a) + 7} y={py(b) - 7} fontSize="10" fontWeight="700" fill="#7f1d1d">
          Ω({a} ; {b})
        </text>
        <line x1="20" y1={py(droiteY)} x2="358" y2={py(droiteY)} stroke="#15803d" strokeWidth="2" />
        <text x="330" y={py(droiteY) - 6} fontSize="9" fill="#14532d">
          y = {droiteY}
        </text>
      </svg>

      <Ctrl
        label="abscisse du centre"
        value={a}
        min={-6}
        max={8}
        step={1}
        onChange={(v) => {
          setA(v);
          setEtape(0);
        }}
      />
      <Ctrl
        label="ordonnée du centre"
        value={b}
        min={-5}
        max={5}
        step={1}
        onChange={(v) => {
          setB(v);
          setEtape(0);
        }}
      />
      <Ctrl
        label="rayon"
        value={R}
        min={1}
        max={7}
        step={1}
        onChange={(v) => {
          setR(v);
          setEtape(0);
        }}
      />
      <Ctrl
        label="droite horizontale y ="
        value={droiteY}
        min={-6}
        max={6}
        step={1}
        onChange={setDroiteY}
      />

      <div className="rounded-lg border border-border bg-secondary/40 p-3 text-center font-mono text-xs text-foreground">
        <div>
          (x {a >= 0 ? "−" : "+"} {Math.abs(a)})² + (y {b >= 0 ? "−" : "+"} {Math.abs(b)})² ={" "}
          {R * R}
        </div>
        {etape >= 1 ? (
          <div className="mt-1">
            x² + y² − {2 * a}x − {2 * b}y {c >= 0 ? "+" : "−"} {Math.abs(c)} = 0
          </div>
        ) : null}
      </div>

      <button type="button" onClick={() => setEtape(etape === 0 ? 1 : 0)} className={BTN}>
        {etape === 0 ? "Développer l'équation" : "Revenir à la forme réduite"}
      </button>

      <Stat label="points communs avec la droite" value={String(points)} />

      <Verdict tone="ok">
        L'équation traduit simplement que la distance au centre vaut R, élevée au carré pour
        supprimer la racine. Pour revenir du développé au réduit, on complète les carrés en x et en
        y.
      </Verdict>

      <Verdict tone={points === 1 ? "ok" : "warn"}>
        {points === 0
          ? `La distance du centre à la droite vaut ${distance}, ce qui dépasse le rayon ${R} : aucune intersection. Le système n'aurait pas de solution réelle.`
          : points === 1
            ? "La distance égale exactement le rayon : la droite est tangente, et le système a une solution double."
            : `La distance vaut ${distance}, inférieure au rayon : la droite coupe le cercle en deux points, et le système a deux solutions.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Attention au signe : dans (y + 2)², l'ordonnée du centre est −2, et non +2. C'est l'erreur
        de lecture la plus fréquente.
      </p>
    </div>
  );
}

type Isometrie = "symetrie-axiale" | "symetrie-centrale" | "translation" | "rotation";

export function IsometriesPlan() {
  const [iso, setIso] = useState<Isometrie>("rotation");
  const [angle, setAngle] = useState(70);

  const forme: ReadonlyArray<readonly [number, number]> = [
    [120, 70],
    [175, 62],
    [182, 110],
    [128, 118],
  ];
  const cx = 200;
  const cy = 120;
  const axe = 200;

  const image = forme.map((p) => {
    if (iso === "symetrie-axiale") return [2 * axe - p[0], p[1]] as const;
    if (iso === "symetrie-centrale") return [2 * cx - p[0], 2 * cy - p[1]] as const;
    if (iso === "translation") return [p[0] + 110, p[1] + 35] as const;
    const r = (angle * Math.PI) / 180;
    const dx = p[0] - cx;
    const dy = p[1] - cy;
    return [
      cx + dx * Math.cos(r) - dy * Math.sin(r),
      cy + dx * Math.sin(r) + dy * Math.cos(r),
    ] as const;
  });

  const fixe: Record<Isometrie, string> = {
    "symetrie-axiale": "tout l'axe reste fixe",
    "symetrie-centrale": "seul le centre reste fixe",
    translation: "aucun point fixe",
    rotation: "seul le centre reste fixe",
  };

  const retourne = iso === "symetrie-axiale";

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        {iso === "symetrie-axiale" ? (
          <line
            x1={axe}
            y1="10"
            x2={axe}
            y2="205"
            stroke="#b91c1c"
            strokeWidth="1.8"
            strokeDasharray="5 3"
          />
        ) : null}
        {iso === "symetrie-centrale" || iso === "rotation" ? (
          <circle cx={cx} cy={cy} r="4.5" fill="#b91c1c" />
        ) : null}
        <polygon
          points={forme.map((p) => `${p[0]},${p[1]}`).join(" ")}
          fill="#dbeafe"
          stroke="#2563eb"
          strokeWidth="2"
        />
        <polygon
          points={image.map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`).join(" ")}
          fill="#dcfce7"
          stroke="#15803d"
          strokeWidth="2"
        />
        <circle cx={(forme[0] ?? [0, 0])[0]} cy={(forme[0] ?? [0, 0])[1]} r="4" fill="#1e3a8a" />
        <circle cx={(image[0] ?? [0, 0])[0]} cy={(image[0] ?? [0, 0])[1]} r="4" fill="#14532d" />
      </svg>

      <Choice<Isometrie>
        label="Isométrie"
        value={iso}
        onChange={setIso}
        options={[
          { value: "symetrie-axiale", label: "symétrie orthogonale" },
          { value: "symetrie-centrale", label: "symétrie centrale" },
          { value: "translation", label: "translation" },
          { value: "rotation", label: "rotation" },
        ]}
      />

      {iso === "rotation" ? (
        <Ctrl
          label="angle de rotation (degrés)"
          value={angle}
          min={-180}
          max={180}
          step={5}
          onChange={setAngle}
        />
      ) : null}

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="points fixes" value={fixe[iso]} />
        <Stat label="sens de parcours" value={retourne ? "inversé" : "conservé"} />
      </div>

      <Verdict tone="ok">
        Les quatre isométries conservent les distances, les angles, l'alignement, le parallélisme,
        les aires et les cercles. Elles se distinguent par leurs points fixes et par le sens de
        parcours.
      </Verdict>

      <Verdict tone="warn">
        {iso === "rotation" && Math.abs(Math.abs(angle) - 180) < 3
          ? "Avec un angle de 180 degrés, la rotation se confond avec la symétrie centrale. C'est le même mouvement."
          : "Le point bleu et le point vert se correspondent : suis-le pour voir si la figure a glissé, tourné, ou été retournée."}
      </Verdict>
    </div>
  );
}

export function HomothetieCheminMinimum() {
  const [k, setK] = useState(2);
  const [mode, setMode] = useState<"homothetie" | "chemin">("homothetie");
  const [bx, setBx] = useState(280);

  const ox = 90;
  const oy = 120;
  const forme: ReadonlyArray<readonly [number, number]> = [
    [140, 90],
    [180, 80],
    [185, 118],
  ];
  const image = forme.map((p) => [ox + (p[0] - ox) * k, oy + (p[1] - oy) * k] as const);

  const aireDepart = 5;
  const aireImage = aireDepart * k * k;

  const yd = 175;
  const ax2 = 90;
  const ay2 = 55;
  const by2 = 90;
  const bPrime = { x: bx, y: 2 * yd - by2 };
  const tx = ax2 + ((bPrime.x - ax2) * (yd - ay2)) / (bPrime.y - ay2);

  return (
    <div className="space-y-3">
      {mode === "homothetie" ? (
        <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
          <polygon
            points={forme.map((p) => `${p[0]},${p[1]}`).join(" ")}
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="2"
          />
          <polygon
            points={image.map((p) => `${p[0].toFixed(1)},${p[1].toFixed(1)}`).join(" ")}
            fill="#dcfce7"
            fillOpacity="0.6"
            stroke="#15803d"
            strokeWidth="2"
          />
          {forme.map((p, i) => {
            const q = image[i] ?? p;
            return (
              <line
                key={i}
                x1={ox}
                y1={oy}
                x2={q[0]}
                y2={q[1]}
                stroke="#cbd5e1"
                strokeWidth="1"
                strokeDasharray="4 3"
              />
            );
          })}
          <circle cx={ox} cy={oy} r="5" fill="#b91c1c" />
          <text x={ox - 16} y={oy + 5} fontSize="11" fontWeight="700" fill="#7f1d1d">
            O
          </text>
        </svg>
      ) : (
        <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
          <line x1="20" y1={yd} x2="360" y2={yd} stroke="#334155" strokeWidth="2" />
          <text x="330" y={yd + 18} fontSize="10" fill="#475569">
            (d)
          </text>
          <circle cx={ax2} cy={ay2} r="5" fill="#2563eb" />
          <text x={ax2 - 4} y={ay2 - 9} fontSize="11" fontWeight="700" fill="#1e3a8a">
            A
          </text>
          <circle cx={bx} cy={by2} r="5" fill="#15803d" />
          <text x={bx - 4} y={by2 - 9} fontSize="11" fontWeight="700" fill="#14532d">
            B
          </text>
          <circle cx={bPrime.x} cy={bPrime.y} r="5" fill="#94a3b8" />
          <text x={bPrime.x + 7} y={bPrime.y + 4} fontSize="10" fill="#475569">
            B symétrique
          </text>
          <line
            x1={ax2}
            y1={ay2}
            x2={bPrime.x}
            y2={bPrime.y}
            stroke="#cbd5e1"
            strokeWidth="1.4"
            strokeDasharray="5 3"
          />
          <line x1={ax2} y1={ay2} x2={tx} y2={yd} stroke="#b91c1c" strokeWidth="2.4" />
          <line x1={tx} y1={yd} x2={bx} y2={by2} stroke="#b91c1c" strokeWidth="2.4" />
          <circle cx={tx} cy={yd} r="5" fill="#b91c1c" />
        </svg>
      )}

      <Choice<"homothetie" | "chemin">
        label="Situation"
        value={mode}
        onChange={setMode}
        options={[
          { value: "homothetie", label: "homothétie" },
          { value: "chemin", label: "chemin minimum" },
        ]}
      />

      {mode === "homothetie" ? (
        <div className="space-y-3">
          <Ctrl
            label="rapport k"
            value={k}
            min={-2}
            max={3}
            step={0.25}
            onChange={(v) => setK(v === 0 ? 0.25 : v)}
          />
          <div className="grid gap-2 sm:grid-cols-3">
            <Stat label="rapport" value={fr(k)} />
            <Stat label="longueurs multipliées par" value={fr(Math.abs(k))} />
            <Stat label="aires multipliées par" value={fr(k * k)} />
          </div>
          <Verdict tone="ok">
            Une aire de {aireDepart} cm² devient {fr(aireImage)} cm². Les longueurs sont multipliées
            par la valeur absolue du rapport, mais les aires par son carré, puisqu'une aire est un
            produit de deux longueurs.
          </Verdict>
          <Verdict tone={k < 0 ? "warn" : "ok"}>
            {k < 0
              ? "Le rapport est négatif : l'image passe de l'autre côté du centre, et la figure est retournée par le centre. Pour k égal à −1, on retrouve exactement la symétrie centrale."
              : "Le rapport est positif : l'image reste du même côté du centre. Une droite et son image sont toujours parallèles."}
          </Verdict>
        </div>
      ) : (
        <div className="space-y-3">
          <Ctrl label="position de B" value={bx} min={150} max={340} step={5} onChange={setBx} />
          <Verdict tone="ok">
            On remplace B par son symétrique par rapport à la droite. Le chemin le plus court de A à
            ce symétrique est une ligne droite, et le point où elle coupe la droite est le point de
            passage cherché.
          </Verdict>
          <Verdict tone="warn">
            Pourquoi cela marche : la symétrie conserve les longueurs, donc la distance du point de
            passage à B égale sa distance au symétrique. Minimiser l'un revient à minimiser l'autre.
          </Verdict>
        </div>
      )}
    </div>
  );
}

type Config = { titre: string; reponse: string; mot: string };

const CONFIGS: ReadonlyArray<Config> = [
  {
    titre: "trois points alignés",
    reponse: "une infinité de plans",
    mot: "C'est pourquoi l'axiome exige des points non alignés. Imagine une porte qui tourne autour de ses gonds : tous ses plans contiennent la même droite.",
  },
  {
    titre: "trois points non alignés",
    reponse: "un seul plan",
    mot: "C'est l'axiome d'incidence lui-même.",
  },
  {
    titre: "une droite et un point hors de cette droite",
    reponse: "un seul plan",
    mot: "On prend deux points sur la droite : avec le point extérieur, cela fait trois points non alignés.",
  },
  {
    titre: "deux droites sécantes",
    reponse: "un seul plan",
    mot: "Le point d'intersection et un point sur chaque droite forment trois points non alignés.",
  },
  {
    titre: "deux points distincts",
    reponse: "une infinité de plans",
    mot: "Deux points déterminent une droite unique, mais pas un plan : il en faut un troisième, hors de la droite.",
  },
];

const CONFIG_VIDE: Config = { titre: "", reponse: "", mot: "" };

export function AxiomesIncidenceEspace() {
  const [rang, setRang] = useState(0);
  const [choix, setChoix] = useState("");

  const c = CONFIGS[rang] ?? CONFIG_VIDE;
  const correct = choix === c.reponse;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 180" width="100%" height="180" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points="60,130 230,130 300,80 130,80"
          fill="#dbeafe"
          fillOpacity="0.5"
          stroke="#2563eb"
          strokeWidth="1.6"
        />
        {c.reponse === "une infinité de plans" ? (
          <g>
            <polygon
              points="60,130 230,130 290,45 120,45"
              fill="#bbf7d0"
              fillOpacity="0.35"
              stroke="#14532d"
              strokeWidth="1.3"
            />
            <polygon
              points="60,130 230,130 270,115 100,115"
              fill="#fde68a"
              fillOpacity="0.35"
              stroke="#92400e"
              strokeWidth="1.3"
            />
          </g>
        ) : null}
        <circle cx="110" cy="128" r="4.5" fill="#0f172a" />
        <circle cx="180" cy="128" r="4.5" fill="#0f172a" />
        <circle
          cx={c.reponse === "une infinité de plans" ? 215 : 215}
          cy={c.reponse === "une infinité de plans" ? 128 : 95}
          r="4.5"
          fill="#b91c1c"
        />
      </svg>

      <p className="text-sm font-semibold text-foreground">
        Par {c.titre}, combien passe-t-il de plans ?
      </p>

      <div className="flex gap-2">
        {["un seul plan", "une infinité de plans"].map((r) => (
          <button
            key={r}
            type="button"
            onClick={() => setChoix(r)}
            className={choix === r ? BTN_ON : BTN}
          >
            {r}
          </button>
        ))}
      </div>

      {choix !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            Il passe {c.reponse}. {c.mot}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % CONFIGS.length);
              setChoix("");
            }}
            className={BTN}
          >
            Configuration suivante
          </button>
        </div>
      ) : null}
    </div>
  );
}

const SOMMETS_CUBE: Record<string, readonly [number, number]> = {
  A: [80, 180],
  B: [210, 180],
  C: [275, 138],
  D: [145, 138],
  E: [80, 72],
  F: [210, 72],
  G: [275, 30],
  H: [145, 30],
};

const CAS_CUBE: ReadonlyArray<{
  type: string;
  a: string;
  b: string;
  reponse: string;
  mot: string;
}> = [
  {
    type: "deux droites",
    a: "AB",
    b: "CG",
    reponse: "non coplanaires",
    mot: "Elles ne se coupent pas et ne sont pas parallèles, donc aucun plan ne les contient ensemble.",
  },
  {
    type: "deux droites",
    a: "AB",
    b: "EF",
    reponse: "parallèles",
    mot: "Les deux arêtes se correspondent entre les faces du bas et du haut.",
  },
  {
    type: "droite et plan",
    a: "AE",
    b: "BCGF",
    reponse: "strictement parallèles",
    mot: "La droite n'a aucun point commun avec cette face, et elle est parallèle aux arêtes verticales qu'elle contient.",
  },
  {
    type: "droite et plan",
    a: "AB",
    b: "ABCD",
    reponse: "la droite est incluse dans le plan",
    mot: "L'arête appartient entièrement à la face du bas.",
  },
  {
    type: "deux plans",
    a: "ABCD",
    b: "EFGH",
    reponse: "parallèles",
    mot: "Ce sont les deux faces opposées du cube.",
  },
  {
    type: "deux plans",
    a: "ABCD",
    b: "ABFE",
    reponse: "sécants selon (AB)",
    mot: "Deux faces voisines se coupent selon l'arête qu'elles partagent, et jamais selon un point.",
  },
];

export function PositionsRelativesCube() {
  const [rang, setRang] = useState(0);
  const [montre, setMontre] = useState(false);

  const c = CAS_CUBE[rang] ?? { type: "", a: "", b: "", reponse: "", mot: "" };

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

  function pts(nom: string): string {
    return nom
      .split("")
      .map((k) => (SOMMETS_CUBE[k] ?? [0, 0]).join(","))
      .join(" ");
  }

  const estFace = (s: string) => s.length === 4;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        {estFace(c.a) ? (
          <polygon
            points={pts(c.a)}
            fill="#93c5fd"
            fillOpacity="0.5"
            stroke="#1e3a8a"
            strokeWidth="1.6"
          />
        ) : null}
        {estFace(c.b) ? (
          <polygon
            points={pts(c.b)}
            fill="#86efac"
            fillOpacity="0.5"
            stroke="#14532d"
            strokeWidth="1.6"
          />
        ) : null}
        {traits.map(([p, q]) => {
          const u = SOMMETS_CUBE[p] ?? [0, 0];
          const v = SOMMETS_CUBE[q] ?? [0, 0];
          const estA =
            !estFace(c.a) && ((c.a[0] === p && c.a[1] === q) || (c.a[0] === q && c.a[1] === p));
          const estB =
            !estFace(c.b) && ((c.b[0] === p && c.b[1] === q) || (c.b[0] === q && c.b[1] === p));
          return (
            <line
              key={`${p}${q}`}
              x1={u[0]}
              y1={u[1]}
              x2={v[0]}
              y2={v[1]}
              stroke={estA ? "#b91c1c" : estB ? "#15803d" : "#94a3b8"}
              strokeWidth={estA || estB ? 3.2 : 1.3}
            />
          );
        })}
        {Object.keys(SOMMETS_CUBE).map((k) => {
          const p = SOMMETS_CUBE[k] ?? [0, 0];
          return (
            <g key={k}>
              <circle cx={p[0]} cy={p[1]} r="3.2" fill="#0f172a" />
              <text x={p[0] - 12} y={p[1] + 4} fontSize="10" fontWeight="700" fill="#0f172a">
                {k}
              </text>
            </g>
          );
        })}
      </svg>

      <p className="text-sm font-semibold text-foreground">
        {c.type} : ({c.a}) et ({c.b})
      </p>

      <div className="flex gap-2">
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Voir la position relative
        </button>
        <button
          type="button"
          onClick={() => {
            setRang((r) => (r + 1) % CAS_CUBE.length);
            setMontre(false);
          }}
          className={BTN}
        >
          Cas suivant
        </button>
      </div>

      {montre ? (
        <Verdict tone="ok">
          {c.reponse}. {c.mot}
        </Verdict>
      ) : (
        <Verdict tone="warn">
          Cherche d'abord s'il existe des points communs, puis si les objets sont parallèles. Dans
          l'espace, deux droites sans point commun ne sont pas forcément parallèles.
        </Verdict>
      )}
    </div>
  );
}
