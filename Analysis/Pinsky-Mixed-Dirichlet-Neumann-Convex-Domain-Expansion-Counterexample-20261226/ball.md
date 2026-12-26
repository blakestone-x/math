# Pinsky mixed-boundary domain-monotonicity counterexample: actual spherical absorber in every dimension

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `aef33872266e3c8c3f86f6d718a30058d0784cc250e3543c10801562a4dcad67`. 


Author-side companion, 26 December 2026, to the 16,649-byte all-dimensions strictly convex obstacle candidate. Same Pinsky 2005 named Open Problem, no separate solve count. This strengthens the prior spherical-obstacle special case from d=2,3 to every d≥2 by a local collar barrier rather than the dimension-limited integrated gap-energy argument. All source/prior cautions of the main proof apply.

Theorem. Fix any d≥2, B=B_1(0), and A_δ=B_{1/2−δ}(e_1/2) for δ∈(0,1/8). For all sufficiently small δ>0, there exists an arbitrarily small smooth strictly positive-curvature convex outward enlargement Ω_t of B such that λ(Ω_t,A_δ)>λ(B,A_δ), with A_δ a fixed actual ball. Here λ is the principal eigenvalue of −Δ/2 with Dirichlet on inner sphere and Neumann on outer boundary.

From Sections 2–3 of main manuscript, u_δ positive eigenfunction normalized in L², λ_δ≤Λ uniformly using fixed left test ball, and ||u_δ||_{L²(S)}≥c_0>0 uniformly small δ. If the continuous outer shape derivative density g_δ=|∇_τu_δ|²−2λ_δu_δ² were nonpositive everywhere, then |∇_τ log u_δ|≤√(2Λ), implying min_S u_δ≥c_1>0 independent of δ. We now show

    u_δ(e_1) ≤ C_d δ                                             (1)

with no assumption on g_δ. This contradiction supplies positive shape derivative somewhere for all small δ and main §2 gives the claimed enlargement.

## 1. Uniform supremum by a fixed-domain Moser estimate

Extend u_δ by zero inside A_δ to H¹(B), same notation. For nonnegative smooth test f on bar B, integration by parts on B\bar A_δ gives
    ∫_B ∇u_δ·∇f ≤ 2λ_δ ∫_B u_δ f.
The inner boundary outward derivative of the positive Dirichlet eigenfunction (normal pointing into the obstacle) is nonpositive by Hopf, outer normal derivative zero. By density or direct piecewise integration the inequality holds for nonnegative H¹ tests when integrals are defined. For each fixed δ the function is bounded by separated smooth boundary regularity, so f=u_δ^{p−1} is admissible for p≥2 (its inner trace vanishes, so one could also use equality in the original form). This yields
    ∫_B |∇(u_δ^{p/2})|² ≤ [p²/(4(p−1))] 2Λ ∫_B u_δ^p
                           ≤ C_Λ p ∫_B u_δ^p.
On fixed B, Sobolev embedding gives ||v||_{2χ}²≤C_d(||∇v||²+||v||²) with χ=d/(d−2)>1 if d≥3 and χ=2 if d=2. Therefore
    ||u_δ||_{pχ} ≤ [C_d(1+C_Λ p)]^{1/p} ||u_δ||_p.
Iterate p_k=2χ^k. Product finite since Σ(1+log p_k)/p_k<∞; initial L² norm1. Passing to p→∞ on finite measure B yields ||u_δ||∞≤M_d, uniform δ. Classical smooth fixed ball Sobolev prior credited. This elementary step avoids uniform boundary regularity assumptions in the shrinking gap.

## 2. Explicit collar supersolution

Use polar coordinates x=rω, θ=arccos(ω·e_1). For θ≤θ_0 fixed small and δ≤1/8, the outward radial intersection with inner ball is
    r_+(θ)= (1/2) cosθ + √((1/2−δ)²−(1/4)sin²θ),
