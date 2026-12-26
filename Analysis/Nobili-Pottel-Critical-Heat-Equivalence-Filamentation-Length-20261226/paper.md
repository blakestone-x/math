# Exact long-time diffusion equivalence at the critical little-o drift-energy scale

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: 5dc9910313def66cd34eb1f0e4ef81810fdc2624d2a186031d0557b60aa57aa5. Priority remains provisional; no external peer review or complete Lean formal verification claimed. Answers a substantial strengthening in the direction of Nobili–Pottel's whole-space filamentation question, not the bounded-domain Batchelor conjecture or a general enhanced-dissipation theorem.

## 1. Primary source and exact novelty scope

C. Nobili and S. Pottel, Lower bounds on mixing norms for the advection diffusion equation in R^d, Nonlinear Differential Equations and Applications NoDEA 29 (2022), article 12, DOI10.1007/s00030-021-00744-1; arXiv:2006.04614v3, https://arxiv.org/pdf/2006.04614. Published PDF https://link.springer.com/content/pdf/10.1007/s00030-021-00744-1.pdf. Their PDE (1), filamentation ratio (3), decay indicator (published Def2.1 Eq2.3), d=2,3. Their large-time upper bound Proposition1 (published Prop2.7) allows ||u(t)||₂≈(1+t)^−α, α>1/2−d/4; their lower bound Theorem1 (published Thm1.1) requires −d/2<r<1 and the stronger α>(r+1)/2. Their Theorem2/Cor1 estimate the H^-1 norm and filamentation length with additional assumptions on gradient decay. Their conclusion §4 explicitly asks sharpness for flows and extension of admissible velocity fields. We give exact heat-equivalence and exact filamentation leading constant without any gradient decay condition, at a still wider *critical little-o* scale. Existing source upper bounds, Fourier splitting and initial-data decay-character machinery are credited; no original claim for those ingredients. The alternative energy equation for the difference, critical-scale absorption estimate and exact negative norm are the mechanism here.

Related prior: Carlen–Loss (Duke Math J 81 (1996), 135–157), Niche–Schonbek and Brandolese decay-character theory, Maekawa's Aronson-type estimates (source refs); source explicitly credits the general Fourier splitting method. Feng–Mazzucato–Nobili 2025 survey, https://bpb-us-e1.wpmucdn.com/sites.psu.edu/dist/9/166283/files/2025/07/Mazzucato-Feng-Nobili25-surveyRevisionAMMODFormatted.pdf, §whole space and Thm7 repeats source upper and lower bounds. An–Xu arXiv:2605.20623 addresses torus shears and periodically oscillating drifts, not this whole-space result. Targeted title, author and phrase searches found no exact matching critical little-o and asymptotic length constant. Exact source ID 2006.04614 current repo search empty at outset. Specialty archive access elsewhere has been restricted; no definitive priority claim.

## 2. The theorem

Fix spatial dimension d≥2, diffusivity κ>0, nonzero θ0∈L²(R^d). Use unitary Fourier transform with multiplier ∇→iξ (i.e. kernel (2π)^−d/2 exp(−ix·ξ)). Suppose the actual positive finite decay indicator is
    lim_{ρ↓0} ρ^{-d−2r} ∫_{|ξ|≤ρ}|θ̂0(ξ)|² dξ = P∈(0,∞),
    −d/2<r<1; let p=d/2+r>0.
Let u be a real divergence-free velocity in L∞_loc([0,∞);L²(R^d)^d) such that
    ||u(t)||₂ = o((1+t)^{d/4−1/2})  as t→∞.             (1)
For measurable u this means essential uniform little-o for tails; power bounds with α>1/2−d/4 imply (1). We permit any distributional energy-admissible solution of
    θ_t + div(uθ) = κΔθ,  θ(0)=θ0,
where θ∈L∞_loc,t L² ∩ L²_loc,t H¹, weakly continuous L² representative, and its global energy inequality holds in differential distributions and from initial time:
    d/dt ||θ||₂² + 2κ||∇θ||₂² ≤0,
    ||θ(t)||₂≤||θ0||₂, and initial weak trace θ0.
For locally-in-time spatially bounded divergence-free u, standard variational solution is unique and satisfies energy equality. For the stated L² class we prove existence of an energy-admissible weak solution below; the theorem applies to every one without requiring an unproved uniqueness assertion for this rough class.

Let H(t)=exp(κtΔ)θ0. Then
    ||θ(t)−H(t)||₂ = o(t^−p/2),                     (2)
    ||θ(t)||₂² ∼ P Γ(p+1)(2κt)^−p.                 (3)
