# Six-chord zero-contact crossings: no two distinct interior novel reveals

**Proposition.** In the seventeen-point six-chord degree-four residual a true crossing with zero extreme contacts cannot have both novel incidences at the two different interior anchors. Thus after the [same-anchor elimination](diameter-degree-four-d6-zero-contact-double-same.md), if both endpoints reveal novel, at least one novel incidence must be at an extreme anchor. The [opposite-extreme](diameter-degree-four-d6-zero-contact-double-opposite-extremes.md) and mixed regimes are separate.

## Exact support cover

Orient \(x<z\) as both endpoints reveal the novel label. Work in the five resulting chambers of the [six-chord setup](diameter-degree-four-structure.md). Assign an increasing old triple plus the novel tag at \(P A_i\), and the reversed \(Q\) counterpart with novel at \(Q A_j\), where \((i,j)\) is \((1,2)\) or \((2,1)\). The exact strict contraction/Fourier–Motzkin projection, symmetric exclusions, radius dominance, and explicit equality-phase handling are those of the [sole-reveal proof](diameter-degree-four-d6-zero-contact-sole-reveal.md#1-profile-and-radius-completeness). For the radius spans include \(n\) among the shared tags. Both extreme anchors have only old nonunit incidences. This gives \(\delta>1/2\) by their \(P,Q\) triangles, and permits the stable diameter-coordinate reconstruction from the full span \(\delta\). Include
\[
 2\operatorname{Re}\bigl((VA_i+VA_j)\overline V\bigr)
 =|V|^2(2+S_{p_j}-S_{q_i}),
\]
which cancels the common novel squared value, together with all exact radial-pair and arc comparison tests used in the [paired radial-label proof](diameter-degree-four-d6-one-contact-double-distinct-p-a1.md#arc-profiles-and-directed-geometry). No later-point extension count is used.

## Geometric and metric boundary gates

The [opposite-corner inequality](diameter-degree-four-d6-zero-contact-sole-reveal.md#2-exact-support-and-paired-radial-label-tests) applies to both old near and far pairs. Include its directed version and, when both far angles have sine at least \(1/2\), the proportional gap comparison: \(G=2\delta-p_3-q_0\le2\ell_{p_0}\ell_{q_3}\); if the gap coefficient vector of \(G\) dominates one near angle and the other near angle is below \(1/2\), this is impossible.

One remaining boundary pattern has \(p=(z,n,y+z,\delta)\), \(q_0=y+z,\ q_3=z\). When \(z\le1/100\) and \(\sin(y+z)\ge1/2\), the inequality gives \(x=G\le2\ell_z^2\le2z^2\). But \(P\)'s last mean slope is \(x/z\), and \(r_P\ge1-z\ge0.99\) by the near distance. The derivative lower bound
\[
 \lambda'^2\ge1-\tfrac43 A-4A^2,\qquad A=(1-r_P^2)/2\le0.01
\]
on this large-angle range gives \(x/z>0.99\), contradicting \(x/z\le 0.02\).

The only size gate is the [two-small-label bound](diameter-degree-four-d6-zero-contact-double-same.md) when \(x,z\le10^{-3}\), the four other old lengths are at least \(3/4\), and the novel length is also at least \(3/4\). Lower-bound that novel length by its angle interval and the triangle inequality through other anchors and either endpoint. The short-link classes have only two available lengths, so contain at most five points by the exact two-distance determinant certificate, replayed in the checker. There are at most three classes. Hence there are fewer than seventeen points throughout the cell.

## Replay

| Novel slot of \(P\) (other interior for \(Q\)) | Strict contraction profiles | Order/span exclusions | Symmetric | Exact closures |
|---|---:|---:|---:|---:|
| \(A_1\) | 229 | 101 | 48 | 80 |
| \(A_2\) | 349 | 157 | 75 | 117 |
| Total | 578 | 258 | 123 | 197 |

The 197 exact closures use 211 radius covers, including 33 equal-radius cases, and 5,260 directed interval cells at maximum depth 35. The two-distance size gate closes six cells, and the special slope inequality four. Standard Python 3, no external packages, with an unresolved limit a hard failure.

`python diameter-degree-four-d6-zero-contact-double-distinct-interior.py | diff -u diameter-degree-four-d6-zero-contact-double-distinct-interior-replay.txt -`
