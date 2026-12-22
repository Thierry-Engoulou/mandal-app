import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 4eme : distances, triangles et cercle. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

const PI = 3.14;

function fr(x: number, n = 1): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */

export function DistancePointDroite() {
  const [mx, setMx] = useState(250);
  const [marques, setMarques] = useState<ReadonlyArray<number>>([]);

  const ax = 160;
  const ay = 55;
  const yd = 165;
  const am = Math.hypot(mx - ax, yd - ay);
  const ah = yd - ay;
  const minimum = Math.abs(mx - ax) < 4;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <line x1="20" y1={yd} x2="365" y2={yd} stroke="#334155" strokeWidth="2" />
        <text x="340" y={yd + 18} fontSize="11" fill="#475569">
          (d)
        </text>
        {marques.map((x, i) => (
          <line key={i} x1={ax} y1={ay} x2={x} y2={yd} stroke="#cbd5e1" strokeWidth="1" />
        ))}
        <line
          x1={ax}
          y1={ay}
          x2={ax}
          y2={yd}
          stroke="#15803d"
          strokeWidth="2.2"
          strokeDasharray="5 3"
        />
        <rect
          x={ax}
          y={yd - 12}
          width="12"
          height="12"
          fill="none"
          stroke="#15803d"
          strokeWidth="1.3"
        />
        <circle cx={ax} cy={yd} r="4" fill="#15803d" />
        <text x={ax - 16} y={yd + 18} fontSize="11" fontWeight="700" fill="#14532d">
          H
        </text>
        <line x1={ax} y1={ay} x2={mx} y2={yd} stroke="#b91c1c" strokeWidth="2" />
        <circle cx={mx} cy={yd} r="5" fill="#b91c1c" />
        <text x={mx - 4} y={yd + 18} fontSize="11" fontWeight="700" fill="#7f1d1d">
          M
        </text>
        <circle cx={ax} cy={ay} r="5" fill="#0f172a" />
        <text x={ax - 4} y={ay - 10} fontSize="12" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x="25" y="32" fontSize="10" fill="#14532d">
          AH = {fr(ah)}
        </text>
        <text x="25" y="48" fontSize="10" fill="#7f1d1d">
          AM = {fr(am)}
        </text>
      </svg>

      <Ctrl
        label="position de M sur la droite"
        value={mx}
        min={30}
        max={355}
        step={2}
        onChange={setMx}
      />

      <div className="flex gap-2">
        <button type="button" onClick={() => setMarques((m) => [...m, mx])} className={BTN}>
          Garder la trace
        </button>
        <button type="button" onClick={() => setMarques([])} className={BTN}>
          Effacer
        </button>
      </div>

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="AH, distance à la droite" value={fr(ah)} />
        <Stat label="AM" value={fr(am)} />
      </div>

      <Verdict tone={minimum ? "ok" : "warn"}>
        {minimum
          ? "M est confondu avec H : la distance est minimale, et elle vaut AH. C'est la définition de la distance d'un point à une droite."
          : `AM vaut ${fr(am)}, soit plus que AH qui vaut ${fr(ah)}. Déplace M jusqu'au pied de la perpendiculaire pour trouver le minimum.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        La raison est simple : le triangle AHM est rectangle en H, et dans un triangle rectangle
        l'hypoténuse est toujours le plus long côté. Or AM est l'hypoténuse.
      </p>
    </div>
  );
}

export function BissectriceEquidistance4() {
  const [mx, setMx] = useState(210);
  const [my, setMy] = useState(110);
  const [marques, setMarques] = useState<ReadonlyArray<readonly [number, number]>>([]);

  const sx = 70;
  const sy = 175;
  const angle1 = 0;
  const angle2 = 52;
  const r2 = (angle2 * Math.PI) / 180;

  function distanceDroite(px: number, py: number, theta: number): number {
    const dx = Math.cos(theta);
    const dy = -Math.sin(theta);
    return Math.abs((px - sx) * dy - (py - sy) * dx);
  }

  const d1 = distanceDroite(mx, my, angle1);
  const d2 = distanceDroite(mx, my, r2);
  const egales = Math.abs(d1 - d2) < 5;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        {marques.map((p, i) => (
          <circle key={i} cx={p[0]} cy={p[1]} r="3" fill="#b91c1c" opacity="0.6" />
        ))}
        <line x1={sx} y1={sy} x2={sx + 290} y2={sy} stroke="#334155" strokeWidth="2.2" />
        <line
          x1={sx}
          y1={sy}
          x2={sx + Math.cos(r2) * 290}
          y2={sy - Math.sin(r2) * 290}
          stroke="#334155"
          strokeWidth="2.2"
        />
        <circle cx={sx} cy={sy} r="4" fill="#0f172a" />
        <text x={sx - 14} y={sy + 6} fontSize="12" fontWeight="700" fill="#0f172a">
          S
        </text>
        <circle cx={mx} cy={my} r="5.5" fill={egales ? "#15803d" : "#7c3aed"} />
        <text
          x={mx + 8}
          y={my - 6}
          fontSize="11"
          fontWeight="700"
          fill={egales ? "#14532d" : "#5b21b6"}
        >
          M
        </text>
        <text x="265" y="30" fontSize="10" fill="#1e3a8a">
          distance au côté 1 : {fr(d1)}
        </text>
        <text x="265" y="46" fontSize="10" fill="#14532d">
          distance au côté 2 : {fr(d2)}
        </text>
      </svg>

      <Ctrl
        label="position horizontale de M"
        value={mx}
        min={75}
        max={350}
        step={2}
        onChange={setMx}
      />
      <Ctrl
        label="position verticale de M"
        value={my}
        min={20}
        max={170}
        step={2}
        onChange={setMy}
      />

      <div className="flex gap-2">
        <button
          type="button"
          disabled={!egales}
          onClick={() => setMarques((p) => [...p, [mx, my] as const])}
          className={BTN}
        >
          Marquer ce point
        </button>
        <button type="button" onClick={() => setMarques([])} className={BTN}>
          Effacer
        </button>
      </div>

      <Verdict tone={egales ? "ok" : "warn"}>
        {egales
          ? "Les deux distances sont égales : ce point appartient à la bissectrice de l'angle. Marque-le, puis cherches-en d'autres."
          : "Les deux distances diffèrent encore. Cherche la position où elles s'égalisent."}
      </Verdict>

      {marques.length >= 3 ? (
        <Verdict tone="ok">
          Tes {marques.length} points dessinent une demi-droite partant du sommet : la bissectrice
          est exactement l'ensemble des points équidistants des deux côtés de l'angle. La
          médiatrice, elle, concerne l'équidistance à deux points.
        </Verdict>
      ) : null}
    </div>
  );
}

export function TheoremeMilieux() {
  const [ax, setAx] = useState(170);
  const [ay, setAy] = useState(40);

  const bx = 70;
  const by = 175;
  const cx = 300;
  const cy = 175;
  const ix = (ax + bx) / 2;
  const iy = (ay + by) / 2;
  const jx = (ax + cx) / 2;
  const jy = (ay + cy) / 2;
  const ij = Math.hypot(jx - ix, jy - iy);
  const bc = Math.hypot(cx - bx, cy - by);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={`${ax},${ay} ${bx},${by} ${cx},${cy}`}
          fill="#f8fafc"
          stroke="#334155"
          strokeWidth="2"
        />
        <line x1={ix} y1={iy} x2={jx} y2={jy} stroke="#b91c1c" strokeWidth="2.6" />
        <circle cx={ix} cy={iy} r="4.5" fill="#b91c1c" />
        <circle cx={jx} cy={jy} r="4.5" fill="#b91c1c" />
        <text x={ix - 14} y={iy} fontSize="11" fontWeight="700" fill="#7f1d1d">
          I
        </text>
        <text x={jx + 6} y={jy} fontSize="11" fontWeight="700" fill="#7f1d1d">
          J
        </text>
        <circle cx={ax} cy={ay} r="4" fill="#0f172a" />
        <circle cx={bx} cy={by} r="4" fill="#0f172a" />
        <circle cx={cx} cy={cy} r="4" fill="#0f172a" />
        <text x={ax - 4} y={ay - 9} fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={bx - 15} y={by + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx + 7} y={cy + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          C
        </text>
      </svg>

      <Ctrl
        label="position horizontale de A"
        value={ax}
        min={20}
        max={350}
        step={2}
        onChange={setAx}
      />
      <Ctrl
        label="position verticale de A"
        value={ay}
        min={15}
        max={160}
        step={2}
        onChange={setAy}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="IJ" value={fr(ij)} />
        <Stat label="BC" value={fr(bc)} />
        <Stat label="rapport IJ sur BC" value={fr(ij / bc, 3)} />
      </div>

      <Verdict tone="ok">
        Déforme le triangle autant que tu veux : le rapport reste bloqué sur 0,5. La droite qui
        joint les milieux de deux côtés est parallèle au troisième, et sa longueur en est la moitié.
      </Verdict>

      <Verdict tone="warn">
        Ne confonds pas avec la réciproque. Le théorème direct part de deux milieux et conclut sur
        le parallélisme et la longueur. La réciproque part d'un milieu et du parallélisme, et
        conclut sur le second milieu.
      </Verdict>
    </div>
  );
}

type Famille = "mediatrices" | "bissectrices" | "hauteurs" | "medianes";

export function PointsConcoursTriangle() {
  const [ax, setAx] = useState(150);
  const [ay, setAy] = useState(45);
  const [famille, setFamille] = useState<Famille>("medianes");

  const bx = 80;
  const by = 170;
  const cx = 290;
  const cy = 170;

  const mAB = { x: (ax + bx) / 2, y: (ay + by) / 2 };
  const mBC = { x: (bx + cx) / 2, y: (by + cy) / 2 };
  const mAC = { x: (ax + cx) / 2, y: (ay + cy) / 2 };

  const g = { x: (ax + bx + cx) / 3, y: (ay + by + cy) / 3 };

  const dd = 2 * (ax * (by - cy) + bx * (cy - ay) + cx * (ay - by));
  const ox =
    dd === 0
      ? 0
      : ((ax * ax + ay * ay) * (by - cy) +
          (bx * bx + by * by) * (cy - ay) +
          (cx * cx + cy * cy) * (ay - by)) /
        dd;
  const oy =
    dd === 0
      ? 0
      : ((ax * ax + ay * ay) * (cx - bx) +
          (bx * bx + by * by) * (ax - cx) +
          (cx * cx + cy * cy) * (bx - ax)) /
        dd;

  const hx = ax;
  const hy = 3 * g.y - oy * 2 >= 0 ? 3 * g.y - 2 * oy : 0;
  const ortho = { x: 3 * g.x - 2 * ox, y: 3 * g.y - 2 * oy };

  const nom: Record<Famille, string> = {
    mediatrices: "centre du cercle circonscrit",
    bissectrices: "centre du cercle inscrit",
    hauteurs: "orthocentre",
    medianes: "centre de gravité",
  };

  const texte: Record<Famille, string> = {
    mediatrices:
      "Il est équidistant des trois sommets, et c'est pour cela que le cercle circonscrit passe par eux.",
    bissectrices:
      "Il est équidistant des trois côtés, et c'est pour cela que le cercle inscrit est tangent à chacun.",
    hauteurs:
      "Il peut sortir du triangle quand celui-ci est obtusangle. Pousse le sommet A sur le côté pour le vérifier.",
    medianes:
      "Il se situe aux deux tiers de chaque médiane à partir du sommet, et c'est le point d'équilibre de la plaque triangulaire.",
  };

  const am = Math.hypot(mBC.x - ax, mBC.y - ay);
  const ag = Math.hypot(g.x - ax, g.y - ay);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={`${ax},${ay} ${bx},${by} ${cx},${cy}`}
          fill="#f8fafc"
          stroke="#334155"
          strokeWidth="2"
        />

        {famille === "medianes" ? (
          <g>
            <line x1={ax} y1={ay} x2={mBC.x} y2={mBC.y} stroke="#7c3aed" strokeWidth="1.8" />
            <line x1={bx} y1={by} x2={mAC.x} y2={mAC.y} stroke="#7c3aed" strokeWidth="1.8" />
            <line x1={cx} y1={cy} x2={mAB.x} y2={mAB.y} stroke="#7c3aed" strokeWidth="1.8" />
            <circle cx={g.x} cy={g.y} r="5.5" fill="#7c3aed" />
          </g>
        ) : null}

        {famille === "mediatrices" ? (
          <g>
            <line
              x1={mAB.x}
              y1={mAB.y}
              x2={ox}
              y2={oy}
              stroke="#15803d"
              strokeWidth="1.6"
              strokeDasharray="4 3"
            />
            <line
              x1={mBC.x}
              y1={mBC.y}
              x2={ox}
              y2={oy}
              stroke="#15803d"
              strokeWidth="1.6"
              strokeDasharray="4 3"
            />
            <line
              x1={mAC.x}
              y1={mAC.y}
              x2={ox}
              y2={oy}
              stroke="#15803d"
              strokeWidth="1.6"
              strokeDasharray="4 3"
            />
            <circle
              cx={ox}
              cy={oy}
              r={Math.hypot(ax - ox, ay - oy)}
              fill="none"
              stroke="#15803d"
              strokeWidth="1.2"
            />
            <circle cx={ox} cy={oy} r="5.5" fill="#15803d" />
          </g>
        ) : null}

        {famille === "hauteurs" ? (
          <g>
            <line x1={ax} y1={ay} x2={hx} y2={by} stroke="#b91c1c" strokeWidth="1.8" />
            <line
              x1={ortho.x}
              y1={ortho.y}
              x2={bx}
              y2={by}
              stroke="#b91c1c"
              strokeWidth="1.4"
              strokeDasharray="4 3"
            />
            <line
              x1={ortho.x}
              y1={ortho.y}
              x2={cx}
              y2={cy}
              stroke="#b91c1c"
              strokeWidth="1.4"
              strokeDasharray="4 3"
            />
            <circle cx={ortho.x} cy={ortho.y} r="5.5" fill="#b91c1c" />
          </g>
        ) : null}

        {famille === "bissectrices" ? (
          <g>
            <line
              x1={ax}
              y1={ay}
              x2={(bx + cx) / 2 + (ax - (bx + cx) / 2) * 0.12}
              y2={by}
              stroke="#ca8a04"
              strokeWidth="1.8"
            />
            <line
              x1={bx}
              y1={by}
              x2={(ax + cx) / 2}
              y2={(ay + cy) / 2 + 12}
              stroke="#ca8a04"
              strokeWidth="1.8"
            />
            <line
              x1={cx}
              y1={cy}
              x2={(ax + bx) / 2}
              y2={(ay + by) / 2 + 12}
              stroke="#ca8a04"
              strokeWidth="1.8"
            />
            <circle cx={(ax + bx + cx) / 3} cy={(ay + by + cy) / 3 + 8} r="5.5" fill="#ca8a04" />
          </g>
        ) : null}

        <circle cx={ax} cy={ay} r="4" fill="#0f172a" />
        <circle cx={bx} cy={by} r="4" fill="#0f172a" />
        <circle cx={cx} cy={cy} r="4" fill="#0f172a" />
        <text x={ax - 4} y={ay - 9} fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={bx - 15} y={by + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx + 7} y={cy + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          C
        </text>
      </svg>

      <Ctrl
        label="position horizontale de A"
        value={ax}
        min={20}
        max={360}
        step={2}
        onChange={setAx}
      />
      <Ctrl
        label="position verticale de A"
        value={ay}
        min={15}
        max={160}
        step={2}
        onChange={setAy}
      />

      <Choice<Famille>
        label="Famille de droites"
        value={famille}
        onChange={setFamille}
        options={[
          { value: "medianes", label: "médianes" },
          { value: "mediatrices", label: "médiatrices" },
          { value: "hauteurs", label: "hauteurs" },
          { value: "bissectrices", label: "bissectrices" },
        ]}
      />

      <Stat label="point de concours" value={nom[famille]} />

      <Verdict tone="ok">{texte[famille]}</Verdict>

      {famille === "medianes" ? (
        <Verdict tone="warn">
          Contrôle des deux tiers : AG vaut {fr(ag)} et la médiane AM vaut {fr(am)}. Le rapport est{" "}
          {fr(ag / am, 3)}, soit bien deux tiers.
        </Verdict>
      ) : null}
    </div>
  );
}

const TRIPLETS: ReadonlyArray<readonly [number, number, number]> = [
  [9, 12, 15],
  [5, 12, 13],
  [6, 8, 10],
  [4, 5, 7],
  [8, 15, 17],
  [7, 9, 12],
];

export function PythagoreReciproque() {
  const [rang, setRang] = useState(0);
  const [pari, setPari] = useState<"oui" | "non" | "">("");
  const [montre, setMontre] = useState(false);

  const t = TRIPLETS[rang] ?? [3, 4, 5];
  const cotes = [...t].sort((a, b) => a - b);
  const p = cotes[0] ?? 0;
  const q = cotes[1] ?? 0;
  const h = cotes[2] ?? 0;
  const carreH = h * h;
  const somme = p * p + q * q;
  const rectangle = carreH === somme;
  const correct = (pari === "oui") === rectangle && pari !== "";

  return (
    <div className="space-y-3">
      <div className="rounded-lg border border-border bg-secondary/40 p-4 text-center">
        <span className="text-xl font-bold text-foreground">
          côtés : {p} cm, {q} cm et {h} cm
        </span>
      </div>

      <p className="text-sm text-muted-foreground">
        Le plus long côté est {h} cm. Ce triangle est-il rectangle ?
      </p>

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setPari("oui")}
          className={pari === "oui" ? BTN_ON : BTN}
        >
          oui
        </button>
        <button
          type="button"
          onClick={() => setPari("non")}
          className={pari === "non" ? BTN_ON : BTN}
        >
          non
        </button>
        <button type="button" onClick={() => setMontre(true)} className={BTN}>
          Calculer les deux membres
        </button>
      </div>

      {montre ? (
        <div className="grid gap-2 sm:grid-cols-2">
          <Stat label={`${h} au carré`} value={String(carreH)} />
          <Stat label={`${p}² + ${q}²`} value={String(somme)} />
        </div>
      ) : null}

      {pari !== "" ? (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {rectangle
              ? `Les deux membres sont égaux, tous deux valent ${carreH}. D'après la réciproque du théorème de Pythagore, le triangle est rectangle, et l'angle droit est opposé au côté de ${h} cm.`
              : `Les deux membres diffèrent, ${carreH} contre ${somme}. Le triangle n'est donc pas rectangle.`}
          </Verdict>
          <Verdict tone="warn">
            Calcule toujours les deux membres séparément, puis compare. Écrire l'égalité avant de
            l'avoir vérifiée revient à supposer ce qu'on veut démontrer.
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((r) => (r + 1) % TRIPLETS.length);
              setPari("");
              setMontre(false);
            }}
            className={BTN}
          >
            Triangle suivant
          </button>
        </div>
      ) : null}
    </div>
  );
}

