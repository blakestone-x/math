# Sharp small-volume comparison under nonsmooth Hausdorff perturbations

Let I_K(a) be the relative perimeter profile of a convex body K⊂R^d, d≥2. Write m=d−1, H=|S^{d−1}|/2, A=|S^{d−2}|, r₀=(da/H)^(1/d), and P₀=H r₀^(d−1), the half-space fence.

**Endpoint theorem.** Suppose Kᵢ→K₀ in Hausdorff distance, aᵢ→0⁺, and a neighborhood of p∈∂K₀ is C². If M(p) denotes the sum of the principal curvatures, positive for a round convex wall, then

    liminfᵢ [P₀(aᵢ)−I_{Kᵢ}(aᵢ)]/aᵢ ≥ [dA/(m(d+1)H)] M(p).

No smoothness or curvature convergence is imposed on the Kᵢ. This is an upper comparison for I, not an asymptotic equality.

**All-share consequence.** Let B be the unit ball. If K₀ is a C² nonball, |K₀|=|B|, and I_{K₀}(a)<I_B(a) for each 0<a<|B|, the same strict inequalities hold for **every** sufficiently Hausdorff-close equal-volume convex body, nonsmooth ones included. This applies around every nonround 3D ellipsoid by [the ellipsoid theorem](https://github.com/blakestone-x/math/tree/15c37d5326cad11ae75b762c93b422134fe45f65/Square-Partitions/all-three-dimensional-ellipsoids-all-share-3548), and around the nonball smooth examples in higher dimensions of [the bounded-high-regularity theorem](https://github.com/blakestone-x/math/tree/ec25af210b831e1d04e65aa6e29e25c6c7b06556/Square-Partitions/ball-all-shares-bounded-high-regularity-3571). The neighborhood depends on the reference and can shrink as it approaches the ball. Neither a ball-centered Hausdorff neighborhood nor global optimality is claimed.

## 1. Common wall chart

At p=(0,0) choose orthonormal coordinates with inward epigraph y≥g₀(x), x∈R^m, ∇g₀(0)=0; then Δg₀(0)=M(p). Choose a sufficiently small cylinder and a larger horizontal disk than the eventual working disk. For any fixed small t>0 the compact graphs y=g₀(x)±t over that larger disk are interior and exterior, respectively. These memberships hold for all Kᵢ sufficiently close to K₀: if an interior compact set is at distance δ>0 from the boundary, its support inequalities have a δ gap; exterior compact sets stay exterior by the Hausdorff bound. Vertical convex sections give lower convex walls gᵢ that converge uniformly to g₀ on the larger disk. A fixed interior upper slab ensures no other wall is seen by sufficiently small balls about the working subpatch.

Given η>0, take the larger disk so |∇g₀|<η/2, then a strictly interior working disk. For all large i the slopes of gᵢ on the working disk are bounded by η: every directional subgradient is bracketed by the two secants a fixed small horizontal step away, and the secants differ from those of g₀ by at most twice the uniform difference divided by that step. Fix a nonnegative C∞ bump φ supported strictly inside the working disk with ∫φ=1. Below let g be one of the gᵢ in this fixed chart; the proof uses only convexity, the small Lipschitz bound and a finite bound for g on this disk.

## 2. Uniform angular deficit

A sphere centered at (x,g(x)) of radius s has directions (sqrt(1−t²)ω,t), ω∈S^{m−1}. Interior directions satisfy t>[g(x+s sqrt(1−t²)ω)−g(x)]/s. The sign is automatic for |t|>2η; on [−2η,2η] the right-hand side has Lipschitz constant C_dη², so there is a unique threshold t_*. Choose any subgradient b at x, |b|≤η. The supporting plane has threshold t_b=(b·ω)/sqrt(1+(b·ω)²), and t_*≥t_b. Write h(z)=g(x+z)−g(x)−b·z. Subtract the threshold equations: the change in (b·ω)sqrt(1−t²) is bounded by C_dη²(t_*−t_b), and therefore

    t_*−t_b = (1+O_d(η²))h(s sqrt(1−t_*²)ω)/s.

Here h≥0 and is nondecreasing on each ray by convexity and h(0)=0. The spherical direction density in t is (1−t²)^((d−3)/2)=1+O_d(η²) between the thresholds; the supporting half-space itself has angular measure exactly H. Thus, for angular deficit Θ(x,s) measured from H, some fixed C=C_d and cη=1−Cη²>0 give

    cη F_{cη s}(x) ≤ Θ(x,s) ≤ (1+Cη²) F_s(x),
    F_u(x)=∫_{S^{m−1}} [g(x+uω)−g(x)]/u dω.

In the lower bound the normalized secant at the slightly shorter radius contributes its factor cη; increase the displayed C, decreasing both the radius and the prefactor, to absorb that factor. F_u is nonnegative, since linear support terms cancel, and nondecreasing in u by directional convex secants. Also 0≤Θ≤C_dη. Every threshold has zero spherical-direction measure in t; hence the trial relative perimeter at each s is exactly s^(d−1)[H−Θ(x,s)], the sphere area inside int(K). Polar integration gives the volume at each s. In particular the unique exact-volume radius R(x) lies in [r₀,(1+C_dη)r₀] by the upper/lower angular bounds. Threshold, R(x) and perimeter are measurable (indeed continuous in x in this chart, by the uniform strict inequalities for the threshold and the cumulative volume).

## 3. Recover curvature by averaging only test-function derivatives

Shift the integration onto φ, average opposite directions and Taylor expand φ through degree three. Uniformly in the family,

    ∫φ(x) F_s(x) dx = A_g s+O(s³),
    A_g = [A/(2m)]∫g Δφ ≥ 0.

The error is bounded in terms of fixed fourth derivatives of the bump and a uniform bound on g. The coefficient uses ∫ω_jω_k dω=(A/m)δ_jk; the nonnegative coefficient also follows from F_s≥0. In particular A_{gᵢ}→A_{g₀} by graph convergence.

At exact volume a set α=Θ(x,R)/H and β=d/(HR^d)∫₀^R Θ(x,s)s^(d−1) ds. The exact ratio of trial perimeter to P₀ is (1−α)(1−β)^(-(d−1)/d). Since 0≤α,β≤C_dη, the trial normalized deficit is at least (1−C_dη)α−[(d−1)/d+C_dη]β. Using the common smaller radius and monotonicity of F for α, and the common larger integration endpoint with the smaller denominator for β, gives

    ∫φ α ≥ [1−O_d(η²)] A_g r₀/H − O(r₀³),
    ∫φ β ≤ [d/(d+1)] [1+O_d(η)] A_g r₀/H + O(r₀³).

Indeed the first inequality inserts cη F_{cη r₀}/H. The second inserts (1+Cη²)F_s throughout and integrates up to (1+C_dη)r₀ with denominator Hr₀^d/d. Therefore the infimum of trials gives

    P₀(a)−I_K(a) ≥ [2/(d+1)−C_dη] A_g r₀^d − O(r₀^(d+2)).

For fixed chart and bump first let i→∞, using r₀^d/a=d/H and A_{gᵢ}→A_{g₀}. Then let η decrease to zero through shrinking charts and choose corresponding bumps; ∫g₀Δφ=∫φΔg₀ tends to M(p). The error is uniform in i for each fixed chart but need not stay uniform when the bump shrinks. This order proves the endpoint theorem.

## 4. Ball benchmark and openness

For the ball use the classical orthogonal-cap minimizer ([Rosales, §1, citing Burago–Maz’ya and Bokowski–Sperner](https://arxiv.org/abs/2211.16400); for the explicit planar formula see [Andrews–Bryan, Proposition 1](https://maths-people.anu.edu.au/~andrews/CSF_IP.pdf)). At small cap radius ρ the center is c e, c=sqrt(1+ρ²). The inward cosine threshold for being in B, at radius s from this center, is t=(ρ²+s²)/(2cs). The spherical angular deficit at s=ρ is Aρ+o(ρ). The deficit of the cap volume from Hρ^d/d is

    Aρ^(d+1)[1/(2(d−1))+1/(2(d+1))]+o(ρ^(d+1)).

Indeed the part s≤ρ^(7/4) contributes O(ρ^(7d/4))=o(ρ^(d+1)) for d≥2; the integral of the displayed linear threshold there is also o(ρ^(d+1)). Above that scale t=O(ρ^(1/4)), so the angular primitive is A[t+O(t³)] and the integrated cubic error is O(ρ^(d+3/2)). The nested caps give the exact radius for every sufficiently small volume (the center moves at speed ρ/c<1). Inserting the two deficits and solving for the volume radius r₀=ρ[1+O(ρ)] yields

    P₀(a)−I_B(a)=[A/(d+1)]r₀^d+o(r₀^d).

An equal-volume C² nonball K₀ has some p with M(p)>m. Otherwise, translate the origin inside and combine the dilation first variation m P(K₀)=∫M(x)(x·ν)dS with x·ν>0 and ∫x·ν=d|K₀| to deduce P(K₀)≤d|B|, contradicting the equality classification of Euclidean isoperimetry. The endpoint theorem then precludes failing shares tending to zero, and complement rules out those tending to full volume. An interior subsequential share contradicts the strict comparison for K₀ by [Ritoré–Vernadakis, Corollaries 4.4–4.5](https://arxiv.org/pdf/1302.4588), the Hausdorff profile continuity on compact share bands. This proves openness.

## Prior work and scope

[Fall](https://doi.org/10.2140/pjm.2010.244.235) derived the sharp curvature expansion at small volume for a fixed smooth body. The leading tangent-cone asymptotic for fixed convex bodies and the compact-band continuity theorem are in [Ritoré–Vernadakis](https://arxiv.org/pdf/1302.4588). The statement proved here is a sharp one-sided curvature-coefficient bound for convergent potentially nonsmooth bodies and simultaneously vanishing shares. No historical priority or external peer review is claimed. The conclusion gives neither a full two-term expansion for arbitrary nonsmooth targets nor a single all-share neighborhood centered at B.
