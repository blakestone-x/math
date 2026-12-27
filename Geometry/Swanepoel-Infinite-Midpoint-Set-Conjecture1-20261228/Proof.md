# Swanepoel Conjecture 1: one smooth strictly convex four-dimensional norm with an actually infinite midpoint set

Full affirmative answer in an internally independently audited proof; external priority remains provisional. Source Konrad J. Swanepoel, *Midpoint sets contained in the unit sphere of a normed space*, Studia Scientiarum Mathematicarum Hungarica 48 (2011), 180–192, DOI10.1556/SScMath.48.2011.2.1165, arXiv1006.1049v1 https://arxiv.org/pdf/1006.1049. Physical p1 defines M-set by all distinct pair midpoints having norm1 and every member norm>1. Physical p2 Conjecture1 asks existence of a single strictly convex smooth four-dimensional Minkowski space admitting infinite M-set; preceding Theorem4 says in dimension3 without 2-faces m=4, so four dimensions are sharp. Thm5 establishes arbitrarily large finite M-sets in varying smooth strict norms and its proof (physical p8) uses trigonometric moment curve and tied supporting hyperplanes. Our proof expressly builds on that curve; the key new modifications are strict two-ranked supporting normals at all limit points and strictly convex C¹ Whitney interpolation using a flat compensator. Known Azagra–Mudarra convex extension theorem used as stated below. No claim C∞ norm.

Live GitHub source ID 1006.1049 query zero on main f918011; conventional queries exact title, conjecture/infinite M-set, author, and specialty WRS/AIProofWatch/alphaXiv/Left to Solve/GitHub search returned only original paper, author publication listing and unrelated work, no exact prior resolution found. The direct latest arXiv is v1. Indexed surveys negative only provisional, no claim settled priority. The finite result already known, and compactness alone cannot preserve strict convexity of the limiting norm or keep all selected points outside.

## 1. The theorem

