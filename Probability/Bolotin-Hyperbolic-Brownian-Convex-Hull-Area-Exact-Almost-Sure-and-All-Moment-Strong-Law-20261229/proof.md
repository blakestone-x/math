# An almost-sure and all-moment law of large numbers for hyperbolic Brownian convex-hull area

Frozen December 29, 2026. Source Artyom Bolotin, *The expected area of the convex hull of hyperbolic Brownian motion*, arXiv:2612.09768v1 December6 2026, https://arxiv.org/html/2612.09768v1, Theorem1.4 Eq.(1.9) proves E Area(H_t) = (4/π)t + 32 log2/π−2π+o(1). We establish pathwise and all finite L^q laws, using a deterministic additive area-plus-curvature inequality and Kingman's subadditive ergodic theorem. The source computes the expected area, not this pathwise assertion. Related perimeter LLN/CLT is already solved by He WRS-P003071-v1 December4, https://worldresearchstate.com/research/papers/WRS-P003071/v/1/; **no new perimeter theorem claimed**. Bhattacharjee–Versendaal–Wade arXiv2502.15340v2 §1.3 asked perimeter LLN, now prior; their half-plane SDE and Brownian hull geometry credited. Classical Gauss–Bonnet, convex approximation and Kingman theorem are essential antecedents, not claimed new. Own exact source 2612.09768 zero, prior indexed exact "hyperbolic Brownian convex hull area law of large numbers", "4 pi strong law", "Kingman" only original source, adjacent perimeter and unrelated. Direct exact WRS source0 preliminary from prior lane; focused area-only gate pending, no publication until clear and two independent HARD reviews.

## Theorem

Let B_t be hyperbolic Brownian motion with generator 1/2 Δ on H² of curvature −1, starting from any fixed point. Let H_t denote the closed geodesic convex hull of its path B[0,t] and A_t=Area(H_t) its hyperbolic area. Then
 A_t/t → 4/π almost surely and in L^q for every finite q>0.
In particular all positive moments E(A_t/t)^q→(4/π)^q. Joint convergence with the earlier perimeter strong law holds, but the perimeter theorem is not novel. In curvature −κ² for κ>0 with same generator convention, the area speed remains 4/π, by Brownian time/area rescaling (A_t^(κ) in process law =κ^−2 A_(κ²t)^(1)). No claim area fluctuation CLT, variance asymptotic, other dimension, or exact finite-time law beyond prior Bolotin.

## 1. Deterministic subadditivity after adding 2π

For every compact convex nonempty K,L in H², including degenerate sets, put J(K)=Area(K)+2π. Then
 J(conv(K∪L)) ≤ J(K)+J(L).                           (1)
Here convex hull is closed. First take nondegenerate convex geodesic polygons. In Klein disk coordinates these are Euclidean convex polygons, though the angles and area in the formula below are hyperbolic. Every extreme vertex of the convex hull P of K∪L is a vertex of one or both polygons. Assign each such vertex to one polygon containing it as a vertex (arbitrary if both). Because P contains that assigned polygon, its interior angle at the vertex is at least the corresponding polygon's hyperbolic interior angle: the tangent cone sector of the smaller polygon is contained in the larger's sector (e.g. in the smooth metric tangent plane, angle between its two edge rays measured in the positive definite inner product). Thus the nonnegative exterior angle π−α of P at this vertex is no larger than the assigned polygon's exterior angle. Each assigned polygon vertex counted at most once. Sum over P vertices, and use polygonal Gauss–Bonnet in curvature−1,
 Area(P)+2π = Σ_{v∈vertices(P)} (π−α_P(v)),
as in source Bolotin Eq.(2.1). This proves (1) for nondegenerate polygons even if disjoint.

