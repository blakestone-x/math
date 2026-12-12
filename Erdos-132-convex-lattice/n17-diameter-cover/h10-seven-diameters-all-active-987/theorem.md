# Seven diameters cannot activate all ten hull vertices

**Theorem.** A hypothetical 17-point Erdős–Pach #132 counterexample with ten strict hull vertices and seven diameter pairs cannot have every hull vertex incident to a diameter pair.

This closes the all-active sector, not the entire ten-hull seven-diameter case. In particular, it does not by itself address the [two-inactive sector](https://github.com/blakestone-x/math/blob/3339fa16980bc36683bf273d335958dd08c8bd79/Erdos-132-convex-lattice/n17-diameter-cover/h10-two-inactive-m7-967/theorem.md). The exactly-one-inactive sector is handled separately in batch 985.

## Finite geometric reduction

The established diameter-forest and no-three-vertex-cover reductions apply. With ten active hull vertices and seven diameter edges, the diameter graph has exactly three nontrivial components. The independent Python and JavaScript censuses enumerate its dihedral hull types. Of 26 preliminary forest-three-component orbits, 18 have no cover by three vertices. They admit 3,456 initial hull second-distance masks; the generic interior-support bound leaves 2,064 necessary masks. Each of the seven non-hull points has at most two second-distance incidences to diameter-active hull vertices, so at least four of the required 18 second-distance pairs lie on the hull. **No eight-diameter-only hull cap is used.**

The packet reuses the generic ten-hull machinery in the earlier ten-hull spoke and batch 984 all-active six-diameter certificate. It applies the diameter and second-distance hull rules, third-rank admissibility, strict convex-hull diagonal inequalities, equal-distance trapezoid/product consistency, SSS, and circle constraints. The exact integer rank search covers all ten chambers for the top-four squared-length gaps. Every pruning rule is necessary; neither a surviving interval box nor a budget cutoff is treated as a contradiction.

The four canonical-orbit shards have the following direct-search receipts:

| Shard | Admitted types | Hull masks | Direct cases | Direct eliminated | Residual rows |
|---|---:|---:|---:|---:|---:|
|0|5|419|392|388|4|
|1|3|291|250|250|0|
|2|8|908|775|770|5|
|3|2|446|441|439|2|
|Total|18|2,064|1,858|1,847|11|

Direct searches use 18,104,996 visits. All 11 residual rows complete after exact replay at cap 1,048,576 per chamber, consuming 357,417 visits total, with maximum 15,479. There are seven terminal occurrences of two distinct words. The other nine residual rows have no terminal word.

## Exact terminal obstructions

For a rank word, write x1,…,x8 for its squared distance values. Anchor the Gram matrix at vertex 0 and use entries `x(0,i)+x(0,j)−x(i,j)` (twice the ordinary Gram entries). Every mixed 3-by-3 minor must vanish for a planar realization. These minors are homogeneous cubics in the eight variables; there are 120 cubic monomials.

For the lexicographically second word in `words.json`, the cubic coefficient matrix has rank 120 modulo 1009. Therefore it has full rational rank, and the vanishing minors force every cube to vanish, impossible for positive distances.

For the first word, the same matrix has rank 119 modulo 1009. The rational substitution `(0,0,0,1,0,0,0,0)` gives a Gram matrix of rank at most two, as checked exactly with rational elimination. Its cubic moment vector is nonzero and consists solely of the coordinate x4 cubed. Thus the rational cubic coefficient matrix has rank exactly 119 and its kernel is precisely the span of that vector. Any actual squared-distance moment vector would have to belong to this kernel, forcing x1 cubed to vanish. This again contradicts positive distances.

The independent `saturated.py` checker enumerates all 255 nonzero binary substitutions, verifies rank at most two over the rationals, and finds exactly that one collapsed vector. Its separate modular construction modulo 65537 reaches rank 119 using 383 mixed-minor rows. This is an algebraic degeneracy certificate, not an assertion that a collapsed configuration is a valid hull.

## Replay

Run `python3 verify.py --accelerated`, or `python3 verify.py` for pure JavaScript propagation. Required tools are Python 3, Node.js, and C++17; the collapsed-kernel checker uses only the Python standard library. The verifier independently regenerates the input counts, compares all four search ledgers and 11 exact retries, reconciles the terminal words, and rechecks both Gram obstructions. No floating-point test enters the proof.

The optional dihedral reconciliation in `reconcile.py` recovers exactly the three previously excluded two-inactive shapes after imposing opposite inactive sites and the crossing-chord necessity. The batch overview assembles this with the exactly-one-inactive and other diameter multiplicities.
