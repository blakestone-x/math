# The individual critical momentum of the higher-dimensional Fröhlich polaron: exact spectral threshold and renewal classification

Blake Stone — 1 January 2027

## Scope and statement

This is a companion to the dimension comparison theorem of [1], which answers Schmidt's higher-dimensional question in Remark 1.2 of [2]. We use that theorem and the dimension-three saturation theorem of Schmidt; the additional purpose here is to establish existence and uniqueness of a ground state throughout the subcritical interval, and its absence at **every momentum strictly above its own critical value**, rather than only above a comparison threshold inherited from dimension three. We explicitly credit Møller's ultraviolet-regular HVZ theorem [3] and Polzer's exact dimension-three renewal argument [4]. This is an all-dimensional transfer of those spectral and renewal mechanisms in the Coulomb-normalized model, not a first claim for the already understood dimension-three renewal theorem.

Let \(d\ge2,\alpha>0\) and use the convention and notation of [1]:
\[
 H(P)=\tfrac12|P-P_f|^2+N+\Phi(g),\quad
 g(k)^2=\frac{\alpha\Gamma((d-1)/2)}{2\pi^{(d+1)/2}}|k|^{-(d-1)}.
\]
Put \(p=|P|\), \(E(p)=\inf\sigma H(P)\), \(E_*=E(0)+1\), \(Z_p(T)=\langle\Omega,e^{-TH(P)}\Omega\rangle\), and \(P_c=\sup\{p:E(p)<E_*\}\). All quantities refer to the same fixed \(d,\alpha\) unless subscripts are included.

**Theorem.** The essential spectrum in every dimension \(d\ge2\) is exactly \([E_*,\infty)\), independently of P. On \(0\le p<P_c\), the bottom is an isolated simple eigenvalue with a nonzero vacuum overlap; the energy is real analytic locally in the momentum vector, strictly increasing in the magnitude and strictly concave in the squared magnitude on that interval. If \(P_c<\infty\), then for **every** \(p>P_c\),
\[
 E(p)=E_*,\quad
 \lim_{\lambda\uparrow E_*}\langle\Omega,(H(P)-\lambda)^{-1}\Omega\rangle<\infty,
\]
and the fiber has no ground state. In particular, by [1,2] these conclusions give a finite individual threshold in every dimension \(d\ge3\). No assertion is made about existence of a ground state at the boundary \(p=P_c\), or about finiteness of \(P_c\) in dimension two.

The proof uses two independent exact deductions. The first is a norm-resolvent transfer of the established massive-boson HVZ formula. The second is Polzer's renewal identity [4, Propositions 2–3 and Corollary 5], with the full-dimensional Gaussian conditional variance and determinant.

## 1. Exact essential spectrum

Use the Gaussian mark cutoff from [1],
\[
 g_M(k)^2=\alpha\sqrt{2/\pi}(2\pi)^{-d/2}
 \int_0^M u^{-d}e^{-|k|^2/(2u^2)}du.
\]
The proof in [1] shows \(g_M\in L^2\), convergence of the field quadratic forms in the norm of the common free form domain, and uniform semiboundedness as \(M\to\infty\), separately for each fixed P. Thus the associated fiber operators \(H_M(P)\) converge in norm resolvent to \(H(P)\); their bottoms also converge. For the latter fact, choose a common strict lower bound \(-b\) for all sufficiently large \(M\), as well as the limit. Then \((H_M(P)+b)^{-1}\) converges in norm to \((H(P)+b)^{-1}\) and its norm is \(1/(E_M(p)+b)\). All inverse operators in this paragraph are at a common strictly sub-spectral point.

