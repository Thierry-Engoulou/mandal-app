import { useState } from "react";
import { Choice, Ctrl, Stat, Verdict } from "./controls";

/** Mathématiques 6ème, symétries et quadrilatères. */

const BTN =
  "rounded-lg border border-border px-3 py-1.5 text-xs font-semibold text-foreground disabled:opacity-40";
const BTN_ON = "rounded-lg bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground";

type Pt = { x: number; y: number };

const FIGURE: ReadonlyArray<Pt> = [
  { x: 40, y: -30 },
  { x: 95, y: -18 },
  { x: 82, y: 25 },
  { x: 48, y: 15 },
];

function chemin(pts: ReadonlyArray<Pt>, ox: number, oy: number): string {
  return (
    pts
      .map((p, i) => `${i === 0 ? "M" : "L"} ${(ox + p.x).toFixed(1)} ${(oy + p.y).toFixed(1)}`)
      .join(" ") + " Z"
  );
}

/* ------------------------------------------------------------------ */
/* 1. La symétrie centrale                                             */
/* ------------------------------------------------------------------ */

export function SymetrieCentrale() {
  const [cx, setCx] = useState(190);
  const [cy, setCy] = useState(105);
  const [montreTraits, setMontreTraits] = useState(true);

  const base = FIGURE.map((p) => ({ x: 70 + p.x, y: 60 + p.y }));
  const image = base.map((p) => ({ x: 2 * cx - p.x, y: 2 * cy - p.y }));

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 220" width="100%" height="220" xmlns="http://www.w3.org/2000/svg">
        <path d={chemin(base, 0, 0)} fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
        <path d={chemin(image, 0, 0)} fill="#dcfce7" stroke="#15803d" strokeWidth="2" />
        {montreTraits
          ? base.map((p, i) => {
              const q = image[i] ?? p;
              return (
                <line
                  key={`t${i}`}
                  x1={p.x}
                  y1={p.y}
                  x2={q.x}
                  y2={q.y}
                  stroke="#94a3b8"
                  strokeWidth="1"
                  strokeDasharray="4 3"
                />
              );
            })
          : null}
        <circle cx={cx} cy={cy} r="5" fill="#b91c1c" />
        <text x={cx + 8} y={cy - 5} fontSize="11" fontWeight="700" fill="#7f1d1d">
          O
        </text>
        {base.map((p, i) => (
          <circle key={`p${i}`} cx={p.x} cy={p.y} r="3" fill="#1e3a8a" />
        ))}
        {image.map((p, i) => (
          <circle key={`i${i}`} cx={p.x} cy={p.y} r="3" fill="#14532d" />
        ))}
      </svg>

      <Ctrl
        label="position horizontale du centre O"
        value={cx}
        min={40}
        max={340}
        step={2}
        onChange={setCx}
      />
      <Ctrl
        label="position verticale du centre O"
        value={cy}
        min={20}
        max={200}
        step={2}
        onChange={setCy}
      />

      <button type="button" onClick={() => setMontreTraits((m) => !m)} className={BTN}>
        {montreTraits ? "Cacher les traits" : "Montrer les traits"}
      </button>

      <Verdict tone="ok">
        Pour chaque sommet, O est le MILIEU du segment qui le relie à son image. C'est la
        définition, et elle suffit à tout construire : on prolonge, on reporte la même longueur de
        l'autre côté.
      </Verdict>

      <Verdict tone="warn">
        Regarde l'ordre des sommets : la figure verte est retournée, comme si on avait fait un
        demi-tour autour de O. Ce n'est pas un miroir, c'est une rotation d'un demi-tour.
      </Verdict>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 2. Un centre de symétrie ?                                          */
/* ------------------------------------------------------------------ */

type FigureNom = "parallelogramme" | "triangle" | "rectangle" | "trapeze" | "cercle" | "losange";

const A_UN_CENTRE: Record<FigureNom, boolean> = {
  parallelogramme: true,
  triangle: false,
  rectangle: true,
  trapeze: false,
  cercle: true,
  losange: true,
};

const POLYGONES: Record<FigureNom, string> = {
  parallelogramme: "80,60 220,60 180,150 40,150",
  triangle: "130,50 50,155 210,155",
  rectangle: "60,60 220,60 220,150 60,150",
  trapeze: "95,60 190,60 230,150 55,150",
  cercle: "",
  losange: "140,45 215,105 140,165 65,105",
};

export function CentreDeSymetrie() {
  const [figure, setFigure] = useState<FigureNom>("parallelogramme");
  const [pari, setPari] = useState<"oui" | "non" | "">("");
  const [tourne, setTourne] = useState(false);

  const vrai = A_UN_CENTRE[figure];
  const correct = (pari === "oui") === vrai && pari !== "";

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 280 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <g transform={tourne ? "rotate(180 140 105)" : undefined}>
          {figure === "cercle" ? (
            <circle cx="140" cy="105" r="62" fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
          ) : (
            <polygon points={POLYGONES[figure]} fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
          )}
          <circle cx="152" cy="80" r="4" fill="#b91c1c" />
        </g>
        <circle cx="140" cy="105" r="4" fill="#0f172a" />
        <text x="146" y="118" fontSize="10" fill="#0f172a">
          O
        </text>
      </svg>

      <Choice<FigureNom>
        label="Figure"
        value={figure}
        onChange={(v) => {
          setFigure(v);
          setPari("");
          setTourne(false);
        }}
        options={[
          { value: "parallelogramme", label: "parallélogramme" },
          { value: "triangle", label: "triangle" },
          { value: "rectangle", label: "rectangle" },
          { value: "trapeze", label: "trapèze" },
        ]}
      />
      <Choice<FigureNom>
        label="Ou bien"
        value={figure}
        onChange={(v) => {
          setFigure(v);
          setPari("");
          setTourne(false);
        }}
        options={[
          { value: "cercle", label: "cercle" },
          { value: "losange", label: "losange" },
        ]}
      />

      <p className="text-sm text-muted-foreground">
        Si on la fait tourner d'un demi-tour autour de O, retombe-t-elle sur elle-même ?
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
        <button type="button" onClick={() => setTourne((t) => !t)} className={BTN}>
          Faire le demi-tour
        </button>
      </div>

      {pari !== "" ? (
        <Verdict tone={correct ? "ok" : "bad"}>
          {vrai
            ? "Oui : le contour se superpose exactement après le demi-tour. Le point rouge, lui, change de place, c'est normal, c'est un point de la figure, pas la figure."
            : "Non : le contour ne retombe pas sur lui-même. Un triangle et un trapèze ordinaire n'ont jamais de centre de symétrie."}{" "}
          {correct ? "Bien vu." : "Relance le demi-tour et regarde le contour seul."}
        </Verdict>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 3. La symétrie orthogonale                                          */
/* ------------------------------------------------------------------ */

export function SymetrieOrthogonalePliage() {
  const [axe, setAxe] = useState(190);
  const [pliage, setPliage] = useState(0);

  const base = FIGURE.map((p) => ({ x: 95 + p.x, y: 105 + p.y }));
  const image = base.map((p) => ({ x: 2 * axe - p.x, y: p.y }));
  // Le pliage rapproche l'image de l'axe : 0 = dépliée, 100 = repliée sur la figure.
  const plie = image.map((p, i) => {
    const d = base[i] ?? p;
    const t = pliage / 100;
    return { x: p.x + (d.x - p.x) * t, y: p.y };
  });

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 215" width="100%" height="215" xmlns="http://www.w3.org/2000/svg">
        <line x1={axe} y1="10" x2={axe} y2="205" stroke="#b91c1c" strokeWidth="2" />
        <text x={axe + 5} y="22" fontSize="11" fontWeight="700" fill="#7f1d1d">
          (d)
        </text>
        <path d={chemin(base, 0, 0)} fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
        <path
          d={chemin(plie, 0, 0)}
          fill="#dcfce7"
          opacity="0.75"
          stroke="#15803d"
          strokeWidth="2"
        />
        {pliage === 0
          ? base.map((p, i) => {
              const q = image[i] ?? p;
              return (
                <g key={`g${i}`}>
                  <line
                    x1={p.x}
                    y1={p.y}
                    x2={q.x}
                    y2={q.y}
                    stroke="#94a3b8"
                    strokeWidth="1"
                    strokeDasharray="4 3"
                  />
                  <rect
                    x={axe - 5}
                    y={p.y - 5}
                    width="10"
                    height="10"
                    fill="none"
                    stroke="#b91c1c"
                    strokeWidth="0.8"
                  />
                </g>
              );
            })
          : null}
      </svg>

      <Ctrl
        label="position de l'axe (d)"
        value={axe}
        min={150}
        max={330}
        step={2}
        onChange={setAxe}
      />
      <Ctrl
        label="replier la feuille (%)"
        value={pliage}
        min={0}
        max={100}
        step={5}
        onChange={setPliage}
      />

      <Verdict tone={pliage >= 95 ? "ok" : "warn"}>
        {pliage >= 95
          ? "Replié sur l'axe, le vert tombe pile sur le bleu : c'est bien la symétrie orthogonale, le pliage de la feuille."
          : "Chaque trait gris coupe l'axe à angle droit, et l'axe le coupe en son milieu. Pousse le curseur de pliage jusqu'au bout pour vérifier."}
      </Verdict>

      <p className="text-xs text-muted-foreground">
        La symétrie orthogonale retourne la figure comme un miroir ; la symétrie centrale la fait
        tourner d'un demi-tour. Ce sont deux choses différentes, et c'est la confusion la plus
        courante au BEPC.
      </p>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 4. Combien d'axes de symétrie ?                                     */
/* ------------------------------------------------------------------ */

type Forme =
  "carre" | "rectangle" | "losange" | "parallelogramme" | "equilateral" | "isocele" | "cercle";

const AXES: Record<Forme, number> = {
  carre: 4,
  rectangle: 2,
  losange: 2,
  parallelogramme: 0,
  equilateral: 3,
  isocele: 1,
  cercle: 99,
};

const DESSIN: Record<Forme, string> = {
  carre: "90,45 210,45 210,165 90,165",
  rectangle: "60,65 240,65 240,145 60,145",
  losange: "150,35 225,105 150,175 75,105",
  parallelogramme: "95,65 235,65 205,145 65,145",
  equilateral: "150,38 220,168 80,168",
  isocele: "150,38 215,168 85,168",
  cercle: "",
};

export function AxesDeSymetrie() {
  const [forme, setForme] = useState<Forme>("carre");
  const [montre, setMontre] = useState(false);
  const [pari, setPari] = useState<number | null>(null);

  const n = AXES[forme];
  const correct = pari !== null && (n === 99 ? pari === 5 : pari === n);

  const traits: ReadonlyArray<readonly [number, number, number, number]> =
    forme === "carre"
      ? [
          [150, 30, 150, 180],
          [80, 105, 220, 105],
          [85, 40, 215, 170],
          [215, 40, 85, 170],
        ]
      : forme === "rectangle"
        ? [
            [150, 55, 150, 155],
            [50, 105, 250, 105],
          ]
        : forme === "losange"
          ? [
              [150, 25, 150, 185],
              [65, 105, 235, 105],
            ]
          : forme === "equilateral"
            ? [
                [150, 28, 150, 178],
                [75, 55, 205, 150],
                [225, 55, 95, 150],
              ]
            : forme === "isocele"
              ? [[150, 28, 150, 178]]
              : forme === "cercle"
                ? [
                    [150, 30, 150, 180],
                    [75, 105, 225, 105],
                    [90, 50, 210, 160],
                    [210, 50, 90, 160],
                  ]
                : [];

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 300 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        {forme === "cercle" ? (
          <circle cx="150" cy="105" r="72" fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
        ) : (
          <polygon points={DESSIN[forme]} fill="#dbeafe" stroke="#2563eb" strokeWidth="2" />
        )}
        {montre
          ? traits.map((t, i) => (
              <line
                key={i}
                x1={t[0]}
                y1={t[1]}
                x2={t[2]}
                y2={t[3]}
                stroke="#b91c1c"
                strokeWidth="1.6"
                strokeDasharray="6 3"
              />
            ))
          : null}
      </svg>

      <Choice<Forme>
        label="Figure"
        value={forme}
        onChange={(v) => {
          setForme(v);
          setMontre(false);
          setPari(null);
        }}
        options={[
          { value: "carre", label: "carré" },
          { value: "rectangle", label: "rectangle" },
          { value: "losange", label: "losange" },
          { value: "parallelogramme", label: "parallélogramme" },
        ]}
      />
      <Choice<Forme>
        label="Ou bien"
        value={forme}
        onChange={(v) => {
          setForme(v);
          setMontre(false);
          setPari(null);
        }}
        options={[
          { value: "equilateral", label: "triangle équilatéral" },
          { value: "isocele", label: "triangle isocèle" },
          { value: "cercle", label: "cercle" },
        ]}
      />

      <div className="flex flex-wrap gap-2">
        {[0, 1, 2, 3, 4, 5].map((k) => (
          <button
            key={k}
            type="button"
            onClick={() => setPari(k)}
            className={pari === k ? BTN_ON : BTN}
          >
            {k === 5 ? "une infinité" : k}
          </button>
        ))}
        <button type="button" onClick={() => setMontre((m) => !m)} className={BTN}>
          {montre ? "Cacher les axes" : "Montrer les axes"}
        </button>
      </div>

      {pari !== null ? (
        <Verdict tone={correct ? "ok" : "bad"}>
          {n === 99
            ? "Le cercle a une infinité d'axes : toute droite passant par son centre."
            : n === 0
              ? "Le parallélogramme n'a AUCUN axe de symétrie, alors qu'il a un centre. Avoir un centre n'oblige pas à avoir un axe."
              : `${n} axe${n > 1 ? "s" : ""}.`}{" "}
          {correct ? "Bien compté." : "Affiche les axes pour vérifier."}
        </Verdict>
      ) : null}
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 5. La famille des parallélogrammes                                  */
/* ------------------------------------------------------------------ */

export function FamilleParallelogrammes() {
  const [angle, setAngle] = useState(60);
  const [cote, setCote] = useState(150);

  const h = 95;
  const rad = (angle * Math.PI) / 180;
  const dx = Math.cos(rad) * h;
  const dy = Math.sin(rad) * h;
  const x0 = 60;
  const y0 = 175;

  const pts = [
    { x: x0, y: y0 },
    { x: x0 + cote, y: y0 },
    { x: x0 + cote + dx, y: y0 - dy },
    { x: x0 + dx, y: y0 - dy },
  ];

  const droit = Math.abs(angle - 90) < 3;
  const egal = Math.abs(cote - h) < 8;
  const nom = droit && egal ? "carré" : droit ? "rectangle" : egal ? "losange" : "parallélogramme";

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 210" width="100%" height="210" xmlns="http://www.w3.org/2000/svg">
        <polygon
          points={pts.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(" ")}
          fill="#dbeafe"
          stroke="#2563eb"
          strokeWidth="2.4"
        />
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

      <div className="grid gap-2 sm:grid-cols-3">
        <Stat label="angles droits" value={droit ? "oui" : "non"} />
        <Stat label="côtés égaux" value={egal ? "oui" : "non"} />
        <Stat label="nom" value={nom} />
      </div>

      <Verdict tone="ok">
        Tout part du parallélogramme. Les angles droits en font un rectangle ; les côtés égaux en
        font un losange ; les deux ensemble en font un carré. Un carré est donc aussi un rectangle,
        aussi un losange, et aussi un parallélogramme, jamais l'inverse.
      </Verdict>

      <p className="text-xs text-muted-foreground">
        Propriété commune à toute la famille : les diagonales se coupent en leur milieu. Dans le
        rectangle elles sont en plus égales, dans le losange perpendiculaires, et dans le carré les
        deux.
      </p>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* 6. L'aire des quadrilatères                                         */
/* ------------------------------------------------------------------ */

type Quad = "rectangle" | "parallelogramme" | "losange" | "trapeze";

export function AiresQuadrilateres() {
  const [quad, setQuad] = useState<Quad>("parallelogramme");
  const [a, setA] = useState(8);
  const [b, setB] = useState(5);
  const [decoupe, setDecoupe] = useState(false);

  const aire =
    quad === "rectangle"
      ? a * b
      : quad === "parallelogramme"
        ? a * b
        : quad === "losange"
          ? (a * b) / 2
          : ((a + b) / 2) * 4;

  const formule =
    quad === "rectangle"
      ? `Longueur × largeur = ${a} × ${b} = ${aire} cm²`
      : quad === "parallelogramme"
        ? `Base × hauteur = ${a} × ${b} = ${aire} cm²`
        : quad === "losange"
          ? `(grande diagonale × petite diagonale) ÷ 2 = (${a} × ${b}) ÷ 2 = ${aire} cm²`
          : `((grande base + petite base) ÷ 2) × hauteur = ((${a} + ${b}) ÷ 2) × 4 = ${aire} cm²`;

  const ech = 16;

  return (
    <div className="space-y-3">
      <svg viewBox="0 0 380 190" width="100%" height="190" xmlns="http://www.w3.org/2000/svg">
        {quad === "rectangle" ? (
          <rect
            x="50"
            y={160 - b * ech}
            width={a * ech}
            height={b * ech}
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="2"
          />
        ) : null}
        {quad === "parallelogramme" ? (
          <g>
            <polygon
              points={`50,160 ${50 + a * ech},160 ${50 + a * ech + (decoupe ? 0 : 34)},${160 - b * ech} ${50 + (decoupe ? 0 : 34)},${160 - b * ech}`}
              fill="#dbeafe"
              stroke="#2563eb"
              strokeWidth="2"
            />
            {!decoupe ? (
              <line
                x1="84"
                y1={160 - b * ech}
                x2="84"
                y2="160"
                stroke="#b91c1c"
                strokeWidth="1.4"
                strokeDasharray="4 3"
              />
            ) : null}
          </g>
        ) : null}
        {quad === "losange" ? (
          <polygon
            points={`${50 + (a * ech) / 2},${160 - b * ech} ${50 + a * ech},${160 - (b * ech) / 2} ${50 + (a * ech) / 2},160 50,${160 - (b * ech) / 2}`}
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="2"
          />
        ) : null}
        {quad === "trapeze" ? (
          <polygon
            points={`50,160 ${50 + a * ech},160 ${50 + ((a + b) * ech) / 2},${160 - 4 * ech} ${50 + ((a - b) * ech) / 2},${160 - 4 * ech}`}
            fill="#dbeafe"
            stroke="#2563eb"
            strokeWidth="2"
          />
        ) : null}
      </svg>

      <Choice<Quad>
        label="Quadrilatère"
        value={quad}
        onChange={(v) => {
          setQuad(v);
          setDecoupe(false);
        }}
        options={[
          { value: "rectangle", label: "rectangle" },
          { value: "parallelogramme", label: "parallélogramme" },
          { value: "losange", label: "losange" },
          { value: "trapeze", label: "trapèze" },
        ]}
      />

      <Ctrl
        label={
          quad === "losange"
            ? "grande diagonale (cm)"
            : quad === "trapeze"
              ? "grande base (cm)"
              : "base (cm)"
        }
        value={a}
        min={3}
        max={14}
        step={1}
        onChange={setA}
      />
      <Ctrl
        label={
          quad === "losange"
            ? "petite diagonale (cm)"
            : quad === "trapeze"
              ? "petite base (cm)"
              : "hauteur (cm)"
        }
        value={b}
        min={2}
        max={9}
        step={1}
        onChange={setB}
      />

      <Stat label="aire" value={`${aire} cm²`} />
      <Verdict tone="ok">{formule}</Verdict>

      {quad === "parallelogramme" ? (
        <div className="space-y-2">
          <button type="button" onClick={() => setDecoupe((d) => !d)} className={BTN}>
            {decoupe
              ? "Remettre le triangle à droite"
              : "Découper le triangle et le glisser à gauche"}
          </button>
          <Verdict tone="warn">
            {decoupe
              ? "Le parallélogramme est devenu un rectangle de mêmes base et hauteur. Rien n'a été ajouté ni enlevé : son aire était donc déjà base × hauteur."
              : "La hauteur est le trait rouge, pas le côté oblique. C'est l'erreur la plus fréquente."}
          </Verdict>
        </div>
      ) : null}
    </div>
  );
}
