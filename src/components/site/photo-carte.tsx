import type { Banniere } from "@/lib/bannieres";

/** Photo en haut d'une carte (le crédit est sur la page Crédits photos). */
export function PhotoCarte({ photo }: { photo: Banniere }) {
  return (
    <img
      src={photo.src}
      alt={photo.alt}
      loading="lazy"
      decoding="async"
      width={960}
      height={540}
      className="aspect-[16/9] w-full object-cover"
      style={{ objectPosition: photo.cadrage ?? "center" }}
    />
  );
}
