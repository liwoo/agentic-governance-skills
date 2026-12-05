#!/usr/bin/env bash
# Print poster.html to adsai27-poster.pdf with headless Chrome, then check the submission rules.
set -euo pipefail
cd "$(dirname "$0")"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --allow-file-access-from-files \
  --print-to-pdf="$PWD/adsai27-poster.pdf" "file://$PWD/poster.html" 2>/dev/null
if command -v pdfinfo >/dev/null; then
  pdfinfo adsai27-poster.pdf | grep -E "Pages|Page size"
  # Body must end on page 2; references start on page 3.
  pdftotext -f 3 -l 3 adsai27-poster.pdf - | head -1
fi
