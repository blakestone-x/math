# Fixed connected finite-length chord host failure in a strictly convex analytic norm

December 28, 2026. Two independent internal mathematical/source reviews and director reconstruction passed. External review and novelty provisional. This is a stronger norm-regularity companion to the geometry lane's independent smooth flat-cap three-dimensional construction, and a contrast to the fixed compact Euclidean positive theorem. We reuse the geometry author's spiral gadget, but replace exact axial distance-flatness (impossible in a strictly convex norm) by a curved cone of exact zero transverse gradients, with cusp geometry that supports approximate planar rotations.

## 1. Theorem and source scope

There exists one strictly convex norm N on R^5, real analytic off zero, and a fixed compact path-connected K of positive finite one-dimensional Hausdorff measure, with continuous maps f_j:K→K, Y_j=f_j(K), such that

0< h_j=d_H(K,Y_j)→0,       d_GH(K,Y_j)/h_j→0.

The distance is ambient chord restriction N, not intrinsic path length. In fact put q_j=j+2, x_j=2^(-j²), r_j=x_j/q_j^6. The construction satisfies h_j≥c r_j/q_j and dis(f_j)≤C r_j/q_j² with fixed constants independent of j. As in the flat-cap companion, finite sample pairs with one much denser than the other inherit the same failure. All norms on R^5 are equivalent, so K is doubling and bi-Lipschitz Euclidean-embeddable, even path connected and rectifiable in the sense of finite length. This norm is strictly convex (hence uniformly convex in the ordinary finite-dimensional Banach-space sense); it is not strongly convex with positive quadratic curvature everywhere. No claim of failure for strongly convex norms, smooth embedded manifold hosts, arbitrary intrinsic metrics or entire normed vector-space hosts.

Primary source Adams–Frick–Majhi–McBride, *Hausdorff vs Gromov–Hausdorff distances*, arXiv:2309.16648v5, https://arxiv.org/html/2309.16648v5 §9 Q4 asks broader suitable metric hosts; Q3 concerns Euclidean embedded manifolds. Brahme–Ott arXiv:2610.40286v1 already resolved the original Euclidean positive-reach Q3 and gave other geometry statements; fixed-host arbitrary compact Euclidean chord positive result is our same-program antecedent. This manuscript supplies a precise negative statement for strictly convex smooth ambient normed chord hosts, not a first disproof of positivity for arbitrary compact metric hosts or resolution of all Q4.

Mandatory earlier prior: He WRS-P006794-v1 https://worldresearchstate.com/research/papers/WRS-P006794/v/1/ fixed finite-length intrinsic-tree counterexample and general packing modulus, distinct because no fixed finite-dimensional normed chord metric; WRS-P004111-v1 https://worldresearchstate.com/research/papers/WRS-P004111/v/1/ varying Euclidean manifolds with fixed reach and no dimension/reach-only constant; WRS-P005649-v1 and Adams et al arXiv:2607.18447 positive whole-space normed bounds, distinct from compact subsets. Our [smooth flat-cap three-dimensional predecessor](Smooth-Norm-Chord-Counterexample.md) proves smooth but nonstrictly convex norm failure in dimension3 by flat cap and planar spiral; we adopt its spiral unchanged. The new conclusion removes the flat cap, at the price of dimension5. The exact-source and broad-GH direct WRS gates in antecedent audit, direct Diderot source-ID searches, and current indexed queries for strict convex norm fixed compact chord counterexample found no matching strict-convex example. Priority remains provisional, no exhaustive claim. Geometry author credited for spiral and flat-cap precursor.

## 2. Explicit analytic strictly convex norm

Write coordinates (x,u,v) in R×R²×R², with standard Euclidean sizes |u|,|v|. Let A=1000 and define polynomial

F(x,u,v)=x²+A|u|²+|v|⁴+x(u_1²v_1+u_2²v_2)+4|u|²|v|².

Let D={|x|≤2, |u|≤1, |v|≤2}, a convex compact cylinder in these coordinates, and B={p∈D:F(p)≤1}. B is centrally symmetric, since every displayed term is unchanged under simultaneous negation.

We verify convexity globally on D (no need for the polynomial to be convex on all of R^5). Write a∈R, b,c∈R² for a Hessian test vector. H_xx=2, H_uu=2A I+2x diag(v)+8|v|²I≥(2A−8)I, H_vv=4|v|²I+8vv^T+8|u|²I. H_xu=2(u_i v_i)_i, H_xv=(u_i²)_i, H_uv=2x diag(u)+16u v^T. Consequently, throughout D,

|2a H_xu·b|≤8|a||b|≤a²+16|b|²,
|2a H_xv·c|≤2|a||u|²|c|≤(1/2)a²+2|u|⁴|c|²,
|2 b^T H_uv c|≤72|u||b||c|≤324|b|²+4|u|²|c|².

