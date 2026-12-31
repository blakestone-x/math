# Global sharp sparsity and uniform Hessian bounds for regularized self-transport with rough convex data

## Statement and antecedents

Let K⊂R^d be a compact convex body of nonempty interior, d≥1, and μ a probability with density w on K satisfying 0<a≤w≤b<∞ a.e. No boundary smoothness and no continuity of w are assumed. For 1<p≤2, ε>0, consider
    inf_{π∈Π(μ,μ)} ∫ |x−y|²/2 dπ + (ε/p)∫ (dπ/d(μ⊗μ))^p d(μ⊗μ),
with infinite penalty outside the absolutely continuous couplings. Put m=1/(p−1)≥1, r=ε^{m/(d+2m)}=ε^{1/(d(p−1)+2)}.

**Theorem.** There exists a symmetric dual potential f=f_ε, continuous on K, with density k_ε(x,y)=ε^{−m} ξ(x,y)_+^m, ξ(x,y)=f(x)+f(y)−|x−y|²/2, whose rows integrate to one for every x∈K. Set φ(x)=|x|²/2−f(x), S_x={y∈K:ξ(x,y)>0}. There are constants c,C,ε₀>0 depending only on K,d,a,b,p such that for 0<ε≤ε₀:
    c r²≤ f(x)≤C r²;
    B(x,c r)∩K⊂ S_x⊂ B(x,C r)∩K;
    |∇f(x)|≤C r;
    c I≤D²φ≤C I a.e. on int K.
In fact φ admits a continuously differentiable row extension to a neighborhood of K; on K its gradient is C-Lipschitz and φ is c-strongly convex in the ordinary quadratic supporting-plane sense. Each section has μ-mass and Lebesgue volume comparable to r^d. These assertions are stable uniformly over all densities between the two given bounds. The density is bounded above by C r^{−d} everywhere and below by c r^{−d} on the inner diagonal neighborhood.

The prior relevant geometric results are Wiesel–Xu arXiv:2410.03425 (Sparsity of Quadratically Regularized Optimal Transport: Bounds on concentration and bias), Theorems 3.1–3.4 and Lemmas 3.5–3.6, global p=2 support separation rate in the self case under mass spread, not inner section inclusion/uniform Hessian. Their maximum-potential and support-Lipschitz method is credited. González-Sanz–Gvalani–Koch, arXiv:2604.00843v2, Theorem3.1 and Cor3.2–3.3, prove sharp local section geometry and Hessian bounds for smooth data and explicitly discuss the boundary. The later arXiv:2610.01928 (Global regularity and sparsity for regularised optimal transport), Theorem1.2, proves global section/Hessian results under C^{0,α} densities, C^{1,α} domains and bi-C^{1,α} Brenier map, including p∈(1,2], with parameter convention ε². Also arXiv:2609.20400, Geometry and Convergence of Quadratically Regularized Optimal Transport I, global smooth p=2. Thus the smooth boundary result itself is not new. Our specific scope is all rough bounded positive densities and arbitrary compact convex K in self-transport, by a direct short argument, including polytopes and jumps of density; plus the affine-map corollary below. No arbitrary nonaffine unequal-marginal rough data is claimed.

## 1. Exact row equation and gradient

Invoke the standard compact absolutely continuous dual attainment and convex Lipschitz representatives in 2610.01928 Proposition3.1(i),(ii), for the polynomial penalty (normalizations there equivalent by scalar rescaling, §3.1). Nonnegative density p-power strictly convex gives unique primal coupling. Dual objective jointly concave and symmetric under exchange of its two potentials; average a maximizing pair with its transpose to obtain equal f, with convex Lipschitz φ on K. In our cost and penalty convention first variation in density yields k=ε^{−m}ξ_+^m. Row normalization holds μ-a.e. and hence everywhere on K by continuity and full support:
    ∫_K ξ(x,y)_+^m dμ(y)=ε^m.                              (1)
Strict positive unique row solution and continuity also give the same representative at every boundary point.

For any x∈R^d define φ(x) by the unique real t with
    F(x,t)=∫_K (x·y−t−φ(y))_+^m dμ(y)=ε^m.                (2)
Here the φ(y) inside integral is the already fixed K restriction. Existence/uniqueness follows since F is continuous nonincreasing from infinity to zero in t, strictly decreasing wherever positive. On K this is exactly (1). For m≥1, convexity of u↦u_+^m shows φ is convex on R^d: at the convex combination of two x and t=φ(x) values F is at most ε^m, so the root t is at most that convex combo. The root is locally Lipschitz (indeed globally Lip≤sup_K|y| by comparison at two t bounds).