We apply the actual Theorem 2.1 of [3] at finite M. Its assumptions are \(v\in L^2(\mathbb R^\nu)\) and Conditions 2.1–2.2 (nonnegative \(C^2\) particle dispersion with controlled gradient and bounded Hessian; continuous phonon dispersion with positive infimum). Its part (iii) assumes additionally Condition 2.3 (either \(\omega\) unbounded along a sequence going to infinity, or bounded \(\omega\) and \(\Omega(\eta)\to\infty\)). All hold for \(v=g_M,\Omega(\eta)=|\eta|^2/2,\omega(k)=1\), in each of our dimensions. Equations (2.5)–(2.7) in [3] identify the essential threshold as the infimum of the dressed electron plus n free phonon energies over all \(n\ge1\) and phonon momenta. The finite cutoff Gaussian-mixture formula of [1] implies \(E_M(p)\ge E_M(0)\) for all p (normalized vacuum ratios are at most one; vacuum spectral support is the bottom). Since a single phonon may carry arbitrary momentum and each phonon costs 1, that infimum is exactly \(E_M(0)+1\). Consequently
\[
 \sigma_{\rm ess}(H_M(P))=[E_M(0)+1,\infty).
\]
For the limit, work in the Calkin algebra, i.e. quotient bounded operators by the compact operators. Norm convergence of the resolvents implies norm convergence of their self-adjoint images in this algebra. The spectral sets of self-adjoint elements converge in Hausdorff distance under norm convergence. By spectral mapping the cutoff essential resolvent spectra are exactly
\[
 [0,(E_M(0)+1+b)^{-1}].
\]
Here zero belongs by closure of the unbounded-energy part of the spectrum; the common strict lower point can be chosen using both P and zero momentum. The Hausdorff limit is \([0,(E(0)+1+b)^{-1}]\). Applying the same spectral mapping to the full resolvent yields
\[
 \sigma_{\rm ess}(H(P))=[E(0)+1,\infty).
\]
This argument does not assume an uncut higher-dimensional HVZ theorem; it transfers the exact regular theorem via the already justified ultraviolet norm-resolvent construction.

Below this essential threshold the bottom is an isolated eigenvalue of finite multiplicity. The sign-gauged semigroup is positivity improving by [1] (or [5, Appendix Lemma 11]); the Perron–Frobenius theorem therefore makes its bottom eigenvector unique up to phase, with strictly positive vacuum component. The polynomial dependence on P of the common-domain closed quadratic forms is an analytic family of Kato type (B): the linear form \(-P\cdot P_f\) has arbitrarily small relative form bound against \(P_f^2/2+N+1\), and the quadratic P term is scalar. Standard isolated-eigenvalue analytic perturbation theory gives a real analytic eigenvalue locally in P throughout this open subcritical set, including zero.

By [1], \(E(p)\) is continuous nondecreasing in p and concave in \(p^2\), with \(E(0)\le E(p)\le\min(E(0)+p^2/2,E_*)\). Hence the subcritical set has magnitude interval \([0,P_c)\) and the complement, if present, is exactly a plateau. This proves the geometric characterization of \(P_c\).

## 2. A dimension-independent renewal equation

We provide the details of transfer of [4]. On the positive time half-line let \(\Gamma\) be the Poisson process of intervals \((s,t)\), \(0<s<t\), of intensity \(\alpha e^{-(t-s)}ds\,dt\). Births have rate \(\alpha\) and lengths independent Exp(1). Starting with no active interval, the number of intervals covering time r is the usual immigration-death chain. Write \(\tau\) for its first return to zero after the first birth, including the initial idle time. The chain is positive recurrent with Poisson(\(\alpha\)) stationary law, so \(\tau<\infty\) almost surely. Denote the law of its complete first cycle of intervals by \(\Xi(d\xi)\), retaining their absolute time coordinates and hence \(\tau=\tau(\xi)\). The cycle contains \(n(\xi)\ge1\) intervals, finite almost surely. Future intervals after \(\tau\) form an independent shifted copy of the original process.

In a configuration \(\xi=\{(s_i,t_i)\}_{i=1}^n\) contained in \((0,T)\), with Gaussian marks \(u_i>0\), define
\[
 A_{\xi,u,T}=I+\sum_{i=1}^n u_i^2|1_{(s_i,t_i)}\rangle\langle1_{(s_i,t_i)}|
 \quad\text{on }L^2[0,T].
\]
Put \(D=\det A\) (finite-rank determinant) and \(\sigma_T^2=\langle1_{[0,T]},A^{-1}1_{[0,T]}\rangle\). The Gaussian calculation in [1] gives
\[
 \mathbb E\left[e^{iP\cdot B_T}\prod_{i=1}^n|B_{t_i}-B_{s_i}|^{-1}\right]
 = (2/\pi)^{n/2}\int_{(0,\infty)^n}D^{-d/2}e^{-p^2\sigma_T^2/2}du .
\]
The Brownian motion has coordinate variance rate one. Strict positivity of the covariance implies \(0<\sigma_T^2\le T\). In this identity the complex expression on the left is well-defined at almost every configuration: the same Gaussian integral at \(p=0\) is integrable in the complete Feynman–Kac expansion. One may equivalently use finite mark cutoff, where every expression is integrable, and then monotone convergence on the right and in the nonnegative expansion. The cutoff limit of the vacuum matrix element is exact by [1]. Thus no exchange of a conditionally integrable complex expression is needed.

