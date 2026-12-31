# Reversible Finsler extension of the metric halfspace-depth rigidity theorem

This companion is an application of the strict-cell norm characterization proved in *Exact Hilbert rigidity for anchored and free halfspace depth on arbitrary convex normed domains*. It extends Louvet–Paindaveine's Riemannian classification to complete reversible smooth strongly convex Finsler manifolds and explains the exact local obstruction.

## Theorem
Let (M,F) be a connected smooth finite-dimensional reversible Finsler manifold without boundary, of positive dimension, with complete induced distance d. As usual F is smooth on the slit tangent bundle and its squared norm has positive definite fiber Hessian there; in particular each F_x is a strictly convex real norm. Define D_free and D_anch using the actual induced metric d and only sites in M, as in Louvet–Paindaveine arXiv:2612.28949v1 equations (1.1), (1.4). The following conditions are equivalent:
1. Anchored and free-site depths agree for every Borel probability on M at every x∈M.
2. For every p≠q in M and every midpoint m of any minimizing geodesic from p to q, the free-site depth at m of P=(δ_p+δ_q)/2 is positive.
3. Up to overall rescaling, M with d is isometric to Euclidean space, the real hyperbolic space, or the round sphere.

Moreover if F_x is not an inner-product norm at a given x∈M, every neighborhood of x contains a configuration of four sites p,q,a,b and a midpoint m of a minimizing geodesic from p to q with anchored depth 1/2 and free depth zero for their equally weighted two-point law. All five points can be taken arbitrarily close to x.

This does not assert a classification of nonreversible Finsler distances (which generally fail symmetry), arbitrary nonsmooth length metrics, or metrically singular spaces.

## 1. Robust witnesses in a tangent norm

Let N be a finite-dimensional norm not arising from an inner product. The companion norm lemma says that not all strict comparative cells U(a,b)={y:N(y−a)<N(y−b)} can be convex. Such cells are open. Open midpoint-convex sets are convex, as proved in the companion. Thus for some distinct a,b there exist p,q∈U(a,b), p≠q, with arithmetic midpoint m=(p+q)/2 outside U(a,b). Hence

N(p−a)<N(p−b), N(q−a)<N(q−b), N(m−b)≤N(m−a).

