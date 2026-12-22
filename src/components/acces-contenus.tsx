import { Link } from "@tanstack/react-router";
import {
  ArrowLeft,
  BookOpen,
  ClipboardCheck,
  Compass,
  FileText,
  Presentation,
  type LucideIcon,
} from "lucide-react";
import { useProfile } from "@/lib/use-profile";
import { homeForRole } from "@/lib/role-home";

/** Tout ce que voit un élève : ouvert aux enseignants et à l'administration. */
export const CONTENUS_ELEVES = [
  { to: "/etudiant/cours", label: "Cours des élèves", icon: BookOpen },
  { to: "/etudiant/simulations", label: "Simulations", icon: Compass },
  { to: "/etudiant/examens", label: "Examens des élèves", icon: FileText },
  { to: "/etudiant/epreuves", label: "Épreuves à composer", icon: ClipboardCheck },
  { to: "/etudiant/mediatheque", label: "Médiathèque des élèves", icon: Presentation },
] as const satisfies readonly { to: string; label: string; icon: LucideIcon }[];

const LIBELLES_ROLE: Record<string, string> = {
  teacher: "enseignant",
  chef_etablissement: "chef d'établissement",
  admin: "administrateur",
  super_admin: "administrateur",
};

/** Libellé du rôle affiché sous le nom, en majuscules. */
export function libelleRole(role: string | null | undefined, defaut: string) {
  return (role && LIBELLES_ROLE[role] ? LIBELLES_ROLE[role] : defaut).toUpperCase();
}

/**
 * Bandeau affiché dans un espace qui n'est pas celui de la personne
 * (enseignant ou administrateur dans l'espace élève, administrateur dans
 * l'espace enseignant), avec un lien de retour.
 */
export function BandeauVisiteur({ espace }: { espace: "eleve" | "enseignant" }) {
  const { data: profil } = useProfile();
  if (!profil) return null;
  const chezSoi =
    espace === "eleve"
      ? profil.role === "student"
      : profil.role === "teacher" || profil.role === "chef_etablissement";
  if (chezSoi) return null;
  return (
    <div className="mb-4 flex flex-wrap items-center justify-between gap-2 rounded-xl border border-primary/25 bg-primary/5 px-4 py-2.5 text-sm">
      <span className="text-foreground">
        Tu consultes l'espace {espace === "eleve" ? "élève" : "enseignant"} en tant que{" "}
        <strong>{LIBELLES_ROLE[profil.role] ?? "utilisateur"}</strong>.
      </span>
      <Link
        to={homeForRole(profil.role)}
        className="inline-flex items-center gap-1 font-semibold text-primary hover:underline"
      >
        <ArrowLeft className="size-4" /> Retour à mon espace
      </Link>
    </div>
  );
}
