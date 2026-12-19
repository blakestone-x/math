# Supercritical crossover for mixed hidden singleton lengths

December 19, 2026 UTC. Independently internally audited.

In the notation of the hidden singleton template theorem, fix \(k,L\), suppose \(m\to\infty\), and let \(D_r\) be the number of hidden levels of length \(r\), \(1\le r\le k\). Suppose \(D_r/m\to\lambda_r\in[0,\infty)\) and
\[
 \sum_{r=1}^k\lambda_r(k^r-r)>1.
\]
Let \(f_r(z)=k^{-r}/(1-z+k^{-r}z^r)\). There is a unique \(s_m\in(0,1)\) solving
\[
 \sum_r D_r\,s_m f'_r(s_m)/f_r(s_m)=m
\]
for large \(m\); it converges to the unique root \(s_*\in(0,1)\) of the same equation with \(D_r\) replaced by \(\lambda_r\) and right side 1. Put
\[
 \sigma_m^2=\left.\sum_rD_r\,s\frac{d}{ds}\left(s f'_r(s)/f_r(s)\right)\right|_{s=s_m}.
\]
The mixed supercritical equivalent is
\[
 U\sim
 \frac{k^{m+P}s_m^{-m}\prod_r f_r(s_m)^{D_r}}
 {\sqrt{2\pi}\,\sigma_m(1-s_m)^{L+1}}.
\]

For \(0<s\le1\), tilt each waiting-prefix length \(X_r\) by \(s^x/f_r(s)\). Its tilted mean is \(s f'_r(s)/f_r(s)\); its tilted variance is \(s\) times the derivative of that mean. Since the distributions have positive masses at 0 and 1 and all moments, the means are continuous strictly increasing from 0 to \(k^r-r\); hence existence and convergence of \(s_m\) follow by monotonicity and the assumed limits. The \(s_m\) lie in a compact subinterval of \((0,1)\); the tilted distributions of the finitely many lengths have uniformly bounded third moments and uniformly positive variances there. Consequently \(\sigma_m^2\asymp m\).

Here are the local estimates explicitly. For every tilted characteristic function \(\psi\) on \([-\pi,\pi]\), the two support points 0 and 1, having masses bounded below by a constant \(c>0\), give \(|\psi(t)|^2\le 1-2c^2(1-\cos t)\), so \(|\psi(t)|\le e^{-c' t^2}\) for a fixed \(c'>0\). Fourier inversion thus bounds the probability of any integer total by \(O(1/\sigma_m)\), uniformly. In the inversion for total \(m-a\) with fixed integer \(a\), center each factor and substitute \(t=y/\sigma_m\). The log of its centered characteristic function is \(-t^2\operatorname{Var}(X_r)/2+O(|t|^3)\) uniformly near zero. The sum of errors is \(O(m|y|^3/\sigma_m^3)=o(1)\) for fixed \(y\). The remaining factor \(e^{iat}\) tends to one. The already proved bound \(e^{-c'Dt^2}\), with \(D\asymp \sigma_m^2\), permits dominated convergence, so the tilted probability of total \(m-a\) is asymptotic to \(1/(\sqrt{2\pi}\sigma_m)\).

The original probability of total \(m-a\) is the tilted one times \(s_m^{a-m}\prod_r f_r(s_m)^{D_r}\). Substitute this in the expectation formula for \(F_m\), multiply by \(\sigma_m\), and interchange limit and sum over \(a\ge0\) using the uniform local bound and the dominating geometric factor \(s_m^a\binom{L+a}{L}\) (declare terms \(a>m\) zero). The sum tends to \((1-s_*)^{-L-1}\), which may be replaced by \((1-s_m)^{-L-1}\). The already established uniform estimate \(U/F_m\to1\) yields the claim. This complements the critical Gaussian window without assuming that all hidden levels have the same length.
