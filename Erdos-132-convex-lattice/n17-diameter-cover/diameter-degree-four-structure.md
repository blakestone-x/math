# Seventeen-point degree-four residual: crossing supports, trunk profiles, and finite extensions

This is a new **conditional structural reduction**, not a solution of the \(n=17\) Erdős–Pach #132 problem. In the remaining case assume a planar set of seventeen points with at most eight distances, diameter vertex-cover number at least four, and a degree-four diameter vertex \(O\). Where the diameter multiplicity upper bound ten is used, it is stated explicitly. The separate exclusion of larger degrees is not reproved here.

## 1. A three-edge matching and a seven-point crossing support

Normalize the diameter to one, \(O=0\), and denote its four neighbors by unit-circle points \(A_0,A_1,A_2,A_3\) with increasing arguments \(0=\alpha_0<\alpha_1<\alpha_2<\alpha_3<\pi/3\). Indeed, all angular differences have principal magnitude at most \(\pi/3\), so all four are in such a short closed arc. At equality \(O\) and the two ends would make an equilateral diameter triangle, and its vertices cover all diameter edges. To see the latter, all diameter endpoints are extreme and hence any endpoint not on that triangle is outside its convex hull. A segment with both endpoints outside cannot cross its three sides properly. The required crossing property of disjoint diameter segments is recalled below.

Any further point \(P\) has radius \(0<r<1\), and its argument \(\phi\) can be taken in \(I=(\alpha_3-\pi/2,\pi/2)\), by \(\cos(\phi-\alpha_i)\ge r/2>0\). The squared distances to the anchors are \(1+r^2-2r\cos(\phi-\alpha_i)\). An interior ray is strictly closer in angular deviation than at least one extreme ray, so an interior anchor cannot contact \(P\) at diameter one. A contact at \(A_0\) has \(\phi=\arccos(r/2)>\alpha_3\) (the other sign violates the inequality at the last ray). A contact at \(A_3\) is the reflected situation and has \(\phi<0\).

A diameter edge with both endpoints outside the star crosses both extreme spokes. In the interval \(I\), being on opposite sides of both spoke lines means one endpoint lies below the first ray and one above the last ray. Call such an edge a *true crossing*. In fact its line separates \(O\) from all four anchors: each extreme spoke crosses the edge strictly inside the spoke, and every intermediate unit anchor lies on the same side as the extreme anchors. For the last statement, write the line as \(n\cdot X=b>0\) with unit normal \(n\) directed away from \(O\). A unit vector at an intermediate argument has \(n\)-projection at least the smaller of the positive endpoint projections (cosine on the common positive interval). Across the arc, distance to the left endpoint is strictly increasing and distance to the right endpoint strictly decreasing. The respective farthest slots are the only possible unit contacts.

Put \(A_0\) on the left, \(A_3\) on the right, and all participating outside points on the side given by their arguments. Deleting \(O\) leaves a bipartite diameter graph \(H\): its edges are true crossings or the two possible types of contacts, and the two interior anchors are isolated. Every minimum cover of the original graph can include \(O\) without increasing its size, by replacing its leaf neighbors if needed, and hence \(\tau(G)=1+\tau(H)\). Thus \(H\) has a three-edge matching by König's theorem. At most two matched edges can touch the two extreme anchors, so at least one is a true crossing \(P Q\); among the three matched edges there are at least four distinct strictly monotone outside witnesses. This argument does not require knowing whether the original diameter graph contains an odd cycle.

The seven references \(O,A_0,A_1,A_2,A_3,P,Q\) are all diameter endpoints. A diameter endpoint \(X\) paired with \(Y\) is the unique maximizer of \((X-Y)\cdot(Z-Y)\) among the point set, since equality in the diameter and Cauchy bounds forces \(Z=X\). Therefore the seven references are in strict convex position, with no three collinear. Any two diameter edges that do not share an endpoint cross properly: their four endpoints are in strict convex position; if the edges were opposite sides of the quadrilateral, the sum of the two diagonals would strictly exceed their sum by the triangle inequality at the diagonals' intersection, contradicting the diameter. This also justifies the crossing assertions above.

## 2. Exact odd-trunk profiles when the diameter has multiplicity at most ten

