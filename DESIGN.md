---
name: Jose Bolaños Díaz CV
description: A one-page CV set like a corporate brand standards manual, for print (Letter) and screen from one source.
colors:
  cobalt: "#2337c6"
  ink: "#15171c"
  ink-secondary: "#464b56"
  paper: "#ffffff"
  on-cobalt: "#ffffff"
  on-cobalt-secondary: "#ccd3fa"
  desk-ground: "#e6e7eb"
typography:
  display:
    fontFamily: "Graphik, Helvetica Neue, Helvetica, Arial, sans-serif"
    fontSize: "30pt"
    fontWeight: 600
    lineHeight: 1.05
    letterSpacing: "-0.018em"
  headline:
    fontFamily: "Graphik, Helvetica Neue, Helvetica, Arial, sans-serif"
    fontSize: "10.5pt"
    fontWeight: 600
    lineHeight: 1.3
  title:
    fontFamily: "Graphik, Helvetica Neue, Helvetica, Arial, sans-serif"
    fontSize: "9.25pt"
    fontWeight: 600
    lineHeight: 1.38
  lede:
    fontFamily: "Graphik, Helvetica Neue, Helvetica, Arial, sans-serif"
    fontSize: "9.75pt"
    fontWeight: 400
    lineHeight: 1.42
  body:
    fontFamily: "Graphik, Helvetica Neue, Helvetica, Arial, sans-serif"
    fontSize: "9.25pt"
    fontWeight: 400
    lineHeight: 1.38
  role:
    fontFamily: "Graphik, Helvetica Neue, Helvetica, Arial, sans-serif"
    fontSize: "10.5pt"
    fontWeight: 400
    lineHeight: 1.3
  label:
    fontFamily: "Graphik, Helvetica Neue, Helvetica, Arial, sans-serif"
    fontSize: "8.25pt"
    fontWeight: 400
  folio:
    fontFamily: "Graphik, Helvetica Neue, Helvetica, Arial, sans-serif"
    fontSize: "7.5pt"
    fontWeight: 400
spacing:
  hair: "2pt"
  xs: "5pt"
  sm: "8pt"
  md: "12pt"
  gutter: "16pt"
  margin-x: "40pt"
  label-column: "118pt"
  spec-term-column: "104pt"
components:
  band:
    backgroundColor: "{colors.cobalt}"
    textColor: "{colors.on-cobalt}"
    padding: "22pt 40pt 14pt"
    width: "100%"
  band-name:
    textColor: "{colors.on-cobalt}"
    typography: "{typography.display}"
  band-contact:
    textColor: "{colors.on-cobalt-secondary}"
    typography: "{typography.label}"
  section-label:
    textColor: "{colors.ink}"
    typography: "{typography.headline}"
    width: "118pt"
  section-number:
    textColor: "{colors.cobalt}"
    typography: "{typography.headline}"
  role-title:
    textColor: "{colors.ink}"
    typography: "{typography.title}"
  spec-term:
    textColor: "{colors.ink}"
    typography: "{typography.title}"
    width: "104pt"
  folio:
    textColor: "{colors.ink-secondary}"
    typography: "{typography.folio}"
---

# Design System: Jose Bolaños Díaz CV

## Overview

**Creative North Star: "The Standards Manual"**

The CV is set the way a corporate brand standards manual is set: one strict two-column grid, numbered sections whose titles live in the left margin, a hairline opening every section, and a single committed brand colour used as a field once and as an index mark thereafter. It reads as the work of someone who writes and enforces guidelines, not someone who decorates a résumé.

Density is high but orderly: one Letter page in print, every size a multiple of one point unit (`--pt`), so the screen version is the same sheet scaled (120% on wide screens, ~100% at mid widths) and the print version is exact. Under 860px the sheet dissolves into a full-width page and the margin labels stack above their content. The system refuses the category default: no sidebar, no icons, no skill bars, no photo, no tinted panels.

