# All-density ball optimality and a rigorous long-time variational principle for diffusive-gas survival

**Internally reviewed mathematical candidate, 25 December 2026.** The theorem concerns the expressly defined deterministic continuum macroscopic-fluctuation-theory (MFT) variational functional. It does not assert a microscopic exclusion-process large deviation principle, nor an experimental survival probability. Two independent internal cold mathematical reviews passed the exact original manuscript (28,714 UTF-8 bytes; SHA256 `498bb8416df683024c08e745812da8a9e5e0a015d070a694d560d427492bc8dd`). Their exact receipt hashes are `291dd9021f37fbcc53b1a41214352ff7befc9723789d4b8454591a3b07bf1516` and `fcd320e0281413d466e3eb8cb64d2202ef26afd144bf20f285ed5e06ee5c68e1`. This status revision makes no mathematical changes. Priority is provisional, with no external peer acceptance or formal verification claimed.

## Abstract

Agranov, Meerson and Vilenkin (2016) conjectured that the ball maximizes the long-time survival probability of the simple symmetric exclusion process (SSEP) in a fully absorbing domain at every density, and asked what shapes optimize other diffusive gases. We prove the full all-density shape inequality for their stationary MFT rate functional by the Pólya–Szegő rearrangement principle, which in fact applies to every scalar diffusivity/mobility pair for which their density transformation is defined. For SSEP we go further: in the full density-current time-dependent MFT functional on any bounded connected C² domain, starting from the prescribed uniform density, the minimum action is T times the stationary minimum up to an error bounded independently of T. We prove the lower bound without assuming stationarity or finite separate current/diffusion energies, using truncated entropy balance, and construct a finite-action boundary-layer transition to the stationary minimizer. The constrained stationary minimizer is unique, and bounded total excess action controls the time spent away from it. The fixed-volume optimizer is uniquely a ball up to translation and null sets. The scope is macroscopic variational analysis; the identification of this continuum functional with a microscopic survival asymptotic remains a separate question.

## 1. Primary source and precise setup

T. Agranov, B. Meerson and A. Vilenkin, *Survival of interacting diffusing particles inside a domain with absorbing boundary*, Phys. Rev. E 93 (2016), 012136, DOI 10.1103/PhysRevE.93.012136, arXiv:1507.04460v2 [1]. The exact open clause is §VII, Conclusions and Discussion: given volume and particle mass, they conjecture the sphere to be optimal for SSEP at every density and ask about optimal shapes for other diffusive gases. They explicitly know the dilute Rayleigh–Faber–Krahn limit and the near-close-packing isoperimetric limit, neither claimed as new here.

The relevant equations in [1] are §II Eq.(8) with D(q)=D_0>0 and σ(q)=2D_0 q(1−q) for SSEP, Eq.(15) zero boundary density, Eq.(17) uniform initial density ρ∈(0,1), and the statement after Eq.(18) that the zero-absorption limit has zero flux through the boundary at all positive times. Eq.(19) gives the action in conjugate-momentum form at a saddle. Eqs.(63)–(70) in §IV transform the stationary minimization to Dirichlet energy; Eqs.(73)–(76) in §V specify the sine-Gordon transform and rate for SSEP. (The opening sentence of §V has a typographical choice D(q)=2D_0 q inconsistent with §II and Eqs.(73)–(76); we use the actual SSEP coefficients explicitly specified in §II, which give exactly the stated sine transformation.)

Let Ω⊂R^d be a bounded open set of volume V>0, and B a ball with |B|=V. Fix total mass M=ρV with 0<ρ<1. For the SSEP functional put

    D(q)=D_0>0,   σ(q)=2D_0 q(1−q).

In the usual density-current MFT variational formulation [2], define

    I_T[q,j]=½∫_0^T∫_Ω |j+D_0 ∇q|²/σ(q) dxdt.       (1)

At a smooth saddle j=−D(q)∇q+σ(q)∇p, this is exactly source Eq.(19). We optimize over all admissible currents, not only gradient-induced saddle currents.

For the rigorous dynamic statement take Ω bounded connected C², where in d=1 the domain is an interval. The admissible density-current class for MFT functional (1) is as follows:

