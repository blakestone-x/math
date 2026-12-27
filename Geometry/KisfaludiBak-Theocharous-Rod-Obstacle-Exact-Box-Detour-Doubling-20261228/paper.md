# Disjoint rod obstacles have bounded doubling dimension: exact box detour constant in every dimension

Two independent internal mathematical/source audits passed; priority provisional. No external publication or peer-review claim.

## Source and novelty scope

Sándor Kisfaludi-Bak and Leonidas Theocharous, *Realizing Metric Spaces with Convex Obstacles*, [arXiv:2509.14709](https://arxiv.org/abs/2509.14709), latest v1 September 18, 2025; preliminary ISAAC 2025 [DOI10.4230/LIPIcs.ISAAC.2025.46](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ISAAC.2025.46). The direct [full HTML](https://arxiv.org/html/2509.14709) §1 lines55–65 defines geodesic distance as infimum of lengths of piecewise linear free-space paths, alpha-fatness by inradius/circumradius, and approximate realization by multiplicative distortion. §6 lines587–592 explicitly suspects that pairwise disjoint 1×1×n rectangular box obstacles of arbitrary orientation can realize only small-doubling-dimension metrics. This is the precise suspicion answered here, uniformly even when rod lengths vary, without a fatness bound. It is separate from the source's other §6 question about arbitrary axis-parallel boxes and the exact-realization question.

Classical detour method and bounded doubling for disjoint convex fat obstacles are already due to Chew–David–Katz–Kedem, *Walking around fat obstacles*, Information Processing Letters 83(3), 135–140 (2002), [DOI10.1016/S0020-0190(01)00321-0](https://doi.org/10.1016/S0020-0190(01)00321-0), source reference [11]. Standard unfolding of axis box surfaces and projection onto convex bodies are classical; no novelty claimed for these techniques. Abam–Rezaei Seraji, *Geodesic spanners for points in R3 amid axis-parallel boxes*, IPL166, 106063 (2021), [DOI10.1016/j.ipl.2020.106063](https://doi.org/10.1016/j.ipl.2020.106063), gives spanner in a different model and cites fatness detour; its finite-complexity axis-aligned assumptions are distinct from arbitrary orientations and its result need not imply bounded doubling. Our contribution is exact sharp aspect-ratio constant depending only on the TWO SHORTEST sides, not the longest side or usual fatness, and the source's resulting rod obstruction.

Live blakestone-x/math default branch exact source ID returned only existing Geometry/KisfaludiBak-Theocharous-Exact-Convex-Obstacle-Finite-Metric-Dichotomy-20261226, distinct exact-realization program. Exact rod keyword search zero. Current conventional and specialty-indexed searches for source authors plus rods, geodesic detour, bounded doubling found source and related spanners, not identical second-side formula. Priority provisional, not exhaustive direct registry verification.

## 1. Exact theorem

Let d>=2, and let B be a closed full-dimensional rectangular d-box with edge lengths

    0<a_1<=a_2<=...<=a_d<infinity.

Write d_boundary for the infimum of lengths of piecewise linear paths on its boundary. Then

    sup_{p!=q in boundary B} d_boundary(p,q)/|p-q|
        = 1+a_2/a_1.                                      (1)

The supremum is attained at the centers of the opposite faces perpendicular to a shortest side. The exact same constant is the supremal geodesic-to-Euclidean ratio for exterior points in R^d minus the CLOSED box, although in the exterior convention the extremal pair is approached by points just outside those two faces.

More generally let T be any finite collection of pairwise disjoint closed full-dimensional rectangular d-boxes, with arbitrary orientations and positions. For its free space F=R^d minus their union and geodesic distance d_T in the source convention,

    |x-y|<=d_T(x,y)<=C|x-y|,     C=max_{B in T}(1+a_2(B)/a_1(B)).     (2)

If T empty, take C=1. This bound is sharp uniformly over configurations, already for a single box. If the intended obstacle convention removes only box interiors, (2) also holds when interiors are pairwise disjoint and boundaries may touch. We do NOT claim (2) for closed obstacles that touch, because that is not pairwise disjoint and can seal off free components.

In particular square cross-section rods 1×1×n in R³, n>=1, and arbitrary positive rescalings, orientations and lengths of rods with equal two smallest sides, have exact universal upper C=2. More generally two smallest sides need only have ratio at most a fixed R, without any restriction on remaining d−2 sides. Thus the maximum aspect ratio, which may tend to infinity, is irrelevant to this bound; the second-to-first side ratio is exactly the criterion for a uniform Euclidean detour bound over arbitrary configurations of such boxes. This criterion is not claimed necessary for bounded doubling alone.

## 2. Exact single-box surface proof

By rigid motion B=product_{i=1}^d [0,a_i]. Each point on boundary lies in at least one facet. For p,q choose containing facets (if on several, choose any). If same facet, straight segment stays there and equality with Euclidean distance holds.

If facets are different but not opposite, they meet in a codimension-two ridge. Reflect coordinate directions if necessary so they are {x_i=0} and {x_j=0}, i!=j. Write p_j=u>=0 and q_i=v>=0. Unfold their two rectangular facets across the common ridge into a common (d−1)-dimensional plane. The straight segment between unfolded points passes through the common ridge: its other d−2 coordinates interpolate between values in their allowed box intervals, and its transverse unfolded coordinate crosses zero. Refolding gives a piecewise linear boundary path with length

    sqrt((u+v)^2+sum_{k not in {i,j}} (p_k-q_k)^2)
       <= sqrt(2) |p-q|,

because (u+v)^2<=2(u²+v²). Cases u or v zero remain valid.

If opposite facets are perpendicular to coordinate i, separation s=a_i, choose coordinate j!=i with minimum side t=a_j among all transverse directions. Consider traveling around the lateral facet x_j=0, using the two opposite end facets and this connecting facet. Unfold all three consecutively. Their union in unfolded coordinates is a rectangular strip of width 2t+s in the unfolded direction, and the common d−2 other intervals. Let u=p_j, v=q_j (both in [0,t]). The two unfolded endpoints in the transverse strip have separation s+u+v. The straight segment crosses both seams in their allowed intervals, because other coordinates interpolate between endpoints, so yields a valid boundary path of length

    sqrt((s+u+v)^2+Z²),   Z²=sum_{k not in {i,j}}(p_k-q_k)^2.

Alternatively using lateral facet x_j=t gives length sqrt((s+2t−u−v)^2+Z²). Take smaller:

    d_boundary(p,q)<=sqrt((s+min(u+v,2t−u−v))²+Z²)
                   <=sqrt((s+t)^2+Z²)
                   <=(1+t/s) sqrt(s²+Z²)
                   <=(1+t/s)|p-q|.

The last chord includes the omitted (u−v)². If i is a shortest-side coordinate then t<=a_2; if not, t=a_1 and t/s<=1. Therefore 1+t/s<=1+a_2/a_1 in all cases. The nonopposite factor sqrt2 is smaller than this constant (>=2). Thus the upper bound holds on all faces and edges in all dimensions, including d=2 where the sums over other coordinates are empty.

For sharpness take p=(0,a_2/2,...,a_d/2), q=(a_1,a_2/2,...,a_d/2). Their chord is a_1. On any continuous rectifiable boundary path from p to q, let t0 be the first parameter at which the path leaves the face x_1=0, in the sense of the infimum of times with x_1>0; let t1 be the last parameter before arrival in the face x_1=a_1, the supremum of times with x_1<a_1. Continuity gives t0<=t1 and x_1(t0)=0, x_1(t1)=a_1. At t0 and t1 some transverse coordinate is on its interval boundary: otherwise a nearby point with 0<x_1<a_1 would be strictly interior to B. Therefore the initial path from p to t0 and terminal path from t1 to q each has length at least a_2/2, and the intervening part length at least a_1 by change of x_1. Total >=a_1+a_2. Equality path travels perpendicular on each end facet to the same lateral strip of width a_2, and along that strip for length a_1, with all other coordinates fixed. This proves (1).

For exterior points p_eta=(−eta,a_2/2,...), q_eta=(a_1+eta,a_2/2,...) with eta>0, orthogonal projection onto the closed convex B is 1-Lipschitz everywhere and maps its exterior into boundary B. Thus projection of any free-space path from these points gives a continuous rectifiable boundary path from p to q with no longer length, proving d_T(p_eta,q_eta)>=a_1+a_2. Divide by a_1+2eta and let eta decrease to zero; combined with the upper bound below this gives exact exterior supremum too. No boundary traversal in the exterior is assumed admissible in the closed-obstacle model.

## 3. Pairwise disjoint collections

For any fixed exterior endpoints x,y, because the closed boxes are finitely many and pairwise disjoint compact sets, their pairwise distances and their distances to endpoints are strictly positive. Enlarge each box by a factor 1+epsilon about its own center, with sufficiently small common epsilon>0 so enlarged boxes are still pairwise disjoint and exclude x,y. This enlargement preserves all side ratios. The straight segment [x,y] intersects each enlarged convex box in either empty set, a point, or one closed subsegment. Replace each positive-length intersection by a boundary path between its entry and exit, of length at most C times the chord by §2. Outside the enlarged boxes retain the original segment. Any tangent point on an enlarged boundary is already outside the original box. Every replacement path lies outside the corresponding strictly contained original closed box, and outside all other original boxes by disjointness of the enlarged boxes. The resulting continuous piecewise linear path is admissible in F and has length <=C|x-y|, since disjoint replaced chord lengths and remaining segment lengths sum to |x-y|. Lower bound follows from Euclidean length. This proves (2) without requiring actual existence of a minimizing exterior path. The same proof applies to a locally finite family of pairwise disjoint closed boxes if desired: only finitely many originals meet the segment, and those boxes have positive distance to the other boxes by local finiteness and compactness; the remaining segment is already free. The source concerns finite families, so no infinite-family claim is needed.

If instead obstacle interiors alone are removed, direct boundary replacement suffices without enlargement and with touching boundaries: a boundary point of one full-dimensional box cannot lie in the interior of another interior-disjoint one, since an open neighborhood in the latter would intersect the former interior. Tangential contacts are permitted in this convention. Closed touching boxes are specifically excluded from the general result.

## 4. Uniform doubling, nonuniversality, and algorithmic consequence

The metric (2) immediately has bounded doubling dimension depending only on d and C. Explicitly, a geodesic ball of radius r>0 is contained in the Euclidean ball of radius r about the same center. A set of its points pairwise separated by geodesic distance >r/2 has Euclidean distances >r/(2C). Euclidean open balls of radius r/(4C) at these points are pairwise disjoint inside the ball of radius r+r/(4C). Volume comparison bounds their number by (1+4C)^d. Greedily select a maximal such separated family (finite by this bound), then its geodesic balls of radius r/2 cover the original ball. Hence doubling number <=floor((1+4C)^d), and doubling dimension <=log_2((1+4C)^d). This also works for every finite subset with its induced metric, without taking centers outside the subset. For square-cross-section rods in R³ one may take doubling number 9³=729, uniformly in rod lengths.

A direct obstruction to universal approximate metric realization is the equilateral metric on N points, every distinct pair distance 1. If embedded with geodesic distances in [1,1+eta] (allowing a global scaling entails the same normalized bounds), then embedded points have Euclidean pairwise distances >=1/C and all lie in the Euclidean ball of radius 1+eta about one of them. Disjoint Euclidean open balls of radius 1/(2C) give

    N <= (1+2C(1+eta))^d.

For C=2,d=3, taking any fixed N>125 and choosing eta sufficiently small violates this inequality. Thus not all finite metrics can be approximately realized by disjoint arbitrarily oriented square rods, precisely establishing the source §6 suspicion. No conclusion about arbitrary axis-parallel plates with unbounded second-side ratio follows from this criterion.

Finally, the source's Theorem16 (Har-Peled approximate shortest-path map) and Theorem17 (TSP approximation in fixed doubling metrics) combine as in its Corollary4 to give a randomized PTAS for TSP among arbitrary oriented disjoint polyhedral box obstacles with bounded a_2/a_1 in R³, including the unfat rods, under the same finite input and approximation-complexity convention. This is a direct application of those existing algorithmic results, not a new path-planning algorithm or claim about bit-complexity beyond the source.

No blanket assertion for overlapping closed obstacles, other unfat convex shapes, arbitrary axis-parallel boxes, or exact metrics under unrestricted convex obstacles. No external publication or Lean verification.
