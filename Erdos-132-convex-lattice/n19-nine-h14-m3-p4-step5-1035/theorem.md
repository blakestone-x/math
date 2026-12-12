# Fourteen hull vertices: three-diameter paths of shortest step five

**Theorem.** A nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have exactly three diameter pairs forming a P4 whose shortest cyclic diameter step is five.

This is exactly sixteen dihedral graph types, disjoint from the previously excluded unique step-four path. The four P4 types with shortest step at least six are not included. No other three-edge graph family or full h14 closure is claimed.

## Complete scope and dependencies

The generic rank-nine cap bound forces every diameter step at least four. Independent Python and JavaScript implementations enumerate the necessary three-edge graphs satisfying disjoint-diameter crossing and step-four cap forcing. Python yields182 dihedral types,21 of which have degree multiset[1,1,2,2], hence are P4. One has shortest step4, sixteen have shortest step5, and four have shortest step6. The selected Python indices are4,24,25,26,27,30,34,49,50,51,52,55,59,69,70,76. The verifier recomputes the selection by graph degree and shortest step, never simply assumes this list. The independent JavaScript counter counts all twenty non-step-four P4 types; only the selected sixteen are used here. The four unused JS counts do not imply rank closure.

The inherited cap, strict diagonal-sum and ordered-anchor SSS framework is pinned at commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. Population bounds are derived freshly below.

## A fresh global off-hull bound eight for the path

Write the diameter path as A–B–C–E, with diameter length Δ, and d<Δ for the second-largest distance. Every diameter edge has cyclic step at least4, so its endpoints are nonadjacent hull vertices. There are five nonextreme sites, and every nondiameter length occurs at least20 times in the counterexample.

Every inactive site has a radius-d disk containing the whole configuration. Strict convexity puts each nonextreme X strictly inside each such disk. Hence X's d-neighbors must be among A,B,C,E, and no d-pair joins two nonextremes.

If |X−A|=d, then X lies in the open ear at B: all hull vertices other than the unique diameter partner B lie in A's radius-d disk, and a nontrivial convex combination of them lies strictly inside. This ear is contained in the triangle formed by B and its two hull neighbors. Similarly, |X−E|=d forces X into the open ear at C.

The open ears at B and C are disjoint, because B,C are nonadjacent. Thus X cannot have A,E both as d-neighbors. Moreover B's ear triangle excludes its two diameter neighbors A,C, so the triangle is contained in B's radius-d disk and its nonvertex points are strictly inside. Hence X cannot have both A,B as d-neighbors. The symmetric argument forbids C,E.

The only possible pairs of d-neighbors are therefore AC,BC,BE. They form a triangle-free graph, so X cannot have three d-neighbors: every three-element choice contains one of the forbidden pairs. Every nonextreme has d-degree at most two, without invoking the general degree-two theorem.

For an AC double neighbor, X belongs to B's ear. Both diameter chords BA and BC have nonadjacent endpoints, so neither A nor C is among B's two hull neighbors. The three consecutive vertices of B's ear triangle lie on the same open AC arc and hence strictly on B's side of line AC. Equal-radius d-circles centered at A,C have at most one intersection in that open half-plane. Thus at most one nonextreme has d-neighbor pair AC. Symmetrically, at most one has pair BE.

For pair BC, put B=(0,0), C=(Δ,0), and A=(x,y) with y>0. Since |A−B|=Δ and A≠C, x²+y²=Δ² and x<Δ. If the two radius-d circles have intersections, they are X_±=(Δ/2,±s), where s²=d²−Δ²/4. The candidate opposite A satisfies

    |X_−−A|²−d² = Δ(Δ−x)+2ys > 0.

This remains strict at tangency s=0. But a nonextreme is diameter-inactive, so its distance to A is at most d. The opposite candidate is impossible, leaving at most one double neighbor of B,C.

There are thus at most three degree-two nonextremes, one for each allowed pair. Among five nonextremes the total d-degree is at most5+3=8, with no off-hull pair double-counted. Hence at least20−8=12 d-pairs are on the hull. This proof applies to every diameter P4 at h14 directly and does not use a transplanted h15 population or the newer general local degree-two lemma.

## Exact enumeration and rank exclusions

Enumerate every entire hull d-edge set of size at least12, not merely maximal sets. A disjoint noncrossing d/D pair requires both diagonals in D, and a disjoint noncrossing d/d pair requires at least one D diagonal. Diameter caps force rank8 proper subchords at span8 and rank9 at span9. Inactive-inactive d chords cross each diameter; their diameter-free caps have span at most9, and a span9 cap forces both near-full span8 subchords to d. Python generates all130822 full masks in the selected scope; independently written JavaScript counts agree for every graph after a dihedral canonical crosswalk.

The unchanged rank engines maintain91 pair variables, fixing precisely D to9 and the entire selected d-mask to8, with all remaining upper bounds7. They do not assume all nine global ranks occur on the hull. Strict diagonal sums are propagated in ten top-four-gap chambers, with ordered-anchor SSS equalities. Chamber walls lose no configuration because strict inequalities survive an arbitrarily small order-preserving perturbation to an open chamber, preserving equal ranks.

The only circle pruning dependency is the n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, `Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md`. Equal diagonals plus an equal pair of opposite sides imply a cyclic strict quadrilateral. Blocks sharing at least three distinct hull points merge. A circle containing at least10 sites is forbidden only in the counterexample context.

The grouped routine uses mask intersection and union bounds, filters unsupported masks, and exhaustively splits. It runs in consecutive chunks of at most10000 masks. All surviving singleton/chamber rows are recorded without treating them as contradictions. Their distinct full masks are passed to a fixed-mask terminal rank search, across all ten chambers, in both traversal orders. Each terminal has a2000-visit budget per chamber; a budget exit or a surviving full rank word would remain unresolved. The frozen receipts contain neither unresolved result after terminal replay. Alternate traversal is a robustness check, not a separately implemented mathematical solver.

The completed totals are130822 full masks,117498 grouped visits,4379 residual chamber rows, and2908 distinct terminal masks. All29080 terminal chambers close in224472 visits in each traversal order, with no cutoff and no surviving full word.

Exact per-type masks, grouped visits, residual-row counts, terminal masks, and both terminal traversal counts appear in `summary.json`. The full portable verifier regenerates every graph/mask, replays every grouped chunk, reconstructs precisely the terminal union, and compares each complete terminal receipt byte-for-byte. Counts from the old step-four path or other P4 families are not added.

## Replay

Run `python3 verify.py` with standard-library Python and Node.js. Each process has a512MB Node heap limit; masks travel by stdin and batches contain at most10000 masks. Intermediate residual files and terminal inputs are temporary and cleaned. The frozen compact data use gzip, with no generated giant mask files. This is an exact classical computational proof, not Lean formalization.

Transport note: the 64 original gzip ledgers are concatenated and stored losslessly in Base64 text parts. The verifier hashes the full bundle and checks each original compressed member before decompressing it. The source manifest records the upstream frozen files before transport.