* q∈L²((0,T);H¹_0(Ω)), 0≤q≤1 almost everywhere, j∈L²((0,T)×Ω;R^d);
* continuity and zero normal flux expressed together by the weak identity ⟨∂_t q,φ⟩=∫_Ω j·∇φ for every φ∈H¹(Ω), in time distributions;
* q(0)=ρ in L²(Ω). This is meaningful because the weak identity gives ∂_t q∈L²((0,T);H¹(Ω)^*) and hence a continuous L²-in-time representative by the usual Hilbert triple result. We require the Dirichlet boundary trace for almost every positive time, not at t=0, allowing the prescribed uniform initial value.
* The pure endpoint convention in (1) is 0/0=0 for zero numerator, positive/0=∞. This convention expresses the vanishing mobility. Taking φ=1 in continuity proves conservation ∫q=M for every time.

Write V_T(Ω,ρ)=inf I_T over this class. We will prove a finite-horizon bound and its exact long-time limit. For the stationary functional only H¹_0 and a mass constraint are needed; Ω may be any bounded open set.

## 2. General scalar-gas stationary shape theorem

Assume a scalar density range [0,q_max), with q_max possibly infinite, and positive diffusivity D(z) and mobility σ(z)>0 inside the density range. Assume the strictly increasing transformation

    Φ(q)=∫_0^q D(z)/√σ(z) dz, Φ(0)=0,

is finite for every admissible interior density and continuous. Denote its inverse by F (on its image, and with endpoint continuation if finite endpoints are permitted). The stationary zero-current rate of [1] Eqs.(63)–(70) is

    E_Ω(M)=inf { ½∫_Ω |∇u|² :
        u∈H¹_0(Ω), u≥0, u lies in the admissible image of Φ a.e.,
        ∫_Ω F(u)=M }.                                   (2)

Infima are extended-real; no minimizer existence for arbitrary gases is assumed. A stationary admissible density corresponds to q=F(u), and wherever the chain rule applies the energy is ½∫D(q)²|∇q|²/σ(q). The transformed form (2) itself is the definition used here and exactly matches [1].

**Theorem A.** For every such scalar gas, every bounded open Ω and any ball B of the same volume,

    E_B(M) ≤ E_Ω(M).                                    (3)

**Proof.** If there is no admissible finite-energy u on Ω the assertion is trivial. Otherwise extend such u by zero to R^d and take its nonnegative symmetric decreasing rearrangement u* on B. The classical Pólya–Szegő principle gives u*∈H¹_0(B) and

    ∫_B |∇u*|² ≤ ∫_Ω |∇u|².

The distribution of u (including its zero mass inside the equal-volume domains) is the same as the distribution of u*. Consequently u* lies in the same admissible image a.e., and ∫_B F(u*)=∫_Ω F(u)=M by equimeasurability. This applies to arbitrary nonnegative measurable F, and no convexity of F, minimizer uniqueness, perturbation in density, or PDE solution branch is required. Thus u* is an admissible competitor on B with no greater energy. Taking the infimum establishes (3). 

This supplies the optimal domain shape at the stationary MFT level for SSEP and every scalar gas satisfying the transformation hypothesis in [1]. The classical rearrangement inequality is prior; the point here is its direct application to the full nonlinear mass constraint posed in [1]. A constant anisotropic quadratic form is similarly handled by an affine coordinate change: if the energy is ½∫∇u^T A∇u for a fixed positive-definite symmetric A, use x=A^1/2 y, with the Jacobian in both mass and volume, and obtain an ellipsoid A^1/2 B' of the prescribed volume as optimizer. This optional statement concerns constant anisotropy only.

## 3. SSEP stationary minimization, uniqueness, and strict domain equality

For SSEP,

    U=2 arcsin√q,   q=sin²(U/2), 0≤U≤π,

and the stationary functional is

    E_Ω(ρ)= (D_0/4) min {∫_Ω |∇U|² :
            U∈H¹_0(Ω), 0≤U≤π, ∫_Ω sin²(U/2)=ρV}.       (4)

The normalizations are exactly [1] Eqs.(74),(76), with physical coordinates instead of the rescaled domain. If Ω is bounded open and nonempty, this class is nonempty: choose H¹_0 cutoffs 0≤χ≤1 which converge almost everywhere to 1, choose one with ∫sin²(πχ/2)>ρV, and vary the scalar amplitude from 0 to π. Minimizer existence is by the direct method: the constraint is closed under strong L² convergence since sin²(U/2) is globally Lipschitz, and the bounded range and weak H¹_0 limit are preserved; Rellich compactness on bounded open subsets follows by extending H¹_0 functions by zero to a bounding box. The energy is weakly lower semicontinuous.

