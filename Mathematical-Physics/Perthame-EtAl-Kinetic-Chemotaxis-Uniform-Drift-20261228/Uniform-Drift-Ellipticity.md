# Uniform flux-limited drift and ellipticity for kinetic internal-state chemotaxis: exact all-gradient Doeblin corrector theorem

Candidate, independent mathematical and priority audit required. Abstract mathematical kinetic model only, no biological experiment or variable-gradient self-consistent PDE claim.

## 1. Source and exact conjecture

Benoît Perthame, Weiran Sun, Min Tang, Shugo Yasuda, Multiple asymptotics of kinetic equations with internal states, arXiv:1907.11043v1 (25 July 2019), direct https://arxiv.org/pdf/1907.11043, §2.1 Theorem2.2, physical p6 Eq2.10–2.11. Immediately after Eq2.11 the authors explicitly conjecture uniform boundedness in G of the drift c_{0,2}(G), propose to bound the adjoint Poisson corrector T_0^{-1*}(v−v_0) uniformly in L∞, and report numerical evidence. Physical p7 after proof repeats desired boundedness and vanishing as G→0; Lemma2.2 establishes it only for constant Λ0. The equilibrium support Remark2.1 and §3 Theorem3.1 explicitly use compact support [−|G|,|G|] times the normalized velocity set; Eq3.3 assumes global 0<λ1≤Λ0(y)≤λ2. We prove the conjecture for the entire actual bounded-rate class, all finite G including zero by natural measure extension, with uniform corrector and diffusion ellipticity. Pointwise strict diffusion positivity already in source Theorem2.2; our distinct quantitative uniform-in-G lower and upper bounds strengthen it. No new claim for equilibrium existence/uniqueness already Theorem3.1.

Conventional current exact title, author, source-ID, uniform drift/adjoint corrector/Doeblin, and indexed specialty searches found source, related prior flux-limited kinetic scaling (e.g. arXiv1703.08386) with different operator, no matching source-specific uniform proof identified. Current math repo exact query 1907.11043 zero before work. Full registry coverage not certified. Doeblin mixing, Markov resolvent and invariant perturbation are standard, not claimed new. The new argument is the uniform joint two-refresh minorization after scaling internal state, and quantitative diffusion coercivity by weak moment tests. Priority provisional.

## 2. Model, conventions and theorem

Use the normalized source velocity law μ: uniform probability on [-1,1] when spatial d=1, and uniform probability on unit sphere in R^d when d≥2. Thus Eμv=0, Eμ vv^T=m2 I_d with m2=1/3 for d=1, 1/d for d≥2. (A fixed arbitrary speed bound V0 is reducible by source nondimensionalization.) Let Λ0 continuous, λ1≤Λ0≤λ2 with λ1>0, and Λ1 bounded continuous, as in (2.1), (3.3). For G≠0 put g=|G|, e=G/g, z=y/g and w=v·e. Source equilibrium state y∈[-g,g] becomes S=[-1,1]×V. Internal process is the PDMP with deterministic flow z'=w−z between refreshes of v to μ at rate λ_g(z)=Λ0(gz). The backward Markov generator is

 L_g φ(z,v)=(w−z)∂_zφ + λ_g(z)(⟨φ⟩_μ(z)−φ(z,v)).

This equals minus source T_0^* after change of internal variable; forward adjoint is minus T_0. Its invariant probability π_g is source Q0 pushed to z variable, because source equilibrium solves T_0Q0=0, including whatever density singularities not needed for this proof. At g=0 define natural source physical measure y=0 with uniform v; in z coordinates one may retain the auxiliary state z and arbitrary e but rate λ0=Λ0(0) constant, velocity laws independent of it, and final coefficients agree.

Write v0=π_g(v) and F=v−v0. Define centered corrector χ_g=(-L_g)^−1F by invariant mean zero. Define B1φ=Λ1(gz)(⟨φ⟩−φ). Then the source coefficients are

 c_g=π_g(B1χ_g),
 (D_g)_{ij}=π_g((χ_g)_i F_j).

Indeed source Eq2.11 is ∫ F T_0^-1(Λ1(⟨Q0⟩−Q0)); duality moves inverse onto F and then the jump averaging onto test χ, giving above exact sign. Eq2.10 similarly moves adjoint inverse, yielding displayed orientation. Any additive constant in adjoint solution drops out of c by jump difference, and D by π_g F=0. Source pseudo-inverse is identified by invariant-centered solution, not uncentered growing time integral.

**Theorem.** There are constants C,c0>0 depending only on d, λ1,λ2 such that for every G, every Λ0 in class and every Λ1 bounded continuous,

 ||χ_g||∞ ≤ C,
 |c_g| ≤ C||Λ1||∞,
 c0 I_d ≼ (D_g+D_g^T)/2 ≼ C I_d.

