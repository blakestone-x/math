# Verification

Two independent analytic reviews (root and pure) passed the exact contour-prefix and full-game distribution proof. Checks covered:
- Classical first-child ternary slot allocation and conditional independent uniform within-group growth.
- Exact root entry/exit offsets, original traversal order vs insertion labels, and the (0,1,0) depth shifts.
- Conditional residual shape independence under adaptive boundary selection, all fixed-level limiting group sizes, and the one-sided whole-height bound on the remaining partial contour.
- Strict uniform contraction estimate E max(P1,e^(2c) P2,P3)<1, continuity at both fraction endpoints, locally uniform product convergence.
- Exact renewal last-return conditioning, independent next full size given the last return, regular variation/Pareto independence, and conditional partial length for odd/even decks.
- Continuous final profile and uniformity over lattice thresholds via monotone coupling.

Finite diagnostic authored alongside proof, independent implementation of the contour definition and group decomposition, ran exactly:
146599 PORTs through n=8;
2466821 prefix maxima;
146599 exact contour recompositions;
84 allocation histogram cells;
0 mismatches.
Run node checker.js and compare checker.out. No proof-assistant certification claim. The finite diagnostics are not the proof of asymptotic limits.

Mandatory prior directly checked: Janson arXiv:0803.1129v1 contour code; Janson–Kuba–Panholzer arXiv:0805.4084 §4 Thm6/Remark10, DOI10.1016/j.jcta.2009.11.006; Gnedin arXiv:2612.48148v1 renewal/last-return law; Pitman 1997 Lem7/Prop8 finite Sibuya bridge size partition and Pitman–Yor PD law. Original Gnedin–Kerov 2002 article full text unavailable. Recent and older accessible searches did not locate this exact partial-contour or full-game distribution, priority provisional. No claim for non-unit fitness contour, external refereeing or a nonperiodic centered law.
