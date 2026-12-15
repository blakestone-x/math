# The saturated one-bare branch of the middle deficit band

Let \(S\) be \(n\) distinct planar points with three largest distances \(D>1>d\), and let \(\mu\) count unordered pairs. Put \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). A distance is rare if it occurs at most \(n\) times. Assume weak minimum \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), an original diameter forest with \(h\ge4\) nontrivial trees, exactly one single-edge tree (the bare component), and an original retained path of order \(R\ge8\). Retention shortens each original same-letter fan run to its two extreme mates, only for describing incidence. Let \(A\) be the original diameter endpoints, \(C\) the endpoints of original unit edges between diameter isolates (cuts), and \(c=|C|\).

**Theorem 1.** If \(2p/3<\delta\le4p/5\) and \(n\le R+5h-2+c\), there are two distinct rare distances. This includes \(n=25,26\) with or without actual cuts. No first-two side-tier, cut-matching, or assumption on hidden leaves or pins is made.

**Theorem 2 (local contact bound).** In any finite planar set with the above normalization, put \(F=S\setminus(A\cup C)\) and assume \(D<20/19,\ \delta\le(83/100)p\). A site of \(F\) is supported if it has an actual unit neighbor. Every supported \(d\)-neighbor in \(F\) of any \(Y\in F\) is an extreme of the minor arc spanning the \(d\)-contact rays of \(Y\) into \(F\). In particular there are at most two supported neighbors; if there are no pins, \(\mu_F(d)\le |F|\). This local statement does not require a forest or weak minimum.

## 1. Original saturation and scale

Assume failure of Theorem 1. The diameter is rare by the forest assumption, so \(\mu(1),\mu(d)>n\). The weak-minimum local comparison of [3200 §1][p3200] excludes an actual selected seam in the presence of an exterior diameter, which exists for every component here. Set \(\rho=\mu(1)-n\ge1\), \(a=|A|,\ F=S\setminus(A\cup C),\ s=|F|\). Let \(q\) be the number of occupied component jumps, \(g\) the number of cut components, \(\beta\) the number of original multiedge diameter trees, \(u\) the count of omitted interior leaves, \(i\) the count of pins, \(b,w\) the counts of missing original switches/vacant legs and occupied arms, and \(j\) the number of supported sites with two (ordinary) unit supports. [1960 §§1–2][p1960] and [3202 (5)][p3202] give the original identity
\[
 \rho=j+2q-g-i-\beta-u-b-w.
\]
It also holds with \(q=g=c=w=0\) when there are no cuts. There is no ordinary double at an occupied jump by cut crossing; [3202 §3][p3202] rules out two actual doubles in one vacant jump at \(\delta>2p/3\), without a mark hypothesis. Hence \(j\le h-q\). Since \(\beta=h-1\), the equality and \(g\ge q\) force
\[
 \rho=1,\quad g=q,\quad i=u=b=w=0,\quad j=h-q.
\]
All these assertions concern the original set. In particular all surviving vertices are unhidden, every flag is marked, and there is one actual ordinary double per vacancy.

The retained path gives the induced original diameter edges \(01,34,67\), since retained extremal mates make an actual path with no extra edges in the diameter tree. Add an edge in each other component. Among \(h+2\ge6\) projective directions choose a pair with angle \(\theta\le\pi/6\), orient their diameter vectors consistently, and exchange their original heads. The sum of the two exchanged vectors is the sum of the diameter vectors. Each exchanged vector has length at most one, since the matching is induced, hence \(2D\cos(\theta/2)\le2\) as in [3200 §1][p3200]. Therefore \(D\le\sec(\pi/12)<26/25\) (square using \(\cos^2(\pi/12)=(2+\sqrt3)/4\)). In our band \(p<51/625,\ \delta<1/15,\ d^2>14/15\). In particular \(D^2<2d^2<1+d^2\). Also \((4/5)(D+1)<3-D\), so \(\delta<(3-D)(D-1)\) and \(D+d>2\).

## 2. Occupied strips cost at most \(c-q\)

We use the literal original strip and column geometry of [2678 §§1–2][p2678], [2594 §§2–3][p2594] and [2602 §4][p2602], not any global upper bound in their lower deficit band. Here is the scope of the inherited geometric comparisons. The true occupied cut lists are in the two gaps of their original component jump, with each cut cell coordinatewise noninverting. The two end arms at either side of the staircase are actual units. The sides along the original cut polygon are below one and use real witnesses: opposite terminal diameter mates for ordinary sides, the common pivot for an unselected seam side, and real opposite cut mates (or the diameter mate at an active end) for sides meeting a cut. The cross witness pairs in the [1963 (1)][p1963] exterior comparison are at most one, as the cut sites are diameter isolates and cross active ends in different components have no diameter pair. The same inside-ray and strict order comparisons apply; the acute scan [1899][p1899] requires \(D^2<1+d^2\). For unit-covering witnesses of the original polygon, use a true opposite partner at a cut site, the inward ordinary-lens junction where the seam-side rule calls for it, and the radial unit step toward a true mate at a terminal leaf or bare endpoint (the bare witness is [2678 §1][p2678]). No hidden site, pin, or selected-seam deletion is used. These are the original visibility and flank hypotheses of the cited local scan, not a transfer of the low-band global theorem.

