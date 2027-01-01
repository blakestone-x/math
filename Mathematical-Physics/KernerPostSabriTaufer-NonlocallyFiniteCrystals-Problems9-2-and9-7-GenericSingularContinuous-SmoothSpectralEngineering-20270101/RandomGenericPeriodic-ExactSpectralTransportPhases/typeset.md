# Random, generic and periodic long-range crystals: spectral types, dispersion, and exact transport phases

Blake Stone — 1 January 2027

## Abstract

We answer Kerner–Post–Sabri–Täufer Problems 9.3 and 9.4 for the specified random and generic binary \(k^{-2}\) one-vertex crystals. For i.i.d. nondegenerate bounded nonnegative hopping multipliers and for a residual set of binary multipliers in their product topology, the spectrum is purely absolutely continuous, motion has a non-atomic asymptotic velocity law and ballistic position moments, and the full \(\ell^1\to\ell^\infty\) dispersive norm tends to zero. More generally this holds at every decay exponent \(p>3/2\). For \(1<p<3/2\), random crystals still have purely absolutely continuous spectrum and uniform dispersion, but their point-start second moment is infinite at every nonzero time. Their typical spatial scale is exactly \(t^{2/(2p-1)}\): the disorder-averaged position law and the quenched path law in probability over disorder converge to a symmetric stable law of index \(2p-1\), with explicit constant. At the critical exponent \(p=3/2\) the exact typical scale is \(t\sqrt{\log t}\) with a Gaussian limit; the critical spectral-type and uniform-dispersion questions are left unresolved. For periodic multipliers at exponent two we give the full spectral and dispersion classification, including the exact limsup of the dispersive norm in the exceptional piecewise-affine regime. This settles the periodic part of Problem 9.5 (including finite-alphabet Bohr almost periodic multipliers) and makes substantial progress on Problem 9.6 without claiming the critical spectral classification.

## 1. Model, primary source and results

Kerner, Post, Sabri and Täufer [1], arXiv:2411.14965, actual §9, pp.34–35, pose Problem 9.3 for random i.i.d. \(c_k\in[0,1]\) with symmetric hopping \(w(\pm k)=c_k/k^2\); Problem 9.4 for generic \(c\in\{0,1\}^{\mathbb N}\) in the product topology; Problem 9.5 for periodic/almost periodic finite-alphabet coefficient sequences; and Problem 9.6 for power-law decay \(k^{-p}\), \(p\ge1\). Their examples at exponent two exhibit ballistic dispersive, ballistic nondispersive, and partly flat regimes. Their Theorem 6.3 gives a regularity/derivative sufficient condition for pure AC spectrum; Proposition 7.1 and Corollary 7.7 discuss position moments/ballistic transport. We use exact scalar Fourier mechanics and prove new random/generic and periodic classifications rather than claim these antecedents as novel. Leclerc–Sabri–Sahlsten [2] show arbitrarily fast dispersion for lacunary long-range crystals, and discuss the scalar position-domain Sobolev mechanism; He [3] gives a general position-domain rigidity theorem and answers Problem 9.8. We do not claim those results as new. Our separate companion [4] answers Problem 9.2 in the full scalar Wiener cone, a different topology from the fixed-decay product class here.

For a nonnegative bounded coefficient sequence \(c=(c_k)_{k\ge1}\) and \(p>1\), set
$$
h(\theta)=2\sum_{k\ge1}\frac{c_k}{k^p}\cos(k\theta),\quad
(H\psi)(n)=\sum_{k\ne0}\frac{c_{|k|}}{|k|^p}\psi(n-k),\quad
\theta\in\mathbb R/(2\pi\mathbb Z).
\tag{1}
$$
The normalized Haar measure is \(m=d\theta/(2\pi)\). Fourier transform \(\widehat\psi(\theta)=\sum_n\psi(n)e^{in\theta}\) maps \(H\) to multiplication by \(h\). Its spectrum is the range of the continuous symbol and its type is determined by the spectral probability measure \(\nu=h_*m\) of \(\delta_0\); all other spectral measures are dominated by it. Adding a common potential constant or changing to the free Laplacian shifts/reflects the symbol and has no effect on spectral type, dispersion, or symmetric limit laws. The position operator \(X\) multiplies by \(n\); write \(\mathcal P_{t,\psi}\) for the probability measure on the integers with masses \(|(e^{-itH}\psi)(n)|^2\), for normalized \(\psi\in\ell^2\). Its dilation by a positive scale is the position law at that scale. The dispersive norm equals
$$
\mathcal D(t)=\|e^{-itH}\|_{\ell^1\to\ell^\infty}
=\sup_{n\in\mathbb Z}|K_t(n)|,\qquad
K_t(n)=\int e^{-ith(\theta)}e^{-in\theta}\,dm(\theta).
\tag{2}
$$
We use the convention of finite second position moment for RMS ballistic growth. Infinite second moment does not itself determine the typical spatial scale.

**Theorem A (random source 9.3 and power-law 9.6).** Assume the \(c_k\) are independent with a common nondegenerate probability law on \([0,1]\), mean \(b\), variance \(\sigma^2>0\). Then almost surely the graph is connected and nonlocally finite.

