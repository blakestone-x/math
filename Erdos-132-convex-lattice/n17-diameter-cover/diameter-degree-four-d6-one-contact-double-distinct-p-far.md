# Six-chord one-contact crossings: no distinct double reveal at the noncontact far extreme

**Proposition.** In the seventeen-point six-chord degree-four residual, orient a one-contact true crossing so \(QA_0=1\), with \(P\) noncontact. It is impossible for both endpoints to reveal the novel label at different anchors if \(P\)'s reveal is at its far extreme \(A_3\). In this slice \(Q\)'s reveal is at \(A_1\) or \(A_2\). Same-anchor and other noncontact slots are separate.

## 1. The angle and radius covers

Use the [one-contact setup and ten chambers](diameter-degree-four-d6-one-contact-contact-only.md). At \(P\) assign three increasing old labels followed by \(n\); at \(Q\) insert \(n\) in an old pair and append the unit label before reversing into arc order, requiring the resulting novel slot to be \(j=1\) or \(2\). Impose the rational strict contraction/Fourier–Motzkin constraints and the same rotor condition \(p_0+s_i>\delta\) whenever the old \(p_i\le s_i\). Retain both strict radius signs and any lower-dimensional equality cells using the [same-anchor branching proof](diameter-degree-four-d6-one-contact-double-same.md#1-profile-and-ratio-covers): shared pairs include the novel angleified tag, and contact dominance imposes the stated near-offset tests on \(r_Q\le r_P\). When a strict \(r_Q<r_P\) branch exists its closed interval cover also checks equality; otherwise the checker explicitly includes a separate equality cell whenever needed.

## 2. Exact geometry and common novel distance

With \(P=0,Q=1\), the completely known anchors are \(A_0\) and the other interior anchor. The latter has two old nonunit labels, giving \(1<2\ell_\delta<2\delta\) and the closed interval scale range \([1/2,22/21]\). Reconstruct the circle and the oriented arc from the two known anchors with \(V=e^{-i\gamma}-1\), \(D=|V|^2\), and \(\Delta=B'-B\), using
\[
 VO=BV-\Delta,\qquad VA(s)=BV+\Delta(e^{-is}-1).
\]
An independent enclosure uses the full arc with the projected interval for \(P A_3\). Both apply the common-novel horizontal identity
\[
 2\operatorname{Re}\bigl((VA_3+VA_j)\overline V\bigr)
 =D(2+S_{p_j}-S_{q_3}),
\]
by adding the two horizontal equations at the missing slots to cancel the common novel squared value. Additional necessary conditions are the incidences of each anchor, a common novel interval, sides of the diameter line, radial branch, and radial palette membership.

The [paired radial-label reconstruction](diameter-degree-four-d6-one-contact-double-distinct-p-a1.md#arc-profiles-and-directed-geometry) is a further exact test. Since both \(|O-P|\), \(|O-Q|\) are strictly nonunit, the eight-label requirement leaves at most seven candidate values each (the six old nonunit values and \(n\)). Restrict the pairs by the existing scaled intervals and branch sign. A pair \(u,v\) of squared labels determines \(O\) in diameter coordinates via \(X_O=(1+u-v)/2,\ Y_O=-\sqrt{u-X_O^2}\). Test \(|A_0-O|=1\) and agreement with \(VO\), reconstruct the whole arc as \(A_i=O+(A_0-O)e^{-is_i}\), and test every old incidence and the common novel interval there too. The cell is invalid if none of the paired labels survives these necessary tests. Even when the novel label is one of the radial labels, each operation retains a conservative interval for all its actual equal values.

## 3. The only seventeenth-point test used

Where necessary, use the established [eight-label finite extension interval criterion](diameter-degree-four-d6-one-interior-reveal.md#2-rigorous-enlargement-tests-on-regular-cells). Choose a third support reference \(T=(X_T,Y_T)\) whose vertical interval avoids zero. For each of the \(8^3\) proposed squared labels \(a,b,c\) to \(P,Q,T\), the one possible position \(X,Y\) is determined by the two linear equations
\[
 X=(1+a-b)/2,\qquad
 Y=(a-c+|T|^2-2X_T X)/(2Y_T).
\]
Compute outward intervals, retain the assignment only if the norm-square and all remaining support incidences might match a palette label, and stop if ten possible assignments have already survived. Fewer than ten survivors on the whole cell exclude seventeen points, since the crossing support itself occupies seven places, and for any exact phase each assignment determines at most one additional point. This complement to direct geometry uses no assumptions about mutual distances of possible extra points, so it is conservative.

## Replay

| Novel slot at \(Q\) | Raw profiles | After rotor | Order/span exclusions | Exact interval closures |
|---|---:|---:|---:|---:|
| \(A_1\) | 215 | 77 | 17 | 60 |
| \(A_2\) | 142 | 35 | 0 | 35 |
| Total | 357 | 112 | 17 | 95 |

The replay checks 108 radius covers, including twenty equality-only covers, and visits 75,014 exact cells at maximum depth 24. At an unresolved limit the checker fails. No floating point or external packages:

`python diameter-degree-four-d6-one-contact-double-distinct-p-far.py | diff -u diameter-degree-four-d6-one-contact-double-distinct-p-far-replay.txt -`
