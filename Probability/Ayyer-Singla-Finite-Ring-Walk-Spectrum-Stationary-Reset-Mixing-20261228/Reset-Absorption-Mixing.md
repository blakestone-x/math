# All-rate sharp total variation profile for Ayyer–Singla matrix-ring walks

Frozen candidate December 28–29, 2026; independent cold audits needed. No public edits, no external acceptance claim.

## Exact source and prior

A. Ayyer and P. Singla, Random motion on finite rings I: commutative rings, arXiv:1605.05089v4 §7 final lines1259–1262, notes their mixing bound uses only addition and asks to understand faster mixing by exploiting multiplication. The corresponding precise noncommutative model is their sequel arXiv:1807.04082v2, §1 prose and Eq1.1, with uniform addition and conjugacy-invariant multiplication; uniform specialization is explicitly defined and solved for stationary/spectrum of M2 in §5. We take uniform multiplication on full matrix ring M_d(F_q), not arbitrary multiplier. Right multiplication convention (source Eq1.2 left; opposite ring or transpose interchanges). The source's elementary reset coupling already gives upper bound (1−α)^t, credited; here exact asymptotic profile captures multiplication-driven coalescence and resolves quantitative mixing for this whole family, not a first mixing bound nor arbitrary finite rings. Companion note Ayyer-Singla-FiniteRingWalks-AllNoncommutativeRings-ConjugacyInvariantMultipliers-Exact-StationaryLinearDenominator-UniformFullSpectrum-SemisimpleRankFormula-20261229 (12150 B) gives stationary rank probabilities exactly, source prior TruReTuring commutative splitting explicitly credited. This companion independently requires no new denominator result.

Prior A. Kovacs, Products of matrices over a finite field, Illinois J. Math. 32 (1988), 211–221, DOI 10.1215/ijm/1255989126, direct https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-32/issue-2/Products-of-matrices-over-a-finite-field/10.1215/ijm/1255989126.pdf , Eqs(4)–(6) and earlier [5], exact finite rank and zero-product probability for iid uniform matrices. Those finite-product distributions are PRIOR, not a new result. R. Van Peski, Reflecting Poisson walks and dynamical universality in p-adic random matrix theory, arXiv:2312.11702, directly PDF Thm1.5 pp9–10 and Prop8.5/8.6 §8, proves p-adic edge dynamics on time scale p^N, assuming initial signature diverges to ∞ toward left (finite rank mod p when fixed signature), and bulk fully nonsingular starts away from upper corank boundary. His general reflecting-particle limit includes finite-rank mod-p edge dynamics; the geometric jump rate and p-adic scaling are prior, not first. His other arXiv:2310.12275 bulk Theorem1.2 (log_p s far from both 0 and N) gives finer bulk corank statistics, credited. Our proof uses elementary finite field calculation and boundary entrance from identity/high rank to derive reset-walk worst-TV, not a new broad p-adic process. Direct source-specific indexed searches plus WRS live 1807.04082 zero; broad finite rings returned 82 unrelated first 80; no exact reset-product profile located. Repo source 1605.05089 zero. Additional direct archive gate still for release.

## 1. The main sharp profile

Let d≥2 (dimension may vary), q any prime power (may vary), N=q^d, N→∞. Let B_t=A_1⋯A_t be product of iid uniform d×d matrices over F_q, B_0=I_d, and T_d=inf{t≥0:B_t=0}. Let Q_α be Ayyer–Singla transition on all matrices, each step reset uniformly with probability α∈(0,1], otherwise right multiply by A iid uniform. Its stationary law is π_α. Define worst-start d_{d,q,α}(t)=max_x ||Q_α^t(x,·)−π_α||_TV, TV supremum over events, integer t≥0. Put c_{r,q}=(q^r−1)/(q−1) and
  S_q = sum_{r=1}^∞ E_{r,q}, independent E_{r,q} exponential rate c_{r,q},
  H_q(s)=P(S_q>s), s≥0.
The sum is finite a.s. and in mean, since c_{r,q}≥q^{r−1}; H_q continuous, strictly decreasing from 1 to 0, q sequentially variable allowed.