export function RelationMetriqueHauteur() {
  const [ab, setAb] = useState(6);
  const [ac, setAc] = useState(8);

  const bc = Math.sqrt(ab * ab + ac * ac);
  const ah = (ab * ac) / bc;
  const aire1 = (ab * ac) / 2;
  const aire2 = (bc * ah) / 2;
  const ech = 22;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <g transform="translate(60,25)">
          <polygon
            points={`0,${ac * ech} ${ab * ech},${ac * ech} 0,0`}
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="2"
          />
          <rect
            x="0"
            y={ac * ech - 12}
            width="12"
            height="12"
            fill="none"
            stroke="#b91c1c"
            strokeWidth="1.3"
          />
          <line
            x1="0"
            y1="0"
            x2={(ab * ech * ab * ab) / (ab * ab + ac * ac)}
            y2={ac * ech - (ac * ech * ab * ab) / (ab * ab + ac * ac)}
            stroke="#15803d"
            strokeWidth="1.8"
            strokeDasharray="4 3"
          />
          <text x="-16" y={(ac * ech) / 2} fontSize="10" fill="#1e3a8a">
            AC
          </text>
          <text x={(ab * ech) / 2} y={ac * ech + 16} fontSize="10" fill="#1e3a8a">
            AB
          </text>
          <text x={(ab * ech) / 2 + 14} y={(ac * ech) / 2 - 10} fontSize="10" fill="#7f1d1d">
            BC
          </text>
          <text x="14" y="28" fontSize="10" fill="#14532d">
            AH
          </text>
        </g>
      </svg>

      <Ctrl label="AB (cm)" value={ab} min={2} max={10} step={1} onChange={setAb} />
      <Ctrl label="AC (cm)" value={ac} min={2} max={8} step={1} onChange={setAc} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="aire par AB et AC" value={`${fr(aire1, 2)} cm²`} />
        <Stat label="aire par BC et AH" value={`${fr(aire2, 2)} cm²`} />
      </div>

      <Verdict tone="ok">
        Les deux calculs donnent la même aire, ce qui est normal : c'est le même triangle. En
        égalant les deux expressions et en multipliant par 2, on obtient AB × AC = BC × AH, soit{" "}
        {ab} × {ac} = {fr(bc, 2)} × {fr(ah, 2)}.
      </Verdict>

      <Verdict tone="warn">
        C'est d'ailleurs la bonne façon de retrouver la hauteur sans la mesurer : AH = (AB × AC) ÷
        BC = {fr(ah, 2)} cm.
      </Verdict>
    </div>
  );
}