At an occupied jump let \(c_J\) be the total size of its two nonempty original cut lists. If one list has at least two sites, the low visible cut vertex immediately after the unique end arm blocks the crossed active leg in the acute scan. At the first end the two possible secondary active-to-cut pairs require opposite choices of the first staircase step (and analogously at the last end), so there is at most one allowance at each end. An off-cell cut pair must flank both row and column unit intervals and must complete a turn or flank a simultaneous step, by the two original comparable neighboring cut cells. Since \(g=q\), all steps are single. For \(z_1>0\) single steps there are at most \(z_1-1\) turns, hence at most \(2+(z_1-1)=c_J-1\) charges.

If both lists are singleton, the only possible remaining pairs are the two crossed active legs. If both tie at \(d\), the two opposite ordinary bases of lengths \(x,y<1\) have parallel directions in the centered trapezoid frame (the diagonals both have length \(D\) and the crossed legs both have length \(d\)). Their separation is \(H'=\sqrt{d^2-(x-y)^2/4}\) and \(xy=p+\delta\). With \(F_1(t)=\sqrt{1-t^2/4}\), the actual marked arms and exterior positions of the actual cut endpoints give their unit distance \(z=F_1(x)+F_1(y)-H'=1\). Squaring yields
\[
 \delta=xy/2-2(1-F_1(x))(1-F_1(y))>xy/2-x^2y^2/18>4xy/9,
\]
as \(1-F_1(x)=x^2/[4(1+F_1(x))]<x^2/6\), and similarly for \(y\). Therefore \(\delta>4p/5\), a contradiction. There is at most one charge, again \(c_J-1\). The occupied strips together cost at most \(c-q\).

## 3. Other active and supported columns

We use the local column assignment of [2678 §2][p2678] and [2602 §4, Columns][p2602], with a replacement constant for the special terminal columns. The ordinary active fallback either uses a missing mark (there are none) or forces the intervening marked owner to be a leaf sharing the target's mate, by the literal diagonal-sum comparison and \(D+d>2\). Its leaf column must have no singles and no selected ordinary junction. Assignments from singles, doubles and cut exits share the two immediate original neighbor slots at their actual support; the distinct possible sources into each slot are intersections of a unit and a \(d\)-circle on the same strict inside half-plane. The corresponding opposite flanks of a double and a cut exit are on the actual, not projected, support arcs, and the acute scan and strict angular order use the scale and witnesses from §§1–2. A double or cut exit needs an empty single list in the column. The usual ordinary-column allowance is \(1+s_U\) for a column with \(s_U\) actual singles. The special columns are the nonstar terminal pivots, the one pivot of each original multiedge star, and the two endpoints of the bare edge (distinct true terminal roles). Their number is \(2h-a_\star\) with \(a_\star\) the number of original multiedge stars. These columns need the saving of the one base allowance.

For the signed terminal angle difference at a span \(z\in(0,d]\), the sine comparison in [2602 §4, Columns 3][p2602] is bounded above by \(\sigma(z-c_*/z)/(2D)\), with
\[
 c_*=(D+1)(1-D\delta/p)>1071/3125.
\]
Indeed, \((D+1)(1-4D/5)\) is decreasing and has this value at \(26/25\). The angles are in \([0,\pi/2]\). If the sine difference is positive, \(z^2>c_*>\delta\); the larger sine, \((z+\delta/z)/2\), is then at most \(1/(2d)\). The arcsine derivative is bounded by \(47/40\) there, since \(1/(4d^2)<15/56<609/2209\). A nonpositive difference is not increased by arcsine. Thus the angle gain is at most \(\sigma((47/40)z-c_*/z)/(2D)\). If a single ties both neighbors the signed gains sum to zero; \(t=z_1z_2>(1071/3125)(40/47)>29/100\).

