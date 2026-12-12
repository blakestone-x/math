# Six-chord, one-contact crossings: sole far reveal from the noncontact endpoint

**Proposition.** In the degree-four six-chord case at seventeen points, suppose a true crossing has exactly one extreme contact. The novel squared label cannot be exhibited only by the **noncontact** endpoint and at its **far** extreme. This is a one-contact slice, not an exclusion of all one-contact or contact-free supports.

We use the [degree-four crossing setup](diameter-degree-four-structure.md), the [all-old exclusion](diameter-degree-four-d6-all-old.md), and the [strict-contraction profile projection](diameter-degree-four-d6-novel-profiles.md). Let the arc gaps be \(x,y,z>0\), oriented \(x<z\), with \(\delta=x+y+z<\pi/3\). Put \(\ell_s=2\sin(s/2)\), \(S_s=\ell_s^2\); \(n\) denotes the angleified novel label. The endpoint \(P\) is left of the first anchor ray, \(Q\) right of the last. The two lists are strictly monotone in opposite directions. Of their eight incidences to the arc, exactly one is the known diameter and exactly one is novel, at the far slot of the opposite endpoint. In particular both near labels and all interior labels are old.

## 1. Radial comparison, including equal-radius branches

The [shared-label inverse derivative comparison](diameter-degree-four-d6-one-near-reveal.md#1-shared-label-spans-impose-a-consistent-radius-ordering) applies without two contacts: at a fixed positive angleified label, the inverse derivative of \(\lambda(\theta)\) strictly decreases with witness radius \(r\). Thus if two labels are shared, the signs of the span differences at \(P,Q\) must all be positive when \(r_P<r_Q\), negative when \(r_P>r_Q\), and zero when \(r_P=r_Q\).

There is also a necessary order condition even when the endpoints do not share two labels. The contacting endpoint has the larger far label \(\pi/3>n\). If its near label is at most the noncontact endpoint's near label, its whole label interval strictly contains the latter's. Integrating the positive inverse derivatives would yield a larger angular span if the contacter's radius were no larger. Since both actual spans equal \(\delta\), in this situation the contacter must have **strictly larger** radius.

Starting from the exact contraction/Fourier–Motzkin projection, retain separate radius-sign branches:
* For strict signs intersect the ratio polygon with all signed shared spans. An actual strict branch must have a point satisfying all strict linear inequalities, so has planar interior.
* For equality impose all shared spans as equalities. If no strict branch survives, retain the lower-dimensional equal-radius polygon too, throwing it away only if empty or contained in the zero set of a required strict inequality. If a strict branch does survive, its checked **closed** polygon already includes every feasible equal-radius phase: all zero shared spans satisfy its relaxed sign conditions, and its checked radius comparison is non-strict. A profile without any shared pair and without a separate radius-order restriction can simply use one unrestricted branch.

The exact chamber table is:

| Chamber | Contraction profiles | Order/span exclusions | Profiles sent to exact intervals |
|---:|---:|---:|---:|
| 0 | 30 | 5 | 25 |
| 1 | 10 | 1 | 9 |
| 2 | 12 | 3 | 9 |
| 3 | 2 | 1 | 1 |
| 4 | 58 | 5 | 53 |
| Total | 112 | 15 | 97 |

## 2. Exact support and extension checks

Use diameter coordinates \(P=0,Q=1\), with all anchors above the real axis and \(O\) below it. From squared incidences \(u,v\) to \(P,Q\), an anchor has horizontal coordinate \(X=(u-v+1)/2\) and vertical coordinate \(Y=+\sqrt{u-X^2}\). Three anchors have both labels known. Take their first and last in arc order, \(B,B'\), and write their angular span \(\gamma>0\), \(V=e^{-i\gamma}-1\), \(D=|V|^2=2-2\cos\gamma\), and \(\Delta=B'-B\). The known-anchor test uses
\[
 |\Delta|^2=D,\qquad VO=BV-\Delta,\qquad VA(s)=BV+\Delta(e^{-is}-1).
\]
The signed offsets \(s\) are measured clockwise from \(B\); the unknown near/far geometry does not change that orientation. This checks the third doubly-known anchor in both coordinates, recovers the anchor with a novel incidence, and tests its prescribed old distance. The novel squared value is checked against its projected angle interval; the code also tests the two radial squares and their palette membership, and the chosen radial-order branch.

A redundant reconstruction uses the two extremes \(A_0,A_3\) and full span \(\delta\), with the same two-distance coordinate formulas. The extreme with the missing incidence uses the projected interval for \(n\); the other is doubly known. The reconstruction checks both prescribed squared incidences and their real-coordinate difference at the other anchors. The use of whole intervals for the novel tag never presumes a numerical root.

The interior anchors have both incidences old and nonunit. A triangle with \(P,Q\) therefore implies \(1<2\ell_\delta<2\delta\), so \([1/2,22/21]\) covers the permitted scale. Ratio polygons are triangulated; a surviving degenerate equality segment or point is covered by degenerate triangles and subdivided without dropping it. The outward-rounded fixed-point interval arithmetic, alternating sine/cosine Taylor bounds and integer square roots are the same as in [the all-old replay](diameter-degree-four-d6-all-old.md).

Where a cell needs enlargement tests, use the [eight-label exact extension interval test](diameter-degree-four-d6-one-interior-reveal.md#2-rigorous-enlargement-tests-on-regular-cells). There are \(8^3\) assignments to \(P,Q\) and a third noncollinear reference of determinate vertical sign. Fewer than ten that might yield a point compatible with the other references excludes seventeen points throughout the cell. All interval overlaps are retained conservatively.

## 3. Boundary checks

The two refinements here are for cells near collapsed gaps; geometric or extension inequalities still control all other cells.

### Dominant \(y\): only two small labels

Suppose the interval bounds put \(\ell_x,\ell_z\le1/4\) and the four remaining old nonunit lengths at least \(3/4\). At the noncontact endpoint the novel distance is its **far** one. By the triangle inequality through the opposite extreme it is at least \(\ell_\delta-\ell_{\rm near}\), where that endpoint's near label is old. When this interval lower bound is at least \(3/4\), the only small labels are \(x,z\). Apply the [small/large metric clustering bound and exact two-distance certificate](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates): at most three primary clusters, each with at most five points. Thus no seventeen-point set exists in such a cell.

### Dominant \(z\): two direct radius/rotation bounds

Here use \(P\)'s first two tags \(x,y\), \(Q\)'s first three \(1,\delta,y+z\), and \(Q\)'s near tag either \(z\) or \(x+y\). The far novel tag is at \(P\) as required for this slice. The local gate is \(\delta\ge1,\ x,y\le1/100\). In particular, \(z\ge49/50\) and \(y+z\ge99/100\). Contraction at \(P\) gives \(x<y<2x\), and the mean slope for \(Q\) between \(A_2,A_1\) is \(x/y>1/2\). Writing \(r=|Q-O|\), the derivative upper bound \(F'\le r/\sin(y+z)\) gives \(r>\sin(y+z)/2>2/5\).

If the near \(Q\) tag is \(z\), use \(Q A_0=1\) and \(Q A_3=\ell_z\). Its argument \(\phi\) in the \(O\)-centered frame satisfies \(\delta<\phi<\pi/2\) and \(\cos\phi=r/2\), so
\[
 1-S_z=2 r\sin\phi\sin\delta-r^2(1-\cos\delta)
 \ge r(1-\cos\delta)(1+2\cos\delta)>r/2.
\]
But \(S_z>7/8\) by \(z\ge49/50\), so \(r<1/4\), a contradiction.

If the near \(Q\) tag is \(x+y\), the reverse triangle inequality at \(A_3\) gives \(r\ge1-\ell_{x+y}\ge 49/50\). Using \(P Q=Q A_0=1\) and \(P A_0=\ell_x\), the same negative rotation as in [the single-interior derivative estimate](diameter-degree-four-d6-one-interior-reveal.md#3-boundary-refinements-when-z-dominates) gives, in the \(O\)-centered frame with \(A_0=1\), \(q=Q-O\),
\[
 R=\ell_y/\ell_x=|2\cos(x/2)-e^{-ix/2}q|.
\]
Because \(|q-e^{i\delta}|=\ell_{x+y}\le 1/50\),
\[
 R\ge |2\cos(x/2)-e^{i(\delta-x/2)}|-1/50>3/2 .
\]
Here \(\cos(x/2)>99/100\) and \(\cos(\delta-x/2)\le\cos(199/200)<3/5\). Therefore \(x/y<1/R<2/3\). But for the \(Q\) transition from \(y+z\) to \(\delta\), the derivative squared is bounded below by \(1-4A/3-A^2/\sin^2(y+z)>4/9\), where \(A=(1-r^2)/2<1/50\). The mean-value theorem yields a contradiction. The rational sine and cosine comparisons in these gates are checked in the replay. The code may also evaluate the earlier exact \(Q\) radius/rotation constraints directly in other cells of these label patterns.

## Replay

All 112 profiles are exhausted: 15 order exclusions and 97 interval-closed profiles, visiting 114,537 exact cells at maximum depth 25. A remaining cell at a declared depth/size limit is a hard failure. Standard Python 3, no external packages:
`python diameter-degree-four-d6-one-contact-far-reveal.py | diff -u diameter-degree-four-d6-one-contact-far-reveal-replay.txt -`.
