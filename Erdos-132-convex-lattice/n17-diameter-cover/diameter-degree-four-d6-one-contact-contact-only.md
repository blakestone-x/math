# Six-chord, one-contact crossings: the contact endpoint cannot be the sole reveal

**Proposition.** In the six-chord degree-four crossing residual with at most eight distances, a true crossing cannot have exactly one extreme contact and exhibit the sole novel distance only at its **contacting** endpoint. This excludes the seven-point support itself; it uses neither an enlargement count nor an assumed seventeen-point extension. Together with the [all-old](diameter-degree-four-d6-all-old.md), [noncontact far](diameter-degree-four-d6-one-contact-far-reveal.md), [noncontact near](diameter-degree-four-d6-one-contact-near-reveal.md), and [noncontact interior](diameter-degree-four-d6-one-contact-interior-reveal.md) exclusions, at seventeen points every surviving one-contact six-chord true crossing must reveal the novel distance from **both** endpoints. The two-reveal and zero-contact branches are not decided here.

## 1. Arc conventions and the rotor filter

Use the [degree-four true-crossing setup](diameter-degree-four-structure.md): \(O\) has four diameter neighbors \(A_0,A_1,A_2,A_3\) on a short unit arc, and the unit segment \(PQ\) separates all four anchors from \(O\). After orienting the arc so the sole contact is \(QA_0=1\), let \(P\) be the noncontact endpoint on the \(A_0\) side. The ordered gaps and cumulative offsets are
\[
 (x,y,z)>0,\quad \delta=x+y+z<\pi/3,\quad
 (s_0,s_1,s_2,s_3)=(0,x,x+y,\delta).
\]
All six chords have different lengths. Set \(\ell_t=2\sin(t/2)\) and denote the old angleified labels by \(x,y,z,x+y,y+z,\delta\); the diameter is \(\pi/3\), and the only possible other label is \(n\). The angleified label arrays \(p_i,q_i\) are given in anchor order, so \(p\) increases and \(q\) decreases. All four labels of \(P\) are old, \(q_0=\pi/3\), and exactly one of \(q_1,q_2,q_3\) is \(n\), since the remaining distances along \(Q\)'s list are strictly decreasing. There is no novel far slot at \(Q\): it is already the contact.

The contact orientation does **not** fix the order of \(x,z\). For \(x<z\), the order of the six old angle labels has five chambers. If \(y>z\) there is one order; if \(x<y<z\) or \(y<x<z\), the ordering of \(z\) versus \(x+y\) gives two each. On \(x<z\), \(x+y<y+z\) is automatic. The code uses the five samples \((2,4,5),(1,2,4),(4,2,5),(2,1,4),(1,4,2)\), then their reversals for \(x>z\). Coincidences are excluded by the hypothesis of six distinct chords.

At any endpoint radius \(0<r<1\), the incidence angle \(\lambda(\theta)\) obeys
\[
 \cos\lambda=A+r\cos\theta,\quad A=(1-r^2)/2,\qquad
 \lambda'(\theta)^2=
 1-\frac{2A}{1+\cos\lambda}-\frac{A^2}{\sin^2\lambda}.
\]
Here \(\theta\) increases going from the near extreme to the far one, in the corresponding direction at each endpoint. This gives strict angular contraction as in the [shared profile ledger](diameter-degree-four-d6-novel-profiles.md). For each chamber, list any four increasing old tags for \(P\); for \(Q\), list any two increasing old nonunit tags with \(n\) inserted once, followed by the known unit tag in near-to-far order. For each nonunit consecutive pair enforce \(0<\lambda_{i+1}-\lambda_i<\) its arc gap. For the final, unit, step use the valid weaker tests \(\lambda_i+\mathrm{gap}>\delta,n\) in place of \(\lambda_i+\mathrm{gap}>\pi/3\). Likewise use \(0<n<(44/21)\delta\), since \(\pi<22/7\) and \(\delta>1/2\) as proved below. These are rational homogeneous strict inequalities in \(x,y,z,n\). Eliminate \(n\) by comparing all its linear lower and upper bounds; normalize \(x+y+z=1\) and clip the closed ratio simplex. A strict system is feasible exactly when this closed clipping has positive area and no identically zero prescribed strict inequality.