If p>1, the homogeneous inverse-gradient norm is finite for all positive times, and
    ||θ(t)−H(t)||_{Ḣ^-1} = o(t^{(1−p)/2}),
    ||θ(t)||_{Ḣ^-1}² ∼ P p Γ(p−1)(2κt)^{1−p},      (4)
    λ(t)/√t = ||θ(t)||_{Ḣ^-1}/(√t ||θ(t)||₂)
             → sqrt(2κ/(p−1)).                    (5)
If p≤1 the homogeneous negative norm is infinite at every positive time (the difference θ−H still has finite negative norm), so no finite λ claim. All limits fixed κ; no κ-uniform onset or simultaneous κ→0 statement.

The scale in (1) is sharp as a universal sufficient little-o condition: replacing it by O((1+t)^{d/4−1/2}) does not ensure (2), even smooth velocities and Gaussian initial data, as shown in §7. This is not a claim that all critical big-O flows fail, nor that the filamentation constant alone must fail in every example.

## 3. Fourier Duhamel and critical weighted absorption

Use h(t)=1+t and E(t)=||θ(t)||₂². For distributional solution, uθ∈L¹_loc,t L¹_x by Cauchy-Schwarz. Fourier transform of the equation and scalar variation of constants give
    η̂(t,ξ):=[θ−H]̂(t,ξ)
        = −i ξ·∫_0^t exp(−κ(t−s)|ξ|²)(uθ)̂(s,ξ) ds.    (6)
Equality in tempered distributions and a.e. ξ follows by testing against Schwartz functions, or frequency-local compactly supported smooth tests then scalar ODE. The right side is a continuous function of ξ (on bounded ξ sets all times locally integrable), so this is an a.e. representative of η̂. Weak continuity in θ extends equality as distributions to all t including endpoints. Thus
    |η̂(t,ξ)| ≤ C_d |ξ| A(t),    A(t)=∫_0^t ||u(s)||₂||θ(s)||₂ ds.   (7)

Fix L>p, b(t)=sqrt[L/(2κ h(t))]. Decay-indicator implies for every t≥0
    ∫_{|ξ|≤b(t)} |Ĥ(t,ξ)|² ≤ C h(t)^−p
(the small-ball estimate for large t, increase C for bounded t).
From (7),
    ∫_{|ξ|≤b(t)} |θ̂(t,ξ)|² ≤ C h(t)^−p + C b(t)^{d+2} A(t)².    (8)
Define K(t)=ess sup_{0≤s≤t} h(s)^{p/2}||θ(s)||₂, finite for finite t. For arbitrary ε>0, choose S so ||u(s)||₂≤ε h(s)^{d/4−1/2} for s≥S. Since d/4−1/2−p/2=−(1+r)/2 and r<1,
    A(t)≤A(S)+ε K(t)∫_0^t h(s)^{−(1+r)/2}ds
        ≤ C_S + 2ε K(t) h(t)^{(1−r)/2}/(1−r)
for all t (for t<S use A(S)). Substitution into (8) yields
    low_θ(t) ≤ C_S h(t)^−p + C0 ε² K(t)² h(t)^−p,      (9)
where C0 independent of S and ε. Here b^{d+2} h^{1−r}=O(h^−p), and d/2+1>p controls the early constant term.

Fourier splitting of energy inequality gives
    E'(t)+(L/h(t)) E(t) ≤ (L/h(t)) low_θ(t).
This is valid in distributions with measurable E, and compare via multiplying by h^L and integrating from zero, using the initial energy bound. For each t and a.e. s≤t, K(s)≤K(t); integrate (9):
    h(s)^p E(s) ≤ C_S' + [LC0/(L−p)] ε² K(t)².
Taking essential supremum s≤t, and choosing ε small so bracket coefficient <1/2, gives
    K(t)²≤2 C_S' independently of t.
Thus
    E(t)≤C h(t)^−p                                      (10)
for a.e. t, and all t by weak continuity/lsc. This critical absorption extends source's upper bound at the stronger power hypothesis. Reapply the A estimate with K uniformly bounded and arbitrary ε↓0 to obtain
    A(t)=o(h(t)^{(1−r)/2}),                            (11)
because early finite A(S) negligible. Consequently for any fixed b(t) proportional to h(t)^−1/2,
    ∫_{|ξ|≤b(t)} |η̂|² = o(h^−p),
    ∫_{|ξ|≤b(t)} |ξ|^-2 |η̂|² = o(h^{1−p}).           (12)
Second formula integrates constant A² over ball, and is valid even in d=2 and if r≤0 because (7) cancels the singular multiplier exactly.

## 4. Recast difference energy to preserve drift skew symmetry

The crucial rearrangement is
    η_t + div(uη) − κΔη = −u·∇H.
For classical bounded drift, multiply by η, advection cancels, yielding
    (||η||₂²)' + 2κ||∇η||₂² ≤ 2||u||₂||∇H||∞||η||₂.      (13)
