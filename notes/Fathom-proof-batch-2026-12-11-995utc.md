# Fathom proof batch 995 · All eighteen-point cases with at least sixteen hull vertices close

**High-hull theorem.** Every set of eighteen distinct planar points with at least sixteen strict convex-hull vertices determines two distinct positive distances each occurring on at most eighteen unordered pairs. This covers exactly-sixteen and exactly-seventeen hull vertices even with boundary nonextreme sites. Convex-position eighteen-point sets follow from the prior [Clemen–Dumitrescu–Liu theorem](https://arxiv.org/html/2505.04283v5#S2.SS1).

The [high-hull proof and exact replay](../Erdos-132-convex-lattice/n18-high-hull-995/theorem.md) handle both possible distance counts. Eight distances were already handled in batch 994 by convex equality saturation. Nine distances force a unique diameter and exactly nineteen pairs at each other distance. The only three high-hull diameter shapes give 25,323 independently reconciled second-distance masks. After exact grouped propagation, two residual masks remain for sixteen hull vertices. The midpoint-lens inequality shows at most one of the two nonextreme sites can contact both diameter endpoints at the second-largest distance, so each residual supplies at most eighteen of the nineteen required pairs.

## Further restrictions at eighteen points

- **Exactly eight distances:** A fifteen-cycle in the diameter graph is impossible. [The chamber-free exact certificate](../Erdos-132-convex-lattice/n18-eight-c15-995/theorem.md) gives seven full rank assignments, all forcing a regular fifteen-gon; that polygon admits only its center as a new site without adding more than one distance. Other odd cycles are not claimed excluded.
- **Exactly nine distances:** [Symmetry and collinearity restrictions](../Erdos-132-convex-lattice/n18-tight-symmetry-995/proof.md) rule out central symmetry, reflection without a fixed site, and ten collinear sites. A nontrivial symmetry would have to be a single reflection fixing 2, 4, 6, or 8 points. The collinear argument uses an elementary arithmetic-progression reduction and a short congruence modulo 9, independently replayed in an exact 64-case check; the symmetry proofs use odd multiplicities.

The full eighteen-point case, and the unrestricted conjecture, remain open.