Moreover c_g→0 as g→0, and D_g→(m2/Λ0(0))I_d. More quantitatively the difference from the constant-rate limiting coefficients is bounded by C times the local sup deviations of Λ0 and Λ1 on [-g,g], with the Λ0 deviation multiplied by ||Λ1||∞ in drift estimate as appropriate. No sign/nonzero drift assertion for arbitrary Λ1 (zero perturbation already gives zero). This resolves literal uniform drift conjecture on source equilibrium support, not a corrector uniform for arbitrary internal starts arbitrarily far outside support. No variable in x or t source gradient or self-consistent chemoattractant field theorem.

## 3. Uniform two-refresh Doeblin bound

The normalized deterministic flow keeps z∈[-1,1] for all time: convex combination of initial z and w∈[-1,1]. For fixed T=5 ask that there be precisely two accepted refreshes, at s∈[0,1] and t∈[4.75,4.875], drawing velocities v1,v2 from μ, and no others in [0,T]. Given initial (z0,v0_init), for each fixed s,t,v1,v2 the probability path density relative to ds dt μ(dv1) μ(dv2) is λ_g(z_s)λ_g(z_t) exp(−∫_0^T λ_g(z_r)dr), ≥λ1² exp(−5λ2), uniformly. This is standard hazard density for bounded state-dependent jumps; no independence of accepted times from velocities assumed. The terminal v is exactly v2. Terminal z is

 z_T = A (v1·e)+C,
 A=e^{−(T−t)}−e^{−(T−s)},
 C=e^−T z0+(e^{−(T−s)}−e^−T)(v0_init·e)+(1−e^{−(T−t)})(v2·e).

Here A≥e^−.25−e^−4>.76 and A≤1. Also |C|≤ e^−4+1−e^−.25<.24. For each target z∈I=[−1/4,1/4], |(z−C)/A|<.49/.76<3/4. Projection of uniform velocity onto e attains [-1,1] and has density bounded below by a dimension-only positive c_d on [-3/4,3/4]: uniform density 1/2 for d=1, proportional to (1−w²)^((d−3)/2) for d≥2. Thus conditional on any s,t,v2, pushforward of μ(dv1) in z_T has density at least c_d/A≥c_d throughout I. Integrate over time rectangles of lengths1 and1/8. It follows for every initial state, every direction e and rate function in class,

 P_T((z0,v0_init), dz dv) ≥ (λ1² e^−5λ2 c_d/8) 1_I(z) dz μ(dv)
                           = η ν_I(dz,dv),

where ν_I uniform probability on I times μ and choose any fixed 0<η<1 no greater than displayed coefficient times |I| (shrink if necessary). This is a joint position-internal/terminal-velocity minorization, not only marginal, uniform even when source density singular along characteristic z=w.

The compact PDMP is Feller: deterministic flow continuous and jump rate continuous bounded, jump kernel refresh μ, standard Poisson expansion or thinning gives continuous semigroup on C(S). Minorization implies TV contraction at steps T with factor 1−η, hence unique invariant law and uniform exponential mixing: sup_x ||P_t(x,·)−π||_TV≤(1−η)^floor(t/T). One may construct invariant by Banach contraction on probability measures under TV at time T; commutation of semigroup gives invariance at all times. π≥η ν_I since πP_T=π. This proves uniform mixing and central stationary lower density from the same mechanism, no appeal to smooth equilibrium or spectral gap of transport PDE. Source symmetric velocity and normalized z used exactly.

## 4. Corrector, coefficients and small-gradient limit

For any bounded π-centered scalar or vector observable f define R_λ f=∫_0∞ P_t f dt. TV mixing yields ||R_λ f||∞≤C||f||∞ uniformly. For continuous f, integral converges uniformly in C(S), and identity P_h Rf−Rf=−∫_0^h P_s f ds implies generator-domain and −L Rf=f, π Rf=0. Thus χ=R_λ F uniformly bounded since |v−v0|≤2. This is the exact bounded adjoint corrector requested by source. The forward inverse on finite signed centered measure is integral of dual semigroup (uniform TV), consequently duality with χ identifies Eqs2.10–11. In particular B1 norm≤2||Λ1||∞ and |c|≤2||Λ1||∞||χ||∞. D norm≤2||χ||∞. 

