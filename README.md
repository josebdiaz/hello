# Jose Bolaños Díaz · CV

A one-page CV as static HTML: a web page on GitHub Pages and a one-page Letter PDF from the same source.

## Files

- `index.html`: the base CV content in English.
- `roles/director-innovacion-marca-propia.html`: Spanish version tailored for the Director de Innovación y Estrategia de Marca Propia posting (Vía Siberia–Cota). No PDF exported yet.
- Note: `Jose-Bolanos-CV.pdf` still shows the previous design until it is re-exported.
- `styles/cv.css`: the Swatch Book layout (a strip of colour chips beside a white working page). Shared by every version; you shouldn't need to edit it to change content.
- `Jose-Bolanos-CV.pdf`: the exported one-page Letter PDF with Graphik embedded, linked from the page.

## Tailoring for a new posting

1. Copy `index.html` to `roles/<company-role>.html` and change the stylesheet path to `../styles/cv.css`.
2. Edit only the text: profile, bullet order, tools.
3. Export a PDF of that version (see below).

## Font

The CV is set in Graphik (Regular and Semibold). No font files are in this repo, because Graphik is a commercial font. The page uses Graphik wherever it is installed. Elsewhere it falls back to Helvetica Neue, Helvetica, then Arial. To serve Graphik on the public page, add licensed web font files and point the `@font-face` rules in `styles/cv.css` at them.

## PDF export

Open `index.html` in Chrome on a computer with Graphik installed, then Print, then Save as PDF. Set Paper to Letter, Margins to None, and turn on Background graphics. The stylesheet already sets Letter size with no margins.