For clarity consider the Feynman–Kac series before regeneration. If \(N_T^\Gamma\) is the number of intervals active at T, then
\[
 Z_p(T)=e^{\alpha T}
 \mathbb E_\Gamma[1_{\{N_T^\Gamma=0\}}F_{p,d}(T,\Gamma_{[0,T]})],
\]
where F is the preceding Gaussian-integral expression. Indeed the Poisson mass of intervals with both endpoints in \([0,T]\) is \(\alpha(T-1+e^{-T})\); the independent crossing count at T has mean \(\alpha(1-e^{-T})\). Multiplying the ordinary Poisson expectation on completed intervals by the exponential of their mass is exactly the Feynman–Kac expansion. The displayed formula follows after multiplication by the independent zero-crossing probability. Every summand on the resulting real Gaussian-integral side is nonnegative.

On \(N_T^\Gamma=0,\tau>T\), no first birth has yet occurred; this contributes \(e^{-p^2T/2}\). On \(\tau\le T\), interval regeneration and independent Brownian increments factor the weight between the cycle and the future. Define a positive measure on cycles with marks by
\[
 \mu(d\xi\,du)=\Xi(d\xi)(2/\pi)^{n(\xi)/2}
             e^{\alpha\tau(\xi)}D_{\xi,u,\tau}^{-d/2}\,du.
\]
Write \(\sigma^2=\sigma_\tau^2\). We obtain
\[
 \boxed{\quad
 Z_p(T)=e^{-p^2T/2}+
       \int_{\tau\le T}e^{-p^2\sigma^2/2}Z_p(T-\tau)\,\mu(d\xi\,du).
 \quad}                                                     \tag{1}
\]
This is precisely [4, Proposition 2], except that integration over d-dimensional Brownian coordinates supplies \(D^{-d/2}\) rather than \(D^{-3/2}\). The measure is independent of p. It is nonzero; the event of a cycle with exactly one interval has positive probability, and restricting that interval's length and its mark to positive compact ranges gives strictly positive weight. It is sigma-finite using bounded finite configurations and bounded marks, and its time pushforward weighted by \(e^{-p^2\sigma^2/2}\) is locally finite by (1) and positivity and continuity of \(Z_p\).

## 3. Edge criterion, strictly above the individual threshold

For \(\lambda<E(p)\), spectral calculus gives the finite positive Laplace transform
\[
 G_p(\lambda)=\int_0^\infty e^{\lambda T}Z_p(T)dT
       =\langle\Omega,(H(P)-\lambda)^{-1}\Omega\rangle.
\]
One has \(E(p)<p^2/2\). To see this, \(E(0)<0\) by a variational test mixing the vacuum and a compactly supported one-phonon vector with opposite sign, for which the field matrix element is strictly nonzero; the linear gain in the trial amplitude dominates the positive quadratic terms. The bound \(E(p)\le E(0)+p^2/2\) is from [1].

Applying Tonelli to (1) yields the exact equation
\[
 M(p,\lambda)=\int e^{-p^2\sigma^2/2+\lambda\tau}\,d\mu<1,\qquad
 G_p(\lambda)=
 \frac{1}{p^2/2-\lambda}\frac1{1-M(p,\lambda)}.              \tag{2}
\]
In particular monotone convergence gives \(M(p,E(p))\le1\). If \(p<P_c\), a ground state exists with nonzero vacuum projection. Its atom makes \(G_p(\lambda)\to\infty\) as \(\lambda\uparrow E(p)\). Since \(p^2/2-E(p)>0\), (2) gives
\[
 M(p,E(p))=1.                                              \tag{3}
\]
The positive measure has \(\tau>0\) almost everywhere, so at a fixed p any finite solution to \(M(p,\lambda)=1\) is unique.