For clarity on continuity and quantitative small-gradient decay, compare any two continuous rate profiles λ,λ' on same S, same flow e. Difference operator E=(λ'−λ)(⟨·⟩−I) has norm≤2||λ'−λ||∞ and is bounded. For any continuous bounded scalar f, let χ_f=R_λ(f−π_λ f). Then π_{λ'} L_{λ'}χ_f=0, −L_λχ_f=f−π_λ f, hence

 π_{λ'} f−π_λ f=π_{λ'} E χ_f.

Thus invariant-law TV difference (using density of continuous tests on compact metric S) ≤C||λ'−λ||∞. In particular v0 changes by same bound. The difference χ_{λ'}−χ_λ solves

 −L_{λ'}(χ_{λ'}−χ_λ)= Eχ_λ−(v0_{λ'}−v0_λ),

whose right side centered at π_{λ'} by the same identity. Hence after subtracting π_{λ'} mean, corrector difference bounded by C||λ'−λ||∞. The additive constant decouples in c and D. These identities are legitimate because jump difference bounded on C, so generator domains for same deterministic flow coincide under bounded perturbation; equivalently from Feller semigroup identities. Thus D Lipschitz in sup rate norm, drift difference bounded by C[||Λ1-profile difference||∞+||Λ1-profile||∞||λ'−λ||∞] (choose appropriate one of compared bounded norms).

Compare λ_g(z)=Λ0(gz) to constant λ*=Λ0(0), and Λ1(gz) to constant Λ1(0). Sup differences on [-1,1] tend zero by continuity, uniformly direction e. For constant rate velocity autonomous refresh with stationary μ, v0=0, χ=v/λ*, and D=m2 I/λ*. Constant jump perturbation B1 then gives −Λ1(0)v/λ*, whose invariant mean zero, so c=0. Quantitative continuity above gives asserted small-g limit. No differentiation in G required.

## 5. Uniform ellipticity from central stationary domination and weak moment tests

This is separate from prior pointwise positivity in source. Let a∈R^d arbitrary, χ_a=a·χ, F_a=a·(v−v0), β(z)=∫χ_a(z,v)μ(dv), r(z,v)=χ_a−β(z). Let Γ_a(z,v)=λ_g(z)∫(χ_a(z,v')−χ_a(z,v))² μ(dv'). Generator carré-du-champ identity

 L(χ_a²)−2χ_a Lχ_a=Γ_a

holds because deterministic flow differentiates by product rule and refresh jump gives squared differences. More formally χ_a∈D(L)=D(A_flow) by bounded perturbation on C, where A_flow is generator of continuous deterministic flow; squares in D(A_flow) by uniform difference quotient product rule, hence identity. Invariance gives

 2a^T D_g a = π_g Γ_a.

From π_g≥η ν_I, λ≥λ1, and ∫∫(χ(v')−χ(v))² μ(dv)μ(dv')=2∫r² μ(dv), obtain

 a^T D_g a ≥ (η λ1/|I|) ||r||²_{L²(I×μ)}.

It remains to show a uniformly bounded below r in each direction; this is nontrivial because a corrector nearly independent of v might still vary in z. The weak equation −Lχ_a=F_a is

 (w−z)∂_z χ_a − λ_g r = −a·v+a·v0.      (*)

For compactly supported smooth z test functions and bounded velocity weights this equation valid in distribution on I: the deterministic semigroup flow derivative A_flowχ_a exists in C by generator domain, and equals (w−z)∂_zχ_a distributionally (integrate flow difference quotient against smooth compact support, change variables in affine z flow). Thus no pointwise differentiability at characteristic required.

Average (*) against μ and against w μ. By Eμv=0, Eμw²=m2, Eμr=0, obtain distributions on interior I:

 −z β' + A = a·v0,
 m2 β' + B − λ_g C_r = −m2 a_e,

where a_e=a·e, A=∫(w−z)∂_z r μ(dv), B=∫w(w−z)∂_z r μ(dv), C_r=∫w r μ(dv). Eliminate β':

 z a_e − a·v0 = −A − (z/m2) B + (z/m2) λ_g C_r.

(Indeed β'=−a_e−B/m2+λ_g C_r/m2, substitute first and rearrange.) Choose one fixed smooth odd test φ compactly supported in interior I with ∫z φ(z)dz≠0, e.g. z times nonnegative even nonzero bump. Integral of φ is zero, so constant a·v0 drops out. Integrate the derivative terms by parts against smooth φ, coefficients w−z,w(w−z), and z; their test-derivatives bounded independently of direction/rates. Last term directly Cauchy–Schwarz using λ_g≤λ2, |w|≤1. Hence |a_e|≤C||r||_2.

For any unit b orthogonal to e, average (*) against b·v. β' term vanishes by E[(b·v)(w−z)]=0. Right side is −m2 a·b. Test against fixed smooth φ0 compact support in interior I with integral1. Derivative residual and λr bounded by C||r||₂ in identical manner. Thus |a·b|≤C||r||₂. Choosing orthonormal perpendicular basis gives |a|≤C_d||r||₂. For d=1 only the parallel argument needed. No derivative bound on λ_g used at any stage. Therefore a^T D_g a≥c0 |a|² uniformly across all G and rates in [λ1,λ2]. Since antisymmetric part does not enter quadratic form, this is the asserted uniform symmetric ellipticity. At g=0 ordinary D=m2 I/Λ0(0) separately, or use normalized state rate constant. Upper follows uniform corrector. 

## 6. Scope

Entire source uniform drift conjecture and proposed adjoint estimate on actual equilibrium support established with all printed global rate bounds, and quantitative uniform diffusion ellipticity and small-gradient continuity. No arbitrary unsuppported initial internal-state mixing bound, no nonzero-drift assertion for all perturbations, no variable-G self-consistent Keller–Segel wellposedness/limit theorem, no physical validation. A separate possible stochastic homogenization companion can prove constant-G path convergence rather than assume source conditional L1 PDE convergence. No such path theorem claimed in this note. Independent review required; no public edits.