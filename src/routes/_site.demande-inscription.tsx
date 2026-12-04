import { createFileRoute, redirect } from "@tanstack/react-router";

// Ancienne adresse : la demande concerne le programme de parrainage.
export const Route = createFileRoute("/_site/demande-inscription")({
  beforeLoad: () => {
    throw redirect({ to: "/demande-parrainage", replace: true });
  },
});
