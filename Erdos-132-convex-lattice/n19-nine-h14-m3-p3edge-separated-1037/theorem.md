# Fourteen hull vertices: a separated two-edge diameter path and an isolated diameter

**Theorem.** No nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices has full diameter graph P3 plus K2 with all five active hull vertices pairwise nonadjacent.

This is a19-type scoped exclusion, not all P3-plus-edge diameter graphs and not the entire h14 branch. The necessary generic three-diameter census has182 types; selecting degree multiset[1,1,1,1,2] and the pairwise nonadjacency of all active hull vertices gives exactly19. The exact selection is recomputed in the verifier, with Python indices36,37,38,40,41,42,43,57,58,61,62,63,73,75,122,150,152,153,154. Independent JavaScript graph and mark counting are cross-matched by dihedral canonical form.

The cap, strict diagonal-sum and SSS framework is pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. No transplanted h15 numerical population is used.

## Fresh off-hull bound six

Let the full diameter graph have precisely edges AB,AC,DE, with all five active hull sites pairwise nonadjacent. Write Dmax for the diameter and d for the second-largest distance. Consider a nineteen-point exactly-nine-distance counterexample with fourteen strict hull sites, hence five nonextremes.

For every diameter-inactive site q, all other sites lie in the closed radius-d disk about q. A nonextreme p is strictly inside this disk by strict convexity: its convex-combination representation in hull vertices is nontrivial and uses distinct points. Thus any d-neighbor of a nonextreme must be among A,B,C,D,E; no two nonextremes are at d.

B and C have the unique diameter partner A, so a nonextreme p at d from either is outside conv(hull minus A), in the open ear at A. Similarly a d-neighbor of D lies in the open ear at E, and one of E lies in the open ear at D. Each ear is contained in the triangle of its tip and its two hull neighbors. The ears at A,D,E are pairwise disjoint: for nonadjacent tips X,Y, all three vertices of Y's ear triangle belong to hull minus X, so its triangle lies in conv(hull minus X), disjoint from the open ear at X.

Therefore no nonextreme can have both a B/C neighbor and a D/E neighbor, or both D and E. If it has both A and one of B,C,D,E as d-neighbors, it lies in one of the ears A,E,D respectively. All three vertices of each such ear triangle exclude B and C, because the five active sites are pairwise nonadjacent. Every hull site except B,C lies in the radius-d disk centered A (A itself included). Strict convexity puts the nonextreme p strictly inside that disk, contradicting its A-contact. This excludes every double-neighbor pair except BC.

A BC double neighbor lies in the ear at A. The three consecutive vertices of that ear triangle all lie on the same open BC hull arc because neither B nor C is a hull neighbor of A. They therefore lie strictly on A's side of line BC. The two radius-d circles about B,C have at most one intersection in that open half-plane. Thus at most one nonextreme has d-degree two. No nonextreme has degree at least three since that would include a forbidden pair. Total off-hull d-incidences are at most5+1=6. There are no off-hull d-pairs between two nonextremes, so this counts pairs without duplication. At least20−6=14 d-pairs lie on the hull.

The same geometric argument gives off≤k+1 for k≥1 nonextremes, under the stated active-site nonadjacency and inactive-disk premises. The numerical rank scope here is only n19,h14. No general local degree-two theorem is needed.

## Exact enumeration and rank exclusions

Enumerate every entire hull d-edge set of size at least14, not merely maximal sets. A disjoint noncrossing d/D pair requires both diagonals in D, and a disjoint noncrossing d/d pair requires at least one D diagonal. Diameter caps force rank8 proper subchords at span8 and rank9 at span9. Inactive-inactive d chords cross each diameter; their diameter-free caps have span at most9, and a span9 cap forces both near-full span8 subchords to d. Python generates all127015 full masks in the selected scope; independently written JavaScript counts agree for every graph after a dihedral canonical crosswalk.

The unchanged rank engines maintain91 pair variables, fixing precisely D to9 and the entire selected d-mask to8, with all remaining upper bounds7. They do not assume all nine global ranks occur on the hull. Strict diagonal sums are propagated in ten top-four-gap chambers, with ordered-anchor SSS equalities. Chamber walls lose no configuration because strict inequalities survive an arbitrarily small order-preserving perturbation to an open chamber, preserving equal ranks.

The only circle pruning dependency is the n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, `Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md`. Equal diagonals plus an equal pair of opposite sides imply a cyclic strict quadrilateral. Blocks sharing at least three distinct hull points merge. A circle containing at least10 sites is forbidden only in the counterexample context.

The grouped routine uses mask intersection and union bounds, filters unsupported masks, and exhaustively splits. It runs in consecutive chunks of at most10000 masks. All surviving singleton/chamber rows are recorded without treating them as contradictions. Their distinct full masks are passed to a fixed-mask terminal rank search, across all ten chambers, in both traversal orders. Each terminal has a2000-visit budget per chamber; a budget exit or a surviving full rank word would remain unresolved. The frozen receipts contain neither unresolved result after terminal replay. Alternate traversal is a robustness check, not a separately implemented mathematical solver.

The complete counts are127015 full masks,131368 grouped visits,832 residual chamber rows and450 distinct terminal masks. All4500 terminal chambers close in56446 visits in each traversal order; there are no cutoff rows and no surviving full rank words.

Exact per-type counts and complete grouped/terminal ledgers are in `summary.json` and gzip receipts. Every recorded residual full mask is included in both complete terminal traversals. This is an exact classical computational proof, not Lean formalization.

Run `python3 verify.py`. It regenerates the complete182-type graph census, selects exactly the nineteen graphs, compares separately implemented JavaScript counts, regenerates all full masks, replays every group chunk, reconstructs the exact distinct terminal union, and compares every terminal receipt byte-for-byte. Masks travel through stdin, with chunks of at most10000 and a512MB Node heap; temporary residual files and terminal input files are cleaned. Only Python's standard library and Node.js are required.

Transport note: the 76 original gzip ledger files are concatenated and stored losslessly in Base64 text parts. The verifier hashes the full bundle and checks each original compressed member before decompressing it. The source manifest records the upstream frozen files before transport.
