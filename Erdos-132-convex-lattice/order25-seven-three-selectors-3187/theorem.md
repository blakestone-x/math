# Order 25: three actual selections in a connected retained seven-path (3187)

**Theorem.** Let S be a set of 25 distinct planar points. Assume the graph of diameter pairs is one tree apart from its isolated vertices, and suppress only the original true leaves strictly intermediate in their diameter fans, retaining both extreme mates. If the resulting path has seven vertices and exactly three internal pivots have actual selecting isolates, then two distinct positive distances of S each occur on at most 25 unordered pairs. A selecting isolate is unit from two distinct actual diameter mates of the pivot, in units where the second-largest distance is one. The assertion counts all original pairs and allows pins, cuts and suppressed leaves. It does not treat four or five selected pivots, disconnected diameter forests or all sets of 25 points.

## 1. Reduction to three finite charts

Suppose fewer than two distances are rare. The diameter is rare by the edge count, so every other distance appears at least 26 times. There are 300 pairs, hence at most twelve distinct distances; [3162][eleven] excludes at most eleven. All consecutive distance ratios are at most two by [1319][ratio]. By [3184][gap], the minimum m is greater than D−1 and every actual displacement q is m. The general selected-fan part of [3185][radial] gives q>2/67 (not the conditional P8 upper bound). Putting K=1−D⁻², the standard near-intersection relation gives q<2(D−1)/√3 because the mate chord is strictly shorter than one. Thus D−1>√3/67>1/40, and (41/40)²>21/20 gives K>1/21.

Apply the original ledger of [3141 D, §§1–2][ledger]. Its unit count, permitted supports and pin-free exclusion use the common-minimum displacement already established here and are independent of the size of the palette. After the pin-free case, either A≥3+u (A original marked switches, u suppressed leaves), or both closing legs are unit and both ordinary isolates exist. Because A≤4, the first outcome is either the bare path with at least three switches (B) or exactly one suppressed leaf with all four original switches marked (A). The other outcome is C, with no omitted-leaf restriction. These are the respective coordinates and chart rosters of [3141 A][split], [3141 B][bare], and [3141 C][closing]. In each checker the diameter-normalized squared distances use 1 for the diameter and U=1−K for the physical unit. Wherever the prior chart enforces its conservative K lower bound via a dyadic interval endpoint, replace it by the outward floor of S/21, where S=2³² is the grid denominator. (In C this changes the upper endpoint for U.) Use a rank of at least 13 as the contradictory threshold: separated positive squared distances with endpoints e<l require a rank difference of at least the least j≥1 such that 4ʲe≥l.

## 2. Split-fan and both-closings cases

A preserves the three split-pivot charts (reversal covers the other two pivots), the original adjacent-spoke unit equations and the full-turn equality at the three chosen selectors. The partition of all closed boxes is proved by the interval scheme of [3141 A][split], with the modified rank ceiling and K bound.

C preserves the six chosen-triple representatives up to path reversal and the two closing-leg equalities. Strengthen its junction test: construct both signs from both actual active support pairs. Each ordinary isolate has distances to the ten previously measured sites in [d,U], where d=(m/D)², and the two ordinary isolates are distinct by their different active support pairs. For each of at most four sign pairs, also test their mutual distance against [d,U] and add that distance and both complete lists to one rank test. A failure to enclose a positive denominator does not reject a box. The check uses all four sign combinations conservatively, with tangency retained.

## 3. Bare-path completion

B preserves the five chart rows of [3141 B][bare]. A local rank of at least 13 rejects. Otherwise it attempts two finite upper bounds on the number of extra points. Since the original tree is bare, all 15 positions beyond the measured seven path vertices and three distinct selecting sites must be diameter-isolates.

**Fully bounded 12 ranks.** The procedure of [3141 B, §§2–3][bare] is used with rank ceiling 12 rather than 11. Downward and upward propagation uses all twelve ranks. When the lower-rank chain reaches twelve, each forced rank interval contains its corresponding actual squared distance. If four times the upper bound of the rank-two square is below 1, no external point can see both ends of a diameter at rank two. Keep the four choices of two anchors obtained by skipping a rank-two distance at a first endpoint. At both chosen anchors the possible radii are now squared ranks 1 and 3–11, with rank-two tests at the skipped endpoints. Every possible external point lies in some retained intersection rectangle. Intervals of nonpositive width are not required; each retained rectangle must have squared diameter strictly below the lower bound of rank one. Fourteen rectangles or fewer suffice. Any unknown/nonpositive divisor, room of excess diameter, or excess count defers this test.

