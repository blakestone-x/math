# The saturated 22-site weak cut polygon at orders 25 and 26 (3219)

Let \(S\) have \(n\in\{25,26\}\) distinct planar sites. Normalize its two greatest distances to \(D>1\) and one. A realized distance is rare if at most \(n\) original unordered pairs realize it. Let \(m\) be the actual minimum, \(A\) the original diameter endpoints, and \(C\) the endpoints of actual unit pairs of diameter isolates (cuts). An original component jump in the cyclic diameter word is occupied if a real cut joins its two advancing gaps. Let \(H\) be the original polygon on \(A\cup C\).

**Theorem.** Assume \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), a cut is present, and \(|A|+|C|=22\). Suppose at least three original diameter components contain edges and one has a retained path on at least eight vertices. Retention suppresses only strictly intermediate original true leaves in the description. Then \(S\) has two distinct rare distances. The new argument is for all jumps occupied; a vacant jump is covered by [3207][3207].

## 1. Ranks and actual arms

Assume failure and all jumps occupied, so \(h=q\) for respectively the edge-bearing component and occupied-jump counts. By [2199][2199] the original diameter graph is a forest, the diameter is rare, and all other lengths are rich. Put \(p=D^2-1\), \(\delta=1-d^2<p\), where \(d\) is the third-largest distance. By [3200][3200] there are exactly twelve ranks, no actual selected fan seam, and \(h+q\le8\). The case \(h=q=4\) is excluded by [3205][3205], so \(h=q=3\).

Write \(\lambda_1=m,\lambda_2=\ell,\ldots,\lambda_{10}=d,\lambda_{11}=1,\lambda_{12}=D\). The equality case of [2444][2444] makes every cut antipodal in the strict 22-site cyclic order of \(H\), so they form a matching. Every polygon side is \(m\) or \(\ell\). In either closed arc between endpoints of a cut a span-\(k\) chord other than the cut has rank \(k\) or \(k+1\), with strict nesting. All chords in an open cut arc are below one.

Every span-nine interval in a closed cut arc must have rank ten. If its chord had rank nine, every subinterval of span \(j\) would have rank exactly \(j\): extend it to the full span using \(9-j\) strict increases and use the lower rank bound. The ten actual sites would thus have equal shortest sides and equal length-\(\ell\) span-two chords. Strict convexity and these common chords fix the same positive turn, giving ten circular-chain sites with a common angular step \(2\alpha\), \(0<9\alpha<\pi\). The span-nine chord exceeds span eight, so \(\sin(9\alpha)>\sin(8\alpha)\) and \(\alpha<\pi/17\). Hence \(\ell/m=2\cos\alpha>2\cos(\pi/12)=\sqrt{2+\sqrt3}\), contradicting the rich-minimum bound of [1319][1319]. This proves the rank-ten rule. In particular the extremal chord of each ten-vertex open arc is \(d\). Extending it at either end to a cut endpoint gives a strictly longer chord, necessarily unit, since a cut endpoint is not active.

There is exactly one cut in each occupied jump. If a jump had two or more, the ordered cut endpoints in its two advancing lists pair in the same order by [1960 §1][1960]. The first cut is therefore followed on both shores by the endpoints of another cut before the next active. In indices starting at the first cut endpoints \(0,11\), these next endpoints are \(1,12\). The forced unit extension \(11\)--\(1\) has two cut endpoints; it gives a second mate to each of those two sites, contradicting the matching. This is the same literal-order comparison used in [3214 §2][3214], not an application of its 21-site statement. Thus the four real unit extensions at each cut are all original arms of its singleton jump.

## 2. A true bare component and a scalar guard

In the notation of [1960][1960] let \(g\) count cut-graph components, \(\beta\) multiedge diameter components, \(u\) suppressed original leaves, \(b\) unused original switch slots, \(i\) pins, and \(j\) actual doubles among isolates outside \(C\). There are no vacancies. By [3200][3200] there is no fan double. The opposite ends of either gap at an occupied jump are strictly separated by the real cut, so ordinary doubles there are impossible (their two unit arms would have to cross that cut from the same site), as in [3202 §1][3202]. The original local listing of doubles cited there, before any deficit-specific inequality, thus gives \(j=0\). We have \(g=q=3\) and no missing arm. The exact unit ledger gives \(1\le\mu(1)-n=3-\beta-u-b-i\). Hence \(\beta+u+b+i\le2\): there is a true bare component, and at least one of the \(R-3\ge5\) original switch seats of the long component is marked. The switch count is a count of changes of original unlike advances, not of substituted retained pairs, as in [3207 §§1–2][3207].

