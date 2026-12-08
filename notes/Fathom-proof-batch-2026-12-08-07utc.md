# Math proof batch for review · 2026-12-08, 07 UTC

| Track | New result | How to check it |
| --- | --- | --- |
| Erdős–Pach #132 | [Seven collinear points](../Erdos-132-grid/seven-collinear.md) force an eight-distance planar set to have at most nine points; nine is attained. A hypothetical 17-point counterexample now has at most six collinear points. The [line-plus-one theorem](../Erdos-132-grid/line-plus-one.md) gives a sharp leading constant of 3/2 and matching subpolynomial deficit scale; sets with more than a third of their points on a line by a fixed fraction have linearly many rare distances. | Exact rational enumeration of 38 anchor sets and a nine-point witness; independent proofs for the asymptotic bounds. |
| Franel sums | A [convergent normalized tower](../Franel-prime-power-rows/analytic-tower.md) gives exact valuations on nine irregular-prime exponent classes and resolves three previously finite double-root examples at every level. | Literal binomial checks: 384 level comparisons, 961 irregular-anchor residues, 37 full-row residues, 31 double-residue values. |
| A202062 | [Lean bridge](../201-avoiding-ascent-sequences/lean-bridge.md): the recurrence coefficient equivalence and uniqueness from five starting values, and the exact cubic transform. | Built with Lean 4.24.0. The full counting-series proof is not formalized. |
| Greedy permutations | [Exact insertion losses](../Golden-permutation-patterns/prolific-insertion-average.md) for every prolific parent, including multiple colliding pairs; the average over cuts and insertions depends only on size and deletion count. | 7,980 literal child checks, including 180 with multiple contributing pairs. This does not prove A371823's greedy maximizer claim. |
| Line-graph signatures | [Ordinary-forest cubic expansions](../Line-graph-signature/ordinary-forest.md) give all-rank bounds, with a stronger bound of 7 at ranks 14 and 15 for the forest class. | 640 exhaustive small multigraph checks and explicit nonplanar examples. Unrestricted ranks remain open. |

The artifacts are staged for review, not a claim of external validation or priority.