**One unrepresented high radius.** This replacement covers the residual boxes where the first test cannot bound the missing ranks. Write d for the interval of the normalized minimum square as well as its exact value when unambiguous. Seek nine pairwise separated measured square intervals above 4 sup d, by sorting on upper endpoints and greedily extending a strict chain. These nine realized values and the minimum are ten distinct representatives. The next global distance above the minimum exists, and its square is at most 4d by the ratio bound. Its label is distinct from those ten. Thus at most one squared-distance label above 4 sup d can be outside the ten representatives. In particular, the code only applies the test when 4 sup d<1/4, so any normalized distance at least 1/2 has one of the nine known squared-radius values or an unrepresented value common to all such unknown large distances. The list C discards a representative only if its interval lies strictly above U's upper bound, since an extra point is a diameter-isolate. The radius list for known high distances intersects C with [1/4,sup U].

For an extra point choose one endpoint from each of the three disjoint diameters P₀P₁, P₂P₃ and P₄P₅ whose distance to it is at least 1/2 in diameter units, possible by the triangle inequality. For each of the eight triples:

* If at least two of its high radii are known, cover the two-circle intersections for every known radius pair at any pair of anchors. Let V=C−A and G=|V|² for a pair of anchors A,C. Their center-line coefficient is k=(G+r−t)/(2G) for squared radii r,t.
* If exactly one is known, center its circle at A. The other two anchors B,C are equidistant from the point. For V=C−B and G=|V|² the bisector equation gives k=(|C−A|²−|B−A|²)/(2G), where the point's displacement from A has projection kV on V.
* In either case the displacement is kV±√(r/G−k²) iV, where multiplication by i rotates by 90 degrees. Square roots with negative upper radicand exclude only that candidate.
* If zero are known, all three distances equal the same unknown high value. Solve the two linear equations 2v·w=|v|² and 2z·w=|z|² for the displacement w from the first anchor, with v,z its vectors to the other two anchors. An interval determinant containing zero defers the test rather than asserting no point.

For each candidate rectangle its distances to all ten known sites must lie in the original range [d,U]. If an interval intersects any known interval C, retain that possibility without assigning a rank. For all remaining intervals allow up to two common stabbing values: one at most 4 sup d, one arbitrary. Testing no first value and the lower endpoints at most 4 sup d is sufficient: if any subset is assigned the first value, replace that value by the largest lower endpoint of its subset. Remaining intervals must share a common value, tested by intersection. This intentionally overcounts possibilities. Every survivor must fit a room of squared diameter strictly below inf d. A new rectangle can be merged into a room if the axis-aligned bounding rectangle still meets that strict bound; otherwise it is a new room, or the test defers if there are already fourteen. Any successful cap allows at most fourteen extra points, in contradiction to the required fifteen. All duplicate tuples, overlapping rooms and impossible combinations only weaken the bound.

## 4. Exact cover

The scripts use integer closed outward intervals, retaining both children at each floor-midpoint split. A non-rejected box at the work, resolution or depth bound is an error, not an exclusion. The exact logged totals are:

| Family | Rows | Nodes | Largest depth | Unresolved |
|---|---:|---:|---:|---:|
| A: single split | 3 | 146,117 | 32 | 0 |
| B: bare and at least three marks | 5 | 48,785 | 26 | 0 |
| C: both closings and ordinary junctions | 6 | 245,384 | 36 | 0 |
| Total | 14 | 440,286 | 36 | 0 |

In B the first completion test counts at most six surviving rectangles when used; the second uses at most fourteen rooms. All three alternatives from the original ledger are therefore impossible under the supposed failure. This proves the theorem. □

**Reproduction.** With Python 3 and its standard library, run sha256sum -c 3187.sha256, then for each L in A B C run python3 -IB "$L.py" and compare stdout byte-for-byte with "$L.replay". An optional zero-based chart index is for targeted debugging, not the full replay. See [pinned antecedents](antecedents.tsv).

[ledger]: https://github.com/blakestone-x/math/blob/43a8d2dbbc817871d02ec5d3208349d7a8f5eef8/Erdos-132-convex-lattice/original-three-selected-seven-ledger-3141d/theorem.md
[split]: https://github.com/blakestone-x/math/blob/f7f255890ababbba4d8871c0acb5c1f028742910/Erdos-132-convex-lattice/three-minimum-selected-single-terminal-split-3141a/theorem.md
[bare]: https://github.com/blakestone-x/math/blob/5baefc31931ff69673389c86d7047f21cceb8adc/Erdos-132-convex-lattice/three-minimum-selections-bare-seven-completion-3141b/theorem.md
[closing]: https://github.com/blakestone-x/math/blob/b55c036204e6a1425620965f40c3b3eaa3a84d30/Erdos-132-convex-lattice/three-minimum-selections-ordinary-closings-3141c/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/f2d0c81e7fb9ad648718fe240ac0c3672cb069dd/Erdos-132-convex-lattice/order25-seven-below-gap-3184/theorem.md
[radial]: https://github.com/blakestone-x/math/blob/162d2e61a3bfafa53eee13eb4e0fbe031f0a0827/Erdos-132-convex-lattice/selected-eight-twelve-high-scale-3185/theorem.md
[eleven]: https://github.com/blakestone-x/math/blob/61e5f7e533238873670924465d281bde234b220f/Erdos-132-convex-lattice/eleven-label-connected-all-retained-orders-3162/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