export function DroiteCerclePositions() {
  const [distance, setDistance] = useState(40);

  const cx = 170;
  const cy = 100;
  const r = 65;
  const yd = cy + distance;

  const position = distance > r ? "extérieure" : distance === r ? "tangente" : "sécante";
  const points = distance > r ? 0 : distance === r ? 1 : 2;
  const demi = distance < r ? Math.sqrt(r * r - distance * distance) : 0;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={r} fill="#eff6ff" stroke="#2563eb" strokeWidth="2" />
        <circle cx={cx} cy={cy} r="3.5" fill="#0f172a" />
        <text x={cx + 6} y={cy - 5} fontSize="11" fontWeight="700" fill="#0f172a">
          O
        </text>
        <line x1="20" y1={yd} x2="360" y2={yd} stroke="#334155" strokeWidth="2.2" />
        <text x="334" y={yd - 8} fontSize="11" fill="#475569">
          (d)
        </text>
        <line
          x1={cx}
          y1={cy}
          x2={cx}
          y2={yd}
          stroke="#b91c1c"
          strokeWidth="1.6"
          strokeDasharray="4 3"
        />
        <rect
          x={cx}
          y={yd - 12}
          width="12"
          height="12"
          fill="none"
          stroke="#b91c1c"
          strokeWidth="1.1"
        />
        <text x={cx + 8} y={(cy + yd) / 2} fontSize="10" fill="#7f1d1d">
          d = {distance}
        </text>
        {points === 2 ? (
          <g>
            <circle cx={cx - demi} cy={yd} r="5" fill="#15803d" />
            <circle cx={cx + demi} cy={yd} r="5" fill="#15803d" />
          </g>
        ) : null}
        {points === 1 ? <circle cx={cx} cy={yd} r="5" fill="#15803d" /> : null}
        <text x="25" y="28" fontSize="10" fill="#1e3a8a">
          rayon = {r}
        </text>
      </svg>

      <Ctrl
        label="distance du centre à la droite"
        value={distance}
        min={0}
        max={110}
        step={1}
        onChange={setDistance}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="distance d" value={String(distance)} />
        <Stat label="rayon r" value={String(r)} />
        <Stat label="points communs" value={String(points)} />
      </div>

      <Verdict tone={position === "tangente" ? "ok" : "warn"}>
        La droite est {position}.{" "}
        {position === "extérieure"
          ? `d dépasse r, donc aucun point commun.`
          : position === "tangente"
            ? "d égale r exactement : un seul point commun, et la droite est perpendiculaire au rayon en ce point. C'est le cas qui offre un angle droit gratuit."
            : "d est inférieure à r, donc la droite coupe le cercle en deux points."}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Approche la droite du centre et repère la valeur charnière, exactement quand d vaut le
        rayon.
      </p>
    </div>
  );
}

