# Nineteen points, nine distances, thirteen hull sites: unique diameter must have balanced cap spans

**Theorem (scoped reduction).** In an n=19 exactly-nine-distance Erdős–Pach132 counterexample with thirteen strict hull vertices and a unique diameter AB, the two hull cap spans of AB must be six and seven. Equivalently, the two open hull chains between its endpoints contain five and six sites. This packet excludes the span pairs (4,9) and (5,8), not (6,7), not the other diameter multiplicities, and not the full h13 branch.

## Fresh population and geometric inputs

Let D>d be the largest two lengths. Every nondiameter distance has at least20 pairs. The six nonextreme sites are diameter-inactive. A nonextreme point cannot be a farthest point from another site (strict convexity of squared Euclidean distance), so any d-neighbor of a nonextreme must be one of the two diameter endpoints A,B. In particular nonextreme–nonextreme d-pairs are impossible.

No nonextreme can be at distance d from both A and B. Put their midpoint at the origin, A,B on the horizontal axis, and R²=d²-D²/4. Every diameter-inactive P satisfies |P|²<=R² by adding the two squared-distance inequalities to A and B. Existence of seventeen distinct inactive sites forces R>0. A common radius-d neighbor is (0,R) or (0,-R), respectively the unique highest or lowest site of the full set: all inactive sites lie in the radius-R disk and A,B have height zero. It would therefore be a strict hull vertex. Consequently each of the six nonextremes contributes at most one d-pair, and at least14 d-pairs lie in the hull.

We inherit only population-independent cap/diagonal/ordered-SSS lemmas from the audited framework at commit bca87e43e3c0fd1560d83345fc525cd314965ecb:

- [unique-diameter cap and midpoint framework](https://github.com/blakestone-x/math/blob/bca87e43e3c0fd1560d83345fc525cd314965ecb/Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md)
- [strict-convex rank/SSS framework](https://github.com/blakestone-x/math/blob/bca87e43e3c0fd1560d83345fc525cd314965ecb/Erdos-132-convex-lattice/n19-nine-h16-direct2-7-1020/theorem.md)

The new population is always six nonextremes and78 hull-pair variables. No n18 diameter uniqueness, forest assumption, h14 population constant, or incomplete search is imported. Counterexample circle cap9 is a separate necessary dependency from commit c0c62c26449a55f7cdfccd157c848d67cd617e17:

- [no ten cocircular sites](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md)

The size-generic cap descent bounds each unique-diameter cap span by nine (a span ten cap would force additional diameter chords). On thirteen hull sites the possible diameter types up to dihedral action are therefore (0,4),(0,5),(0,6). Both fresh generators independently recover exactly these three types.

## Complete second-distance masks for the two claimed types

For each diameter type enumerate every full hull d-mask of size at least14, not just maximal masks. The same necessary conditions are used as in the audited h14 unique-diameter implementation, regrown at n=13:

1. A d-edge disjoint from AB crosses it, by the strict quadrilateral diagonal-sum inequality.
2. For disjoint noncrossing d-edges, AB must be one of their diagonals.
3. Proper span8 subchords inside a diameter cap are d; a proper span9 subchord would be another diameter and is forbidden.
4. A d-edge between inactive hull sites crosses AB and neither of its caps contains both diameter endpoints. Each such cap is diameter-free and has span at most nine; at span nine its two near-full span8 chords are d.

Independent Python and JavaScript implementations give353 full masks for step4 and707 for step5. They also give1122 masks for step6, solely as a census; that third type is NOT claimed closed in this packet. The Python generator has a100,000-mask memory guard; the proof replay holds only one of the two claimed types at a time.

## Exact rank propagation and terminal closure

The rank engines regrow78 variables. AB is rank9, the entire exact d-mask rank8, all remaining pairs have upper bound7. Global ranks absent from the hull are allowed. Propagation uses strict quadrilateral diagonal-sum inequalities over all ten chambers for the highest four ordered ranks, ordered-anchor SSS, and certified circle merges. Chamber walls lose no realizations: all relevant strict inequalities persist under a sufficiently small order-preserving perturbation of the palette into an open chamber, preserving equal labels.

Equal diagonals plus an equal opposite-side pair in a strict convex quadrilateral imply an isosceles trapezoid and hence a circle. Such four-site blocks are merged only over at least three common sites (strict hull sites have no collinear triple); a block of at least ten contradicts the pinned circle cap. No broader geometric circle prohibition is assumed.

Grouped search fixes the intersection of candidate masks, permits their union, filters unsupported masks and explores both parts of every split. A surviving singleton is unresolved rather than excluded. Exact receipts:

| Diameter step | Full masks | Grouped visits | Unresolved chamber rows | Distinct residual masks |
|---|---:|---:|---:|---:|
|4|353|278|0|0|
|5|707|818|46|22|

The22 exact residual masks are reconstructed from the46 grouped rows. Each is exhaustively tested in all ten chambers, with2000 nodes allowed per chamber. All220 chambers close in10188 total visits, with no budget exits and no surviving rank words. Reversing the value order also closes all220 in10188 visits. This is an alternate traversal of the same rank propagator, not an independent implementation of that propagator; the census has independent implementations.

## Replay and limitations

Run `python3 verify.py`. It verifies all three diameter types and the independent census, freshly generates and closes all1060 masks in the two claimed types, reconstructs the22 terminal inputs, and compares forward/reverse receipts exactly. Node is restricted to512MB heap; temporary inputs are automatically removed. The portable packet contains no large generated full-mask expansion.

Balanced step6 remains open. Its bounded scouting outputs are deliberately outside this proof packet and provide no completeness claim. This is an exact classical computational reduction, not a proof-assistant formalization or a full h13 exclusion.
