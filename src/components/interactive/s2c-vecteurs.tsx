import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathematiques 2nde C : vecteurs, angles inscrits et trigonometrie. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

function Fleche({
  x1,
  y1,
  x2,
  y2,
  teinte,
  nom,
}: {
  x1: number;
  y1: number;
  x2: number;
  y2: number;
  teinte: string;
  nom?: string;
}) {
  const dx = x2 - x1;
  const dy = y2 - y1;
  const l = Math.hypot(dx, dy) || 1;
  const ux = dx / l;
  const uy = dy / l;
  return (
    <g>
      <line x1={x1} y1={y1} x2={x2} y2={y2} stroke={teinte} strokeWidth="2.2" />
      <polygon
        points={`${x2},${y2} ${x2 - ux * 10 - uy * 5},${y2 - uy * 10 + ux * 5} ${x2 - ux * 10 + uy * 5},${y2 - uy * 10 - ux * 5}`}
        fill={teinte}
      />
      {nom ? (
        <text
          x={(x1 + x2) / 2 + 7}
          y={(y1 + y2) / 2 - 6}
          fontSize="11"
          fontWeight="700"
          fill={teinte}
        >
          {nom}
        </text>
      ) : null}
    </g>
  );
}

/* ------------------------------------------------------------------ */

export function BasePlanCoordonnees() {
  const [ix, setIx] = useState(1);
  const [iy, setIy] = useState(0);
  const [jx, setJx] = useState(0);
  const [jy, setJy] = useState(1);
  const [a, setA] = useState(2);
  const [b, setB] = useState(1.5);

  const det = ix * jy - jx * iy;
  const base = Math.abs(det) > 0.05;
  const ux = a * ix + b * jx;
  const uy = a * iy + b * jy;
  const norme = Math.hypot(ux, uy);
  const orthonormee =
    Math.abs(ix * jx + iy * jy) < 0.05 &&
    Math.abs(Math.hypot(ix, iy) - 1) < 0.05 &&
    Math.abs(Math.hypot(jx, jy) - 1) < 0.05;

  const ox = 120;
  const oy = 140;
  const e = 42;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <Fleche x1={ox} y1={oy} x2={ox + ix * e} y2={oy - iy * e} teinte="#2563eb" nom="i" />
        <Fleche x1={ox} y1={oy} x2={ox + jx * e} y2={oy - jy * e} teinte="#15803d" nom="j" />
        {base ? (
          <Fleche x1={ox} y1={oy} x2={ox + ux * e} y2={oy - uy * e} teinte="#b91c1c" nom="u" />
        ) : null}
        <circle cx={ox} cy={oy} r="3.5" fill="#0f172a" />
        <text x="250" y="30" fontSize="10" fill="#475569">
          {base ? `u = ${fr(a, 1)} i + ${fr(b, 1)} j` : "i et j sont colinéaires"}
        </text>
      </svg>

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl label="abscisse de i" value={ix} min={-2} max={2} step={0.25} onChange={setIx} />
        <Ctrl label="ordonnée de i" value={iy} min={-2} max={2} step={0.25} onChange={setIy} />
        <Ctrl label="abscisse de j" value={jx} min={-2} max={2} step={0.25} onChange={setJx} />
        <Ctrl label="ordonnée de j" value={jy} min={-2} max={2} step={0.25} onChange={setJy} />
      </div>

      <Ctrl label="coefficient sur i" value={a} min={-3} max={3} step={0.5} onChange={setA} />
      <Ctrl label="coefficient sur j" value={b} min={-3} max={3} step={0.5} onChange={setB} />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="déterminant de i et j" value={fr(det)} />
        <Stat label="base du plan" value={base ? "oui" : "non"} />
        <Stat label="orthonormée" value={orthonormee ? "oui" : "non"} />
      </div>

      <Verdict tone={base ? "ok" : "bad"}>
        {base
          ? "Les deux vecteurs ne sont pas colinéaires : ils forment une base, et tout vecteur du plan s'écrit de manière unique comme combinaison linéaire des deux."
          : "Les deux vecteurs sont colinéaires : ils ne peuvent engendrer qu'une droite, pas tout le plan. Ce n'est pas une base."}
      </Verdict>

      <Verdict tone={orthonormee ? "ok" : "warn"}>
        {orthonormee
          ? `La base est orthonormée, donc la norme de u se calcule par la racine de la somme des carrés : ${fr(norme)}.`
          : "La formule de la norme par la racine de la somme des carrés n'est valable que dans une base orthonormée. Ici elle ne s'applique pas."}
      </Verdict>
    </div>
  );
}

