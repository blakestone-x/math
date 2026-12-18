# Second-order tail and exterior acceleration for separable derangements

This is a standalone extension of [3657](https://github.com/blakestone-x/math/blob/424480f1eeab89abf8615b97630007689d9ecba0/Derangement-limits/separable-sharp-logarithmic-derangements-3657/theorem.md), [3663](https://github.com/blakestone-x/math/blob/1663e00d97c98e249d7fbecdbab3ed4abc43ecf1/Derangement-limits/separable-exact-derangement-prefactor-3663/spine.md), and [3679](https://github.com/blakestone-x/math/blob/bb7ec26adeecbef0c54d071e214c655bad462c2f/Derangement-limits/separable-prefactor-effective-enclosure-3679/theorem.md). Prior critical-tree/spine setup and original logarithmic bounds are credited to [Davis](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/logarithmic-bounds/). No historical priority assertion, external review, computed interval, or decimal value for the prefactor.

Use \(\kappa,c_G,A_0,b\) of those works, \(A(r)=\sum_{|j|>r}W(j)\), \(c=2\kappa c_G^2\), \(d=-\pi-4\log 2\), and \(L(x)=\log(2+|x|)\). There is a finite (not evaluated here) real number \(B\) such that
\[
 A(r)^{-1}=c\log r+c d\log\log r+B+O(\log\log r/\log r).
\]
The normalized killed-spine harmonic function has
\[
 V(x)=L(x)^2+2d L(x)\log L(x)+(2B/c)L(x)
       +O((\log L(x))^2).
\]
In particular, if \(B_R=A(R)^{-1}-c\log R-cd\log\log R\) and
\[
 U_R(x)=\mathbb E_x\!\left[\bigl(L(X_{T_R})^2+2dL(X_{T_R})\log L(X_{T_R})+(2B_R/c)L(X_{T_R})\bigr);\,T_R<\infty\right]
\]
with the exit time of 3663, then
\[
 V(x)=U_R(x)\left[1+O\!\left((\log\log R)^2/(\log R)^2\right)\right] \quad (|x|<R),
\]
uniformly. This improves the relative matching error of the bare squared-log boundary. The error is effective in the sense of explicit error norms/thresholds computable from the earlier effective positive bounds (details below); this does not assert a practical fixed decimal interval, since earlier constants and matrix sizes still matter.

## 1. Green convolution coefficient

Let \(t=\log r\). Prior results give \(G(j)=c_G |j|^{-1/2}+O(1/|j|)\) off zero, \(A(r)=1/(ct)+O(\log t/t^2)\), and \(W(j)=w/(|j|\log^2|j|)(1+O(\log\log|j|/\log|j|))\) for large \(|j|\), where \(w=1/(2c)\). The last follows by the already proved estimate \(W(r)=\kappa c_G^2 A(r)^2/r \cdot(1+O(1/t))\). Use exactly \(h_+(r)=2p_0G(r)-(G*W)(r)\) and \(\sum_j W(j)=2p_0\). By evenness,
\[
 h_+(r)-G(r)A(r)=\sum_{k\ge1}W(k)\left[2 G(r)\mathbf1_{\{k\le r\}}-G(r-k)-G(r+k)\right].
\]
The \(k=0\) term vanishes. Replacing \(G\) by its leading inverse square root, excluding the singular term \(k=r\), incurs \(O(1/r)\) in total: the \(G(r)\), \(G(r+k)\) and \(|r-k|\ge r/2\) residuals are bounded by \(C/r\) times total \(W\); for \(0<|r-k|<r/2\) sum \(C/(1+|r-k|)\) against \(W(k)=O(1/(r\log^2 r))\). The \(k=r\) contribution itself is \(O(1/(r\log^2 r))\), using finite \(G(0)\).

With \(K(u)=2\mathbf1_{\{u<1\}}-|1-u|^{-1/2}-(1+u)^{-1/2}\) off its discontinuity/singularity, the remaining sum is \(c_G r^{-1/2}\sum_{k\ne r}W(k)K(k/r)\). The tails \(k<\sqrt r\) and \(k>r^2\) contribute \(O(1/r)\) and \(O(r^{-1/2})\) respectively to the sum before that outside factor, since \(K(u)=O(u^2)\) near zero, \(O(u^{-1/2})\) near infinity, and \(W\) is summable. In between, uniformly,
\[
 \left|W(k)-\frac{w}{k t^2}\right|
 \le C\,\frac{\log t+|\log(k/r)|}{k t^3}.
\]
Indeed \(\log k\in[t/2,2t]\), where \(\log\log k/\log k=O(\log t/t)\), and the mean-value theorem gives the bound for replacing \((\log k)^{-2}\) by \(t^{-2}\). The discrete sums of \(|K(k/r)|(1+|\log(k/r)|)/k\), excluding \(k=r\), are uniformly bounded: on \(u<1/2\) dominate by \(u(1+|\log u|)\) after dividing by \(u\); on \(1/2\le u\le2\) by \(1+|u-1|^{-1/2}\); on \(u>2\) by \(u^{-3/2}(1+\log u)\). The corresponding one-sided sums are bounded by power and logarithmic integrals, including the near-one sum \(r^{-1}\sqrt r\sum_{j\le r}j^{-1/2}\).

The Riemann sum \(r^{-1}\sum_{k\ne r}K(k/r)/(k/r)\) differs from its improper integral by \(O(r^{-\eta})\) for some \(\eta>0\). For one explicit argument, omit \(u<r^{-1/16}\), \(|u-1|<r^{-1/16}\) (excluding the lattice singularity), and \(u>r^{1/16}\) from both sum and integral, using the preceding elementary estimates to bound the discarded mass by \(O(r^{-1/32})\). On the remaining intervals the derivative is \(O(\delta^{-3})\), \(\delta=r^{-1/16}\); their length is \(O(\delta^{-1})\) and bounded endpoint panels contribute \(O(r^{-1}\delta^{-3})\). Hence the remaining mesh error is \(O(r^{-1}\delta^{-4})\). The earlier tails may be restored for the leading model by the same integral bounds. The integral is
\[
 \int_0^\infty K(u)\frac{du}{u}=-\pi-4\log 2=d.
\]
To calculate it, split each inverse-square-root term at 1 and subtract 1 on \((0,1)\) for each. The minus-sign branch there gives \(\int_0^1((1-u)^{-1/2}-1)du/u=2\log2\); above 1 it gives \(\int_1^\infty (u-1)^{-1/2}du/u=\pi\). The plus-sign branch after subtraction contributes \(2\log2\) across both ranges, obtained from the primitive \(\log((\sqrt{1+u}-1)/(\sqrt{1+u}+1))\). Therefore, replacing \(G(r)\) by its leading term and using \(h_- -h_+=W\) off 0, both signs satisfy
\[
 h_\pm(r)=\frac{c_G}{\sqrt r}\left[A(r)+\frac{wd}{t^2}
     +O\!\left(\frac{\log t}{t^3}\right)\right].
\]

## 2. Renormalized tail and killing expansion

Uniform third-order Taylor for the bounded offspring generating function yields \(W(r)=\kappa h_-^2(r)+O(h_-^3(r))\). Divide the preceding asymptotic by \(A(r)\), using its prior first-order estimate, to get
\[
 W(r)=\frac{\kappa c_G^2 A(r)^2}{r}
       \left[1+\frac d t+O(\log t/t^2)\right].
\]
Since \(A(r-1)=A(r)+2W(r)\), the reciprocal difference is \(c/r+cd/(r\log r)+O(\log\log r/[r\log^2r])\). This error is summable, with tail \(O(\log\log R/\log R)\) by integration. Subtracting the discrete differences of \(c\log r+cd\log\log r\) adds only a summable \(O(r^{-2})\) error. The claimed limit \(B\) and convergence rate follow. Inverting gives
\[
 h_\pm(r)=\frac1{2\kappa c_G\sqrt r}\left[
 \frac1t+\frac{-d\log t+d/2-B/c}{t^2}
 +O\left(\frac{(\log t)^2}{t^3}\right)\right].
\]
The arity Taylor expansion \(1/P-1=2\kappa h_-+O(h_-^2)\) and \(b=1/(2c_G)\) give the same bracket multiplied by \(2b/\sqrt r\) for \(1/P-1\). Replacing \(t=\log r\) by \(L(x)\) changes no displayed errors.

## 3. Sharper jump moments and cancellation in the harmonic profile

For \(x=r>0\), set \(\Delta=L(r+J)-L(r)\). In addition to the prior drift \(E\Delta=b/\sqrt r+O(r^{-1/2-\gamma})\), one has
\[
 E\Delta^2=\frac{m_2}{\sqrt r}+O(r^{-1/2-\eta}),\qquad
 E|\Delta|^3=O(r^{-1/2}),\qquad
 m_2=A_0 (8\pi\log2+2\pi^2).
\]
Here \(\eta>0\) may be smaller than in the preceding convolution; evenness handles \(x<0\). To see the estimates, split the positive jump magnitudes \(k\) into \(k<r/2\), \(r/2\le k\le2r\), and \(k>2r\). On the first use \(|\Delta_\pm|\le Ck/r\); on the middle use \(C+\log^+(r/(2+|r-k|))\); and on the last \(C+\log(k/r)\). The middle logarithmic moment sums up to the third power are \(O(r)\) by integral comparison (adding a \(C\log^3 r\) endpoint term is harmless). These bounds prove the third moment and make replacing \(\nu(k)\) by \(A_0k^{-3/2}\) cost \(O(1/r)\) for the second moment using the prior \(O(k^{-2})\) bound. After scaling \(u=k/r\), the regularized logarithms are \(\log([|1\pm u|+2/r]/[1+2/r])\). For the remaining Riemann sum omit \(u<\delta\), \(|1-u|<\delta\), \(u>\delta^{-1}\) with \(\delta=r^{-1/16}\). The omitted masses in sum and integral are \(O(\delta^{1/2}(1+\log^2 r))\): the first by the quadratic small-increment bound, the middle by at most \(O(r\delta+1)\) terms and a logarithmic-square integral, the last by a \(3/2\)-power logarithmic tail. On retained intervals log replacement costs \(O(r^{-1}\delta^{-3}(1+\log r))\); the limiting integrand's supremum plus derivative are \(O(\delta^{-4}(1+\log^2r))\), so after summing over length \(O(\delta^{-1})\) the Riemann error is \(O(r^{-1}\delta^{-5}(1+\log^2r))\). These give a power-saving error and identify \(m_2/A_0\) with the integral of \(u^{-3/2}[\log^2(1+u)+\log^2|1-u|]\).

To evaluate, let \(J_\pm(z)=\int_0^\infty[(|1\pm u|)^z-1]u^{-3/2}\,du\), using the positive real logarithm. The two second derivatives at 0 are justified by domination near 0,1,∞ for \(|z|\le1/4\). Integration by parts for \(0<z<1/4\) gives
\[
 J_+(z)=2z\,\mathrm B(1/2,1/2-z),\qquad
 J_-(z)=2z[\mathrm B(z,1/2-z)-\mathrm B(1/2,z)].
\]
For the minus branch the two integrations by parts have cancelling boundary values at 1; the derivative integrals on the two sides are the two displayed beta terms. The plus derivative coefficient uses \(\psi(1)-\psi(1/2)=2\log2\), from the gamma duplication identity. In the minus difference the ratios \(\Gamma(1/2-z)/\Gamma(1/2)\) and \(\Gamma(1/2)/\Gamma(1/2+z)\) have equal constant and linear coefficients, and their quadratic difference is \(\psi'(1/2)z^2\); multiplying by \(\Gamma(z)\) gives \(\psi'(1/2)z+O(z^2)\). Since \(\psi'(1/2)=\pi^2/2\) by the reciprocal odd-square series, the second derivatives are \(8\pi\log2\) and \(2\pi^2\). Thus \(m_2/b=-d\) because \(b=2\pi A_0\).

For \(F(L)=L^2+D L\log L+E L\),
\[
 \sqrt r(EF(L+\Delta)-F(L))=b(2L+D\log L+D+E)+m_2+O(1/L).
\]
For \(L\log L\), its second derivative on \(|\Delta|\le L/2\) is \(O(1/L)\); on the complement it is uniformly bounded on \(L\ge\log 2\), and the second moment there is \(O(r^{-1/2}/L)\) by the uniform third moment. This justifies the Taylor remainder. The drift error times \(O(L)\) is \(O(1/L)\). The killing term after multiplication by \(\sqrt r\) is
\[
 2b[L+(D-d)\log L+E+d/2-B/c]+O((\log L)^2/L).
\]
With \(D=2d\), the remaining residual of the generator minus killing is \(b(d-E+2B/c)+m_2=0\) at \(E=2B/c\). This is the nontrivial cancellation of the universal kernel moment against the universal Green defect.

## 4. Barriers, exit matching, and effectivity

Put \(\Phi(L)=L^2+2d L\log L+(2B/c)L\) and \(Q(L)=(\log L)^2\). The same Taylor argument and third-moment bound give \(\sqrt r(EQ(L+\Delta)-Q(L))=O(\log L/L)\) (the bulk second derivative is \(O(\log L/L^2)\); its global magnitude is bounded for \(L\ge\log2\)), while \(\sqrt r(P^{-1}-1)Q(L)\sim2b(\log L)^2/L\). Therefore for large enough \(M\) the functions \(\Phi(L)\pm M Q(L)\) give super/subharmonic barriers outside a finite core, with the plus sign giving the supersolution. Add/subtract a sufficiently large positive constant to enforce the corresponding inequalities on the finite core, since \(P<1\). Both barriers have growth \(L^2(1+o(1))\). To compare with \(V\), do not require pointwise knowledge of \(V\) on any outer boundary: fix \(\epsilon>0\), multiply the upper barrier by \(1+\epsilon\) and the lower by \(1-\epsilon\), and use that both normalized profiles and \(V\) tend to 1 relative to \(L^2\). They bound \(V\) on the sufficiently far exterior. Then optional stopping in the corresponding finite ball, where killing has a positive lower bound, gives comparison at all interior points. Let \(\epsilon\downarrow0\). Boundary expectation is integrable by the known jump tail and logarithmic growth. This establishes the asserted \(V-\Phi\) bound.

On \(|y|\ge R\), replacing \(B\) by \(B_R\) changes the boundary profile by at most \(C L(y)\log\log R/\log R\). Its ratio to \(L(y)^2\) is at most \(C\log\log R/(\log R)^2\). The uniform relative error of the true limiting harmonic function against the corrected boundary is thus \(O((\log\log R)^2/(\log R)^2)\), since \((\log L)^2/L^2\) decreases for large \(L\), and the corrected exterior is positive for large \(R\). The same first-exit optional stopping as 3663 then gives the relative estimate for \(U_R\). Finite Dirichlet equations for \(U_R\) use the same solve as 3679 and only change exterior payoff; tails with an \(L^2\) bound suffice.

For effectiveness, start with the explicit positive rational Green, jump and occupation bounds of 3679 (and its explicit threshold). The estimates here use, in addition, elementary binomial, power and logarithmic integrals on the three cutoff ranges, elementary derivative bounds on explicitly described compact retained intervals, and finite positive arithmetic; all constants can be obtained by choosing a coarse rational majorant in each displayed inequality or by the same certified elementary interval procedure described there. The summable inverse-tail error gives a certified interval for \(B\) from finite \(A(R)=2p_0-\sum_{|j|\le R}W(j)\), with finite occupation inputs bounded by their convergent Boltzmann truncation. A fixed such interval for \(B\) suffices to choose numerical majorants for the exterior generator remainders and hence for \(M\) and the new exterior cutoff; at smaller radii no sign is claimed. With those majorants, finite-core correction uses only finitely many jump residuals and known positive kill lower bounds, as in 3679. In the final corrected boundary one computes \(B_R\) with certified finite interval arithmetic; its independent numerical uncertainty must be added to its \(B\)-tail error. The exact formula for \(C_{\rm sep}\) in 3663 then applies without alteration. Constants have not been instantiated here, and no practical time bound is asserted.
