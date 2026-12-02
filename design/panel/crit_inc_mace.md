# Critic: Inclusion (Mace), R1

- Anchor used: The Principles of Universal Design (Mace et al.), Principle 4 (Perceptible Information) and Principle 7 (Size and Space for Approach and Use). Information must reach every user in every mode, and every control must be operable at a comfortable size.

- Observed: Served site/ and pressed Tab at 1280 and 375, in Night, Daylight and Blueprint. Focus is a 3px solid outline in the accent colour (#4FB4F2 Night, #0066B4 Day, #7DD3FF Blueprint) with 3px offset. It is visible on every stop, against grounds #0E1117, #F5F5F5 and #062B4F. Targets measured: header buttons 44x44, CTAs 48 high, tiles 216x156 and larger, no target under 24px in the 1280 pass. Track hue always travels with number and name, so colour is never alone. Rules exist for prefers-reduced-motion and forced-colors; with forced colours emulated, the outline stayed solid 3px. A skip link exists.
  At 375 the theme buttons show only a colour dot: `.themes button span{display:none}` removes the label text, and the buttons carry no aria-label.

- Findings:
F1 [defect] At phone width the three theme buttons have no accessible name (accessibility tree: `button [pressed]`, `button`, `button`). The span is display:none and the dot is aria-hidden. The three themes are told apart by dot colour alone, and a screen-reader user hears nothing. This breaks "colour plus a second channel".
F2 [defect] At 375 the pressed state differs from the others only by accent fill. aria-pressed is set, but sighted users get no shape or text cue for the selected theme.
F3 [claim] The evidence says every hue has >= 4.56:1 contrast; I did not re-derive it, but the focus ring colours I measured clear 3:1 on their grounds. Accepted.
F4 [premise] I tested the landing page only, not lessons, search, or the code-copy button, and did not test the mobile menu focus order.

- Verdict: OBJECT

- Requested change:
F1: give each theme button an aria-label ("Daylight theme", etc.), or make the span visually hidden rather than display:none.
F2: add a second marker for the pressed theme at narrow width, such as a check mark, a heavier ring or an underline.
F3, F4: none.
