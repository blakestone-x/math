# Gaussian Fisher separation: exact critical window, matching Poisson extremes and stability under sample whitening

Mathematical manuscript, December 26, 2026; two independent internal cold mathematical and source audits passed. No first-priority claim.

## 1. Source and scope

Grechuk–Gorban–Tyukin, *General stochastic separation theorems with optimal bounds*, Neural Networks 138 (2021),33–56, DOI10.1016/j.neunet.2021.01.034, arXiv2010.05241, direct https://arxiv.org/pdf/2010.05241#page=12, Theorems12–13, Proposition5 and Corollary5 pp.12–13. They derive the exact ordered inseparable-pair probability for iid standard Gaussian points as their Eq38 (incomplete beta), its asymptotic prefactor (Cor5), and exact thresholds for its expected count, then lower bound actual separation probability by Markov. The prior pair formula and asymptotic are explicitly credited. This companion establishes actual all-sample probability and count law via control of intersecting pairs, plus extreme-value process and robustness under empirical whitening. Same program as the uniform-ball companion /agent_notes/Grechuk-Gorban-Tyukin-UniformBall-FisherSeparability-AllThresholds-Exact-Poisson-CompoundPoisson-CriticalWindow-RareRadialEscape-Review-20261226.md, where the radial cutoff was needed and at alpha=1 a positive fraction of the first moment disappears in the limit. The Gaussian result is qualitatively different: no cutoff or escape.

The probabilistic tool is classical Arratia–Goldstein–Gordon 1989, Ann Probab17,9–25, Theorems1–2, direct https://dornsife.usc.edu/larry-goldstein/wp-content/uploads/sites/221/2023/06/AGG-1.pdf. Conventional searches of Gaussian Fisher separability critical window, Poisson, all-sample extreme pair ratio and Gumbel returned earlier sufficient bounds, not the exact law below. Specialist indexed searches were previously negative for this program, priority provisional. Live repo exact queries 2010.05241 and quoted Gaussian Fisher zero immediately before preparation. No claim ordinary hyperplane separation or applied model accuracy.

## 2. Model and statement

Let Xi∈R^d, i=1,...,M independent N(0,I_d). Define oriented score S_ij=(Xi·Xj)/|Xi|², i≠j, well-defined a.s. For threshold alpha, count W_d(alpha)=#ordered pairs with S_ij>alpha. Alpha-Fisher separability is W=0. Source thresholds alpha∈(0,1]; the proof works in a slightly larger range (0,sqrt(phi)), phi=(1+sqrt5)/2. Let
    p_d(alpha)=P(S_12>alpha)
       =(1/2) I_{1/(1+alpha²)}(d/2,1/2)
       ∼ sqrt(1+alpha²)/(alpha sqrt(2πd)) (1+alpha²)^(-d/2).
This is the known prior pair formula. Fix alpha_d→alpha in (0,sqrt(phi)), in particular any fixed source threshold. If M² p_d(alpha_d)→lambda∈(0,∞), then
    W_d(alpha_d) ⇒ Poisson(lambda),
    P(all points alpha_d-Fisher separable)→exp(−lambda).
The bad unordered graph is a matching whp and no unordered edge has both orientations (for alpha≥1 the latter is identically impossible). Convergence of integer count law is in total variation. On scales M sqrt(p_d)→0 or ∞ the separation probability tends to 1 or 0, by Markov and sample-size monotonicity. Thus actual confidence threshold for any fixed success q∈(0,1) is
    M_crit ∼ sqrt(−log q) [alpha sqrt(2πd)/sqrt(1+alpha²)]^(1/2) (1+alpha²)^(d/4).
This differs from the prior sufficient Markov coefficient sqrt(1−q); no implication that prior first-moment theorem was wrong.

More strongly suppose log M/d→m>0 with a=sqrt(exp(4m)−1) in (0,sqrt(phi)). Define b_d as the unique positive solution M(M−1) p_d(b_d)=1 (exists once M≥3; p continuous strictly decreasing from 1/2 to zero). Then b_d→a. Put k_d=d b_d/(1+b_d²). The oriented score point process
    ξ_d=Σ_{i≠j} δ_{k_d(S_ij−b_d)}
converges in the sense of joint counts in any fixed finite collection of disjoint bounded intervals and upper-tail intervals (x,∞) to the Poisson point process on R with intensity e^(−x) dx. In particular
    P(k_d(max_{i≠j} S_ij−b_d)≤x)→exp(−e^−x)
for every x∈R. This includes the source critical value alpha=1 by choosing m=log2/4. The slightly larger alpha range is needed to allow both sides of the boundary in nearby moving thresholds.

These limits remain valid if every Xi is centered by the sample mean and whitened using the sample empirical covariance (divisor M or M−1), with score then computed on the whitened points. Under the exponential sample regimes of the theorem the entire score array changes by o_P(1/d) uniformly, despite the whitening's global data dependence. This statement only concerns mathematical data scores.

## 3. Known pair formula and uniform prefactor

