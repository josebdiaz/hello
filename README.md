# Jose Bolaños Díaz · CV

A one-page CV as static HTML: a web page on GitHub Pages and a one-page Letter PDF from the same source.

## Files

- `index.html`: the CV content, currently tailored for the BEX Website Content Coordinator role at Colgate-Palmolive.
- `styles/cv.css`: the layout. Shared by every version; you shouldn't need to edit it to change content.
- `Jose-Bolanos-CV.pdf`: the exported PDF. It's added, along with a download link on the page, once the design is locked.

## Tailoring for a new posting

1. Copy `index.html` to `roles/<company-role>.html` and change the stylesheet path to `../styles/cv.css`.
2. Edit only the text: profile, bullet order, tools.
3. Export a PDF of that version (see below).

## Font

The CV is set in Graphik (Regular and Semibold). No font files are in this repo, because Graphik is a commercial font. The page uses Graphik wherever it is installed. Elsewhere it falls back to Helvetica Neue, Helvetica, then Arial. To serve Graphik on the public page, add licensed web font files and point the `@font-face` rules in `styles/cv.css` at them.

## PDF export

Open `index.html` in Chrome on a computer with Graphik installed, then Print, then Save as PDF. Set Paper to Letter, Margins to None, and turn on Background graphics. The stylesheet already sets Letter size with no margins.
