# Exact volume exponent of likelihood-level multinomial confidence regions in the sparse-dimensional limit

**Internally independently audited theorem; external priority remains provisional.**

## 1. Source, definition and statements

Chafaï–Concordet, *Confidence regions for the multinomial parameter with small sample size*, JASA **104** (2009), 1071–1079, DOI https://doi.org/10.1198/jasa.2009.tm08152, final accepted preprint arXiv:0805.1971v2 https://arxiv.org/abs/0805.1971 and https://arxiv.org/pdf/0805.1971. The abstract and §4 (preprint p13) explicitly identify the behavior as dimensional ratio d/n tends to infinity as open. We answer the normalized simplex-volume aspect for **every observed histogram**, with both diverging and fixed sample sizes; no claim to characterize all shape or projection properties of these regions. In particular the theorem does not require the true population to be diffuse.

The region is the source's Eq. (3), also §2.1, not an asymptotic chi-square or likelihood-ratio replacement. For a histogram x of n observations in d categories, let
\[
 \mu_p(x)=n!\prod_{i=1}^d p_i^{x_i}/x_i!,\quad
 u(p,\alpha)=\sup\{u:\sum_{y:\mu_p(y)\ge u}\mu_p(y)\ge 1-\alpha\},
 \qquad R_\alpha(x)=\{p:\mu_p(x)\ge u(p,\alpha)\},
\]
where \(0<\alpha<1\) is fixed and \(p\) ranges over the probability simplex \(\Delta_{d-1}\). The supremum is attained for this finite sample space. Define relative volume
\[
 V_{n,d}(x)=\operatorname{Vol}_{d-1}(R_\alpha(x))/\operatorname{Vol}_{d-1}(\Delta_{d-1}).
\]
Volumes use the affine-hyperplane measure (normalization cancels). The boundaries of the simplex have volume zero; all parameters sampled below have strictly positive coordinates. The source's nonrandomized tie rule is used.

Malloy–Tripathy–Nowak, *Optimal Confidence Regions for the Multinomial Parameter*, arXiv:2002.01044 (2020), https://arxiv.org/abs/2002.01044, and ISIT 2021, already establish finite-size minimum-average-volume optimality. This optimality is prior, not claimed here. Related geometric computation arXiv:2202.08180 and exact intersection arXiv:2601.18145 address algorithms, not the present all-histogram sparse asymptotic as far as the abstracts and direct searches establish. Direct current arXiv source is v2; broad title/author/sparse-volume search, exact live repo query, and public MathDB/Hexagon searches found no direct matching exponent theorem. This is a provisional priority screen and not a first-discovery claim.

Write \(\gamma\) for Euler's constant and \(a=1-\gamma\). Define compactified multiplicity space \(\mathcal K=\{1,2,\dots,\infty\}\) with finite points isolated and k→∞ at infinity. For each nonzero histogram define a probability measure
\[
 \nu_x(k)=\frac{k}{n}\#\{i:x_i=k\},\qquad k\in\mathbb N.
\]
It describes the multiplicity of the label of a uniformly selected observation. For t>0 set
\[
 \ell_k(t)=\frac{\log\Gamma(1+tk)-t\log\Gamma(1+k)}{k},
 \qquad \ell_\infty(t)=t\log t,\quad
 L_\nu(t)=\int\ell_k(t)\,d\nu(k).
\]
Set \(\ell_k(0)=0\) including \(k=\infty\). Let
\[
 I_\nu=\sup_{t\ge0}\{ta-L_\nu(t)\}.
\]
The maximum is at a unique positive t and is finite.

**Theorem 1 (all histograms; uniform exponent).** As \(n\to\infty\), \(d/n\to\infty\),
\[
 \sup_{x:\sum x_i=n}\left|n^{-1}\log V_{n,d}(x)+I_{\nu_x}\right|\longrightarrow0.
\]
Equivalently, if \(\nu_x\Rightarrow\nu\) along any sequence, then \(n^{-1}\log V_{n,d}(x)\to-I_\nu\). This includes histograms composed entirely of distinct labels, finitely many very frequent labels, any mixture of finite multiplicities and multiplicities tending to infinity, and arbitrary oscillation of the frequency profile by the uniform formula.

