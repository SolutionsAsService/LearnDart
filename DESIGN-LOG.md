# LearnDart design log (DADA run, 2026-12-02)

Brief (the owner's words): "learn dart site expansive multiple themed in dart style very informative" (repo SolutionsAsService/LearnDart, which held only a one-line README).

## Traversal Plan
- **Mode: Adaptive.** A public learning site for people who do not yet know Dart: the advanced pole is a site whose every code example is a real program with its real recorded output; the acceptable pole is a calm, conventional reading page (lesson, sidebar, next/previous) that a beginner can use at once.
- **Run type: Full.** Empty repository, from scratch. R0 premortem: nothing to inherit.
- **Multi-page by design:** home, 9 track pages, 38 lesson pages, terms, search, about, 404 (50 pages).
- **Reading of the brief.** "Expansive": 9 tracks, 38 lessons, ~130 runnable examples. "Multiple themed": nine track hues AND three selectable themes (Daylight, Night, Blueprint), both in Dart's visual language. "Dart style": dart.dev's own colours (logo blue #0066B4, dark #0E1117, light #F5F5F5, site primary #1967D2, accent #833EF2/#B07FFF, fetched from dart.dev/brand and its stylesheet). "Very informative": every lesson cites the pages it was written from, and every example is run.
- **Palette (Decision Record P1).** Source: dart.dev brand colours above. The first track (Getting started) is Dart's own blue; the other eight hues are solved by `scripts/palette.py` per theme: every pair dE76 >= 30 (solved 30.8 day, 44.3 night, 44.9 blueprint), every hue >= 4.5:1 on its theme's ground and panel (min 4.56, 4.58, 4.56). Meaning never rests on hue alone: each track also has a number badge and a label. Zones: Night is the dart.dev dark ground, Daylight its light ground, Blueprint a dark ground derived from the logo blue with a faint grid (the technical-drawing zone).
- **Hosting:** plain static site on Shadw and Vercel: root and inner `vercel.json`, `fluid.json` (exact shape), root `index.html` redirect, root-anchored `.vercelignore`, absolute og:image on `https://learndart.shadw.app`; `scripts/check.mjs` verifies them.
- **Landing (First screen rule, summary rule).** The hero's figure is a poster of nine tiles on one grid, one per track: number, name, lesson count and, on wide screens, one real line a program in that track printed (computed from `data/outputs.json`, checked by `scripts/check.mjs`). It summarizes the whole site. Complete in the first viewport at 1280 x 800 and 375 x 812; on a phone the output lines are dropped and the tiles stay (a first-screen version that fits).
- **Tooling inventory:** sub-agent tool (used: 6 content authors, then the panel); Playwright/Chromium (screenshots, measurements); the Dart SDK 3.14.2 (examples run and analyzed; downloaded from the official archive with the owner's approval); `check_floor.py`, `measure.py` (Mobile Floor, contrast); `pick_panel.py`; no graph or workflow tool beyond files.
- **Panel (`pick_panel.py --mode adaptive --run-type full --project learndart`):** Debord, Shklovsky (Provocateur); Holmes, Mace (Inclusion); Cairo (Evidence, measurement); Krug (Usability); Bringhurst (Craft); Braungart (Ecology, rotation seat, 0 rounds on record). Dotted pairs: Debord-Krug, Shklovsky-Krug, Bringhurst-Braungart.
- **Seed:** Stance Adaptive (MAYA). Rules: Krug five-second and trunk tests; Cairo traceable figures (a number on the page is a record in the data); Mace perceptible information and 44px; Bringhurst measure and rhythm for long reading. Breaker: Shklovsky estrangement applied to a teaching site: the first screen shows the language running (real outputs) instead of a slogan over a stock picture. Counterpoint (dotted): Krug against Debord and Shklovsky.

### Frontier (living)
| Candidate | Status |
|---|---|
| Landing poster of nine track tiles with real recorded output lines | TAKEN (M1) |
| Three themes sharing nine solved track hues | TAKEN (M2) |
| Example blocks: code + recorded run (exit code, stdout, stderr) | TAKEN (M3) |
| Dart syntax highlighting built in (no external script) | TAKEN (M3) |
| 38 lessons, 9 tracks | TAKEN (content) |
| Playground (run Dart in the browser) | DEFERRED: would need DartPad embedding or a Dart-to-JS build; not run here. Lessons say how to run each example locally. |
| Flutter code examples | DEFERRED: Flutter not installed here; said on the Flutter lesson and About. |
| Cheat sheet page | OPEN |

## Panel Reports (summaries; full verdicts in `design/panel/crit_*.md` and `crit_R2_*.md`)
Evidence: `design/panel/evidence-R1.md`, `evidence-R2.md`; screenshots `design/panel/shots/`. Eight seats, run as independent sub-agents three at a time, each filing a verdict file; none read another seat's file.

**R1 (8 seats): 5 OBJECT, 3 PASS (two with defects).**
- Krug (usability): PASS with defects. Five-second and trunk tests pass; theme buttons were bare swatches on a phone; tile samples truncated; term pills looked clickable; "How it is made" vague.
- Cairo (evidence): PASS. Printed outputs equal `data/outputs.json`; 125 examples recorded, all exit 0. Asked: label runs narrated in lessons that the build does not record, state that reading times are estimates, note that numbers in prose are not machine-checked.
- Braungart (ecology, rotation seat): PASS with requests. Page weight exemplary (35 to 40 KB, no fonts, no third-party requests); font names in the stylesheet that are not shipped; the OG PNG is the heaviest file; production cost not stated.
- Shklovsky (provocateur): OBJECT. The one strange fact, a program run for real, was buried in a truncated pill; the first screen was a habitual nine-card grid and stats row.
- Debord (provocateur): OBJECT. "Every example is a real program" vs snippets; "a clear picture of Flutter" vs no Flutter code; truncated tile lines posing as a run; AI-drafting disclosed only on About.
- Holmes (inclusion): OBJECT. "Start from nothing" vs a vocabulary that assumes a terminal and `exit 0`; copy buttons all named "Copy"; no screen-reader pass.
- Mace (inclusion): OBJECT. Theme buttons had no accessible name at 375 and the selected theme differed by fill only.
- Bringhurst (craft): OBJECT. Measure about 82 characters on desktop; truncated output; no `text-wrap`; no tabular figures.

**Resolved after R1:** the hero is now one real program and its recorded output, set whole (`async/order_demo`), with the nine tracks as a navigation strip below it; stats row, tile output lines and the pill cloud removed; AI-drafting note and "Flutter code is not run here" on the landing; themes moved into the phone Menu with words, a check mark and accessible names; Search kept visible; "About"; snippet captions say "snippet, not run" or "output seen when the lesson was written; the build does not re-run it"; named copy buttons; the first lesson explains `$ dart run`, a terminal and `exit 0`; lesson measure 38rem, `text-wrap` balance and pretty, tabular figures; unshipped font names dropped; OG card a JPEG (131 KB to 102 KB); About states production cost (no energy figure claimed) and that no screen-reader pass was done; "about N min" for reading times.

**R2 (3 seats, on the changes): Shklovsky, Debord, Holmes, all OBJECT with narrower findings.**
- Shklovsky: the demo was absent on phones; the tile strip is still a habitual card row. Phone: the demo now renders below the tiles. Tiles stay (decision D6).
- Debord: on phones the AI note and the demo were hidden; the hero needs the word "recorded"; About overclaimed ("left out or marked unverified", "ran the analyzer"); reading-time precision; footer and About named different sources. All reworded (the analyzer claim now says the authors ran it and the output is not recorded in the repository).
- Holmes: copy-button names not unique (now numbered), Terms line spacing (now a list of 44px links), `aria-pressed` shipped wrong without script (no longer shipped statically), a phone code-and-output fragment (now below the tiles).

No third round was run. The panel's last state is OBJECT on three seats; their R2 findings are addressed in the build but were not re-judged by those seats. That is an unmet DADA stop condition (S2: every required critic PASS; S3: two quiet WHOLE rounds), disclosed here and in the final report.

## Decision Records
- **D1 (M1) Landing figure.** Hero = a real run (code beside its recorded output) over a strip of nine track tiles. Anchors: Stance Adaptive (MAYA); Rules Krug five-second test, Cairo traceable figures; Breaker Shklovsky estrangement; counterpoint Debord/Krug (dotted). Advanced pole: the language visibly running; acceptable pole: a conventional headline, two buttons, one-glance navigation. Alternatives rejected: a poster of nine tiles with truncated output lines (R1 first build, objected by Shklovsky, Krug, Debord, Bringhurst, Cairo); a slogan over a stock picture.
- **D2 (M2) Themes.** Three themes (Daylight, Night, Blueprint) over nine solved track hues (P1 above). The choice is stored in `localStorage` and defaults to `prefers-color-scheme`; the site works without script.
- **D3 (M3) Examples are run, not typed.** `scripts/run-examples.mjs` records stdout, stderr and exit code; the build prints that record; `scripts/check.mjs` fails if an example is unused, missing, or exits non-zero.
- **D4 Content model.** One markdown file per lesson with JSON-per-line front matter; `::example track/name` embeds an example and its record; sources listed on each lesson.
- **D5 Dart SDK.** Downloaded from the official archive with the owner's approval (the sandbox first blocked it); installed outside the repository.
- **D6 Phones.** The first screen is the headline, two buttons, the provenance note and all nine tracks; the run demo follows directly below (stacked, code above output). Reason: the Mobile Floor and the First screen rule require the summarizing figure to be complete; a demo of eight lines plus the tiles does not fit in 812 px.
- **D7 No playground.** Running Dart in the browser would need DartPad embedding or a compiled Dart toolchain in the page; deferred, said on the landing and About.

## Anchor Ledger
- Krug (five-second test, trunk test): KEEP, survived "theme swatches are unlabeled" (fixed).
- Cairo (traceable figures): KEEP; the hero output and every printed block equal `data/outputs.json` (checked).
- Shklovsky (estrangement): KEEP as the Breaker; objection that a stat row and card grid are habitual was met by moving the real run to the hero.
- Debord (the spectacle): KEEP; claims reworded to what the site can back.
- Mace / Holmes (perceptible information, mismatch): KEEP; names, check marks, 44px targets.
- Bringhurst (measure): ADAPT; 38rem measure, text-wrap.
- Braungart (waste equals food): KEEP; static files, no fonts, MIT licence, examples reusable offline.

## Stop test
- Tests run: `scripts/check.mjs` (deploy files, 52 pages, links and anchors, 126 examples all used and exit 0, palette recomputed, hero output equals the record) passes. Mobile Floor (`check_floor.py`, 12 assertions at 360, 390 and 430 px, Night) and contrast (`measure.py` at 390 and 1280 px in all three themes): a sample of every fifth page (11 pages) was clean; the landing, Terms, About, a track page, a lesson and Search were measured on their own. Two real defects were found and fixed on the way: a 23 px sideways overflow of the header at 360 px (themes moved into the phone Menu), a 743 px overflow of the landing's example block on phones (grid column), and several 24 px tap targets (track names, breadcrumb, footer). The other ~40 pages share these templates but were not each measured on the final build; an earlier full pass found the header overflow on every page, which is why the sample was re-run after the fix.
- DADA stop conditions NOT met: S2 (R2 seats still OBJECT), S3 (no two quiet whole rounds).

## Double loop
The first landing failed because it summarized the site as a menu; the site's real distinction, programs shown running with their real output, was in the footnotes. The amendment: judge a first screen by whether it shows the site's one strange fact whole, before judging its layout.

## Carry-forward
- Reading times are estimates in front matter; compute them from word and code counts.
- Add a screen-reader pass; add a playground; machine-check numeric literals in prose against the outputs.
- Flutter code is not run; a later run could add a Flutter-enabled build to run the Flutter lesson's examples.
- The sandbox blocks `curl | unzip` of binaries until the owner approves; ask early.

## Compliance Check
- Owner rules: commits authored and committed as SolutionsAsService, no AI attribution.
- Hosting: root and inner `vercel.json`, `fluid.json` (exact shape), root redirect, anchored `.vercelignore`, absolute og:image on `https://learndart.shadw.app` (checked by `scripts/check.mjs`).
- Palette from dart.dev colours; ΔE >= 30 and contrast >= 4.5:1 per theme (recomputed in check.mjs).
- Never fabricated: facts cite fetched pages; unverified claims are marked; AI authorship disclosed on the landing, every lesson and About.
