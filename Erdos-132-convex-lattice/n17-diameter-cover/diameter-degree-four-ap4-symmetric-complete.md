# No reflected equal-gap crossing at seventeen points

**Theorem.** In a seventeen-point planar set with at most eight distances, suppose a degree-four diameter star has equal consecutive angular gaps. No true crossing of this star has endpoints reflected about the arc bisector. This does not exclude asymmetric crossings or resolve the full seventeen-point case.

A reflected crossing has either both extreme contacts or neither: reflection exchanges the two far incidences. The [double-contact theorem](diameter-degree-four-ap4-symmetric-double-contact-complete.md) excludes the former. In the latter, the [all-novel exclusion](diameter-degree-four-ap4-all-novel-radial.md) and the [two-old exclusion](diameter-degree-four-ap4-symmetric-two-old-radius.md) leave exactly one old arc incidence \(F(\gamma_i)=S_a\), where the arguments \(\gamma_i\) are \(-3u,-u,u,3u\), \(0<u<\pi/18\), and \(S_a=4\sin^2(au)\), \(1\le a\le3\). Monotonicity and the degree-four condition imply that the other three arc values are all different from each other and from the four known old labels \(S_1,S_2,S_3,1\). The seven support points are the center, its four anchors, and \(P=(h,-1/2),Q=(h,1/2)\), with \(0<h<\sqrt3/2\). Write \(\rho=h^2+1/4\) and \(F(\gamma)=(h-\cos\gamma)^2+(1/2+\sin\gamma)^2\).

## Radial collision: seven known labels

The radial square cannot be \(1\) (degree four), \(S_1\) (less than \(1/4\)), or [\(S_2\)](diameter-degree-four-ap4-old-radial-s2.md). If it is \(S_3\), solve the incidence difference for
\[
 h=\frac{1+S_3+\sin\gamma_i-S_a}{2\cos\gamma_i}.
\]
Enforce both the old incidence and \(\rho=S_3\) by a polynomial gcd in \(t=\tan(u/2)\). If instead \(\rho=F(\gamma_j)\) for a novel slot \(j\ne i\), then
\[
 h=\frac{1+\sin\gamma_j}{2\cos\gamma_j}.
\]
Substitution in the old incidence again gives a rational polynomial numerator. Isolate all roots in the overinclusive phase interval \(0<t<9/100\), discard the endpoints \(t=0\) and \(S_3=1\), and test \(h>0,\rho<1,F(3u)<1\), and that no other \(F(\gamma_j)\) is old. All tests are exact by reduction modulo the phase factor and sign determination on a rational isolating interval.

Sixteen phase roots survive, and every triple of reference points is noncollinear in its phase field. At most one still unknown squared label is allowed. An extra point with at least three known distances is determined by the two difference equations for such a triple; enumerate all ordered assignments of those radii. A point with fewer than three known distances has at least five unknown incidences, all the same, and is a circumcenter of some reference triple. The filter modulo a suitable prime can only identify distinct squared labels, never separate equal ones. Every modular survivor and every circumcenter is checked in the exact phase field. None of the sixteen supports admits even an eighth point with at most eight squared distances.

## Radial value distinct: eight known labels

Here all labels are known continuously as functions of \(u\). The assigned old incidence gives
\[
h=\cos\gamma_i-\sqrt{S_a-(1/2+\sin\gamma_i)^2}.
\]
The minus sign is forced by \(h<\sqrt3/2<\cos\gamma_i\). The exact outward-rounded checker bisects \(0\le u\le22/126\), initially overinclusive by \(\pi<22/7\). It bounds the angles using rational alternating Taylor sums and fixed-point integer endpoints of denominator \(2^{45}\), the square root using integer square roots, and the support and palette using the resulting enclosing intervals. A cell is rejected outright where the radicand, span, radius or contact constraint is impossible.

In any remaining cell use the two crossing endpoints and \(A=(\cos u,\sin u)=(c,s)\) as noncollinear references. For every one of the \(8^3\) ordered squared assignments \(r_P,r_Q,r_A\), the candidate extra point is enclosed via
\[
 y=(r_P-r_Q)/2,\qquad
 x=\frac{r_P-r_A-2(s+1/2)y-\rho+1}{2(c-h)} .
\]
Check the original distance equations and all four remaining reference distances against their allowed palette. Any actual candidate thus belongs to one of the surviving boxes. Group boxes greedily using the bounding rectangle of the group, requiring its squared diameter to be strictly below the lower bound for the least palette label; each resulting group contains at most one distinct extra point. Fewer than ten groups exclude an extension to seventeen points.

The only extra boundary test is a clustering bound on cells with exactly one label at most \(1/16\) in squared units and all others strictly larger. Include the seven reference boxes in the same greedy grouping, using the lower bound for the least **large** squared label as the group diameter threshold. Each group then contains only a single available nonzero distance internally, hence at most three points. At most five groups give at most fifteen points. This strict positive gap argument does not assume that a collapsed limiting support is physical. Five cells use this bound; all twelve slot/label rows finish by depth fourteen and no unresolved cell is accepted.

**Replay.** Python 3 (SymPy only for the first checker). Run each checker against its paired receipt:
`diameter-degree-four-ap4-symmetric-one-old-radial-collisions.py` and `diameter-degree-four-ap4-symmetric-one-old-eight-labels.py`.
