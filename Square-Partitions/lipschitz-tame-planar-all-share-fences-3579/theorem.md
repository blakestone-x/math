# All-share planar disk comparison for Lipschitz-tame convex perturbations
December 17, 2026. Research manuscript with independent internal audit.

**Theorem.** Fix M≥1. There are ε_M,a_M,c_M>0 with the following property. Let K⊂R² be convex of area π and centroid zero with radial function 1+f, and let ε=||f||∞ satisfy 0<ε≤ε_M. Assume only ||f'||∞≤Mε, where the derivative is the almost-everywhere derivative of the radial Lipschitz function. Then its shortest relative fence is strictly shorter than the unit disk's at every nontrivial share. For 0<a≤a_M the deficit is at least c_M ε a, and by complement the same holds in the reflected band. No continuous tangent or curvature hypothesis is required, so corners are allowed. This does not claim a full Hausdorff neighborhood: the derivative-to-amplitude condition has not been removed.

We use [3524 Theorem A](https://github.com/blakestone-x/math/blob/098e93c22fc9603c3239db57d085e2c306c25ba2/Square-Partitions/convex-relative-isoperimetry-half-band-3524/theorem.md) only for a fixed compact interior range of area shares, and the classical exact disk profile used there. The rest of the proof concerns arbitrarily small shares and uses the physical chord rather than fixing candidate circular-arc length.

## 1. Fixing the physical chord

At reference disk angle u>0 put s=sin u. The orthogonal disk fence joins boundary angles θ±u and has half-turn τ_D=π/2−u. The area a(u)=W_D+B_D is its wall segment W_D=u−s cos u plus inward circular-segment area B_D, with a(u) and B_D comparable to u² as u→0. All angles are taken periodically. For each θ and small u choose the symmetric angular displacement v=v(θ) at which the boundary chord has exactly length 2s. With endpoint mean m=(f(θ+v)+f(θ−v))/2, difference w=(f(θ−v)−f(θ+v))/2, and ρ=1+m, its equation is

    s²=ρ² sin² v+w² cos² v.                              (1)

For fixed θ the right side is absolutely continuous in v. On [u/2,2u] its derivative at almost every v differs from 2sin v cos v by at most C_M ε u, because |m|≤ε, |w|≤Mεv, and |m_v|,|w_v|≤Mε. The values at u/2 and 2u straddle s² for u,ε small, so there is a unique root, with |v−u|≤C_M uε by subtracting the equation at u. This does not require any hypothesis on fixed-share optimality.

The middle of the chord is O(ε+u) from e(θ)=(cosθ,sinθ) and its direction is within O_M(ε+u) of the angular tangent orthogonal to e(θ). In chord coordinates the endpoints are (−s,0),(s,0), with positive y pointing inward. For every |x|≤s the point (x,1/4) lies in the open disk of radius 1−ε for small absolute u and small enough ε for M. That disk is contained in K by the radial bound. The corresponding chord points (x,0) are in K. Thus convexity puts the inward strip |x|≤s, 0<y≤1/4 in the interior. All inward minor arcs used below are therefore interior cross-cuts aside from their endpoints; their depth is O(u). The area on the outward wall side of their chord is W(θ), the area of the circular-wall-like segment between the polar arc θ−v≤angle≤θ+v and the chord.

The radial derivative bounds also make this wall arc a graph y=g(x), convex on [−s,s], with small Lipschitz slope and g(±s)=0. Indeed the derivative of its x-coordinate with respect to angular position is 1+O_M(ε+u) a.e., by projection of the polar tangent onto the chord. The graph is the lower boundary of the convex set in this strip since (x,1/4) is inside and the contact side is outward. In particular x(θ)=O_M((ε+u)v) in these centered chord coordinates: integrate the same x derivative from θ−v to θ and from θ to θ+v and compare the two halves. So for a fixed sufficiently small c_0>0, all angles |α−θ|≤c_0 u have |x(α)|≤s/2.

## 2. A scale-regularity fact under failure to beat the disk

Fix any 0<κ≤1. Temporarily assume that for this u all orientations satisfy

    Δ(θ):=W(θ)−W_D ≤ κ ε u³.                            (2)

Then W(θ)≤C u³, uniformly. Twice integrating the convex graph's distributional derivative gives the exact identity

    W(θ)=−∫_{−s}^s g(x)dx = ½∫_{−s}^s (s²−x²) d g'(x).

This follows also by integration against the polynomial with zero endpoint values; possible endpoint atoms carry zero weight. In particular the variation of g' through the central half is at most 8W/(3s²)≤Cu. Tangent angle, which is locally an arctangent of the graph slope, has variation at most the same size. The interval of angles of radius c_0u about each θ is included in the central half. Chaining a bounded number of these overlapping intervals shows that the difference between tangents at any two differentiability angles of separation at most 4u is at most Cu. For precise chaining one can pick all intermediate angles from the full-measure differentiability set. For radial boundary one has tangent angle α+π/2−arctan(f'(α)/(1+f(α))) at such angles; all arctangents are small. With the Lipschitz bounds for f it follows that

    |f'(α)−f'(β)|≤C_M u whenever |α−β|≤4u
    and both derivatives exist.                        (3)

