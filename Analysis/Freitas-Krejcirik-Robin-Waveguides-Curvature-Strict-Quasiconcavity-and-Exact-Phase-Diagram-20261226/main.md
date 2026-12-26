# Curved waveguides: sharp uniform disc bounds, strict quasiconcavity, and an exact Robin threshold

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `728fd941b0c12b091dfcc07bac9566412e3d49490de944ca4490c30e6a164900`. No external review or settled priority.

Internally audited mathematical proof, 26 December 2026. Pedro Freitas and David Krejčiřík, *Waveguides with combined Dirichlet and Robin boundary conditions*, Mathematical Physics, Analysis and Geometry 9 (2006), 335–352, DOI 10.1007/s11040-007-9015-6, arXiv:math-ph/0701075v1 (2007). Their §7 (PDF p17) conjectures that the uniform disc lower bound ν(α), established under sign restrictions in the paper, holds without those restrictions; asks if curvature dependence has no local minima; and reports an empirical critical positive Robin value about 0.78 when a=1 below which the function is increasing throughout the positive-curvature interval. We prove all three assertions in the stated setting and give the exact threshold. We further obtain the general two-Robin transverse and strip lower bound suggested at the start of the same section. The source's coordinate reduction, endpoint convergence in the Dirichlet–Robin case and earlier restricted monotonicity are prior and essential credits. Conventional exact source/title/conjecture searches (including indexed aiXiv terms) found no matching proof, and exact internal repo search found no same-source result. Specialist priority provisional; no accepted erratum, hardware or independent expert claim.

## 1. Notation and main theorem

Retain source strip geometry: half-width a>0, embedded normal coordinates (s,t), t∈(−a,a), curvature κ(s) with a||κ||∞<1, metric density 1−κ(s)t. Boundary t=−a is Dirichlet, t=a is Robin, outward derivative plus α(s) times value zero. Keep the source's regularity/admissibility and end conditions (natural Neumann or other nonnegative additional forms, including Dirichlet). Let α_min=inf_s α(s)>−∞. For constant κ∈(−1/a,1/a) and α∈R, define λ(κ,α) as the source's lowest Dirichlet–Robin annulus transverse eigenvalue (straight strip when κ=0). Let ν(α) denote the lowest Robin eigenvalue on the disc of radius 2a, and ν(∞) its Dirichlet value. Put j=j_{0,1}, first positive zero of J_0, and J_1 its order-one Bessel function.

Theorem A.
(i) For every fixed finite α, κ↦λ(κ,α) is strictly quasiconcave: for distinct κ_1,κ_2 and 0<θ<1,

 λ((1−θ)κ_1+θκ_2,α)>min(λ(κ_1,α),λ(κ_2,α)).

Hence no local minimum, and the infimum on any closed curvature interval lies at an endpoint. In particular the uniform lower bound for the full strip is

 inf σ(−Δ_{κ,α}) ≥ min{λ(κ_min,α_min),λ(κ_max,α_min)} ≥ ν(α_min),

 where κ_min=inf_s κ(s), κ_max=sup_s κ(s), with endpoint limits used if needed. The universal last constant is sharp as a curvature-uniform bound in the annulus family, and attained as a limit at κ→−1/a.

(ii) Set

 α_* = j² J_1(j)²/(2a).

 If α≤α_*, λ is strictly increasing on the entire open curvature interval. If α>α_*, λ is strictly increasing up to a unique interior maximum and strictly decreasing thereafter. Thus α_* (approximately 0.779/a) is the exact numerical threshold conjectured in source §7. This is a shape classification in the transverse curvature parameter, not a new upper curvature bound for variable geometries.

(iii) Define α_D=−j cot(j)/(2a)>0. For κ(s)≥0 and α(s)≥α_0 with α_0≤α_D, the full strip satisfies inf σ≥λ(0,α_0). In the asymptotically straight and constant-Robin-at-infinity setting of the source where σ_ess=[λ(0,α_0),∞), the spectrum is exactly that interval (no discrete spectrum below it). For α_0>α_D the transverse function is below λ(0,α_0) near κ=1/a, but we do not infer existence of a bound state in an embedded infinite strip from that local fact alone.

Theorem B. With finite Robin parameters α_- and α_+ on both t=−a and t=a, the transverse ground eigenvalue λ_RR(κ;α_-,α_+) is strictly quasiconcave in κ unless both parameters equal zero, in which case it is identically zero. Its two endpoint limits are ν(α_+) as κ→−1/a and ν(α_-) as κ→1/a. Consequently the all-curvature uniform transverse lower bound is min{ν(α_-),ν(α_+)}=ν(min{α_-,α_+}), sharp in the annulus limit. Variable boundary parameters bounded below give the corresponding all-curvature strip bound by their individual infima. This solves the lower-bound aspect of the suggested Robin–Robin extension, not the entire two-parameter monotonicity phase diagram.

