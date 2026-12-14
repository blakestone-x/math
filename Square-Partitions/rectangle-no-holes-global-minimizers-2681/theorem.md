# No geometric holes in global relative-perimeter minimizers of a rectangle (2681)

Let \(Q\) be an open rectangle, and prescribe any finite positive labeled area vector summing to \(|Q|\). A partition's perimeter is the sum of its **internal** interface lengths, counted once (equivalently, half the sum of the relative perimeters). Wall length is not counted. Partitions are considered modulo null sets, and we consider the regular representatives of minimizers given by the [rectangle regularity theorem, 2673][reg].

**Theorem.** For any global perimeter minimizer at the prescribed label areas, every connected geometric chamber is an open Jordan disk, and the interface graph augmented by the rectangle wall is connected. In particular no full circular interface component remains isolated in the interior. A label may still have several disconnected geometric chambers; no claim about that fragmentation, enumerating the topologies, or identifying the global minimizer is made.

More generally, a regular finite partition with a geometric chamber containing a hole cannot be a **strict** fixed-area local minimizer in measure. The non-strict statement here is for global minimizers; moving far enough to first collision does not prove the corresponding statement for all non-strict local minimizers.

## 1. Start with an actual Jordan hole

In a regular finite network of the kind in 2673, the boundary of each connected geometric chamber \(C\) is a finite union of disjoint simple Jordan cycles, including its possible wall portions. At an interior triple \(C\) can occupy only one of the three distinct local sectors; at a regular wall tip it occupies one interior sector, so one internal edge and one wall segment are paired; at a rectangle corner its boundary uses two wall segments. Consequently every boundary vertex of \(C\) belongs to a single boundary cycle with two incident half-edges of that chamber, and there are no further intersections or common vertices between its cycles. If there is more than one cycle, connectedness of \(C\) implies that some inner cycle \(J\) surrounds a Jordan hole \(H\) with \(C\) on its exterior. The hole closure is compact in \(Q\): its inner cycle cannot run along a wall, since the non-\(C\) side of any wall segment includes the exterior of the rectangle, whereas \(H\) is bounded away from the exterior. Nor can it meet the wall only at a point, because a boundary cycle through a regular tip or corner also uses a positive wall segment.

Let \(i\) be the label of \(C\). The graph inside \(\overline H\), including \(J\), will be denoted \(K\). It may include several labels and components of the same label, including possibly occurrences of label \(i\) inside the hole. Temporarily fill \(H\) with label \(i\); let \(G\) be the remaining internal interface graph, omitting \(K\). This step is only to describe a rearrangement; it is not the final comparison with incorrect volumes. Along \(J\) all other incident network arms point into the hole, since locally the exterior sector there belongs to \(C\). Thus no arm in \(G\) ends on \(J\). The filling makes \(U=C\cup J\cup H\) an open geometric region of label \(i\). Indeed \(J\) is disjoint from the other chamber boundary cycles and has \(C\) on its outer side. Since \(\overline H\) is compact in \(U\), it has strictly positive distance from \(\mathbb R^2\setminus U\). Furthermore \(\operatorname{int}\overline U=U\): each boundary point of \(U\) has an exterior open sector or a point of the exterior of the rectangle arbitrarily close, by regularity of the unchanged network and walls. In particular there are no slits or isolated non-phase points in this boundary.

## 2. Translate the entire labeled hole pattern

Fix a nonzero unit vector \(e\) and put \(H_t=H+t e\). Let \(t_*>0\) be the first time at which \(\operatorname{dist}(\overline H_t,\mathbb R^2\setminus U)=0\). It exists and is finite since \(U\) is bounded, and distance is continuous in \(t\). For \(0\le t<t_*\) the whole translated closed hole lies inside \(U\) with positive clearance. At \(t=t_*\) it lies in \(\overline U\), touches \(\partial U\), and the open set \(H_{t_*}\) itself still lies in \(U\) since \(\operatorname{int}\overline U=U\). Thus at first contact only boundary points touch the container.

Starting from the filled labeling, place in \(H_t\) the translated original label configuration of \(H\). Formally, if \(\widehat E_j\) are the label sets after filling, take
\[
                E^t_j=(\widehat E_j\setminus H_t)
                       \,\cup\,\bigl((E_j\cap H)+t e\bigr)
\]
up to area-zero boundaries. Only the filling label is overwritten. Every other label was removed from \(H\) and is put back with exactly its original area, and the filling label's total area is then unchanged as well (equivalently, count the filled area minus the overwritten area plus its reinserted portion). This remains true for repeated labels. Any overlap of \(H_t\) with the initial \(H\) is immaterial because the initial hole was first cleared to label \(i\).

For \(t<t_*\) the true interfaces are the disjoint graphs \(G\) and \(K+t e\), counted once. Every open edge of \(J\) separates the outer filling label from a different inner label in the actual original regular network, and this remains true after translation. Thus
\[
 P(E^t;Q)=P(E;Q)=\mathcal H^1(G)+\mathcal H^1(K).
\tag{1}
\]
Translation continuity in \(L^1\) gives \(E^t\to E^{t_*}\) in measure. Lower semicontinuity gives \(P(E^{t_*};Q)\le P(E;Q)\), and \(E^{t_*}\) is admissible for all the exact original volumes. If \(E\) is a global minimizer then \(E^{t_*}\) is another global minimizer and has equality in (1).

