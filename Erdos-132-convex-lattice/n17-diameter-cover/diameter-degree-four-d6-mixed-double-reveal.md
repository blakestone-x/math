# Six-chord double contacts: mixed near/interior novel reveals are impossible at seventeen points

**Proposition.** In the degree-four, six-chord residual for seventeen points, a true crossing with both opposite extreme contacts cannot reveal the novel label at the near extreme of one endpoint and at an interior anchor for the other endpoint. This does not rule out two interior reveals. Combined with [the single-interior-reveal exclusion](diameter-degree-four-d6-one-interior-reveal.md), [the single-near-reveal exclusion](diameter-degree-four-d6-one-near-reveal.md), and the [all-old](diameter-degree-four-d6-all-old.md) and [duplicate-near](diameter-degree-four-d6-duplicate-near-novel.md) exclusions, any surviving double-contact true crossing in the six-chord case would have to reveal the novel label at an interior anchor for both endpoints.

The setup uses the [degree-four true crossing and phase ledger](diameter-degree-four-d6-novel-profiles.md). Write \(x,y,z\) for the increasing-position arc gaps, orienting \(x<z\), and \(\delta=x+y+z<\pi/3\). Put \(S_u=2-2\cos u\) and \(\ell_u=2\sin(u/2)\). The angleified novel label is \(n\). All labels below are in the direct anchor order \(A_0,A_1,A_2,A_3\), even for \(Q\), where the incidence values decrease.

## 1. Shared spans and the 46 linear profiles