## 2. The affine-form observation

Source Eq.(15) gives precisely

 Q_κ[f]=∫_{−a}^a(1−κt)|f'(t)|² dt+α(1−κa)|f(a)|²,
 N_κ[f]=∫_{−a}^a(1−κt)|f(t)|² dt,

 λ(κ,α)=inf_{f≠0, f∈H¹, f(−a)=0} Q_κ[f]/N_κ[f].

Although the Hilbert-space norm depends on κ, the form domain stays fixed, and both numerator and denominator are affine in κ for each fixed f. This is the key simplification; it avoids estimating a derivative of the transformed Schrödinger potential. For κ=(1−θ)κ_1+θκ_2 the Rayleigh quotient of any f is a weighted average of its endpoint Rayleigh quotients with strictly positive normalized weights (1−θ)N_κ1[f] and θ N_κ2[f]. It is at least min(λ(κ_1,α),λ(κ_2,α)). Taking the infimum proves quasiconcavity.

For strictness, choose a ground eigenfunction f of the interior parameter κ (exists by compactness of the regular interval problem). If the two endpoint ground eigenvalues are unequal, the positively weighted average is strictly above their minimum. If they equal Λ and the interior value equals Λ, both Rayleigh quotients of f must equal Λ. Thus f is simultaneously a ground eigenfunction for κ_1 and κ_2 with common eigenvalue. The source Eq.(16) gives

 −f''+[κ_i/(1−κ_i t)] f'=Λ f.

Subtracting yields [(κ_1−κ_2)/((1−κ_1t)(1−κ_2t))]f'=0. Hence f constant, and f(−a)=0 forces zero, contradiction. Strict quasiconcavity follows.

For finite κ, continuity and simple ground state are established in source Theorem2 and §5; one may also obtain them by regular Sturm–Liouville variation. Consequently on a compact subinterval the minimum is one of the endpoints. Passing to the boundary using the two endpoint limits established in source Theorem 2(v),

 lim_{κ→−1/a} λ(κ,α)=ν(α),   lim_{κ→1/a} λ(κ,α)=ν(∞),

 proves λ(κ,α)≥ν(α). Here ν(α)<ν(∞) for finite α: the Dirichlet ground state is admissible for the Robin form, and equality would make it a Robin ground state with both value and radial derivative zero on the boundary, violating ODE uniqueness. Monotonicity in α is source Thm2(i), or follows directly from the form.

The full strip form in these coordinates is

 ∫∫[(1−κ(s)t)^(−1)|∂_s f|²+(1−κ(s)t)|∂_t f|²] dt ds
 +∫ α(s)(1−κ(s)a)|f(s,a)|² ds.

Its norm is ∫∫(1−κ(s)t)|f|². Discard the nonnegative longitudinal term and replace α(s) by its lower bound. The above fiberwise Rayleigh bound and Fubini give (i), including the sharper curvature-range minimum. This uses the same source Eq.(14) reduction, now without sign restrictions. Sharpness of the universal constant follows from the source annulus family with constant curvature approaching −1/a; no sharpness asserted within a smaller class of embedded infinite strips.

A useful calculus consequence: if a differentiable λ(κ,α) has derivative zero at κ0, it is a strict global maximum. Indeed differentiating the Rayleigh quotient of its fixed normalized ground state at κ0 gives λ'(κ0) by the variational derivative formula (simple eigenvalue, fixed form domain). Since the quotient is a fractional linear function of κ and has zero derivative once, it is constant for all κ. Thus λ elsewhere is ≤λ(κ0), and equality would force common ground state for two κ and same eigenvalue, already excluded. This also rules out stationary plateaus. The subsequent classification can use only strict quasiconcavity and continuity, so no reliance on this differentiability observation.

## 3. Exact positive Robin threshold from the small-inner-hole expansion

Fix α∈R finite and take κ>0 approaching 1/a. The annulus's inner radius ε=1/κ−a decreases to zero and outer radius R=2a+ε. Under change r=1/κ−t, the outer boundary is Dirichlet and the inner Robin condition is u'(ε)=αu(ε) (outward normal on inner boundary points toward decreasing r). By the source endpoint theorem, λ→ν(∞)=j²/(4a²)>0, so write λ=k² with k→k0=j/(2a)>0. The radial eigenfunction on the annulus is A J_0(kr)+B Y_0(kr). For small ε, its coefficient A cannot vanish because the inner condition for pure Y_0 would require kY_0'(kε)−αY_0(kε)=0, whereas this difference is 2/(π ε)+O(|log ε|), nonzero. Normalize A=1. The inner condition gives

 b:=B/A=[αJ_0(kε)−kJ_0'(kε)]/[kY_0'(kε)−αY_0(kε)].

