# Eighteen points, nine distances, and fifteen strict hull vertices are impossible

**Theorem.** An18-point counterexample to the two-rare-distance question cannot simultaneously have nine distinct distances and fifteen strict hull vertices. The eight-distance h15 case is NOT excluded by this theorem.

## Palette, lens, and hull reduction

There are153 unordered pairs. Hopf–Pannwitz makes the diameter D rare; each of the other eight distances in a counterexample occurs at least19 times. Therefore D occurs exactly once and each nondiameter occurs exactly19 times. Write AB for the unique diameter and d for the second-largest distance. Every other site is diameter-inactive. Both A and B are strict hull vertices.

For an inactive center P, all sites lie in its closed radius-d disk. Every nonextreme site Q is strictly inside that disk by strict convexity, even if Q is in the relative interior of a hull edge. Thus every d-neighbor of a nonextreme must be A or B; nonextreme–nonextreme d pairs are impossible.

There exists an inactive–inactive d pair: otherwise all19 d pairs touch A or B. The16 other sites contribute at most one such pair each, except at most two sites at the intersections of the two radius-d circles. This gives at most18 pairs, a contradiction.

Put M=(A+B)/2 and R²=d²−D²/4. Every inactive point lies in B(M,R), by adding its squared-distance bounds to A and B. An inactive d pair forces2R≥d. The two common radius-d circle intersections have separation2R and cannot both be nonextreme, because two nonextremes have distance<d. Hence at most one nonextreme has two d-neighbors; all others have at most one. With three nonextremes the total number of off-hull d pairs is at most4. **At least15 of the19 d pairs must therefore lie on the hull.** This is not the n17 spoke cap or an inherited diameter-forest bound.

Use the classical longest-side cap descent of [Altman1963, Lemmas1–2](https://doi.org/10.1080/00029890.1963.11990057), explained in the [cap-descent packet803](https://github.com/blakestone-x/math/blob/e36cfcb0fcc98269cfb2e0d203b4842b22958b70/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md). A maximal-side cap with nine distance labels has span at most10; a span10 cap forces both near-full span9 subchords to equal its maximum. Since D is unique, both spans of AB are at most9. On15 cyclic hull sites this leaves exactly the two dihedral types **AB=(0,6) and AB=(0,7)**.

## Complete marking census

The two independent generators enumerate all full hull d-edge sets of size at least15, using only these necessary conditions:

* Every d-edge disjoint from AB crosses AB: otherwise both diagonals of their convex quadrilateral are ≤d but have sum>D+d.
* Disjoint noncrossing d-edges require AB as a diagonal: their diagonal sum is>2d.
* Proper span8 subchords of a D-cap are d. For AB=(0,6), this forces(0,7) and(6,14).
* An inactive–inactive d chord crosses AB; each of its caps excludes D, so has span≤9. At span9, its two span8 near-full subchords are d.

No maximal-only shortcut is used: every full eligible marking is included. The bitset/color-bound recursion and independently built set-based recursion return exactly the same sets: **5,923 masks for step6 and9,894 for step7**. Not only the aggregate counts are compared.

## Rank9 certificate

Each of105 hull pairs has an interval of possible distance ranks1 through9; D is9, d is8, and every other pair has rank≤7. Missing hull ranks are allowed. All10 chambers for the top four increasing lengths are checked. Sum-equality boundaries cause no gap: all required diagonal-sum inequalities are strict and survive a sufficiently small rank-order-preserving palette perturbation into an open chamber. This perturbation is a necessary-condition device, not a claim of geometric realizability of a perturbed configuration.

The only propagation rules are convex-quadrilateral diagonal sums and ordered-anchor SSS consistency. Two ordered equal-length segments and an orientation specify one isometry; matched triangles with the same ordered side lengths must obey that isometry. Matching is injective and all corresponding interpoint distance ranks agree. The generic mathematical rule is stated in [packet926](https://github.com/blakestone-x/math/blob/cd0337210df11a1efbe5d137525d3f919cff4ebf/Erdos-132-convex-lattice/n17-diameter-cover/h12-m10-complete-926/theorem.md), but the present standalone engine uses nine ranks and105 pairs and imports no n17 counting premise.

Grouped search forces the intersection of full masks and forbids edges outside their union. Filtering and splitting retain all realizations of represented full masks. At a singleton mask, any surviving interval state is exhausted by branching over every integer rank in a selected non-singleton interval. A fully assigned rank word is unresolved, never rejected merely because it is not geometrically reconstructed. A budget exit is also unresolved.

|D step|Full masks|Grouped visits|Terminal chamber/mask cases|Terminal nodes|Max nodes|Words|Cutoffs|
|---|---:|---:|---:|---:|---:|---:|---:|
|6|5,923|1,668|0|0|0|0|0|
|7|9,894|15,586|23|1,409|199|0|0|

The23 cases involve seven different full masks. All complete strictly below the100,000-node safeguard; no case uses an exhausted budget as a proof. An alternate variable tie-break and descending value traversal independently reruns exactly the same23 cases and finishes with901 nodes, again no words and no cutoff. Both searches use the same justified propagation rules; this is a traversal cross-check, not a claim of a wholly independent geometry implementation.

Consequently neither possible unique-diameter hull type can realize the counterexample. The result concerns only nine-distance18-point sets with h15.

## Replay

Run `python3 verify.py` with Python3 and Node.js. It regenerates all15,817 masks, checks full-set equality, replays both diameter types and the alternate terminal traversal, and checks every numerical receipt above. No external data, floating-point geometry, Gram step, global forest, nine-point-core, or no-nine-circle hypothesis is used. This is a classical exact finite certificate, not a Lean formalization or a complete18-point theorem.
