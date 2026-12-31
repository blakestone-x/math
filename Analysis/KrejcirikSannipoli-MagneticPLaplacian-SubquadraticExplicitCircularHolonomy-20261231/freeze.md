# Circular holonomy lower bounds for the subquadratic magnetic p-Laplacian

## Exact question and result

Primary source: David Krejčiřík and Rossano Sannipoli, *Spectral geometry of the magnetic p-Laplacian*, arXiv:2609.37313v1 (29 September 2026), Eq.(2),(3), §5 Open Problem 2, printed p25. They ask for C(p)>0 for every 1≤p<2 with
    λ_p^B(R²) ≥ C(p)|B|^{p/2}
for constant field B. The source proves (2/p)^{p/2}|B|^{p/2} for p>2 and quotes the exact Landau equality at p=2, but its Hölder/polar method does not treat p<2. Their Proposition1.2 gives a Gaussian upper bound. We answer the subquadratic question, including p=1, directly by circulation of the covariant derivative around translated circles.

Use their convention D_A=∇+iA, A:R²→R² smooth real, B=∂₁A₂−∂₂A₁, and magnetic norm ‖u‖_{A,p}=(‖u‖_p^p+‖D_Au‖_p^p)^{1/p}. The space W^{1,p}_{0,A}(Ω) is the closure of C_c^∞(Ω;C) in this norm, and their quotient is λ_p^B(Ω)=inf_{u≠0}‖D_Au‖_p^p/‖u‖_p^p. This notation is used only where A is defined (whole-plane constant or variable field); the inequalities hold for every open Ω by zero extension of its test functions, irrespective of topology for a fixed such whole-plane A.

**Theorem.** For constant B≠0, all 1≤p≤2,
    λ_p^B(R²) ≥ |B|^{p/2} max{ c_loop, π_p/(√2 π)}^p,
    c_loop=sup_{θ>0} |sin θ|/√(πθ) ≥ 3/(2π),
where π_p is the sharp 1D Dirichlet p-Poincaré norm constant on an interval of length one (source §1 definition following Eq.9), with π_1=2. In particular the explicit positive choice C(p)=(3/(2π))^p alone settles Q2. We do not claim optimality of this constant or exact finite-p infima. For p=2 the known larger exact value |B| remains credited. The optimizing loop θ is unique on (0,π/2), but the supremum formula suffices and no numerical certification is used.

**Variable-field flux corollary (subquadratic).** For arbitrary real C¹ potential A on all R², let Φ_R(x) be the signed flux of curl A through the disk centered at x of radius R. If
    δ_R=inf_x |1−exp(iΦ_R(x))|>0
for some fixed R>0, then for every 1≤p≤2,
    inf_{u≠0}‖D_Au‖_p^p/‖u‖_p^p ≥ (δ_R/(√2 π R))^p.
For example if 0<B₀≤B(x)≤B₁<∞ everywhere (or globally the opposite sign), take R=B₁^{-1/2} so π B₀/B₁≤|Φ_R|≤π and obtain the explicit bound
    [√(2B₁)/π · sin(πB₀/(2B₁))]^p.
No assertion for a lower bound B≥B₀ without any upper bound in p<2, or unsigned sign-changing fields in general.

