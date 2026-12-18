#!/usr/bin/env bash
# og-batch.sh — generate public/og/<slug>.jpg for every blog post that lacks one.
# Title/photo come from post frontmatter (og_title overrides title, thumbnail is
# the photo). Delete an output file to regenerate it. Runs locally, needs
# ImageMagick 7 + Poppins (see NOTES.md).
set -euo pipefail
cd "$(dirname "$0")/../.."
OUT=public/og
mkdir -p "$OUT"

for f in src/content/blog/*.md src/content/projects/*.md; do
  kind="Blog"; [[ "$f" == */projects/* ]] && kind="Projekt"
  slug="$(basename "$f" .md)"
  out="$OUT/$slug.jpg"
  [[ -f "$out" ]] && { echo "skip  $slug (exists)"; continue; }

  fm="$(awk '/^---$/{n++; next} n==1' "$f")"
  title="$(sed -n 's/^og_title: *//p' <<<"$fm" | head -1)"
  [[ -z "$title" ]] && title="$(sed -n 's/^title: *//p' <<<"$fm" | head -1)"
  title="${title%\"}"; title="${title#\"}"
  thumb="$(sed -n 's/^thumbnail: *//p' <<<"$fm" | head -1)"
  [[ -z "$thumb" ]] && { echo "SKIP  $slug — no thumbnail"; continue; }
  img="$(cd "$(dirname "$f")" && realpath "$thumb")"

  tag="$(sed -n 's/^tags: *\[ *\([^],]*\).*/\1/p' <<<"$fm" | head -1)"
  sub="$kind"
  [[ -n "$tag" ]] && sub="$(tr '[:lower:]' '[:upper:]' <<<"${tag:0:1}")${tag:1} · $kind"

  # ponytail: width/pointsize heuristic tuned for the landscape photo box;
  # if a title renders badly, set og_title (with manual line breaks via \n) in
  # the post frontmatter and delete the jpg to regenerate.
  wrapped="$(fold -s -w 14 <<<"$title")"; pt=60
  if (( $(wc -l <<<"$wrapped") > 2 )); then wrapped="$(fold -s -w 19 <<<"$title")"; pt=44; fi
  if (( $(wc -l <<<"$wrapped") > 3 )); then wrapped="$(fold -s -w 25 <<<"$title")"; pt=34; fi
  wrapped="$(printf '%s' "$wrapped" | sed 's/ *$//')"

  echo "make  $slug (pt=$pt)"
  SUBTITLE="$sub" TITLE="$wrapped" TITLE_PT=$pt tools/og/og-advanced.sh "$img" "$out"
done