Add the [rotor/chord condition](diameter-degree-four-d6-one-contact-near-reveal.md#1-exact-rotor-pruning) at every noncontact slot \(i>0\) where its old tag \(p_i\le s_i\) in the chamber:
\[
 p_0+s_i>\delta.
\]
For clarity, in counterclockwise \(O\)-centered coordinates \(A_0=1\), \(q=Q\), the unit triangle gives \(P=q+e^{-ip_0}(1-q)\), using the sign with \(P\) below the first ray. If \(p_0+s_i\le\delta\), the difference from \(e^{is_i}\), up to multiplication by \(-i\), is the sum of \(\ell_{p_0}e^{-ip_0/2}(1-q)\) and \(\ell_{s_i}e^{is_i/2}\). The two vectors have positive inner product: \(\operatorname{Re}(e^{-ih}(1-q))>0\) for \(h=(p_0+s_i)/2\le\delta/2\), because \(\delta<\arg q<\pi/2\), \(r_Q<1\). Thus their sum has length \(>\ell_{s_i}\), a contradiction.

## 2. Strict and equal radius cases

For a fixed positive angleified label \(\lambda\), the displayed derivative strictly increases with radius \(r\) since \(A=(1-r^2)/2\) decreases. For a shared pair of old tags \(a<b\), integrate the inverse derivative from \(a\) to \(b\) at the two endpoints. The difference \(W\) of their two angular spans, \(P\) minus \(Q\), must be positive when \(r_P<r_Q\), negative when \(r_P>r_Q\), and zero when equal. Each \(W\) is linear in the gaps, because the incidences' anchor slots are assigned.

There is an extra valid test on the \(r_Q\le r_P\) branch. Let \(C(s),N(s)\) be the angleified incidence curves at the contact and noncontact endpoints, each parametrized by arc offset \(s\) from its own near extreme. Then \(C(s)>N(s)\) throughout \(0\le s\le\delta\). Otherwise at any offending \(s\), the inverse-derivative integral from \(C(s)\) to \(C(\delta)\) strictly exceeds that from \(N(s)\) to \(N(\delta)\): the inverse slope is no smaller on the common range for the smaller-or-equal radius, while \(C(\delta)=\pi/3>N(\delta)\) gives a positive extra range. Both integrals equal \(\delta-s\), a contradiction. Set \(g=\delta-s_i-s_k\), the difference of near-offsets at \(Q\)'s slot \(k\) and \(P\)'s slot \(i\). If \(g\ge0\) throughout the base ratio polygon, enforce \(q_k>p_i\), including for the novel \(q_k\). Otherwise, if both are old and \(q_k\le p_i\) in their chamber, require \(g<0\). A unit \(q_k\) needs neither test.

Clip separate strict branches against their required signs of all \(W\), adding these dominance tests only in the smaller contact-radius branch. Every physical strict branch satisfies its entire strict system at its phase, so the branch has positive planar area. If the \(r_Q<r_P\) branch exists, its **closed** ratio polygon and the weak comparison \(r_Q\le r_P\) also cover every physical equal-radius phase. Otherwise, clip the base polygon with that same branch's dominance tests, and intersect with \(W=0\) for every shared pair. This gives the possible equality cell even if it is a segment or point. Such a cell is discarded only if it is empty or entirely contained in the zero set of a prescribed strict requirement. Every equality phase otherwise reaches the interval replay.

## 3. A direct exact support test

Use diameter coordinates \(P=0,Q=1\), with the anchors above the real axis and \(O\) below. From squared incidences \(u,v\) to \(P,Q\), an anchor has horizontal coordinate \(X=(1+u-v)/2\), and vertical \(Y=\sqrt{u-X^2}\). In particular \(A_0=1-e^{-ip_0}\), since \(q_0\) is unit. Exactly three anchors have both labels known independently of \(n\). Use \(B=A_0\) and \(B'=A_3\) if the missing incidence is interior, otherwise \(B'=A_2\). In the diameter frame the arc turns clockwise; write \(\gamma\) for the angle from \(B\) to \(B'\), \(V=e^{-i\gamma}-1\), \(D=|V|^2\), and \(\Delta=B'-B\). With \(A(s)\) at clockwise offset \(s\) from \(B\),
\[
 |\Delta|^2=D,\qquad VO=BV-\Delta,\qquad VA(s)=BV+\Delta(e^{-is}-1).
\]
Check the separation side, the independently reconstructed anchors, all remaining prescribed old incidences, the novel angle box, \(r_P,r_Q<1\), both radial labels' membership in the full eight-label palette, and the branch's comparison of the radii. When the missing incidence is at \(A_3\), a redundant test instead uses the projected interval for \(n\) to enclose that endpoint and bases the reconstruction on the full arc from \(A_0\) to \(A_3\). Both tests are necessary geometric conditions throughout each cell; no numerical root acceptance is used.

There is at least one interior anchor with two old nonunit labels, so its triangle with \(P,Q\) gives \(1<2\ell_\delta<2\delta\). The interval cover uses the larger closed scale range \([1/2,22/21]\). It combines that scale with closed, triangulated ratio cells, retaining equality segments and points as degenerate triangles. The angle box for \(n\) is evaluated over each cell from all its linear inequalities using outward endpoints. Products and quotients by positive integers use directed fixed-point arithmetic at scale \(2^{45}\), the square root is directed with integer square roots, and alternating sine/cosine Taylor sums through indices \(6,7\) give outward endpoints on the whole angle range. A failed overlap certificate eliminates a cell; otherwise it is subdivided. An unresolved cell at the work/depth limit causes a hard replay failure.

## Replay

| Novel slot of \(Q\) | Raw strict contraction | After rotor | Order/span exclusions | Exact geometric closures |
|---|---:|---:|---:|---:|
| \(A_1\), interior | 214 | 54 | 5 | 49 |
| \(A_2\), interior | 177 | 39 | 0 | 39 |
| \(A_3\), near | 55 | 12 | 0 | 12 |
| Total | 446 | 105 | 5 | 100 |

The 100 profiles require 141 radius-branch covers (18 equality-only) and 36,758 exact cells, with maximum depth 17. They are eliminated by geometry and the eight-label requirement on the support, never by a later-point count. The standalone checker uses standard Python 3 and no external packages:

`python diameter-degree-four-d6-one-contact-contact-only.py | diff -u diameter-degree-four-d6-one-contact-contact-only-replay.txt -`