The last inequality is (18|b|−2|u||c|)²≥0. Since |u|≤1, this gives

D²F[(a,b,c)]² ≥ (1/2)a²+(2A−348)|b|²+(4|v|²+2|u|²)|c|².

Here 2A−348>0. Thus F convex on D, and strictly convex along each nonconstant segment: if a or b nonzero the lower bound is strictly positive; otherwise c≠0 and |v|>0 except at most one segment parameter, making strict integrated convexity. B is therefore strictly convex once its boundary is verified interior to D.

Indeed |xΣu_i²v_i|≤4|u|² on D, so F≥x²+(A−4)|u|²+|v|⁴. Each portion of boundary of D has F>1 (respectively ≥4,≥996,≥16). Hence B contained in int D; B is compact, convex, centrally symmetric with interior containing zero. It has boundary exactly F=1 within D.

Write F=Q2+Q4 by homogeneous degrees 2 and 4. On F=1, Q4≥−4|u|²≥−4/(A−4). Radial derivative satisfies p·∇F(p)=2Q2+4Q4=2+2Q4≥2−8/(A−4)>0. Therefore ∇F nonzero on boundary and the gauge N(p)=inf{λ>0:p/λ∈B} is a strictly convex norm, real analytic off zero by analytic implicit function theorem applied to F(p/N(p))=1, since radial derivative nonzero. Standard uniqueness of positive radial boundary intersection follows convexity and interior origin. In particular N is C∞ off zero and ∇N is homogeneous of degree zero. No use of the polynomial sublevel outside D.

Two additional facts used below:
(i) N(0,0,v)=|v|, and N(x,0,v) depends only on x and |v|. This follows exactly by restricting B to u=0, where equation x²+|v|⁴≤1. Hence for fixed x, varying |v| changes N(x,0,v) by at most the radius difference, by reverse triangle and vertical section equality.
(ii) There exist constants 0<c≤C<∞ with c|p|≤N(p)≤C|p| (Euclidean |p|). The vertical gradient ∇_vN is Lipschitz on the unit Euclidean sphere, because N smooth off zero. In particular if |w−w0|≤ε|w0| with ε≤1/2 and ∇_vN(w0)=0, then |∇_vN(w)|≤C0 ε. Indeed normalized directions differ by at most 4ε, and sphere Lipschitz follows bounded derivative in a compact annulus and comparison of chord vs arc distance. The same bound with larger C0 and min cutoff is valid for all 0≤ε bounded, as gradient globally bounded off zero. At the axial vectors (x,0,0), x≠0, the vertical gradient is zero, directly from F.

## 3. Zero transverse-gradient cone with cusp

We need exact zero gradient along two vertical directions even though the norm is strictly convex. For w=(w1,w2) in the closed nonpositive quadrant, put L=−w1−w2 and assume L<1/8. Define U(w)∈R² by choosing nonnegative square roots

U_i(w)² = −4|w|² w_i/(1−8L).

Then S=|U|²=4|w|² L/(1−8L). For every x>0, let p=(x,xU(w),xw). The homogeneous degree-three vertical partial derivative of F satisfies

∂_{v_i}F(p)=4|v|²v_i+x u_i²+8|u|²v_i
=x³[4|w|²w_i+U_i²+8S w_i]=0.

In the last equality use 4|w|²+8S=4|w|²/(1−8L). Since ∂_v F is homogeneous degree3, it vanishes at radial normalization p/N(p), regardless of the mixed degrees in F itself. Differentiation of F(p/N(p))=1 gives, for any test direction h,

DN(p)[h]=∇F(p/N(p))·h / [∇F(p/N(p))·(p/N(p))].

Thus ∇_vN(p)=0 exactly. Also at −p gradient is opposite, hence zero. The set of these p plus origin is the relevant cone.

Uniform estimates for |w| small: |U(w)|≤C1|w|^(3/2) whenever L≤1/16, as follows directly from formula. In a sector with −w_i≥c1|w|, derivative DU(w)≤C2|w|^(1/2), by differentiating square root and denominator; explicit U_i=2|w| sqrt(−w_i)(1−8L)^−1/2. Along any fixed negative ray w=t b, b=(-2,-2), t≥0, one has |(d/dt)U(tb)|≤C3 sqrt(t), including the continuous derivative 0 at t=0, from this formula. All points of the construction stay in those sectors or at zero.

## 4. Planar spiral gadget

For integer q≥3 set T=q² and identify R² with C. Define p_q(t)=(1−t/T)e^(2πit/q), 0≤t≤T. This is injective (strictly decreasing radius), continuous and ends at zero. Let p_q^+(t)=p_q(min(t+1,T)). It is uniformly within 1/T of rotation of p_q(t) through angle 2π/q, so its Euclidean pairwise distance distortion is ≤2/T. Its radial change is at most 1/T. Its actual displacement |p_q^+(t)−p_q(t)|≤2π/q+1/q², by rotation plus residual. The length of the curve ≤1+2πq.

