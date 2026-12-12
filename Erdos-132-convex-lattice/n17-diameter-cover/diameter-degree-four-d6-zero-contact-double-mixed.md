# Six-chord zero-contact crossings: no mixed extreme/interior novel reveals

**Proposition.** In a seventeen-point six-chord degree-four true crossing with zero extreme contacts, the two endpoints cannot reveal the sole novel distance at one extreme anchor and one interior anchor. This handles both the near and the far extreme slot. Other combinations were excluded in the [same-anchor](diameter-degree-four-d6-zero-contact-double-same.md), [opposite-extremes](diameter-degree-four-d6-zero-contact-double-opposite-extremes.md), and [two-interior](diameter-degree-four-d6-zero-contact-double-distinct-interior.md) packets.

## 1. Angle profiles and three radius branches

Name the extremal revealer \(P\) by reversing the arc and swapping endpoints if necessary. Include all ten gap-order chambers, since that choice does not fix whether \(x<z\) or \(z<x\). Place the novel angle \(n\) at \(P A_i\), \(i=0\) or \(3\), and \(Q A_j\), \(j=1\) or \(2\), by inserting it in each old triple before reversing the \(Q\)-list for direct anchor order. Impose strict angle contraction, project \(n\) by exact Fourier–Motzkin, and use the [zero-contact radius branches](diameter-degree-four-d6-zero-contact-sole-reveal.md#1-profile-and-radius-completeness). Shared labels include \(n\); their signed span tests follow from the inverse derivative comparison. Old versus novel tag comparisons may also be used in radius dominance here, because both lists contain \(n\): an old tag appearing anywhere in a proposed profile is ordered relative to \(n\) by the list in which it occurs. If it occurs twice, both list orders are consistent in any phase satisfying the original strict inequalities. Explicitly retain equality-radius phases in their own exact ratio cells. No symmetric row happens to occur; with one reveal extreme and the other interior the two opposite extreme label equalities cannot both hold.

## 2. Exact support tests

The unchanged two anchors have both incidences old and nonunit, giving \(\delta>1/2\). In diameter coordinates \(P=0,Q=1\) they determine the scale-multiplied clockwise arc as before, with an independent interval enclosure using the two extremes and the projected novel interval. The horizontal sum
\[
 2\operatorname{Re}\bigl((VA_i+VA_j)\overline V\bigr)
 =|V|^2(2+S_{p_j}-S_{q_i})
\]
cancels the unknown common squared label. Check all old incidences, orientations, common novel interval and radial signs/palette. The [paired radial-label reconstruction](diameter-degree-four-d6-one-contact-double-distinct-p-a1.md#arc-profiles-and-directed-geometry) further checks all available paired labels of \(OP,OQ\) by rebuilding the arc from that proposed center. All interval tests overinclude the exact feasible phases.

Use the directed [opposite-corner inequality](diameter-degree-four-d6-zero-contact-sole-reveal.md#2-exact-support-and-paired-radial-label-tests)
\[
 1+S_\delta-S_{p_3}-S_{q_0}\le2\ell_{p_0}\ell_{q_3}.
\]
For its proportional angle test, set \(f=p_3\) if it is old and \(f=q_0\) if \(p_3=n\), since in the latter situation \(q_0>n\) by its interior novel slot. If the two upper far tags \(f,q_0\) have sine at least \(1/2\), the left side is at least \(G=2\delta-f-q_0\). For \(p_0=n\), lower the near upper bound by using either \(p_1\) or \(q_{j-1}\), both of which exceed \(n\) in their respective incidence orders. If the gap coefficients of \(G\) dominate one chosen near-angle bound and the other near-angle bound is below \(1/2\), the necessary inequality is impossible.

## 3. The two boundary refinements

One family has \(p=(x,y,x+y,n)\), with the cell gate \(x\le10^{-3}\). The first contraction implies \(y<2x\). Use \(g=x+y<3x\) as an offset from \(A_0\) to \(A_2\). The assigned incidence \(P A_2=\ell_g\) equals that chord, so the [local equality argument](diameter-degree-four-d6-zero-contact-sole-reveal.md#3-additional-directed-boundary-gates) forces \(P A_0<2\ell_g^2\). Its proof applies unchanged for \(g\le 0.003\): the equality \(\ell_g^2=(1-r_P)^2+r_P\ell_{g+\theta}^2\) yields \(0<1-r_P<\ell_g^2\), \(r_P^{-1/2}-1\le2(1-r_P)\), and \(\ell_\theta\le4\ell_g(1-r_P)\). Thus \(P A_0<2\ell_g^2\le18x^2\), contradicting \(P A_0=\ell_x>0.99x\).

The only size gate is the [two-small-label criterion](diameter-degree-four-d6-zero-contact-double-same.md): \(\ell_x,\ell_z\le1/4\) and all other labels at least \(3/4\). Lower-bound \(\ell_n\) with its angle box, any preceding smaller incidence at either endpoint, and triangles through other anchors. The three primary classes then have at most five points each, by the standalone determinant check for two lengths in the script. No count of possible later points is used.

## Replay

| Novel pair \(P,Q\) | Contraction profiles | Order/span exclusions | Exact interval closures |
|---|---:|---:|---:|
| \(A_0,A_1\) | 48 | 0 | 48 |
| \(A_0,A_2\) | 153 | 58 | 95 |
| \(A_3,A_1\) | 344 | 105 | 239 |
| \(A_3,A_2\) | 60 | 0 | 60 |
| Total | 605 | 163 | 442 |

The 442 interval profiles use 486 radius covers (113 explicit equal-radius), 19,295 directed cells, and maximum depth 31. The two-small-label size gate closes 93 cells, and the local equality inequality closes fourteen. Standard Python 3, no external packages. The script treats any unresolved limit as failure.

`python diameter-degree-four-d6-zero-contact-double-mixed.py | diff -u diameter-degree-four-d6-zero-contact-double-mixed-replay.txt -`
