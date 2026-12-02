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
