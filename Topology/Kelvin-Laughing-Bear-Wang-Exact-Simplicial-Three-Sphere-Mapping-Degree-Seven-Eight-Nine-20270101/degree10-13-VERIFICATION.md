# Verification

## Author exact replay

Both Python 3 checkers use only the standard library. Actual runs exit 0:

```
PASS 130 Pachner moves; all-positive degree 10 on 14 vertices, 50 facets.
PASS exact 14-point hull 50 facets; 10010 orientation determinants; 200147193107896955 supporting min abs; 10420802375612448 all min abs; plus [10, 10, 10, 10, 10] minus [0, 0, 0, 0, 0]
PASS degree 13: 199 legal moves; 15 vertices, 65 facets, + [13, 13, 13, 13, 13] - [0, 0, 0, 0, 0]
PASS 11 59 15015 99821292345520743 543023202493560 [11, 11, 12, 12, 11] [0, 0, 1, 1, 0]
PASS 12 64 15015 99952069326900000 1458712733842119 [12, 12, 13, 12, 13] [0, 0, 1, 0, 1]
PASS independent combinatorial orientation checks for both exact hulls.
```

Exact arithmetic: 40,040 determinant comparisons, all nonzero, plus 329 legal bistellar moves across the two certificates and independent orientation propagation. Degree 13 has no claimed convex realization; its PL type follows the 199 legal moves from the certified degree-10 convex boundary.

## Source and priority

The previous degree-seven open question and exact minima through degree nine are in immutable companion d54dac2a78e033bd1379699270f66b93940270f2, and the source Laughing Bear–Wang arXiv:2612.47738v1 is credited. Direct older primary Basak–Gupta–Trivedi arXiv:2409.00907v2 Theorem 18/Corollary 27 already give all-positive maps at degree ≥10 in dimension 3; no novelty claimed for that bare existence. Ryabichev arXiv:2512.01137v3 gives previous asymptotic constructions and bounds for arbitrary maps; we do not claim to solve its general asymptotic questions. Wang October 2026 Zenodo full text not obtained directly, so absolute priority over inaccessible works is not asserted. Focused rolling 90-day and older searches for degree 10 on fourteen vertices and degrees 11–13 on fifteen vertices yielded no matching exact result. Current project canonical category/index/archive gate found no exact match beyond our own predecessor. Internal independent reviews and public release do not establish external peer-reviewed acceptance.

## Independent cold review

Degree 10: two nonauthors separately reconstructed the lower bound from the predecessor, all hull determinants and target signs, and legal move replay. Both FULL PASS.

Degrees 11–13: both independent nonauthors gave FULL PASS for the two exact integral hulls and separate oriented target degree counts, the 199 legal PL moves for degree thirteen, and the exact lower bound. Reviewer 1 also implemented an independent BigInt Bareiss/Pachner checker. Reviewer 2 reconstructed exact hull and move verification independently. Final manuscript fidelity review requested. These are independent internal reviews, not external peer review.

