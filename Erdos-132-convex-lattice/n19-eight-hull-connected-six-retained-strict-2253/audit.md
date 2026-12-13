# Independent internal audit: strict octagon, six retained (2253)

**PASS** for the stated connected, eight-active, six-retained strict-gap theorem. I had no input to the new proof; I previously audited its 2248 antecedent. The author's unmodified replay matched exactly. This does not treat seven or eight retained sites or assert a general octagon result.

SHA-256 checked:

* theorem.md: `8d4dda75fec21a30068c48502307a1aef9afd53dc34dca1257e38b8a07ad4711`
* verify.py: `75a740caf5c0748a27581b94da789bbfe11142c8d9bfd1b90c662954b44d8284`
* replay.txt: `e1dd326b43aa89c221fa4128725f7d62f2016148d9218d8c6b873604264f373e`
* raw sorted concatenation: `78c1ff180f56e12a3a7a1b376f09ca237564ff4594113ba48135a16c1d10ada5`.

## Geometric checks

The 1319 ratio applies in the upward direction at all seven steps from rank one (minimum) to normalized one, giving m≥1/128 and p>1/75. The 1411 mark floor applies on all eight active vertices. The positive-arc and mask arguments of 2248 precede its weak-gap assumption. The original fan deletions are two leaves, not two deleted sites for the multiplicity tests. The eleven inactives have no mutual unit pair. Thus e≤5, j≤6 and e+j≥9+i force i≤2, and the required 7−e selected seams may be taken even if there are more.

The projective turns use the even-to-odd orientations. Across the wrap the exchanged lengths join the two even ends and the two odd ends, both nondiameters. On either side of the middle edge in a three-edge window, use the nearest other original mate. The discarded subintervals lie on the short fan, so the reduction from the two full turns is at least m/D per discarded vertex; the two windows account for all four pivots once. The two substituted arms are disjoint by acyclicity, and their other exchange cannot add two diameters. I checked the squared 253/200 comparison and both cosine lower estimates at 6/5 by rational arithmetic.

For m<σ the active minimum pairs are confined to consecutive sibling leaves, at most two. Three boundary neighbors about a boundary site would force a normal difference greater than √3. At an unsupported pin the vectors to supporting centers, reversed, need only meet the closed angular cells. Their spread is strictly below 120 degrees since 1.265²<3(.735)². Four cell visits would traverse two cells of total width at least 120 degrees even if support vectors coincide or touch a boundary. This gives at most 18 minimum edges. In the other regime the local 2106 comparisons apply at D<1.2; two skipped steps along a sibling arc exceed w. The 30-degree neighboring-ray and short-planarity bounds give at most 2+16+(30−b)≤39 short pairs. Thus the selected seams indeed have a common span and the minimum equals their displacement. Equality m=σ cannot survive.

## Chart checks

I reconstructed the reflection separately. Across the perpendicular bisector of 23, the directed base reversal first exchanges 6 and 7 by their D and one incidences and their common side of 23. Vertex 5 lies between 2 and 6 cyclically while 0 lies outside the interval 3 to 7. Vertex 1 lies outside the interval 5 to 6 while 4 lies inside the interval 0 to 7. These signs pick precisely 5↔0 and 1↔4. Thus 01=45; the crossing path 1,5,0,4 has equal subspans and a marked end pair, giving squared subspan D(D−1) on the positive branch. This does not identify the free span z with either subspan.

The squared-height formula uses the sum of unsigned heights exactly for a crossing base. The radicand is symmetric on exchanging the base distances; the sign in the pivot-to-double step is toward the support midpoint. Only known edges are used, including on partial charts. Every true low length is above the common lower cutoff. I checked interval multiplication and division at all endpoint signs, square across zero, the outward square roots, initial slack and shared subdivision boundaries. The low-rank invariant is valid also when the next lower endpoint is already covered: the running cap was at most the preceding upper endpoint. The factor-four test includes the eventual transition to one. No chart is discarded by a heuristic cost.

## Additional computation

[Independent checker](independent.py) starts with all labeled Prüfer trees, selects by graph diameter, computes the retained fan spans and uses a separate closure schedule. It uses a 45-bit grid, the closed bound p≤.44 rounded upward, and eight extra four-site tests at most. Run `python3 -IB independent.py`; [receipt](independent.txt) records the cumulative counts. The run covered 156 charts, including 42 calibrated and one reflection, with 32 partial completions. All 83,392 boxes closed by depth 15. The author's different schedule closed its 72,140 boxes by depth 12. This is an independent diagnostic alongside proof review, not formal verification or external peer review.
