#!/usr/bin/env bash
# check-urls.sh — verify new site covers all old-urls.txt paths
# Usage: bash tools/check-urls.sh [DIST_DIR]
# Case-sensitive dist/ checks (GitHub Pages is case-sensitive).

set -euo pipefail
DIST="${1:-$(dirname "$0")/../dist}"
DIST="$(cd "$DIST" && pwd)"
PASS=0; FAIL=0; SKIP=0

# Case-SENSITIVE existence check: macOS fs is case-insensitive, but GitHub Pages
# is not — verify each path component matches the on-disk name exactly.
exists_cs() {
  local dir="$DIST" comp
  local rel="${1#/}"
  local IFS=/
  for comp in $rel; do
    ls -a "$dir" | grep -qxF "$comp" || return 1
    dir="$dir/$comp"
  done
}

check() {
  local url="$1"
  local note="${2:-}"
  # Strip scheme+host, strip trailing slash, URL-decode (%C3%BC→ü etc.)
  local path
  path="${url#https://maxstridde.de}"
  path="${path%/}"
  path="$(python3 -c "import urllib.parse, sys; print(urllib.parse.unquote(sys.argv[1]))" "$path" 2>/dev/null || echo "$path")"

  if exists_cs "${path}/index.html"; then
    echo "  OK  $url$note"
    PASS=$((PASS+1))
  else
    echo "MISS  $url$note"
    FAIL=$((FAIL+1))
  fi
}

skip() {
  echo "SKIP  $1  # $2"
  SKIP=$((SKIP+1))
}

echo "=== Checking dist: $DIST ==="

# --- Blog posts ---
check "https://maxstridde.de/blog/2026/Der-Anfang-dieses-Blogs/"    
check "https://maxstridde.de/blog/2026/Hallo-Mailand/"              
check "https://maxstridde.de/blog/2026/Zimmerwechsel/"              
check "https://maxstridde.de/blog/2026/Zwei-Abenteuer-nahe-Mailand/"
check "https://maxstridde.de/blog/2026/Erasmusstudent-in-Mailand/"  
check "https://maxstridde.de/blog/2026/Die-Top-12-Sehensw%C3%BCrdigkeiten-in-Mailand/"
check "https://maxstridde.de/blog/2026/Wie-optimiert-man-Waschkosten/"
check "https://maxstridde.de/blog/2026/Mobilit%C3%A4t-in-Mailand/" 
check "https://maxstridde.de/blog/2026/Das-ABC-der-Keyboard-Shortcuts-copy/"
check "https://maxstridde.de/blog/2026/Was-macht-Mailand-so-lebenswert/"
check "https://maxstridde.de/blog/2026/Mailand-in-neun-Bildern/"   

# --- Blog index + pagination ---
check "https://maxstridde.de/blog/"
check "https://maxstridde.de/blog/page/2/"

# --- Blog tags ---
check "https://maxstridde.de/blog/tag/mathe/"
check "https://maxstridde.de/blog/tag/italien/"
check "https://maxstridde.de/blog/tag/kunst/"
check "https://maxstridde.de/blog/tag/bahn/"
check "https://maxstridde.de/blog/tag/wohnheim/"
check "https://maxstridde.de/blog/tag/wohnen/"
check "https://maxstridde.de/blog/tag/sport/"
check "https://maxstridde.de/blog/tag/fahrradtour/"
check "https://maxstridde.de/blog/tag/berge/"
check "https://maxstridde.de/blog/tag/klettersteig/"
check "https://maxstridde.de/blog/tag/mailand/"
check "https://maxstridde.de/blog/tag/campus-martinitt/"
check "https://maxstridde.de/blog/tag/konzert/"
check "https://maxstridde.de/blog/tag/erasmus/"
check "https://maxstridde.de/blog/tag/technik/"
check "https://maxstridde.de/blog/tag/laptop/"
check "https://maxstridde.de/blog/tag/stadt/"

# --- Blog categories (not implemented in new site) ---
skip "https://maxstridde.de/blog/category/blogging/" "categories not implemented, use tags"
skip "https://maxstridde.de/blog/category/photos/" "categories not implemented, use tags"

# --- Books index + individual ---
check "https://maxstridde.de/books/"
check "https://maxstridde.de/books/briefe_vom_weihnachtsmann/"
check "https://maxstridde.de/books/ueber_die_heiterkeit/"
check "https://maxstridde.de/books/der_kelch_der_goetter/"
check "https://maxstridde.de/books/die_vermessung_der_welt/"
check "https://maxstridde.de/books/die_burg/"
check "https://maxstridde.de/books/small_things_like_these/"
check "https://maxstridde.de/books/vom_ende_der_einsamkeit/"
check "https://maxstridde.de/books/siddhartha/"
check "https://maxstridde.de/books/pi_mal_daumen/"
check "https://maxstridde.de/books/adressat_unbekannt/"
check "https://maxstridde.de/books/moralische_ambition/"
check "https://maxstridde.de/books/the_gospel_of_wealth/"
check "https://maxstridde.de/books/ordinary_monsters/"
check "https://maxstridde.de/books/round_ireland_with_a_fridge/"
check "https://maxstridde.de/books/homers_letzter_satz/"
check "https://maxstridde.de/books/lichtungen/"
check "https://maxstridde.de/books/25_letzte_sommer/"
check "https://maxstridde.de/books/il_piccolo_principe/"

