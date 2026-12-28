# All-dimensional convexity of fixed-vertex solid-angle feasible regions; stronger reciprocal-convexity theorem

Two independent internal mathematical audits passed for this explicit source question, separate from the quadrilateral inradius conjecture. External review and novelty remain provisional.

Source: Nina Amenta, Marshall Bern, David Eppstein, *Optimal Point Placement for Mesh Smoothing*, J Algorithms 30 (1999)302–322, DOI10.1006/jagm.1998.0984, arXiv:cs/9809081v1 (1998), https://arxiv.org/pdf/cs/9809081 physical p9 §6 lines548–551. The paper proves convex feasible regions for solid angles measured at the moving vertex in arbitrary dimension and at fixed vertices of tetrahedra in R³, and explicitly leaves fixed-vertex higher-dimensional feasible-region convexity open. We prove it in every dimension d≥2 in the orientation-preserving admissible halfspace, with a stronger reciprocal convexity in projective coordinates. This is a direct application of the same paper's own Lemma3 (Borell–Brascamp–Lieb marginal concavity); BBL is classical and the proof's new ingredient is a different projective Cauchy representation, not first concavity result for Cauchy measures.

Priority provisional: live repo main8064e34c exact cs/9809081 zero, indexed conventional searches exact phrase "solid angles at fixed points" / higher-dimensional mesh smoothing convex feasible regions returned original and unrelated simplex angle literature, no same resolution. A recent arXiv2610.05883 *On solid angles and simplex shape measures* concerns comparison of minimum solid angle with fullness; not identified as this convex feasible region result, direct source comparison confirms Martin W. Licht, arXiv:2610.05883v1, §3 Lemmas 3.3–3.4, already uses the same gnomonic projection and spherical area density. That source concerns angle/fullness comparisons rather than the moving fixed-vertex feasible region. This gnomonic geometry and classical Borell–Brascamp–Lieb are prior; only the particular shifted-cone argument and reciprocal/perspective result are proposed as distinct. Direct WRS and Diderot source and alias searches found no matching resolution; priority remains provisional.

## Theorem
Fix a hyperplane H through the origin in R^d, d≥2, and any closed convex cone K⊂H with nonempty relative interior in H. For arbitrary v=(x,y) in the open halfspace above H, after orthonormal coordinates identify H=R^{d−1}×{0}, x∈R^{d−1}, y>0. Let C(v)=K+R_+ v, the convex cone obtained by adding one movable generating ray. Denote its solid angle at0 by ω(v)=surface measure of C(v)∩S^{d−1} (or normalized measure, which differs only by a positive constant).

Then ω(v) is quasiconcave on y>0; in fact:
 (i) ω((z,1))^{-1} is convex on all z∈R^{d−1};
 (ii) y/ω((x,y)) is convex jointly in (x,y) for y>0.
Consequently all superlevel feasible regions {v:ω(v)≥t,y>0} convex.

For a nondegenerate d-simplex with one vertex v movable and angle measured at another fixed vertex p, translate p to0. Its d−1 other fixed vectors span H and generate simplicial cone K of full relative dimension. Keeping simplex oriented amounts to keeping y>0 (other orientation by reflection). The solid angle at p is exactly ω(v−p), because tangent cone of simplex at p is C(v−p). Thus theorem resolves the precise fixed-vertex higher-dimensional question for every simplex. It even allows non-simplicial fixed cones. No fixed-volume or simultaneous moving vertices claim.

## Proof

1. Projectively normalize the ray. At height1 the cone C((x,y)) intersects in the set {(z+x/y,1):z∈K}. Indeed any point of cone is nonnegative multiple t(x,y)+k with k∈K×{0}; height1 fixes t=1/y, and k arbitrary. Every positive-height direction of C corresponds uniquely to this cross-section, and zero-height face has sphere surface measure zero (dimension at most d−2). Hence the upper-hemisphere gnomonic parametrization
 G(w)=(w,1)/sqrt(1+||w||²),  w∈R^{d−1}
maps x/y+K onto its spherical cone apart from equator.

