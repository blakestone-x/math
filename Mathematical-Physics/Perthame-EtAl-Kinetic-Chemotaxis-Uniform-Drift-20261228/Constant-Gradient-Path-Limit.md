# Rigorous diffusive path limit for kinetic internal-state chemotaxis at constant gradient

Candidate companion, independent mathematical and prior audit required. Parent Perthame-Sun-Tang-Yasuda-Kinetic-InternalState-Equation2-11-Uniform-Drift-Conjecture-Full-AllGradients-Doeblin-Poisson-Corrector-Uniform-Ellipticity-Review-20261228.md (13704 B) proves source drift conjecture and uniform ellipticity. Same program, not separate named conjecture count. This note gives a distinct rigorous stochastic path limit for source's formal Eq2.6; no strong L¹ density convergence or variable-gradient/self-consistent PDE claim.

## 1. Source and theorem

Perthame–Sun–Tang–Yasuda arXiv1907.11043v1, https://arxiv.org/pdf/1907.11043, physical p5 Eq2.6:

 ε² ∂_t f^ε + ε(v−v0)·∇_x f^ε + ∂_y[(v·G−y) f^ε]
     =(Λ0(y)+εΛ1(y))(⟨f^ε⟩−f^ε).

Their Theorem2.2 p6 assumes prior local L¹ convergence of f^ε and formally identifies a drift-diffusion limit with coefficients Eqs2.10–11. We prove weak spatial path convergence and local-in-time equilibrium product for each fixed constant G, without that convergence assumption, using corrector method. This is the stochastic process exactly corresponding to Eq2.6; no claim about preceding printed coordinate-change normalization. Prior standard martingale FCLT, e.g. Pang–Talreja–Whitt, Martingale proofs of many-server heavy-traffic limits for Markovian queues, Theorem8.1, https://www.columbia.edu/~ww2040/PangTalrejaWhitt2007pub.pdf, and ordinary additive-functional corrector arguments credited. Direct current exact source/title and keyword searches found source formal theorem and other chemotaxis kinetic limits, no matching fully rigorous Eq2.6 with uniform bounds; priority provisional.

Use normalized state S=[-1,1]×V, g=|G|, e=G/g for G≠0, z=y/g, source normalized velocity μ, λ_g(z)=Λ0(gz) with global λ1≤Λ0≤λ2 and bounded continuous b_g(z)=Λ1(gz). Let Z^ε=(z^ε,V^ε) be normalized internal process in fast time s, deterministic z'=V·e−z, velocity refresh to μ at rate λ_g+ε b_g. For small ε rate remains at least λ1/2 and at most λ2+1 after shrinking given ||Λ1||∞. Define L=L_g at ε=0, Bφ=b_g(⟨φ⟩−φ), L_ε=L+εB. Let π and π_ε be invariant laws, v0=π(v), F=v−v0, χ=(-L)^−1 F centered as parent, c=π Bχ, D_{ij}=π χ_i F_j. The moving-frame spatial path is

 X^ε(t)=X^ε(0)+ ε ∫_0^{t/ε²} F(Z^ε_s) ds.

For each fixed G≠0, any initial internal states on S (even ε-dependent or dependent on initial spatial state), and X^ε(0) converging in law to a finite random vector X0, the joint spatial path converges weakly in C([0,T];R^d) for each finite T to

 X(t)=X0+c t+Σ^{1/2} B_t,       Σ=D+D^T,

with standard Brownian B independent of X0. At each fixed t>0, (X^ε(t), Z^ε_{t/ε²}) converges jointly to law(X(t))⊗π. Thus physical y=gz yields source internal equilibrium Q0 and spatial marginal weak drift-diffusion law. Joint finite internal endpoint marks at distinct macroscopic times also become independent equilibrium samples, independent of the spatial finite-dimensional path values at these times (proved below). The initial internal state need not be invariant. At G=0 with initial physical y=0 the velocity refresh process has constant rate and same theorem, with c=0 and D=m2/Λ0(0) I.

For fixed nonzero G, one can also allow arbitrary a.s. finite initial y not initially in compact support, provided initial normalized y/g states form a tight family (in particular fixed initial law), by finite-time entry and negligible displacement proved below. Strong L¹ convergence of densities not asserted, and no arbitrary varying-y family outside the given tightness. Uniform core estimates also permit any sequence of constant gradients G_ε≠0 and rate profiles satisfying the same bounds and uniform ||Λ1||∞, supported normalized initial states, along which c_ε^0 and Σ_ε^0 from unperturbed profiles converge: the same Brownian conclusion with their limiting coefficients holds, without needing G_ε itself converge. Here superscript 0 refers to L_{g_ε} before ε perturbation, not actual perturbed mean. This is not a spatially/time-varying gradient along a single trajectory.

