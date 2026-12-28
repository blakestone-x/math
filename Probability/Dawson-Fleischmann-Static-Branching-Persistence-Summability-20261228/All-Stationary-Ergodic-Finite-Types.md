# Exact persistence and local extinction boundary for all stationary ergodic finite-type static branching media

Internally audited theorem, 28 December 2026. Two independent cold mathematical reviews, director reconstruction and direct historical/source specialty checks passed. This strengthens the [iid persistence theorem](README.md) to arbitrary stationary ergodic finite-type scenery, including periodic correlated scenery, under the symmetric generating-support condition below. External priority remains provisional. No independence or mixing assumptions on types. Strict dimension persistence and historical pathwise recurrence criterion are prior in Dawson–Fleischmann; finite-type explicit boundary and complete extinction follow by the present elementary nonlinear mass proof. No separate named-conjecture count or first-priority assertion. 

## Theorem

Take d≥1 and finitely many fixed local offspring generating functions f_i, critical mean one, at least one nondegenerate type of positive probability. Let ξ=(ξ_x)_{x∈Z^d} be stationary and ergodic for the full spatial translation action on its scenery probability space, with finitely many types and marginal probabilities π_i>0 (omit zero-probability types). It is static, not resampled across time. No other assumption on dependence. Let the reproduction-then-jump motion have symmetric displacement probability p on Z^d whose support generates Z^d as an additive group. Assume scalar scale a_n regular varying with positive index, sup p_n≤C a_n^{-d}, S_n/a_n tight. Nearest-neighbor SRW satisfies these with a_n=√n. Define D_i(z)=f_i(1−z)−1+z, D(z)=∑π_i D_i(z), assume D RV at0 with index 1+α, 0<α≤1. Let initial population be independent Poisson(λ) at each site for fixed λ∈(0,∞), independent of scenery, all individuals' offspring and jumps independent conditional on scenery.

Then for almost every scenery the same exact dichotomy as the iid companion holds:
 • If I=∑_{n≥1} a_n^d D(a_n^{-d})<∞, quenched counting-field law converges locally weakly to invariant field with mean λ at every site. In fact this side holds for every deterministic type assignment from the finite family, as already proved.
 • If I=∞, every finite set is empty with quenched probability tending to one, hence counting-field law converges locally weakly to empty. 
Both statements also hold after averaging for actual annealed law. All slowly varying boundary statements of nearest-neighbor and general scalar stable-domain motion in the previous companion apply unchanged. In particular critical d=2/α for nearest-neighbor: persistence exactly when ∫∞ℓ(s) ds/s<∞ for D(z)=z^{1+α}ℓ(1/z). 

This includes stationary ergodic deterministic-periodic types with a single randomly translated phase (e.g. alternating checkerboard). No assumption of aperiodic walk: symmetric nearest-neighbor p has period two, and a stationary ergodic scenery may retain a −1 eigenfunction under it. The two adjacent time steps below are essential to handle that case. If support generates only a proper subgroup, full-space ergodicity alone is insufficient to force each subgroup averaging projection constant; no assertion in that generality. No continuum superprocess theorem under this broader ergodic assumption is implied.

## Fixed-source dependencies

The preceding iid companion gives self-contained proofs of the nonlinear generating equation T u=Pu−D_ξ(Pu), exact mass balance, independent Poisson generating formula, convergence of counting-field laws, invariance by finite-target truncation even with unbounded jumps, and convergence-side all deterministic scenery proof. Those use no independence or ergodicity of site assignments, only a finite family with D_i≤π_min^{-1}D, convex nonnegative defects, mean-one reproduction, and heat kernel domination. The only use of iid in its divergence proof was uniform smoothing of type indicators; replace that part with the following two-time spectral averaging and annealed-expectation contradiction. Since divergence proves a.s. local extinction per fixed target and z, it gives the desired quenched statement, not merely averaged extinction.

## 1. Spectral averaging despite periodicity

Let U_s act on L² of the scenery law by spatial shift (U_s f)(ξ)=f(τ_s ξ), with τ_s shifting type at x to ξ_{x+s}. Stationarity makes U_s unitary; define K=∑_s p(s)U_s, norm contraction, selfadjoint because p symmetric. The fixed space ker(I−K) consists of constants: if K f=f, then
 ⟨(I−K)f,f⟩ = (1/2)∑_s p(s) ||U_s f−f||₂²=0.
