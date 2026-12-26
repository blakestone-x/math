# Optimal diameter-ball covers: unique flower center and counterexamples to the Steiner-center conjecture in every dimension d≥3

Mathematical manuscript, December 26, 2026. Two independent internal cold mathematical and source audits passed; priority remains provisional.

## 1. Source, prior, and scope

Yael Yankelevsky and Alfred M. Bruckstein, *On optimal disc covers and a new characterization of the Steiner center*, Computational Geometry 52 (2016), 1–8, DOI 10.1016/j.comgeo.2015.10.006, https://arxiv.org/abs/1312.0233, v2 PDF https://arxiv.org/pdf/1312.0233v2#page=13, journal author PDF https://freddy.cs.technion.ac.il/wp-content/uploads/2018/01/On-optimal-disc-covers-and-a-new-characterization.pdf#page=8. The exact objective is the volume of the union of balls with diameters from a common chosen point to each member of a finite point set. The convex hull is covered by this union, so minimizing its excess volume is the same as minimizing union volume. The planar Steiner-center identification is the authors' theorem; Section 4 (arXiv printed p.13, journal p.8) conjectures the same minimizer in higher dimensions, mentioning supporting numerical experiments in 3D.

The diameter-ball coverage itself is attributed to G. Elekes, *A geometric inequality and the complexity of computing volume*, Discrete Comput. Geom. 1 (1986), 289–292. Further, the radial support identity as an origin-containing flower is explicit prior: E. Milman, V. Milman, L. Rotem, *Reciprocals and Flowers in Convexity*, arXiv:1812.08709, https://arxiv.org/pdf/1812.08709#page=4, Definition 3 and Theorem 4, Example 5, with the stochastic-geometric Voronoi-flower interpretation in Remark 7. Their paper identifies the radial function of a flower with the support function of the generating body containing zero, and represents it as a union of diameter balls. Related flower study V. Milman and L. Rotem, *Novel view on classical convexity theory*, J. Math. Phys. Anal. Geom. 16 (2020), 291–311, DOI 10.15407/mag16.03.291. The general support-function formula for Steiner points and convexity tools are classical, not new. Calka–Demichel–Enriquez, arXiv:1612.03029 §5 Proposition 5.1 (published Ann. Henri Lebesgue 4 (2021) 711–757, DOI 10.5802/ahl.86), also establish the same planar unique flower-area minimum including outside anchors and study the conditional Poisson–Voronoi nucleus. Their preprint §7 raises a higher-dimensional analogue; its proposed vector as printed is not translation covariant for d>2. The actual nonlinear zero-gradient characterization below is compatible with translation and scaling. No claim of novelty for the planar theorem.

Targeted direct current primary, exact author/title/conjecture and diameter-ball/flower center minimizer searches, plus indexed specialist archive queries (aiXiv, Hexagon, EvidencePress, World Research), found the source, flower theory and related planar literature, but no equivalent higher-dimensional conjecture disproof. The source cites Kaiser–Morin 1994 general optimization characterizations; available indexed results did not expose that paper's full text, so stronger priority overlap cannot be ruled out. User's live repo search for 1312.0233 returned no indexed match both before work and immediately before freeze. Priority remains provisional. The proposed contribution is the exact all-dimension minimizing-center variational characterization and the all-d≥3 finite full-dimensional counterexample construction, not the old flower identity or the planar theorem.

## 2. Theorems

Let d≥2, let K be a compact convex set with nonempty interior in R^d, and write h=h_K for its support function. For a point x define

    F_K(x) = ⋃_{p∈K} closed B((p+x)/2, |p−x|/2).

If K=conv{p_1,...,p_N}, this is exactly the union of just those N balls. With σ uniform probability on S^{d−1}, κ_d the volume of the unit Euclidean ball, and s_+=max(s,0), one has

    |F_K(x)|/κ_d = V_K(x):=∫ (h(u)−x·u)_+^d dσ(u).