The sphere area element of G is (1+||w||²)^(-d/2)dw. To verify, put R=sqrt(1+||w||²). Gram of differential is R^-2 I−R^-4 wwᵀ in dimension k=d−1. Its k−1 orthogonal-to-w eigenvalues R^-2 and radial eigenvalue R^-4 (at w=0 all equal1). Determinant R^(-2(k−1)−4)=R^-2d, square root R^-d. Therefore
 ω((x,y)) = J(x/y),  J(z)=∫_K f(z+w)dw,
 f(w)=(1+||w||²)^(-d/2).                                 (1)
The density integrable over R^{d−1} since tail radial integral O(∫_1∞ r^-2 dr), and strictly positive; K has nonempty interior, so 0<J(z)<∞, indeed ≤upper hemisphere measure. Thus reciprocal well defined.

2. Use BBL marginal theorem precisely as source Lemma3. For s<0, a positive function f is s-concave when f^s is convex, equivalently f((1−t)x+t y)≥[(1−t) f(x)^s+t f(y)^s]^{1/s}. Set s=−1/d. Then
 f(w)^s=sqrt(1+||w||²)=||(w,1)||_2
is convex by Euclidean triangle inequality. For each finite R>0 the integrand F(z,w)=f(z+w) is s-concave jointly on the convex domain R^{d−1}×(int_H K∩B(0,R)), since composition with affine map preserves convexity of the negative power. Marginal theorem for integrating over k=d−1 variables says the resulting positive marginal J_R(z)=∫_{K∩B_R} f(z+w) dw is s*=s/(1+ks)-concave. Here s=−1/d≥−1/k and 1+ks=1/d, giving s*=−1 exactly. Boundary of the full-dimensional convex K and sphere of radius R has Lebesgue measure zero, so the open-domain version of Lemma3 is sufficient. Since K is a cone with interior, each R>0 has positive volume interior. Hence J_R(z)^(-1) convex on all z. As R→∞, J_R(z)↑J(z) by monotone convergence, with 0<J(z)<∞ as above. Pointwise limit J_R^-1↓J^-1 preserves convexity by taking limits of each convexity inequality. This proves (i). Equivalently Cauchy measure in dimension d−1 is (−1)-concave, a classical BBL consequence, explicitly credited.

3. For y>0, y J(x/y)^(-1) is perspective transform of the convex function J^-1 and therefore convex: if (x_t,y_t)=(1−t)(x1,y1)+t(x2,y2), then x_t/y_t is convex combination of x1/y1 and x2/y2 with weights (1−t)y1/y_t and t y2/y_t. Multiply convexity inequality by y_t. By (1) this is claim(ii). For t0>0, ω(v)≥t0 iff y/ω(v)≤y/t0, a sublevel of a convex function minus linear function. Thus convexity. For t0≤0 full admissible halfspace. This also directly follows projective convexity of level sets of J, but perspective gives stronger result.

Angles normalized by |S^{d−1}| multiply reciprocal by positive constant, no change.

## Scope and mesh consequence
At y=0 simplex degenerates and cone contained in H, actual d-dimensional solid angle under full-dimensional solid-angle convention zero; interior angle limit as moving v approaches a fixed vector in H may have direction-dependent discontinuities. We state theorem on oriented NONDEGENERATE halfspace y>0, exactly where a simplex mesh must maintain orientation. No extension across both sides (their union is nonconvex) or continuity claim at degenerate boundary. Maximizing minimum fixed-vertex solid angle across adjacent simplices now has convex feasible regions by intersection of the proved sets, also include the source's already-established moving-vertex solid angle constraints. On compact admissible domains with evaluation/optimization oracle, source quasiconvex/GLP framework applies in fixed dimension. We do NOT claim exact constant-time algebraic decision primitives for arbitrary high-dimensional solid-angle integrals; this is a geometric resolution, not a new high-dimensional exact bit/time bound. The source's own BBL tool is classical; the specific shifted-cone expression makes the earlier unproved fixed-vertex case immediate and yields stronger reciprocal convexity, making the result useful beyond the geometric yes/no.

Independent reviewer checklist: cone cross-section, sphere Jacobian exponent d (not d−1), BBL parameter −1/d vs integrating dimension d−1 yields −1 exactly, monotone truncation and finite integral, perspective/halfspace orientation, source §6 literal and related prior. No computational evidence required.