## 2. Exact perturbation/drift and uniform mixing

Parent joint Doeblin minorization, for all g and rate profiles including λ_g+εb_g uniformly bounded away from zero, gives constants C,c0>0 independent of g and ε for

 sup_x ||P_t^ε(x,·)−π_ε||_TV≤C e^−c0t.

Invariant perturbation identity from parent yields ||π_ε−π||_TV≤C ε ||b_g||∞. Corrector χ bounded uniformly and in domains of both generators because bounded jump perturbation. The exact generator identity

 L_ε χ=−F+ε Bχ

gives by stationarity π_ε(v)−v0=ε π_ε Bχ, so (π_ε(v)−v0)/ε→π Bχ=c, correct sign and no rate differentiation in y. This explicitly identifies the drift as first-order stationary mean change. The quantity Bχ is bounded uniformly.

Uniform averaging of any bounded observable H_ε on S: let h=H_ε−π_ε H_ε, ||H_ε||∞≤C_H. For arbitrary deterministic or random initial state, for s≥r, |E[h(Z_r)h(Z_s)]|=|E[h(Z_r)(P_{s-r}^ε h)(Z_r)]|≤C C_H² e^−c0(s-r). This does not assume stationarity. Therefore for U>0,

 E |∫_0^U h(Z_s)ds|² ≤ C' C_H² U.

It follows ε²∫_0^{t/ε²} H_ε(Z_s)ds−t π_ε H_ε→0 in L² for each fixed t, uniform initial states. The difference process in t is uniformly Lipschitz (derivative bounded 2C_H a.e.), so convergence in probability uniform on compact macroscopic intervals follows by fixed finite mesh, union bound, mesh size→0. Same componentwise for finite vectors/matrices and triangular rate profiles. No ergodicity-time exchange without estimate.

## 3. Martingale decomposition and predictable quadratic variation

Define square-integrable vector Dynkin martingale

 M_s^ε=χ(Z_s^ε)−χ(Z_0^ε)−∫_0^s L_εχ(Z_u^ε)du.

