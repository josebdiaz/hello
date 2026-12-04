#!/bin/sh
# Export every CV page to a one-page Letter PDF with Google Chrome,
# so the "Download PDF" buttons always match the live pages.
#
# On a Mac where Graphik is installed:
#   sh scripts/export-pdf.sh             write the PDFs only
#   sh scripts/export-pdf.sh --publish   pull, write the PDFs, commit and push
set -e

cd "$(dirname "$0")/.."
ROOT="$(pwd)"

PUBLISH=no
[ "$1" = "--publish" ] && PUBLISH=yes

CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
if [ ! -x "$CHROME" ]; then
  echo "Google Chrome not found at: $CHROME" >&2
  echo "Set CHROME to its path, e.g. CHROME=/path/to/chrome sh scripts/export-pdf.sh" >&2
  exit 1
fi

has_graphik() {
  ls "$HOME/Library/Fonts" /Library/Fonts 2>/dev/null | grep -qi graphik && return 0
  command -v fc-list >/dev/null 2>&1 && fc-list | grep -qi graphik && return 0
  return 1
}
has_graphik || echo "Warning: Graphik does not look installed; the PDFs will use the fallback font." >&2

if [ "$PUBLISH" = yes ]; then
  git pull --ff-only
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

if [ "$PUBLISH" = yes ]; then
  git add Jose-Bolanos-CV.pdf roles/*.pdf
  if git diff --cached --quiet; then
    echo "PDFs unchanged; nothing to publish."
  else
    git commit -m "Export PDFs"
    git push
    echo "Published. The Download PDF buttons update in a minute or two."
  fi
fi
