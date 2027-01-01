# Sharp almost-sure dispersion phases for random long-range crystals

Blake Stone — 1 January 2027

## Abstract

For the random periodic crystals of Kerner–Post–Sabri–Täufer, with i.i.d. bounded nondegenerate nonnegative multipliers and symmetric hopping \(c_k/k^p\), we prove an almost-sure uniform polynomial dispersive estimate for every \(p>1\). Its exponent is sharp for the entire rough and critical range \(1<p\le3/2\):
$$
\lim_{t\to\infty}\frac{-\log\|e^{-itH}\|_{\ell^1\to\ell^\infty}}{\log t}
=\frac{1}{2p-1}\quad\text{a.s.}
$$
Thus the formerly unresolved critical dispersion at \(p=3/2\) is settled with exact polynomial exponent \(1/2\). The rough spectral density of a point state is globally in fractional Sobolev spaces of explicit positive order; at the critical point the spectral measure is atomless, Rajchman, and every set of positive measure has Hausdorff dimension one. We do not decide its AC versus singular-continuous decomposition. A distinct smooth-disorder phase holds for every \(p>7/2\): almost surely the full dispersive norm is bounded above and below by positive multiples of \(t^{-1/3}\), because all curvature zeros of the scalar Floquet symbol are simple and at least one exists. The intermediate range is bounded but not fully classified. The high-moment isolated-coordinate argument works for arbitrary bounded nondegenerate common laws, including Bernoulli, and does not assume continuous coefficient densities.

## 1. Source, results and scope

Use the same one-vertex periodic operator as Kerner, Post, Sabri and Täufer [1], actual §9 Problems 9.3 and 9.6:
$$
h(\theta)=2\sum_{k\ge1}c_k k^{-p}\cos(k\theta),\qquad
K_t(n)=\frac1{2\pi}\int_0^{2\pi} e^{-ith(\theta)}e^{-in\theta}d\theta,\qquad
D(t)=\sup_{n\in\mathbb Z}|K_t(n)|.
\tag{1}
$$
Here \(c_k\) are independent copies of a nondegenerate random variable with values in \([0,1]\), and \(p>1\). The Fourier multiplier \(h\) gives the adjacency operator \(H\), and \(D(t)=\|e^{-itH}\|_{\ell^1\to\ell^\infty}\). The graph is connected and nonlocally finite almost surely (e.g. infinitely many disjoint pairs of consecutive indices are both active), as established in the companion [2]. The point spectral measure is \(\nu=h_*(d\theta/2\pi)\). The stationary hopping profile is random but repeated at each site, not spatial Anderson disorder.

The previous companion [2] determined pure AC spectrum and uniform dispersion for random \(p>1\) except \(p=3/2\), gave exact stable/Gaussian typical position scales for \(1<p\le3/2\), and a random/product-topology/periodic classification at \(p=2\). It left critical dispersion and spectral type open and did not give a sharp dispersive power. We strengthen precisely those aspects. Leclerc, Sabri and Sahlsten [3], actual arXiv:2608.27326v2, prove arbitrary polynomial dispersion in lacunary crystals, discuss the local-Hölder lower obstruction in Proposition 3.2, and provide weaker-regularity deterministic dispersion criteria. Their local-Hölder obstruction is \(D(t)\gtrsim t^{-1/\alpha}\) if the symbol is \(\alpha\)-Hölder at a point. The \(\ell^1\to\ell^\infty\) rates studied here concern the iid all-frequency power envelope, not their lacunary examples. The domain and point-moment obstruction of [3,4], including He's exact negative answer to source Problem 9.8, remains prior, not a novelty claim.