For every energy-admissible rough solution, same inequality follows without separately testing uη against η. Let E_H=||H||² and C(t)=⟨θ,H⟩. On any interval away from zero, testing the θ equation by smooth H yields the absolutely continuous cross identity C'=−2κ⟨∇θ,∇H⟩+∫uθ·∇H. All terms integrable on that interval: uθ∈L¹, ∇H uniformly bounded, and both gradients L². To justify spatially noncompact test, multiply H by cutoff radius R and then R→∞: H and its derivatives are bounded and gradients square integrable; extra cutoff drift contribution bounded by const/R times ∫||uθ||₁, and other terms pass by L². Time cutoff and density justify AC identity. Since Eη=E+E_H−2C, combine θ inequality and heat equality, and use ∫u H·∇H=0 by divfree and cutoff at infinity (u∈L², H∇H∈L²). This gives (13) in distributions. No energy equality of θ beyond the assumed inequality is needed.

Heat Fourier smoothing and indicator yield
    ||H(t)||₂=O(h^−p/2),    ||∇H(t)||∞≤C t^−d/4−1/2 ||H(t/2)||₂
                    = O(t^−p/2−d/4−1/2)   (t≥1).
The second follows Cauchy-Schwarz in ξ of |ξ|exp(−κt|ξ|²/2) and Ĥ(t/2). Thus (10), triangle inequality and (1) make RHS of (13)
    o(t^{d/4−1/2}) O(t^−p/2−d/4−1/2) O(t^−p/2)
          = o(t^−p−1).
Fourier splitting (13) at same b(t), and first (12), yields
    Eη'+ L h^-1 Eη ≤ o(h^−p−1)
for t≥1. Multiply by h^L and integrate from 1 (or a suitable positive Lebesgue time); since L>p the integrated little-o is o(h^{L−p}). Therefore Eη=o(h^−p) for a.e. t, extending to all by weak continuity and lsc. This proves (2).

For negative norm, split at |ξ|=h^−1/2. Low part second (12); high part ≤h Eη=o(h^{1−p}). This proves (4) difference even when the separate heat norm is infinite. For each finite positive t, (7) ensures low negative norm of η finite, high part controlled by L².

## 5. Exact constants from the initial decay indicator

Let F(v)=∫_{|ξ|²≤v}|θ̂0|² dξ. Then F(v)∼P v^p as v↓0. It is bounded and increasing. Heat norm squared is ∫_0∞e^{−2κt v} dF(v). Integration by parts and rescaling show ∼P Γ(p+1)(2κt)^−p, by dominated convergence on small v and exponentially negligible remaining tail. Thus (2) implies (3).

For p>1 define F_−(v)=∫_0^v x^-1 dF(x)
=F(v)/v+∫_0^v F(x)/x² dx
∼P p/(p−1) v^{p−1}. Lower boundary term vanishes by p>1, and exact asymptotic for integral follows squeeze of F(x)/(Px^p). F_− bounded globally because high frequency weight≤1. Same Laplace integration yields heat negative norm squared ∼P[p/(p−1)]Γ(p)(2κt)^{1−p}=P p Γ(p−1)(2κt)^{1−p}. Combining negative difference with this gives (4). Ratio of constants =2κt/(p−1), proving (5) without angular-specific Fourier asymptotics. For p≤1, F(v)∼P v^p gives ∫_0^v x^-1 dF(x)=∞: e.g. dyadic annuli satisfy F(2^-k)−F(2^{−k−1})∼P(1−2^-p)2^-kp, hence sum of weighted contributions diverges. Heat multiplier bounded below near zero at fixed t. Since η has finite negative norm, θ negative norm must be infinite too. All positive-time claims consistent.

## 6. Existence and scope for rough drift

For u∈L∞_loc,t L²_x divergence free, approximate by spatial mollification u_j, bounded in x on finite time intervals and divergence free, converging strongly L²_loc,t L²_x. No smoothing in time is needed for standard coercive parabolic form with measurable time; approximate if desired with one-sided temporal mollification preserving local uniform bounds. Unique energy solutions θ_j with common θ0 exist; mollify initial if necessary, energy equality and contraction hold. We outline compactness to obtain an energy-admissible solution with the differential energy inequality, not just the bound from time zero.

On any fixed [0,T], θ_j bounded in L∞L²∩L²H¹ and ∂t θ_j bounded in L²_t H^{-m}_x for any integer m>d/2+1 (since u_jθ_j bounded L∞_t L¹_x, tested against H^m with bounded gradient; Laplacian in H^-1). Aubin–Lions locally yields strong L² spacetime convergence along subsequences. To ensure global strong convergence and pass differential energy inequality, obtain uniform L² tails as follows. Approximate θ0 in L² by bounded L² initial g, and let v_j solve for same u_j,g. Uniform max principle ||v_j||∞≤||g||∞ and energy ||v_j||₂≤||g||₂. Difference contraction gives sup_t||θ_j−v_j||₂≤||θ0−g||₂. With χ_R smooth outside cutoff zero on |x|≤R and one for |x|≥2R, bounded derivatives O(1/R),O(1/R²), testing v_j by χ_R v_j gives
    ∫χ_R |v_j(t)|² ≤ ∫χ_R |g|²
      + Cκ R^-2 T ||g||₂²
      + C R^-1 ||g||∞||g||₂ ∫_0^T ||u_j(s)||₂ ds.
