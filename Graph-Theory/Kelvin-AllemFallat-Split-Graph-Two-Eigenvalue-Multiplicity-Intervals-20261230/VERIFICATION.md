# Verification

## Analytical verification
Two independent reviews passed:
- Normalization to symmetric involutions, decomposition into s two-dimensional reflections and a complementary involution; necessity of the exact cross-frame and endpoint leverage conditions.
- Uncovered pairs give orthogonal nonzero projected coordinate vectors. For each prescribed nonpure signature, a witness Grassmannian plane makes the corresponding entry nonzero. Analyticity and connectedness imply simultaneous avoidance of all uncovered zeros, while varying the independent-side diagonal parameters avoids all covered-edge affine hyperplanes. The proof treats zero-dimensional complements, pure signature, complete graphs, and the maximum independent split partition.
- The threshold specialization uses the exact source capacity theorem; its endpoint Gram construction is explicitly credited to earlier literature.

## Reproducible finite diagnostic
Run `python3 checker.py` using standard Python fractions (no external packages). The author diagnostic comprises four exact rational symmetric involutions on six vertices, with 144 exact entries of Q² checked against the identity, plus support and signature checks. Three are fully covered complete split graphs with positive multiplicities 2, 3, 4; the fourth has disjoint size-two independent neighborhoods and only multiplicity pair (3,3). These are illustrative diagnostics, not proof of the general theorem. An independent analytical review also directly checked the exact rational frames and complement constructions without counting a separate numerical replay.

## Sources and limitations
Primary source: [arXiv:2612.45569v1](https://arxiv.org/abs/2612.45569v1), December 28, 2026, especially Theorems 3.1 and 3.2. Earlier [Fallat–Mojallal](https://arxiv.org/abs/2110.10143) Theorem 4.1 gives the threshold orthogonal cross-block criterion and Gram endpoint. [Adm et al.](https://doi.org/10.1515/spma-2019-0022) study achievable multiplicity partitions/independence lower bounds; [Levene–Oblak–Šmigoc](https://arxiv.org/abs/2012.12694) treat related orthogonal symmetric and join constructions. Standard matrix involutions and Grassmannian genericity are not new. Targeted recent and older searches did not identify the exact arbitrary-split interval and leverage criterion; priority remains provisional.

The reviews constitute internal analytical verification, not external peer review. The theorem is restricted to two-eigenvalue real symmetric realizations of connected split graphs and gives no polynomial recognition claim for arbitrary frame patterns.
