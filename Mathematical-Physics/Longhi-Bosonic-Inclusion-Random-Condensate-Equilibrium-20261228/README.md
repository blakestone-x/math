# Exact finite-density equilibrium of the globally reciprocal bosonic Lindblad chain: random microscopic condensate and infinite-valley profile

Two independent mathematical audits passed. Direct prior screening found no matching growing-chain centered joint occupation theorem; priority remains provisional. Stefano Longhi, *Erratic Liouvillian Skin Localization and Subdiffusive Transport*, arXiv2602.14698v2 https://arxiv.org/html/2602.14698v2, latest April 7 2026; source Eqs(6),(7) define number-preserving asymmetric incoherent bosonic hopping on an open chain with iid h_n=±h, and §§3–4 address mostly N=1. Appendix C Eqs(47)–(49) give exact nonlinear moment equation then factorize it approximately, noting dilute occupation regime. We solve the exact purely dissipative J=0 equilibrium in every fixed total-particle sector and its thermodynamic condensate profile for all diverging particle sequences, not only finite density; also finite particle number limit. This is a source-related missing many-particle equilibrium theorem, not source's already established single-particle localization or a literal named conjecture. No statement about dynamics at J≠0, relaxation rates, coherence-assisted perturbed rates, bosonic Sinai time law, actual hardware, or finite-time mean-field approximation. Random environment globally reciprocal in the source sense of iid fair binary increments; not conditioned on exact zero sum.

Mandatory substantial priors: Grosskinsky–Redig–Vafayi, *Condensation in the Inclusion Process and Related Models*, J Stat Phys142 (2011)952–974 DOI10.1007/s10955-011-0151-9 arXiv1009.2799, Theorem2.1 reversible product negative-binomial inclusion measures, §3 condensation at a unique most favorable site in fixed-size/asymmetric environments with particle number diverging. Our diagonal product m/2=1 geometric law and basic fixed-environment condensation mechanism are prior. Golosov (1984) and Gantert–Peres–Shi, *The infinite valley for a recurrent random walk in random environment*, arXiv0708.1739, classical one-sided conditioned potential and infinite-valley random walk local-time laws. The Doob-conditioned walk mechanism itself is prior. Here genuinely distinct content is the combination for growing random-rate bosonic chain, exact random number of tied condensate sites, uniform control of the whole microscopic excitation cloud, simultaneous finite-size/particle-number limits, and full joint law with random Dirichlet condensate fractions. No first inclusion-condensation or infinite-valley construction claim. Direct original source current and cited priors checked; direct WRS/Diderot etc and independent priority still required.

## 1. Model and result

Let L≥2 sites labeled 0,…,L−1 on open chain. On bond i→i+1 rates J_i^R=Q exp(−h ε_i), J_i^L=Q exp(h ε_i), ε_i independent fair ±1, h>0 fixed, Q>0. Purely dissipative Lindblad jump operators from source Eq(6) L_i^R=√J_i^R a_{i+1}†a_i and L_i^L=√J_i^L a_i†a_{i+1}, H=0. Work in total boson number N_L=n fixed for each L (may diverge with L); dimension of Fock sector finite. Let S_0=0, S_j=∑_{i<j} ε_i for j=0,…,L−1, m=min_j S_j, τ=first j with S_j=m, V_L(z)=S_{τ+z}−m for −τ≤z≤L−1−τ, and ∞ elsewhere (exp(−2h∞)=0). Let I_L={z:V_L(z)=0}, K_L=|I_L|. Let n_j denote occupation numbers measured in the unique stationary state conditional on environment; all joint limit statements are under annealed environment and this stationary sampling law.

**Exact finite sector law:** unique faithful stationary state is diagonal with
 π_{L,N}(n)=Z_{L,N}^{−1} 1_{∑ n_i=N} exp(−2h ∑ S_i n_i).
Every sector evolves to this state. Q controls time only, not stationary law. Diagonal chain is asymmetric inclusion process with m/2=1.

