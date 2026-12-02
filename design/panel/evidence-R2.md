# LearnDart, R2 evidence (2026-12-02)

R2 is a lighter round on the changes after R1 (R1 verdicts are not shown to you; judge the artifact itself). Artifact: the built site `site/`; fresh screenshots in `design/panel/shots/` (landing 1280x800 and 375x812, lesson, track, terms). Also read `site/about.html`, `site/index.html` and one lesson with an example (for instance `site/classes/mixins-and-extensions.html`).

## Changed since R1
- **Landing:** the hero's figure is now one real program and its real recorded output, set whole (`examples/async/order_demo.dart` and its entry in `data/outputs.json`; it is also embedded in the lesson "The event loop"), headed "Written in this order, it runs in another." The nine track tiles became a strip of navigation below it (number, name, lesson count; the truncated output lines are gone). The stats row is gone. A line says the lessons were drafted by AI agents, then run and analyzed, and that Flutter code is not run here.
- **Header:** on a phone the three themes live in the Menu (with words and a check mark on the active one); Search stays visible beside Menu; the nav label "How it is made" is now "About". On wide screens the theme buttons show Daylight / Night / Blueprint with a check mark on the active one, and have accessible names.
- **Lessons:** term pills are now a plain "Terms:" line of links to /terms; each lesson ends with a provenance note; reading times read "about N min"; copy buttons are named ("Copy point_basics.dart"); output blocks have an "Output" label and a coloured edge; shell snippets say "output seen when the lesson was written; the build does not re-run it", Dart snippets say "snippet, not run"; the first lesson explains `$ dart run` and `exit 0` and what a terminal is.
- **Type:** lesson measure capped at 38rem (about 68 characters at 17px); `text-wrap: balance` on headings and `pretty` on prose; tabular figures on counts and output; the font stacks no longer name fonts that are not shipped.
- **Weight and honesty:** the OG card is a 100 KB JPEG; About gains "What it costs to make and to serve" (no energy figure claimed) and a note that no screen-reader pass was done.
- **Measured:** `scripts/check.mjs` passes (deploy files, 52 pages, links, palette, 126 examples all used and exit 0, hero output equals `data/outputs.json`). A full-site Mobile Floor (night) and contrast (3 themes x 390 and 1280) sweep is running; its result goes in the design log.

## Not changed (decisions)
- No playground; no screen-reader pass; AI-drafted prose is not machine-checked for numbers; commits unsigned.