Indeed diffusion cross term can be integrated as Δχ_R times |v_j|², and transport is divfree so only ∇χ_R·u_j |v_j|² remains, bounded as shown. Approximate rough solutions by smooth for this identity. For fixed bounded g this tends to zero uniformly j and t as R→∞. Then approximate θ0 by such g arbitrarily closely, obtaining uniform tails for θ_j itself. Therefore local strong L² and uniform tails give global strong L²_{t,x} on finite intervals. Pass to weak PDE (u_j strong locally L²; θ_j strong locally L²) and energy inequality with nonnegative smooth compact time test (E_j→E in L¹_t, gradients weak lsc). Weak compactness and derivative bounds give weakly continuous L² representative with correct initial trace; initial energy bound persists by lsc. Diagonal extraction over T yields at least one global energy-admissible solution. The theorem holds for every solution in that class, not asserting uniqueness for arbitrary rough drift. For locally bounded-in-space u the usual variational energy class satisfies equality and uniqueness directly. This resolves the needed scope and does not import an unverified arbitrary L² drift uniqueness theorem.

## 7. Critical big-O sharpness of universal heat-equivalence

Choose d≥2 and U∈C_c∞(R^d;R^d), div U=0 and U(x)·x not identically zero. For instance in first two coordinates a smooth compact stream function whose derivative is not angular-symmetry preserving, U=(∂₂ψ,−∂₁ψ,0,...), ψ=x₂ times a radial smooth positive bump near origin; where bump constant, U=e₁ so U·x=x₁. Define
    u(t,x)=(1+t)^−1/2 U(x/√(1+t)).
Then ||u(t)||₂=(1+t)^{d/4−1/2}||U||₂ exactly, and u locally bounded, smooth, divfree. Take initial mass-one Gaussian G(x)=(4πκ)^−d/2 exp(−|x|²/(4κ)), which has r=0, p=d/2. Its pure heat evolution is H(t,x)=(1+t)^−d/2 G(x/√(1+t)). Set τ=log(1+t), y=x/√(1+t), f(τ,y)=(1+t)^{d/2}θ(t,x). Direct chain-rule gives
    ∂τ f=κΔ_y f+div_y(y f/2)−U·∇f.
This is autonomous. Its evolution defines strongly continuous bounded operators Q_s on L² for each fixed finite s: equivalently transform back to the original smooth bounded drift on t=e^s−1, with unit-time initial scaling; unique parabolic evolution followed by dilation, whose L² norm factor e^{ds/4} is finite. Autonomy plus uniqueness gives Q_{s+t}=Q_s Q_t. Hence if (2) held then ||f(τ)−G||₂=(1+t)^{d/4}||θ(t)−H(t)||₂→0. Taking τ→∞ in f(τ+s)=Q_s f(τ) gives Q_s G=G for every s≥0. Therefore G would satisfy stationary rescaled PDE in distributional sense. But κΔG+div(yG/2)=0 exactly and U·∇G=−(U·y)G/(2κ) nonzero, contradiction. In fact for some s, c=||Q_sG−G||₂>0, and triangle inequality at τ and τ+s shows limsup_τ ||f(τ)−G||₂≥c/(1+||Q_s||)>0. Thus universal (2) fails at critical big-O even for smooth data and classical solutions. In d=3 r=0 lies in finite negative-norm range also; we do not assert that the ratio (5) specifically fails from this argument alone.

## 8. Prior scope and limitations

The source v3 Lemma 2, Eq. (24), published Lemma 2.5, Eq. (2.6), already implies relative heat equivalence in the intersection where α>(r+1)/2 and α>max(1/2−d/4, 1−d/4−r/2). This stronger-regime implication is prior. The sharp critical little-o class, removal of a drift-gradient decay requirement and the exact inverse norm are the distinct scope.


This is exact asymptotic diffusion equivalence, a sharp wider class of velocity energies, and exact filamentation length in the whole space, with assumptions matched to source where relevant. It does not resolve the periodic Batchelor scale, enhanced dissipation for persistent flows, endpoint r=1 (where drift may generate leading dipole), quantitative uniformity as κ↓0, or advection with no energy inequality. No physical hardware or empirical validation. No external submission or contact. Novelty provisional.
