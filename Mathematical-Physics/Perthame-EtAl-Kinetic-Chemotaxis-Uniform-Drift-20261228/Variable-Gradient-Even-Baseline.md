# Nonconstant-gradient fast-adaptation kinetic diffusion: rigorous local-cell limit, including zero gradients and an extra memory-induced flux

Candidate mathematical companion; independent audits and external priority check required. No numerical or physical device claim.

## 1. Exact source, prior and scope

Perthame–Sun–Tang–Yasuda, Multiple asymptotics of kinetic equations with internal states, arXiv1907.11043v1 (only arXiv version), https://arxiv.org/pdf/1907.11043, DOI 10.1142/S0218202520400060, Eq1.6, §1 pp3 and §2.1 Eq2.1–2.11. Source explicitly assumes time-independent signal M with spatially constant gradient G=∇M and derives the diffusive limit in a moving frame formally (Theorem2.2 assumes local L1 convergence). In Case I Eq2.2, δ=τ=ε, λ0=1/ε, α=2, rate Λ0+εΛ1 and drift v·G−y. The present theorem replaces this constant G by a spatially varying bounded smooth vector field with an additional centering condition, even baseline Λ0; this is a new *model extension*, not a claim that their literal theorem already allows variable G. For a static smooth signal G=∇M it is exactly the same scaling applied to (1.6). No assertion about arbitrary non-even baseline in uncentered diffusive scaling, variable moving frames, self-consistent chemical PDEs, strong L1 density convergence or empirical bacterial transport.

Prior Rousset–Samaey arXiv1111.5140, https://arxiv.org/pdf/1111.5140, rigorous individual-based path diffusion under small internal deviations and weak rate modulation (Assumptions3.1–3.4 with |Y−S|=O(ε^δ), δ>0, regular microscopic rate). The present model permits an order-one nonlinear baseline in normalized internal variable and hence fully nonlinear local-cell diffusion tensor; their general path-diffusion approach is important prior, not claimed new. Hillen–Othmer 2002 DOI10.1137/S0036139900382772 classical anisotropic diffusion and drift, also credited. Current direct conventional searches on exact source, variable-gradient limit, and source-specific followups found related kinetic chemotaxis and internal-state diffusion limits but not this exact result; targeted indexed clopen/WRS/TrueTuring/aiXiv/certXiv/AIProofWatch exact arXiv-ID search no hits, not full-catalog certification. Exact live repository query source ID returned no results at start (previous constant-G candidate may not yet be published/indexed); no duplicate found. Priority provisional.

The earlier program's constant-G corrector and diffusion theorem is in separate notes and not recounted as a new named problem. The proof below is independent in the compact common unnormalized y-state and works even at G=0, where the invariant measure is singular and total-variation continuity in G fails.

## 2. Model and result

Velocity space V is the unit sphere S^{d−1} with uniform probability μ, d≥1 (in d=1 the two velocities ±1). Let G:R^d→R^d be bounded C² with bounded derivatives through order two. Fix M>sup|G| (also take open parameter ball slightly larger than sup|G| and strictly below M). Let Λ0 be positive, even in y, C³ with bounded derivatives on [−M,M] and λ_*:=minΛ0>0 there; let Λ1 be bounded Lipschitz on this interval. Work on common E=[−M,M]×V, forward invariant. Set Jφ(y,v)=∫φ(y,w)μ(dw)−φ(y,v). For fixed vector g let

L_g φ=(v·g−y)∂_y φ+Λ0(y)Jφ,    Bφ=Λ1(y)Jφ.

For ε>0 small enough that Λ0+εΛ1≥λ_*/2, define the slow-fast process by generator

A_ε=ε^(−2)L_{G(x)}+ε^(−1)(v·∇_x+B).

Thus x'=v/ε, y'=(v·G(x)−y)/ε² and refresh v at microscopic rate Λ0+εΛ1. Its probability forward equation is precisely Eq2.2 with α=2 and G=G(x). For bounded initial y∈[−M,M], arbitrary initial velocity, and X_0^ε→x0 in law (or any tight limiting initial law), the position process X^ε converges weakly on C([0,T],R^d) for every finite T to the unique diffusion with generator

A f(x)=Σ_i b_i(x)∂_i f + Σ_ij D_ij(x)∂_ij f,

where π_g is the unique frozen invariant probability,

