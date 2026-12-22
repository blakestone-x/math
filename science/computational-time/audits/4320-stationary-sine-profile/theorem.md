# The stationary additive-weighted depth profile is a sine law

Use either of the two explicit bounded-offspring [lattice laws](../4311-finite-height-boundary-barrier/theorem.md), whose jumps are \(\pm d\), \(d=\log 2\). In the invariant relative cloud of the \(N\)-particle system, let \(j_i\) be the integer gap from the front, \(L=\log_2 N\), and \(W=\sum_i 2^{-j_i}\). Define
\[
  \nu_N=\frac1W\sum_i2^{-j_i}\,\delta_{j_i/L}.
\]

**Theorem.** In either model, \(\nu_N\) converges in probability, in the topology of weak convergence of probability measures, to
\[
 \nu_*(dx)=\frac{\pi}{2}\sin(\pi x)\,\mathbf 1_{\{0<x<1\}}\,dx.
\]
In particular the stationary additive-weighted mean gap, divided by \(L\), tends to \(1/2\) in probability and expectation. Furthermore, for \(t=\lfloor bL^2\rfloor\), \(b>0\) fixed, the uncentered ratio \(R_N\) of terminal selected additive mass to its initial value converges in probability to \(e^{-\pi^2b/2}\). These are stationary statements at the leading logarithmic scale, not a computation of the fine correction to speed.

## Stationarity and a first-moment comparison

Keep the 4311 laws and stationary relative cloud notation. L=log₂ N, d=log 2, κ=π²/2. For the normalized depth measure ν_N=Σ_i (2^{-j_i}/W)δ_{j_i/L}, every subsequential distributional limit ν is supported on [0,1], with ν(φ)>0 for φ(x)=sin πx. The [leading speed law](../4309-universal-relative-ground-energy/theorem.md) implies E log R_N→−κb for t=floor(bL²), where R_N is the uncentered selected additive mass ratio from time zero to t. The [stationary mass theorem](../4318-stationary-weighted-depth/mass.md) gives log₂W=O_P(log L). It also gives the uniform endpoint negative-displacement estimate on blocks of length t0=floor(L²/(B log L)); the same amplification and bridge estimates give P(F_s−F_0<−C log L)≤L^{-3} uniformly over all initial nonempty clouds and s∈[t0,2t0] for large L (take B larger for the factor 2). Partition [0,t] into O(log L) such blocks of nearly equal lengths. This gives F_t≥−O((log L)²) with probability 1−o(1). Martingale max and initial mass bound give F_t/L→0 in probability. Deterministically ν_N([1+ε,∞))≤N^{-ε}/W≤N^{-ε}; same for its stationary time-t counterpart ν'_N. Thus joint subsequences of (ν_N,ν'_N,R_N) exist since E R_N≤1. Their shape marginals ν,ν' have the same law.