export function DeterminantColinearite() {
  const [ax, setAx] = useState(1);
  const [ay, setAy] = useState(2);
  const [bx, setBx] = useState(4);
  const [by, setBy] = useState(3);
  const [cx, setCx] = useState(10);
  const [cy, setCy] = useState(5);

  const abx = bx - ax;
  const aby = by - ay;
  const acx = cx - ax;
  const acy = cy - ay;
  const det = abx * acy - acx * aby;
  const alignes = Math.abs(det) < 0.001;

  const px = (v: number) => 40 + v * 30;
  const py = (v: number) => 175 - v * 28;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <line x1="30" y1={py(0)} x2="365" y2={py(0)} stroke="#cbd5e1" strokeWidth="1.2" />
        <line x1={px(0)} y1="15" x2={px(0)} y2="190" stroke="#cbd5e1" strokeWidth="1.2" />
        {alignes ? (
          <line
            x1={px(ax)}
            y1={py(ay)}
            x2={px(cx)}
            y2={py(cy)}
            stroke="#86efac"
            strokeWidth="6"
            opacity="0.7"
          />
        ) : null}
        <Fleche x1={px(ax)} y1={py(ay)} x2={px(bx)} y2={py(by)} teinte="#2563eb" nom="AB" />
        <Fleche x1={px(ax)} y1={py(ay)} x2={px(cx)} y2={py(cy)} teinte="#15803d" nom="AC" />
        {[
          ["A", ax, ay],
          ["B", bx, by],
          ["C", cx, cy],
        ].map((p) => {
          const nom = String(p[0]);
          const vx = Number(p[1]);
          const vy = Number(p[2]);
          return (
            <g key={nom}>
              <circle cx={px(vx)} cy={py(vy)} r="4.5" fill="#0f172a" />
              <text x={px(vx) - 4} y={py(vy) - 9} fontSize="11" fontWeight="700" fill="#0f172a">
                {nom}
              </text>
            </g>
          );
        })}
      </svg>

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl label="abscisse de B" value={bx} min={0} max={10} step={1} onChange={setBx} />
        <Ctrl label="ordonnée de B" value={by} min={0} max={6} step={1} onChange={setBy} />
        <Ctrl label="abscisse de C" value={cx} min={0} max={10} step={1} onChange={setCx} />
        <Ctrl label="ordonnée de C" value={cy} min={0} max={6} step={1} onChange={setCy} />
      </div>

      <div className="rounded-lg border border-border bg-secondary/40 p-3 text-center font-mono text-sm text-foreground">
        det = {abx} × {acy} − {acx} × {aby} = {det}
      </div>

      <Verdict tone={alignes ? "ok" : "warn"}>
        {alignes
          ? "Le déterminant est nul, donc les vecteurs AB et AC sont colinéaires, donc les trois points sont alignés."
          : `Le déterminant vaut ${det}, différent de zéro : les points ne sont pas alignés.`}
      </Verdict>

      <Verdict tone="warn">
        Attention à l'ordre du calcul : on croise en multipliant l'abscisse du premier par
        l'ordonnée du second, puis on retranche le produit croisé inverse. Une inversion change le
        signe, mais pas la nullité.
      </Verdict>

      {ax === 1 && ay === 2 ? (
        <p className="text-xs text-muted-foreground">
          Même test pour un parallélisme : deux droites (AB) et (CD) sont parallèles exactement
          quand le déterminant de leurs vecteurs directeurs est nul.
        </p>
      ) : null}
    </div>
  );
}

