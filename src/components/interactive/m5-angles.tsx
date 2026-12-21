import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 5ème : angles et cercle. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

function fr(x: number, n = 1): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ================================================================== */
/* Chapitre 11 : les angles                                            */
/* ================================================================== */

export function ComplementaireSupplementaire() {
  const [a, setA] = useState(37);

  const complementaire = 90 - a;
  const supplementaire = 180 - a;
  const existeComplementaire = a < 90;

  const r = (a * Math.PI) / 180;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 170" width="100%" height="170" xmlns="http://www.w3.org/2000/svg">
        <g>
          <path
            d={`M 95 130 L 180 130 A 85 85 0 0 0 ${95 + Math.cos(r) * 85} ${130 - Math.sin(r) * 85} Z`}
            fill="#bfdbfe"
            opacity="0.7"
          />
          <line x1="95" y1="130" x2="180" y2="130" stroke="#334155" strokeWidth="2" />
          <line
            x1="95"
            y1="130"
            x2={95 + Math.cos(r) * 85}
            y2={130 - Math.sin(r) * 85}
            stroke="#2563eb"
            strokeWidth="2.4"
          />
          <text x="110" y="120" fontSize="11" fontWeight="700" fill="#1e3a8a">
            {a}°
          </text>
        </g>
        <g>
          <path
            d={`M 265 130 L 350 130 A 85 85 0 0 0 ${265 + Math.cos(r) * 85} ${130 - Math.sin(r) * 85} Z`}
            fill="#bfdbfe"
            opacity="0.7"
          />
          <path
            d={`M 265 130 L ${265 + Math.cos(r) * 85} ${130 - Math.sin(r) * 85} A 85 85 0 0 0 180 130 Z`}
            fill="#bbf7d0"
            opacity="0.7"
          />
          <line x1="180" y1="130" x2="350" y2="130" stroke="#334155" strokeWidth="2" />
          <line
            x1="265"
            y1="130"
            x2={265 + Math.cos(r) * 85}
            y2={130 - Math.sin(r) * 85}
            stroke="#2563eb"
            strokeWidth="2.4"
          />
          <text x="280" y="120" fontSize="11" fontWeight="700" fill="#1e3a8a">
            {a}°
          </text>
          <text x="215" y="110" fontSize="11" fontWeight="700" fill="#14532d">
            {supplementaire}°
          </text>
          <text x="265" y="156" textAnchor="middle" fontSize="10" fill="#475569">
            angle plat : 180°
          </text>
        </g>
      </svg>

      <Ctrl label="mesure de l'angle" value={a} min={1} max={179} step={1} onChange={setA} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat
          label="complémentaire (90 − a)"
          value={existeComplementaire ? `${complementaire}°` : "il n'en a pas"}
        />
        <Stat label="supplémentaire (180 − a)" value={`${supplementaire}°`} />
      </div>

      <Verdict tone="ok">
        Deux angles sont complémentaires quand leur somme vaut 90 degrés, et supplémentaires quand
        elle vaut 180. Pour retenir : dans l'alphabet C vient avant S, et 90 vient avant 180.
      </Verdict>

      <Verdict tone={existeComplementaire ? "warn" : "bad"}>
        {existeComplementaire
          ? `Vérification : ${a} + ${complementaire} = 90, et ${a} + ${supplementaire} = 180.`
          : `Un angle de ${a} degrés dépasse déjà 90 à lui seul : il n'a pas de complémentaire. Seuls les angles aigus en ont un.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Tu rencontres déjà ces notions sans le savoir. Dans un triangle rectangle, les deux angles
        aigus sont complémentaires. Et deux angles adjacents qui forment un angle plat sont
        supplémentaires.
      </p>
    </div>
  );
}

export function AnglesOpposesSommet() {
  const [angle, setAngle] = useState(65);
  const [montre, setMontre] = useState(false);

  const cx = 190;
  const cy = 105;
  const L = 130;
  const r = (angle * Math.PI) / 180;
  const autre = 180 - angle;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <line x1={cx - L} y1={cy} x2={cx + L} y2={cy} stroke="#334155" strokeWidth="2.2" />
        <line
          x1={cx - Math.cos(r) * L}
          y1={cy + Math.sin(r) * L}
          x2={cx + Math.cos(r) * L}
          y2={cy - Math.sin(r) * L}
          stroke="#334155"
          strokeWidth="2.2"
        />
        {montre ? (
          <g>
            <path
              d={`M ${cx + 45} ${cy} A 45 45 0 0 0 ${cx + Math.cos(r) * 45} ${cy - Math.sin(r) * 45} Z`}
              fill="#bfdbfe"
            />
            <path
              d={`M ${cx - 45} ${cy} A 45 45 0 0 0 ${cx - Math.cos(r) * 45} ${cy + Math.sin(r) * 45} Z`}
              fill="#bfdbfe"
            />
            <path
              d={`M ${cx + Math.cos(r) * 45} ${cy - Math.sin(r) * 45} A 45 45 0 0 0 ${cx - 45} ${cy} Z`}
              fill="#bbf7d0"
            />
            <path
              d={`M ${cx - Math.cos(r) * 45} ${cy + Math.sin(r) * 45} A 45 45 0 0 0 ${cx + 45} ${cy} Z`}
              fill="#bbf7d0"
            />
            <text x={cx + 56} y={cy - 12} fontSize="11" fontWeight="700" fill="#1e3a8a">
              {angle}°
            </text>
            <text x={cx - 72} y={cy + 20} fontSize="11" fontWeight="700" fill="#1e3a8a">
              {angle}°
            </text>
            <text x={cx - 16} y={cy - 44} fontSize="11" fontWeight="700" fill="#14532d">
              {autre}°
            </text>
            <text x={cx - 6} y={cy + 56} fontSize="11" fontWeight="700" fill="#14532d">
              {autre}°
            </text>
          </g>
        ) : null}
        <circle cx={cx} cy={cy} r="4" fill="#0f172a" />
      </svg>

      <Ctrl
        label="inclinaison de la seconde droite"
        value={angle}
        min={10}
        max={170}
        step={1}
        onChange={setAngle}
      />

      <button type="button" onClick={() => setMontre((m) => !m)} className={montre ? BTN_ON : BTN}>
        {montre ? "Cacher les quatre angles" : "Colorer les quatre angles"}
      </button>

      {montre ? (
        <div className="grid gap-2 sm:grid-cols-3">
          <Stat label="angles bleus" value={`${angle}° et ${angle}°`} />
          <Stat label="angles verts" value={`${autre}° et ${autre}°`} />
          <Stat label="somme des quatre" value="360°" />
        </div>
      ) : null}

      <Verdict tone="ok">
        Les angles de même couleur sont opposés par le sommet, et ils ont toujours la même mesure.
        Fais pivoter la droite : les deux couleurs changent ensemble, mais jamais l'égalité.
      </Verdict>

      <Verdict tone="warn">
        La démonstration tient en deux lignes. Deux angles adjacents forment un angle plat, donc
        leur somme vaut 180. Comme chacun des angles bleus complète le même angle vert à 180 degrés,
        ils sont égaux entre eux.
      </Verdict>
    </div>
  );
}

export function AnglesParallelesSecante() {
  const [inclinaison, setInclinaison] = useState(0);
  const [couple, setCouple] = useState<
    "alternes-internes" | "alternes-externes" | "correspondants"
  >("alternes-internes");

  const paralleles = Math.abs(inclinaison) < 2;
  const y1 = 70;
  const y2 = 165;

  // La seconde droite pivote autour de son point d'intersection avec la sécante.
  const xi1 = 150;
  const xi2 = 235;
  const pente = Math.tan((inclinaison * Math.PI) / 180);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 230" width="100%" height="230" xmlns="http://www.w3.org/2000/svg">
        <line x1="25" y1={y1} x2="355" y2={y1} stroke="#334155" strokeWidth="2.2" />
        <line
          x1="25"
          y1={y2 + (25 - xi2) * pente}
          x2="355"
          y2={y2 + (355 - xi2) * pente}
          stroke="#334155"
          strokeWidth="2.2"
        />
        <line x1="110" y1="18" x2="275" y2="215" stroke="#b91c1c" strokeWidth="2" />
        <text x="358" y={y1 + 4} fontSize="10" fill="#334155">
          (d)
        </text>
        <text x="358" y={y2 + 4} fontSize="10" fill="#334155">
          (d')
        </text>
        <circle cx={xi1} cy={y1} r="3.5" fill="#0f172a" />
        <circle cx={xi2} cy={y2} r="3.5" fill="#0f172a" />

        {couple === "alternes-internes" ? (
          <g>
            <text x={xi1 + 14} y={y1 + 20} fontSize="12" fontWeight="700" fill="#1e3a8a">
              a
            </text>
            <text x={xi2 - 22} y={y2 - 10} fontSize="12" fontWeight="700" fill="#1e3a8a">
              a'
            </text>
          </g>
        ) : null}
        {couple === "alternes-externes" ? (
          <g>
            <text x={xi1 - 26} y={y1 - 12} fontSize="12" fontWeight="700" fill="#14532d">
              b
            </text>
            <text x={xi2 + 12} y={y2 + 22} fontSize="12" fontWeight="700" fill="#14532d">
              b'
            </text>
          </g>
        ) : null}
        {couple === "correspondants" ? (
          <g>
            <text x={xi1 + 14} y={y1 - 10} fontSize="12" fontWeight="700" fill="#92400e">
              c
            </text>
            <text x={xi2 + 14} y={y2 - 10} fontSize="12" fontWeight="700" fill="#92400e">
              c'
            </text>
          </g>
        ) : null}
      </svg>

      <Ctrl
        label="inclinaison de (d')"
        value={inclinaison}
        min={-25}
        max={25}
        step={1}
        onChange={setInclinaison}
      />

      <Choice<"alternes-internes" | "alternes-externes" | "correspondants">
        label="Couple observé"
        value={couple}
        onChange={setCouple}
        options={[
          { value: "alternes-internes", label: "alternes-internes" },
          { value: "alternes-externes", label: "alternes-externes" },
          { value: "correspondants", label: "correspondants" },
        ]}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat
          label="les deux droites sont"
          value={paralleles ? "parallèles" : "sécantes au loin"}
        />
        <Stat label="les deux angles sont" value={paralleles ? "égaux" : "différents"} />
      </div>

      <Verdict tone={paralleles ? "ok" : "warn"}>
        {paralleles
          ? "Les droites sont parallèles, et les deux angles du couple sont égaux. C'est la propriété directe, celle qui sert à calculer."
          : `(d') est inclinée de ${fr(Math.abs(inclinaison))} degrés : les deux angles ne sont plus égaux, et les droites finiront par se couper, même loin de la figure.`}
      </Verdict>

      <Verdict tone="ok">
        {couple === "alternes-internes"
          ? "Les alternes-internes sont entre les deux droites, de part et d'autre de la sécante."
          : couple === "alternes-externes"
            ? "Les alternes-externes sont à l'extérieur des deux droites, de part et d'autre de la sécante."
            : "Les correspondants sont du même côté de la sécante, l'un à l'intérieur et l'autre à l'extérieur."}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        La réciproque est la plus utile : si deux de ces angles sont égaux, alors les droites sont
        parallèles. C'est ainsi qu'on démontre un parallélisme sans règle ni équerre.
      </p>
    </div>
  );
}

/* ================================================================== */
/* Chapitre 12 : le cercle                                             */
/* ================================================================== */

export function CercleCirconscrit() {
  const [ax, setAx] = useState(160);
  const [ay, setAy] = useState(50);

  const bx = 90;
  const by = 170;
  const cx2 = 260;
  const cy2 = 170;

  // Centre du cercle circonscrit, intersection des médiatrices.
  const d = 2 * (ax * (by - cy2) + bx * (cy2 - ay) + cx2 * (ay - by));
  const ox =
    ((ax * ax + ay * ay) * (by - cy2) +
      (bx * bx + by * by) * (cy2 - ay) +
      (cx2 * cx2 + cy2 * cy2) * (ay - by)) /
    (d === 0 ? 1 : d);
  const oy =
    ((ax * ax + ay * ay) * (cx2 - bx) +
      (bx * bx + by * by) * (ax - cx2) +
      (cx2 * cx2 + cy2 * cy2) * (bx - ax)) /
    (d === 0 ? 1 : d);
  const r = Math.hypot(ax - ox, ay - oy);

  const mAB = { x: (ax + bx) / 2, y: (ay + by) / 2 };
  const mBC = { x: (bx + cx2) / 2, y: (by + cy2) / 2 };
  const mAC = { x: (ax + cx2) / 2, y: (ay + cy2) / 2 };

  // Détection du triangle rectangle : le centre tombe sur un milieu de côté.
  const surMilieu =
    Math.hypot(ox - mBC.x, oy - mBC.y) < 7 ||
    Math.hypot(ox - mAB.x, oy - mAB.y) < 7 ||
    Math.hypot(ox - mAC.x, oy - mAC.y) < 7;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 230" width="100%" height="230" xmlns="http://www.w3.org/2000/svg">
        <circle cx={ox} cy={oy} r={r} fill="none" stroke="#2563eb" strokeWidth="1.6" />
        <polygon
          points={`${ax},${ay} ${bx},${by} ${cx2},${cy2}`}
          fill="#f8fafc"
          stroke="#334155"
          strokeWidth="2"
        />
        <line
          x1={mAB.x}
          y1={mAB.y}
          x2={ox}
          y2={oy}
          stroke="#b91c1c"
          strokeWidth="1.2"
          strokeDasharray="4 3"
        />
        <line
          x1={mBC.x}
          y1={mBC.y}
          x2={ox}
          y2={oy}
          stroke="#b91c1c"
          strokeWidth="1.2"
          strokeDasharray="4 3"
        />
        <line
          x1={mAC.x}
          y1={mAC.y}
          x2={ox}
          y2={oy}
          stroke="#b91c1c"
          strokeWidth="1.2"
          strokeDasharray="4 3"
        />
        <circle cx={mAB.x} cy={mAB.y} r="3" fill="#b91c1c" />
        <circle cx={mBC.x} cy={mBC.y} r="3" fill="#b91c1c" />
        <circle cx={mAC.x} cy={mAC.y} r="3" fill="#b91c1c" />
        <circle cx={ox} cy={oy} r="5" fill="#7c3aed" />
        <text x={ox + 8} y={oy - 6} fontSize="11" fontWeight="700" fill="#5b21b6">
          O
        </text>
        <circle cx={ax} cy={ay} r="4" fill="#0f172a" />
        <circle cx={bx} cy={by} r="4" fill="#0f172a" />
        <circle cx={cx2} cy={cy2} r="4" fill="#0f172a" />
        <text x={ax - 4} y={ay - 9} fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={bx - 15} y={by + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx2 + 7} y={cy2 + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          C
        </text>
      </svg>

      <Ctrl
        label="position horizontale de A"
        value={ax}
        min={30}
        max={340}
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

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="rayon du cercle" value={String(Math.round(r))} />
        <Stat label="le centre est sur un côté ?" value={surMilieu ? "oui" : "non"} />
      </div>

      <Verdict tone="ok">
        Les trois médiatrices se croisent toujours en un seul point. C'est normal : le centre doit
        être à égale distance de A et de B, donc sur la médiatrice de [AB], et à égale distance de B
        et de C, donc sur celle de [BC]. Il est alors automatiquement sur la troisième.
      </Verdict>

      {surMilieu ? (
        <Verdict tone="warn">
          Le centre est tombé sur le milieu d'un côté : le triangle est rectangle, et ce côté est
          son hypoténuse. Le rayon vaut donc la moitié de l'hypoténuse, ce qui est le cas
          particulier à retenir.
        </Verdict>
      ) : (
        <p className="text-xs text-muted-foreground">
          Déplace A jusqu'à ce que le centre tombe exactement sur le milieu d'un côté : tu auras
          construit un triangle rectangle.
        </p>
      )}
    </div>
  );
}

export function PositionsDeuxCercles() {
  const [r1, setR1] = useState(70);
  const [r2, setR2] = useState(30);
  const [dist, setDist] = useState(100);

  const grand = Math.max(r1, r2);
  const petit = Math.min(r1, r2);
  const somme = grand + petit;
  const difference = grand - petit;

  const position =
    dist > somme
      ? "disjoints extérieurement"
      : dist === somme
        ? "tangents extérieurement"
        : dist > difference
          ? "sécants"
          : dist === difference
            ? "tangents intérieurement"
            : "disjoints intérieurement";

  const explication: Record<string, string> = {
    "disjoints extérieurement":
      "La distance des centres dépasse la somme des rayons : les cercles sont l'un à côté de l'autre, sans aucun point commun.",
    "tangents extérieurement":
      "La distance des centres vaut exactement la somme des rayons : les cercles se touchent en un seul point, chacun restant à l'extérieur de l'autre.",
    sécants:
      "La distance des centres est comprise entre la différence et la somme des rayons : les cercles se coupent en deux points.",
    "tangents intérieurement":
      "La distance des centres vaut exactement la différence des rayons : le petit touche le grand de l'intérieur, en un seul point.",
    "disjoints intérieurement":
      "La distance des centres est inférieure à la différence des rayons : le petit cercle est entièrement à l'intérieur du grand, sans le toucher.",
  };

  const o1 = 120;
  const o2 = o1 + dist;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <circle
          cx={o1}
          cy="105"
          r={r1}
          fill="#dbeafe"
          fillOpacity="0.4"
          stroke="#2563eb"
          strokeWidth="2"
        />
        <circle
          cx={o2}
          cy="105"
          r={r2}
          fill="#dcfce7"
          fillOpacity="0.4"
          stroke="#15803d"
          strokeWidth="2"
        />
        <line
          x1={o1}
          y1="105"
          x2={o2}
          y2="105"
          stroke="#b91c1c"
          strokeWidth="1.6"
          strokeDasharray="5 3"
        />
        <circle cx={o1} cy="105" r="3.5" fill="#1e3a8a" />
        <circle cx={o2} cy="105" r="3.5" fill="#14532d" />
        <text x={o1 - 6} y="95" fontSize="11" fontWeight="700" fill="#1e3a8a">
          O
        </text>
        <text x={o2 - 4} y="95" fontSize="11" fontWeight="700" fill="#14532d">
          O'
        </text>
        <text x={(o1 + o2) / 2} y="122" textAnchor="middle" fontSize="10" fill="#7f1d1d">
          {dist}
        </text>
      </svg>

      <Ctrl
        label="rayon du premier cercle"
        value={r1}
        min={20}
        max={90}
        step={1}
        onChange={setR1}
      />
      <Ctrl label="rayon du second cercle" value={r2} min={10} max={70} step={1} onChange={setR2} />
      <Ctrl
        label="distance des centres"
        value={dist}
        min={0}
        max={200}
        step={1}
        onChange={setDist}
      />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="somme des rayons" value={String(somme)} />
        <Stat label="différence des rayons" value={String(difference)} />
        <Stat label="distance des centres" value={String(dist)} />
      </div>

      <Verdict tone="ok">
        Position : {position}. {explication[position] ?? ""}
      </Verdict>

      <Verdict tone="warn">
        La méthode est toujours la même : calcule la somme et la différence des rayons, puis place
        la distance des centres par rapport à ces deux nombres. Les deux valeurs charnières ici sont{" "}
        {difference} et {somme}.
      </Verdict>
    </div>
  );
}

