# Logarithmic population-size averaging of canonical rotation

Use notation and hypotheses of [the canonical rotation theorem](theorem.md). The result below does not assume pointwise phase independence.



Although phase independence of \(I_g(\alpha)\) is not established, its circular mean is explicit:
\[
\int_0^1 I_g(\alpha)\,d\alpha
=(\kappa/2)\int_0^1 g(u)\,du .
\]
Indeed the positive conditional reciprocal kernel has total intensity κ/2, and the phase factor integrated in alpha has that fixed mean regardless of A+B; Tonelli for the positive kernel, or bounded signed domination, justifies Fubini. Also \(I_g\) is Lipschitz on the phase circle with Lipschitz constant at most \((\kappa/2)\operatorname{Lip}g\). Equation (1) therefore gives the global asymptotic \(a_N=K_{\rm lin}+\pi\big(I_g(\alpha_N)-(\kappa/2)\int g\big)+o(1)\), where \(a_N=L^3 E(G_\ell'-\widetilde G_\ell')\) and \(K_{\rm lin}\) is the linear-center coefficient. To see this without imposing uniformity over phase subsequences, a contradicting sequence has a further phase-convergent subsequence by circle compactness, contradicting equation (1) and continuity.

Consequently the logarithmic Cesàro mean of \(a_N\) is exactly the linear coefficient:
\[
\lim_{M\to\infty}\frac1{\ln M}\sum_{N=2}^M\frac{a_N}{N}=K_{\rm lin}.
\]
For any periodic Lipschitz mean-zero H, discretization of \(\sum H(\alpha_N)/N\) against \(\int_2^M H(\alpha(x))\, dx/x\) costs O(1), since \(\alpha(x)=\log_2 C_0-\log_2 x-2\log_2\log_2 x\) has derivative O(1/x) there, using the lifted actual phase (not its discontinuous fractional coordinate). With \(t=\log_2 x,\ dx/x=(\ln2)dt\), the continuous integral is a multiple of \(\int_1^{\log_2M}H(\log_2C_0-t-2\log_2t)\,dt\). The increasing substitution \(z=t+2\log_2t\) has \(dt/dz=(1+2/(t\ln2))^{-1}=1+O(1/t)\); the mean-zero periodic integral with unit density is bounded, and the difference from that density has integral O(log(log M)). Therefore the harmonic average tends to zero for H. The remaining o(1) contributes o(1) under the same harmonic average. This is an exact phase-averaging conclusion for nonlinear center motion, not a pointwise phase-independent claim.



Independent reconstruction checked Lipschitz Fubini, circle compactness, the lifted phase discretization, and the logarithmic change of variable. No speed claim.