For general compact convex bodies approximate each by nested polygons formed by finitely many points on a dense sequence in it, including three noncollinear points from the start. In Klein disk all in a fixed compact subdisk and convex hulls are ordinary convex hulls, Hausdorff-converge to bodies. Hyperbolic area density relative to Euclidean Lebesgue in fixed compact subdisk is continuous and bounded; Euclidean convex-body boundaries are null and the interior is exhausted by increasing dense hulls (any interior point lies inside some finite simplex with vertices in the body, which can be approximated by the dense sequence). Hence hyperbolic areas converge by dominated convergence or standard volume continuity of convex bodies. The hull of the combined polygons approaches combined hull similarly, since union of dense sequences dense in K∪L, convex hull continuous in Euclidean Hausdorff metric on compact subdisk. Pass to limit to prove (1). For a compact convex set with empty interior (point/segment), first enlarge it by its closed δ-neighborhood, a compact convex set with nonempty interior in H² (distance to convex set convex on a CAT(0) space; alternatively use Euclidean δ-neighborhood of its Klein image contained in fixed subdisk, which is convex and full-dimensional). As δ↓0, both enlarged sets and their hull converge in Hausdorff to original sets and hull. In Klein coordinates Euclidean convex volume continuous also at degeneracy (the lower-dimensional set has area zero); bounded continuous hyperbolic density gives same. Thus (1) holds all nonempty compact convex sets, avoiding any ambiguous exterior angle convention for a point.

For a continuous compact arc γ:[a,c]→H², let H_[u,v] denote closed convex hull of γ([u,v]). For a≤b≤c its full hull equals conv(H_[a,b]∪H_[b,c]) since taking convex hull before union doesn't alter final hull. Therefore J_[a,c]≤J_[a,b]+J_[b,c]. In fact no intersection assumption was needed for (1). This is the central deterministic observation.

## 2. Stationary ergodic subadditive array

By isometry invariance start Brownian motion at i=(0,1) in the upper half-plane with metric ds²=(dx²+dy²)/y². Write in terms of two independent standard real Brownian motions W,Z,
 Y_t=exp(W_t−t/2),   X_t=∫_0^t Y_s dZ_s.
This follows from dY=Y dW, dX=Y dZ, generator (1/2)y²(∂xx+∂yy)=1/2 Δ_H². For each integer j≥0 define the normalized future path
 (X_{j+u}−X_j)/Y_j = ∫_0^u exp(W_{j+v}−W_j−v/2) d(Z_{j+v}−Z_j),
 Y_{j+u}/Y_j = exp(W_{j+u}−W_j−u/2).
Indeed substitute Y_{j+v}=Y_j exp(...) in the Itô integral (Y_j measurable at start). The normalization (x,y)↦((x−X_j)/Y_j, y/Y_j) is an orientation-preserving hyperbolic isometry and maps B_j to (0,1). The normalized path segment is a measurable function of independent Brownian increment pairs on successive unit intervals, with the same functional rule for all j. More formally the Brownian path law is the product of iid continuous pairs of increment paths ω_j=(W_{j+u}−W_j,Z_{j+u}−Z_j)_{0≤u≤1}. Stochastic integrals can be realized as measurable functionals of these pairs via L² approximation of adapted step integrands (using a subsequence for almost-sure path equality), and concatenation yields all normalized paths. Under the left shift T on this one-sided iid sequence, the array
 F_{j,k}=J(conv B[j,k])=Area(H_[j,k])+2π, integers 0≤j<k
satisfies F_{j+1,k+1}=F_{j,k}∘T a.s. simultaneously for the countably many pairs. Shift is stationary and ergodic (iid Bernoulli shift). This gives Kingman's stationarity and ergodicity, not just stationarity in marginal laws. By §1 F_{j,k}≤F_{j,l}+F_{l,k} for j<l<k. Nonnegative F gives lower expectation bound.

Measurability: Brownian path is continuous on compact intervals; the hull map in Klein coordinates is continuous for compact subsets in the fixed compact subdisk containing a converging compact family; hyperbolic area then continuous by convex volume continuity as above. Thus F_{j,k} measurable. Alternatively approximate sampled hulls along deterministic dense time grid, areas increasing, each measurable. Integrability E F_{0,1}<∞ established by source Bolotin Theorem1.1; we prove all moments independently next for the eventual L^q upgrade.

## 3. Finite moments of a unit-block area

