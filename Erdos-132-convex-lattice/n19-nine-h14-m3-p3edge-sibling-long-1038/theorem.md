# Fourteen hull vertices: sibling-adjacent P3 plus edge, all steps at least six

**Theorem.** No nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices has full diameter graph AB,AC,DE with BC the sole adjacent pair of active hull sites and all diameter steps at least six.

These are exactly the eight longer-step types of the twenty sibling-only-adjacency P3-plus-edge types in the generic182-type necessary three-diameter census. Their Python indices are134,135,136,137,138,139,140,141. The verifier selects the degree pattern[1,1,1,1,2], identifies the two diameter-tree leaves incident to the unique degree2 center, checks their pair is the sole active hull adjacency, and checks all diameter steps at least6. Independently written JavaScript counts all twenty sibling types; only the eight selected here are used. The twelve shortest-step5 sibling types and the nineteen fully separated types are disjoint earlier scopes, not added to the present search denominator.

The inherited cap, strict diagonal-sum and SSS framework is pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. Fresh off-hull capacity is proved below.

## Fresh off-hull bound six

Let the full diameter graph have precisely edges AB,AC,DE, with BC the only adjacent pair among the five active hull sites. Write Dmax for the diameter and d for the second-largest distance. Consider a nineteen-point exactly-nine-distance counterexample with fourteen strict hull sites, hence five nonextremes.

For every diameter-inactive site q, all other sites lie in the closed radius-d disk about q. A nonextreme p is strictly inside this disk by strict convexity: its convex-combination representation in hull vertices is nontrivial and uses distinct points. Thus any d-neighbor of a nonextreme must be among A,B,C,D,E; no two nonextremes are at d.

B and C have the unique diameter partner A, so a nonextreme p at d from either is outside conv(hull minus A), in the open ear at A. Similarly a d-neighbor of D lies in the open ear at E, and one of E lies in the open ear at D. Each ear is contained in the triangle of its tip and its two hull neighbors. The ears at A,D,E are pairwise disjoint: for nonadjacent tips X,Y, all three vertices of Y's ear triangle belong to hull minus X, so its triangle lies in conv(hull minus X), disjoint from the open ear at X.

Therefore no nonextreme can have both a B/C neighbor and a D/E neighbor, or both D and E. If it has both A and one of B,C,D,E as d-neighbors, it lies in one of the ears A,E,D respectively. All three vertices of each such ear triangle exclude B and C, because every active pair other than BC is nonadjacent. Every hull site except B,C lies in the radius-d disk centered A (A itself included). Strict convexity puts the nonextreme p strictly inside that disk, contradicting its A-contact. This excludes every double-neighbor pair except BC.

A BC double neighbor lies in the ear at A. The three consecutive vertices of that ear triangle all lie on the same open BC hull arc because neither B nor C is a hull neighbor of A. They therefore lie strictly on A's side of line BC. The two radius-d circles about B,C have at most one intersection in that open half-plane. Thus at most one nonextreme has d-degree two. No nonextreme has degree at least three since that would include a forbidden pair. Total off-hull d-incidences are at most5+1=6. There are no off-hull d-pairs between two nonextremes, so this counts pairs without duplication. At least20−6=14 d-pairs lie on the hull.

The same geometric argument gives off≤k+1 for k≥1 nonextremes, under the stated sole-BC-adjacency and inactive-disk premises. The numerical rank scope here is only n19,h14. No general local degree-two theorem is needed.

## Exact enumeration and rank exclusions

Enumerate every entire hull d-edge set of size at least14, not merely maximal sets. A disjoint noncrossing d/D pair requires both diagonals in D, and a disjoint noncrossing d/d pair requires at least one D diagonal. Diameter caps force rank8 proper subchords at span8 and rank9 at span9. Inactive-inactive d chords cross each diameter; their diameter-free caps have span at most9, and a span9 cap forces both near-full span8 subchords to d. Python generates all169975 full masks in the selected scope; independently written JavaScript counts agree for every graph after a dihedral canonical crosswalk.

The unchanged rank engines maintain91 pair variables, fixing precisely D to9 and the entire selected d-mask to8, with all remaining upper bounds7. They do not assume all nine global ranks occur on the hull. Strict diagonal sums are propagated in ten top-four-gap chambers, with ordered-anchor SSS equalities. Chamber walls lose no configuration because strict inequalities survive an arbitrarily small order-preserving perturbation to an open chamber, preserving equal ranks.

The only circle pruning dependency is the n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, `Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md`. Equal diagonals plus an equal pair of opposite sides imply a cyclic strict quadrilateral. Blocks sharing at least three distinct hull points merge. A circle containing at least10 sites is forbidden only in the counterexample context.

The grouped routine uses mask intersection and union bounds, filters unsupported masks, and exhaustively splits. It runs in consecutive chunks of at most10000 masks. All surviving singleton/chamber rows are recorded without treating them as contradictions. Their distinct full masks are passed to a fixed-mask terminal rank search, across all ten chambers, in both traversal orders. Each terminal has a2000-visit budget per chamber; a budget exit or a surviving full rank word would remain unresolved. The frozen receipts contain neither unresolved result after terminal replay. Alternate traversal is a robustness check, not a separately implemented mathematical solver.

The completed totals are169975 full masks,249436 grouped visits,3085 residual chamber rows and1402 distinct terminal masks. Both traversal orders close all14020 terminal chambers in397442 visits, with no cutoff and no surviving full rank word.

Exact per-type counts and complete grouped/terminal ledgers are in `summary.json` and gzip receipts. Every recorded residual full mask is included in both complete terminal traversals. This is an exact classical computational proof, not Lean formalization.

Run `python3 verify.py`. It regenerates the complete182-type graph census, selects exactly the eight graphs, compares separately implemented JavaScript counts, regenerates all full masks, replays every group chunk, reconstructs the exact distinct terminal union, and compares every terminal receipt byte-for-byte. Masks travel through stdin, with chunks of at most10000 and a512MB Node heap; temporary residual files and terminal input files are cleaned. Only Python's standard library and Node.js are required.

The separate `python3 index-census.py` replay proves the exact87-type P3-plus-edge census and39=19+12+8 partition in `scope-index.md`; its asserted output is saved in `index-census.txt`.

Transport note: the 32 original gzip ledger files are concatenated and stored losslessly in Base64 text parts. The verifier hashes the full bundle and checks each original compressed member before decompressing it. The source manifest records the upstream frozen files before transport.
