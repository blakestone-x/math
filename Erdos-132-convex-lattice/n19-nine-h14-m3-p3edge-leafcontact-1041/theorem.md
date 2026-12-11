# Fourteen hull vertices: sole leaf-to-matching contact in P3 plus edge

**Theorem.** No nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices has full diameter graph AB,AC,DE with B,D the sole adjacent pair among the five active hull sites.

This is exactly16 dihedral types, disjoint from the earlier39-type sector where no active adjacency except possibly BC was permitted. Within the generic182-type necessary three-diameter census,87 graphs are P3 plus K2. The verifier identifies the unique degree2 center, its two tree leaves, and the endpoints of the separate matching edge. It selects precisely those types whose only active adjacency joins a tree leaf and a matching endpoint. Python indices are35,39,44,45,46,47,56,60,65,66,67,72,74,115,149,151. Separately written JavaScript enumeration/counting matches by dihedral canonical form. The verifier also regenerates the earlier39-type predicate and checks disjointness directly.

The inherited cap, strict diagonal-sum and SSS framework is pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. The off-hull capacity is derived freshly for five nonextremes below. No generic local degree-two theorem or h15 numerical bound is imported.

## Fresh off-hull bound seven

Suppose the full diameter graph on fourteen strict hull vertices consists of AB,AC,DE, and the only adjacent pair among its five active hull vertices is B,D. Write d for the second-largest distance. Consider a nineteen-point exactly-nine-distance counterexample, with five nonextremes. Every nondiameter distance has at least20 pairs.

For every diameter-inactive site q, all sites lie in its radius-d disk. Strict convexity puts every nonextreme p strictly inside that disk, so every d-neighbor of p is one of A,B,C,D,E, and two nonextremes cannot form a d-pair.

A nonextreme p at d from B or C lies outside conv(hull minus A), since A is the unique diameter partner of B,C. Thus p lies in A's open ear, contained in the triangle at A and its two hull neighbors. Likewise p at d from D lies in E's open ear; p at d from E lies in D's open ear. A,D,E are pairwise nonadjacent, so their open ears are disjoint: the ear triangle at one uses only vertices of the hull with the other tip removed. Therefore double-neighbor pairs B/D,B/E,C/D,C/E,D/E are all forbidden.

If p is at d from A and B or C, then p lies in A's ear triangle. Its three vertices exclude B,C (both diameter neighbors of A are nonadjacent), so it lies in A's radius-d disk and its nonvertex points lie strictly inside. This excludes AB,AC. If p is at d from A,D, it lies in E's ear triangle. None of that triangle's vertices is B or C, because the only active adjacency is B,D, not an adjacency involving E. The same strict-disk argument excludes AD.

Only two d-double-neighbor pairs remain possible: BC and AE. Thus every nonextreme has d-degree at most two: any triple contains a forbidden pair.

A BC double neighbor lies in A's ear. Neither B nor C is A or a hull neighbor of A; the three consecutive vertices of A's ear triangle lie strictly on A's side of the chord line BC. Two radius-d circles centered B,C have at most one intersection in that open half-plane. Hence at most one nonextreme has pair BC.

An AE double neighbor lies in D's ear (because E's unique diameter partner is D). Neither A nor E is a hull neighbor of D: the sole active adjacency is BD, and DE is itself a diameter with nonadjacent endpoints. The three consecutive vertices of D's ear triangle therefore lie strictly on D's side of line AE. Two radius-d circles centered A,E have at most one intersection in this open half-plane. Hence at most one nonextreme has pair AE.

At most two of the five nonextremes have d-degree two, and the others have degree at most one. Thus off-hull d-pairs are at most5+2=7, with no double counting because none joins two nonextremes. At least20−7=13 d-pairs are on the hull. This proof does not invoke the generic local degree-two theorem and is distinct from the earlier off-six sector, which permits no active adjacency except possibly BC.

## Exact enumeration and rank exclusions

Enumerate every entire hull d-edge set of size at least13, not merely maximal sets. A disjoint noncrossing d/D pair requires both diagonals in D, and a disjoint noncrossing d/d pair requires at least one D diagonal. Diameter caps force rank8 proper subchords at span8 and rank9 at span9. Inactive-inactive d chords cross each diameter; their diameter-free caps have span at most9, and a span9 cap forces both near-full span8 subchords to d. Python generates all99034 full masks in the selected scope; independently written JavaScript counts agree for every graph after a dihedral canonical crosswalk.

The unchanged rank engines maintain91 pair variables, fixing precisely D to9 and the entire selected d-mask to8, with all remaining upper bounds7. They do not assume all nine global ranks occur on the hull. Strict diagonal sums are propagated in ten top-four-gap chambers, with ordered-anchor SSS equalities. Chamber walls lose no configuration because strict inequalities survive an arbitrarily small order-preserving perturbation to an open chamber, preserving equal ranks.

The only circle pruning dependency is the n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, `Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md`. Equal diagonals plus an equal pair of opposite sides imply a cyclic strict quadrilateral. Blocks sharing at least three distinct hull points merge. A circle containing at least10 sites is forbidden only in the counterexample context.

The grouped routine uses mask intersection and union bounds, filters unsupported masks, and exhaustively splits. It runs in consecutive chunks of at most10000 masks. All surviving singleton/chamber rows are recorded without treating them as contradictions. Their distinct full masks are passed to a fixed-mask terminal rank search, across all ten chambers, in both traversal orders. Each terminal has a2000-visit budget per chamber; a budget exit or a surviving full rank word would remain unresolved. Exactly one initial terminal mask remains unresolved at that budget. It is explicitly retained and rerun at20000 visits per chamber in both orders; both retries close all ten chambers in4130 visits. Only this complete retry, not the initial cutoff, justifies exclusion. Alternate traversal is a robustness check, not a separately implemented mathematical solver.

The exact totals are99034 full masks,112678 grouped visits,3902 residual chamber rows and1985 distinct terminal masks. Each initial traversal takes221165 visits with one cutoff mask; its complete retry adds4130 visits, covering all19850 terminal chambers in225295 visits per traversal including the retry.

Exact per-type mask counts, grouped visits, residual rows, distinct terminal masks and both traversal node totals are in `summary.json` and the gzip receipts. Every surviving grouped mask is retained for terminal checking. No cutoff or surviving full rank word is treated as an exclusion.

Run `python3 verify.py` using Python's standard library and Node.js. It regenerates all graphs, selects exactly16 and checks disjointness from the previous39, reruns independent JavaScript counting, generates every full mask, replays each grouped chunk, reconstructs the exact terminal union, and compares both initial terminal ledgers byte-for-byte, checks their unresolved sets match the explicit complete retry ledgers, and replays those retries byte-for-byte. Chunks have at most10000 masks and Node processes have a512MB heap limit. Masks travel by stdin, temporary residual/terminal files are cleaned. This is an exact classical computational proof, not Lean formalization. It does not close all87 P3-plus-edge types or the whole h14 branch.

Transport note: the 66 original gzip ledger files are concatenated and stored losslessly in Base64 text parts. The verifier hashes the full bundle and checks each original compressed member before decompressing it. The source manifest records the upstream frozen files before transport.