export function CercleTangentePosition() {
  const [dist, setDist] = useState(90);
  const [angle, setAngle] = useState(40);

  const cx = 150;
  const cy = 110;
  const rayon = 65;
  const r = (angle * Math.PI) / 180;
  const mx = cx + Math.cos(r) * dist;
  const my = cy - Math.sin(r) * dist;

  const place =
    dist < rayon ? "à l'intérieur du disque" : dist > rayon ? "à l'extérieur" : "sur le cercle";
  const surCercle = Math.abs(dist - rayon) < 2;

  // Tangente au point de contact dans la direction de M.
  const tx = cx + Math.cos(r) * rayon;
  const ty = cy - Math.sin(r) * rayon;
  const perp = { x: -Math.sin(r), y: -Math.cos(r) };

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 220" width="100%" height="220" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={rayon} fill="#eff6ff" stroke="#2563eb" strokeWidth="2" />
        <circle cx={cx} cy={cy} r="3.5" fill="#0f172a" />
        <text x={cx + 6} y={cy - 5} fontSize="11" fontWeight="700" fill="#0f172a">
          O
        </text>

        <line
          x1={tx - perp.x * 95}
          y1={ty - perp.y * 95}
          x2={tx + perp.x * 95}
          y2={ty + perp.y * 95}
          stroke="#15803d"
          strokeWidth="2"
        />
        <line x1={cx} y1={cy} x2={tx} y2={ty} stroke="#b91c1c" strokeWidth="2" />
        <circle cx={tx} cy={ty} r="4" fill="#15803d" />
        <text x={tx + 7} y={ty - 6} fontSize="11" fontWeight="700" fill="#14532d">
          T
        </text>

        <circle cx={mx} cy={my} r="5" fill="#7c3aed" />
        <text x={mx + 7} y={my - 6} fontSize="11" fontWeight="700" fill="#5b21b6">
          M
        </text>
        <line
          x1={cx}
          y1={cy}
          x2={mx}
          y2={my}
          stroke="#7c3aed"
          strokeWidth="1"
          strokeDasharray="3 2"
        />

        <text x="285" y="35" fontSize="10" fill="#475569">
          rayon = {rayon}
        </text>
        <text x="285" y="51" fontSize="10" fill="#475569">
          OM = {dist}
        </text>
      </svg>

      <Ctrl label="distance OM" value={dist} min={0} max={140} step={1} onChange={setDist} />
      <Ctrl
        label="direction (degrés)"
        value={angle}
        min={0}
        max={359}
        step={1}
        onChange={setAngle}
      />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="position de M" value={place} />
        <Stat label="angle entre (OT) et la tangente" value="90°" />
      </div>

      <Verdict tone={surCercle ? "ok" : "warn"}>
        OM {dist < rayon ? "est plus petit que" : dist > rayon ? "dépasse" : "vaut exactement"} le
        rayon, donc M est {place}.
      </Verdict>

      <Verdict tone="ok">
        La tangente verte touche le cercle au seul point T, et elle est perpendiculaire au rayon
        [OT]. Conséquence pratique : T est le point de la tangente le plus proche du centre, et tous
        les autres points de cette droite sont à l'extérieur du cercle.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Rappel du vocabulaire : le diamètre vaut deux fois le rayon et c'est la plus longue des
        cordes, une corde joint deux points du cercle sans passer forcément par le centre, et un arc
        est une portion du cercle.
      </p>
    </div>
  );
}