Suppose now \(P_c<\infty\) and \(p>P_c\). Choose \(P_c<p'<p\); then \(E(p')=E(p)=E_*\). The integrand defining \(M(p,E_*)\) is strictly smaller than that for \(M(p',E_*)\) at every finite marked cycle, because \(p^2>p'^2\) and \(\sigma^2>0\). The latter integrable function has positive integral at most one. Consequently
\[
 M(p,E_*)<M(p',E_*)\le1.
\]
Another monotone limit in (2) proves the finite edge resolvent statement of the theorem. A vacuum atom at \(E_*\) would contradict this finiteness. Positivity improvement excludes a ground vector orthogonal to the vacuum. Thus there is no ground state for every \(p>P_c\), in particular throughout the portion of the higher-dimensional plateau not controlled merely by the dimension-three comparison bound. Nothing in this step resolves the boundary \(P_c\), since the comparison uses a strictly smaller momentum on the plateau.

## 4. Strict subcritical dispersion

For \(0\le p_1<p_2<P_c\), equality of their energies would contradict (3): at the same energy the integrand at \(p_2\) is strictly smaller because \(\sigma^2>0\). Since the energy is nondecreasing, it follows that it is strictly increasing.

For strict concavity in \(z=p^2\), take two distinct \(z_1,z_2\) in the subcritical squared interval, put \(e_i=E(\sqrt{z_i})\), and \(w_i=\exp(-z_i\sigma^2/2+e_i\tau)\). Both have \(\mu\)-integral one. The ratio \(w_1/w_2\) is not constant \(\mu\)-almost everywhere. For an exact check, restrict to cycles with exactly one interval. On these cycles the initial idle time \(a>0\), length \(\ell>0\) and mark \(u>0\) have an everywhere positive joint density. The rank-one covariance calculation gives
\[
 \tau=a+\ell,\qquad
 \sigma^2=a+\frac{\ell}{1+u^2\ell}.
\]
For fixed \(a,\ell\) the ratio varies strictly as a function of \(u\), because \(z_1\ne z_2\). Thus strict Hölder gives, for \(0<t<1\),
\[
 M(\sqrt{(1-t)z_1+tz_2},(1-t)e_1+te_2)
   =\int w_1^{1-t}w_2^t\,d\mu<1.
\]
The intermediate magnitude remains subcritical, where (3) holds. Since \(M\) is strictly increasing in its finite energy argument, its actual energy there is strictly greater than the interpolated energy. This proves strict concavity without differentiating the renewal transform at a potentially singular boundary.

## References and exact provenance

[1] Blake Stone, *The Fröhlich polaron in higher dimensions: dimension–coupling comparison, absence of large-momentum ground states, and the large-dimension threshold*, 1 January 2027, https://github.com/blakestone-x/math/blob/9cd6b6f9ee411a39c2d2cc470214ee07de1802a7/Mathematical-Physics/SchmidtPolzer-FrohlichPolaron-HigherDimensionThreshold-MonotoneDimensionCoupling-ExactLargeDimensionLimit-20270101/paper.md. This supplies the ultraviolet construction, finite-time Gaussian determinant, positivity, comparison inequalities and higher-dimensional finite saturation. The dimension-three theorem itself is [2].

[2] Tobias Schmidt, *The Fröhlich Polaron at large total momentum in d=3*, https://arxiv.org/abs/2610.16081v1, October 2026. Actual Theorem 1.1 and Remark 1.2 (higher dimensions).

[3] Jacob Schach Møller, *The polaron revisited*, Rev. Math. Phys. 18 (2006), 485–517, DOI 10.1142/S0129055X0600267X. Actual author's PDF https://data.math.au.dk/publications/pp/2006/imf-pp-2006-04.pdf, Conditions 2.1–2.3, Eq. (2.5)–(2.7), Theorem 2.1, printed preprint pp. 4–5. The cutoff HVZ theorem is used directly and fully credited.

[4] Steffen Polzer, *Renewal approach for the energy-momentum relation of the Fröhlich polaron*, Lett. Math. Phys. 113 (2023), article 90, https://arxiv.org/abs/2206.14425v2. Propositions 2–3, Remark 4 and Corollary 5; actual dimension-three equation and strict exterior resolvent argument. The extension to the full normalized higher-dimensional families is the claim here, not the original renewal method.

[5] Steffen Polzer, *Lower bound on the energy-momentum relation of the polaron*, https://arxiv.org/abs/2607.05286v1. Actual general model Assumption 1, Theorem 2, Appendix Lemma 11. These general Feynman–Kac and positivity tools are antecedents and credited.

The present extension closes the distinction between a sufficient large momentum inherited from dimension three and each model's actual onset of the one-phonon plateau. In dimensions three and higher it gives an exact isolated-versus-absent ground-state classification off the individual critical momentum, not a claim on the critical fiber itself or on the unknown dimension-two plateau finiteness.


## Audit receipt

Two independent cold mathematical reviews passed the individual-threshold proof, including the actual cutoff HVZ assumptions and exact regeneration normalization. The source scope review found the credited regular HVZ and dimension-three renewal results as antecedents; the higher-dimensional exact plateau classification is the contribution here. The endpoint is intentionally not covered in this manuscript.
