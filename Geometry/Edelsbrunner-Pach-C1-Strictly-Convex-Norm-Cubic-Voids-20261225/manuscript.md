# One fixed differentiable, strictly convex norm ball with cubic void growth

Research manuscript, December 25, 2026. The exact v2 proof (19,507 UTF-8 bytes, SHA256 8730fbb8b3a17c30e8db03715bd8ba48640505cfd3e715b97e1fbd248c738efb) passed two independent internal mathematical cold audits, documented in Edelsbrunner-Pach-C1-Regular-Norm-Cubic-Voids-Director-Independent-Cold-Audit-20261225.md and Edelsbrunner-Pach-C1-Strictly-Convex-Cubic-Voids-Independent-Taranenko2-Cold-Audit-20261225.md. Taranenko2 also audited the strict antecedent and disclosed that prior involvement. This revision changes only the review status. Companion to the audited strict-convex cubic-void theorem, not a new first resolution of the unrestricted symmetric question. The unrestricted nonsmooth symmetric result is due to Zixuan He, WRS-P006608-v1 (December 10, 2026), building on the original nonsymmetric Aronov–Cheong–Dobbins–Goaoc construction. The new regularity target is a globally C¹ boundary, not C∞ or positive curvature. Independent internal mathematical audits passed.

## 1. Statement and dependency

**Theorem.** There exists one centrally symmetric strictly convex compact body K with nonempty interior and C¹ boundary in R³ such that, for every sufficiently large N, a union of N distinct translates of K has Θ(N³) bounded complementary components. For N=3m the construction has m³ distinct rainbow triples, each with nonempty interior intersection and no fourth body meeting that intersection. The finite arrangements are robust under small center perturbations. Equivalently, K can be the unit ball of a strictly convex norm that is C¹ away from the origin.

We use the exact geometric reference construction of Sections 2–4 of the audited companion [4], reviewed v3 SHA256 f26fbc5dcf44d1196786d12aeaaee417ca20bdc1705886f3ca92378db6787722, and the strict convex perturbation ψ of its Section 5. We will replace its final clipped body by a different fixed body with C¹ boundary. All subsequent triple estimates are verified below, including their strict interior margin for the new smooth clipping. The fixed-body nature of the problem makes an ordinary uniform smoothing insufficient: the m-block tolerances may shrink arbitrarily fast. The proof supplies a simultaneous concavity-preserving variable-radius smoothing, vanishing only at the single accumulation point.

We recall the exact necessary data, in (x,y,z) coordinates. With M=100, D=[−2,2]×[−3,3], the companion constructs a finite globally concave Lipschitz roof f on R², f≥85 on D, as an infimum of affine supporting planes. The polygonal profile f₀ on [−2,2] is constantly 0 to the left of 0, interpolates −x_k² at x_k=1−2^{-k}, k≥0, has value −1 at 1 and is affine of slope −2 beyond 1. The corrugated profiles ξ_α interpolate f₀ at the endpoints 0,1 and at the fraction α along each consecutive edge, extended by f₀ elsewhere; ξ_α(1)=f₀(1). Their slopes lie in [−2,0]. Write g₀(z)=−z². For each m there are disjoint x-intervals I_m (each a block of m consecutive polygonal edges with at least one edge skipped between blocks) accumulating only at 1 and disjoint z-intervals J_m⊂(1,2) accumulating only at 2. Let W_m=I_m×J_m. There is a closed nontrivial base interval L_m inside J_m and m isolated slice points z_(m,j)∈J_m above L_m. The roof exactly equals M+f₀(x)+g₀(z) at every base z∈L_m, and M+ξ_(m,j)(x)+g₀(z_(m,j)) on each selected slice, for x∈[−2,2]. More precisely f is the infimum of all planes

    M + ℓ(x) + z_*² − 2z_* z,                    (1)

where z_* ranges over these base intervals and slice points, and ℓ is any upper supporting line of the corresponding profile f₀ or ξ_(m,j) with slope in [−2,0] touching within [−2,2]. In particular ℓ(1)≥−1 in every case. All z_*<2 approach 2 through bases.

For c∈[−30,30], the reference body is

    R_c = {(x,y,z): (x,z)∈D, −f(−x,−z)+c ≤ y ≤ f(x,z)−c}.