**Microscopic environment limit:** as L→∞, V_L locally converges in law to V on Z defined by V(0)=0, its right half V(j) for j≥0 the simple symmetric walk conditioned to stay nonnegative forever, i.e. Doob h-transform of killed-at−1 walk with h(k)=k+1; its reversed left half V(−j) for j≥1 starts at1 at j=1 and evolves independently as walk conditioned strictly positive (killed-at0 transform h(k)=k). These are independent; first minimum choice enforces no further left zeros. Moreover jointly
 τ/(L−1)⇒U (arcsine law density 1/[π√(u(1−u))]), independent of V,
 I_L⇒I={z:V(z)=0} as finite subsets (via ℓ¹ indicators), K_L⇒K with P(K=k)=2^{-k}, k≥1.
Weights w_L(z)=exp(−2h V_L(z)) converge jointly with local environment in ℓ¹ to w(z)=exp(−2h V(z)); ∑w finite a.s.

**All diverging particle sequences N_L→∞, no density restriction:** define excited occupations E_L(z)=n_{τ+z} 1_{V_L(z)>0} on chain, zero outside/minima. Conditional on limiting environment V, let E(z) independent Geom on nonnegative integers with P(E(z)=j|V)=(1−w(z))w(z)^j at V(z)>0, and 0 at minima. The sum S_exc=∑ E(z) finite a.s., and
 (τ/(L−1), V_L, 1_{I_L}, E_L, C_L) ⇒ (U,V,1_I,E,C),
where V_L has product/local topology including ∞, 1_I and E have ℓ¹ topology, and C_L(z)=n_{τ+z}/N_L on minima, zero elsewhere. Limiting C supported on finite random I; conditional on V (hence K), its K fractions have Dirichlet(1,…,1) law, independent of E conditional on V. Dirichlet uniform on K−1 simplex, K=1 point mass1. In particular ∑ E_L tight (indeed uniformly bounded expectation), all but O_P(1) bosons condense on random set of sites minimizing S, and N^-1∑ n_j δ_{j/(L−1)}⇒δ_U as random macroscopic probability measures. Despite possible ties in lattice landscape, exact tie multiplicity geometric; mass can split randomly across microscopically separated sites. Probability K=1→1/2, and no boundary-pinned macroscopic localization. Equilibrium statements only.

**Bounded N sequences:** if N_L=N_0 fixed, limiting occupation array about first minimum in ℓ¹ is finite canonical gas of total N_0 on infinite environment V with weights ∏ w(z)^{n_z}, normalized by finite complete homogeneous sum. Also joint with independent macroscopic U and V; no full-condensate claim at N fixed. For N_0>0 normalized macro measure still ⇒δ_U, since finite particles' centered positions tight. N=0 vacuum trivial. Arbitrary integer sequences covered subsequentially by diverging or fixed N.

## 2. Exact equilibrium from inclusion reversibility and Lindblad uniqueness

