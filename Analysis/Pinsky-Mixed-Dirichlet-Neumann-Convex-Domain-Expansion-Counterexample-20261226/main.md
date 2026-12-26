# A convex expansion can increase the mixed Dirichlet–Neumann principal eigenvalue: all dimensions, and disk obstacles in dimensions two and three

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `69790b0164df8dfee4ec5b028cb403bb1881a9a86caed020bcb6a41cfd87670b`. 


Internally mathematically audited, 26 December 2026.

Ross G. Pinsky, *On domain monotonicity for the principal eigenvalue of the Laplacian with a mixed Dirichlet-Neumann boundary condition*, in *Geometry, spectral theory, groups, and dynamics*, Contemporary Mathematics 387, AMS (2005), 245–252, DOI 10.1090/conm/387/07245. Primary author-hosted PDF https://math-faculty.net.technion.ac.il/files/2021/05/On-domain-monotonicity-for-the-principal-eigenvalue-of-the-Laplacian.pdf, PDF pp.3–4: the named Open Problem asks for a triple A compactly inside a convex Ω1 contained in Ω2, such that the principal eigenvalue for −Δ/2 with Dirichlet inner boundary and Neumann outer boundary increases, or a proof that it never increases. The author suspects a counterexample; his preceding example is nonconvex, and his Theorem 1 establishes monotonicity with a concentric intervening-ball hypothesis.

We give such triples for every dimension d≥2, with all three domains smooth and strictly convex, Ω1 a ball, Ω2 an arbitrarily small outward smooth enlargement of Ω1, and both Ω1 and Ω2 uniformly positively curved. In d=2 and d=3, A itself can even be an off-center ball. The mechanism is a rigorous positive outer Hadamard shape derivative forced by narrow gaps between inner and outer boundaries. The inner obstacle is fixed during each shape deformation, and remains compactly contained in the smaller outer ball.

Priority screening: exact source DOI and author/title repository gate returned no same result before investment (Pinsky RSA work unrelated). Direct author site https://pinsky.net.technion.ac.il/papers/ confirms original publication. Focused conventional author/title/open-problem/mixed-domain-monotonicity/Hadamard/convex counterexample queries and indexed specialized archive-domain queries found original, related pure Neumann/Robin work, and no identical answer. Related pure Neumann convex-domain comparisons, and Robin exterior shape results, are not the fixed interior Dirichlet obstacle problem. Classical Hadamard shape derivative, trace compactness, convex smoothing, Hopf lemma credited, not claimed new individually. Priority is provisional, not externally accepted.

## 1. Precise setting and result

Let B=B_1(0)⊂R^d, d≥2. For smooth bounded Ω and smooth A with closure compactly inside Ω, write D=Ω\bar A. The variational principal eigenvalue of −Δ/2 with Dirichlet on ∂A and Neumann on ∂Ω is

    λ(Ω,A) = min { (1/2)∫_D |∇v|² / ∫_D v² :
                     v∈H¹(D), v|∂A=0, v≠0 }.                 (1)

For convex A compactly inside B, D is connected when d≥2: every point outside A has a strictly separating hyperplane and an escaping ray to the outer boundary avoiding A; a thin spherical collar disjoint from A is connected, so points can be joined through that collar. Classical compactness and the strong maximum principle yield a unique positive principal eigenfunction u up to normalization. It is smooth up to each separated smooth boundary, with positive trace on outer boundary (otherwise Hopf lemma contradicts the zero normal derivative). We normalize ∫_D u²=1.

Theorem. For each d≥2 there is a smooth strictly convex A with closure inside B, and for every sufficiently small positive t a smooth strictly convex Ω_t properly containing B, with Ω_t→B smoothly as t↓0, such that

    λ(Ω_t,A)>λ(B,A).                                         (2)

For d=2,3 we may choose A=B_{1/2−δ}(e_1/2) for all sufficiently small δ>0. In all dimensions a smooth strictly convex obstacle approaching a common spherical cap in the limit gives (2) for all sufficiently small separation parameters. This answers the source's exact named Open Problem affirmatively, strengthening its convexity requirement to all domains. We do not assert monotonicity failures for every possible A, nor concentric balls.

## 2. Shape derivative, proved via fixed-domain forms