For each m, constants δ_m>0, τ_m>0, and ε_m∈(0,min(τ_m/4,δ_m/8,1/100)) are fixed before constructing the perturbation. Exact reference translation centers a_i,b_j,d_k(c), i,j,k∈[m], are those in [4, Section 4]:

    a_i=(0,−2g₀(z_i),−2r_i),
    d_k(c)=(2e_(m,k),2(M−c+f₀(e_(m,k))),2z₀),
    b_j=(0,−g₀(z_(m,j))−g₀(z₀)+δ_m,z₀−z_(m,j)),

where z₀ is the midpoint of L_m, z_i=z₀+r_i, e_(m,k) the midpoint of its selected edge, and r_i>0 distinct sufficiently small. Their crucial exact properties proved there are:

* even after shifting each C_k center d_k(c) downward by any common amount from 0 to τ_m, no fourth body intersects any rainbow triple, uniformly in c;
* the original reference point X_ijk at x-coordinate x_(m,j,k) (the interior contact of ξ_(m,j) with the kth edge) has z=z₀−r_i and Y=M−c+f₀(x_(m,j,k))−g₀(z_i); it lies on A_i's reference roof and C_k's reference floor, and below B_j's reference roof by at least δ_m/2;
* in coordinates relative to A_i, B_j, and the reflected coordinates relative to C_k, its front (x,z) belongs to W_m in every case. All opposite reference graph bounds are far away. These (x,z) coordinates satisfy |x|≤1, |z|≤2.

Choose the fixed C² strictly convex ψ(x,z)=ψ_x(x)+ψ_z(z) in [4, Section 5] with 0≤ψ≤(x²+z²)/2 and gradient component bounds |ψ'_x(x)|≤|x|, |ψ'_z(z)|≤|z|. On every W_m separately let its affine tangent be T_m(x,z)=p_m x+q_m z+c_m, chosen at a point of W_m, with

    |p_m|≤1, |q_m|≤2, |c_m|≤30,
    R_m=ψ−T_m≥0 globally,
    0≤R_m≤(2/5)ε_m on W_m.                    (2)

The last stronger numerical fraction follows directly from the two ε_m/10 second derivative bounds and the respective interval lengths ≤2, each Taylor error ≤(1/2)(ε_m/10)·2². No change to ψ of the companion is actually necessary. On D the uniform bound R_m<45 follows from ψ≤6.5 and |T_m|≤38.

## 2. The reference roof is differentiable at its sole block accumulation point

Let w_*=(1,2). We show that f is differentiable there; no differentiability elsewhere is assumed.

First, for every x∈[−2,2], let z tend to 2 along base midpoints; (1) and the exact base equality give by continuity

    f(x,2)=M+f₀(x)−4.

The successive slopes of f₀ on the left of 1 converge to −2, and the right slope is −2. Thus the x partial derivative of f at w_* exists and is −2.

For z≥2 and every generator (1), its value at x=1 is at least

    M−1 + z_*²−2z_*z ≥ M−1 +4−4z.

The second inequality follows from (2−z_*)[2z−(2+z_*)]≥0. On bases the supporting line of slope −2 at 1 is allowed, so taking base z_*→2 attains this lower bound in the infimum. Hence f(1,z)=M−1+4−4z for z≥2. On the left, along base midpoints z_l→2, f(1,z_l)=M−1−z_l². The left difference quotients along this sequence tend to −4; concavity ensures that the full left derivative exists, so it too is −4. Therefore the z partial derivative is −4.

A finite concave function on an open Euclidean space has a nonempty superdifferential at every interior point. Where both coordinate partial derivatives exist, every supergradient has those two components (test the inequalities at positive and negative increments along each coordinate). Thus its superdifferential at w_* is the singleton {(-2,-4)}, which implies differentiability there. This is the standard finite convex differentiability criterion, applied to −f.

## 3. A simultaneous local-accuracy C¹ concave minorant

Let L≥1 be a global Lipschitz constant of f. Set t_m=max_{w∈W_m} ||w−w_*||₂. Each t_m is positive and t_m→0. We need a convex nonnegative radius ρ vanishing only at w_* and with Lρ≤ε_m/2 on W_m. Construct it explicitly.

