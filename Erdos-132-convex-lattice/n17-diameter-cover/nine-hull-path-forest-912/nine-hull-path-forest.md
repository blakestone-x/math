# At nine hull vertices the diameter graph is a path forest

**Theorem.** In a hypothetical 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132) with \(h\) extreme points, \(h\ge9\) and the maximum diameter degree is at most \(h-7\). In particular nine extreme points force maximum diameter degree at most two. This conclusion is analytic given the pinned nine-point-core theorem. It does not need a diameter-type enumeration, a third-distance feasibility check, or the earlier individual branching-tree exclusions.

For comparison, the [earlier case-based degree-four closure](https://github.com/blakestone-x/math/blob/f826e617106a474780165bffa94c73c34770334b/Erdos-132-convex-lattice/n17-diameter-cover/degree-four-closure.md) and its cited higher-degree exclusions already give maximum degree three in the 17-point residual. The new numerical improvement here is at nine extreme points; at ten, the short lens proof independently recovers subcubicity. The formula for other hull sizes is not presented as a sharper bound than that earlier work.

## The middle-neighbor lemma

Let distinct points A, B and C lie on a circle of radius R centered at O. Suppose B lies strictly between A and C on their minor arc, of angle strictly less than π. For every point X other than O in the intersection of the two closed radius-R disks centered at A and C,
\[
 |X-B|<\max(|X-A|,|X-C|).
\]
Translate O to zero. The ray OB meets the segment AC in an interior point of that segment, of norm less than R. Thus B=uA+vC for some u,v>0 with u+v>1. Since |X−A| and |X−C| are at most R and |A|=|C|=R, the identities for squared distances give X·A and X·C at least |X|²/2>0. Consequently
\[
 X\cdot B=(u+v)\frac{u\,X\cdot A+v\,X\cdot C}{u+v}
 >\min(X\cdot A,X\cdot C).
\]
All three circle sites have the same norm, so this dot-product inequality is exactly the claimed strict distance comparison.

## Applying it to the hull

Write D for the diameter and d for the second-largest distance. A diameter endpoint is an extreme point: for each center the disk of radius D contains the whole configuration, and a nonextreme point, as a nontrivial convex combination of distinct extreme points, is strictly inside. In particular every distance from a nonextreme to any site is at most d. The radius-d disk about a nonextreme then contains the hull, so two nonextreme points are in fact at distance less than d by the same strict convexity argument.

Let I be the eight nonextreme points. The [nine-point-core result](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md) says that every nine-site subset determines at least seven of the configuration's eight distinct distances. For each hull vertex H, the nine sites I∪{H} therefore must realize d: they cannot realize D, and there is no inner pair at distance d. Thus every hull vertex has some d-neighbor in I.

Suppose O has three diameter neighbors. All diameter neighbors are extreme points, and their rays from the extreme point O lie in the closed hull angle of size strictly less than π. Label any three in angular order A,B,C. They are on the circle of radius D about O, and B is on the minor arc AC. For each X in I we have |X−A|,|X−C|≤d<D, so the lemma gives |X−B|<d. This contradicts the required d-neighbor of B. No degree-three vertex is possible.

## The bound for general hull order

If \(h<9\), there are at least nine nonextreme points, whose distances all fall strictly below \(d\); this already contradicts the nine-point-core theorem. Now suppose \(h\ge9\), and let an extreme point \(O\) have \(k\ge3\) diameter neighbors. Take the two outside rays as \(A,C\), and collect all \(k-2\) intermediate neighbors into \(M\). By the middle-neighbor lemma every distance from \(M\) to any nonextreme site is less than \(d\). For two distinct intermediate neighbors \(B,B'\), put them in the order \(A,B,B',C\) along the arc. Strict chord monotonicity below angle \(\pi\) gives
\[
 |B-B'|<|A-B'|<|A-C|\le D.
\]
Thus \(|A-B'|\le d\) and \(|B-B'|<d\). So \(M\) together with all \(17-h\) nonextreme points contains neither of the largest two distances and has at most eight sites. This gives \(17-h+(k-2)\le8\), or \(k\le h-7\). The bound is automatic for \(k\le2\).

## Remaining graph shapes at nine extreme points

An isolated hull vertex would have all hull vertices at distance at most d; strict convexity of its d-disk would then contradict its required inner d-neighbor. Thus all nine hull vertices are active. The [diameter-forest theorem at 17 points](https://github.com/blakestone-x/math/blob/b403d27c386b9fe33a8d787e85f968f0d684aae2/Erdos-132-convex-lattice/n17-diameter-cover/n17-diameter-forest-only.md) now makes their diameter graph a union of nontrivial paths. By the [no-three-cover theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md), its vertex cover has size at least four. A path on v vertices has minimum vertex cover floor(v/2), by its alternating-vertex cover and disjoint edges. If o is the number of odd-order paths, the total cover number is (9−o)/2. Hence o≤1; as their total order is odd, o=1.

The possible component-size lists are therefore contained in
\[
 (9),\ (7,2),\ (5,4),\ (5,2,2),\ (3,6),\ (3,4,2),\ (3,2,2,2).
\]
This is a necessary condition only. It does not show that any remaining path shape is realizable, nor does it exclude the whole nine-hull slice.

Run `python3 check-middle-neighbor.py` for exact integer-lattice controls on the middle-neighbor lemma. The geometric argument above is the proof.
