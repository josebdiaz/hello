#!/bin/sh
# Export every CV page to a one-page Letter PDF with Google Chrome.
# Run it on a Mac where Graphik is installed, from anywhere:
#   sh scripts/export-pdf.sh
# Then commit and push the PDFs it writes.
set -e

cd "$(dirname "$0")/.."
ROOT="$(pwd)"

CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
if [ ! -x "$CHROME" ]; then
  echo "Google Chrome not found at: $CHROME" >&2
  echo "Set CHROME to its path, e.g. CHROME=/path/to/chrome sh scripts/export-pdf.sh" >&2
  exit 1
fi

if command -v fc-list >/dev/null 2>&1 && ! fc-list | grep -qi graphik; then
  echo "Warning: Graphik does not look installed; the PDF will use the fallback font." >&2
fi

export_page() {
  page="$1"; out="$2"
  # shellcheck disable=SC2086
  "$CHROME" --headless=new --disable-gpu --no-pdf-header-footer $CHROME_FLAGS \
    --run-all-compositor-stages-before-draw --virtual-time-budget=3000 \
    --print-to-pdf="$ROOT/$out" "file://$ROOT/$page" >/dev/null 2>&1 \
    || { echo "Chrome could not export $page" >&2; exit 1; }
  echo "Wrote $out"
}

export_page index.html Jose-Bolanos-CV.pdf
for page in roles/*.html; do
  export_page "$page" "${page%.html}.pdf"
done
