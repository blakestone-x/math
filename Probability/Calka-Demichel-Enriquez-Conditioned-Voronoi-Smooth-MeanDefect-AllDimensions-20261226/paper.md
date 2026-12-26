# All-dimensional smooth conditioned Poisson–Voronoi cells: exact mean defect volume via a uniform flower-increment theorem

Mathematical companion, December 26, 2026; two independent internal cold mathematical and source audits passed. Primary source P. Calka, Y. Demichel and N. Enriquez, *The Poisson-Voronoi cell around an isolated nucleus*, arXiv1612.03029v1, §7.1 p43 https://arxiv.org/pdf/1612.03029#page=43, explicitly discusses higher-dimensional mean defect volume and says their planar osculating-circle method is unclear in higher dimension. Final planar paper *Large planar Poisson–Voronoi cells containing a given convex body*, Annales Henri Lebesgue4 (2021),711–757, DOI10.5802/ahl.86, Theorem1.1(i), Theorem1.3, Lemma3.1 and Eq2.3 are prior for d=2. Their void and normal-coordinate integration strategy is prior; preprint Lemma 3.1 (p. 8) also explicitly anticipates an analytical higher-dimensional extension. That suggested route is credited; the explicit anisotropic tangent quadratic computation, its uniformity, and resulting all-d constants are the present candidate. The preceding all-dimensional conditional nucleus theorem 14232B SHA8a4907fee3e8bb0c1a3fba31cf3ce33686aa92b6e65c8cf03c5a6db90e7924cf supplies the exact random-nucleus law and concentration, which we recall. Conventional exact source/author/higher-dimensional defect-volume searches yielded the planar source and adjacent typical-cell/large-inradius papers (Calka–Schreiber 2005, planar), not this precise all-dimensional prescribed-body defect formula. Live repo exact source ID, authors and defect-volume commit searches found no match. General random polytope local methods are relevant prior; comprehensive specialist gate incomplete, no first-priority claim. No facet count, variance or CLT asserted in this initial mean manuscript; no external edits.

## 1. Statement

Let d≥2 and K⊂R^d be a convex body with C² boundary and everywhere strictly positive principal curvatures. By compactness curvature radii and their reciprocals are bounded above and below by positive constants. At s∈∂K let n_s be outward unit normal, κ(s)>0 Gauss curvature (product of principal curvatures), dS surface area measure. Let h_x(u)=h_K(u)−x·u. For x∈int K, let C_{λ,x} denote the Voronoi cell of a fixed nucleus x added to an intensity-λ homogeneous PPP in R^d, conditioned to contain K.

Define

    p=(d+1)/2,  a_d=1/p=2/(d+1),
    D_x(s) = [2^((3d+1)/2) κ_(d−1)/(d+1)]
                    h_x(n_s)^(d−1) √κ(s).                      (1)

Then

    E[|C_{λ,x}|−|K|]
       ~ λ^(-a_d) Γ(1+a_d) ∫_{∂K} D_x(s)^(-a_d) dS(s),         (2)

and the rescaled expectation converges uniformly over x in any compact subset of int K. Here κ_j denotes volume of the j-dimensional unit ball, not Gauss curvature.

For an ordinary PPP of intensity λ on R^d conditioned on some Voronoi cell containing K, denote that unique cell C_λ and its random nucleus Z_λ. Let x_* be the unique nonlinear flower center, defined by

    ∫_{S^{d−1}} u (h_K(u)−x_*·u)^(d−1) dω(u)=0,               (3)

where dω surface area measure and x_*∈int K. Then

    E[|C_λ|−|K| | some cell contains K]
       ~ λ^(-a_d) Γ(1+a_d) ∫_{∂K} D_{x_*}(s)^(-a_d) dS(s).     (4)

The conditional notation refers to the underlying PPP event, not an additional conditioning of the already conditioned law. The d=2 specialization is exactly the prior CDE planar mean-area theorem, with x_* equal to the Steiner point. In d≥3 the appropriate anchor is (3), not in general the ordinary Steiner point or the proposed vector in the original preprint §7.1. No nonsmooth/polytopal theorem claimed here.

