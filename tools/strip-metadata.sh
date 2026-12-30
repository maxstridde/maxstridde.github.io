#!/usr/bin/env bash
# strip-metadata.sh — remove metadata (name, e-mail, GPS, camera serial, dates …)
# from images, in place and without re-encoding. Needs exiftool.
#
#   tools/strip-metadata.sh                  all images in src/assets and public
#   tools/strip-metadata.sh tmp foo.jpg      only these folders/files
#
# Kept on purpose: orientation (phone photos would lie on their side) and the
# colour profile (colours would shift). There is no backup: committed images can
# be restored with git, others cannot.
set -euo pipefail
command -v exiftool >/dev/null || { echo "exiftool missing: brew install exiftool" >&2; exit 1; }
if (( $# == 0 )); then cd "$(dirname "$0")/.."; set -- src/assets public; fi

exiftool -r -ext jpg -ext jpeg -ext png -ext webp -ext heic -ext avif -ext tif -ext tiff \
  -all= --icc_profile:all -tagsfromfile @ -orientation -overwrite_original "$@"
