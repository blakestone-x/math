# Fractional-noise regression: positive asymptotic equivalence throughout the small-Hurst regime

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [geometry-audit.md](geometry-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 25e8ffef7930866ca2c2115988a33adc80ab01eddae0ee2facd06a48c61f18dc. Historical candidate wording describes pre-audit state. Priority provisional; no external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

**Candidate, 2026-12-26. Independent mathematical and priority audits required; no settled originality claim.** This is a result about the two statistical experiments in Schmidt-Hieber's 2014 paper, not a claim that the source's sufficient RKHS approximation condition holds. It is valid for a specified high-smoothness class, not at every smoothness.

## 1. Source and theorem

J. Schmidt-Hieber, “Asymptotic equivalence for regression under fractional noise,” Ann. Statist. 42 (2014), 2557–2585, DOI 10.1214/14-AOS1262, https://arxiv.org/pdf/1312.0416, introduces equispaced observations
\[
Y_{i,n}=f(i/n)+N_i^H,\quad i=1,\dots,n,\qquad N_i^H=B^H_i-B^H_{i-1},
\]
and compares them to the entire trajectory
\[
Z_n(t)=F_f(t)+n^{H-1}B^H_t,\qquad F_f(t)=\int_0^t f(u)\,du,\quad 0\le t\le1.
\]
The paper explicitly leaves \(0<H\le1/4\) open and conjectures in its introduction (PDF p2, printed p2558) that equivalence will not hold for small \(H\). Its Section 4.3 heuristic concerns unconditional RKHS interpolation, which is only one possible reconstruction kernel. The source's unrestricted Sobolev ellipsoid in (17), PDF p10, is
\[
\Theta_H(\alpha,C)=\left\{f=\sum_{k\in\mathbb Z}\theta_ke^{2i\omega_kt}:
\theta_{-k}=\overline{\theta_k},\ \sum_k(1+|k|)^{2\alpha}|\theta_k|^2\le C^2\right\},
\]
where \(\omega_k\) are the signed ordered roots of \(J_{1-H}\), including zero. Lemma 3 gives a Riesz basis of \(L^2[0,1]\) and the frequencies satisfy \(|\omega_k|\asymp |k|\).

**Theorem.** Fix any \(H\in(0,1/4]\), \(C<\infty\), and \(\alpha>3/2\). On the full ellipsoid \(\Theta_H(\alpha,C)\), the discrete and continuous experiments above are asymptotically equivalent in Le Cam distance. There is no antisymmetry, endpoint or other extra restriction on \(f\). The same conclusion holds on ordinary periodic Fourier Sobolev ellipsoids of order \(\alpha>3/2\).

More generally put \(s=1/2-H\). For each fixed \(H\in(0,1/2)\) the same argument proves the conclusion when
\[
\alpha>\max\left\{\frac32,\frac{(1-H)(1+4s)}{4s}\right\}.
\]
The positive result for all fixed small \(H\) contradicts an unqualified non-equivalence assertion even on smooth versions of the source ellipsoid. It does not decide the optimal smoothness threshold or non-equivalence on rougher classes. Constants need not be uniform as \(H\) tends to zero.

The mechanism is an approximate sufficient low-frequency experiment. Compare its **covariance matrices**, not the unconditional residual drift divided by the shrinking noise level. A later fractional elliptic regularity theorem controls the relative information loss of the grid.

## 2. RKHS as a fractional Dirichlet energy space

Fix \(0<s<1/2\). Real functions below suffice. Define
\[
V_s=\{g\in H^s(\mathbb R): g=0\text{ a.e. outside }[0,1]\},\qquad
a(g,h)=\frac{c_H}{2\pi}\int_{\mathbb R}|\xi|^{2s}\widehat g(\xi)\overline{\widehat h(\xi)}\,d\xi,
\quad c_H=\sin(\pi H)\Gamma(2H+1).
\]
Fourier convention \(\widehat g(\xi)=\int e^{i\xi t}g(t)dt\); a conjugation convention change has no effect on the real inner product. The Fourier/Gagliardo identity and exterior integration give \(a(g,g)\ge c\|g\|_2^2\): the exterior contribution includes \(c_s\int_0^1 |g(t)|^2(t^{-2s}+(1-t)^{-2s})dt\). Thus the homogeneous seminorm is a complete equivalent norm on \(V_s\).

The closed span of indicators \(1_{[0,t]}\), \(0\le t\le1\), in this norm is \(V_s\). For completeness, smooth compactly supported functions are dense: contract a supported function affinely toward the midpoint to place its support strictly inside the interval, using strong continuity of dilation/translation in \(H^s(\mathbb R)\), then convolve with compactly supported smooth approximate identities. Their approximations by uniform cell means converge in \(H^s\) by the elementary estimate in Section 3. Piecewise constants are in \(V_s\) since \(2s<1\); their span is included in the indicator span.

For \(f\in L^2[0,1]\), Riesz representation gives a unique \(g_f\in V_s\) satisfying
\[
a(g_f,h)=\int_0^1 f(t)h(t)\,dt,\qquad h\in V_s,\qquad
\|g_f\|_a\le C\|f\|_2.
\tag{1}
\]
It is the zero-exterior Dirichlet solution of \(c_H(-\Delta)^s g_f=f\) in the interval. The source's spectral fBM covariance (12) is \(K(t,u)=a(1_{[0,t]},1_{[0,u]})\). By the source isometric representation (13)–(15), or the standard feature-Hilbert-space construction with total features \(1_{[0,t]}\), the RKHS \(\mathcal H\) consists of functions \(F(t)=a(g,1_{[0,t]})\), norm \(\|g\|_a\). Equation (1) identifies \(F_f\) with \(g_f\). In particular
\[
\|F_f\|_{\mathcal H}=\|g_f\|_a=
\sup_{\|h\|_a=1}\left|\int fh\right|\le C\|f\|_2.
\tag{2}
\]

Let \(P_n\) be the orthogonal projection in \(\mathcal H\) onto the span of \(K(\cdot,i/n)\), \(1\le i\le n\). Under this isometry it is the energy projection of \(g_f\) onto gridwise constants, zero outside the interval. It is exactly the information projection associated with observing the grid, regardless of the parameter class.

## 3. Uniform energy approximation

J. P. Borthagaray and R. H. Nochetto, “Besov regularity for the Dirichlet integral fractional Laplacian in Lipschitz domains,” https://arxiv.org/pdf/2110.02801, v3 Theorem 1.1 (also reduced Theorem 4.1), proves for \(s<1/2\) and \(L^2\) right-hand side in a bounded Lipschitz domain the supported Besov estimate \(\|g\|_{\dot B^{2s}_{2,\infty}}\le C_s\|f\|_2\). The usual dyadic Besov embedding gives, for each \(0<\eta<s\), with \(t=2s-\eta\),
\[
\|g_f\|_{H^t(\mathbb R)}\le C_{s,\eta}\|f\|_2.
\tag{3}
\]
This cited 2022 estimate is for the integral, zero-exterior operator, not the spectral fractional power of the Dirichlet Laplacian. It matches (1) via the Fourier energy. The global low-frequency bound also follows from (2). In the Besov embedding, the factor \(2^{-2\eta j}\) is summable over nonnegative dyadic levels.

We verify an elementary approximation bound valid even when \(t>1/2\), in which case a step function itself is not in \(H^t\). For \(0<s<1/2,\ s<t<1\), and uniform cells of width \(h=1/n\) on the whole line, let \(A_hg\) be the cellwise mean. Then
\[
\|g-A_hg\|_{H^s(\mathbb R)}
\le C h^{t-s}\|g\|_{H^t(\mathbb R)}.
\tag{4}
\]
Here and below \(0<h\le1\). Let \(e=g-A_hg\). Jensen's inequality cellwise gives \(\|e\|_2^2\le C h^{2t}|g|_{H^t}^2\). The Gagliardo integral for \(e\) over pairs \(|x-y|\ge h\) is at most \(C h^{-2s}\|e\|_2^2\). For \(|x-y|<h\) in one cell, \(e(x)-e(y)=g(x)-g(y)\), so its contribution is bounded by \(h^{2(t-s)}|g|_{H^t}^2\). Such pairs in different cells can only be in adjacent cells \(I,J\). Split the difference as \(g(x)-g(y)-(g_I-g_J)\); the first term obeys the preceding bound globally. The second satisfies
\[
|g_I-g_J|^2\le h^{-2}\int_{I\times J}|g(u)-g(v)|^2\,du\,dv
\le C h^{2t-1}|g|_{H^t(I\cup J)}^2.
\]
The integral of \(|x-y|^{-1-2s}\) over \(I\times J\) is \(C_s h^{1-2s}<\infty\), since \(2s<1\); this gives the required factor \(h^{2(t-s)}\). Summing adjacent neighborhoods uses multiplicity at most two for each pair of points. These arguments on the entire line also include both interval endpoints, with exterior means zero. This proves (4).

Combining (2)–(4) with best energy approximation by \(P_n\),
\[
\|(I-P_n)F_f\|_{\mathcal H}\le C_{H,\eta} n^{-(s-\eta)}\|f\|_2.
\tag{5}
\]
This does **not** say that \(n^{1-H}\|(I-P_n)F_f\|\) tends to zero. That stronger property is unnecessary below.

## 4. Low-frequency geometry

Take either the source Riesz basis or the ordinary Fourier basis, and let \(S_m\) be its real span through frequency index \(|k|\le m\), real dimension \(d_m=2m+1\). For all \(v\in S_m\),
\[
\|v'\|_{L^2(0,1)}\le Cm\|v\|_2,\qquad
\|v\|_\infty\le C\sqrt m\|v\|_2
\tag{6}
\]
for \(m\ge1\). The first follows by applying both Riesz bounds to the derivative coefficient sequence \(2i\omega_k\theta_k\); the second by Cauchy–Schwarz and the lower Riesz bound. For the standard Fourier basis use \(\omega_k=\pi k\).

For the zero extension \(v_0\) of \(v\), 
\[
\|v_0\|_a\le Cm^s\|v\|_2.
\tag{7}
\]
Indeed, for interior differences of length \(r\in(0,1)\), the integrated squared difference is at most \(\min(4\|v\|_2^2,r^2\|v'\|_2^2)\) by the fundamental theorem of calculus and Cauchy–Schwarz. Integrating against \(r^{-1-2s}\) and splitting at \(1/m\) bounds the contribution by \(Cm^{2s}\|v\|_2^2\). The exterior term is the endpoint-weight integral identified in Section 2. On endpoint strips of width \(1/m\), use the sup bound in (6) and integrate \(r^{-2s}\), obtaining \(Cm^{2s}\|v\|_2^2\); elsewhere the weight is at most \(Cm^{2s}\). This proves (7) and \(v_0\in V_s\). Testing (2) with \(h=v_0/\|v_0\|_a\) now yields
\[
\|F_v\|_{\mathcal H}\ge c m^{-s}\|v\|_2
\tag{8}
\]
for \(v\ne0\).

## 5. Approximate sufficiency via relative covariance

Let \(U_m=\{F_v:v\in S_m\}\subset\mathcal H\), and take a real basis \(F_1,\dots,F_d\) with \(d=d_m\). Write \(G=(\langle F_i,F_j\rangle)\), \(G_n=(\langle P_nF_i,P_nF_j\rangle)\). The matrices are deterministic; \(G>0\). For any coordinate vector, (5) and (8) show the positive-semidefinite inequality
\[
0\le G-G_n\le \delta_{n,m}G,\qquad
\delta_{n,m}=C_{H,\eta}n^{-2(s-\eta)}m^{2s}.
\tag{9}
\]
Assume \(\delta<1/2\), so \(G_n\) is invertible.

Consider the continuous experiment restricted to drifts \(F=\sum_{j=1}^d\vartheta_j F_j\) and noise level \(\sigma=n^{H-1}\). It is exactly equivalent to observing
\[
\widehat\vartheta\sim N_d(\vartheta,\sigma^2G^{-1}).
\tag{10}
\]
One construction: the canonical Gaussian RKHS coordinates \(W(F_j)\) are \(L^2\)-limits of finite linear combinations of the observed coordinates (choose a deterministic approximating sequence convergent almost surely under centered fBM, and use Cameron–Martin absolute continuity for all these mean shifts). Their vector has mean \(G\vartheta\) and covariance \(\sigma^2G\). Orthogonal projection onto \(U_m\) leaves a centered Gaussian residual path independent of that vector. This residual can be independently generated using a centered fBM minus its finite RKHS-coordinate projection. Thus (10) is sufficient and has a reverse Markov kernel; no unknown parameter occurs in it. Similarly the grid experiment of the same restricted class is equivalent to
\[
\widehat\vartheta_n\sim N_d(\vartheta,\sigma^2G_n^{-1})
\tag{11}
\]
by ordinary finite-dimensional normal linear algebra. The discarded Gaussian coordinates are independent parameter-free; these equivalences apply on any subset of the coordinate parameter space.

The same-mean KL divergence of (11) from (10) is at most \(Cd\delta^2\), uniformly over \(\vartheta\) and independently of \(\sigma\). Indeed the eigenvalues of the relevant relative covariance matrix lie in \([1,(1-\delta)^{-1}]\), by (9), and \(\lambda-1-\log\lambda\le C\delta^2\) on that interval. Pinsker and the identity kernel on the two sufficient coordinate experiments show that the Le Cam distance of the grid and entire path, restricted to \(S_m\), is at most
\[
C\sqrt{m}\, n^{-2(s-\eta)}m^{2s}.
\tag{12}
\]
The simulation is statistical, not simply a path drawn conditionally on its original grid. One may intentionally discard and re-simulate grid information; an asymptotic equivalence kernel is not required to preserve a realized grid pointwise.

## 6. Full ellipsoid and parameter choices

For \(f\) in either ellipsoid, denote low-frequency truncation by \(v=f^{(m)}\). The Riesz bound gives \(\sup_f\|f-v\|_2\le Cm^{-\alpha}\). The continuous Gaussian shift laws with true drift \(F_f\) and truncated drift \(F_v\) have KL distance \(\frac12n^{2(1-H)}\|F_{f-v}\|_{\mathcal H}^2\), hence TV at most \(Cn^{1-H}m^{-\alpha}\) from (2). The grid laws have no larger TV distance by data processing. Regard both truncated experiments as experiments indexed by the original \(f\), with means \(F_v\). Then triangle inequality plus (12) gives
\[
\Delta(\text{continuous path},\text{its grid})
\le C[n^{1-H}m^{-\alpha}+n^{-2(s-\eta)}m^{2s+1/2}].
\tag{13}
\]
Take \(m=\lfloor n^\beta\rfloor\). Choose
\[
\frac{1-H}{\alpha}<\beta<\frac{4s}{1+4s}.
\]
A sufficiently small fixed \(\eta>0\) makes both powers negative. For \(0<H\le 1/4\),
\[
\frac{(1-H)(1+4s)}{4s}=\frac{(1-H)(3-4H)}{2-4H}\le \frac32,
\]
since the difference of the numerators after multiplying the positive denominator is \(H(1-4H)\ge0\). Thus every \(\alpha>3/2\) admits the choice. The constants may depend on \(\alpha,H,C,\eta\).

Finally, the true discrete observations differ from the increments of the continuous grid (multiplied by \(n\)) only in their deterministic means: the latter are \(n\int_{(i-1)/n}^{i/n}f\), with the same fGn covariance by self-similarity. For \(\alpha>3/2\), \(\sum_k |\omega_k\theta_k|\le C(\sum_k |k|^2(1+|k|)^{-2\alpha})^{1/2}<\infty\) uniformly; thus the ellipsoid has a uniform Lipschitz constant. The per-coordinate mean difference is \(O(n^{-1})\). This satisfies Schmidt-Hieber's Theorem 1(i) and Proposition A.1 (PDF p26): the required squared sum scaled by \(n^{1-2H}\vee1\) is \(O(n^{-2H})\). For an independent direct check, the fGn spectral density on \([-\pi,\pi]\) is proportional to \((1-\cos\lambda)\sum_{k\in\mathbb Z}|\lambda+2\pi k|^{-1-2H}\ge c_H|\lambda|^{1-2H}\). If \(P(\lambda)=\sum_{j=1}^n b_j e^{ij\lambda}\), its total \(L^2\) integral is \(2\pi\|b\|_2^2\), while its integral on \(|\lambda|<c/n\) is at most \(2c\|b\|_2^2\) by Cauchy–Schwarz. Choosing \(c<\pi\) gives covariance minimum eigenvalue at least \(c'_Hn^{2H-1}\). Hence the Gaussian mean KL is \(O(n^{-2H})\) as claimed. Increment and grid vectors are bijective since \(Z_n(0)=0\). Combining with (13) proves the theorem.

## 7. Scope and prior status

The source's Theorem 1 concludes equivalence from stringent interpolation conditions; its positive small-H result is absent, and its unrestricted source Sobolev ellipsoid is explicitly (17). Our proof uses source spectral RKHS (12)–(15), Riesz basis Lemma 3, standard Gaussian sufficient statistics and KL covariance comparison, and Borthagaray–Nochetto Thm1.1/4.1 as existing results. The novelty candidate is their combination to show approximate low-dimensional information sufficiency without requiring unconditional mean approximation at the noise scale. The source's later equivalence between its continuous model and the exact Gaussian sequence experiment (Theorem 6) is not new here.

Conventional direct source/author/title and small H asymptotic equivalence searches retrieved the 2014 source and adjacent papers on mixed Gaussian noise; no exact positive all-fixed-small-H proof was found in this pass. This does not establish priority. Live blakestone-x/math code search exact 1312.0416 returned no matches immediately before freeze, latest observed main 525b11cdcf6d609b28d3e425fb869a6b15befea3. No external claims or edits made. 
