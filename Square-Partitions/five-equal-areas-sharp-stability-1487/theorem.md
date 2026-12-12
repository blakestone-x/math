# Five equal areas in a square: uniqueness and sharp quadratic stability

For a partition E of the open unit square Q into five measurable sets of area 1/5, let

    L(E) = ½ ∑ᵢ P(Eᵢ;Q),       d(E) = min_D ∑ᵢ |Eᵢ △ Dᵢ|,

where D ranges over labelings of the centered four-spoke wheel from [the interior-face theorem, §1](../five-equal-areas-interior-face-wheel-bound-1474/theorem.md). The family is invariant under the isometries of the square. Write

    W = { (x,y) : (|x|+1/2)² + (|y|+1/2)² ≤ 1 },
    Z = |W| = 1−√3+π/3,    C = √Z,    ρ = 1/√(5Z),    M = 2+2C/√5.

The wheel has central body (1/2,1/2)+ρW. Four shortest segments join its axial extrema to the corresponding walls.

**Theorem.** There exists an absolute constant B<∞ such that

    d(E)² ≤ B (L(E)−M).

In particular every minimizer agrees almost everywhere with a labeled wheel. The exponent two on the left cannot be lowered. We do not optimize B. The proof uses the computer-assisted exclusions in the [minimum theorem](../five-equal-areas-global-minimum-1481/theorem.md); it needs no further numerical search.

## 1. A near-minimizer repairs to a wheel

First use the finite embedded networks with exact fifths from the minimum theorem, allowing any number of faces per label. Put ε=L(E)−M≥0. We will show d(E)=O(√ε) uniformly for sufficiently small ε, including zero. Since d(E)≤2, that suffices. Take L(E)<2.5022.

In [the minimum theorem, §§1–2](../five-equal-areas-global-minimum-1481/theorem.md), the weighted cost and the bound δ<.055 on total satellite area use only 2L+2<7.0044; they do **not** need the assertion that the cores meet the walls. Keep a largest face for each label and perform its §3 repair, assigning satellites that touch cores individually, then extending by edge adjacency. The repaired chambers are connected, and with L' their internal length and Aᵢ their areas,

    L(E) ≥ L' + √(πδ)/4,         ∑ᵢ max(.2−Aᵢ,0) ≤ δ.

These inequalities likewise need no wall condition on the cores. If all repaired chambers met the walls, the forest bounds and six-band certificate in §§4–5 of that proof would give a contradiction: those exclusions use L(E)<2.503, the above inequalities and δ≤.055. Therefore a repaired chamber is off the walls. Its original core was off the walls too, and had area >.145.

We spell out why the surviving geometry is the four-spoke topology even though this repair differs from the one used in the [interior-face proof, §§3–5](../five-equal-areas-interior-face-wheel-bound-1474/theorem.md). The original off-wall core has area .2−d₀ with d₀<.016, and the other labels have total satellite area e<.035. These are pre-repair conclusions there using only 2L<5.006. Now δ=d₀+e, so the repaired central area A is at least .2−d₀, all five areas are between .165 and .251, the four other deficits sum to at most e, and the length saving is at least √(πd₀)/4. Those are exactly the area and savings hypotheses for its §5. In particular two off-wall chambers or a disconnected interface force 2L'≥7√(π·.165)>5.006. The cornerless-interval and two- or three-attachment exclusions there each force L>2.503; one attachment is impossible. Thus the repaired network has one simple cycle and four simple paths from distinct points of it to distinct walls, with four distinct exterior labels at the square corners.

## 2. Accounting for the slack

Write F for the repaired central face, K for its closed convex hull, and w,h for its horizontal and vertical spans, unchanged by taking the hull. Use P for planar perimeter here. For each of the four paths let ηᵢ be its length minus the distance from K to its corresponding wall. These numbers are nonnegative, and the four subtracted distances sum to 2−w−h. By the convex-hull and anisotropic estimates of [the interior-face proof, §1](../five-equal-areas-interior-face-wheel-bound-1474/theorem.md),

    L' = 2 + P(F)−w−h + ∑ηᵢ,
    P(F)−w−h ≥ P(K)−w−h ≥ 2C√|K| ≥ 2C√A.

