# Two-wall constraints for stationary additive-weighted profiles

Use either [4311 lattice law](../4311-finite-height-boundary-barrier/theorem.md), with integer positions corresponding to physical positions times \(1/d\), \(d=\log 2\). Let \(L=\log_2 N\) and start the stationary relative \(N\)-particle chain with front at zero and offsets \(j_v\ge0\). Write \(W=\sum_v2^{-j_v}\), \(p_v=2^{-j_v}/W\), and \(\nu_N=\sum_v p_v\delta_{j_v/L}\). Use the previously proved high-probability bound \(\log_2W=O_P(\log L)\), and the leading speed law in physical units, \(v_N=-(\pi^2/2)L^{-2}(1+o(1))\) (the physical displacements are \(\pm d\)). Let \(S_b(x)\) be the survival probability for a standard Brownian motion from \(x\in[0,1]\) in the open interval \((0,1)\) through time \(b\); take the value zero at each endpoint.

**Theorem.** For every subsequential distributional limit \(\nu\) of \(\nu_N\), \(\nu\) is almost surely supported in \([0,1]\), and for every \(b>0\)
\[
 \mathbb E\left[-\log\int S_b(x)\,d\nu(x)\right]\le \frac{\pi^2 b}{2}.
\tag{1}
\]
Consequently, for \(0<\epsilon<1/2\), with \(\Phi\) the standard Gaussian CDF,
\[
 \mathbb E\,\nu([0,\epsilon]\cup[1-\epsilon,1])
 \le \frac{\pi^2}{4(1-\Phi(1))}\,\epsilon^2 .
\tag{2}
\]
In particular no endpoint atom is possible almost surely. Also
\[
 \mathbb E\log\left(\frac4\pi \int \sin(\pi x)\,d\nu(x)\right)\ge0.
\tag{3}
\]
Thus a deterministic uniform profile is impossible as a subsequential limit. These inequalities do not uniquely characterize \(\nu\).

## Trimming the lower wall without an unselected overflow bound

Fix \(b>0\), put \(t=\lfloor bL^2\rfloor\), and set lattice walls
\[
 h=\lceil\log_2 W+4\log_2 L+2\rceil,\qquad
 -a=-\lceil L+6\log_2 L\rceil .
\]
All original positions start at or below zero. In a full unselected forest from all initial particles, let \(G\) be the event that no particle reaches \(h\) by time \(t\). By the additive martingale, conditional on the initial cloud, \(p=\Pr(G^c)\le W2^{-h}\le L^{-4}\). Embed the selected genealogy as a subtree of this forest. Write \(R=\sum_{\text{selected }u\text{ at }t}2^{X_u}/W\) in the original coordinates; \(\mathbb E[R\mid\mathrm{cloud}]\le1\).

An ancestor in the selected genealogy that first touches the lower wall can contribute conditional expected final unselected descendant mass at most \(2^{-a}\), even after conditioning on its generation and selected status at that generation, by independent future reproduction and criticality. At time zero include each initial particle at or below the lower wall. There are at most \(N\) such first hits per generation in the selected genealogy, and every final selected child whose ancestral path ever hits or starts below that wall descends from one of them. Summing conditional expected descendant mass bounds this portion of \(\mathbb E[R\mid\mathrm{cloud}]\) by
\[
 \eta=(t+1)N2^{-a},
\]
where \(W\ge1\) was used. If \(G\) occurs, every other selected particle at time \(t\) has an ancestral path wholly inside both walls. Its additive mass is bounded by that in the unselected two-wall killed forest at time \(t\). The tilted walk for both families is simple symmetric, as their expected mass in each direction is \(1/2\). Hence
\[
 \mathbb E[R\mathbf 1_G\mid\mathrm{cloud}]
 \le S+\eta,\qquad
 S=\sum_vp_v\,\Pr_{h+j_v}(\tau_{\{0,m\}}>t),\quad m=a+h ,
\]
where the survival summand is defined as zero when \(h+j_v\ge m\). The lower-wall argument uses the count of first hits in the selected genealogy, not an unselected bound on the number of lower hits.

## Logarithmic Jensen constraint

Conditional Jensen on \(G\) and \(G^c\), using \(\mathbb E[R\mathbf 1_{G^c}\mid\mathrm{cloud}]\le1\), gives
\[
 \mathbb E[\log R\mid\mathrm{cloud}]
 \le (1-p)\log((S+\eta)/(1-p))+p\log(1/p)
 \le \log(S+\eta)+O_b(L^{-4}\log L).
\]
Indeed \(0\le S\le1\), \(\eta=\Theta_b(L^{-4})\), and \(p\le L^{-4}\); use the zero convention at \(p=0\). The log ratio is integrable, as all families are nonempty and steps bounded. In the selected relative chain let \(W'\) be the total recentered additive mass at time \(t\), and \(F_t\) the integer front. Then \(\log R=dF_t+\log W'-\log W\). By stationarity \(\mathbb E\log R=v_Nt\to-\pi^2 b/2\), giving
\[
 \limsup\mathbb E\!\left[-\log\frac{S+\eta}{1+\eta}\right]\le\frac{\pi^2 b}{2}.
\tag{4}
\]