For a bounded connected C² Ω, any minimizer is in fact the unique positive classical stationary profile below. To derive its equation without a hidden obstacle variation, extend the constraint to arbitrary real H¹_0 functions by the same formula. The folding map R(z)=arccos(cos z) takes values in [0,π], has R(0)=0, is 1-Lipschitz, and preserves sin²(z/2). Applying R to any admissible function cannot increase its gradient energy, so a constrained minimizer in (4) also minimizes the unrestricted-real problem. The mass functional is continuously differentiable on H¹_0 (bounded first and second derivatives of sin²(z/2)). Its derivative at a minimizer is nonzero: testing with U gives ½∫ U sin U>0 unless U only takes values 0 or π a.e.; in the latter case its weak gradient is zero a.e. on both level sets, hence U=0 by Poincaré, a contradiction. Therefore the Hilbert space Lagrange-multiplier theorem yields

    −ΔU=a sin U,  U|∂Ω=0,                             (5)

for a real a, and a>0 follows by testing (5) with U.

The bounded right side and standard Dirichlet elliptic regularity on a C² (hence C^{1,1}) domain give C¹ regularity on the closure and smoothness in the interior. The strong maximum principle gives U>0 inside Ω, because U≥0 is superharmonic and not identically zero. Writing W=π−U≥0 gives

    −ΔW + a (sin W/W) W=0,

with the continuous ratio at W=0 and positive boundary value π, hence W>0 inside by the maximum principle. Continuity on the compact closure consequently gives max U<π. Hopf's boundary point lemma for U and C² boundary, compactness, and C¹ regularity imply

    c dist(x,∂Ω) ≤ U(x) ≤ C dist(x,∂Ω)                 (6)

near the boundary, for some c,C>0. In the rest of Ω the profile has strictly positive minimum on every compact interior core. Consequently q_*(x)=sin²(U(x)/2) is bounded away from 1 globally and near the boundary satisfies c' dist²≤q_*≤C' dist². Its stationary gradient energy is the finite value (4).

**Uniqueness.** Suppose U,V are two such minimizers with parameters a,b>0 in (5). Exchange them if necessary so a≤b. Let G=(U²−V²)_+. Use G/U as test in the U equation and G/V in the V equation, both set to zero where G=0. These tests belong to H¹_0: (6) gives uniform ratios U/V and V/U near the boundary, their gradients are bounded, and the quotient formulas on the positive region therefore have bounded weak derivatives and zero trace. In the interior away from the boundary positivity gives the ordinary Sobolev chain rule. Subtracting the two tested equations gives the left-hand side

    ∫_{U>V} ( |(V/U)∇U−∇V|² + |∇U−(U/V)∇V|² ) ≥0,

while the right-hand side is

    ∫_{U>V} (a sin U/U−b sin V/V)(U²−V²).

The function sin z/z is strictly decreasing and positive on (0,π). Hence the right side is strictly negative if |{U>V}|>0, a contradiction. Thus U≤V a.e. Equal masses and strict monotonicity of sin²(z/2) on [0,π] force U=V. This is the usual Picone-type comparison adapted to the constrained minimizer. We claim no priority for the comparison principle itself.

On a ball the rearrangement of a minimizer is another minimizer by Theorem A applied to the ball itself; uniqueness implies that the minimizer is radial nonincreasing. It is strictly decreasing off the center: (5) gives

    r^{d−1} U'(r)=−a∫_0^r s^{d−1} sin U(s) ds<0    (0<r<R).

This identity also applies to the even interval profile when d=1.

**Strict fixed-volume optimizer.** Suppose Ω is bounded connected C² and E_Ω(ρ)=E_B(ρ). Take its minimizer U, extend it by zero and rearrange. Equality of the minima implies equality in Pólya–Szegő, and U* is a minimizer on B. The ball minimizer is positive throughout B and has no interior critical point off its center. The Brothers–Ziemer equality theorem [3] (also the direct restatement and alternative proof in Ferone–Volpicelli [4], Theorem 1.1, condition (1.2)) then gives that U is a translate of U* almost everywhere. In particular, since U is positive throughout connected Ω and U* throughout B, Ω equals a translated ball up to a null set. Conversely any translated ball gives equality. We state the equality condition modulo null sets; no claim involving arbitrary capacity-zero perforations of nonsmooth domains is needed.

