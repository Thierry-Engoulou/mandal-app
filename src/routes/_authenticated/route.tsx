import { createFileRoute, Outlet, useNavigate } from "@tanstack/react-router";
import { useEffect, useState } from "react";
import { supabase } from "@/integrations/supabase/client";
import { useProfile } from "@/lib/use-profile";
import { FicheProfil, ficheComplete, useFiche } from "@/components/fiche-profil";
import { MandalLogo } from "@/components/mandal-logo";

export const Route = createFileRoute("/_authenticated")({
  ssr: false,
  // Espaces personnels : jamais indexés par les moteurs de recherche.
  head: () => ({ meta: [{ name: "robots", content: "noindex, nofollow" }] }),
  component: AuthenticatedLayout,
});

function AuthenticatedLayout() {
  const navigate = useNavigate();
  const [checking, setChecking] = useState(true);
  const [isAuthenticated, setIsAuthenticated] = useState(false);

  useEffect(() => {
    let mounted = true;
    let timer: ReturnType<typeof setTimeout> | undefined;

    const accept = () => {
      if (!mounted) return;
      setIsAuthenticated(true);
      setChecking(false);
    };

    // Écoute onAuthStateChange au cas où les tokens sont encore en cours de chargement
    // (retour OAuth, synchronisation entre onglets…).
    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, currentSession) => {
      if (currentSession) accept();
    });

    supabase.auth
      .getSession()
      .then(({ data: { session } }) => {
        if (!mounted) return;
        if (session) {
          accept();
          return;
        }
        // Délai de grâce avant de rediriger si vraiment aucune session n'est présente
        timer = setTimeout(async () => {
          const {
            data: { session: finalSession },
          } = await supabase.auth.getSession();
          if (!mounted) return;
          if (finalSession) accept();
          else navigate({ to: "/inscription", replace: true });
        }, 1200);
      })
      .catch((err: unknown) => {
        console.error("Auth check error:", err);
        if (mounted) navigate({ to: "/inscription", replace: true });
      });

    return () => {
      mounted = false;
      clearTimeout(timer);
      subscription.unsubscribe();
    };
  }, [navigate]);

  if (checking) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-background text-foreground">
        <div className="flex flex-col items-center gap-3">
          <div className="size-8 animate-spin rounded-full border-2 border-primary border-t-transparent" />
          <p className="text-xs text-muted-foreground">Chargement de votre espace…</p>
        </div>
      </div>
    );
  }

  if (!isAuthenticated) {
    return null;
  }

  return (
    <FicheObligatoire>
      <Outlet />
    </FicheObligatoire>
  );
}

/** Rôles qui doivent avoir rempli toute la fiche d'inscription avant d'accéder au contenu. */
const ROLES_AVEC_FICHE = new Set(["student", "teacher"]);

/**
 * Tant que la fiche d'inscription n'est pas complète (compte créé avec Google
 * depuis la page de connexion, ou compte créé avant la nouvelle fiche), on
 * affiche le formulaire à la place du contenu.
 */
function FicheObligatoire({ children }: { children: React.ReactNode }) {
  const { data: profil, isLoading: chargeProfil } = useProfile();
  const concerne = !!profil && ROLES_AVEC_FICHE.has(profil.role);
  const { data: fiche, isLoading: chargeFiche } = useFiche(concerne ? profil.id : undefined);

  if (chargeProfil || (concerne && chargeFiche)) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-background">
        <div className="size-8 animate-spin rounded-full border-2 border-primary border-t-transparent" />
      </div>
    );
  }
  if (!concerne || ficheComplete(fiche)) return <>{children}</>;

  return (
    <div className="min-h-screen bg-background px-4 py-8">
      <div className="mx-auto max-w-2xl space-y-6">
        <div className="flex items-center justify-between">
          <MandalLogo />
          <button
            type="button"
            className="text-sm text-muted-foreground underline"
            onClick={() => void supabase.auth.signOut().then(() => (window.location.href = "/"))}
          >
            Se déconnecter
          </button>
        </div>
        <FicheProfil
          userId={profil.id}
          obligatoire
          {...(profil.role === "teacher" ? { statutParDefaut: "enseignant" as const } : {})}
        />
      </div>
    </div>
  );
}