In Fock basis occupation n, matrix element of a_{i+1}†a_i takes n to n−e_i+e_{i+1} with amplitude sqrt[n_i(n_{i+1}+1)]. Thus diagonal density matrix induces Markov right rate J_i^R n_i(n_{i+1}+1), reverse left J_i^L n_{i+1}(n_i+1); anticommutator diagonal since each adjoint product diagonal. Exact inclusion chain, not mean field. Detailed balance move n→n' rightward: reverse rate from n' is J_i^L(n_{i+1}+1)n_i, ratio J_i^R/J_i^L=exp(−2h ε_i). Weight ratio π(n')/π(n)=exp(−2h(S_{i+1}−S_i)) same. Finite N-sector connected by moves, unique faithful invariant diagonal law. This is geometric specialization already included in Grosskinsky–Redig–Vafayi product-measure theorem.

For uniqueness in full quantum sector, let σ_* diagonal full-rank stationary state, L^* adjoint Heisenberg generator. For any A,
 L^*(A†A)−L^*(A†)A−A†L^*(A)=∑_j[L_j,A]†[L_j,A].
If A peripheral eigenvector L^*A=iω A, ω real, trace against σ_* and use stationarity; left expectation zero, hence each commutator vanishes by faithfulness. Both directed jumps present on every bond, so A commutes with a_{i+1}†a_i and a_i†a_{i+1}, and commutators n_{i+1}−n_i. Together with fixed total N, differences determine all n_i, so A diagonal in Fock basis (joint eigenspaces 1D). Commutation with connected moves forces diagonal entries equal. Thus only peripheral eigenoperators scalars at zero. Finite-dimensional unital CP adjoint semigroup uniformly operator-norm bounded, eigenvalues nonpositive real part and zero has no nontrivial Jordan block. Consequently unique invariant state and convergence from every sector density matrix. N=0 sector dimension1. No convergence speed or H≠0 claim.

## 3. Explicit random walk valley at first minimum

Source Eq(11) random potential sum; sign checked from detailed balance P_{i+1}/P_i=e^-2h ε_i. At τ first minimum, left reversed path S_{τ−j}−S_τ strictly positive for j=1,…,τ; right path S_{τ+j}−S_τ nonnegative for j=0,…,L−1−τ. Conversely these conditions characterize τ as first minimum. Independent increments before and after fixed index m, and symmetry reversing/negating left increments. Conditional τ=m, two pieces independent simple walk paths subject only to strict-positive/nonnegative survival over deterministic lengths. Strict-positive left starts with deterministic +1 and after shift downward by1 is standard nonnegative meander length m−1. No parity assumption on L−1; first min resolves ties.

Let p_j^+(0,k)=P(S_j=k, S_i≥0 all i≤j). Reflection gives p_j^+(0,k)=P(S_j=k)−P(S_j=k+2) on compatible parity and 0 otherwise. Exact binomial ratio gives difference factor 2(k+1)/(j+k+2) times first term for k≤j, including k=j (second mass0). Central binomial bound and ratio product from central parity site imply
 p_j^+(0,k)≤C (k+1)(j+1)^−3/2 exp[−c k²/(j+1)].          (3.1)
Indeed successive binomial ratios away from center are (j−k)/(j+k+2)≤exp(−c(k+1)/(j+1)), product Gaussian bound, central mass≤C/√(j+1) by Stirling. Constants absorb j=0. Let s_n(k)=P_k(stay≥0 through n). Reflection gives s_n(k) as sum of k+1 compatible-parity binomial masses on interval of length 2k+2 (bounded by1): hence
 s_n(k)≤C min(1,(k+1)/√(n+1)), s_n(0)≥c/√(n+1), and for fixed k,
 s_n(k)∼(k+1)√(2/π n).                         (3.2)
Interval [−k,k+1] contains exactly k+1 admissible parity positions, each local central CLT mass∼√(2/π n). 

For conditioned nonnegative walk length n the level probabilities at time j are
 P(S_j=k|survive n)=p_j^+(0,k) s_{n−j}(k)/s_n(0), j≤n.         (3.3)
For each fixed initial path length, survival ratio at fixed terminal height k tends k+1 by (3.2), so path law tends Doob transform h(k)=k+1. Right transition from k: up (k+2)/(2(k+1)), down k/(2(k+1)); at0 up a.s. Shifted strict-positive left gives h(k)=k, up (k+1)/(2k), down (k−1)/(2k) for k≥1. Standard infinite-valley construction, derived here from finite-horizon first global minimum.

Donsker invariance for rescaled S and unique Brownian minimum on [0,1] yields τ/(L−1)⇒U arcsine minimum-time. Both τ and L−1−τ tend∞ in probability, including τ=0 or terminal events whose probabilities vanish. For fixed neighborhoods, conditional joint local law given τ=m tends product limit as both lengths→∞, uniformly once both exceed growing threshold (deterministic sequence limits). Thus V_L⇒V locally jointly with τ fraction→U independent: bounded test of τ fraction times bounded finite-window test, conditional expectation latter tends deterministic constant in probability, bounded hence L¹.

## 4. Uniform near-minimal counts and weighted spatial tails

Finite-window convergence alone does not control infinitely many weakly occupied sites. From (3.1)–(3.3) obtain for every n,k and R≥1
 E[∑_{j=R}^n 1_{S_j=k}|survive n]≤C (k+1)²/√R.          (4.1)
For j≤n/2 survival ratio≤C(k+1), so sum from R bounded by C(k+1)²∑_{j≥R}(j+1)^−3/2≤C(k+1)²/√R. For j>n/2, p_j^+≤C(k+1)(n+1)^−3/2, ratio ≤C√(n+1) min(1,(k+1)/√(n−j+1)), sum≤ C(k+1)/(n+1) × ∑_{l≤n/2} (k+1)/√(l+1) ≤ C(k+1)²/√(n+1) ≤ C(k+1)²/√R when n≥R (otherwise empty). Uniform all n.

Sharper total level count:
 E[∑_{j=0}^n 1_{S_j=k}|survive n]≤C(k+1).               (4.2)
For early half keep Gaussian factor exp(−c k²/(j+1)) in (3.1); ∑_{j≥0}(j+1)^−3/2 exp(−c k²/(j+1))≤C/(k+1) (split j≥(k+1)² tail, earlier dyadic blocks), giving O(k+1). Late half use min≤1 in prior bound for total O(k+1). Uniform n,k. Strict-left shifted meander satisfies same bounds up to constants, conditional averaging over τ preserves. Thus centered V_L:
 E #{z:V_L(z)=k}≤C(k+1),
 E #{z: |z|≥R,V_L(z)=k}≤C(k+1)²/√R                 (4.3)
for R≥2 (adjust constants for strict shift by1), all k≥0. Include global minima k=0. Pass to limit by local convergence and monotone exhaustion/Fatou. For fixed h>0,
 sup_L E∑_{|z|≥R} e^-2h V_L(z) ≤ C_h/√R,
 sup_L E∑_z e^-2h V_L(z)≤C_h.                           (4.4)
Finite-window convergence plus Markov tail yields ℓ¹ convergence in distribution of weights and min indicator (same for I via k=0) jointly V,U. ∑w(z)<∞ a.s.

K law: left strictly positive, right Doob h-walk starts0. From1 probability of ever hitting0 is h(0)/h(1)=1/2. To justify Doob change at finite hitting time: P^h_1(τ0=n)=h(0)/h(1) P_1(τ0=n,τ_-1>n), original walk cannot hit−1 before0; sum n and recurrence. Every departure from0 goes to1, subsequent return probability1/2 by strong Markov. Thus K total visits to0 including initial geometric P(K=k)=(1/2)^k. K function of V; no independence assertion.

## 5. Exact canonical tilt and its uniform disappearance as N→∞

Fix environment. Relative min heights give weights ∏ w_L(z)^{n_z}. Nonminimum sites w_L≤e^-2h<1. Let independent E_L^0(z) be Geom with P(j)=(1−w)w^j at V_L(z)>0 finite, deterministically0 elsewhere (including outside and minima). Let B_L=∑ E_L^0. From (4.4),
 E B_L≤E∑_{V_L>0 finite} w_L/(1−w_L)≤C_h,
 sup_L E∑_{|z|≥R} E_L^0(z)≤C_h/√R.                 (5.1)
Joint laws (U_L,V_L,I_L,E_L^0) converge to (U,V,I,E): finite-coordinate conditional geometry depends continuously on integer heights (∞ gives zero occupancy; 0 isolated and set to empty), uniform ℓ¹ tail passes to E and gives joint full ℓ¹ convergence. Conditional independence over finite nonminimum sites identifies E given V, E finite sum a.s., U independent.

In canonical law, given offmin occupations sum s≤N, there are binom(N−s+K_L−1,K_L−1) ways to allocate remaining particles across K_L minima, equal weight. Therefore offmin law equals independent geometry tilted by
 b_{N,K}(s)=1_{s≤N} binom(N−s+K−1,K−1)/binom(N+K−1,K−1), 0≤b≤1.
For K=1 indicator s≤N. Fixed K,s finite b→1 as N→∞ uniformly on bounded K,s. Tight K_L (4.3), B_L (5.1) imply E_env E_0 b_{N_L,K_L}(B_L)→1 for any N_L→∞, no relation L. Given env, independent-geom law P_0 is mixture of tilted and rejected laws with weights E_0b,1−E_0b (rejection acceptance b); TV≤1−E_0b. Thus integrated TV between true excited law and independent geometry conditional same env→0, no tiny-denominator issue. Moreover E_π s≤E_0 B_L because b(s) nonincreasing, covariance with s nonpositive by independent-copy Chebyshev; divide by E_0b>0. Thus uniform mean bound for total excited occupation. No all-moment bound claimed.

Given env and excited occupations, vector on ordered minima uniform over weak compositions of N−s into K compartments. Equivalently draw independent Dirichlet(1,…,1) D_K conditional K, then multinomial N−s trials with probabilities D_K: integrated mass constant (N−s)!(K−1)!/(N−s+K−1)! by Beta integral. N→∞, s and K tight, minima indicator ℓ¹ convergence with tight positions, so centered normalized minimum occupation converges in ℓ¹ to C. For fixed K, conditional summed-square error of multinomial fractions vs D_K ≤1/(N−s), hence ℓ¹ error tends0 uniformly on bounded K; scaling (N−s)/N→1. Independent uniforms for each K provide joint sampling and conditional independence D_K from E given V. Truncation to finite K and tight discrete positions gives joint convergence with valley. All normalized offmin mass s/N→0. Minima O_P(1) centered offsets by indicator ℓ¹ tightness, normalized positions differ from τ/(L−1) by o_P(1), yielding macro δ_U. No quenched limiting environment asserted; statements annealed.

## 6. Fixed particle number

For N=N_0 fixed, summable weights w(z) with at least one weight1. Canonical normalizer h_N(w)=∑_{finite arrays n:∑n=N}∏w(z)^{n_z}, finite since ≤(∑w)^N (every monomial appears in ordered expansion coefficient≥1), and ≥1. Configurations with some particle outside |z|≤R total unnormalized weight ≤
 (∑w)^N−(∑_{|z|≤R}w)^N ≤ N(∑w)^{N−1}∑_{|z|>R}w.
Uniform (4.4) tail and tight total weight yield canonical tail probability vanishes annealed (truncate total weight, denominator≥1, bound prob by1). On finite windows conditional canonical law continuous in weights (min at z0 always), finite polynomial normalizers. Hence w_L ℓ¹ and local environment convergence imply full joint convergence in ℓ¹ of occupation array to infinite canonical law at N_0. Macro δ_U if N_0>0 as above, but all-at-min fraction need not→1.

## 7. Scope and priority

Direct source v2 Eqs(6),(7) lines88–102 and Eq(47)–(49) lines310–323; finite-density equilibrium not treated by its single-particle exact rate equation, Appendix C mean field only. Prior direct Grosskinsky–Redig–Vafayi arXiv1009.2799 Thm2.1 and fixed-environment condensation, Gantert–Peres–Shi arXiv0708.1739 Golosov infinite valley, classical ballot/arcsine and Dirichlet-multinomial credited. Current conventional searches exact Longhi title+many bosons condensation and Sinai inclusion environment returned those related works, no exact joint random-K Dirichlet thermodynamic statement found; exact repo 2602.14698 and Longhi Sinai condensation zero. Need independent direct specialty archive prior and current live repo before release. Exact equilibrium theorem only; no dynamic Sinai at high density, coherent effects, physical experiment. Separate weak-disorder h_L→0, h_L√L→κ critical random continuum density crossover planned, not proven here; (4.2) useful for that. No public edits.
## Weak and mesoscopic disorder (audited companions)

- [Weak disorder with fixed positive particle density](Weak-Disorder-Crossover.md): complete κ=h√L crossover, random Brownian critical density for finite positive κ and fluid/condensed branches, homogeneous and strong-disorder endpoints.
- [Mesoscopic dilute equilibrium](Mesoscopic-Dilute-Equilibrium.md): h→0, h²L→∞ and arbitrary particle scale Nh². Relative microscopic valley converges to independent BES3 sides. The resulting capacity threshold has an explicit distribution from the known Borodin–Salminen/Donati-Martin–Yor Bessel integral identity (not a new identity); exact new proposed canonical threshold and continuum cloud/condensate laws.

Both each passed two independent mathematical audits ([weak](Audit-Weak-Independent.md), [mesoscopic](Audit-Mesoscopic-Independent.md), [both](Audit-Both-Geometry.md)). Prior stationary inclusion condensation and conditioned walk results are fully credited. These are equilibrium results only, J=0 fair binary open-chain model; no actual physical device or transport dynamics claim.
