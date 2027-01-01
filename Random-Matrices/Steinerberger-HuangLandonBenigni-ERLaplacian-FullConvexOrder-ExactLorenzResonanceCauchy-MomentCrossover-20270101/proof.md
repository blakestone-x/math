# Full eigenvector localization order for Erdős–Rényi Laplacians: exact Lorenz curves, a resonant Cauchy law and a moment crossover

## Abstract

A recently established marked-coordinate limit for ordered bulk eigenvectors of Erdős–Rényi graph Laplacians expresses their rescaled squared coordinates as a Gaussian square times a degree-dependent variance. We prove that this entire limiting distribution increases strictly in convex order as the fixed spectral quantile moves away from the middle. In particular every fixed fraction of the largest coordinates captures strictly more of the total norm farther from mid-spectrum, and the full empirical top-share curve converges. In the subsequent limit of quantiles tending to a spectral endpoint, the degree mark seen by sampling a vertex proportionally to its squared eigenvector coordinate has an exact Cauchy scaling about a narrow resonance. A vanishing fraction of degrees accounts for a fixed norm share. More sharply, we determine the complete crossover of the optimal top-coordinate share on this vanishing fraction scale, explicitly in terms of one Gaussian square and one independent Cauchy variable. The deterministic limiting coordinate moments undergo a precise transition at power one. All random-matrix claims here depend on the already established fixed-bulk marked-coordinate theorem, and all endpoint limits are sequential: first the matrix size tends to infinity at a fixed bulk quantile, then that quantile tends to an endpoint. No microscopic extremal-eigenvector or moving-rank theorem is asserted.

## 1. Notation and the imported fixed-quantile limit

Let \(G(n,p_n)\) be the simple undirected Erdős–Rényi graph, with combinatorial Laplacian \(L=D-A\), and assume \(np_n(1-p_n)\ge n^\delta\) eventually for some fixed \(\delta>0\). This includes every fixed \(0<p<1\). Write \(N=n-1\) and work on the orthogonal complement of the constant vector. Let \(e_k\) be a Euclidean-unit real eigenvector indexed by increasing eigenvalue there, with the same exchangeable basis convention at multiplicities as in [P]. For a deterministic rank sequence \(k/N\to\alpha\in(0,1)\), the earlier theorem [P, (3a)] establishes the convergence in probability of the empirical marked-coordinate measure
\[
 \nu_{n,\alpha}=\frac1n\sum_{j=1}^n\delta_{(d_j,w_j)},\qquad
 d_j=\frac{\deg(j)-Np_n}{\sqrt{Np_n(1-p_n)}},\quad w_j=n|e_k(j)|^2,                 \tag{1}
\]
weakly to the joint law of
\[
 (X,W_u),\qquad W_u=Z^2 V_u(X),\qquad
 V_u(x)=\frac1{(x-u)^2+v(u)^2},                               \tag{2}
\]
where \(X,Z\) are independent standard real Gaussians. The parameter \(u=u_\alpha\) is determined by the deterministic subordination equations
\[
 \mathbb E V_u(X)=1,\quad
 E=\Psi(u)=u-\int_{\mathbb R}\frac{x-u}{(x-u)^2+v(u)^2}\varphi(x)\,dx,\quad
 \alpha=\int_{-\infty}^{\Psi(u)}p(E)\,dE,\quad
 p(\Psi(u))=\frac{v(u)}{\pi}.                                  \tag{3}
\]
Here \(\varphi(x)=(2\pi)^{-1/2}e^{-x^2/2}\), \(v(u)>0\) is the unique solution of the first equation, and \(p\) is the density of the free additive convolution of the standard Gaussian and the variance-one semicircle distributions. The exact marked-coordinate theorem was proved in [P] from Huang–Landon and Benigni; it is imported wholesale here. The subordination parametrization is classical Biane and appears explicitly in [CLO, Lemma 3.12]. The parent [P, §5] also verified that \(v\) is even, \(\Psi\) is an odd strictly increasing smooth bijection, and hence \(u_\alpha\) increases with \(\alpha\), vanishes at \(1/2\), and satisfies \(u_{1-\alpha}=-u_\alpha\).

The deterministic weights obey \(\mathbb E W_u=1\), matching the exact finite equality \(n^{-1}\sum_jw_j=1\). For a nonnegative random variable \(W\) with mean one, define its top-share function
\[
 \mathcal H_W(q)=\inf_{t\ge0}\{qt+\mathbb E(W-t)_+\},\quad 0\le q\le1.              \tag{4}
\]
This is the mass held by the largest fraction \(q\) of the population, allowing a fractional atom at the cutoff if needed. We denote \(\mathcal H_{W_u}\) by \(\mathcal H_u\).