Prior scope: Q1 strict gap for p>2 is already exactly DannyExperiments, https://github.com/DannyExperiments/strict-magnetic-p-laplacian (and its index, Q1 listed explicitly); attainment remains open there. Q3 signed variable field p≥2 is exactly Zixuan He, *A signed nonlinear Landau inequality for variable magnetic fields*, WRS-P005414-v1 Dec10, direct PDF https://worldresearchstate.com/research/papers/WRS-P005414/v/1/paper.pdf; it proves signed integral inequality via radial nonlinear map and gives sign-changing counterexample. These are not claimed here. He's WRS-P004666-v1 Dec10, *The exact large-p scale of the whole-plane magnetic p-Laplacian*, actual PDF https://worldresearchstate.com/research/papers/WRS-P004666/v/1/paper.pdf, deals with p→∞ and credits fixed-p strictness. WRS-P006211-v1 inverse-square nonlinear Dirichlet tubes addresses a distinct question. Classical magnetic Hardy inequalities (Cazacu–Krejčiřík–Lam–Laptev, Nonlinearity37(2024)035004, etc.) and magnetic circles/holonomy are antecedents; not claiming first holonomy or Kato identities. Own exact arXiv source ID zero; raw WRS source ID hits exactly above three, no subquadratic title; AIRR no source; current targeted source/title/Q2 searches no matching answer found. Independent exact priority/cold pending.

## 1. Loop inequality by parallel transport

First u∈C_c^∞(R²;C), A real C¹. Fix radius R and a smooth circular loop parameterized by arclength s∈[0,L], L=2πR:
    γ(s)=R(cos(s/R)−1, sin(s/R)).
Thus γ(0)=γ(L)=0, |γ'|=1, and the translated curve x+γ has center x−R e₁. Define
    U_x(s)=exp(i ∫_0^s A(x+γ(t))·γ'(t) dt) u(x+γ(s)).
By differentiation,
    U'_x(s)=exp(i∫_0^s ...) [D_Au(x+γ(s))·γ'(s)].
By Stokes theorem the phase at full loop is the flux Φ_R(x−R e₁) through the disk it bounds (counterclockwise, though sign irrelevant in absolute value). Hence
    |1−e^{iΦ_R(x−R e₁)}| |u(x)|
         ≤ ∫_0^L |D_Au(x+γ(s))·γ'(s)| ds.                (1)
There is no need to choose a global phase of u or exclude its zeros; the multiplicative transport factor has modulus one and derivative is exactly the covariant derivative.

Take L^p in x and use Minkowski (valid including p=1) and translation invariance of Lebesgue measure:
    ‖|1−e^{iΦ_R(·−R e₁)}| u‖_p
         ≤ ∫_0^L ‖D_Au·γ'(s)‖_p ds.                    (2)
Since tangent directions are uniform over the unit circle, Hölder/Jensen in s gives
    (1/L)∫_0^L ‖D_Au·γ'‖_p ds
       ≤ [(1/(2π))∫_0^{2π}‖D_Au·v(θ)‖_p^p dθ]^{1/p},
where v(θ)=(cos θ,sin θ). For every complex vector z∈C²,
    (1/(2π)) ∫ |z·v(θ)|² dθ=|z|²/2,
and for 1≤p≤2 the concavity of t↦t^{p/2} gives
    (1/(2π)) ∫ |z·v(θ)|^p dθ ≤ (|z|²/2)^{p/2}.
This is valid complex (the mixed term averages zero, no phase assumption). Fubini for nonnegative integrands now gives the RHS of (2) at most (L/√2)‖D_Au‖_p. Therefore
    ‖|1−e^{iΦ_R(·−R e₁)}| u‖_p ≤ √2 π R ‖D_Au‖_p.      (3)

For constant B, Φ_R=π B R², so taking θ=π|B|R²/2 gives
    ‖D_Au‖_p ≥ [|sin θ|/√(πθ)] √|B| ‖u‖_p.
Every θ>0 is admissible. Taking the supremum and θ=π/3 yields c_loop≥sin(π/3)/√(π²/3)=3/(2π). This is the first bound (any fixed choice suffices for the open problem). If desired the unique maximizer solves tan θ=2θ in (0,π/2): derivative of sinθ/√θ has sign 2θ cosθ−sinθ there, this expression increases until θ solving tan θ=1/(2θ) and decreases afterwards, positive near zero, negative at π/2. More directly tanθ/θ strictly increases on (0,π/2), from 1 to infinity, and equals 2 once. For θ≥π/2, the envelope 1/√(πθ)≤1/√(π·π/2) equals value at π/2, which is strictly below the interior maximum. Thus optimized c_loop formula exact for these loop estimates, not claimed globally optimal in spectral problem.

