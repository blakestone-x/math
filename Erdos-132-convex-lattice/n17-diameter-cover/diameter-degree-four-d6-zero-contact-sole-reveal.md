# Six-chord zero-contact crossings: no sole novel reveal at seventeen points

**Proposition.** In the seventeen-point degree-four six-chord residual, let \(PQ\) be a true crossing with no extreme contact. The sole novel distance cannot be revealed in the anchor incidence list of exactly one of \(P,Q\). Together with the [all-old exclusion](diameter-degree-four-d6-all-old.md) this leaves only zero-contact crossings in which **both** endpoints reveal the novel label. This is not an exclusion of that two-reveal residual.

## 1. Profile and radius completeness

Use the [four-anchor crossing setup](diameter-degree-four-structure.md). Reflect and rename the endpoints if necessary so that \(P\) reveals the novel angleified label \(n\), \(Q\) does not, and the first anchor is nearest to \(P\). Include all ten angular chambers: five with \(x<z\), and their reversals with \(x>z\). Thus no phase is discarded by fixing which endpoint reveals \(n\). Write \(\delta=x+y+z\), \(\ell_t=2\sin(t/2)\), \(S_t=\ell_t^2\). Pick three increasing old labels with \(n\) inserted once for the \(P\)-list, and four decreasing old labels for the \(Q\)-list. Neither list contains the unit label. Filter by strict angle contraction and Fourier–Motzkin projection as in the [one-contact setup](diameter-degree-four-d6-one-contact-contact-only.md), but without a rotor or a unit-contact inequality. Both \(x,z\) orderings are needed in every novel slot. If both pairs of opposite near and far labels are equal, the [symmetric support theorem](diameter-degree-four-d6-symmetric.md) applies (including zero contacts). Otherwise treat the three radius relations separately.

At fixed angleified label the inverse derivative decreases strictly with radius, giving the usual sign requirement on the difference of angular spans between each pair of shared labels. The following two comparisons also apply without contacts. Parametrize each endpoint's increasing incidence curve by distance \(s\) along the arc from its own near extreme. If \(r_P\le r_Q\) and \(P\)'s final label is strictly larger, then \(P(s)>Q(s)\) for every \(s\): otherwise the inverse integral at \(P\) to its final label is strictly larger than the corresponding one at \(Q\), though both equal \(\delta-s\). If \(r_P\le r_Q\) and \(P\)'s initial label is strictly smaller, then \(P(s)<Q(s)\) throughout by comparing the inverse integrals from the initial labels to the current ones. Exchange \(P,Q\) for the reverse radius comparison. At equal radius both directions may apply; conflicting strict comparisons discard the case. Only old, chamber-determined initial or final comparisons are used in these tests.

For a branch with one curve strictly above the other at matched offsets, a tag from the dominating curve at a weakly larger offset must be strictly larger than the other tag. For each tag pair, if its dominating offset minus its other offset is nonnegative over the base ratio polygon, impose this strict tag inequality before exact projection (including a novel tag if needed). If the offset order is not fixed but a contradictory tag comparison follows from two old tags or equality of tags, require the dominating offset minus the other offset to be strictly negative. Combine these tests with the signed shared spans. Equality of radii imposes zero shared-span differences; explicitly intersect these lines with the branch polygon. Retain equality segments and points unless empty or confined to a forbidden strict face. This covers all physical equal-radius phases and does not assume nonzero angular gaps in the interval closure.

## 2. Exact support and paired radial-label tests

