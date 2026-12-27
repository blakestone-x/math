# Sharpness of square-root aconicity stability in every dimension

Candidate companion to exact square-root upper theorem:
 Tanganelli-Castrillon-Gruenbaum-Aconicity-AllDimensions-Exact-SquareRoot-Stability-OppositeAnchor-UnionBrunnMinkowski-VirtualApex-Companion-20261228.md
 16334 UTF-8 bytes, SHA256 b354a20701102d42d3d90ccac3cae813beb2af25408da15022ac3f19a484b30e.

Same source Tanganelli Castrillón, *An improved stability result for Grünbaum's inequality*, arXiv2410.12072v3 p2 Theorem1.2, published JGA35(9) (2025) Art.248 DOI10.1007/s12220-025-02079-0. Source compares prior Groemer exponent 1/(2n²) and revised 1/(2n); it does not claim sharpness. The current source and aconicity/sharpness searches returned these prior upper exponents, no directly overlapping lower family found; priority provisional. This companion proves the optimal exponent for the very same unrestricted aconicity, not a restricted parallel-base distance and not a new named problem count.

## Result

For every fixed n≥2 there are compact convex bodies K_t, t↓0, and centroid halfspaces H_t⁺ such that their Grünbaum deficits δ_t satisfy δ_t=O_n(t²), while aconicity A(K_t)≥c_n t for small t. Therefore no bound A(K)≤C_n δ^α can hold uniformly for α>1/2. Combined with the parent square-root theorem after independent review, this proves the optimal exponent precisely 1/2, and even δ_t asymptotically comparable to t² for this family (no leading constant asserted).

## Family and quadratic deficit

Let q=n−1. In coordinates (x,y)∈R×R^q, take the fixed cone
K0={(x,y):0≤x≤1, |y|≤1−x}
with base unit q-ball at x=0 and apex (1,0). For t>0 set
K_t=K0∩{x≥t|y|²}.
This is compact convex as intersection with the epigraph of convex graph t|y|² (using x as vertical coordinate), with positive volume for small t and symmetric in y. The portion removed lies in 0≤x<t, since |y|≤1. Let V0=|K0|=κ_q/n, M_t=|K0\K_t|=O(t), and T_t=∫_{K0\K_t}x dx=O(t²). Indeed the removed region's cross-sectional area uniformly bounded by κ_q and x≤t. The centroid x-coordinate of K0 is c0=1/(n+1), by density κ_q(1−x)^q. The centroid of K_t has y=0 by symmetry and x
c_t=(V0 c0−T_t)/(V0−M_t)=c0+c0 M_t/V0+O(t²).
For small t, c_t>t. Thus the centroid cut H_t⁺={x≥c_t} of K_t has exactly the same upper cap as K0:
|K_t∩H_t⁺|=V0(1−c_t)^n.
With q_n=(n/(n+1))^n=(1−c0)^n, expand
|K_t∩H_t⁺|/|K_t| =
(1−c_t)^n /(1−M_t/V0)
=q_n−n(1−c0)^(n−1)c0 M_t/V0 + q_n M_t/V0 + O(t²)
=q_n+O(t²),
since n c0/(1−c0)=1. Grünbaum ensures δ_t≥0. This cancellation uses the particular centroid cut and arbitrary small base-layer removal; no assumed smooth shape derivative.

## Uniform lower bound against all cones, including arbitrary orientations and apices

We first justify compactness rigorously. If compact convex bodies C_j satisfy |C_j△K0|→0, then every fixed compact subset P of int K0 eventually lies in C_j. Otherwise choose z_j∈P outside C_j, separate by a hyperplane through z_j with C_j on one side. Since P positive distance from boundary K0, a fixed-radius ball around z_j lies in K0; at least half excluded by hyperplane, contradicting volume convergence. In particular C_j contains a fixed interior ball B(z,r) eventually. If C_j contains any w_j with |w_j−z|→∞, its volume is at least the convex hull of w_j and the q-disk of radius r in the hyperplane perpendicular to w_j−z through z, i.e. κ_q r^q |w_j−z|/n→∞, contradicting |C_j|→V0. Thus all C_j uniformly bounded. Blaschke selection gives a Hausdorff-converging subsequence with compact convex full-dimensional limit (common interior ball). Hausdorff convergence of convex bodies here implies volume convergence in symmetric difference: indicators converge at every point off the limit boundary, using support separation for exterior points and compact interior containment for interior points, and boundary measure zero. Thus the limit must equal K0, because equality a.e. of two full-dimensional closed convex bodies implies equality (each is closure of its interior). This argument shows whole sequence Hausdorff converges.

