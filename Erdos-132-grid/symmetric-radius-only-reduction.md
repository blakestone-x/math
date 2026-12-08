# Symmetric four-point gaps: a radius-only finite reduction

**Conditional reduction of the remaining cases (computer-assisted).** Suppose a planar set with at least 17 points, at most eight distances, and no five collinear points contains four symmetric collinear anchors. Put \(t=b/a\) for its gap ratio, and let \(E\) be the [explicit 941-root affine guard set](symmetric-affine-exception-index.json), including the known knots 1 and 2. If \(t\notin E\), then at least one of the realized radius tuples is **not** generically compatible with its full-rank affine palette. In particular \(t\) must vanish on a nonzero \(5\times5\) augmented radius determinant of degree at most five and coefficient \(\ell_1\)-norm at most 614,400.

The difference between this and geometric feasibility is essential. The additional determinant roots are a finite superset of candidates, not realizable ratios. This result does not close the cubic, quadratic, or rational strata. It removes the need to generate any additional geometric guard roots when searching for them. The prior global [degree-three theorem](symmetric-four-degree3.md) is still used: only real roots of degree at most three can be admissible.

## Uniform full-rank generic setup outside the affine set

By the [affine projection](symmetric-affine-projection-degree24.md), a hypothetical \(t\notin E\) has a full-rank realized palette. The [independent-sum argument](symmetric-sum-row-degree12.md) also gives at least two independent variable sum rows at these ratios, even for rational or quadratic \(t\). Indeed, when two realized sum rows have proportional variable parts, their affine equations must be generically compatible, since otherwise their realized pair would put \(t\) in the pair projection. Thus the relation between their known parts holds identically, not merely at the chosen ratio. This is exactly the hypothesis needed for the adjusted-row injectivity and parity argument; it does not now rely on the degree being greater than two. The low-color exceptions used by that argument are already in \(E\).

Suppose initially all realized profiles hold identically along the obtained rational-function palette. The certified specialized affine traversal then finds this as one of its generic full-rank critical palettes, and at least two sum rows are independent. A Cramer denominator has no zero at this \(t\), because \(t\) avoids the variable-rank guard set \(E\).

## Rejecting the generic geometry

Run the decisive-nonedge projection of the [degree-six proof](symmetric-four-degree6.md), allowing all ranks of at least two independent sum rows and all nonconstant edge-vs-color guards. The two real tail intervals give the same exact sign tests for admissible palette orders and possible squared heights. Restore both signs and every reflection label in the finite field. Every decisive nonedge that becomes an edge in an actual real configuration requires a nonzero guarded polynomial to vanish, as in the [quartic fiber proof](symmetric-four-degree3.md). This implication does not assume that modular specialization preserves signs, positivity or distinct vertex coordinates.

Factor those guards and keep every irreducible factor of degree at most three having a root on the relevant bounded side of 1. Keep each factor with its originating palette and test every real root. Roots 1 and 2 are omitted here because they are already in \(E\) and their fibers are separately classified. In every other root fiber, use exact rational polynomial arithmetic and interval isolation to decide strict palette ordering, positive heights and the signed pair-square conditions, as in the quartic fiber checker. For a rational root the isolation interval consists of that rational value, so the same sign test is exact by direct substitution.

| Side | Distinct retained guard factors | Palette-root pairs tested | Rejected by order | Too few positive-height slots | No 13-clique |
|---|---:|---:|---:|---:|---:|
| \(t>1\) | 189 | 2,199 | 1,424 | 20 | 755 |
| \(0<t<1\) | 108 | 1,235 | 771 | 28 | 436 |

No generic full-rank palette survives away from the separately handled 1 and 2. Counts are palette-root pairs, not numbers of admissible configurations.

## The finite residual-only set

Choose four independent variable rows of the actual profile system with at least two sum rows. If some realized radius equation fails identically on the corresponding rational-function palette, append that row and the augmented column. The resulting determinant is not identically zero and vanishes at the actual ratio. Each row has variable degree at most zero (sum) or one (difference), and selecting its augmented entry adds at most two to that row's degree. There are at most three difference rows among the five, giving degree at most five.

A sum-row variable coefficient has polynomial norm at most 2 and a difference-row one at most 4. The latter follows from the signed slot multipliers \(t,-(t+2),t+2,-t\): the largest possible combination from repeated labels has norm 4. The augmented entries have norm at most 40 and 72 respectively. Since there are at least two sum rows, the norm of each determinant term is at most
\[
\max\{40\cdot2\cdot4^3,\;72\cdot2^2\cdot4^2\}=5120.
\]
The determinant expansion has at most \(5!\) terms, giving 614,400.

Thus a concrete finite fiber procedure is to take \(E\), add the allowed-degree factors of these five-row determinants (only raw profile rows with order-compatible labels and at least two sum rows are needed), keep their positive real roots in the allowed intervals, and then test the actual geometry at those ratios. The extra determinant roots are not individually enumerated here. For an arbitrary rational ratio \(t=b/a\) in lowest terms, the reduction bounds both \(a,b\) by 614,400: outside \(E\) use the rational-root theorem after removing powers of \(t\); in \(E\) the explicit positive rational factors have coefficients at most 14. In a set with any five-point line, the previous integer-square spectrum makes every rational \(t\) a quotient of square roots of integers at most 16, which also satisfies that bound. This is only a bound, not a claim that all those rational pairs are candidates from the radius equations, much less feasible sets.

**Replay:** Run `node verify_symmetric_low_degree_generic_projection.js | python verify_symmetric_low_degree_generic_fibers.py` with Node.js 18+ and Python/SymPy. It checks the explicit exact generic geometry counts above. The previous degree-three, affine and sum-row verifiers are unchanged.
