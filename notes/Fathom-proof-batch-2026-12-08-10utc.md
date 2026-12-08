# Math proof batch for review · 2026-12-08, 10 UTC

| Track | Verified progress | Scope |
| --- | --- | --- |
| Erdős–Pach #132 | The [finite algebraic reduction](../Erdos-132-grid/symmetric-four-finite-algebraic.md) rules out **all transcendental** symmetric four-anchor gap ratios, and gives a degree-48 integer-polynomial bound with explicit coefficient norm. [Two real gap-ratio intervals](../Erdos-132-grid/symmetric-four-real-tails.md) are ruled out for symmetric four-anchor lines in sets of at least 17 points and at most eight distances. For gaps proportional to $1:t:1$, any such set requires $1/43<t<14$. | The exclusion is over arbitrary real $t$, including both excluded endpoints, not a sampling result. Four [punctured neighborhoods](../Erdos-132-grid/symmetric-four-punctured-neighborhoods.md) around $t=1$ and $t=2$ also fail; the realized $1:2:1$ gap ratio is isolated. The finite set of exceptional roots is not classified, and the full 17-point problem remains open. The exact modular verifier was independently replayed on all 140 palette placements, with zero survivors. |
| A202062 | [The actual counting boundary holds on both formal kernel roots](../201-avoiding-ascent-sequences/formal-kernel-roots.md). The proof uses arbitrary formal substitution in the counting kernel, checked Hensel lifting and denominator-free cancellation. The [invariant constancy criterion](../201-avoiding-ascent-sequences/InvariantPeeling.lean) is proved for ordinary series with rational polynomial coefficients. Abstract critical-point selection lemmas are also verified. An [independent exact-algebra certificate](../201-avoiding-ascent-sequences/exact-kernel-invariant.md) proves the rational kernel invariance and the critical-value cubic and gives a conditional formal replacement for the analytic Rouché step. | Standard Lean 4.24 replay. Instantiating those critical-point lemmas and selecting the counting branch of the scalar recurrence are still open in Lean. |

The [previous batch](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/notes/Fathom-proof-batch-2026-12-08-09utc.md) includes exact greedy row 29, a circular counterexample valid at arbitrarily large sizes, the all-size two-run optimum, and the earlier six independent research tracks. These are results for review, not claims of independent refereeing or priority.

## Sharpened projections and direct normalization

The [degree-24 projection](../Erdos-132-grid/symmetric-affine-projection-degree24.md) isolates the nonfinite palette branch to an [explicit 941-root affine set](../Erdos-132-grid/symmetric-affine-exception-index.json). The [degree-12 addendum](../Erdos-132-grid/symmetric-sum-row-degree12.md) further bounds every admissible symmetric gap ratio using two independent constant-coefficient sum rows. The 941 roots are **not** the full geometric candidate set; remaining full-rank distance factors have not been listed.

The [formal pole ingredients](../201-avoiding-ascent-sequences/formal-pole-normalization.md) and [direct pole reduction](../201-avoiding-ascent-sequences/direct-pole-reduction.md) use exact boundary counting identities and remove every catalytic denominator algebraically, without a local root swap in the direct proof. Lean checks the actual boundary Taylor jets and the normalized factorizations; the final connection to the scalar branch is still open.

The [normalized-invariant theorem](../201-avoiding-ascent-sequences/normalized-invariant.md) now proves in Lean that the actual counting expression, after normalization, is constant in the catalytic variable. It also proves the complete denominator-cleared quadratic identity. The remaining Lean gap is the concrete critical-value selection and its link to the scalar recurrence, not the constancy of the counting invariant.

The [decisive-nonedge projection](../Erdos-132-grid/symmetric-four-degree6.md) excludes every admissible ratio of degree seven or higher. [Exact factorization of the remaining sextic guards](../Erdos-132-grid/symmetric-four-degree5.md) sharpens this to **algebraic degree at most five**. Both replays passed independently; the degree-five and lower candidate ratios have not been classified.

## Degree-four Erdős reduction

The [degree-four result](../Erdos-132-grid/symmetric-four-degree4.md) excludes quintic symmetric gap ratios. The [exceptional-radius certificates](../Erdos-132-grid/symmetric-quintic-radius-projection.md) retained 42 quintics; the generic decisive-nonedge check retained 201 other guards of degree at least five. Both independently rerun exact pipelines returned only factors of degree at most three. The remaining degree-at-most-four ratios are not classified, and this does not settle Erdős–Pach #132.

The [formal length-square substitution](../201-avoiding-ascent-sequences/LengthSquare.lean) now proves \(z\mapsto r^2\) commutes with polynomial-series evaluation at formal catalytic arguments, explicitly stretching the counting length indices. Independently replayed in Lean 4.24. Specializing the resulting identity to the concrete critical series and selecting its values remain separate steps.

[The actual near-critical identity](../201-avoiding-ascent-sequences/NearCritical.lean) now specializes the counting quadratic to \(z=r^2,x=1+rh\), proves the leading orders of the numerator and denominator, and identifies the scaled quantities with the original counting functions. Independently compiled with Lean 4.24. Division at critical units, value selection, and the final recurrence transfer remain to be proved in Lean.

The [polynomial-series jets](../201-avoiding-ascent-sequences/PolynomialJets.lean) give representation-independent formal derivatives and derive the differentiated quadratic relationship directly from a square identity. Independently compiled in Lean 4.24; the concrete critical branch is still under verification.

