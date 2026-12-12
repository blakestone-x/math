# Short middle symmetric arc: some true crossing must reveal all three novel lengths

**Theorem.** Let \(S\) be a seventeen-point planar set with at most eight distances, whose diameter graph has vertex-cover number at least four. Suppose a degree-four diameter vertex \(O\) has its four diameter neighbors on a short arc with gaps \((a,b,a)\), \(0<b<a\), in their angular order. Then **some true crossing has all three distinct novel lengths among its eight anchor incidences**, in addition to the four anchor chord lengths and the diameter already known on the star. In particular the whole eight-distance palette occurs on that seven-point crossing support. This is a reduction, not an exclusion of the three-reveal chapter.

By the [degree-four structure lemma](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support), the aperture \(\delta=2a+b\) is strictly below \(\pi/3\), and \(G-O\) has a three-edge matching; at most two matching edges are incident to the extreme anchors. A true crossing is a diameter edge whose endpoints are both outside the five-vertex star. The [single-reveal exclusion](../d4-symmetric-short-middle/README.md) requires at least two distinct novel lengths on each crossing; the [two-reveal symmetry theorem](../d4-symmetric-short-middle-two-asymmetric/README.md) shows that a two-reveal true crossing is reflected and lies in one of thirteen remaining angular rows, eleven double-contact and two contactless. No one-contact row survives. The exact argument below proves:

* A reflected two-reveal crossing with two contacts cannot occur under the diameter-cover hypothesis.
* A reflected two-reveal crossing with zero contacts cannot coexist with any contact at an extreme anchor other than its own spoke from \(O\).

