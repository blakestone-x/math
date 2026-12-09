# Six-chord one-contact crossings: no distinct double reveal at noncontact \(A_1\)

**Proposition.** In the seventeen-point six-chord degree-four true-crossing residual with exactly one extreme contact, orient so \(Q A_0=1\) and \(P\) is noncontact. The novel label cannot be revealed at \(P A_1\) and at a different anchor from \(Q\). In this slice the possible \(Q\) slots are \(A_2,A_3\), and both are excluded. The [same-anchor](diameter-degree-four-d6-one-contact-double-same.md) and [noncontact-near](diameter-degree-four-d6-one-contact-double-distinct-p-near.md) results are separate.

## Arc profiles and directed geometry

Use the ten angle-order chambers and strict Fourier–Motzkin, rotor, dominance and radius sign branches from the [one-contact setup](diameter-degree-four-d6-one-contact-contact-only.md) and the [same-anchor two-reveal proof](diameter-degree-four-d6-one-contact-double-same.md). Enumerate both arrays with one novel tag, here at \(p_1\) and at \(q_j\) for \(j\in\{2,3\}\). The rotor uses \(P\)'s old near tag \(p_0\). Shared-span comparisons include the novel tag; equal-radius phases are tested explicitly when no smaller-contact-radius branch supplies their closed cover.

Write squared chord values \(S_t=2-2\cos t\) and use diameter coordinates \(P=0,Q=1\), with the circle arc clockwise and above the axis. Two anchors have both incidences known; they are \(A_0\) and the unchanged member of \(\{A_2,A_3\}\). The latter has two old nonunit incidences, giving \(1<2\ell_\delta<2\delta\). The interval cover uses scales \([1/2,22/21]\). Reconstruct \(VO\) and every \(VA_i\) from these anchors using the [clockwise two-anchor formula](diameter-degree-four-d6-one-contact-contact-only.md#3-a-direct-exact-support-test). An alternate check uses the full arc with endpoints' novel-distance interval if needed. Apply the exact synthesis of the two unknown horizontal coordinates:
\[
 2\operatorname{Re}\bigl((VA_1+VA_j)\overline V\bigr)
   =|V|^2(2+S_{p_j}-S_{q_1}).
\]
It follows by adding \(2X_1=1+S_n-S_{q_1}\) and \(2X_j=1+S_{p_j}-S_n\). Include all prescribed old incidences, a common novel box, separation side, and both radial labels and radius order.

A further exact check enumerates at most \(7^2\) paired squared labels \(u,v\) for \(|O-P|^2,|O-Q|^2\), respectively; the palette is six old nonunit labels and the novel label. Take only pairs compatible with the original interval bounds. Use
\[
 X_O=(1+u-v)/2,\qquad Y_O=-\sqrt{u-X_O^2},
\]
test \(|A_0-O|=1\), compare \(VO\) to the first reconstruction, reconstruct the same arc directly by \(A_i=O+(A_0-O)e^{-is_i}\), and test consistency with the first arc and every prescribed incidence. These are necessary overinclusive interval tests, not an assumption that a numerical phase exists. No later-point reconstruction count is used in this slice.

## A new robust small-distance boundary certificate

The only extra size gate uses \(p=(x,n,y+z,x+y)\) and \(q=(\pi/3,x+y,n,\beta)\), with \(\beta=x\) or \(z\). Necessarily \(z<x\) by strict \(P\)-order. Assume the cell bounds \(x,z\le 10^{-4}\), \(\cos\delta\le0.5003\), and lengths \(\ell_y,\ell_{x+y},\ell_{y+z},\ell_\delta\ge3/4\).

In the counterclockwise \(O\)-centered frame, \(A_0=1\) and \(q=Q\). The unit triangle and \(P A_0=\ell_x\) give \(P=q+e^{-ix}(1-q)\). Subtracting \(A_1=e^{ix}\) gives
\[
 R=\frac{\ell_n}{\ell_x}
 =\left|2\cos(x/2)-e^{-ix/2}q\right|.
\]
Since \(|q-e^{i\delta}|=\ell_\beta\le x\le10^{-4}\) and \(|q|<1\),
\[
 \bigl|R-|2-e^{i\delta}|\bigr|
 \le x^2/4+x/2+10^{-4}<0.000151 .
\]
The comparison squared value is \(5-4\cos\delta\in[2.9988,3]\), because \(0<\delta<\pi/3\). Both radii in the displayed comparison are below 2, giving \(2.997<R^2<3.003\). Contraction of \(Q\) on its near gap gives \(n<\beta+z\le x+z\), while \(n\ge\ell_n>1.7\ell_x>1.699x\). Thus \(z>0.699x\), and
\[
 0.45<(\ell_z/\ell_x)^2<1
\]
using \(\ell_z\ge0.999z\) and \(\ell_x\le x\).

Only \(\ell_z,\ell_x,\ell_n\) are short (at most \(1/4\)); all other labels are at least \(3/4\). The [primary grouping argument](diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries) therefore gives at most three classes. A six-point subset of one class would have squared labels after scaling by \(\ell_x^2\) of the form
\[
 t,\quad 1,\quad r,\qquad 0.45\le t\le1,\quad 2.997\le r\le3.003.
\]
An exact, standalone determinant certificate rules this out. For a range of \(t\), evaluate the doubled four-point Gram determinant outward for all \(3^6\) edge labelings by the three stated rational intervals. Given the permitted local labelings, build a six-point edge assignment one vertex at a time, pruning whenever a newly completed four-point subset violates its table. For the initial triangle one need only consider all sorted triples of labels, since permuting its three vertices permutes its three edges arbitrarily. If an overinclusive pattern survives, bisect the \(t\) range. The integer interval endpoints are all scaled by \(10^5\); the determinant is homogeneous of degree three in the squared distances. The replay visits 25 rational cells, with no complete assignment remaining. Consequently each primary class has at most five points and the whole plane set at most fifteen.

## Replay

| Novel slot at \(Q\) | Raw profiles | After rotor | Shared-span/radius exclusions | Exact closures |
|---|---:|---:|---:|---:|
| \(A_2\) | 59 | 31 | 6 | 25 |
| \(A_3\) | 92 | 38 | 16 | 22 |
| Total | 151 | 69 | 22 | 47 |

The 47 profiles require 49 radius covers, including nine equality-only covers, and 13,767 directed cells with maximum depth 42. Thirteen cells use the robust small-distance gate; the others close by geometry of the support. No numerical roots or external packages.

`python diameter-degree-four-d6-one-contact-double-distinct-p-a1.py | diff -u diameter-degree-four-d6-one-contact-double-distinct-p-a1-replay.txt -`