export function TangentesPointExterieur() {
  const [op, setOp] = useState(130);
  const [etape, setEtape] = useState(0);

  const cx = 120;
  const cy = 110;
  const r = 55;
  const px = cx + op;
  const possible = op > r;
  const tp = possible ? Math.sqrt(op * op - r * r) : 0;
  const cosA = possible ? r / op : 0;
  const sinA = possible ? tp / op : 0;
  const t1 = { x: cx + r * cosA * cosA + r * sinA * sinA * 0, y: cy };
  const tx = cx + (r * r) / op;
  const ty = possible ? (r * tp) / op : 0;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 220" width="100%" height="220" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={r} fill="#eff6ff" stroke="#2563eb" strokeWidth="2" />
        <circle cx={cx} cy={cy} r="3.5" fill="#0f172a" />
        <text x={cx - 14} y={cy - 6} fontSize="11" fontWeight="700" fill="#0f172a">
          O
        </text>
        <circle cx={px} cy={cy} r="4.5" fill="#b91c1c" />
        <text x={px + 6} y={cy - 6} fontSize="11" fontWeight="700" fill="#7f1d1d">
          P
        </text>

        {etape >= 1 ? (
          <circle
            cx={(cx + px) / 2}
            cy={cy}
            r={op / 2}
            fill="none"
            stroke="#ca8a04"
            strokeWidth="1.3"
            strokeDasharray="4 3"
          />
        ) : null}

        {etape >= 2 && possible ? (
          <g>
            <circle cx={tx} cy={cy - ty} r="4.5" fill="#15803d" />
            <circle cx={tx} cy={cy + ty} r="4.5" fill="#15803d" />
            <text x={tx - 14} y={cy - ty - 6} fontSize="10" fontWeight="700" fill="#14532d">
              T1
            </text>
            <text x={tx - 14} y={cy + ty + 14} fontSize="10" fontWeight="700" fill="#14532d">
              T2
            </text>
          </g>
        ) : null}

        {etape >= 3 && possible ? (
          <g>
            <line x1={px} y1={cy} x2={tx} y2={cy - ty} stroke="#15803d" strokeWidth="2" />
            <line x1={px} y1={cy} x2={tx} y2={cy + ty} stroke="#15803d" strokeWidth="2" />
            <line
              x1={cx}
              y1={cy}
              x2={tx}
              y2={cy - ty}
              stroke="#b91c1c"
              strokeWidth="1.3"
              strokeDasharray="3 2"
            />
            <line
              x1={cx}
              y1={cy}
              x2={tx}
              y2={cy + ty}
              stroke="#b91c1c"
              strokeWidth="1.3"
              strokeDasharray="3 2"
            />
          </g>
        ) : null}
        {t1.y > 0 ? null : null}
      </svg>

      <Ctrl
        label="distance OP"
        value={op}
        min={20}
        max={200}
        step={2}
        onChange={(v) => {
          setOp(v);
          setEtape(0);
        }}
      />

      <div className="flex flex-wrap gap-2">
        <button type="button" disabled={etape !== 0} onClick={() => setEtape(1)} className={BTN}>
          1. Cercle de diamètre OP
        </button>
        <button type="button" disabled={etape !== 1} onClick={() => setEtape(2)} className={BTN}>
          2. Points de contact
        </button>
        <button type="button" disabled={etape !== 2} onClick={() => setEtape(3)} className={BTN}>
          3. Tracer les tangentes
        </button>
      </div>

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="rayon" value={String(r)} />
        <Stat label="OP" value={String(op)} />
        <Stat label="longueur des tangentes" value={possible ? fr(tp) : "aucune"} />
      </div>

      <Verdict tone={possible ? "ok" : "bad"}>
        {possible
          ? `Le triangle OTP est rectangle en T, donc TP² = OP² − r² = ${op * op} − ${r * r} = ${op * op - r * r}, d'où TP = ${fr(tp)}. Les deux tangentes ont la même longueur.`
          : "Le point P est à l'intérieur du cercle : aucune tangente ne peut en partir. Éloigne-le au-delà du rayon."}
      </Verdict>

      {etape >= 2 && possible ? (
        <Verdict tone="warn">
          Pourquoi le cercle de diamètre OP ? Parce que l'angle OTP est droit, et qu'un angle droit
          inscrit dans un cercle intercepte un diamètre. Les points de contact sont donc sur ce
          cercle.
        </Verdict>
      ) : null}
    </div>
  );
}