Suppose Ω=B and A fixed as above. Let u and λ as in (1), ∫u²=1. For a smooth vector field V vanishing in a neighborhood of bar A, define a smooth deformation Φ_t with Φ_0=Id and ∂_tΦ_t|0=V. Write Ω_t=Φ_t(B) and D_t=Φ_t(D). Pull the quotient (1) back to the fixed space X={v∈H¹(D):v|∂A=0}. Denote energy form a_t(v,v) and mass m_t(v,v). The Jacobian formula gives at t=0

    a'_0(u,u)=∫_D [ (div V)|∇u|²/2 − ∇u·DV∇u ],
    m'_0(u,u)=∫_D (div V) u².                                (3)

Here DV is the derivative matrix, and dot multiplication uses the symmetric contraction so transpose convention is immaterial. Both form differences have uniformly bounded O(t) perturbations in the fixed H¹ norm; the first-order remainders are o(t) uniformly on bounded H¹ sets by smoothness and compact support.

For clarity, these formulas imply the principal eigenvalue derivative without any unproved analytic perturbation assertion. Comparing quotient of u gives λ_t≤λ+O(t). Uniform coercivity on X and form equivalence imply normalized positive minimizers v_t with m_t(v_t,v_t)=1 bounded in H¹, and comparing them in the t=0 quotient gives λ_t≥λ−O(t). Compactness, lower semicontinuity, and simplicity imply v_t→u in L² and weakly H¹; equality of limiting energy yields strong H¹. More precisely every subsequence has such a further subsequence, hence full convergence. With t>0 compare u in the t quotient for an upper derivative bound; compare v_t in the 0 quotient for a lower derivative bound. The uniform expansions and strong convergence give the common derivative a'_0(u,u)−λ m'_0(u,u). For example
a_t(v_t,v_t)−λ m_t(v_t,v_t)≥[a_t−a_0](v_t,v_t)−λ[m_t−m_0](v_t,v_t); dividing by t and using v_t→u proves the lower bound directly. Upper analogous.

The vector field
W=(|∇u|²/2−λu²)V−(V·∇u)∇u
has divergence equal to the integrand of a'_0−λm'_0: the second derivative terms cancel, and the terms involving ∆u+2λu vanish by the eigen-equation. On the inner boundary V=0; on the outer boundary ∂_νu=0. Divergence theorem therefore gives

    λ'_0 = (1/2)∫_{S^{d−1}}
          [ |∇_τu|² − 2λu² ] (V·ν) dσ.                     (4)

This is the usual Hadamard derivative in precisely the −Δ/2 convention. A positive point of the continuous function
    g=|∇_τu|²−2λu²                                           (5)
suffices: choose nonzero nonnegative smooth ψ supported in a neighborhood where g>0, and V with outer normal speed ψ, vanishing near A. Then λ'_0>0. We will construct A forcing such a point.

To ensure the enlargement itself strictly convex, choose a smooth nonnegative radial cutoff χ(r)=1 near r=1 and zero near r=0 and outside a bounded neighborhood, with its inner support above max_{x∈bar A}|x|. Consider
    F_t(x)=|x|²−1−2t χ(|x|) ψ(x/|x|), Ω_t={F_t<0}.
This is smooth at the origin by the cutoff. For all sufficiently small |t| its Hessian is positive definite uniformly (2I plus a bounded O(t) perturbation); the boundary is smooth because its gradient near the unit sphere remains nonzero. Near r=1 the boundary is the radial graph √(1+2tψ), whose velocity at zero is ψ. Its sublevel is bounded and strictly convex, indeed boundary second form positive definite. For t>0, F_t≤|x|²−1, so B⊂Ω_t and inclusion proper when ψ nonzero. Realize by a diffeomorphism rω↦[r+χ_0(r)(√(1+2tψ(ω))−1)]ω with χ_0=1 near the boundary, zero near A and 0, monotone in r for small t, fixing A. This has required V, proving (2) once (5) positive somewhere.

If desired, inclusion strictly away from every point can also be assured by adding a sufficiently small strictly positive constant to ψ: the integral in (4) stays positive by continuity, though g may have negative regions, and Ω_t then strictly contains the entire closed ball. This refinement is not necessary for the source's actual inclusion.

## 3. Uniform nonvanishing outer trace for near-contact obstacles

We set up a compactness lemma applicable to both constructions. Let A_0 be a smooth convex bounded open set inside B (its closure may meet S^{d−1}), with positive volume. Assume there is a fixed test ball K compactly in B\bar A_0 that is disjoint from all A_δ for sufficiently small δ, and assume the family A_δ has closure compactly inside B, is convex, and satisfies:

