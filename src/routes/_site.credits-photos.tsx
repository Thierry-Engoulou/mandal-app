import { createFileRoute } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { PageBanniere } from "@/components/site/page-banniere";
import { BANNIERES, CARTES, PHOTOS_ACCUEIL, type Banniere } from "@/lib/bannieres";

export const Route = createFileRoute("/_site/credits-photos")({
  head: () =>
    enTetePage({
      titre: "Crédits photos",
      description: "Auteurs et licences des photographies utilisées sur M'ANDAL.",
      chemin: "/credits-photos",
    }),
  component: CreditsPhotosPage,
});

function CreditsPhotosPage() {
  // Une photo peut servir sur plusieurs pages : chaque crédit n'apparaît qu'une fois.
  const photos = [
    ...new Map(
      [
        ...Object.values(BANNIERES),
        ...Object.values(CARTES),
        ...(Object.values(PHOTOS_ACCUEIL) as Banniere[]),
      ]
        .filter((b): b is Banniere & { credit: NonNullable<Banniere["credit"]> } =>
          Boolean(b?.credit),
        )
        .map((b) => [b.src, b]),
    ).values(),
  ];
  return (
    <>
      <PageBanniere titre="Crédits photos" fil={[{ label: "Crédits photos" }]} />
      <main className="mx-auto max-w-5xl px-5 py-10 lg:px-8 lg:py-14">
        <p className="max-w-3xl text-muted-foreground">
          Les photographies des bannières et des cartes de l'accueil sont des photos réelles du
          Cameroun, publiées sous licence libre sur Wikimedia Commons. Leurs auteurs sont cités
          ci-dessous, comme le demande la licence. Le logo, les photos et vidéos des événements
          M'ANDAL et les logos des partenaires appartiennent à leurs titulaires respectifs.
        </p>
        <ul className="mt-8 grid gap-6 sm:grid-cols-2">
          {photos.map((b) => (
            <li key={b.src} className="overflow-hidden rounded-2xl border border-border bg-white">
              <img
                src={b.src}
                alt={b.alt}
                loading="lazy"
                className="aspect-[16/9] w-full object-cover"
                style={{ objectPosition: b.cadrage ?? "center" }}
              />
              <div className="space-y-1 p-4 text-sm">
                <p className="font-medium text-foreground">{b.alt}</p>
                <p className="text-muted-foreground">
                  Auteur : {b.credit.auteur}. Licence : {b.credit.licence}.{" "}
                  <a
                    href={b.credit.source}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="font-semibold text-primary hover:underline"
                  >
                    Voir la photo originale
                  </a>
                </p>
              </div>
            </li>
          ))}
        </ul>
      </main>
    </>
  );
}