**Key Characteristics:**
- One full-bleed cobalt band carrying the name, role line and contact row.
- Numbered margin labels ("01 Profile", "02 Experience") in a fixed 118pt column, with cobalt numerals.
- 0.5pt ink rules open each section; nothing is boxed.
- Two weights only: Graphik 600 for names and titles, 400 for everything else.
- Dates and locations right-aligned on the title's baseline, in secondary ink, tabular figures.

## Colors

Paper, ink and one cobalt: a monochrome document with a single, committed brand colour.

### Primary
- **Standards Cobalt** (`cobalt`): fills the top band edge to edge and reappears on paper only as the section numerals. On screen it also serves the interactive states (focus outline, text selection). Never a text colour for prose, never a tint, never a second field.

### Neutral
- **Press Ink** (`ink`): all primary text on paper, and the 0.5pt section rules (17.9:1 on paper).
- **Secondary Ink** (`ink-secondary`): dates, locations, unit names, role notes, the en-dash bullet markers and the folio (8.75:1 on paper).
- **Paper** (`paper`): the sheet.
- **On-Cobalt White** (`on-cobalt`): the name, role line and contact links inside the band (8.6:1 on cobalt).
- **Cobalt Haze** (`on-cobalt-secondary`): a cobalt-derived pale used only as secondary text inside the band (the role separator, the city in the contact row), 5.9:1 on cobalt.
- **Desk Ground** (`desk-ground`): the screen-only surface around the sheet on wide viewports. It never appears in print or on the sheet, and drops to paper below 860px.

### Named Rules
**The One Field Rule.** Cobalt fills exactly one area, the top band. Everywhere else it is a mark (the section numerals), never a background, panel, tint or highlight.

**The Ink Rule.** On the sheet, text is ink or secondary ink. Hierarchy comes from weight and position, not from colour.

## Typography

**Display Font:** Graphik 600 (with Helvetica Neue, Helvetica, Arial, sans-serif)
**Body Font:** Graphik 400 (same fallback stack)

**Character:** One neo-grotesque in two weights, set tight and businesslike, the way a manual's house face carries every level. Graphik loads only from a local install (`local()` sources; no web font files ship), so the public page renders in the fallback stack and the PDF is exported where Graphik is installed.

All sizes are in points on the print sheet; on screen each scales by `--pt` (1.6px wide, 1.333px mid, 1.75px narrow).

### Hierarchy
- **Display** (600, 30pt, 1.05, -0.018em): the name in the band, once.
- **Headline** (600, 10.5pt, 1.3): section labels in the margin column.
- **Organisation** (600, 11.5pt, 1.3, -0.005em): organisation names, the strongest step inside a section.
- **Role** (400, 10.5pt, 1.3): the role line under the name in the band.
- **Lede** (400, 10pt, 1.42): the Profile paragraph only.
- **Title** (600, 9.5pt, 13pt line): job titles and degree names; inline notes beside them drop to Meta.
- **Body** (400, 9.25pt, 1.38): bullets, capped at 74ch.
- **Meta** (400, 8.25pt, secondary ink): dates, locations and title notes.
- **Reference** (8.5pt, 1.4): the spec table, run-in 600 term then 400 values.
- **Label** (400, 8.25pt): the contact row in the band.
- **Folio** (400, 7.5pt): the running foot, secondary ink.

### Named Rules
**The Two Weights Rule.** Only 400 and 600 exist. No italics, no light, no bold 700, no uppercase tracking. A secondary qualifier beside a title is the same size at 400 in secondary ink.

**The Tabular Dates Rule.** Dates use tabular figures and an en dash with spaces ("Nov 2020 – Present"), set in the margin column beside their timeline node.

## Layout

A fixed sheet of 612 × 792pt (US Letter) with 40pt side margins. Every section is a two-column grid: a 118pt margin column for the numbered label, a 16pt gutter, and the content column. In Experience and Education, the margin column below the label carries each entry's dates, and the gutter carries the timeline rail.

Vertical rhythm, in points: 16pt above the first section, 10pt between sections, 7pt from each rule to its content; 10pt before a new organisation, 7pt between jobs, 5pt from organisation to first job, 2pt from title to bullets, 2pt between bullets. The folio is pinned 14pt from the sheet's foot.

