# LearnDart, R1 evidence (2026-12-02)

Artifact: the built static site in `site/` (52 pages). Screenshots in `design/panel/shots/` (landing 1280x800 night, 375x812 night, 1280 day and blueprint; a lesson at 1280 and 375; a track page; the terms page at 375 in blueprint).

## What it is
A learning site for the Dart language: 9 tracks, 38 lessons, 125 examples. Every example is a program in `examples/`; `scripts/run-examples.mjs` ran each with Dart SDK 3.14.2 and recorded stdout, stderr and exit code in `data/outputs.json`; the site prints that record under the code. Every example exits 0. `dart analyze` was run on every track's examples with no issues. Each lesson lists the pages its author fetched (dart.dev, api.dart.dev, pub.dev, the spec).
Three themes (Daylight, Night, Blueprint) chosen by header buttons, remembered in localStorage, default from prefers-color-scheme. Nine track hues solved per theme (min pairwise dE 30.8 / 44.3 / 44.9; every hue >= 4.56:1 on its ground and panel). Chrome colours come from dart.dev (logo blue #0066B4, dark #0E1117, light #F5F5F5).
Landing: a poster of nine tiles, one per track (number, name, lesson count, and on wide screens one real line a program in that track printed, computed from `data/outputs.json`); complete in the first viewport at 1280x800 and 375x812 (tile bottom edge measured in the e2e).

## Measured
- `scripts/check.mjs`: deploy files exact, 52 pages with one h1, canonical and absolute og:image, internal links and anchors, every example used by a lesson and exit 0, palette numbers recomputed, landing figures equal the recorded data: all pass.
- Lessons were drafted by AI agents from the fetched pages and the SDK; none was individually checked by a person (the About page says so). Several lessons record version-specific facts as "observed with 3.14.2".

## Known limits (disclosed)
- Flutter code is not run (Flutter not installed). No in-browser playground. Search is client-side over titles, summaries, headings and terms. Commits will be unsigned.