At fixed v∈[u/2,2u], the right-hand side of (1) now has θ-Lipschitz bound C_M u²ε. Indeed the derivative of m in θ is bounded by Mε; the derivative of w in θ is (f'(θ−v)−f'(θ+v))/2, hence O_M(u) by (3) for almost every θ. Using |w|≤Mεv proves the stated bound. Comparing the equations at θ and θ' with monotonicity in v, the solution is Lipschitz with

    ||v'||∞ ≤ C_M uε.                                   (4)

Every map θ↦θ±t v(θ), 0≤t≤1, or θ↦θ±[(1−t)u+t v(θ)] is bi-Lipschitz on the circle for small ε. Thus compositions with f have the usual almost-everywhere chain rules, including in the integrals below. The deductions (3)–(4) are valid under the provisional uniform bound (2); they are not assumptions on all Lipschitz-tame bodies.

## 3. A weak cubic-scale expansion, using only first derivatives

In what follows m and w are the values at actual v. At fixed θ and general r write m_r=(f(θ+r)+f(θ−r))/2 and

    J_r=∫_{−r}^r f(θ+x)dx−2r m_r
        =−∫₀^r x[f'(θ+x)−f'(θ−x)] dx.

The last formula is the absolutely continuous derivative in r, valid for Lipschitz f. Green's formula for the polar wall arc and chord gives exactly

    W=ρ² G(v)+ρJ_v+½∫_{−v}^v (f(θ+x)−m)²dx
                          + sin v cos v·w²,
    G(v)=v−sin v cos v.                                 (5)

Put v_*=arcsin(s/ρ). By (1), 0≤v_*−v≤C w²/u. Since G'(v)=2sin²v=O(u²), the first term in (5) can be replaced by ρ²G(v_*) with error O(u w²)=O_M(u³ε²). The last two terms are likewise O_M(u³ε²); for the integral use |f(θ+x)−m|≤C_M uε. For a constant radial wall ρ, the exact fixed-chord segment is

    ρ²G(v_*)=∫_{−s}^s [sqrt(ρ²−x²)−sqrt(ρ²−s²)]dx.

The derivative in ρ at 1 is 2(u−tan u). Its second derivative is O(u³) uniformly for ρ near one (each differentiated root has second derivative −x²/(ρ²−x²)^(3/2), of order O(u²)). Consequently ρ²G(v_*)= W_D +2(u−tan u)m+O_M(u³ε²). Replacing m here with m_u costs at most O_M(u³ε²), because ||f'||∞|v−u|=O_M(uε²).

The only terms left to bound are J_v−J_u and mJ_v. They need not have cubic *pointwise* errors. We prove the necessary cubic errors weakly, against any fixed periodic C¹ function g (not the wall graph). For a family r=r(θ) of either form v_t=u+t(v−u) or r=t v, r≤2u and ||r'||∞≤C_Muε. Set S_r(θ)=f(θ+r(θ))−f(θ−r(θ)). By the bi-Lipschitz chain rule,

    f'(θ+r)−f'(θ−r)= S_r'−r'[f'(θ+r)+f'(θ−r)].

Here ||S_r||∞≤C_M uε. For a Lipschitz periodic multiplier A with ||A||∞+||A'||∞≤C_{M,g} u²ε, integrate by parts in θ to get

    |∫ A [f'(θ+r)−f'(θ−r)]dθ|≤C_{M,g} u³ ε².           (6)

