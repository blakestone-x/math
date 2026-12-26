# Sharp inverse-Péclet passive cooling on smooth annular domains, including one insulated wall

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [formal-audit.md](formal-audit.md), [probability-audit.md](probability-audit.md). Frozen pre-status SHA-256 d901ddcb90305fa59ea6ce41ee000b204e1e3e00461ea6c623089699075dd93b. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

**Private candidate for independent audit, 26 Dec 2026.** Companion to the audited Tobasco passive cooling disk/simply-connected theorem and its signed-initial-data correction. The annular construction was suggested by the 20:16 UTC Dreamer research and independently reconstructed here. Same mathematical cooling program, not another named-problem count. No measured cooling or practical pumping-cost claim.

## Theorem and scope

Let Ω be a fixed bounded smooth doubly connected planar domain with two disjoint smooth Jordan boundary components. Let f be a fixed smooth nonnegative source, not identically zero. Prescribe zero temperature on either one or both entire boundary components; on any other component prescribe zero normal heat flux. Let V be the H¹(Ω) space of functions with zero trace on the cold component(s), with gradient norm (Poincaré holds). Consider the source-class weak passive temperature equation
T_t+u·∇T=ΔT+f, div u=0, u·n=0 on both walls,
with T∈L²_loc(V), T_t∈L²_loc(V*), continuous L² initial trace, and velocity energy budget limsup_{t→∞}A_t meanΩ|u|²≤Pe², u∈L²_loc(L²). The mixed boundary conditions are encoded in the weak diffusion form ∫∇T·∇v for v∈V. Here A_t is time average and meanΩ is area-normalized integration.

For every such admissible solution,
liminf_{t→∞} A_t meanΩ|∇T|² ≥ c(Ω,f)/(1+Pe).
For Pe≥1 there exist smooth steady no-slip velocities of exactly meanΩ|u|²=Pe² and steady temperatures obeying these boundary conditions with energy ≤C(Ω,f)/Pe. Their values are also long-time energies for arbitrary L² initial temperature under the same steady velocity. Thus the infimum has sharp inverse-Péclet order for either single cold wall or both walls, arbitrary fixed smooth nonnegative nonzero source, and any fixed smooth annular geometry. Constants may depend on domain/source/boundary choice and are not uniform as the annulus degenerates. The steady energy equals meanΩ fT, not unweighted mean temperature except f=1. No signed-source, multiple-hole, varying-wall, Robin, fluid-dynamical, or actual-device assertion.

## 1. Lower: local clipping and mixed traces

The existing paper's weighted-source clipping proof is local and unchanged at the boundary. We justify its mixed-space use. The zero extension of a divergence-free L² velocity with weak zero-normal trace to R² is distributionally divergence-free. For T,v∈V extend them by a bounded H¹ extension operator from the smooth domain to R². The gradients of the extensions are globally curl-free. The CLMS div-curl Hardy-space estimate paired with the BMO test (two-dimensional Sobolev–BMO embedding) gives
|∫Ω (u·∇T)v|≤CΩ ||u||₂ ||∇T||₂ ||∇v||₂,
in the weak trilinear interpretation, since the H¹ norms of T,v are controlled by their gradient norms through mixed Poincaré. Smooth approximation in H¹, first keeping u fixed and distributional div-free, shows skew cancellation of the bilinear T,v term; for smooth functions this is the weak zero normal-flux identity applied to their product. Thus energy and Gelfand chain tests in V are legitimate exactly as in the existing source-class weak proof. For the local clipping test φζ'_a(T) with compactly supported smooth φ, approximability and chain gradient identities follow from the same bounded derivatives. No general existence/uniqueness for rough distributional solutions outside this class is asserted.

For any given solution, testing its negative part gives (1/2)d||T_-||²/dt+||∇T_-||²≤0; Poincaré implies exponential L² decay and finite total integral of ||T_-||². Testing by T yields energy balance and uniform L² bound. Write M_t^+=A_t meanΩ(fT_+); then its difference from A_t meanΩ|∇T|² tends to zero. Choose compactly supported φ≥0 smooth with B=meanΩ φf>0. The concave clipping ζ_a equals identity at values ≤a (in particular negatives), is constant at arguments ≥2a, and satisfies |ζ_a(T)|≤2a+T_-. The local chain equation has favorable −ζ'' diffusion defect, and ζ'_a f≥f 1_{T≤a}. Hence for each fixed a>0, exactly as in the signed-initial addendum,
B−||φ||∞ M_t^+/a ≤ 2a[meanΩ|Δφ|+(A_t meanΩ|u|²)^1/2(meanΩ|∇φ|²)^1/2]+o(1).
Here discarded source is bounded by φ fT_+/a; the extra diffusion/transport contributions of T_- tend to zero by time Cauchy-Schwarz, and endpoint time terms by the uniform L² bound. Take a subsequence attaining gradient-energy liminf E, use budget, and optimize a=2||φ||∞E/B (E=0 excluded by a↓0). This gives
E≥B²/{8||φ||∞[meanΩ|Δφ|+Pe(meanΩ|∇φ|²)^1/2]}.
Thus the sharp lower order already holds with either admissible mixed condition, independent of the upper construction.