At least three anchors have both incidences fully old. In diameter coordinates \(P=0,Q=1\), their abscissae and positive ordinates are \(X=(1+u-v)/2,\ Y=\sqrt{u-X^2}\), where \(u,v\) are the squared incidences. Their triangle with \(P,Q\) gives \(1<2\ell_\delta<2\delta\), so use the closed scale range \([1/2,22/21]\). Use the first and last of the known anchors for the [clockwise two-anchor reconstruction](diameter-degree-four-d6-one-contact-contact-only.md#3-a-direct-exact-support-test) of \(VO,VA_i\); independently enclose from the two extreme anchors with the projected novel box used if needed. Check the expected sides, old incidences, the recovered novel interval, radial sign, and radial labels. The [paired radial-label test](diameter-degree-four-d6-one-contact-double-distinct-p-a1.md#arc-profiles-and-directed-geometry) supplies a further necessary enclosure: for each pair of compatible squared labels for \(OP,OQ\), reconstruct \(O\) below the diameter, test \(A_0O=1\), and rebuild the whole arc from \(A_0\) and that center, comparing all assigned incidences and scale-free branch conditions. All arithmetic is exact and directed on whole cells. No count of potential later points is used.

There is also a direct necessary inequality for all true crossings, independent of radii. Write \(u=P-A_0,\ v=Q-A_3,\ w=A_3-A_0\), as vectors. Expanding \(|w+v-u|^2\) gives
\[
 1=|P-A_3|^2+|Q-A_0|^2-S_\delta-2u\cdot v.
\]
Hence \(1+S_\delta-S_{p_3}-S_{q_0}\le2\ell_{p_0}\ell_{q_3}\). Besides testing this with directed intervals, if the two far labels are old with sine at least \(1/2\), the left side is at least \(2\delta-p_3-q_0\). Indeed \(1\ge S_\delta\) and \(S_t'=2\sin t\ge1\) throughout either far-angle deficit. When \(p_0=n\) bound its near angle by the next old \(p_1\). If the linear far-angle deficit coefficient-wise dominates one of the two old near bounds, and the other near bound is \(<1/2\), the required inequality is impossible. This handles even cells with a collapsed gap in their closure, without dividing by a gap.

## 3. Additional directed boundary gates

The size gates only apply where their stated angular and length inequalities hold throughout the cell. As in [the same-anchor proof](diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries), if all short distances are at most \(1/4\) and all long ones are at least \(3/4\), short adjacency is an equivalence relation and there are at most three primary classes. In particular if \(\ell_x,\ell_z\) are the only short lengths, the standalone two-distance certificate bounds each class by five. This gate uses all old \(P\)-labels to get a lower bound for the novel length by the triangle inequality through another anchor: for any old incidence \(p_i\), \(\ell_n\ge|\ell_{p_i}-|A_i A_m||\) if \(p_m=n\). A directed lower bound \(\ge3/4\) suffices when \(x,z\le10^{-3}\) and the other four old labels are long.

A local equality gives several additional geometric exclusions in the same small-\(x,z\) region. Suppose an endpoint's incidence to its second anchor equals the chord of its first gap \(g\le10^{-3}\). Let \(r<1\) be its radius, \(\varepsilon=1-r\), and \(\theta>0\) its outward angular deviation from its first anchor. The exact equality is
\[
 \ell_g^2=\varepsilon^2+r\ell_{g+\theta}^2.
\]
It implies \(\varepsilon<\ell_g^2\), and \(\ell_{g+\theta}-\ell_g\le\ell_g(r^{-1/2}-1)\le2\ell_g\varepsilon\). Since \(g+\theta<\pi/2\), the chord-length increase is at least \(\theta/\sqrt2\), and the endpoint's near length is
\[
 \sqrt{\varepsilon^2+r\ell_\theta^2}<2\ell_g^2.
\]
If \(P A_1=\ell_x\) and \(Q A_0=\ell_{\delta-x}\), then \(1=PQ\le P A_0+Q A_0\) instead requires \(P A_0\ge1-\ell_{\delta-x}\ge x\cos(\delta/2)>0.8x\), a contradiction. If \(Q A_2=\ell_z\) with \(Q\)'s near old tag \(x\), and \(P A_3=\ell_{\delta-z}\), the same contradiction comes from \(Q A_3<2\ell_z^2\) and \(Q A_3\ge1-\ell_{\delta-z}>0.8z\). If that \(Q\)-profile instead has \(P A_2=\ell_{y+z},P A_3=\ell_\delta\) and \(P\)'s near tag \(x\) or \(z\), it gives \(\ell_x<2z^2\) and hence \(x/z<0.003\). But \(x/z\) is also \(P\)'s last mean slope, which is \(>0.99\) since \(r_P\ge1-\max(x,z)\ge0.999\) and \(\sin(y+z)\ge1/2\) on that gate. Here and below use
\[
 \lambda'^2=1-\frac{2A}{1+\cos\lambda}-\frac{A^2}{\sin^2\lambda},
 \qquad A=(1-r^2)/2,
\]
so \(\lambda'^2\ge1-4A/3-4A^2\) whenever \(\sin\lambda\ge1/2\).

Finally, when \(x\) dominates and \(y,z\) are tiny, the tested \(Q\)-suffix \((y+z,y,z)\) implies \(z<y<2z\), by contraction at its last two steps. For \(P\)-incidences \(x+y,\delta\) spanning the gaps \(y\), or \(y+z\) if the novel entry is interior, their mean slope is \(z/y\), respectively \(z/(y+z)\).

* If \(P\)'s near label is \(x\), \(r_P(2\sin\delta-1)<1-S_x\) by its side-sector bound \(\cos\arg P>\sin\delta\). The tested exact numerical gate gives \(r_P\le1/250\) and \(\sin(x+y)\ge1/2\). The derivative upper bound \(r_P/\sin(x+y)\) forces \(z/y<0.009\) in either mean-slope case; already \(y<2z\) gives a contradiction.
* If \(P\)'s near label is \(y+z\), the gate has \(y,z\le10^{-3}\). Then \(r_P\ge1-y-z\) so the derivative lower bound gives \(>0.998\). It directly contradicts the mean slope \(z/(y+z)<1/2\) in the interior case. In the far case it yields \(0.998<z/y<1\). The small squared labels, divided by \(\ell_y^2\), all lie within \(1/50\) of \(1\) or \(4\), since \(\ell_t/t>0.999\) for \(0<t\le2\cdot10^{-3}\). The standalone robust Gram check rejects every one of the 64 assignments of these two bands on four vertices. Each primary class therefore has at most three points.
* Another interior array has \(P A_1=\ell_x,\ P A_3=\ell_{x+y}\) and near \(P\)-label \(y,z\), or \(y+z\). Its mean slope \(y/(y+z)<2/3\) contradicts the derivative lower bound \(>0.99\) from \(r_P\ge1-y-z\), \(y,z\le10^{-3}\) and \(\sin x\ge1/2\). Only \(Q A_2=\ell_y,Q A_3=\ell_z\) are needed to infer \(y<2z\) here.

All determinant tests in the checker are exact. For the classical two-distance bound the full rational polynomial division and the \(2^{15}\) global assignments are replayed, as in the same-anchor packet; the robust binary certificate expands the doubled Gram determinant about each exact center pattern, and checks that the sum of absolute nonconstant terms bounded at perturbation size \(1/50\) is strictly smaller than the absolute constant term.

## Replay

| Novel slot of P | Contraction profiles | Order/span exclusions | Symmetric | Exact interval closures |
|---|---:|---:|---:|---:|
| Near (A_0) | 220 | 59 | 0 | 161 |
| (A_1) | 335 | 46 | 49 | 240 |
| (A_2) | 521 | 53 | 73 | 395 |
| Far (A_3) | 255 | 74 | 0 | 181 |
| Total | 1331 | 232 | 122 | 977 |

The 977 interval profiles use 1,213 radius covers (280 explicit equal-radius), 43,561 directed cells, and a maximum depth of 36. The two-small-label and robust binary size gates close 102 and 46 cells, respectively. The direct opposite-corner inequality and its proportional far-gap variant close 6,286 and 460 cells, respectively. No extension count is used.

Standard Python 3, no external packages. Reaching the work or depth limit without a violated necessary condition is a hard failure.
`python diameter-degree-four-d6-zero-contact-sole-reveal.py | diff -u <(cat diameter-degree-four-d6-zero-contact-sole-reveal-replay-{1,2}.txt) -`