A related precise local consequence for fixed x is that the outward radial excess along the normal ray from s, namely H_{λ,x}(s)=sup{a≥0:s+a n_s∈C_{λ,x}}, obeys

    P(λ^a_d H_{λ,x}(s)>t) → exp(−D_x(s)t^p),  t≥0,             (5)

uniformly for s∈∂K, x in compact interior subsets and t in compact intervals. All positive moments converge with the explicit Weibull-type tail moment Γ(1+q/p)D_x(s)^(-q/p). This is a normal-ray intersection height, not a support-function defect (the latter maximizes over tangent contact positions).

## 2. Exact void formula for one exterior point

Write dω for unnormalized spherical area, so ∫ dω=dκ_d. For any compact convex C and fixed nucleus x, the forbidden region of other nuclei for the cell at x to contain C has radial extent 2(h_C(u)−x·u)_+ about x. This follows directly from the squared-distance comparison for y=x+ru:

    |y−q|²<|x−q|² iff 0<r<2(q−x)·u.

Maximizing over q∈C gives the radial formula. Its volume is

    Ψ_C(x) = (2^d/d) ∫ (h_C(u)−x·u)_+^d dω(u).               (6)

Boundary null by radial Fubini, even for exterior anchors. By independence of PPP restrictions to disjoint sets, the conditional process for fixed x and C_{λ,x}⊃K has no other nuclei in K's forbidden region and is an ordinary PPP on its complement. Thus for every p_0∉K,

    P(p_0∈C_{λ,x}) = exp(−λ Δ_x(p_0)),
    Δ_x(p_0)=Ψ_conv(K∪{p_0})(x)−Ψ_K(x)≥0.                     (7)

Consequently Tonelli gives exact mean defect volume

    E[|C_{λ,x}|−|K|]=∫_(R^d\K) exp(−λ Δ_x(p_0)) dp_0.        (8)

This is the dimensional version of CDE planar Eq2.3. It is valid for all fixed x, including exterior anchors, though (2)'s asymptotic is asserted only for interior ones. For x interior, h_x(u)>0 uniformly; if p_0=s+a n_s, define support increment

    δ_s,a(u)=[p_0·u−h_K(u)]_+.

Then (6) becomes

    Δ_x(s+a n_s)=(2^d/d)∫[(h_x(u)+δ_s,a(u))^d−h_x(u)^d]dω.   (9)

We will estimate the increment uniformly directly in direction space, not by an affine deformation of the Euclidean Voronoi model.

## 3. Uniform tangent support expansion and precise coefficient

For a C² strictly positively curved body, the Gauss map ∂K→S^{d−1} is a C¹ diffeomorphism and its inverse is C¹. The support function h_K is C² on the sphere; the positive definite symmetric operator

    R_s = ∇²_S h_K(n_s)+h_K(n_s)I on n_s^⊥

has eigenvalues equal to principal curvature radii at s. To see the identity, the inverse Gauss map is s(u)=h_K(u)u+∇_S h_K(u); differentiate tangentially and compare with the inverse of the differential of the Gauss map, whose eigenvalues are principal curvatures. Thus det R_s=1/κ(s). These differential-geometric facts follow with only C² boundary and positive curvature, no higher derivatives.

In local spherical coordinates u(w)=sqrt(1−|w|²)n_s+w, w∈n_s^⊥ small, set

    g_s(w)=h_K(u(w))−s·u(w).

We have g_s(0)=0 and first derivative zero, since the unique support point in normal n_s is s. The second derivative equals R_s: the tangential Hessian of the linear function s·u on the sphere is −(s·n_s)I and s·n_s=h_K(n_s). Taylor gives

    g_s(w)= (1/2) w^T R_s w + o(|w|²),                          (10)

uniformly over s∈∂K, by compactness and continuity of the Hessians in sphere charts (a finite atlas or rotation-covariant formulation gives the same uniformity). Eigenvalues of R_s lie in a compact positive interval. In particular for small |w| there are fixed c,C>0 such that c|w|²≤g_s(w)≤C|w|² uniformly.

