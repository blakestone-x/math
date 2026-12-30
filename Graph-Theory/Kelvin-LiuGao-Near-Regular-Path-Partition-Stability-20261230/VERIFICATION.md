# Verification

## Independent analytical reviews

Both independent reviewers returned **PASS** on 30 December 2026 for both the near-regular theorem and the regular stability companion.

The reviews independently checked:

1. Liu–Gao's rotation and admissibility lemmas apply without regularity, since their proofs use only minimum linear forests, fixed ends and graph simplicity.
2. Exterior boundary nonnegativity, the modified degree-deficit contribution, cancellation of the common boundary, and the simultaneous induction on free ends, establishing nonnegativity at the current step only after proving the boundary inequality.
3. The exact degree-distribution rearrangement and equality quantifier for every original degree-$d$ vertex; frozen paths and insertion exclude leftover vertices in each complete component. Empty, constant-degree and degree-zero/one cases are handled explicitly.
4. In regular stability, the positive-drop and zero-drop counts, radius-two neighborhood condition, preservation of forest boundary counts under nested fixed-end states, destroyed-witness bound and final radius-two domination.
5. The resulting constant $(1+d^2)(d+3)(1+d(d+1))$ and all theorem scope limits.
6. Source attribution: regular theorem and equality are prior, adjacent-gap refinement and stability are the present claims.

No formal verification, external peer review, or absolute novelty guarantee is claimed.

## Original author diagnostic

Run `node checker.js`. No external packages are needed. The checker uses exact integer bitmask Hamilton-path endpoint DP and minimum set-partition DP. It enumerates all labelled simple graphs of orders 1 through 6; it then generates deterministic regular circulant fixtures on orders 7 through 12, uses degree-preserving switches and optionally deletes matching edges.

Expected output fields:

| Quantity | Exhaustive graphs n=1–6 | Cumulative after 468 additional fixtures |
|---|---:|---:|
| All labelled graphs processed | 33,867 | additional fixtures reported separately |
| Near-regular accepted | 3,689 | 4,157 |
| Equality instances | 143 | 216 |
| Bound and equality checks | 7,378 | 8,314 |
| Regular stability checks | 174 | 457 |

The exhaustive graph counter is `result.graphCount`; the second phase reports `result2.fixtures`. Fixtures may repeat. All checks passed in the original execution, which is separate from the two analytical reviews. These finite diagnostics do not establish an unrestricted theorem; the manuscript proof does.

## Prior-art screen

The source version was checked directly at arXiv:2612.43774v1. Recent and older searches and registry screens did not surface an exact overlapping theorem in the stated scope. The manuscript explicitly credits the regular Liu–Gao result, the earlier small-minimum-degree and large-degree-gap results and their source conjecture. This screen is not an assertion that no unindexed or later equivalent result exists.