For the strict-local assertion, some label \(j\ne i\) occupies a positive-area portion of \(H\), otherwise \(J\) would not be a real interface. Its restriction to the filled open region \(U\) in the translated partition is exactly the translate of that original portion. A positive-area bounded measurable set cannot agree modulo null sets with any nonzero translate (compare its first moments). Thus the small translations are genuinely different and converge to \(E\) while preserving its perimeter and all volumes. This contradicts strict local minimality in measure without needing to reach first contact.

## 3. Collision cannot be a regular global minimizer

Write \(K_*=K+t_*e\). At first contact all true internal jump sets are supported in \((G\cup K_*)\cap Q\), because away from this finite union of arcs the changed partition is locally constant in each open complementary region. It is a finite BV partition by the defining cut-and-paste, and its relative perimeter counts at most one interface at almost every point of the union (the two-phase reduced-boundary rule). Consequently
\[
 P(E^{t_*};Q)
 \le \mathcal H^1(G)+\mathcal H^1(K)
       -\mathcal H^1(G\cap K_*\cap Q)
       -\mathcal H^1(K_*\cap\partial Q).
\tag{2}
\]
Thus positive-length coincidence with any unchanged internal interface or with the wall would give a strict decrease. This includes all equal-label coincidences: an overlap can contribute at most one surviving internal interface, and contributes none when both final neighboring sides have the same label. Neither possibility can retain both precontact lengths.

It remains to consider zero-length total coincidence. Since the graphs are finite unions of circular or straight arcs, their contact set is finite in this case. Distinct supporting circles/lines have finitely many intersections, and intervals on the same support can meet without positive length only at ends. The same reasoning applies to intersections with wall segments. Outside these contact points the unchanged arcs retain their original label sides, and the moved arcs retain theirs (with the filling label outside \(J+t_*e\)). Accordingly all of those open arc pieces are true interfaces, with no perimeter loss at an isolated collision. Select any first-contact point \(z\).

- If \(z\in Q\), it lies on both \(J+t_*e\) and the actual unchanged interface graph. The unchanged network near \(z\) has its regular local geometry, since the old hole was strictly separated from \(\partial U\). It contributes perimeter-density at least two at \(z\). The moved boundary cycle gives two incident arclength directions, including if \(z\) is a moved vertex; a retained moved third arm only increases that contribution. Thus \(K_*\) contributes at least two more. Each endpoint arm here has length \(r+o(r)\) in \(B_r(z)\) by regular arclength parametrization. The contributions add since the overlap has zero length. The normalized interior perimeter density at \(z\) is at least four, whereas a rectangle minimizer has only line-density two or triple-density three by 2673. Tangent branches are still two separate sides of this measure count; matching their limiting directions does not merge their positive arclength.
- If \(z\) is on an open side of the rectangle, the moved \(J\) still supplies at least two arclength directions with zero length lying on the wall, even if it is a moved endpoint or triple. In the even reflected partition across that wall, the moved contributions in the two open tiles are disjoint and give density at least four at \(z\), before even counting any unchanged arms. At a corner the four tiles give at least eight by the same argument. The reflected global minimizer is a local planar almost-minimizer by the relative reflection argument of 2673, so again it can have only the line or triple densities. This contradicts global minimality in every boundary case.

All statements apply regardless of the number of simultaneous first contacts. If any one gives positive total overlap length, (2) already contradicts minimality; otherwise the density contradiction applies at any chosen contact. Hence no geometric chamber in a global minimizer has an inner boundary cycle.

## 4. Connected augmented graph

Suppose the finite internal graph together with the cyclic wall has at least two distinct connected components. Choose a closest pair of points in two different components over all such pairs; the distance is strictly positive by finiteness and disjoint compactness. The open joining segment lies in \(Q\) (at least one of the two components is interior) and cannot meet the graph, as that would shorten an intercomponent distance. Thus it lies in one geometric chamber and its endpoints belong to that chamber's boundary. The two endpoints are in distinct graph components, so they cannot lie on the same connected boundary cycle. This would give a chamber with multiple boundary cycles and hence a hole, which has been ruled out. Therefore the augmented graph is connected. The open chambers, each bounded by a single Jordan cycle, are disks by Jordan--Schönflies. For \(m\) geometric chambers, \(N\) interior triples, and \(W\) wall tips, the elementary Euler and degree formulas now give \(E=N+m-1\) internal arcs and \(N+W=2m-2\), with no independent closed-circle components. This counts \(m\) geometric chambers, not the number of labels.

The collision method has whole-plane antecedents: [Novaga--Paolini--Tortorelli, Locally isoperimetric partitions, Theorem 4.2 proof](https://people.dm.unipi.it/novaga/papers/paolini/partitions.pdf) moves interior components until they bump, and [Paolini--Tamagnini, Proposition 2.8(1)](https://www.numdam.org/item/10.1051/cocv/2017066.pdf) records simply connected components for their whole-plane weak minimizers. The content checked here is the free-wall relative-perimeter and first-contact version, with reflections covering sides and corners. There is no novelty, global topology classification, or label-connectivity claim.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