## 2. Circular annulus: only the cold wall requires branching

First let Ω_a={a<r<1}, 0<a<1 fixed, with outer wall cold and inner wall either cold or insulated. Denote the source g(r,θ). Introduce radial source flux
F(r,θ)=r^-1 ∫_a^r s g(s,θ) ds.
Then div(F e_r)=g, F(a,θ)=0, F=O(r−a), and F_r,F_θ uniformly bounded. On a fixed outer collar of positive width less than (1−a)/2, take the original dyadic construction with frequencies k_j=K2^j, ℓ_j=k_j^-1, transition widths δ_j comparable to 2^(-3j/2) times collar width, and outer last shell δ_J comparable to K^-3 from stopping ℓ_J∼δ_J. Consecutive cutoffs obey χ_j²+χ_{j+1}²=1, derivatives O(δ_j^-1), with at most two adjacent active modes and flat termination. In the distant bulk only χ_0=1. Multiply χ_0 there by a flat cutoff transitioning from zero to one on the *inner* collar of width K^-1. For K large these collars are disjoint. Set L=Σχ_j². Then L=1 except the two wall collars where the inner wall deficit is weighted by F=O(K^-1), and outer wall deficit supported on δ_J. The exact estimates from the base proof remain
Σδ_j/ℓ_j=O(K), Σℓ_j²/δ_j=O(K^-2), ℓ_j≲δ_j,
with fixed geometry constants.

Use the same real fields
ψ=2√2 r^(1/2) F Σχ_j√ℓ_j cos(k_jθ),
η=r^(1/2)/√2 Σχ_j√ℓ_j sin(k_jθ),
u=∇^⊥ψ, with convention u_r=−r^-1∂_θψ and u_θ=∂_rψ.
All are smooth on closure since a>0. Flat vanishing of χ at both boundaries yields u=0 on both walls and η=0 there; the latter is allowed even where the mixed space has free trace. The dyadic bulk/outer estimates from the audited disk proof apply verbatim, since r∈[a,1] is bounded away from zero and F,F_r,F_θ bounded. The inner simple collar costs O(1) in the combined squared velocity and test-gradient norm: ℓ_0=K^-1, collar width K^-1, angular derivative bound O(ℓ_0^-1/2), radial cutoff derivative O(ℓ_0^1/2 K), squared integral O(1) over width K^-1. F and derivatives are bounded, and F=O(K^-1) there only improves the velocity bound. Thus
||u||₂²+||∇η||₂²≤C K.
All norms in this section are unnormalized annulus norms; fixed area factors do not affect orders.

## 3. Residual in the mixed dual norm

As in the existing variable-source proof, define
Q=2Σ_{i,h}χ_iχ_h√(ℓ_h/ℓ_i) sin(k_iθ)sin(k_hθ)−L,
and P=∂_θ^-1 Q its periodic zero-mean primitive. Off-diagonal products average zero and diagonal sin² averages 1/2, so Q has zero mean. On any dyadic transition P=O(ℓ_j), P_r=O(ℓ_j/δ_j); in the bulk P=O(K^-1), P_r=0; in the simple inner transition P=O(K^-1), P_r=O(1). These follow directly from the at-most-two dyadic Fourier modes, all nonzero difference/sum frequencies of order ≥k_j.

Write B_flux=uη−F e_r and set the correction potential Φ=−rFP. Direct differentiation yields
(B_flux)_r=F(L−1)+FQ−2F_θ Σ_{i,h}χ_iχ_h√(ℓ_iℓ_h) cos(k_iθ)sin(k_hθ),
(∇^⊥Φ)_r=FQ+F_θP.
Thus W=B_flux−∇^⊥Φ has radial component F(L−1)+O(|F_θ|ℓ_j), and tangential component bounded by Cℓ_j(|F|+r|F_r|+r|F|/δ_j) on each dyadic transition. These are exactly the known outer estimates: squared flux norm O(K^-2) after summation, with outer main deficit O(δ_J). In the ordinary bulk tangential bound O(K^-1), radial error O(K^-1), hence squared norm O(K^-2).

