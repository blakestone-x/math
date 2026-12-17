# The planar disk wins every volume split in a Hausdorff neighborhood
December 17, 2026. Research manuscript with independent internal audit. This is a local theorem for two-way splits, not the global Bogosel–Oudet conjecture.

**Theorem.** There is an absolute ε₀>0 with the following property. If a planar convex body K has area π and, after centering its centroid at zero, is Hausdorff distance at most ε₀ from the unit disk D, then either K=D or

    I_K(a)<I_D(a) for every a∈(0,π),

where I_K(a) is the infimum of relative perimeter in the interior of K for area exactly a. No regularity or derivative-to-amplitude bound is assumed. Scaling and translation give the equal-area version. The theorem uses the exact classical disk profile (e.g. [Ros, Theorem 1.5](https://www.claymath.org/wp-content/uploads/2022/03/cmip02.pdf#page=189)) and [3524 Theorem A](https://github.com/blakestone-x/math/blob/098e93c22fc9603c3239db57d085e2c306c25ba2/Square-Partitions/convex-relative-isoperimetry-half-band-3524/theorem.md) for a fixed compact band away from zero and full area. The remaining argument is a simultaneous small-share comparison.

## 1. Angular data and the physical fixed-chord estimates

Write 1+f for the radial function. Put ε=||f||∞, δ=||f||₂, L=||f'||∞ and P=||f'||₂², with angular measure normalized to one. We use the elementary fixed-chord estimates proved in the [Hausdorff-only slope-energy small-share band](https://github.com/blakestone-x/math/blob/6ab3ed0220b19b5e14efca2dedffdf52e764b7db/Square-Partitions/hausdorff-planar-slope-energy-endpoints-3580/theorem.md); §5 below also records their exact content and dependencies for audit. Centering and area give |f̂(±1)|≤Cδ² and f̂(0)=−δ²/2. Convexity and the inner disk give L≤C sqrt ε, f''≤C distributionally, and ||f'||₄²≤Cδ. In particular δ²≤2P for small ε.

Fix a sufficiently small disk half-aperture u>0, with associated exact disk share a(u). Suppose for contradiction that the disk is not beaten at a(u). The fixed-chord calculation then gives, for ε and u sufficiently small and absolute a₀>0:

1. |f'(α)−f'(β)|≤C u at differentiability angles with |α−β|≤4u.
2. For E_low={k∈Z: |k|≤a₀/u} and P_low=∑_{k∈E_low}k²|f̂(k)|², P_low≤C(P²+L²P), while P≤C u².
3. For δ_low²=∑_{k∈E_low}|f̂(k)|², δ_low≤C(P+Lδ). This last bound follows from the same fixed-chord estimate: on 2≤|k|≤a₀/u its first-order Fourier multiplier a_k(u) is bounded below by c u³ k² and
     
       |a_k(u) f̂(k)|≤C u³P+|k| |R̂₁(k)|,
       ||R₁||₂≤C u³Lδ.
     
   Sum the squares after dividing by u³k² and add modes 0,±1, using the area-centroid estimates.

The smallness thresholds in these inputs are absolute. This proof adds a complementary high-frequency bound on f itself, not on f', from a different choice of competitor.

## 2. Keep circular-arc length fixed, but keep angular aperture fixed too

Let s=sin u, c=cos u, x₀=4s², and L₀ the disk fence length. Use the actual endpoints with angles θ±u, not the adaptive physical-chord endpoints in §1. Denote their radial mean difference by m=(f(θ−u)+f(θ+u))/2 and half-difference by w=(f(θ−u)−f(θ+u))/2. Set H=∫_{−u}^u f(θ+x)dx and V=∫_{−u}^u f(θ+x)²dx. The squared chord is x=4s²(1+m)²+4c² w². Since |w|≤uL and L²≤Cε, x/x₀=1+O(ε). Let B(x) be the inward circular-segment area at the given chord and length fixed at L₀. The branch near the disk has half-turn τ near π/2. For chord d=sqrt x, write segment area d²G(τ) and length dJ(τ), with G(τ)=(τ−sinτ cosτ)/(4sin²τ) and J(τ)=τ/sinτ. Their usual smooth formulas hold through π/2. At fixed length, differentiation and J'/G'=2sinτ give B'(x)=G−J G'/(2J')=G−J/(4sinτ)=−cotτ/4. Thus B'(x₀)=−tan u/4, since the disk's half-turn is π/2−u. By rescaling x by u² and applying the smooth inverse of J near π/2, B'' is bounded by C/u²; equivalently

    R=B(x)−B(x₀)−B'(x₀)(x−x₀),  |R|≤C u^(−2)(x−x₀)².

The exact signed excess Δ_L of the area enclosed by this arc over the reference disk area is
     
    Δ_L = L_u f + V/2 − tan u·m² + R,
    L_u f= H − 2 tan u·m.                                (1)
     
Indeed the area outward of the chord is u+H+V/2−sc[(1+m)²−w²], and the B' term cancels the w² exactly. Area normalization yields
     
    ⟨Δ_L⟩ = tan u·⟨w²⟩ + ⟨R⟩,   ⟨|R|⟩≤C u²δ².       (2)
     
For the error, |x−x₀|≤C(u²|m|+w²) and ||w||₄≤u||f'||₄, so (2) follows by the derivative estimate in §1.

**Admissibility also for a slightly major circular arc.** Use chord coordinates with endpoint coordinates (±b,0), b=d/2∼u and the positive y direction inward. The nearby outward wall is a graph on the horizontal interval |x|≤2b, with slope O(L+u), because the derivative of its x-coordinate along the boundary angular interval of radius 4u (or any fixed larger multiple of u) is 1+O(L+u), and the chord direction is O(L+u) from the angular tangent. At x=±b the wall equals zero. Uniformly over this interval the inward points at y=1/4 are in (1−ε)D, inside K. On |x|≤b the chord is in K, so by convexity every point between it and depth 1/4 is in K and all positive depths less than 1/4 are interior.

For a minor inward arc there is no overhang. For an inward arc with τ>π/2, its circle center in these coordinates is (0,y₀), with y₀=−b cotτ>0, and every point on the inward arc has y≥0 and depth O(u). Where |x|>b, the circle equation gives x²−b²=2y y₀−y², hence |x|−b≤y y₀/b≤C y |τ−π/2|. The wall graph there has value at most C(L+u)(|x|−b)<y for small u and ε; as the upper inward point at 1/4 is in K, such arc points are interior as well. This proves admissibility for both kinds of arcs and all nearby τ in use. The inward segment is inside K by convexity (it is the convex hull of its arc); its union with the outward wall segment has area used in (1).

If Δ_L>0, decrease the segment area by Δ_L at fixed chord to get exactly a(u). This is possible and keeps τ near π/2 because B(x)∼u² and |Δ_L|≤C(u²L+u³ε+u²ε²)=o(u²). For this pointwise bound, the term L_u f is O(u²L+u³ε) by endpoint Lipschitz comparison, the combined term V/2−tan u m² is O(u²ε L+u³ε²), and Taylor R is O(u²ε²). The combined quadratic estimate follows by replacing f² in its integral by m² with pointwise error at most C uε L, and using u−tan u=O(u³). The shortened segment has strictly shorter arc since d(length)/d(segment area)=2sinτ/d>0. It remains an admissible cross-cut by the same chord argument. Under the supposed failure, therefore Δ_L≤0 everywhere.

## 3. Failure forces most radial amplitude into low modes

From (2) and Δ_L≤0 we immediately have ||w||₂²≤C u δ² and ||Δ_L||₁=−⟨Δ_L⟩≤C u²δ². In (1), V/2 and tan u m² have L¹ norm ≤C uδ², so ||L_u f||₁≤C uδ². Also directly ||L_u f||∞≤C uε. Their product yields

    ||L_u f||₂²≤C u² ε δ².                              (3)

The Fourier multiplier for L_u is a_k(u)=2[sin(ku)/k−tan u cos(ku)] for k≠0. For k outside E_low, on the subfamily |sin(ku)|≤γ, take an absolute γ>0 sufficiently small compared with a₀. Then |sin(ku)/k|≤γ u/a₀ while |tan u cos(ku)|≥u sqrt(1−γ²); so |a_k(u)|≥c u. By (3), the radial square mass of this subfamily is at most C ε δ². The other subfamily has |sin(ku)|>γ, and w's multiplier has modulus |sin(ku)|, so its mass is at most C u δ² by the w estimate. Hence, writing δ_high²=∑_{k∉E_low}|f̂(k)|²,

    δ_high² ≤ C(ε+u)δ².                                (4)

For small absolute ε,u this and §1 give δ≤C(P+Lδ), and since L→0, δ≤C P. Together with P≤Cu² they imply

    δ ≤ CP,     δ²/u² ≤ CP.                            (5)

This is not a contradiction by itself: a small high-frequency radial component could still carry most of the derivative energy.

## 4. Local smoothing gives the contradiction

Fix a small absolute number h>0 to be chosen first, and let g=f−f*φ, where φ is the uniform probability density on the angular interval [−hu,hu] modulo the circle. On |k|≤a₀/u, the multiplier 1−sinc(khu) is O(h²), so by (4)

    ||g||₂≤C[h²+sqrt(ε+u)]δ.                            (6)

At failure, f''≤C distributionally. Further, (f*φ)''(θ)=[f'(θ+hu)−f'(θ−hu)]/(2hu) at almost every θ, and by the scale-u oscillation bound of §1 its absolute value is at most C/h. Therefore g''≤C/h distributionally. The same one-sided maximal argument as in §1 gives ||g'||₂²≤(C/h)||g||₂: if p=g'(θ)>0 then the slope persists at least p/2 to the left for length p/(2C/h), and if p<0 to the right, yielding the L⁴² estimate and hence the stated L²² bound. Here the slope is uniformly small, so the intervals fit locally on the circle. Combining (5) and (6) gives

    ||g'||₂² ≤ C[h+sqrt(ε+u)/h] P.                       (7)

On the other hand the derivative energy for |k|≤1/(hu) is bounded by the sum of the low derivative energy in §1 and the intermediate energy, which by (4)–(5) is
     
    ∑_{a₀/u<|k|≤1/(hu)} k² |f̂(k)|²
               ≤ C(ε+u)δ²/(h²u²) ≤ C(ε+u)P/h².
     
Thus for any fixed h>0, on taking ε,u small enough, at least P/2 is at |k|>1/(hu). There |1−sinc(khu)| is at least an absolute c_*>0, since |khu|>1. This yields ||g'||₂²≥c_*² P/2, contradicting (7): choose h first so C h<c_*²/8; next choose absolute ε and u upper limits so the remaining term is <c_*²/8 and the intermediate-energy estimate gives the claimed half. No nonzero f can have P=0, because f would be constant and area normalization would give f=0. This completes strict comparison at every sufficiently small nontrivial share, with a single absolute Hausdorff neighborhood. Complement and 3524 on the fixed remaining band finish the theorem.

## 5. Audit map and scope

The companion fixed-chord estimates in §1 come from the following exact inputs, which are independent of any all-share claim. Given fixed physical chord length 2sin u, choose actual angular half-aperture v as the unique root of sin²u=(1+m_v)²sin²v+w_v²cos²v in [u/2,2u]. If no shorter fence exists, every chord's outward wall segment has area ≤u−sin u cos u; convex chord graph curvature integral W=½∫(sin²u−x²)d g'(x) gives tangent oscillation O(u) over angular intervals of length O(u). From the root equation one obtains ||v'||∞≲uL, ||v'||₂≲u sqrt P, ||v−u||₂≲uδ. For the last use ||w_v||₄≤Cu||f'||₄ and the one-sided bound ||f'||₄²≲δ. The exact fixed-chord wall excess is L_u f+R₀+R₁', where ||R₀||₁≲u³P and ||R₁||₂≲u³Lδ. Specifically the radius expansion, squared increments and chord-length corrections are in R₀; for the remaining local aperture differences use r=t v or r=(1−t)u+t v and f'(θ+r)−f'(θ−r)=dθ[f(θ+r)−f(θ−r)]−r'[f'(θ+r)+f'(θ−r)]. The differentiated product goes into R₁. All θ±r maps are bi-Lipschitz by ||v'||∞≲uL. Failure gives fixed-chord wall excess ≤0, so every Fourier coefficient thereof is bounded by minus its mean, O(u³P). Since a_k(u)≳u³k² when 2≤|k|≤a₀/u, Parseval after division gives the low-derivative bound in §1. The scale-u oscillation estimate bounds the complementary derivative mass by O(u²) using averaging over [−u,u] and its sinc multiplier, giving P≤Cu². These are exactly the statements used.

The endpoint band for a≤cP alone and the Lipschitz-tame all-share result are weaker independently separable theorems; neither already supplied the uniform full-Hausdorff comparison. The decisive additional steps are the high-amplitude estimate from using the second competitor and the smoothing contradiction. This covers all planar two-way shares locally, not arbitrary planar convex bodies, higher dimensions, or partitions into more than two classes. Compare [Wang–Wang, Theorem 14](https://arxiv.org/abs/2104.04954) for smooth perturbations at fixed prescribed area and [Bogosel–Oudet, Conjecture 4.1](https://ems.press/content/serial-article-files/36673#page=36) for the global question. No historical priority or external peer review is claimed.
