# Monotone contractions of E8 roots with a labeled hub: dimensions 14–22

Take the 240 roots of (E_8), normalized to length one, and include their origin as a labeled hub. A **monotone contraction** is a realization in which no pairwise distance increases and every distance between distinct labels remains at least one. In particular, all original unit distances, including the hub contacts, are exact bars. A contraction is nontrivial if some distance strictly decreases.

The least affine dimension of a nontrivial contraction is now known to lie in **[14, 22]**:

| Bound | Result | Proof |
|---|---|---|
| At least 14 | Every nontrivial contraction changes at least six of the seven opposite diagonals of some 7-cross facet. Its paired directions then force at least fourteen dimensions. | [Lower-bound theorem](theorem.md) |
| At most 22 | An explicit family of arbitrarily small contractions uses an eight-dimensional E8 frame together with seven center directions and seven sign-parity directions. | [Upper-bound construction](upper-bound.md) |

The lower proof uses the exact monotone Gosset exclusion in [3480](https://github.com/blakestone-x/math/blob/67fbc41313c1aa6bdf9339479c3b2940c407eb8d/Square-Partitions/sharp-mixed-gosset-contraction-dimension-3480/theorem.md); its new E8 counting argument is analytic. The upper construction is analytic and independent of that exclusion.

Dimensions 14 through 21 remain undecided. These results do not assert the same lower bound for realizations that can increase some originally nonunit distances, and do not by themselves imply Gaussian perimeter minimality or a general profile comparison.

Proof SHA-256: lower `9807f6f0fdfb56df4fd3d64650ee5d319e5f0948fadcf1baa2adcd8d1bac28ed`; upper `2800739de8d186c25e5b76477ad79d57c685528f60efd033ce7d196fc76ff13b`.
