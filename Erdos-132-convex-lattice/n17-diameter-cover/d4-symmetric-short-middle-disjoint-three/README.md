# Three reveals on a short middle symmetric arc: at least one novel label is shared

**Theorem.** Let \(S\) be a planar set with at least seventeen points, at most eight distances, and diameter one. Suppose a degree-four diameter vertex \(O\) has its four unit neighbors on a strict short arc of consecutive angular gaps \((a,b,a)\), \(0<b<a,\ \delta=2a+b<\pi/3\). In a true crossing \(PQ\), suppose the eight incidences to the arc anchors reveal three distinct novel lengths (lengths outside the four anchor chord lengths and the diameter). Then **at least one novel length occurs on both endpoints' anchor lists**. Both endpoints cannot have disjoint sets of novel incidences. All extreme-contact flags are allowed, without a diameter-multiplicity or cover-number assumption beyond the given crossing.

Combined with the [required full-palette crossing](../d4-symmetric-short-middle-requires-three/README.md), this says that a seventeen-point Erdős–Pach #132 configuration in this strict gap chamber with diameter cover at least four has a full-palette crossing with a shared novel label. The 1,343 other three-reveal angular rows after the reflected-offset guard are not settled here.

## 1. The disjoint angular rows all have two-circle support reconstruction

