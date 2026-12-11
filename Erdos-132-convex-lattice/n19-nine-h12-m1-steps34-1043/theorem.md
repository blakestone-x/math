# Nineteen points, nine distances, twelve hull vertices: unique-diameter steps three and four

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine positive distances and twelve strict hull vertices cannot have a unique diameter whose shorter cyclic hull step is three or four.

Uniqueness and the generic rank-cap bound leave exactly four possible steps3,4,5,6. This packet excludes only3 and4. Steps5 and6 remain outside this theorem, as do all larger diameter multiplicities and the full h12 case. The earlier n19 h12 *eight-distance* result is a different statement and is not used.

## Fresh population-free unique-diameter capacity

Let AB be the unique diameter of length D, and let d be the second-largest distance. In a counterexample every nondiameter length occurs on at least20 pairs. Every diameter endpoint is a strict hull vertex, by strict convexity of squared distance. Thus the seven nonextreme sites are diameter-inactive.

All other seventeen sites are diameter-inactive, so every such site's radius-d disk contains the entire configuration. Any nonextreme lies strictly inside that disk: its representation as a nontrivial convex combination of distinct strict hull vertices and strict convexity of a disk prevent equality on the boundary. Consequently the only possible d-neighbors of a nonextreme are A,B, and no d-pair joins two nonextremes.

No nonextreme can be a common d-neighbor of A,B. Put their midpoint at the origin, with A,B horizontal. Every inactive point P satisfies both distance bounds to A,B, and adding the two squared inequalities gives

    |P|² <= R² = d²-D²/4.

If R² is negative no inactive point exists; if R=0 the seventeen distinct inactive sites cannot all lie in this disk. Hence R>0. The two possible common d-neighbors of A,B are exactly(0,R),(0,-R). Either, if present, uniquely maximizes or minimizes the vertical coordinate in the entire configuration: all inactive sites lie in the radius-R midpoint disk, and A,B have height0. Such a site is a strict hull vertex. Therefore each of the seven nonextremes has at most one d-neighbor.

This is a population-independent geometric lemma, applied here with seven nonextremes. It does not transplant a five-nonextreme or six-nonextreme bound. There are at most7 off-hull d-pairs, with no double counting, so at least20−7=13 d-pairs lie on the twelve hull vertices.

## Complete diameter census and selected full masks

The size-generic rank-nine cap descent, strict diagonal-sum, and ordered-anchor SSS framework is inherited from commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. None of their numerical populations or hull enumerations is imported.

A diameter cap has cyclic span at most10. At span10 its two near-full span9 subchords are also diameters, contradicting uniqueness. Both AB cap spans are therefore at most9. On twelve hull vertices, up to dihedral symmetry, AB is precisely(0,3),(0,4),(0,5), or(0,6). Both the Python and separately implemented JavaScript graph generators recover these four types.

For every type, consider the entire hull d-edge set, including nonmaximal sets, of size at least13. Necessary conditions are: a disjoint d-edge crosses AB; disjoint noncrossing d-edges require AB as one of the two diagonals; proper span8 subchords of diameter caps are d, while a proper span9 subchord would be another D; inactive-inactive d-edges have diameter-free caps of span at most9, with both near-full span8 subchords forced to d at span9. These follow from the pinned generic cap and strict diagonal-sum rules.

The independent implementations count140,343,636,767 full masks for steps3,4,5,6 respectively. The present rank exclusion uses only the first two,483 masks in total. The additional counts for5/6 are a census, not exclusions.

## Exact rank exclusion and explicit circle dependency

The adapted engines derive exactly66 unordered hull-pair variables from n=12. The unique diameter is fixed at rank9, the exact d-mask at rank8, and every other pair has upper bound7. Missing global ranks on the hull are allowed. Strict quadrilateral diagonal sums are propagated in all ten top-four-gap chambers, together with ordered-anchor SSS identifications. Chamber walls do not lose configurations: strict inequalities survive a sufficiently small order-preserving perturbation into an open chamber while equal ranks remain equal.

The circle routine detects cyclic isosceles trapezoids through equal diagonals and an equal opposite-side pair, and merges circle blocks only when they share at least three distinct strict hull vertices. It excludes a block of at least10 sites using the explicit nineteen-point exactly-nine counterexample circle cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, `Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md`. This is not a general prohibition on ten cocircular points.

Grouped search maintains mask intersections and unions, filters unsupported masks, and keeps both branches of each split. A surviving singleton remains unresolved. The exact selected ledger is:

| Diameter step | Full masks | Grouped visits | Residual chamber rows | Distinct terminal masks |
|---|---:|---:|---:|---:|
|3|140|134|0|0|
|4|343|634|26|13|

All13 terminal masks are rechecked in all ten chambers by fixed-mask rank search, in both traversal orders, with a2000-visit budget per chamber. Both orders close all130 chambers in2286 visits total. There are no cutoffs or surviving full words in the selected scope. A cutoff would remain open rather than count as a contradiction. The alternate order is a robustness check, not a separately implemented solver.

## Portable replay and source adaptation

Run `python3 verify.py`, using only standard-library Python and Node.js. It regenerates the four-type diameter census and all four independent counts, then regenerates and fully replays only the selected step3/4 masks and exact terminal union, comparing both terminal outputs byte-for-byte. The Node heap is limited to512MB and masks pass through stdin. Temporary files are cleaned.

The audited h14 unique-diameter generator and engines were adapted by changing n14 to n12, the grouped pair assertion91 to66, and the default hull parameter14 to12. The population is freshly seven nonextremes and the selected d-mask threshold is13. Arrays, SSS loops and pair indices are generated from n; no h14 variable count remains in a live assertion. `coverage-audit.md` records the prior-work check at the exact1042 review commit.

This is an exact classical computational proof, not Lean formalization. It does not exclude unique-diameter steps5/6.