χ_g=∫_0^∞ P_t^g v dt,   −L_g χ_g=v,    π_g χ_g=0,
D_ij(x)=π_{G(x)}[v_j χ_{G(x),i}],
b_i(x)=π_{G(x)}[Bχ_{G(x),i}+Σ_j v_j ∂_{x_j}χ_{G(x),i}].

Here ∂_x acts at *fixed original y,v*, and D may equivalently be replaced by its symmetric part. Coefficients bounded Lipschitz; D_s is uniformly positive definite. This includes points where G vanishes and π_0=δ_0(dy) μ(dv). For constant G, b reduces to source drift Eq2.11 and D matches Eq2.10 up to harmless transpose convention (same symmetric part). For variable G the forward equation is

∂_tρ=Σ_ij ∂_ij(D_s,ij ρ)−Σ_i∂_i(b_iρ).

In general, replacing G by its local value in the constant-gradient *divergence-form* equation is incorrect: a nonzero extra flux survives even when Λ1=0. Section6 supplies a concrete analytic example. 

## 3. Uniform frozen exponential mixing on a common state space

All constants uniform for |g|≤M' < M. Use the metric norm N(φ)=sup|φ|+sup_v Lip_y(φ(·,v)); continuity in v may be assumed but is not needed in the following estimate. For two copies of the same frozen process at any initial states in E, use common Poisson refresh of rate λ_* at which both choose the same uniform velocity and common additional marked Poisson proposals of maximal rate Λ^*−λ_*, accepted with their individual probabilities. At the first base refresh time τ (Exp(λ_*)), velocities coincide. Until first discrepant acceptance S thereafter, they coincide, and the y-difference shrinks exactly to (y−y')e^(−s). Shared additional acceptance refreshes both velocities to the same sampled value, so does not spoil this contraction. Split intensity conditional on history is at most L|y−y'|e^(−s)≤2ML e^(−s), with L=LipΛ0. Hence the chance of never splitting, given the state at the refresh, is at least exp(−2ML)=p>0, uniformly (by domination by a deterministic inhomogeneous Poisson process). Moreover P(S∈ds, S finite | state)≤2ML e^(−s)ds. These statements use independence of future proposal increments and no conditioning on an impossible event. Upon failure restart the attempt at S+τ; strong Markov and uniform bounds apply.

For sufficiently small η>0, the conditional exponential moment on a failed attempt is bounded by q<1:
E[e^(η(τ+S)) 1_{S finite}] ≤ E e^(ητ) [1−p+∫_0^∞(e^(η s)−1)2ML e^(−s)ds].
The bracket tends to 1−p as η↓0 and Exp moment tends to1. The final successful base refresh time T_* therefore has E e^(η T_*)≤ E e^(ητ) Σ_{k≥0}q^k uniformly. This follows by summing over k completed failed attempts, multiplying conditional upper bounds; the ending wait cost can be bounded without conditioning on success. T_* need not be a stopping time (defined by forever success), but tail estimate suffices. For t≥T_* the velocities agree and |y_t−y'_t|≤2Me^(−(t−T_*)). Split into T_*>t/2 and its complement to get