export function AngleInscritCentre() {
  const [positionM, setPositionM] = useState(140);
  const [alpha, setAlpha] = useState(110);

  const cx = 170;
  const cy = 110;
  const r = 82;

  const aA = 200;
  const aB = aA - alpha;
  const rad = (d: number) => (d * Math.PI) / 180;
  const A = { x: cx + Math.cos(rad(aA)) * r, y: cy - Math.sin(rad(aA)) * r };
  const B = { x: cx + Math.cos(rad(aB)) * r, y: cy - Math.sin(rad(aB)) * r };
  const M = { x: cx + Math.cos(rad(positionM)) * r, y: cy - Math.sin(rad(positionM)) * r };

  const surGrandArc = positionM > aB && positionM < aA;
  const inscrit = surGrandArc ? (360 - alpha) / 2 : alpha / 2;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={r} fill="#eff6ff" stroke="#2563eb" strokeWidth="1.8" />
        <path
          d={`M ${A.x} ${A.y} A ${r} ${r} 0 ${alpha > 180 ? 1 : 0} 1 ${B.x} ${B.y}`}
          fill="none"
          stroke="#b91c1c"
          strokeWidth="4"
        />
        <line x1={cx} y1={cy} x2={A.x} y2={A.y} stroke="#334155" strokeWidth="1.6" />
        <line x1={cx} y1={cy} x2={B.x} y2={B.y} stroke="#334155" strokeWidth="1.6" />
        <line x1={M.x} y1={M.y} x2={A.x} y2={A.y} stroke="#15803d" strokeWidth="1.8" />
        <line x1={M.x} y1={M.y} x2={B.x} y2={B.y} stroke="#15803d" strokeWidth="1.8" />
        <circle cx={cx} cy={cy} r="3.5" fill="#0f172a" />
        <circle cx={A.x} cy={A.y} r="4.5" fill="#b91c1c" />
        <circle cx={B.x} cy={B.y} r="4.5" fill="#b91c1c" />
        <circle cx={M.x} cy={M.y} r="5.5" fill="#15803d" />
        <text x={cx - 5} y={cy + 18} fontSize="11" fontWeight="700" fill="#0f172a">
          O
        </text>
        <text x={A.x - 14} y={A.y} fontSize="11" fontWeight="700" fill="#7f1d1d">
          A
        </text>
        <text x={B.x + 6} y={B.y} fontSize="11" fontWeight="700" fill="#7f1d1d">
          B
        </text>
        <text x={M.x + 7} y={M.y} fontSize="11" fontWeight="700" fill="#14532d">
          M
        </text>
        <text x="290" y="30" fontSize="10" fill="#0f172a">
          centre : {alpha}°
        </text>
        <text x="290" y="46" fontSize="10" fill="#14532d">
          inscrit : {fr(inscrit, 1)}°
        </text>
      </svg>

      <Ctrl
        label="angle au centre (degrés)"
        value={alpha}
        min={20}
        max={300}
        step={1}
        onChange={setAlpha}
      />
      <Ctrl
        label="position de M sur le cercle"
        value={positionM}
        min={0}
        max={359}
        step={1}
        onChange={setPositionM}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="angle au centre" value={`${alpha}°`} />
        <Stat label="angle inscrit en M" value={`${fr(inscrit, 1)}°`} />
      </div>

      <Verdict tone="ok">
        Fais glisser M le long du cercle sans changer d'arc : la mesure de l'angle inscrit ne bouge
        pas. Deux angles inscrits qui interceptent le même arc sont égaux, et chacun vaut la moitié
        de l'angle au centre.
      </Verdict>

      <Verdict tone="warn">
        Passe M de l'autre côté, sur le petit arc : l'angle inscrit change et vaut alors{" "}
        {fr(180 - inscrit, 1)} degrés. Les deux positions donnent des angles supplémentaires, ce qui
        explique le critère du quadrilatère inscriptible.
      </Verdict>
    </div>
  );
}