Use standard Bessel small-argument expansions, uniformly for k in a fixed compact subset of (0,∞):

 J_0(kε)=1+O(ε²),  kJ_0'(kε)=−k²ε/2+O(ε³),
 Y_0(kε)=(2/π)log ε+O(1),
 kY_0'(kε)=2/(π ε)+O(ε|log ε|).

Consequently the denominator is (2/(π ε))[1−α ε log ε+O(ε)], whose reciprocal is (π ε/2)[1+α ε log ε+O(ε)] (the square ε² log² ε is O(ε)). The numerator is α+O(ε). Therefore

 b=(πα/2)ε+(πα²/2)ε²log ε+O(ε²).                         (1)

This remains valid for α=0, in which case the displayed leading terms vanish and the O(ε²) suffices.

Set z=kR→j. The outer condition is J_0(z)+bY_0(z)=0. Since J_0 has simple zero j, by ordinary Taylor expansion near j, z−j=O(b) and

 z−j= bY_0(j)/J_1(j)+O(b²).

The Bessel Wronskian J_0Y_0'−J_0'Y_0=2/(πz) gives J_1(j)Y_0(j)=2/(πj), so combining with (1),

 kR=j+[α/(jJ_1(j)²)]ε+[α²/(jJ_1(j)²)]ε²log ε+O(ε²).

Divide by R=2a+ε and square to obtain the explicit asymptotic

 λ(κ,α)−ν(∞)
 = [α/(2a²J_1(j)²)−j²/(4a³)]ε
   + [α²/(2a²J_1(j)²)]ε²log ε + O(ε²).                  (2)

All quantities other than ε are fixed; constants in the O terms may depend on a,α. The logarithmic term is necessary precisely when the first coefficient vanishes. It has strictly negative sign for α=α_*>0 and sufficiently small ε. Thus for α≤α_* the function is below its right endpoint limit sufficiently near that endpoint, including the exact threshold. For α>α_* it is above the endpoint sufficiently near it.

For clarity, the implications from strict quasiconcavity are elementary. If a continuous strictly quasiconcave function has any s<t with f(s)≥f(t), then by the strict inequality for triples it satisfies f(v)<f(t) for each v>t, and by repeating the triple argument is strictly decreasing after t. Thus all those later values exceed or equal its right limit. This contradicts values strictly below the limit arbitrarily close to the endpoint. Hence α≤α_* implies strictly increasing everywhere. If α>α_*, its right-near values exceed the right limit, and its left limit is ν(α)<ν(∞). Extending continuously to the compact closed interval therefore yields an interior maximum. There can be only one by strict quasiconcavity. The same triple property gives strict increase to that maximizer and strict decrease after it. This proves (ii), including the equality case, rather than just a numerical derivative prediction. The source's empirical 0.78 (a=1) agrees with standard j≈2.4048, J_1(j)≈0.5191, giving α_*≈0.779.

## 4. Exact transverse stability range for nonnegative curvature

For κ≥0, the interval endpoint lower bound gives λ(κ,α_0)≥min(λ(0,α_0),ν(∞)). The equality condition λ(0,α_D)=ν(∞) follows by the straight-interval Dirichlet–Robin eigenfunction sin(k(t+a)), k=j/(2a), whose Robin condition is k cot(2ak)=−α_D. Since j∈(π/2,π), the sine is positive on (−a,a], so this is the lowest eigenfunction; α_D>0. By source strict monotonicity of λ(0,α) in α, λ(0,α_0)≤ν(∞) iff α_0≤α_D. This proves the lower bound in (iii) by fiber integration whenever κ(s)≥0, α(s)≥α_0. In the source's compactly supported geometric and boundary deformation regime, its Eq.(7) identifies the essential spectrum; hence no spectrum below threshold and equality of the whole spectrum with that interval. At α_0=α_D strict quasiconcavity still gives positivity of transverse excess for every interior positive curvature. If α_0>α_D the right endpoint limit is smaller than λ(0,α_0), so local transverse eigenvalues below straight threshold do occur. Existence of discrete spectrum in an actual infinite embedded positively curved strip is a separate global geometric question not proved here. In particular we do not concatenate arbitrarily long constant high-curvature arcs without checking embedding.

## 5. Robin–Robin extension

For finite boundary parameters α_−,α_+, take f∈H¹(−a,a) and replace the numerator of §2 by

 Q_κ^RR[f]=∫(1−κt)|f'|²+α_−(1+κa)|f(−a)|²+α_+(1−κa)|f(a)|².

