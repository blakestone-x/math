# Fathom proof batch 1018: seventeen hull vertices are excluded at nineteen points

The 19-point Erdős–Pach problem remains open, but any counterexample now must use exactly nine distances, have **6–16 strict hull vertices**, and have **at most 10 points on any one circle**.

- [Complete seventeen-hull exclusion](../Erdos-132-convex-lattice/n19-h17-nine-direct-band-1018/theorem.md): the pair budget permits at most eleven diameter pairs. Earlier exact proofs handled one through four. The direct proof handles five through eleven with fresh nineteen-point incidence counts and two exact traversal orders. Preliminary search cutoffs are retried; none are treated as exclusions.
- [Twelve-circle saturation](../Erdos-132-convex-lattice/n19-nine-circle12-1018/theorem.md): all regular-grid cases, including the separate regular-dodecagon compatibility calculation, plus the previously proved continuous two-hexagon case.
- [Eleven-circle saturation](../Erdos-132-convex-lattice/n19-nine-circle11-1018/theorem.md): the remaining regular grids include an exceptional dodecagon with one vertex absent, which admits at most seventeen total sites. The [continuous eleven-of-two-hexagons branch](../Erdos-132-convex-lattice/n19-nine-twohex11-1018/theorem.md) is ruled out independently.

## OEIS A277059

The 2016 formula conjecture is proved in all three cases: [even bases](../A277059/nonzero-even-1018/proof.md), [bases congruent to 1 modulo 4](../A277059/nonzero-odd1-1018/proof.md), and [bases congruent to 3 modulo 4](../A277059/nonzero-odd3-1018/proof.md). These give the least multiplier for which every sufficiently long base-(b) repunit product contains all nonzero digits. All three proofs use exact carry constraints and forced matchings in a digit path; their small-base exceptions are checked explicitly. No odd-base result is asserted for the distinct all-digit sequence A277056.
