# Nineteen points, nine distances, fifteen strict hull sites: unique diameter excluded

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine positive distances and fifteen strict hull vertices cannot have exactly one diameter pair.

This packet covers m_D=1 only. It does not claim the other h15 diameter multiplicities. The broad direct-rank scouting logs outside this packet are unfinished and are not used.

## Population and nonextreme second-distance capacity

Let AB be the unique diameter of length D, and d the second-largest distance. In a counterexample every nondiameter length occurs at least20 times. All other seventeen sites are diameter-inactive, so their radius-d disks contain the whole configuration. A nonextreme point lies strictly inside every such disk, by strict convexity of a disk. Thus each of its d-neighbors must be A or B, and a d-pair cannot join two nonextremes.

A nonextreme cannot have both A and B as d-neighbors. Place their midpoint at0 and A,B on the horizontal axis. Adding |P−A|²≤d² and |P−B|²≤d² shows that every inactive P satisfies |P|²≤R², where R²=d²−D²/4. If R=0, seventeen distinct inactive sites are impossible. The two potential common d-neighbors of A,B are (0,±R), each uniquely maximizing or minimizing vertical coordinate in the entire set, since A,B have height0. A common neighbor would therefore be a strict hull vertex. Each of the four nonextremes has at most one d-neighbor.

It follows that at least20−4=16 second-distance pairs lie among the fifteen hull sites. The independent generators confirm the same off-hull bound4; no inherited h16 population constant3 is retained.

## Complete diameter and second-distance masks

Use the established population-independent strict-convex rank-cap descent framework from [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md), pinned at commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`. Only their size-generic cap/diagonal/SSS lemmas are inherited, not their h16 census or population conclusions. With ranks1,…,9 a diameter cap has cyclic span at most10, and a span10 cap forces its two near-full span9 chords to be diameters. Uniqueness therefore bounds both AB cap spans by9. On fifteen sites the only choices up to dihedral symmetry are AB=(0,6) and AB=(0,7). The generators also independently recover these exact two choices from the general diameter graph constraints.

For each, enumerate the entire hull d-edge set, including all nonmaximal possibilities of size at least16. Necessary restrictions are:

* Every d-edge disjoint from AB crosses it. Otherwise the strict quadrilateral diagonal-sum inequality would require diagonal lengths totaling more than D+d, though both are at most d.
* Two disjoint noncrossing d-edges must have AB as a diagonal: without it both diagonals have length at most d, contradicting the strict sum inequality.
* A proper span8 subchord within a diameter cap is d. A proper span9 subchord would be another D and is forbidden.
* A d-edge between two inactive hull sites crosses AB, so neither of its caps contains both A and B. The cap has no D edge. Its span is at most9; at span9 its two near-full span8 subchords are both d.

Python and separately written JavaScript enumerate these necessary conditions, independently obtaining exactly705 masks for diameter step6 and972 for step7. These are all full masks, not a maximal-mask shortcut. A true geometric hull's exact d-edge set must be one of the1677 enumerated masks.

## Rank propagation and circle-cap dependency

The pure JavaScript engines construct exactly105 unordered hull-pair variables from n=15. The unique D has rank9, the full d-mask rank8, and all other pairs upper bound7. Missing global ranks on the hull are allowed. The engines propagate strict quadrilateral diagonal-sum inequalities in all ten chambers for the top four ordered ranks, together with the established ordered-anchor SSS identifications. The cap-descent and SSS framework is inherited; its numerical hull/population outcomes are not.

Chamber walls lose no configuration: strict inequalities remain true under a sufficiently small order-preserving perturbation of the global length palette into an open chamber, while equal ranks remain equal.

The new explicit dependency is the **counterexample circle cap9**, published in commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`:

[`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md),
[permanent source](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md).

A strict convex quadrilateral with fixed equal diagonals and one fixed equal opposite-side pair is an isosceles trapezoid and hence cyclic, by the SSS/isometry argument. The routine merges these four-point circles only when they share at least three distinct hull sites. No three strict hull vertices are collinear. It rejects only a resulting block of at least10 sites, invoking the pinned counterexample theorem. It does not prohibit such blocks for general nine-distance sets.

## Complete finite search and residual certificate

Grouped search fixes the intersection of its masks and permits their union. Propagation removes unsupported masks. At each split both groups are retained. A surviving singleton is explicitly unresolved; it is not treated as an exclusion.

The grouped receipts are:

| Diameter step | Full d-masks | Grouped visits | Unresolved graph/chamber rows |
|---|---:|---:|---:|
|6|705|354|0|
|7|972|1036|5|

All five unresolved rows have the same full16-edge d-mask, differing only in chamber labels3,4,5,8,9. Its edges are

    (0,6),(0,8),(1,7),(1,8),(1,9),(2,9),(2,10),(3,10),
    (3,11),(4,11),(4,12),(5,12),(5,13),(6,13),(6,14),(7,14).

The full-rank terminal fixes exactly this mask at rank8 and AB=(0,7) at9. It branches over every rank value of a chosen non-singleton interval. A full unexcluded rank word would return unresolved. There is **no node budget**. All ten chambers close in384 visits; thus in particular the five outstanding chambers close. Reversing the rank-value order also closes all ten chambers in384 visits. This is an alternate traversal, not an independent geometric implementation.

Every actual hull is covered by the original two-type/full-mask census and either a grouped contradiction or this complete terminal. Hence the unique-diameter sector is excluded.

## Portable replay

Run `python verify.py`. It regenerates both Python censuses, invokes the independent JavaScript count, reconstructs every full mask, replays all grouped searches and asserts their exact residual structure. It derives the terminal mask from those residuals, matches the recorded JSON input, and reruns both unbudgeted terminal traversals. All receipts are compared exactly. Temporary inputs are cleaned automatically.

The thirteen files are `theorem.md`, `generate.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `m1-terminal.json`, `grouped.txt`, `terminal.txt`, `alternate.txt`, `verify.py`, and `replay.txt`.

This is an exact classical computational proof, not a Lean formalization. It does not import any n18 uniqueness, n17 forest/nine-core, or n19 eight-distance diameter-cover restriction.
