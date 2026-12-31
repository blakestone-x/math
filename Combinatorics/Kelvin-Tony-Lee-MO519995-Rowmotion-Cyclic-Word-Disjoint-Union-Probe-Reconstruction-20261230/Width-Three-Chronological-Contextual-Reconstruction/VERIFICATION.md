# Verification and prior audit

Two nonauthor analytical audits independently reconstructed the ordinary and double-hook minimal-complement recurrences and all shape-family comparisons, including the sole nontranspose ordinary pair with identical F and initial maximal-run length, all exceptional cross-family boundary clocks, and the final cross-family departure algebra. Both explicitly reviewed the improved O(n^3) adaptive probe with early tags 4j+1 and all later layers size1; exact disjoint bands, unique constant-term product orbit and exact vertex count verified. Width≤2 needs only first probe, so the second probe is connected for the nontrivial width-three case.

Actual integer diagnostics (do not add overlapping populations):
- Author V8 `checker.js`: 661,351 parameter tuples (171,598 ordinary and 489,753 double-hook), all literal recurrence initial run and first-departure formulas checked; 4,667 same-F+d pair comparisons include 4,657 transpose-equivalent pairs and 10 nontranspose collisions (1 ordinary, 0 double-hook, 9 cross), all separated.
- Independent cold `cold-checker.js`: 4,661,412 family representatives through N=350, 29,438 same-F+d pair comparisons (some transpose duplicates), 25 nontranspose collisions all separated; 17,876 state-by-state literal cell-ideal checks. This domain overlaps the author population.
- Independent cold `cold-symbolic.py`: 26 exact symbolic identities passed.
- Second fresh referee independently implemented literal cell-poset rowmotion and direct combination antichain enumeration (586 O/D instances with parameters≤10, 564 distinct keys, zero nontranspose collisions). Independently reconstructed all symbolic/algebra comparisons.

The general proof is symbolic and uniform, not empirical extrapolation. Direct source MO519995 lines33–42 original histogram question and width3 special subquestion, lines146–154 chronological/contextual comment, prior width-two and width-three candidate/Pell/gate work, previous all-poset contextual decoding credited. Exact canonical and prior searches found no same chronological width-three theorem. No external priority, acceptance, original unordered histogram resolution, or new Lean verification claimed.

Run the included raw checkers with Node.js and Python 3 (SymPy for symbolic checker). 