Here is a short proof that any cycle in this straight diameter graph is odd. Give its vertices their convex circular order, and take three consecutive cycle vertices \(a,b,c\), consecutive along the graph cycle, not necessarily along the convex order. Let \(I_{ab}\) be the boundary arc between \(a,b\) not containing \(c\), and \(I_{bc}\) the arc between \(b,c\) not containing \(a\). These two open arcs are disjoint, and an edge disjoint from \(a,b,c\) crosses both \(ab\) and \(bc\) only if it joins the two arcs. The remaining path from the next cycle vertex after \(c\) to the one before \(a\) therefore alternates between the two arcs. Its first vertex belongs to \(I_{ab}\), since the edge from \(c\) crosses \(ab\); its last belongs to \(I_{bc}\), since its edge to \(a\) crosses \(bc\). For an even cycle this path has an odd number of vertices, which is impossible. This also handles a proposed four-cycle, where the first and last would be the same remaining vertex.

If an odd cycle \(C\) exists, no diameter edge can be disjoint from its vertices: such an edge would cross all its sides properly, an odd total, but both endpoints are outside the convex hull of the cycle vertices. The intersection parity of a segment with a closed polygonal curve is even when both endpoints are outside that convex hull, including for a self-intersecting polygonal curve (apply the mod-two winding number along the segment). A chord within \(C\), or an outside vertex adjacent to two vertices of \(C\), would create an even cycle by following the two complementary arcs of the odd cycle. Therefore the only other diameter edges are leaf edges incident to the odd cycle. The center \(O\) must lie on \(C\) because \(G-O\) is bipartite. Its only cycle neighbors are \(A_0,A_3\); its other two neighbors are leaves.

Let the number of diameter edges be \(m\le10\). Triangle is impossible, and an odd cycle uses two leaves at \(O\) in addition to its trunk edges, so only \(C_5,C_7\) are possible. To compute a leafed cycle's cover number, one may put all its leaf-support vertices \(S\) in a minimum cover by replacing their leaf children where necessary. The minimum is then \(|S|+\tau(C-S)\). For \(C_5\), it is at least four exactly when \(|S|\ge4\), or \(|S|=3\) and the two unsupported vertices are adjacent. For \(C_7\) the bare cycle already has cover number four. This gives the complete necessary profiles below; labels are fixed around the trunk with \(O\) distinguished (orientation not quotiented).

| Trunk | \(m\) | Leaf multiplicities on trunk vertices, sorted | Allowed labelings |
|---|---:|---|---:|
| \(C_5\) | 9 | \(2,1,1,0,0\), unsupported pair adjacent | 3 |
| \(C_5\) | 10 | \(2,1,1,1,0\) | 4 |
| \(C_5\) | 10 | \(2,2,1,0,0\), unsupported pair adjacent | 6 |
| \(C_7\) | 9 | \(2,0,0,0,0,0,0\) | 1 |
| \(C_7\) | 10 | \(2,1,0,0,0,0,0\) | 6 |

In particular, any degree-four case with \(m\le8\) is a forest, and \(m\ge7\) because \(H\) contains its three-edge matching. At \(m=7\), \(H\) consists of exactly those three matching edges, plus isolated vertices. Thus \(G\) consists of the degree-four star with zero, one or two extreme arms extended by a single edge, respectively three, two or one detached true crossing edges, and isolated vertices. In the \(C_5\) case the trunk edges besides the two incident at \(O\) are the two extreme contacts and their shared true crossing. In \(C_7\), the trunk after removing \(O\) is a five-edge path between the extremes, with the two contacts at its ends and three true crossings inside.

## 3. Exactly fourteen ordered angular regimes

Write the gaps as \(x,y,z>0\). The six candidate short angle differences are \(x,y,z,x+y,y+z,x+y+z\). They determine \(d\) distinct short chord lengths, since they lie in \((0,\pi/3)\). Up to reversing the anchors:

* \(d=3\) is exactly \(x=y=z\), one regime.
* \(d=4\) consists of \(x=z\ne y\) with the two orders of \(x,y\), or \((x,y,z)=(a,a,2a)\), three regimes.
* \(d=5\) consists of \(x=y\), with \(z/x\) in \((0,1),(1,2),(2,\infty)\), or \(z=x+y\) with \(x\ne y\) and the two orders of \(x,y\), five regimes.
* \(d=6\) has three distinct gaps and neither \(z=x+y\) nor \(x=y+z\). Orient \(x<z\). Then \(y\) is either largest (one order), or \(z\) is largest, with two orders of \(x,y\) each split by \(z=x+y\), five regimes.

These are exhaustive because the total \(x+y+z\) is unique, the two sums coincide exactly when \(x=z\), and a sum can equal a single gap only when it equals the third gap not used in that sum. If \(x\ne z\), the only possible two collisions simultaneously are one equal adjacent pair of gaps and its doubled sum equal to the third gap, giving the nonsymmetric \(d=4\) row. Each regime's exact order is in the checker. If analytic elimination is pursued, rational phases avoid trigonometric arithmetic: take \(t_i=\tan(\alpha_i/2)\), \(t_0=0\), \(0<t_1<t_2<t_3\), \(3t_3^2<1\). Anchors have coordinates \(((1-t_i^2)/(1+t_i^2),2t_i/(1+t_i^2))\), and squared chords \(4(t_i-t_j)^2/((1+t_i^2)(1+t_j^2))\).