For any direction u≠n_s, h_K(u)>s·u because s is smooth with unique normal. On the compact set of (s,u) bounded away from u=n_s this gap has a strictly positive minimum. Therefore, when a>0 small, δ_s,a can be positive only within a fixed local cap near n_s, and by local lower bound only for |w|≤C_0√a. There it satisfies

    δ_s,a(u(w))=[a sqrt(1−|w|²)−g_s(w)]_+.

Set w=√a v. On this bounded v-domain, uniformly in s,

    δ_s,a(u(√a v))/a → (1−(1/2)v^T R_s v)_+.                  (11)

The surface element in these coordinates is dw/sqrt(1−|w|²), so divided by a^((d−1)/2) it tends uniformly to dv on the integration cap. For x in a fixed compact L⊂int K, h_x is continuous jointly and uniformly bounded below by a positive number and above by a finite number. On the cap the expansion

    [(h_x+δ)^d−h_x^d]/a = d h_x(n_s)^(d−1) δ/a + o(1)

holds uniformly, from the polynomial identity, δ=O(a), and h_x(u)→h_x(n_s). Substitute into (9), use bounded domain of v, and obtain uniformly over s,x∈L,

    Δ_x(s+a n_s)/a^p
        → 2^d h_x(n_s)^(d−1) ∫_(n_s^⊥)(1−(1/2)v^T R_s v)_+ dv.

Diagonalize R_s and take z=R_s^(1/2) v/√2. The integral equals

    2^((d−1)/2) (det R_s)^(-1/2) ∫_(|z|≤1)(1−|z|²)dz
       = 2^((d−1)/2) √κ(s) [2κ_(d−1)/(d+1)].

This gives exactly (1). Notice the determinant comes from the true curvature-radii tensor, not an assumption that all radii are equal, and the affine change is solely inside a deterministic tangent integral. The spherical perturbation remains Euclidean. This is the higher-dimensional analogue of Lemma3.1 of the planar source.

## 4. Dominating bound for all normal distances

Fix L⊂int K compact as above. The limit D_x(s) is continuous strictly positive and uniformly bounded away from zero. Thus for a small a>0 we have Δ_x(s+a n_s)≥c a^p uniformly by the proven expansion, without relying on a pointwise asymptotic alone. For every a>0, δ_s,a(n_s)=a>0, so by continuity Δ_x(s+a n_s)>0 (the original supports are positive). Consequently on a compact positive a interval the ratio Δ/a^p has a uniform positive lower bound by continuity and compactness. Finally (6) applied to conv(K∪{p_0}) contains the entire forbidden ball B(p_0,|p_0−x|), so

    Δ_x(s+a n_s) ≥ κ_d|s+a n_s−x|^d−Ψ_K(x).

As x varies in L, s stays compact and Ψ_K(x) bounded, the RHS is ≥c a^d for all sufficiently large a uniformly. Since d≥p for every d≥1, these three ranges together give

    Δ_x(s+a n_s) ≥ c_L a^p    (a≥0,s∈∂K,x∈L).               (12)

This is the uniform global lower bound needed for dominated convergence even in the far exterior.

## 5. Integrating the exact pointwise inclusion law

Every p_0 outside K has unique closest point s∈∂K (metric projection onto a closed convex set), and p_0=s+a n_s with a=dist(p_0,K)>0. The normal-coordinate Jacobian is

    dp_0 = Π_(i=1)^(d−1)(1+a k_i(s)) da dS(s),                 (13)

where k_i are principal curvatures, by differentiation of the normal map on tangent directions. Positive curvatures ensure nonsingular derivative for all a≥0; uniqueness via convex projection gives global parametrization. Equation (8) becomes the corresponding integral over s,a. Substitute a=λ^(-1/p)t. For fixed t≥0, by (10)–(11) and their integrated limit, λΔ_x(s+λ^(-1/p)t n_s)→D_x(s)t^p uniformly over x∈L,s∈∂K, and product Jacobian→1 uniformly there. Equation (12) and bounded k_i imply for λ≥1 the integrand is dominated by

    exp(−c_L t^p)(1+C t)^(d−1),