For t≥0 define

    b(t)=min(1/[100(L+1)], t,
             inf_m [ ε_m/((L+1)t_m²) + dist(t,[0,t_m]) ]).

This is continuous and nonnegative; all functions in the infimum are 1-Lipschitz and finite. The value at 0 is zero. For every t>0, all but finitely many t_m<t/2, hence their distance terms ≥t/2; the remaining finitely many positive constants give a positive infimum. So b(t)>0 for t>0. Let

    h(t)= ∫₀ᵗ (t−s)b(s) ds,    ρ(w)=h(||w−w_*||₂).

Then h is C², convex, nondecreasing, h(0)=h'(0)=0, positive away from zero. Its composition with the Euclidean norm is convex by the triangle inequality and convex monotone composition. It is C¹, including at w_* because h'(0)=0; also h(t)=O(t²) by bounded b. For each m,

    0≤h(t_m)≤ (1/2)t_m² ε_m/((L+1)t_m²)
             = ε_m/(2(L+1)).

Furthermore Lρ(w)≤||w−w_*||₂²/200 on all R². On D this is ≤34/200<1, since the coordinate differences from (1,2) have maxima 3 and 5.

Take a nonnegative even C∞ probability density φ on R² supported in the closed unit disk. Write U for a random vector with this density. Define

    F(w,r)= E[f(w+rU)]     (w∈R², r∈R),
    f̃(w)=F(w,ρ(w)).

For every fixed U the integrand is concave in (w,r), hence F is jointly concave by integration. Since the law of U is symmetric, F(w,r)=F(w,−r). For fixed w an even concave real function is nonincreasing on [0,∞): for 0≤r≤s, express r as a convex combination of s and −s. Therefore, for 0≤λ≤1 and w=λw₁+(1−λ)w₂,

    f̃(w) = F(w,ρ(w))
          ≥ F(w, λρ(w₁)+(1−λ)ρ(w₂))
          ≥ λf̃(w₁)+(1−λ)f̃(w₂),

by convexity of ρ and joint concavity of F. Thus f̃ is globally concave. Jensen's inequality and E U=0 give f̃≤f, and Lipschitz continuity gives

    0≤f(w)−f̃(w)≤Lρ(w),
    ≤ ε_m/2 on W_m, and <1 on D.               (3)

For r>0 we may write F(w,r)=∫f(v)r^{-2}φ((v−w)/r)dv. This smoothed expression is C¹ (in fact C∞) jointly in w,r for r>0: on each compact parameter neighborhood away from r=0 all differentiated kernels are uniformly bounded, supported inside a fixed compact in v, with f bounded there. Differentiation under the integral is valid by dominated convergence. Consequently f̃ is C¹ away from w_*. At w_* it equals f and

    |f̃(w)−f(w)| ≤ Lρ(w)=O(||w−w_*||²)=o(||w−w_*||),

so it is differentiable there with the same derivative as f. A finite concave function differentiable on its entire open domain has continuous gradient there (for example, local Lipschitz bounds bound the gradients; any convergent subsequence of gradients as w_l→w belongs to the superdifferential at w, whose singleton value is ∇f̃(w)). Thus f̃ is globally C¹. This is a C¹ conclusion only, not a bound on second derivatives at w_*.

## 4. A smooth convex clipping that preserves strict convexity

Put H=f̃−ψ. It is globally C¹ and strictly concave by strict convexity of ψ. On D, f̃≥84 and ψ≤6.5, hence H≥77.5. Define convex C¹ functions on R³

    F₁(x,y,z)=y−H(x,z),
    F₂(x,y,z)=−y−H(−x,−z),
    F₃(x,y,z)=1000(x²/4+z²/9+y²/10⁸−1).

Let χ(s)=(max(s+1,0))². It is C¹, convex, nondecreasing and strictly increasing and strictly convex on (−1,∞). Define

    Φ=χ(F₁)+χ(F₂)+χ(F₃),
    K={ (x,y,z): Φ(x,y,z)≤1 }.                  (4)

The function Φ is convex C¹ by monotone convex composition and summation. Since every term is nonnegative and χ(s)>1 for s>0, Φ≤1 implies each F_i≤0. In particular K lies inside the centered ellipsoid x²/4+z²/9+y²/10⁸≤1, so is compact; its (x,z) lie in D. Reflection (x,y,z)↦(−x,−y,−z) swaps F₁,F₂ and preserves F₃, so K=−K. At the origin F₁=F₂=−H(0,0)≤−77.5, F₃=−1000, and Φ=0. Thus 0 belongs to the interior.