For example, in a \(d=6\) regime the known squared palette is one and six nonunit chord levels; there is at most one novel squared level. For each directed true crossing \(P,Q\), an endpoint with no extreme contact has \(15\) all-old or \(80\) one-novel increasing patterns; an endpoint with a contact has \(20\) all-old or \(45\) one-novel patterns (then append the diameter in its final slot). Its novel position, if present, restricts the number of old nonunit levels below the novel level to a closed integer interval. When both endpoints use the novel level their intervals must meet. The exact product check gives:

| Contact flags \((P,Q)\) | Novel on neither | Novel on exactly one | Novel on both | Total |
|---|---:|---:|---:|---:|
| \((0,0)\) | 225 | 2,400 | 2,200 | 4,825 |
| \((0,1)\) | 300 | 2,275 | 1,500 | 4,075 |
| \((1,0)\) | 300 | 2,275 | 1,500 | 4,075 |
| \((1,1)\) | 400 | 1,800 | 975 | 3,175 |

Thus in each of the five generic angular regimes there are 16,150 coupled order-compatible profiles. These are still profiles, not geometric candidates. Each endpoint has at least three known incidences, so its coordinates are determined rationally in the three \(t_i\) by linear subtraction. A necessary geometric system includes the two absolute residual norms, known extra incidences, \(|P-Q|=1\), equality of the novel incidences if both endpoints use it, and the palette tests for their radial distances. The seven-reference method in the next section does not require the novel value to appear in the initial support.

## 4. Finite extra-point pool without choosing the novel lengths

For any fixed geometric seven-point crossing support, let \(L\) be its \(d\) squared chord labels together with one. A distance in \(L\) will be called old. Until a candidate is tested against the support, the values of up to \(7-d\) novel labels below one need not be specified. Any new point with two old incidences lies at a two-circle intersection, giving at most two points per assigned pair. Two equal distances to a pair of references put it on their perpendicular bisector; three equal incidences fix their circumcenter, since references are noncollinear. An old incidence and an equal pair give at most two line-circle intersections. Distinct perpendicular bisectors give at most one point. These are all exact and constructive.

If \(d=6\), a new point has at most two novel incidences among the four arc anchors: one circle against the unit circle has at most two intersection points, since the new point is not \(O\). Thus two old arc incidences suffice, giving at most \(2\binom42\,7^2=588\) generated positions independent of the novel label.

If \(d=5\), there must be at least one old arc incidence. Otherwise the four arc incidences use two novel values, with no triple equal (the circumcenter of three anchors is \(O\)), so the four anchors split into two equal-distance pairs. Their common perpendicular bisector would pass through \(O\), and an ordered short arc has two such reflected pairs only if \(x=z\), which is not a five-difference regime. A point with exactly one old arc incidence has a repeated novel pair among the other three. This gives \(2\binom42\,6^2+2\binom42\cdot2\cdot6=576\) generated positions, using either two old arc incidences, or the bisector of the chosen equal pair and an old radius from one of the two other anchors.

If \(d=4\), there are at most three novel labels. With two old incidences use two-circle intersections. With exactly one old incidence, among the other six at least two have the same novel value, so use line-circle intersections. With none old, among seven at least three agree, so use circumcenters. This gives the coarse cap \(2\binom72\,5^2+2\cdot7\binom62\cdot5+\binom73=2,135\) generated positions.

If \(d=3\), the same constructions cover every point with an old incidence and every point with at least one triple equal. If there is no old incidence or equal triple, the seven incidences must split as \(2+2+2+1\) among the four novel values. Any two distinct pair bisectors give a finite necessary reconstruction. If all three pair bisectors coincide, the unmatched reference is a singleton and the other six form three reflection pairs about an axis. A noncentral axis cannot pair two anchors, because the perpendicular bisector of two unit anchors contains \(O\). With no anchor-anchor pair all three pairs must match the three nonanchors to different anchors. In particular that would reflect \(P,Q\) to two anchors whose distance is strictly less than one, impossible. A central axis must fix \(O\) as the singleton, pair the four anchors among themselves, and interchange \(P,Q\). Thus the only moving residual is the short-arc bisector for the AP4 anchors with a symmetric true crossing. A point in this residual has all four novel values specified exactly by its distances to the reference support; the exceptional axis is not permission to vary independent metric labels.

