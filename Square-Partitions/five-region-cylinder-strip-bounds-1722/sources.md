# Dependencies, scope and reproduction

Checked 2026-12-13 UTC. No claim of priority, external peer review or formal proof-assistant verification.

* [Batch 1708](../four-region-cylinder-sharp-phase-1708/theorem.md) established the sharp four-label guarantee and the four-label phase plane for minimum area $0.57$. Its local one-wall test and the two tables 11 and 21 are reused here. In the five-label argument the repair is guaranteed to save only a quarter rather than a third of the chosen perimeter, and the amount paid for lost area matters. The new table 32 handles the unequal wall counts, and the star table exploits a missing adjacency. The signed pressure estimate is needed separately for the balanced four-cell block surrounded by a fifth region. The [weighted interpolation method](../weighted-projection-rectangle-strips-1645/theorem.md) predates this application.
* [Batch 1677](../sharp-universal-cylinder-strip-threshold-1677/theorem.md) gives the comparison coefficient for arbitrary numbers of labels, including a density bridge with exact volumes, using A. Braides, S. Conti and A. Garroni, [*Density of polyhedral partitions*](https://arxiv.org/abs/2105.14530), Theorem 2.1 and Corollary 2.4. See also [the periodic seam construction](../sharp-three-region-cylinder-transition-1671/theorem.md) and [the local volume corrections](../four-equal-areas-minimum-perimeter-1453/density.md).
* P. Garstecki and G. M. Whitesides, [*Tessellation of a stripe*](https://doi.org/10.1103/PhysRevE.73.031603), Phys. Rev. E 73 (2006), compare periodic stripe lattices. C. Torres-Ulloa, P. Grassia and J. Hernández-Montelongo, [*Equilibrium configurations of two-dimensional bubbles in a channel: N-bubble case*](https://doi.org/10.1098/rspa.2024.0151), Proc. R. Soc. A 480 (2024), treat staircase equilibria and the effects of finite ends. The geometry of a finite staircased block is not claimed new. Equilibrium, tiling comparisons, and a strict polygonal upper construction are different from a global all-partition lower bound.
* Q. Maurmann, M. Engelstein, A. Marcuccio and T. Pritchard, [*Asymptotics of Perimeter-Minimizing Partitions*](https://doi.org/10.4153/CMB-2010-056-x), Corollary 2.2, study equal-area estimates including truncated cylinders. The proof here neither relies on a small-torus classification nor assumes all labels lift to bounded tiles. Searches covering free-wall finite cylinders, flat tori, periodic strip tessellations, channel foams and five-region prescribed-area minimization did not locate a matching global bound in the sources checked. This is not exhaustive novelty certification.

Run the following in this directory with a standard Python 3 installation, without optimized mode:

```
python3 -IB check.py
python3 -IB caps.py
python3 -IB obstruction.py
```

The concatenated expected output is [replay.txt](replay.txt). The first verifier checks all rational profile pairings, the width interpolation certificates, the elementary guards and the type multiplicity awards. The second checks the two-ended scalar comparison by rational rectangulation and right sums. The third constructs rational vertices and bounds lengths with integer square roots. The searches suggesting the coefficients and competitor are unnecessary for verification. These checks address arithmetic, not the completeness of the topological arguments, which is proved in the text.