Responsive behaviour: above 1040px the sheet renders at 120%; 861 to 1040px at about 100%; at 860px and below the sheet becomes the page (16px side gutter, no shadow, paper background), labels stack above content with 6px between, the role line and title notes break onto their own lines, the timeline moves inside an 18px left padding with dates stacked above each title, and the folio flows after the content. Print is exactly one Letter page with zero margins and background colour forced on.

**The One Grid Rule.** Every section uses the same label column and gutter. The margin column holds only labels and, in timelines, dates; body content never crosses into it, and nothing introduces a third column at page level.

## Elevation & Depth

Flat. The sheet itself is the only object with depth, and only on wide screens, where a soft two-layer shadow lifts it off the desk ground like paper on a table. Inside the sheet there are no shadows, no layering and no tonal surfaces; structure comes from rules, the grid and the band.

### Shadow Vocabulary
- **Sheet on desk** (`box-shadow: 0 1px 2px rgb(21 23 28 / 0.08), 0 14pt 40pt rgb(21 23 28 / 0.12)`): the page object on wide screens only; removed below 860px and in print.

### Named Rules
**The Paper Rule.** Depth belongs to the page, never to anything on it.

## Shapes

Square everywhere: the band, the sheet and every rule have hard corners and full-width edges. Form is made by lines, not containers: a 0.5pt ink rule spans the content width at the top of each section. List markers are en dashes in secondary ink, hung 10pt to the left of the text.

## Components

### Band
The one field of colour. Full-bleed cobalt across the sheet, 22pt top and 14pt bottom padding, 40pt sides. Holds the name (Display, white), the role line (Role, white, with a Cobalt Haze slash separator) and a wrapping contact row (Label size, 4pt × 18pt gaps) whose links are white and whose plain items are Cobalt Haze.

### Section (margin label + content)
The signature unit. A 0.5pt ink rule, then a grid row: the label ("01 Profile") in the 118pt margin column, Headline type, numeral in cobalt with a 0.35em space; the content to the right. Numbering is two-digit and sequential.

### Timeline (Experience and Education)
An organisation row (Organisation type, optional unit at 400 secondary ink, location in Meta right-aligned), then entries. Each entry's dates sit in the margin column in Meta with tabular figures; a 0.5pt secondary-ink rail runs down the centre of the gutter from the first node and stops at the oldest node; each entry has a 5pt node on the rail, centred on the title line: filled ink for a current entry ("Present"), open with a 0.75pt ink ring for a past one. Then en-dash bullets in Body. Organisation rows carry no node; the rail runs past them so one employer's roles read as one run.

### Spec table
A definition list set run-in at Reference size: term at 600, then the values at 400 on the same line, 2pt between groups.

### Links
Inherit their colour. Underline at 0.06em thickness, 0.22em offset; hover thickens to 0.12em. Focus-visible: 2px cobalt outline at 3px offset (white inside the band). Underlines are removed in print.

### Folio
A running foot pinned to the sheet's bottom margin: name and "Curriculum vitae" left, revision date right, Folio type in secondary ink.

## Do's and Don'ts

### Do:
- **Do** derive every size and space from the point unit so print and screen stay in proportion.
- **Do** open every section with the 0.5pt ink rule and a two-digit cobalt numeral in the margin column.
- **Do** keep cobalt to the band and the numerals (plus focus and selection on screen).
- **Do** carry hierarchy with Graphik 600 against 400 and with secondary ink, never with extra sizes or colours.
- **Do** keep the page to one Letter sheet in print, with real selectable text in reading order.

### Don't:
- **Don't** add a sidebar, icons, skill bars, ratings or a photo.
- **Don't** box content: no cards, panels, pills, chips or tinted fills on the sheet.
- **Don't** introduce a second accent colour or use cobalt for prose text.
- **Don't** use weights other than 400 and 600, italics, or uppercase tracked labels.
- **Don't** put shadows or layered surfaces inside the sheet.