**First-moment comparison in the limit.** Let P_b denote Brownian heat semigroup on (0,1), Dirichlet killing, generator ½∂². For a subsequential limit tuple (ν,ν',R), establish
\[
 E[Rν'(f)\midν]\le ν(P_b f)\quad(f\ge0\text{ continuous}).
\]
For fixed ε>0 put upper absolute kill level H=ceil(ε L) and lower level −A=−ceil((1+ε)L), both with killing on contact or crossing. With probability tending to one no unselected particle reaches H by time t, because conditional probability ≤W2^{-H} and log₂W=o_P(L). Each selected particle whose ancestry first crosses the lower wall at a given generation has position ≤−A; at most N such particles exist per generation. Given the process at that generation, the additive endpoint mass in all its unselected descendants has conditional expectation equal to its own additive mass. So expected relative terminal mass lost by cutting every such selected lineage, conditional on initial cloud, is ≤(t+1)N2^{-A}/W≤(t+1)N^{-ε}. Include time zero for initially too-deep seeds. This does not demand that *unselected* low crossings are few. On no upper crossing, remaining mass is bounded by the full two-wall forest; its expected endpoint measure is exactly killed SSRW at time t times initial weighted depth by many-to-one. For test continuous bounded nonnegative f on the real line, approximate using absolute depth −X/L rather than relative depth (F_t−X)/L. To justify transfer without integrability of large R_N on the bad event, first multiply left by a bounded continuous nonnegative g(ν_N), replace R_N by R_N∧M, and use uniform continuity and F_t/L→0 plus upper-crossing probability o(1) for the bounded integrand. Original absolute endpoint integrand on good event is dominated in expectation by the killed forest plus the lower-crossing expected error. Brownian convergence of the killed walks at time b gives uniform convergence of their endpoint expectations on grid starts in the fixed interval [−ε,1+ε] (for any convergent sequence of starting points, Donsker and continuity of absorbing Brownian hitting as a path functional give convergence; if the limit starts at boundary survival tends to zero by one-wall reflection). Outside the region killed kernels are zero; admissible endpoints bounded. Hence pass first to the N subsequence, then M↑∞, and ε↓0 for fixed b to get E[g(ν)Rν'(f)]≤E[g(ν)ν(P_b f)]. Brownian convergence for collapsing walls in original interval follows by almost sure continuity and the zero probability of hitting exactly at stopping time b or touching a wall without crossing thereafter; Brownian starts at boundary have survival zero. This proves the conditional inequality via bounded continuous g and monotone class.

**Uniform log principal-mode control.** E log R≥−κb since E logR_N→−κb and the positive parts of the logarithms are uniformly integrable: P(log R_N>x)≤e^{-x}, x≥0, by E R_N≤1. Reverse Fatou via cutoff (or Skorohod coupling) gives E log R≥limsup E log R_N; hence R is positive a.s. and its log integrable. The nonnegative comparison above at f=1 gives E[R|ν]≤ν(P_b1) and conditional Jensen implies E log ν(P_b1)≥−κb. In particular ν(P_b1)>0 a.s. For fixed b, Brownian explicit kernel or one-wall reflection at the nearer endpoint gives P_b1(x)≤C_b min(x,1−x)≤C'_b φ(x), so E|log ν(φ)|<∞ and ν(φ)>0 a.s. Let b grow (possibly after distinct tuple extractions for each b; only the fixed ν marginal matters, so for each b pass to a further subsequence of the same original subsequence). Eigen-expansion gives uniformly
\[
 e^{κb}P_b1(x)=\frac4π φ(x)+O(e^{-8κb}),
\]
summing odd modes n with coefficient 4/(nπ). Thus E log[(4/π)ν(φ)+O(e^{-8κb})]≥0, taking a deterministic positive absolute error; monotone convergence of the chosen majorant as b→∞ yields E log ν(φ)≥log(π/4), and E ν(φ)≥π/4. No claims about individual samples.

**Principal-mode saturation.** At f=φ, P_b φ=e^{-κb}φ. Define Z=Rν'(φ)/ν(φ). From conditional comparison E Z≤e^{-κb}. But E log Z=E log R≥−κb as ν,ν' identically distributed and log sine integrable. Strict Jensen forces Z=e^{-κb} a.s. Thus in the conditional comparison, inequality for φ is equality. For continuous 0≤h≤1, inequalities at f=φh and φ(1−h) must individually be equalities by adding. With \hatν=φν/ν(φ), normalize those equalities:
\[
 E[\hatν'(h)\midν]=\hatν(Q_b h),\qquad
 Q_b h=e^{κb}φ^{-1}P_b(φ h).
\]
The measures \hatν and \hatν' are supported in (0,1) and identically distributed. The average probability measure E\hatν is invariant for Q_b. The unique invariant probability is 2φ² dx: by the Dirichlet eigen-expansion, Q_{nb}h converges uniformly in x to ∫2φ² h dx, using |sin(mπx)|≤m sin(πx), the spectral gap, and iterating invariance for fixed b. Thus E[φν/ν(φ)]=2 sin²(πx)dx for every subsequential limit (and bounded-test convergence of the N-level size-biased averages with appropriate clipped φ outside [0,1]). For each fixed b this also identifies the limit DOOB conditional mean and gives R=e^{-κb}ν(φ)/ν'(φ), but does NOT assert that the random ν itself is deterministic or that the exact finite-size speed correction follows. The comparison arguments use only the explicit bounded-jump dense offspring laws, known leading speed, and killed-walk limits; do not imply general BRW or BBM profile universality. Novelty check needed against selection-profile literature.

## Pathwise semigroup comparison and uniqueness

Use the same joint subsequential limit. In fact Rν'(f)≤ν(P_bf) a.s. for every continuous nonnegative f, with no conditional expectation. The killed-heat backward martingale's variance is controlled by the short remaining-time window and the small surviving weight of near-wall parents. Here are the details.

1. Uniformly over s≤bL² we have sup_s |F_s|/L→0 in probability. Upper is the unselected critical martingale and log₂W=o_P(L). For lower, split into O(log L) consecutive blocks of size in [t0,2t0] as above. From each block's own initial selected top, the amplified lower-return proof gives an endpoint lower bound −C log L with conditional error ≤L^{-5}, uniformly at every integer residual block time r with C'log L≤r≤2t0: allowed remaining return time is between c log L and 2t0, reflected near-upper killed probability ≥c r^{-3/2}, and lower-wall subtraction ≤exp(−cL²/r)≤L^{-B'} by choosing B large. Amplify to L^{10} as before; stage count error can be made ≤L^{-8}. For r<C'log L use bounded jumps. A single union bound over O(L²) times and block starting points implies lower displacement ≥−O((log L)²) with probability 1−o(1).

2. Fix ε>0; trace only selected particles whose entire selected ancestry has stayed strictly in absolute strip (−A,H), A=ceil((1+ε)L), H=ceil(εL). At t, errors versus whole selected endpoint measure vanish in probability: upper crossing probability o(1) by martingale, and lost lower-crossing relative additive mass ≤(t+1)N^{-ε} in expectation as above. Let T_s denote these traced parents. For bounded nonnegative extended continuous f, define q_s(x) as the expected terminal f of absolute depth under the killed tilted walk started at x at time s; q_t(x)=f(−x/L) on admissible positions and zero elsewhere. Let
\[
 U_s=\sum_{u\in T_s}2^{X_u}q_s(X_u)/W.
\]
Conditional on selected history up to s, the sum after autonomous reproduction of T_s without further top-N trim has mean U_s, by exact many-to-one. Write its centered increment as Z_{s+1}. The actual U_{s+1} is obtained by dropping some of these children, so U_{s+1}≤U_s+Z_{s+1}. Therefore U_t≤U_0+∑Z_{s+1}.

3. Stop accumulating increments before the first s with R_s>M or |F_s|>δL. The probability of stop is ≤1/M+o(1), by uniform center control and domination by unselected additive martingale. In normalized weights p_i at time s, the absolute parent mass divided by initial W is R_s p_i. Offspring bounded and independent across parents give conditional variance ≤C M²∑_i p_i² max_{admissible y=X_i±1} |q_{s+1}(y)|². For s with t−s−1≥ηL² and p_i from depth j_i≤K=ceil(4log₂ L), distance from the child to the upper wall H is at most (ε+δ)L+K+2, hence
\[
 |q_{s+1}(y)|\le C\|f\|_\infty (ε+δ+(K+2)/L)/\sqrt{η}
\]
by one-wall survival reflection. For deeper j_i, p_i≤2^{-K}, so Σ_deep p_i²≤2^{-K}. For the final ≤ηL²+2 generations bound q by ∥f∥∞ throughout. The unconditional stationary bound EΣp_i²≤C/L² gives stopped-martingale total second moment at most
\[
 C_{b,f} M²[(ε+δ+(K+2)/L)²/η+η+L²2^{-K}+L^{-2}].
\]
The centered increments are martingale differences even for traced parents (tracing depends on past only). On no stop they match the unstopped sum. By Chebyshev, fix ε=δ, take N→∞, let ε↓0 with η=sqrt(ε), and finally M↑∞. For every positive tolerance, the probability of an excess U_t−U_0 above that tolerance tends to zero in these successive limits. Absolute vs centered test values differ by o_P(1) after multiplying by R_t=O_P(1). Uniform killed-walk convergence and taking ε↓0 at fixed b then prove the desired pathwise inequality in any joint weak limit (e.g. Portmanteau on strict excess). Use a countable dense set of test functions to assert it simultaneously for all nonnegative continuous f.

4. In particular no boundary atoms of ν' (and hence ν): test f tending to the indicator of {0,1}; the killed Brownian transition at time b is absolutely continuous supported on (0,1), and R>0 a.s. At φ, equality follows by the existing Jensen saturation; for φh and φ(1−h), equality follows **pathwise** by adding the two inequalities. Therefore \hatν'=\hatν Q_b almost surely, not only in conditional mean. Its law is invariant under the *deterministic* map μ↦μQ_b, whose iterates uniformly contract to the invariant probability 2φ² dx. Consequently \hatν=2φ² dx a.s. Since no boundary atoms remain, inversion and probability normalization give
\[
 ν(dx)=\fracπ2\sin(πx)\,dx\quad\text{a.s.}
\]
This identifies the entire stationary normalized additive-weighted empirical depth shape in probability in the 4311 twins. It is a leading-scale result, not a fine offset. In particular stationary mean weighted depth/L tends to 1/2, and for 0<a<1 the limiting triangular-shape statistic of the multiseed formula is explicit. The stopped variance bound uses the [stationary participation-ratio estimate](../4318-stationary-weighted-depth/dissipation.md). Since every subsequential joint limit has these deterministic shape marginals and the same mass ratio by principal-mode saturation, the original sequences converge in probability. The first moment conclusion follows by truncation: for any fixed M>1, the weighted first-moment contribution from offsets >ML is at most (M+o(1))N^{1−M} deterministically.


## Consequence for the rare stationary reach estimate

With the same stationary initial cloud, let \(k/\log L\to\infty\) and \(k/L\to\gamma\in[0,1)\). The [weighted-cloud reach theorem](../4317-weighted-cloud-reach/theorem.md) applies conditionally on that cloud. Its intensity \(S=2^{-k}W\) tends to zero in probability. In the lower bound choose \(a/L\to\alpha\), \(0<\alpha<1-\gamma\). The normalized clipping factor tends in probability to
\[
 \frac{\int_0^\alpha(\alpha-x)\nu_*(dx)}{\alpha+\gamma}
 = \frac{\alpha-\sin(\pi\alpha)/\pi}{2(\alpha+\gamma)} ,
\]
and the cap error \(2^{a+k}/N\) vanishes. Let \(\alpha\uparrow1-\gamma\). Writing \(P_N(k)\) for the conditional ever-reach probability and \(C_i\) for the single-line reach constant, for every \(\epsilon>0\) the probability tends to one that
\[
 C_i\,\frac{(1-\gamma)-\sin(\pi\gamma)/\pi}{2}-\epsilon
 \ \le P_N(k)/S \le C_i+\epsilon.
\]
For sublogarithmic targets with \(k/\log L\to\infty\), the lower factor is \(1/2\). This is not an exact stationary reach coefficient and gives no renewal identity for speed.

## Relation to prior work

[Bérard–Gouéré](https://arxiv.org/abs/0811.2782) compares branching selection to killed branching walks for the leading speed deficit. [Mallein, §5.1](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf) describes cloud profile limits and the exactly solvable exponential model. [Maillard](https://arxiv.org/abs/1210.3500) studies front position and fluctuations for continuous-time branching Brownian motion with selection; [the selection principle for N-BBM](https://arxiv.org/abs/2407.05792) identifies the ordinary stationary empirical profile recentered at the leftmost particle in that model. The theorem here instead uses additive weights, the rightmost-particle frame, and logarithmic depth for two specific discrete-time laws. It does not claim priority for the sine eigenfunction, a general branching-selection or BBM profile theorem, or resolution of the finer speed problem.