There exists an origin-symmetric compact strictly convex body K in R⁴, containing 0 in its interior and with C¹ boundary, such that the countable set
S={φ(2^{-i}): i=1,2,...},    φ(t)=(cos t,sin t,cos 2t,sin 2t),
is an M-set for the Minkowski functional of K. In particular every s∈S lies strictly outside K, whereas (s+s')/2 lies on ∂K for distinct members. The accumulation point φ(0) lies on ∂K (and is not a member of S). This answers Conjecture1 affirmatively with “smooth” in standard normed-space sense, unique supporting hyperplane, indeed C¹ level surface and norm C¹ off zero. By the source Theorem4 the dimension is minimal.

## 2. Compact midpoint set and strictly exposing jets

Write t_i=2^{-i} for i≥1, t_∞=0, x_i=φ(t_i), x_∞=φ(0). Let I=N∪{∞} with its one-point-compactification topology, ∞ larger than every finite index. Let
P = {p_{ij}=(x_i+x_j)/2 : i<j≤∞} ∪ {p_{∞∞}=x_∞},
where i is finite unless both∞. This is exactly the closure of midpoints of distinct S elements: sequences with bounded index stabilize in that coordinate along subsequences, other indices either stabilize at a different finite index or diverge to∞; if both diverge their midpoint tends to x∞. The abstract unordered pair domain is compact: it is the quotient of the closed subset of I² comprising off-diagonal pairs and (∞,∞). Thus P is compact. Our assigned normals below prove injectivity of the unordered pair parametrization, so it becomes a homeomorphism; no accidental coincidences assumed. Let E=P∪(−P), a disjoint union because every p∈P has first coordinate cos t averaged ≥cos(1/2)>0.

Set L(u)=1−cos u. For every finite i choose
ε_i=(1/2) min_{k∈I, k≠i} L(t_k−t_i)>0.
This is positive because t_i isolated in compact parameter set; also ε_i ≤ L(t_i)/2→0. For i<j≤∞, define degree-two trigonometric polynomial
F_{ij}(t)=−L(t−t_j)[L(t−t_i)−ε_i],
and write it as ℓ_{ij}·φ(t)+b_{ij} using its unique constant and first/second harmonic coefficients. Define F_{∞∞}(t)=−L(t)^2 and ℓ_{∞∞},b_{∞∞} analogously.

The values of F_{ij} on {t_k:k∈I} satisfy
F_{ij}(t_i)=ε_i L(t_i−t_j)>0,
F_{ij}(t_j)=0,
F_{ij}(t_k)<0 for every k∉{i,j}.
Thus ℓ_{ij} applied to x_k has a strictly highest value at i, second-highest at j; unlike tied normals this includes j=∞ and separates the limit x∞ itself. Every other unordered distinct pair has strictly smaller sum of its two values than the top two; the permitted double∞ has value twice F_{ij}(0)≤0, also strictly below F_{ij}(ti)+F_{ij}(tj). Therefore ℓ_{ij} uniquely exposes its midpoint p_{ij} among P. The polynomial F_{∞∞} has strict unique largest value at 0, so ℓ_{∞∞} uniquely exposes p_{∞∞} too. In particular distinct abstract pairs yield distinct coordinates. This proves that the compact parametrization is a homeomorphism.

We must also separate the opposite-sign points and have positive support values. Expanding the product L(t−ti)L(t−tj), its constant coefficient is c_{ij}=1+(1/2)cos(ti−tj). Consequently b_{ij}=−c_{ij}+ε_i; for both∞ the same with c=3/2, ε=0. Since all parameters in [0,1/2], L≤1/8, ε≤1/16, c≥1+7/16. On this interval
ℓ_{ij}·φ(t)=F_{ij}(t)+c_{ij}−ε_i ≥ −1/64+1+7/16−1/16 > 1,
uniform including both∞. Thus every positive midpoint has positive ℓ-value and all negative midpoints negative. For every p∈P, normalize
G(p)=ℓ_{ij}/(ℓ_{ij}·p), where p=p_{ij};
and for −p define G(−p)=−G(p). Then
G(y)·y=1 and δ(y,z):=G(y)·(y−z)>0 for every distinct y,z∈E.
This is strict supporting-plane separation, all orientations. Every x_i finite lies on wrong side of a supporting plane at p_{ij} for any finite j>i, since ℓ_{ij}·x_i>ℓ_{ij}·p_{ij}, hence G(p_{ij})·(x_i−p_{ij})>0.

The normal map is continuous on E. Indeed along a converging sequence of pairs, compact homeomorphism identifies the index limits. If smallest index stabilizes finite i, largest either stabilizes or tends to∞; trigonometric coefficients of F_{ij} converge to those of F_{i∞} by continuity in t_j, ε_i fixed. When both diverge, ε_i→0 and t_i,t_j→0, so coefficients converge to F_{∞∞}. Opposite signs separated. Normal denominators uniformly >1. This constructs continuous strictly supporting jets for every midpoint including all accumulation points, exactly the missing infinite-configuration issue.

## 3. Quantitative local separation away from the two double-limit points

We will not infer strict convexity from arbitrary smooth interpolation. We subtract a strictly convex compensator before using the convex extension theorem.

Let A={x∞,−x∞}. For y,z∈E set
r(y,z)=min_{a∈A} max{|y−a|,|z−a|}.
For s>0 put
m(s)=min(1, inf{δ(y,z)/|y−z|² : y,z∈E, y≠z, r(y,z)≥s}),
with inf empty = +∞. Then m(s)>0 and m(s) nondecreasing. Monotonicity immediate. To prove positivity, suppose ratios→0 for pairs with r≥s. By compactness pass to limits y*,z*. If distinct, δ positive by strict separation/continuity, contradiction. Thus y*=z*=p; r(p,p)≥s gives p∉A. If p is isolated in E, both eventually equal p, impossible. The only nonisolated points of P other than x∞ are p_{i∞} for fixed finite i, by compact pair homeomorphism; for −P use symmetry. Thus y=p_{ij}, z=p_{ik} eventually, with fixed i, j,k→∞ (allow index∞ itself), j≠k. This follows because the smaller index is eventually fixed i and the larger converges to∞. At such points,
δ(y,z)
 = [F_{ij}(t_j)−F_{ij}(t_k)]/[2ℓ_{ij}·p_{ij}]
 = L(t_k−t_j)[L(t_k−t_i)−ε_i]/[2ℓ_{ij}·p_{ij}].
Here L(t_k−t_i)−ε_i→L(t_i)−ε_i≥L(t_i)/2>0. The denominator positive and uniformly bounded above because coefficients continuous on compact domain. For |u|≤1/2, L(u)≥c u² for an absolute c>0 (Taylor or elementary sine bound). Also |y−z|≤ (Lip φ/2)|t_j−t_k| with Lip φ=√5. Therefore the ratio δ/|y−z|² has a positive lower bound for all sufficiently large j,k, depending only on i. Contradiction. This argument handles either ordered direction, and negative sign identical. Hence m(s)>0 for all s>0 even though m(s) may tend to0 as s↓0.

## 4. Strictly convex flat compensator and C¹ extension

Choose continuous nondecreasing η:[0,∞)→[0,1/4] with η(0)=0 and 0<η(s)≤m(s)/4 for every s>0. Existence elementary: for dyadic points 2^{-n} (n≥0) choose values a_n=2^{-n-4} m(2^{-n-1}), positive nonincreasing in n tending to0; linearly interpolate between adjacent nodes, extend constant above1. For s∈[2^{-n-1},2^{-n}], η(s)≤a_n≤m(s)/4; for s≥1 same. The explicit upper1/4 easily holds. The function may be very flat as s→0.

For each coordinate h=1,...,4 let A_h={a_h:a∈A}, namely {−1,1} for h=1,3 and {0} for h=2,4. Let ψ_h:R→R be the even C² function specified by
ψ_h(0)=ψ_h'(0)=0,    ψ_h''(v)=η(dist(v,A_h)).
The second derivative is continuous, even, nonnegative and positive except the at-most-two-point set A_h. Double integration therefore yields strict convexity (ψ_h' strictly increasing), evenness, and quadratic growth at infinity because η constant positive for dist≥1. Define
J(w)=Σ_{h=1}^4 ψ_h(w_h).
It is even, C², strictly convex, and coercive. For y≠z in E, put r=r(y,z)>0, and choose a∈A attaining min in r. The segment [y,z] lies in radius-r ball centered a, hence each coordinate value is within r of a_h∈A_h. Thus on this segment the operator norm of D²J is at most η(r). Taylor integral yields
0≤J(z)−J(y)−∇J(y)·(z−y)≤(1/2)η(r)|z−y|²
≤δ(y,z)/8,
by definition of m(r). In particular the residual 1-jet on E given by
f(y)=1−J(y),    W(y)=G(y)−∇J(y)
satisfies, for y≠z,
f(z)−f(y)−W(y)·(z−y)
 =δ(y,z)−[J(z)−J(y)−∇J(y)·(z−y)]>0.
Also W continuous on compact E and f even, W odd.

Invoke precisely Azagra–Mudarra, *Whitney extension theorems for convex functions of the classes C¹ and C^{1,ω}*, Proc. London Math. Soc. 114 (2017), 133–158, DOI10.1112/plms.12006, arXiv1507.03931 https://arxiv.org/pdf/1507.03931, physical p7 Theorem1.10. For arbitrary compact E⊂R^d and continuous gradient assignment W, a global C¹ convex function extending the value and gradient jet exists iff (C) f(z)≥f(y)+W(y)·(z−y), and (CW1) equality implies W(z)=W(y). Here strict inequality at distinct points verifies both directly; the theorem needs no convexity of E and no uniform positive curvature. Let U be such C¹ convex extension. Replacing it by (U(w)+U(−w))/2 preserves all values and gradients on E because f even, W odd, and makes U even. Then
H(w)=U(w)+J(w)
is globally C¹, strictly convex, even, coercive (U(w)≥U(0) by even convexity, J coercive). It satisfies H(y)=1 and ∇H(y)=G(y) on E.

Set K={w:H(w)≤1}. Since E is nonempty and centrally symmetric, strict convexity gives H(0)<1 by averaging y and−y. Thus K contains a neighborhood of0, is compact convex symmetric, and strictly convex: strict interpolation along any distinct two points of K gives H<1. Since H differentiable strictly convex even, its unique minimum is at0, and any vanishing gradient is a global minimum. So ∇H≠0 on level1. The implicit function theorem gives C¹ boundary exactly level1 (continuity, nonzero gradient). Its gauge defines a norm, smooth in normed-space sense, strict convexity inherited. More explicitly each nonzero ray meets level1 uniquely and supporting hyperplane there is unique, as implied by C¹ boundary.

Every distinct x_i,x_j of S has midpoint p_{ij}∈E with H=1, so unit norm. For each finite i choose a larger finite j; convex supporting inequality for H at p_{ij} gives
H(x_i)≥1+G(p_{ij})·(x_i−p_{ij})>1,
so x_i outside K (strictly greater norm1). The points x_i all distinct by first harmonic; countably infinite verified. The accumulation x∞ lies level1 but intentionally excluded from S. This completes exact Conjecture1.

## 5. Attribution, failure mode and scope

Swanepoel's finite proof Theorem5 uses same moment curve with ε_i=0, but that tied-support normal at p_{i∞} would also support x∞ itself; no strictly convex body can realize both points on that supporting hyperplane. Our strict ranking perturbation separates the two permitted top ordinates, is compatible with all countable limits, and pushes each actual x_i outside the desired body. Strictly exposing normal continuity alone gives merely convex C¹ interpolation via Azagra–Mudarra; subtracting the explicitly constructed flat strictly convex J with strict residual compatibility is needed to ensure the final body strictly convex. The proof does not assert C² boundary, positive curvature, or C∞ norm. In particular no inference from finite approximants without preserving strictness. Source's use of smooth means unique tangent hyperplane of a norm sphere, so C¹ suffices. This is affirmative exact named Conjecture1, not Conjecture2 (d+1 points in every Minkowski space). The latter remains outside scope. No public edits or external acceptance claims.