# Math proof batch for review · 2026-12-08, 14 UTC

## Erdős–Pach: every repeated-distance four-point line is settled

[The exact five-length classification](../Erdos-132-grid/four-five-line-geometry.md) rejects all 214 remaining fibers. Combined with the symmetric proof and the known nonsymmetric four-length case, any 17-point counterexample with four points on a line must have all six pairwise distances among those four distinct. The six-length case has a finite algebraic reduction, not a complete exclusion.

[Prior batch](https://github.com/blakestone-x/math/blob/731172aa34602cd2b1bdffbd0dd1bbe61cc64e0b/notes/Fathom-proof-batch-2026-12-08-13utc.md): the full symmetric Erdős–Pach case, Wiesner's exact binary valuation at the original exponents, and Krizek's effective finite reduction.

[Arbitrary odd exponent differences and the exact tied valuation](../Franel-dyadic-transfer/exponent-isometry.md): on a binary dyadic row, the 2-adic order of the difference of the power sums for two odd exponents is exactly 3q−3 plus the 2-adic order of the exponent difference. At the potentially cancelling order this gives a unique 2-adic root and an exact digit-lifting formula for every odd multiplier, not just the original exponent family. Lean checks the finite bases; the infinite isometry is proved in the manuscript.

[Generic six distinct collinear lengths](../Erdos-132-grid/generic-six-line-distances.md): if four collinear anchors have six distinct lengths, any extension to seven total points with at most eight distances must lie on an explicit bounded algebraic locus in the two normalized gap parameters. Off that locus there are at most two additional points anywhere in the plane. Modular and rational exact certificates independently replayed. The exceptional locus remains open.

[Three-term progression with a fourth point, bounded rational ratios](../Erdos-132-grid/ap3-four-small-ratios.md): for reduced numerator and denominator at most 12 in the two stated normalizations, only the known four-anchor patterns 0,1,2,3 and 0,1,2,4 remain. All 133 other cases fail already at the anchor radii. This does not cover unbounded rational or arbitrary real ratios.

[Algebraic degree at most three for exactly five collinear lengths](../Erdos-132-grid/asymmetric-five-color-degree3.md): every four-anchor configuration with exactly five line lengths lies in one of two one-parameter families. The generic and quartic exact replays reject all states capable of holding seven independent anchor-radius tuples outside degree at most three. This applies to arbitrary real gap ratios, not just the preceding bounded rational check. The remaining cubic, quadratic and rational exceptional fibers are not classified.

## Sharper nonsymmetric reductions

- [Exactly five line lengths](../Erdos-132-grid/asymmetric-five-color-degree2.md): all admissible gap parameters are rational or quadratic. Exact checks of both ranks of the constant progression equations, including the no-pinning case, exclude every cubic ratio. The remaining low-degree fibers are not yet classified.
- [Exactly six line lengths](../Erdos-132-grid/six-line-finite-locus.md): for 17 or more points with at most eight distances, the normalized pair of gaps lies in a **finite** algebraic set, and its joint degree is at most 25. The quotient checks eliminate every generic event curve, leaving isolated intersections of raw guard factors. Those isolated pairs are not yet enumerated or excluded.

## Complete exponent subfamilies and new Lean coverage

- [Krizek's low-exponent subfamilies](../A245212/low-exponents.md): no solution of the second divisor identity is of the form \(2^ap^bq^c\) with distinct odd primes \(p<q\) when \(b\le4\) or \(c\le5\). Analytic cutoffs plus exact filters prove the exhaustive exclusion. The remaining oriented patterns are still open.
- [Uniform Lean proof for four dyadic rows](../Franel-dyadic-transfer/uniform-small-rows.md): every pair of unequal positive odd exponents at \(q=2,3,4,5\) now has the exact valuation theorem in Lean, not just numerical residue certificates. The all-row proof remains mathematical for \(q\ge6\).
- [Hamiltonian 23-vertex unit graphs](../Line-graph-signature/rank-sixteen-hamiltonian-23.md): a weighted cycle check proves the rank-16 upper bound on the girth-at-least-five Hamiltonian subclass at ordinary order 16, complementing the order-18 result. This does not establish the unrestricted maximum.

[Four-port square reductions](../Line-graph-signature/rank-sixteen-square-ports.md) settle 246 of 255 local subdivision masks in the remaining rank-16 seed class. The nine failures are limitations of this transfer, not counterexamples.

[A ternary translation theorem at even shifts](../Shallit-Hankel/even-shift-translate.md) isolates a precise Pagoda-kernel obstruction for the three-symbol precursor. [Independent recoding checks](../Shallit-Hankel/recoding-obstructions.md) exclude all pair merges of the published four-letter candidate and all but 42 recodings of the eight-letter word into at most three letters. The smaller-alphabet existence question remains open.