## 2. Strict full convex ordering

**Theorem 1.** For \(0\le u_1<u_2\), the laws of \(W_{u_i}\) satisfy
\[
 W_{u_1}<_{\rm cx} W_{u_2},\qquad
 \mathbb E(W_{u_1}-t)_+<\mathbb E(W_{u_2}-t)_+
                  \quad\text{for every }t>0.                  \tag{5}
\]
Here \(<_{\rm cx}\) denotes convex order of equal-mean variables with distinct laws. Moreover,
\[
 \mathcal H_{u_1}(q)<\mathcal H_{u_2}(q)
                  \quad\text{for every }0<q<1.                \tag{6}
\]
These statements are even in \(u\), hence describe strict outward spectral localization across the whole family of fixed bulk quantiles.

The proof also applies to the deterministic family (2) with \(X\) drawn from any everywhere-positive even log-concave probability density on \(\mathbb R\), retaining the normalization \(\mathbb E V_u=1\). For that generalization the variable \(u\) is simply the parameter of the deterministic family; we make no random-matrix universality assertion for such modified diagonal densities. The independent factor \(Z^2\) may for the non-strict convex-order statement be replaced by any independent nonnegative variable of mean one.

*Proof.* We first treat Gaussian \(X\), then give the log-concave modification. For fixed \(u\), put \(y=X-u\), \(V=(y^2+v^2)^{-1}\), \(K=\mathbb E V^2>0\), and \(J=\mathbb E(yV^2)\). The implicit equation \(\mathbb EV=1\) gives
\[
 vv'(u)=J/K,\qquad \frac{dV}{du}=2V^2(y-vv'(u)).                \tag{7}