**Theorem.** Along every d≥2, q prime-power sequence with q^d→∞,
  sup_{0<α≤1,t∈Z_+} |d_{d,q,α}(t)−(1−α)^t H_q(t/N)|→0,
taking 0^0=1. More precisely one has the entirely finite sandwich for any 1≤r≤d−1,
  (1−α)^t [P(T_r>t)−(q^r−1)/(q^d−1)]
    ≤ d_{d,q,α}(t) ≤ (1−α)^t P(T_d>t),
where T_r is extinction time of the pure multiplication rank chain started at any fixed rank r. For r=floor(d/2), both survival functions approximate H_q(t/N) uniformly in t. The lower start may be any fixed rank-floor(d/2) matrix, independent of α and t; no optimization beyond this asymptotic.

Proof of sandwich. Let b=1−α. Condition on no reset up to t; otherwise distribution depends only on most recent reset time and independent subsequent multipliers, independent of initial input. In particular stationarity and decomposition give signed identity
  Q_α^t(x,·)−π_α = b^t [Law(x B_t)−Law(Y B_t)]
with Y independent of multipliers and stationary. Coupling the two products with the same B_t, they coincide whenever B_t=0. This proves upper bound. For lower choose x of rank r and fixed image W. The law xB_t is supported on matrices with image contained W. Meanwhile law YB_t is invariant under left multiplication by every invertible matrix: stationarity π is left-invariant by uniqueness/equivariance, and shared independent right multipliers preserve this. Conditional on rank j≥1, its image is uniform among all j-dimensional subspaces (GL acts transitively). For any such image, uniform nonzero vector in it is uniform among all nonzero vectors, so chance image is contained W is at most (q^r−1)/(q^d−1), uniformly in j. Thus event A={nonzero matrices with image⊆W} has Law(xB_t)(A)=P(T_r>t), Law(YB_t)(A)≤that ratio. Signed identity and supremum prove lower. A negative lower bracket merely gives vacuous bound, valid. At t=0 same proof with B_0=I. If α=1, t≥1 both sides zero. No requirement Y nonzero.

## 2. Pure multiplicative rank chain and uniform absorption approximation

Multiplication by a fresh uniform A sends any fixed rank r matrix to rank of uniform r×d matrix (choose coordinates so its image dimension r, its action on uniform independent columns gives independent uniform image vectors). Rank cannot increase. The probability to remain at r is
  λ_{d,q,r}=∏_{j=0}^{r−1}(1−q^{j−d}).
Let p_{d,q,r}=1−λ_{d,q,r}. For all r≥1,
   p_{d,q,r}≥q^{r−1−d}=q^{r−1}/N.
Holding time at rank r before strict decrease is geometric on {1,2,...} with parameter p_{d,q,r}. It is independent of the exit rank and of subsequent holds by memorylessness and iid multipliers. Some ranks are skipped. In particular for first time T_{≤K} from any rank ≤d,
  E T_{≤K}/N ≤ Σ_{r>K} q^{1−r} ≤ 2 q^{-K}.
One may dominate the total holds by independent Geom(q^{r−1}/N) for r=1,...,d, since ranks visited at most once and actual hold parameter no smaller. Formal construction preassign independent exit ranks and holds to each level of finite Markov chain; use independent uniforms to monotone couple hold lengths.

Rank trajectories are stochastically monotone in starting rank: take nested initial image dimensions and use left multiplication by the same fresh iid uniform matrices, which preserves image inclusion. Left and right rank chain transition kernels coincide, since rank of d×r and r×d uniform matrices same by transpose. Therefore T_r monotone in r.

First fixed q, d→∞. For each fixed r≥1,
  N p_{d,q,r}→c_{r,q}.
