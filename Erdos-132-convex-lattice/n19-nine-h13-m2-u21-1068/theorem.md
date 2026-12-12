# Complete h13 diameter matching {05,27}

**Theorem.** A nineteen-point exactly-nine-distance Erdős–Pach132 counterexample with thirteen strict hull vertices cannot have exactly diameter pairs {0,5} and {2,7}, up to rotations and reflections of the cyclic hull labeling. This excludes one complete diameter-graph type, not the other separated matchings or the full h13 branch.

The four active endpoints are pairwise nonadjacent. Each of the six nonextremes has at most one second-distance contact, by the disjoint-partner-ear argument: if Q is at second distance d from A, whose unique diameter partner is B, then Q lies outside conv(H minus B), since all those retained hull vertices lie in A's closed radius-d disk and strict convex combinations lie strictly inside. Ears of nonadjacent hull vertices are disjoint because the other ear's three vertices all remain after deleting B. Nonextreme d-neighbors are active, by strict convexity of every inactive site's radius-d disk, and no two nonextremes are at d. Thus at most6 d-pairs lie off hull and at least14 lie on hull.

## Exact exhaustive split

The generic n13 graph census gives this graph index21. `generate.py` enumerates all13693 necessary entire d-masks of size at least14, not only maximal masks. Full-mask conditions are strict quadrilateral diagonal-sum inequalities, diameter-cap span descent and the forced subchords of inactive–inactive d-edges. The generator and grouped engine are byte-identical to the audited h13 separated-minspan4 sources. A separate Python/JavaScript census of the new minspan5 scope is supplied in the companion49-mask packet; its count here is13693 in both implementations.

Grouped exact rank propagation on all ten highest-rank chambers takes21310 visits and yields61 unresolved mask/chamber rows, representing31 distinct complete d-masks. Every one is accounted for:

* Fifteen stored masks have explicit two-point diameter covers and surviving d-cycles C9. Deleting the two cover points from the FULL19-site set leaves17 points with at most8 distances and diameter C9. The [population-free global C9 theorem](../diameter-c9-global-sharp-1064/theorem.md) bounds these by12 and gives a contradiction.
* The other16 masks close by complete terminal rank search in all160 chambers at the fixed200-node-per-chamber budget. Both forward and reverse traversal give2526 visits and zero unresolved chambers. A budget exit or fully assigned noncontradictory word would be returned unresolved, never interpreted as contradiction.

All15 analytic masks also appear in the companion49-mask result; they are not an additional disjoint count. The earlier bounded scouting run had only two true cutoff masks for this type, both among these15. The proof uses the complete31-mask split, not just those two cutoffs.

## Rank constraints and circle rules

There are78 hull-pair variables. The two prescribed D-edges have rank9, each exact d-mask edge has rank8, and every other pair has upper bound7. Missing global ranks on the hull are allowed. The inherited population-free cap descent and strict quadrilateral-sum propagation operate in ten chambers for the four highest ranks. Chamber walls lose no realization: the finitely many strict inequalities persist under a sufficiently small order-preserving perturbation, with equal rank labels kept equal. Ordered-anchor SSS identifications use the strict cyclic-side information and enforce equal corresponding distances.

The terminal engines are byte-identical to the audited n12 circle engines and receive n=13 as input; the propagated pair array is explicitly checked against n(n−1)/2=78. Their circle predicate uses only these necessary facts:

1. Three or more equal-distance neighbors of a site lie on a circle; their center is not included automatically.
2. Equal diagonals plus one equal opposite-side pair of a strict quadrilateral imply it is cyclic.
3. Circle blocks sharing three distinct hull points merge, since those points are noncollinear.
4. Within a circle, no point has three same-positive-distance neighbors on that circle.
5. An outside site at one fixed distance from three circle-block sites is their unique circumcenter. Two different centers, or one center certified at two different radii, contradict uniqueness.
6. A block with at least10 points contradicts the explicit n19 exactly-nine [circle cap9](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md).

No experimental circumcenter-domain narrowing rule is used. The grouped engine uses only its older equal-diagonal cyclic-quadrilateral rule and the same cap9. A contradiction-free complete rank assignment is returned open, so absence of such assignments is necessary exclusion, not a claim that every surviving rank word is geometrically realizable.

The generic rank inputs were established at commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. Only their population-independent cap, quadrilateral and SSS facts are used, not a higher-hull off-population bound. The global C9 and circle cap9 theorems are explicit dependencies.

## Portable replay

Run `python3 verify.py` with Python3 and Node.js. It regenerates all13693 masks, checks exact raw membership and every cover/cycle, freshly reruns grouped propagation and byte-compares its full61-row receipt, derives all31 terminal masks from those rows, verifies the literal15+16 partition, and reruns both terminal traversal orders. All temporary generated files are removed automatically; the Node grouped process is capped at512MB and no large mask expansion is packaged. `replay.txt` is the saved full fresh replay. The reverse order is a traversal check, not an independent arithmetic implementation. This is a classical exact computational exclusion, not Lean formalization.