The denominator unchanged. The same affine fractional-Rayleigh argument proves quasiconcavity. Equality for a strictly interior point forces a common constant eigenfunction for two distinct curvatures by subtracting the same differential equations. A nonzero constant satisfies both Robin conditions iff α_−=α_+=0. In this exceptional Neumann–Neumann case the lowest eigenvalue is exactly zero for every κ. Otherwise the quasiconcavity is strict.

We verify both degenerate endpoint limits for finite Robin–Robin parameters directly, since source Theorem 2(v) applies only to its mixed Dirichlet–Robin problem. As κ→1/a, use radial r=1/κ−t, so inner r=ε→0 with coupling α_+, outer r=R=2a+ε with coupling α_−. At the negative endpoint use r=1/|κ|+t to interchange α_−, α_+. Thus it suffices to show the ground energy on a concentric annulus tending to a disc, with any fixed finite inner parameter β and outer parameter γ, converges to the Robin disc ground energy ν(γ).

By rotational symmetry the ground eigenfunction is radial (the simple positive principal eigenfunction is invariant under rotations; alternatively angular averaging in the variational decomposition minimizes the radial mode). Omitting the common factor 2π, the annulus quotient has numerator

 E[u]=∫_ε^R r|u'|² dr+β ε|u(ε)|²+γ R|u(R)|²,

 and denominator N[u]=∫_ε^R r|u|² dr. Its upper limit is at most ν(γ): restrict the radial smooth disc ground-state test function rescaled from R=2a to R=2a+ε, whose norm and bulk energy converge to the corresponding disc integrals, and inner boundary contribution is O(ε). The outer boundary term converges as well.

For the lower limit, first control the boundary terms uniformly. Let G[u]=∫_ε^R r|u'|². With R in a fixed neighborhood of 2a and ε sufficiently small, standard one-dimensional trace on a fixed-length outer subinterval where r is bounded away from zero gives, for each η>0, R|u(R)|²≤η G[u]+C_η N[u]. For the inner trace choose r_*∈[a,3a/2] with |u(r_*)|²≤C N[u] by averaging (this interval lies inside the annulus for small ε). Weighted Cauchy–Schwarz gives

 |u(ε)|²≤2|u(r_*)|²+2 log(r_*/ε) G[u],

 and therefore ε|u(ε)|²≤C ε N[u]+2ε log(C/ε)G[u]. The right-hand energy coefficient tends to zero. With β,γ fixed, absorb negative Robin terms to obtain E[u]≥(1/2)G[u]−C N[u] for small ε (choose η sufficiently small, then ε small). A normalized positive ground state u_ε has N=1 and E bounded above by the previous trial construction. Thus G[u_ε] uniformly bounded, and ε|u_ε(ε)|²→0.

Extend u_ε constantly inside the small hole. For each ε the extension belongs to radial H¹ of the full disc: its value matches at r=ε, the radial derivative is zero inside, and both squared integrals are finite. Its bulk energy remains G, its mass becomes 1+(ε²/2)|u_ε(ε)|²=1+o(1), its outer Robin term is unchanged, and the inner Robin contribution just removed is o(1). Therefore the full-disc radius R Robin variational principle gives E[u_ε]+o(1)≥ν_R(γ)(1+o(1)). The disc Robin energy is continuous in R near 2a by scaling the quotient to a fixed radius (parameter γR varying continuously, or standard form comparison). This establishes liminf≥ν(γ), completing the endpoint proof. The argument works for negative inner coupling as well: the small weighted trace absorption is the critical point.

The endpoint minima and monotonicity of disc ground energy in its Robin parameter now give Theorem B. For variable boundary profiles use their lower bounds and fiberwise Fubini as before, retaining the source metric and nonnegative end conditions. Constant-curvature annuli with small holes show sharpness among the unrestricted curvature annulus class. We do not classify all stationary points as a function of the two Robin parameters or deduce arbitrary-curvature infinite-strip bound states.

## 6. Prior and scope

Source §7 expressly posed universal ν(α), absence of local minima and numerical positive threshold. Here the affine generalized Rayleigh quotient proves the first two immediately and makes the third a small-hole sign problem; expansion (2) resolves that sign exactly, including the logarithmic critical term. Standard Bessel expansions and elementary Sturm–Liouville facts are prior, not independent novelties. The source's Theorem 2(v) provides the mixed endpoint limits, §4 Eqs.(14)–(16) provide the exact transverse form and geometric reduction, and its sign-restricted lower bounds and monotonicities are credited. We strengthen its §2.3 stable spectrum regime for positive curvature when the essential-spectrum hypothesis is available. We separately prove Robin–Robin endpoint convergence and uniform lower bound; no assertion on the entire optional Robin–Robin problem. Sharpness is for annulus limit, not necessarily geometrically unconstrained infinite strips. No first-priority or external review claim.