export function QuadrilatereInscriptible() {
  const [a1, setA1] = useState(40);
  const [a2, setA2] = useState(120);
  const [a3, setA3] = useState(210);
  const [a4, setA4] = useState(300);

  const cx = 150;
  const cy = 110;
  const r = 85;
  const rad = (d: number) => (d * Math.PI) / 180;
  const pts = [a1, a2, a3, a4].map((a) => ({
    x: cx + Math.cos(rad(a)) * r,
    y: cy - Math.sin(rad(a)) * r,
  }));

  function angleEn(i: number): number {
    const p = pts[i] ?? { x: 0, y: 0 };
    const q = pts[(i + 3) % 4] ?? p;
    const s = pts[(i + 1) % 4] ?? p;
    const u = Math.hypot(q.x - p.x, q.y - p.y) || 1;
    const v = Math.hypot(s.x - p.x, s.y - p.y) || 1;
    const c = ((q.x - p.x) * (s.x - p.x) + (q.y - p.y) * (s.y - p.y)) / (u * v);
    return (Math.acos(Math.max(-1, Math.min(1, c))) * 180) / Math.PI;
  }

  const A = angleEn(0);
  const C = angleEn(2);
  const B = angleEn(1);
  const D = angleEn(3);
  const somme1 = A + C;
  const somme2 = B + D;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={r} fill="#eff6ff" stroke="#cbd5e1" strokeWidth="1.5" />
        <polygon
          points={pts.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(" ")}
          fill="#dbeafe"
          fillOpacity="0.6"
          stroke="#2563eb"
          strokeWidth="2"
        />
        {pts.map((p, i) => (
          <g key={i}>
            <circle cx={p.x} cy={p.y} r="4.5" fill="#0f172a" />
            <text x={p.x + 7} y={p.y - 6} fontSize="11" fontWeight="700" fill="#0f172a">
              {["A", "B", "C", "D"][i]}
            </text>
          </g>
        ))}
        <text x="270" y="40" fontSize="10" fill="#1e3a8a">
          A + C = {fr(somme1, 1)}°
        </text>
        <text x="270" y="58" fontSize="10" fill="#14532d">
          B + D = {fr(somme2, 1)}°
        </text>
      </svg>

      <div className="grid gap-2 sm:grid-cols-2">
        <Ctrl label="position de A" value={a1} min={0} max={359} step={1} onChange={setA1} />
        <Ctrl label="position de B" value={a2} min={0} max={359} step={1} onChange={setA2} />
        <Ctrl label="position de C" value={a3} min={0} max={359} step={1} onChange={setA3} />
        <Ctrl label="position de D" value={a4} min={0} max={359} step={1} onChange={setA4} />
      </div>

      <Verdict tone={Math.abs(somme1 - 180) < 2 ? "ok" : "warn"}>
        Les quatre sommets sont sur le cercle, donc le quadrilatère est inscriptible, et les angles
        opposés sont supplémentaires. A + C vaut {fr(somme1, 1)} degrés, et B + D aussi :{" "}
        {fr(somme2, 1)} degrés.
      </Verdict>

      <Verdict tone="warn">
        Le critère marche dans les deux sens. Si l'on te donne un quadrilatère dont deux angles
        opposés sont supplémentaires, tu peux conclure qu'il est inscriptible dans un cercle, sans
        rien tracer.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Pour un polygone régulier à n côtés, il suffirait de répartir les sommets sur le cercle en
        reportant l'angle au centre 360 divisé par n.
      </p>
    </div>
  );
}