In all finite pools, filter candidates by the actual distances to the seven references. Their incidence labels outside \(L\) must be contained in a common set of size at most \(7-d\) in a valid completion. A chosen group of additional points must additionally satisfy the same condition on mutual distances. This is a finite extension check once the support geometry is fixed; this note does not claim the set of geometric supports has been enumerated.

## 5. The AP4 moving axis admits at most one free continuous phase

For the exceptional axis just described, rotate so the four anchors have arguments \(-3u,-u,u,3u\) with \(0<u<\pi/18\), write \(P=(h,-1/2)\), \(Q=(h,1/2)\), and take one moving extra point \(R=(r,0)\). Here \(0<h<\sqrt3/2\), because the crossing chord meets the positive extreme spokes and its endpoints have radius below one. Also \(0<r<1\), because \(r\le0\) would either be \(O\) or have distance greater than one to an anchor, and radius one would add a fifth neighbor of \(O\). Its four distinct novel squared values, in an order not assumed increasing, are
\[
 T_0=r^2,\quad T_1=1+r^2-2r\cos u,\quad
 T_2=1+r^2-2r\cos 3u,\quad T_3=(r-h)^2+\tfrac14.
\]
The four old values are \(S_1,S_2,S_3,1\), where \(S_j=4\sin^2(ju)\). The increasing squared incidence values from \(P\) are \(F(\gamma)=\tfrac54+h^2-2h\cos\gamma+\sin\gamma\) at \(\gamma=-3u,-u,u,3u\).

**They cannot all be old.** If they were, their order would be \(S_1,S_2,S_3,1\). The middle difference \(F(u)-F(-u)=2\sin u\) would equal \(S_3-S_2=4\sin(5u)\sin u\), so \(u=\pi/30\), as \(5u<\pi/2\). But the outer difference \(2\sin(3u)<2/3\) would then have to equal \(1-S_1>8/9\).

**They cannot all be novel.** If they were, both \(T_1<T_2\) would occur. Their gap is \(4r\sin(2u)\sin u\), strictly smaller than the middle difference \(2\sin u\) and the upper difference \(2\sin u(\cos(2u)+2h\sin(2u))\). This follows from \(r<1\) and \(\tan(2u)<3/8\); the latter follows from \(2u<\pi/9<7/20\) and \(\tan t<t/(1-t^2/2)\). Therefore \(T_1,T_2\) must be the first two increasing incidence values. Equating their difference with the lower gap \(2\sin u(\cos(2u)-2h\sin(2u))\) gives
\[
 r+h=\tfrac12\cot(2u).
\]
Since \(r+h<1+\sqrt3/2=\tfrac12\cot(\pi/12)\), we have \(2u>\pi/12\). The tangent bound also gives \(r+h>4/3\), so \(|r-h|<2/3\) and \(T_3<25/36\). Meanwhile \(F(3u)\ge(\tfrac12+\sin 3u)^2>25/36\) since \(3u>\pi/8\) and \(\sin(\pi/8)>1/3\). Consequently the last two incidences must be \(T_3,T_0\). From \(F(3u)=T_0\) and \(F(-3u)=T_1\) obtain \(r\cos u=\tfrac12+\sin 3u>5/6\). Put \(c=\cos u\), \(s=\sin u\). Then \(r+c>5/6+9/10>\sqrt3>2h\). The equation \(F(u)=T_3\) would now imply
\[
 (r-c)(r+c-2h)=s+s^2.
\]
If \(r\le c\) the left side is nonpositive. If \(r>c\) it is less than \(2(1-c)\le2s^2<s+s^2\). Both are contradictions.

Thus some \(P\)-arc incidence is old and another is novel. For any fixed \(u\), prescribing one old incidence gives a quadratic in \(h\) and at most two choices. Prescribing a different novel incidence from that \(P\) to equal one of the four \(T_j\) gives a quadratic in \(r\) and at most two choices. There are at most thirteen old-index/label choices (the diameter is possible only at the farthest slot), and at most twelve novel-index/label choices after one old index is fixed. Hence there are at most \(13\cdot2\cdot12\cdot2=624\) candidates \((h,r)\) per fixed phase \(u\), before checking the other incidences. This is a one-phase reduction of the moving extension branch, not an exclusion.

**Replay.** Run `python diameter-degree-four-structure.py | diff -u diameter-degree-four-structure-replay.txt -`. The standard-library verifier checks all fourteen chamber sample orders, the leafed-cycle profiles, coupled pattern counts, and the rational constants used in the axial inequalities.
