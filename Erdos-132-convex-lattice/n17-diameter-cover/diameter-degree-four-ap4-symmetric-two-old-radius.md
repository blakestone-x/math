# At most one old arc incidence in a reflected equally spaced four-anchor crossing

**Proposition.** Let a unit-diameter planar set contain a degree-four diameter star whose four neighbors have equal consecutive angular gaps. Suppose a true crossing \(PQ\) of this star is reflected about the arc bisector. Then each crossing endpoint has at most one arc incidence equal to an old nonunit chord of the star. Consequently, in a seventeen-point eight-distance set, any such crossing with no extreme contacts must have **exactly one** old arc incidence at each endpoint, by the [all-novel exclusion](diameter-degree-four-ap4-all-novel-radial.md). The exactly-one case remains open.

Use the [arc and reflection coordinates](diameter-degree-four-ap4-all-novel-radial.md): \(P=(h,-1/2), Q=(h,1/2)\), \(h>0\), with anchor arguments \(-3u,-u,u,3u\) and \(0<u<\pi/18\). Set \(F(\gamma)=5/4+h^2-2h\cos\gamma+\sin\gamma\) and \(S_j=4\sin^2(ju)\) for \(j=1,2,3\). The degree-four condition requires \(h^2+1/4<1\), since \(P,Q\) are not anchor vertices. In particular \(0<h<\sqrt3/2\). On the arc \(F'(\gamma)=\cos\gamma+2h\sin\gamma>0\), since \(|\gamma|<\pi/6\). The three labels \(S_1,S_2,S_3\) also increase strictly.

If two distinct slots \(i<j\) use old labels \(S_a,S_b\), then \(a<b\). Check all six slot pairs and all three label pairs. For unequal cosines, subtraction uniquely gives
\[
h=\frac{S_b-S_a-\sin\gamma_j+\sin\gamma_i}{2(\cos\gamma_i-\cos\gamma_j)}.
\]
Substitute in \(F(\gamma_i)=S_a\). In the equal-cosine cases the necessary equation is \(\sin\gamma_j-\sin\gamma_i=S_b-S_a\). With \(t=\tan(u/2)\) both numerators are rational polynomials, and \(0<t<9/100\) is overinclusive. Factor the numerators and isolate every real root in that interval, excluding \(t=0\) and roots forcing \(S_3=1\), which violates the strict arc span.

Seven unequal-cosine phase roots remain; each has \(4h^2-3\ge0\). The two equal-cosine roots have \(D=2+\sin\gamma_i-S_a>0\) and \(D^2\ge3\cos^2\gamma_i\). As \(\cos\gamma_i>\sqrt3/2>h\), the function \(F(\gamma_i)\) is strictly decreasing in \(h\) on the allowed interval. It is therefore strictly greater than its value \(2+\sin\gamma_i-\sqrt3\cos\gamma_i\) at \(h=\sqrt3/2\). The certified inequalities make that boundary value at least \(S_a\). Both roots are impossible.

The sign checks are exact: reduce a numerator modulo the irreducible phase factor to test equality. Otherwise use exact root counts to certify that numerator and denominator have no zero throughout the rational isolating interval; evaluation at its endpoint gives their common sign test there. The result requires no seventeen-point extension enumeration. Only the conclusion that one old incidence is necessary uses the earlier \(n=17\) all-novel result.

**Replay.** Python 3 and SymPy: run `python diameter-degree-four-ap4-symmetric-two-old-radius.py | diff -u diameter-degree-four-ap4-symmetric-two-old-radius-replay.txt -`.