export function CercleTrigonometriqueRadian() {
  const [degres, setDegres] = useState(60);
  const [rayon, setRayon] = useState(6);

  const radians = (degres * Math.PI) / 180;
  const arc = rayon * radians;
  const cx = 150;
  const cy = 110;
  const rp = 80;

  let principale = radians;
  while (principale > Math.PI) principale -= 2 * Math.PI;
  while (principale <= -Math.PI) principale += 2 * Math.PI;

  const fractions: Record<number, string> = {
    30: "π / 6",
    45: "π / 4",
    60: "π / 3",
    90: "π / 2",
    120: "2π / 3",
    180: "π",
    270: "3π / 2",
    360: "2π",
  };

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={rp} fill="#eff6ff" stroke="#2563eb" strokeWidth="1.6" />
        <line
          x1={cx - rp - 12}
          y1={cy}
          x2={cx + rp + 12}
          y2={cy}
          stroke="#cbd5e1"
          strokeWidth="1.2"
        />
        <line
          x1={cx}
          y1={cy - rp - 12}
          x2={cx}
          y2={cy + rp + 12}
          stroke="#cbd5e1"
          strokeWidth="1.2"
        />
        <path
          d={`M ${cx + 30} ${cy} A 30 30 0 ${degres > 180 ? 1 : 0} 0 ${cx + Math.cos(radians) * 30} ${cy - Math.sin(radians) * 30}`}
          fill="none"
          stroke="#b91c1c"
          strokeWidth="2.4"
        />
        <path
          d={`M ${cx + rp} ${cy} A ${rp} ${rp} 0 ${degres > 180 ? 1 : 0} 0 ${cx + Math.cos(radians) * rp} ${cy - Math.sin(radians) * rp}`}
          fill="none"
          stroke="#15803d"
          strokeWidth="4"
        />
        <line x1={cx} y1={cy} x2={cx + rp} y2={cy} stroke="#334155" strokeWidth="1.6" />
        <line
          x1={cx}
          y1={cy}
          x2={cx + Math.cos(radians) * rp}
          y2={cy - Math.sin(radians) * rp}
          stroke="#334155"
          strokeWidth="1.8"
        />
        <circle
          cx={cx + Math.cos(radians) * rp}
          cy={cy - Math.sin(radians) * rp}
          r="5"
          fill="#b91c1c"
        />
        <text x="265" y="50" fontSize="10" fill="#0f172a">
          {degres}°
        </text>
        <text x="265" y="68" fontSize="10" fill="#1e3a8a">
          {fractions[degres] ?? `${fr(radians, 3)} rad`}
        </text>
        <text x="265" y="86" fontSize="10" fill="#14532d">
          arc : {fr(arc)} cm
        </text>
      </svg>

      <Ctrl
        label="angle en degrés"
        value={degres}
        min={0}
        max={360}
        step={15}
        onChange={setDegres}
      />
      <Ctrl
        label="rayon du cercle (cm)"
        value={rayon}
        min={1}
        max={15}
        step={1}
        onChange={setRayon}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="en radians" value={fractions[degres] ?? fr(radians, 3)} />
        <Stat label="mesure principale" value={fr(principale, 3)} />
        <Stat label="longueur de l'arc" value={`${fr(arc)} cm`} />
      </div>

      <Verdict tone="ok">
        La longueur de l'arc vaut le rayon multiplié par l'angle en radians : {rayon} ×{" "}
        {fr(radians, 3)} = {fr(arc)} cm. Cette formule n'est simple qu'en radians, et c'est tout
        l'intérêt de cette unité.
      </Verdict>

      <Verdict tone="warn">
        La mesure principale appartient à l'intervalle allant de moins pi exclu à pi inclus. On
        ajoute ou on retire des multiples de 2 pi jusqu'à y tomber.
      </Verdict>
    </div>
  );
}

