# Line fixation for all nonvanishing fitness variation: exact lattice coefficient and closed strong-variation endpoint
28 December 2026. Two separate cold mathematical/source audits passed; not a new numbered solve. Companion to exact13181 B full Conjecture3 manuscript /agent_notes/FarhangSardroodi-Komarova-Michelen-Pemantle-Fixation-Conjecture3-Full-AllFitnessVariationSequences-Exact-ConditionalTerminal-CyclicLogTelescoping-NearExtremeUniformBounds-Review-20261229.md.

## 1. Source, novelty scope and theorem

Farhang-Sardroodi–Komarova–Michelen–Pemantle, *Success probability for selectively neutral invading species in the line model with a random fitness landscape*, arXiv:2005.13491v2, Studies in Applied Mathematics 2021 DOI10.1111/sapm.12373, https://arxiv.org/html/2005.13491v2. Conjecture3 second part asks uniform-order comparison in nonvanishing variation; source says a different lattice coefficient is expected at fixed δ and Fig.3 numerically studies δ=0.2. The parent proof gives both literal conjecture assertions and uniform bounds all δ. Here we go further: a precise continuous coefficient for arbitrary moving nonvanishing δ, and explicit limit as δ↑1. The limit δ↑1 always means δ_N<1 as in source, not running a reducible chain with zero transition probabilities at δ=1.

Important prior on nonvanishing fixed step laws: *Asymptotics for exponential functionals of random walks*, arXiv:2201.02975, SPA 165 (2023) pp1–42, https://arxiv.org/abs/2201.02975, gives inverse exponential-functional asymptotics and exact coefficients by conditioned-walk transforms in broad regimes. Classical Kozlov critical branching-in-random-environment and random walks conditioned to stay nonnegative (e.g. Bertoin and Doney, On conditioning random walks in an exponential family to stay nonnegative, Séminaire de Probabilités 1994) credited. No new generic fixed-step inverse-functional mechanism claimed. The original line model has an additional site-specific ratio at every denominator term, and this proof provides exact marked functional under simultaneous variation including singular δ↑1 and an explicit closed endpoint constant. Prior direct WRS/Diderot/Luminary exact source plus author/fixation/fitness landscape all zero in parent gate; conventional exact fixed/strong variation and random functional searches returned source and above general prior, no marked endpoint formula located. External priority provisional.