## Uniform killed-walk limit

For a length \(m\) lattice interval, at distance \(r\in\{1,\ldots,m-1\}\), the killed walk transition matrix has eigenvalues \(\cos(k\pi/m)\) and normalized eigenvectors \(\sqrt{2/m}\sin(k\pi r/m)\), \(1\le k<m\). The orthogonality and eigen-equation follow by the sine addition identities and the finite Fourier sum. Its survival sum is
\[
 \frac2m\sum_{k=1}^{m-1}\cos(k\pi/m)^t\sin(k\pi r/m)
       \sum_{s=1}^{m-1}\sin(k\pi s/m).
\]
The inner sine sum is zero for even \(k\) and \(\cot(k\pi/(2m))\) for odd \(k\) by a finite geometric sum. For \(k\le m/2\), the resulting coefficient is \(O(1/k)\) and \(|\cos(k\pi/m)|^t\le e^{-ct k^2/m^2}\). For \(k>m/2\) use \(\ell=m-k\): the coefficient is \(O(\ell/m^2)\) and \(|\cos(k\pi/m)|^t\le e^{-ct\ell^2/m^2}\), so this part tends uniformly to zero if \(t/m^2\) stays in a compact subset of \((0,\infty)\). For each fixed odd \(k\), as \(t/m^2\to b\), the coefficient tends to \(4/(k\pi)\) and the eigenvalue power tends to \(e^{-k^2\pi^2 b/2}\). It follows uniformly in \(r/m\) that survival tends to
\[
 S_b(x)=\sum_{k\ {\rm odd}\ge1}\frac{4}{k\pi}e^{-k^2\pi^2 b/2}\sin(k\pi x).
\]
This is the Dirichlet heat semigroup with initial value \(1\) on \((0,1)\), i.e. Brownian survival, by the sine eigenbasis or the absorbing heat equation. The series is continuous on \([0,1]\) and zero at its endpoints.

By the upper mass estimate \(h/L\to0\) in probability, so \(m/L\to1\) and \(t/m^2\to b\). The continuous zero extension of \(S_b\), uniform survival convergence, and the negligible shift \(h/L\) show \(S-\int S_b(x)\,d\nu_N(x)\to0\) in probability. The same claim uniformly over unbounded \(x=j_v/L\) follows because both functions are zero beyond a fixed compact interval whenever \(m/L\) is bounded and \(h/L\to0\). The profiles themselves are tight and all limits have support in \([0,1]\): for \(M>1\), \(\nu_N((M,\infty))\le (N/W)2^{-ML}\le N^{1-M}\). Along a convergent subsequence, \(S\) thus converges in distribution to \(\int S_b\,d\nu\). Apply Portmanteau to the nonnegative lower semicontinuous \(-\log x\) on \([0,1]\), with \(-\log0=+\infty\), in (4). This proves (1).

## Endpoint and sine constraints, and a nonuniqueness check

A single Brownian wall at distance \(\le\epsilon\) gives survival at most \(2\Phi(\epsilon/\sqrt b)-1\) by reflection. On the endpoint set from (2) the two-wall survival is no larger. Thus \(1-\int S_b\,d\nu \ge 2(1-\Phi(\epsilon/\sqrt b))\,\nu([0,\epsilon]\cup[1-\epsilon,1])\). Bound the left side by \(-\log\int S_b\,d\nu\), take expectation in (1), and choose \(b=\epsilon^2\) to obtain (2).

As \(b\to\infty\), \(e^{\pi^2 b/2} S_b(x)\to(4/\pi)\sin\pi x\) uniformly by the same sine series, with a uniform finite upper bound for \(b\ge1\). The expectation of the logarithm of its integral is nonnegative by (1); apply Fatou to the logarithm negated plus a uniform additive constant to obtain (3). The uniform density has \((4/\pi)\int_0^1\sin\pi x\,dx=8/\pi^2<1\), so it fails (3). In contrast, the point mass at \(1/2\) obeys (1): the killed Brownian semigroup applied to \(\sin\pi x\le1\) at \(1/2\) gives \(e^{-\pi^2 b/2}\le S_b(1/2)\). The normalized sine density \((\pi/2)\sin\pi x\) attains equality in (1) by self-adjointness and the principal eigenfunction. These examples merely show that the necessary inequalities do not identify the actual stationary law.

**Scope.** No stationary profile uniqueness, no renewal identity, and no fine speed correction. The two-wall inequalities alone do not show which admissible profile occurs. The [pathwise theorem](theorem.md) uses an additional concentration argument to prove the actual profile. No external peer review.