export function AngleCentreArc() {
  const [alpha, setAlpha] = useState(72);
  const [rayon, setRayon] = useState(10);

  const perimetre = 2 * PI * rayon;
  const arc = (alpha / 360) * perimetre;
  const cx = 150;
  const cy = 110;
  const rp = 80;
  const r1 = 0;
  const r2 = (alpha * Math.PI) / 180;

  const grand = alpha > 180 ? 1 : 0;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 320 220" width="100%" height="220" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={rp} fill="#eff6ff" stroke="#cbd5e1" strokeWidth="1.6" />
        <path
          d={`M ${cx + rp} ${cy} A ${rp} ${rp} 0 ${grand} 0 ${cx + Math.cos(r2) * rp} ${cy - Math.sin(r2) * rp}`}
          fill="none"
          stroke="#b91c1c"
          strokeWidth="4"
        />
        <line x1={cx} y1={cy} x2={cx + rp} y2={cy} stroke="#334155" strokeWidth="1.8" />
        <line
          x1={cx}
          y1={cy}
          x2={cx + Math.cos(r2) * rp}
          y2={cy - Math.sin(r2) * rp}
          stroke="#334155"
          strokeWidth="1.8"
        />
        <circle cx={cx} cy={cy} r="3.5" fill="#0f172a" />
        <text x={cx - 6} y={cy + 20} fontSize="11" fontWeight="700" fill="#0f172a">
          O
        </text>
        <text x={cx + 20} y={cy - 14} fontSize="11" fontWeight="700" fill="#1e3a8a">
          {alpha}°
        </text>
        {r1 === 0 ? null : null}
      </svg>

      <Ctrl
        label="angle au centre (degrés)"
        value={alpha}
        min={10}
        max={350}
        step={1}
        onChange={setAlpha}
      />
      <Ctrl
        label="rayon du cercle (cm)"
        value={rayon}
        min={2}
        max={20}
        step={1}
        onChange={setRayon}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="fraction du tour" value={`${alpha} / 360`} />
        <Stat label="périmètre complet" value={`${fr(perimetre, 2)} cm`} />
        <Stat label="longueur de l'arc" value={`${fr(arc, 2)} cm`} />
      </div>

      <Verdict tone="ok">
        L'arc vaut la fraction {alpha} sur 360 du périmètre, soit {fr(alpha / 360, 3)} ×{" "}
        {fr(perimetre, 2)} = {fr(arc, 2)} cm.
      </Verdict>

      <Verdict tone="warn">
        Double l'angle et l'arc double aussi : la longueur est proportionnelle à l'angle. Deux
        angles au centre égaux interceptent donc deux arcs de même longueur, et réciproquement.
      </Verdict>
    </div>
  );
}
