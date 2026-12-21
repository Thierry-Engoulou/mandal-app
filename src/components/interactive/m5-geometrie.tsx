import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 5ème : distances, médiatrice, triangles. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 1): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ================================================================== */
/* Chapitre 7 : les distances et la médiatrice                         */
/* ================================================================== */

export function InegaliteTriangulaire() {
  const [a, setA] = useState(6);
  const [b, setB] = useState(4);
  const [c, setC] = useState(5);

  const tries = [a, b, c].sort((x, y) => y - x);
  const plusGrand = tries[0] ?? 0;
  const somme = (tries[1] ?? 0) + (tries[2] ?? 0);
  const possible = plusGrand < somme;
  const limite = plusGrand === somme;

  const ech = 26;
  const x1 = 70;
  const y1 = 155;
  const x2 = x1 + a * ech;
  const cosA = possible ? (a * a + b * b - c * c) / (2 * a * b) : 0;
  const ang = Math.acos(Math.max(-1, Math.min(1, cosA)));
  const x3 = x1 + Math.cos(ang) * b * ech;
  const y3 = y1 - Math.sin(ang) * b * ech;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 190" width="100%" height="190" xmlns="http://www.w3.org/2000/svg">
        <line x1={x1} y1={y1} x2={x2} y2={y1} stroke="#334155" strokeWidth="3" />
        <circle cx={x1} cy={y1} r="4" fill="#0f172a" />
        <circle cx={x2} cy={y1} r="4" fill="#0f172a" />
        <text x={x1 - 12} y={y1 + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={x2 + 5} y={y1 + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>

        <circle
          cx={x1}
          cy={y1}
          r={b * ech}
          fill="none"
          stroke="#2563eb"
          strokeWidth="1.1"
          strokeDasharray="4 3"
        />
        <circle
          cx={x2}
          cy={y1}
          r={c * ech}
          fill="none"
          stroke="#15803d"
          strokeWidth="1.1"
          strokeDasharray="4 3"
        />

        {possible ? (
          <g>
            <line x1={x1} y1={y1} x2={x3} y2={y3} stroke="#2563eb" strokeWidth="2.4" />
            <line x1={x2} y1={y1} x2={x3} y2={y3} stroke="#15803d" strokeWidth="2.4" />
            <circle cx={x3} cy={y3} r="4" fill="#b91c1c" />
            <text x={x3 - 4} y={y3 - 8} fontSize="11" fontWeight="700" fill="#7f1d1d">
              C
            </text>
          </g>
        ) : (
          <text x="190" y="35" textAnchor="middle" fontSize="12" fontWeight="700" fill="#b91c1c">
            {limite
              ? "les arcs se touchent, le triangle est aplati"
              : "les arcs ne se croisent pas"}
          </text>
        )}
      </svg>

      <Ctrl label="AB (cm)" value={a} min={1} max={12} step={1} onChange={setA} />
      <Ctrl label="AC (cm)" value={b} min={1} max={12} step={1} onChange={setB} />
      <Ctrl label="BC (cm)" value={c} min={1} max={12} step={1} onChange={setC} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="le plus grand côté" value={String(plusGrand)} />
        <Stat label="somme des deux autres" value={String(somme)} />
      </div>

      <Verdict tone={possible ? "ok" : limite ? "warn" : "bad"}>
        {possible
          ? `${plusGrand} est plus petit que ${somme} : les arcs se croisent et le triangle existe.`
          : limite
            ? `${plusGrand} est exactement égal à ${somme} : les trois points sont alignés, le triangle est aplati. C'est le cas d'égalité, et il signifie que C appartient au segment.`
            : `${plusGrand} dépasse ${somme} : les deux arcs restent trop courts pour se rencontrer, et aucun triangle n'est possible.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        La règle vient de l'inégalité triangulaire : le chemin direct n'est jamais plus long que le
        détour, donc AC est toujours inférieur ou égal à AB + BC.
      </p>
    </div>
  );
}

export function MediatriceEnsemblePoints() {
  const [mx, setMx] = useState(190);
  const [my, setMy] = useState(70);
  const [marques, setMarques] = useState<ReadonlyArray<readonly [number, number]>>([]);

  const xa = 110;
  const ya = 150;
  const xb = 270;
  const yb = 150;
  const ma = Math.hypot(mx - xa, my - ya);
  const mb = Math.hypot(mx - xb, my - yb);
  const egales = Math.abs(ma - mb) < 5;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        {marques.map((p, i) => (
          <circle key={i} cx={p[0]} cy={p[1]} r="3" fill="#b91c1c" opacity="0.65" />
        ))}
        <line x1={xa} y1={ya} x2={xb} y2={yb} stroke="#334155" strokeWidth="3" />
        <circle cx={xa} cy={ya} r="4.5" fill="#0f172a" />
        <circle cx={xb} cy={yb} r="4.5" fill="#0f172a" />
        <text x={xa - 14} y={ya + 5} fontSize="12" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={xb + 7} y={yb + 5} fontSize="12" fontWeight="700" fill="#0f172a">
          B
        </text>

        <line
          x1={xa}
          y1={ya}
          x2={mx}
          y2={my}
          stroke="#2563eb"
          strokeWidth="1.5"
          strokeDasharray="4 3"
        />
        <line
          x1={xb}
          y1={yb}
          x2={mx}
          y2={my}
          stroke="#15803d"
          strokeWidth="1.5"
          strokeDasharray="4 3"
        />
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
        <text x="20" y="25" fontSize="10" fill="#1e3a8a">
          MA = {Math.round(ma)}
        </text>
        <text x="20" y="40" fontSize="10" fill="#14532d">
          MB = {Math.round(mb)}
        </text>
      </svg>

      <Ctrl
        label="position horizontale de M"
        value={mx}
        min={30}
        max={350}
        step={2}
        onChange={setMx}
      />
      <Ctrl
        label="position verticale de M"
        value={my}
        min={15}
        max={190}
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
          Effacer les marques
        </button>
      </div>

      <Verdict tone={egales ? "ok" : "warn"}>
        {egales
          ? "MA et MB sont égales : ce point appartient à la médiatrice de [AB]. Marque-le, puis cherches-en d'autres."
          : `MA vaut ${Math.round(ma)} et MB vaut ${Math.round(mb)} : M n'est pas encore à égale distance de A et de B.`}
      </Verdict>

      {marques.length >= 4 ? (
        <Verdict tone="ok">
          Tes {marques.length} points dessinent une droite, perpendiculaire à [AB] et passant par
          son milieu. C'est la vraie définition de la médiatrice : l'ensemble des points à égale
          distance de A et de B. Être perpendiculaire au milieu n'en est que la conséquence.
        </Verdict>
      ) : null}
    </div>
  );
}

type Geste = "reporter" | "milieu" | "mediatrice";

export function ConstructionCompas5() {
  const [geste, setGeste] = useState<Geste>("reporter");
  const [etape, setEtape] = useState(0);

  const xa = 90;
  const xb = 250;
  const cy = 130;
  const demi = (xb - xa) / 2;
  const ouverture = 95;
  const h = Math.sqrt(Math.max(ouverture * ouverture - demi * demi, 1));
  const cx = (xa + xb) / 2;

  const etapesTextes: Record<Geste, ReadonlyArray<string>> = {
    reporter: [
      "Ouvre le compas sur [AB] : la pointe sur A, la mine sur B.",
      "Pose la pointe où tu veux, ici en C, et trace. L'écartement n'a pas bougé pendant le déplacement.",
    ],
    milieu: [
      "Trace les deux arcs de la médiatrice, depuis A puis depuis B, avec le même écartement.",
      "La droite qui joint les deux intersections coupe [AB] en son milieu. Aucune mesure n'a été faite.",
    ],
    mediatrice: [
      "Trace un arc depuis A, d'un écartement plus grand que la moitié de AB.",
      "Trace le même arc depuis B. Les deux arcs se coupent en deux points.",
      "Joins ces deux points : c'est la médiatrice de [AB].",
    ],
  };

  const textes = etapesTextes[geste];
  const dernier = etape >= textes.length - 1;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <line x1={xa} y1={cy} x2={xb} y2={cy} stroke="#334155" strokeWidth="3" />
        <circle cx={xa} cy={cy} r="4.5" fill="#0f172a" />
        <circle cx={xb} cy={cy} r="4.5" fill="#0f172a" />
        <text x={xa - 14} y={cy + 5} fontSize="12" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={xb + 7} y={cy + 5} fontSize="12" fontWeight="700" fill="#0f172a">
          B
        </text>

        {geste === "reporter" ? (
          <g>
            <path
              d={`M ${xa} ${cy - 18} A 18 18 0 0 1 ${xa + 18} ${cy}`}
              fill="none"
              stroke="#2563eb"
              strokeWidth="1.6"
            />
            {etape >= 1 ? (
              <g>
                <line
                  x1="90"
                  y1="190"
                  x2={90 + (xb - xa)}
                  y2="190"
                  stroke="#15803d"
                  strokeWidth="3"
                />
                <circle cx="90" cy="190" r="4" fill="#15803d" />
                <circle cx={90 + (xb - xa)} cy="190" r="4" fill="#15803d" />
                <text x="78" y="186" fontSize="11" fontWeight="700" fill="#14532d">
                  C
                </text>
                <circle
                  cx="90"
                  cy="190"
                  r={xb - xa}
                  fill="none"
                  stroke="#15803d"
                  strokeWidth="1"
                  strokeDasharray="4 3"
                />
              </g>
            ) : null}
          </g>
        ) : (
          <g>
            {etape >= 0 ? (
              <circle
                cx={xa}
                cy={cy}
                r={ouverture}
                fill="none"
                stroke="#2563eb"
                strokeWidth="1"
                strokeDasharray="4 3"
              />
            ) : null}
            {etape >= 1 ? (
              <circle
                cx={xb}
                cy={cy}
                r={ouverture}
                fill="none"
                stroke="#15803d"
                strokeWidth="1"
                strokeDasharray="4 3"
              />
            ) : null}
            {etape >= 1 ? (
              <g>
                <circle cx={cx} cy={cy - h} r="3.5" fill="#b91c1c" />
                <circle cx={cx} cy={cy + h} r="3.5" fill="#b91c1c" />
              </g>
            ) : null}
            {(geste === "mediatrice" && etape >= 2) || (geste === "milieu" && etape >= 1) ? (
              <g>
                <line
                  x1={cx}
                  y1={cy - h - 10}
                  x2={cx}
                  y2={cy + h + 10}
                  stroke="#b91c1c"
                  strokeWidth="2.4"
                />
                <rect
                  x={cx}
                  y={cy - 11}
                  width="11"
                  height="11"
                  fill="none"
                  stroke="#b91c1c"
                  strokeWidth="1.2"
                />
                {geste === "milieu" ? <circle cx={cx} cy={cy} r="5" fill="#b91c1c" /> : null}
              </g>
            ) : null}
          </g>
        )}
      </svg>

      <Choice<Geste>
        label="Construction"
        value={geste}
        onChange={(v) => {
          setGeste(v);
          setEtape(0);
        }}
        options={[
          { value: "reporter", label: "reporter une longueur" },
          { value: "milieu", label: "trouver le milieu" },
          { value: "mediatrice", label: "tracer la médiatrice" },
        ]}
      />

      <Verdict tone="ok">{textes[etape] ?? ""}</Verdict>

      <div className="flex gap-2">
        <button
          type="button"
          disabled={dernier}
          onClick={() => setEtape((e) => e + 1)}
          className={BTN}
        >
          Étape suivante
        </button>
        <button type="button" onClick={() => setEtape(0)} className={BTN}>
          Recommencer
        </button>
      </div>

      <Verdict tone="warn">
        Laisse toujours les traits de construction visibles sur ta copie. Un correcteur doit voir
        les arcs : une figure propre mais sans trace de compas ne prouve rien.
      </Verdict>
    </div>
  );
}

/* ================================================================== */
/* Chapitre 8 : les triangles                                          */
/* ================================================================== */

export function SommeAnglesTriangle() {
  const [ax, setAx] = useState(160);
  const [ay, setAy] = useState(45);

  const bx = 80;
  const by = 165;
  const cx = 280;
  const cy = 165;

  function angle(px: number, py: number, qx: number, qy: number, rx: number, ry: number): number {
    const u = Math.hypot(qx - px, qy - py);
    const v = Math.hypot(rx - px, ry - py);
    const s = ((qx - px) * (rx - px) + (qy - py) * (ry - py)) / (u * v);
    return (Math.acos(Math.max(-1, Math.min(1, s))) * 180) / Math.PI;
  }

  const A = angle(ax, ay, bx, by, cx, cy);
  const B = angle(bx, by, ax, ay, cx, cy);
  const C = angle(cx, cy, ax, ay, bx, by);
  const somme = A + B + C;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={`${ax},${ay} ${bx},${by} ${cx},${cy}`}
          fill="#eff6ff"
          stroke="#2563eb"
          strokeWidth="2.2"
        />
        <circle cx={ax} cy={ay} r="4" fill="#b91c1c" />
        <circle cx={bx} cy={by} r="4" fill="#0f172a" />
        <circle cx={cx} cy={cy} r="4" fill="#0f172a" />
        <text x={ax - 4} y={ay - 9} fontSize="11" fontWeight="700" fill="#7f1d1d">
          A
        </text>
        <text x={bx - 15} y={by + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx + 7} y={cy + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          C
        </text>
        <text x={ax - 2} y={ay + 24} textAnchor="middle" fontSize="10" fill="#1e3a8a">
          {fr(A)}°
        </text>
        <text x={bx + 22} y={by - 10} textAnchor="middle" fontSize="10" fill="#1e3a8a">
          {fr(B)}°
        </text>
        <text x={cx - 22} y={cy - 10} textAnchor="middle" fontSize="10" fill="#1e3a8a">
          {fr(C)}°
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
        max={150}
        step={2}
        onChange={setAy}
      />

      <div className="grid gap-2 sm:grid-cols-4">
        <Stat label="angle A" value={`${fr(A)}°`} />
        <Stat label="angle B" value={`${fr(B)}°`} />
        <Stat label="angle C" value={`${fr(C)}°`} />
        <Stat label="somme" value={`${fr(somme)}°`} />
      </div>

      <Verdict tone="ok">
        Déforme le triangle autant que tu veux : les trois mesures changent, mais leur somme reste
        bloquée sur 180 degrés. Cela ne dépend ni de la forme ni de la taille.
      </Verdict>

      <Verdict tone="warn">
        Deux conséquences. Un triangle ne peut pas avoir deux angles droits, il resterait zéro pour
        le troisième. Et dans un triangle rectangle, les deux angles aigus sont complémentaires,
        puisque l'angle droit occupe déjà 90 degrés sur les 180.
      </Verdict>
    </div>
  );
}

export function TrianglesParticuliers5() {
  const [ax, setAx] = useState(120);
  const [ay, setAy] = useState(45);

  const bx = 95;
  const by = 165;
  const cx = 255;
  const cy = 165;

  const ab = Math.hypot(ax - bx, ay - by);
  const ac = Math.hypot(ax - cx, ay - cy);
  const bc = Math.hypot(bx - cx, by - cy);
  const proche = (u: number, v: number) => Math.abs(u - v) < 8;

  const equilateral = proche(ab, ac) && proche(ac, bc);
  const isocele = !equilateral && (proche(ab, ac) || proche(ac, bc) || proche(ab, bc));
  const cotes = [ab, ac, bc];
  const maxC = Math.max(...cotes);
  const autres = cotes.filter((x) => x !== maxC);
  const rectangle =
    autres.length === 2 &&
    Math.abs(maxC * maxC - ((autres[0] ?? 0) ** 2 + (autres[1] ?? 0) ** 2)) < 900;

  const nature = equilateral
    ? "équilatéral"
    : rectangle && isocele
      ? "rectangle isocèle"
      : rectangle
        ? "rectangle"
        : isocele
          ? "isocèle"
          : "quelconque";

  const explication: Record<string, string> = {
    équilatéral:
      "Trois côtés de même longueur, donc trois angles de 60 degrés, quelle que soit la taille.",
    isocèle:
      "Deux côtés de même longueur, donc deux angles à la base de même mesure. La réciproque est vraie aussi.",
    rectangle: "Un angle droit. Le plus long côté, opposé à cet angle, s'appelle l'hypoténuse.",
    "rectangle isocèle":
      "Un angle de 90 degrés et deux angles de 45 degrés. Un triangle peut cumuler deux propriétés.",
    quelconque: "Aucune particularité, et ce n'est pas un défaut : c'est le cas général.",
  };

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={`${ax},${ay} ${bx},${by} ${cx},${cy}`}
          fill="#f1f5f9"
          stroke="#334155"
          strokeWidth="2.2"
        />
        <circle cx={ax} cy={ay} r="4.5" fill="#b91c1c" />
        <circle cx={bx} cy={by} r="4" fill="#0f172a" />
        <circle cx={cx} cy={cy} r="4" fill="#0f172a" />
        <text x={ax - 4} y={ay - 9} fontSize="11" fontWeight="700" fill="#7f1d1d">
          A
        </text>
        <text x={bx - 15} y={by + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx + 7} y={cy + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          C
        </text>
        <text x="300" y="40" fontSize="10" fill="#475569">
          AB = {Math.round(ab)}
        </text>
        <text x="300" y="56" fontSize="10" fill="#475569">
          AC = {Math.round(ac)}
        </text>
        <text x="300" y="72" fontSize="10" fill="#475569">
          BC = {Math.round(bc)}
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
        max={155}
        step={2}
        onChange={setAy}
      />

      <Stat label="nature du triangle" value={nature} />

      <Verdict tone={nature === "quelconque" ? "warn" : "ok"}>{explication[nature] ?? ""}</Verdict>

      <p className="text-xs text-muted-foreground">
        Cherche successivement un isocèle, un rectangle, puis un rectangle isocèle. L'équilatéral
        n'a qu'une seule forme possible, seule sa taille peut changer.
      </p>
    </div>
  );
}

export function AireTriangle5() {
  const [sommetX, setSommetX] = useState(180);
  const [base, setBase] = useState<"BC" | "AB" | "AC">("BC");

  const ax = sommetX;
  const ay = 45;
  const bx = 80;
  const by = 170;
  const cx = 280;
  const cy = 170;

  const aire = Math.abs((bx - ax) * (cy - ay) - (cx - ax) * (by - ay)) / 2;
  const lBC = Math.hypot(bx - cx, by - cy);
  const lAB = Math.hypot(ax - bx, ay - by);
  const lAC = Math.hypot(ax - cx, ay - cy);
  const longueur = base === "BC" ? lBC : base === "AB" ? lAB : lAC;
  const hauteur = (2 * aire) / longueur;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 205" width="100%" height="205" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={`${ax},${ay} ${bx},${by} ${cx},${cy}`}
          fill="#eff6ff"
          stroke="#2563eb"
          strokeWidth="2"
        />
        {base === "BC" ? (
          <g>
            <line x1={bx} y1={by} x2={cx} y2={cy} stroke="#b91c1c" strokeWidth="4" />
            <line
              x1={ax}
              y1={ay}
              x2={ax}
              y2={by}
              stroke="#15803d"
              strokeWidth="2"
              strokeDasharray="5 3"
            />
            <rect
              x={ax - 5}
              y={by - 11}
              width="11"
              height="11"
              fill="none"
              stroke="#15803d"
              strokeWidth="1.2"
            />
          </g>
        ) : null}
        {base === "AB" ? (
          <line x1={ax} y1={ay} x2={bx} y2={by} stroke="#b91c1c" strokeWidth="4" />
        ) : null}
        {base === "AC" ? (
          <line x1={ax} y1={ay} x2={cx} y2={cy} stroke="#b91c1c" strokeWidth="4" />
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
        label="position du sommet A"
        value={sommetX}
        min={20}
        max={350}
        step={2}
        onChange={setSommetX}
      />

      <Choice<"BC" | "AB" | "AC">
        label="Base choisie"
        value={base}
        onChange={setBase}
        options={[
          { value: "BC", label: "[BC]" },
          { value: "AB", label: "[AB]" },
          { value: "AC", label: "[AC]" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="base" value={String(Math.round(longueur))} />
        <Stat label="hauteur correspondante" value={String(Math.round(hauteur))} />
        <Stat label="aire" value={String(Math.round(aire))} />
      </div>

      <Verdict tone="ok">
        La base et la hauteur changent quand tu changes de côté, mais leur demi-produit, l'aire, ne
        bouge pas. C'est le meilleur contrôle d'un calcul : reprends avec une autre base, tu dois
        retrouver le même nombre.
      </Verdict>

      <Verdict tone="warn">
        Déplace A horizontalement. La base [BC] et la hauteur restent les mêmes, donc l'aire aussi,
        alors que le triangle se déforme complètement. Et attention, la hauteur est le trait
        perpendiculaire, jamais le côté oblique.
      </Verdict>
    </div>
  );
}

type Famille = "hauteur" | "mediane" | "mediatrice" | "bissectrice";

export function DroitesTriangle5() {
  const [ax, setAx] = useState(150);
  const [famille, setFamille] = useState<Famille>("hauteur");

  const ay = 45;
  const bx = 80;
  const by = 170;
  const cx = 270;
  const cy = 170;
  const mBC = { x: (bx + cx) / 2, y: (by + cy) / 2 };

  const texte: Record<Famille, string> = {
    hauteur:
      "La hauteur part d'un sommet et tombe perpendiculairement sur le côté opposé. Pousse A sur le côté : elle finit par sortir du triangle, et c'est normal.",
    mediane:
      "La médiane part d'un sommet et rejoint le milieu du côté opposé. Elle n'est pas perpendiculaire, sauf cas particulier.",
    mediatrice:
      "La médiatrice se rapporte à un côté, pas à un sommet : perpendiculaire à [BC] et passant par son milieu. Elle n'a aucune raison de passer par A.",
    bissectrice: "La bissectrice se rapporte à un angle : elle le partage en deux angles égaux.",
  };

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <line x1="40" y1={by} x2="340" y2={by} stroke="#e2e8f0" strokeWidth="1.4" />
        <polygon
          points={`${ax},${ay} ${bx},${by} ${cx},${cy}`}
          fill="#f8fafc"
          stroke="#334155"
          strokeWidth="2"
        />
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

        {famille === "hauteur" ? (
          <g>
            <line x1={ax} y1={ay} x2={ax} y2={by} stroke="#b91c1c" strokeWidth="2.2" />
            <rect
              x={ax - 5}
              y={by - 11}
              width="11"
              height="11"
              fill="none"
              stroke="#b91c1c"
              strokeWidth="1.2"
            />
          </g>
        ) : null}
        {famille === "mediane" ? (
          <g>
            <line x1={ax} y1={ay} x2={mBC.x} y2={mBC.y} stroke="#7c3aed" strokeWidth="2.2" />
            <circle cx={mBC.x} cy={mBC.y} r="3.5" fill="#7c3aed" />
          </g>
        ) : null}
        {famille === "mediatrice" ? (
          <g>
            <line
              x1={mBC.x}
              y1={by - 75}
              x2={mBC.x}
              y2={by + 32}
              stroke="#15803d"
              strokeWidth="2.2"
            />
            <circle cx={mBC.x} cy={mBC.y} r="3.5" fill="#15803d" />
            <rect
              x={mBC.x}
              y={by - 11}
              width="11"
              height="11"
              fill="none"
              stroke="#15803d"
              strokeWidth="1.2"
            />
          </g>
        ) : null}
        {famille === "bissectrice" ? (
          <line
            x1={ax}
            y1={ay}
            x2={mBC.x + (ax - mBC.x) * 0.12}
            y2={by}
            stroke="#ca8a04"
            strokeWidth="2.2"
          />
        ) : null}
      </svg>

      <Ctrl label="position du sommet A" value={ax} min={20} max={350} step={2} onChange={setAx} />

      <Choice<Famille>
        label="Droite à tracer"
        value={famille}
        onChange={setFamille}
        options={[
          { value: "hauteur", label: "hauteur" },
          { value: "mediane", label: "médiane" },
          { value: "mediatrice", label: "médiatrice de [BC]" },
          { value: "bissectrice", label: "bissectrice de l'angle A" },
        ]}
      />

      <Verdict tone="ok">{texte[famille]}</Verdict>

      {Math.abs(ax - mBC.x) < 8 ? (
        <Verdict tone="warn">
          A est juste au-dessus du milieu de [BC] : le triangle est isocèle, et les quatre droites
          issues de A se confondent. C'est le seul cas où cela arrive, et cela sert souvent à
          démontrer.
        </Verdict>
      ) : (
        <p className="text-xs text-muted-foreground">
          Bon réflexe pour ne plus les confondre : demande-toi d'abord si la droite part d'un
          sommet, ou si elle se rapporte à un côté ou à un angle.
        </p>
      )}
    </div>
  );
}