export function RelationsTrigonometriques() {
  const [degres, setDegres] = useState(37);

  const rad = (degres * Math.PI) / 180;
  const cos = Math.cos(rad);
  const sin = Math.sin(rad);
  const tan = Math.abs(cos) < 0.0001 ? null : sin / cos;
  const somme = cos * cos + sin * sin;
  const relation2 = tan === null ? null : 1 + tan * tan;
  const inverseCarre = Math.abs(cos) < 0.0001 ? null : 1 / (cos * cos);

  const cx = 150;
  const cy = 110;
  const rp = 80;
  const mx = cx + cos * rp;
  const my = cy - sin * rp;

  const quadrant = degres < 90 ? 1 : degres < 180 ? 2 : degres < 270 ? 3 : 4;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={rp} fill="#eff6ff" stroke="#2563eb" strokeWidth="1.6" />
        <line
          x1={cx - rp - 14}
          y1={cy}
          x2={cx + rp + 14}
          y2={cy}
          stroke="#334155"
          strokeWidth="1.3"
        />
        <line
          x1={cx}
          y1={cy - rp - 14}
          x2={cx}
          y2={cy + rp + 14}
          stroke="#334155"
          strokeWidth="1.3"
        />
        <line x1={cx} y1={cy} x2={mx} y2={my} stroke="#334155" strokeWidth="1.8" />
        <line
          x1={mx}
          y1={my}
          x2={mx}
          y2={cy}
          stroke="#b91c1c"
          strokeWidth="2"
          strokeDasharray="4 3"
        />
        <line
          x1={cx}
          y1={my}
          x2={mx}
          y2={my}
          stroke="#15803d"
          strokeWidth="2"
          strokeDasharray="4 3"
        />
        <circle cx={mx} cy={my} r="5" fill="#7c3aed" />
        <text x={mx + 7} y={my - 6} fontSize="11" fontWeight="700" fill="#5b21b6">
          M
        </text>
        <text x={(cx + mx) / 2 - 10} y={cy + 16} fontSize="10" fill="#7f1d1d">
          cos
        </text>
        <text x={cx - 32} y={(cy + my) / 2} fontSize="10" fill="#14532d">
          sin
        </text>
        <text x="265" y="40" fontSize="10" fill="#7f1d1d">
          cos = {fr(cos, 3)}
        </text>
        <text x="265" y="58" fontSize="10" fill="#14532d">
          sin = {fr(sin, 3)}
        </text>
        <text x="265" y="76" fontSize="10" fill="#5b21b6">
          tan = {tan === null ? "non définie" : fr(tan, 3)}
        </text>
      </svg>

      <Ctrl
        label="angle en degrés"
        value={degres}
        min={0}
        max={359}
        step={1}
        onChange={setDegres}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="cos² + sin²" value={fr(somme, 4)} />
        <Stat label="1 + tan²" value={relation2 === null ? "non définie" : fr(relation2, 3)} />
        <Stat
          label="1 / cos²"
          value={inverseCarre === null ? "non définie" : fr(inverseCarre, 3)}
        />
      </div>

      <Verdict tone="ok">
        La somme des carrés vaut toujours 1, où que soit le point sur le cercle. C'est le théorème
        de Pythagore appliqué au triangle rectangle formé par le cosinus, le sinus et le rayon, qui
        vaut 1.
      </Verdict>

      <Verdict tone={tan === null ? "bad" : "warn"}>
        {tan === null
          ? "Le cosinus s'annule, donc la tangente n'est pas définie. C'est le cas en 90 et en 270 degrés."
          : `Les deux dernières colonnes coïncident, ce qui vérifie la relation 1 + tan² = 1 / cos². Dans le quadrant ${quadrant}, le cosinus est ${cos >= 0 ? "positif" : "négatif"} et le sinus ${sin >= 0 ? "positif" : "négatif"}.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Pour retrouver un cosinus à partir d'un sinus, la relation fondamentale donne le carré, mais
        c'est le quadrant qui donne le signe. Sans lui, on ne peut pas conclure.
      </p>
    </div>
  );
}

type Transformation = "oppose" | "pi-moins" | "pi-plus" | "deux-pi" | "demi-moins" | "demi-plus";

const TRANSFORMATIONS: Record<
  Transformation,
  { nom: string; calc: (x: number) => number; cos: string; sin: string; mot: string }
> = {
  oppose: {
    nom: "−x",
    calc: (x) => -x,
    cos: "cos x",
    sin: "−sin x",
    mot: "symétrie par rapport à l'axe des abscisses : seule l'ordonnée change de signe.",
  },
  "pi-moins": {
    nom: "π − x",
    calc: (x) => Math.PI - x,
    cos: "−cos x",
    sin: "sin x",
    mot: "symétrie par rapport à l'axe des ordonnées : seule l'abscisse change de signe.",
  },
  "pi-plus": {
    nom: "π + x",
    calc: (x) => Math.PI + x,
    cos: "−cos x",
    sin: "−sin x",
    mot: "symétrie par rapport à l'origine : les deux coordonnées changent de signe.",
  },
  "deux-pi": {
    nom: "x + 2π",
    calc: (x) => x + 2 * Math.PI,
    cos: "cos x",
    sin: "sin x",
    mot: "un tour complet ramène au même point : rien ne change.",
  },
  "demi-moins": {
    nom: "π/2 − x",
    calc: (x) => Math.PI / 2 - x,
    cos: "sin x",
    sin: "cos x",
    mot: "symétrie par rapport à la première bissectrice : les deux coordonnées s'échangent.",
  },
  "demi-plus": {
    nom: "π/2 + x",
    calc: (x) => Math.PI / 2 + x,
    cos: "−sin x",
    sin: "cos x",
    mot: "quart de tour direct : l'abscisse devient l'opposé de l'ancienne ordonnée.",
  },
};

export function AnglesAssocies() {
  const [degres, setDegres] = useState(35);
  const [t, setT] = useState<Transformation>("pi-moins");

  const rad = (degres * Math.PI) / 180;
  const tr = TRANSFORMATIONS[t];
  const rad2 = tr.calc(rad);

  const cx = 160;
  const cy = 110;
  const rp = 82;
  const m1 = { x: cx + Math.cos(rad) * rp, y: cy - Math.sin(rad) * rp };
  const m2 = { x: cx + Math.cos(rad2) * rp, y: cy - Math.sin(rad2) * rp };

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={rp} fill="#eff6ff" stroke="#2563eb" strokeWidth="1.6" />
        <line
          x1={cx - rp - 14}
          y1={cy}
          x2={cx + rp + 14}
          y2={cy}
          stroke="#334155"
          strokeWidth="1.3"
        />
        <line
          x1={cx}
          y1={cy - rp - 14}
          x2={cx}
          y2={cy + rp + 14}
          stroke="#334155"
          strokeWidth="1.3"
        />
        <line x1={cx} y1={cy} x2={m1.x} y2={m1.y} stroke="#2563eb" strokeWidth="1.8" />
        <line x1={cx} y1={cy} x2={m2.x} y2={m2.y} stroke="#b91c1c" strokeWidth="1.8" />
        <circle cx={m1.x} cy={m1.y} r="5" fill="#2563eb" />
        <circle cx={m2.x} cy={m2.y} r="5" fill="#b91c1c" />
        <text x={m1.x + 7} y={m1.y - 6} fontSize="10" fontWeight="700" fill="#1e3a8a">
          x
        </text>
        <text x={m2.x + 7} y={m2.y - 6} fontSize="10" fontWeight="700" fill="#7f1d1d">
          {tr.nom}
        </text>
        <text x="275" y="40" fontSize="10" fill="#7f1d1d">
          cos({tr.nom}) = {tr.cos}
        </text>
        <text x="275" y="58" fontSize="10" fill="#7f1d1d">
          sin({tr.nom}) = {tr.sin}
        </text>
      </svg>

      <Ctrl
        label="angle x en degrés"
        value={degres}
        min={0}
        max={90}
        step={1}
        onChange={setDegres}
      />

      <Choice<Transformation>
        label="Transformation"
        value={t}
        onChange={setT}
        options={[
          { value: "oppose", label: "−x" },
          { value: "pi-moins", label: "π − x" },
          { value: "pi-plus", label: "π + x" },
          { value: "deux-pi", label: "x + 2π" },
        ]}
      />
      <Choice<Transformation>
        label="Ou bien"
        value={t}
        onChange={setT}
        options={[
          { value: "demi-moins", label: "π/2 − x" },
          { value: "demi-plus", label: "π/2 + x" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label={`cos(${tr.nom})`} value={fr(Math.cos(rad2), 3)} />
        <Stat label={`sin(${tr.nom})`} value={fr(Math.sin(rad2), 3)} />
      </div>

      <Verdict tone="ok">C'est une {tr.mot}</Verdict>

      <Verdict tone="warn">
        N'apprends pas ces formules par cœur. Dessine le cercle, place le point, et lis le signe et
        la coordonnée. C'est plus rapide et plus sûr, surtout en situation d'examen.
      </Verdict>
    </div>
  );
}
