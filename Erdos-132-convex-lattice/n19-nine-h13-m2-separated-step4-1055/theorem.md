# Thirteen hull vertices: separated diameter matchings cannot have a step-four edge

**Theorem.** A nineteen-point exactly-nine-distance Erdős–Pach132 counterexample with thirteen strict hull vertices and exactly two disjoint diameter pairs cannot have both (i) its four diameter endpoints pairwise nonadjacent in hull cyclic order and (ii) a diameter edge of shorter cyclic step four.

The exact excluded types, up to rotations/reflections, are

    {04,26}, {04,27}, {04,28}.

Other two-diameter matchings and the balanced two-edge star are not excluded by this packet. It does not close the full h13 branch.

## General contact bound for the h13 two-diameter matching

Let D>d be the largest two distances. In a counterexample each nondiameter length occurs at least20 times. Every inactive center has the entire configuration in its closed radius-d disk, so every nonextreme site lies strictly inside that disk by strict convexity. Thus d-neighbors of a nonextreme must be diameter endpoints, and a d-pair cannot join two nonextremes.

Each active vertex A has a unique diameter partner B. If a nonextreme Q satisfies |Q-A|=d, then Q is outside conv(H minus B): all retained hull vertices are in A's radius-d disk, and any nontrivial convex combination is strictly inside it. Q is distinct from every hull vertex. Therefore Q belongs to the ear at B, contained in the triangle formed by B and its two hull neighbors. The ear means conv(H) minus conv(H minus B); the reasoning allows nonextremes on original hull sides and does not silently assume strict interior position.

Ears at two nonadjacent hull vertices are disjoint. Indeed the ear triangle at C uses no vertex B if B,C are nonadjacent, so it is contained in conv(H minus B), which is disjoint from the ear at B. Since different active targets have distinct partners, all partner vertices corresponding to d-contacts of Q are pairwise adjacent. No three vertices of a thirteen-cycle are pairwise adjacent. Hence every nonextreme has at most two d-neighbors, and two contacts require adjacent partners.

The size-generic rank-nine cap bound limits a diameter cap span to ten, and a span-ten cap forces two additional diameter chords. Two diameter edges alone therefore force both spans at most nine, so each diameter has shorter cyclic step at least four.

For a fixed adjacent partner pair B,E with targets A,C, the diameter edges AB and CE cross and the cyclic order is A,C,B,E or its reverse. Thus B,E lie on the same open side of line AC. Neither target belongs to either partner's ear triangle: its own partner is at cyclic distance at least four; if it were adjacent to the other partner, that would place its own partner at distance at most two. Both ear triples therefore avoid A,C and are on the same open AC arc. The entire two triangles are strictly on that same side of line AC.

The radius-d circles centered at A,C have at most one intersection in this open half-plane (two intersections are reflected across AC, while tangency lies on AC). Thus every fixed adjacent partner pair can support at most one degree-two nonextreme. Let a be the number of adjacent unordered pairs among the four active hull vertices. There are six nonextremes, so

    off-hull d-pairs <= 6+a,
    hull d-pairs >= 14-a.

This is a fresh actual-population bound, not the h14 count. In particular a=0,1,2 respectively give hull thresholds14,13,12. Here a cannot exceed two: three adjacency edges on four vertices of a thirteen-cycle would force four consecutive active vertices, inconsistent with the minimum diameter step four. The computation below uses ONLY the a=0 sector, hence threshold14.

The ear mechanism is the same reusable argument as the earlier h14 matching proofs. The new assertions are its correctly scoped h13 population consequences and the three finite exclusions below; no novelty claim is made for the mechanism itself.

## Pinned generic proof inputs

Only the population-independent cap descent, strict quadrilateral sums and ordered-anchor SSS rules are inherited from commit bca87e43e3c0fd1560d83345fc525cd314965ecb, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`.

The explicit circle dependency is the [n19 exactly-nine circle cap9](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md). No n18 forest or unique-diameter hypothesis, no higher-hull population constant, and no incomplete search result is imported.

## Fresh census and every full d-mask

The generators use n=13 and regenerate the31 two-diameter graph types under the necessary cap/crossing restrictions. Exactly22 are disjoint matchings; their active-endpoint adjacency counts partition them as10 with a=0,9 with a=1 and3 with a=2. Among the ten a=0 types, exactly three contain a step-four diameter: the types printed in the theorem. Their Python generator indices are11,12,13. These indices are reproducible metadata, not substitutes for the exact edge lists.

Python and separately implemented JavaScript both enumerate every entire hull d-mask of size at least14 for the selected types, including all nonmaximal possibilities. Necessary constraints are:

- A disjoint noncrossing d-edge and D-edge require both quadrilateral diagonals to be D; otherwise their sum cannot strictly exceed D+d.
- Disjoint noncrossing d-edges require at least one diameter diagonal, by the same strict diagonal-sum inequality.
- Proper span-eight chords inside diameter caps are forced to rank at least eight; an additional span-nine diameter chord outside the complete diameter graph is forbidden.
- An inactive–inactive d-edge crosses each diameter, so neither cap contains a diameter. Its spans are at most nine, and a span-nine cap forces both near-full span-eight subchords to d.

The independent exact census and grouped receipts are:

| Diameter graph | Full d-masks | Grouped visits | Unresolved rows |
|---|---:|---:|---:|
|04,26|3416|290|0|
|04,27|7564|2412|0|
|04,28|9071|3024|0|

All20051 exact masks are covered, with5726 grouped visits and no residuals. No maximal-mask shortcut is used.

## Rank propagation and completeness

There are78 hull-pair variables. Exactly the prescribed two D-edges have rank9, the full d-mask has rank8, and all remaining pairs have upper bound7. Missing global ranks on the hull are allowed.

The pure JavaScript engine propagates strict quadrilateral sums over all ten chambers for the highest four ordered rank lengths and ordered-anchor SSS identifications. Chamber walls lose no realization: finitely many strict inequalities persist under a sufficiently small order-preserving perturbation of the palette into an open chamber, with equal labels kept equal.

Equal diagonals and one equal opposite-side pair give a cyclic strict quadrilateral. Circle blocks are merged only when they share at least three sites; no three strict hull vertices are collinear. A block of at least ten is excluded only by the pinned counterexample circle cap9.

Grouped search fixes the intersection of its current masks and permits their union, propagates necessary constraints, removes unsupported masks, and retains both groups in every split. A surviving singleton would be returned as an unresolved row, never counted as a proof. All three runs return an empty unresolved list in every chamber. There is no node budget, terminal rank search, or cutoff in this proof packet.

## Portable replay and scope

Run `python3 verify.py`. It freshly generates the31-type census and22-matching adjacency partition, identifies exactly the three selected types, compares independent full-mask counts, replays grouped propagation, verifies all receipts exactly and asserts zero unresolved rows. Python standard library and Node.js suffice. Each Node process has a512MB heap cap. One full-mask list is held at a time, at most9071 masks here and below the explicit100000-mask guard. Temporary generated files are removed automatically; no large full-mask expansion is packaged.

The remaining seven separated-endpoint types, all one-adjacency and two-adjacency matching types, and the balanced star remain outside this closure. This is an exact classical computational proof, not Lean formalization and not a solution of the general Erdős–Pach problem.
