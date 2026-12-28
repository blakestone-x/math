# Critical catalytic branching on arbitrary exterior domains: exact all-moment time asymptotics and weighted catalytic profile

28 December 2026. Two independent cold internal mathematical/source audits passed. No external priority, peer-review, physical or engineering claim.

## 1. Primary sources and scope

**Priority correction (28 December 2026).** Zixuan He, [WRS-P003323-v1](https://worldresearchstate.com/research/papers/WRS-P003323/v/1/), 4 December 2026, already establishes the exterior Steklov threshold for constant fully catalytic q, the subcritical terminal mean 1+q P₀(Λ−qI)⁻¹1, and all d≥3 critical mean equivalents with exact geometry-dependent constants. His unit-normalized principal trace v and monopole coefficient C coincide with φ and A under constant q. The d=3 formula 2U√(Dt)/(√π A), d=4 formula 4U Dt/(A log t), and d≥5 coefficient (∫Γ qφ)U Dt/∫Ω U² exactly match our Theorem 2 critical k=1 specialization (the reference scales inside log are immaterial asymptotically). This part is an independent reconstruction, not a first answer; the distinct scope of this packet is arbitrary smooth nonuniform, possibly partially zero reactivity and all higher factorial moments, with the separate terminal point-law and near-critical fold extensions. The original exact-ID negative search below is historical and superseded by this broader-match search. No mathematical change.

Grebenkov–Ye, *The geometric control of boundary-catalytic branching processes*, arXiv2512.05637v3 (4 Mar 2026), JCP164 104106, DOI10.1063/5.0322561, https://arxiv.org/html/2512.05637 §III.6 lines166–174 gives spherical d3 regimes and explicitly leaves the long-time mean for general exterior domains in the subcritical/critical regime q_c≤μ0 open. Later D. S. Grebenkov, *Diffusion-Driven Surface Autocatalysis in Exterior Domains*, arXiv2606.14133v2 (19 Oct 2026) https://arxiv.org/html/2606.14133v2 , J. Phys. A59 465004 (20 Nov 2026), DOI10.1088/1751-8121/aebf3b, §3 proves d3 spherical all-moment time regimes; §4 establishes spherical critical mean √t, t/log t, t in dimensions3,4,≥5; §5 gives general exterior stationary nonlinear equation and critical rate, but not time dynamics; §6 lines497–499 explicitly asks extending time-dependent analysis beyond spherical symmetry. Source notes prior lattice one-point catalytic branching exponents, also credited. Thus we do not claim these spherical scaling laws or the nonlinear Robin hierarchy as new.

MANDATORY spectral prior: Grebenkov–Chaigneau arXiv2407.09864v3 (23 Mar 2025), J Math Phys66 061502 (2025), DOI10.1063/5.0228529, https://arxiv.org/html/2407.09864 §IV.3–4, Eqs (57),(58),(62),(65),(68),(6),(7) derive same unweighted exterior Steklov small-parameter expansions for general domains, including rank-one monopole coefficients in d3,d4 and finite L² derivative d≥5. Their spherical transparent boundary and Green identities credited. We give a self-contained leading-order derivation in the *weighted critical Robin* setting, not a first unweighted spectral result. Distinct application extends the constant-profile mean result to all factorial moments and nonuniform spatial rate profiles of the actual catalytic process beyond spherical symmetry, including arbitrary bounded nonnegative smooth spatial rate profiles. No claim regarding absorption/death, time-varying reactivity, or supercritical fluctuation law.

Direct priority gate WRS fulltext exact IDs 2512.05637 and 2606.14133 each 0 matching pages in 13,837 versions; Diderot direct query autocatalysis no papers (330 records); Luminary same all-fields query zero entries. Current repo exact IDs both returned zero. Conventional source/domain/catalytic boundary searches found Grebenkov later source, Grebenkov–Chaigneau prior and classical catalytic branching in bulk/lattice, not matching arbitrary spatial exterior all-moment transient result. Historical priority provisional. A distinct [critical terminal-population PMF companion](Critical-Terminal-Point-Law.md) addresses the later source §5 critical large-population question.

## 2. Model and theorem

Let Ω be connected unbounded exterior of a bounded smooth obstacle or finite union of smooth obstacles in R^d, d≥3; boundary Γ compact C∞. Particles execute independent reflected Brownian motions with diffusivity D>0, boundary local time normalized so the Feynman–Kac weight exp(∫ q(X_s)dℓ_s) induces ∂ν u=q u (ν points out of Ω, into obstacle). Each particle is replaced by two at a local-time reaction with hazard q(y)dℓ, no deaths. Rate profile q=θ a, a∈C∞(Γ), a≥0 not identically zero; θ>0. Start at one particle at any x∈cl Ω. A constant a=1 is exact source model. A smooth profile vanishing on regions accommodates noncatalytic reflecting parts (no discontinuous rate theorem claimed). Define N(t) count of all particles including escaped-to-infinity particles (no killing), m_k(t,x)=E_x[(N(t))_k] falling factorial moments, k≥1.

For κ≥0, P_κ denotes the exterior Poisson extension solving (−Δ+κ²)U=0, boundary value f, decaying at ∞; at κ=0 use finite-energy decaying harmonic solution. Λ_κ f=∂ν P_κ f selfadjoint positive boundary operator on L²(Γ). Define
 θ_* = inf_{f∈H^1/2, ∫a f²>0} ⟨f,Λ_0 f⟩/∫a f².
It is strictly positive finite, attained with unique positive ground trace up to scale. For q=θ_* a, B_κ=Λ_κ−q has B_0≥0 and simple zero eigenvalue. Let φ>0 be its L²(Γ)-normalized ground eigenfunction, U=P_0 φ, A=monopole coefficient of U at infinity:
 U(x)=A |x|^(2−d)+O(|x|^(1−d)),
 A= [∫Γ q φ]/[(d−2) S_{d−1}], S_{d−1}=area(S^{d−1}).
In particular A>0. Let e(κ)>0 be the lowest eigenvalue of B_κ for κ>0. Define scale b(t)=1/e((Dt)^−1/2), t>0, for large t. Then
 d=3: b(t) ∼ √(Dt)/(4π A²);
 d=4: b(t) ∼ Dt/[π² A² log t];
 d≥5: b(t) ∼ Dt/∫Ω U².
The harmless length/time units in log can be fixed by any positive reference; leading equivalent invariant. Let α=1/2 if d=3 and α=1 if d≥4, so b is regularly varying with exponent α. Define constants
 C_1 = (∫Γ q φ)/Γ_func(1+α);
 C_k = [Γ_func(1+(2k−2)α)/Γ_func(1+(2k−1)α)] (∫Γ q φ³) Σ_(i=1)^(k−1) binom(k,i) C_i C_(k−i), k≥2.
Here Γ_func is Euler's gamma function, not boundary. All C_k>0.

**Critical theorem.** For each integer k≥1, locally uniformly in x∈cl Ω (in particular uniformly on entire catalytic boundary),
                      m_k(t,x) ∼ C_k U(x) b(t)^(2k−1).        (1)
Ordinary kth moment has same equivalent; lower factorial orders are smaller since b→∞. Thus critical mean, variance and every higher integer moment share an exact geometry-dependent factor and a dimension-dependent growth hierarchy: t^(k−1/2) in d3; (t/log t)^(2k−1) in d4; t^(2k−1) in d≥5. In particular mean diverges even though N(∞) is finite a.s. at criticality (proved in separate companion). There is no inference of typical-population scaling from moments.

**Subcritical theorem.** For θ<θ_*, all moments converge to finite limits, with exact recursion using B_0=Λ_0−q:
 boundary m_1∞=1+B_0^−1 q; interior m_1∞=1+P_0 B_0^−1 q;
 boundary m_k∞=B_0^−1(q Σ binom(k,i)m_i∞m_(k−i)∞), k≥2, and interior P_0 of this trace.
Here θ=0 trivial N(t)=1. This covers source §III.6 open subcritical mean and later stationary operator prior; claim no first uniqueness of its stationary equation. For θ>θ_* negative Robin Laplace eigenvalue known from source; no new supercritical transient law here.

## 3. Spectral setup and leading weighted threshold expansion

Standard smooth exterior potential theory in d≥3 defines Λ_κ as the closed form ∫Ω(|grad P_κ f|²+κ²|P_κ f|²), with decaying harmonic finite-energy form at κ=0. It is order-one elliptic, compact resolvent on compact boundary, and Λ_0>0 (energy zero means constant decaying function zero; compact resolvent gives positive minimum). Minimization of the quotients gives threshold: weak compactness in H^1/2, compact L² trace gives existence, B_0≥0, lowest eigenvalue0. Standard positivity and simplicity can be seen without boundary component assumptions: minimizers can be made nonnegative by replacing harmonic extension with absolute value and minimizing energy for its nonnegative trace; strong maximum principle and boundary Hopf for ∂νU=qU imply positive everywhere up to boundary. A sign-changing kernel vector would have absolute value also a minimizer and extension with equal energy, contradiction to positivity of |U| whenever U changes sign. Two linearly independent eigenfunctions would yield an orthogonal sign-changing real combination. Hence simple positive ground. Same arguments for B_κ apply for κ>0. By energy monotonicity Λ_κ≥Λ_0, strict on each nonzero trace for κ>0 (κ²||P_κ f||²>0 in energy). Lowest e(κ)>0, second eigenvalue uniformly bounded away from zero as κ↓0 by minmax.

For completeness, e(κ)→0: test with cutoff U retaining boundary trace, outside large radius make compactly supported approximation in energy (U=O(r^(2−d)) and grad U=O(r^(1−d)), energy cutoff cost O(R^(2−d))). For fixed cutoff the κ² term vanishes as κ→0. Normalize positive ground φ_κ in L²(Γ). Its H^1/2 bound follows from energy identity and q bounded. Subsequence weak H^1/2 and strong L² convergence, e(κ)→0 and nonnegative B0 form identify limit as φ. The associated U_κ=P_κφ_κ is bounded in H¹ on any fixed compact collar via its global gradient energy and trace norm; local boundary regularity for (−Δ+κ²)U_κ=0, ∂νU_κ=(q+e(κ))U_κ with smooth q bootstraps to every fixed local Sobolev order with uniform constants for κ≤1, hence φ_κ→φ and U_κ→U uniformly on compact subsets of closure (uniqueness also from ordinary Dirichlet Poisson representation). In particular infΓ φ_κ bounded below.

Green identity (same classical mechanism as Grebenkov–Chaigneau) between U_κ and U gives exact
 e(κ) ⟨φ_κ,φ⟩ = κ² ∫Ω U_κ U.         (2)
Both functions smooth, outer boundary term at ∞ zero for fixed κ>0 because U_κ decays exponentially; signs follow ∂ν U_κ=(q+e)φ_κ, ∂ν U=qφ. Inner product tends1. The harmonic monopole formula follows integrating ΔU=0 over Ω∩B_R, using outward ν to obstacle and derivative of A r^(2−d) on sphere. Its coefficient A>0 since ∫qφ>0. Standard harmonic spherical expansion at infinity gives error O(r^(1−d)).

To evaluate (2), choose a fixed enclosing sphere radius R. Let β_κ be the spherical average of U_κ at R, β_0=A R^(2−d); β_κ→β_0. Angular harmonics outside sphere decouple. The mean radial mode of U_κ for r≥R is
 β_κ (R/r)^ν K_ν(κ r)/K_ν(κ R), ν=(d−2)/2,
and harmonic mean of U is A r^(2−d). For each angular degree l≥1, modified Helmholtz radial multiplier (normalized at R) is nonnegative and no larger than harmonic multiplier (R/r)^(l+d−2): the latter solves the same radial ODE without κ², and is a supersolution with equal endpoint and both functions decay at infinity. Radial ODE maximum principle proves pointwise comparison. Hence the angular mean-zero L² norms on the unit sphere for each r are ≤C(R/r)^(d−1), uniformly κ, by Parseval and uniform L² traces at R. The cross angular remainder in ∫ U_κ U contributes bounded absolute amount since ∫_R∞ r^(d−1) r^(2−2d) dr<∞. Mixed radial/nonradial cross averages vanish exactly. Integral over bounded collar also bounded.

For d=3, K_{1/2}(z)=√(π/(2z))e^-z, mean U_κ=β_κ R e^(-κ(r−R))/r. Radial product integral ∼4π A²/κ. Then e(κ)∼4π A² κ. For d=4, mean U_κ=β_κ (R/r) K_1(κr)/K_1(κR), radial product integral
 S_3 A β_κ R/K_1(κR) ∫_R∞ K_1(κr) dr
 =2π² A β_κ R K_0(κR)/[κ K_1(κR)]
 ∼2π² A² log(1/κ).
Thus e(κ)∼2π² A² κ² log(1/κ). For d≥5, uniform pointwise bound U_κ≤C P_0 1≤C(1+|x|)^(2−d) follows by Dirichlet maximum principle and uniform traces. U² dominated integrable, so e(κ)∼κ²∫Ω U². This recovers exact prior unweighted asymptotics when q constant and proves weighted critical form counterpart. Substituting κ=(Dt)^−1/2 gives b(t) stated, including factor 1/2 in log for d4. No spectral assertion at d2 needed.

## 4. Positive boundary resolvent, compact uniform projection

Let K_κ=(Λ_κ+q)^−1 q on continuous boundary functions. It is compact by smooth exterior elliptic regularity and positivity preserving, since it is the first reaction transform (see below). For every κ>0 critical B_κ^-1 is positivity preserving as well, and the linear renewal operator 2K_κ has weighted sup norm <1. Indeed U=P0φ and P_κφ agree on boundary, P_κφ<U inside by positive mass term and maximum principle. Hopf implies Λ_κ φ>Λ0φ=qφ pointwise (outward derivative of P_κφ−U is positive), so B_κφ>0 strictly. By positivity improving Robin inverse (Λ_κ+q)^−1 on positive boundary sources, φ−2K_κφ=(Λ_κ+q)^−1 B_κφ>0 everywhere. Compact boundary and φ>0 give operator norm strictly less than one in ||h||_φ=max |h|/φ. Thus B_κ^-1=(I−2K_κ)^−1(Λ_κ+q)^−1 positive. At subcritical κ=0 same follows by testing positive ground of B0 (which now has positive eigenvalue; or compare to critical profile). For κ>0 it also holds subcritical.

If h_κ are bounded continuous boundary functions, h_κ→h uniformly, then
 e(κ) B_κ^-1 h_κ → φ ⟨h,φ⟩ uniformly on Γ.       (3)
L² version immediate from eigenfunction convergence and uniform second spectral gap: complement remainder in L² is O(e(κ)||h_κ||_2). To upgrade, use positivity to bound |e B_κ^-1 h_κ|≤Cφ_κ uniformly, because |h_κ|≤Cφ_κ and B_κφ_κ=eφ_κ. Then its Poisson extension has uniform sup bound, local equation (−Δ+κ²)w=0 and bounded Neumann data q w+e h_κ. The usual local smooth-boundary elliptic Neumann W^{1,r} estimate with bounded flux gives a uniform C^γ bound on compact collars by choosing r>d and Sobolev embedding. In detail the flux belongs uniformly to W^(-1/r,r)(Γ) by the L∞ bound and the integral pairing with W^(1/r,r') test traces; use local elliptic W^{1,r} estimate with a cutoff and the bounded solution on a larger collar (interior derivative bounds for the cutoff error). This requires only smooth fixed boundary and κ in compact interval, not derivative bounds on h_κ. Equicontinuity and L² convergence give (3). Similarly the extensions converge locally uniformly to U ⟨h,φ⟩ by compactness and Dirichlet representation (or maximum principle for uniform boundary convergence and pointwise P_κ φ→P0φ). For subcritical κ=0 positive inverse standard and no singular projection.

## 5. Actual branching moment recursion and finite Laplace transforms

A nonexplosive binary local-time branching process exists: uniformly in x the expected boundary local time over small t is O(√t) (smooth compact boundary reflecting heat kernel local bound, or standard reflected Brownian local-time estimate). Thus the probability of a reaction within a sufficiently short fixed interval δ is uniformly <1/4. Dominate the potential descendant tree in that interval by an ordinary binary Galton–Watson tree with splitting probability <1/4 via fresh uniform variables per node, ignoring waiting times after reaction. Total nodes has exponential tail by its Catalan generating function, so no explosion and uniformly finite all moments in that interval; iterate conditionally for arbitrary finite t, obtaining at most exponential-in-t bounds for each fixed k. The branching tree can also be built by the independent reflected paths and exponential local-time clocks. As there is no killing, N(t) and all falling factorial powers are nondecreasing along paths.

Let τ be first catalytic event and Y its location. For a boundary initial point, first reaction Laplace-location operator is
 K_κ h(x)=E_x[e^(−sτ)h(Y);τ<∞], κ=√(s/D),
where solving the killed Robin boundary-value problem gives (Λ_κ+q)^−1 q h. Interior evaluation is P_κ of this boundary trace. This follows directly from Itô/Feynman–Kac with positive hazard q and outward condition ∂ν u+qu=q h; same first reaction kernel as later source §2. The Laplace transform of no-reaction tail is (1−K_κ1)/s on boundary. Conditioning on first event, two independent descendant counts give factorial moment recurrence:
 m_k(t,x)=1_(k=1) P_x(τ>t)
 + E_x[1_(τ≤t){2 m_k(t−τ,Y)+Σ_(i=1)^(k−1) binom(k,i)m_i(t−τ,Y)m_(k−i)(t−τ,Y)}].
The product coefficients are the elementary falling-factorial binomial identity. For m1 and successive k the recurrence is a nonnegative renewal, and actual solution is the minimal one from tree-depth truncations because each finite time tree is finite a.s. More explicitly iterate recurrence by following one of the two child lines in the term 2m_k until the first divergence of a chosen ordered k-tuple of distinct living particles; for k=1 stop at its unique path to a present leaf. At finite t this path has finite length almost surely, hence the nonnegative series accounts for all factorial tuples. Thus Tonelli and the strict weighted norm ∥2K_κ∥_φ<1 give finite Laplace transforms whenever lower product forcing is finite. For m1 no forcing product; for higher k the lower-order polynomial asymptotic proved inductively below ensures this for all s>0 at criticality, without circular supposition of high moment Laplace finiteness.

Put M_k(s)=∫_0∞e^-st m_k(t)dt on boundary. Algebra of renewal resolvent gives
 M_1(s)=s^-1[1+B_κ^-1 q],
 M_k(s)=B_κ^-1[q ∫_0∞ e^-st Σ binom(k,i)m_i(t)m_(k−i)(t)dt], k≥2.       (4)
For m1 multiply (I−2K)M_1=(1−K1)/s by Λ_κ+q; obtain B_κ M_1=Λ_κ1/s. For k≥2 use (Λ_κ+q)(I−2K)=B_κ. Interior Laplace functions are s^-1[1+P_κ B_κ^-1 q] for k1, and P_κ applied to boundary M_k for k≥2, by first event or homogeneous modified Helmholtz equation with initial value (1)_k. Thus no resolvent-at-zero misuse or assumption of L² initial constant. 

## 6. Uniform Abelian–Tauberian induction

We use the following standard consequence of positive monotone Karamata, spelled out to justify uniformity. Suppose f(t,x)≥0 nondecreasing in t for x in a fixed compact space, a(t) regularly varying with index ρ≥0, and its Laplace transforms satisfy uniformly in x
 M(s,x)/(a(1/s)/s)→Γ_func(1+ρ) g(x)
with g continuous. Then f(t,x)/a(t)→g(x) uniformly. To prove, any t_n→∞ and x_n→x, define monotone functions F_n(v)=f(t_n v,x_n)/a(t_n). Their Laplace transforms at every fixed λ>0 tend Γ_func(1+ρ)g(x) λ^(-1−ρ) by uniform convergence and regular variation. Monotonicity and bounded transform at λ provide local uniform bounds at each v>0; Helly subsequence, dominated integration on bounded intervals, and tail bound via transform at λ/2 give Laplace uniqueness of limit g(x)v^ρ. At v=1 continuity and monotonicity force F_n(1)→g(x), including g(x)=0. This proves uniformity by contradiction. No derivative of time-asymptotic or uniform Tauberian remainder is assumed.

Critical m1: (3),(4), e(κ)^−1=b(1/s), midpoint normalization, and Poisson extensions imply M1(s,x)∼ s^-1 b(1/s)⟨q,φ⟩ U(x) locally uniformly; s^-1 term negligible. Apply uniform Tauberian with ρ=α to obtain (1) for k1.

Suppose (1) for k'<k. On boundary, products uniformly converge after dividing by b(t)^(2k−2) to φ² Σ binom(k,i) C_i C_(k−i), since exponents (2i−1)+(2(k−i)−1)=2k−2. The ordinary Abelian Laplace theorem for regularly varying functions gives uniformly
 ∫e^-st Σ binom m_i m_j dt
 ∼ s^-1 b(1/s)^(2k−2) Γ_func(1+(2k−2)α) φ² Σ binom C_i C_j.
This follows immediately by t=v/s, dominated using Potter bounds at v near zero/infinity and the uniform finite-time bounded moments; at fixed v use uniform asymptotic. Plug into (4), use (3), extend to interior, and apply uniform Tauberian at exponent (2k−1)α. The result is exactly the recursive C_k stated. Induction provides the needed lower-order products finite for all s>0. Ordinary kth moments follow via Stirling expansion and b→∞.

Subcritical: B_0 positive, 2K_0 weighted norm<1 by positive eigenfunction of B0. Direct infinite-time branching recursion or monotone t→∞ and Neumann series yields finite m1∞=1+B_0^-1 q. Inductively finite lower moments make upper factorial moment finite with B0^-1 forcing, yielding stated recursive limits. At interior same Poisson extension. This is compatible with later source general stationary equation; no novel claim on its existence by itself.

The theorem answers the original Grebenkov–Ye general exterior mean gap and later Grebenkov nonspherical time-dependence question at criticality for every integer moment, with explicit dimensions and geometry. Critical terminal distribution, and extension of exponential cutoff away from critical, separate problems. No source contact, hardware, or publication claim.

## Follow-up

   [Exact near-critical fixed-rate exponential cutoff in both phases](Probability/Grebenkov-Exterior-Catalytic-Branching-Critical-All-Geometries-20261228/Near-Critical-Fixed-Rate-Point-Law.md): point probabilities ∼cθ z*(θ)^(−k) k^(−3/2)/(2√π), quadratic cutoff radius and linear supercritical survival; two cold audits, no general far-rate or moving-window claim.


## Uniform moving-rate follow-up

   [Uniform moving-rate terminal crossover](Probability/Grebenkov-Exterior-Catalytic-Branching-Critical-All-Geometries-20261228/Uniform-Near-Critical-Terminal-Crossover.md): uniform coefficient error O(k^(−5/2)), exact exp(−Bs²) cutoff for (θ−1)√k→s and finite/full terminal tail including defective mass; dual audits, not an observation-time law.


## Finite-time near-critical window

   [Finite-time near-critical rare-population limit](Probability/Grebenkov-Exterior-Catalytic-Branching-Critical-All-Geometries-20261228/Near-Critical-Finite-Time-Rare-Law.md): exact fractional Riccati measure, all integer moment profiles and every positive real p phase with critical p=1/2 logarithm; two cold audits. He constant-rate mean prior credited; single-time not path law.


## Planar weak-rate crossover

   [Planar d=2 weak-catalyst logarithmic-time process](Probability/Grebenkov-Exterior-Catalytic-Branching-Critical-All-Geometries-20261228/Planar-Weak-Rate-Log-Time.md): exact marked binary tree threshold, compactified M1 process limit, Catalan/Pareto laws and moment phase with supercritical double-log exponent. Two cold audits; no actual finite-time explosion claim, fixed-rate spectral prior credited.


## Planar exact critical spectral clock

   [Planar exact spectral-clock critical rare law](Probability/Grebenkov-Exterior-Catalytic-Branching-Critical-All-Geometries-20261228/Planar-Exact-Spectral-Clock.md): universal logarithmic Volterra kernel with transform 1/log λ, rare measure and all positive p moment phases including exact log L/√π half-moment; dual audits. No finite-time PMF or rare path-law claim.
