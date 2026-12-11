# The half-gap cancellation point

Write f=u+v and retain the notation of [the uniform-gap result](theorem.md). Since \(c=(2a-1)_+\) and \(d=(2b-1)_+\), for \(a,b>0\),
\[
K=a^2b^2\big(2-J(a)-J(b)\big),\qquad
J(x)=\frac{1}{2x}+\frac{(2x-1)_+}{x^2}.
\]
For \(0<x\le 1/2\), \(J(x)\ge1\) with equality only at 1/2. For \(1/2<x\le1\), \(x^2(J(x)-1)=(x-1/2)(2-x)>0\). Thus the leading mixed covariance is nonpositive, with its only interior cancellation point when both gaps are exactly half the length.

At that point \(n=2m,\ r=s=m\), both step graphs are perfect matchings, so there are only single-edge rods. For every complex u,v the exact polynomial is
\[
\mathbb E[(1+u)^{X_+}(1+v)^{X_-}]
=\sum_{k=0}^{m}\frac{f^k}{k!}\frac{(m)_{\underline k}^2}{(n)_{\underline{2k}}}
=\sum_{k=0}^m\frac{(f/4)^k}{k!}
             \prod_{j=0}^{k-1}\frac{n-2j}{n-2j-1}.
\]
Selecting k labeled position edges and their distinct image edges gives the first formula; signs are assigned independently to the selected edges. The second equality pairs adjacent denominator factors.

For \(k\le\lceil\log n\rceil\), the logarithm of the displayed ratio product is
\(k/n+(k^2-k/2)/n^2+O((k+1)^4/n^3)\), by Taylor expansion of the finite factors. In the Poisson series with exact mean \(\lambda=n/(4(n-1))\), the corresponding factor relative to \((f/4)^k/k!\) is \((1-1/n)^{-k}\). The difference between these two factors is \(k(k-1)/n^2+O((k+1)^6/n^3)\). Factorial tails uniformly on compact f-sets, as in the main proof, therefore yield
\[
\mathbb E[(1+u)^{X_+}(1+v)^{X_-}]
=e^{\lambda f}\left(1+\frac{f^2}{16n^2}+O(n^{-3})\right).
\]
Thus at the half-gap point the uncorrected product Poisson law has total-variation error of exact order \(n^{-2}\), not \(n^{-1}\). The lower bound follows by setting u=-1,v=0, and the upper bound by Cauchy estimates on fixed circles after setting u=z-1,v=w-1. The signed second correction gives error \(O(n^{-3})\) in the same norm.

Run python3 half.py (SymPy) to check mixed factorial moments literally through n=8 and independently check the algebra of the mixed and same-sign second moments for the uniform first correction.