**Theorem 2 (sharp range).**
\[
 1-\gamma\le I_\nu\le e^{-\gamma}.
\]
The left equality occurs exactly for \(\nu=\delta_1\), the right equality exactly for \(\nu=\delta_\infty\). Thus confidence-volume exponent is \(1-\gamma\) for singleton-dominated histograms and \(e^{-\gamma}\) for histograms whose typical observation has diverging multiplicity.

In particular, if \(X\sim\operatorname{Mult}(n,p_{n,d})\) with \(n\sum p_i^2\to0\), including the uniform true population for all \(d/n\to\infty\), then both
\[
 n^{-1}\log V_{n,d}(X)\ \xrightarrow{\Pr}\ -(1-\gamma),\qquad
 n^{-1}\log\mathbf E V_{n,d}(X)\ \longrightarrow\ -(1-\gamma).
\]
The same expected-volume exponent holds for X chosen uniformly from the set of all weak compositions of n into d parts (the ordinary arithmetic average over possible data, as in the minimum-average-volume criterion).

**Theorem 3 (bounded sample size).** If n is fixed, d→∞ and the positive counts are the fixed partition \(x_1,\dots,x_m\) of n (locations irrelevant by symmetry), then
\[
 V_{n,d}(x)\longrightarrow
 \Pr\!\left\{\sum_{j=1}^m x_j\log E_j-\sum_{j=1}^m\log(x_j!)\ge q_{n,\alpha}\right\},
\]
where \(E_j\) are independent Exp(1) and \(q_{n,\alpha}\) is the lower α-quantile of the sum of n independent \(\log G_j\) with \(G_j\sim\Gamma(2,1)\). This limit is strictly between zero and one. For bounded n that oscillates, apply the statement on its finitely many fixed n and partition subsequences. Together Theorems 1 and 3 cover all \(d/n\to\infty\) regimes for normalized volume.

## 2. Independent exponential parametrization and actual score quantile

Take independent Exp(1) variables \(E_1,\ldots,E_d\), \(H=\sum E_i\), \(P_i=E_i/H\). Then P is uniform on the simplex, hence \(V=\Pr(P\in R_\alpha(x))\). For any histogram y let
\[
 S_y(E)=\sum_i (y_i\log E_i-\log y_i!).
\]
Conditional on E let \(Y\sim\operatorname{Mult}(n,P)\). The likelihood ordering is exactly the score ordering, since \(\log\mu_P(y)=\log(n!)-n\log H+S_y(E)\). Define the threshold
\[
 Q_{n,\alpha}(E)=\max\{s\in\{S_y(E):\sum y_i=n\}:\Pr_E(S_Y(E)\ge s)\ge1-\alpha\},
\]
where \(\Pr_E\) denotes conditional probability given E. Then exactly
\[
 P\in R_\alpha(x)\quad\Longleftrightarrow\quad S_x(E)\ge Q_{n,\alpha}(E).
\]
No posterior interpretation is used for P; it is only Lebesgue-volume sampling. We will use this elementary implication: if conditional mass above b is at least \(1-\alpha\) then \(Q\ge b\), while if conditional mass at or above b is strictly smaller than \(1-\alpha\) then \(Q<b\). It is also enough for inclusion that the mass strictly above the observed score is less than \(1-\alpha\). All assertions hold even with ties. Under the continuous parameter distribution, distinct histogram likelihoods tie with probability zero, but this fact is not needed.

## 3. A lower quantile bound outside exponentially small environment probability

For every fixed \(\varepsilon>0\), as n→∞, d/n→∞, there are constants \(c,C>0\) such that
\[
 \Pr(Q_{n,\alpha}(E)<n(a-\varepsilon))\le C e^{-cd}.
\tag{1}
\]
This is stronger than mere high-probability concentration; it is necessary to compare with exponentially small region volumes.