If the latter crossing occurs, another true crossing exists by the matching. Two distinct reflected crossings have endpoints \((h,\pm1/2)\) and \((h',\pm1/2)\) for \(h\ne h'\), so the opposite pair between them is farther than one. The second crossing must therefore reveal three novel lengths. This also proves the theorem if the first crossing chosen from the matching is already a three-reveal crossing.

## 1. Why testing one extra extreme contact suffices

In a double-contact case the five vertices \(O,A_0,Q,P,A_3\) form an odd diameter cycle. By the [odd-trunk lemma](../diameter-degree-four-structure.md#2-exact-odd-trunk-profiles-when-the-diameter-has-multiplicity-at-most-ten), the only other edges are leaves incident to that cycle. Only that unrestricted structural conclusion is used, not the subsequent diameter-multiplicity cap of the cited section. Unless a new leaf touches \(A_0\) or \(A_3\), the three vertices \(O,P,Q\) cover all diameter edges. Reflection of the support interchanges the two extremes, so it suffices to exclude an extra contact \(R\) with \(R A_0=1\). For zero-contact rows the same test excludes an arbitrary contact \(R\) at \(A_0\) (and by symmetry at \(A_3\)).

Use midpoint coordinates
\[
 A_0=(C,-T),\quad A_1=(c,-s),\quad A_2=(c,s),\quad A_3=(C,T),\quad
 P=(h,-1/2),\quad Q=(h,1/2),
\]
where \(C=\cos A,T=\sin A,c=\cos B,s=\sin B,\ A=a+b/2,\ B=b/2\). For every valid candidate \(R=(x,y)\ne Q\) with \(R A_0=1\), the outside-ray condition and \(OP,OR<1\) give \(0<x<C\), \(0<y\), and \(h<C\). From \(RP\le1\) we have \(y<1/2\) (equality would force \(R=Q\)). From the contact circle's equation \((C-x)^2+(y+T)^2=1\) and \(Q A_0\le1\), we get \(x<h\). This last comparison works whether or not \(Q\) itself contacts \(A_0\): the left contact point at ordinate \(1/2\) has abscissa at most \(h\).

All three nonhost anchor distances strictly increase from \(Q\) to \(R\). For \(X=(x_X,y_X)\) one of \(A_1,A_2,A_3\),
\[
 |R-X|^2-|Q-X|^2
 =1-|Q-A_0|^2-2(x-h)(x_X-C)-2(y-1/2)(y_X+T)>0 .
\]
The last term is strictly positive and the others are nonnegative. Also, putting \(\rho=|Q|^2=|P|^2\), we have
\[
 |R|^2<\rho,\quad |R-Q|^2<\rho,\quad
 |R-P|^2-\rho=2(C-h)x+(1-2T)y>0 .
\]
For the third inequality use \(|R|^2=2Cx-2Ty\) from unit contact to \(A_0\). Therefore if \(\rho\) is outside the seven measured labels and uses the eighth, each of these three \(R\)-distances must be measured.

There is one more useful exact guard near coincident inner anchors, for double-contact \(Q\) only. Suppose the measured possibilities for \(R A_1^2,R A_2^2\) are only the two inner squares \(L_1=Q A_2^2<L_2=Q A_1^2\), and the only possible measured value of \(RQ^2\) is \(S_b\); also check that \(RQ^2\) is separated from the interval for \(R A_1^2\). By the strict comparison, \(R A_1^2>L_2\) uses the eighth label. Then \(RQ=\ell_b\), and \(R A_2^2=L_2\), since \(R A_2^2>L_1\) and it strictly differs from \(R A_1^2\). But with equal unit contact to \(A_0\),
\[
 R A_2^2-Q A_2^2=2(A_2-A_0)\mathbin{\cdot}(Q-R)
 \le 2\ell_{a+b}\ell_b.
\]
The required change is \(Q A_1^2-Q A_2^2=2s=\ell_b\). Thus whenever \(S_{a+b}<1/4\) the guard excludes \(R\). The replay checks the needed label-availability conditions by directed intervals, not by numerical equality testing.

## 2. Phase and point generation with one extra contact

The tangent variables \(u=\tan(A/2),v=\tan(B/2)\) and phase rectangle are those of the [two-reveal directed cover](../d4-symmetric-short-middle-disjoint-two/README.md#2-covering-the-phase-domain-without-singular-omissions). Each list has a measured old nonunit incidence, so \(u>1/12\) and, for contacts, \(u>1/8\). Positive \(v\), \(u(1-3v^2)>3v-v^3\), \(T<1/2\) are necessary; a cell is not rejected merely because it straddles a strict boundary. One known extreme square fixes \(h\): for double-contact rows \(h=C-\sqrt{1-(1/2+T)^2}\); for the two contactless rows the near square \(f\) is known and \(h=C-\sqrt{f-(1/2-T)^2}\). The minus root is forced by \(h<C\). Check all specified old squares and order all seven observed labels. In row 143 the near label is \(\delta\) and the far is unit, so \(4T^2=1-2T\) fixes the exact positive value \(T=(\sqrt5-1)/4\); the verifier restricts the phase rectangle to the corresponding directed interval for \(u=T/(1+\sqrt{1-T^2})\) and subdivides only in \(v\).

Any extra \(R\ne O\) has at least two measured incidences on the four unit anchors: at most two can carry the one unmeasured label, by the two-circle intersection property. The host is measured unit; choose one of \(A_1,A_2,A_3\) with another measured radius. For each chosen anchor \(A_j\) with squared tag \(q\), put \(V=A_j-A_0,\ m=|V|^2,\ \alpha=(1+m-q)/(2m)\). The only possible point is
\[
 R=A_0+\alpha V+\sqrt{1/m-\alpha^2}\,V^\perp
\]
where \(V^\perp=(-V_y,V_x)\). The positive-side branch is forced by \(x<C,y>0\) and by \(V_x\ge0,V_y>0\). The square root is enclosed outward, retaining any allowed nonnegative radicand. The previous section removes all tags at or below \(Q\)'s matching slot. A generator is impossible if some squared reference distance exceeds one, or if it requires two distinct unseen labels. Distinctness is certified either by disjoint squared-distance intervals or, for two anchor incidences, by the exact strict monotonicity at \(R\)'s outside ray. These tests include the \(\rho\) rule and the inner-pair guard above. Discarding every generator settles the cell without increasing its cardinality estimate.

## 3. Explicit terminal boundary covers

The remaining cells fall into the following checked covers. They are directed covers of all feasible phases, not claims that the enclosed algebraic solutions exist, are unique, or are realized by seventeen points.

### Nearly saturated aperture and tiny middle gap

Only rows 40 and 90 finish in this guard. Write \(\eta=1/2-T\) and \(w=C-h=\sqrt{2\eta-\eta^2}\). The certificate has \(T>0.499999\), i.e. \(0<\eta<10^{-6}\). The squared radial value \(\rho\) must use the eighth label, because it is in the high band \(1\pm0.005\) as are only the measured unit and \(S_\delta\), and
\[
 \rho-S_\delta=(1/2-T)(6T+4)-2Cw<0.
\]
Indeed the first term is below \(7\eta\) and \(2Cw>1.72\sqrt{\eta}\) in this range. All measured other long squared labels, as checked, lie in \(0.267949\pm0.005\). In row 90 the only short length is \(\ell_b<0.01\). In row 40 the shorts are \(\ell_b,\ell_{n_1}<0.01\) with \(\ell_{n_1}>2\ell_b\): the first and second near labels are \(n_1,g\), so \(S_{n_1}=2\eta\), and the prescribed inner-near equality gives
\[
 (1+2T)s=2w(c-C)+\eta(1/2+T)+w^2 .
\]
Using \(c-C<0.14\), \(\eta/w<0.001\), \(w<0.0015\), \(1+2T>1.99\) yields \(s/w<1/4\), and \(2s=\ell_b<w/2\le\ell_{n_1}/2\).

Short adjacency is an equivalence relation, because the sum of two short lengths is below every long length. One short length in a class gives at most three equilateral points. For two short lengths \(x<y\) with \(y>2x\), a class again has at most three points. If there is no \(x\)-pair, the points are equilateral. If an \(x\)-class has three points, they form an equilateral triangle; no other point can be distance \(y\) from all three, since the sole equidistant point is their center at distance \(x/\sqrt3\). If a pair is an \(x\)-class of size two and there are two outside points, both are at distance \(y\) from the pair. The two intersections of those equal circles have distance \(2\sqrt{y^2-x^2/4}>y\), impossible. These are all four-point possibilities. The interclass representative distances are in the two specified long squared bands. Integer interval evaluation of the [doubled Gram determinant](../d4-symmetric-short-middle-two-asymmetric/README.md#exact-three-band-gram-check) admits 28 out of 64 local quadruple labels; appending vertices over the two bands gives prefix counts \(4,13,1,0\) at orders 3, 4, 5, 6. Thus at most five classes exist, for at most fifteen points overall.

### Three six-measured small phase rectangles

The first two rectangles are near the two isolated one-reveal supports of the primary packet. Their rational centers in \((u,v)\), given by integer numerators over \(10^8\), are \((23376483,6054170)\) and \((20325834,3578818)\), each with half-width \(6/10^8\). They keep as measured the four chord lengths, unit, and whichever of the two novel incidence labels stays separated from the chord palette in that rectangle. The second novel need not coincide with any other distance. The third rectangle, centered at \((23866493,7825323)/10^8\) with the same half-width, lies near the merging old gaps \(b=a\) and keeps the six measurements obtained by leaving \(b\) unassigned. The checker certifies these rectangles uniformly, not only on the merging curve \(b=a\).

In each rectangle, the seven-reference extension construction with six measured labels uses two-center measured circles, or one measured circle and an equal-radius pair bisector, or a triple circumcenter. These cover all candidates because at most two labels are unmeasured. The directed bounds exclude every candidate except those within \(10^{-3}\) of a reference, or within a fixed set of tiny nonreference squares. For those nonreference squares two unmeasured squared distances are forced above \(1/1000\), proving at most one point per square. In the reference neighborhoods a distinct point would use one unmeasured label for its short distance to the reference. Every other distance to the remaining six references stays in its current band after the perturbation, each band contains one measured label, and at most four incidences at any reference lie in one band. With only one more unmeasured label, only one band could see any change, so at least two distances are unchanged. Their circles have no second intersection that close by the certified reference altitudes. This argument allows the support itself to have already measured a seventh or eighth label; no use is made of exact algebraic equalities with a radial label. The three rectangles admit at most \(7+2,\ 7+3,\ 7+6\) points respectively.

### Two seven-measured small phase rectangles

The fourth terminal cover is the regular-pentagon contact row 143, with the exact \(u\) above and \(v\) in \(3556409/10^8\pm4/10^8\). The fifth is the isolated contact-generation region of the contactless row 132, centered at \((18445369,5584217)/10^8\) with half-width \(4/10^8\). With seven measured values, every candidate has two measured radii to the four anchors. Apply the [seven-measured upper-bound construction](../d4-symmetric-short-middle-disjoint-two/README.md#3-every-support-in-the-retained-hull-has-at-most-nine-extensions) with the two respective point pools. Near-reference boxes contain no new point, and two points in one nonreference box would spend their only unknown label on their mutual short distance, forcing identical distances to the references; the directed arithmetic checks the relevant separation between measured levels. The reported maxima are \(7+2\) and \(7+3\) points. These two certificates do not presume existence of an exact phase reaching their respective boxes.

## Replay and scope

Place this directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The code checks the unchanged primary verifier digest before importing its exact angular profiler and integer interval arithmetic. Each child is closed for both sides of its splitting boundary; every unresolved cell hard-fails at the depth limit. The thirteen reflected rows sum to 15,887 directed visits, maximum depth 48. Terminal guard counts in the order [two-band, six-measured rect 1, rect 2, rect 3, seven-measured rect 4, rect 5] are [820, 10, 5, 4, 1, 5]. No floating-point test influences these results. This theorem supplies a **full-palette crossing** in the strict short-middle chamber; it does not settle the three-reveal geometry or the overall seventeen-point problem.