\]
All derivatives under the integrals are legitimate on compact \(u\)-intervals because \(v\) is smooth and bounded below there, and the denominators and their derivatives are then uniformly bounded by integrable majorants. Denote by \(\mathbb E_2\) expectation under the probability measure with density proportional to \(V^2\) relative to the law of \(X\). For every smooth convex test function \(g\) on \([0,\infty)\), each \(V\) on a compact \(u\)-interval belongs to a common bounded interval, and
\[
 \frac{d}{du}\mathbb E g(V)
    =2K\,\operatorname{Cov}_2(g'(V),y).                         \tag{8}
\]
Condition on \(z=|y|>0\) under this tilted law. The tilt is a function of \(z\) alone, and the two signs of \(y\) therefore have the same relative probabilities as before tilting. Their conditional mean is
\[
 h_u(z)=\mathbb E_2(y\mid |y|=z)
   =-z\tanh(uz).                                               \tag{9}
\]
For \(u>0\) this is strictly decreasing for \(z>0\). The other function \(g'((z^2+v^2)^{-1})\) is nonincreasing in \(z\), since \(g'\) is nondecreasing. The covariance of two nonincreasing integrable real functions of a common real variable is nonnegative: it is half the expectation of the product of their differences at two independent copies. The tilted distribution of \(z\) has positive density on \((0,\infty)\). Thus the covariance is strictly positive for a strictly convex differentiable \(g\). Equation (8) proves monotone convex expectations.

For precision about stop-loss functions, fix \(a>0\), and take \(g(x)=(x-a)_+\). Differentiation in (8) still holds directly, since \(V\) has no atom at \(a\) (the equation \(V=a\) has at most two values of the continuous variable \(X\)) and the Lipschitz test permits dominated differentiation. In this case the function of \(z\) is the indicator of \(V>a\). Its covariance with (9) is strictly positive whenever \(0<a<v(u)^{-2}\), since then the indicator has a nontrivial threshold in \(z\) and both sides have positive probability. It is zero if \(a\ge v(u)^{-2}\). Thus the stop-loss function of \(V_{u_2}\) is at least that of \(V_{u_1}\) for every \(a\ge0\), and is strictly larger at least when \(0<a<\min_{u_1\le u\le u_2}v(u)^{-2}\) (the minimum is positive). Integrate the derivative over \(u\), which is positive for \(u>0\) in that common range; the possible initial value \(u=0\) does not affect strictness. Since these variables have mean one, this is precisely convex order, using its standard stop-loss characterization. That characterization follows, for example, by writing every continuous piecewise linear convex function on \([0,\infty)\) as an affine function plus a nonnegative linear combination of \((x-a)_+\), then approximating general convex functions from below by such supporting-line maxima; an affine lower bound allows monotone convergence of their nonnegative remainders.

Now set \(B=Z^2\). For every \(t>0\),
\[
 \mathbb E(BV_u-t)_+=
       \mathbb E_B[B\,\mathbb E_X(V_u-t/B)_+].                 \tag{10}
\]
The contribution at \(B=0\), if present, is zero. Since the stop-loss comparison for \(V\) is nonnegative at every threshold, the right side is nondecreasing in \(u\). For Gaussian \(B=Z^2\) it is strictly increasing, because \(B\) is positive with unbounded support, so \(t/B\) lies in the strictly increasing threshold range of the preceding paragraph with positive probability. This proves (5). The family \(W_u\) is positive almost surely, with a continuous atomless law having strictly positive probability in every positive open interval: conditional on \(X\), it is a positive multiple of a Gaussian square. For every \(0<q<1\), the infimum in (4) is achieved at the unique finite threshold \(t_u(q)>0\) with \(\Pr(W_u>t_u(q))=q\). This follows either by differentiating the convex function in (4), whose derivative is \(q-\Pr(W_u>t)\), or by monotonicity and continuity of this probability. Evaluate (5) at the minimizer for \(u_2\):
\[
 \mathcal H_{u_2}(q)=q t_{u_2}+\mathbb E(W_{u_2}-t_{u_2})_+
     >q t_{u_2}+\mathbb E(W_{u_1}-t_{u_2})_+
     \ge \mathcal H_{u_1}(q).
\]
Evenness is inherited from the reflected Gaussian law and \(v\). This proves (6).

For the log-concave version, write the density proportional to \(e^{-U(x)}\), with \(U\) finite even convex on \(\mathbb R\). It is continuous and positive everywhere, so the normalization of \(v\) has a unique smooth solution by the same implicit differentiation, and (7)–(8) remain exact (the density need not be differentiable, since it is held fixed while the kernel is differentiated). The conditional sign calculation now gives
\[
 h_u(z)=-z\tanh\big((U(u+z)-U(u-z))/2\big).                     \tag{11}
\]
For \(u,z\ge0\), the potential difference is nonnegative because \(U\) is even and nondecreasing on the positive half-line. It is nondecreasing in \(z\) for fixed \(u\ge0\): where derivatives exist its derivative is \(U'(u+z)+U'(u-z)\ge0\), using monotonicity and oddness of the derivative, and the locally Lipschitz convex \(U\) gives the general assertion by integration. In particular \(h_u\) is nonincreasing. For \(u>0\), its magnitude tends to infinity as \(z\to\infty\). Indeed an integrable positive even log-concave density has \(U(b)>U(a)\) for some \(0\le a<b\), or else it would be constant and nonintegrable. By convexity the slope of \(U\) beyond \(b\) is bounded below by \(c=(U(b)-U(a))/(b-a)>0\); hence \(U(z+u)-U(z-u)\ge2cu\) for \(z-u\ge b\), and \(h_u(z)\le -z\tanh(cu)\). Thus for any finite positive threshold \(z_0\), the covariance of \(1_{\{z<z_0\}}\) with \(h_u(z)\) is strictly positive under a law with everywhere-positive density, by choosing one argument below \(z_0\) and the other sufficiently large. This proves the same strict stop-loss condition and goes through (10) with \(Z^2\) as before. The non-strict statement with arbitrary independent nonnegative mean-one factor follows directly from (10), without needing unbounded support for that factor. \(\square\)

## 3. Uniform empirical top-share convergence and marked norm weighting

**Theorem 2.** Under the fixed-quantile hypotheses of (1), let \((w_{(1)},\ldots,w_{(n)})\) be the decreasing rearrangement of the squared-coordinate weights \(w_j\). Extend the empirical top-share function by linear interpolation:
\[
 \mathcal H_{n,\alpha}(q)=n^{-1}\sum_{j=1}^{\lfloor nq\rfloor}w_{(j)}
  +(q-\lfloor nq\rfloor/n)w_{(\lfloor nq\rfloor+1)},             \tag{12}
\]
with obvious convention at \(q=1\). Then
\[
 \sup_{0\le q\le1}|\mathcal H_{n,\alpha}(q)-\mathcal H_u(q)|
                         \xrightarrow{\mathbb P}0.              \tag{13}
\]
Also the empirical norm-weighted marked law
\[
 \nu^{\rm mass}_{n,\alpha}
    =\sum_{j=1}^n |e_k(j)|^2\,\delta_{(d_j,w_j)}
\]
converges weakly in probability to the law \(W_u\,d\mathcal L(X,W_u)\) obtained by weighting (2) by \(W_u\). This is itself a probability measure. For \(0<s<1\) the empirical fractional squared-coordinate moments \(n^{-1}\sum_j w_j^s\) converge in probability to \(\mathbb E W_u^s\), and the power-one equality is exact. We assert no finite-\(n\) convergence of powers \(s>1\) here.

*Proof.* Let \(\zeta_n=n^{-1}\sum_j\delta_{w_j}\), \(\zeta=\mathcal L(W_u)\). The imported empirical convergence yields weak convergence in probability. Their first moments are all exactly one. For every fixed \(K>0\), the bounded continuous truncation \(w\wedge K\) therefore gives
\[
 \int(w-K)_+\,d\zeta_n=1-\int(w\wedge K)\,d\zeta_n
                \xrightarrow{\mathbb P} \mathbb E(W_u-K)_+.
\]
The right side tends to zero as \(K\to\infty\). Truncate both laws by applying \(w\mapsto w\wedge K\); the truncated law converges in the Wasserstein distance \(W_1\) in probability, since the weak topology and \(W_1\) topology agree on the compact interval \([0,K]\). One direct justification is the finite uniformly dense family of real 1-Lipschitz functions vanishing at zero on that compact interval, by Arzelà–Ascoli; the finitely many integrals needed for any fixed error converge in probability. The coupling between each original and truncated law has cost precisely the corresponding excess expectation above \(K\). The triangle inequality then gives \(W_1(\zeta_n,\zeta)\to0\) in probability.

For any two integrable nonnegative laws \(\zeta,\zeta'\), the absolute difference of their integrals of the 1-Lipschitz function \((w-t)_+\) is bounded by \(W_1(\zeta,\zeta')\), uniformly in \(t\). Taking the infimum in (4) therefore gives a bound by the same \(W_1\), uniformly in \(q\). For the finite empirical law, the infimum in (4) is exactly (12): the convex piecewise linear function in \(t\) has slopes determined by the number of coordinates strictly exceeding \(t\), and minimizing at the next ordered weight yields the displayed fractional formula (equal values cause no issue). This proves (13).