## 4. Dynamic lower bound and truncated entropy balance

For SSEP define for ε>0 the convex C² function h_ε on [0,1] by

    h_ε''(s)=min(D_0/σ(s),1/ε)   for 0<s<1,

with the continuous value 1/ε at the endpoints and any affine normalization. Put r_ε(s)=h_ε''(s) σ(s)/D_0 on the interior, and r_ε=0 at s=0,1. Thus 0≤r_ε≤1 and as ε↓0 these functions increase to 1 on 0<s<1. The convex entropy balance in the density-current action is standard MFT structure [2]. We use truncation so the assertion below does not assume in advance that the separate diffusion and current energies are finite.

For any finite-action admissible (q,j), on 0<q<1 the following inequality holds pointwise:

    |j+D_0 ∇q|²/(2σ)
      ≥ r_ε |j+D_0 ∇q|²/(2σ)
      = (r_ε/2σ)(|j|²+D_0²|∇q|²) + j·∇h_ε'(q).

On the endpoint level sets ∇q=0 a.e. by the Sobolev level-set property, and finite action forces j=0 there. Define the displayed terms there as zero; the inequality therefore holds a.e. with the conventions of (1). The weighted separate terms on the right are integrable for fixed ε because r_ε/σ≤1/(εD_0), q∈L²H¹ and j∈L². The cross term is integrable by these same unweighted bounds and bounded h_ε''.

The weak no-flux continuity identity permits H¹ tests, with no zero-trace restriction on the test. The usual Sobolev chain identity for bounded Lipschitz h_ε' and q in the Hilbert energy/dual time-derivative class gives

    ∫_0^T∫_Ω j·∇h_ε'(q)
      = ∫_Ω [ h_ε(q(T))−h_ε(q(0)) ].

For completeness this identity is obtained by time-regularizing the continuity equation: on interior time intervals use temporal convolution of q,j, which preserves the admissible range by nonnegative convolution, differentiate ∫h_ε on the regularized paths, and test ∂_t q with h_ε'(q). Convergence in L²H¹ for q, L² for j, bounded continuous h_ε'' and strong L² convergence of q give convergence of ∇h_ε'(q)=h_ε''(q)∇q in L². Time continuity in L² then recovers the endpoint terms; affine extension of h_ε outside [0,1] with a bounded continuous second derivative can be used if desired. No boundary term occurs because continuity was specified with zero normal flux. By mass conservation and q(0)=ρ this entropy difference is nonnegative by Jensen.

Consequently monotone convergence as ε↓0 yields

    I_T[q,j] ≥ ½ ∫_0^T∫_Ω ( |j|²+D_0² |∇q|² )/σ(q).       (7)

This proves finiteness of the separate terms whenever the action is finite. For almost every time define U=2 arcsin√q. Truncate the derivative of this increasing map at finite levels; the resulting Lipschitz mappings vanish at q=0 and converge uniformly to the full map on [0,1] (its derivative is integrable). The composition chain rule and the diffusion-energy finiteness in (7) give that U lies in H¹_0 and

    ∫ |∇U|² = ∫_{0<q<1} |∇q|²/[q(1−q)].

Indeed weak lower semicontinuity gives membership in H¹_0, the usual local chain rule identifies the gradient on 0<q<1, and the gradients vanish on constant endpoint level sets. Since its mass constraint is ∫sin²(U/2)=M, (7) implies

    I_T[q,j] ≥ T E_Ω(ρ) +
      ∫_0^T [ (D_0/4)∫_Ω |∇U(t)|² − E_Ω(ρ) ]dt
      + ½∫_0^T∫_Ω |j|²/σ(q).                            (8)

The last two terms are nonnegative. In particular

    V_T(Ω,ρ)≥T E_Ω(ρ)                                      (9)

for every T>0. This is a direct dynamic bound, not an assumption that the minimizing path is stationary. The divergent endpoint entropy derivative is harmless because it was truncated before weak testing.

