# Critic: Provocateur (Debord), R2

- Anchor used: Debord, The Society of the Spectacle: the spectacle is an image that stands in for a lived relation, and what it announces is more than the thing does. Test applied: is each claim one the site can back, or an image of one?
- Observed: site/index.html, site/about.html, shots landing-375.png and lesson-375.png. Fact basis is evidence-R2.md and the artifact.
  - On a 375 px phone the landing shows the headline "Learn Dart by running it" (with "running" highlighted), two buttons and nine tiles. The hero program and output, the lede, and the AI-drafting note are all display:none below 640/900 px (.demo, .prov, .hero .lede). The footer has no AI note.
  - Nothing on the site runs code; the evidence says there is no playground.

Findings
- F1 [defect] On phone, the landing's headline promise ("running it") appears with the proof and the AI-drafting disclosure removed. The image stays and the admission goes. The footer repeats "cited on every lesson" without it.
- F2 [claim] "Learn Dart by running it" is the visitor's act, but the highlighted verb and the hero's "$ dart run ... exit 0" panel look like a live run. On the landing, the recorded nature is not stated as it is in lessons.
- F3 [claim] About: "A statement the author could not back ... is left out or marked as unverified" cannot be shown by the site. The same page says prose numbers are not machine-checked and nobody read line by line.
- F4 [claim] About says lessons were checked "by running every example and the analyzer". Evidence shows only examples exit 0 (check.mjs); no analyzer pass is evidenced. Also, "a design review of the site" is not evidence about lesson accuracy.
- F5 [claim] Reading times ("8 min", "about 17 min") are precise numbers with no stated method. Landing and track lists drop "about".
- F6 [premise] Footer "Facts come from dart.dev and api.dart.dev" is narrower than About's list (spec, pub.dev, repos). The two pages disagree about the sources.

Verdict: OBJECT

Requested change
- F1: show the AI-drafting note on phone (footer line or a visible line under the CTAs). Show the hero's "recorded output" label wherever it appears.
- F2: caption the hero panel "recorded output", not a run; avoid implying a live run.
- F3: reword to what is true, or state the check method.
- F4: say what was run, or cite the analyzer record.
- F5: say how times are estimated, and use "about" everywhere.
- F6: make the two source statements the same.
