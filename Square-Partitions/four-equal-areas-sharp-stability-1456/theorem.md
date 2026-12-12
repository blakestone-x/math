# Sharp quadratic stability for the four equal regions of a square

Use the [minimum-value theorem](../four-equal-areas-minimum-perimeter-1453/theorem.md) and its notation: θ=π/12, t=sin θ, K=θ/t−1/√2, C=2√(tK), H=t/C, and L*=√2+C. Let 𝒟 be the finite family of labeled double-Y candidates under isometries of the square and permutations of the four labels, identifying sets up to area-zero differences. For a measurable partition E=(E₁,…,E₄) of the unit square into quarters, put

    d(E) = min_{D∈𝒟} ∑ᵢ |Eᵢ △ Dᵢ|,     L(E) = ½ ∑ᵢ P(Eᵢ;Q),

where |·| is area and Q is the open square. There exists an absolute constant M<∞ such that

    d(E)² ≤ M (L(E)−L*).

In particular every minimizer agrees almost everywhere with a candidate. The exponent two on the left cannot be decreased. We do not optimize M.

## Near-minimizers in the finite network class

First take an exact equal-area finite network, as in the minimum proof. Write ε=L(E)−L*. It suffices to prove d(E)=O(√ε) as ε decreases to zero, with uniform implied constants: d≤2 gives the assertion for ε bounded away from zero. We may assume 0<ε and L(E)<1.976, since finite networks attaining equality were classified in that proof.

Keep a largest face of each label and absorb the remaining satellite groups as in the disconnected proof. Write δᵢ for the satellite area of the i-th label, δ=∑δᵢ, L' for the repaired length. Use δ=0 and make no changes for an already connected partition. The budget bound δ<0.13 there used only L(E)<1.976. Every discarded repaired topology, after including the removal savings, has cost exceeding 1.976 by the same five endpoint estimates. Thus the repaired partition is a single double-Y tree with four distinct corner chambers.

Let 1,2 denote its two opposite terminal corners after reindexing. For the pair of arms cutting off terminal corner i use the notation of the cap estimate: (xᵢ,yᵢ) is the junction in corner coordinates, sᵢ=(xᵢ+yᵢ)/2, aᵢ=1/4−δᵢ, and Bᵢ the combined arm length. Let J be the length of the connector. All three slacks

    eᵢ = Bᵢ−√2 sᵢ−C√aᵢ    (i=1,2),       e₀ = J−√2(1−s₁−s₂)

are nonnegative. The area loss in the two cap terms is at most 0.68δ. Hence

    ε ≥ √(πδ)/4 − 0.68δ ≥ 0.19√δ,
    e₀+e₁+e₂ ≤ ε+0.68δ.

In particular δ=O(ε²) and each slack is O(ε).

## Control of the junctions

For each terminal corner omit the index. The small-s alternative s<t has a uniform positive slack at least (√π−C)√0.11−√2 t>0 and is excluded for ε sufficiently small. Put λ=t/s and G(z)=∫₀ᶻ√(1−λ²u²) du. The slacks in the chain of inequalities proving the cap estimate are all nonnegative, hence separately O(ε). In particular

    Ks+ta/s−C√a = K(s−√(ta/K))²/s = O(ε).

Since s≤1 and a=1/4+O(ε²), this gives s=H+O(√ε). For f(z)=G(z)+λz²/2 the midpoint slack is f(x)+f(y)−2f(s). On the interval between x and y,

    f''(z) ≥ t (1−2t/√(1−4t²)) =: κ > 0,

since λ≥t and λz≤2t. Thus the slack is at least κ(x−y)²/4. Consequently both junction coordinates equal H+O(√ε), and λ=C+O(√ε). In particular t≤λ≤3/4 for small ε.

## Uniform arm and connector control

Parametrize a horizontal-wall arm by arclength q(r)=(u(r),v(r)), 0≤r≤ℓ, from its wall to (x,y). With F(u,v)=(−λv,√(1−λ²v²)), the calibration slack gives

    ∫₀^ℓ |q'−F(q)|² dr = 2 ∫₀^ℓ (1−q'·F(q)) dr = O(ε).

Since ℓ<2, Cauchy–Schwarz also bounds the integrated absolute error by O(√ε). Define

    Φλ(v) = arcsin(λv)/λ,      Ψλ(v) = √(1−λ²v²)/λ.

These functions and their first derivatives in both variables are bounded on t≤λ≤3/4, 0≤v≤1. Along an exact integral curve of F the derivatives of Φλ(v) and u−Ψλ(v) with respect to arclength are 1 and 0. Along q their deviations from 1 and 0 are bounded by a constant times |q'−F(q)|. Integrating from the wall for the first and from the junction for the second yields, uniformly in r,

    Φλ(v(r)) = r+O(√ε),     u(r)−Ψλ(v(r)) = x−Ψλ(y)+O(√ε).

Thus ℓ=Φ_C(H)+O(√ε)=θ/C+O(√ε). On normalized arclength r=τℓ with τ∈[0,1], using v=sin(λΦλ(v))/λ gives v(τℓ)=sin(τθ)/C+O(√ε). The second formula controls u to the same accuracy, so this parametrized arm is uniformly O(√ε) from its candidate counterpart. Swap coordinates for the other arm, and use the same argument at the opposite corner.

For the connector, e₀ is the length minus the displacement projected along the unit diagonal from the first terminal corner toward the second. The same squared-tangent estimate with this constant unit field gives integrated absolute error O(√ε). The endpoint estimates and the formula for e₀ give J=√2(1−2H)+O(√ε). Thus this edge on normalized arclength is also uniformly O(√ε) from the corresponding straight segment.

## From boundary control to labels

Choose the candidate with the same terminal corners and labels at all four corners as the repaired tree. Each of its four cell boundaries is a simple closed curve made of corresponding network edges and wall segments, and the same holds for the repaired tree. Parametrize corresponding pieces on the same successive subintervals, using linear parametrizations for the wall segments. By the estimates above including wall endpoints, corresponding points are at distance at most R=O(√ε). At any point farther than R from the candidate curves, straight-line interpolation between corresponding boundary parametrizations preserves the winding number about that point. Hence membership in each of the four cells agrees there, up to boundary conventions.

The R-neighborhood of the candidate curves has area O(R): subdivide each of the finitely many curves into at most 1+length/R pieces of length at most R and cover by radius-2R disks. The repaired labels therefore have summed symmetric difference O(√ε) from the candidate. Undoing the repair affects this sum by at most 2δ=O(ε²). This proves the asserted uniform estimate in the finite class.

The exact-area density bridge in the minimum proof gives finite partitions with label indicators converging in L¹ and lengths tending to L(E) for any measurable finite-perimeter partition. The function d is continuous under this convergence by the triangle inequality. The estimate thus passes to E. Infinite perimeter requires no argument.

## Sharpness of the exponent

Start from one candidate and reserve a closed subsegment strictly inside the central straight edge, of positive length b. Coordinates along and normal to that edge identify the subsegment with [0,b]×{0}. Replace it by the graph

    y=η sin(2πx/b),     0≤x≤b.

For small positive η this stays in a rectangle disjoint from every other interface, and the integral of the displacement vanishes, preserving both incident areas. The length excess is positive and at most η²π²/b by √(1+w²)≤1+w²/2. The summed symmetric difference from the original labeled candidate is exactly 4bη/π. Since 𝒟 has only finitely many distinct elements modulo null sets, that candidate is closest for sufficiently small η. For every exponent p<2 the ratio d(E)^p/(L(E)−L*) is therefore unbounded as η decreases to zero.
