# Intermittent continuous randomness suffices for arbitrarily fast lacunary quantum dispersion

Blake Stone — 1 January 2027

## Abstract

We remove uniform upper and lower amplitude-ratio assumptions from two random lacunary quantum-dispersion regimes. For independent nonnegative geometric modulators, a finite positive logarithmic moment and any nonzero Rajchman component of their common law suffice, even with an arbitrary atomic remainder and a positive probability of zero. For multiplicative hopping, a finite absolute logarithmic moment, strictly positive mean logarithmic contraction and any nonzero absolutely continuous component of the log-factor law suffice, even when the factors can grow above one and have neither positive uniform lower bounds nor finite positive moments. In both cases every prescribed polynomial decay exponent holds almost surely at all sufficiently large integer lacunarities. The key is to condition on the random subset of levels carrying oscillatory smoothing. Transfers across a gap of length g gain the convex-grid contraction at base \(\lambda^g\), not merely at \(\lambda\). Short gaps cover an arbitrarily large fraction of the original scale indices even when the smoothing levels have arbitrarily small positive density. For products, conditioning on adjacent log sums creates independent intermediate factors and uniform conditional characteristic decay on a fixed positive-measure set of good sums. The same results identify the exact fractional Sobolev and second-moment threshold, including the multiplicative critical case using only an integrable log law. This extends He's bounded-ratio lacunary theorem in genuinely weaker-law directions left open in that paper.

## 1. Source and model

Leclerc, Sabri and Sahlsten [1], arXiv:2608.27326v2 §1.6(b), ask about fast dispersion for independently modulated and multiplicative random lacunary crystals. Zixuan He [2], WRS-P004515-v1 (10 December 2026), actual Theorems 1–2, proves fast dispersion pathwise for positive amplitudes with uniform two-sided consecutive-ratio bounds and an exponential logarithmic rate. In particular he solves the original question for bounded-away-from-zero geometric modulators (independence unnecessary) and iid multiplicative factors bounded above and away from zero with negative mean logarithm. He identifies the Lyapunov rate scale and exact second-moment threshold, including the critical boundary. His final section explicitly gives counterexamples without restrictions and leaves the weaker factor conditions for fast quenched dispersion open. We credit these exact antecedents. Our earlier Rajchman and conditional-pair companion arguments [3,4] treat fully Rajchman bounded modulation and uniform compact log increments; the new step here is recovering the full transfer gain with only intermittently smoothing levels, removing the boundedness and lower-bound conditions as stated below.

On \(\ell^2(\mathbb Z)\) take the positive-hopping convolution Hamiltonian with Floquet symbol
\[
h(\theta)=2\sum_{j\ge0}w_j\cos(\lambda^j\theta),\qquad
K_t(k)=\int e^{-ith(\theta)-ik\theta}\frac{d\theta}{2\pi},
\qquad
D(t)=\sup_{k\in\mathbb Z}|K_t(k)| .
\tag{1}
\]
Here \(\lambda\ge2\) is an integer, the coefficients are nonnegative summable almost surely in the models below, and \(w_0=1\) deterministically to ensure connectivity. Thus \(D(t)=\|e^{-itH}\|_{\ell^1\to\ell^\infty}\). The frequency \(\lambda^j\) contributes hopping coefficient \(w_j\) at either sign. No spatial disorder of the coefficients is intended.

We consider two models.

* **Modulation:** \(w_j=\mu^j C_j\) for \(j\ge1\), \(0<\mu<1\), where \(C_j\) are iid finite nonnegative variables and
\[
\mathbb E\log^+ C_1<\infty,\qquad
\mathcal L(C_1)=p\,\rho+(1-p)\sigma,\quad p>0.
\tag{2}
\]
Here \(\log^+0=0\), \(\rho\) is any Rajchman probability law on \([0,\infty)\) (characteristic function tending to zero at infinity), and \(\sigma\) is an arbitrary probability law on \([0,\infty)\). Both the full law and \(\rho\) may be unbounded. In particular an arbitrary nonzero absolutely continuous component suffices, and an arbitrary atom at zero is allowed. Put \(\gamma=\log(1/\mu)\).