For the norm-weighted marked convergence, take any bounded continuous test function \(h(d,w)\). The integral of \((w\wedge K)h(d,w)\) converges in probability by (1), and the omitted absolute tail is at most \(\|h\|_\infty\int(w-K)_+\,d\zeta_n\). The same deterministic limit tail vanishes. Thus the tested integrals of \(wh\) converge. This proves weak convergence in probability of the weighted probability measures (using a countable convergence-determining class if desired, as in [P]). Finally \(w^s\) for \(0<s<1\) can be truncated above a large \(K\) with error at most \(K^{s-1}\int w\,d\zeta_n=K^{s-1}\) and similarly for the limit. This proves the fractional-moment statement. \(\square\)

In particular, all fixed \(q\) top-share curves have the same strict monotonic direction, not merely the \(\ell^1\)-proxy shape; and the convergence is uniform over share fractions \(q\) for a single fixed-quantile eigenvector. This is not a uniform-over-eigenvectors limit or a largest single coordinate estimate.

## 4. Outer-quantile resonance asymptotics

We now restrict to Gaussian \(X\) and let \(u\to+\infty\). The opposite tail follows by symmetry. Write \(v=v(u)\), \(y=X-u\). We prove the following estimates explicitly because they set all scales used below:
\[
 v\sim\pi\varphi(u),\qquad
 \Psi(u)=u+u^{-1}+o(u^{-1}),\qquad
 \Psi'(u)\to1.                                                  \tag{14}
\]
The leading equivalent for \(v\) is already an immediate consequence of the stronger actual equation (3.15) in the proof of [CLO, Lemma 3.13], and the expansion of the Stieltjes transform in their Lemmas 3.18–3.19 also gives the respective parameter expansions from (3). We give direct real-variable proofs to identify the normalization and for the estimates needed later. No first assertion about Gaussian free-convolution spectral tails is intended.