[The two concrete critical branches](../201-avoiding-ascent-sequences/CriticalRoots.lean) now exist uniquely in Lean, one with constant +1 and the other with constant −1, by applying the polynomial-family Hensel theorem to the actual derivative numerator. This establishes the branches, not yet their selected values or the scalar recurrence transfer. The source and supporting lemmas replayed under Lean 4.24.

The [actual selected small critical values](../201-avoiding-ascent-sequences/CriticalRoots.lean) now satisfy the differentiated counting square in Lean, have leading terms −8 and +8 after normalization, and sum to zero exactly. This completes concrete local value selection. The critical-value cubic, exceptional-value selection and algebraic transfer to the scalar recurrence remain to be formalized.

[The exact scalar transform](../201-avoiding-ascent-sequences/ExceptionalScalar.lean) is now proved in Lean from the cleared critical-value sum, the exceptional torsion and value certificate, and the original counting coefficients. This verifies the remaining rational algebra conditional on that sum. Proving the actual three values are roots of the common cubic remains separate.

## Degree-three bound and the first cubic radius reductions

- [The independently replayed degree-three bound](../Erdos-132-grid/symmetric-four-degree3.md) excludes quartic symmetric gap ratios. In addition to the two-sum and seven-color checks, the exact three-sum scan examined 4,290,617 candidate spaces with no quartic guard, and exact geometry rejected all 943 generic quartic fibers. No classification of the remaining ratios is claimed.
- [Cubic radius projections](../Erdos-132-grid/symmetric-cubic-radius-projections.md) give an explicit necessary candidate index for two scoped branches. Outside the four low-color exceptions, the nonfinite branch has one candidate, while the full-rank, two-sum exceptional-radius branch has 32 retained candidates. The independently replayed list is not evidence of geometric feasibility.
- [Fixed-coordinate (1:2:1) counts](../Erdos-132-grid/symmetric-ratio-two-counts.md): 133, 17, and 1 at sizes 17, 18, and 19.

[The common critical-value cubic coordinate certificate](../201-avoiding-ascent-sequences/CriticalCubic.lean) now passes independent Lean 4.24 kernel checking. It uses a proved-sound bivariate normalizer and `decide`, rather than a trusted external algebra result. The certificate implies a cubic root when the derivative numerator or torsion factor vanishes and the denominator is nonzero. Specializing to all three actual values and transferring the recurrence end to end remain to prove.

[The radius-only finite reduction](../Erdos-132-grid/symmetric-radius-only-reduction.md) independently rejected all 3,434 generic low-degree palette-root fibers away from the known knots. For no-five configurations outside the 941 affine exceptions, remaining candidates must come from nonidentical affine radius determinants of degree at most five and coefficient norm at most 614,400. This is a necessary finite search reduction, not a classification of feasible ratios.

[The five isolated cubic fibers](../Erdos-132-grid/symmetric-five-exceptional-cubic-fibers.md) all fail exact modular overcount. This rules out all nonfinite cubic palettes and all four low-color cubic exceptions. The complete remaining full-rank cubic stratum is not resolved.

## Remaining full-rank cubic branches

- [Two independent sums](../Erdos-132-grid/symmetric-cubic-two-sum-fibers.md): exact real geometry rejects every one of the 1,230 originating palette-root fibers, closing this cubic branch.
- [Three independent sums](../Erdos-132-grid/symmetric-cubic-three-sum-projection.md): the corrected radius-only enumeration gives 44 necessary roots before exclusions, at most 39 after the independently rejected isolated roots. This is not a geometry feasibility claim. Both pipelines replayed independently. Four sums and the remaining three-sum geometry are outside these results.

## Symmetric four-anchor gap ratios have degree at most two

[The complete cubic exclusion](../Erdos-132-grid/symmetric-four-degree2.md) shows that a symmetric gap ratio in a planar set of at least 17 points and at most eight distances is rational or quadratic. The two last branches now reject all 7,770 three-sum and 2,559 four-sum exact root-and-origin fibers. No classification of the remaining rational or quadratic ratios is claimed, and arbitrary nonsymmetric anchors are outside the theorem.

[Explicit coefficient bounds](../Erdos-132-grid/symmetric-four-coefficient-height.md) bound numerator and denominator of every remaining rational ratio by 1,250 and primitive quadratic endpoint coefficients by 1,808 (middle coefficient by 3,616). These bounds are proved by incidence expansion and verified arithmetic; they do not identify realizable ratios.

[Sharper rational and quadratic height bounds](../Erdos-132-grid/symmetric-four-sum-rank-loss.md) supersede the preceding numerical bounds. Every primitive minimal polynomial has constant and linear coefficients bounded by 390 in absolute value, and quadratic coefficient at most 97. The low-degree rank-preserving branches reject all 115,169 exact root-and-origin tests. Outside the explicit affine exceptional set, any no-five-collinear configuration must have a higher full adjusted sum rank than variable-color sum rank. Neither the surviving rank-loss geometry nor the unrestricted problem is settled.

[The rational affine exceptions](../Erdos-132-grid/erdos132-rational-E-review.md) reduce to the known ratios 1 and 2. All seven previously untested rational members of the affine index fail the exact affine-flat replay. Rational ratios outside the index are a separate problem.

## The symmetric four-collinear case is complete

[The complete exact classification](../Erdos-132-grid/symmetric-four-complete.md) proves that the only gap ratios in this case are **1:1:1 and 1:2:1**. The previously open quadratic affine exceptions and all 25 surviving nonlifting-circuit candidates fail sign-exact planar geometry. At size 17, the two realized ratios give four rare distances. Thus no 17-point counterexample to Erdős–Pach #132 contains a symmetric collinear quadruple. Nonsymmetric quadruples and sets with no four collinear are outside this result.