**Theorem A (uniform random dispersion and sharp rough exponent).** For each fixed \(p>1\), almost surely, for every \(\varepsilon>0\),
$$
D(t)=O_{\omega,p,\varepsilon}(t^{-1/(2p-1)+\varepsilon})
\quad(t\to+\infty).
\tag{2}
$$
For \(1<p\le3/2\), almost surely,
$$
\boxed{\displaystyle
\lim_{t\to\infty}\frac{-\log D(t)}{\log t}=\frac{1}{2p-1}.}
\tag{3}
$$
For \(p>3/2\) the deterministic lower bound \(D(t)\gtrsim t^{-1/2}\) from finite ballistic moments applies, so (2) is an explicit (not asserted sharp) bound for intermediate powers.

For \(1<p<3/2\) the point spectral measure \(\nu\) has a density in \(H^s(\mathbb R)\) for every \(0\le s<1/(2p-1)-1/2\), almost surely. Every other spectral measure is absolutely continuous by dominance. For \(p=3/2\), \(\nu\) is Rajchman, i.e. its Fourier transform tends to zero, is atomless, and for every \(0<a<1\) has finite Riesz \(a\)-energy. In particular every Borel set of positive \(\nu\)-mass has Hausdorff dimension one. These facts do not alone distinguish a full-dimensional singular-continuous measure from an absolutely continuous one, and we do not claim that remaining distinction solved.

**Theorem B (smooth random phase).** For each fixed \(p>7/2\), almost surely there exist random constants \(0<c<C<\infty\) and \(t_0\) such that
$$
\boxed{\displaystyle c t^{-1/3}\le D(t)\le C t^{-1/3}\quad(t\ge t_0).}
\tag{4}
$$
The symbol has a globally continuous second derivative, every zero of that derivative is simple (in a neighborhood where the third derivative exists), and there are finitely many such zeros with at least one. The proof works for any nondegenerate common law on \([0,1]\), even atomic ones. We do not assert the same curvature regularity at \(p=7/2\), or an exact intermediate phase for \(3/2<p\le7/2\). These statements concern asymptotics of a propagator in the stated idealized lattice model, not physical measurements.

## 2. Uniform even-moment estimate for the random Fourier kernel