Since A≥.2−δ, the loss 2C(√.2−√A) is at most 1.4δ: use C<.57 and √.2+√.145>.82. Thus

    ε ≥ √(πδ)/4 − 1.4δ ≥ .1√δ

by √π/4>.44 and √.055<.235. Consequently δ=O(ε²), |A−.2|≤δ, and the sum of the nonnegative slacks in the displayed perimeter chain, including ∑ηᵢ, is at most ε+1.4δ. It follows that

    ∑ηᵢ = O(ε),     |K|−A = O(ε),     P(K)−w−h = 2C√.2 + O(ε).       (1)

This controls the area lost by convexification without assuming that F itself is convex.

## 3. A planar support-function estimate

We show that some translate H=t+ρW satisfies

    dist_Hausdorff(K,H) = O(√ε).                                (2)

For a planar convex body let its support function in direction n(θ)=(cos θ,sin θ) be the maximum of n(θ)·x over the body. Write k and f for the support functions of K and W. They are Lipschitz and 2π-periodic. On periodic functions with square-integrable first derivative use the symmetric form

    B(g,j)=½∫₀^{2π} (g j − g' j') dθ.

The needed support identities are

    B(k,k)=|K|,      B(f,f)=Z,      0 < 2B(k,f) ≤ P(K)−w−h.             (3)

For a polygon, k''+k is a sum of point masses at outward normal angles with weights equal to side lengths: between these angles the supporting vertex is fixed, and the jump of k' is the length of the side. Hence 2B(k,j) is the sum of side lengths times j at their normals. For j=k this is twice area by the divergence theorem. For j=f use f(n)≤1−(|n₁|+|n₂|)/2, since W+[−1/2,1/2]² lies in the unit disk, and the two sums of absolute projected side lengths are 2h,2w. Positivity follows from the positive inradius of W at the origin.

These facts pass to nonsmooth convex bodies. Inscribed polygons converging in Hausdorff distance give uniform convergence of the support functions and convergence of areas and spans. At a differentiability direction the supporting point is unique: the two one-sided derivatives are the extreme projections of the supporting face on n'(θ), by taking limits of maximizers from the two sides. Thus polygonal supporting points converge there, and the support derivatives converge almost everywhere, omitting also the countably many polygonal exceptional directions. They are uniformly bounded by the common radius bound, giving convergence in the first-derivative square norm. Perimeters converge by the projection formula, or by 2B(k,1)=∫k. This proves (3) by passage to the limit, also with K replaced by W for its area.

Set λ=B(k,f)/Z>0. Remove the first harmonics from k−λf, writing

    u = k − λf − t·n

for the corresponding vector t. First harmonics pair to zero under B with every periodic function, by integration by parts. Thus B(u,f)=0 and B(u,u)=|K|−λ²Z. We give the coercive estimate explicitly.