At every point of Φ^{-1}(1), the convex differentiable Φ has nonzero gradient: if ∇Φ=0 then the point minimizes Φ globally, contradicting Φ(0)=0. Conversely Φ<1 describes interior points, and at Φ=1 a nonzero gradient yields nearby points with Φ>1. Therefore ∂K=Φ^{-1}(1) is globally a C¹ regular hypersurface by the implicit function theorem.

We prove strict convexity of K directly. If either of two distinct endpoints P,Q in K has Φ<1, strict combinations have Φ<1 by ordinary convexity. Otherwise both are on Φ=1. For some i, χ(F_i(P))>0, so F_i(P)>−1. Denote a=F_i(P), b=F_i(Q). If F_i is strictly convex on the segment [P,Q], then at each strict combination P_t its value is strictly below ta+(1−t)b. If that average exceeds −1, χ is strictly increasing up to it, so χ(F_i(P_t))<χ(ta+(1−t)b)≤tχ(a)+(1−t)χ(b). If that average is ≤−1, χ(F_i(P_t))=0, while the weighted endpoint sum is positive. Thus either way strict inequality holds for this term. When (x,z) differ at P,Q all three F_i are strictly convex along the segment by strict concavity of H and strict convexity of the ellipsoid's quadratic. When (x,z) are identical, y differs; the third term is again strictly convex, and the first two F_i are affine with distinct scalar endpoint values. A scalar convex χ is strictly Jensen on any segment with distinct endpoints and at least one >−1, since it is not affine there (it is strictly convex on the nonempty portion above −1). Hence for every possible chosen active term we again get strict inequality. Other terms satisfy nonstrict convexity. Summing gives Φ(P_t)<1, proving strict convexity.

Because K is centrally symmetric and full-dimensional with 0 interior, its Minkowski functional is a norm. Its boundary is C¹, and at each boundary point x we have ∇Φ(x)·x≥Φ(x)−Φ(0)=1 by the first-order convex inequality. Applying the implicit function theorem to Φ(v/r)=1 in the r>0 variable, whose derivative in r is nonzero at v/r∈∂K, shows that the norm r=||v||_K is C¹ for all v≠0. Strict convexity of the norm is equivalent to strict convexity of K. No claim of twice differentiability, analytic boundary or positive Gaussian curvature is made.

## 5. The fixed regular body supports every block

Use the linear shear S_m(x,y,z)=(x,y+p_m x+q_m z,z) from the companion. By (4), K satisfies both original graph constraints and is contained in the ellipsoid. The sheared upper graph constraint is

    y ≤ f(x,z)−c_m−[R_m(x,z)+f(x,z)−f̃(x,z)],

and the lower graph constraint is its reflected negative. Thus S_m K⊂R_(c_m); by (2)–(3), the residual in square brackets is nonnegative globally and strictly less than ε_m on each W_m. On D the residual is <46. These are graph bounds, not assertions that the clipped support actually equals the graphs.

Use the exact reference A_i and B_j centers with parameter c_m and move every C_k center downward by 4ε_m. Replace the reference body by S_m K in all three groups. Since 4ε_m<τ_m and S_m K⊂R_(c_m), all forbidden four-body intersections remain empty. The centers are distinct as in [4]. Consider witness P_ijk=X_ijk−(0,2ε_m,0). Relative to A_i, it is 2ε_m below the reference graph; relative to the shifted C_k, it is 2ε_m above its reference graph; relative to B_j it is at least δ_m/2+2ε_m below the reference graph. The relevant front or reflected (x,z) coordinates belong to W_m, so in all three cases the appropriate actual graph inequality F₁<0 or F₂<0 holds with strict margin, at least ε_m in the tight A,C cases.