1. For \(p>3/2\), almost surely \(h\in H^1(\mathbb T)\), \(h'\ne0\) almost everywhere, the law of \(h'(\theta)\) under Haar measure is nonatomic, the spectrum is pure AC, and \(\mathcal D(t)\to0\). For every normalized initial state \(\psi\), the law of \(X/t\) converges weakly to the pushforward of \(|\widehat\psi|^2m\) by \(-h'\). For every nonzero \(\psi\) of finite second position moment, the limiting RMS coefficient is finite and strictly positive:
$$
\lim_{t\to\infty}\frac{\|Xe^{-itH}\psi\|}{t}=\|h'\widehat\psi\|_{L^2(m)}.
\tag{3}
$$
2. For \(1<p<3/2\), almost surely the spectral type is pure AC and \(\mathcal D(t)\to0\), but \(\|Xe^{-itH}\delta_0\|=\infty\) at every \(t\ne0\).
3. For \(1<p<3/2\), let \(\alpha=2p-1\), \(a_t=t^{2/\alpha}\) and
$$
I_p=\int_0^\infty u^{-2p}\sin^2(u/2)\,du.
$$
For each fixed deterministic normalized \(\psi\), its quenched law of \(X/a_t\) converges weakly **in probability over disorder**, and its disorder-averaged law converges weakly, to the deterministic symmetric stable probability law with characteristic function
$$
\exp(-4\sigma^2 I_p |s|^\alpha).
\tag{4}
$$
4. At \(p=3/2\), the same assertions of weak convergence in probability and disorder-averaged weak convergence hold for \(a_t=t\sqrt{\log t}\) and the Gaussian limit \(N(0,2\sigma^2)\). The point-start second position moment is almost surely infinite at every nonzero time here as well. We leave the critical spectral type and uniform dispersion unresolved.

In (3) the claim about all initial states holds on one event of probability one. In (4) and its critical counterpart, each fixed deterministic state is allowed; we do not assert quenched almost-sure convergence over disorder or growing families of states. In particular these limiting laws describe typical propagation even when second moments are divergent. The \(p>3/2\) theorem includes the exact source's uniform and Bernoulli models at \(p=2\) and any other nondegenerate distribution on the stated interval. For \(p=1\) nondegenerate nonnegative iid hopping does not have summable total hopping almost surely, so it is not a bounded crystal of the specified type.

**Theorem B (source 9.4).** For every fixed \(p>3/2\), in \(\{0,1\}^{\mathbb N}\) with the product topology there is a dense \(G_\delta\) set of sequences for which all the conclusions of A.1 hold, with connected nonlocally finite graph. In particular this solves the source's exact \(p=2\) binary-product-topology question.

**Theorem C (periodic source 9.5).** Suppose \(p=2\), \(c_k\) is a nonnegative periodic sequence on the *positive* integers of period \(q\), not identically zero. Write its finite Fourier expansion
$$
c_k=\sum_{l=0}^{q-1} b_l e^{2\pi i lk/q},\qquad b_{q-l}=\overline{b_l}.
\tag{5}
$$
Exactly one of the following regimes occurs.

* If \(c_q>0\) or some \(b_l\) is nonreal, the spectrum is pure AC, the velocity law of \(h'\) is absolutely continuous, every normalized state has the weak ballistic velocity law in A.1, every nonzero finite-second-moment state has positive ballistic RMS coefficient, and \(\mathcal D(t)\to0\).
* If \(c_q=0\) and every \(b_l\) is real, the symbol is continuous piecewise affine with knots \(2\pi j/q\). On open arcs \(I_j\) between successive knots write \(h(\theta)=s_j\theta+d_j\), using representatives in \([0,2\pi]\). Slopes and intercepts are determined explicitly by (5) and formula (23) below. The spectral measure has precisely atoms from the arcs with \(s_j=0\) (adding together equal plateau values), and its AC density is the sum of uniform-image densities of the nonflat arcs. There is no SC component. The velocity law is the finite discrete slope law (with sign for \(X/t\)); every state with finite second moment satisfies (3), positive unless its Fourier amplitude is supported on flat arcs. In particular every nonzero finitely supported state has a positive coefficient. If \(q_s=\sum_{j:s_j=s}m(I_j)\), then
$$
\limsup_{t\to\infty}\mathcal D(t)=\max_s q_s>0.
\tag{6}
$$

The first alternative includes asymmetric periods even though the hopping is extended evenly to negative integers. A real sequence's period on the positive indices need not itself extend symmetrically; the criterion accounts for both possibilities. A finite-alphabet sequence which is almost periodic in the ordinary uniform Bohr sense is actually periodic: any almost period of uniform tolerance less than the minimal nonzero alphabet gap is an exact period, and relative density supplies a positive one. Thus C also classifies that finite-alphabet Bohr interpretation of 9.5. We do not claim a classification for nonperiodic uniformly recurrent symbolic sequences or other weaker meanings of “almost periodic.”

## 2. Fourier position law and regular-symbol criteria

For all normalized \(\psi\) and any \(a>0\), the characteristic function of its law of \(X/a\) is
$$
\mathcal F_{t,\psi}(s;a)=\int
\overline{\widehat\psi(\theta)}\,\widehat\psi(\theta+s/a)
\exp\{it[h(\theta)-h(\theta+s/a)]\}\,dm(\theta).
\tag{7}
$$
This is immediate from \(e^{isX/a}\) becoming translation by \(s/a\), with periodic coordinates. When \(a\to\infty\), the difference between (7) and the same integral with \(|\widehat\psi(\theta)|^2\) in front tends to zero uniformly in the phase, by translation continuity in \(L^2\) and Cauchy–Schwarz.

For \(p>3/2\), (1) belongs to \(H^1\) for every bounded sequence, since \(\sum_k k^{2-2p}<\infty\). In one dimension an \(H^1\) function has an absolutely continuous representative, here the continuous symbol itself. At almost every \(\theta\) it is differentiable. In (7) put \(a=t\); dominated convergence with \(|\widehat\psi|^2\) gives the weak law of velocity \(-h'\) (Lévy continuity theorem). If \(\psi\) has finite second moment, \(\widehat\psi\in H^1\subset L^\infty\); the Sobolev product and chain rules give
$$
\partial_\theta(e^{-ith}\widehat\psi)
=e^{-ith}(\widehat\psi'-it h'\widehat\psi).
$$
Parseval proves (3) by dividing by \(t\). The coefficient is positive for every nonzero \(\psi\) in this class if \(h'\ne0\) almost everywhere.

If \(h'\ne0\) a.e., the scalar area formula for an absolutely continuous function implies pure AC spectrum. One way to justify the assertion without any inverse regularity assumption is the area formula on countably many Lipschitz restrictions of the differentiable function (or the one-dimensional AC area formula): integrating \(|h'|\) over the inverse image of a null set gives zero, hence that inverse image has measure zero when \(|h'|>0\) a.e. Purity for all spectral measures follows from dominance by the point spectral measure in Section 1.

For uniform dispersion, suppose the Haar pushforward by \(h'\) is nonatomic. Apply weak velocity convergence to \(\delta_0\). If \(\sup_n|K_t(n)|\) does not tend to zero, a sequence \(t_j\to\infty\), \(n_j\) contributes masses \(|K_{t_j}(n_j)|^2\ge\eta>0\) at points \(n_j/t_j\) of weakly convergent probability measures. Tightness forces these points to remain bounded after passing to a subsequence, with limit \(x\). For any closed interval about \(x\), all sufficiently late such masses lie in it, so the Portmanteau inequality gives limiting interval mass at least \(\eta\); shrinking to \(x\) contradicts nonatomicity. This proves dispersion. It is a weak convergence argument, requiring no quantitative oscillatory integral estimate.

For any continuous real scalar symbol, \(e^{-ith}\in H^1\) at one nonzero time implies \(h\in H^1\), by continuous local inverse branches of the exponential and the Sobolev chain rule on a finite coordinate cover, patched by partition of unity; the forward implication is also the chain rule. This is the scalar position-domain mechanism credited to [2,3]. Hence \(h\notin H^1\) gives \(\|Xe^{-itH}\delta_0\|=\infty\) at every nonzero time. We will use this to complement, not replace, the exact transport laws.

## 3. IID random velocities above the Sobolev threshold

We first record a useful elementary atomlessness lemma. Let \(Y_k\) be independent copies of a nondegenerate bounded real random variable. If a convergent independent-series expression has infinitely many nonzero deterministic coefficients, its law is nonatomic. We only need convergence almost surely after subtracting mean terms, with an independent tail for every prefix.

To prove the lemma, choose two separated disjoint ordered intervals, each of positive probability under the common law. Represent the law as a mixture with a component of some mass \(a>0\) that is an equal-probability mixture of the conditional laws on those two intervals (choose equal submasses of the original distribution), and the residual law. For each nonzero coefficient in the first \(N\) terms, sample independently whether it comes from this component, then condition on these selections and on independent lower and upper draws from the two intervals for each selected term, leaving a fair coin choosing the draw. Reorient the coin if the coefficient is negative. Conditional on these choices, changing any of the selected coins from lower to upper strictly increases the sum. Any level set in the resulting Boolean cube is an antichain, hence contains at most \(\binom{M}{\lfloor M/2\rfloor}\) points when \(M\) coins remain. This is Sperner's bound, obtained by counting random maximal chains, each intersecting an antichain at most once. The maximum atom is therefore at most \(C/\sqrt{M+1}\) conditionally. The number \(M\) among the growing nonzero prefix tends to infinity in probability (indeed almost surely by the strong law), so the unconditional maximum atom tends to zero by dominated convergence. Adding the independent tail cannot increase the maximum atom. This proves the assertion, including discrete Bernoulli distributions.

Now fix \(p>3/2\). The derivative series of (1) has deterministic mean part
$$
-2b\sum_{k\ge1}\frac{\sin(k\theta)}{k^{p-1}},
$$
convergent for \(\theta\not\equiv0\) by Dirichlet's test, and centered independent part converging almost surely at each fixed \(\theta\) by square-summability of its variances. This agrees almost everywhere, jointly in disorder and coordinate, with the \(H^1\) derivative: the Fourier partial sums converge in \(H^1\) uniformly over bounded coefficient sequences, while their pointwise derivative limit exists on product-full measure by Fubini (one may use an \(L^2\)-convergent subsequence on the product space to identify the limits).

Except for \(\theta\in\{0,\pi\}\) there are infinitely many nonzero sine coefficients. The lemma shows that \(h'(\theta)\) is nonatomic for each such fixed \(\theta\). Fubini implies \(h'\ne0\) a.e. almost surely. Also for almost every pair \((\theta,\varphi)\), \(\sin(k\theta)-\sin(k\varphi)\ne0\) for infinitely many \(k\), e.g. when neither is a multiple of \(\pi\) and their sum/difference are not multiples of \(2\pi\), the Cesàro mean of its square is one by geometric sums. The same lemma for the derivative difference implies
$$
\mathbb P[h'(\theta)=h'(\varphi)]=0\quad\text{for a.e. }(\theta,\varphi).
$$
Fubini then yields that almost surely the pair-equality set has measure zero; this is equivalent to the law of \(h'\) under Haar measure being nonatomic. Section 2 proves all the spectral and dynamical conclusions of A.1.

For connectivity, \(\mathbb P(c_k>0)>0\); disjoint consecutive pairs of indices have a fixed positive chance of both being active. Infinitely many such pairs occur almost surely by independence and Borel–Cantelli. Any one consecutive pair generates \(\mathbb Z\), and infinitely many nonzero indices also ensure nonlocal finiteness. This argument holds for every \(p>1\).

## 4. Binary product topology

For fixed \(p>3/2\) the map \(c\mapsto h'\) from \(\{0,1\}^{\mathbb N}\) into \(L^2\) is continuous: agreement on the first \(M\) indices bounds the squared tail norm by a constant times \(\sum_{k>M} k^{2-2p}\to0\). Hence \(c\mapsto(h')_*m\) is weakly continuous (convergence in \(L^2\) implies convergence in measure, and pushforwards converge weakly). The condition \(h'\ne0\) a.e. is \(G_\delta\): for instance use the upper semicontinuous map from the velocity law to its mass at the closed singleton zero. Similarly nonatomicity of the velocity law is \(G_\delta\), using its product diagonal mass as in [4]. Both conditions are dense, simultaneously: every cylinder contains a sequence of finite support, not all zero, whose symbol and derivative are nonconstant real analytic trigonometric polynomials. Such a derivative has zero sets and all level sets null. The product space is compact and Baire. Infinite active weights are residual by the open dense condition to have a one past each fixed index. The open condition that some consecutive pair is active is dense (add a pair beyond any prescribed prefix). These give connectedness/nonlocal finiteness in the residual class. Now Section 2 proves B. This genericity differs from [4]'s full Wiener cone, which allows arbitrary small positive spikes at arbitrary frequencies instead of a fixed decay envelope.

## 5. Rough random crystals: local-time criterion

We prove the pure AC and uniform dispersion assertions of A.2. This proof requires only bounded iid nondegenerate laws and does not rely on Gaussian coefficients. Classical local-time theory of random Fourier series, including Gaussian and symmetric-stable coefficient laws, is an important antecedent (Berman [5]); our compact-interior estimate is for the bounded nonnegative iid cosine coefficients in [1], including Bernoulli, and is also used for increments to obtain uniform quantum dispersion.

For the common variable \(c\), its characteristic function satisfies
$$
|\mathbb E e^{iu c}|\le e^{-c_0 u^2}
\quad\text{when }|u|\le u_0
\tag{8}
$$
for some constants \(c_0,u_0>0\). Indeed the squared modulus is \(\mathbb E\cos(u(c-c'))\) for an independent copy \(c'\), and \(1-\cos z\ge c z^2\) uniformly for sufficiently small \(|z|\); the variance of \(c-c'\) is strictly positive. We can decrease \(u_0\) and use \(1-x\le e^{-x}\) to get (8).

Fix a compact interval \(J\subset(0,\pi)\), let \(x,y\in J\) be distinct, and set \(\delta=|x-y|\). For an integer \(K\ge C_J/\delta\), elementary geometric sums give
$$
\sum_{k=K}^{2K}(\cos(kx)-\cos(ky))^2
=K+1+O_J(1+1/\delta)\ge K/2
\tag{9}
$$
by enlarging \(C_J\). For the identity, expand two cosine squares and their product: frequencies \(2x,2y,x+y\) stay uniformly away from \(0\) modulo \(2\pi\) on this compact interval, whereas the geometric sum of frequency \(x-y\) is \(O(1/\delta)\). This proves (9) uniformly even for pairs approaching the diagonal. The coefficient of \(c_k\) in \(h(x)-h(y)\) is \(2 k^{-p}(\cos kx-\cos ky)\). On the block its absolute value is at most \(4K^{-p}\), and the squared sum is at least \(c K^{1-2p}\).

For each \(t\in\mathbb R\) choose integer
$$
K=\left\lceil\max\{C_J/\delta,C_1|t|^{1/p},1\}\right\rceil
$$
with \(C_1\) large enough that all block characteristic arguments are within \([-u_0,u_0]\). Independence and (8) bound the characteristic function of the *whole* difference by that of the block in modulus (all remaining factors have modulus at most one, and the series is absolutely convergent):
$$
|\mathbb E e^{it(h(x)-h(y))}|\le
\exp[-c\,t^2K^{1-2p}].
\tag{10}
$$
For \(|t|\le\delta^{-p}\), \(K\le C'_J/\delta\) and (10) gives Gaussian upper bound \(\exp[-c_J t^2\delta^{2p-1}]\); for \(|t|>\delta^{-p}\), \(K\le C'_J(1+|t|^{1/p})\), giving a bound \(\exp[-c_J|t|^{1/p}]\) for \(|t|\) above a fixed threshold, with the remaining bounded range handled by one. Thus
$$
\int_{\mathbb R}|\mathbb E e^{it(h(x)-h(y))}|dt
\le C_J(1+\delta^{-(p-1/2)}).
\tag{11}
$$
The right side is integrable over \(J\times J\) exactly in the range \(p<3/2\) being considered. If \(\nu_{\omega,J}\) denotes the finite pushforward of restricted Haar measure on \(J\) by \(h\), then by Fubini
$$
\mathbb E\int_{\mathbb R}|\widehat{\nu_{\omega,J}}(t)|^2dt
\le \int_J\int_J\int_{\mathbb R}
 |\mathbb E e^{it(h(x)-h(y))}|dt\,dm(x)dm(y)<\infty.
\tag{12}
$$
We use the classical Plancherel implication: a finite measure whose Fourier transform is in \(L^2(\mathbb R)\) has an \(L^2\) density (apply Plancherel to a Gaussian smoothing and weak/strong \(L^2\) convergence of its transforms, then identify the weak measure limit). Thus each such restricted pushforward is AC almost surely. Cover \((0,\pi)\) by countably many compact subintervals, use even reflection and ignore the null endpoints. The full pushforward \(\nu\) is AC almost surely. This proves pure AC of the operator. No \(L^2\) density of the entire untruncated pushforward across endpoints is asserted.

To prove *uniform* dispersion we apply the same criterion to increments. Fix \(u\not\equiv0\pmod{2\pi}\), and define
$$
h_u(x)=h(x+u)-h(x)=-4\sum_{k\ge1}c_k k^{-p}
\sin(ku/2)\sin(k(x+u/2)).
$$
For distinct \(x,y\) in a sufficiently small local interval, the coefficient of \(c_k\) in \(h_u(x)-h_u(y)\) is
$$
-8 k^{-p}\sin(ku/2)\cos(k(x+y+u)/2)\sin(k(x-y)/2).
\tag{13}
$$
Choose any center \(x_0\) outside the finitely many exceptional points \(2x_0+ju\equiv0\pmod{2\pi}\) for \(j=0,1,2\). A sufficiently small closed interval \(J\) about that center has \(|x-y|<\frac14\operatorname{dist}(u,2\pi\mathbb Z)\), and all frequencies
$$
x+y+u+\eta u+\eta'(x-y),\qquad \eta,\eta'\in\{-1,0,1\}
$$
stay uniformly away from multiples of \(2\pi\) for \(x,y\in J\), by their values at \(x=y=x_0\). In particular \(J\) has length \(<\pi\). Expanding the product of three squared trigonometric functions in (13), its unweighted squared-factor sum over the block is
$$
\begin{split}
&\sum_{k=K}^{2K}\sin^2(ku/2)\cos^2(k(x+y+u)/2)\sin^2(k(x-y)/2)\\
&\hspace{20mm}=\tfrac18(K+1)+O_{J,u}(1+1/|x-y|).
\end{split}
\tag{14}
$$
Indeed it is \(1/8\) times the expanded product of \(1-\cos ku,\ 1+\cos k(x+y+u),\ 1-\cos k(x-y)\). Every nonconstant geometric sum is bounded uniformly by the displayed nonresonance or that of \(u,u\pm(x-y)\), except the frequency \(x-y\) bounded by \(C/|x-y|\). Thus (14) is \(\ge cK\) for \(K\ge C_{J,u}/|x-y|\). The squared coefficient lower bound and maximum coefficient upper bound in (13) are exactly of the same scale as (9). Repeating (10)–(12) gives that the pushforward on this interval by \(h_u\) is AC almost surely. Countably many such intervals cover all circle points except the finitely many exceptional centers. Hence for each fixed \(u\ne0\) the full pushforward by \(h_u\) is AC almost surely.

Consequently for a.e. \(u\) and almost every realization in the joint product sense,
$$
C_t(u)=\int e^{-it[h(\theta+u)-h(\theta)]}dm(\theta)\to0\quad(t\to\infty)
\tag{15}
$$
by Riemann–Lebesgue. The event of convergence is jointly measurable, since one can test rational times (uniform continuity in \(t\) follows from the deterministic bound \(\|h\|_\infty\le2\sum k^{-p}\)). Fubini gives, on one probability-one disorder set, convergence for almost every \(u\). Since \(|C_t|\le1\), dominated convergence yields \(\int|C_t(u)|dm(u)\to0\). The exact identity
$$
|K_t(n)|^2=\int C_t(u)e^{-inu}dm(u)
$$
follows by changing variables in the double integral, or by the Fourier autocorrelation formula. Thus \(\sup_n|K_t(n)|^2\le\int|C_t|dm\to0\). This establishes full uniform dispersion rather than only decay of each fixed matrix element.

Finally, for all \(1<p\le3/2\), \(h\notin H^1\) almost surely. Choose \(a>0\) with \(\mathbb P(c_k\ge a)>0\). By the strong law, each sufficiently late dyadic block has a positive fixed fraction of indices with \(c_k\ge a\). Its contribution to \(\sum k^{2-2p}c_k^2\) is bounded below by \(c 2^{j(3-2p)}\); the sum diverges, including the equal-exponent case. Parseval and the domain criterion of Section 2 establish the point-state infinite moments in A.2 and A.4. The same positive fraction argument shows non-summability at \(p=1\). This does not preclude a nontrivial finite typical scaling, proved next.

## 6. Exact random superballistic spatial scales, including the critical exponent

We give the proof simultaneously for \(1<p<3/2\) and \(p=3/2\), with the scales in A.3–4. Let \(\delta=s/a_t\) for fixed real \(s\). The \(s=0\) characteristic is trivially one, so take \(s\ne0\). For each fixed \(\theta\not\equiv0\), the mean symbol
$$
\mathbb E h(\theta)=2b\sum_{k\ge1}\cos(k\theta)/k^p
$$
is \(C^1\) locally away from zero by termwise differentiation and uniform Dirichlet convergence of its sine series on compact intervals. Thus the mean increment times \(t\) is \(O_\theta(t|\delta|)\to0\) on both scales. Write \(\xi_k=c_k-b\), independent bounded centered with variance \(\sigma^2\). The centered increment is
$$
h(\theta+\delta)-h(\theta)-\mathbb E[h(\theta+\delta)-h(\theta)]
=-4\sum_{k\ge1}\xi_k k^{-p}\sin(k\delta/2)\sin(k\theta+k\delta/2).
\tag{16}
$$
The maximum absolute coefficient of \(\xi_k\) after multiplication by \(t\) is \(O(t|\delta|)\to0\), since for \(k\le1/|\delta|\) the bound is \(C t|\delta| k^{1-p}\le Ct|\delta|\) and for \(k>1/|\delta|\) it is \(Ct|\delta|^p\). Its variance after multiplication by \(t\) is
$$
8\sigma^2 t^2\sum_{k\ge1} k^{-2p}\sin^2(k\delta/2)
-8\sigma^2 t^2\sum_{k\ge1} k^{-2p}\sin^2(k\delta/2)\cos(2k\theta+k\delta).
\tag{17}
$$

For \(1<p<3/2\), ordinary Riemann sums, with integrable bounds \(u^{2-2p}/4\) near zero and \(u^{-2p}\) at infinity, give
$$
\sum_{k\ge1} k^{-2p}\sin^2(k\delta/2)
\sim |\delta|^{2p-1} I_p .
\tag{18}
$$
The oscillatory sum in (17) is \(o(|\delta|^{2p-1})\) for fixed \(\theta\notin\{0,\pi\}\). To check it, first restrict \(k|\delta|\) to a compact interval \([\varepsilon,R]\) strictly inside \((0,\infty)\); the normalized sum there is \(|\delta|\sum f(k|\delta|)e^{ik(2\theta+\delta)}\), where \(f(u)=u^{-2p}\sin^2(u/2)\) has bounded variation on that compact interval. Summation by parts with the bounded geometric partial sums gives \(O_{\varepsilon,R,\theta}(|\delta|)\). The excluded tails are uniformly small by the same integrable Riemann bounds as in (18), first letting \(\delta\to0\) and then \(\varepsilon\downarrow0,R\uparrow\infty\). Identical reasoning applies when the oscillatory phase coefficient approaches any fixed nonzero angle modulo \(2\pi\).

For \(p=3/2\), use \(\sin^2(k\delta/2)=k^2\delta^2/4+O(k^4\delta^4)\) for \(k\le1/|\delta|\), with the remaining \(k^{-3}\) tail \(O(\delta^2)\). This gives
$$
\sum_{k\ge1} k^{-3}\sin^2(k\delta/2)
=\frac{\delta^2}{4}\log(1/|\delta|)+O(\delta^2).
\tag{19}
$$
For the oscillatory version the same expansion reduces the leading term to \(\delta^2/4\sum_{k\le1/|\delta|}e^{ik\omega}/k\), bounded by \(O_\omega(\delta^2)\) via summation by parts when \(\omega\) stays away from zero modulo \(2\pi\). Both error and tail remain \(O(\delta^2)\). Thus this is negligible relative to \(\delta^2\log(1/|\delta|)\).

Using \(a_t=t^{2/(2p-1)}\) in (18) or \(a_t=t\sqrt{\log t}\) in (19), the variance in (17) tends for almost every fixed \(\theta\) to \(8\sigma^2 I_p |s|^{2p-1}\) or \(2\sigma^2 s^2\) respectively. The characteristic function of the centered increment times \(t\) tends to that of the corresponding centered Gaussian, at argument one: for each small coefficient \(z\), \(\mathbb E e^{iz\xi_k}=1-\sigma^2 z^2/2+O(|z|^3)\) uniformly by boundedness, and in the product over all \(k\) the cubic error sum is bounded by the maximum coefficient times the squared coefficient sum, which tends to zero. Taking logarithms for sufficiently small coefficients is legitimate since each factor is close to one, and squared summability plus this estimate identifies their infinite product (or pass from finite prefixes). The deterministic mean contribution tends to zero as shown above. Therefore, for almost every fixed \(\theta\),
$$
\mathbb E e^{it[h(\theta)-h(\theta+\delta)]}\to
L(s):=
\begin{cases}
\exp(-4\sigma^2 I_p |s|^{2p-1}),&1<p<3/2,\\
\exp(-\sigma^2 s^2),&p=3/2 .
\end{cases}
\tag{20}
$$
The integral \(I_p\) is finite and positive by the bounds in (18); equivalently \(4\sigma^2 I_p=\pi\sigma^2/[\Gamma(2p)\sin(\pi(2p-1)/2)]\) by the standard cosine-integral identity, although no special function evaluation is needed for the theorem. The limit \(L\) is the claimed stable/Gaussian characteristic function. Integrating (20) against \(|\widehat\psi|^2dm\), with the translation error from (7), proves annealed characteristic convergence and hence annealed weak convergence.

We prove convergence in probability of the conditional position laws, not merely annealed convergence. For almost every pair \((\theta,\varphi)\), their sum and difference are nonzero modulo \(2\pi\), and neither angle belongs to the exceptional set above. The centered increment covariance for the two fixed coordinates, both with shift \(\delta\), is a linear combination (factor \(8\sigma^2\)) of sums
$$
\sum_{k\ge1} k^{-2p}\sin^2(k\delta/2)\cos(k(\theta-\varphi)),
\qquad
\sum_{k\ge1} k^{-2p}\sin^2(k\delta/2)\cos(k(\theta+\varphi+\delta)).
$$
The same oscillatory arguments after (18) and (19) show each is \(o(t^{-2})\). Indeed the phase coefficients stay away from zero and the nonoscillatory main scale is \(O(t^{-2})\). Applying the same independent-array expansion to the difference of the centered increments at \(\theta,\varphi\), the maximum coefficient still tends to zero and the variance tends to the sum of their separate limiting variances. Their deterministic means vanish. Hence
$$
\mathbb E\left[e^{it(h(\theta)-h(\theta+\delta))}
\overline{e^{it(h(\varphi)-h(\varphi+\delta))}}\right]
\longrightarrow |L(s)|^2 .
\tag{21}
$$
Dominated convergence on the product measure weighted by \(|\widehat\psi(\theta)|^2|\widehat\psi(\varphi)|^2\) proves that the random conditional characteristic function in (7) converges to \(L(s)\) in \(L^2\) over disorder. The phase-independent translation error tends to zero deterministically. This proves convergence in probability of conditional characteristic functions at each fixed \(s\).

For clarity, this implies weak convergence in probability of the random probability measures. Along any sequence \(t_j\to\infty\), the annealed laws are tight by their established weak convergence. Their tightness implies tightness of the laws of the random probability measures in the weak topology on \(\mathcal P(\mathbb R)\): for each small \(\eta>0\) choose increasing \(R_l\) with expected mass outside \([-R_l,R_l]\) uniformly \(\le\eta 2^{-l} a_l\), where \(a_l\downarrow0\). Markov and a union bound put all but \(\eta\) probability on a uniformly tight closed family satisfying mass outside these closed intervals \(\le a_l\), closed by Portmanteau on the open complements. This family is compact by Prokhorov's theorem. For any subsequential distributional limit of these random measures, evaluation of the characteristic function at each rational \(s\) is a bounded continuous functional of the measure, and (21) shows it equals \(L(s)\) almost surely. Countably many rational evaluations and continuity of characteristic functions force that random measure to be identically the deterministic target law. Thus the random measures converge in distribution to a constant measure, equivalently in probability in the metrizable weak topology. This proves A.3–4.

The scale \(a_t/t\to\infty\) in both cases and the target laws have no atom at zero. In particular for every fixed \(M\), the annealed mass in \(|X|\le Mt\) tends to zero, and the conditional mass there tends to zero in probability. This follows directly by first bounding the interval in the scaled law by any fixed neighborhood of zero and then shrinking it. It is a typical superballistic statement stronger than infinite second moments alone.

## 7. Exact periodic classification at exponent two

We now prove Theorem C, using period \(q\) of positive indices and the expansion (5). Write the angular variable as \(\theta=2\pi x\) so \(x\in[0,1]\), and set
$$
\widetilde h(x)=h(2\pi x)=2\sum_{k\ge1}c_k\cos(2\pi kx)/k^2 .
$$
Its derivative in \(x\) is the \(L^2\)-convergent sine series \(-4\pi\sum c_k\sin(2\pi kx)/k\). Define \(L(x)=\sum_{k\ge1}e^{2\pi i kx}/k\) for \(x\notin\mathbb Z\). Abel summation or the logarithm of \(1-re^{2\pi ix}\), followed by \(r\uparrow1\), gives
$$
L(x)=-\log(2|\sin\pi x|)+i\pi(1/2-\{x\}).
\tag{22}
$$
Dirichlet convergence is uniform on compact sets avoiding integer angles. By finite expansion (5), on every knot-free arc of the \(x\)-circle,
$$
\begin{split}
\widetilde h'(x)
&=-4\pi\operatorname{Im}\sum_{l=0}^{q-1} b_lL(x+l/q)\\
&=-4\pi^2\sum_l\operatorname{Re} b_l(1/2-\{x+l/q\})
  +4\pi\sum_l\operatorname{Im} b_l\log(2|\sin\pi(x+l/q)|).
\end{split}
\tag{23}
$$
These local continuous derivatives coincide with the \(H^1\) derivative; integrate on the intervals or pass through Fourier partial sums locally. They are real analytic on each knot-free arc. Differentiating there gives
$$
\widetilde h''(x)=4\pi^2\left[c_q+\sum_{l=0}^{q-1}\operatorname{Im} b_l\cot(\pi(x+l/q))\right].
\tag{24}
$$
Here \(\sum b_l=c_q\) by (5). The cotangent functions are meromorphic with distinct simple pole classes modulo one. If the expression in brackets vanishes identically on any open knot-free interval, the meromorphic identity theorem forces it to vanish identically away from its poles, and the residue at each distinct pole gives \(\operatorname{Im}b_l=0\). Then its constant term gives \(c_q=0\). Conversely those two conditions make (24) identically zero on all arcs.

The classification holds for every nontrivial period profile, even if its active steps have gcd greater than one; in the connected source class one simply restricts to gcd one. In the first regime of Theorem C, (24) is never identically zero on a knot-free interval, hence its zeros there are discrete. In particular \(\widetilde h'\) is nonconstant analytic there and every level set is discrete; its zero set is null and it pushes Haar measure to an AC measure, by analytic coordinate inversion away from zeros of (24), covering the finitely many arcs. The symbol itself pushes Haar measure to an AC measure for the same reason. Derivatives in \(\theta\) differ from those in \(x\) just by factors of \(2\pi\); the Section 2 criteria prove the weak and RMS velocity laws and uniform dispersion.

In the second regime, (23) is constant for all \(x\) in each knot-free arc, since the coefficient of \(x\) is \(\sum_l b_l=c_q=0\). Thus \(\widetilde h\), equivalently \(h\), is piecewise affine and continuous. Formula (23) gives \(s_j=(2\pi)^{-1}\widetilde h'(x)\) on the corresponding arc, and the intercept \(d_j\) is recovered by integrating these slopes with the continuous boundary value, or evaluating the absolutely convergent original Fourier series at either endpoint. The spectral contributions are exactly the pushforwards of Lebesgue on each affine arc: a plateau contributes an atom of mass \(m(I_j)\), a nonzero slope contributes on its image interval the density \(1/(2\pi|s_j|)\) in energy (endpoints irrelevant). The finite sum has no SC part; there is at least one nonflat arc because the nonzero hopping sequence makes \(h\) nonconstant. The weak velocity law is the discrete weighted slopes by Section 2, and the RMS identity is (3) as there. If \(\psi\) is nonzero and finitely supported, its Fourier transform is a nonzero trigonometric polynomial and cannot vanish on any open nonflat arc. Its coefficient is consequently positive. For general finite-moment states the exact condition of positivity is nonzero squared amplitude on the nonflat arcs.

It remains to prove the precise dispersion limsup (6). From (2) and piecewise affine form,
$$
K_t(n)=\frac1{2\pi}\sum_j e^{-itd_j}
\int_{I_j} e^{-i(ts_j+n)\theta}\,d\theta .
\tag{25}
$$
For any sequence \(t\to\infty\) and choice of integer \(n=n(t)\), if all \(|ts_j+n|\to\infty\), the integrals vanish by their elementary exponential primitive bound \(2/|ts_j+n|\). Otherwise pass to a subsequence on which at least one such denominator is bounded. At most one distinct slope can satisfy this along the same sequence, since differences of denominators for unequal slopes grow linearly with \(t\). All other slope-group contributions tend to zero, and the remaining group is bounded in absolute value by its total Haar length \(q_s\). This subsequence argument proves limsup at most \(\max_s q_s\), including arbitrary maximizing integers (the supremum need not be attained to choose approximate maximizers).

For the reverse, choose a maximizing slope \(s\). If \(s\ne0\), take times \(t_m=m/|s|\), integers \(n_m=-m\,\mathrm{sign}(s)\); then \(t_m s+n_m=0\). For these times the matching group in (25) equals \(\sum_{j:s_j=s}m(I_j)e^{-it_m d_j}\); all other slopes contribute \(o(1)\). The finite vector of phases has an arbitrarily large integer subsequence on which all phases tend to one by the simultaneous torus recurrence argument in [4, §5], or directly by compactness and differences of powers. Then the matching sum tends to \(q_s\). If \(s=0\), choose \(t_m=m,n_m=0\) and argue the same way. This proves equality in (6) and uniform nondispersion in exactly the exceptional regime. It recovers the known nondispersing examples of [1] at certain periodic patterns, and classifies every periodic pattern. The finite-alphabet Bohr assertion in Section 1 finishes Theorem C.

## 8. Boundaries and source attribution

The iid proof treats any nondegenerate bounded nonnegative common law, including Bernoulli and uniform, but no row-wise random environment or spatially nonperiodic operator: one random hopping profile is repeated at every vertex, exactly as in source [1]. Pure AC alone is not generally enough for uniform dispersion, as their explicit deterministic counterexamples show; our nonatomic velocity and increment arguments provide the additional property in the two random regimes. The critical \(p=3/2\) typical spatial law is nonetheless exact without spectral classification. Theorem B concerns the product topology and fixed decay; it is not in conflict with the generic singular-continuous theorem for the entire Wiener cone proved separately in [4]. Theorem C covers finite-alphabet ordinary Bohr almost periodicity by its exact equivalence to periodicity, but leaves nonperiodic symbolic uniformly recurrent sequences open. The source's \(p=1\) nonsummable iid model lies outside the stated bounded-operator framework; no critical nonsummable extension is inferred. We do not claim results about interactions, external disorder that changes site-to-site, or physical measurements.

## References

[1] Joachim Kerner, Olaf Post, Mostafa Sabri, Matthias Täufer, *The curious spectra and dynamics of non-locally finite crystals*, Comm. Math. Phys. (2025), DOI 10.1007/s00220-025-05346-x; https://arxiv.org/pdf/2411.14965 . Actual Theorem 1.1, Theorems 4.1 and 6.3, Proposition 7.1, Corollary 7.7, §9 Problems 9.3–9.6.

[2] Gaétan Leclerc, Mostafa Sabri, Tuomas Sahlsten, *Arbitrarily fast quantum dispersion in long-range crystals*, arXiv:2608.27326v2 (15 October 2026), https://arxiv.org/pdf/2608.27326v2 . Actual §1.5 position-moment Sobolev criterion for Weierstrass models, and arbitrary polynomial dispersion antecedent; not the dense iid random polynomial hopping profile considered here.

[3] Zixuan He, *Position-domain rigidity and the obstruction to universal subballistic crystal motion*, WRS-P005338-v1, https://worldresearchstate.com/research/papers/WRS-P005338/v/1/paper.pdf . Actual Theorems 1–2: general connected finite-motif obstruction to universal subballistic second moment and locally constant positive-coefficient Wiener examples. The position-domain criterion is antecedent; the typical scaling law here is a different dynamical assertion.

[4] Blake Stone, *Generic singular-continuous crystals and smooth spectral engineering: answers to Kerner–Post–Sabri–Täufer Problems 9.2 and 9.7*, 1 January 2027, immutable companion manuscript https://github.com/blakestone-x/math/blob/a6297726a4e217f710d4aad08c4ee9ff16d029fd/Mathematical-Physics/KernerPostSabriTaufer-NonlocallyFiniteCrystals-Problems9-2-and9-7-GenericSingularContinuous-SmoothSpectralEngineering-20270101/paper.md . The full scalar Wiener-algebra Baire class has a different topology; its generic spectral result is not reused as a novel result here.


[5] Simeon M. Berman, *Spectral conditions for local nondeterminism*, Stochastic Processes and their Applications 27 (1987), 73–84, DOI 10.1016/0304-4149(87)90006-8, https://www.sciencedirect.com/science/article/pii/0304414987900068 . Classical random-Fourier-series local-time antecedent; our bounded iid cosine increment estimates and their quantum-dispersion/typical transport consequences have the distinct stated scope.
