# Rough-phase Fourier order spectra: rigorous sublinear-rank exponent for the actual sampled signal

**Post-audit status (December 26, 2026):** The mathematical proof passed two independent cold checks, [rough-grid-independent-audit.md](rough-grid-independent-audit.md) and [rough-grid-geometry-audit.md](rough-grid-geometry-audit.md). Frozen pre-status manuscript SHA-256 fe62e2f09454627c005996a03b559519074a2299f060206c06e435617890430a; candidate wording below describes its pre-audit state. The completed internal mathematical checks and the prior literature limitations are documented; no external peer review or absolute priority claim. See [priority review](priority-screen.md).

N. R. Moloney, K. Ozogány and Z. Rácz, *Order statistics of 1/f^α signals*, Phys. Rev. E84 (2011)061101, DOI10.1103/PhysRevE.84.061101, arXiv:1109.5360v1, Eqs. (1)–(2), numerical and phenomenological discussion, predict rank-spectrum power \((\alpha-1)/2\) for 1<α<5, and a smooth power two for α>5. Previous companion proves the exact smooth-phase expectation/gap constants; the companion on Burkhardt et al. arXiv:0707.2753 proves the logarithmic near-extreme density exponent. Here we directly prove two-sided bounds for the actual sampled finite Fourier model's **mean order spectrum** in the rough phase, without assuming the scaling form or inferring order statistics merely from the ensemble mean continuum occupation. This establishes the spectrum exponent in logarithmic mesh-to-rank scale, not the individual rough-phase adjacent gap asymptotic. The marginal α=5 is included with explicit log-factor envelope, not exact log correction. Priority provisional, classical Gaussian Cameron–Martin and chaining credited, source's heuristic power laws are prior. Candidate pending independent audit.

## 1. Theorem

Let N be even. On the period-one circle sample at j/N, \(j=0,\ldots,N-1\), the Gaussian Fourier polynomial with ordinary nonzero frequencies \(1\le l<N/2\) having independent standard normal sine and cosine coefficients times \(l^{-\alpha/2}\). The real Nyquist term, if included, has variance a bounded fixed multiple of \((N/2)^{-\alpha}\). The constant mode is irrelevant. This is the precise source convention up to fixed normalization, and may always be interpolated stationarily by adding an independent identical sine Nyquist coefficient, which vanishes at all sampled grid points. Write \(X_{N,(1)}\ge\cdots\ge X_{N,(N)}\) for the samples in descending order, and \(V_{N,k}=X_{N,(1)}-X_{N,(k)}\ge0\). Fix 1<α≤5, \(H=(\alpha-1)/2\), and b=1/2 except at α=3,5 where b=1.

For every deterministic rank sequence \(2\le k<N\) with k/N→0, there are constants \(c,C>0\), depending only on fixed model parameters α and Fourier normalization, such that eventually

\(c\, (k/N)^H[\log(N/k)]^{-1/2}\le\mathbb E V_{N,k}
\le C\, (k/N)^H[\log(N/k)]^b.\)                          (1)

The lower bound holds in the stronger form \(P(V_{N,k}\ge c (k/N)^H[\log(N/k)]^{-1/2})\ge1/2\) for sufficiently small k/N (adjust c). The upper bound holds in every fixed L^p norm, p≥1, with C_p in place of C.

Consequently for all such rank sequences,

\(\frac{\log \mathbb E V_{N,k}}{\log(k/N)}\longrightarrow H.\)             (2)

This includes fixed k≥2, arbitrary slowly growing k, and arbitrary sublinear mesoscopic k. At period T with the source's action normalization, multiply the bounds by its common height factor proportional to \(T^{(\alpha-1)/2}\); at fixed sampling interval T/N the raw spectrum bounds are thus proportional to \(k^H\) times the displayed reciprocal/log powers. In particular for polynomial mesoscopic ranks k≈N^θ, \(0<\theta<1\), this gives the exact raw rank exponent H as well; for ranks growing much slower it leaves the indicated log factors unresolved. These statements do not assert a pure-power constant or deduce the exact adjacent-gap exponent from differences of these bounds. For α>5 the preceding smooth theorem gives the actual exact all-sublinear-rank mean gap and spectrum constants.

## 2. Uniform truncated modulus and the upper bound

Use the stationary trigonometric interpolation described above, which does not change either sample vector or its order statistics. If 1<α≤3 let l=0 and H_0=H; if 3<α≤5 let l=1 and H_0=H−1. Its lth derivative \(Y_N=X_N^{(l)}\) is a centered Gaussian polynomial. The Fourier variance bound uniformly in N (including the bounded variance Nyquist coefficient) gives for |s|≤1/2,