Indeed the first term is bounded by ||A'||_1||S_r||∞ and the second by ||A||_1||r'||∞2||f'||∞. To bound ∫g(J_v−J_u), write this difference using r=v_t, and take A=g(v−u)v_t in (6), integrated over t∈[0,1]. Bounds (1),(4) give the claimed multiplier norms. To bound ∫g mJ_v, use r=t v and A=g m t v². The function m has derivative O_M(ε) by (4) and the chain rule. This proves the same bound. Fubini is permitted by bounded measurable integrands and the preceding a.e. identities.

Combining these estimates yields, **under (2)**,

    |⟨g(Δ−L_u f)⟩|≤ C_M ||g||_{C¹} u³ ε²,
    L_u f(θ)=∫_{−u}^u f(θ+x)dx−tan u[f(θ−u)+f(θ+u)],    (7)

where ⟨·⟩ is normalized angular mean. The equality J_u+2(u−tan u)m_u=L_u f proves the displayed form.

## 4. Deriving a uniformly positive wall excess

Since ||f||∞=ε and its Lipschitz constant is at most Mε, its L² norm for normalized angular measure is at least c_M ε (a fixed interval about a point attaining the sup-norm has |f|≥ε/2). The tail sum of squared Fourier coefficients for |k|>N is bounded by M²ε²/N² by Parseval for the weak derivative. Area gives f̂(0)=−⟨f²⟩/2 and the centroid equation ∫ e(θ)(1+f)^3 dθ=0 gives |f̂(±1)|≤Cε². Choose N=N(M) sufficiently large and then ε sufficiently small. There is some 2≤k≤N with |f̂(k)|≥c'_M ε, because the low modes other than 0,±1 must carry a positive fraction of the total square norm.

The Fourier multiplier of L_u on k≥1 is 2(sin(ku)/k−tan u cos(ku)), whose quotient by u³ tends to 2(k²−1)/3 as u→0. On k=0 it is 2(u−tan u)=O(u³). Thus for fixed u_M small enough all 2≤k≤N have multiplier at least c u³ whenever 0<u≤u_M. Applying (7) at g=1 and g=e^(−ikθ) yields

    |Δ̂(k)|≥c''_M εu³−C_M ε²u³,      |Δ̂(0)|≤C_M ε²u³.

On the other hand (2) gives |Δ̂(k)|≤⟨|Δ|⟩=2⟨max(Δ,0)⟩−Δ̂(0)≤2κ εu³+C_M ε²u³. Choose fixed κ>0 sufficiently small relative to c''_M and then shrink ε_M. This is a contradiction. So some orientation has Δ>κ ε u³ for each 0<u≤u_M. No inequality (3) or (4) is needed on that winning orientation.

## 5. Exact area and final perimeter

Equation (5) and the original Lipschitz bounds, before (2), give |Δ|≤C_M u²ε: use |J_v|≤C_M u²ε and the pointwise estimates for the other terms proved above without (2). Thus at the winning orientation 0<Δ<B_D/2 for ε small. Replace the reference inward circular segment area B_D by B_D−Δ, with chord fixed at 2s. This shortens its minor circular arc and leaves its area positive, its half-turn bounded away from zero, and its depth O(u). Section 1 shows it stays inside K apart from the endpoints. The region toward the wall has exact area W+B_D−Δ=a(u). The standard segment formulas (also in 3524) give d(length)/d(segment area)=2sin τ/(2s)≥c/u throughout this replacement. It therefore beats the disk by at least cκ εu²≥c_M εa(u). The disk caps are strictly nested, so this covers every small positive area up to a(u_M); complement handles the upper endpoint. Apply 3524 on the remaining fixed compact band, with d_H(K,D)≤ε and f≠0, to conclude.

**Limitations and relation to earlier estimates.** The argument bootstraps scale-u tangent regularity only under a putative failure at the same scale. It avoids both pointwise second-derivative bounds and the O(u²) Taylor cost of fixing the original arc length before adjusting the boundary chord. The hypothesis still excludes some Hausdorff-vanishing perturbations with increasingly steep normalized slope. No global convex-body comparison is asserted; no external-review or priority claim. For background see [Bogosel–Oudet, Conjecture 4.1](https://ems.press/content/serial-article-files/36673#page=36) and the [Wang–Wang fixed-share planar perturbation result](https://arxiv.org/abs/2104.04954). The local compact-share theorem and the relative disk profile are the only substantive inputs used in the proof.
