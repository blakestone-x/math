# A uniform two-integer fringe with exponent and power bounds

This criterion abstracts the [full dyadic-exponent twenty-three top-row argument](v2-twentythree-top.md). Unlike a high-prime argument that needs a small upper bound on \(CD\), it can use very different uniform upper bounds on \(C\) and \(D\), even if their product cap is large.

Let \(m\) be fixed, \(H=H(m),S=\sigma(m),W=2U(m)\), and let \(m q^c r^d\) be sought in [A245212](https://oeis.org/A245212), with distinct odd primes \(Q\le q<r\) new to \(m\). Put \(C=c+1,D=d+1\), \(\lambda=H/W,\nu=S/W\). Assume one has proved
\[
 C\le C_+,\quad D\le D_+,\quad CD\ge F_-,\quad Q\ge3.
\]
Choose an integer \(u\ge5\), put \(L=\lceil F_-/(u+1)\rceil-1,\ K=\lceil2/\lambda\rceil\), and suppose \(L\ge2u+2\). Suppose also
\[
 v_2(H)<\min(v_2(S)+2,v_2(W)+4),\qquad S(Q-1)>H(u+1),
\]
and every candidate \(r\) exceeds \(\max(u+1,D_+)\) and does not divide \(W\). The following three comparisons suffice:
\[
\begin{aligned}
 &K^2\left(\frac{H D_+}{Q^{u-3}}+\frac{S}{Q^{u-4}}\right)
       +\frac{H C_+}{Q^{u-1}}+\frac{S}{Q^{u-2}}<1,\\
 &\frac{2H(u+1)}{Q^{L-u}}+\frac{2S}{Q^{L-u-1}}<1,\\
 &K^u\left(\frac{2H(u+1)}{Q^{L-2u}}+\frac{2S}{Q^{L-2u-1}}\right)<1.
\end{aligned}
\]
Then with \(g=1-\lambda-\nu/(CD)\), \(n=\lambda c/C+\nu/(CD)\), every solution has \(g>0\) and
\[
 \lceil n/g\rceil\le q\le\lceil n/g+2\rceil-1 .
\]
In particular, at most one odd prime survives per ordered exponent pattern. The prime/divisor hypotheses can be replaced by other arguments guaranteeing nonvanishing of the individual frozen integers below.

**Proof.** The exact through-\(q\) zero-\(r\)-tail product has \(q\)-constant term \(\lambda+\nu/(CD)\) and first \(q^{-1}\)-coefficient \(n\); all further coefficients lie in \([0,n]\). These positivity bounds give \(g>0,\ q\ge n/g\). If \(q\ge n/g+2\), the deficit after the \(q\)-tail is at least \(g/(q-1)\); the \(r\)-tail is below \(1/(r-1)\) because its coefficients are at most its through-\(q\) constant term, which is strictly below 1. Hence \(r-1<q(q-1)/n\), and \(r\le Kq^2\) since \(n\ge\lambda/2\).

Clear local squared denominators and divide by the relevant prime powers before freezing. If \(c,d\ge u+1\), the completely frozen integer cannot vanish by the \(2\)-adic inequality. Its two errors are bounded by
\[
 (H D_+ r^2+S q r^2)/q^c,\qquad (H C_+q^2+S q^2r)/r^d .
\]
Their sum is below 1 by the first displayed comparison. If \(c\le u\), then \(d\ge L\). Freeze \(r\) only, and reduce the frozen identity modulo \(r\) if it were zero: it would require \(r\mid WCD\), excluded by the assumptions. The sole error is bounded by \((2H(u+1)+2Sr)q^c/r^d\), below 1 by the second comparison and \(r>q\). If \(d\le u\), then \(c\ge L\), and the single \(q\)-tail coefficient \(H H(r^d)-S(q-1)\sigma(r^d)\) is negative: \(H(r^d)\le (u+1)\sigma(r^d)\). Thus the frozen integer is nonzero, but its error is bounded by \((2H(u+1)+2Sq)(Kq^2)^u/q^c\), below 1 by the third comparison. These cases exhaust the domain.

**Affine pattern prefilter.** Write \(\Delta=W-H\). In any prime band \([q_1,q_2]\), the necessary \(q_*\le q_2,\ q_*>q_1-2\) are the exact linear tests
\[
 D[q_2\Delta C-H(C-1)]\ge(q_2+1)S,\quad
 D[(q_1-2)\Delta C-H(C-1)]<(q_1-1)S .
\]
Thus even the \(D\)-loop can begin at a computed integer interval for each \(C\). In a band with \(q_2<H/\Delta\), admissibility implies \(D H\ge(q_2+1)S\), often impossible if a positive-gap cutoff bounds \(D\). In a band with \(q_1-2>H/\Delta\), it implies \(D<SW/(H\Delta)\), since \(q_*-H/\Delta=(SW-H\Delta D)/[\Delta(\Delta CD-S)]\). These tests are independent of the upper prime cutoff mechanism.