Let \(J_u=\{|X-u|\le u^{-2}\}\). Its complement contributes \(o(1)\) to \(\mathbb EV=1\): on \(\{|X|\le u/2\}\) the variance is at most \(4/u^2\), and on \(\{|X|>u/2\}\setminus J_u\) it is at most \(u^4\) times an event with Gaussian tail. On \(J_u\), \(\varphi(u+y)/\varphi(u)=e^{-uy-y^2/2}=1+o(1)\) uniformly. Therefore
\[
 1-o(1)=(1+o(1))\frac{2\varphi(u)}{v}\arctan(u^{-2}/v).
\]
The right side is at most a constant times \(\varphi(u)/v\), so \(v=O(\varphi(u))\). Hence \(u^{-2}/v\to\infty\), giving \(v\sim\pi\varphi(u)\).

Next \(\Psi(u)-u=-\mathbb E(yV)\). On \(|X|\le u/2\), \(|u y V|\le2\) and \(-u yV\to1\) pointwise for fixed \(X\). The remaining expectation times \(u\) in absolute value is bounded by
\[
 u\sqrt{\Pr(|X|>u/2)\mathbb E(y^2 V^2)}
 \le u\sqrt{\Pr(|X|>u/2)},
\]
because \(y^2 V^2\le V\) and \(\mathbb EV=1\). Thus dominated convergence gives the second assertion in (14). For the derivative use the exact formula from [P, (23)], which also follows by differentiating (3) and using (7):
\[
 \Psi'(u)=2v^2K+2J^2/K,\qquad
 K=\mathbb E V^2,\quad J=\mathbb E(yV^2).                       \tag{15}
\]
On \(J_u\), rescale \(y=vt\), use the uniform density equivalent above and \(u^{-2}/v\to\infty\); this gives \(v^2K\to(1/\pi)\int_{\mathbb R}(1+t^2)^{-2}dt=1/2\). The complementary contribution tends to zero since \(v^2V^2\le v^2u^8\) there. For the other term,
\[
 vJ=\frac{\varphi(u)}v
   \int_{|t|\le u^{-2}/v}\frac{t}{(1+t^2)^2}
                  \frac{\varphi(u+vt)}{\varphi(u)}\,dt+o(1)\longrightarrow0.
\]
The discarded part is bounded in absolute value by \(v u^6\), using \(|y|V^2\le |y|^{-3}\) off \(J_u\), and the near integral tends to zero by integrable oddness with the uniformly comparable density. Thus \(J^2/K=(vJ)^2/(v^2K)\to0\), proving the derivative assertion.

The relation to spectral quantile follows exactly from (3):
\[
 1-\alpha(\Psi(u))=\int_{u}^\infty \frac{v(t)}{\pi}\Psi'(t)\,dt
       \sim \int_u^\infty\varphi(t)\,dt\sim\frac{\varphi(u)}{u}.
\]
The first equivalent uses the eventual uniform relative bound from the pointwise asymptotic as \(t\to\infty\); the second is the elementary Gaussian Mills asymptotic, by a single integration by parts. Consequently with \(\beta=1-\alpha\to0\),
\[
 u^2\sim2\log(1/\beta),\qquad v^2\sim
                  2\pi^2\beta^2\log(1/\beta).                  \tag{16}
\]
The same formulas use \(\beta=\alpha\) on the lower tail. In particular the narrow resonance is parametrized either by \(u\) or by the vanishing spectral quantile distance.

**Theorem 3 (norm-weighted resonance and power crossover).** At outer quantiles, in the family of deterministic limiting marked laws (2), for every fixed \(A>0\),
\[
 \Pr(|X-u|\le Av)\sim \frac{2A}{\pi}v^2,\qquad
 \mathbb E[W_u\,1_{\{|X-u|\le Av\}}]\longrightarrow\frac2\pi\arctan A.            \tag{17}
\]
Under the norm-weighted probability measure \(W_u\,d\mathcal L(X,Z^2)\), the scaled degree \((X-u)/v\) converges in total variation to the standard Cauchy law with density \(1/[\pi(1+t^2)]\). Independently, \(Z^2\) has exactly the chi-square law with three degrees of freedom under this weighting, for every \(u\). In particular the norm-weighted \(v^2 W_u\) converges in distribution to
\[
 Y=\frac{B_3}{1+C^2},\qquad B_3\sim\chi^2_3,\quad C\text{ standard Cauchy independent}.        \tag{18}
\]
In contrast, under the unweighted law \(u^2 W_u\Longrightarrow \chi^2_1\).