- every compact subset of A_0 eventually lies in A_δ;
- every compact set disjoint from bar A_0 eventually is disjoint from bar A_δ.

Both follow, for example, for A_δ=(1−δ)A_0 or nested balls converging in radius. Let u_δ be positive normalized eigenfunction, λ_δ. Fix nonzero f∈C_c^∞(K); quotient (1) gives a uniform upper bound λ_δ≤Λ<∞. Extend u_δ by zero through A_δ. This is an H¹(B) function with unchanged energy and mass, since the inner Dirichlet trace vanishes. Thus

    ||u_δ||²_{L²(B)}=1,  ∫_B |∇u_δ|²=2λ_δ≤2Λ.              (6)

We claim for some c_0>0 and all sufficiently small δ,

    ||u_δ||_{L²(S^{d−1})}≥c_0.                               (7)

Suppose not. Along δ_j↓0 the trace norms tend to zero. Rellich compactness yields subsequence u_j→u_0 strongly in L²(B), weakly in H¹(B); mass1, u_0≥0. Its trace is zero (weak bounded trace map suffices; strong compact trace also available). By eventual containment of compact subsets u_0=0 in A_0. Smooth boundary of A_0 has zero volume, so u_0 nonzero in B\bar A_0. Pass further subsequence λ_j→λ_*∈[0,Λ]. For any smooth test function in bar B supported a positive distance from bar A_0 the original variational identity gives after passing to limit

    (1/2)∫_B ∇u_0·∇f = λ_*∫_B u_0 f.                      (8)

This holds with tests touching the sphere, so u_0 satisfies the local Neumann condition on each open outer boundary patch disjoint from bar A_0. Interior elliptic and boundary Neumann regularity for smooth pieces imply u_0 smooth there, nonnegative and either positive or identically zero in every component by strong maximum principle (∆u_0=−2λ_*u_0≤0).

Take a point x in a component C where u_0>0. Since A_0 convex, there is a strict separating linear functional between x and compact bar A_0: e·x>sup_{bar A_0} e·z for some unit e. The ray x+se, s≥0 up to its first intersection y with the outer sphere, stays at a positive distance from bar A_0, and the endpoint y also has that property. Its interior segment lies in C. A sufficiently small smooth outer boundary patch at y, with its interior side, is disjoint from bar A_0 and connected to C. The solution is therefore positive on its interior side. It has zero trace there as shown above and zero outward normal derivative by (8), contradicting Hopf's boundary point lemma (positive nonconstant superharmonic solution with a boundary zero on smooth sphere). This proves (7). No convergence regularity through the touching point/cap is required.

If g_δ from (5) were nonpositive everywhere on the sphere, outer positivity and (6) would imply

    |∇_τ log u_δ| ≤ √(2λ_δ) ≤ √(2Λ).

The intrinsic diameter of the unit sphere is π, so
    min_S u_δ ≥ exp(−π√(2Λ)) max_S u_δ
               ≥ exp(−π√(2Λ)) c_0/√|S^{d−1}| = c_1>0.      (9)

We show this contradicts (6) for the near-contact geometries below. Hence for every sufficiently small δ there must be a point where g_δ>0. The constants may depend on fixed dimension and limiting obstacle, which is permitted. Notice that the proof of (7) did not presuppose a pointwise bound near the contact region.

## 4. Smooth strictly convex cap-contact construction in every d≥2

Take a smooth even convex regularization φ of |s| by convolution with nonnegative even smooth probability density supported on [−ε,ε], ε=1/10. It satisfies φ(s)=|s| for |s|≥ε (even kernel has mean zero), |s|≤φ(s)≤|s|+ε, and is C∞. Let

    a(x)=|x|²−1,  b(x)=|x−e_1|²−1/4,
    F(x)=(a(x)+b(x)+φ(a(x)−b(x)))/2,
    A_0={x:F(x)<0}.

F≥max(a,b), F≤max(a,b)+ε/2, hence A_0⊂B∩B_{1/2}(e_1). At x=(4/5)e_1 we have a=−9/25, b=−21/100 so F<0. Because a,b both have Hessian2I and their difference is affine, Hess F≥2I. The gradient cannot vanish at F=0: a critical point of convex F is a minimum, and F<0 somewhere. Thus A_0 smooth bounded strictly convex, with positive boundary second form. Its closure meets the sphere along an open spherical cap: if ω_1≥0.99 and .99≤r≤1 then
    a(rω)=r²−1≥−0.0199,
    b(rω)=(r−1)²+2r(1−ω_1)−1/4≤0.0001+0.02−0.25<−0.229.
