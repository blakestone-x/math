# Fourteen strict hull vertices: the two-edge diameter star is excluded

**Theorem.** A nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have exactly two diameter pairs sharing an endpoint.

This covers six of the27 two-diameter graph types. It is disjoint from the twelve separated-endpoint matching types. The other nine matching types are not claimed here.

## Fresh global off-hull bound six

Let the complete diameter graph consist of AB and AC, both of length D; let d be the second-largest distance. Every nondiameter distance in the counterexample occurs at least20 times. All diameter-inactive points have a closed radius-d disk containing the full configuration. Strict convexity puts every nonextreme strictly inside every such disk. Hence a nonextreme Q can have d-neighbors only among A,B,C, and no d-pair joins two nonextremes.

If |Q−B|=d, then Q lies outside the convex hull with A removed: every retained hull site has distance at most d from B, and a nontrivial convex combination is strictly inside B's disk. Thus Q lies in the open ear at A, contained in the triangle formed by A and its hull neighbors. The same conclusion holds if |Q−C|=d.

Each diameter has cyclic step at least5 here. Indeed a rank-nine cap has span at most10, while a span10 diameter cap would force two additional diameters; two diameters alone therefore permit span at most9 on fourteen vertices. In particular B,C are not either hull neighbor of A. The three vertices of A's ear triangle all belong to A's radius-d disk. A nonextreme point in that triangle is a nontrivial convex combination, so its distance from A is strictly less than d. Thus Q cannot have A and a leaf as d-neighbors. Its d-degree is at most two, and degree two requires both B and C.

The entire ear triangle at A lies strictly on A's side of line BC. To see this, its three consecutive hull vertices omit B,C and lie on the same open BC arc; strict convexity puts them in the same open half-plane. The two circles of radius d centered at B,C have at most one common point in that open half-plane: when there are two intersections they are reflections across BC; tangency lies on BC. Hence at most one nonextreme point has d-degree two.

There are five nonextremes. Each has d-degree at most one except possibly that single double neighbor, so at most6 d-pairs are off the hull. Therefore at least20−6=14 d-pairs lie among the fourteen hull sites. This is a global incidence count, not the weaker pointwise2×5 bound, and uses the actual nineteen-point population.

## Pinned generic geometric inputs

Only the size-generic cap descent, strict quadrilateral sum and ordered-anchor SSS framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. No earlier census or off-hull population is reused.

The explicit circle dependency is the published nineteen-point exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`n19-nine-circle10-1022/theorem.md`](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md).

## Exhaustive six-type and full-mask census

Independent Python and JavaScript generators enumerate all27 diameter graphs meeting the necessary cap/crossing restrictions and identify exactly six stars, up to dihedral symmetry. Their representatives and independent full d-mask counts are:

| Diameter graph | d-masks of size at least14 | Grouped visits | Residual chamber rows |
|---|---:|---:|---:|
|{(0,5),(0,6)}|496|282|0|
|{(0,5),(0,7)}|332|482|0|
|{(0,5),(0,8)}|169|170|0|
|{(0,5),(0,9)}|78|46|0|
|{(0,6),(0,7)}|741|1990|150|
|{(0,6),(0,8)}|374|1040|62|

Every entire hull d-edge set is enumerated, including nonmaximal ones. The necessary conditions are strict quadrilateral sums against every diameter and every other proposed d-edge, cap-descent lower bounds, and the span9 two-subchord implications for inactive–inactive d-edges. For noncrossing disjoint d/D edges both quadrilateral diagonals must be diameters; for two disjoint noncrossing d-edges at least one diagonal must be a diameter. Otherwise the strict diagonal sum cannot exceed the side-pair sum. Inactive–inactive d-edges cross every diameter and have no diameter in either cap, giving span at most9 and the stated subchord implications. Python and JavaScript agree on all six full-mask counts, totaling2190.

## Exact rank closure, without cutoff exclusions

There are91 hull pair variables. Diameter edges are fixed at rank9, the full d-mask at rank8, and all other upper bounds at7. Missing global ranks on the hull are allowed. The engine propagates strict quadrilateral sums in all ten top-four-rank chambers and ordered-anchor SSS equalities. Strict inequalities survive a small order-preserving palette perturbation into an open chamber, so chamber walls lose no realization.

Equal diagonals and an equal opposite-side pair identify a cyclic strict quadrilateral by SSS. Circle blocks are merged only across three distinct hull vertices; a block of at least10 sites is rejected by the pinned counterexample cap9 theorem, not as a general geometric impossibility.

Grouped propagation preserves every supported mask, using intersection/union bounds and exhaustive two-way splits. The4010 grouped visits leave212 chamber rows with92 distinct full masks. Every residual is recorded. The terminal engine fixes each exact mask, branches exhaustively over all lower rank choices, and treats a full unexcluded word or node-limit exit as unresolved. With a2000-node limit per chamber, all92 masks close in all920 chambers in26,482 visits, with no unresolved case. Reversing the rank-value order completes all920 chambers in the same26,482 visits. This is a traversal cross-check; the independent implementations are the graph/mask censuses.

## Portable replay

Run `python3 verify.py`. It regenerates the graph selection and both mask censuses, replays grouped searches, reconstructs and checks all92 terminal inputs, and exactly compares both complete terminal receipts. The full command was freshly executed successfully. Only Python's standard library and Node.js are needed.

One type's mask list is held in memory at a time (at most741 masks here), passed through stdin, and not stored as a large disk expansion. Temporary residual and terminal files are cleaned; each Node process has a512MB heap cap. A manifest authenticates the thirteen portable source/data/proof files. This is an exact classical computational proof, not a Lean formalization, and proves only the two-edge diameter-star sector at h14.