\(\mathbb E|Y_N(t+s)-Y_N(t)|^2\le C\sum_{j\ge1} j^{-1-2H_0}\min(1,j^2s^2)
\le C' |s|^{2H_0}(\log(e/|s|))^{2b-1},\)

where the log factor is absent when b=1/2. The sum estimate splits at j≈1/|s|.

The dyadic neighboring-increment union bound and chaining of the earlier companion applies with uniform constants. Explicitly, for mesh 2^{-r} define the maximum of the 2^r adjacent increments normalized by \(2^{-rH_0}(r+1)^b\). For each scale and each N its probability of exceeding u is ≤\(2^{r+1} \exp[-c u^2(r+1)]\) by the variance bound. Summing this over r≥1 shows the supremum over r has Gaussian tail for all sufficiently large u, with constants uniform in N. By refining dyadic approximants to any pair of points as in standard chaining, continuity gives a random K_N with uniformly bounded every fixed moment such that

\(|Y_N(t+s)-Y_N(t)|\le K_N |s|^{H_0}(\log(e/|s|))^b\)

for all t and circular |s|≤1/2. If l=0, apply this near a continuous maximizer. If l=1, the derivative vanishes at every continuous maximizer, so integrate the derivative modulus. In both cases

\(0\le \max_t X_N(t)-X_N(t_N^*+s)\le C K_N |s|^H(\log(e/|s|))^b\)

at all sufficiently small s with uniform deterministic cutoff (and a fixed constant). Among the N equally spaced grid points, there are at least k within distance k/N of any chosen continuous maximizer. Thus the kth largest sampled value is within \(C' K_N (k/N)^H[\log(N/k)]^b\) of the continuous maximum, for sufficiently small k/N (the function \(s^H(\log(e/s))^b\) is eventually increasing). The largest sampled height does not exceed that maximum, so this bounds \(V_{N,k}\) and yields the upper claim in every fixed L^p.

## 3. Translation-invariant discrete near-top count and Gaussian change of measure

For ε>0 put \(C_N(\varepsilon)=\#\{j:\ X_{N,(1)}-X_N(j/N)\le\varepsilon\}\). Always \(C_N≥1\). The stationary discrete Gaussian vector has no ties almost surely, since the difference between distinct sampled points has strictly positive Gaussian variance (the first independent sine/cosine pair alone suffices). Its maximizing index is therefore uniform on the N grid sites. Stationarity gives exact identity

\(\mathbb E C_N(\varepsilon)=N \mathbb P(R_N\le\varepsilon),\quad R_N=X_{N,(1)}-X_N(0).\)             (3)

And the event \(V_{N,k}\le\varepsilon\) is exactly \(C_N(\varepsilon)\ge k\).

We use finite Fourier Cameron–Martin shifts supported only in the ordinary frequencies below Nyquist, so no assumption on a nonzero variance for the special Nyquist coefficient is needed. A deterministic shift h of its Gaussian coefficient vector, with norm squared \(\|h\|_{\rm CM}^2\) equal to the sum of its squared deterministic cosine and sine coefficients weighted by \(l^\alpha\), has shifted likelihood a Gaussian exponential. Thus for any event E of the sampled vector and q>1,

\(\mathbb P(X_N+h\in E)\le \mathbb P(X_N\in E)^{1-1/q}
  \exp[(q-1)\|h\|_{\rm CM}^2/2].\)                         (4)

This is Hölder applied to the explicit finite-dimensional Gaussian likelihood ratio, identical to the previous continuum bump argument.

## 4. Unbounded/moderately large ranks: smooth localized bump below Nyquist

Choose a small deterministic constant γ>0 to be fixed below. For a rank k above a suitably large fixed constant K, put \(\delta=\gamma k/N\). Eventually δ<1/4 under k/N→0. Choose a nonnegative smooth bump b_0 on R supported in (−1,1) with b_0(0)=1, and periodize \(B_\delta(t)=b_0(t/\delta)\) on the circle. Let \(P_{<N/2}B_\delta\) be its Fourier partial sum retaining ordinary positive and negative frequencies <N/2, minus the mean (mean does not affect contrasts).

For any fixed s>1, smoothness gives Fourier coefficient bound \(C_s\delta(1+l\delta)^{-s}\). The truncated approximation error, except for the removed constant, is bounded uniformly by

\(C_s\delta\sum_{l\ge N/2}(1+l\delta)^{-s}
 \le C'_s(1+N\delta)^{1-s}.\)

Since Nδ=γ k, taking K sufficiently large after fixing γ ensures this error is at most 1/4 whenever k≥K. Therefore at zero versus any point outside the arc |t|<δ, the truncated bump difference is ≥1/2; the subtracted mean cancels. Let \(h(t)=4\varepsilon P_{<N/2}B_\delta(t)\). On the event \(R_N\le\varepsilon\), the shifted maximum over the grid must lie in that arc, because shifted height at zero is ≥ε larger than at every outside grid point. The Cameron–Martin norm obeys exactly as before (discarding Fourier terms only improves the bound)

\(\|h\|_{\rm CM}^2\le C\varepsilon^2\delta^{1-\alpha}=C\varepsilon^2\delta^{-2H}.\)

The target arc contains \(m_\delta\) sampled indices with \(1\le m_\delta\le2N\delta+1\le3\gamma k\) once K≥1/γ, and also \(m_\delta\ge\gamma k\) for sufficiently large K. Since the unshifted maximizing index is uniform,

\(\mathbb P(R_N\le\varepsilon)\le (m_\delta/N)^{1-1/q} \exp[C q\varepsilon^2\delta^{-2H}]\)

by (4). Put L=log(N/k)→∞ and \(\varepsilon=c_0(k/N)^H L^{-1/2}\), q=L (q>1 eventually). Then \(q\varepsilon^2\delta^{-2H}=c_0^2\gamma^{-2H}\); and \((m_\delta/N)^{-1/q}\le e^2\) for all sufficiently large L (using m_\delta≥γk). Equation (3) gives

\(\mathbb E C_N(\varepsilon)\le3\gamma k e^2 \exp(C c_0^2\gamma^{-2H}).\)

First choose γ so small that \(3\gamma e^2\cdot 2 \le1/2\), then c_0 so small that the exponential factor is at most2, then K large enough for all bump approximation/grid conditions. Hence E C_N≤k/2 and Markov inequality gives \(P(V_{N,k}≤\varepsilon)\le1/2\). This proves the uniform lower bound for all k≥K with k/N sufficiently small.

## 5. All bounded ranks: a single-grid-site cardinal bump

The same strategy can isolate a single vertex without needing Nδ large. Let N=2m and

\(B_N(t)=\frac1N\sum_{l=-m+1}^{m-1}e^{2\pi i l t}-\frac1N.\)

This is real and uses only ordinary nonconstant frequencies. On the grid the full N-term Fourier sum before omitting the Nyquist is the cardinal delta at zero. Consequently \(B_N(0)-B_N(j/N)\ge (N-2)/N\ge1/2\) for every j≠0 and N≥4. A shift h(t)=4ε B_N(t) therefore ensures that if \(R_N≤\varepsilon\), the new sampled maximizer is zero. Its ordinary real cosine coefficients have magnitude O(ε/N), giving

\(\|h\|_{\rm CM}^2\le C \varepsilon^2 N^{-2}\sum_{l<N/2} l^\alpha
\le C'\varepsilon^2 N^{\alpha-1}=C'\varepsilon^2 N^{2H}.\)

The target maximizing-index probability of the original vector is 1/N. Put \(L_0=\log N\), \(\varepsilon=c_1 N^{-H}L_0^{-1/2}\) and \(q=a_0 L_0\) with a fixed sufficiently large a_0>0. Equations (3)–(4) give

\(\mathbb E C_N(\varepsilon)\le e^{1/a_0}\exp(C a_0 c_1^2).\)

Choose first a_0 large then c_1 small so that this is at most 3/2. Since \(C_N\ge1\), \(P(C_N\ge2)\le E C_N-1\le1/2\). Thus for every k≥2, \(P(V_{N,k}\le\varepsilon)\le1/2\). In particular for all 2≤k<K this yields the desired lower scale uniformly, since k stays bounded and \(N^{-H}(\log N)^{-1/2}\) is comparable up to fixed K-dependent factors with \((k/N)^H[\log(N/k)]^{-1/2}\). Together with §4 this proves (1) and the asserted probability lower bound throughout all k/N→0, even sequences alternating bounded and growing ranks.

## 6. What this establishes

Taking logarithms of (1) and dividing by the negative \(\log(k/N)\) proves (2), because the logarithm of its magnitude diverges much slower than the magnitude itself. This is a direct finite-grid proof, not an assumption of the relation between ensemble near-extreme density and expected order spectrum. It also gives the probabilistic lower and moment upper envelopes, potentially useful for quantitative finite-size comparisons.

For 1<α<5 the source's spectrum exponent \(\beta=(\alpha-1)/2\) is therefore rigorous in this logarithmic scaling sense; at α=5 the exponent equals two, with possible logarithmic corrections explicitly left unresolved. Individual adjacent gaps in the rough phase can fluctuate more sharply than the accumulated order spectrum, so Eq. (1) of their paper is not claimed proved here for α≤5 by subtracting the bounds. The exact all-sublinear-rank adjacent-gap theorem in the preceding companion only covers smooth α>5. The weak phase α<1 is a different extreme-value scaling and not addressed in this companion.