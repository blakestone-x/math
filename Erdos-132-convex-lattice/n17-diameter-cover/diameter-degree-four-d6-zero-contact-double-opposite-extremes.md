# Six-chord zero-contact crossings: no two extremal novel reveals

**Proposition.** In the seventeen-point degree-four six-chord residual, a zero-contact true crossing cannot reveal the one novel distance at the two opposite extreme anchors. In the \(P\)-to-\(Q\) arc convention, this means either both near tags are novel (\(p_0=q_3=n\)) or both far tags are novel (\(p_3=q_0=n\)). The already excluded [same-anchor](diameter-degree-four-d6-zero-contact-double-same.md) case includes the other possibilities with two extreme anchors' *slots* occupied by \(n\) in the two lists. Thus a surviving crossing must reveal the novel label at distinct anchors, with at least one interior slot. The present proof does not rule out that interior-slot residual.

## 1. Profile and strict radius order

Fix \(x<z\), so the five gap-order chambers from the [degree-four setup](diameter-degree-four-structure.md) cover the regime. Choose the two increasing triples of old tags and place the novel tag at the near end of each list, or the far end of each list; reverse \(Q\) to get anchor order. With no contacts, all tags are nonunit. Use the [zero-contact contraction and radius setup](diameter-degree-four-d6-zero-contact-sole-reveal.md#1-profile-and-radius-completeness), and the [symmetric support exclusion](diameter-degree-four-d6-symmetric.md) if both pairs of opposite extreme labels coincide. In the other rows equality of radii is impossible: for equal radii the same near label determines the same starting angular deviation and hence the same far label, and the same far label likewise determines equality of near labels.

There is a strict comparison derived from the common endpoint label itself. When \(r_P<r_Q\), equal near labels imply \(P(s)<Q(s)\) for every \(s>0\), using the inverse-derivative integrals from the common initial label. Equal far labels imply \(P(s)>Q(s)\) for every \(s<\delta\), using the integrals up to the common final label. Exchange \(P,Q\) in the reverse radius branch. For the common near endpoint \(s=0\), and for the common far endpoint \(s=\delta\), the appropriate equality is of course retained. When comparing two assigned slots at different offsets, the dominating curve's label is strictly larger if its offset is at least the other offset, unless both offsets are exactly that common endpoint. Process these implications and the old-endpoint comparisons by the rational corridor projection, together with the shared-span signs. The shared pairs include the novel tag.

## 2. Exact support tests

Both interiors have two known old nonunit labels. Their triangles with \(P,Q\) imply \(\delta>1/2\), so retain the closed scale interval \([1/2,22/21]\). In diameter coordinates reconstruct \(VO,VA_i\) with the two interiors, and independently enclose the support from both extremes with the projected \(n\) interval. The two unknown-incidence anchors are \(A_i,A_j\) where \((i,j)=(0,3)\) or \((3,0)\), the respective novel slots of \(P,Q\). Their horizontal sum is independent of the novel squared label:
\[
 2\operatorname{Re}\bigl((VA_i+VA_j)\overline V\bigr)
 =|V|^2(2+S_{p_j}-S_{q_i}).
\]
Test the common novel box, remaining assigned incidences, correct half-planes and radii, and the additional [paired radial-label reconstruction](diameter-degree-four-d6-one-contact-double-distinct-p-a1.md#arc-profiles-and-directed-geometry).

The [opposite-corner inequality](diameter-degree-four-d6-zero-contact-sole-reveal.md#2-exact-support-and-paired-radial-label-tests) gives
\[
 1+S_\delta-S_{p_3}-S_{q_0}\le2\ell_{p_0}\ell_{q_3}.
\]
For opposite near reveals the right side is \(2S_n\). Bound the near angle \(n\) by either next old angle \(u=p_1\) or \(u=q_2\). If the two far labels have sine at least \(1/2\), the left side is at least \(G=2\delta-p_3-q_0\). When the gap coefficients of \(G\) dominate those of one \(u<1/2\), there is a contradiction \(G\ge u>2u^2>2S_n\). This is tested by exact rational and directed bounds.

For opposite far reveals the same inequality gives
\[
 S_n\ge (1+S_\delta-2\ell_{p_0}\ell_{q_3})/2.
\]
The two preceding old incidence squares likewise bound \(S_n\) below. These bounds suffice for two rigorous size gates:

* If the only short labels are \(x,z\) of length \(\le1/4\), all others at least \(3/4\), there are at most three primary classes of at most five points each. This is the [two-small-label certificate](diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries).
* If \(\ell_y\le1/4\), the squared labels \(S_x,S_z,S_{x+y},S_{y+z}\) are all in the band \(267949/10^6\pm1/200\), and \(S_\delta,S_n,1\) are within \(1/200\) of \(1\), there are again at most fifteen points. The short-link relation has classes because \(2\cdot(1/4)\) is strictly below the lower medium length, and each class has only the one tiny length, so at most three members. The exact [two-band Gram certificate](diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries) excludes six representatives: only 28 of the 64 four-point labelings survive local directed determinants, and none of the \(2^{15}\) assignments to six vertices survives all quadruple tests. \(S_n\) needs only its band lower bound, since the squared diameter is \(1\). The standalone script includes this and the two-distance determinant certificate.

## Replay

| Novel pair | Contraction profiles | Order/span exclusions | Symmetric | Exact closures |
|---|---:|---:|---:|---:|
| Both near | 146 | 41 | 52 | 53 |
| Both far | 129 | 34 | 55 | 40 |
| Total | 275 | 75 | 107 | 93 |

The 93 exact radius branches use 82,000 directed cells at maximum depth 28. The two short-distance size gates close 29 and 131 cells. No potential-addition count is used. Standard Python 3, with unresolved cells at a depth or work limit a hard failure:

`python diameter-degree-four-d6-zero-contact-double-opposite-extremes.py | diff -u diameter-degree-four-d6-zero-contact-double-opposite-extremes-replay.txt -`