For every fixed real \(s>0\), the limiting coordinate law has the following sharp moment asymptotics:
\[
 \mathbb E W_u^s=
 \mathbb E(\chi^2_1)^s\cdot
 \begin{cases}
  (1+o(1))u^{-2s}&0<s<1,\\
  1&s=1,\\
  (1+o(1))\dfrac{\Gamma(s-1/2)}{\sqrt\pi\,\Gamma(s)}
                     v^{\,2-2s}&s>1.
 \end{cases}                                                   \tag{19}
\]
Here \(\mathbb E(\chi^2_1)^s=2^s\Gamma(s+1/2)/\sqrt\pi\). The equal mean at \(s=1\) separates the typical-small-coordinate regime from the rare-resonance regime.

*Proof.* On the band \(|X-u|\le Av\), the Gaussian density is uniformly equivalent to \(\varphi(u)\), because \(uv\to0\) by (14). Its unweighted probability is therefore \((1+o(1))2A v\varphi(u)\), which gives the first formula in (17). Since \(\mathbb E Z^2=1\) and is independent of the degree, the norm share on this band is \(\mathbb E[V1_{\{|y|\le Av\}}]\). Substitute \(y=vt\) to obtain \((1+o(1))(\varphi(u)/v)\int_{-A}^A(1+t^2)^{-1}dt\), proving the second formula.