Its image p_q([1,T]) stays at least 1/(2q) away from p_q(0)=1: for t≥q/2 radius deficit at least 1/(2q); for 1≤t≤q/2, r=1−t/q²>1/2 and angle θ∈[2π/q,π], so squared distance=(1−r)²+4r sin²(θ/2)≥2 sin²(π/q)≥8/q². This is the geometric predecessor's gadget, explicitly credited.

## 5. Fixed host: spirals on a plateau backbone

For all integers j≥1 let q_j=j+2, x_j=2^(-j²), r_j=x_j/q_j^6 and L_j=r_j q_j²=x_j/q_j^4. Use b=(-2,-2). At axial location x_j define branch points parametrized by t∈[0,q_j²]:

v_j(t)=r_j(b+p_{q_j}(t)),
P_j(t)=(x_j, x_j U(v_j(t)/x_j), v_j(t)).

Their vertical coordinates always have both components strictly negative; |v_j|≤(2sqrt2+1)r_j<4r_j. Along all points L(w)=−w1−w2≤6r_j/x_j≤6/729<1/16. They lie in zero-gradient cone §3. Horizontal u magnitude uniformly O(x_j (r_j/x_j)^(3/2))=O(r_j/q_j³). The derivative sector bound and spiral length show Euclidean branch length O(r_j q_j), since u changes along branch with derivative relative to v O((r_j/x_j)^1/2)=O(q_j^-3). Thus sum of branch lengths finite.

Define continuous backbone parametrized by x∈[0,1]. The intervals J_j=[x_j−2L_j,x_j+2L_j] are disjoint and strictly within (0,1), because 2L_j/x_j≤2/81 and x_{j+1}/x_j=2^(-2j−1)≤1/8. Let ψ_j(x)=1 on |x−x_j|≤L_j, decrease linearly to 0 on L_j≤|x−x_j|≤2L_j, and zero outside J_j. V(x)=Σ_j r_j b ψ_j(x), a continuous function, only one term nonzero at every x, and V(0)=0. Set

P(x)=(x,x U(V(x)/x),V(x)) for x>0, and P(0)=0.

On J_j we have x≥(1−2/81)x_j, |V|≤3r_j and sum of −coordinates of V/x≤4r_j/[(1−2/81)x_j]<1/16. So cone definition applies. All backbone points ∇_vN=0 when nonzero. The zero at x=0 follows tail convergence; U continuous and estimates ensure P continuous there.

Backbone length finite: total variation of V bounded by 2|b|Σ_j r_j. On each J_j, V/x=t(x)b with t=r_j ψ_j(x)/x. On each smooth piece derivative of x U(tb) equals U(tb)+x(dU(tb)/dt)t'. Bound |U(tb)|≤C(r_j/x_j)^(3/2), x|t'|≤C(|V'|+r_j/x_j) (fixed b absorbed), and |dU/dt|≤C(r_j/x_j)^1/2. Integrating over J_j gives O[(r_j/x_j)^1/2(r_j+|J_j|r_j/x_j)]≤Cr_j/q_j³, using |J_j|≤x_j. At the finite piecewise-linear corners use absolute continuity piecewise; at zero continuity and summable variations extend to whole interval by concatenation, hence total length finite. Outside J_j, backbone exactly axial. In particular it is rectifiable and length≥1 in Euclidean metric.

Finally K=P([0,1])∪ ⋃_{j≥1} P_j([0,q_j²]). Branch P_j joins backbone at unique center P_j(q_j²)=P(x_j), because V(x_j)=r_j b. Axis x coordinate ensures no other intersections with backbone or distinct branches. Branch tail converges uniformly to origin, so union compact; path-connected since each branch attaches backbone. Positive finite H¹ under norm N follows equivalence, lower bound from axial projection of backbone, upper bound by sum of lengths. Doubling since subset of finite-dimensional normed space.

Define f_j to map P_j(t)→P_j(min(t+1,q_j²)) and fix every other point. It agrees with identity at attachment center. Continuous by compact branch parametrization, separation from other branches for fixed j, and continuity at center and origin. Its image Y_j is compact, with branch j replaced by terminal spiral.

## 6. Distortion estimates, all pairs

All constants below uniform in j. For concision q=q_j, r=r_j, x0=x_j. A moved point p=P_j(t), p'=f_j(p) has equal x coordinate, Δu=O(r/q³) from uniform u bound, Δv=O(r/q) by planar displacement. Also ||p||₂=O(x0); all branch and associated backbone bump points in J_i have Euclidean magnitude comparable to x_i uniformly (axial coordinate comparable, remaining coordinates O(r_i)). Any segment p_s=p+s(p'−p) has same x0 and small transverse coordinates, though it need not lie in the cone.