Thus f invariant under each support shift, hence under their generated group Z^d, and ergodicity makes f a constant. This identity holds for complex-valued f too by taking real parts; K selfadjoint.

For type indicator η_i(ξ)=1_{ξ_0=i}, the spectral theorem on σ(K)⊂[−1,1] gives
 ||(K^{h+1}+K^{h+2})η_i−2π_i||₂→0, h→∞,                  (1)
since scalar λ^{h+1}(1+λ) tends to 0 for all λ∈[−1,1) (including exactly −1), and to 2 at λ=1; dominated convergence in spectral measure. Equivalently this is a consecutive-pair averaged Markov-operator ergodic theorem for symmetric walk kernels. No Herglotz theorem beyond standard spectral calculus is needed, and no convergence rate. A single K^h may fail (periodic scenery), while pair sum works. At site y, (K^{h+1}+K^{h+2})η_i(τ_y ξ) equals (P^{h+1}+P^{h+2})1_{ξ=i}(y) by spatial shift and convolution. Stationarity makes L¹ of its difference from 2π_i independent of y and tending to zero by (1). This does not assert pathwise uniform smoothing.

## 2. Exact mass losses and adjacent pair homogenization

Fix a target y_0 and z∈(0,1], start the one-ancestor test defect u_0=z δ_{y_0}, u_{n+1}=T u_n. Put A_n=∑_x u_n(x)↓A_∞≥0, with 0≤u_n(x)≤z p_n(y_0−x). All statements hold for every scenery. Exact nonlinear defect loss L_n is
 L_n=A_n−A_{n+1}=∑_x D_{ξ_x}((Pu_n)(x))≥0.               (2)
Choose integer h=h_n=floor(√n), so h→∞, n−h→∞. Positivity and D≥0 give both Pu_n≤P^{h+1}u_{n−h} and Pu_{n+1}≤P^{h+2}u_{n−h}, pointwise. Counting-sum preservation by P yields exact total L¹ error of the pair:
 ||(P^{h+1}+P^{h+2})u_{n−h}−(Pu_n+Pu_{n+1})||₁
 =2A_{n−h}−A_n−A_{n+1}→0.                                 (3)
Dominated by 2z, so convergence also in scenery L¹ for the right side. No random-environment mean rate required.

For each type i let
 B_{n,i}=∑_{x:ξ_x=i}[(Pu_n)(x)+(Pu_{n+1})(x)].
By (3), symmetry and Tonelli, B_{n,i} differs by a bounded error vanishing in L¹ from
 ∑_y u_{n−h}(y) (P^{h+1}+P^{h+2})1_{ξ=i}(y).
Although u_{n−h} depends on scenery, its deterministic pointwise upper bound gives
 |∑_y u_{n−h}(y)[(P^{h+1}+P^{h+2})1_{ξ=i}(y)−2π_i]|
 ≤ z∑_y p_{n−h}(y_0−y) |((P^{h+1}+P^{h+2})1_{ξ=i})(y)−2π_i|.
Taking expectations over scenery, the absolute bracket has the same expectation for every y by stationarity, tending to zero by (1). The deterministic probability weights sum to one. Thus, as n→∞,
 B_{n,i}−2π_i A_∞→0 in L¹ of scenery, for every i.          (4)
This is annealed convergence in L¹ of the type-mass approximation, not a falsely claimed almost-sure uniform spatial law. It will be enough for an expected-loss contradiction.

## 3. Divergence forces almost-sure complete extinction

Suppose I=∞ but P_scenery(A_∞>0)>0 for this fixed test z δ_{y_0}. Then there are constants a>0, δ>0 with P(A_∞≥a)≥δ. By (4), finite union and Markov, for all sufficiently large n the event
 E_n={A_∞≥a and B_{n,i}≥π_i a for every i}
has probability at least δ/2. No independence between different n or types required.

Let V_n=|{x:|x−y_0|≤R a_n}|∼C_R a_n^d for fixed R appropriately large. Pointwise field domination (4) of old manuscript gives
 (Pu_n)(x)+(Pu_{n+1})(x)≤z[p_{n+1}(y_0−x)+p_{n+2}(y_0−x)].
By tightness of S_n/a_n and RV ratios a_{n+j}/a_n→1 for j=1,2, choose R so the sum of this upper bound outside the ball is at most π_min a/2 for every sufficiently large n, independent of scenery. On E_n each type therefore contributes total mass at least c:=π_min a/2 inside the ball over the two times.

