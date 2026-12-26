# Ordered near-one limits of all HMV fixed-bias small-cycle coefficients

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256 `0ac35a6877f16a1488ecacd8be2eab9957a2e0b1b9548216016a7a94db0955d1`. 


Short corollary of the triangular-array theorem and HMV Theorems1.1–1.5, same research program, no separate count.

Write \(\delta=|\log q|\), and let \(f(x)=1/(4\cosh^2(x/2))\). Then for each fixed k,
\[
 \lim_{q\uparrow1}\frac{m_k(q)}{|\log q|}=\frac{f^{*k}(0)}k,
 \qquad
 \lim_{q\downarrow1}\frac{\mu_{2k}(q)}{\log q}=\frac{f^{*2k}(0)}{2k}.
\]
For either reflection \(r(i)=-i\) or \(\rho(i)=1-i\), if \(\Sigma\sim\mathrm{Mallows}(\mathbb Z,1/q)\), then as q↓1 the full fixed-finite vector of odd-cycle counts of r∘Σ or ρ∘Σ converges jointly in distribution and all mixed moments to independent Poisson variables with means 1/(2k) for odd k. In particular both distinct fixed-q parity laws coalesce as q↓1, even though their fixed-q distributions are unequal. No assertion of finite-q equality.

Proof: take any sequence q_j approaching one on the stated side. For each fixed q_j, the source HMV Theorems1.1/1.2 give convergence of C_k/n in probability to m_k(q_j) or μ_k(q_j), with bounded [0,1] coordinates implying convergence of expectations. Choose n_j arbitrarily large so n_jδ_j≥j and the relevant expectation divided by n_j differs from its fixed-q limiting constant by at most δ_j/j. Apply the mesoscopic triangular theorem for this chosen sequence. This proves the displayed coefficient limits for every sequence.

For odd cycles choose n_j of the given parity with n_jδ_j≥j and distribution of the fixed finite count vector within 1/j in a bounded-Lipschitz metric of its fixed-q infinite-model limit (HMV Theorem1.3), and apply the triangular theorem to get the Poisson law. For all mixed moment convergence, the finite-q passage itself has uniform integrability: the exact finite prescribed-entry deletion identity of the triangular proof gives for each q>1 fixed and all sufficiently large n (with nδ≥1 and n≥2m) the upper bound
\[
 P(\text{prescribed }m\text{ entries})
 \le K_{m,\delta}\delta^m e^{-\delta\sum |j_l-i_l|}.
\]
Here \(K_{m,\delta}\) finite follows from the partition-function ratio and residual rank removal, since \(1-e^{-\delta(n-m+1)}\ge1-e^{-1/2}\) eventually and the rank shift changes each displacement by ≤m. In an odd-cycle factorial-moment sum the reflection maps the scaled coordinate lattice via an invertible A_k for each odd block, giving a convergent exponential lattice sum uniformly in n for each fixed δ. This bounds all orders of fixed-q odd joint factorial moments, hence ordinary moment uniform integrability, so HMV distribution convergence also entails fixed-q moment convergence. Increase n_j with the chosen parity to match each finite fixed-degree list of mixed moments to within 1/j (for convergence of any one degree it suffices to impose that particular finite list). Triangular theorem yields the corresponding Poisson moments. This proves the ordered limits, not merely a formal exchange of limits.

Source and prior: HMV arXiv:2201.11610v2 §10 PDF index39 explicitly asks extraction of more information about m_i, μ_{2i} and odd parity laws. Their Theorem1.4 already gives the k=1 coefficient asymptotic below one; their Theorem1.6 already gives the near-one limit 1/2 of the odd k=1 parity means (not a universal fixed-q mean). The above all fixed-k coefficient and joint odd laws are consequences of the new triangular theorem, not claims to rediscover these particular means. Exact parent 20520B SHA145a54d56bc14918363d0286c8bdfe17755a93d5f12e8c5c9d173d6e39bc0aca. Priority provisional and parent independently internally audited.