## 5. A finite-action connection from uniform density to the stationary minimizer

We now construct an admissible connection of duration 2 with finite action on every bounded connected C² domain. The purpose is to obtain a rigorous O(1) upper error, not merely free initial/final profiles.

### 5.1 A divergence construction in a boundary collar

Let s(x)=dist(x,∂Ω). A compact C² boundary has a fixed inner tubular neighborhood in which x=Y(y,s)=y−s n(y), with y∈∂Ω, inward coordinate derivative ∂_sY=−n(y), and a positive Jacobian J(y,s) bounded above and below. Choose a collar width 4η sufficiently small that these coordinates hold and the inner core Ω_η={s>η} is connected with Lipschitz boundary. This follows from the normal collar diffeomorphism for small η: compress the collar into the interior by a strictly increasing change of its s-coordinate and keep the rest fixed, obtaining a homeomorphism of Ω onto Ω_η. In d=1 this is simply shortening an interval.

Let f∈L²(Ω) have integral zero. Define a normal field in the collar by

    b_s(y,s) = J(y,s)^−1 ∫_0^s J(y,r) f(Y(y,r)) dr.

Its direction is ∂_sY; in the normal coordinates the divergence is J^-1 ∂_s(J b_s)=f. This assertion is valid in distributions by integrating the s-coordinate derivative of a scalar test function; no tangential derivative of f is needed. Multiply by a Lipschitz smooth cutoff equal to 1 on s≤2η and 0 on s≥3η and extend by zero. Call the result b. Its normal trace at s=0 is zero; in fact the explicit formula provides the stronger vanishing estimates used below. The discrepancy g=f−div b is supported in Ω_η and has integral zero (test div b against 1). Use the classical Bogovskiĭ bounded right inverse of the divergence on the connected bounded Lipschitz core [5] to choose b_int∈H¹_0(Ω_η;R^d) with div b_int=g and ∥b_int∥_2≤C∥g∥_2. Extend by zero to Ω. For d=1 take the integral of g from one endpoint of the interior interval; its integral-zero condition gives zero trace at its other endpoint. Then

    j=b+b_int,    div j=f,

with global no-flux weak identity. All operations are linear bounded on the residual space and measurable under time-dependent f. In particular the correction does not enter the near-boundary region s≤η. We will bound its L² cost separately in the interior, where q is bounded away from 0 and 1.

### 5.2 Create the boundary layer

Choose 0<ℓ_0<η small. For ℓ∈(0,ℓ_0] define

    w_ℓ(x)=min{ (s(x)/ℓ)^2, 1 },
    c(ℓ)=ρV / ∫_Ω w_ℓ dx,
    q_ℓ(x)=c(ℓ) w_ℓ(x).

By tubular coordinates ∫ w_ℓ→V and ∂_ℓ∫w_ℓ is uniformly bounded: its derivative is supported in s<ℓ and bounded in absolute value by 2s²/ℓ³, whose collar integral is O(1). Hence c is bounded above by a number strictly smaller than 1 after choosing ℓ_0 small, bounded below by ρ>0, and |c'|≤C. This guarantees exact mass, 0<q_ℓ<1 inside Ω, q_ℓ=0 at the boundary, and q_ℓ→ρ in L² as ℓ↓0.

On t∈(0,1] let ℓ(t)=ℓ_0 t^(3/4), and q(t)=q_{ℓ(t)}. For every t>0 define f=−∂_t q and use the collar construction above. The exact mass makes ∫f=0. Outside the thin shell s<ℓ, |f|≤C|ℓ'|. In the thin shell,

    |f(Y(y,s))| ≤ C |ℓ'| s²/ℓ³,

since differentiating c(ℓ)(s/ℓ)^2 introduces only c' and the stated ℓ powers. Thus in s<ℓ the normal field obeys

    |j|=|b_s|≤C|ℓ'| s³/ℓ³,

and q≥c_0 s²/ℓ² there. Therefore

    |j|²/σ(q) ≤ C ℓ'^2 (s/ℓ)^4 ≤ C ℓ'^2

