# Common trapezoid products on the fourteen-hull, nine-diameter forest

Assume the 17-point eight-distance counterexample model and the [entering multiear second-distance census](https://github.com/blakestone-x/math/blob/93ab18357836bcf97b56e625b088e9bdc788e0c2/notes/Fathom-proof-batch-2026-12-10-834utc.md) for h=14 extreme vertices and m=9 diameter edges. The whole four-component diameter-forest case is impossible, independently of the nine-point-core classification and without enumerating any third-distance edges incident to nonextreme points. A companion census for all component counts leaves at most 1,227 hull d markings before fixing the hull t edges. This does not settle the other component counts by itself.

## Two tests with different numerical witnesses

Ranks 1,...,8 are strictly increasing lengths, 8 is the diameter, 7=d, 6=t. Use the top-four strict-sum rank chambers and the strict crossed-diagonal inequalities from the [preceding convex-quadrilateral chamber note](https://github.com/blakestone-x/math/blob/8974bf287285d7ed797af28eaf9b05bf4fcfac0b/notes/Fathom-proof-batch-2026-12-10-881utc.md). Its ten exhaustive open chambers are included in the checker. In particular, replacing a true length vector by a sufficiently close one is legitimate **only to pick an open sum chamber**: the original assignment to discrete ranks satisfies every strictly positive convex-quadrilateral sum inequality on that chamber because these inequalities have finite positive margins.

The product test below instead uses the ORIGINAL Euclidean lengths. It never asserts that a perturbation preserves product equalities. The same discrete rank assignment is a witness for both tests, possibly with different numerical vectors. Alternating the two rank-domain filters preserves this common discrete witness.

## Exact product identity and rank inversion

Suppose four strictly convex vertices A,B,C,D in cyclic order have equal diagonals AC=BD=b and equal opposite sides AB=CD=a. Reflect across the perpendicular bisector of AD: the reflection of B lies on the same side of AD as B and C, its distances to A,D are BD,BA, respectively, which are CA,CD. Distances to two distinct points fix one point in either open half-plane, so it is C. Therefore BC and AD are parallel bases of an isosceles trapezoid. For base lengths x=AD, y=BC and altitude H, one has
\[
a^2=H^2+(x-y)^2/4,\qquad b^2=H^2+(x+y)^2/4,\qquad xy=b^2-a^2>0 .
\]
The same holds with the opposite side pairs exchanged.

All trapezoids with the same *ordered* (diagonal rank, leg rank) thus have the same positive product P of the two base lengths. On the subset S of rank labels appearing as bases in those trapezoids, a rank r has a unique mate, namely the rank of P/length(r). This is a decreasing involution: list S in increasing order and match each entry with its reflected entry in that list. One central fixed rank is permitted. The unknown support S is one of the 255 nonempty subsets of the eight labels. This reverses ranks **on S**, not necessarily on all eight labels.

For each group of trapezoids whose four diagonal/leg ranks are already individually fixed, retain all supports that allow at least one base-rank pair in the current domains for EVERY occurrence. Empty support list rejects. For each base slot and each proposed rank require its partner's domain to contain the mate in at least one surviving support; tighten lower and upper endpoints to retain all supported values (interior holes may be kept). Repeat the quadrilateral bounds and product bounds until both are stable. The original support of any actual configuration passes all these tests, including when previously flexible domain entries become singletons. The checker omits comparison between different product groups and can omit groups of size one; these relaxations cannot reject an actual configuration.

## Results

At k=1,2,3,4,5, the earlier top-four sum sieve left respectively 2,011; 10,436; 8,809; 1,121; and 24 d markings. Adding the product test leaves respectively **353, 513, 353, 1, 7** d marks on **31, 101, 81, 1, 6** forest types. The entering 46,070 d marks were those of the multiear census; this fixed-point checker starts from them. The checker reports chamber counts separately from markings and forest types.

For k=4 the sole row has forest index 193, d-index 5, chamber 9 (all zero-based). Its nine diameter edges are 06, 17, 18, 29, (3,10), (3,11), (4,11), (4,12), (5,12). Its d edges in sorted pair notation are (0,5),(0,7),(1,6),(1,9),(2,8),(2,10),(3,9),(4,10),(5,11),(5,13),(6,12),(6,13). Exactly seven t chords are forced, viz. (0,8),(2,7),(2,11),(3,8),(3,12),(4,13),(7,13). Only (1,5),(1,10),(4,9),(5,10),(6,11) can in addition be t. All remaining non-diameter/non-d slots are strictly lower. For each of the 32 subsets of these five slots, fix the whole t layer and reapply the two elementary tests. All 32 reject. No lower bound was imposed on the number of hull t edges, and no assumption is made on exterior t witnesses.

Replay: `node verify-h14-trapezoid-products.cjs` (Node, no packages). The prior multiear and rank-chamber notes provide the entry and chamber derivations; both code paths are included here. A separate positive control tested every one of the 816 fourteen-subsets of regular polygons of orders 14 through 17: the true rank assignments survive at both partial upper layers tested, including tied chamber boundaries.