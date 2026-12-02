# Critic: Inclusion (Holmes), R1

- Anchor used: Kat Holmes, Mismatch. Exclusion is a mismatch between a person and the design; solve for one, extend to many (permanent, temporary, situational).
- Observed: shots/landing-375.png, lesson-375.png; site/index.html, site/start/what-is-dart.html, evidence-R1.md.
  - Strong: skip link; `aria-label`ed theme group with `aria-pressed`; breadcrumbs; "On this page" nav; output has `aria-label="Output"`; 44px targets; three themes (low light, glare, high contrast); 375px poster complete; prose is plain and defines "mixin", "type inference" in the sentence.
  - Lesson 1 (beginner) pills "JIT", "AOT", "static typing" appear as bare tags; the text uses "JIT compiler" and "AOT-compiled" without expanding them on that page (the Terms page exists, but I did not verify the lesson links to it).
  - Run record shows "$ dart run x.dart" and "exit 0" with no explanation for someone who has never used a terminal.
  - Evidence says lessons were AI-drafted and none checked by a person; the About page discloses this.
  - Evidence has no screen-reader pass: no tested reading order, and no observed check of how the colour-coded tile hues are conveyed beyond text (tiles do carry number, name and count as text).

## Findings
F1. [defect] JIT/AOT are used as tags and in prose in lesson 1 without an inline expansion; a newcomer lacks the premise.
F2. [premise] "$ dart run", "exit 0" and the idea of a terminal are assumed; the site never says "exit 0 means it finished without error" at the point of use.
F3. [claim] "Start from nothing" (landing lede) is stronger than a page that assumes terminal and compiler vocabulary supports.
F4. [premise] Screen-reader behaviour is asserted by markup only; no assistive-tech check is recorded in the evidence.
F5. [claim] Copy button: its label is "Copy" with no file name, so many identical buttons per page are indistinguishable by name.
F6. [claim] Unreviewed AI-written lessons are disclosed, which is honest, but a learner relying on them has no per-lesson signal.

## Verdict: OBJECT

## Requested change
F1: expand JIT and AOT on first use in lesson 1 and link each to /terms.
F2: add one sentence beside the first run block: what the terminal line is, what "exit 0" means.
F3: either soften "from nothing" or add a prerequisites line ("you need a terminal").
F4: run and record a screen-reader pass (landmarks, copy buttons, tile order).
F5: name each button, e.g. aria-label "Copy what_is_dart_typed.dart".
F6: mark each lesson "drafted by AI, not yet human-checked" in its footer.
