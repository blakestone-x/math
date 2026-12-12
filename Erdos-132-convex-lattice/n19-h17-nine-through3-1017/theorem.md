# Nineteen points, nine distances, seventeen hull sites: at least four diameters

**Theorem.** A nineteen-point planar Erdős–Pach counterexample with exactly nine positive distances and seventeen strict hull vertices has at least four diameter pairs.

This is a complete contiguous exclusion of m_D=1,2,3 only. No statement about m_D≥4 follows. The separate seventeen-cocircular theorem is not used.

The diameter D is the permitted rare length by Hopf–Pannwitz. Every other length, including the second-largest d, occurs at least twenty times. There are two nonextreme points. If P is diameter-inactive, all points lie in its radius-d closed disk; strict convexity places every nonextreme point strictly inside. Thus a nonextreme site's d-neighbors must be diameter-active hull sites and two nonextremes cannot be at distance d.

## Complete fresh marking census

Use the generic cap-descent rules for nine ordered distances, applied to seventeen cyclically ordered hull vertices. A diameter cap has span at most ten. If its span is ten, the two span-nine near-full subchords are also D. Hence allowed diameter chords have cyclic step at least seven, and every shortest permitted chord forces its two neighboring diameter chords. Enumerate all full diameter edge sets of sizes one, two and three satisfying these implications and the fact that disjoint diameters cross. Quotient by all seventeen rotations and reflections. No diameter uniqueness or lower bound on its cover is assumed during enumeration.

For each diameter graph compute the ear/wedge bound C for a nonextreme site's d-degree, using the same population-independent geometric rule as the prior convex-hull rank framework. Ear regions are determined by consecutive diameter-neighbor runs; wedges by all disjoint diameter chords. Their pairwise side signatures must have nonempty intersection. No diameter center can have three marked d-neighbors (two distinct circles meet at most twice). With two nonextremes, at least20−2C full d-edges lie on the hull. An empty family of disjoint diameter constraints contributes the full wedge, not a nonexistent bound.

Enumerate every eligible full d-edge set, not merely maximal sets, by inclusion/exclusion with the cardinality bound above. Necessary rules: a noncrossing d-edge and disjoint D-edge require both diagonals to be D; two disjoint noncrossing d-edges require a D diagonal. Every proper span-nine subchord of a D-cap is D and every proper span-eight subchord is at least d. An inactive–inactive d chord has span at most nine on each side; a span-nine cap forces both span-eight near-full subchords to d. These are rank-nine cap and strict quadrilateral diagonal-sum consequences. The generator deliberately omits additional optional tip/product inequalities, which only enlarges the search.

The independent Python and JavaScript implementations agree orbit-by-orbit on the diameter graph, ear/wedge off-hull cap, and full d-mask count:

* m_D=1: one diameter type, one full d-mask;
* m_D=2: eight diameter types,281,383 full d-masks in total.

The eight counts for m_D=2 are703,21140,58717,21569,30613,43336,50150,55155. Corresponding off-hull caps2C are4,4,4,2,2,2,2,2 in the Python ordering. Both implementations use exact integers; the JavaScript independent enumeration uses index arrays rather than32-bit edge masks, since the candidate pool may exceed32 edges.

The three-diameter census has25 diameter types and2,587,343 full d-masks. Its independent JavaScript orbit-by-orbit profile/count audit also passes. The detailed per-orbit mask counts and off-hull caps are archived in `gen3.out`.

## Exact rank exclusion

The population-independent `rank.cjs` propagator uses136 hull pair variables, ranks1 through9. D is fixed at9, the full d-mask at8, other pairs at most7, with unused hull ranks allowed. It uses only strict convex quadrilateral diagonal-sum inequalities and ordered-anchor SSS consistency. The four highest ordered lengths are split among all ten open gap chambers. Strict inequalities survive a sufficiently small order-preserving palette perturbation, so chamber walls lose no realizable case. This is a necessary-condition perturbation, not a construction of a perturbed geometry.

Grouped propagation over full d-masks forces their intersection and bounds their union. Unsupported masks are removed; binary splits retain both choices. At any singleton not contradicted, the program records an unresolved row rather than treating it as an exclusion. There is no node budget, floating-point arithmetic, circle pruning, or population-specific rank restriction.

All ten chambers for the one-diameter type close in ten grouped visits. For the eight two-diameter types, grouped visits are358,386,374,218,346,410,452,488, totaling3,032. The25 three-diameter types close in5,054 grouped visits across all ten chambers each. Every unresolved list is empty. Consequently no one-, two-, or three-diameter case can realize the nine-distance counterexample.

## Replay and dependencies

Run `python3 verify-stream.py 3` for the full band. It regenerates one diameter graph at a time in memory, sends its masks to the rank engine over stdin with a512MB JavaScript heap limit, compares exact ledgers, checks every unresolved list is empty, and independently compares the JavaScript census. No mask files are written to disk. The original `verify.py` retains the separately checked m_D=1,2 replay. The compact packet contains only sources and small replay ledgers, not hundreds of thousands of redundant stored masks.

The geometric cap/ear/wedge and ordered SSS framework is inherited as an explicit generic dependency; neither a finished n18 population theorem, an n17 forest result, nor the new n19 cover-six theorem (which applies to eight distances) is used. Cases m_D≥4 remain unresolved here.

### Band and reporting discipline

The certified band is exactly m_D in {1,2,3}; it totals34 diameter types,2,868,727 full d-masks and8,096 grouped visits, covering340 graph/chamber runs. `check-receipts.py` asserts these fixed outputs, every per-multiplicity total, and zero unresolved rows. A partial m_D=4 exploratory computation is not part of this packet. The streamed verifier's all-band route regenerates each graph on demand; saved receipts are not substitutes for this regeneration.
