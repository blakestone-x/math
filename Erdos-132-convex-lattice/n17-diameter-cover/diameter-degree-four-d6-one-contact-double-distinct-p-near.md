# Six-chord one-contact crossings: no double reveal at the noncontact near extreme

**Proposition.** A six-chord degree-four true crossing with exactly one extreme contact, at most eight total distances, and the sole novel distance revealed by both endpoints cannot have the noncontact endpoint's novel incidence at its near extreme. This excludes the seven-point support itself. In the seventeen-point crossing residual it leaves, for the noncontact endpoint, only an interior or far novel incidence in a one-contact double reveal. It does not exclude those slots or zero-contact true crossings.

## 1. The novel near condition forces the radius sign

Use the [one-contact setup](diameter-degree-four-d6-one-contact-contact-only.md), orienting the arc so \(QA_0=1\), and put \(p_0=n\) at noncontact \(P\). Let \(q_j=n\) at \(Q\), so \(j\in\{1,2,3\}\). Parametrize the contact and noncontact incidence functions by increasing near-offset, writing \(C(s),N(s)\). If \(r_Q\le r_P\), the contact dominance lemma proved in the one-contact packet gives \(C(s)>N(s)\) for all offsets. Therefore
\[
 n=C(\delta-s_j)\ \ge C(0)>N(0)=n,
\]
a contradiction. The unique necessary branch is \(r_P<r_Q\), strict, and every shared pair of labels, including pairs involving \(n\), has strictly larger angular span at \(P\) than at \(Q\). No equal-radius phase is physical here.

The \(j=1\) case is already impossible analytically. Contraction of \(Q\) between \(A_0,A_1\) gives \(n+x>\pi/3>\delta\), so \(n>y+z\). The three strictly larger labels of \(P\) must be old, but the only old possibilities above \(y+z\) are \(x,x+y,\delta\). Their increasing placement at \(P\) makes the change from \(A_1\) to \(A_2\) equal to the gap \(y\), violating strict contraction.

For the remaining slots, assign the three increasing old tags after \(p_0=n\); insert \(n\) in an increasing old pair before the unit tag at \(Q\) and reverse into original anchor order. The same ten gap-order chambers and Fourier–Motzkin projection apply. Use the [rotor/chord filter](diameter-degree-four-d6-one-contact-near-reveal.md#1-exact-rotor-pruning): wherever \(p_i\le s_i\) is forced by the fixed old-order chamber, \(n+s_i>\delta\). Project the resulting strict linear contraction, order and rotor inequalities, then impose the strict shared-span signs in the three-gap ratio simplex. No branch from a strict feasible phase can be lost on the boundary of the closed clipping.

## 2. A two-anchor reconstruction with the novel label cancelled

In diameter coordinates \(P=0,Q=1\), the novel \(P A_0=\ell_n\) and the unit triangle \(Q P=Q A_0=1\) give \(A_0=1-e^{-in}\). The two completely known anchors are the two elements of \(\{A_1,A_2,A_3\}\setminus\{A_j\}\). Their coordinates follow from their paired squared labels as usual; use them as \(B,B'\) in the [clockwise reconstruction](diameter-degree-four-d6-one-contact-contact-only.md#3-a-direct-exact-support-test):
\[
 V=e^{-i\gamma}-1,\quad D=|V|^2,\quad \Delta=B'-B,\qquad
 VO=BV-\Delta,\quad VA(s)=BV+\Delta(e^{-is}-1).
\]
Offsets \(s\) from \(B\) are signed, since \(A_0\) precedes it. As a redundant enclosure use the full arc from \(A_0\) to \(A_3\), using the projected novel interval in the anchor formulas when needed. Projection and reconstruction are conservative interval enclosures and need not preserve the dependence of every occurrence of the gap variables.

There is a useful extra necessary horizontal condition. At \(A_0\), \(2X_0=S_n\) since its labels to \(P,Q\) are \(n,\pi/3\); at \(A_j\), \(2X_j=1+S_{p_j}-S_n\). Hence independently of the unknown novel squared distance,
\[
 2\operatorname{Re}((VA_0+VA_j)\overline V)=D(1+S_{p_j}).
\]
The support test also uses old incidences, the common novel distance box, the required separation of anchors and center, the radial palette, and the weak numerical enclosure of \(r_P<r_Q\). There is always an interior anchor with two old incidences, giving \(1<2\ell_\delta<2\delta\); this justifies the common closed scale range \([1/2,22/21]\). All fixed-point trigonometric and square-root endpoints are rounded outward. Each interval elimination is a violated necessary condition on the seven-point support. No cluster lemma, extension count or floating-point calculation is used.

## Replay

| Novel slot of \(Q\) | Raw strict contraction profiles | After rotor | Shared-span exclusions | Exact geometric closures |
|---|---:|---:|---:|---:|
| \(A_1\) | 0 | 0 | 0 | 0 |
| \(A_2\) | 9 | 6 | 0 | 6 |
| \(A_3\) | 24 | 11 | 4 | 7 |
| Total | 33 | 17 | 4 | 13 |

The replay visits 32,656 exact cells (2,879 for \(A_2\), 29,777 for \(A_3\)), at maximum depth 23. Reaching a limit without geometric exclusion is a hard failure. Standard Python 3, no external packages:

`python diameter-degree-four-d6-one-contact-double-distinct-p-near.py | diff -u diameter-degree-four-d6-one-contact-double-distinct-p-near-replay.txt -`