Here is the replacement neighbor-chord contradiction without bounding the angles individually away from \(\pi/2\). Put \(u_1=z_1^2,\ u_2=z_2^2,\ W=u_1u_2=t^2,\ S_1=u_1+u_2,\ B=4-2\delta\), and \(G(u)=Bu-u^2-\delta^2\). In the unit-ray frame the two opposite-side neighboring vectors have coordinates \(((u_k+\delta)/2,\ \pm\sqrt{G(u_k)}/2)\), from the cosine rule at each \(d\)-tie. The squared neighbor chord satisfies
\[
 4|PQ|^2=BS_1-2W-2\delta^2+2\sqrt{G(u_1)G(u_2)}.
\]
Holding \(W\) fixed, vary \(S_1\) from \(2t\) to its actual value. Each root \(u_k\) stays in the interval between the two original roots, so \(u_k>t^2>(29/100)^2>2/25\) since the other root is below one. With \(\delta<1/15,\ u_k\le1\), this yields \(G(u_k)>(14/5)u_k\). Expanding the product, the \(S_1\) derivative of the right-hand side is
\[
 B+[-BW+2\delta^2 S_1-B\delta^2]/\sqrt{G(u_1)G(u_2)}>0,
\]
since \(\sqrt{G(u_1)G(u_2)}>(14/5)t>t^2+\delta^2\). The minimum at equal roots gives \(|PQ|^2\ge 4t-(t+\delta)^2>4(29/100)-(29/100+1/15)^2>1\), using monotonicity in \(t\le1\). But the two actual neighbors satisfy \(PQ\le1\) by the terminal comparison in [2678 §2][p2678]: at a multiedge pivot use its true terminal mate, and at a bare endpoint the two active neighbors, if present, are in different adjacent components; cut neighbors are diameter isolates. For the opposite \(d\)-tie of a double or cut exit the gain is bounded above by \((47/40)(1-1071/3125)\sigma/(2D)<\sigma/2\), smaller than the loss of at least \(\sigma/2\) in the original comparison. Thus the requisite special-column allowance is the number of its singles, not one more. If a special terminal leaf supports at least two singles, its ordinary saving \(L\) may also be kept; it is not needed.

The resulting disjoint column count beyond the strips is at most \(a+e-(2h-a_\star)\), where \(e=s-j\) is the number of original singles. Only pairs with at least one endpoint in \(A\cup C\) are counted; pairs within \(F\) remain.

## 4. Contacts in \(F\) and the final inequality

We prove Theorem 2. Set \(\gamma=83/100\). Since \(p<39/361\) and \(\gamma(39/361)<1-(19/20)^2\), one has \(d>19/20\) and
\[
 1-d=\delta/(1+d)\le20\gamma(D+1)\sigma/39<20\gamma\sigma/19.
\]
Consequently
\[
 \sigma+\sqrt3d-\gamma(D+1)>
 \sqrt3-2\gamma+\sigma(1-\gamma-20\gamma\sqrt3/19)
 \ge \sqrt3(1-20\gamma/361)-2\gamma+(1-\gamma)/19
 >1177/902500.
\]
The middle bound uses \(\sigma\le1/19\) and the negative linear coefficient, and the last uses \(\sqrt3>433/250\). It follows that \(\sigma^2+\sqrt3d\sigma>\delta\).

For supported \(X\in F\) at distance \(d\) from \(Y\in F\), choose its unit support \(A_0\); it is active by the definition of \(F\). Its diameter mate is within one of \(Y\), so \(r=|A_0Y|\ge\sigma\). The closed \(60^\circ\) arc on the \(d\)-circle centered at \(Y\) opposite \(A_0\) has every distance to \(A_0\) squared at least \(d^2+r^2+\sqrt3dr>1\). By continuity and the cosine rule the forbidden arc has width strictly greater than \(60^\circ\). It has two ordinary boundary points (\(r\le1,\ |r-d|<1\), and its opposite point is outside the unit disk); \(X\) is one of them because \(A_0X=1\).

Every pair in \(F\) is within \(d\). Therefore all actual contact rays at \(Y\) lie on an arc of width at most \(60^\circ\): relative to one ray, all directions lie in \([-60^\circ,60^\circ]\), and the angular extremal separation here is \(\le120^\circ\) before applying the same chord bound to the extreme pair. The supported boundary point \(X\) cannot lie strictly between the extremes, because the next contact on its forbidden side would be within \(60^\circ\) and therefore outside the unit disk at its own support. This proves the local claim, generalizing the circle-arc argument used for pins in [3281][p3281] on this scale. When all \(F\) sites are supported, summing their degrees gives \(\mu_F(d)\le s\).

In Theorem 1 the three disjoint counts now give \(\mu(d)\le(c-q)+(a+e-2h+a_\star)+s\). With \(j=h-q\), \(e=s-j\), and \(n=a+c+s\), this yields
\[
 \mu(d)-n\le s-3h+a_\star\le s-2h-2\le n-R-5h+2-c\le0 .
\]
Here \(a_\star\le h-2\) since there is one bare tree and the long tree is not a star, and \(a\ge R+3(h-2)+2\). This contradicts the supposition; the diameter and \(d\) are rare in the putative failure. The larger-deficit interval, the rosters with more than one bare edge, and the unrestricted conjecture are not claimed.

## Pinned inputs

[p1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[p1963]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[p1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[p1899]: https://github.com/blakestone-x/math/blob/9593a6a90dead263daab180e1e53cb13263cc9df/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[p2255]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[p2594]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[p2602]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[p2678]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[p3200]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[p3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[p3281]: https://github.com/blakestone-x/math/blob/0e483b3feb08a1130ec27a7c69f192849550c73b/Erdos-132-convex-lattice/pin-circle-empty-middle-low-deficit-long-3281/theorem.md