The function V_K on all R^d is continuous, strictly convex and coercive. Its unique minimizer x_*(K) lies in int K and is equivalently characterized by

    ∫ u (h(u)−x_*(K)·u)^{d−1} dσ(u)=0.

Thus the optimal diameter-ball cover center is uniquely specified by a nonlinear moment equation. For d=2 it is precisely the Steiner point s(K)=d∫ u h(u)dσ(u), recovering the source planar theorem, and for centrally symmetric K in any dimension it is the center of symmetry. In general for every integer d≥3 the Steiner point need not minimize the volume. There exist such counterexamples among C∞ positive-curvature convex bodies arbitrarily close to the unit ball, and hence also among finite full-dimensional polytopes, arbitrarily close to the ball. This directly disproves the source conjecture in each higher dimension.

### 3. Radial identity, minimizer and boundary exclusion

The ray starting at x in unit direction u meets the ball with diameter [x,p] up to precisely distance ((p−x)·u)_+, by expanding the defining squared distance inequality:

    |r u−(p−x)/2|²≤|p−x|²/4
        ⇔ r²−r (p−x)·u≤0.

Hence each ball contributes an initial ray segment, the union contributes the maximum of these lengths (attained by compactness of K), and the radial function relative to x is (h(u)−x·u)_+. For a finite generating set the support maximum is attained among its generators, so the union is exactly the finite source union, not a relaxation by adding more balls. The union is compact; its normalized volume is the stated radial integral by polar coordinates, since sphere surface measure is d κ_d σ. It contains K: for p∈K, the distance r=|p−x| along u=(p−x)/r (when nonzero) does not exceed the radial bound, because (p−x)·u=r. Thus the source's excess objective differs only by |K|, independent of x. This derivation agrees with the prior flower identity cited above; the positive part also treats anchors outside K.

The scalar function t↦t_+^d is convex and continuous for d≥2, strictly convex on [0,∞); for distinct real inputs with at least one positive, its strict Jensen inequality holds for every mixing weight in (0,1). Let x≠y in R^d. The set of directions with h(u)−x·u>0 is nonempty and open: take any p∈K different from x and u=(p−x)/|p−x|, which gives a strictly positive lower bound. The equality set (x−y)·u=0 has empty interior. Therefore some nonempty open spherical set has positive first input and distinct second input, giving strict Jensen inequality there. Integration proves strict convexity. Continuity is dominated convergence on bounded x-sets; coercivity follows by keeping any single p∈K, whose diameter ball has volume κ_d|x−p|^d/2^d. Consequently a unique global minimizer exists.

Differentiation under the integral (scalar t_+^d is C¹ for d≥2, uniformly bounded derivative on compact input sets) gives

    ∇V_K(x)=−d ∫ u (h(u)−x·u)_+^{d−1} dσ(u).

To show the minimizer lies strictly inside K, take x∉int K. There is a unit n with K−x in the closed halfspace n·z≤0. At a boundary x use a supporting normal; at an exterior x use the direction from closest point of K toward x, by convex projection. Let R_n(u)=u−2(n·u)n be reflection across n⊥. For u with n·u>0, every z∈K−x satisfies

    R_n(u)·z = u·z−2(n·u)(n·z) ≥ u·z.

Hence the support g=h_{K−x} satisfies g(R_n u)≥g(u). Moreover g(n)≤0 and g(−n)>0 since K−x is full-dimensional in that halfspace. Pairing directions in ∇V_K(x)·n gives

    ∇V_K(x)·n
      = d ∫_{u·n>0} (u·n)[g(R_nu)_+^{d−1}−g(u)_+^{d−1}] dσ(u)>0.

The integrand is nonnegative throughout and strictly positive near u=n by continuity and the strict support difference there. Thus −n is a descending direction; no boundary/exterior x minimizes V_K. At the interior minimizer h−x·u>0 for all u, so the positive part can be dropped. The gradient equation is necessary and sufficient by differentiable convexity; uniqueness follows as above. This establishes the actual unconstrained anchor optimization.