* **Products:** \(w_j=X_1\cdots X_j=\exp(-S_j)\), \(S_j=\sum_{i=1}^j U_i\), \(U_i=-\log X_i\) iid finite real variables with
\[
X_i>0,\qquad \mathbb E|U_1|<\infty,\qquad \gamma=\mathbb E U_1>0,
\quad
\mathcal L(U_1)\text{ has a nonzero absolutely continuous component}.
\tag{3}
\]
There is no bound above or away from zero on \(X_1\); no positive moment of \(X_1\) is required. For example lognormal \(X_1\) with negative mean logarithm is included, as are integrable heavy-tailed log factors. There is no atom at \(X_1=0\) in this model (a zero would stop the product forever).

**Theorem 1.** In each model, for every prescribed \(b>0\), all sufficiently large fixed integers \(\lambda\) give almost surely
\[
D(t)=O_\omega(|t|^{-b})\qquad(|t|\to\infty).
\tag{4}
\]
More precisely let \(B\) be the positive density of smoothing levels specified in the proof (equal to p for (2); the probability of an active pair in (3)), and let \(G\) denote a geometric gap variable of parameter B on \(\{1,2,\dots\}\). For any cutoff g_0 put
\[
d_{g_0}=\frac{\mathbb E[G\,\mathbf1_{\{G\le g_0\}}]}{\mathbb E G}
=B^2\sum_{g=1}^{g_0}g(1-B)^{g-1}.
\tag{5}
\]
There is an absolute \(C_*\ge1\) from the one-coordinate convex energy bound. A sufficient strict condition, also taking \(\lambda\) sufficiently large for the finite-grid estimate and \(\lambda>e^\gamma\), is
\[
\frac{(3d_{g_0}/2-1)\log\lambda-\kappa\log C_*}{\gamma}>5b+1,
\qquad
\kappa=
\begin{cases}
B,&\text{modulation},\\
B/2,&\text{products}.
\end{cases}
\tag{6}
\]
Since \(d_{g_0}\uparrow1\), one can first take g_0 with \(d_{g_0}>2/3\), and then increase \(\lambda\); this proves (4) for every fixed law satisfying the hypotheses. In the product model the sufficient scale depends on the actual mean logarithmic rate \(\gamma\), not any uniform bound (which need not exist). The constants and almost-sure initial time may depend on the law and realization. For any desired finite k, by choosing \(b>k+1\) one obtains almost surely a \(C^k\) point spectral density, hence pure absolute continuity of the Hamiltonian.

