# Four points suffice for three colors in max-norm Ramsey theory

**Result:** For every metric space M of at least four distinct points, the plane with the maximum norm can be colored with three colors so that no isometric copy of M is monochromatic. This answers the larger-configuration question in §5 of [Natalchenko and Sagdeev, arXiv:2302.09972v2](https://arxiv.org/html/2302.09972v2), European Journal of Combinatorics 120 (2024), 103977. It is separate from the recent degenerate-triangle classification [Sagdeev, arXiv:2612.41061v1](https://arxiv.org/abs/2612.41061).

**Meaning:** Some three-point configurations require four colors in the max-norm plane. Adding just one more point always lowers the upper bound to three. This is for isometric copies, not only translations or rigid congruences, and arbitrary real distances, not merely integer configurations.

**Method:** When a four-point metric has a nondegenerate triangle, the published triangle classification gives the result. Otherwise a diameter direction forces a coordinate projection equal to a four-point real set or a three-term arithmetic progression. A reflection-compatible polychromatic three-coloring of the real line then yields the desired plane coloring. The integer translation-only theorem and its large cyclic construction are due to Axenovich et al. (Integers 19 (2019), A18; arXiv:1704.00042v2); the strengthened proof handles the shifted cyclic seam explicitly and exact finite reflected coverage. A finitely generated additive subgroup lift handles arbitrary real coordinates.

**Verification:** The deterministic C++17 checker enumerates all 1,650,177 primitive normalized integer cases with diameter ≤288; no unverified cases remain. Fresh root replay independently reproduced the exact output and source hash. Two hard independent internal mathematical audits passed. The computation is finite and reproducible, not Lean-formalized. External peer review has not occurred. Exact indexed prior/source searches found no matching four-point answer, but the direct WRS registry was temporarily unavailable; priority remains provisional. The question of distinguishing two colors from three is not resolved.

## Reproduce
Compile the accompanying verify.cpp with g++ -std=c++17 -Wall -Wextra -O3 verify.cpp -o verify, then ./verify. Expected output:

Primitive normalized cases: 1650177
Stage 1: 1540766
Stage 2: 42869
Stage 3: 30431
Stage 4: 35323
Stage 5: 251
Stage 6: 536
Stage 7: 1
Unverified: 0

Stage 2 uses the rigorous large cyclic lemma; all other accepted finite cases have direct checks for both orientations on every residue. The final exceptional set {0,1,7,9} has period-15 word 000100111221222.

SHA256 of verify.cpp: e7281b3b463f478c08aca8fa7452f90cc5e7568223019aa80d42dcc36ec429cd
SHA256 of exact replay output: 90616989303149eb2a616bb4d5463481e814b5001a8325ab2146adc46c97b62f

Standalone manuscript and TeX source included. Full proof packet preserves the prior credit, cyclic lemma, and real lift.

**Lean supplement:** [Literal geometric reduction and odd-row seam construction](Lean/README.md) are kernel checked; the full 1.65M finite C++ verification and remaining source cases are not formalized.