For arbitrary field, take uniform flux coefficient δ_R in (3), which proves the flux corollary. If field bounded between positive B₀,B₁ (or its negative), chosen R yields flux magnitude in [πB₀/B₁,π], and |1−e^{iΦ}|=2 sin(|Φ|/2)≥2 sin(πB₀/(2B₁)). Divide by √2πR to get stated constant.

## 2. Antiperiodic loop refinement

Keep constant B≠0 and choose radius R=|B|^{-1/2} so full flux=±π. Along any translated circle, transported complex function U_x of §1 satisfies U_x(L)=−U_x(0), |U'_x|=|D_Au·γ'|. We recall an elementary fact for complex C¹ antiperiodic functions U on [0,L], derivative need not match at endpoints: extend to R by U(s+L)=−U(s). This is continuous and locally W^{1,p} (piecewise C¹); its absolute value and derivative absolute value are L-periodic a.e. For every real angle α, f_α(s)=Re(e^{−iα}U(s)) is real antiperiodic, so has a zero s₀∈[0,L] by the intermediate value theorem. Then f_α∈W^{1,p}_0([s₀,s₀+L]), hence by sharp interval inequality,
    ∫_0^L |f'_α|^p ds ≥ (π_p/L)^p ∫_0^L |f_α|^p ds.
Periodicity of absolute values justifies replacing shifted interval by original. For p>1 classical π_p=2(p−1)^{1/p}∫_0^1 (1−t^p)^{-1/p}dt; source uses same. For p=1 sharp constant 2 follows from total variation≥2 sup|f|≥2∫|f|/L (and nearly constant plateaus with narrow boundary layers give sharpness). Thus the estimate includes p=1.

Now average α uniformly on [0,2π]; for each complex scalar w, average |Re(e^{-iα}w)|^p=d_p|w|^p with d_p=average |cos α|^p>0, so by Fubini d_p cancels. We obtain
    ∫_0^L |U'_x(s)|^p ds ≥ (π_p/L)^p ∫_0^L |U_x(s)|^p ds.       (4)
Integrate x over R². The RHS is (π_p/L)^p L‖u‖_p^p by translations. The LHS becomes directional average of the covariant derivative, at most L 2^{-p/2}‖D_Au‖_p^p by §1 Jensen/Fubini. Hence
    ‖D_Au‖_p ≥ √2 π_p/L ‖u‖_p = [π_p/(√2 π)]√|B| ‖u‖_p,
as claimed. This second bound need not dominate the first for p near1, so take their maximum.

## 3. Domain/density and scope

The inequalities initially proven on compactly supported smooth complex functions pass to their W^{1,p}_{0,A} completion by continuity of the two L^p norms (and weighted left norm in (3), coefficient bounded by2). In particular this is exactly source Eq.(3) including p=1. For any open Ω and whole-plane A, C_c^∞(Ω) embeds by zero extension in C_c^∞(R²), isometry in both norms; passage to completions transfers the same bounds. For constant B on simply connected Ω, any smooth real A with curl B is gauge equivalent by Poincaré lemma to a whole-plane symmetric gauge, preserving quotient as in source. No topology extension needed for Q2, asked on R².

The central novelty scope is the explicit subquadratic lower bound answering source Open Problem2, strengthened by the antiperiodic-circle estimate and the fixed-radius flux criterion. No optimality claimed, no attainment/equality claim at finite p, no claim on variable fields beyond described flux criterion for 1≤p≤2. Other source questions explicitly acknowledge the earlier exact work listed above. The proof relies only on fundamental theorem of calculus for parallel transport, Stokes theorem, Minkowski and simple angular averaging, plus elementary interval Poincaré for refinement.
