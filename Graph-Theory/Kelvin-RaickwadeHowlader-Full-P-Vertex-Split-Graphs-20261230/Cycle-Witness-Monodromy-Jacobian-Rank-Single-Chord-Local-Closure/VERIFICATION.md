# Verification

Two independent analytical reviews passed the complete monodromy/witness classification, exact ranks (including the even zero-diagonal branch), active/passive cut rank additivity, odd-order unicyclic parity argument, and the exact all-witness single-chord closure theorem. The checks included:

- recurrence monodromy determinant and scalar/alternating-line dichotomy, Green-column signs and Wronskian parametrization;
- binary-quadratic derivative image and its exact rank, weighted cyclic-shift formula for the even bipartite squared inverse;
- triangular derivative under Schur coordinates and articulation rank additivity;
- smooth embedded cycle witness locus of codimension three, local equality with three selected constraints, two projective endpoint cases, and residual factor proving actual local isolation;
- explicit zero-diagonal odd-arc elimination, nonzero endpoint cofactor, exact Schur correction sign and cross-parity diagonal preservation.

Executed exact rational diagnostics (not proof substitutes):
1. Author BigInt rational checker: 12 odd fixtures n=3–11, 256 chord derivative tests versus zero odd-arc interior diagonal, eight even fixtures n=4–10 covering full and degenerate ranks. Raw output additionally reports 32 ear-rank tests for a separate unpooled extension; these are diagnostics only and no multiple-chord theorem is claimed in this paper.
2. Independent rational C5 checker: 40 nonzero small chord perturbations of the explicit positive case, 200 principal cofactors, all exact.

The raw standalone scripts are `author-rational-checker.js` and `independent-rational-checker.js`; the author output is `author-rational-checker-output.json`. The independent review reports the actual executed 40/200 counts. No proof-assistant formalization or external referee acceptance is claimed.

Sources: Andelić–da Fonseca–Mamede 2011 Theorem 4.2 (cycle existence), Howlader–Raickwade–Sivakumar 2025 (unicyclic), Raickwade arXiv:2612.24884v2 Theorem 4.9 (global unicyclic single-edge preservation). Prior articulation companion and classical transfer/implicit-function mechanisms credited. Targeted prior searches did not identify the exact witness-level classification here; no absolute priority assertion.

Publisher independently compiled the manuscript twice and inspected all pages; this is typesetting verification, not formal mathematical proof.

Publisher additionally replayed `independent-rank-checker.js`: 14 antiperiodic and 16 even weighted fixtures; exact ranks as predicted, 3,763 product entries. Author and independent C5 checker replays also passed. Optional ear fixture output is finite diagnostic only, no multi-chord theorem in this manuscript. Repeated overlapping counts not added.