Whenever F>0, u(y)=x·y−t−φ(y) is concave continuous on K and positive somewhere in int K. Every y in K with u(y)=0 is a limit of points with u>0 by taking the segment to a positive interior point. Such zero points are on the boundary of the full-dimensional convex set {u≥0}∩K (a zero interior point would have positive and negative reflected points: concavity gives contradiction if the set is nonnegative on a neighborhood). Its boundary has Lebesgue measure zero. Therefore for m=1 derivatives of u_+ in (2) exist for μ-a.e. y, and parameter-dependent dominated convergence gives F C¹ on the open set F>0. For m>1 this follows directly since the scalar positive power is C¹. Also ∂_t F<0 there. The implicit function theorem gives φ C¹ near every point, and
    ∇φ(x)=b_x= [∫_{S_x} y ξ(x,y)^{m−1}dμ]/[∫_{S_x} ξ(x,y)^{m−1}dμ].   (3)
(M=1 uses weight one on ξ>0.) The vector b_x lies in int K, since the weighted law is absolutely continuous, supported on K, and positive on an interior ball. In particular ∇f=x−b_x on K; f extends C¹ as |x|²/2−φ.

## 2. Uniform potential and section bounds

Write M=max_K f>0: otherwise ξ≤0 everywhere contradicting (1). Positivity ξ(x,y)>0 implies |x−y|<2√M. Formula (3) shows |∇f(x)|≤2√M; convexity of K and integration along segments give the same Lipschitz bound on K.

Geometric volume fact: for all x∈K and 0<t≤t₀ with fixed t₀>0 (e.g. diam K), |K∩B(x,t)|≥c_K t^d and it contains an open Euclidean ball of radius c_K t. Indeed fix B(o,s)⊂int K, take a homothetic image x+λ(B(o,s)−x) with λ proportional to t/(diam K+s), small enough to lie in B(x,t). It lies in K by convexity. This also gives the same volume lower bound multiplied by a for μ.

At maximum x₀, for |y−x₀|≤√M/4, f(y)≥M/2 and ξ(x₀,y)≥M+M/2−M/32≥M. On the truncated neighborhood with radius min(√M/4,t₀), (1) therefore gives
    ε^m ≥ c_K a M^m min(M^{d/2},1).
Thus M→0 as ε↓0 and M≤C ε^{m/(m+d/2)}=C r² for all small ε. The preceding support and gradient bounds now give S_x⊂B(x,C r) and |∇f|≤Cr on K.

Let x_* minimize f on K. It lies in int K: if on boundary, b_{x_*}∈int K and hence along the feasible segment from x_* to b_{x_*} the directional derivative equals (x_*−b_{x_*})·(b_{x_*}−x_*)<0, contradiction. Thus ∇f(x_*)=0 and b_{x_*}=x_* by (3). For each x let H_x=max_K ξ(x,·)>0. Concavity is from ξ=x·y−φ(x)−φ(y). By (1), support-volume upper and ξ≤2M,
    ε^m=r^{d+2m} ≤ H_x^m μ(S_x)≤Cr^d H_x^m,
so H_x≥c r² and H_x≤C r². Moreover
    D_x:=∫_{S_x} ξ^{m−1}dμ ≤ C r^{d+2m−2}
because m≥1. At x_* Jensen for concave ξ(x_*,·) and the probability with weight ξ^{m−1}/D_x gives
    2 f(x_*) = ξ(x_*,b_{x_*}) ≥ ε^m /D_{x_*} ≥ c r².      (4)
Therefore f is bounded between c r² and C r² on all K. For |y−x|≤c' r sufficiently small, ξ≥2c r²−(c'r)²/2≥c r², proving the inner ball inclusion. Together with volume fact gives |S_x|≍μ(S_x)≍r^d, and D_x≍r^{d+2m−2} by restriction to inner ball for the lower bound. The claimed density bounds follow directly from ε^m=r^{d+2m}.

## 3. Uniform gradient Lipschitz

For each x the convex compact body C_x=closure S_x has interior. Let H_x∈[c r²,C r²] be height at a maximizing point y*. For 0<t<H_x, the homothety (1−t/H_x) S_x+(t/H_x)y* lies in {ξ≥t} by concavity. Thus
    |{y∈K:0<ξ(x,y)<t}|≤[1−(1−t/H_x)^d]|S_x|
                         ≤C r^d t/r².                    (5)
This holds for t≥H_x as well by trivial volume bound. Same for ≤t after harmless adjustment t→t⁺. Density upper converts to μ. In particular for -1<α<0,
    ∫_{S_x} ξ^α dμ≤ C_α r^{d+2α},
by dyadic shells 2^{−j−1}H_x<ξ≤2^{-j}H_x and the geometric series Σ2^{-j(1+α)}. For α≥0 the analogous bound direct from support/height upper.

