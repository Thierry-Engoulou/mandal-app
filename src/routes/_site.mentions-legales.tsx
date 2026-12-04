import { createFileRoute } from "@tanstack/react-router";
import { enTetePage } from "@/lib/seo";
import { LegalLayout } from "@/components/legal/legal-layout";
import { SITE_INFO } from "@/lib/site-info";

export const Route = createFileRoute("/_site/mentions-legales")({
  head: () =>
    enTetePage({
      titre: "Mentions légales",
      description: "Éditeur, hébergeurs et propriété intellectuelle de M'ANDAL.",
      chemin: "/mentions-legales",
    }),
  component: MentionsLegalesPage,
});

function MentionsLegalesPage() {
  return (
    <LegalLayout titre="Mentions légales">
      <h2>Éditeur du site</h2>
      <p>
        <strong>Programme M&apos;ANDAL, porté par JVEPI avec le soutien d&apos;OKWELIANS.</strong>
      </p>
      <p>
        Le site <a href={SITE_INFO.url}>{SITE_INFO.url}</a> ({SITE_INFO.nom}) est édité par{" "}
        {SITE_INFO.editeur}, dans le cadre du programme M&apos;ANDAL porté par {SITE_INFO.porteur},
        avec le soutien de {SITE_INFO.soutiens}. {SITE_INFO.adresse}.
      </p>
      <ul>
        <li>
          Contact : <a href={`mailto:${SITE_INFO.email}`}>{SITE_INFO.email}</a>,{" "}
          {SITE_INFO.telephone}
        </li>
        <li>Responsable de la publication : {SITE_INFO.responsablePublication}</li>
        <li>
          Conception et développement de l&apos;application : {SITE_INFO.developpeur}, titulaire du
          marché de développement de l&apos;application M&apos;ANDAL
        </li>
      </ul>

      <h2>Hébergement</h2>
      <ul>
        <li>
          Site : Vercel Inc., 440 N Barranca Ave #4133, Covina, CA 91723, États-Unis,{" "}
          <a href="https://vercel.com">vercel.com</a>
        </li>
        <li>
          Données des utilisateurs (comptes, progression) et fichiers : Supabase Inc., stockés dans
          la {SITE_INFO.regionSupabase}, <a href="https://supabase.com">supabase.com</a>
        </li>
        <li>
          Code source : GitHub Inc., États-Unis, <a href="https://github.com">github.com</a>
        </li>
      </ul>

      <h2>Propriété intellectuelle</h2>
      <p>
        Les cours, exercices, simulations, textes et le logo créés pour M&apos;ANDAL appartiennent
        au programme M&apos;ANDAL. Chacun peut les utiliser librement pour apprendre ou pour
        enseigner. Toute autre reproduction ou diffusion, en particulier commerciale, demande
        l&apos;accord écrit de l&apos;équipe M&apos;ANDAL.
      </p>
      <p>
        Les épreuves d'examens officiels de la banque d'épreuves restent la propriété de leurs
        auteurs (Office du Baccalauréat du Cameroun, Cameroon GCE Board, ministères, établissements)
        et sont diffusées à des fins pédagogiques, avec l'indication de leur source. Pour demander
        le retrait d'un document : <a href={`mailto:${SITE_INFO.email}`}>{SITE_INFO.email}</a>.
        L&apos;équipe M&apos;ANDAL le retire dans les meilleurs délais.
      </p>

      <h2>Crédits</h2>
      <ul>
        <li>Polices Inter, Outfit et JetBrains Mono : SIL Open Font License.</li>
        <li>Icônes Lucide : licence ISC. Formules mathématiques : KaTeX (licence MIT).</li>
        <li>Image de la page d'accueil : illustration générée par intelligence artificielle.</li>
      </ul>
    </LegalLayout>
  );
}
