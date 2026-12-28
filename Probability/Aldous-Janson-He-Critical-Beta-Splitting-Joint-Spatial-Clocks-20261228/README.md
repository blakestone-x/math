# Critical beta-splitting trees: joint Gaussian clocks for arbitrarily many prescribed cyclic ranks and their continuous and discrete heights

Three independent cold mathematical audits passed; no external acceptance or first-priority claim. In particular Aldous–Janson Open Problem 1 already has an exact solution by He, and is NOT counted here. The new provisional claim is the simultaneous finite-tag functional convergence and full continuous/discrete spatial covariance matrix.

## 1. Exact source and priority

Aldous–Janson, *The Critical Beta-splitting Random Tree II: Overview and Open Problems*, arXiv:2303.02529v3, §2, §3.9 and Appendix E (https://arxiv.org/html/2303.02529v3), Eq. (40) asks for the correlation of actual continuous heights at a uniform cyclic shift of two ranks a prescribed circular distance r apart. It predicts 1−α for log r/log n→α. This statement is already answered by Zixuan He, *Boundary-to-interior height laws and cyclic correlations in the critical interval tree*, first published 10 December 2026, WRS-P006264-v1, https://worldresearchstate.com/research/papers/WRS-P006264/v/1/, Theorem 3 (printed PDF p.8), proof pp.9–11. The actual live full searchable text has been read, not just the abstract. It uses the ordered interval representation, the same relative-coordinate jump kernel and independent uniform refresh as below, positive inverse-clock moment control and position-conditioned means at two stopping lines. It explicitly ends p.12 by restricting the cyclic statement to the two original continuous lifetimes, not edge counts. Theorem 1 of that paper moreover addresses the deterministic moving-rank Open Problem 2; Schubr LO-2026-0573/v6 covers fixed edge ranks, also prior. Neither named problem is new here.

Single-tag laws including joint continuous/discrete Gaussian limits are prior: Aldous–Pittel, *The Critical Beta-splitting Random Tree I*, published Annals of Applied Probability 35 (2025), 158–195, arXiv:2302.05066v4; Aldous–Janson II Theorems 2,3,4,5,6,9, §3.5 credits Iksanov's regenerative composition approach to the joint single-tag normal limit. Iksanov, *The harmonic descent chain and regenerative composition structures*, ECP 30 (2025), DOI 10.1214/25-ECP661. Aldous–Janson III arXiv:2412.09655 establishes conservative fragmentation/paintbox and tagged subordinator; ordered splitting is retained here. The full live repo search source ID at head 3db42f79fd95f165d3f183d34e41e12df0b788b5 finds two earlier programs (Open8 and superlinear clade powers), not this multitag limit. Conventional targeted searches for cyclic ordered heights, edge counts, multivariate Gaussian spatial laws and source author/date found He exact continuous pair prior, Schubr adjacent prior, not the claimed spatial vector. Direct WRS 13,927 PDF versions, query “beta splitting ordered leaf correlation”, returned two records including the exact above. Other specialist gates still required before release. No first kernel or pair-correlation claim.

## 2. Statement

For each n let a tree on ordered leaves 1,…,n be built by independent recursive contiguous splits with rates
 R_m(j)=m/[2j(m−j)],  1≤j<m,
so the holding time at size m has rate H_{m−1}. These are exactly source CTCS(n) and, on forgetting holding times, DTCS(n). Fix k≥1. Take deterministic cyclic offsets a_{i,n} (i=1,…,k), and choose a uniform starting rank J_n independently of the ordered tree. The tagged ranks are J_n+a_{i,n} mod n. Repeated ranks are allowed. Let their smaller cyclic distances be r_{ij,n}∈[0,n/2] and assume every
 α_{ij}=lim log(max{1,r_{ij,n}})/log n
exists. Put α_{ii}=0, b_{ij}=1−α_{ij}. Let H=log n, μ=ζ(2), v=2ζ(3). Write D_i for the actual continuous height, L_i for the actual discrete edge-height.

There is a continuous centered Gaussian vector process (B_i(u), u≥0) with
 E B_i(u) B_j(w)=min{u,w,b_{ij}} for i≠j,
 E B_i(u) B_i(w)=min{u,w}.
In fact if b_{ij}=1 (identical or subpolynomial rank gap), the two paths coincide until time 1 in the limiting rescaled genealogy; possible post-time-1 shared evolution for ranks that are identically equal is immaterial. To avoid asserting a separation beyond time 1 for equal ranks, the ambient joint process theorem below is on u∈[0,1] (or on any [0,A] with no repeated ranks and with the stated separation convention). On [0,1], the covariance prescription is valid without qualification. The equivalence classes {i∼_u j iff b_{ij}≥u} are nested, since smaller cyclic distances obey the triangle inequality and the logarithmic exponents satisfy α_{ij}≤max(α_{ih},α_{hj}); one can realize the process by successively branching independent standard Brownian motions at deterministic cluster-split times. In particular this covariance is positive semidefinite, even when some exponents vanish or equal one.

The joint 2k-vector converges:
 ((D_i−H/μ)/sqrt(vH/μ³), (L_i−H²/(2μ))/sqrt(vH³/(3μ³)))_{i=1}^k
 ⇒ (−B_i(1), −sqrt(3) ∫_0^1 B_i(u)du)_{i=1}^k.

All means and products of the standardized coordinates converge. Thus the exact limiting covariance/correlation matrix has
 Corr(D_i,D_j)→1−α_{ij},
 Corr(L_i,L_j)→1−α_{ij}³,
 Corr(D_i,L_j)→(sqrt(3)/2)(1−α_{ij}²).
The first formula for a pair is He prior; the second and third for prescribed cyclic pairs and the simultaneous Gaussian process are the provisional extension.

A functional version: let A_i(t) be the cumulative number of actual sample splits along tag i by original continuous time t (stopped on isolation), and let S_i(t) be the negative logarithm of its ambient fragment length in the ordered interval coupling described below. With
 W_{n,i}(u)=[S_i(Hu/μ)−Hu]/sqrt(vH/μ),
 C_{n,i}(u)=[A_i(Hu/μ)−(H²/μ)∫_0^u(1−s)_+ ds]/sqrt(vH³/μ³),
jointly on every [0,1] in Skorokhod J1,
 (W_{n,i}, C_{n,i}) ⇒ (B_i(u), −∫_0^u B_i(s)ds).
For A_i alone one may extend to every fixed [0,A] by holding the limiting integral constant after u=1. If repeated ranks are excluded for all sufficiently large n, the ambient W result likewise extends to [0,A], with covariance as stated. This is an annealed law over the ordered random tree and uniform shift; no quenched spatial functional field/tightness in the number of tags is asserted.

## 3. Exact ambient interval coupling and relative-coordinate generator

Use the standard homogeneous conservative interval fragmentation with binary split fraction y having dislocation intensity dy/[2y(1−y)] on (0,1), preserving left/right order and independent descendant evolutions. It is the ordered version of the paintbox fragmentation in Aldous–Janson III and He §2.3. One can first retain only dislocations with y∈[ε,1−ε] and then use the usual conservative fragmentation construction; integrals of the smaller split fraction are finite, and there is no erosion. Sample n iid Uniform(0,1) points independently of this fragmentation and sort them. Restricting the genealogical process to these points, discarding cuts with all points on one side, gives the original rooted ordered finite tree. Indeed a block with m sample points has effective transition rate to exactly j left points equal to
 ∫_0^1 binom(m,j)y^j(1−y)^{m−j} dy/[2y(1−y)]
 = m/[2j(m−j)]
for 0<j<m. Conditional on resulting sample counts, normalized samples in the two children are independent uniform order statistics; this property also holds at null cuts (all samples in one child). Equivalently use partition fragmentation consistency and order conditional uniform splitting; the finite restriction therefore has the claimed independent exponential clocks. This exact coupling is prior, not new.

For a point at relative position x in its current interval, a dislocation y sends it to z=x/y if y>x, and to z=(x−y)/(1−y) if y<x. Its jump in S is
 d(x,z)=log(z/x) for z>x, and log((1−z)/(1−x)) for z<x.
The change of variables gives jump kernel
 K(x,dz)= dz/(2|z−x|).
This exact kernel and refresh are explicitly in He. Its intensity has a constant component dz/2. The remaining symmetric nonnegative kernel and the uniform-reset component each preserve Lebesgue measure π; one may construct an independent Exp(1/2) refresh clock with uniform target via splitting the jump intensity. The residual process is conservative: it is the original pure-jump relative-coordinate process with a finite rate of selected transitions removed; the no-refresh semigroup divided by e^{−t/2} preserves π, exactly as in He p.9. In particular for its full semigroup P_t and any mean-zero f∈L²(π), symmetry/invariance and uniform refresh give
 ||P_t f||₂ ≤ e^{−t/2}||f||₂.
Each tagged point separately is uniform on (0,1) and independent of the ambient fragmentation: choosing a uniform cyclic shift selects a uniform sample label, although the collection of ranks is dependent. Thus X_i(t), the relative coordinate, is stationary and ergodic with law π. This is a marginal statement; the coordinates after a shared history are NOT treated as conditionally independent.

Under this marginal law S_i is the standard tagged subordinator with Lévy density e^{−s}/(1−e^{−s}), s>0. It follows either from the usual tagged fragmentation formula or directly by the size-biased selection of y or 1−y at each cut. In particular E S_i(t)=μt and Var S_i(t)=vt, as in source Eq. (8),(10); its positive exponential moments exist for exponents less than 1. This subordinator law holds in its own marginal filtration, NOT in the filtration revealing the tagged initial point and other points.

## 4. Martingale corrector in the full multitag filtration

Let
 g_j(x)=∫d(x,z)^j K(x,dz), j=1,2.
For z>x substitute s=(z−x)/x; the integral is (1/2)∫_0^{(1−x)/x} log^j(1+s)ds/s, with reflected other part. Therefore
 g_j(x)≤C_j[1+|log x|^{j+1}+|log(1−x)|^{j+1}].
In particular g_1∈L²(π), g_2∈L¹(π), and ∫g_1=μ. Let h=∫_0^∞ P_t(g_1−μ)dt in L²(π). Exponential contraction ensures convergence; the generator L on L² satisfies h∈Dom(L), Lh=−(g_1−μ). The Dirichlet form of the symmetric pure-jump kernel is
 E(h,h)=1/2 ∫π(dx)∫(h(z)−h(x))² K(x,dz)=−⟨h,Lh⟩<∞.
For clarity, the jump form is first obtained on bounded Lipschitz test functions by symmetrization and truncation off the diagonal and then on the generator domain by the closed symmetric form; the finite uniform refresh supplies the same gap. Alternatively the standard stationary Markov-process martingale decomposition for h∈Dom(L) gives the identical energy identity from stationarity and the jump compensator.

Fix the joint filtration revealing all initial sample positions and the fragment histories up to time t. Each tag's future dislocations in its own interval have the same conditional intensity, so its compensated additive loss and the Dynkin martingale for h are martingales also in this larger filtration. To justify unbounded h, take domain approximants and use the stationary L² martingale identities (Doob, ||h||₂ and ||Lh||₂), obtaining a càdlàg martingale modification and the finite-energy jump formula. Starting points outside a π-null set are sufficient: the individual initial positions are π-distributed. In particular
 M_i(t)=S_i(t)−μt+h(X_i(t))−h(X_i(0))
is a square-integrable martingale, with jump d(x,z)+h(z)−h(x), bracket
 <M_i>_t=∫_0^t q(X_i(s))ds,
 q(x)=∫[d(x,z)+h(z)−h(x)]²K(x,dz), ∫q<∞.
The equality involving h(X_i(t)) is understood at deterministic times and through the càdlàg modification supplied by Dynkin's formula; this suffices for stopping at fragment splits by rational-time approximation. No assertion of a bounded pointwise solution is required.

By stationarity and ergodicity, for each fixed A<∞,
 sup_{u≤A}|<M_i>_{Tu}/T−u∫q|→0 in probability as T→∞,
uniformly over n and tag choices in the sense that the marginal process law is unchanged. The uniform version follows by monotonicity of the bracket and a finite deterministic mesh. The constant is ∫q=v: E M_i(t)^2=t∫q, whereas M_i(t) differs from S_i(t)−μt by an L²-bounded correction, whose norm is at most 2||h||₂. Divide by t and use Var S_i(t)=vt.

We also need a maximal correction estimate, not just its marginal at deterministic times:
 E sup_{0≤s≤T}|h(X_i(s))|²=o(T).
Indeed on [0,1], the Dynkin decomposition, Doob's inequality and Lh∈L² give finite second moment of the supremum of its càdlàg modification. By stationarity the unit-interval suprema have this same distribution, and for any integrable nonnegative random variable Y and N variables with the same law (independence unnecessary),
 E max_{j≤N}Y_j/N ≤ R/N + E[Y 1_{Y>R}].
First N→∞ then R→∞. Apply it to the squared suprema, treating a last partial interval by enlarging it. The same argument gives E max_{s≤T}(ΔS_i(s))²=o(T), because stationary unit increments of S_i have finite second moment. Consequently M_i and S_i−μt differ uniformly by o_{L²}(sqrt(T)). For the vector martingale Lindeberg condition, the expected sum of squared jumps greater than εsqrt(T), divided by T, is bounded for each coordinate by the integral against π K of (d+Δh)² restricted to magnitude>εsqrt(T), times A. It tends to zero by integrability; for fixed k the vector condition follows by summing coordinate bounds.

## 5. Locating the branching times

Let τ_{ij} be the first ambient separation time. If ranks are distinct, the absolute distance δ_n between their two sampled coordinates obeys
 −log δ_n/H → 1−α_{ij}=b_{ij}
in probability. Here 1≤r≤n/2. In the nonwrapping case δ_n is a sum of r consecutive spacings from the uniform-simplex vector of n+1 spacings; it has mean r/(n+1) and beta(r,n+1−r) law. Its upper tail at n^ε r/n tends to zero by Markov, and its lower tail at n^{−ε}r/n is at most (e n^{−ε})^r via the binomial order-statistic bound. The start rank is independent of the spacings; for wrapping ranks the absolute distance is a sum of n−r spacings. Wrapping probability r/n→0 whenever α<1. If α=1, both r and n−r have logarithmic exponent 1, so either sum has log distance/H→0. No independence of the gaps from the simultaneous tag paths is needed for these probability bounds.

For fixed 0<u<b_{ij}, let t=Hu/μ. With high probability the two points are in the same fragment at t. One proof, avoiding any conditioning of the sample gaps, is the following. The first tag's length is ≥exp(−(u+ε)H) with probability→1 by the marginal subordinator LLN. Its relative coordinate is stationary uniform at deterministic t. With ε sufficiently small the actual sampled separation is at most exp(−(b_{ij}−ε)H), so it suffices that its relative distance from either end is greater than exp(−(b_{ij}−u−2ε)H), an event of probability→1 by uniformity. Then the other point lies in its interval. This argument at a deterministic time implies τ_{ij}>t, because fragments never rejoin. For fixed u>b_{ij}, the first-tag fragment length is ≤exp(−(u−ε)H), less than actual sampled separation with high probability, so τ_{ij}≤t. Thus μτ_{ij}/H→b_{ij}. This deterministic-time comparison is even simpler than the early pathwise hitting bound; He uses corresponding stopping-line comparisons in his pair proof. For repeated ranks τ=∞, and on the time range u≤1 this produces the same truncated branching scale b=1. If distinct and exponentially close (α=0), the above works for any u>1 as well. With rank coincidences alternating along sequences, only the theorem on [0,1] is stated uniformly.

## 6. Cross brackets and functional Gaussian limit

Prior to separation both tags are in exactly the same ambient interval and their S paths coincide. They may have different relative coordinates and therefore different correctors. Stop their martingale difference N=M_i−M_j at σ=τ_{ij}∧AT. For t<σ the S difference vanishes (the two log lengths both start at zero); at the separation jump it has magnitude at most |ΔS_i|+|ΔS_j|. By the maximal L² correction and maximal-jump estimates in §4,
 E N(σ)^2=o(T).
This is justified even if a pointwise h representative is not specified at τ: use the identity at rational times strictly before τ and càdlàg left limits, and the jumps of the Dynkin corrections, whose magnitude is at most twice their respective path suprema plus their continuous drift adjustment. The càdlàg versions of h along each path were supplied in §4. Since N is square-integrable and σ bounded, E <N>_σ=E N(σ)^2=o(T). It follows, uniformly for 0≤u≤A, that
 <M_i,M_j>_{Tu∧τ} = ( <M_i>_{Tu∧τ}+<M_j>_{Tu∧τ} )/2 + o_P(T),
because the remainder is −<N>_{Tu∧τ}/2, nonpositive and controlled by monotonicity at σ. After separation distinct descendant fragments evolve with conditionally independent dislocation clocks. The martingales have no simultaneous jumps after τ, hence zero cross variation there and zero additional predictable covariation. Thus, with T=H/μ and A=1 or the longer distinct-tag range,
 <M_i,M_j>_{Tu}/(vT)→min(u,b_{ij}) uniformly in probability.
The self-brackets tend uniformly to u. The vector martingale functional CLT (continuous deterministic limiting brackets and Lindeberg, as established) now gives M_i(Tu)/sqrt(vT) jointly in J1 to the specified branching Gaussian process. The maximal L² correctors transfer this to W_{n,i}; the limit is continuous. The covariance for unequal times follows from Gaussian martingale increments and the bracket identity, not merely from separate marginal CLTs. If all tags are distinct for sufficiently large n, the argument is identical on any fixed A; otherwise the extension of ambient clocks beyond time 1 would need additional information about exact equal ranks and is not claimed.

## 7. Actual continuous heights

For each marginal tag, set Q_i(a)=inf{t:S_i(t)≥a}. Let V_i(t)=e^{−S_i(t)}. Conditional on the tagged point and its ambient fragmentation path, the other n−1 independent sample points are uniform, since marginal tag selection is equivalent in joint distribution to choosing one original iid label independently. Thus at any path-measurable time the number of other points in the current interval is Bin(n−1,V_i(t)). This marginal argument is valid for every i, but it does not declare the various counts independent.

Take a_n=(log(2+H))²=o(sqrt(H)). With probability tending to one, all n-tagged relevant marginal inverse times Q_i(H±a_n) are at most CH, and no log jump before CH exceeds a_n/2. The latter follows from the explicit Lévy tail and a union bound for fixed k, since H e^{−a_n/2}→0. At late crossing Q_i(H+a_n), expected number of other points is ≤e^{−a_n}. At early crossing Q_i(H−a_n) the overshoot is at most a_n/2 on the good event, so binomial probability of already being isolated is at most exp(−c e^{a_n/2}). By a union bound, simultaneously all actual D_i lie between these two inverse times with high probability. Strong Markov for the marginal subordinator gives Q_i(H+a_n)−Q_i(H−a_n)=O_P(a_n+1), because overshoot helps and E Q_i(b)≤C(b+1) (e.g. wait for jumps larger than 1 at their positive Poisson rate). Thus D_i−Q_i(H)=o_P(sqrt(H)).

The ordinary inverse delta method here can be checked at the deterministic time T=H/μ: marginal subordinator LLN and variance yield Q_i(H)−T=O_P(sqrt(H)); centered increments over the deterministic windows [T−C sqrt(H),T+C sqrt(H)] have maximal fluctuations O_P(H^{1/4}) by the marginal stationary independent increments and Doob applied on the window from its left endpoint. Its crossing overshoot is O_P(a_n). Consequently
 μ(Q_i(H)−T)=−(S_i(T)−H)+o_P(sqrt(H)).
The fixed collection of tags simultaneously satisfies this by taking finite unions, with no joint independence assumption. This proves the stated continuous-height limit from W at 1.

## 8. Actual discrete-count path and cross-clock law

Let N_i(t) be the number of sample points in its current ambient fragment, including the tag. Conditional marginally as above, the path t↦N_i(t) has the same conditional law as
 1+Σ_{j=1}^{n−1}1{U_j≤V_i(t)}
with iid uniforms U_j. To see this, for each other point, membership indicators in the nested measurable intervals form a decreasing process. Their conditional finite-dimensional distribution is determined by the one-time length values; it agrees with this common threshold-uniform construction. Different other points are independent conditionally. Count paths are right-continuous (outside a null coincidence at cuts); alternatively the finite-dimensional result plus monotonicity determines all bounds used below.

Let q_n=(log n)^4. Uniformly for V≥q_n/n the binomial count at geometric grid values q_n 2^j/n has, with probability tending to one, ratio to nV bounded between fixed positive constants. This follows from Chernoff at O(log n) grid points, smallest mean of order q_n, and monotonicity between adjacent values. Below q_n/n the count is at most Cq_n on this event. Hence
 sup_{t≥0}|log N_i(t)−(H−S_i(t))_+|=O_P(log(2+H)).
The same holds for H_{N_i(t)−1} since |H_{m−1}−log m| is bounded for all m≥1 (with H_0=0). This estimate is simultaneous for fixed k by a union bound.

The actual edge count A_i(t) has stochastic intensity H_{N_i(t−)−1} relative to the filtration of the finite restriction and the chosen rank(s), not necessarily the enlarged ambient sample-position filtration. The rank shifts were sampled independently of the finite ordered tree; the finite restricted fragmentation has the exact exponential holding times established in §3. Thus its compensated count is a square-integrable stopped martingale, whose final second moment equals the expected edge height E L_i=O(H²) (the prior single-tag mean, Aldous–Janson II Thm 5). Doob gives
 sup_{t≥0}|A_i(t)−∫_0^t H_{N_i(s)−1}ds|=O_P(H),
and hence on any fixed time range t≤AT,
 sup_{u≤A}|A_i(Tu)−∫_0^{Tu}(H−S_i(s))_+ds|=O_P(H log(2+H))=o_P(H^{3/2}).
No martingale property of this compensated count in the ambient enlarged filtration has been used.

On substituting s=T w, the last integral is
 T ∫_0^u [ H(1−w)−sqrt(vT) W_{n,i}(w)]_+ dw.
The positive-part integrated map has first-order expansion at the line 1−w, uniformly for u∈[0,1] and bounded continuous perturbations: outside a band of width O(sqrt(vT)/H) times their uniform norm around w=1 the sign is unchanged; the band produces a second-order error, which is o(T sqrt(vT)) on tight sup norms. This argument requires only bounded perturbation paths, so applies directly to W_{n,i}, whose sup norms are tight. Dividing by sqrt(vH³/μ³)=T sqrt(vT) gives
 C_{n,i}(u)=−∫_0^u W_{n,i}(w)dw+o_P(1)
uniformly on [0,1]. Since A_i(∞)=L_i and D_i/T→1, the same expansion yields the terminal count: the interval between T and D_i has length O_P(sqrt(H)); throughout it the actual rate is O_P(sqrt(H)+log H) by the preceding uniform bound and subordinator increment fluctuations. Its count differs from the rate integral by O_P(H), via the already established full martingale maximal bound. Thus A_i(T)−L_i=O_P(H)=o_P(H^{3/2}). The same estimate and monotonicity of A give the extension of the count process to u≥1 with constant limiting value and deterministic centering H²/(2μ). This covers repeated ranks without ambient post-time-1 assumptions.

## 9. Correlations and moment transfer

The prior exact marginal mean and variance expansions, Aldous–Janson II Theorems 4,5,6,9, give E D_i=H/μ+O(1), Var D_i~vH/μ³, E L_i=H²/(2μ)+O(H), Var L_i~vH³/(3μ³). Thus each of the 2k standardized marginal squares has expectation→1, equal to the corresponding Gaussian limiting second moment. Weak convergence plus convergence of the nonnegative means implies uniform integrability of those squares (use truncation by a continuous bounded function and subtract). By |xy|≤(x²+y²)/2 and a union bound on the finitely many marginals, the products are uniformly integrable; all first and second mixed moments converge. No higher moment assertion is needed.

For i≠j write b=1−α. Gaussian covariance calculus gives
 Cov(B_i(1),B_j(1))=b,
 Cov(B_i(1),∫_0^1 B_j(s)ds)=∫_0^b(1−u)du=(1−α²)/2,
 Cov(∫_0^1 B_i(s)ds,∫_0^1 B_j(s)ds)=∫_0^b(1−u)²du=(1−α³)/3.
The same integrals at b=1 hold for i=j. Multiplying by the stated normalizations proves the correlations. In particular this recovers He’s continuous pair result, gives the different cubic spatial-decay law for the discrete clock, and the quadratic mixed-clock law, with the entire finite-family Gaussian limit.

No claim of first solution to source OP1/2, unbounded numbers of tags, all-depth extremal process, deterministic-rank multitag law or quenched Gaussian limit. Independently audit before publication, especially the stationary L² generator-domain martingale, cross-variation at separation, and the exact finite-sample compensator filtration; repeat broad priority searches for all-clock and multitag statements.