By the [strict inverse derivative comparison](diameter-degree-four-d6-one-near-reveal.md#1-shared-label-spans-impose-a-consistent-radius-ordering), for fixed angleified labels \(a<b\) in the common range, the angular deviation span needed to cross from \(a\) to \(b\) strictly decreases with the endpoint radius. Here \(n\) and the unit label \(\pi/3\) are shared. The near-revealing endpoint traverses that interval along the **whole** arc of span \(\delta\); at the other endpoint, the span from its interior novel slot to its opposite unit is strictly smaller. Thus the near-revealing endpoint has strictly smaller radius. In particular all further shared-label span differences must agree with this fixed sign; there is no unknown choice of the sign.

First keep the 46 mixed profiles of the [Fourier–Motzkin contraction ledger](diameter-degree-four-d6-novel-profiles.md), then intersect their projected ratio polygons with the strict linear forms for all shared label pairs, including \(n\) and the unit. This excludes ten. The survivors and the exact interval replay below are:

| Angular chamber | Initial profiles | Shared-span exclusions | Closed by support/extension intervals |
|---:|---:|---:|---:|
| 0 | 12 | 1 | 11 |
| 1 | 10 | 2 | 8 |
| 2 | 0 | 0 | 0 |
| 3 | 0 | 0 | 0 |
| 4 | 24 | 7 | 17 |

The surviving polygons are merely necessary angle-ratio sets, not geometric supports. The original four-variable contraction inequalities also supply an outward box enclosure of the shared novel angle \(n\).

## 2. Two reconstructions of the seven references

In diameter coordinates \(P=0,Q=1\), the anchors are above the real axis, \(O\) is below it, and the short arc rotates clockwise. There are two **doubly known** anchors: the extreme not containing a novel tag and the interior anchor not containing a novel tag. From their known squared incidences \(a,b\) to \(P,Q\) one obtains their coordinates
\[
 X=(a-b+1)/2,\qquad Y=+\sqrt{a-X^2}.
\]
For these anchors \(B,B'\) in arc order, let their span be \(\gamma>0\), \(V=e^{-i\gamma}-1\), \(D=2-2\cos\gamma\), and \(\Delta=B'-B\). The necessary chord equation and reconstruction are
\[
 |\Delta|^2=D,\qquad VO=BV-\Delta,\qquad VA_i=BV+\Delta(e^{-is_i}-1),
\]
where \(s_i\) is the signed angular offset from \(B\). Test this reconstruction against the other two anchors' prescribed old incidences and against a common squared novel value at their two missing slots. The novel squared value also lies in its angle box and in the two incidence orders.

The two unknown incidences occur at different anchors and different diameter endpoints, giving a useful exact coordinate cancellation. If the novel is \(P A_0\) and \(Q A_i\), then \(2(X_0+X_i)=1+|P-A_i|^2\); if it is \(Q A_3\) and \(P A_i\), then \(2(X_3+X_i)=3-|Q-A_i|^2\). These follow from \(2X=1+|P-A|^2-|Q-A|^2\) and remove the unknown squared label from the two horizontal constraints. The checker also tests the two radial squares against the palette, with their strict order in the correct direction and both below one.

A redundant reconstruction starts directly with the two extremes. They have the same explicit complex formulas as in [the double-contact certificate](diameter-degree-four-d6-double-contact-old.md#2-reconstruction-in-diameter-coordinates), using the interval for the novel angle at its near extreme and the exact old angle at the other. The [near-reveal circle-intersection formula](diameter-degree-four-d6-one-near-reveal.md#2-recover-the-support-from-three-doubly-known-anchors) can additionally narrow the unknown near coordinate when its denominator is bounded away from zero. Then use the full span \(\delta\) in the reconstruction identities. Either reconstruction can reject a cell; if an interval denominator is unsafe, no conclusion requiring the quotient is drawn.

Each near angle is smaller than an old interior angle of its own endpoint (the near-revealing endpoint has both interior angles old). Therefore both near angles are below \(\delta\), and the same double-contact chord bound gives \(\delta>\pi/5\). The code triangulates each ratio polygon and uses the relaxed scale range \([3/5,22/21]\). All arithmetic uses the earlier exact outward-rounding scheme and sine/cosine alternating Taylor bounds. Where appropriate we use the same [eight-label extension check](diameter-degree-four-d6-one-interior-reveal.md#2-rigorous-enlargement-tests-on-regular-cells): assign palette values to the distances from \(P,Q\) and another reference with vertical interval excluding zero, recover the position by linear subtraction, and test the other incidences using intervals. Fewer than ten remaining assignments excludes a seventeen-point extension throughout that cell.

## 3. Three boundary refinements

For brevity we refer to the detailed clustering proofs and exact small-distance determinant replay in [the single-interior packet](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates). In particular, if all small labels are at most \(1/4\) and all large labels at least \(3/4\), there are at most three primary small-distance clusters. Two small labels give at most five points per cluster. We also use its aligned two-scale lemma: if a primary cluster uses distances \(a,b,c\) with \(a/b<1/100\) and \(0.95a<c-b<a\), it has at most four points. All gates below are interval-verified in the cells where they are applied.

* If \(P=(x,z,n,1)\), \(Q=(1,\delta,y+z,n)\), and the palette split has small \(x,z\) and large \(y,x+y,y+z,\delta,n,1\), there are only two short labels. The total is at most fifteen by the primary clustering bound.

* If \(P=(x,y,n,1)\), \(Q=(1,\delta,y+z,n)\), use the [first-two derivative boundary estimate](diameter-degree-four-d6-one-interior-reveal.md#3-boundary-refinements-when-z-dominates). Its proof needs only \(P\)'s first two labels \(x,y\), \(Q\)'s first three \(1,\delta,y+z\), and the unit triangle at \(Q\); the final \(Q\) label was not used. In detail, in the counterclockwise \(O\)-centered frame \(A_0=1\), \(q=Q-O\),
\[
 R=\ell_y/\ell_x = |2\cos(x/2)-e^{-ix/2}q|
\]
by the negative \(x\)-rotation of \(A_0\) to \(P\) about \(Q\). Put \(A=(1-|q|^2)/2\) and \(S=\sin^2(y+z)\). Contraction gives \(y<2x\), while \(y>x\) in the chamber under test, so the same \(Q\) mean-slope argument gives
\[
 |q|^2>S/4,\qquad (1-4A/3-A^2/S)R^2<1 .
\]
These are robust at the dominant-\(z\) boundary; the exact interval tests use the full extreme reconstruction as in the earlier proof.

* If \(P=(n,y+z,\delta,1)\), and \(Q=(1,\delta,n,\beta)\) with \(\beta=y\) or \(\beta=x+y\), the primary gate has small \(x,y,x+y\), and all other labels large. In this gate require \(x,y\le1/1000\), \(\sin(y+z)\ge1/2\), and \(r_P\le1/250\). The checker may establish the last gate either by the interval for the radius itself, or by the following purely geometric bound. The shared novel distance is \(\ell_n=|Q-A_2|=|P-A_0|\), so
\[
 \ell_n\ge \ell_z-\ell_\beta
\]
by the triangle inequality about \(A_3\). In the \(O\)-centered frame \(A_0=1\), \(P\)'s argument lies between \(\delta-\pi/2\) and zero, hence \(\operatorname{Re}P\ge r_P\sin\delta\). Its exact near squared incidence gives \(2\operatorname{Re}P=1-\ell_n^2+r_P^2\), and \(r_P<1\) gives the necessary bound
\[
 r_P(2\sin\delta-1)<1-\ell_n^2.
\]
When the denominator is positive, the interval lower bound on \(\ell_z-\ell_\beta\) gives an upper bound on \(r_P\), used in the gate. Now the mean \(P\) slope from \(A_1\) to \(A_2\) is \(x/y\le r_P/\sin(y+z)\le 1/125\). Write \(a=\ell_x,b=\ell_y,c=\ell_{x+y}\). The small-angle gates give \(a/b<1/100\), and the chord derivative and strict triangle inequality give \(c-b\ge x\cos((x+y)/2)>0.95a\) and \(c-b<a\). Thus the aligned two-scale bound applies, giving at most four points in each primary cluster, hence at most twelve altogether.

These refinements use no assumption that a nonempty closed interval cell near a collapsed set of gaps contains a strict-angle support.

## 4. Replay

All 46 profiles are exhausted: ten by the strict shared spans, and 36 by exact interval certificates, with 93,984 cells and maximum depth 36. A depth or work limit without a rigorous exclusion is reported as a failure. The verifier is standard Python 3, using the previously established small-distance and aligned two-scale lemmas for the explicit boundary interval gates.

`python diameter-degree-four-d6-mixed-double-reveal.py | diff -u diameter-degree-four-d6-mixed-double-reveal-replay.txt -`.