# --- Books by year / tag / category (not implemented) ---
skip "https://maxstridde.de/books/2024/" "books-by-year not implemented"
skip "https://maxstridde.de/books/2025/" "books-by-year not implemented"
skip "https://maxstridde.de/books/2026/" "books-by-year not implemented"
skip "https://maxstridde.de/books/tag/buchtipp/" "book tags not implemented"
skip "https://maxstridde.de/books/tag/top100/" "book tags not implemented"
skip "https://maxstridde.de/books/tag/fantasy/" "book tags not implemented"
skip "https://maxstridde.de/books/category/kinderbuch/" "book categories not implemented"
skip "https://maxstridde.de/books/category/weihnachten/" "book categories not implemented"
skip "https://maxstridde.de/books/category/briefroman/" "book categories not implemented"
skip "https://maxstridde.de/books/category/essay/" "book categories not implemented"
skip "https://maxstridde.de/books/category/humor/" "book categories not implemented"
skip "https://maxstridde.de/books/category/alltag/" "book categories not implemented"
skip "https://maxstridde.de/books/category/fantasy/" "book categories not implemented"
skip "https://maxstridde.de/books/category/jugendbuch/" "book categories not implemented"
skip "https://maxstridde.de/books/category/griechische-mythologie/" "book categories not implemented"
skip "https://maxstridde.de/books/category/roman/" "book categories not implemented"
skip "https://maxstridde.de/books/category/wissenschaft/" "book categories not implemented"
skip "https://maxstridde.de/books/category/thriller/" "book categories not implemented"
skip "https://maxstridde.de/books/category/dystopie/" "book categories not implemented"
skip "https://maxstridde.de/books/category/irland/" "book categories not implemented"
skip "https://maxstridde.de/books/category/historische-fiktion/" "book categories not implemented"
skip "https://maxstridde.de/books/category/novelle/" "book categories not implemented"
skip "https://maxstridde.de/books/category/familie/" "book categories not implemented"
skip "https://maxstridde.de/books/category/coming-of-age/" "book categories not implemented"
skip "https://maxstridde.de/books/category/spiritualit%C3%A4t/" "book categories not implemented"
skip "https://maxstridde.de/books/category/klassiker/" "book categories not implemented"
skip "https://maxstridde.de/books/category/mathematik/" "book categories not implemented"
skip "https://maxstridde.de/books/category/nationalsozialismus/" "book categories not implemented"
skip "https://maxstridde.de/books/category/sachbuch/" "book categories not implemented"
skip "https://maxstridde.de/books/category/gesellschaft/" "book categories not implemented"
skip "https://maxstridde.de/books/category/motivation/" "book categories not implemented"
skip "https://maxstridde.de/books/category/usa/" "book categories not implemented"
skip "https://maxstridde.de/books/category/wirtschaft/" "book categories not implemented"
skip "https://maxstridde.de/books/category/viktorianisch/" "book categories not implemented"
skip "https://maxstridde.de/books/category/reise/" "book categories not implemented"
skip "https://maxstridde.de/books/category/die-simpsons/" "book categories not implemented"
skip "https://maxstridde.de/books/category/sprache/" "book categories not implemented"
skip "https://maxstridde.de/books/category/gegenwartsliteratur/" "book categories not implemented"
skip "https://maxstridde.de/books/category/lebensweisheit/" "book categories not implemented"
skip "https://maxstridde.de/books/category/norddeutschland/" "book categories not implemented"
skip "https://maxstridde.de/books/category/italienisch/" "book categories not implemented"
skip "https://maxstridde.de/books/category/fabel/" "book categories not implemented"

# --- Projects ---
check "https://maxstridde.de/projects/"
check "https://maxstridde.de/projects/Das-ABC-der-Keyboard-Shortcuts/"
skip "https://maxstridde.de/projects/kaempfen/" "project not migrated (not in src)"
skip "https://maxstridde.de/projects/panther/" "project not migrated (not in src)"

# --- Pages ---
check "https://maxstridde.de/"
check "https://maxstridde.de/cookies/"
check "https://maxstridde.de/datenschutz/"
check "https://maxstridde.de/impressum/"
check "https://maxstridde.de/wie-funktionierts/"

# --- Old Jekyll paths that don't exist in new site ---
skip "https://maxstridde.de/_pages/dropdown/" "Jekyll internal, not migrated"
skip "https://maxstridde.de/news/" "not implemented"
skip "https://maxstridde.de/blog/2026/" "year archive not implemented"

echo ""
echo "=== Results: $PASS OK, $FAIL MISS, $SKIP SKIP ==="
[[ $FAIL -eq 0 ]] && echo "All checks passed." || echo "Fix the MISSed paths above."
exit $FAIL
