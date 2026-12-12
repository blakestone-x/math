# Thirteen hull vertices: a two-edge diameter star must be balanced

**Theorem.** Suppose a nineteen-point, exactly-nine-distance Erdős–Pach132 counterexample has thirteen strict hull vertices and exactly two diameter pairs sharing a vertex. Up to a rotation/reflection of the cyclic hull labels, its diameter graph must be

    {(0,6),(0,7)}.

This packet excludes the other eight two-edge star types. It does not exclude that balanced star, the disjoint two-diameter case, any higher diameter multiplicity, or the full h13 branch.

## Population-independent ear argument, with the actual population

Write the complete diameter graph as AB,AC, with D>d the largest two lengths. Every nondiameter distance occurs at least20 times. There are six nonextreme sites. Every diameter-inactive center has all sites in its closed radius-d disk. A nonextreme site is strictly inside such a disk by strict convexity (it is a nontrivial convex combination of hull sites). Therefore a nonextreme Q can have d-neighbors only among A,B,C, and there are no nonextreme–nonextreme d-pairs.

The population-independent rank-nine cap descent bounds each diameter cap span by ten; a span-ten diameter cap forces two further diameter chords. Since only two diameter pairs exist, both cap spans of either diameter are at most nine. On thirteen hull sites this forces each diameter's shorter cyclic step to be at least four. In particular neither B nor C is a hull neighbor of A.

If |Q-B|=d, then Q lies outside conv(H minus A): all retained hull sites are in B's radius-d disk, and a nontrivial convex combination is strictly inside it. Since Q is nonextreme, it cannot equal a retained hull site. Thus Q lies in the ear at A, contained in the triangle formed by A and its two hull neighbors. The same holds for a d-contact with C. Here the ear is the portion of conv(H) outside conv(H minus A); Q may lie on an original hull side, so this argument does not assume strict interior position.

All three vertices of A's ear triangle belong to A's radius-d disk: A has distance zero and its two hull neighbors are not B or C. Strict convexity gives |Q-A|<d for a nonextreme Q in that triangle. Thus a nonextreme cannot have both A and either leaf as d-neighbors. A degree-two nonextreme must contact B and C, and degree three is impossible.

The entire ear triangle at A is on the same open side of line BC as A. Its three consecutive hull vertices omit B,C and lie on the same open BC hull arc; strict convexity puts them in the same open half-plane. The two radius-d circles centered at B,C have at most one intersection in that open half-plane: two intersections are reflections across BC, and a tangency is on BC. Hence at most one nonextreme has two d-neighbors. Each of the other five has at most one. The total off-hull d-incidence count is at most

    6+1=7.

At least20-7=13 d-pairs must therefore lie on the hull. This is a fresh h13/n19 count. The geometric mechanism is the reusable ear proof previously used at h14, not an inherited h14 census or population bound.

## Pinned inputs and coverage audit

Only size-generic cap descent, strict quadrilateral sums and ordered-anchor SSS rules are inherited from commit bca87e43e3c0fd1560d83345fc525cd314965ecb, paths `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`.

The ear mechanism can also be compared with [the earlier h14 star proof](https://github.com/blakestone-x/math/blob/1b0bcbe7304fedf1315490e54f5e6efd940bc33c/Erdos-132-convex-lattice/n19-nine-h14-m2-stars-1028/theorem.md), but its numerical conclusion is not transferred.

The explicit circle dependency is the [n19 exactly-nine counterexample circle cap9](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md). The pinned1051 repository tree was checked before this work; it contained h13 unique-diameter closures but no h13 two-diameter closure. No n18 forest, unique-diameter assertion, or population-specific threshold is imported.

## Fresh complete census and exact scope

Both generators use n=13. They independently recover31 two-diameter graph types under necessary cap/crossing restrictions, including nine two-edge stars up to dihedral symmetry. The Python solver's canonical star indices are0,1,2,3,4,14,15,16,25. Index25 is the balanced graph {(0,6),(0,7)} and is deliberately outside the closed scope.

For each star, the generators enumerate every exact full hull d-mask of size at least13, not merely maximal masks. Necessary restrictions are the strict quadrilateral inequalities against each diameter and each other d-edge, forced span-eight cap subchords, forbidden additional span-nine diameter chords, and span-nine two-subchord implications for inactive–inactive d-edges. These are the audited size-generic conditions, regenerated from the thirteen-site cyclic order.

Independent Python and JavaScript counts agree. The eight closed types are:

| Diameter graph | Full d-masks | Grouped visits | Unresolved chamber rows | Distinct terminal masks |
|---|---:|---:|---:|---:|
|04,05|290|262|0|0|
|04,06|203|338|0|0|
|04,07|117|186|0|0|
|04,08|56|58|0|0|
|04,09|26|22|0|0|
|05,06|511|1288|210|81|
|05,07|288|1312|176|66|
|05,08|132|372|14|7|

Totals are1623 complete masks,3838 grouped visits,400 unresolved chamber rows and154 distinct terminal masks. The independent census also counts642 masks for the ninth star06,07; this is a census only, not a closure claim.

## Exact rank closure with explicit cutoff semantics

The engines construct78 hull-pair variables. Exactly the two diameter edges have rank9; the complete d-mask has rank8; all remaining pairs have upper bound7. Global ranks absent from the hull are allowed. Propagation uses strict diagonal-sum constraints in all ten chambers of the highest four rank lengths and ordered-anchor SSS identities. Chamber walls are covered by small order-preserving perturbations that preserve all finitely many strict inequalities and equal labels.

Equal diagonals plus an equal opposite-side pair force a cyclic strict convex quadrilateral. Circle blocks are merged only across at least three common vertices; no three strict hull vertices are collinear. A block of at least ten sites contradicts the pinned n19 circle cap9, rather than a general claim about arbitrary nine-distance sets.

Grouped searches preserve mask intersections/unions, remove unsupported masks and retain both groups at every split. Every surviving singleton becomes an explicit unresolved row. All400 rows and all154 exact masks are retained and regenerated by the replay.

For each terminal mask the exact d-edge set is fixed and all possible lower ranks are branched exhaustively. A full surviving word or node-limit exit is unresolved, never counted as a contradiction. The fixed terminal budget is20000 nodes per chamber. Every one of1540 terminal chambers completes with no surviving word or cutoff, in120754 total visits. Reversing the rank-value order also completes all1540 chambers in120754 visits. This is a traversal cross-check of the same geometric engine; the graph/mask census has separate Python and JavaScript implementations.

## Replay and open cases

Run `python3 verify.py`. It freshly regenerates the31 diameter types and nine-star selection, compares the independent census, regenerates and closes every mask of the eight claimed types, reconstructs all154 terminal inputs, and compares both complete terminal receipts. Only Python standard library and Node.js are needed. Each Node process has a512MB heap limit; one type's full masks are held at a time, below the explicit100000-mask guard, and temporary files are removed automatically.

The balanced star06,07 was separately scouted at a2000-node limit and had unresolved cases. Those unfinished logs are outside this packet, are not used as exclusions, and cannot be silently promoted to a full star theorem. Two disjoint diameters and larger diameter graphs remain outside scope. This is an exact classical computational reduction, not a Lean formalization.
