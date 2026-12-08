# Cubic radius guards with three independent sum rows

**Necessary-candidate reduction.** Outside the four cubic low-color exceptions, suppose a cubic gap ratio \(t=b/a\) in a no-five-collinear 17-point eight-distance set has a full-rank palette, exactly three independent sum rows, and a nongeneric realized radius equation. Then \(t\) is among the 44 roots of the [explicit cubic three-sum index](symmetric-cubic-three-sum-index.json): 28 above 1 and 16 below.

These are radius guards only. No ratio is asserted geometrically feasible. The [two-sum cubic projection](symmetric-cubic-radius-projections.md) gives 32 necessary roots, all contained in the 44-root index. The full-rank **four**-sum nongeneric branch is not covered by this note. Five ratios on this list have independently been ruled out by the [isolated cubic fiber checks](symmetric-five-exceptional-cubic-fibers.md), leaving at most 39 for the geometry check.

## Proof

At a cubic ratio the known-color part of every linear dependency among the variable sum rows has degree at most two. Thus the full adjusted sum rows have the same rank as the variable projections, by the injectivity argument of the [independent-sum lemma](symmetric-sum-row-degree12.md). Use the three-dimensional adjusted-sum-space enumeration of the [quartic-stratum proof](symmetric-four-degree3.md), with the same exact finite-field rank bounds, strict-order obstructions and overcount of centered and noncentral profile types. The 14 low-color exceptional ratios are excluded from this setup; only four of those have degree three.

Fix three independent sums of a retained space. The palette lies on an affine line with parameter \(z\), a constant Cramer denominator, fixed polynomial numerators of degree at most two, and constant variable-direction coefficients. Each eligible profile difference row is \(A_i(t)z+B_i(t)=0\) with \(\deg A_i\le1,\deg B_i\le3\). At the actual ratio at least one \(A_i\) is nonzero, because the palette has rank four. Use that profile as the base. If another profile's \(A_j\) is identically zero, its equation is simply \(B_j(t)=0\); equivalently its residual against the base is \(A_i B_j\). Otherwise the residual is \(A_iB_j-A_jB_i\). The latter has degree at most four. An identically zero residual is always compatible. Every nonzero residual of a realized profile must be divisible by the same irreducible cubic minimal polynomial.

Tally support with a pairwise coprime partition of the nonzero residuals' square-free factors, splitting existing factors by each gcd and adding profile weights on the overlap. Discard factors of degree below three and factors supported at \(t=0,1,-1,-2\); they cannot vanish at a cubic ratio. Keep a factor only when its profile support together with the generic profiles can reach 13, with centered points capped at four. Exact coefficient-sign tests further discard impossible palette order and factors without real roots in the tested side intervals. The surviving candidate factors are not used as evidence of a realizable arrangement.

| Range | Tested adjusted-sum spaces | Necessary primitive factors | Cubic roots in range |
|---|---:|---:|---:|
| \(t>1\) | 1,998,828 | 28 | 28 |
| \(0<t<1\) | 2,291,789 | 16 | 16 |

All retained factors are irreducible cubics with one root on the indicated side; this is checked by exact factorization and real root counting.

**Replay:** `node verify_symmetric_cubic_three_sum_projection.js | python factor_symmetric_cubic_three_sum_guards.py`. The exact public index is separate from the geometry. Earlier proofs and verifiers are unchanged.