When d=2, the equation becomes ∫u h(u)dσ−∫u(x·u)dσ=0. Using ∫uu^T dσ=I/d gives x=s(K), the usual Steiner formula. Since the optimum is interior, this rederivation is consistent with the source theorem. For centrally symmetric K, reflection through its center preserves the union volume objective and strict convexity forces the minimizer to be that center; Steiner agrees by the same symmetry.

## 4. Exact analytic counterexamples in every integer d≥3

Let e be a fixed unit vector, t=u·e, and define the polynomials

    P_2(t)=t²−1/d,
    P_3(t)=t³−3t/(d+2),
    f(t)=P_2(t)+P_3(t).

Take h_ε(u)=1+ε f(t). For all small ε>0 this is the support of a C∞ positive-curvature convex body K_ε containing the origin. Indeed the standard sufficient support criterion ∇²_S h+h I positive definite holds by perturbation of the sphere; one can check explicitly that |f|≤3, |f'|≤6, |f''|≤8 on [-1,1] for all d≥3. The spherical Hessian satisfies

    ∇²_S f(t)=f''(t)∇_S t⊗∇_S t−t f'(t)I,

whose operator norm is ≤14; hence ∇²_S h_ε+h_ε I≥(1−17ε)I. Taking ε≤1/36 ensures positivity and h_ε≥1−3ε>0. For completeness the support criterion also follows by extending h homogeneously to R^d: its tangential Hessian is |x|^−1(∇²_S h+hI) and radial Hessian zero off the origin; along lines through the origin convexity follows from h(u)+h(−u)>0. Thus the positive homogeneous extension is convex, so is the support of a compact convex body. Its standard normal parametrization x(u)=h(u)u+∇_S h(u) has positive-definite tangent derivative and gives the smooth strictly convex positive-curvature body. The bounds on h place K_ε between (1−3ε)B and (1+3ε)B.

Let E denote expectation under σ. Rotational invariance implies E t²=1/d, E t⁴=3/[d(d+2)], E t⁶=15/[d(d+2)(d+4)]; these follow from the Beta(1/2,(d−1)/2) law of t² (or Gaussian spherical coordinates). By parity E tP_2=0 and E tP_3=E t⁴−3E t²/(d+2)=0. Orthogonal components of E[u h_ε(u)] vanish by reflection in planes containing e; its axial component E[t h_ε]=0. Thus the exact Steiner point is zero for every ε, not merely to first order.

But the optimal center equation at zero would require E[t h_ε^{d−1}]=0. Expand this polynomial in ε:

    E[t h_ε^{d−1}]
      = (d−1)(d−2) ε² E[t P_2 P_3] + O_d(ε³).

The constant and first-order terms vanish as above; E[tP_2²] and E[tP_3²] vanish by parity. Furthermore

    t P_2 = P_3 + (3/(d+2)−1/d)t,

so E[tP_2P_3]=E[P_3²] since E[tP_3]=0. Explicitly

    m_d := E[P_3²] = 6(d−1)/[d(d+2)²(d+4)] >0.

It follows that E[t h_ε^{d−1}]>0 for sufficiently small ε>0, for every d≥3. This proves ∇V_{K_ε}(0)·e<0 and zero (its Steiner point) is not the optimal center. In d=3 the expansion is exactly quadratic, no remainder. More generally a completely explicit ε range is available: set C_d=(d−1)(d−2)m_d and A_d=Σ_{j=3}^{d−1} binom(d−1,j)3^j (empty sum zero). For 0<ε≤1/36, the remaining terms have absolute value at most A_d ε³ by |t|≤1, |f|≤3, ε≤1. Choose ε also satisfying A_d ε≤C_d/2 if A_d>0. Then the axial moment is ≥(C_d/2)ε².