Under the norm weighting, \((X,Z^2)\) has independent components with tilted laws \(V_u(x)\varphi(x)dx\) and \(b\,d\mathcal L(\chi^2_1)(b)\); both are probability laws since each weight has expectation one. A chi-square-one density is \(b^{-1/2}e^{-b/2}/\sqrt{2\pi}\) on \(b>0\); multiplying by \(b\) gives exactly the chi-square-three density. The scaled degree \(t=y/v\) now has probability density
\[
 \frac{\varphi(u+vt)}{v(1+t^2)}\longrightarrow
            \frac1{\pi(1+t^2)}                                \tag{20}
\]
pointwise for every real \(t\), by (14) and \(uv\to0\). Since both densities integrate to one, their \(L^1\) distance tends to zero (Scheffé's lemma, or integrate their minimum, which is dominated by the limiting density). This is the claimed total-variation convergence. Independence and the identity \(v^2W=Z^2/(1+t^2)\) prove (18). The unweighted claim follows directly by using a common fixed Gaussian pair \(X,Z\): \(u^2/((X-u)^2+v^2)\to1\) almost surely.

For \(0<s<1\), on \(|X|\le u/2\) the quantity \(u^{2s}V^s\le4^s\) and tends pointwise to one; on its complement Hölder gives
\[
 u^{2s}\mathbb E[V^s 1_{\{|X|>u/2\}}]
     \le u^{2s}(\mathbb EV)^s\Pr(|X|>u/2)^{1-s}\to0.
\]
This proves \(\mathbb EV^s\sim u^{-2s}\). For \(s>1\), use the window \(J_u\) of the proof of (14). Its complement contributes \(O(u^{-2s})+u^{4s}\Pr(|X|>u/2)=o(1)\), using the same split; on the window,
\[
 \mathbb E[V^s1_{J_u}]
   =(1+o(1))\varphi(u)v^{1-2s}\int_{|t|\le u^{-2}/v}
                                     (1+t^2)^{-s}\,dt .
\]
The integral increases to \(\sqrt\pi\,\Gamma(s-1/2)/\Gamma(s)\) by the elementary beta-function formula (substitute \(r=t^2\)). Since \(\varphi(u)\sim v/\pi\), this yields the third regime of (19), which diverges and hence dominates the discarded \(o(1)\). The mean-one case is exact by definition; independence and the standard chi-square moment formula give (19). \(\square\)

A concrete instance of (17) is \(A=1\): in the upper or lower sequential endpoint limit a fraction asymptotic to \(2v^2/\pi\) of the degree marks carries asymptotically one half of the total squared norm. By (16) this fraction is asymptotic to \(4\pi\beta^2\log(1/\beta)\). This degree-selected set is not necessarily the smallest possible set attaining a half share; the actual optimal selection uses the full coordinate weight and is determined next.

## 5. The exact optimal top-coordinate crossover on the vanishing fraction scale

**Theorem 4.** For \(a>0\) define
\[
 \begin{split}
 Q(a)&=\frac1\pi\int_{\mathbb R}\Pr\{\chi^2_1>a(1+t^2)\}\,dt
       =\frac2\pi\mathbb E\sqrt{(\chi^2_1/a-1)_+},\\
 M(a)&=\Pr\left(\frac{B_3}{1+C^2}>a\right),
 \end{split}                                                    \tag{21}
\]
where the independent \(B_3,C\) are as in (18). Both functions are continuous strictly decreasing; \(Q(a)\) ranges from infinity to zero and \(M(a)\) from one to zero as \(a\) runs from zero to infinity. Then for every fixed \(x>0\),
\[
 \mathcal H_u(xv^2)\longrightarrow
                    M(Q^{-1}(x))\qquad(u\to+\infty).            \tag{22}
\]
In particular for every desired norm share \(0<r<1\), let \(q_r(u)\) be the unique population fraction with \(\mathcal H_u(q_r)=r\). Then
\[
 q_r(u)\sim Q(M^{-1}(r))\,v^2
     \sim 2\pi^2 Q(M^{-1}(r))\,\beta^2\log(1/\beta).             \tag{23}
\]
This is the optimal top-coordinate fraction, not just a count of vertices in a prescribed degree band.

*Proof.* First show the unweighted rare-event limit for every \(a>0\):
\[
 v^{-2}\Pr(v^2W_u>a)\longrightarrow Q(a).                       \tag{24}
\]
Conditional on the degree \(y\), the event has probability \(\Pr(\chi^2_1>a(1+y^2/v^2))\). On \(J_u=\{|y|\le u^{-2}\}\), substitute \(y=vt\), multiply by \(v^{-2}\), and use the uniform density equivalent \(\varphi(u+vt)/v=(1+o(1))/\pi\). The resulting integral tends to the first expression for \(Q(a)\); integrability follows from the elementary Gaussian-square exponential tail on the positive threshold \(a(1+t^2)\). On the complementary event the conditional probability is at most \(C\exp[-c a u^{-4}/v^2]\) for positive absolute constants when \(u\) is large, for example by applying the exponential Markov bound at argument \(1/4\) to \(\chi^2_1\). Dividing even this uniform estimate by \(v^2\) gives \(o(1)\) since \(v\sim\pi\varphi(u)\), proving (24). Interchanging the nonnegative Gaussian and Lebesgue integrals gives the second expression for \(Q\): for fixed \(\chi^2_1=b\), the interval satisfying \(b>a(1+t^2)\) has length \(2\sqrt{(b/a-1)_+}\).

The norm-weighted counterpart is
\[
 \mathbb E[W_u 1_{\{v^2W_u>a\}}]\longrightarrow M(a),             \tag{25}
\]
by (18); its limiting law has no atoms because \(B_3\) has a continuous density on \((0,\infty)\) and is independent of finite \(C\). Both \(Q\) and \(M\) have the strictness and continuity asserted: for \(M\), condition on \(C\) and use the everywhere-positive density of \(B_3\) on the positive line. For \(Q\), use the second expression in (21), strict positivity of the Gaussian-square probability above any finite threshold, and dominated convergence on compact \(a\)-intervals. As \(a\downarrow0\), \(\sqrt a\,Q(a)\to (2/\pi)\mathbb E\sqrt{\chi^2_1}>0\); as \(a\to\infty\), \(Q(a)\le (2/\pi)a^{-1/2}\mathbb E\sqrt{\chi^2_1}\to0\). The endpoint limits of \(M\) follow from \(0<Y<\infty\) almost surely.

Fix \(x>0\). For large \(u\), \(q=xv^2\in(0,1)\). Let \(a_u=v^2t_u(q)\), where \(t_u(q)\) is the unique threshold with \(\Pr(W_u>t_u(q))=q\) from §2. By (24), for any \(a_-<Q^{-1}(x)<a_+\), both positive, the scaled tail probabilities at \(a_-,a_+\) are eventually greater and smaller respectively than \(x\). Thus \(a_-<a_u<a_+\) eventually, and \(a_u\to Q^{-1}(x)\). By (4) at the minimizing threshold and absence of atoms,
\[
 \mathcal H_u(q)=\mathbb E[W_u1_{\{W_u>t_u(q)\}}].
\]
Sandwich this quantity between the expectations in (25) at \(a_\pm\), then take \(a_\pm\to Q^{-1}(x)\) using continuity. This proves (22).

The limit function \(x\mapsto M(Q^{-1}(x))\) is continuous strictly increasing from zero to one. Each \(\mathcal H_u\) is continuous strictly increasing on \([0,1]\): one may see this directly from (4) and the strictly positive finite cutoff at any interior fraction, or from the integrated quantile representation of the top share. Its inverse is therefore well-defined. For \(r\in(0,1)\), set \(x_r=Q(M^{-1}(r))\), and apply (22) at fixed \(x_-<x_r<x_+\), both positive. Eventually \(\mathcal H_u(x_-v^2)<r<\mathcal H_u(x_+v^2)\), so \(x_-<q_r(u)/v^2<x_+\). Let \(x_\pm\to x_r\) to obtain the first equivalent in (23). Equation (16) gives the second. \(\square\)

The sequential interpretation of (22)–(23) is essential. The empirical convergence (13) holds at each fixed \(u\) and is uniform over all \(q\) at that \(u\). Thus one may first take \(n\to\infty\) while fixing \(u,q=xv(u)^2\) and only subsequently send \(u\to\infty\). Nothing in this proof compares the errors in (13) to \(v(u_n)^2\) when \(u_n\) moves with \(n\). Likewise (19) for \(s>1\) is a statement about moments of the exact limiting law, not an unproved convergence of empirical high moments at finite matrix size.

## 6. References and scope

[P] *The exact eigenvector ℓ¹ curve of Erdős–Rényi Laplacians*, January 1, 2027, immutable parent manuscript https://github.com/blakestone-x/math/blob/f80560a75408e875cc14ebb22a74105dba0bfccd/Random-Matrices/Steinerberger-HuangLandonBenigni-RandomGraphLaplacian-ExactEigenvectorL1Curve-IndependentDegreeMixtures-20270101/paper.pdf . In particular marked-coordinate empirical law (3a), normalization and subordination (22)–(24), and the fixed deterministic quantile hypotheses. All actual random-graph convergence in this companion is obtained from that theorem, not from a new replacement or comparison argument.

[S] S. Steinerberger, MathOverflow 378785, December 2020, https://mathoverflow.net/questions/378785/ell1-norm-of-eigenvectors-of-erd%C5%91s-renyi-graphs ; *Some open problems*, March 31, 2026, printed p. 13, heading on the ℓ¹ eigenvector curve. Source problem concerns graph Laplacian, rather than adjacency, and original numerical curve.

[HL] J. Huang and B. Landon, *Spectral statistics of sparse Erdős–Rényi graph Laplacians*, arXiv:1510.06390, https://arxiv.org/abs/1510.06390 . [B] L. Benigni, *Eigenvectors distribution and quantum unique ergodicity for deformed Wigner matrices*, arXiv:1711.07103, https://arxiv.org/abs/1711.07103 . The parent theorem credits their exact local laws, Gaussian decomposition and conditional Gaussian variance profile; we do not claim those inputs.

[CLO] A. Campbell, K. Luh and S. O'Rourke, *Extreme eigenvalues of Laplacian random matrices*, Electron. J. Probab. 30 (2025), article 104, DOI 10.1214/25-EJP1366, actual https://research-explorer.ista.ac.at/download/20046/20069/2025_ElectronJourProbab_Campbell.pdf#page=20 . Lemma 3.12 (Biane parameterization), Lemma 3.13 and its actual equations (3.15)–(3.17), Lemmas 3.18–3.19 (Stieltjes asymptotics) give the earlier spectral parameter estimates; in particular \(v(u)\sim\pi\varphi(u)\) already follows from their equation (3.15) and bound (3.16). We fully credit that antecedent. Their extreme-eigenvalue theorems concern a different order of limits. Our new contributions are the coordinate convex ordering, full top-share convergence, norm-weighted resonance, exact rare-coordinate Lorenz crossover and limiting moment phase, not first free-convolution tail estimates.

The analytic mechanism in [P, §5] already proved monotonicity of the \(\ell^1\) proxy by comparing two tilted expectations. The new full convex-order statement generalizes that argument to arbitrary convex tests and sharpens it to all stop-loss thresholds and all top-share fractions; the norm-weighted Cauchy law and crossover follow from rescaling the same marked-coordinate limit. Final scope audit: the independent prior worker searched the current literature and live WRS (14,045 items) and AIRR (5,293 items); the broad degree-mixture, Laplacian eigenvector and convex-order search returned no exact antecedent beyond the credited parent and cited spectral literature. The fresh full own repository tree at a0b83c9d3b35b0e8a9ed46ad277cf7a4ded44099 likewise returned only the parent. Independent cold reconstruction of the complete 30,822-byte mathematical manuscript passed by three separate reviewers (prior, combinatorics and root). Their audits checked the strict tilt covariance and log-concave extension, empirical uniform Lorenz convergence, resonance and derivative estimates, size-bias law, moment phase and rare-fraction inversion. These receipts are scoped checks, not peer review or a priority guarantee. The initial convex-order and resonance idea was surfaced by a private research review of [P]; all proofs are presented in full above.