Choose diameter edges \(01,34,67\) on eight consecutive retained vertices of the long component and one edge from each of two other components. These are five induced original edges; no suppressed vertex is used as a replacement. The projective head-exchange calculation in [3207 §1][3207] gives
\[
 p/D^2\le \sin^2(\pi/10)=(3-\sqrt5)/8<1/10 .
\]
At a real marked switch the two original same-shore active sides have lengths \(z_1,z_2\in\{m,\ell\}\). Its actual unit corner gives
\[
 p=2z_1z_2 v,\qquad v=\cos\bigl(\arcsin(z_1/(2D))+\arcsin(z_2/(2D))\bigr)>1/2
\]
by the three-vector switch identity in [3207 §2][3207]. For the ratio of these sides, \(1\le t\le\ell/m<2\) by [1319][1319]. Thus \(v(1-v^2)\le (p/D^2)(t+2+1/t)/8<9/160\), using the sine addition upper bound. Concavity and the endpoint evaluations on \([1/2,97/100]\) imply \(v>97/100\).

For a terminal diameter \(AB\) of any cut \(UV\), write \(a=UA\), \(s=VB\) for nearby active–cut sides in \(\{m,\ell\}\). The actual arms give \(UB=VA=UV=1\). The two true diameter ends \(A,B\) lie on opposite sides of \(UV\). In the frame \(U=(0,0)\), \(V=(1,0)\) we may take \(A=(a^2/2,a\sqrt{1-a^2/4})\), \(B=(1-s^2/2,-s\sqrt{1-s^2/4})\). Squared subtraction gives
\[
 p=2as\cos(\arcsin(a/2)-\arcsin(s/2)).
\]
The right side increases strictly in either side for \(0<a,s<1\): the cosine's angle difference has magnitude below \(\pi/6\), and the factor subtracted from \(1\) in the normalized derivative has absolute value below \(1/3\). At the same unordered side pair \(z_1,z_2\) its angle difference in absolute value is smaller than the switch angle sum. Indeed the difference is at most \(|z_1-z_2|/\sqrt3\le(z_1+z_2)/(3\sqrt3)\), while the sum is at least \((z_1+z_2)/(2D)\); the head-exchange bound gives \(D^2<10/9\). Consequently the cut formula at that pair would be strictly greater than \(p\). The ordered pairs \((m,m),(m,\ell),(\ell,\ell)\) form a strict coordinatewise chain, so the actual cut has lower product tier. Since \(v z_1z_2\le as\), this gives \(\ell/m<100/97\). Also the monotone cut formula gives \(p\ge2m^2\), and the marked switch gives \(p\le2\ell^2\).

For \(x\in[m,\ell]\) put \(r_x=(p+x^2)/(2Dx)\). The last inequalities give \(m/D<9/40\) and
\[
 0< r_x\le \ell^2/(Dm)+\ell/(2D)
 < (9/40)\bigl((100/97)^2+50/97\bigr)<2/5 .
\]

## 3. A span-nine chord strictly below \(d\)

Label the cut immediately before a true bare component as \(0,11\). The bare edge is exactly \(1,12\), and the next cut is \(2,13\): both first active indices of that component form its sole diameter cell and both next advancing gaps contain singleton cuts. This is the genuine advancing-list order of [1960 §1][1960]. Set \(A'=1,B'=12,U'=2,X'=11\). The cyclic order \(1,2,11,12\) puts \(U',X'\) on the same strict side of the bare diameter \(A'B'\). The actual arms give \(U'B'=X'A'=1\), and the adjacent sides \(x=U'A'\), \(y=X'B'\) are \(m\) or \(\ell\).

Put \(A'=(0,0),B'=(D,0)\) and use the common positive side. Then \(U'=(xr_x,x\sqrt{1-r_x^2})\) and \(X'=(D-yr_y,y\sqrt{1-r_y^2})\). The same-side reciprocal identity, also used locally in [3216 §2][3216], follows by squaring:
\[
 |U'X'|^2=1-p-2xy\left(\sqrt{1-r_x^2}\sqrt{1-r_y^2}-r_xr_y\right)<1-p<d^2 .
\]
The parenthesis is positive since \(r_x^2+r_y^2<1\). But \(2,11\) span nine in the closed cut arc \(0,\ldots,11\), where their length is \(d\) by §1. This contradiction handles every occupied-jump configuration. Combined with the vacant-jump theorem, it proves the stated cut-polygon result. \(\square\)

The companion exact arithmetic checks are auxiliary, not a substitute for the analytic geometry. For reproduction use sha256sum -c 3219.sha256 and python3 -IB verify.py | diff -u replay.txt -.

[1319]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2444]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[3200]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[3205]: https://github.com/blakestone-x/math/blob/95af4289aacd6e61a85c968697533ae49170092e/Erdos-132-convex-lattice/four-components-all-four-cuts-long-orders25-and26-3205/theorem.md
[3207]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[3214]: https://github.com/blakestone-x/math/blob/044fa782bb1d6124ef6746adcaf8400321a9e48d/Erdos-132-convex-lattice/matching-cut-polygon-21-vacancy-orders25-and26-3214/theorem.md
[3216]: https://github.com/blakestone-x/math/blob/ba74a22b54ac2f8888ba90398bc1c0b2440ab494/Erdos-132-convex-lattice/third-smallest-side-matching-cut-polygon-21-orders25-and26-3216/theorem.md