Write f=c+v and u=b+u₀, separating their constant means. Since f is invariant under rotation by π, both v and u₀ have only modes of order at least two. On these modes N=−B is positive definite, with N(g,g) controlling ∫(g²+g'²) by the Fourier inequality ∫g'²≥4∫g². In particular

    N(v,v)=πc²−Z,        πbc=N(u₀,v).

Since c>0, Cauchy–Schwarz gives

    πb² ≤ N(u₀,u₀)(πc²−Z)/(πc²),
    λ²Z−|K| = N(u₀,u₀)−πb² ≥ [Z/(πc²)] N(u₀,u₀).             (4)

By (1) and (3), λZ≤C√.2+O(ε); also |K|=.2+O(ε). Thus (4) gives 0≤λ²Z−|K|=O(ε), λ=ρ+O(ε), |b|=O(√ε), and ∫(u₀')²=O(ε). Integrating from a zero of the mean-zero function u₀ gives ‖u‖∞=O(√ε). The sup norm of the support-function difference of two compact convex bodies is their Hausdorff distance, by the supporting-half-plane description and addition of disks. This proves (2).

## 4. From support directions to the four exterior labels

Write t=(t₁,t₂), and put b₀=(√3−1)/2, the positive axial extent of W. The top point is a genuine corner of W; in fact for all (x,y)∈W,

    |x| ≤ b₀²+b₀−y²−|y| ≤ (1+2b₀)(b₀−y).                    (5)

The same holds with the axes interchanged or reflected. By (2) and K⊆[0,1]² each coordinate of t is separated from both walls by at least ρb₀−O(√ε). Thus t is inside the square for small ε, even before its precise location is known.

Consider the top spoke with cycle endpoint (x,y), length ℓ, and top ordinate Y=max_K x₂. Its excess is η=ℓ−(1−Y), so Y−y≤η. From (2), Y=t₂+ρb₀+O(√ε), and (x,y) lies within O(√ε) of a point of H. Applying (5) to the corresponding point of W gives |x−t₁|=O(√ε). Moreover an arclength parametrization γ from this endpoint to the wall has

    ∫ |γ'−(0,1)|² ds = 2(ℓ−(1−y)) ≤ 2η.

Since ℓ is bounded, the whole spoke is within O(√ε) of the line x=t₁ in transverse distance. The same argument places both vertical spokes in a strip about x=t₁ and both horizontal ones in a strip about y=t₂, of widths O(√ε).

Compare the repaired labels with a partition using H∩Q as its central label and the four quadrants based at t outside H for the labels of their respective square corners. Use R=O(√ε) large enough for (2) and for both half-strip widths, and let H⁺ be H enlarged by the closed radius-R disk. Then K⊆H⁺. Also

    |H⁺ \ H| = O(R),        |H⁺ \ F| = O(R+δ),

by the area of a convex parallel body (or a radius-R covering of the fixed-length boundary), since |H|=.2, |F|=A and F⊆K. Thus the central labels agree outside area O(√ε), including possible clipping by the square.

Outside H⁺ and the two strips, each point belongs to the repaired corner label of its quadrant. Indeed H⁺ is convex and symmetric in both axes through t. It therefore contains, along with any point, the rectangle spanned by independent sign changes of its coordinates relative to t. Starting outside H⁺ and moving monotonically away from both axes cannot enter it. The straight segment toward the appropriate square corner stays outside H⁺ and both strips, so it avoids the entire cycle and all four spokes and reaches the neighborhood of that corner. This proves the assertion without any graph assumption on the paths or star-shapedness of F. The strips have area O(√ε); the comparison partition and repaired partition therefore have summed symmetric difference O(√ε).

## 5. Fixing the translation and passing to measurable limits

The part of H outside Q has area O(√ε) since H⊆H⁺ and F⊆Q. By symmetry of H the two comparison regions on the left have total area t₁−.1+O(√ε). The corresponding repaired areas sum to .4+O(δ). Thus t₁=1/2+O(√ε), and the bottom pair gives t₂=1/2+O(√ε). Moving t to the square center changes the comparison partition by O(√ε) in summed symmetric difference: the axis shifts affect strips of that width and the body translation affects a boundary neighborhood of that width. The result is exactly a labeled wheel up to null sets. Undoing the repair changes the sum by at most 2δ. This proves d(E)=O(√ε), also when ε=0 with the zero-width neighborhoods interpreted up to boundaries.

The [exact-area density bridge](../four-equal-areas-minimum-perimeter-1453/density.md) used in the minimum proof gives five-label finite approximants converging in measure with internal lengths converging to L(E). The minimum over the finite family of labelings is continuous under this convergence by the triangle inequality. Hence the estimate holds for every measurable finite-perimeter partition. Infinite perimeter is immediate.

## 6. Why exponent two is sharp

Inside one straight spoke choose a subsegment of length b>0 with a rectangular neighborhood meeting no other interface. In longitudinal and transverse coordinates replace the subsegment by y=α sin(2πx/b), 0≤x≤b. For sufficiently small α this is embedded and preserves both incident areas by zero mean. Its length excess is positive for α≠0 and at most π²α²/b. The summed symmetric difference from the original labeling is 4b|α|/π. The original remains closest for small |α| by finiteness after identifying duplicate labelings. For every exponent p<2 the ratio d(E)^p/(L(E)−M) is therefore unbounded.
