# LearnDart authoring contract

LearnDart teaches the Dart language and its tools: 9 tracks, about 38 lessons (see `content/tracks.json`, which fixes every track and lesson slug and their order). Dart SDK 3.14.2 stable is installed at `/home/user/dart-sdk-dl/dart-sdk/bin/dart` (put it on PATH). **Every code example is run for real**; the output the site shows is recorded by `scripts/run-examples.mjs`, never typed.

## What you write for each assigned lesson
1. **Examples** in `examples/<track>/<name>.dart`: complete runnable programs with `void main()`, 8 to 60 lines, SDK-only (dart:core, dart:async, dart:collection, dart:convert, dart:io, dart:isolate, dart:math, dart:typed_data) unless the track has `examples/<track>/pubspec.yaml` (the testing, tooling, apps tracks may make one; packages from pub.dev are reachable). Each example prints what it demonstrates, deterministically (no clock, random without a seed, absolute paths, ports or timing in the output; use fixed seeds; sort map output if order matters). If a program should read stdin, put the input in `examples/<track>/<name>.stdin`. 2 to 5 examples per lesson.
2. **The lesson** `content/<track>/<slug>.md`: a front matter block of one `key: JSON` line each between `---` lines, then markdown.
```
---
title: "Nullable types"
summary: "One sentence, 60 to 200 characters, what the learner will be able to do."
level: "beginner"          (beginner | intermediate | advanced)
minutes: 12
order: 1                   (position in its track)
sources: [{"title":"Sound null safety","url":"https://dart.dev/null-safety"}]   (every page you relied on, fetched with curl this session; at least 2)
see_also: ["late-and-required"]     (lesson slugs only)
terms: ["null safety","promotion"]  (3 to 8 words defined in the lesson)
---
```
Body: 900 to 1500 words of plain markdown: `##` headings, short paragraphs, tables where they teach, code fences with the language `dart` for snippets that are NOT whole programs, and a line `::example <track>/<name>` on its own wherever an example belongs (the site renders the code and its recorded output there). Explain the idea first, then show it, then say where learners go wrong ("Common mistakes" section) and end with a short "Try it" list of 3 exercises (no answers needed). Use second person, present tense, plain words, no hype. Where a claim depends on the SDK version, say "in Dart 3.x" only if you checked; otherwise do not claim it.
3. **Checks you run yourself before you report:** `node scripts/run-examples.mjs --dart /home/user/dart-sdk-dl/dart-sdk/bin/dart <track>/<name> ...` for your examples (exit 0 unless the lesson is about an exception, in which case the program must catch it or the lesson says the exit code), `dart analyze` clean for your example files (run it from the repo root), and every `::example` id in your lessons resolves to a file.

## Rules
- Never fabricate: facts come from pages you fetched (dart.dev, api.dart.dev, the language specification at https://dart.dev/resources/language/spec, pub.dev, the `dart-lang` GitHub repositories on raw.githubusercontent.com). A claim you cannot back is cut or hedged ("the documentation does not say"). Quote nothing you did not read.
- No hype ("blazing fast", "best"), no comparisons that rank languages, no benchmark claims.
- Do not run git. Touch only your own example and lesson files (and `examples/<track>/pubspec.yaml` if you own that track).
- Report: files written, what you ran and what it printed for any surprising result, what you could not verify, and any example whose output you had to make deterministic.
