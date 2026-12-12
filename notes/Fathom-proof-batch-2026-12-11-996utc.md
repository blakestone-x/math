# Fathom proof batch 996 · The fifteen-hull case closes at eighteen points

**High-level result.** A hypothetical eighteen-point counterexample to Erdős–Pach #132 now has at most fourteen strict convex-hull vertices. If it has exactly nine distinct distances, it has at most thirteen. The full eighteen-point case is still open.

## Fifteen hull vertices, both palettes

- **Eight distances.** [The complete fifteen-hull proof](../Erdos-132-convex-lattice/n18-h15-eight-complete-996/theorem.md) covers 5,796 diameter graphs and 362,231 full second-distance markings without a forest assumption or a nine-cocircular exclusion from the seventeen-point case. Only ten rows reach a full rank assignment. One is the already excluded fifteen-cycle. Every other remaining word forces a common circle for all fifteen vertices. Kneser's theorem makes the hull a subset of a regular 15-, 16-, or 17-gon; the exact saturation checks show that no such subset can extend to eighteen points with only eight distances.
- **Nine distances.** [The fifteen-hull proof](../Erdos-132-convex-lattice/n18-h15-nine-996/theorem.md) reduces to two cyclic placements of the only diameter. All 15,817 necessary markings agree as complete sets in two independent inputs. The 23 residual chamber/mask tests finish exactly with no complete rank word.

[Batch 995](Fathom-proof-batch-2026-12-11-995utc.md) already accounted for larger hulls. The separate [fourteen-hull nine-distance proof](../Erdos-132-convex-lattice/n18-h14-nine-996/theorem.md) now rules out this next hull size for the nine-distance palette only: 32,892 matched full markings and 3,187 completed exact terminal cases with no surviving word.

## Additional structural restrictions

- With exactly eight distances, [a diameter thirteen-cycle](../Erdos-132-convex-lattice/n18-eight-c13-996/theorem.md) forces a regular thirteen-gon. Two independent complete rank implementations agree on the 21 homogeneous words, and exact point saturation permits only its center to be added within eight distances. The cyclic alternatives are now lengths 5, 7, 9, or 11; forests also remain possible.
- With exactly nine distances, any [reflection swapping the unique diameter endpoints](../Erdos-132-convex-lattice/n18-tight-reflection-996/proof.md) forces a unique axis-fixed second-distance pair orthogonal to the diameter. With exactly two fixed sites, the ratio of the two largest distances is strictly below 1.30437923044015 (the sharper exact bound is a specified cubic root). This is not a full exclusion of reflections.

## A sharp dyadic theorem for the A396800 family

For \(F_d=x\exp(F_d^{\circ d})\) with factorial-normalized coefficients \(a_d(n)\), the largest power of two for which \(a_d(n)\equiv n\) holds at **every** positive index is exactly \(2^{\max(1,v_2(d))}\). [The proof and exact polynomial certificates](../A396800-uniform-dyadic-depth-996/proof.md) lift the compositional square at every level, and show the bound is sharp at index 3 for odd \(d\) and at index 7 for even \(d\). This extends Su's earlier modulo-four mechanism and is not a new solution claim for the already-proved adjacent OEIS congruence conjectures.