Given X=x, the variable x·Y/|x| is standard normal. Thus S_12 conditional exceeds alpha with probability q_out(x)=barΦ(alpha |x|), and |X|² independently chi-square_d. Squaring the independent normal variable and using its independent sign yields the incomplete beta formula above. This reproduces source Eq38.

Mills ratio bounds barΦ(z)≤φ(z)/z and barΦ(z)≥φ(z)(1/z−1/z³) for z>0 give the uniform asymptotic on compact alpha⊂(0,∞):
    p_d(alpha) = (1+alpha²)^(-d/2)
         [sqrt(1+alpha²)/(alpha sqrt(2πd))](1+O(1/d)).
Indeed tilt the chi-square density by exp(−alpha² |X|²/2), normalization (1+alpha²)^(-d/2); tilted radius R has distribution χ_d/sqrt(1+alpha²), so E 1/R∼sqrt(1+alpha²)/sqrt d with relative O(1/d) by gamma ratio/Stirling, and E R^-3 / E R^-1=(1+alpha²)/(d−3) for d>3. This is prior pair asymptotic and supplies uniformity for moving thresholds here. At d→∞ and alpha_d→positive constant, M² p_d bounded above/below means
    log M = (d/4) log(1+alpha_d²)+O(log d).

## 4. Uniform exponential control of incident rare events

For this proof A=alpha². Conditional on their common source X, events S_XY>alpha and S_XZ>alpha are independent. Chernoff normal tail barΦ(u)≤exp(−u²/2) yields
    P(both outgoing) = E q_out(X)² ≤ (1+2A)^(-d/2).
Incoming events to common target Y need a different bound, not the same outgoing conditional probability. For t>0 Gaussian integration gives
    E_X exp[t(X·y−alpha |X|²)]
      = (1+2t alpha)^(-d/2) exp[t² |y|² / (2(1+2t alpha))].
Conditioning on Y then taking the square (two independent sources), and integrating Gaussian Y, yields
    P(two incoming) ≤ [(1+2t alpha)(1+2t alpha−2t²)]^(-d/2)
when the factors are positive. Choosing t=alpha/2 gives
    P(two incoming) ≤ [(1+A)(1+A/2)]^(-d/2).
Mixed incident outgoing/incoming probability equals E q_out(X) q_in(X) for q_in(x)=P(Z·x>alpha |Z|²), bounded by the geometric mean of the two preceding bounds using Cauchy–Schwarz. All three incidence types are covered.

On critical sample scale, M³=exp[(3d/4)log(1+A)+O(log d)]. For outgoing,
    (1+2A)^2−(1+A)^3 = A(1+A−A²)>0  iff 0<A<phi.
For incoming,
    (1+A)(1+A/2) > (1+A)^(3/2)
since (1+A/2)^2>1+A. Hence for alpha_d→alpha in the stated open interval every distinct incident two-pair event on THREE vertices has probability o(M^-3), indeed exponential slack uniform near alpha. This is the key Gaussian geometry difference from the ball case. No assertion for alpha≥sqrt(phi): it is only the sufficient range of these estimates, not a claimed sharp breakdown threshold.

We must also account for the two oriented scores of the same unordered pair. If both exceed then X·Y>alpha max(|X|²,|Y|²) ≥ (alpha/2)(|X|²+|Y|²). For alpha≥1 this contradicts the Cauchy and arithmetic-geometric mean inequalities. For alpha<1 set U=(X+Y)/sqrt2,V=(X−Y)/sqrt2 independent N(0,I_d). The displayed inequality implies
    (1−alpha)|U|² > (1+alpha)|V|².
The moment generating bound for the difference, with t=alpha/[2(1−alpha²)], is
    P(both orientations) ≤ [(1−2t(1−alpha))(1+2t(1+alpha))]^(-d/2)
                         = (1−alpha²)^(d/2).
(The two factors are 1/(1+alpha),1/(1−alpha), positive.) Thus M² times this probability vanishes exponentially, since (1+A)(1−A)=1−A²<1. The bound is uniform when alpha_d→positive alpha, including near1 where it becomes even smaller; at alpha_d≥1 both impossible.

## 5. Poisson law and matching

Index Bernoulli indicators by ordered pairs (i,j), with dependency neighborhoods all ordered pairs sharing i or j. Disjoint sets of endpoint sample labels yield independence, so b3=0 in the classical local-dependence bound. Number of indices O(M²), neighbors O(M). Then b1=O(M³p_d²)=o(1). The b2 sum on THREE distinct labels is o(1) by Section4, and on same two labels opposite orientation is o(1) by the mutual bound. Thus total variation Poisson approximation with mean M(M−1)p_d→lambda. Also b2 bounds expected number of overlapping distinct bad oriented pairs, so with probability tending to one neither shared endpoint on three labels nor mutual orientation occurs. Bad unordered graph matching follows. Union bound gives sparse regime; monotone inclusion of an independent initial subset at any finite critical scale gives dense regime by letting lambda→∞. For success q fixed, monotonicity of M and strict continuous limit exp(−lambda) prove the claimed confidence sample-size asymptotic.