A common nondegenerate bounded real random variable \(c\) has a characteristic function satisfying
$$
|\mathbb E e^{izc}|\le e^{-c_0 z^2}\quad (|z|\le z_0)
\tag{5}
$$
with \(c_0,z_0>0\). This follows by squaring the modulus, using an independent \(c'\), and applying \(1-\cos[z(c-c')]\ge c z^2(c-c')^2\) for small \(|z|\), together with positive variance. Constants may depend on the common law but not on \(k,t,n\).

Because \(h\) is even,
$$
K_t(n)=\frac1\pi\int_0^\pi e^{-ith(\theta)}\cos(n\theta)d\theta.
$$
For any positive integer \(m\) the expansion of \(\mathbb E|K_t(n)|^{2m}\) integrates over \(2m\) coordinates \(\theta_1,\ldots,\theta_{2m}\in[0,\pi]\) a factor of absolute value at most one from the cosines \(\cos(n\theta_i)\), times the characteristic function of
$$
2t\sum_{k\ge1} c_k k^{-p}\sum_{i=1}^{2m}\epsilon_i\cos(k\theta_i),
\qquad \epsilon_i\in\{-1,1\},
\tag{6}
$$
where there are \(m\) signs of either type. In fact the estimates below do not need the equal count; only \(|\epsilon_i|=1\). The infinite sum converges absolutely since \(p>1\). We bound the integral of the absolute value of the characteristic function; all bounds will be uniform in the additional Fourier mode \(n\).

Let \(0<r<1/10\). Call a tuple good if at least one index \(i_0\) satisfies
$$
\operatorname{dist}(\theta_{i_0},\{0,\pi\})\ge r,\qquad
|\theta_{i_0}-\theta_i|\ge r\quad(i\ne i_0).
\tag{7}
$$
The exact constant at equality does not matter. We need only one such isolated coordinate, not pairwise separation of every coordinate.

On a good tuple, take integers \(k=K,\ldots,2K\) for \(K\ge C_m/r\). The elementary geometric sum bound
$$
\left|\sum_{k=K}^{2K}e^{ikz}\right|
\le \min\{K+1,2/|1-e^{iz}|\}
\tag{8}
$$
gives
$$
\sum_{k=K}^{2K}\cos^2(k\theta_{i_0})=(K+1)/2+O(1/r),
$$
and for every other coordinate \(i\ne i_0\)
$$
\left|\sum_{k=K}^{2K}\cos(k\theta_{i_0})\cos(k\theta_i)\right|\le C/r.
$$
For the latter expand the product into cosines of the sum and difference of the angles. By (7) the difference stays at angular distance at least \(r\) from zero, and the sum lies in \([r,2\pi-r]\). For the diagonal the frequency \(2\theta_{i_0}\) is likewise separated from zero modulo \(2\pi\). Write \(F_k=\sum_i\epsilon_i\cos(k\theta_i)\). Expanding its square into the isolated coordinate, its cross terms and the squared sum of the remaining coordinates, the latter square is nonnegative. Therefore, after enlarging \(C_m\),
$$
\sum_{k=K}^{2K}|F_k|^2
\ge (K+1)/2-O_m(1/r)\ge K/4 .
\tag{9}
$$
In particular the corresponding squared coefficient sum in (6), *without* \(t\), is at least \(c_p K^{1-2p}\); every coefficient is bounded above in absolute value by \(4m K^{-p}\).

The volume of bad tuples (no coordinate satisfies (7)) is \(O_m(r^m)\). Here is the needed precise combinatorial argument. Construct the graph on the \(2m\) labels with an edge between any coordinates at distance \(<r\). Every singleton component of a bad tuple is within \(r\) of one of the two endpoints. More generally classify a component as anchored if some coordinate in it is within \(r\) of an endpoint. A nonanchored component must have at least two labels under badness. Choose in each component a spanning tree; for an anchored component choose a root at one of its endpoint-near labels and specify which endpoint. There are only finitely many such labelled choices for fixed \(m\). In a component of size \(s\) the tree constraints cost a volume factor \(O_m(r^{s-1})\): integrate the root freely over \([0,\pi]\), then every child in an interval of length at most \(2r\) around its parent. An anchored component gains an additional \(O(r)\) for its root. Thus every anchored size-\(s\) component costs at least \(r^s\) and every nonanchored size-\(s\) component costs \(r^{s-1}\), with \(s\ge2\) in the latter case so \(s-1\ge s/2\). Summing over sizes gives total exponent at least \(m\). Extra graph/nonedge conditions only restrict volume further, and summing the finitely many trees, components and roots gives the claimed \(O_m(r^m)\) bound. The result is unchanged under normalized Haar or using non-strict inequalities.

Choose any fixed
$$
\frac1p<\beta<\frac{2}{2p-1},
\tag{10}
$$
which is a nonempty interval for every \(p>1\). For \(t\ge2\) set \(r=t^{-\beta}\), \(K=\lceil C_m/r\rceil\). On a good tuple the largest absolute argument of any block factor in (6) is \(O_m(tK^{-p})\), tending to zero by the lower inequality in (10). All block factors obey (5) for sufficiently large \(t\). Using independence and (9), and bounding all factors outside the block by one, yields the uniform bound
$$
\left|\mathbb E e^{2it\sum_{k\ge1}c_k k^{-p}F_k}\right|
\le \exp[-c_{p,m} t^2 K^{1-2p}]
\le \exp[-c'_{p,m} t^{2-\beta(2p-1)}].
\tag{11}
$$
The exponent power is positive by (10); the ceiling is absorbed into positive constants. On bad tuples simply bound by one. The preceding volume argument and expansion therefore prove, for every fixed \(m,\beta\) as above and every \(t\ge2\),
$$
\boxed{\displaystyle \sup_{n\in\mathbb Z}\mathbb E|K_t(n)|^{2m}
\le C_{p,m,\beta} t^{-m\beta}
+C_{p,m,\beta}\exp[-c_{p,m,\beta}t^{2-\beta(2p-1)}].}
\tag{12}
$$
Increasing the constants handles the bounded initial range of times. This is an averaged kernel estimate, uniform in spatial index, for arbitrary common laws with positive variance. It is not yet an almost-sure supremum bound: the count of spatial modes and the continuous time variable are handled next.

## 3. Almost-sure uniform dispersion at all times

There is a deterministic spatial-frequency cutoff with polynomial growth. For each \(0<\eta<\min(p-1,1)\), (1) and \(|\cos(k(\theta+d))-\cos(k\theta)|\le\min(2,k|d|)\) imply a uniform Hölder bound
$$
|h(\theta+d)-h(\theta)|\le C_{p,\eta}|d|^\eta .
\tag{13}
$$
For example split at \(k\approx |d|^{-1}\); summing the low-frequency derivative and high-frequency tail gives \(|d|^{p-1}\) when \(p<2\), the logarithmic correction when \(p=2\), and Lipschitz bound when \(p>2\). The smaller exponent in (13) handles all cases. Thus, shifting the integral \(K_t(n)\) by \(\pi/n\) for \(n\ne0\) and using the opposite Fourier phase, we have
$$
|K_t(n)|\le \tfrac12\int
 |e^{-ith(\theta+\pi/n)}-e^{-ith(\theta)}|\,dm(\theta)
\le C_{p,\eta}|t||n|^{-\eta}.
\tag{14}
$$
Also \(K_t(n)\) is uniformly Lipschitz in \(t\), because
$$
|K_t(n)-K_{t'}(n)|\le \|h\|_\infty |t-t'|
\le 2\sum_{k\ge1}k^{-p}|t-t'|.
\tag{15}
$$
These deterministic estimates hold for every realization.

Fix \(b<1/(2p-1)\), \(b>0\). Choose \(\beta\) in (10) with \(\beta>2b\). Take an integer \(M\) so large that \(1-M\eta<-b\). On each time interval \([j,j+1]\), all modes \(|n|>j^M\) then obey \(o(j^{-b})\) deterministically by (14). On that interval take a grid of spacing at most \(j^{-b-1}\) (at most \(O(j^{b+1})\) grid points). For any grid point \(t\) and mode \(n\), Markov's inequality and (12) show
$$
\mathbb P(|K_t(n)|>j^{-b})
\le C j^{-m(\beta-2b)}+ C j^{2mb}e^{-c j^{2-\beta(2p-1)}}.
$$
The union over \(O(j^{M+b+1})\) pairs of modes and times is summable in \(j\) by choosing a sufficiently large fixed moment order \(m\). Borel–Cantelli therefore gives almost surely that every such grid value is at most \(j^{-b}\) for all sufficiently large \(j\). Bound (15) extends this to \(O(j^{-b})\) at all times in the interval. The high-frequency cutoff handled the remaining modes. Intersect over a countable sequence \(b\uparrow1/(2p-1)\) to obtain (2) for every \(\varepsilon>0\) on one probability-one event. For negative times the same dispersive norm equals its positive-time counterpart by complex conjugation/Fourier reflection.

We emphasize why critical dispersion follows: at \(p=3/2\), the permissible \(\beta\) includes every value arbitrarily close to one from below. Thus (2) gives decay arbitrarily close in exponent to \(t^{-1/2}\), regardless of whether the point spectral measure is absolutely continuous. The proof does not require a finite second moment or an \(L^2\) local time.

## 4. Matching deterministic lower bound and spectral consequences

For any deterministic bounded coefficients, \(h\in H^s(\mathbb T)\) for all
$$
0<s<\min(1,p-1/2),
\tag{16}
$$
by its Fourier coefficients: \(\sum k^{2s-2p}<\infty\). The Gagliardo difference norm for periodic \(H^s\), \(0<s<1\), is equivalent to the Fourier norm \(\sum |n|^{2s}|\widehat f(n)|^2\), as follows directly by integrating the squared translated difference against \(|d|^{-1-2s}\) over small shifts and changing variable \(|n|d\) for each Fourier term. Since \(|e^{-ita}-e^{-itb}|\le |t||a-b|\), (16) gives
$$
\sum_n |n|^{2s}|K_t(n)|^2
\le C_{p,s}(1+t^2).
\tag{17}
$$
The constant is uniform over the bounded coefficient class. Parseval gives \(\sum_n|K_t(n)|^2=1\). Consequently at most half the mass can lie outside a suitably large deterministic interval \(|n|\le C_{p,s}t^{1/s}\) for \(t\ge1\), by (17) and Markov. At least half the mass lies among \(O(t^{1/s})\) indices, so
$$
D(t)\ge c_{p,s}t^{-1/(2s)}\quad(t\ge1).
\tag{18}
$$
For \(1<p\le3/2\), take \(s\uparrow p-1/2\). Bound (18) gives the limsup of the negative-log dispersion exponent at most \(1/(2p-1)\); (2) gives the corresponding liminf at least that value. Therefore the limit exists almost surely and equals (3), for all continuous times, not just typical sequences or an annealed expectation. This is a logarithmic-exponent result allowing subpolynomial factors; we do not assert a sharp multiplicative constant or critical logarithmic correction. For \(p>3/2\) the same argument can use the exact integer \(H^1\) chain rule, giving deterministic \(D(t)\gtrsim t^{-1/2}\), consistent with the companion [2] ballistic law.

For the spectral consequences \(\widehat\nu(t)=K_t(0)\). If \(1<p<3/2\), let \(0\le s<1/(2p-1)-1/2\) and choose \(b\) with \(s+1/2<b<1/(2p-1)\). From (2) and \(|\widehat\nu|\le1\),
$$
\int_{\mathbb R} (1+t^2)^s|\widehat\nu(t)|^2dt<\infty
$$
almost surely. Plancherel identifies an \(H^s(\mathbb R)\) density (first use Gaussian approximation of the finite measure as in [2] to identify its \(L^2\) inverse Fourier transform). This upgrades the compact-interior local-time proof of pure AC in [2] to a global density regularity assertion, with exact stated range, but does not claim that this range is optimal. If \(p=3/2\), then for every \(0<a<1\) take \(a/2<b<1/2\). The classical one-dimensional Riesz energy identity for a finite measure [5] gives
$$
\iint |E-E'|^{-a}\,d\nu(E)d\nu(E')
=C_a\int_{\mathbb R}|\widehat\nu(t)|^2 |t|^{a-1}dt<\infty .
\tag{19}
$$
The weight is integrable near zero because \(a>0\), and (2) yields integrability at infinity since \(2b>a\). This identity can be obtained by smoothing the Riesz kernel and Fourier transforming \(|x|^{-a}\), then monotone/positive approximation. Finite \(a\)-energy implies the measure cannot assign positive mass to a set of Hausdorff dimension less than \(a\) (the inverse-power potential is finite almost everywhere, whose level-bounded restrictions give a Frostman ball bound). Intersecting the countably many rational \(a\uparrow1\) proves the full lower Hausdorff dimension assertion. Moreover \(\widehat\nu(t)\to0\) by (2), so \(\nu\) is Rajchman, and any atom would give positive squared Cesàro Fourier mass by the elementary diagonal identity. Thus it is atomless. None of these conclusions imply pure AC at the critical point.

## 5. The smooth phase: uniform curvature transversality

Suppose now \(p>7/2\). The mean part of \(h\), \(h_0(\theta)=2b_0\sum k^{-p}\cos(k\theta)\), \(b_0=\mathbb E c\), has continuous second derivative globally by absolute summability (since \(p>3\)). Its third derivative is continuous locally away from zero modulo \(2\pi\) by uniform Dirichlet convergence of the series with coefficients \(k^{3-p}\), which decrease to zero. We show that the centered part has continuous third derivative even globally and then rule out degenerate curvature zeros.

Write \(\xi_k=c_k-b_0\), bounded independent centered. For a dyadic block \(K=2^j\), the centered third derivative block is a real trigonometric polynomial
$$
T_K(\theta)=2\sum_{K\le k<2K}\xi_k k^{3-p}\sin(k\theta)
$$
(up to an irrelevant fixed sign). At any fixed point, Hoeffding's exponential inequality gives
$$
\mathbb P(|T_K(\theta)|>A K^{7/2-p}\sqrt{\log K})
\le 2K^{-c A^2},
\tag{20}
$$
since the squared sum of bounded coefficients is \(O(K^{7-2p})\). This elementary inequality follows from the mgf bound for centered bounded variables and independence; applying it at finitely many grid points creates no ambiguity about dependence between points. Use \(O(K^2)\) equally spaced points on the circle. The deterministic derivative bound \(\sup_\theta|T_K'(\theta)|\le C K^{5-p}\) gives interpolation error \(O(K^{3-p})\), which is smaller than the threshold by a factor \(O(K^{-1/2}/\sqrt{\log K})\). A union bound with \(A\) large and dyadic Borel–Cantelli show that almost surely, for all sufficiently late dyadic \(K\), \(\|T_K\|_\infty\le C K^{7/2-p}\sqrt{\log K}\). Its dyadic sum converges because \(p>7/2\). Thus the centered third derivative series converges uniformly. The lower derivatives already converge absolutely and uniformly (the centered second derivative coefficients bounded by \(k^{2-p}\), summable), and integration of the uniformly convergent block derivatives gives a \(C^3\) centered part. In summary \(h''\) is continuous globally and \(h\) is \(C^3\) locally away from zero modulo \(2\pi\), almost surely.

We next show a uniform bounded density for every curvature marginal \(h''(\theta)\). Let \(a=p-2>3/2\); the random coefficients in \(h''\) are \(-2 k^{-a}\cos(k\theta)c_k\). There is an absolute \(c>0\) such that for all sufficiently large \(K\) and all \(\theta\),
$$
\sum_{k=K}^{2K}\cos^2(k\theta)\ge cK.
\tag{21}
$$
Indeed when the angular distance \(d=\operatorname{dist}(\theta,\pi\mathbb Z)\ge A/K\) for large fixed \(A\), expansion into \(1/2+\cos(2k\theta)/2\) and (8) gives the bound. In the remaining case write \(y=Kd\in[0,A]\); the normalized sum is a Riemann sum for \(\int_1^2 \cos^2(yx)dx\), uniformly in \(y\) by its bounded derivative on this compact range. This integral is strictly positive for every \(y\), hence has a positive compact minimum. That proves (21). For a characteristic function at argument \(u\), choose \(K=\lceil C|u|^{1/a}\rceil\) for large \(|u|\); individual block arguments satisfy (5) by large enough fixed \(C\). The squared block coefficient sum is at least \(cK^{1-2a}\) by (21). Independence gives
$$
|\mathbb E e^{iu h''(\theta)}|
\le \exp[-c u^2 K^{1-2a}]
\le \exp[-c' |u|^{1/a}]
\quad (|u|\ge u_1)
\tag{22}
$$
uniformly over \(\theta\). The remaining bounded arguments are bounded by one. The marginal characteristic functions are thus integrable with uniformly bounded integrals; Fourier inversion for probability measures gives continuous densities bounded by a common finite constant.

We give the transversality step explicitly to cover even discrete common coefficient laws (a direct Bulinskaya-type argument, classical Gaussian-style statement adapted to the present density bound). Fix any compact angular interval not containing zero modulo \(2\pi\). On it \(g=h''\) is \(C^1\) almost surely and the marginal density of \(g(x)\) is uniformly bounded by (22). For each \(\varepsilon>0\), on the event that the modulus of continuity of \(g'\) at scale \(1/N\) is at most \(\varepsilon\), existence of a simultaneous zero \(g(x)=g'(x)=0\) implies some point \(x_j\) of a regular mesh (distance at most \(1/N\)) satisfies \(|g(x_j)|\le\varepsilon/N\), by integration of \(g'\) along that distance. There are \(O(N)\) mesh points. By the uniform density bound, the probability of the latter union is \(O(\varepsilon)\). The event that the modulus bound fails has probability tending to zero as \(N\to\infty\), by almost sure uniform continuity on the fixed compact interval. Letting \(N\to\infty\) and then \(\varepsilon\downarrow0\) shows probability zero of a simultaneous zero. Use countably many compact intervals covering the circle minus zero to conclude all zeros of \(h''\) there are simple almost surely.

At zero, \(h''(0)=-2\sum_k c_k k^{2-p}<0\) almost surely, since there is at least one nonzero coefficient, and this second derivative is continuous globally. It remains strictly negative on a random neighborhood of zero. Also \(\int h''=0\) by periodicity (or its absolutely convergent cosine expansion); consequently it takes positive values as well and has at least one zero. The zeros lie in a compact subset away from zero; simplicity ensures each is isolated. Infinitely many such zeros would have an accumulation point in that compact set, giving a zero with zero derivative by the difference quotient, a contradiction. They are therefore finite and nonempty.

## 6. Cubic stationary phase and the sharp smooth dispersive bound

Work on the probability-one event just constructed. Partition the circle into finitely many closed intervals with disjoint interiors, choosing sufficiently small neighborhoods of the finitely many curvature zeros where \(|h'''|\ge c>0\); the remaining intervals have \(|h''|\ge c'>0\). At the neighborhood containing zero modulo \(2\pi\) use the latter second-derivative bound, since \(h''\) is continuous and negative there, without asking for a third derivative. The constants depend on the realization. For phase \(t h(\theta)+n\theta\), the second and third derivatives are \(t h'',t h'''\); the additional affine term makes no difference. The usual second- and third-derivative van der Corput estimates on these finitely many intervals give \(O(t^{-1/2})\) and \(O(t^{-1/3})\) respectively, uniformly in \(n\). Summing proves \(D(t)\le C t^{-1/3}\) for all \(t\ge1\).

For the matching lower bound, choose one simple curvature zero \(\theta_0\), write \(a=h'''(\theta_0)/6\ne0\), and choose a nonnegative real smooth cutoff \(\chi\) supported in a small coordinate neighborhood of \(\theta_0\), equal one near it, on which \(h'''\) has fixed sign and is bounded away from zero. For each \(t\) let \(n_t\) be an integer nearest to \(-t h'(\theta_0)\), so the affine mismatch \(\eta_t=n_t+t h'(\theta_0)\) is bounded by \(1/2\). Consider the localized integral
$$
I_t=\int \chi(\theta)e^{-i[t h(\theta)+n_t\theta]}\,dm(\theta).
$$
Uniformly on bounded \(y=t^{1/3}(\theta-\theta_0)\) intervals, Taylor's theorem with continuous third derivative gives
$$
t[h(\theta)-h(\theta_0)-h'(\theta_0)(\theta-\theta_0)]
+\eta_t(\theta-\theta_0)
\longrightarrow a y^3 .
$$
Thus the rescaled, phase-normalized integral on each fixed \(|y|\le R\) converges to \((2\pi)^{-1}\int_{-R}^R e^{-i a y^3}dy\) by dominated convergence. The tails are uniformly negligible after rescaling: for \(|\theta-\theta_0|\ge R t^{-1/3}\) within the small support, the absolute phase derivative is at least \(c t|\theta-\theta_0|^2\) for all sufficiently large \(t\) and \(R\ge1\), since the bounded mismatch cannot cancel the quadratic derivative variation. On each side of \(\theta_0\) it is monotone before sign change (indeed \(h''\) has fixed sign there by the simple zero), and has constant sign on the chosen tail. The first-derivative nonstationary phase bound with smooth cutoff, or integration by parts controlling the endpoint and total variation of the reciprocal derivative, bounds each tail by \(C/(t(Rt^{-1/3})^2)=C t^{-1/3}R^{-2}\). The cutoff's total variation is finite and absorbed in \(C\). Hence letting \(t\to\infty\) followed by \(R\to\infty\) proves
$$
t^{1/3} e^{i[t h(\theta_0)+n_t\theta_0]}I_t
\longrightarrow \frac1{2\pi}\int_{\mathbb R} e^{-ia y^3}dy\ne0,
\tag{23}
$$
where the improper oscillatory integral is real nonzero: by symmetry and \(u=|a|y^3\) on the positive half it equals \(2\Gamma(1/3)\cos(\pi/6)/(3|a|^{1/3})\). The integral conditional convergence also follows from the same first-derivative bound. The cutoff is smooth periodic, hence in Wiener algebra. Since multiplication by \(\chi\) convolves the Fourier coefficients,
$$
|I_t|\le \|\chi\|_A D(t).
$$
The nonzero limit (23) gives \(D(t)\ge c t^{-1/3}\) for all sufficiently large \(t\). This localization removes possible cancellation among different cubic stationary points of the full symbol. Combining both bounds proves Theorem B.

## 7. Summary of the resolved and unresolved regimes

The exact almost-sure dispersion exponent of the random power-law hopping class is \(1/(2p-1)\) for \(1<p\le3/2\), and \(1/3\) for \(p>7/2\). In the intermediate interval \(3/2<p\le7/2\) we establish the general upper bound (2) and the deterministic lower bound of order \(t^{-1/2}\), not an exact exponent. At the critical power \(p=3/2\) pure spectral type remains unresolved despite exact dispersion, absence of atoms, full Hausdorff dimension, infinite position second moment, and the Gaussian typical scale from [2]. This carefully separates the different physical questions. No fixed logarithmic correction, external hardware, or out-of-model transport is asserted. The random common law may be uniform, Bernoulli, or any nondegenerate probability law supported in \([0,1]\); no regularity of this law is used.

## References

[1] Joachim Kerner, Olaf Post, Mostafa Sabri, Matthias Täufer, *The curious spectra and dynamics of non-locally finite crystals*, Comm. Math. Phys. (2025), DOI 10.1007/s00220-025-05346-x, https://arxiv.org/pdf/2411.14965 . Actual §9 Problems 9.3 and 9.6 and dispersion examples in Theorem 1.1.

[2] Blake Stone, *Random, generic and periodic long-range crystals: spectral types, dispersion, and exact transport phases*, 1 January 2027, immutable companion manuscript https://github.com/blakestone-x/math/blob/3ea989871bea0aa59631b2262360da3f6f11873b/Mathematical-Physics/KernerPostSabriTaufer-NonlocallyFiniteCrystals-Problems9-2-and9-7-GenericSingularContinuous-SmoothSpectralEngineering-20270101/RandomGenericPeriodic-ExactSpectralTransportPhases/paper.md . Its exact weak stable and critical Gaussian spatial scales and previous qualitative dispersion theorems are antecedents for the present refinement.

[3] Gaétan Leclerc, Mostafa Sabri, Tuomas Sahlsten, *Arbitrarily fast quantum dispersion in long-range crystals*, arXiv:2608.27326v2, 15 October 2026, https://arxiv.org/pdf/2608.27326v2 . Actual Proposition 3.2 gives the local-Hölder obstruction \(D(t)\gtrsim t^{-1/\alpha}\), and Theorems 1.1–1.2 give arbitrarily fast lacunary dispersion; §1.5 discusses the Sobolev point-moment dichotomy. The iid all-frequency power-law estimates here are distinct.

[4] Zixuan He, *Position-domain rigidity and the obstruction to universal subballistic crystal motion*, WRS-P005338-v1, https://worldresearchstate.com/research/papers/WRS-P005338/v/1/paper.pdf . General position-domain and no-universal-subballistic theorem, not newly claimed.

[5] Pertti Mattila, *Fourier Analysis and Hausdorff Dimension*, Cambridge Studies in Advanced Mathematics 150, Cambridge University Press (2015), standard one-dimensional Riesz-energy Fourier identity and finite-energy dimension criterion.