Also probability to lose at least two ranks in one step is O_{q,r}(N^{-2}): view uniform map F_q^r→F_q^d, rank loss≥2 entails vanishing on some 2-dimensional subspace; union finite [r choose2]_q each with probability q^{-2d}. The convention r=1 gives zero. Given a departure (probability ≥1/N), chance of skip is O_{q,r}(N^{-1}). For any fixed K, starting rank K visits every integer from K down to0 with probability→1. Independent geom holding times divided by N converge jointly to independent Exp(c_{r,q}), yielding T_K/N⇒S_{q,K}=Σ_{r=1}^K E_{r,q}. More generally for fixed J<K, first passage to ≤J scaled converges to sum r=J+1,...,K (and joint passage times).

For any r_d→∞, including d and floor(d/2), monotonicity gives T_{r_d}≥_st T_K for all fixed K eventually. Conversely stop at first rank≤K, use strong Markov and monotonicity to bound residual by law T_K; first-passage expected duration/N≤2q^{-K}, uniformly. Thus for any ε>0,
  P(T_K/N>s) ≤ P(T_{r_d}/N>s)
      ≤ P(T_K/N>s−ε)+2q^{-K}/ε.
Independent coupling of residual not needed for this inequality (conditional tail uniformly bounded). Let d→∞, K→∞, then ε↓0; S_{q,K}↑S_q a.s., continuity of S_q yields T_{r_d}/N⇒S_q. Continuity follows because independent E_{1,q} Exp(1) plus independent finite nonnegative sum. Strictly decreasing survival H_q on all s≥0: independent summable other exponentials have positive chance sum<δ for every δ>0 (truncate finite sum and use small tail via Markov). Convolution with Exp(1) then puts positive probability into every nonempty interval of positive real t. Weak convergence to continuous cdf implies uniform convergence of cdfs (finite monotone grid on compact plus tails), hence uniform integer time approximation.

Next q→∞, d≥2 arbitrary. For all starting rank r≥1,
  E T_{≤1}/N ≤ 2/q→0,
and by monotonicity T_r≥_st T_1 exactly Geom(1/N), because rank-one survival probability is 1−q^{-d}. By strong Markov,
  P(T_1/N>s) ≤ P(T_r/N>s) ≤ P(T_1/N>s−ε)+2/(q ε).
Hence T_r/N⇒Exp(1) uniformly over r≥1. Also S_q=Exp(1)+tail whose mean≤2/q; so S_q⇒Exp(1) and both CDF convergences uniform. For arbitrary q^d→∞, any subsequence has further subsequence with q fixed (necessarily d→∞) or q→∞. This proves sup_t error (for r=floor d/2 and d) along the full family. The image ratio for r=floor(d/2) tends zero whenever q^d→∞. Apply sandwich, proving main theorem.

Optional uniform all positive moments of absorption: the above independent geometric domination gives, for every fixed θ∈(0,1), uniformly for sufficiently large N (all q,d),
  E exp(θ T_d/N) ≤ C_θ.
Indeed put p_r=q^{r−1}/N; for G~Geom(p),
  E exp(θ G/N)=p e^{θ/N}/[1−(1−p)e^{θ/N}]
              = e^{θ/N}/[1−((1−p)/p)(e^{θ/N}−1)].