## 6. Extreme process

By the exponential pair asymptotic at fixed thresholds and monotonicity, the solution b_d of the normalization tends to a=sqrt(exp(4m)−1) in the stated open interval. Uniform prefactor at b_d+x/k_d gives, for any fixed x,
    M(M−1) p_d(b_d+x/k_d)→e^-x.
To see the exponent, Taylor expand log(1+z²) at b_d, derivative 2 b_d/(1+b_d²). The −d/2 factor times x/k_d is −x exactly and quadratic term O(d/k_d²)=o(1); prefactor ratio tends to one. Threshold b_d+x/k_d→a, so incident bounds of Section4 apply at any fixed x. In particular all these rare points represent a matching with high probability above any fixed normalized lower threshold.

For finitely many disjoint intervals (l_j,r_j] with finite l_j and r_j possibly infinity, the expected score counts tend to e^(−l_j)−e^(−r_j), taking e^-∞=0. Introduce independent uniform per ordered pair, and for score in interval j independently keep it with probability 1−z_j, for z_j∈[0,1]; do not keep outside the selected union. Thinned indicator family retains identical dependency structure, and its b1,b2 bounded by those for the lowest threshold min l_j, hence Poisson convergence. Probability none survive is the joint pgf of interval counts; limit exp(−Σ_j(1−z_j)(e^-l_j−e^-r_j)). Tightness by total count above min l_j and uniqueness of pgf give independent Poisson limiting counts. This is the stated extremal process, hence maximal score Gumbel CDF exactly. No claims outside a∈(0,sqrt(phi)); at source alpha=1 the open neighborhood of a=1 is safely included.

## 7. Empirical whitening transfer

Let μhat=M^-1ΣXi and Σhat=M^-1Σ(Xi−μhat)(Xi−μhat)^T. Under the stated exponential sample scales, M≥exp(md/2) eventually for some m>0. E|μhat|²=d/M and
    E|| M^-1 Σ Xi Xi^T−I ||_F²=(d²+d)/M
by Gaussian fourth moments and independence. Markov thus gives |μhat|=o_P(d^-K) and ||Σhat−I||op=o_P(d^-K) for every fixed K; the subtraction μhat μhat^T preserves this bound. On a high probability event Σhat SPD and by spectral inversion ||Σhat^-1−I||op=o_P(d^-K) too. Using M−1 changes covariance by harmless scalar M/(M−1), indeed scores are scale invariant.

There exist constants 0<c<C<∞ depending on limiting log M/d with probability →1 all sample radii lie between c sqrt d and C sqrt d. Standard Gaussian chi-square Chernoff gives P(|Xi|²/d≤x)≤e^-d I(x) for x<1, ≥x same upper tail for x>1, I(x)=(x−1−log x)/2. Choose c,C such that I(c²),I(C²)>lim log M/d; then union bound. On this event, writing Y_i=Σhat^-1/2(X_i−μhat), numerator perturbation from Xi·Xj in Y_i·Y_j is bounded uniformly by
    C' d ||Σhat^-1−I||op + C' sqrt d |μhat| + C'|μhat|²
for ||Σhat^-1||op bounded; same for denominator |Y_i|² compared with |Xi|². Original denominator ≥c²d; perturbed denominator ≥c²d/2 whp, and numerators O(d). Elementary ratio subtraction gives
    sup_{i≠j}|(Y_i·Y_j)/|Y_i|² − S_ij|
      ≤ C'' (||Σhat^-1−I||op + |μhat|/sqrt d + |μhat|²/d)
      = o_P(1/d).
No independent-whitening assumption appears.

For a critical threshold alpha_d with positive limit, shifting it by ±epsilon/d changes the limiting Poisson mean by a continuous factor tending to one as epsilon↓0, by Section3 uniform asymptotic. On the high-probability score perturbation event, any difference in threshold indicators must lie in the original thin score band. Its expectation bounded by M(M−1)(p(alpha_d−epsilon/d)−p(alpha_d+epsilon/d)), limit tending to zero with epsilon. Thus the two graphs/counts coincide whp (take limsup then epsilon↓0), and all conclusions transfer. For extreme process use analogous finitely many thin normalized-score bands at all interval endpoints and k_d∼const*d; their expected counts tend to zero as band widths vanish. The Gumbel maximum transfers directly. This proves sample whitening stability without pretending whitened points are independent. Sparse and dense success by monotone original theorem can transfer within exponential scales via threshold perturbation and original monotonic comparison; no general arbitrary sample covariance regime is asserted.

## 8. Prior boundaries

Prior pair expectation and exponential rate are not new. This companion gives actual all-sample probability, Poisson extreme behavior and empirical whitening invariance on the stated scales; uniform-ball proof has different radial escape and double marks. Neither concerns ordinary linear separability, adversarial data, general log-concave product models, or actual deployment. No GitHub edits or external communication. Priority remains provisional and mathematical exact source awaits independent cold reviews.