The PDMP velocity refresh count has bounded intensity. Corrector is continuous in S and in generator domain of deterministic flow (bounded jump perturbation), so along deterministic segments it has derivative A_flowχ, and continuous first-order contributions to Dynkin martingale cancel drift. Its jumps are χ(z,v')−χ(z,v), bounded by 2||χ||∞. Products of coordinate correctors remain generator domain by deterministic flow product rule, hence predictable covariation exactly

 ⟨M_i^ε,M_j^ε⟩_s = ∫_0^s Γ_{ij}^ε(Z_u)du,
 Γ_{ij}^ε(z,v)=(λ_g(z)+εb_g(z)) ∫ [χ_i(z,v')−χ_i(z,v)][χ_j(z,v')−χ_j(z,v)] μ(dv').

This is also the standard compensator of squared jumps; no extra Brownian continuous term from deterministic flow. Γ^ε bounded uniformly and differs from Γ^0 by O(ε) in sup norm. Invariant identity with generator at ε=0 applied to χ_iχ_j gives

 π Γ^0_{ij}=−π[χ_i Lχ_j+χ_j Lχ_i]
            =π(χ_i F_j+χ_j F_i)=D_ij+D_ji.

Parent uniform coercivity gives Σ positive definite, uniformly bounded below, not needed for general FCLT but ensures nondegenerate diffusion. By uniform averaging, and invariant closeness, scaled predictable covariations of N^ε(t)=ε M^ε_{t/ε²} converge uniformly in probability on compact intervals to t Σ (or limiting Σ for triangular profiles). Jumps of N^ε bounded uniformly O(ε), so Lindeberg holds, and bracket continuous with bounded density in macroscopic time, no bracket jumps. All martingale FCLT hypotheses satisfied; N^ε⇒ Σ^{1/2} Brownian in D with continuous limit.

Using L_εχ identity exactly,

 X^ε(t)−X^ε(0)= ε M^ε_{t/ε²}−ε[χ(Z_{t/ε²})−χ(Z_0)]
                      + ε²∫_0^{t/ε²} Bχ(Z_s)ds.

Corrector remainder uniformly O(ε), last term tends tc uniformly in probability by averaging and invariant closeness. Hence X^ε path limit as asserted. Original X^ε paths continuous, and sup-small remainder plus continuous limiting martingale implies convergence in continuous path topology for them (D convergence to continuous limit equivalent to uniform-on-compacts under Skorokhod representations; tightness inherited). All bounds independent of starting internal state and apply to any triangular sequences of initial internal distributions. Consequently convergence of conditional increments to Brownian law is uniform over such initial states (if not, choose a violating deterministic sequence; same estimates and FCLT give contradiction). Translation invariance in spatial initial value and this uniformity give joint law with arbitrary weakly converging X^ε(0) and independence of limiting Brownian increments from X0: conditional expectations of bounded continuous tests of displacement converge uniformly given initial state, then condition on possibly correlated X^ε(0); testing products and marginal tightness identifies joint. No moment assumption on X0.

## 4. Endpoint internal equilibrium and finite endpoint marks

For fixed t>0 set a_ε=ε^-1/2 in fast time and s_ε=t/ε²−a_ε≥0. Last a_ε fast interval changes spatial path endpoint by at most 2 ε a_ε→0 deterministically. Conditional on history through s_ε, internal law at t/ε² differs from π_ε by ≤C e^−c0 a_ε, uniformly. Therefore law of (X^ε(t−ε²a_ε), Z^ε_{t/ε²}) differs in integrals of bounded tests from product of earlier spatial marginal and π_ε by this TV mixing bound. For bounded Lipschitz spatial tests replacing earlier value by X^ε(t) costs O(ε a_ε); all such product tests establish joint weak convergence by tightness, π_ε→π in TV, and prior path convergence. Physical internal y=gz for fixed g gives Q0.

At finitely many distinct positive times, one can apply this same argument to each time interval between marks: conditional on full previous endpoint history, joint law of next displacement and next internal endpoint tends uniformly to independent Gaussian displacement (mean c Δt, cov Σ Δt) and fresh π, by uniform initial-state FCLT and terminal-window estimate. Recursively integrate products of bounded continuous tests of displacements and internal marks; uniform errors vanish and independent Gaussian increments/π marks factor. Initial X0 independent as above. This gives joint finite-dimensional product with internal marks at those times, not a tight internal càdlàg path on slow time. One-time product suffices the source weak spatial/internal limit; full internal process oscillates rapidly.

## 5. Extension to fixed nonzero G and bounded/tight initial normalized states outside support

If z0∉[-1,1], still deterministic flow with |w|≤1 gives |z_s|≤1+e^−s |z0|. Thus after s0=log(1+|z0|) all subsequent states stay in [-2,2]. On any subsequent block of length3 require exactly one accepted refresh in first unit, choose |v·e|≤1/2, then none for remaining time. Conditional event probability ≥(λ1/2) e^−3(λ2+1) μ(|v·e|≤1/2)>0 uniformly by hazard bound, and last hold time at least2 ensures |z_end|≤2e^−2+(1−e^−2)/2<1. Once enters [-1,1] remains there. Iterating conditional block success shows entry time τ is finite and bounded stochastically by s0+fixed geometric-block tail uniformly ε. If normalized initial laws tight, τ tight. Pre-entry spatial displacement ≤2ε τ→0 in probability and slow time shift ε²τ→0. By strong Markov property at entry, supported-state theorem applies uniformly to post-entry internal state. Use convergence in continuous path topology and tight modulus of post-entry paths to remove random time shift (on event ε²τ small, compare delayed/rebased path), giving same weak spatial law. Endpoint equilibrium at fixed t>0 follows from post-entry mixing window on high-probability event entry long before window, or same conditional proof. No need for q density initially supported, but this argument separately uses global λ bounds. At G=0 we only claim supported y=0; outside that degenerate equilibrium requires separate argument not given.

Uniform moving profiles extension: if each ε uses some globally bounded λ profiles, direction e possibly varying, supported normalized state, all constants above uniform in direction and profile. Assume unperturbed coefficients c^0_ε,Σ^0_ε converge. Then bracket/drift averaging with their current values and O(ε) invariant perturbation gives limits as before. Internal endpoint product convergence to π itself only when π^0_ε converges (compact subsequences always possible); no fixed physical y law asserted if |G_ε|→∞. This is a controlled all-constant-profile sequential theorem.

## 6. Scope

Rigorous weak stochastic spatial path and endpoint equilibrium limit for the exact constant-gradient Eq2.6, including arbitrary correlated weakly convergent spatial starts and normalized internal starts, uniform over supported profiles with convergent coefficients. Source weak density factorization follows at positive times in distribution, but strong L¹ convergence from arbitrary initial measures, variable G or nonlinear self-consistent Keller–Segel, and physical experimental validation not claimed. Prior standard martingale CLT credited, independent audits required; no public edits.