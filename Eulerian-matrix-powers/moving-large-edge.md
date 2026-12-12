# Uniformly moving largest roots of the Eulerian square

Use the notation of [the fixed-rank edge paper](edges.tex), and put \(Q_n(y)=y^nP_n(1/y)\), the reversal of the Eulerian matrix square row. The roots of \(Q_n\) nearest zero are the reciprocals of the largest-modulus nonzero roots of \(P_n\). The following strengthens the fixed-rank result at the square.

**Theorem.** There is an absolute \(c>0\) such that uniformly for integers \(0\le s\le c\sqrt{n/\log n}\), the \((2s+1)\)-st and \((2s+2)\)-nd smallest-modulus roots of \(Q_n\) are both simple negative real and equal to
\[
  -(1+o(1))\left(\frac{s+1}{s+2}\right)^n \lambda_{s,i},\qquad i=1,2.
\]
Here \(0<\lambda_{s,1}<\lambda_{s,2}\) are the root magnitudes of
\[
 L_s(w)=1+\left(\left(\frac{a}{b}\right)^s+\frac1a\right) w
             +\frac1b\left(\frac{a}{b}\right)^s w^2,\qquad a=s+1,\quad b=s+2 .
\]
Equivalently this gives exact ranks, simplicity and negative signs at a uniformly growing large-modulus edge of \(P_n\). In terms of \(u=-\log(-x)\) this edge lies much farther out than the negative-\(u\) endpoint of the [new two-pole window](moving-small-edge.md). It does not remove the remaining gap.

**Proof.** Eulerian symmetry gives the exact coefficient formula
\[
 [y^j]Q_n(y)=\sum_{\ell+m=j}A(n,\ell+1)A(n-\ell,m+1)\quad(0\le j<n).
\]
Let \(\rho=a/b\) and \(F(t)=(t+1)\rho^t\). Its two equal integer maxima are \(F(s)=F(s+1)\), by monotonicity of consecutive ratios. Set \(y=\rho^n w\), write \(Z=F(s)^{2n}a^{-s}\), and normalize by \(Zw^{2s}\) away from \(w=0\). The four central pairs \(\ell,m\in\{s,s+1\}\) yield \(L_s(w)\), up to uniform \(o(1)\) in absolute value for every \(c_0\le|w|\le C_0a\) with fixed \(0<c_0<C_0\). In fact, each factor \(A(N,k)\) there is \(k^N(1+O(n^{-D}))\) for every fixed \(D>0\), by the absolute bound \((1+e^{-N/k})^{N+1}-1\) from the explicit inclusion–exclusion, since \(N\asymp n\), \(k=O(\sqrt n)\). The four monomials grow at most as a fixed power of \(n\). Their normalized coefficients are exactly \(1,a^{-1},(a/b)^s,(a/b)^s/b\) in their respective degrees, before the Eulerian errors.

Here is the uniform tail estimate justifying that only those pairs matter. We may assume \(a\) above an absolute fixed threshold: any remaining finite initial choices are covered by the [fixed-rank proof](edges.tex), whose locally uniform rescaled limit also gives the estimates on the compact annuli in question. By the increasing-run bound, the magnitude of each normalized \((\ell,m)\) summand with \(\ell+m<n\) is at most
\[
 \left[\frac{F(\ell)F(m)}{F(s)^2}\right]^n
 a^s(m+1)^{-\ell}|w|^{\ell+m-2s}. \tag{1}
\]
First suppose both coordinates are in the box \(a/2\le t+1\le2a\). The curvature of \(\log F\) is \(-1/(t+1)^2\), and the secant between \(s,s+1\) is horizontal. Subtracting a quadratic from the corresponding convex function, or adding it to \(\log F\) and using concavity, gives
\[
 \log F(s)-\log F(t)\ge (t-s)(t-s-1)/(8a^2).
\]
For any integer \(t\), the product on the right is nonnegative; if \(d_t\) is its distance to \(\{s,s+1\}\), that product is at least \(d_t^2\). On the same box the absolute log of the remaining factor in (1) is at most
\[
 C(d_\ell+d_m+2)\log(a+2).
\]
To see this, write \(s\log a-\ell\log(m+1)=(s-\ell)\log a-\ell\log((m+1)/a)\) and use \(\ell\le2a\) and \(|\log((m+1)/a)|\le 2|m-s|/a\). Also \(|\log|w||=O(\log(a+2))\). For a noncentral pair \(d_\ell+d_m\ge1\) and \(d_\ell^2+d_m^2\ge d_\ell+d_m\), so sufficiently small absolute \(c\) makes \(n/(8a^2)\) dominate the latter logarithmic bound and an additional \(4\log n\). There are fewer than \(n^2\) terms, proving \(o(1)\) for all noncentral pairs in the box.

For a coordinate \(t\) outside the box, the loss \(\log F(s)-\log F(t)\) is at least an absolute constant, and if \(t+1>2a\) it is at least \(c_1(1+(t+1-2a)/a)\). The boundary losses follow from the preceding curvature estimate and the distance of the box endpoints to \(s,s+1\); concavity extends them out of the box, with slope \(\log\rho+1/(2a)\le-c_2/a\) to the right when \(a\) is large. If at least one coordinate is outside, the two losses together are at least \(c_3(1+(\ell+1-2a)_+/a+(m+1-2a)_+/a)\). The remaining factor in (1) is at most \(\exp(C(a+\ell+m)\log(a+2))\) after dropping its denominator, and
\[
 a+\ell+m \le C'\bigl(a+(\ell+1-2a)_++(m+1-2a)_+\bigr).
\]
Thus \(n/(a\log(a+2))\to\infty\) proves an exponentially small total from the outer region. We have shown \(Q_n(\rho^n w)/(Zw^{2s})=L_s(w)+o(1)\) on \(c_0\le |w|\le C_0 a\), uniformly in the stated rank range.

Write \(z=\rho^s\in[e^{-1},1]\), so the quadratic has positive discriminant \((z+1/a)^2-4z/b\ge 4z/(ab)>0\). Its smaller root magnitude is bounded above and away from zero, its larger one is comparable to \(a\), and their ratio stays uniformly away from 1: the discriminant tends to \(e^{-2}\) as \(s\to\infty\), and positivity handles the finite initial cases. Choose fixed \(c_0,C_0\) so the annuli above include the circles \(|w|=\lambda_{s,1}/2\) and \(|w|=2\lambda_{s,2}\), and include disjoint relative neighborhoods of the two roots. On the two bulk circles the modulus of \(L_s(w)\) has a positive absolute lower bound by its linear factorization. On either small relative-radius circle of fixed radius \(\epsilon\lambda_{s,i}\) centered at \(-\lambda_{s,i}\), it likewise has a positive lower bound depending only on \(\epsilon\). Apply Rouché against \(w^{2s}L_s(w)\): the first two contours count \(2s\) and \(2s+2\), and each root neighborhood contains one zero. Conjugation invariance makes each simple and real, and the neighborhoods lie on the negative side of the plane. Since \(\epsilon>0\) can be arbitrarily small, the relative errors tend to zero uniformly. This fixes both ranks and proves the theorem.

As \(s\to\infty\), \(\lambda_{s,1}\to e\) and \(\lambda_{s,2}\sim s\): the linear coefficient tends to \(1/e\), the product of the magnitudes is the reciprocal of the quadratic coefficient and is \(\sim es\). For \(s=o(\sqrt{n/\log n})\) with \(s\to\infty\) the two largest-edge scales within each pair are thus separated by a factor \(\sim s/e\), not by a constant.
