# Critic: Evidence (Cairo), R1

- Anchor used: Alberto Cairo, How Charts Lie: a number earns trust only if a reader can trace and reproduce it; truncation and omission mislead like a bad scale.

- Observed: I compared data/outputs.json with site/. All 125 examples are recorded (exit 0) and every stdout line appears on the site. The 38 lessons, 125 examples and 9 tracks on the landing and About page match the data (track counts sum to 38). Landing tile lines ("3 items", "timer fired") are real recorded lines (landing-1280.png).

- Findings:
  - F1 [claim] Lessons narrate runs that are not in the record: assertions-and-debugging cites a `dart run --enable-asserts` run, and compilation-targets prints JS/wasm outputs (9007199254740992/994, the compiler refusal), but no script or data file holds them.
  - F2 [defect] Landing tiles clip the printed line ("adjacent litera…", "Point(3.00, 4.0…") and name no source program.
  - F3 [claim] Reading times ("17 min") are hand-set frontmatter with no stated basis; check.mjs does not test them.
  - F4 [claim] check.mjs gates landing figures and output blocks, not numbers in lesson prose; that prose is the AI-drafted, unreviewed layer (disclosed on About).

- Verdict: PASS (printed numbers equal the data; none of F1-F4 blocks release).

- Requested change:
  F1: record those runs in scripts/run-examples.mjs and data/outputs.json, or label them "observed, not recorded".
  F2: show the full line or wrap it, and link it to its example.
  F3: compute the minutes from word and code counts, or call them estimates.
  F4: extend check.mjs to match numeric literals in prose to the outputs.