Case A, both points in branch j. For two same axial branch points N(p−z) differs from |v(p)−v(z)| by at most C|u(p)−u(z)|=O(r/q³), by reverse triangle and vertical-plane norm identity. Similarly after shift. The planar spiral distortion ≤2r/q² gives total O(r/q²).

Case B, one moved branch point p and stationary backbone point y on the central plateau |x(y)−x0|≤L_j. Its vertical coordinate is r b exactly. Its horizontal u magnitude also O(r/q³). Thus each of N(p−y), N(p'−y) differs by O(r/q³) from N(x0−x(y),0,v(p)−r b) or N(x0−x(y),0,v(p')−r b). By axial/vertical rotational identity §2(i), their difference at fixed x is at most ||v(p)−r b|−|v(p')−r b||≤r/q². Total O(r/q²). This includes attachment center.

Case C, stationary backbone with V(x(y))=0 and outside central plateau, or stationary backbone within taper of J_j outside plateau. Now |x0−x(y)|≥L_j. All its transverse coordinates either zero or O(r) (and u=O(r/q³)). For w_s=p_s−y, compare to nonzero axial vector w0=(x0−x(y),0,0). Relative Euclidean error ≤C r/L_j=C/q². By vertical-gradient sphere estimate §2(ii), uniformly s∈[0,1], |∇_vN(w_s)|≤C'/q². For sufficiently large j relative error≤1/2; finitely many remaining j absorbed in constant since smooth gradient bounded globally. Axial difference is nonzero throughout segment, so mean value along segment applies:

|N(p'−y)−N(p−y)|≤C|Δu|+sup_s|∇_vN(w_s)| |Δv|=O(r/q³).

Case D, stationary point y belongs to different branch i or to backbone bump J_i, i≠j. All these y sit in zero-gradient cone. Their axial locations differ from x0 by at least c max(x_i,x_j) for universal c>0 from 2L_i/x_i≤2/81 and successive x ratios≤1/8.

If i<j, then |p_s|≤C x_j and |y|≥c x_i. Compare w_s=p_s−y to −y, whose vertical gradient is zero. Relative error O(x_j/x_i)≤O(x_j/x_{j−1})=O(2^(−2j+1)), with i<j possible only j≥2. By smooth normalized gradient estimate, |∇_vN(w_s)|≤C 2^(−2j+1)=O(1/q). If relative error bound initially >1/2 for a finite number j, global gradient bound absorbs them. If i>j compare instead to p, whose gradient zero; relative error |p_s−y−p|/|p|≤C[(r/q)/x_j+x_i/x_j]≤C[q^−7+2^(−2j−1)] =O(1/q). Therefore in both cases, same mean value bound yields horizontal error O(r/q³) and vertical error O(r/q²). All segments nonzero due axial separation.

Case E, pairs both stationary unchanged. These cases exhaust pairs. In particular any point on boundary of a bump has V=0 and may be treated by C; representations at attachment center agree. We obtain dis(f_j)≤C r_j/q_j². Since graph correspondence is onto Y_j, d_GH(K,Y_j)≤(C/2)r_j/q_j².

## 7. Hole estimate and finite samples

Initial point P_j(0) is absent from Y_j (spiral remains injective by vertical radius about rb). To terminal branch j its Euclidean vertical coordinate distance is ≥r_j/(2q_j), §4. To central plateau backbone vertical distance exactly r_j. To any backbone point outside plateau axial difference≥L_j (unless representing other branch, handled next). To any other branch the axial difference≥c max(x_i,x_j)≥c x_j. Thus all potential closest points are bounded away from initial point by at least c' r_j/q_j in N, since N≥c Euclidean distance and L_j≫r_j. Every missing point is at most Cr_j from retained attachment center, because vertical displacement ≤r_j and horizontal adjustment O(r_j/q_j³). Therefore c' r_j/q_j≤h_j≤C r_j, h_j→0, GH/h_j≤C'/q_j→0.

For ε_j=r_j/q_j³ choose finite ε_j-nets X_j⊂Y_j, Z_j⊂K. Then d_H(K,X_j)≥h_j and ≤h_j+ε_j, d_H(K,Z_j)≤ε_j, and GH(X_j,Z_j)≤GH(Y_j,K)+2ε_j by triangle and common-space inequality. Division by h_j proves GH(X_j,Z_j)/d_H(K,X_j)→0 and d_H(K,Z_j)/d_H(K,X_j)→0. Both samples finite, one arbitrarily denser relative to other.

This completes the mathematical candidate. Two independent mathematical reviews reconstructed the global Hessian/analytic norm, exact gradient cone, plateau and taper estimates, and cross-cluster uniformity; no substantive gap identified. No external submission, contact or peer-review claim.