Use the [primary short-middle profile ledger](../d4-symmetric-short-middle/README.md#1-straight-angle-profiles) (immutable verifier at `52f35278303633fb0e8fd339b1848404e2673ec0`). Write \(g=a+b\) and \(\ell_t=2\sin(t/2),\,S_t=\ell_t^2\). Each endpoint individually needs a novel tag. The two disjoint sets of novel tags must thus have sizes one and two. Both endpoints therefore have at least two measured old anchor tags (including any contact), with at least one old nonunit tag each. In the 1,668 primary three-reveal rows, exactly 270 have no shared tag: 110, 134 and 26 of zero, one, two contacts. The reflected-offset guard does not remove any disjoint row since its hypothesis is an identical pair of lists.

For the exact cover, use the [directed phase and negative two-circle formulas](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions). With \(A=a+b/2,\ B=b/2,\ u=\tan(A/2),v=\tan(B/2)\), cover \(1/12\le u\le9/32,\ 0\le v\le1/8\), improving the lower \(u\) bound to \(1/8\) whenever there is a contact. The same scale argument works because each endpoint has an old nonunit incidence and the other endpoint's angle at that anchor is \(<2\delta\) by contraction, giving \(1<3\delta\). The old incidence and a contact give \(\pi/3<2\delta\). Strict chamber and projected ratio inequalities, including exact equal-radius slices, are imposed through outward interval comparisons.

At each endpoint the first and last measured old tags reconstruct its two possible circle intersections, and its outside ray and radius \(<1\) select the negative-projection one. A cell where the denominator cannot yet be certified positive is retained, not rejected. The necessary bound \(|f_L-f_R|\le 2|L-R|\) for the two known squares can reject a cell with a collapsing anchor pair. Check all assigned old squares, the outside sectors, \(PQ=1\), radii and certified ordering of all tags. In this case **all eight labels are measured**, so both \(OP,OQ\) must match measured tags. This radial test differs from the two-reveal verifier, which allowed a further label.

The directed certificate evaluates 54,012 cells, maximum depth 49. Of the 270 rows, 250 have no support, seven reach only the collapsing middle-gap size bound, and thirteen have their surviving phase cells in specified small rectangles. Strictly false tests never cause a cell touching the allowed boundary to be dropped without an outward certificate. No singular neighborhood is omitted: the checker hard-fails if any cell remains at the depth limit.

## 2. Seven rows near the collapsing middle gap: at most fifteen points

The checked band thresholds in squared units are \(0.12061\pm0.001,\ 0.46791\pm0.001,\ 1\pm0.001\). They admit at most five planar representatives by the [three-band Gram certificate](../d4-symmetric-short-middle-two-asymmetric/README.md#exact-three-band-gram-check), independently replayed here (127 local quadruple labels, prefix counts \(10,41,57,0\)).

In six of these seven rows \(PA_0=\ell_b\). The interval certificates put \(\ell_b<10^{-4}\) and all other seven labels into the three bands (the unit exactly). Equality or adjacency at \(\ell_b\) is an equivalence relation, since a two-step short chain is below every long distance. Each class is equilateral of size at most three. One representative from each class gives at most five classes by the Gram test, and at most fifteen points.

### The exceptional equal-radius row has two short labels, with ratio greater than two

The seventh row is the near-order pair
\[
 P:(n_1,g,n_2,\delta),\qquad Q:(g,n_3,\delta,1).
\]
The certificate puts \(\ell_b<10^{-4}\), \(\ell_{n_1}<10^{-3}\), all other labels into the three long bands, and \(\sin a>1/3\). The two short labels in this row are genuinely distinct by the strict global order. Their ratio satisfies \(\ell_{n_1}>2\ell_b\), as follows.

The shared \(g\)-to-\(\delta\) angle spans are equal, both \(a+b\), so the radii are equal by the primary inverse-span comparison. The label \(g\) matches \(P A_1=Q A_3\); measuring endpoint deviations beyond their respective extreme rays gives the \(Q\) deviation equal to the \(P\) deviation plus \(a\). Thus \(P,Q\) are reflections in the ray at angle \(t=(3a+b)/2\) counted from \(A_0\), since this ray bisects their arguments. In this new frame \(P=(h,-1/2)\), \(Q=(h,1/2)\) and \(A_0=(C,-T)\) for \(C=\cos t,T=\sin t\). Because \(Q A_0=1\) and \(P A_0=\ell_{n_1}\), the difference is \(2T=1-S_{n_1}\). Consequently \(t<\pi/6,\ C>\sqrt3/2\), and \(\eta=1/2-T=S_{n_1}/2\). Also \(w=C-h>0\) from the outside ray, and \(w^2+\eta^2=S_{n_1}\). The remaining anchor \(A_1\) has angle \(-g/2\) in this frame, with \(c=\cos(g/2),\,s=\sin(g/2)\). Expanding the difference between the prescribed \(P A_1\) square and the \(A_0 A_1\) square gives
\[
 S_g-S_a=w^2+\eta^2+2w(c-C)+2\eta(T-s)
      \le \ell_{n_1}\,[\,2(c-C)+(1+T-s)\ell_{n_1}\,].
\]
The bracket is less than \(0.28+0.0015<0.282\), whereas \(S_g-S_a>2b/3\) because \(S_t'=2\sin t\) and \(\sin a>1/3\). Thus \(\ell_{n_1}>2b>2\ell_b\).

Equality or either short length now defines the primary equivalence classes. Any class with two possible lengths \(x<y\), \(y>2x\), has at most three points, by the [two-length class argument](../d4-symmetric-short-middle-requires-three/README.md#nearly-saturated-aperture-and-tiny-middle-gap): equality or \(x\) defines subclasses; an \(x\)-triangle leaves no point at distance \(y\) from all three, and an \(x\)-pair cannot have two distinct points each at distance \(y\) from both endpoints, since those two intersections are separated by more than \(y\). If there is no \(x\)-edge all points are equilateral. Again the Gram bound gives at most five primary classes, and hence at most fifteen points.

## 3. Thirteen compact support rows

Ten rows support only a small rectangle centered at \((21873780,6345891)/10^8\) in the tangent variables, with half-width \(14/10^8\). The retained intervals enclose the shape of the [disjoint two-reveal compact support](../d4-symmetric-short-middle-disjoint-two/README.md#3-every-support-in-the-retained-hull-has-at-most-nine-extensions) or its mirror, but no exact equality or actual phase root is presumed. In six of the rows leave \(n_1\) unassigned, and in four leave \(n_3\) unassigned, retaining seven separated measured labels. This deliberately ignores one genuinely revealed label so a merging limit does not spoil the bounds. The verifier reconstructs both endpoints separately for every nominal rectangle and verifies the same nine candidate boxes via directed arithmetic (including reflecting the one mirrored coordinate choice).

For seven retained labels, every new point has two measured radii to the four unit anchors: the single unassigned length may hit at most two anchors. Generate all those circle intersections and apply the seven reference distances. The finite search checks either near a reference or membership in one of nine certified nonreference boxes; a near-reference point cannot be distinct because its short separation would spend the one unassigned label, forcing all its other reference squares to their unchanged measured values. Similarly two distinct points in a certified nonreference box would spend the unknown label on their small mutual distance and hence have identical measured labels to all references, impossible by three noncollinear references. The directed certificate verifies all distance separations, bands and box diameters, independently for each of the ten roles of \(P,Q\). Thus \(S\) could contain at most \(7+9=16\) points there.

The other three compact rows have nominal centers \((19573569,2412338)\), \((20632241,6519457)\), \((18704563,1207986)\), divided by \(10^8\), each with half-width \(4/10^8\). Keep all eight measured squares. Every new point lies in the same two-circle generator using the four anchors, and every reference distance must match a measured label. Exact enclosures reject every generator in each rectangle: the respective assignment totals (including both intersection branches when real) are 480, 532, and 452. So these rectangles permit only the seven references at most.

The cell totals are 36 endings in the seven three-band rows and 53 in the thirteen completion rectangles. All permit strictly fewer than seventeen points. This proves the disjoint three-reveal exclusion.

## Replay

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The immutable primary verify.js is digest checked and replayed before importing the angular ledger and interval arithmetic. The certificate uses only directed integers (grid \(2^{55}\) for the phase/geometry and scale \(10^5\) for the Gram signs). It records all 270 rows with original zero-based IDs, directed visits, depth, three-band endings and compact endings, reporting a hard failure at any unresolved cell or completion candidate.
