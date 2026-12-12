# Short middle symmetric arc: the shared-one two-plus-two double-contact sector is empty

**Theorem.** Let \(S\) be a planar set of seventeen points with at most eight distances and diameter one, whose diameter graph has cover number at least four. Suppose a degree-four diameter vertex \(O\) has its four unit neighbors in a short arc with angular gaps \((a,b,a)\), \(0<b<a,\ \delta=2a+b<\pi/3\). No true crossing with **two extreme contacts** can reveal three novel lengths if **each endpoint reveals exactly two of them** (one novel length is shared). A true crossing is a diameter edge whose endpoints are outside the star. Novel lengths are outside the four chord lengths and the diameter.

This excludes only the 56 specified double-contact angular rows. In particular it does not exclude the remaining shared-one two-plus-two rows having at most one contact, or the double-contact distribution one-plus-three. For larger context see the [full-palette requirement](../d4-symmetric-short-middle-requires-three/README.md) and [disjoint three-reveal exclusion](../d4-symmetric-short-middle-disjoint-three/README.md).

## 1. Two-circle support reconstruction and the directed cover

The [short-middle profile ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles) gives 56 rows in this contact and novelty sector, indexed in its order for three distinct novel labels. Use the same centered coordinates as the [two-reveal directed cover](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions):
\[
 A_0=(C,-T),\ A_1=(c,-s),\ A_2=(c,s),\ A_3=(C,T),
 \quad C=\cos A,\ T=\sin A,\ c=\cos B,\ s=\sin B,\quad A=a+b/2,\ B=b/2 .
\]
Set \(u=\tan(A/2),v=\tan(B/2)\). Each endpoint has a known nonunit incidence and a contact, so \(\pi/3<2\delta\) by contraction, and the phase cover is \(1/8\le u\le9/32,\ 0\le v\le1/8\) with the strict aperture, gap and projected radius conditions. Neither endpoint can be a fifth unit neighbor of \(O\).