For all sufficiently large N, e^{θ/N}−1≤θ'/N with θ<θ'<1. The log of this expression is ≤ θ/N + C_{θ'}q^{1−r}. Sum over r≤d, use d/N≤1 and geometric bound. Markov/UI yields convergence of all fixed positive moments of T_{r_d}/N to S_q when q fixed and r_d→∞, or Exp(1) moments for q→∞ any r≥1. This is an independent finite-product endpoint consequence, older exact Kovacs finite product probabilities credited. No first finite-product enumeration.

## 3. Reset scale phases and mixing times

For fixed q (d→∞), αN→a∈[0,∞), any s≥0 gives at t=⌊sN⌋,
  d(t)→ e^{−as} H_q(s).
For q→∞ replace H_q by e^{−s}; limit e^{−(a+1)s}. If αN→∞ and α→0, for t=⌊s/α⌋ one has t/N→0, H_q(t/N)→1 uniformly in q (H_q(s)≥e^{−s}), and d(t)→e^{−s}. If α converges positive constant or varies away from 0, integer-time profile is uniformly d(t)=(1−α)^t+o(1): for bounded t, H_q(t/N)→1 uniformly, while (1−α)^t uniformly small at large t. In particular for αN→0, extinction dominates reset on scale N. For αN→a finite, both mechanisms contribute multiplicatively, not additively. For fixed ε∈(0,1), when time scale diverges the mixing time divided by that scale converges to the unique solution of the continuous strictly decreasing profile=ε. Proof bracket discrete times on both sides and use TV contraction. All these divergent time regimes have NOT cutoff in the usual fixed-ε ratio sense: the profiles continuous and strictly decreasing with distinct positive ε-quantiles. For α bounded away from0 mixing time bounded; no cutoff statement there. At exact integer threshold for fixed α only profile and potential ±1 mixing-time ambiguity, no exact rounded equality claim.

d=1 field deliberately excluded from universal profile because no nontrivial proper image subspace exists. The source field stationary formula directly gives sharp finite profile in that case: let λ=(q−1)/q, p=π(F_q\{0})=αλ/[1−(1−α)λ]. At t≥1, nonzero initial multiplication product has mass λ^t on uniform nonzero field; zero initial always zero. Under stationary start pure multiplication has mass p λ^t on uniform nonzero. Thus d(t)=(1−α)^t λ^t max(p,1−p) for t≥1. At t=0, d(0)=1−min(p/(q−1),1−p), as usual. This formula already follows elementary source field calculation and not a separate novelty claim. It illustrates necessity d≥2.

## 4. Stationary low-rank boundary law, fixed q

For fixed q,d→∞, let R_q(s), s>0, be pure-death process entering from ∞ with independent holds Exp(c_{r,q}) at ranks r≥1, rank0 absorbing. Define τ_q(j)=Σ_{r=j+1}^∞ E_{r,q}, j≥0; set R_q(s)>j iff s<τ_q(j). Since tail means→0, finite rank at every s>0 a.s.; this specifies process by all passage times. For pure matrix product from identity or any r_d→∞, one-dimensional rank convergence at each s>0 holds because P(rank(t)>j)=P(T_{≤j}>t); repeat Section2 sandwich with target j replacing 0. Each τ_q(j) continuous for finite j. Full finite-dimensional rank convergence can also be obtained via finite Markov kernels after first positive time: rank at first s_0 tight by expectation high-rank entrance bound, fixed finite state kernels converge by independent holds, strong Markov makes joint rank transitions Markov. We claim this finite-dimensional law only, not path-tightness at 0 in ordinary finite-rank topology.

At reset-walk stationarity, rank equals rank of product of G+1 iid uniform matrices, independent G∼Geom_on_zero(α). This follows geometric age decomposition as earlier denominator note, but requires no spectral proof. If αN→a∈(0,∞), (G+1)/N⇒E with independent Exp(a); by monotonicity and continuous fixed-time limits, each rank tail probability converges to P(R_q(E)>j)=P(E<τ_q(j)), hence full stationary rank law converges to R_q(E). One may prove directly by distribution function P(G+1<T_{≤j}) and independent convergence of the times. If αN→0, G/N→∞ in probability, T_d/N tight, so stationary rank→0 in probability. If αN→∞ at fixed q, G/N→0 in probability while each T_{≤j}/N has positive limit τ_q(j) a.s., so stationary rank→∞ in probability. For q→∞ and αN→a∈(0,∞), absorption →Exp(1), all times to rank≤1 negligible, so stationary rank tends to {0,1}, with P(1)=a/(1+a). If q→∞ and αN→∞, no universal divergence of rank (d may be bounded), only nonzero probability→1. No claim general nonuniform entries or q-varying multicomponent decomposition in this companion.

## 5. Verification boundaries

Source §7 explicitly general ring mixing question; main result resolves the full uniform matrix-ring family d≥2 at every α, q, dimension scale, not all arbitrary finite rings. Covariances/product processes in earlier work do not by themselves imply worst TV; support witness fixed proper image makes upper bound sharp. Two independent cold checks should scrutinize (i) signed renewal decomposition and lower support event, (ii) rank hitting order and uniform all q,d limits, (iii) source and Kovacs/Van Peski exact prior scope. No publication or external claim until checks.
