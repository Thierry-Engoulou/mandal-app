import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 6ème, cercle, angles, triangles. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

const PI = 3.14;

function arrondi(x: number, n = 2): string {
  return (Math.round(x * 10 ** n) / 10 ** n).toString().replace(".", ",");
}

/* ------------------------------------------------------------------ */
/* 1. Le vocabulaire du cercle                                         */
/* ------------------------------------------------------------------ */

export function CercleVocabulaire() {
  const [rayon, setRayon] = useState(70);
  const [dist, setDist] = useState(50);
  const [angle, setAngle] = useState(40);

  const cx = 150;
  const cy = 105;
  const r = (angle * Math.PI) / 180;
  const mx = cx + Math.cos(r) * dist;
  const my = cy - Math.sin(r) * dist;
  const place =
    dist < rayon
      ? "à l'intérieur (dans le disque)"
      : dist > rayon
        ? "à l'extérieur"
        : "sur le cercle";

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <circle cx={cx} cy={cy} r={rayon} fill="#eff6ff" stroke="#2563eb" strokeWidth="2" />
        <circle cx={cx} cy={cy} r="3.5" fill="#0f172a" />
        <text x={cx + 6} y={cy - 4} fontSize="11" fontWeight="700" fill="#0f172a">
          O
        </text>

        <line x1={cx} y1={cy} x2={cx + rayon} y2={cy} stroke="#15803d" strokeWidth="2" />
        <text
          x={cx + rayon / 2}
          y={cy - 6}
          textAnchor="middle"
          fontSize="10"
          fontWeight="700"
          fill="#14532d"
        >
          rayon
        </text>

        <line
          x1={cx - rayon}
          y1={cy + 28}
          x2={cx + rayon}
          y2={cy + 28}
          stroke="#b91c1c"
          strokeWidth="2"
        />
        <text x={cx} y={cy + 44} textAnchor="middle" fontSize="10" fontWeight="700" fill="#7f1d1d">
          diamètre = 2 × rayon
        </text>

        <circle cx={mx} cy={my} r="5" fill="#7c3aed" />
        <text x={mx + 7} y={my - 5} fontSize="11" fontWeight="700" fill="#5b21b6">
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

        <text x="285" y="40" fontSize="10" fill="#475569">
          OM = {dist}
        </text>
        <text x="285" y="56" fontSize="10" fill="#475569">
          r = {rayon}
        </text>
      </svg>

      <Ctrl label="rayon du cercle" value={rayon} min={30} max={95} step={1} onChange={setRayon} />
      <Ctrl label="distance OM" value={dist} min={0} max={130} step={1} onChange={setDist} />
      <Ctrl
        label="direction de M (degrés)"
        value={angle}
        min={0}
        max={359}
        step={1}
        onChange={setAngle}
      />

      <Verdict tone={dist === rayon ? "ok" : "warn"}>
        OM {dist < rayon ? "<" : dist > rayon ? ">" : "="} r, donc M est {place}.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Le cercle est la ligne seule ; le disque est la ligne et tout ce qu'elle entoure. La plus
        longue corde est le diamètre : aucune corde ne peut dépasser {2 * rayon}.
      </p>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 2. Périmètre ou aire du disque                                      */
/* ------------------------------------------------------------------ */

export function PerimetreAireDisque() {
  const [r, setR] = useState(3);
  const [question, setQuestion] = useState<"grillage" | "peinture">("grillage");
  const [choix, setChoix] = useState<"perimetre" | "aire" | "">("");

  const p = 2 * PI * r;
  const s = PI * r * r;
  const bonne = question === "grillage" ? "perimetre" : "aire";
  const correct = choix === bonne;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 180" width="100%" height="180" xmlns="http://www.w3.org/2000/svg">
        <circle cx="110" cy="90" r={r * 14} fill="#dbeafe" stroke="#2563eb" strokeWidth="2.5" />
        <line x1="110" y1="90" x2={110 + r * 14} y2="90" stroke="#15803d" strokeWidth="2" />
        <text x={110 + (r * 14) / 2} y="84" textAnchor="middle" fontSize="10" fill="#14532d">
          r = {r}
        </text>
        <rect
          x="235"
          y="40"
          width={Math.min(p * 2, 130)}
          height="14"
          fill="#2563eb"
          opacity="0.7"
        />
        <text x="235" y="34" fontSize="9" fill="#1e3a8a">
          le tour déroulé : {arrondi(p)} cm
        </text>
        <rect
          x="235"
          y="78"
          width={Math.min(Math.sqrt(s) * 6, 110)}
          height={Math.min(Math.sqrt(s) * 6, 80)}
          fill="#15803d"
          opacity="0.25"
          stroke="#15803d"
        />
        <text x="235" y="72" fontSize="9" fill="#14532d">
          la surface : {arrondi(s)} cm²
        </text>
      </svg>

      <Ctrl label="rayon (cm)" value={r} min={1} max={9} step={1} onChange={setR} />

      <div className="grid gap-2 sm:grid-cols-2">
        <Stat label="périmètre P = 2 × π × r" value={`${arrondi(p)} cm`} />
        <Stat label="aire S = π × r × r" value={`${arrondi(s)} cm²`} />
      </div>

      <Verdict tone="warn">
        Quand le rayon double, le périmètre double, mais l'aire est multipliée par quatre. Essaie
        avec r = 2 puis r = 4.
      </Verdict>

      <Choice<"grillage" | "peinture">
        label="Le problème"
        value={question}
        onChange={(v) => {
          setQuestion(v);
          setChoix("");
        }}
        options={[
          { value: "grillage", label: "entourer d'un grillage" },
          { value: "peinture", label: "peindre le fond" },
        ]}
      />

      <div className="flex gap-2">
        <button
          type="button"
          onClick={() => setChoix("perimetre")}
          className={choix === "perimetre" ? BTN_ON : BTN}
        >
          périmètre
        </button>
        <button
          type="button"
          onClick={() => setChoix("aire")}
          className={choix === "aire" ? BTN_ON : BTN}
        >
          aire
        </button>
      </div>

      {choix !== "" ? (
        <Verdict tone={correct ? "ok" : "bad"}>
          {correct
            ? `Oui : ${question === "grillage" ? `un tour, donc un périmètre, en cm (${arrondi(p)} cm.` : `une surface, donc une aire, en cm²) ${arrondi(s)} cm².`}`
            : `Non. ${question === "grillage" ? "Entourer, c'est faire le tour : c'est un périmètre, et la réponse sera en cm." : "Peindre, c'est couvrir une surface : c'est une aire, et la réponse sera en cm²."}`}
        </Verdict>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 3. Lire le rapporteur                                               */
/* ------------------------------------------------------------------ */

const ANGLES_A_LIRE: ReadonlyArray<number> = [35, 120, 75, 145, 50, 95, 20, 160];

export function MesurerAngleRapporteur() {
  const [rang, setRang] = useState(0);
  const [saisie, setSaisie] = useState("");
  const [nature, setNature] = useState<"aigu" | "droit" | "obtus" | "">("");
  const [verifie, setVerifie] = useState(false);

  const vrai = ANGLES_A_LIRE[rang] ?? 0;
  const r = (vrai * Math.PI) / 180;
  const lu = Number(saisie);
  const correct = lu === vrai;
  const inverse = lu === 180 - vrai;
  const natureVraie = vrai < 90 ? "aigu" : vrai === 90 ? "droit" : "obtus";
  const natureOk = nature === natureVraie;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <path
          d="M 60 160 A 110 110 0 0 1 280 160"
          fill="#f8fafc"
          stroke="#cbd5e1"
          strokeWidth="1.2"
        />
        {Array.from({ length: 19 }, (_, i) => i * 10).map((g) => {
          const a = (g * Math.PI) / 180;
          return (
            <g key={g}>
              <line
                x1={170 + Math.cos(Math.PI - a) * 110}
                y1={160 - Math.sin(Math.PI - a) * 110}
                x2={170 + Math.cos(Math.PI - a) * 100}
                y2={160 - Math.sin(Math.PI - a) * 100}
                stroke="#94a3b8"
                strokeWidth="1"
              />
              <text
                x={170 + Math.cos(Math.PI - a) * 92}
                y={164 - Math.sin(Math.PI - a) * 92}
                textAnchor="middle"
                fontSize="7"
                fill="#64748b"
              >
                {g}
              </text>
            </g>
          );
        })}
        <line x1="170" y1="160" x2="280" y2="160" stroke="#334155" strokeWidth="2.4" />
        <line
          x1="170"
          y1="160"
          x2={170 + Math.cos(r) * 110}
          y2={160 - Math.sin(r) * 110}
          stroke="#2563eb"
          strokeWidth="2.4"
        />
        <circle cx="170" cy="160" r="3.5" fill="#0f172a" />
        <text x="162" y="178" fontSize="11" fontWeight="700" fill="#0f172a">
          S
        </text>
      </svg>

      <Choice<"aigu" | "droit" | "obtus">
        label="D'abord : cet angle est-il…"
        value={nature === "" ? "aigu" : nature}
        onChange={setNature}
        options={[
          { value: "aigu", label: "aigu" },
          { value: "droit", label: "droit" },
          { value: "obtus", label: "obtus" },
        ]}
      />

      <input
        value={saisie}
        onChange={(e) => setSaisie(e.target.value.replace(/\D/g, ""))}
        placeholder="la mesure en degrés"
        className="w-full rounded border border-border bg-background px-2 py-1 text-sm"
        aria-label="mesure"
      />

      {!verifie ? (
        <button
          type="button"
          disabled={saisie === "" || nature === ""}
          onClick={() => setVerifie(true)}
          className={BTN}
        >
          Vérifier
        </button>
      ) : (
        <div className="space-y-2">
          <Verdict tone={correct ? "ok" : "bad"}>
            {correct
              ? `Juste : ${vrai}°.`
              : inverse
                ? `Non : tu as suivi la mauvaise série de graduations. La somme des deux lectures fait toujours 180 : ${lu} + ${vrai} = 180. La bonne réponse est ${vrai}°.`
                : `Non : l'angle mesure ${vrai}°.`}
          </Verdict>
          <Verdict tone={natureOk ? "ok" : "warn"}>
            {natureOk
              ? `Et tu avais bien vu qu'il était ${natureVraie} : ta lecture le confirme.`
              : `Tu l'avais annoncé ${nature}, il est ${natureVraie}. Décider de la nature avant de lire est ce qui permet d'attraper l'erreur de graduation.`}
          </Verdict>
          <button
            type="button"
            onClick={() => {
              setRang((x) => (x + 1) % ANGLES_A_LIRE.length);
              setSaisie("");
              setNature("");
              setVerifie(false);
            }}
            className={BTN}
          >
            Angle suivant
          </button>
        </div>
      )}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 4. Classer les angles                                               */
/* ------------------------------------------------------------------ */

function nomAngle(a: number): string {
  if (a === 0) return "nul";
  if (a < 90) return "aigu";
  if (a === 90) return "droit";
  if (a < 180) return "obtus";
  if (a === 180) return "plat";
  if (a < 360) return "rentrant";
  return "plein";
}

export function ClasserAngles() {
  const [a, setA] = useState(45);

  const r = (Math.min(a, 180) * Math.PI) / 180;
  const nom = nomAngle(a);

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 180" width="100%" height="180" xmlns="http://www.w3.org/2000/svg">
        <path
          d={`M 190 120 L 300 120 A 110 110 0 ${a > 180 ? 1 : 0} 0 ${190 + Math.cos((a * Math.PI) / 180) * 110} ${120 - Math.sin((a * Math.PI) / 180) * 110} Z`}
          fill="#dbeafe"
          opacity="0.6"
        />
        <line x1="190" y1="120" x2="300" y2="120" stroke="#334155" strokeWidth="2.4" />
        <line
          x1="190"
          y1="120"
          x2={190 + Math.cos((a * Math.PI) / 180) * 110}
          y2={120 - Math.sin((a * Math.PI) / 180) * 110}
          stroke="#2563eb"
          strokeWidth="2.4"
        />
        <circle cx="190" cy="120" r="3.5" fill="#0f172a" />
        {a === 90 ? (
          <rect
            x="190"
            y="110"
            width="11"
            height="11"
            fill="none"
            stroke="#b91c1c"
            strokeWidth="1.4"
          />
        ) : null}
        <text x="190" y="160" textAnchor="middle" fontSize="13" fontWeight="700" fill="#0f172a">
          {a}°, angle {nom}
        </text>
        <line x1="20" y1="30" x2="20" y2="30" stroke="none" />
        <text x="20" y="26" fontSize="9" fill="#64748b">
          seuils : 90° et 180°
        </text>
        {r > 0 ? null : null}
      </svg>

      <Ctrl label="ouverture de l'angle" value={a} min={0} max={360} step={1} onChange={setA} />

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="nature" value={nom} />
        <Stat label="saillant ?" value={a <= 180 ? "oui" : "non"} />
        <Stat label="angle rentrant associé" value={a <= 180 ? `${360 - a}°` : `${360 - a}°`} />
      </div>

      <Verdict tone={a === 89 || a === 91 ? "warn" : "ok"}>
        {a === 89 || a === 91
          ? "À un degré près de l'angle droit, et pourtant ce n'en est pas un. C'est pourquoi on ne juge jamais un angle droit à l'œil : on vérifie à l'équerre."
          : `Les deux angles formés par ces demi-droites font ensemble 360° : ${a}° et ${360 - a}°.`}
      </Verdict>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 5. La bissectrice au compas                                         */
/* ------------------------------------------------------------------ */

export function BissectriceCompas() {
  const [angle, setAngle] = useState(70);
  const [etape, setEtape] = useState<0 | 1 | 2 | 3>(0);

  const ox = 110;
  const oy = 160;
  const L = 150;
  const r1 = (angle * Math.PI) / 180;
  const demi = angle / 2;
  const rb = (demi * Math.PI) / 180;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <line x1={ox} y1={oy} x2={ox + L} y2={oy} stroke="#334155" strokeWidth="2.4" />
        <line
          x1={ox}
          y1={oy}
          x2={ox + Math.cos(r1) * L}
          y2={oy - Math.sin(r1) * L}
          stroke="#334155"
          strokeWidth="2.4"
        />
        <circle cx={ox} cy={oy} r="3.5" fill="#0f172a" />
        <text x={ox - 14} y={oy + 6} fontSize="12" fontWeight="700" fill="#0f172a">
          O
        </text>

        {etape >= 1 ? (
          <g>
            <path
              d={`M ${ox + 70} ${oy} A 70 70 0 0 0 ${ox + Math.cos(r1) * 70} ${oy - Math.sin(r1) * 70}`}
              fill="none"
              stroke="#2563eb"
              strokeWidth="1.3"
            />
            <circle cx={ox + 70} cy={oy} r="4" fill="#2563eb" />
            <circle cx={ox + Math.cos(r1) * 70} cy={oy - Math.sin(r1) * 70} r="4" fill="#2563eb" />
            <text x={ox + 74} y={oy + 16} fontSize="10" fill="#1e3a8a">
              A
            </text>
            <text
              x={ox + Math.cos(r1) * 70 - 14}
              y={oy - Math.sin(r1) * 70 - 6}
              fontSize="10"
              fill="#1e3a8a"
            >
              B
            </text>
          </g>
        ) : null}

        {etape >= 2 ? (
          <g>
            <circle
              cx={ox + 70}
              cy={oy}
              r="52"
              fill="none"
              stroke="#15803d"
              strokeWidth="1"
              strokeDasharray="4 3"
            />
            <circle
              cx={ox + Math.cos(r1) * 70}
              cy={oy - Math.sin(r1) * 70}
              r="52"
              fill="none"
              stroke="#15803d"
              strokeWidth="1"
              strokeDasharray="4 3"
            />
          </g>
        ) : null}

        {etape >= 3 ? (
          <g>
            <line
              x1={ox}
              y1={oy}
              x2={ox + Math.cos(rb) * L}
              y2={oy - Math.sin(rb) * L}
              stroke="#b91c1c"
              strokeWidth="2.4"
            />
            <text
              x={ox + Math.cos(rb) * L + 4}
              y={oy - Math.sin(rb) * L}
              fontSize="11"
              fontWeight="700"
              fill="#7f1d1d"
            >
              [OC)
            </text>
          </g>
        ) : null}
      </svg>

      <Ctrl
        label="ouverture de l'angle"
        value={angle}
        min={20}
        max={160}
        step={1}
        onChange={(v) => {
          setAngle(v);
          setEtape(0);
        }}
      />

      <div className="flex flex-wrap gap-2">
        <button type="button" disabled={etape !== 0} onClick={() => setEtape(1)} className={BTN}>
          1. Arc depuis O
        </button>
        <button type="button" disabled={etape !== 1} onClick={() => setEtape(2)} className={BTN}>
          2. Deux arcs égaux depuis A et B
        </button>
        <button type="button" disabled={etape !== 2} onClick={() => setEtape(3)} className={BTN}>
          3. Tracer [OC)
        </button>
      </div>

      {etape === 3 ? (
        <div className="space-y-2">
          <div className="grid gap-2 sm:grid-cols-2">
            <Stat label="angle AOC" value={`${arrondi(demi, 1)}°`} />
            <Stat label="angle COB" value={`${arrondi(demi, 1)}°`} />
          </div>
          <Verdict tone="ok">
            Les deux moitiés sont égales au dixième de degré. Aucune mesure n'a été faite : tout
            repose sur des reports d'écartement. C'est pourquoi cette construction est plus précise
            que le rapporteur.
          </Verdict>
          <Verdict tone="warn">
            Pourquoi cela marche : C est à égale distance de A et de B, même écartement, et O aussi,
            par le premier arc. La droite (OC) est donc la médiatrice de [AB].
          </Verdict>
        </div>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 6. Construire un triangle                                           */
/* ------------------------------------------------------------------ */

export function ConstruireTriangle() {
  const [a, setA] = useState(6);
  const [b, setB] = useState(4);
  const [c, setC] = useState(5);

  const cotes = [a, b, c].sort((x, y) => y - x);
  const plusGrand = cotes[0] ?? 0;
  const somme = (cotes[1] ?? 0) + (cotes[2] ?? 0);
  const possible = plusGrand < somme;

  // Position du troisième sommet, si le triangle existe.
  const ech = 26;
  const x1 = 70;
  const y1 = 150;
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
          <text x="190" y="40" textAnchor="middle" fontSize="12" fontWeight="700" fill="#b91c1c">
            les deux arcs ne se croisent pas
          </text>
        )}
      </svg>

      <Ctrl label="AB (cm)" value={a} min={2} max={10} step={1} onChange={setA} />
      <Ctrl label="AC (cm)" value={b} min={1} max={10} step={1} onChange={setB} />
      <Ctrl label="BC (cm)" value={c} min={1} max={10} step={1} onChange={setC} />

      <Verdict tone={possible ? "ok" : "bad"}>
        {possible
          ? `Le plus grand côté mesure ${plusGrand} ; les deux autres font ${somme} ensemble. Comme ${plusGrand} < ${somme}, les arcs se croisent et le triangle existe.`
          : `Le plus grand côté mesure ${plusGrand}, et les deux autres ne font que ${somme} ensemble. Les arcs restent trop courts : aucun triangle n'est possible.`}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        On trace toujours le plus grand côté en premier, à la règle. Les deux autres se placent au
        compas, un arc depuis chaque extrémité. Périmètre : {a + b + c} cm.
      </p>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 7. Reconnaître un triangle                                          */
/* ------------------------------------------------------------------ */

export function TrianglesParticuliers() {
  const [ax, setAx] = useState(70);
  const [ay, setAy] = useState(40);

  const bx = 90;
  const by = 160;
  const cx = 250;
  const cy = 160;

  const ab = Math.hypot(ax - bx, ay - by);
  const ac = Math.hypot(ax - cx, ay - cy);
  const bc = Math.hypot(bx - cx, by - cy);
  const cotes = [ab, ac, bc];
  const proche = (u: number, v: number) => Math.abs(u - v) < 7;

  const equilateral = proche(ab, ac) && proche(ac, bc);
  const isocele = !equilateral && (proche(ab, ac) || proche(ac, bc) || proche(ab, bc));
  const maxC = Math.max(...cotes);
  const autres = cotes.filter((x) => x !== maxC);
  const rectangle =
    autres.length === 2 &&
    Math.abs(maxC * maxC - ((autres[0] ?? 0) ** 2 + (autres[1] ?? 0) ** 2)) < 700;

  const nature = equilateral
    ? "équilatéral"
    : rectangle && isocele
      ? "rectangle isocèle"
      : rectangle
        ? "rectangle"
        : isocele
          ? "isocèle"
          : "quelconque";

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 200" width="100%" height="200" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={`${ax},${ay} ${bx},${by} ${cx},${cy}`}
          fill="#f1f5f9"
          stroke="#334155"
          strokeWidth="2"
        />
        <circle cx={ax} cy={ay} r="4.5" fill="#b91c1c" />
        <circle cx={bx} cy={by} r="4" fill="#0f172a" />
        <circle cx={cx} cy={cy} r="4" fill="#0f172a" />
        <text x={ax - 4} y={ay - 9} fontSize="11" fontWeight="700" fill="#7f1d1d">
          A
        </text>
        <text x={bx - 14} y={by + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx + 6} y={cy + 6} fontSize="11" fontWeight="700" fill="#0f172a">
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
        max={330}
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

      <Verdict tone={nature === "quelconque" ? "warn" : "ok"}>
        Triangle {nature}.{" "}
        {nature === "équilatéral"
          ? "Ses trois angles valent 60°, quelle que soit sa taille."
          : nature === "isocèle"
            ? "Ses deux angles à la base sont égaux."
            : nature === "rectangle" || nature === "rectangle isocèle"
              ? "Son plus long côté est l'hypoténuse, opposée à l'angle droit."
              : "Aucune particularité, et ce n'est pas un défaut : c'est le cas général."}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Déplace A pour obtenir successivement un isocèle, un rectangle, puis un rectangle isocèle.
        L'équilatéral n'a qu'une seule forme possible.
      </p>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 8. Les droites du triangle                                          */
/* ------------------------------------------------------------------ */

type Famille = "hauteur" | "mediane" | "mediatrice" | "bissectrice";

export function DroitesDuTriangle() {
  const [ax, setAx] = useState(150);
  const [famille, setFamille] = useState<Famille>("hauteur");

  const ay = 50;
  const bx = 80;
  const by = 165;
  const cx = 270;
  const cy = 165;
  const mBC = { x: (bx + cx) / 2, y: (by + cy) / 2 };
  const piedHauteur = { x: ax, y: by };

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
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
        <text x={ax - 4} y={ay - 8} fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={bx - 14} y={by + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx + 6} y={cy + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          C
        </text>

        {famille === "hauteur" ? (
          <g>
            <line
              x1={ax}
              y1={ay}
              x2={piedHauteur.x}
              y2={piedHauteur.y}
              stroke="#b91c1c"
              strokeWidth="2.2"
            />
            <rect
              x={piedHauteur.x - 5}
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
              y1={by - 70}
              x2={mBC.x}
              y2={by + 35}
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
              stroke="#b91c1c"
              strokeWidth="1.2"
            />
          </g>
        ) : null}
        {famille === "bissectrice" ? (
          <line
            x1={ax}
            y1={ay}
            x2={(bx + cx) / 2 + (ax - (bx + cx) / 2) * 0.1}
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

      <Verdict tone="ok">
        {famille === "hauteur"
          ? "La hauteur part du sommet et est PERPENDICULAIRE au côté opposé. Pousse A vers la gauche ou la droite : elle finit par sortir du triangle, et c'est normal."
          : famille === "mediane"
            ? "La médiane part du sommet et passe par le MILIEU du côté opposé. Elle n'est pas perpendiculaire, sauf cas particulier."
            : famille === "mediatrice"
              ? "La médiatrice est relative à un CÔTÉ, pas à un sommet : perpendiculaire à [BC] et passant par son milieu."
              : "La bissectrice est relative à un ANGLE : elle le partage en deux angles égaux."}
      </Verdict>

      {Math.abs(ax - mBC.x) < 8 ? (
        <Verdict tone="warn">
          A est au-dessus du milieu de [BC] : le triangle est isocèle, et les quatre droites se
          confondent. C'est le seul cas où cela arrive.
        </Verdict>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 9. La base et sa hauteur                                            */
/* ------------------------------------------------------------------ */

export function AireTriangle() {
  const [sommetX, setSommetX] = useState(180);
  const [base, setBase] = useState<"BC" | "AB" | "AC">("BC");

  const ax = sommetX;
  const ay = 50;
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
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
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
        <text x={ax - 4} y={ay - 8} fontSize="11" fontWeight="700" fill="#0f172a">
          A
        </text>
        <text x={bx - 14} y={by + 6} fontSize="11" fontWeight="700" fill="#0f172a">
          B
        </text>
        <text x={cx + 6} y={cy + 6} fontSize="11" fontWeight="700" fill="#0f172a">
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
        bouge pas. C'est le meilleur moyen de vérifier un calcul : prends une autre base, tu dois
        retrouver le même nombre.
      </Verdict>

      <Verdict tone="warn">
        Déplace A horizontalement : la base [BC] et la hauteur restent les mêmes, donc l'aire aussi,
        alors que le triangle se déforme complètement.
      </Verdict>
    </div>
  );
}
