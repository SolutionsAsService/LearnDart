# Critic: Craft (Bringhurst), R1

- Anchor used: Bringhurst, The Elements of Typographic Style, on measure (66 characters is ideal, 45-75 satisfactory) and on setting text so the reader sees the words, not the setter. Also his rule that a figure or quotation is set whole, never clipped.
- Observed: lesson-1280.png: body column spans x 336-1072 (about 735px; `.prose` max-width 46rem, 1.0625rem, line-height 1.7); the line "The documentation describes mixins as a way of defining code that can be reused in" is 82 characters. Landing-1280.png: tile output lines truncated with ellipses ("adjacent litera…", "Point(3.00, 4.0…", "real arguments …"). lesson-375.png: body at roughly 40 characters, hierarchy clear. CSS in site/language/functions.html: no `text-wrap`, `hyphens`, `tabular-nums` or `font-variant`; fonts are Google Sans Display / Sans Code with system fallbacks. Landing hero (Display, tight leading, "running" in the accent blue) and the h1-lede-body ladder on the lesson page read in order.

- Findings:
- F1 [defect] Desktop lesson measure runs to ~82+ characters a line, past Bringhurst's 75 ceiling; leading 1.7 compensates but does not cure it.
- F2 [defect] Landing tiles clip the very program output the site exists to show ("Point(3.00, 4.0…"); the evidence says "one real line", yet the line is not whole.
- F3 [defect] No `text-wrap: pretty/balance`; rag and headline breaks are left to chance (hero breaks "Learn Dart by / running it." acceptably, but the narrow tile titles "Collections and / generics" and the 375px "The language tour" stack are accidental).
- F4 [claim] Output blocks and the lesson-count / stats figures (38, 125, 3; dart numerals in `pre.out`) use no tabular or lining figure control; columns of numbers may not align.
- F5 [premise] I read the screen as a page and cannot judge interaction or motion; Copy and theme controls are unexamined.

- Verdict: OBJECT

- Requested change:
- F1: cap `.prose` at about 36-38rem for 17px (or 66ch), keeping sidebar and code blocks wider.
- F2: show tile output whole (wrap to two lines, or choose lines that fit); never ellipsize program output.
- F3: add `text-wrap: pretty` to prose and `balance` to headings and tile titles.
- F4: set `font-variant-numeric: tabular-nums` on stats and output.
- F5: none.