Thus a−b>ε, F=a along this radial cap collar. In particular rω∈A_0 for .99<r<1 and ω_1≥.99, and ω∈∂A_0.

Let A_δ=(1−δ)A_0, 0<δ<.01. This preserves all smoothness/strict convexity, closure compactly inside B, and meets both eventual-compact-set assumptions in §3 by continuous dilation. A fixed left-half interior test ball, say centered at −e_1/2 of radius 1/8, avoids all A_δ. On the cap ω_1≥.99, the point (1−δ)ω lies on ∂A_δ and the interval r∈(1−δ,1) is disjoint from A_δ because A_δ⊂B_{1−δ}. If (9) held, Cauchy–Schwarz in the radial variable would give for every such ω
    ∫_{1−δ}^1 |∂_r u_δ(rω)|² r^{d−1}dr
     ≥ |u_δ(ω)−u_δ((1−δ)ω)|² / ∫_{1−δ}^1 r^{1−d}dr
     ≥ c_1² (1−δ)^{d−1}/δ.
The lower boundary value is zero by Dirichlet. Integrate over the cap, of fixed strictly positive spherical measure for each d. This gives total energy ≥C_d c_1²/δ→∞ as δ↓0, contradicting (6).

Consequently g_δ positive somewhere for all sufficiently small δ. Fix any such δ and apply §2 to this fixed A_δ to obtain (2) for all d≥2. No obstacle moves during the eigenvalue comparison.

## 5. The off-center ball obstacle in dimensions two and three

For d=2,3 we can simplify A_0=B_{1/2}(e_1/2), A_δ=B_{1/2−δ}(e_1/2). These are strictly convex balls with closure tangent in the limit but separated for δ>0. §3 applies unchanged, using the same left test ball. Let θ be angle of unit ω to e_1. For θ≤θ_0 with θ_0>0 sufficiently small and 0<δ≤1/8, the outward radial intersection with ∂A_δ is
    r_+(θ)= (1/2) cosθ + √( (1/2−δ)² − (1/4)sin²θ ).
The radicand is positive uniformly for such θ_0. Choose θ_0 small enough that r_+≥1/2. Along r∈(r_+,1), the segment lies outside the closed obstacle. Put R=1/2−δ≥3/8. Then
    1−r_+ = δ+(1/2)(1−cosθ)
                    + R−√(R²−(1/4)sin²θ)
          ≤ δ+C θ²
using 1−cosθ≤θ²/2 and rationalizing the square root, denominator at least R≥3/8. If (9) held, radial Cauchy–Schwarz as above would give
    ∫_{r_+}^1 |∂_r u_δ(rω)|² r^{d−1}dr
      ≥ c_1² r_+^{d−1}/(1−r_+) ≥ C_d c_1²/(δ+Cθ²).
Spherical measure in a cap is |S^{d−2}| sin^{d−2}θ dθ (for d=2 |S^0|=2), so total energy ≥ C' ∫_0^{θ_0} θ^{d−2}/(δ+Cθ²) dθ. For d=2 this diverges as δ^{-1/2} (or simply integrate from 0 to √δ); for d=3 it diverges logarithmically by integrating √δ≤θ≤θ_0. Again contradiction, proving a positive shape-gradient point for all small δ. §2 gives the asserted strictly convex outward perturbation of the outer unit ball with an actual spherical inner obstacle.

This tangent-point energy proof does not assert the same spherical-obstacle result in d≥4, because the displayed integral is then bounded as δ→0. The cap-contact proof in §4 handles every dimension with a strictly convex smooth, generally non-spherical obstacle.

## 6. Interpretation and limits

For the source's reflected Brownian motion killed upon reaching A, λ is the asymptotic exponential decay rate of survival. This result says that a slight outward expansion of an otherwise strictly convex reflecting container can increase that decay rate, even without changing the absorbing region. It contradicts universal domain monotonicity, not the source's proved positive monotonicity hypotheses (such as an intermediate concentric ball) and not any monotonic finite-time probability statement. The conclusion follows from continuum spectral analysis; no physical apparatus, experiment, or quantum material claim.

This is a full existence answer to Pinsky's designated 2005 Open Problem, with strengthened geometry and all d≥2. It is not a quantitative classification of every convex inclusion, nor an accepted erratum, and no novelty priority is definitive. Independent mathematical and source audit is required before release.
