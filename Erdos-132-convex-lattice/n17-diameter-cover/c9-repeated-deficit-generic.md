# Generic seven-label phases of the repeated-deficit nine-cycle

**Proposition.** A seventeen-point Erdős–Pach counterexample cannot contain a diameter nine-cycle with deficit word \((\alpha,\beta,\beta)^3\), \(\alpha+2\beta=\pi/3\), at a phase where all seven intervertex squared values of the cycle are distinct. Together with the [collision-phase proof](c9-repeated-deficit-collisions.md) and the prior exact [regular nonagon proof, §3](https://github.com/blakestone-x/math/blob/403bc8f52d59e109fe4f2253490e0fa8fb961672/Erdos-132-convex-lattice/n17-diameter-cover/nine-circle-regular/README.md), this excludes the entire repeated-deficit family at seventeen points. Combined with the [odd-trunk lemma](diameter-odd-trunk-two-deficits.md), a surviving nine-cycle must have at least three different turn deficits. Arbitrary irregular nine-cycles are not excluded.

Normalize the diameter to one and use the [same polynomial core model](c9-repeated-deficit-collisions.md) with \(t=\tan(\beta/2)\). There are nine cycle vertices, denoted \(A_0,\ldots,A_8\) in directed traversal order. The core's six vertices with indices \(1,2,4,5,7,8\) lie on the same circle centered at the center \(C\) of the threefold symmetry. Besides its rotation \(j\mapsto j+3\bmod9\), the core has the reflection \(j\mapsto-j\bmod9\). Both statements follow exactly from the homogeneous edge-coordinate polynomials; the checker verifies the pair-distance identities for the two permutations.

By the [seventeen-point diameter-multiplicity bound](README.md#counting-and-the-candidates), a counterexample has at most ten diameter edges, so besides this nine-cycle there is at most one additional diameter edge, attached to a cycle vertex as a leaf. There are eight extra points in a putative seventeen-point extension. In particular some extra point \(P\) is both different from \(C\) and noncontacting all cycle vertices. Since at most one label is new beyond the seven core values, among the six same-radius anchor incidences at most two can be new (two distinct circles intersect at most twice). Hence at least four of these incidences are old, all strictly below the diameter. Every known label can occur at most twice among these six incidences, since \(P\ne C\).

## Four-anchor algebra

Take any four of those known-hit anchors, reduced by the core's dihedral symmetry. The four representative index sets are \(1245,1247,1248,1257\). Assign their levels from the six nonunit old values, omitting any tuple with a triple repeat. This gives \(4(6^4-6(4\cdot5+1))=4,680\) necessary assignments.

For clarity use centered anchor coordinates scaled by \(T=(1+t^2)^2\), say \(V_i=T(A_i-C)\), and old-label numerators \(L_k=T^2\ell_k/(1+t^2)^2\), so all coefficients lie in \(\mathbb Q(\sqrt3)[t]\). A putative scaled point \(X_0=T(P-C)\) is determined by linear subtraction of two among its first three selected squared-distance equations, because those three circle anchors are noncollinear. Write its numerator and denominator as \(X_0=X/B\). The cleared first absolute equation is \(|X-BV_{i_0}|^2-B^2L_{a_0}=0\). The fourth known hit is imposed by the cofactor affine dependence of the four anchor vectors. In detail, the alternating three-point area minors \(w_i\) satisfy \(\sum_i w_i=0\) and \(\sum_i w_i V_i=0\). Their squared norms are equal, so \(\sum_i w_i |X_0-V_i|^2=0\), and thus the four assigned labels satisfy \(\sum_i w_i L_{a_i}=0\). Common factors of the minors and nonzero three-anchor determinants can be removed because no three of these distinct circle anchors are collinear.

The checker discards identically reconstructed core vertices or the center (these are not the targets). It then checks the greatest common divisors of the absolute and fourth-label polynomials. Two safe shortcuts are used: the coefficient sign test after \(t=27x/(100(1+x))\), evaluated exactly in the real field \(\mathbb Q(\sqrt3)\), excludes polynomials with no positive root; and the degree-preserving reduction at the split prime \(65521\) excludes coprime pairs there, since their resultant would otherwise be zero also upon reduction. This leaves 497 assignment rows with nonconstant gcds, across 81 distinct gcds.

In addition exactly one assignment is an identity of both equations. Its reconstructed trajectory has three different formally novel squared reference-distance expressions. At any valid phase with at most one novel label, any two of those expressions must either become equal or one must become a core label. The checker includes the resulting thirteen distinct nonconstant collision polynomials, ensuring the identity trajectory has not been discarded as a continuous possible solution.

## Root test and complete-palette cap

For each remaining univariate polynomial, take its rational norm and isolate the real roots in \(0<t<27/100\). Keep the exact rational factor identifying the phase. If it is an exceptional core-label factor, that phase belongs to the collision packet or is the excluded boundary; none can represent a missed seven-distinct-label phase. Evaluate all other trajectories with rational isolators of width at most \(10^{-45}\) and outward arithmetic on the \(2^{-190}\) grid. There are 237 real phase/assignment rows, with repeats across branches. The necessary tests yield:

| Outcome | Rows |
|---|---:|
| A previously listed exceptional/core-boundary phase | 170 |
| Assigned squared hit fails on the real coefficient branch | 4 |
| Noncontact condition fails | 17 |
| Over eight labels would be needed | 45 |
| Complete eight-label support row | 1 |

The sole support row is the four-anchor set \(1245\) with assigned indices \((4,1,1,4)\) in the core-label list of the collision packet, at a root of \(t^4+8t^3+2t^2-8t+1\). Its distances reveal the eighth label, so the whole palette is specified by eight disjoint intervals. Reconstruct all possible additional points from \(8^3\) assignments to three fixed noncollinear core anchors, test all nine core distances, and merge overlapping coordinate boxes. Each merged box is smaller than the smallest positive squared-label lower bound in squared diameter, so at most one actual point is in each. The cap is three total extra points beyond the nine vertices, including the point supplying the selected assignment. This is below the eight extra points needed, and proves the proposition.

**Replay.** `python c9-repeated-deficit-generic.py | diff -u c9-repeated-deficit-generic-replay.txt -`, Python 3 with SymPy 1.14. The interval phase and box checks are exact; the full replay may take several minutes.