|P_t^gφ(z)−P_t^gφ(z')|≤C e^(−ct) N(φ).       (3.1)

Frozen process is Feller on compact E (flow and rates continuous, bounded-rate jump construction), hence has invariant π_g by Krylov-Bogoliubov. (3.1) implies uniqueness and uniform convergence to π_g on these observables. π_g is weakly continuous in g from fixed-time continuity, compactness and uniqueness (also quantitative below). Under y,v↦−y,−v generator commutes with reflection because Λ0 even and μ symmetric. Hence π_g is symmetric, π_g v=0 for all g; for odd φ, (3.1) becomes ||P_tφ||∞≤C e^(−ct)N(φ). This avoids a nonuniform Doeblin minorization when g→0: in particular for g=0, y_t=e^(−t)y0 and invariant y=0 exactly.

## 4. Corrector regularity including g=0

Write u_g(t,y,v)=P_t^g v componentwise. For finite t, derivatives in y,g of total order≤3 exist and are continuous on the compact common state (one-sided at y boundary). One precise justification uses the first-jump renewal equation with deterministic flow y_s=e^(−s)y+(1−e^(−s))v·g and hazard exp(−∫_0^sΛ0(y_r)dr). Iterating this equation by jump number yields a uniformly convergent series on each bounded time interval; differentiating kernels up to order three introduces at most polynomial factors in number of jumps and horizon, bounded by a constant to the jump number times a polynomial (Λ0≥λ_*). The simplex volumes t^n/n! give uniform absolute convergence of derivative series. This justifies the differential identities below equivalently via variation of constants. Velocity derivatives not needed. The inward margin ensures parameters vary locally without leaving E.

Let U_j=∂_y^j u, j=1,2,3. By differentiating the backward equation,

∂_t U_j=(L_g−j)U_j+Σ_{l=1}^j binom(j,l) Λ0^(l) J U_{j−l}.

All U_j(0)=0, U_0=u decays exponentially by oddness and (3.1). Since P_t is sup-norm contraction, the damping j and induction give ||U_j(t)||∞≤C e^(−c't) for j≤3 (reduce exponent to absorb polynomial factors). 

For any parameter coordinate g_k, H_k=∂_{g_k}u solves

∂_t H_k=L_g H_k+v_k U_1,   H_k(0)=0.

Forcing is odd under (y,v)↦(−y,−v): U_1 is even there, v_k odd. Its N norm decays, using U_1 and U_2. Thus (3.1) and convolution of exponentials yield exponential decay of H_k in sup norm. Its y derivatives j=1,2 satisfy

∂_t ∂_y^j H_k=(L_g−j)∂_y^jH_k+Σ_{l=1}^j binom(j,l)Λ0^(l)J∂_y^(j−l)H_k+v_k U_{j+1},

giving the same uniform exponential decay. For H_{kl}=∂²_{g_k g_l}u, the equation has forcing v_k∂_y H_l+v_l∂_y H_k, again odd with exponentially decaying N norm (use first two y derivatives of H). Therefore H_{kl} decays, too. This establishes uniform convergence of integrals defining χ_g and its derivatives ∂_y through order3, ∂g through order2, mixed ∂g∂y through order2 in y. No distributional differentiation of π_g or singular equilibrium density needed. χ_g is odd, bounded C² in parameters and y with the indicated mixed regularity; integrates centered π_g u=0 so π_g χ=0. Semigroup identity L_gχ=−v by integrating time derivative, or the generator resolvent identity. Feller domain contains continuously y-differentiable functions; bounded jump operator preserves this fact.

For coefficient regularity we give quantitative π_g sensitivity. For φ continuous and C¹ in y on E, set ψ_g=∫_0∞(P_t^gφ−π_gφ)dt. Bound ||ψ_g||∞≤C N(φ). The first y derivative solves the same j=1 equation with initial ∂yφ, forcing Λ0'J(P_tφ−π_gφ), exponentially decaying by (3.1). Thus ||∂yψ_g||∞≤C N(φ). It solves −L_gψ_g=φ−π_gφ (centered). Since π_{g'}L_{g'}ψ_g=0 by generator invariance, subtraction gives

π_{g'}φ−π_gφ = π_{g'}[(g'−g)·v ∂yψ_g],

so |π_{g'}φ−π_gφ|≤C |g'−g|N(φ). The bound extends by uniform y-mollification to Lipschitz φ on the compact interval (extend Lipschitz by reflection/constant, then smooth; for continuous φ in v uniform convergence follows uniform y Lipschitz). Thus for any family φ_g with bounded N and Lipschitz dependence in g, π_gφ_g is Lipschitz. All needed b,D observables have this property by previous derivative bounds, Λ1 Lipschitz and bounded G,∇G,∇²G.

For ellipticity, invariance gives for a∈R^d and χ_a=a·χ,

2 a^TD_s a=π_g[Λ0(y)∫(χ_a(y,w)−χ_a(y,v))² μ(dw)].

At g=0, invariant is δ_0×μ and χ_0(0,v)=v/Λ0(0), giving D_s=I/(d Λ0(0)). For g≠0, π_g has full support on (−|g|,|g|)×V, and this is enough. Normalize z=y/|g|; for any interior target interval and terminal velocity patch, from any initial internal state in [−M/|g|,M/|g|] first refresh into a small patch near −g/|g| (point itself for d=1) and hold for sufficiently long fixed time, ensuring z close to −1 uniformly in start. Then refresh near +g/|g| and hold for a suitable deterministic duration so z enters the target interval (the ideal path z(t)=1−2e^(−t) covers the whole interior). Finally refresh into the target velocity patch and hold for a sufficiently short fixed interval to preserve the z condition. Slight open perturbations of all chosen jump times and velocities preserve the result. The probability of exactly these three refreshes with the indicated constraints within the fixed horizon is bounded below uniformly in initial states, by λ_*³ e^(−TΛ^*) times the lengths of the time windows and μ masses of the patches. Invariance gives positive π_g mass to the arbitrary target product neighborhood. This argument proves full interior support, not a uniform Lebesgue density lower bound; continuity of χ_a is sufficient below.

If quadratic form zero, continuous χ_a and full support force χ_a(y,v)=β(y) for all y in the interior slab and all v. Poisson equation reads −(v·g−y)β'(y)=a·v. Average v w.r.t. uniform μ: y β'(y)=0, so on any slab not containing only zero, β'=0, hence a=0. (The argument works on any open interval even if not symmetric.) Strict positivity at every g follows. By continuity on compact |g|≤M', minimum eigenvalue is strictly positive; no explicit g-independent bound over all unbounded g needed here.

## 5. Averaging and diffusion martingale proof

In microscopic time s=t/ε², dX/ds=εv and dY/ds=v·G(X)−Y, refresh rate Λ0(Y)+εΛ1(Y). For a block of microscopic length L=ε^(−1/4), starting at a block endpoint x,z, couple with frozen G(x), baseline Λ0 and same initial fast state using common proposal times, velocity marks and uniform acceptances. Before any split, |X_s−x|≤εL, y-difference≤Lip G εL by stable linear ODE integral. Split hazard≤CεL (the extra εΛ1 term included), so probability of split during block≤CεL². For any bounded observable h(x,z) uniformly Lipschitz in y and in x (continuity in v enough), path discrepancy in block mean conditional expectation is O(εL+εL²); frozen average differs from π_{G(x)}h(x,·) by O(1/L) by (3.1). Local averaged observable h_av(x)=π_{G(x)}h(x,·) is Lipschitz via section4. Therefore on the actual process, conditional expectation of block mean of h−h_av is O(εL²+L^−1), uniformly. Subtract conditional mean from every block integral (macroscopic duration Δ=ε²L); bounded martingale differences have sum variance ≤C(T/Δ)Δ²=C TΔ. Doob plus residual partial block O(Δ) gives

sup_{t≤T}|∫_0^t[h(X_s^ε,Z_s^ε)−h_av(X_s^ε)]ds|→0

in probability. No assertion of uniform TV convergence on fast space, and no need for local density regularity or second derivative of a stationary density.

For coordinate corrected positions Q_i^ε=X_i^ε+εχ_{G(X^ε),i}(Y^ε,V^ε), chain rule on deterministic flows and compensated jumps yield

Q_i^ε(t)−Q_i^ε(0)=M_i^ε(t)+∫_0^t h_i(X_s^ε,Z_s^ε)ds,
h_i=Bχ_i+v·∇_xχ_i.

Leading transport cancels by −Lχ=v. Corrected position differs uniformly from X by O(ε), jump sizes O(ε), drift bounded. Predictable brackets of M are integrals of
Γ_ε,ij=(Λ0+εΛ1)∫(χ_i(y,w)−χ_i(y,v))(χ_j(y,w)−χ_j(y,v))μ(dw)
and are bounded with integrands uniformly Γ_ε−Γ_0=O(ε). All observables h_i,Γ_0 Lipschitz as required by averaging. Invariant product identity gives πΓ_0,ij=π(v_iχ_j+v_jχ_i)=2D_s,ij. 

Aldous criterion for Q via bounded drift and bracket increments (conditional martingale second moment≤Cδ for bounded stopping times), compact containment via bounded drift plus Doob, and jump sizes→0 give C-tightness. Since X continuous and uniformly Oε from Q, also C-tight. More explicitly for skew perturbation on arbitrary test f∈C_c^∞, f_ε=f+εχ_i∂_if has A_εf_ε=h_i∂_if+v_jχ_i∂_ji f, because f depends only on x. These bounded observables average to Af, and the test values converge uniformly to f. Passing bounded martingale identities along convergent path subsequences (initial law convergence, uniform integrability from bounded test/drift on finite T) yields martingale problem for A. D_s bounded Lipschitz uniformly positive, its symmetric square root Lipschitz by matrix Sylvester identity (difference X−Y solves X(X−Y)+(X−Y)Y=A−B; integral solution bounded by ellipticity constant), so SDE dX=b(X)dt+sqrt(2D_s(X))dW has unique global law by standard Lipschitz theory. All subsequences agree, proving full path convergence. The diffusion is genuinely nonhomogeneous and the drift includes a spatial cell gradient at fixed y,v. 

## 6. Exact small-gradient witness showing the extra flux cannot be dropped

Take d=1, V={−1,+1}, Λ1=0 and smooth bounded even Λ0 positive with λ=Λ0(0)>0 and ℓ=Λ0''(0)≠0 (e.g. Λ0(y)=λ+η y²/(1+y²), η>0 gives ℓ=2η). Let g denote scalar gradient parameter, small real. χ odd under (y,v) simultaneous reversal. Near (g,y)=(0,0), the corrector has Taylor expansion

χ_g(y,v)=v/λ+α v y²+2α g y+(2α/λ)g²v+o(g²+y²),
α=−ℓ/[2λ(λ+2)].                                  (6.1)

We justify all coefficients, including derivatives needed below. At g=0, y_t=e^(−t)y, and E(v_t)=v exp(−∫_0^tΛ0(ye^−s)ds). Integrate, expand Λ0(y)=λ+ℓ y²/2+o(y²) uniformly for |y| small, with integrable exponential envelope, to get χ_0(y,v)=v/λ+α v y²+o(y²): ∫_0∞e^-λt(1−e^-2t)dt=2/[λ(λ+2)]. From −L_gχ_g=v differentiate parameter at g=0: −L_0(∂gχ)=v ∂yχ_0. Evaluate at y=0; RHS zero, L_0 refresh λJ on that slice; oddness of parameter derivative at y=0 gives ∂gχ_0(0,v)=0. Differentiate that equation in y at0: (−L_0+1)∂y∂gχ_0= v ∂yyχ_0=2α (Λ0'(0)=0). Since J annihilates constants and 1−λJ invertible, ∂y∂gχ_0(0,v)=2α. Second g derivative equation evaluated at0: −λJ(∂ggχ)=2v ∂y∂gχ=4αv. Oddness at y=0 determines constant zero; hence ∂ggχ_0(0,v)=4αv/λ. Regularity from section4 validates Taylor and derivative
∂gχ_g(y,v)=2α y+(4α/λ)gv+o(|g|+|y|).       (6.2)

Invariant supported |y|≤|g|. For g≠0 normalize z=y/g (signed g), so z'=v−z, rate Λ0(gz). Compact frozen invariant law of z,v tends weakly to constant-rate invariant law as g→0 by Feller continuity and uniqueness from (3.1) (applied to normalized dynamics with rates Λ0(gz)); uniqueness alternatively elementary constant-rate refresh. Under limit π, invariant equations for vz,z² give E(vz)=1/(1+λ) and E z²=E(vz). Under any invariant E v²=1. Thus in 1D
D(g)=π_g(vχ_g)=1/λ+αg²[3/(1+λ)+2/λ]+o(g²),
F(g):=π_g(v∂gχ_g)=2α g[1/(1+λ)+2/λ]+o(g).      (6.3)

For static variable scalar G(x), drift b(x)=F(G(x))G'(x). If naive local substitution into source constant-G divergence form with Λ1=0 were valid universally, then b(x)=∂_xD(G(x)), at least distributionally. Choose smooth bounded G attaining all values in (0,g0) along a segment with derivative one; this would imply D(g)−D(0)=∫_0^g F(r)dr on that segment, by Lipschitz continuity of D and F, and then difference from (6.3) would have coefficient
α[3/(1+λ)+2/λ]−α[1/(1+λ)+2/λ]=2α/(1+λ)≠0,
a contradiction. Such G can be taken gradient of a smooth static scalar signal; no restriction M bounded itself is imposed, but G can also be compactly supported and M bounded by integration. Therefore there are admissible slowly varying fields with a genuine extra forward flux even with no first-order biased refresh. This is a mathematical consequence of the actual memory dependence and not a contradiction to the authors' constant-gradient theorem.

No empirical claim. The centering supplied by even Λ0 is essential to the proof for uncentered diffusive scaling. A general non-even baseline would produce leading O(ε^-1) local drift and cannot be handled by formally inserting a spatially varying moving frame.