Each endpoint has **exactly two known anchor circles**: one with radius one at its far extreme, one measured old chord length at a different anchor. As in the cited directed cover, the outside ray and radius below one give the negative-projection root for the two-circle intersection. Outward arithmetic matches the shared novel square to both measurements, all old incidences, the proper strict radius or equality branch, and \(PQ=1\). The union of the two lists has all three novel labels, so the complete eight-distance palette is measured; each radial distance must match one of those eight labels. This is the same geometric stage as in the [disjoint three-reveal proof](../d4-symmetric-short-middle-disjoint-three/README.md#1-the-disjoint-angular-rows-all-have-two-circle-support-reconstruction), but the overlap comparison is now essential.

The exact dyadic phase cover rejects fifty rows on support tests alone. The remaining six close in two ways: one row by the extra-contact test below, and five rows by certified small completion rectangles.

## 2. An asymmetric monotonicity test for a new extreme contact

The two contacts of \(PQ\) create the odd five-cycle \(O,A_0,Q,P,A_3\). Every other diameter edge is a leaf incident to that cycle, by the [odd-trunk structure proof](../diameter-degree-four-structure.md#2-exact-odd-trunk-profiles-when-the-diameter-has-multiplicity-at-most-ten) (its leaf assertion does not use a multiplicity bound). If neither extreme anchor gets an extra leaf, \(O,P,Q\) cover all diameter edges. Thus a configuration in this sector must have another contact at \(A_0\) or \(A_3\).

We use the following **nonreflected** extension of the [reflected-leaf comparison](../d4-symmetric-short-middle-requires-three/README.md#1-why-testing-one-extra-extreme-contact-suffices). Consider \(R=(x,y)\ne Q\) at unit distance from \(A_0\). By the outside sector, \(0<x<C\) and \(y>0\). The relevant contact arc satisfies
\[
 x=C-\sqrt{1-(y+T)^2},\qquad x'(y)\ge T/C.
\]
Put \(P=(p,-Y)\) with \(p<C\). Its strict outside ray gives \(Y>Tp/C\). Along the contact arc
\[
 |R-P|^2=|P|^2+2(C-p)x+2(Y-T)y
\]
has derivative at least \(2(Y-Tp/C)>0\). Since \(|Q-P|=1\) and \(Q\) belongs to that same contact arc, the diameter condition implies \(y_R<y_Q\), and then \(x_R<x_Q\). Both endpoints have equal unit distance to the host \(A_0\). For \(X\in\{A_1,A_2,A_3\}\),
\[
 |R-X|^2-|Q-X|^2=-2(X-A_0)\cdot(R-Q)>0
\]
because \(X-A_0\) has nonnegative coordinates and strictly positive second coordinate, while \(R-Q\) has both coordinates negative. Thus one may generate \(R\) by intersecting the host-unit circle with any one of the other three anchor circles, but only with a measured tag strictly larger than \(Q\)'s corresponding tag. The side sign is positive for \(V=A_j-A_0\) and \(R-A_0\): \(V_x\ge0,V_y>0\), and \(R\) is strictly left of \(A_0\) with positive ordinate. Hence the construction is
\[
 R=A_0+\alpha V+\sqrt{1/m-\alpha^2}\,V^\perp,\qquad
 m=|V|^2,\quad \alpha=(1+m-q)/(2m)
\]
for the prescribed squared radius \(q\), with \(V^\perp=(-V_y,V_x)\). All three nonhost tags are known in the octacolor support, so the finite generation covers every possible extra contact. For the other extreme, reflect the coordinates and interchange the two endpoint lists before doing the same test.

Reject a candidate if any reference incidence exceeds one or cannot equal any measured label. The following stronger guard is useful near a coincident inner pair. Suppose \(RQ^2\) can only equal \(S_b\) among measured squares; the two inner squares \(L_1=Q A_2^2<L_2=Q A_1^2\) are consecutive in the ordered palette; and \(y_Q>\ell_{a+b}\). From strict monotonicity, \(R A_2^2>L_1\), so it must be at least \(L_2\). But
\[
 L_2-L_1=4s y_Q=2\ell_b y_Q,\qquad
 R A_2^2-Q A_2^2=2(A_2-A_0)\cdot(Q-R)\le2\ell_{a+b}\ell_b .
\]
These inequalities are incompatible. The checker applies this guard only when all three tests hold, using \(y_Q^2>S_{a+b}\) with \(y_Q>0\) for the last one. It disposes of the collapsing inner-gap row 1503: its 34 terminal cells have no feasible extra contact on **either** extreme. No claim about existence of exact support phases on that row is needed.

## 3. Five compact completion rectangles

The first two rows have tangent-phase rectangles centered at \((21873780,6345891)/10^8\) with half-width \(14/10^8\). Their directed support enclosures fall in the compact shape of the [earlier disjoint two-reveal support](../d4-symmetric-short-middle-disjoint-two/README.md#3-every-support-in-the-retained-hull-has-at-most-nine-extensions). Leave one of the three novel labels unassigned; with the seven separated measured labels the same nine extension boxes are certified, now using the appropriate two-plus-two anchor incidences for each reconstruction. Two measured anchor radii per extra point suffice: the one unassigned level occurs at most twice on the four unit anchors. A candidate near a reference cannot be distinct, because its tiny distance to that reference would consume the only unassigned label, forcing its other measured distances to equal those of that reference. Two distinct points in a small nonreference box would similarly spend the unassigned label on their mutual separation, then coincide because their measured distances to the reference set cannot change level across the box. The verifier checks the required geometric margins by outward intervals. Each of the two rectangles therefore permits at most sixteen points.

The remaining three rectangles have centers \((22994985,4803033)\), \((21136826,3494519)\), \((17923907,4707842)\), divided by \(10^8\), each with half-width \(5/10^8\). Keep all eight measured labels and generate the two-anchor circle intersections directly. The first rectangle has only one surviving tiny candidate box; its diameter squared is below the minimum measured square, so it permits at most one extra point. The other two have no surviving point. The respective intersection counts are 502, 520, and 464, with only six assignments in the first box and zero in the others. Thus these rectangles permit at most eight, seven, and seven points respectively.

## Replay and scope

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The certificate imports the immutable exact primary profiler and interval arithmetic at commit `52f35278303633fb0e8fd339b1848404e2673ec0` after digest verification. It uses 35,800 directed dyadic visits in 56 rows, maximum depth 51; 34 cells finish by the asymmetric extreme-leaf guard and 33 by the five compact completion rectangles. Every unresolved cell or completion box hard-fails. The checker has no numerical sampling rejection and no diameter-multiplicity constraint.
