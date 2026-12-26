# Heights of general walks with resetting: all reset scales, exact Cramér centering, and the drift phase diagram

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source audits passed: [formal-audit.md](formal-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 523d8860097ac8fd5663be920efcde8d851744241fde8a88c0b89b057f57cb2a. The historical candidate wording below describes pre-audit state; internal audit is complete. Priority remains provisional; neither Lean formalization nor human peer review is claimed. See [priority review](priority-screen.md). 

Candidate 26 December 2026. Source: Rafik Aguech, Asma Althagafi and Cyril Banderier, *Height of walks with resets, the Moran model, and the discrete Gumbel distribution*, Sém. Lothar. Combin. 87B (2023), article 12, 37pp, arXiv:2311.13124v1 https://arxiv.org/pdf/2311.13124. Section 6 (printed p34, PDF p33) specifically leaves asymptotic height for general walks to future work and asks about varying reset probability q(n), in particular q/n and phase transitions. Here is a unified one-dimensional finite-step answer, including all three drift signs, all triangular reset sequences, and a uniform distribution approximation in the many-reset regime. The quarter-plane model in their separate question is NOT addressed.

Prior scope. The source §2 gives exact algebraic bounded-height generating functions for all finite step sets; §3–4 specializes asymptotic height to the increment +1 Moran walk with fixed reset q, including its discrete Gumbel oscillations. These are prior, not re-claimed. Godrèche–Luck, *Maximum and records of random walks with stochastic resetting*, arXiv:2203.01102 https://arxiv.org/pdf/2203.01102, §3 Eq(3.46), (3.59), (3.67), treat symmetric weak-reset diffusive scaling, exact in their symmetric exponential/simple lattice models and extended to other symmetric distributions through their approximation; in particular the centered Brownian scaling function and Gumbel limit are known. Singh–Pal, *Extremal statistics for stochastic resetting systems*, Phys. Rev. E 103 (2021), 052119, https://doi.org/10.1103/PhysRevE.103.052119, develop the renewal treatment of reset maxima including diffusion with drift. The Cramér exponential change of measure, ladder-height renewal and extreme-value methods are classical; compare Doney–Maller, *Cramér's estimate for a reflected Lévy process*, Ann. Appl. Probab. 15 (2005), 144–157, https://doi.org/10.1214/105051605000000016, §2. We do not claim priority for these tools or special cases. The new scope is an elementary uniform triangular theorem for actual discrete finite-step walks with arbitrary drift, exact lattice prefactor and exact root centering not restricted by log(nq) versus q, and the finite-reset / ultra-high-reset phases in the same source model. Direct contemporary title/author/topic searches found no exact competing all-scale theorem; live GitHub default-branch search exact source ID 2311.13124, author pair, matching commit search negative at selection (live search results on 3f04e9b8b34d946bc7bdf8829d7b4c27e6b1726c); priority provisional, no external acceptance claim.

## 1. Model and statements

Let ξ be a fixed integer-valued random variable of finite support, with conditional-on-no-reset probabilities a_j, let μ=Eξ, and let D=max supp ξ. At each time independently, reset to 0 with probability q=q_n∈[0,1], or add an independent ξ with probability p=1−q. Start Y_0=0. Define H_n=max_{0≤t≤n}Y_t. This is exactly the source §2 Eq(2.1) convention with their weighted step polynomial P(u)=p∑_j a_j u^j, P(1)=p. If D≤0 then H_n=0 deterministically. Otherwise rescale all steps and heights by g=gcd of the nonzero support (positive), so that below g=1, D≥1; multiply back by g for physical integer heights. The results allow mass at zero and one-point positive step law.

For the walk without resets S_t=ξ_1+...+ξ_t, define τ_h=inf{t≥0:S_t≥h} for integer h≥1 (∞ if never hit), τ_h=0 for h≤0. For q∈(0,1) put
 T_q(h)=E[p^{τ_h};τ_h<∞],   h≥1;  T_q(h)=1, h≤0.
Let b_n=nq_n.

**A. Uniform many-reset law:** for every sequence b_n→∞ with 0<q_n<1,
 sup_{h∈Z}|P(H_n<h)−exp(−b_n T_{q_n}(h))|=O(b_n^{-1/3}).    (1)
The implied constant is universal (not even dependent on the step law). The tail T is the discounted first-passage transform of the unreset walk; its unique bounded solution of the killed recurrence
 T_q(h)=p∑_j a_j T_q(h−j), h≥1, T_q(h)=1 for h≤0
can be evaluated by a contraction iteration (absolute error ≤p^L after L iterations). In particular (1) is a uniform, computable asymptotic law even in parameter regimes without a single rescaled limit.

**B. Exact Cramér law with many resets:** define M(θ)=E e^{θξ}. The unique positive root θ=θ(q) of
 p M(θ)=1                                                     (2)
exists for 0<q<1. Define the tilted increment law a_j^{(θ)}=p a_j e^{θj}, and perform the unreset walk under that law. Its mean is positive. Let J_q be its first strict ascending ladder height, an integer in {1,...,D}; define
 C(q) = [∑_{r=0}^{D−1}e^{-θ(q)r} P_θ(J_q≥r+1)]/E_θ J_q.      (3)
If q_n→q_*∈(0,1), or q_n→0 and μ<0, then θ_n tends to a positive finite root θ_* (in the latter case M(θ_*)=1) and C_n=C(q_n) tends to a positive finite C_*. For b_n→∞ the exact lattice law is
 sup_{h∈Z}|P(H_n<h)−exp{−b_n C_n exp(−θ_n h)}|→0.            (4)
Consequently put a_n=log(b_n C_n)/θ_n. Along any subsequence with fractional part {a_n}→r∈[0,1], integer-centered height H_n−floor(a_n) converges in distribution, and all moments, to the integer law with strict CDF at each integer j given by
 P(Z<j)=exp{−exp[−θ_*(j−r)]}.                                (5)
The endpoints r=0 and r=1 correspond to integer shifts; no unconditional convergence of integer-centered height asserted. In particular for +1 deterministic steps and fixed q, θ=−log p, C(q)=1; replacing h by h+1 in (4) exactly recovers the source leading asymptotic exp(−nq p^{h+1}) in §3, with proper discrete phase.

If q_n→0, b_n→∞, and μ≥0, then θ_n→0 and
 θ_n H_n−log b_n ⇒ G,   P(G≤x)=exp(−e^{-x}),                 (6)
with convergence of all moments, including exact second-order mean and variance
 E H_n = [log b_n + γ + o(1)]/θ_n,
 Var H_n = [π²/6+o(1)]/θ_n².                                  (7)
Here γ Euler's constant. In the positive-drift case θ_n∼q_n/μ; in zero-drift nontrivial case θ_n∼√(2q_n/σ²), σ²=Var ξ. The exact root θ_n, not its leading expansion, is essential for (6)–(7) without a restriction on q_n and log b_n. In particular the root expansion alone gives the leading order E H_n∼log b_n/θ_n, but substitution inside the centered limit may be wrong. In the negative-drift case the same caution applies to θ_* and C_*.

**C. Finite reset phase:** if nq_n→λ∈[0,∞), let K∼Poisson(λ), and conditionally on K=m let (L_1,...,L_{m+1}) be the gaps cut by m independent uniform points in [0,1] (equivalently the uniform Dirichlet(1,...,1) spacings). At m=0 let L_1=1. Independently take standard Brownian maxima B_i^*=sup_{0≤t≤1} W_i(t) for independent standard Brownian motions, and independent M_i^*=sup_{t≥0} S^{(i)}_t for independent ordinary unreset walks when μ<0. Then:
– If μ>0, H_n/(μ n) ⇒ max_i L_i.
– If μ=0, H_n/(σ√n) ⇒ max_i√L_i B_i^* (σ>0).
– If μ<0, H_n ⇒ max_{1≤i≤K+1} M_i^*. If F(h)=P(M_1^*<h) at integer h, the limiting strict CDF is F(h) exp[−λ(1−F(h))].
All stated convergences hold also for all real nonnegative power moments of the nonnegative variables. Hence exact finite-reset critical scaling is law of independent segments, not an exponential extreme-value formula at finite b_n. For μ>0 the conditional distribution of max gap, m≥1, is
 P(max_i L_i≤x|K=m)=∑_{j=0}^{m+1}(-1)^j binom(m+1,j)(1−jx)_+^m, 0<x<1;
for μ=0 conditional Brownian-max CDF at x≥0 is ∏_i[2Φ(x/√L_i)−1], Φ standard Gaussian CDF. When μ<0, all-time maximum has exponential upper tail, as proved below. These formulas also cover no resets in the λ=0 limit.

**D. Almost all times reset:** if q_n→1 and p_n=1−q_n>0, (1) still holds with b_n∼n. There is a computable window of at most D+1 consecutive integer heights containing H_n with probability→1: let
 d_n=max{h≥0 integer: b_n T_{q_n}(h)≥√p_n}.
Then P(max(0,d_n−D)≤H_n≤d_n)→1.                             (8)
For every fixed integer h≥1 set a(h)=ceil(h/D), c_h=P(S_{a(h)}≥h)>0. Then
 T_q(h)=c_h p^{a(h)}+O(p^{a(h)+1}) as p↓0.                    (9)
Thus in each regime with n p_n^{a(h)}→L_h∈[0,∞], P(H_n<h)→exp(−c_h L_h), including 0 at L_h=∞. This gives explicit finite-level phases with rare nonreset runs. If log n/log(1/p_n)→u∈[0,∞) and u is not a positive integer, H_n→D floor(u) in probability (interpret u=0 as height 0; even if u=0, n p_n→0). At positive integer u=m, if n p_n^m→L∈[0,∞], the limiting law is supported on [(m−1)D,mD], with strict CDF for integer h between (m−1)D+1 and mD given by exp(−c_h L); outside this interval CDF is 0 or 1 as appropriate. If u=∞, H_n→∞ in probability, but the window (8) and exact transform (1) still apply. These are not claims of a universal Gumbel limit near q=1. The case q_n=1 identically gives H_n=0, and subsequences of exact zeros/ones are covered separately.

Taken together, A–D characterize every subsequential reset regime for fixed finite-step law: pass to subsequences of b_n→finite or infinity and, in the latter case, q_n→q_* in [0,1]; at q_*=1 use the exact transform approximation even if no finite-level asymptotic applies. This is a distributional, not local-PMF relative error, theorem.

## 2. Cycle decomposition with a random count

Write the process as independent blocks of ordinary steps until the next reset. A full cycle starts at time 0 or just after a reset and contains L nonreset steps followed by one reset, where P(L≥l)=p^l, l≥0. Its maximum M_cycle=max_{0≤t≤L} S_t. Cycles, including their lengths and their increments, are independent and identically distributed. The count of resets up to n is R_n∼Bin(n,q); this is also exactly the number of complete cycles by n. The last incomplete cycle, if of length zero or positive, has maximum bounded above by the full cycle that it begins. The event R_n exactly n reset indicators does not make the complete-cycle maxima independent conditionally on R_n, and we do not condition on that count in an independence calculation.

Let T_q(h)=P(M_cycle≥h). Independence length from ordinary steps gives exactly T_q(h)=E[p^τ_h;τ_h finite]. The recurrence follows one step at a time, and for h≥1 the mapping on bounded functions on positive integers, with fixed boundary on h≤0, is a contraction in sup norm of factor p. Iterating from zero on positive h gives the truncation to hitting within L steps and error ≤p^L. Each finite-h computation involves only finitely many sites because step support finite; no unjustified fixed-cost claim. This also gives an independent elementary interpretation of the source algebraic height formulas.

For b=nq large set δ=b^-1/3, m_−=floor((1−δ)b), m_+=ceil((1+δ)b)+1. By a binomial Chernoff bound (or Chebyshev), P(R_n<m_- or R_n+1>m_+)≤2exp(−c δ²b) (adjust universal c for rounding), in particular O(b^-1/3). For every integer h, on R_n≥m_- the first m_- complete cycles occur within n; on R_n+1≤m_+ all visited cycle maxima are bounded by full-cycle maxima among the first m_+. Thus if T=T_q(h),
 (1−T)^{m_+}−P(R_n+1>m_+) ≤ P(H_n<h)
 ≤ (1−T)^{m_-}+P(R_n<m_-).
These inequalities do not assert count-height independence.

Uniformly 0≤T≤1 and integers m→∞, (1−T)^m=e^{-mT}+O(1/m): if T≥1/2 both exponentially small; for T<1/2, 0≤e^{-mT}−(1−T)^m ≤ e^{-mT} min(1,2mT²)≤2 max_{u≥0}u² e^{-u}/m. For m/b=1+O(δ), |e^{-mT}−e^{-bT}|≤O(δ) sup_{u≥0}u e^{-u/2}. Substitution proves (1), including h≤0 since H_n≥0 and exp(−b) negligible. The proof actually applies to any iid step distribution on the real line, with real h>0 and the corresponding transform, but our Cramér and phase claims are restricted to the fixed finite-step lattice source.

A useful upper tail bound sharper than a constant error: at time 0 and every reset time j≤n, consider its own subsequent full cycle even if it ends after n. Each reset at j depends on the coin at j, independent of future increments/flags. By expected number of such exceedances,
 P(H_n≥h)≤(b+1)T_q(h), h≥1.                                  (10)
A lower tail bound from the first floor(b/2) complete cycles and binomial Chernoff is
 P(H_n<h)≤exp(−floor(b/2)T_q(h))+exp(−c b), b large.          (11)
Unlike simply using n possible starts, (10) has the correct b scale, crucial for arbitrarily slow growth of b.

## 3. Cramér change of measure and uniform ladder overshoot

For each q∈(0,1) the positive root θ in (2) is unique. M(0)=1<1/p, M(θ)→∞ as θ→∞ because D>0. Convexity and the secant slope from 0 imply strictly positive derivative at root, and M strictly increasing thereafter. The tilted law is normalized, and its mean pM'(θ)>0. It is supported on the same finite steps.

For each finite stopping time value t=τ_h, the likelihood ratio between original ordinary path with the factor p^t and tilted path is exp(−θ S_t), exactly by multiplying step probabilities. Sum over t finite (monotone positive sums), and use positive tilted mean and strong law to ensure τ_h finite almost surely under tilt. Thus
 T_q(h)=E_θ e^{−θ S_{τ_h}}
       = e^{−θh} E_θ e^{−θ O_h},    O_h=S_{τ_h}−h∈{0,...,D−1}. (12)
In particular
 exp(−θ(h+D−1))≤ T_q(h)≤exp(−θh).                             (13)
The bounds are exact for all q, all integer h≥1. For θ→0, there is relative error 1+O(θD) versus exp(−θh) uniformly in h; no approximation of the hitting time or an exchange of limits.

For θ bounded away from 0 and ∞ (or approaching any finite positive root θ_* under which the limiting tilted walk has positive drift), refine the overshoot. Successive strict ascending ladder heights relative to the previous record are iid by strong Markov, with law of J∈{1,...,D}. Their partial sums are the successive positive records, so overshoot at crossing h equals that of the ascending renewal sum. The gcd of ladder height support is 1: each positive increment j is itself possible as the first strict ladder height at step1. For each negative increment −a in support, the ordinary path taking −a followed by m repetitions of D, with m minimal for mD−a>0, has first strict ladder height r=mD−a∈{1,...,D}. Thus any common divisor of ladder heights divides D, positive step sizes and a=mD−r for each negative step. It divides all original steps, hence 1. Zero jumps do not affect this argument.

Define residual R_h at integer level h≥0 as the next renewal point at or beyond h minus h, counting initial renewal point0. For h=0, R_0=0. If R_h>0 then R_{h+1}=R_h−1; if R_h=0 then R_{h+1}=J'−1 with fresh independent ladder height J'. This Markov chain on {0,...,D−1} is irreducible (J=D possible from first step D, all smaller residuals reached by decrements) and aperiodic because possible return lengths to 0 are the ladder height support, gcd1. D=1 is the singleton case. Its stationary distribution is
 π(r)=P(J≥r+1)/EJ, r=0,...,D−1,
as checked directly from transitions and ∑ P(J≥r+1)=EJ. For h≥1 residual law equals O_h. Therefore its limiting exponential moment is precisely (3).

We also need *uniform* residual convergence along varying q. If q_n→q_*∈(0,1), θ_n→θ_*>0 by root uniqueness and continuity. If q_n→0 and μ<0, M decreases initially for θ>0, increases past its unique positive root θ_* with M(θ_*)=1 and M'(θ_*)>0; θ_n→θ_* from above. In both cases tilted parameters converge to a fixed positive-drift finite-step distribution with positive probability for every support step. Ladder-height probabilities converge as well: at any fixed number of steps K the first ladder event and height probabilities are polynomial functions of step probabilities; under the limiting positive-drift walk the first strict ladder time T is finite almost surely; choose K so P_*(T≤K)>1−ε and then P_n(T≤K)>1−2ε. This controls all truncation tails uniformly in n late and proves convergence without expected hitting-time estimates.

Consequently residual transition matrices converge to the irreducible aperiodic finite limiting matrix. Some finite power m has all entries >0; by continuity all sufficiently late matrices have the same m-th power bounded below by a positive universal-to-this-limit constant on every entry. Minorization and iteration in total variation give
 sup_n(late) ||Law(R_h^{(n)})−π_n||_TV ≤ A ρ^h, ρ<1,
for constants depending only on limiting distribution; π_n is explicit above. This proves (12) sharpened to
 T_{q_n}(h)=e^{−θ_n h}[C_n+O(ρ^h)], h≥1,                     (14)
uniformly late n. C_n→C_*>0 by finite sum and convergence of θ_n and J law.

To prove (4), first restrict h to |h−a_n|≤L for arbitrary fixed L: a_n→∞ and b_n T_{q_n}(h)=e^{−θ_n(h−a_n)}(1+o(1)) uniformly in that window. Apply (1). Outside, both distribution functions are monotone in h. Since θ_n≥c>0, their right-tail error is bounded by O(e^{-cL}) at upper endpoint (rounded by at most one), and lower-tail error bounded by O(exp(−c'e^{cL})) at lower endpoint. Let n then L increase. This proves uniform approximation, including integer h≤0. At h=floor(a_n)+j, exponent tends exp[−θ_*(j−r)], which gives (5) and defines a proper integer law (strict CDF differences positive, total mass1). Integer law convergence follows by differences at consecutive integers; values of r=1 are permitted limit of fractional parts and simply shift the r=0 law by one.

If q_n→0 and μ≥0, the positive root θ_n→0: M(θ)>1 for all θ>0 when μ≥0 and D>0, except the trivial zero law excluded. Taylor expansion gives M(θ)=1+μθ+O(θ²) for μ>0, or 1+(σ²/2)θ²+O(θ³) for μ=0, hence stated asymptotics using 1/(1−q)=1+q+O(q²). For integer h_n=floor[(log b_n+x)/θ_n]+1, the event θ_n H_n−log b_n≤x is H_n<h_n. h_n positive eventually, θ_n h_n=log b_n+x+O(θ_n). By (13), b_n T_{q_n}(h_n)→e^{-x}. Equation (1) proves (6). The result uses actual θ_n and thus covers all possible simultaneous rates, including enormous n and very slowly decaying q_n. A leading root equivalent θ_n/θapprox→1 cannot replace it in the centered law unless relative error times log b_n tends to zero. E.g. deterministic +1 and q_n=1/sqrt(log n) have θ=q+q²/2+..., so qH_n−log b_n differs from θH_n−log b_n by a diverging deterministic leading correction.

## 4. Moment convergence for Gumbel phases

We give details because the uniform CDF error in (1) alone is insufficient for moments in arbitrary triangular sequences. In the regimes of B, θ_n bounded above, with C_n bounded below and above when using lattice case; for continuous case take C_n=1. Define V_n=θ_n H_n−log(b_n C_n). For right tails x≥0 use (10) and (13) at integer h=ceil[(log(b_n C_n)+x)/θ_n], adjusted by one if the threshold is strict. For all large n h positive and
 P(V_n>x)≤A e^{-x},
uniformly, since θ bounded above, C_n bounded below and b+1≤2b. For left tails x≥0 consider event V_n<−x. It is empty when x≥log(b_n C_n) (because H_n≥0). Otherwise h=ceil[(log(b_n C_n)−x)/θ_n] is positive integer, event included in H_n<h, and (13) gives
 b_n T_{q_n}(h) ≥ C_n^{-1} exp(x−D θ_n) ≥c_1 e^x.
Thus (11) yields
 P(V_n<−x)≤exp(−c_2 e^x)+exp(−c_3 b_n)
for 0≤x<log(b_n C_n). For any moment power t>0, integrate t x^{t−1} times the left-tail bound; the constant-error contribution is at most (log(b_n C_n))^t exp(−c b_n)→0. The first term has integrable arbitrary power weighted tail, uniformly. The right exponential tail similarly. These estimates imply uniform integrability of all |V_n|^t by bounding any higher moment and taking limits.

In the continuous case V_n⇒G, so all real signed integer moments converge, and all absolute moments too, yielding (7) by Gumbel mean γ and variance π²/6 (prior Gamma transform). In lattice case H_n−floor(a_n)=V_n/θ_n+{a_n}; θ_n bounded below. This inherits all moment convergence along fractional-part subsequences, giving exact periodic correction to mean and variance in their proper discrete-phase sense. No variance or moment claim for ultra-high-reset diverging heights beyond the stated concentration window.

## 5. Finite reset phase in detail

Let nq_n→λ<∞, including q_n=0. The binomial reset count R_n converges to Poisson(λ), including λ=0. Conditional on R_n=m its locations are a uniform m-subset of {1,...,n} (if the event has positive probability), independent of all ordinary increments. Their sorted positions divided by n converge in distribution to order statistics of m iid uniform points in [0,1]; e.g. discretize m iid uniforms and condition distinct (probability→1). The m+1 lengths k_i of consecutive nonreset sequences, including partial last segment, satisfy ∑ k_i=n−m and each k_i/n converges jointly to the positive spacings L_i (m fixed). Removing each reset step changes length by at most1 relative to adjacent cut points; irrelevant at scale n. Conditional on the positions, the walks in these intervals are independent copies of the unreset walk for their respective lengths. This exact conditional independence uses the sampled increment stream independent of all reset coins.

We may construct, for fixed m, independent infinite ordinary increment arrays for all m+1 segments, independent of the position subset. If μ>0 then for each array by SLLN,
 max_{0≤t≤n}|S_t−μt|/n→0 almost surely.
Its maximum over a segment length k is μk+o(n), uniformly 0≤k≤n. Combined with spacing convergence this proves conditional limit max L_i for H_n/(μn). If μ=0, nontrivial finite-step ξ has positive variance σ². Donsker invariance for each independent segment array in time normalized by n gives independent standard Brownian motions on [0,1], jointly with independent spacings. The maximum over 0≤t≤k_i/n is a continuous functional at continuous Brownian paths and positive spacings, hence conditional limit max_i sup_{0≤t≤L_i}B_i(t). Brownian scaling conditional on lengths is precisely max√L_i B_i^*, with B_i^* independent standard time1 maxima. Reflection principle gives each CDF 2Φ(x)−1 for x≥0. If μ<0, each independent array satisfies S_t→−∞ almost surely, so its running maximum becomes its finite all-time maximum after a finite random time. Since each k_i→∞ in probability (positive limiting spacing), all finite m+1 maxima stabilize with probability→1, even though lengths random. This yields conditional independent maxima of ordinary walks. For m large but fixed same reasoning; uncondition by binomial→Poisson and tightness of m to obtain the claims. Negative drift strict CDF averages F(h)^{m+1} over Poisson m, equaling F exp(−λ(1−F)).

Moment bounds in finite-reset phase: for μ>0, H_n/(μn)≤D/μ deterministically. For μ=0, take a single iid increment stream ξ_1,... (including unused values at reset times), ordinary sums S_t. The reset path at time t since reset time a is exactly S_t−S_a, since increments following a and through t have no resets; thus H_n≤2 max_{t≤n}|S_t|. Standard bounded-increment martingale maximal inequality yields P(max_{t≤n}|S_t|≥x√n)≤2exp(−c x²), since μ=0; e.g. apply exponential Hoeffding martingale bound to both signs. This proves all power uniform integrability of H_n/√n. For negative drift, let θ_0>0 solve M(θ_0)=1. Exactly as in (12) with p=1 and tilted positive drift, P(M^*≥h)=E_{θ_0}e^{-θ_0 S_{τ_h}}≤e^{-θ_0 h}, h≥1. Alternatively exponential martingale gives same upper. At time0 and each reset start, consider the subsequent ordinary walk without any future reset and its all-time maximum. By independence of future increments from present reset, same union expectation as (10) gives P(H_n≥h)≤(b_n+1)e^{-θ_0h}, uniformly when b_n bounded. Thus all power uniform integrability. These arguments justify all moment convergence stated in C.

For the positive-drift spacing law, conditional m≥1 the spacings are uniform on the simplex of sum1: ordering m iid uniform points yields density m! of increasing positions, and transformation to first m spacings has Jacobian1. Inclusion-exclusion for events L_i>x shifts j specified coordinates by x; if jx<1 the remaining simplex has volume proportion (1−jx)^m, otherwise empty up to measure-zero boundaries. Summing gives explicit max-gap CDF. m=0 yields constant1 separately, avoiding 0^0. In zero drift all spacings positive almost surely, so reflection product formula is well-defined. 

## 6. Ultra-high resets

Suppose q_n→1 with p_n>0. Uniform approximation (1) already applies, including cases where no height diverges. For h≥1 use strong Markov at τ_h: on crossing h, overshoot≤D−1, so reaching h+D requires at least one more ordinary step. Discounted first passage gives
 T_q(h+D) ≤ p T_q(h).
Indeed if τ_{h+D}<∞ then τ_h finite and τ_{h+D}≥τ_h+1; multiply p^{τ}, bound, integrate; h=0 also valid because τ_0=0 and τ_D≥1. Since T_q(h)≤p^{ceil(h/D)}→0 in h, the integer d_n in (8) exists eventually b_n≥sqrt p_n. Maximality gives b_nT_q(d_n+1)<√p_n, so (10) implies P(H_n≥d_n+1)→0. If d_n≥D+1, then b_n T_q(d_n−D)≥b_n T_q(d_n)/p_n≥p_n^-1/2→∞. Thus (1) gives P(H_n<d_n−D)→0. If d_n≤D use deterministic H_n≥0. This proves the at-most-D+1 integer window uniformly, even if d_n→∞ and tilted step distribution becomes nearly deterministic and fixed-q lattice renewal estimates are not uniform.

For fixed h≥1, minimal possible number of steps to reach h is a=ceil(h/D), because each ordinary step increases by at most D and taking every step D achieves the level. The event τ_h=a is exactly S_a≥h (earlier steps cannot reach), so its probability c_h>0 and T_q(h)=p^a c_h+∑_{t>a}p^tP(τ_h=t)=c_h p^a+O(p^{a+1}) with remainder≤p^{a+1}. Therefore for finite limit n p^a→L the exponent b T tends c_h L; for L=∞, exponent diverges by positive lower; for L=0 upper tends zero. Equation (1) gives (9) CDF assertions.

For u=lim log n/log(1/p) finite not positive integer, p→0 and n p^j→∞ for integers j<u, 0 for j>u, since log(n p^j)=log(1/p)(log n/log(1/p)−j). If u=0 all j≥1 give zero; if m=floor u≥1, thresholds at mD and mD+1 give lower H≥mD and upper H<mD+1 with high probability; m=0 use H≥0. At u=m positive integer the same logic gives thresholds below j=m crossing with high probability and above j=m crossing with small probability, leaving [(m−1)D,mD]. For thresholds ((m−1)D,mD] the minimal step count equals m; use np^m limit and c_h as above. L=0 or ∞ may degenerate to endpoints. If u=∞, n p^j→∞ for every fixed j, yielding H_n→∞ in probability. Exact formula (1) and window remain valid, without assuming a nondegenerate limit. 

## 7. Scope and conclusion

The source concerns one-dimensional maximum height and separately mentions multidimensional/quarter-plane problems. This theorem gives exact asymptotic height distribution for every fixed finite-step one-dimensional model for arbitrary reset sequences, via the uniformly computable single-cycle transform and the explicit phases above; it deliberately does not solve general quarter-plane models or arbitrary increment laws varying with n. The no/finite reset and continuous centered Gumbel limits have important existing special cases, and the renewal and tilt tools are classical. The distinct contribution is their rigorous simultaneous finite-step triangular classification, with exact finite root centering, uniform lattice prefactor including negative drift, and near-one-reset phases. The fixed-q lattice result automatically retains the source's periodic fluctuation rather than asserting an unconditional discrete centered limit. In particular no priority assertion for an elementary correction to the +1 source limit language, and no new first moment claim for that special fixed q. No relative local probability theorem, no exact full q→1 limiting law in every diverging window independent of transform, no multidimensional theorem, no computational complexity bound independent of h. Mathematical candidate pending independent cold review; no accepted erratum or peer review claim.