Fix a large L>1, and split labels into \(A=\{i:E_i\le L\}\), \(A^c\). Conditional on E use iid draws I_r with law P and let Y be their counts. The actual score has the lower bound
\[
 S_Y(E)\ge \sum_{r=1}^n \log E_{I_r}\mathbf1_{\{E_{I_r}\le L\}}
 -\sum_{i\in A}\log(Y_i!)
 -\sum_{i\in A^c}Y_i\log_+(Y_i/E_i)
\tag{2}
\]
with zero-count terms defined to be zero. For high E this follows from \(\log k!\le k\log k\), giving \(k\log E-\log k!\ge-k\log_+(k/E)\). 

On \(H/d\) within a sufficiently small fixed interval about 1, the conditional mean per draw in the first sum is
\[
 m_L(E)=H^{-1}\sum_i E_i\log E_i\,\mathbf1_{\{E_i\le L\}}.
\]
The summands in the numerator are bounded on (0,L]. Their expectation tends to \(\mathbf E(E_1\log E_1)=\Gamma'(2)=1-\gamma=a\) as L→∞. Thus choose L sufficiently large, and the interval for H/d sufficiently narrow, so that except on probability at most \(Ce^{-cd}\) the conditional mean is ≥\(a-\varepsilon/4\). This uses ordinary exponential Chernoff bounds for H and bounded-variable concentration for the numerator; constants depend on fixed L, ε. The conditional second moment per draw is at most
\[
 H^{-1}d\sup_{0<u\le L}u\log^2u,
\]
bounded uniformly on the same good environment. Conditional Chebyshev then gives the first sum ≥\(n(a-\varepsilon/2)\) with conditional probability tending to one uniformly in that environment.

For the middle penalty in (2), use \(\log(k!)\le k(k-1)/2\). The conditional expectation is at most
\[
 \frac{n(n-1)}{2}\sum_{i\in A}P_i^2\le\frac{n^2 L}{2H}.
\]
For the last penalty use \(\log_+(u)\le u\) for u>0, and the binomial second moments:
\[
 \sum_{i:E_i>L}\mathbf E_E[Y_i^2/E_i]
 \le \frac{n}{H}\#\{i:E_i>L\}+
 \frac{n(n-1)}{H^2}\sum_{i:E_i>L}E_i
 \le\frac n L+\frac{n^2}{H}.
\]
These inequalities hold for every E, including unbounded individual E_i. On the good environment H is proportional to d. Choose L large enough relative to α and ε that the conditional Markov probability of the two penalties jointly exceeding \(n\varepsilon/2\) is <α/2 for large n (the \(n/d\) terms vanish). Conditional Chebyshev error is also <α/2 for large n. Enlarging L preserves the desired mean approximation; all choices are fixed before n tends to infinity. Hence the conditional score mass ≥\(n(a-\varepsilon)\) is at least \(1-\alpha\) on the good environment, proving (1).

## 4. Exponential tilt and a matching upper quantile bound under the tilt

For t>0 define the tilted measure on E by
\[
 \frac{d\mathbf P_{x,t}}{d\mathbf P}
   =\exp\{tS_x(E)-nL_{\nu_x}(t)\}.
\]
The normalization is exact because independent exponential moments satisfy
\[
 \mathbf E e^{t S_x}=\prod_i \frac{\Gamma(1+t x_i)}{(x_i!)^t}
                     =e^{n L_{\nu_x}(t)}.
\tag{3}
\]
Under the tilt the E_i remain independent, with distributions \(\Gamma(1+t x_i,1)\). Conditional generation of Y remains unchanged. No tilt assumption about the true parameter is involved.

For fixed t>0 and arbitrary histograms, as n→∞ and d/n→∞,
\[
 \mathbf P_{x,t}\{Q_{n,\alpha}(E)>n(a+\varepsilon)\}\to0
\tag{4}
\]
uniformly in x. To prove this, let \(B=\{i:x_i>0\}\) be the selected labels, with \(|B|\le n\). The total selected mass \(H_B=\sum_{i\in B}E_i\) has expectation \(|B|+tn\le(1+t)n\), hence is \(O_{\mathbf P_{x,t}}(n)\) uniformly. The unselected E_i are iid ordinary exponentials, and there are at least d−n of them, so \(H/d\to1\) in probability uniformly. In the joint measure of E and conditional Y, the total count \(Y_B=\sum_{i\in B}Y_i\) satisfies \(Y_B/n\to0\) in probability. Indeed its conditional expected fraction is \(H_B/H=o_\Pr(1)\), bounded by 1.

The selected labels cannot give a large positive score even if a single multiplicity is of order n. The log-factorial inequality \(\log(k!)\ge k\log k-k\) for k≥1, followed by log-sum/Jensen with weights \(Y_i/Y_B\), gives
\[
 \sum_{i\in B}\{Y_i\log E_i-\log Y_i!\}
 \le Y_B[1+\log(H_B/Y_B)]
\tag{5}
\]
when \(Y_B>0\), and zero when \(Y_B=0\). Its positive part divided by n tends to zero: on \(H_B\le Cn\) the bound is \(s[1+\log(C/s)]\) for \(s=Y_B/n\to0\), and C can be chosen arbitrarily large to control the remaining probability by Markov. This cancels the potentially large \(E_i\log E_i\) bias of frequent observed labels without an entropy restriction on x.

For the unselected labels, discard their factorial penalty. Their contribution is bounded above by the iid-draw sum
\[
 \sum_{r=1}^n \log E_{I_r}\mathbf1_{\{I_r\notin B\}}.
\]
Conditional mean divided by n is \(H^{-1}\sum_{i\notin B}E_i\log E_i\to a\) in probability under the tilt, by ordinary LLN and \(H/d\to1\). Conditional second moment per draw is \(H^{-1}\sum_{i\notin B}E_i\log^2 E_i=O_\Pr(1)\) by the same reasoning. Conditional Chebyshev, first on bounded-second-moment environments and then allowing the bound to grow, proves concentration of this normalized sum at a. Both LLNs are uniform in x because the unselected sample size is deterministic given x and lies in [d−n,d]. Combining with (5),
\[
 \mathbf P_{x,t;Y}\{S_Y(E)\ge n(a+\varepsilon)\}\to0.
\]
Therefore the conditional upper-tail mass converges to zero in probability over E by Markov, proving (4) from the exact quantile rule. Only an upper quantile bound is asserted under the tilted measure; no unproved concentration of its large E log E numerator is used.

## 5. Log moment generating function and sharp exponent

For each fixed t>0, the functions \(\ell_k(t)\), \(\ell'_k(t)\) are continuous in k on \(\mathcal K\), by Stirling's formula and digamma asymptotics, with limits \(\ell_\infty(t)=t\log t\) and \(\ell'_\infty(t)=1+\log t\). These convergences are uniform in t on every compact subset of (0,∞). In fact
\[
 \ell'_k(t)=\psi(1+tk)-k^{-1}\log\Gamma(1+k),\quad
 \ell''_k(t)=k\psi_1(1+tk)>0,\qquad
 \ell''_k(t)\le 1/t.
\]
The last bound follows from the positive trigamma series and integral comparison \(\psi_1(1+z)=\sum_{j\ge1}(z+j)^{-2}<\int_0^\infty(z+v)^{-2}dv=1/z\). For k=∞ the second derivative equals 1/t. Consequently \(L_\nu\) is strictly convex on (0,∞).

There is a uniform positive lower bound on the optimizer t. For small t, use \(\psi(1+tk)\le\log(1+tk)\), \(\log(k!)/k\ge\log k-1\), to get \(\ell'_k(t)\le1+\log(t+1/k)\) for large k. Choose a large fixed K and small t to make the right side less than a for k≥K, including ∞; for finitely many smaller k, continuity at zero and \(\ell'_k(0)=-\gamma-k^{-1}\log(k!)<a\) give the same strict bound at a common small t. Conversely \(\psi(1+tk)\ge\log(tk)\) and \(\log(k!)/k\le\log k\) imply \(\ell'_k(t)\ge\log t\) for all k, and similarly for ∞, so the derivative exceeds a for fixed large t. These elementary digamma bounds follow, for example, by Jensen for \(\psi(z+1)=\mathbf E\log\Gamma(z+1,1)\le\log(z+1)\), and \(\psi(z+1)=\mathbf E[-\log(1/G)]\ge-\log\mathbf E(1/G)=\log z\). Thus a unique optimizer \(t_\nu\in(0,\infty)\) solves \(L'_\nu(t)=a\), in a common compact interval independent of ν. Continuity at zero is uniform in k from Stirling on tk≥1 and direct bounded estimates on tk≤1, or from convexity, the common lower bound \(t\log t\) in §6 for t≤1, and \(L_\nu(t)\le0\) by convexity between 0 and 1. In particular the optimizer is global; \(I_\nu\) and \(t_\nu\) vary continuously with ν by the uniform-on-compact convergence and strict convexity.

Suppose \(\nu_x\Rightarrow\nu\). By (1), (3), and Chernoff's inequality, for any t>0,
\[
 V_{n,d}(x)\le Ce^{-cd}
     +\Pr(S_x\ge n(a-\varepsilon))
 \le Ce^{-cd}+\exp\{n[L_{\nu_x}(t)-t(a-\varepsilon)]\}.
\]
The first summand is superexponentially small on scale n. Taking \(t=t_\nu\), then \(\varepsilon\downarrow0\), yields \(\limsup n^{-1}\log V\le-I_\nu\).

For the reverse inequality fix t>\(t_\nu\), hence \(b=L'_\nu(t)>a\). Under \(\mathbf P_{x,t}\) the normalized observed score has mean \(L'_{\nu_x}(t)\to b\) and variance \(n^{-1}L''_{\nu_x}(t)\le1/(nt)\), from (3) or independent gamma log moments. Thus it tends in probability to b. Choose \(\varepsilon>0\) with \(a+\varepsilon<b-\varepsilon\). By (4), with tilted probability tending to one,
\[
 Q_{n,\alpha}(E)\le n(a+\varepsilon),\qquad 
 n(b-\varepsilon)\le S_x(E)\le n(b+\varepsilon).
\]
On this event the observed parameter belongs to the exact confidence region. Undo the tilt:
\[
 V_{n,d}(x)\ge \exp\{n[L_{\nu_x}(t)-t(b+\varepsilon)]\}(1-o(1)).
\]
First let ε↓0, then t↓\(t_\nu\); continuity shows \(\liminf n^{-1}\log V\ge-I_\nu\). This proves the sequential formula. Since \(\mathcal K\) is compact metric, probability measures on it are sequentially compact. If the uniform claim in Theorem 1 failed, a sequence of adverse histograms would admit a subsubsequence with \(\nu_x\Rightarrow\nu\); the sequential formula and continuity of \(I_\nu\) then contradict the failure. The proof is uniform over all histograms, not merely those of a typical data law.

## 6. Extremal profiles and average volume

At t=1, every \(\ell_k(1)=0\), including ∞. Thus \(I_\nu\ge a\). Furthermore
\[
 \ell'_k(1)=H_k-\gamma-\frac{\log(k!)}{k}
\]
with \(H_k\) harmonic numbers in this line. This is strictly increasing in k, because its successive difference equals
\[
 \frac{1-\log(k+1)+k^{-1}\log(k!)}{k+1}>0.
\]
Indeed \(\log(k!)\ge\int_1^k\log u\,du=k\log k-k+1\), and \(\log(1+1/k)<1/k\). It starts at a and tends to 1, so \(L'_\nu(1)\ge a\), with equality exactly at \(\nu=\delta_1\). Hence \(t_\nu\le1\); the value at t=1 is the strict maximum only if \(\nu=\delta_1\). For all other ν the maximum exceeds a.

For 0<t<1, put \(J(z)=\log\Gamma(1+z)-z\log z+z\), continuously \(J(0)=0\). Since \(J''(z)=\psi_1(1+z)-1/z<0\), strict concavity gives \(J(tk)>tJ(k)\) for finite k. Therefore
\[
 \ell_k(t)=t\log t+\frac{J(tk)-tJ(k)}{k}>t\log t=\ell_\infty(t)
\]
for finite k. At t=1 equality holds. Maximizing \(ta-t\log t\) over \(0<t\le1\) gives t=\(e^{a-1}=e^{-\gamma}\) and value \(e^{-\gamma}\). Thus \(I_\nu\le e^{-\gamma}\), with equality only for \(\nu=\delta_\infty\): if any finite-multiplicity mass is present and \(t_\nu<1\), the above strict inequality gives strictness; if \(t_\nu=1\), the value is \(a<e^{-\gamma}\). This proves Theorem 2.

For a random data law with \(n\sum_i p_i^2\to0\), the expected fraction of observations whose count is at least 2 is bounded by \(n^{-1}\mathbf E\sum_i X_i(X_i-1)=(n-1)\sum_i p_i^2\to0\). Thus \(\nu_X\to\delta_1\) in probability and Theorem 1 gives the asserted convergence. Uniform upper region volume \(V\le\exp[-n(a-o(1))]\) follows either from Theorem 1 or directly by t=1 in (3). For expected volume the matching lower bound follows upon restricting to the high-probability sparse histogram event on which \(V\ge e^{-n(a+\varepsilon)}\). For the arithmetic average over all histograms, one can take the data-generating P itself uniform on the simplex: integration of multinomial likelihood gives equal probabilities \(n!(d-1)!/(n+d-1)!\) for all histograms (Dirichlet–multinomial identity). Its expected repeated-observation fraction is at most \((n-1)\mathbf E\sum P_i^2=2(n-1)/(d+1)=o(1)\), so the same lower and upper bounds apply. The claimed average-volume behavior is the relative-volume exponent, not a new finite-sample optimality theorem.

## 7. Fixed sample size

For fixed n, normalized weights E_i/H have empirical size-biased log-weight distribution
\[
 \frac{1}{H}\sum_{i=1}^d E_i\delta_{\log E_i}\ \Rightarrow\ \mathcal L(\log G),
 \qquad G\sim\Gamma(2,1),
\]
almost surely under an infinite iid sequence of E_i. This is the LLN for bounded test functions multiplied by E_i and for H/d; a countable convergence-determining family suffices. Conditional probability that any of the n draws coincide in index is at most \(\binom n2\sum P_i^2\to0\) almost surely by the LLN for E_i². Consequently the conditional actual score \(S_Y(E)\) converges weakly almost surely to the sum of n independent \(\log\Gamma(2,1)\) variables: without repetitions its factorial penalty is exactly zero, and its draw-score sum has the stated convolution limit. The limit has strictly positive continuous density everywhere on \(\mathbb R\), so its lower α-quantile is unique and the exact finite-support threshold \(Q_{n,\alpha}(E)\to q_{n,\alpha}\) almost surely by standard quantile convergence (use masses of the two fixed half-lines surrounding the quantile).

Relabel the fixed positive data counts to the first m indices, since the region and Lebesgue measure are permutation equivariant. The observed score now depends only on the first m independent exponentials, has a continuous distribution with full support, and in particular does not equal \(q_{n,\alpha}\) with positive probability. The exact region-indicator converges almost surely to the indicator of the event stated in Theorem 3. Bounded convergence proves the volume limit and strict positivity below one. This completes the proof.

## 8. Scope

The theorem describes exactly the relative $(d-1)$-dimensional volume of the source's level-set confidence regions in the whole regime d/n→∞, uniformly in the histogram for diverging n, and accounts individually for fixed sample sizes. Absolute volume is recovered by multiplying by simplex volume \(\sqrt d/(d-1)!\) under Euclidean affine measure. The coverage guarantee, finite-size optimum, and level-set definition are established earlier work. No claims are made about other confidence constructions, their projection intervals, asymmetric loss, shrinking confidence level α, all geometric shape, actual real-world inference applications, or regimes d/n bounded. Priority remains provisional pending a direct current specialist review. 