Apply Jensen separately for each type i to 2V_n slots (each site at each of the two times), assigning the actual Pu_n and Pu_{n+1} values in type-i slots, and zero in all other slots. Since D_i increasing convex and D_i(0)=0,
 ∑_{x:ξ_x=i, |x−y_0|≤Ra_n}
    [D_i(Pu_n(x))+D_i(Pu_{n+1}(x))]
 ≥2V_n D_i(c/(2V_n)).
Summing over i and using ∑ D_i≥D (because all π_i≤1), obtain on E_n
 L_n+L_{n+1}≥2V_n D(c/(2V_n))
             ≥c_0 a_n^d D(a_n^{-d}),                       (5)
for fixed c_0>0 and all sufficiently large n. Last inequality follows from RV at fixed positive scaling factor and V_n/a_n^d→C_R.

Taking expectations of nonnegative losses and using P(E_n)≥δ/2,
 E[L_n+L_{n+1}]≥(δ/2)c_0 a_n^d D(a_n^{-d}).
Sum over even n, so loss pairs disjoint. Since summand a_n^d D(a_n^{-d}) is positive RV in n (composition of RV with positive-index RV a_n), ratio of consecutive terms tends to 1. Therefore divergence of its total series implies divergence of its even subseries. But total loss telescopes: ∑L_n=A_0−A_∞≤z pointwise, hence sum of all expected losses ≤z by Tonelli. Contradiction. Thus P(A_∞>0)=0. This is the promised conversion from L¹ averaging to almost-sure extinction: we never infer a.s. convergence of type masses from their L¹ convergence, and no temporal independence of E_n is used.

Apply this at z=1 and each target y_0∈Z^d, a countable intersection. By the exact initial Poisson law,
 P^ξ(η_n(y_0)>0)=1−exp(−λ A_n(δ_{y_0}))→0.
Union bound gives every finite region empty in probability, quenched. Thus limiting invariant field is empty. For convergent series, previous deterministic-scene mass bound applies; Eη_∞(y)=λ at each y and weak convergence as established there. Annealed follows by dominated convergence of local test probabilities. This proves theorem. Move-then-reproduce convention follows as in previous companion via S^n z=P T^{n−1}g_ξ(z), which preserves counting sum and positive singleton test amplitude g_i(z)>0, g_i(z)/z→1 at zero.

## 4. Precise historical credit and priority status

Dawson–Fleischmann, Critical Dimension for a Model of Branching in a Random Medium, PTRF70 (1985)315–334 DOI10.1007/BF00534864, direct https://link.springer.com/content/pdf/10.1007/BF00534864.pdf. Theorem3.1 (3.5) already gives exact fixed-environment persistence criterion in terms of reflected-walk spine summability of g_x(s)=1−f'_x(1−s); this is the historical generalization of Kallenberg and explicitly prior. Theorem5.1 establishes sufficient persistence above critical dimension for stationary ergodic RV media, while their necessary dimension bound assumes iid scenery; Theorem5.2 obtains pure-power normal-domain boundary. Example6.3 exhibits motion slow-variation effect. Source §5 explicitly distinguishes critical dimension behavior. Original companion notes that retaining an exact RV series in the source iid last-exit proof may directly yield the iid series criterion rather than a new principle. Present ergodic extension instead uses exact ℓ¹ nonlinear mass loss and adjacent-time spectral smoothing; it removes independence for the necessity/local-extinction result under fixed finite types and symmetric generating support, including periodic media. We do not claim first pathwise persistence criterion, strict dimension threshold, or general ergodic theorem with arbitrary offspring law fields. This is a restricted but broad exact critical borderline and local-extinction strengthening. Markov operator spectral averaging is classical (selfadjoint contraction plus ergodic fixed-space characterization); no first claim for it.

Source direct priority screening for earlier iid companion and spatial project: WRS full-text 13,837 PDFs/100,595 pages, historical DOI BF00534864 zero, 'branching persistence' 12 pages/10 versions reviewed (different branching systems, persistence unrelated, Kabluchko reference), 'superprocess' four pages one unrelated PD diffusion; Project Diderot327 papers exact filters Dawson Fleischmann/branching persistence/superprocess zero; AI Proof Watch direct branching persistence/superprocess zero; current repository exact historical DOI and Dawson–Fleischmann persistence no hit. Conventional primary searches return historical source and Klenke review, not matching the explicit ergodic finite-type critical criterion with local extinction. Two independent mathematical audits passed; specialty and historical checks are provisional, no settled historical priority.