and the outer gap satisfies 1−r_+(θ)≤δ+Cθ², r_+≥1/2, as in main §5. Take angular radius R=√δ<θ_0, h=(1+C)δ. The local domain
    U_δ={ θ<R, r_+(θ)<r<1 }
then has radial thickness ≤h, with h→0. It is a bounded Lipschitz domain with smooth inner/outer/side pieces and corners; for each fixed δ the radial lower endpoint is smooth even at the angular pole as a function of ω. Use the test function
    w(r,θ)=M_d [ θ²/R² + K h²/R² φ(r) ],
    φ(r)=1−(1−r)²/h²,
where K>0 constant depending on d and Λ, to be chosen. φ∈[0,1] throughout U_δ. θ² smooth at pole (squared spherical geodesic distance in a normal-coordinate neighborhood). On the inner boundary w≥0=u_δ; on the lateral side θ=R, w≥M_d≥u_δ; and at the outer sphere ∂_r w=0=∂_r u_δ.

Compute the Laplacian with Δ=∂_{rr}+(d−1)r^{-1}∂_r+r^{-2}Δ_S. Spherical formula
    Δ_S θ² = 2+2(d−2)θ cotθ ≤ 2(d−1)
for θ∈[0,R]⊂[0,π/2); the limit at θ=0 agrees. This includes d=2. Since r≥1/2, the angular term contributes ≤8(d−1)/R² to Δ(w/M_d). Radial φ term satisfies
    Δ φ=−2/h²+2(d−1)(1−r)/(r h²) ≤ −1/h²
once 4(d−1)h≤1. Consequently
    −Δ(w/M_d) ≥ [K−8(d−1)]/R².
Choose K=8(d−1)+2. Then this is ≥2/R², while
    2λ_δ w/M_d ≤ 2Λ [1+K h²/R²] ≤4Λ
for all sufficiently small δ (since h²/R²=(1+C)²δ). Narrow R²=δ gives
    −Δw−2λ_δ w ≥0
throughout U_δ for all sufficiently small δ.

## 3. Comparison with the positive zeroth-order term

The usual bare maximum principle cannot simply be assumed for −Δ−2λ_δ. Here radial thinness supplies it. Let z=(u_δ−w)_+∈H¹(U_δ). It vanishes on the inner and lateral boundaries by the comparisons above. Outer Neumann condition gives no boundary term, so testing the differential inequality for u_δ−w with z yields
    ∫_{U_δ}|∇z|² ≤ 2λ_δ∫_{U_δ} z². 
This follows by integration by parts on the piecewise smooth collar or its equivalent weak form; corner sets have boundary surface measure zero and the piecewise smooth functions have finite energies for each fixed δ. For each radial line z(r_+)=0, hence
    |z(r)|² ≤ h∫_{r_+}^1 |∂_r z|² ds.
Integrating in r with weight r^{d−1}≤1 and using s≥1/2 gives
    ∫_{r_+}^1 z² r^{d−1}dr
       ≤ 2^{d−1}h²∫_{r_+}^1 |∂_r z|² s^{d−1}ds.
Integrate over ω with θ<R to obtain ∫ z²≤2^{d−1}h²∫|∇z|². Since 2Λ 2^{d−1} h²<1 for small δ, the energy and mass vanish, so z=0 a.e. and by continuity u_δ≤w on the outer pole as well.

At r=1, θ=0, w=M_d K h²/R²=M_d K(1+C)²δ. This is (1), proving all-dimensional spherical-obstacle counterexample via the main shape derivative and trace comparison. No limiting shape derivative at contact used. The actual δ is strictly positive and inner/outer boundaries disjoint. All constants may depend on fixed d; the theorem is existence in each dimension, not uniform gap scales across d.

This companion subsumes the main paper's d=2,3 spherical result, and even the cap-contact obstacle construction if only one example per d is desired. The earlier two gap-energy proofs remain useful simpler alternatives. No new theorem count or physical validation claim; independent review of collar supersolution and Moser bound required.