integrable independent of x,s,λ. Truncate t at a fixed large value, use uniform convergence on the truncated interval (at t=0 trivially; uniform ratio limit on small a), then dominate the tails. We get uniformly on L

    λ^(1/p) E[|C_{λ,x}|−|K|]
       →∫_{∂K}∫_0∞ exp(−D_x(s)t^p)dt dS(s)
       = Γ(1+1/p)∫ D_x(s)^(-1/p)dS(s).

This proves (2). For each normal ray, the cell convex and contains K, hence its intersection from s is a closed interval [0,H] possibly unbounded; (7) identifies P(H≥a). The distribution is continuous for a>0 by continuous Δ and tends to zero at infinity by (12), so strict/non-strict tails coincide there. Scale to prove (5); all q>0 moments from q∫ t^(q−1)P(H>t)dt via (12), yielding Γ(1+q/p) D^(-q/p).

For d=2, κ_1=2, κ(s)=1/r_s, D_x(s)=2^(9/2) h_x(n_s)/(3√r_s). This is precisely their expanded flower increment constant 4 × Lemma3.1(i). Then Γ(5/3)D^(-2/3)=(2/3)Γ(2/3) 2^(-3)3^(2/3) r_s^(1/3)h_x(n_s)^(-2/3)=2^(-2)3^(-1/3)Γ(2/3)r_s^(1/3)h_x(n_s)^(-2/3), matching CDE. No new d2 coefficient.

## 6. Mixing over the conditional nucleus

The preceding all-dimensional nucleus theorem gives exact anchor density proportional to e^(-λ Ψ_K(x)). It has unique minimizer x_*∈int K solving (3), global strong convexity Ψ_K(x)−Ψ_K(x_*)≥c_K|x−x_*|², and Laplace normalizer asymptotic c'_K λ^(-d/2)e^(-λ Ψ_K(x_*)). Conditional on anchor x the other points are a PPP on the complement of K's forbidden region. These facts follow by Mecke and flower convexity as detailed there.

We need control also for anchors outside L. For any x∈R^d, Ψ_K(x)≤C_K(1+|x|)^d by (6) and boundedness of K. From (7) and the expanded ball from p_0,

    Δ_x(p_0) ≥ κ_d|p_0−x|^d−Ψ_K(x).

Thus outside a ball of radius A_K(1+|x|) about x we have Δ≥c|p_0−x|^d, with A_K chosen large enough independently of x. Inside that ball use exp(−λΔ)≤1 because the forbidden volume increment is nonnegative. Equation (8) therefore gives the coarse uniform estimate

    E[|C_{λ,x}|−|K|]≤ C_K(1+|x|)^d,       λ≥1,x∈R^d.          (14)

The tail outside the ball is at most ∫_{R^d}e^(−c|z|^d)dz. This estimate avoids assuming the conditional anchor always lies inside K, which is false at finite λ.

Take a small closed ball L around x_* contained in int K. By global quadratic domination and Laplace normalizer, for every fixed q≥0 the conditional expectation of (1+|Z_λ|)^q1_{Z_λ∉L} is exponentially small in λ (a polynomial prefactor is absorbed in the exponential). Even after scaling by λ^a_d, (14) makes exterior-anchor contributions negligible. On L, uniform convergence in (2) and continuity of C(x)=Γ(1+a_d)∫D_x(s)^(-a_d)dS imply λ^a_d E(defect volume|Z_λ=x)→C(x) uniformly, and Z_λ→x_* in probability under the conditioning. Integrate over x to get C(x_*), proving (4).

This addresses the source higher-dimensional mean defect-volume question for C² positive-curvature bodies, both fixed interior nucleus and random nucleus conditioned on a covering cell. The nonsmooth source cases, support-function defect (which differs from normal-ray height), and mean facet count require additional arguments and are not part of this manuscript.