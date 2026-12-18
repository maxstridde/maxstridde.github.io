# Parked ideas (add only when wanted)

- **Photo gallery page**: nice-looking photo display page with full-size images and/or gallery grid. The 69 MB photo library could be reorganized for this.
- **Analytics**: previously Pirsch + Openpanel; re-add as a single script tag in Base.astro when wanted.
- **Flush/equal-height image rows (opt-in)**: side-by-side images already render as an equal-width grid; sometimes they should also be equal *height* (flush top+bottom). Needs ~3 lines CSS (`height` on the row + `object-fit: cover` crop) plus an opt-in marker in markdown — cleanest via `remark-directive` with a `:::flush` container. Small, but a new dependency for a polish feature.
- **Related posts** on post pages.
- **Category archive pages** (only `blogging`/`photos` existed; tags cover it).

- Idee "Galerie-Ästhetik": Schriftkombi Cormorant (Überschriften) + Work Sans (Text) — sehr zart/luftig,
  für einen evtl. späteren Foto-/Galerie-Look aufheben (Pakete @fontsource-variable/cormorant + work-sans).