in the thin shell. For s≥ℓ the collar primitive accumulates an integral O(|ℓ'|) over the thin shell and a bounded-coordinate integral of f=O(|ℓ'|) thereafter, so |b|≤C|ℓ'|. The residual g is supported away from the thin shell and is bounded in L² by C|ℓ'|; this follows from f=O(|ℓ'|), the cutoff derivative times the primitive, and cancellation div b=f in the uncut collar. The Bogovskiĭ estimate gives the same L² bound for b_int. Where s≥ℓ, q=c(ℓ) stays bounded away from both mobility zeros. Consequently

    ∫_Ω |j|²/σ(q) ≤ C ℓ'^2.                               (10)

The diffusion term is also controlled: ∇q=0 outside the shell and in the shell |∇q|≤C s/ℓ², σ(q)≥c_1 s²/ℓ². Thus

    ∫_Ω |∇q|²/σ(q) ≤ C/ℓ.                               (11)

Both ℓ'^2 and ℓ^-1 have finite integrals over (0,1], because ℓ(t)=ℓ_0 t^(3/4) gives exponents −1/2 and −3/4, respectively. Therefore the original action on this initial layer is finite by |j+D_0∇q|²≤2|j|²+2D_0²|∇q|². The unweighted energy and j belong to the declared L² classes because σ is bounded. The continuity identity holds at positive times by construction and at t=0 by the L² convergence to ρ and integrability. There is no assumption of stationary initial boundary compatibility.

### 5.3 Connect to the stationary density

Let q_* be the stationary minimizer from §3. On the next unit time interval interpolate linearly,

    q(t)=(2−t)q_{ℓ_0}+(t−1)q_*,       1≤t≤2.

Both endpoints have exact mass M, are bounded above by a constant <1, and near the boundary are comparable to s². By (6), throughout the interpolation q is bounded below by c s² in a fixed thin collar and by a positive constant in its complement. The difference f=q_{ℓ_0}−q_* is O(s²) near the boundary, and bounded in the interior. Use the same divergence construction. Now the collar primitive is O(s³) near the boundary, giving finite (uniform in time) weighted current energy. The interior residual has bounded L² norm, and on its supporting core the mobility is bounded below; hence the correction has bounded weighted energy. For the diffusion term, both endpoints have ∇q=O(s) near the boundary (for q_* this uses U=O(s) and bounded ∇U, and for q_{ℓ_0} its explicit formula). Therefore ∇q=O(s) uniformly during interpolation, while σ(q)≥c s²; away from the boundary the gradients are L² and mobility bounded below. The entire second-stage action is finite. This joins the prescribed uniform initial condition to the exact stationary optimal q_* by an admissible path of duration 2.

## 6. Exact long-time rate, ball optimality, and quantitative stationary turnpike

For T≥2, follow the preceding connection during the first two units of time and then take q=q_*, j=0 to time T. The all-time action is at most

    C_conn + (T−2) E_Ω(ρ).

The connection constant is finite and independent of T. Combining with (9) proves

    0 ≤ V_T(Ω,ρ) − T E_Ω(ρ) ≤ C_Ω,ρ      (T≥2),
    lim_{T→∞} V_T(Ω,ρ)/T = E_Ω(ρ).                        (12)

We can take C_Ω,ρ=C_conn because E_Ω≥0. This is the exact long-time variational principle on every bounded connected C² domain, with the source uniform initial condition. It does not assume additivity or rule out temporal variations at the O(1) boundary scale.

At fixed volume and mass, Theorem A, §3 equality and (12) now give that the ball uniquely minimizes the leading dynamic MFT action per time, up to translation and null sets. If only a bounded open domain with weaker regularity is considered, the stationary inequality still holds whenever (2) is defined; and the dynamic lower argument (9) remains valid for any path class supporting the stated Sobolev identities. We do not assert the finite-cost connection for nonsmooth/disconnected domains with mass trapped separately in different components. The ball competitor itself is smooth.

There is a quantitative-in-time stationary conclusion for any C² connected Ω. Fix any family of admissible paths with action at most V_T(Ω,ρ)+1 (a minimizing path need not exist). By (8) and (12), the total excess stationary gradient energy over the minimum and the integral of |j|²/σ are each bounded uniformly in T. For any δ>0, the constrained set of U whose L² distance to the unique stationary minimizer U_* is at least δ has energy infimum strictly bigger than E_Ω. Otherwise a minimizing sequence in that closed subset would have a weak H¹ and strong L² convergent subsequence by the same direct-method compactness, giving a different minimizer or a violation of the fixed distance, contradicting uniqueness. Denote the positive difference by ε_δ. Then

    |{ t∈(0,T): ||U(t)−U_*||_2 ≥δ }| ≤ (C_Ω,ρ+1)/ε_δ.

In particular the fraction of time away from the stationary profile tends to zero. The integrated weighted current energy is likewise bounded, so its time average tends to zero. Since q=sin²(U/2) is a globally Lipschitz function of U, the same stationary occupation-in-time conclusion follows for the density q. This is a rigorously quantified form of stationarity for nearly minimizing histories of the deterministic continuum functional. No stronger pointwise convergence or microscopic conditioned-process assertion is made.

## 7. Scope and references

[1] T. Agranov, B. Meerson and A. Vilenkin, Survival of interacting diffusing particles inside a domain with absorbing boundary, Phys. Rev. E 93 (2016) 012136, DOI 10.1103/PhysRevE.93.012136, https://arxiv.org/abs/1507.04460, directly checked arXiv:1507.04460v2. §VII both all-density SSEP sphere conjecture and other-gas shape question; §II Eq.(8),(15),(17),(18),(19), §IV Eq.(63)–(70), §V Eq.(73)–(76).

[2] L. Bertini, A. De Sole, D. Gabrielli, G. Jona-Lasinio and C. Landim, Macroscopic fluctuation theory, Rev. Mod. Phys. 87 (2015), 593–636, DOI 10.1103/RevModPhys.87.593, https://arxiv.org/abs/1404.6466. Credit standard density-current action, Einstein/free-energy relation and time-reversal entropy structure. The algebraic entropy split is not claimed as a newly discovered MFT principle; the truncated no-flux use and finite-cost connection are specific to the deterministic absorption variational problem analyzed here.

[3] J. E. Brothers and W. P. Ziemer, Minimal rearrangements of Sobolev functions, J. Reine Angew. Math. 384 (1988), 153–179. Classical Pólya–Szegő equality theorem, no new general rearrangement-equality claim.

[4] A. Ferone and R. Volpicelli, Minimal rearrangements of Sobolev functions: a new proof, Ann. Inst. H. Poincaré Anal. Non Linéaire 20 (2003), 333–339, DOI 10.1016/S0294-1449(02)00012-4, https://ems.press/content/serial-article-files/17533 . Direct complete primary text Theorem 1.1 and condition (1.2) give the exact equality condition invoked here.

[5] Classical Bogovskiĭ bounded right inverse L²_0→H¹_0 for divergence on bounded connected Lipschitz domains, e.g. the standard construction summarized in Guermond's mathematical PDE appendices, §B.3.8, https://people.tamu.edu/~guermond/M661_FALL_2007/appendices.pdf (and the bounded-domain result in Chapter III, Galdi, *An Introduction to the Mathematical Theory of the Navier–Stokes Equations*, Springer). This theorem is used only on a fixed interior core; no singular weighted divergence estimate is assumed.

External conventional primary-source searches located the original source, its authors' subsequent discussions of narrow escape and standard MFT references, classical rearrangement/equality and divergence results; no matching answer to the full all-density absorption-domain conjecture or dynamic finite-cost connection was identified. Direct WRS 12447-paper catalog exact1507.04460, DOI10.1103/PhysRevE.93.012136, exact title, SSEP survival and diffusive-gas optimal shape all returned zero, and internal repository exact ID zero. Direct Hexagon live 9527-work catalog searches exact source ID, SSEP survival, and Agranov Meerson Vilenkin returned zero. Direct Evidence Press structured release index 454 papers returned zero for exact source ID, DOI, Agranov, SSEP survival, diffusive gas optimal shape and survival of interacting diffusing particles; literal Vilenkin returned one unrelated dice-coloring occupancy paper. No matching result found, but prior screening is provisional and cannot establish priority.

The equality and rate proofs are entirely continuum variational mathematics. No theorem for actual lattice exclusion survival probabilities, microscopic hydrodynamic large-deviation derivation at zero absorption, real-world chemical reaction engineering, or finite-T optimality across domains is claimed. The shape comparison is for the leading dynamic-rate asymptotic. The classical Pólya–Szegő, Picone-type, entropy split and divergence tools are fully credited.
