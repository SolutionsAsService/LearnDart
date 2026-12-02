Critic: Provocateur (Shklovsky), R2

- Anchor used: Shklovsky, Art as Technique: art exists to make the stone stony; automatized perception "devours work, clothes, furniture". Device here: a program whose printed order (1 main starts, 2 main ends, 3 a microtask...) defies its written order.
- Observed: landing-1280.png: the hero figure is one program with its output, headed "Written in this order, it runs in another."; the numbered output lines 1-6 against the source's print order do the estranging. At 375 (landing-375.png) the figure is absent: the CSS has `.demo,.prov{display:none}` by default and shows `.demo` only from min-width 640px. Below the figure sit nine track tiles (number, name, "4 lessons"), a habitual card row. The lesson (lesson-1280.png) is a standard header, pills, sidebar and prose column.
- Findings:
F1 [defect] The strangest device is buried on a phone: at 375 the estranging demo is not rendered, so the first screen is a headline and a tile grid.
F2 [claim] "Written in this order, it runs in another" does defeat automatic perception on wide screens, but the reader must discover the discrepancy; the source and output are not tied by marks (no arrows or numbers on source lines).
F3 [defect] The nine-tile strip (number, name, count) on both widths is the habitual SaaS card row, and on the phone it is the whole hero.
F4 [premise] The lesson page is deliberately plain; I accept that, but nothing there carries the landing's device (the event-loop demo is not echoed in the layout).
- Verdict: OBJECT
- Requested change: F1 render the demo on phones (stacked code over output, which the CSS already has for narrow widths). F2 mark each print line in the source with its output number. F3 demote the tile strip below the demo or fold it into a plain list. F4 none.