For all N≥2 and 0<δ<1 define source β_j=(1+δ B_j)/(2+δ(B_j+B'_j)), source p_j=β_(j+1)/(β_(j+1)+1−β_j). Quenched success starting with site1 mutant has f_N(δ)=(Σ_{k=0}^{N−1} exp(S_k))^-1, S_k=Σ_{j=1}^k log[(1−β_j)/β_(j+1)]. Annealed P_N=E f_N. As in parent, set h=log[(1+δ)/(1−δ)], and ξ_j=h^-1 log[(1−β_j)/β_j] with iid P(−1)=P(+1)=1/4,P(0)=1/2. Then β_j=(1−δ ξ_j)/2. Let b=ξ_1, n=N−1, Y_k=ξ_(k+1), W_k=Σ_{i=1}^k Y_i; b independent lazy symmetric walk increments. Exact denominator:
 A_n(δ,b,W)=1+Σ_{k=1}^n exp(h W_k) (1+δ b)/(1+δ Y_k),   f_N=A_n^-1.          (1)
This is simply the telescoping partial-sum relation from source Eq8; no approximation, and source Eq2 transition orientation retained.

Theorem. A strictly positive continuous function C:(0,1]→(0,∞) satisfies for every δ_N∈(0,1), δ_N→δ_*∈(0,1],
                        √N P_N(δ_N) → C(δ_*).                         (2)
Consequently √N P_N(δ)−C(δ)→0 uniformly on δ∈[δ_0,1) for each fixed δ_0>0. The function is specified exactly by one-dimensional Doob-transform expectations below, with a geometrically small truncation error in its cap parameter (uniform on [δ_0,1]). It satisfies C(δ)~δ/√π as δ↓0, by the parent theorem and a diagonal argument. Together these statements give the full small/critical/large lattice variation crossover at the level of annealed success, for arbitrary parameter sequences; they do not claim a single limit for oscillating δ without evaluating C along that sequence.

For the strong-variation endpoint,
 C(1) = [1/2+(5/2) E(2L+1)^-1+(1/4) E L^-1]/√π
      = {−1/3+ [5/(3√3)] artanh(√3/2)+ (log4)/12}/√π
      ≈0.5920800270,                                                  (3)
where L is geometric on {1,2,...} with P(L=ℓ)=(1/4)(3/4)^(ℓ−1).
In particular the strong-variation coefficient differs from naively substituting δ=1 into weak-variation Brownian formula δ/√π≈0.56419: the graininess matters.

## 2. Killed walk and uniform denominator localization

Write M_n=max_{0≤k≤n}W_k. Lazy reflection yields
 P(M_n=j)=p_n(j)+p_n(j+1), j≥0, p_n(j)=4^-n binom(2n,n+j).
Proof: reflection after first hit j exchanges final positions below/above j, with holding steps preserved; for j=0 use symmetry. Thus for every fixed integer m≥0,
 √(n+1) P(M_n≤m) → 2(m+1)/√π,                                      (4)
because for fixed j, √(n+1)p_n(j)→1/√π by Stirling. Uniform max point bound P(M_n=j)≤C/√(n+1). Also P(M_n≤m)≥p_n(0)≥c/√(n+1), even for n=0.

For each m let Q_m be the infinite lazy walk from 0 restricted to integers x≤m, Doob transform with positive harmonic H_m(x)=m+1−x, killed when x=m+1. Harmonicity follows from centered increments and H_m(m+1)=0. Transition probabilities
 Q_m(x,x+y) = p(y) H_m(x+y)/H_m(x),  y∈{−1,0,1}, x+y≤m,
where p(±1)=1/4,p(0)=1/2.
The finite first K coordinates of W conditional on M_n≤m converge to Q_m. Indeed their path law is P(path)1_(M_K≤m) P(M_(n−K)≤m−W_K)/P(M_n≤m); by (4), ratio tends H_m(W_K)/H_m(0) on each of finitely many paths. This is the conditioned infinite walk, not a finite Brownian meander. The independent b law unchanged.

We need uniform control beyond fixed K even for δ↑1. For every integer j≤m, reflection at m+1 gives
 P(M_k≤m,W_k=j)=p_k(j)−p_k(2(m+1)−j)
                  ≤ C_m(m+1−j)/(k+1)^(3/2).                         (5)
To check last estimate, use symmetry and the binomial ratio p_k(l+1)/p_k(l)=(k−l)/(k+l+1) for 0≤l≤k, zero outside; consecutive difference ≤C(l+1)/(k+1)^(3/2), including k=0 after adjusting constant. For j<0, telescope l=−j,...,2(m+1)−j−1, length 2(m+1); each l+1≤C_m(m+1−j). For 0≤j≤m, both endpoints bounded by 2(m+1), similarly. This gives (5). Starting at j≤m, future survival length n−k equals P(M_(n−k)≤m−j)≤C(m+1−j)/√(n−k+1) by max bound. Dividing by P(M_n≤m)≥c/√(n+1), Markov yields
 P(W_k=j | M_n≤m) ≤ C_m (m+1−j)^2 √(n+1) /[(k+1)^(3/2)√(n−k+1)]. (6)
This holds all n≥k including k=0, constants depend m only. For any weight function g≥0 on integers ≤m with Σ g(j)(m+1−j)^2 finite, (6) implies for n>K,
 E[Σ_{k=K+1}^n g(W_k)|M_n≤m] ≤ C_m K^-1/2 Σ_j g(j)(m+1−j)^2.      (7)
Split k≤n/2 where square-root ratio bounded, sum k^-3/2 tail ≤CK^-1/2; k>n/2 contributes C√n n^-3/2 Σ_{l≤n/2}(l+1)^-1/2=O(n^-1/2)≤CK^-1/2. Passing finite segments to Q_m and monotone limits proves the same infinite tail bound. In particular Q_m visits each fixed interval [−r,m] only finitely often a.s., so W_k→−∞ a.s.

Fix h_0>0 and δ range h≥h_0. In (1), ratio (1+δ b)/(1+δ Y_k)≤(1+δ)/(1−δ)=exp(h). Thus when W_k≤−2, the kth summand ≤exp(h_0(W_k+1)), and otherwise use event-level bound. As A_K≥1, 0≤A_K^-1−A_n^-1≤min(1, A_n−A_K). Therefore
 0≤E[A_K^-1−A_n^-1 | M_n≤m] ≤ E[Σ_{k>K}(1_{W_k≥−1}+exp(h_0(W_k+1))1_{W_k≤−2})|M_n≤m]≤C_(m,h0)K^-1/2.  (8)
The weight is summable with polynomial factor because m finite. The same inequality holds under Q_m with n=∞. This is the needed uniform localization; applying a naive expected denominator bound at high W when δ approaches1 would not be uniform. For finite h, A_∞ finite Q_m-a.s. since the low-level summands are summable and high-level visits finite; its inverse positive.

## 3. Exact coefficient for δ<1 and triangular convergence

For h finite, define
 f_∞(δ,b,W)=[1+Σ_{k≥1} exp(h W_k)(1+δ b)/(1+δ Y_k)]^-1
under Q_m and independent b. For δ_*=1 define f_∞(1,b,W) as limit of finite-denominator inverses specified explicitly in §4; existence and uniform passage follow from (8). If δ_N→δ_*∈(0,1], fix m,K and take n=N−1→∞. Conditional finite path probabilities converge to Q_m; since finitely many K paths and b values, reciprocal truncated denominators converge (even at endpoint by direct one-term limit). Then (8) uniformly gives
 √N E[f_N(δ_N); M_n≤m] → A_m(δ_*):= [2(m+1)/√π] E_(Q_m,b) f_∞(δ_*,b,W).       (9)
Convergence of √N conditional normalization is (4).

For every h≥h0, source exact ratio in (1) is also ≥exp(−h); choosing an attained maximum at k≤n (if M_n≥1 then k≥1) gives f_N≤min(1,exp(−h(M_n−1))). By uniform max point estimate,
 √N E[f_N; M_n>m] ≤ C Σ_(j>m) exp(−h0(j−1))≤C_(h0) exp(−h0 m), for m≥1.      (10)
This is uniformly negligible. Therefore C(δ)=lim_(m→∞) A_m(δ) exists and finite, with |C−A_m|≤C_h0 exp(−h0 m). Monotonicity in m follows from the finite-N cutoff quantities and (9), not an assumption about coupling Q_m. Strict positivity for δ<1 from m=0 and f∞>0; endpoint explicit below. Each A_m(δ) continuous on [δ0,1] as uniform limit by (8) of continuous truncated-inverse expectations (extend continuously at1 using finite path exponent). Hence C continuous there by (10). Eq(2) follows taking m→∞ after N→∞. Uniform convergence on [δ0,1) follows by contradiction subsequence compactness of δ_N in [δ0,1] and continuity. Finally C(δ)~δ/√π near zero: if not, choose δ_j↓0 violating asymptotic, then choose N_j large with δ_j√N_j→∞ and relative approximation |√N_j P_(N_j)(δ_j)−C(δ_j)|≤δ_j/j (fixed-δ limit), contradict parent full Conj3 first part. No rate near δ=0 asserted in this companion.

## 4. Closed endpoint calculation

Let ε=1−δ, exp(h)=(1+δ)/(1−δ). Define c(−1)=2,c(0)=1,c(1)=2. Then (1+δ z) exp(h 1_(z=−1))→c(z) for z=−1,0,1. For an individual term of (1),
 exp(h W_k)(1+δ b)/(1+δ Y_k)
 = exp(h E_k) [c_δ(b)/c_δ(Y_k)],
 E_k=W_k+1_(Y_k=−1)−1_(b=−1)=max(W_(k−1),W_k)−1_(b=−1),
 c_δ(z)=(1+δ z) exp(h 1_(z=−1)).
At δ↑1, if E_k<0 term→0, if zero term→c(b)/c(Y_k), if positive term→∞. Finite reciprocal extends continuously accordingly (denominator∞ means inverse0). For infinite path under Q_m the set of k with E_k≥0 finite a.s. by §2, and uniform truncation (8) justifies this coefficientwise limit. If actual max M exceeds allowed threshold a_b=1_(b=−1), f∞(1)=0, since at first hit a higher integer there is a positive E_k. Thus it suffices to use cap0 for b≥0 and cap1 for b=−1 in (9), with no missing contributions from above caps: for finite N and M_n≥a_b+1, each term at first hit that level implies inverse ≤C exp(−h) (since c_δ ratios bounded away zero on δ≥δ0); for any fixed m with conditional cap, (9) already handles limit zero on paths exceeding threshold. Alternatively exact cutoff error (10) and finite partitions show the same. Specifically, for any m≥a_b the value A_m for fixed b equals the cap-a_b value, by comparing finite-N expectations on M_n≤a_b and a_b<M_n≤m, latter ≤C exp(−h) P(M_n≤m) and √N P(M_n≤m) bounded. This validates taking cap different for each b at δ=1.

Under Q0 walk starts at top0 and eventually tends to minus infinity. Let L_0 count total visits to top, including initial time0. Each holding transition at top contributes c(b)/1 and each crossing between top and level one below contributes c(b)/2. Because path begins at top and eventually stays below, if there are H holds, D downward crossings, U upward crossings then D=U+1 and L_0=1+H+U. Total of these contributions is c(b)[H+(D+U)/2]=c(b)(L_0−1/2). For b=0, c(b)=1, denominator with constant1 becomes L_0+1/2; for b=1, c(b)=2, denominator2 L_0. For b=−1 use Q1, starts at0 below top1; let L_1 count all visits to top1, possibly0. Now D=U since start and finish below top and L_1=H+U. Coefficient c(b)=2 gives contribution2L_1, denominator1+2L_1.

Law of local times: under Q_m from x=m, hold probability1/2 and down probability (1/4)H_m(m−1)/H_m(m)=1/2, up forbidden. From m−1, probability ever hitting m is H_m(m)/H_m(m−1)=1/2; prove by pathwise Doob likelihood at stopping time, original lazy symmetric walk hits m a.s. and stays below m+1 until hitting. Therefore after any visit at top, chance of a subsequent visit is 1/2+(1/2)(1/2)=3/4, by strong Markov; total L starting at top geometric parameter1/4. Q0 L0 has this law. Q1 started at0 hits top1 with probability1/2, upon hit gives same L independent of initial pre-hit trajectory by strong Markov. Thus L1=0 with probability1/2, otherwise law L.

Now combine cap normalization (9) and independent b probabilities. b=0 weight1/2, cap0 prefactor2/√π; b=1 weight1/4 same cap0; b=−1 weight1/4 cap1 prefactor4/√π. Hence
 C(1)= (1/√π) E[(L+1/2)^-1]+(1/(2√π)) E[(2L)^-1]+(1/√π)[1/2+(1/2)E(2L+1)^-1]
     = [1/2+(5/2)E(2L+1)^-1+(1/4)E L^-1]/√π.
Compute E L^-1= (1/3)log4 from power series −log(1−r) at r=3/4. Also E(2L+1)^-1=∫_0^1 E x^(2L) dx=(1/4)∫_0^1 x²/(1−(3/4)x²) dx=(1/3)[(2/√3)artanh(√3/2)−1]. Substitution proves (3). No unstated lattice prefactor; n=N−1 and √N=√(n+1) exactly. No claim of actual dynamical absorption at δ=1, nor circle/interior-start solution.

## 5. Significance and limits

Parent full Conj3 removes logarithmic rates in δ→0 and establishes all-δ order. This companion yields the true fixed-lattice and near-extreme coefficients, including exact closed strong-variation limit with explicit local-time interpretation. General fixed-law inverse exponential functionals and Doob-transform methods are established prior; novelty scope is the source's marked denominator, simultaneous nonvanishing sequences, and singular endpoint calculation. All conclusions are mathematical properties of the specified endpoint-start stochastic line model, not clinical or biological efficacy statements. No public edits or external contact.
