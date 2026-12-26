# Sharpened smoothness range for fractional-noise regression equivalence

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [sharper-energy-audit.md](sharper-energy-audit.md), [sharper-geometry-audit.md](sharper-geometry-audit.md). Frozen pre-status SHA-256 1f9e0c8c1c03f9cdbaaa36fdf6ed7f55a554882ed2348784ec26549eab30edd1. Historical candidate wording describes pre-audit state. Priority provisional; no external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate companion to the frozen relative-information theorem (25e8ffef7930866ca2c2115988a33adc80ab01eddae0ee2facd06a48c61f18dc). No claim of optimal smoothness. Both original unrestricted Bessel-frequency ellipsoids and ordinary periodic Fourier ellipsoids are covered.

**Theorem.** For every fixed \(0<H<1/2\) the two experiments in Schmidt-Hieber, Ann. Statist. 42 (2014), 2557–2585, arXiv:1312.0416, are asymptotically equivalent on either source \(\Theta_H(\alpha,C)\) or ordinary periodic Sobolev ellipsoids whenever
\[
\boxed{\alpha>1-H/2.}
\]
In particular this covers arbitrarily small fixed positive Hurst indices without antisymmetry. For all \(\alpha>1\) it covers the entire range \(0<H<1/2\). It improves the sufficient smoothness in the parent theorem, not a separate named conjecture. The source Theorem 5 is restricted to antisymmetric drifts and \(H>1/4\); its §4.3 already supplies negative results for \(\alpha<1-H\). The gap \(1-H\le\alpha\le1-H/2\) is not settled here.

We retain the notation \(s=1/2-H\), fractional energy space \(V_s\), solution \(g_f\), projection \(P_n\), real low-band space \(S_m\), and norm-equivalent Riesz basis of the parent. In particular its equations (4), (8), (9)–(12) are used unchanged as deterministic approximation and covariance comparison tools.

## 1. Optimal-shift regularity at low frequencies

Theorem 2.3 and Corollary 2.1 (2.35) of Borthagaray, Li and Nochetto, *Fractional Elliptic Problems on Lipschitz Domains: Regularity and Approximation*, arXiv:2212.14070, https://arxiv.org/pdf/2212.14070, PDF pp12,14, establish for all \(s\in(0,1)\) on bounded Lipschitz domains the zero-exterior integral fractional Laplacian estimate
\[
\|g\|_{\widetilde H^{s+1/2-\eta}}\le C_\eta\|f\|_{B^{1/2-s}_{2,1}(\Omega)},\qquad 0<\eta\text{ sufficiently small}.
\tag{1}
\]
The stronger Besov endpoint is Theorem 2.3 (2.28). This is a primary proven estimate, not the \(L^2\)-data gain of \(2s\) used in the parent, and is also available from their subsequent SIAM J. Math. Anal. paper on quasi-linear fractional operators. The coefficient \(c_H\) in the RKHS fractional energy is absorbed into the constant.

For \(v\in S_m\), use the parent's (6): \(\|v\|_{H^1(0,1)}\le Cm\|v\|_2\). Fix any small \(\eta>0\) with \(H+\eta<1\). The standard interpolation bound and Besov embedding give
\[
\|v\|_{B^H_{2,1}(0,1)}
\le C_{\eta}\|v\|_{H^{H+\eta}(0,1)}
\le C_\eta m^{H+\eta}\|v\|_2.
\]
For clarity these interval-space bounds follow by a bounded reflection/compact-cutoff extension simultaneously on \(L^2\) and \(H^1\), and the Fourier \(H^\theta\) interpolation inequality on the line. The Besov embedding follows by Cauchy–Schwarz with the summable squares \(2^{-2j\eta}\). No endpoint compatibility condition is required. Apply (1), then the parent's step mean approximation (4) with \(t=s+1/2-\eta<1\), to obtain
\[
\|(I-P_n)F_v\|_{\mathcal H}
\le C n^{-1/2+\eta}m^{H+\eta}\|v\|_2.
\]
Divide by the lower information norm \(\|F_v\|_\mathcal H\ge c m^{-s}\|v\|_2\) proved in the parent. The squared relative information loss is bounded by
\[
\delta_{n,m}\le C n^{-1+2\eta}m^{1+2\eta}.
\]
Exactly as in the parent, the low-band continuous and grid Gaussian sufficient-statistic means are identical, and KL of their covariances is \(O(m\delta^2)\). Thus the restricted Le Cam distance is at most
\[
C n^{-1+2\eta}m^{3/2+2\eta}.
\tag{2}
\]

## 2. Negative-order high-frequency tail

For the source nonharmonic basis let \(f-f^{(m)}=\sum_{|k|>m}\theta_k e^{2i\omega_k t}\). The source Theorem 6 (PDF p15), exact sequence equivalence on \(\Theta_H(1/2-H)\), together with its (27) and \(|a_k|\asymp(1+|k|)^s\) from (20), gives the RKHS squared norm
\[
\|F_f\|_\mathcal H^2=\sum_{k\in\mathbb Z}|a_k|^{-2}|\theta_k|^2.
\tag{3}
\]
This also follows directly from the RKHS basis decomposition (23). To verify normalization using exact sequence equivalence alone, affinity/Hellinger distance between zero and \(f\) is preserved by exact equivalence in both directions. For the path Gaussian shift the affinity is \(\exp[-\|F_f\|_\mathcal H^2/(8\sigma^2)]\); in the sequence shift it is \(\exp[-(\sigma_0^{-2}\theta_0^2+\sum_{k>0}\sigma_k^{-2}|\theta_k|^2)/(8\sigma^2)]\), with \(\sigma_0=a_0,\ \sigma_k=a_k/\sqrt2\). Real conjugacy yields (3). The parameter restriction in Theorem 6 is met since \(\alpha>1-H/2>s\). Consequently
\[
\|F_{f-f^{(m)}}\|_\mathcal H\le C m^{-(\alpha+s)}.
\tag{4}
\]
The negative sign in the weight is important: this follows from the actual means in (27), not any differently printed exponent in the norm discussion.

