# Strict diameter lens bound for nine-distance eighteen-point candidates

**Theorem.** Let 18 distinct planar points determine exactly nine distances and suppose that at most one distance occurs on at most 18 pairs. Write \(D>d\) for the largest two distances and \(A,B\) for the unique diameter pair. Then
\[
D<\sqrt3\,d,
\]
at most one other point is at distance \(d\) from both \(A\) and \(B\), and at least two of the 19 pairs at distance \(d\) avoid both diameter endpoints.

## Counts and the closed lens

By the planar diameter bound (Hopf–Pannwitz; see the [original problem and references](https://www.erdosproblems.com/132)), at most 18 pairs attain the diameter. Each of the other eight distances must therefore occur at least 19 times. Since there are 153 unordered pairs in total, the diameter is unique and each other count is exactly 19. Call the 16 points other than \(A,B\) *inactive*. There can be at most two inactive points at distance \(d\) from both diameter endpoints, by the intersection bound for two equal circles. So there are at most 18 pairs at distance \(d\) meeting \(A\) or \(B\). In particular an inactive pair at distance \(d\) exists.

Every inactive point belongs to the lens \(\overline B(A,d)\cap\overline B(B,d)\). By the parallelogram identity it lies in the closed disk of center \((A+B)/2\) and squared radius \(d^2-D^2/4\). The inactive pair at distance \(d\) therefore gives \(D\le\sqrt3\,d\).

## Why equality is impossible

Suppose \(D=\sqrt3\,d\). The lens is contained in a disk of radius \(d/2\). A pair separated by \(d\) in this disk must be antipodal on its boundary; for each of the two sites, the average of the squared distances to \(A,B\) reaches \(d^2\), hence both squared distances equal \(d^2\). These sites are exactly the two circle intersections \(P,Q\). The pair \(PQ\) is the only inactive pair at distance \(d\). Indeed the perpendicular bisector locates the same \(P,Q\) for every such pair. Thus all 18 possible spokes meeting \(A\) or \(B\) must occur: each inactive site is at distance \(d\) from at least one diameter endpoint, and only \(P,Q\) are on both circles.

Consequently the inactive sites lie on two closed short arcs from \(P\) to \(Q\), centered at \(A\) and \(B\) respectively. Each subtends angle \(\pi/3\), since \(D=\sqrt3\,d\) and the intersections lie on the perpendicular bisector. With \(P,Q\) counted on both arcs, the sum of the populations is 18. An arc with \(k\) sites contributes at least \(k-1\) distinct distances just from one endpoint: the chord length is strictly increasing in the angular separation over \([0,\pi/3]\). Since inactive pairs use only the eight nondiameter lengths, an arc has at most nine sites. Each arc therefore has exactly nine.

In fact both arcs have equally spaced sites. Write the angles from one endpoint as \(0=t_0<t_1<\cdots<t_8=\pi/3\). The eight positive differences \(t_i-t_0\) already give the entire palette of angular differences, because the chord function is injective here. Therefore the seven distinct positive differences \(t_i-t_1\) for \(2\le i\le8\) all belong to \(\{t_1,\dots,t_7\}\), and increasing order forces \(t_i-t_1=t_{i-1}\). It follows that \(t_i=i\pi/24\).

Now the two arc midpoints are among the sites. They lie on segment \(AB\) and are distance \((2-\sqrt3)d\) apart. The eight nondiameter distances, all realized on either arc, are \(2d\sin(k\pi/48)\) for \(1\le k\le8\). The midpoint distance is strictly between the second and third of these:
\[
2\sin(\pi/24)<\pi/12<11/42<4/15<2-\sqrt3
<3/10<2\sin(\pi/16).
\]
For the last inequality, use \(\sin(\pi/16)\ge (\pi/16)\cos(\pi/16)\), \(\pi>3\), and \(\cos(\pi/16)>\cos(\pi/6)>4/5\); the elementary rational bounds on \(\sqrt3\) are \(17/10<\sqrt3<26/15\). This contradicts the nine-distance palette and proves the strict lens bound.

In the strict case, the two intersections of the radius-\(d\) circles about \(A,B\) are spaced \(2\sqrt{d^2-D^2/4}>d\) apart. Both cannot be inactive sites because \(d\) bounds the distance between every inactive pair. There are therefore at most 17 spokes and at least two inactive pairs at distance \(d\), as stated.

**Hull consequence (exposed-neighbor observation).** Any common radius-d neighbor is an exposed vertex of the entire set. Put AB horizontally. The two possible neighbors are the top and bottom of the enclosing inactive disk. Either one, if present, uniquely attains the corresponding vertical extreme among inactive points, and A and B themselves have height zero. Hence each nonextreme site has at most one spoke. Moreover all d-neighbors of a nonextreme site must be A or B, since the radius-d disk about an inactive d-neighbor contains the entire set and strict convexity puts nonextreme sites strictly inside. If there are h strict hull vertices, at most 18−h pairs at distance d are off the hull, so at least h+1 such pairs are on the hull. This improves the earlier bound h by one.

**Crossing consequence.** Each inactive pair \(P,Q\) at distance \(d\) crosses the interior of \(AB\). The four sites must be in strict convex position: neither diameter endpoint can be a convex combination of the other three, and if \(P\) or \(Q\) is a nonextreme point of the four, strict convexity of the disk of radius \(d\) centered at the other inactive point gives \(|PQ|<d\). If the segments are then disjoint noncrossing sides, the sum of the diagonals strictly exceeds \(D+d\) by triangle inequalities at their intersection. But both diagonals are at most \(d\), a contradiction. In particular the diameter cannot lie on a supporting line of the point set. This supplement uses neither the strictness of the lens bound nor any computer search.

**Scope.** This excludes equality in the nine-distance diameter lens globally at 18 points. It does not by itself close any full hull size or the unrestricted problem.