Let R_* = sup_{0≤t≤1} d_H(i,B_t). All H_1 lies in closed hyperbolic ball of radius R_* about i because balls convex in H². Hence
 0≤Area(H_1)≤2π(cosh R_*−1)≤C e^{R_*}.
We show E e^{qR_*}<∞ for every finite q>0 directly in half-plane. By distance formula
 cosh d_H(i,(X_t,Y_t)) = 1+(X_t²+(Y_t−1)²)/(2Y_t)
 ≤ C(1+sup|X|²+sup Y²) sup(1+Y^−1).
Let M=sup_{[0,1]}|W_t|. Then sup Y≤e^M and sup Y^−1≤e^{M+1/2}; M has Gaussian tails by reflection (union bound for two signs). Conditional on W, the independent stochastic integral X is a centered Gaussian martingale in Z with quadratic clock I_t=∫_0^t Y_s²ds≤e^{2M}, so by standard Brownian time change/reflection or conditional Gaussian maximal inequality, E[(sup|X|)^k | W]≤C_k e^{kM} for every k>0. One way: deterministic continuous integrand after conditioning W gives a Gaussian process with covariance I_{s∧t}, same law as time-changed Brownian, maximum bounded by full interval length e^{2M} maximum and scaling. Since e^R≤2cosh R, these estimates imply E e^{q R_*}<∞ for all q, using e.g. conditional expectation and polynomial inequalities for (1+sup|X|²+supY²)^q. Thus F_{0,1}=A_1+2π has finite moments of all positive orders. Stationarity gives same for every F_{j,j+1}. In fact unit-block areas are iid as functions of respective normalized Brownian unit increment pair.

## 4. Kingman and the exact speed

The stationary ergodic subadditive integrable nonnegative array F satisfies Kingman's hypotheses, giving
 lim_{n→∞} F_{0,n}/n = inf_{n≥1} E F_{0,n}/n
almost surely (and L¹), deterministic by ergodicity. The expectation limit equals this inf by subadditivity/Fekete. Bolotin source Theorem1.4 Eq.(1.9) proves E A_t=(4/π)t+constant+o(1) as t→∞, so exact limiting speed is 4/π. The constant augmentation 2π/n disappears. Hence A_n/n→4/π a.s. along integers. Since H_t increases in t and area monotone, for n≤t≤n+1 and n≥1,
 A_n/(n+1) ≤ A_t/t ≤ A_(n+1)/n,
which yields almost-sure convergence as t→∞ real.

For all finite q>0, take Q>max(1,q). Iterating subadditivity,
 F_{0,n}≤Σ_{j=0}^{n−1} F_{j,j+1}.
By Jensen's inequality for convex power Q and stationarity,
 E (F_{0,n}/n)^Q≤ (1/n)Σ E F_{j,j+1}^Q= E F_{0,1}^Q<∞.
No independence needed for this estimate. For real t≥1 use n=floor t≥1 and F_{0,n+1}/n ≤2 F_{0,n+1}/(n+1) to get the same uniform Q-moment control up to factor 2^Q. Since A_t/t→4/π a.s., this gives uniform integrability of |A_t/t−4/π|^q, yielding convergence in L^q (meaning E|difference|^q→0 also for q<1) and moment convergence. No rate or variance CLT deduced.

## 5. Scope and curvature scaling

Scale hyperbolic metric by κ^−2, so curvature −κ², area scales by κ^−2, Brownian generator by κ². The rescaled-in-space, accelerated-in-time path law implies A_t^(κ) has process law κ^−2 A_(κ²t), giving identical asymptotic area speed 4/π and same moment convergence. Start point arbitrary by isometry. No general dimension or other manifolds.

The deterministic area+2π subadditivity and ergodic application are the specific contribution. Prior perimeter LLN/CLT He WRS-P003071-v1 is not claimed; prior Bolotin expectation is indispensable for the exact constant. Since this source did not explicitly pose area LLN as a numbered problem, present it as a rigorous pathwise strengthening of mean result, not as resolving the prior perimeter problem. Final priority direct area-specific gate and two independent HARD audits required.
