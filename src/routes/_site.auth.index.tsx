import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useState, useEffect } from "react";
import { supabase } from "@/integrations/supabase/client";
import { homeForRole } from "@/lib/role-home";
import { GoogleIcon } from "@/components/google-icon";
import { useAppMobile } from "@/lib/app-mobile";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { toast } from "sonner";
import { Eye, EyeOff, LoaderCircle } from "lucide-react";

export const Route = createFileRoute("/_site/auth/")({
  component: AuthPage,
  head: () => ({
    meta: [
      { title: "Connexion, MANDAL" },
      { name: "description", content: "Connectez-vous à votre espace MANDAL." },
      { property: "og:title", content: "Connexion, MANDAL" },
      { property: "og:description", content: "Accédez à votre espace éducatif MANDAL." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
});

function AuthPage() {
  const navigate = useNavigate();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [loading, setLoading] = useState(false);
  const [googleLoading, setGoogleLoading] = useState(false);
  const appMobile = useAppMobile();

  // Si l'utilisateur a déjà une session valide ou arrive avec des paramètres auth
  useEffect(() => {
    supabase.auth.getSession().then(({ data: { session } }) => {
      if (session?.user) {
        supabase
          .from("profiles")
          .select("role")
          .eq("id", session.user.id)
          .maybeSingle()
          .then(({ data: profile }) => {
            navigate({ to: homeForRole(profile?.role), replace: true });
          });
      }
    });
  }, [navigate]);

  const handleGoogleLogin = async () => {
    try {
      setGoogleLoading(true);
      const redirectUrl = `${window.location.origin}/auth/callback`;
      const { error } = await supabase.auth.signInWithOAuth({
        provider: "google",
        options: {
          redirectTo: redirectUrl,
          queryParams: {
            access_type: "offline",
            prompt: "consent",
          },
        },
      });
      if (error) {
        setGoogleLoading(false);
        toast.error(error.message);
      }
    } catch (err) {
      setGoogleLoading(false);
      toast.error((err instanceof Error && err.message) || "Erreur lors de la connexion Google");
    }
  };

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    // L'espace personnel s'ouvre dans un nouvel onglet et le site public reste ouvert
    // ici. L'onglet est ouvert tout de suite, pendant le clic : sinon le navigateur le
    // bloquerait. Dans l'application mobile, tout reste dans la même fenêtre.
    const onglet = appMobile ? null : window.open("", "_blank");
    if (onglet) {
      onglet.document.title = "M'ANDAL";
      onglet.document.body.textContent = "Ouverture de ton espace M'ANDAL…";
    }
    setLoading(true);
    const identifier = email.trim();
    const credentials = identifier.includes("@")
      ? { email: identifier, password }
      : { phone: identifier.startsWith("+") ? identifier : `+237${identifier}`, password };
    const { data, error } = await supabase.auth.signInWithPassword(credentials);
    if (error) {
      onglet?.close();
      setLoading(false);
      toast.error(error.message);
      return;
    }
    const { data: profile } = await supabase
      .from("profiles")
      .select("role")
      .eq("id", data.user.id)
      .maybeSingle();
    setLoading(false);
    toast.success("Bon retour ! Ton espace s'ouvre dans un nouvel onglet.");
    const espace = homeForRole(profile?.role);
    if (onglet && !onglet.closed) {
      onglet.location.href = espace;
      navigate({ to: "/" });
    } else {
      navigate({ to: espace });
    }
  };

  return (
    <div className="flex flex-col items-center justify-center bg-white px-4 py-12">
      <div className="w-full max-w-[420px]">
        <div className="rounded-2xl border border-border bg-white p-8 shadow-sm">
          <div className="mb-6 flex flex-col items-center text-center">
            <h1 className="font-display text-2xl font-bold text-navy">Connexion</h1>
            <p className="mt-2 text-sm text-muted-foreground">
              Connectez-vous pour accéder à votre espace
            </p>
          </div>

          {/* Google refuse la connexion dans une WebView : masqué dans l'app mobile. */}
          {appMobile ? null : (
            <>
              <Button
                type="button"
                variant="outline"
                className="h-12 w-full rounded-xl border-border bg-card text-foreground font-semibold hover:bg-secondary transition flex items-center justify-center gap-2"
                onClick={handleGoogleLogin}
                disabled={googleLoading || loading}
              >
                {googleLoading ? (
                  <LoaderCircle className="animate-spin size-5 text-primary" />
                ) : (
                  <GoogleIcon />
                )}
                Continuer avec Google
              </Button>

              <div className="my-5 flex items-center gap-3">
                <span className="h-px flex-1 bg-border" />
                <span className="text-xs text-muted-foreground">
                  Ou continuez avec email / téléphone
                </span>
                <span className="h-px flex-1 bg-border" />
              </div>
            </>
          )}

          <form onSubmit={handleLogin} className="space-y-4">
            <div className="space-y-2">
              <Label htmlFor="email">Email ou Téléphone</Label>
              <Input
                id="email"
                type="text"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                required
                placeholder="email@exemple.com ou 6XXXXXXXX"
                className="rounded-xl"
              />
            </div>

            <div className="space-y-2">
              <Label htmlFor="password">Mot de passe</Label>
              <div className="relative">
                <Input
                  id="password"
                  type={showPassword ? "text" : "password"}
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  required
                  placeholder="••••••••"
                  className="rounded-xl pr-10"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((v) => !v)}
                  className="absolute inset-y-0 right-0 flex items-center justify-center px-3 text-muted-foreground hover:text-foreground"
                  aria-label={showPassword ? "Masquer le mot de passe" : "Afficher le mot de passe"}
                >
                  {showPassword ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                </button>
              </div>
            </div>

            <div className="flex justify-end">
              <Link to="/" className="text-sm font-medium text-primary hover:underline">
                Mot de passe oublié ?
              </Link>
            </div>

            <Button
              type="submit"
              className="w-full rounded-xl py-5 text-base font-semibold"
              disabled={loading}
            >
              {loading ? (
                <>
                  <LoaderCircle className="animate-spin" /> Connexion…
                </>
              ) : (
                "Se connecter"
              )}
            </Button>
          </form>

          <p className="mt-6 text-center text-sm text-muted-foreground">
            Pas encore de compte ?{" "}
            <Link to="/inscription" className="font-medium text-primary hover:underline">
              Créer un compte
            </Link>
          </p>
        </div>
      </div>
    </div>
  );
}
