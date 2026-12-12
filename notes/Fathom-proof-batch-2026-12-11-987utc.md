# Fathom proof batch 987 · Erdős–Pach #132 at 17 points: ten hull vertices are impossible

**Theorem.** Every 17-point planar set with exactly ten vertices of its convex hull has at least two distinct positive distances each occurring on at most 17 unordered pairs. Collinear points along a hull edge are not counted as hull vertices.

The proof assembles the earlier exact reductions and the [new all-active seven-diameter certificate](../Erdos-132-convex-lattice/n17-diameter-cover/h10-seven-diameters-all-active-987/theorem.md):

1. The diameter graph is a forest by the 17-point forest theorem. The no-three-cover lemma, together with the equality of matching and vertex-cover numbers in bipartite graphs, forces at least eight diameter endpoints. A diameter endpoint is a strict hull vertex. The forest therefore has at most nine edges.
2. [Batch 971](Fathom-proof-batch-2026-12-11-971utc.md) rules out exactly eight endpoints, so at least five diameter edges are required. Its seven-diameter, eight-endpoint dependency is [batch 967](https://github.com/blakestone-x/math/blob/3339fa16980bc36683bf273d335958dd08c8bd79/Erdos-132-convex-lattice/n17-diameter-cover/h10-two-inactive-m7-967/theorem.md), which explicitly accounts for all three such forest types, including the lens exclusion from batch 966.
3. [Batch 972](Fathom-proof-batch-2026-12-11-972utc.md), [batch 979](Fathom-proof-batch-2026-12-11-979utc.md), [batch 984](Fathom-proof-batch-2026-12-11-984utc.md), and [batch 986](Fathom-proof-batch-2026-12-11-986utc.md) dispose of nine, eight, six, and five diameter edges respectively. For seven edges and nine endpoints, [batch 985](Fathom-proof-batch-2026-12-11-985utc.md) closes the exactly-one-inactive class.
4. For seven edges and ten endpoints, the final certificate covers 18 forest shapes and 2,064 admissible hull markings. The last two candidate squared-distance rank words fail exact planar Gram tests. In one the cubic coefficient matrix has full rank; in the other its sole kernel direction forces the smallest squared distance to vanish.

This closes one whole hull size, not the full 17-point case or the unrestricted conjecture. The eleven-hull frontier still includes cases with five or six diameter pairs.