For the ordinary periodic Sobolev ellipsoid use the parent's dual characterization (2). For \(h\in V_s\), its periodized restriction \(h_{\rm per}\) has \(\|h_{\rm per}\|_{H^s(\mathbb R/\mathbb Z)}\le C\|h\|_a\). Indeed the periodic Gagliardo seminorm is bounded by the interval Gagliardo seminorm plus the wrap-around part near opposite endpoints. For the latter the inequality \(|h(x)-h(y)|^2\le2|h(x)|^2+2|h(y)|^2\), integrated against \((1-|x-y|)^{-1-2s}\), gives at most \(C\int_0^1 |h(x)|^2[x^{-2s}+(1-x)^{-2s}]dx\), part of the exterior energy. Adding the \(L^2\) norm also costs at most \(C\|h\|_a\). The periodic Gagliardo characterization follows directly from Fourier Parseval applied to translations and integration over \(|r|\le1/2\), whose multiplier is comparable to \(|k|^{2s}\). Hence the dual norm of \(f-f^{(m)}\) is bounded by its periodic \(H^{-s}\) norm, proving (4) in either basis.

By Gaussian shift KL and data processing, removing the high-band mean costs at most \(Cn^{1-H}m^{-(\alpha+s)}\) in TV in each experiment.

## 3. Point observations versus interval means at fractional smoothness

The source Theorem 1(i) and Prop A.1, or the parent's covariance minimum eigenvalue calculation, reduce this step to
\[
n^{1-2H}\sum_{i=1}^n |f(i/n)-n\int_{(i-1)/n}^{i/n}f|^2=o(1).
\tag{5}
\]
For either basis we prove the normalized square-root bound
\[
\left[n^{-1}\sum_i |f(i/n)-n\int_{I_i}f|^2\right]^{1/2}
\le C
\begin{cases}
n^{-\alpha},&1/2<\alpha<1,\\
n^{-1}(1+\log n),&\alpha=1,\\
n^{-1},&\alpha>1.
\end{cases}
\tag{6}
\]
This elementary dyadic proof avoids any trace-at-grid regularity assumptions. Decompose \(f=\sum_{j\ge0} v_j\) into frequency-index bands \(|k|\in[2^j,2^{j+1})\), with constant separately included (its difference is zero). For \(K=2^j\), the Riesz bounds give \(\|v_j\|_2\le C K^{-\alpha}\), \(\|v_j'\|_2\le C K\|v_j\|_2\). The expansion converges uniformly for \(\alpha>1/2\) by Cauchy–Schwarz in coefficients and \(\sum k^{-2\alpha}<\infty\).

If \(K\le n\), the fundamental theorem of calculus gives the normalized grid-cell error at most \(Cn^{-1}\|v_j'\|_2\). In detail, each squared error is bounded by \(n^{-1}\int_{I_i}|v_j'|^2\); divide the sum by \(n\).

If \(K>n\), first the normalized cell mean vector has norm \(\le\|v_j\|_2\) by Jensen. For grid points use backward subintervals \(J_i=[i/n-1/K,i/n]\subset I_i\), disjoint. For any \(u\in H^1(J_i)\),
\[
|u(i/n)|^2\le 2K\int_{J_i}|u|^2+2K^{-1}\int_{J_i}|u'|^2
\]
by comparing the endpoint with each interior point, integrating over those points, and Cauchy–Schwarz. Consequently the normalized sampled vector has norm \(\le C\sqrt{K/n}\|v_j\|_2\), and so does its difference from interval means. Sum the bounds over dyadic \(K\le n\) and \(K>n\) by the triangle inequality. The lower-band sum is \(Cn^{-1}\sum_{2^j\le n}(2^j)^{1-\alpha}\); the upper-band sum is \(Cn^{-1/2}\sum_{2^j>n}(2^j)^{1/2-\alpha}=O(n^{-\alpha})\). These yield (6).

Substituting (6) into (5) proves point-grid versus interval-grid equivalence whenever \(\alpha>1-H\) (also for all \(\alpha\ge1\) since \(H>0\)). Note \(\alpha>1-H/2\) implies this.

## 4. Complete proof and scope

Using low-band sufficient statistics, high-band removal in each experiment and the triangle inequality, the path-grid Le Cam distance is at most
\[
C\left[n^{1-H}m^{-(\alpha+s)} + n^{-1+2\eta}m^{3/2+2\eta}\right].
\]
Take \(m=\lfloor n^\beta\rfloor\), where
\[
\frac{1-H}{\alpha+s}<\beta<\frac23.
\]
This interval exists exactly when \(\alpha>\frac32(1-H)-s=1-H/2\). Choose \(\eta>0\) small enough for the second exponent to remain negative. Equation (6) completes the original discrete observation comparison. All Markov kernels used are independent of the unknown drift.

Prior credit: exact sequence diagonalization (source Theorem 6) and elliptic shift (Borthagaray–Li–Nochetto Theorem 2.3/Corollary 2.1) are existing theorems; no novelty claimed for them. The new candidate combines relative finite-dimensional information comparison and negative-order tails to give an unrestricted small-H positive range. It does not settle the sharp threshold or the source's unconditional RKHS approximation condition. Source §4.3 already establishes failures for \(\alpha<1-H\); no new lower theorem asserted. Same program as parent, priority provisional, no external edits.
