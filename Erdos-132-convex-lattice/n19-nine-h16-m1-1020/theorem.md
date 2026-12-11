# Nineteen points, nine distances, sixteen hull vertices: the unique diameter is excluded

**Theorem.** A nineteen-point Erdős–Pach counterexample with exactly nine positive distances and sixteen strict hull vertices cannot have exactly one diameter pair.

## Three nonextremes give at most three second-distance spokes

Write AB for the unique diameter D, and d for the second-largest length. Every non-D length occurs at least20 times. Every point other than A,B is diameter-inactive, so the full set lies in its radius-d closed disk. Strict convexity puts every nonextreme point strictly inside that disk. Hence each d-neighbor of a nonextreme must be A or B, and no pair of nonextremes has length d.

In fact a nonextreme cannot have both A and B as d-neighbors. Put their midpoint at the origin, with A,B on the horizontal axis, and set R²=d²−D²/4. Adding the two radius-d inequalities for an inactive point P gives |P|²≤R². The two possible common d-neighbors of A,B are (0,±R). If R>0, each is the unique highest or lowest possible inactive point; A and B have height0. Thus a common neighbor present in the set is a strict hull vertex, not nonextreme. If R=0, all17 inactive sites would coincide at the midpoint, impossible for19 distinct sites. Therefore every nonextreme has at most one d-neighbor.

With three nonextremes, at least20−3=17 d-pairs lie on the sixteen-site hull. This proof is population-explicit and does not transfer an n18 count or use the new circle-cap theorem.

## Complete marking census

The generic rank-nine convex-cap rule gives each diameter cap span at most10, and a span10 cap forces its two span9 near-full subchords to D. Uniqueness therefore restricts both spans of AB to at most9. Up to dihedral symmetry the only choices on16 hull sites are AB=(0,7) or(0,8).

For each choice enumerate all full hull d-edge sets of size at least17, not merely maximal sets. The necessary constraints are:

* Each d-edge disjoint from AB crosses it: otherwise both diagonals are at most d, contradicting the strict diagonal-sum inequality against D+d.
* Two disjoint noncrossing d-edges require AB as a diagonal, since otherwise their diagonal sum is at most2d.
* Every proper span8 subchord of a diameter cap is d; a proper span9 subchord would be another D and is forbidden.
* An inactive–inactive d chord crosses AB and bounds caps containing no D; these have span at most9. At span9 the two near-full span8 subchords must both be d.

Independent Python and JavaScript generators give exactly278 masks for step7 and247 for step8. Their diameter/cap censuses agree. As an additional audit, the fresh masks were compared as complete sets with the size≥17 subsets of the earlier independently verified high-hull size≥15 universe; no old population theorem is needed for the new proof or its standalone replay.

## Exact rank exclusion

The population-independent rank engine has120 hull-pair variables with ranks1,...,9. D is9,d is8,other pairs at most7, and absent hull ranks are allowed. It applies only strict quadrilateral diagonal-sum propagation and ordered-anchor SSS consistency in all ten top-four-gap chambers. The generic chamber-boundary perturbation argument applies because every required sum inequality is strict.

Grouping masks forces their intersection and retains their union; unsupported masks are removed, and both branches of every split are retained. A singleton not contradicted is explicitly recorded as unresolved. There is no node budget, full-word shortcut or circle pruning.

The step7 census closes in174 grouped visits, and step8 in246. All20 graph/chamber runs have empty unresolved lists. Thus neither unique-diameter hull type is realizable.

## Replay

Run `python3 verify.py`. It reconstructs both diameter types, independently checks both full d-mask counts, regenerates525 masks in memory, streams them to the exact rank engine and verifies all unresolved lists are empty. The total420 visits and exact per-type ledgers are reproduced. Only tiny temporary receipt files are written, then automatically removed.

The generic strict-convex cap/diagonal/SSS framework is an explicit inherited dependency. No n18 population, n17 forest/core result, n19 eight-distance cover result, or n19 nine-distance circle-cap theorem is imported. This is the m_D=1 case only.