It remains essential to show that this witness is inside the new softened clipping (4), not just inside the separate three sublevel sets. In each relative pre-shear coordinate system, the opposite graph bound is in fact ≤−1: as in the companion, R_m<45 on D and the reference roof is ≥55, so allowing f−f̃<1 changes the opposite graph bound by <46. Hence the sheared graph roof remains ≥9 and the reflected floor ≤−9 on all D. The A_i and B_j relative witness y-coordinate is positive >50, while the C_k relative witness y-coordinate is negative <−50. Explicitly, A_i relative y is M−c_m+f₀(x)+g₀(z_i)−2ε_m≥100−30−3−4−1>50; B_j's bound follows from M−c_m+f₀(x)−g₀(z_i)−2ε_m−b_j^y and |b_j^y|≤9; C_k reflected relative y is on the positive reflected front before the 2ε_m shift, so its absolute value is likewise ≥100−30−3−4−1>50 by the exact face formula (4)–(5) of the companion. The F₁ or F₂ expression after inverse shear is exactly the corresponding graph deficit in the sheared coordinates. Thus its opposite graph function is ≤−59<−1.

As in [4, Section 6], every relative witness has |x|≤1, |z|≤2 and before undoing the shear |y|≤300 by the explicit centers and bounded parameters. Undoing the shear changes y by at most 5, so its ellipsoid quantity is ≤1/4+4/9+305²/10⁸<0.7. Then F₃=1000(quantity−1)<−300<−1. In (4), the opposite graph term and the ellipsoid term are therefore both zero. The active graph term has input <0, so its value χ(F_i)<1, including if F_i≤−1. This proves Φ<1 for the relative pre-shear witness. Hence P_ijk is interior to each of the three translated sheared bodies, and their rainbow intersection has interior. Undoing the shear preserves all intersection patterns and translates, giving the same conclusions for the single body K of (4), independent of m.

The nerve and Alexander duality proof of [4, Section 7] now applies unchanged. The m³ rainbow 2-simplices span a space whose cycle kernel has dimension ≥m³−binom(3m,2), while every 3-boundary is zero on those coordinates. Their cycles survive in H₂. Therefore the union has at least that many holes; the general upper bound O(N³) is [1, Corollary 8]. For arbitrary N add at most two far-away translates, preserving bounded voids. Strict interior witnesses and compact disjointness of forbidden quadruples give the finite-arrangement robustness. This completes the claimed C¹ regularity extension.

## 6. Sources and exact priority scope

[1] B. Aronov, O. Cheong, M.G. Dobbins, X. Goaoc, The Number of Holes in the Union of Translates of a Convex Set in Three Dimensions, Discrete & Computational Geometry 57 (2017), arXiv1502.01779, DOI10.1007/s00454-016-9820-4. Original nonsymmetric cubic theorem and combinatorial mechanism.

[2] H. Edelsbrunner, J. Pach, Maximum Betti Numbers of Čech Complexes, arXiv2310.14801, DOI10.1007/s00454-025-00796-5. Introduction explicitly asks the centrally symmetric version after [1].

[3] Zixuan He, One centrally symmetric convex body with cubic void growth under translation, WRS-P006608-v1, December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P006608/v/1/. Exact earlier unrestricted symmetric solution. Its parabolic collar, reflected slab, tangent segments and maximal rainbow triangle mechanism are credited; its explicit body has a rectangular domain and planar side faces, not the present regularity.

[4] A fixed strictly convex centrally symmetric body with cubic void growth under translation, companion review December 25, 2026, exact reviewed-v3 fingerprint as specified in Section 1. Two independent internal mathematical audits of its preceding proof passed. We depend explicitly on this geometric construction, not on any unproved general regularization conjecture.

Conventional search of the original author names and smooth or strictly convex holes returned [1] and unrelated studies. Adjacent Shelley et al., Union of Translates of a Convex Body, arXiv2610.25841, investigates reduced inclusion-exclusion and an ellipsoid characterization in C⁴, not a fixed smooth norm with cubic void growth. Exact direct WRS gate previously found [3] and no strict-body version; C¹-specific supplementary direct WRS search over 12,447 works for smooth centrally symmetric cubic voids translates, C1 norm ball cubic holes, smooth strictly convex translate union cubic holes, and Aronov holes differentiable smooth returned zero in all four queries; priority remains provisional. New scope is only the C¹ regularity extension of the already established prior mechanism plus the audited strict companion; no first unrestricted-symmetric claim, no C∞ or curvature claim. No external peer review or Lean verification; new mathematical cold audits passed.

**End reviewed manuscript.**