We can arrange strict inequality also in the last comparison. If equality holds, the common distance is positive because a≠b. Replace b by b'=m+(1−s)(b−m), with s>0 sufficiently small. The endpoint inequalities remain strict by continuity, b'≠a for small s, and N(m−b')=(1−s)N(m−b)<N(m−a). Rename b' as b. This gives a robust witness, with strict endpoint and midpoint comparisons. No differentiability of the norm is needed at this stage.

## 2. Uniform local metric blow-up

Fix x∈M. Choose smooth local coordinates sending x to 0 and use coordinate tangent identification. Write N(v)=F_x(v). We show that for any fixed R<∞,

sup_{|u|,|v|≤R} |ε^{-1}d(εu,εv)−N(u−v)| →0 as ε↓0, (2.1)

where coordinate points are identified with points in M and |·| is an auxiliary Euclidean norm.

Given δ∈(0,1), continuity of F in the basepoint uniformly on the compact N-unit sphere yields a coordinate ball B(0,r) on which

(1−δ)N(w)≤F_y(w)≤(1+δ)N(w)

for all tangent coordinate vectors w, by positive homogeneity, including w=0. Choose constants c,C>0 with c|w|≤N(w)≤C|w|. For εR<r/2 the straight coordinate segment from εu to εv is inside the ball and gives upper bound (1+δ)εN(u−v). Any curve from εu to εv staying in the coordinate ball has length at least (1−δ)εN(u−v), by integration and the triangle inequality for N. A curve that leaves the ball must first travel from εu to its boundary and already spend length at least (1−δ)c(r−εR), which is larger than (1+δ)ε(2CR) for all sufficiently small ε. Taking the infimum over piecewise smooth curves proves

(1−δ)N(u−v) ≤ ε^{-1}d(εu,εv) ≤ (1+δ)N(u−v)

uniformly for |u|,|v|≤R and sufficiently small ε. Let δ decrease to zero to get (2.1). This proof insulates local distances from possible global shortcuts.

Completeness of a finite-dimensional reversible Finsler manifold gives existence of minimizing geodesics, by the Finsler Hopf–Rinow theorem (equivalently local compactness and the complete length-space Hopf–Rinow theorem). Fix distinct tangent vectors p,q and for small ε choose any minimizing geodesic from εp to εq; write m_ε for its metric midpoint. We claim m_ε/ε→m=(p+q)/2 in coordinates.

Its distance from 0 is at most d(0,εp)+d(εp,εq)/2=O(ε), by the straight-segment upper bound. Using a fixed coordinate ball and the above lower Finsler-speed bound with, say, δ=1/2, any point at distance O(ε) from 0 is within the ball and has coordinate Euclidean norm O(ε): any curve leaving the ball spends a fixed positive length before doing so, while a curve remaining inside spends at least c|y|/2. Hence the midpoint coordinate divided by ε is bounded. For every subsequential limit m', equation (2.1), applied to the bounded rescaled endpoints and midpoints, and exact metric midpoint equalities give

N(m'−p)=N(q−m')=N(q−p)/2.

Strict convexity of N implies m'=(p+q)/2, since equality in the triangle inequality for the sum (m'−p)+(q−m') forces the nonzero summands to be positive scalar multiples, and their norms are equal. Thus every subsequential limit is the arithmetic midpoint and the claim follows. The argument applies to any choice of minimizing geodesic, without requiring a smooth choice or a priori uniqueness.

## 3. Local failure in the non-Euclidean Finsler case

If N=F_x is not an inner-product norm, take robust tangent witnesses from §1. At small ε use the coordinate points p_ε=εp, q_ε=εq, a_ε=εa, b_ε=εb. Let m_ε be any minimizing-geodesic midpoint of p_ε,q_ε. Uniform local metric convergence and m_ε/ε→m imply, for all sufficiently small ε,

d(p_ε,a_ε)<d(p_ε,b_ε), d(q_ε,a_ε)<d(q_ε,b_ε), d(m_ε,b_ε)<d(m_ε,a_ε).

Therefore the free halfspace H(b_ε,a_ε) contains m_ε and excludes both atoms, so D_free=0. At the metric midpoint, anchored depth is exactly 1/2: excluding both atoms would violate the triangle inequality because the sum of their distances to the midpoint is their mutual distance; challenging with p_ε excludes the atom p_ε, and cannot exclude both. All five coordinate points converge to x. This proves the local failure statement and (2) implies every F_x is an inner-product norm.

## 4. Global classification

If every tangent norm is induced by an inner product, the parallelogram law defines its unique inner product, and that inner product depends smoothly on x. Indeed in local coordinates the entries are g_ii(x)=F_x(e_i)^2 and, for i≠j,

g_ij(x)=(F_x(e_i+e_j)^2−F_x(e_i)^2−F_x(e_j)^2)/2,

with only nonzero constant coordinate tangent vectors appearing. Smoothness of F on the slit bundle gives smooth coefficients. The resulting Riemannian metric has exactly the Finsler length functional and d, and completeness is unchanged.

For completeness, condition (2) is strong enough to invoke the source's theorem literally. In any geodesic metric space, positivity at every midpoint of every equal two-point law implies that each strict cell U(a,b) is strongly geodesically convex. Fix any minimizing geodesic γ joining p,q∈U(a,b). If a midpoint of any subsegment of γ (whose endpoints lie in U) lies outside U, H(b,a) excludes both subsegment-endpoint atoms but contains that midpoint, contradicting (2). The inverse image γ^{-1}(U) is relatively open in [0,1] by continuity and is midpoint convex: each subsegment of a constant-speed minimizing geodesic is again minimizing and its arithmetic parameter midpoint is a metric midpoint. An open midpoint-convex subset of an interval is convex (the same dyadic argument using relative open intervals). More explicitly, for any t∈(0,1) pick t_0>0 and t_1<1 with t_0<t<t_1 and t_0,t_1 in the inverse image by openness at 0 and 1; then the usual open midpoint-convex argument within (0,1) gives t in the inverse image. Thus every γ is contained in U, proving strong geodesic convexity.

The actual source Louvet–Paindaveine arXiv:2612.28949v1, §S.3.2 Proposition S.3.2 and proof of Theorem 4.3, shows that strong geodesic convexity of all strict comparative cells on a complete connected smooth boundaryless Riemannian manifold implies, up to overall distance rescaling, that M is one of the three model spaces. This is the geometric source result we invoke, not reprove. Hence (2)⇒(3).

The source Theorem 4.1 gives universal equality on these three model spaces and equality is invariant under positive distance rescaling and isometry. Thus (3)⇒(1). Finally (1)⇒(2) because anchored depth at a midpoint is always one half. This completes the theorem.

## Prior and scope
The original metric depth definition (Dai–López-Pintado, as cited by Louvet–Paindaveine), the Riemannian rigidity theorem, the sufficiency on the three model spaces, the geodesic strict-cell reduction and the Finsler Hopf–Rinow theorem are all prior. The extension here uses the companion strict-cell norm rigidity and the robust tangent witness to eliminate non-Riemannian reversible strongly convex Finsler metrics. The smooth local norm blow-up is elementary and explicitly proved above. A direct title/author/Finsler halfspace-depth search produced the source and a separate Hilbert-geometry computational Tukey-depth talk (classical affine depth computation, not anchored/free metric equality); no exact Finsler classification was found. No new claim about the Riemannian classification itself.