Let x,x'∈K, h=x'−x, |h|≤r. For y in S_x∪S_{x'}, both |y−x| and |y−x'|≤C r, hence |ξ(x',y)−ξ(x,y)|≤C r|h| using Lip f≤Cr. Write δ=C r|h| and A_x(y)=1_{ξ>0}ξ^{m−1}. If m=1, symmetric difference of supports lies in the union of positive layer sets ξ≤δ; (5) yields
    ∫ |A_x−A_{x'}|dμ≤Cδ r^{d−2}.
If m>1 and m−1≥1, positive-part power Lipschitz for ξ≤Cr² bounds integrand by Cδ r^{2m−4} on union, yielding Cδ r^{d+2m−4}. For 1<m<2, split at max(ξ_+,ξ'_+)≤2δ. On this region the difference ≤Cδ^{m−1} and its nonzero locus lies in positive layers up to 2δ, so integral ≤Cδ^m r^{d−2}≤Cδ r^{d+2m−4} since δ≤C r². On remaining region both values positive and comparable within factor two, with difference ≤Cδ max(ξ,ξ')^{m−2}. Apply preceding integrability bound α=m−2 separately on each region where one is maximum. Again integral ≤Cδ r^{d+2m−4}. Thus for all m≥1,
    ∫ |A_x−A_{x'}|dμ ≤ C|h| r^{d+2m−3}.                 (6)
Using (3), D_x≍r^{d+2m−2} and all y in the union within Cr of x, subtract centroids via
    b_{x'}−b_x = D_{x'}^{-1} ∫(y−b_x)(A_{x'}−A_x)dμ.
Then |b_{x'}−b_x|≤C|h|. For arbitrary x,x' subdivide their K-contained segment into steps ≤r. Consequently ∇φ is uniformly Lipschitz on K, and for a.e. interior point D²φ≤C I by convexity and Rademacher. Also t=φ(x')−φ(x) obeys |t−h·b_x|≤C|h|² by segment integration.

## 4. Uniform lower Hessian, m>1

Fix x,x'∈K with |h|≤c₀r where c₀ sufficiently small. Write t=φ(x')−φ(x), U=ξ(x,y), V=h·y−t. Then ξ(x',y)=U+V, and subtracting (1) gives
    m D_x (t−h·b_x) = ∫ R_m(U,V)dμ,
    R_m(U,V)=(U+V)_+^m−U_+^m−m A_x(y)V ≥0.              (7)
For m=1 take derivative 1_{U>0}; all zero U points have μ-measure zero, and convexity inequality valid even there. Formula holds for m≥1. On the inner ball intersection K∩B(x,c r) from (4), U between c r² and C r² and |V|≤C r|h| (using |t−h·b_x|≤C|h|²). Choose c₀ to ensure U+V≥U/2. Taylor's integral remainder for positive power m>1 gives
    R_m(U,V)≥ c_m r^{2m−4} V².
The inner neighborhood contains an ordinary Euclidean ball B(z,c r) by the volume fact. Since V=h·y−t, integration on this ball with density ≥a yields ≥ c |h|² r^{d+2}: the centered second moment gives this lower bound irrespective of t. By (7) and D_x≤C r^{d+2m−2}, t−h·b_x≥c|h|². This is uniform strong convexity for local steps.

## 5. Uniform lower Hessian, m=1 (kink strips)

In this case b_x is the μ-centroid of S_x. It has distance at least c r from every support hyperplane of C_x. Indeed C_x contains B(z,c₁r), μ(S_x)≤C r^d and for every supporting plane of C_x the integral of distance to that plane on B(z,c₁r/2) is at least c r^{d+1} (the inner ball lies at distance≥c₁r/2), with μ density≥a. The distance from its centroid b_x equals this distance average over S_x and thus at least c r uniformly. Consequently B(b_x,c r)⊂ int C_x⊂ S_x. (For convex positive set closure, interior contained in positive set: if a point in int C_x has ξ=0, use opposite reflected point in C_x and a positive point to contradict concavity.) Also C_x⊂B(b_x,C r).

Uniform cone fact: from any b∈K there is a spherical cap Ω_b of directions of fixed positive angular aperture and fixed length ℓ₀>0 such that b+sv∈K for all 0≤s≤ℓ₀, v∈Ω_b. To see this, choose an interior ball B(o,s₀) and choose z inside B(o,s₀/2) with |z−b|≥s₀/2, e.g. farthest point of that smaller ball. Then B(z,s₀/4)⊂K, |z−b|≤diam K. A uniform cap about (z−b)/|z−b| has rays meeting that ball at distance at least s₀/4; their initial segments lie in K. This also works d=1 where a cap is a singleton direction with counting surface measure. By rotational symmetry/compactness of unit directions, for each unit e there is a subset of Ω_b of angular measure≥c with |e·v|≥c. For instance integral over fixed aperture cap of |e·v|² has a positive minimum over e (cap spans R^d); bound by one and discard sufficiently small values. Constants independent of b,e.

For each v in this subcap with e=h/|h|, along the ray from b_x to ℓ₀ the section ends at distance ℓ(v)∈[c r,C r], provided ε small so C r≪ℓ₀. This exit is inside K, ξ(x,b_x+ℓ(v)v)=0, positive at smaller radii and nonpositive beyond by convexity/continuity of ξ. The radial exit is measurable (e.g. continuous as radial function of convex body containing a ball). In the neighborhood |y−b_x|≤2C r, ξ is Cr-Lipschitz in y restricted to K, by formula ξ=f(x)+f(y)−|x−y|²/2, Lip f≤Cr and b_x within Cr of x.

Take |h|≤c₀ r small. Then t−h·b_x=O(|h|²), so V=h·(y−b_x)−(t−h·b_x) has the sign of h·v and magnitude ≥c r|h| for points with radial distance in [ℓ(v)−c₂|h|,ℓ(v)+c₂|h|] where c₂,c₀ sufficiently small. Also |U|≤C r c₂ |h|≤|V|/2 by choosing c₂ small. If h·v>0, choose outer radial half-strip ℓ(v)<s<ℓ(v)+c₂|h|, where U≤0 and R_1=(U+V)_+≥|V|/2 (including U=0). If h·v<0 choose inner half-strip ℓ(v)−c₂|h|<s<ℓ(v), where U>0 and R_1=−U−V≥|V|/2. All strips lie in K by cone, at radii ~r. Polar integration about b_x (counting directions in d=1) gives total volume ≥c r^{d−1}|h|; integrand R_1≥c r|h| and density≥a, so ∫R_1≥c r^d |h|². Divide (7) by D_x=μ(S_x)≤C r^d. Again t−h·b_x≥c|h|² for local steps.

For either m≥1 local supporting inequality implies global strong convexity on K: φ−c|x|² (decrease c if needed) has local supporting tangent inequality at every point for all sufficiently close other points. Restrict to any segment in K; its derivative is nondecreasing on each sufficiently short subinterval by applying the two supporting inequalities in opposite directions and adding. Subdivision proves global nondecreasing derivative, hence convexity on the segment. Therefore D²φ≥2c I a.e. on int K; renaming c yields the theorem. No differentiability of w or boundary used. Note the gradient Lipschitz/strong convexity bounds are on K, not asserted on all ambient R^d despite the C¹ row extension.

## 6. Affine Brenier map corollary

If ν=(Ax+b)_#μ with A real SPD, pull y=Az+b back to K. The cost |x−Az−b|²/2 differs from (x−z)^T A(x−z)/2 by sum of a function of x and a function of z (expand cross terms −x^T Az; linear b term separable). Hence it has the same minimizer among couplings of the transformed equal marginals, since the regularization relative to product is invariant under bijective map. Under simultaneous coordinate change u=A^{1/2}x,v=A^{1/2}z the cost becomes Euclidean self-cost. The common pushforward density is bounded both ways and supported on compact convex A^{1/2}K. Thus all theorems apply there. In original variables the optimal sections have two-sided clipped Euclidean ball bounds about T(x)=Ax+b after adjusting constants by fixed matrix eigenvalues, and potential uniform Hessian bounds after the corresponding quadratic/affine transformations. Explicitly if φ̃(u)=|u|²/2−f̃(u), the transformed left Brenier-style potential φ_0(x)=φ̃(A^{1/2}x)+x·b and right φ_1(y)=φ̃(A^{−1/2}(y−b)) (plus constant) give gap x·y−φ_0(x)−φ_1(y). Their Hessians are A^{1/2}D²φ̃ A^{1/2} and A^{-1/2}D²φ̃ A^{-1/2}, hence comparable to A and A^{-1}. This is the fixed affine SPD unequal-marginal generalization. Prior Chi–Nguyen–Nguyen ICML 2026, https://proceedings.mlr.press/v306/chi26c.html, already treats matching global support separation rate in affine case p=2, credited; no first affine rate claim. Here section-by-section lower inclusion and uniform Hessians all p∈(1,2] without data smoothness.

## 7. Sources and scope gate

Actual primary 2610.01928 Theorem1.2 and Prop3.1; 2604.00843v2 Eq(1),(3), Thm3.1; 2410.03425 Thm3.1–3.4 and Lem3.5–3.6; 2609.20400 smooth prior and Chi ICML2026 affine rates. Own exact source 2604.00843 zero; WRS14,045 and AIRR5,021 raw exact source/title/author zero, current/historical directed searches returned above only. Independent priority/cold requested. Not claiming initial global regularity or sparsity for smooth data, nor p>2, entropic p=1, general nonsymmetric nonaffine rough data, expansion of boundary layer or pointwise Hessian continuity. This elementary rough convex self/affine regime is the distinct theorem.
