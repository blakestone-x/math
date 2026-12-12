# Nineteen points, nine distances, fourteen strict hull sites: unique diameter excluded

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have exactly one diameter pair.

This packet covers m_D=1 only. It does not claim the other h14 diameter multiplicities. The broad direct-rank scouting logs outside this packet are unfinished and are not used.

## Population and nonextreme second-distance capacity

Let AB be the unique diameter of length D, and d the second-largest distance. In a counterexample every nondiameter length occurs at least20 times. All other seventeen sites are diameter-inactive, so their radius-d disks contain the whole configuration. A nonextreme point lies strictly inside every such disk, by strict convexity of a disk. Thus each of its d-neighbors must be A or B, and a d-pair cannot join two nonextremes.

A nonextreme cannot have both A and B as d-neighbors. Place their midpoint at0 and A,B on the horizontal axis. Adding |P−A|²≤d² and |P−B|²≤d² shows that every inactive P satisfies |P|²≤R², where R²=d²−D²/4. If R=0, seventeen distinct inactive sites are impossible. The two potential common d-neighbors of A,B are (0,±R), each uniquely maximizing or minimizing vertical coordinate in the entire set, since A,B have height0. A common neighbor would therefore be a strict hull vertex. Each of the five nonextremes has at most one d-neighbor.

It follows that at least20−5=15 second-distance pairs lie among the fourteen hull sites. The independent generators confirm the same off-hull bound5; no inherited higher-hull population constant is retained.

## Complete diameter and second-distance masks

Use the established population-independent strict-convex rank-cap descent framework from [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md), pinned at commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`. Only their size-generic cap/diagonal/SSS lemmas are inherited, not their h16 census or population conclusions. With ranks1,…,9 a diameter cap has cyclic span at most10, and a span10 cap forces its two near-full span9 chords to be diameters. Uniqueness therefore bounds both AB cap spans by9. On fourteen sites the only choices up to dihedral symmetry are AB=(0,5), AB=(0,6), and AB=(0,7). The generators also independently recover these exact three choices from the general diameter graph constraints.

For each, enumerate the entire hull d-edge set, including all nonmaximal possibilities of size at least15. Necessary restrictions are:

* Every d-edge disjoint from AB crosses it. Otherwise the strict quadrilateral diagonal-sum inequality would require diagonal lengths totaling more than D+d, though both are at most d.
* Two disjoint noncrossing d-edges must have AB as a diagonal: without it both diagonals have length at most d, contradicting the strict sum inequality.
* A proper span8 subchord within a diameter cap is d. A proper span9 subchord would be another D and is forbidden.
* A d-edge between two inactive hull sites crosses AB, so neither of its caps contains both A and B. The cap has no D edge. Its span is at most9; at span9 its two near-full span8 subchords are both d.

Python and separately written JavaScript enumerate these necessary conditions, independently obtaining exactly628 masks for diameter step5,1074 for step6, and1438 for step7. These are all full masks, not a maximal-mask shortcut. A true geometric hull's exact d-edge set must be one of the3140 enumerated masks.

## Rank propagation and circle-cap dependency

The pure JavaScript engines construct exactly91 unordered hull-pair variables from n=14. The unique D has rank9, the full d-mask rank8, and all other pairs upper bound7. Missing global ranks on the hull are allowed. The engines propagate strict quadrilateral diagonal-sum inequalities in all ten chambers for the top four ordered ranks, together with the established ordered-anchor SSS identifications. The cap-descent and SSS framework is inherited; its numerical hull/population outcomes are not.

Chamber walls lose no configuration: strict inequalities remain true under a sufficiently small order-preserving perturbation of the global length palette into an open chamber, while equal ranks remain equal.

The new explicit dependency is the **counterexample circle cap9**, published in commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`:

[`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md),
[permanent source](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md).

A strict convex quadrilateral with fixed equal diagonals and one fixed equal opposite-side pair is an isosceles trapezoid and hence cyclic, by the SSS/isometry argument. The routine merges these four-point circles only when they share at least three distinct hull sites. No three strict hull vertices are collinear. It rejects only a resulting block of at least10 sites, invoking the pinned counterexample theorem. It does not prohibit such blocks for general nine-distance sets.

## Complete finite search and residual certificate

Grouped search fixes the intersection of its masks and permits their union. Propagation removes unsupported masks. At each split both groups are retained. A surviving singleton is explicitly unresolved; it is not treated as an exclusion.

The grouped receipts are:

| Diameter step | Full d-masks | Grouped visits | Unresolved chamber rows | Distinct residual masks |
|---|---:|---:|---:|---:|
|5|628|270|0|0|
|6|1074|1074|38|18|
|7|1438|2958|392|104|

All3140 full d-masks are covered. The430 outstanding chamber rows have122 distinct full d-masks, which are reconstructed from those rows and recorded in `terminal-inputs.json`. No mask is discarded by being nonmaximal. For each residual mask the terminal engine fixes its entire d-edge set at8, the unique AB at9, and every other upper bound at7. It exhaustively branches over all values in the chosen non-singleton interval. An unexcluded full rank word or a node-budget exit is unresolved, never a contradiction.

The terminal run uses a2000-node limit per chamber. All122 masks close in all ten chambers, not merely their outstanding ones, using37,786 visits total with no unresolved cases. Reversing the value order independently completes all1220 terminal chambers in the same37,786 visits. This is an alternate traversal of the same exact geometric engine, not a separately implemented rank propagator. Independent implementations are used for the diameter/mask census.

The complete coverage of every exact mask, followed by complete terminal closure of every grouped residual, excludes the unique-diameter sector. The initial broad unmarked and rank8-first exploratory runs outside this packet had budget cutoffs; none of those runs is used in this proof.

## Portable replay and resource bound

Run `python3 verify.py`. Only Python's standard library and Node.js are needed. The command freshly generates all three diameter types and all3140 masks, compares the independent JavaScript census, replays grouped propagation, reconstructs and checks all122 exact terminal inputs, and reruns both bounded terminal traversals. All receipts are compared exactly, including fixed visit counts. The complete command was executed successfully after freezing the inputs and receipts.

Masks are held in memory one diameter type at a time, with an explicit100,000-mask guard; the largest actual set is1438. Only122 tiny terminal input files are written inside a cleaned temporary directory. Each Node process has a512MB heap limit. No large d-mask expansion is stored on disk.

The source, theorem, independent census, compact terminal inputs, exact grouped/terminal/reverse receipts, full replay output and per-file manifest form the portable packet. The threshold and terminal budget are fixed and verified. This is an exact classical computational proof, not a Lean formalization, and only excludes h14,m_D=1. It imports neither n18 uniqueness nor a forest, diameter-cover or degree hypothesis.