Optionally the displacement of the correct center can be computed to leading order in this same family. For small ε, near x=0 the support h_ε−x·u is uniformly positive. The vector G(ε,x)=E[u(h_ε−x·u)^{d−1}] is a polynomial, with G(0,0)=0 and ∂_x G(0,0)=−(d−1)I/d invertible. The finite-dimensional implicit function theorem produces the unique local zero, hence the global minimizer by convexity. Its first derivative in ε vanishes as E[u f]=0. Expanding this root with x=O_d(ε²) gives

    x_*(K_ε) = d(d−2)m_d ε² e+O_d(ε³).

This identifies the direction and leading nonzero displacement, without relying on numerical evaluation.

## 5. Finite point sets, not merely smooth-body examples

The conjecture is about finite point sets; the smooth body argument must be transferred to actual polytopes. Fix d≥3 and one of the explicit sufficiently small ε from step 4. Let K=K_ε. It is contained in 2B and contains (1−3ε)B. Take any finite δ-net {u_1,...,u_N} of the sphere in Euclidean distance and choose p_i∈K with p_i·u_i=h_K(u_i), attained by compactness (for this smooth body p_i=h(u_i)u_i+∇h(u_i) explicitly). Let P=conv{p_i}. Then for any u and net direction u_i at distance≤δ,

    0≤h_K(u)−h_P(u)≤h_K(u)−p_i·u
      ≤ |h_K(u)−h_K(u_i)|+|p_i·(u_i−u)| ≤4δ,

since h_K is 2-Lipschitz on the sphere and |p_i|≤2. This is an explicit construction and uniform support approximation. For δ small enough h_P≥1−3ε−4δ>1/2, so P contains the ball of radius 1/2 (support order) and is full-dimensional. Steiner continuity in this instance is quantitative:

    |s(P)−s(K)|≤d||h_P−h_K||∞≤4dδ.

Define h̃_P(u)=h_P(u)−s(P)·u. Since s(K)=0,

    ||h̃_P−h_K||∞≤4(d+1)δ.

Choose δ≤1/[16(d+1)]; then both supports in the axial moment comparison lie in [0,3] and h̃_P strictly positive (h_K≥1−3/36>3/4). Consequently the power difference is bounded by (d−1)3^{d−2} times the support difference. Thus

    |E[t h̃_P^{d−1}]−E[t h_K^{d−1}]|
      ≤4(d+1)(d−1)3^{d−2} δ.

Taking additionally δ<C_d ε²/[16(d+1)(d−1)3^{d−2}] makes this less than C_d ε²/4. By step 4 the moment at the actual polytope's Steiner point is strictly positive. Its actual gradient therefore has strictly negative axial component, and s(P) is not optimal. The union for P is exactly that of the finitely many specified p_i by the ray maximum argument, so this is a genuine counterexample in the source model.

For arbitrary closeness to the ball choose ε→0 and then sufficiently fine finite nets δ as above. No limiting-only violation is asserted: at each fixed ε and sufficiently small positive δ the finite P violates the conjecture strictly. If a rational vertex set is desired, one may perturb these finitely many points to nearby rational points; uniform support continuity, quantitative Steiner continuity, and strict gradient inequality preserve the violation for all sufficiently small perturbations, as does full-dimensionality. The main source counterexample needs no arithmetic restriction.

## 6. Limitations and significance

The theorem gives a complete existence and unique nonlinear variational characterization of the correct optimal anchor for every full-dimensional compact convex input and dimension d≥2, plus strict counterexamples to the original higher-dimensional Steiner-center conjecture even arbitrarily close to spheres and for finite sets. It does not assert every noncentrally symmetric body has a different optimum, nor provide a full classification of bodies where the two centers agree. The known planar result and known flower radial geometry are explicitly credited. No claim of first discovery, external acceptance, or software/hardware application is made. The unnumbered source conjecture in Section 4 is the target, not an unrelated covering or Steiner-network conjecture.