On inner collar F=O(K^-1), P=O(K^-1), P_r=O(1). The same differentiated formula gives radial deficit O(K^-1), radial derivative errors O(K^-1) and tangential terms O(K^-1) since ℓ_0/δ_inner=1 multiplied by F. Thus its squared contribution O(K^-3). In particular
||W||₂²≤C K^-2.
Most importantly, div W=u·∇η−g, and W·n=0 on the insulated wall: F=0 there, uη=0 and Φ=0 (indeed all χ flat vanish and Q,P flat vanish). The radial normal derivative convention gives (∇^⊥Φ)·n=0 there. On the cold wall the test trace vanishes. Integration by parts against every v∈V therefore gives
|⟨u·∇η−g,v⟩|=|−∫ W·∇v|≤C K^-1 ||∇v||₂.
This ensures the residual estimate in the actual *mixed* V* norm, not merely the zero-trace dual norm. Both walls cold is included with the same construction.

If only the inner wall is cold, instead set F=r^-1∫_1^r s g(s,θ) ds; F(1,θ)=0 on the insulated outer wall, F=O(1−r) there. Reflect the radial placement of the dyadic transitions, branching toward the inner cold wall, and put the single simple cutoff of width K^-1 at r=1. All absolute derivative/norm estimates are identical since a≤r≤1; possible sign of F is irrelevant to Fourier cancellation and flux identity. The same outward-flux zero condition holds at the free-trace wall.

## 4. Upper comparison and domain transfer

The constructed u is nonzero when g≥0 is nontrivial: F is nonzero on an open set where at least one active mode is present for sufficiently large K (for a fixed nonzero smooth source, such an open set lies away from walls). The trigonometric factor is not identically zero on any angular interval, since at least one nonzero cutoff coefficient and distinct frequencies; ψ is thus nonzero and has zero boundary trace, so its gradient is not identically zero. Rescale U=αu to exact mean-square speed Pe²; use comparison h=η/α, in mixed test space V. The bounded smooth skew advection form gives unique steady weak solution T_* by coercivity. Subtraction of its equation from the residual equation in V tested by T_*−h gives
||∇T_*||₂ ≤ C(||u·∇η−g||_{V*}+||∇η||₂/α)
≤ C(K^-1+K/Pe).
Here 1/α=||u||₂/(Pe√|Ω_a|), and both factors ||u||₂ and ||∇η||₂ are O(√K). This is the same direct variational comparison used in the audited paper. Choose integer K comparable to √Pe for large Pe, giving squared energy O(Pe^-1). A fixed nonzero smooth no-slip solenoidal field scaled to the required Pe covers bounded remaining Pe≥1 via the advective-skew energy bound. Steady velocity transient difference solves homogeneous equation with same mixed conditions; Poincaré and skew cancellation give exponential L² decay and finite integrated squared gradient, leaving long-time mean energy unchanged.

Finally any fixed smooth doubly connected domain with two Jordan boundaries is conformally equivalent to a circular annulus Ω_a (nondegenerate conformal modulus), with orientation-preserving conformal diffeomorphism X extending smoothly with nonzero derivative to each boundary by classical smooth-boundary conformal mapping regularity. Label the cold wall(s) by their images. Put J=det DX>0, g=J f∘X, with smooth nonnegative nontrivial g. Push disk-annulus velocity by Piola U(X(x))=DX(x)u(x)/J(x), and temperature as a scalar. As in the audited planar proof, the unnormalized kinetic and gradient norms are exactly invariant because DX^TDX=J I, and divergence and no-slip are preserved. The steady weak equation with tests of zero trace on cold wall(s) transforms exactly; the free-trace wall natural Neumann condition is preserved by the weak formulation, rather than requiring pointwise flux matching. Normalize the annulus rms speed by √(|Ω|/|Ω_a|)Pe to obtain the physical rms budget, and rescale area-normalized objective accordingly. Alternatively a fixed smooth annulus diffeomorphism suffices by comparability of kinetic norms and transformed positive-definite diffusion form; no conformal time-evolution claim made. The lower bound is directly physical as §1.

## 5. Source and priority

Tobasco arXiv2110.13291v2 passive energy-constrained internally heated disk, existing sharp proof and arbitrary simply connected source companion on public main (standalone audited paper). The annular variant extends that exact method and is not an additional conjecture from the original disk source. Credit the source branching architecture and the prior Marcotte–Doering–Thiffeault–Young arXiv1710.00646 asymptotic inverse-Pe prediction, Iyer–Van arXiv2101.10287 sup-norm lower and the previous proof's source credits. In particular direct Blöss Braga–Fantuzzi arXiv2608.14334v2, Theorems5.1–5.2 and §4.2, analyzes uniform-source two-cold-wall annuli and disks, steady analytical lower order log²(Pe)/Pe² (efficiency upper reciprocal). This companion's Pe^-1 lower and matching constructive upper concern mean dissipation with the precise fixed geometry passive budget, additionally mixed one-insulated-wall condition. No first-discovery claim against unexamined literature. The Dreamer conventional prior search found no exact mixed result; specialty direct aiXiv search unavailable in this lane earlier (403; no bypass). Parent main paper excludes holes explicitly, so this is a distinct geometry extension in the same program. No numerical hardware or CFD result claimed.