**Theorem 2.** In either model, for every integer \(\lambda\ge2\), almost surely on one event for every \(s\ge0\),
\[
h\in H^s(\mathbb T)\quad\Longleftrightarrow\quad s\log\lambda<\gamma.
\tag{7}
\]
In particular the position second moment from \(\delta_0\) is finite exactly when \(\log\lambda<\gamma\) at every nonzero time; it is \(t^2\|h'\|_2^2\) with the angular convention (1), or else is infinite. The divergence holds also at the critical equality \(\log\lambda=\gamma\), including the unbounded log-factor case with only an integrable logarithm. In the rough regime \(\gamma<\log\lambda\), an achieved dispersive exponent is at most \(\log\lambda/(2\gamma)\), in the sense that for every \(\eta>0\) there is \(c_{\eta,\omega}>0\) with \(D(t)\ge c_{\eta,\omega}|t|^{-\log\lambda/(2\gamma)-\eta}\) for \(|t|\ge1\).

Theorem 1 genuinely extends [2] beyond ratios bounded away from zero and infinity; the broad random laws (2)–(3) are not claimed to be necessary. We do not assert the analogous result when the modulation has only atomic components and no Rajchman sublaw, or when the log law has no absolutely continuous part. The rate bounds do not identify the exact optimal exponent.

## 2. Uniform transfer across a gap

We use the classical convex-set energy inequality of Garaev–Konyagin, stated and credited in actual p.1 of Schoen–Shkredov [5]. Its implication for shifted cosine preimage grids was proved in [3]; we recall it to fix exact constants and dependencies.

Take four shifted L-point cosine grids
\[
z_i(d)=\cos((x_i+2\pi d)/L),\quad x_i\in[0,2\pi],\quad 0\le d<L,
\]
and any fixed signs \(\epsilon_i=\pm1\). On each quadrant of the angle circle the sampled cosine values are distinct and strictly convex or concave in increasing order, up to reflection (equal-angle increments and the strict interior curvature sign ensure this). Split each grid into at most four such blocks. By the convex additive-energy bound \(E(B)\le C|B|^{5/2}\) and two Cauchy–Schwarz steps on the two pairs' sum representation functions, any four blocks have at most \(C L^{5/2}\) choices summing to zero, with signs absorbed into the sets. Counting all block choices gives a total bound \(C_0 L^{5/2}\) on exact zero quadruples. Repeated values in different blocks are kept as distinct grid labels; no assumption of all values distinct is required. Compactness of shifts and finiteness of the grid choices imply that the same integer bound \(M_L=\min(L^4,\lceil C_0L^{5/2}\rceil)\) holds for \(|\sum_i\epsilon_i z_i|<\eta_L\) with some \(\eta_L>0\): otherwise a fixed violating subset and convergent shifts would give too many exact zeros. No quantitative size of \(\eta_L\) is needed. Set
\[
q_L=M_L/L^4+L^{-2}\le C_* L^{-3/2}
\tag{8}
\]
with an absolute \(C_*\ge1\), for every sufficiently large integer L.

On the four-torus let \(F(x)=\sum_i\epsilon_i\cos x_i\) with two positive and two negative signs, and \(\mathcal P_L\) be the Haar transfer operator (average over L-grid preimages) for multiplication by L. It obeys \(\int g(x)f(Lx)dx=\int(\mathcal P_Lg)(x)f(x)dx\). If \(\mathcal F\) is a family of characteristic functions with
\[
\sup_{\varphi\in\mathcal F}\sup_{|u|\ge R}|\varphi(u)|\longrightarrow0\quad(R\to\infty),
\tag{9}
\]
then for every L there is a finite \(s_L\ge1\) such that
\[
\|\mathcal P_L\,|\varphi(2sF)|\|_\infty\le q_L,\qquad
s\ge s_L,\quad\varphi\in\mathcal F.
\tag{10}
\]
Indeed use modulus at most one at the fraction \(M_L/L^4\) of near-zero inverse branches, and by (9) modulus at most \(L^{-2}\) on \(|2sF|\ge2s_L\eta_L\). The estimate is pointwise uniform over the input angle. For a finite list of L values, take the maximum of their finite thresholds. This allows a gap g of original level indices to use \(L=\lambda^g\), instead of wasting the scale contraction on missing levels.

We also record the elementary renewal-frequency fact used below. If independent Bernoulli indicators of parameter \(B>0\) mark active integer levels, then almost surely as the deterministic endpoint N grows, the number of active levels up to N divided by N tends to B, and for consecutive active indices \(j_1<j_2<\cdots\), with completed gaps \(G_l=j_{l+1}-j_l\),
\[
\frac1N\sum_{j_{l+1}\le N}G_l\mathbf1_{\{G_l\le g_0\}}\to d_{g_0}.
\tag{11}
\]
After the first active index the gaps are iid geometric of mean \(1/B\). Apply the strong law to the gaps and their truncated values, and invert the renewal counting sequence; the finite initial waiting time is negligible. This includes \(B=1\), for which every gap equals 1 and \(d_{g_0}=1\) for \(g_0\ge1\).

## 3. Modulation with an arbitrarily sparse continuous component

Realize (2) by independent Bernoulli-p selectors \(I_j\) and independent component draws with law \(\rho\) when \(I_j=1\), law \(\sigma\) otherwise. The law of the resulting coefficient sequence is exactly (2). Condition on the entire selector sequence; the selected component draws remain independent. The nonselected contributions may be conditioned on as well, since their values do not affect the bound below. On almost every selector path, (11) holds with \(B=p\).

Fix a dyadic time block \([T,2T]\), and a small \(0<\delta<\gamma\), to be chosen by strictness of (6). Truncate the full symbol at
\[
J=\left\lceil\frac{\log T}{\gamma-\delta}\right\rceil,\qquad
N=\left\lfloor\frac{\log T}{\gamma+\delta}\right\rfloor.
\tag{12}
\]
Here J is the symbol cutoff and N, smaller than J, the active-count cutoff. For a selector path with active indices \(1\le j_1<\cdots<j_m\le N\), expand the fourth moment of the truncated kernel, integrate the independent selected coefficients, and discard the modulus-one Fourier and other conditioned phases. Discard also selected levels beyond N (their characteristic factors have modulus at most one). We obtain
\[
\mathbb E\bigl(|K_{t,J}(k)|^4\mid (I_j)\bigr)
\le \int\prod_{l=1}^m |\widehat\rho(2t\mu^{j_l} F(\lambda^{j_l}x))|\,dx .
\tag{13}
\]
Here \(K_{t,J}\) uses the symbol through index J, the signs in F are two plus and two minus, and the integral is normalized Haar on the four-angle torus. More formally one can first condition on nonselected draws and then integrate them out: the upper bound is independent of those draws.

Take the fixed finite g_0 from (6). For \(j_l\le N\) and \(t\ge T\), we have \(t\mu^{j_l}\ge\exp(\delta\log T/(\gamma+\delta))\to\infty\). Thus all the selected factors through N exceed the finite threshold \(\max_{1\le g\le g_0}s_{\lambda^g}\) for all sufficiently large T (apply (9) with just \(\widehat\rho\)). Haar invariance removes the initial multiplication \(\lambda^{j_1}\). Between two consecutive selected levels use (10) with \(L=\lambda^{j_{l+1}-j_l}\) when their gap g is at most g_0; for larger gaps use merely transfer of a function bounded by one, which is bounded by one. The last isolated factor is bounded by one. Successive transfer identities therefore give
\[
\mathbb E\bigl(|K_{t,J}(k)|^4\mid (I_j)\bigr)
\le C_*^{m}\exp\left[-\tfrac32\log\lambda\,
\sum_{j_{l+1}\le N}G_l\mathbf1_{\{G_l\le g_0\}}\right].
\tag{14}
\]
This argument is why the density p of selected levels does not by itself multiply the scale exponent: the gain is measured by the total length of the covered original gaps.

By (11) and (12), for every typical selector path and any fixed small \(\eta>0\), the right side is at most \(T^{-\Gamma_A+\eta}\) for all sufficiently late dyadic T, uniformly in t∈[T,2T] and k, where
\[
\Gamma_A=\frac{(3/2)d_{g_0}\log\lambda-B\log C_*}{\gamma+\delta}.
\tag{15}
\]
This is a conditional estimate on one fixed typical selector path. There is no need to pay an exceptional-selector probability per mode or time grid point.

The amplitude-tail bound needed below is also almost sure. Since \(\mathbb E\log^+C_1<\infty\), \(\sum_{j\ge1}\mathbb P(\log^+ C_j>\delta j)<\infty\) by the tail-integral bound for an integrable nonnegative random variable. Borel–Cantelli gives \(C_j\le C_{\omega,\delta}e^{\delta j}\) for all j, enlarging the random constant for finitely many early indices. Hence
\[
w_j\le C_{\omega,\delta}e^{-(\gamma-\delta)j}.
\tag{16}
\]
In particular the symbol is almost surely summable as asserted. No finite positive power moment of \(C_j\) is used.

## 4. Multiplicative factors with an unbounded integrable log law

Let the law of \(U_i\) in (3) have an absolutely continuous component of weight \(p>0\), normalized density \(g\), and realize it by independent component selectors just as above. For each disjoint pair of increments let \(V_l=U_{2l-1}+U_{2l}\). Conditional on both increments having been selected from the AC component, the law of \(V_l\) has density \(g*g\). For almost every sum \(v\) under this distribution the conditional law of the first increment has density
\[
u\longmapsto\frac{g(u)g(v-u)}{(g*g)(v)}.
\tag{17}
\]
This follows by the unit-Jacobian map \((u,u')\mapsto (u,v=u+u')\); the denominator is finite positive almost surely because \(g\in L^1\) is a probability density and the convolution is integrable. The conditional intermediate multiplier \(Z=e^{-u}\) therefore has an AC probability law on \((0,\infty)\), by the smooth invertible change of variable u to Z. Its characteristic function \(\varphi_v(z)\) tends to zero as \(|z|\to\infty\) by Riemann–Lebesgue. This is a pointwise conditional statement; we next obtain uniformity on a positive fraction of pairs.

For integer n≥1, set \(r_n(v)=\sup_{|z|\ge n}|\varphi_v(z)|\). It is measurable because the conditional characteristic function is jointly measurable in v,z and continuous in z at every eligible v, so the supremum can be taken over the rational z in that set. The functions decrease to zero almost everywhere under the pair-sum law. By Egorov's theorem there is a fixed measurable set of sums \(\mathcal V\) of positive probability, on which the decay is uniform. Thus the family \(\{\varphi_v:v\in\mathcal V\}\) satisfies (9). This set can be chosen before \(\lambda\) or any mesh cutoff, and imposes no lower density or bounded-support requirement on g.

For a concrete uniform component on an arbitrary compact interval \([a_0,A_0]\) of length \(\ell_0>0\), the conditional u interval is \([\max(a_0,v-A_0),\min(A_0,v-a_0)]\), and its logarithmic length \(\ell(v)=\min(v-2a_0,2A_0-v)\). Restricting to \(\ell(v)\ge\tau\) for any \(0<\tau<\ell_0\) leaves probability \(1-\tau^2/\ell_0^2>0\) under the triangular sum density. The conditional density of \(Z=e^{-u}\) is \(1/(\ell(v)Z)\) on an interval with endpoints in \([e^{-A_0},e^{-a_0}]\); integration by parts gives \(|\varphi_v(z)|\le2e^{A_0}/(\tau|z|)\) uniformly on this good set. Thus in this case (9) is even explicit. The Egorov argument proves the needed result for general AC components without an interval assumption.

Call a pair active when both selectors draw from the AC component and its sum lies in \(\mathcal V\). These active indicators are iid Bernoulli of parameter
\[
B=p^2\,\mathbb P_{g*g}(V\in\mathcal V)>0 .
\tag{18}
\]
Define the conditioning environment separately for every pair: expose both selectors; for an active pair expose the sum V (and not the individual split), and for a nonactive pair expose both increments. These data include the active status and every even log sum \(S_{2l}\). The independent-pair product law implies, conditionally on the whole environment, that the intermediate variables \(Z_l=e^{-U_{2l-1}}\) in active pairs are independent with their conditional laws (17). The condition \(V_l\in\mathcal V\) causes no further restriction after the value \(V_l\) is fixed. This can be justified first for finite products by the explicit disintegration (17), then for the countable product by cylinder tests and uniqueness of product kernels. In particular the active laws lie in one uniformly Rajchman family. Typical environments satisfy (11) for the active pair indices with B in (18), and also \(S_{2l}/(2l)\to\gamma\) by the strong law: the latter is an event measurable in the exposed even sums.

Fix a dyadic block and small \(\delta>0\) with \(\delta<\gamma\), and truncate at the even level
\[
J=2\left\lceil\frac{\log T}{2(\gamma-\delta)}\right\rceil,\qquad
N=\left\lfloor\frac{\log T}{2(\gamma+2\delta)}\right\rfloor .
\tag{19}
\]
Here N is a *pair* count. The even-level coefficients of the truncated symbol are fixed in the environment, as are the odd coefficients of nonactive pairs. In an active pair l the odd coefficient is \(w_{2l-1}=e^{-S_{2l-2}}Z_l\), so its conditional frequency argument is \(t e^{-S_{2l-2}}\). For a typical environment \(S_{2l-2}\le C_{\rm env}+2(l-1)(\gamma+\delta)\) for all l. Thus uniformly for \(l\le N\) and \(T\le t\le2T\),
\[
t e^{-S_{2l-2}}\ge e^{-C_{\rm env}}T^{\delta/(\gamma+2\delta)}
\longrightarrow\infty .
\tag{20}
\]
This lower bound is measurable in the environment, independent of all random intermediate splits. In particular it exceeds the finite thresholds from (10) with \(L=\lambda^{2g}\), \(1\le g\le g_0\), for every sufficiently late block on that typical environment. The choice of cutoff N with extra \(\delta\) is what absorbs the nonuniform starting constant.

Expand the fourth moment conditional on the environment, discard the modulus-one deterministic contributions, and use the conditional product of the active odd characteristic functions, retaining only pairs up to N. The analogue of (13) is
\[
\mathbb E(|K_{t,J}(k)|^4\mid{\rm env})
\le\int\prod_{\substack{l\le N\\l\ {\rm active}}}
|\varphi_{V_l}(2t e^{-S_{2l-2}}F(\lambda^{2l-1}x))|\,dx .
\tag{21}
\]
Between active pair indices differing by gap g the transfer multiplier is \(\lambda^{2g}\). By (20) and uniformity (9), short gaps \(g\le g_0\) give \(q_{\lambda^{2g}}\le C_*\lambda^{-3g}\). Long gaps give at most one, and the last isolated factor likewise. The resulting bound by \(C_*^m\exp[-3\log\lambda\sum_{\rm good\ completed}G_l]\) and (11)–(19) prove that for each typical environment and any \(\eta>0\), all sufficiently late dyadic T satisfy
\[
\mathbb E(|K_{t,J}(k)|^4\mid{\rm env})
\le T^{-\Gamma_P+\eta},\qquad
\Gamma_P=\frac{3d_{g_0}\log\lambda-B\log C_*}{2(\gamma+2\delta)}.
\tag{22}
\]
The bound is uniform over every k and real t in the block. In particular we did not replace fluctuating ratios by their mean inside a pathwise curvature formula.

On almost every *full* realization, \(S_j/j\to\gamma>0\), since the logarithms are integrable. Thus for fixed \(\delta>0\) there is a finite \(C_{\omega,\delta}\) such that (16) holds for \(w_j=e^{-S_j}\) too, including odd indices. This event need not be measurable in the conditioning environment; it will only be used after the conditional moment argument and will be intersected with that probability-one conclusion. This separation is important when individual log increments are unbounded.

## 5. Conditional Borel–Cantelli, Wiener tail and full spatial supremum

We finish both models simultaneously. Condition (6) is strict, and as \(\delta\downarrow0\) the difference between the fourth-moment exponent in (15) or (22) and the spatial cutoff exponent \(\log\lambda/(\gamma-\delta)\) tends exactly to the left-hand side of (6), with the indicated \(\kappa\). Thus choose \(\delta>0\) sufficiently small and then \(\eta>0\) small so that
\[
\Gamma-\eta-\frac{\log\lambda}{\gamma-\delta}>5b+1,
\tag{23}
\]
where \(\Gamma=\Gamma_A\) or \(\Gamma_P\).

The symbol cutoff J in (12) or (19) is deterministic, \(J\ge\log T/(\gamma-\delta)\), with at most a fixed additive constant. The almost-sure amplitude bound (16) yields for every block and realization where it holds,
\[
t\|h-h_J\|_{\mathcal A}\le C_{\omega,\delta},\qquad
D(t)\le e^{C_{\omega,\delta}}\sup_k|K_{t,J}(k)|.
\tag{24}
\]
Here the Wiener norm is the sum of the absolute Fourier coefficients; the tail bound follows by geometric summation and \(t\le2T\). The second inequality is the Fourier convolution bound for the factorization \(e^{-ith}=e^{-ith_J}e^{-it(h-h_J)}\), with \(\|\exp(f)\|_{\mathcal A}\le e^{\|f\|_{\mathcal A}}\). It is essential that this retains the full tail at bounded multiplicative cost, rather than treating its amplitudes as smaller than a target inverse polynomial error.

The same bound (16) controls the truncated symbol on the complex strip \(|y|\le\lambda^{-J}\):
\[
|\Im h_J(\theta+iy)|
\le C \lambda^{-J}\sum_{j=0}^J w_j\lambda^j
\le C_{\omega,\delta,\lambda} e^{-(\gamma-\delta)J}.
\tag{25}
\]
Indeed \(|\lambda^j y|\le1\), so \(|\sinh(\lambda^jy)|\le C\lambda^j|y|\), and the last sum is geometric since \(\lambda e^{-(\gamma-\delta)}>1\). Multiplying by \(t\le2T\) gives a bounded random constant independent of the block. Moving the Fourier contour by \(y=-\operatorname{sgn}(k)\lambda^{-J}\) gives
\[
|K_{t,J}(k)|\le C_{\omega,\delta,\lambda}e^{-|k|\lambda^{-J}} .
\tag{26}
\]
The constant need not be known for the probability estimates below. In addition the deterministic-in-a-realization time Lipschitz constant \(\|h_J\|_\infty\le2\sum_j w_j<\infty\) is common to all blocks.

Take a *deterministic* mode cutoff \(|k|\le(b+2)\lambda^J\log T\), so by (26) the omitted modes are \(O_\omega(T^{-(b+2)})\) on the amplitude event (16). There are \(O(T^{\log\lambda/(\gamma-\delta)}\log T)\) included modes. Use a time mesh of \(O(T^{b+1})\) deterministic points with spacing at most \(T^{-b}\) on \([T,2T]\). Condition on a typical selector path in modulation or a typical exposed environment in products for which (15) or (22) holds eventually. Markov and the union over the finite mesh give the conditional probability of any failure \(|K_{t,J}(k)|>T^{-b}\) at an included point bounded, for all sufficiently late blocks, by
\[
C(\log T)\,T^{\log\lambda/(\gamma-\delta)+5b+1-\Gamma+\eta}.
\tag{27}
\]
By (23) this is summable over dyadic T. The finitely many early blocks or their starting time can depend on the conditioned environment and do not affect summability. Borel–Cantelli for the conditional product law gives no late failures almost surely given that environment. Fubini over environments gives the unconditional probability-one conclusion. Finally intersect with the full amplitude event (16); no multiplication by mesh size of the probability of a bad amplitude event is used. The common-in-time Lipschitz bound extends the grid inequality to all t in the block with a random constant, (26) handles every other mode, and (24) restores the infinite symbol. Real h gives the negative-time bound by conjugation. This proves (4). The tests \(c_\omega\) involving the unknown amplitude path appear only in these deterministic final interpolation and tail arguments, so the conditional mesh sizes in (27) are valid before those amplitudes are drawn.

Taking \(g_0\) large and then \(\lambda\) large in (6) proves arbitrary prescribed rates for each model. For \(b>k+1\), \(K_t(0)\) times every power through k is integrable, hence Fourier inversion produces the point spectral density with k continuous derivatives. Every vector spectral measure is the pushforward of a measure absolutely continuous with respect to Haar, so the entire operator is purely absolutely continuous for these large-base choices. This completes Theorem 1.

## 6. Exact Sobolev threshold under only a logarithmic moment

The nonzero Fourier coefficients of h at \(\pm\lambda^j\) are \(w_j\), so \(h\in H^s\) for \(s\ge0\) exactly when \(\sum_j \lambda^{2sj} w_j^2<\infty\). In each model (16) holds on one probability-one event for every rational \(\delta\in(0,\gamma)\), which proves finiteness whenever \(s\log\lambda<\gamma\).

In modulation there is some fixed \(\epsilon>0\) with \(\mathbb P(C_1\ge\epsilon)>0\) (the positive-weight Rajchman probability cannot be concentrated at zero). Independent Borel–Cantelli gives infinitely many j with \(C_j\ge\epsilon\). Along those indices the summands \(\lambda^{2sj}\mu^{2j}C_j^2\) are bounded below by \(\epsilon^2\) whenever \(s\log\lambda\ge\gamma\). This includes equality and works simultaneously for all s and all integer bases on that event.

For products the strong law \(S_j/j\to\gamma\) gives divergence when \(s\log\lambda>\gamma\). At exact equality the summands are \(\exp[-2(S_j-\gamma j)]\). The centered log increments are iid integrable with mean zero. Atkinson's scalar cocycle recurrence theorem [6] for integrable zero-mean functions over invertible ergodic probability-preserving maps applies to the two-sided iid shift. In the forward-return form explicitly stated in Schmidt's survey [7], Definition 1 and Theorem 3, it implies \(\liminf_{j\to\infty}|S_j-\gamma j|=0\) almost surely. This event depends only on forward coordinates and hence holds for our original sequence. In particular infinitely many summands at equality are at least \(e^{-2}\), so the series diverges. No finite log variance is used. This proves (7) simultaneously for all indicated s and bases from the one probability-one event (strong law plus recurrence).

For nonzero t, the second spatial moment from the point state is \(\sum_k k^2|K_t(k)|^2\). By Parseval it is finite iff \(e^{-ith}\in H^1\). A continuous real h satisfies \(e^{-ith}\in H^1\) iff \(h\in H^1\) for fixed t≠0: one direction uses the Sobolev chain rule; for the reverse cover the circle by finitely many intervals where the phase \(th\) has range length less than \(\pi\), compose locally with a smooth angle inverse on the corresponding compact arc, then use a smooth finite partition of unity. In the finite case Parseval gives the norm exactly \(t^2\|h'\|_2^2\). This argument is deterministic and simultaneous in t for each h satisfying its regularity property. At t=0 the second moment is zero. Theorem 2's RMS claim follows.

For the lower obstruction when \(\gamma<\log\lambda\), take \(0<s<\gamma/\log\lambda<1\). The fractional Sobolev difference quotient and \(|e^{-itx}-e^{-ity}|\le|t||x-y|\) give \(\sum_k|k|^{2s}|K_t(k)|^2\le C_s t^2\|h\|_{H^s}^2\). By Parseval the full coefficient vector has squared norm one. Choose radius \(R=C_{\omega,s}|t|^{1/s}\) sufficiently large so at least half its squared mass lies in \(|k|\le R\), using the fractional-moment Markov bound. Then \(D(t)\ge c_{\omega,s}|t|^{-1/(2s)}\). Choosing s sufficiently close to \(\gamma/\log\lambda\) proves the claimed lower constraint. The fractional moment relation is classical and was used in the earlier dispersion sources; the extension here uses the exact log-law Sobolev phase under (2)–(3). In the overlapping bounded-ratio regimes the prior [2] already proves the RMS threshold and comparable Lyapunov-scale obstruction.

## 7. Scope and mechanisms

The new proof uses sparse smoothing levels as marked renewal times. By taking transfers across their intervening gaps rather than multiplying contraction estimates only over neighbouring original levels, the loss from rare smoothing is restricted to the fraction of original scale lengths occupied by unusually long gaps, which can be made arbitrarily small at every fixed positive density. For products the conditional bridge removes multiplicative dependence without imposing pathwise bounded ratios. The Egorov good-sum selection uses an absolutely continuous log sublaw only to obtain one positive-probability uniformly Rajchman conditional family; it gives no false uniform characteristic estimate on all sums. The strong law and the conditional/final amplitude separation justify unbounded factor ratios and integrable heavy log tails.

The prior exact theorem [2] for all ratio-bounded positive amplitude paths is broader in its deterministic scope; our random theorem is genuinely new only in the unbounded, missing-hop and weak-law directions not covered there. We do not assert the resolution of every law posed in [1], the best exponent at a fixed integer base, or an infinite-dimensional transport result for general initial states.

## References

[1] G. Leclerc, M. Sabri and T. Sahlsten, *Arbitrarily Fast Quantum Dispersion in Long-Range Crystals*, arXiv:2608.27326v2, https://arxiv.org/pdf/2608.27326v2; actual §1.6(b) random/multiplicative problem.

[2] Z. He, *Quenched dispersion and second-moment transitions for positive lacunary hopping*, WRS-P004515-v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P004515/v/1/paper.pdf. Actual Theorems 1–2, Eqs. (3)–(4), (13), exact ratio-bounded pathwise/subclass results and RMS critical threshold. His final section leaves weaker factor conditions open; no first-claim about those prior subclasses.

[3] B. Stone, *Arbitrarily fast almost-sure quantum dispersion in random lacunary crystals*, 1 January 2027, companion corrected to credit [2], https://github.com/blakestone-x/math/blob/03bb81df6ca4620b59046e7a0b4ff855a9982f19/Mathematical-Physics/LeclercSabriSahlsten-RandomLacunaryCrystals-ArbitrarilyFastAlmostSureDispersion-ConvexAdditiveEnergy-20270101/paper.md. Convex-grid transfer, Wiener tail and fixed-ratio Rajchman law without a lower coefficient bound are antecedents.

[4] B. Stone, *An independent conditional-pair estimate for multiplicative lacunary dispersion*, 1 January 2027, companion corrected to credit [2], https://github.com/blakestone-x/math/blob/03bb81df6ca4620b59046e7a0b4ff855a9982f19/Mathematical-Physics/LeclercSabriSahlsten-MultiplicativeLacunaryCrystals-LyapunovControlledAlmostSureFastDispersion-20270101/paper.md, for the multiplicative compact positive-factor theorem and RMS threshold. Conditional pair splitting for log-uniform compact factors antecedent; the present good-pair sublaw and gap covering extend it to intermittent and unbounded laws.

[5] T. Schoen and I. D. Shkredov, *On Sumsets of Convex Sets*, arXiv:1105.3542v1, https://arxiv.org/pdf/1105.3542, actual p.1 states the classical Garaev–Konyagin energy bound used here.

[6] G. Atkinson, *Recurrence of co-cycles and random walks*, Journal of the London Mathematical Society (2) 13 (1976), 486–488, https://doi.org/10.1112/jlms/s2-13.3.486.

[7] K. Schmidt, *Recurrence of cocycles and stationary random walks*, author PDF https://www.mat.univie.ac.at/~kschmidt/Publications/keane061228.pdf; actual Definition 1 uses positive-time liminf and Theorem 3 states recurrence for integrable real cocycles exactly when mean zero under ergodic probability-preserving automorphisms. This supplies the no-finite-variance critical product argument.

Exact He primary, earlier source and current searches were checked. The new result concerns the weaker random law classes (2)–(3), not the already solved bounded-ratio classes. Independent cold and final current-priority gate requested.
