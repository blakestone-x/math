# An aperture obstruction for connected seven-edge diameter supports

Let \(S\) be a 17-point configuration under the diameter-forest hypotheses of [batch 743](https://github.com/blakestone-x/math/blob/2a00cffcc566ff1a6e4c89aff6202595eb846a80/notes/Fathom-proof-batch-2026-12-09-743utc.md): at most eight distances, with a subcubic diameter forest of at most ten edges. For any connected seven-edge support, write \(T\) for the angular span of the six positive staircase gaps.

**Theorem.** If the six gaps are not all equal, then \(T>33/20\) radians (about \(94.54^\circ\)). If no eight points of \(S\) are cocircular, every such support satisfies this bound. This restricts the diameter-support case; it does not solve the 17-point problem or Erdős #132.

Exactly two distinct sizes are already impossible by [batch 721](https://github.com/blakestone-x/math/blob/dc00fba38cd362c09071ed0af072618ccaed8446/notes/Fathom-proof-batch-2026-12-09-721utc.md), which also records the separate monochromatic exclusion when no eight points are cocircular. The new calculation handles exactly three through six sizes. [Batch 749](https://github.com/blakestone-x/math/blob/7f0411ba08b115f217e9a348590642fa1629d2f5/notes/Fathom-proof-batch-2026-12-09-749utc.md) and predecessors collectively exclude them for \(0<T\le\pi/2\), so the verifier covers the overlapping interval \([1099/700,1155/700]\).

## Baseline comparisons and arithmetic

Use the seven unit-direction vectors on the staircase and their increments \(D_h\). The bank chords sum selected \(D_h\); the switched chords consist of a unit direction plus ending-bank increments as in [batch 755](https://github.com/blakestone-x/math/blob/7cd390898dfb5ca135366c1b559668ad934f4c86/notes/Fathom-proof-batch-2026-12-09-755utc.md). All are nonunit because adding a diameter edge joining two vertices of the support would create a cycle. A chord longer than the diameter, or a strict chain of eight nonunit lengths, is therefore a contradiction.

All acute comparisons retain the guards of 755: only membership in the acute span or pairwise midpoint tests permits their use. Universal estimates that only require span below \(\pi\) remain valid. For normalized interval mass \(m\), a cosine at \(Tm/2\) is bounded below by \(1-(33/20)^2m^2/8\) and a move's sinc factor by \(1-(33/20)^2m^2/24\). The checker floors these at thousandths with rational numerator 1089000 over denominators 3200 and 9600 respectively in the mass-square term. The global bank bisector floor \(678/1000<\cos(33/40)\) follows by the cosine series through degree six. The two sufficient bank-versus-cross tests in 755 become \(2640u+1089v^2\le1600\) for normalized masses \(u,v\), or 1089 times the corresponding bilinear majorant at most 400. The cosine lower/upper sums through degrees 10/8 and sine sums through degrees 11/9 retain their alternating-remainder signs on \([0,33/20]\). Squared lengths are exact integer linear combinations of cosines of angle-interval sums, as in 755; identical arguments are first collected by their complete ranked-count vectors.

## Comparisons that remain sharp on a shape prism

First use the original smallest-gap derivative of 755. The stronger boundary test works in **any** consecutive gap difference. If the ranked gaps are \(B_0<\cdots<B_{k-1}\), put \(y_r=B_r-B_{r-1}\), \(B_{-1}=0\). Every angle sum equals \(\sum_r c_ry_r\), with \(c_r\) the count of interval positions of rank at least \(r\). For the \(j\)-th derivative of a grouped cosine difference in \(y_r\), evaluate the identity at \(y_r=0\) by grouping all counts except \(c_r\), with signed weights \(m c_r^j\). Sine contributions at zero argument are omitted. When the difference and lower derivatives vanish identically at \(y_r=0\) and the first potentially nonzero derivative has strict sign for \(0\le y'_r\le y_r\), integrating gives the strict comparison at \(y_r>0\). The upper argument bound is the full angle bound; the lower drops \(c_r y_r\) before taking the simplex minimum. The intermediate evaluation is not subject to normalization. The checker uses orders at most three, exact outward trig rounding, and the same acute test for a monotone sine upper bound as in 755.

A second new comparison bounds the **whole** difference by a centered linearization. Write \(f=\sum_i m_i\cos\theta_i\), take \(\beta_i\) from the first shape vertex at the lower aperture, and set \(\delta_i=\theta_i-\beta_i\). Since \(|\cos''|\le1\),
\[
\left|f-\sum_i m_i(\cos\beta_i-\delta_i\sin\beta_i)\right|
 \le \tfrac12\sum_i|m_i|\delta_i^2.
\]
The angle vector is in the convex hull of the vectors at all combinations of a shape vertex and an aperture endpoint: take the products of the two barycentric weight lists. Thus the linear term is bounded at these points, and the convex quadratic remainder attains a maximum at one of them as well. Bound the fixed center trigonometric values outward, evaluate signed linear terms at all those vertices, and clear the common scales by exact integer arithmetic. A strict final sign proves the comparison throughout the prism. This retains first-order cancellation that separate moving cosine intervals lose.

For the single three-rank row 001010 / 201010 the forced-pair identity from 755 is retained. With only seven nonunit levels, any node on a seven-node strict chain must occupy its forward rank. The tested pairs at the same forced levels give lengths \(2ac=b\) and \(a(4c^2-1)=2bc\), where \(a=2\sin(A/2)>0\), \(b=2\sin(B/2)\), \(c=\cos((A+B)/2)\) for gap word \([C,A,B,A,B,A]\). Here \(A+B<T/2\le33/40\), so \(c>1/2\) and the formulas keep their signs. The first equality makes the right side of the second exceed its left side by \(a\).

## Exact census

For each rank assignment the normalized ordered simplex has vertices supported on rank upper sets, uniformly weighted on each support. This is the simplex of nonnegative consecutive differences weighted by their support sizes. Enumerate the 26 bank words with no run of three and each surjective rank word, modulo bank swap and reversal. Three ranks give 3525 orbits as in 755; for four through six the action is free because a six-position palindrome uses at most three ranks. Those counts are \(26k!S(6,k)/4\): 10140, 11700 and 4680.

| Distinct gaps | Orbits | Terminal exact cells |
|---:|---:|---:|
| 3 | 3525 | 10922 |
| 4 | 10140 | 29245 |
| 5 | 11700 | 25148 |
| 6 | 4680 | 5701 |

Each bisection along a longest simplex edge covers the parent by two closed children, both checked. Four three-rank orbits use two closed aperture subintervals meeting at \(1120/700\); all other orbits use the whole aperture interval at once. Every accepted leaf certifies all angles and shapes in its prism; there is no sampling. The 30,045 orbits close in 71,016 exact terminal cells, with maximum shape depth 17.


Run the [verifier](verify-seven-edge-33-20-770.js) with Node 18+; the [receipt](verify-seven-edge-33-20-770.out) includes the exact orbit and terminal-cell counts.
