# Critic: Usability (Krug), R1

- Anchor used: Steve Krug, Don't Make Me Think: the five-second test and the trunk test. A page should answer "what is this, what do I do next" without decoding; labels beat cleverness.
- Observed: landing-1280.png, landing-375.png, lesson-1280.png, lesson-375.png, track-1280.png; site/index.html markup.
  - 1280: h1 "Learn Dart by running it.", subline "THE DART LANGUAGE, 38 LESSONS", primary button "Start learning: What is Dart", nine numbered tiles that are links (a.tile href="/start/" etc.). Five-second answer is clear.
  - 375: h1, then "Start learning" and "All 9 tracks" inside the first screen; tiles below, all nine visible.
  - Lesson: breadcrumb "Home / Classes and types / Lesson 3", track list with current lesson highlighted, "On this page" list. Trunk test passes. Track page: numbered lessons with summary and level/minutes.

Findings
F1 [claim] Five-second test passes at both widths: name, purpose, one obvious first action, and the nine tracks as the second action.
F2 [defect] At 375 the three theme buttons are bare swatches (no words) next to Menu, in the header's top row; a visitor must guess what three dots do. Daylight/Night/Blueprint labels exist only at 1280.
F3 [defect] At 375 the tiles show no lesson-line sample, fine, but the mobile nav hides Tracks/Terms/Search behind "Menu"; Search and Terms ("what is a term list?") are then two taps away. Minor.
F4 [defect] Landing tile samples at 1280 are truncated mid-word ("adjacent litera…", "Point(3.00, 4.0…", "real arguments …"): a decoded-looking fragment with no label of what it is. Needless thinking, for no action.
F5 [defect] Lesson 375: after the title, a pill cloud of seven tags (level, time, five terms) pushes the first paragraph below the fold; pills look clickable but are plain text, so clickability is ambiguous.
F6 [claim] "How it is made" is a vague nav label; "About" would be plain.
F7 [claim] Heavy colour coding of tracks is a bonus, but every tile also carries number and name, so nothing relies on colour alone.

- Verdict: PASS (with defects)
- Requested change:
  F2: show the word on the 375 theme control, or one "Theme" button.
  F3: leave Search visible in the mobile header.
  F4: drop the truncated samples or let them wrap with a label such as "prints:".
  F5: render term pills as non-pill text or link them to /terms; trim the count.
  F6: rename to "About".