Suppose contrary to the claimed bound there exist t_j↓0 and cones C_j with |K_{t_j}△C_j|/t_j→0. Such a sequence would exist if liminf A(K_t)/t=0 by choosing approximating cones to the infimum, since volumes bounded. Then |C_j△K0|≤|C_j△K_t|+M_t→0, so compactness just proved applies. We show that for all sufficiently large j along a subsequence, the lower x-boundary of C_j above every y in fixed central disk D={|y|≤1/2} is a single affine function ℓ_j(y), irrespective of cone chosen.

For n≥3 write C_j=conv(v_j,B_j), B_j compact convex of dimension n−1 in a supporting hyperplane P_j, v_j outside P_j. (Degenerate volume-zero cones cannot approximate K0.) All v_j,B_j uniformly bounded. Extract a subsequence with v_j→v, B_j→B Hausdorff, and supporting hyperplanes P_j→P via unit normal and bounded offsets. Then B⊂P and K0=conv(v,B) by Hausdorff continuity of convex hull. Since K0 has nonempty interior, dim B=n−1 and v∉P. Consequently P supports K0 and its face in P equals B.

The only supporting face of K0 of dimension n−1 is its horizontal base. To check this directly, a general linear functional α x+u·y has support value at fixed x equal to α x+|u|(1−x), affine in x. If u≠0 its maximizing y at each x<1 is uniquely (1−x)u/|u|; the full maximizer set is a single point or their one-dimensional apex-to-base segment. Since n−1≥2 this is not a facet. If u=0 the maximizer is the base x=0 or apex x=1, so only base has required dimension. Thus P={x=0}, B=unit q-ball at x=0 and v=(1,0) (the unique point of maximally positive x). The last follows also because all base points x=0 and maximum x of the convex hull is x(v). To reach K0 maximum, v x=1 hence v apex.

For large j along subsequence, P_j are graphs x=ℓ_j(y) of affine functions and v_j on their strictly upper side. The y-projections of B_j converge Hausdorff to unit q-ball. Therefore they contain D for all sufficiently large j: if a point of D were excluded, support separation would give a unit direction whose support value of projected B_j is <1/2, contradicting uniform support-function convergence to 1. For every y∈D, the point (ℓ_j(y),y) belongs to B_j and all C_j points lie on or above P_j, so lower fiber endpoint is precisely ℓ_j(y). Moreover every (x=1/4,y∈D) is in a fixed compact subset of int K0 (since 1/2<3/4), hence in C_j eventually by the earlier compactness argument.

For n=2 cones are triangles, even if one chooses any of their three edges as nominal base. Hausdorff convergence to K0 triangle forces, on a subsequence, their three vertices to converge after relabeling to the three vertices of K0: bounded triples have convergent subsequence, convex hull convergence gives K0, and its three extreme points must occur among three limit vertices. Thus the edge connecting the two near-original base endpoints has y-projection containing D=[−1/2,1/2] and its line is a lower supporting line for large j (third vertex near apex). The same lower affine-fiber and common interior level statements follow. No assumption on which edge was declared as base.

For K_t itself with t small and y∈D, the point x=1/4 belongs to K_t, the lower fiber endpoint is t|y|², and upper endpoint is 1−|y|. Both fibers of C_j and K_t are intervals containing x=1/4. Their one-dimensional symmetric difference is at least the absolute difference of their lower endpoints (regardless of upper endpoints). Fubini gives
|K_{t_j}△C_j| ≥ ∫_D |t_j|y|²−ℓ_j(y)|dy
= t_j ∫_D ||y|²−ℓ_j(y)/t_j|dy ≥ c_q t_j.
Here c_q=dist_{L¹(D)}(|y|², span{1,y_1,…,y_q})>0: affine functions form a finite-dimensional closed linear subspace of L¹(D), and |y|² not a.e. affine (continuous equality would force pointwise equality on the disk, impossible along an interior line segment). This holds for arbitrary affine coefficients including divergent after dividing by t_j. Contradiction to selected sequence proves positive liminf A(K_t)/t.

As |K_t|→V0>0, normalization does not affect lower order. Therefore δ_t=O(t²) and A(K_t)≥c t imply failure of every α>1/2, and parent theorem supplies matching upper exponent. This is an unrestricted lower bound over all geometric cones, not just parallel-base or fixed-apex ones. No novelty assertion before independent review.
