/** Message affiché tant que la migration n'a pas été exécutée dans Supabase. */
export function ErreurChargement({ error }: { error: Error | null }) {
  if (!error) return null;
  return (
    <p className="rounded-2xl bg-destructive/10 p-4 text-sm text-destructive">{error.message}</p>
  );
}
