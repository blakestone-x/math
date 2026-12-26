# Local ellipsoidal rigidity for projected-centroid symmetry (Conjecture 3), with quantitative Sobolev stability

26 December 2026. Two independently assigned cold mathematical audits passed on exact frozen source SHA256 07715834b99c01b51650bd84572f8703ad60ca8b9423deb3084f6e840138f989. This is a local, high-regularity theorem, not a claimed global resolution. No external acceptance, settled worldwide priority, or formal verification claim.

## 1. Source scope and theorem

I. González-García, J. Jerónimo-Castro, E. Morales-Amaya, D. J. Verdusco-Hernández, Sections and projections of nested convex bodies, Aequationes Mathematicae (2022), DOI10.1007/S00010-022-00884-4, arXiv:2107.14755v1, physical PDF p6, Conjecture 3. Direct primary PDF https://arxiv.org/pdf/2107.14755. It asks: given a convex body K in R^n, n≥3, with q in its interior, if for every hyperplane normal u the centroid of the orthogonal projection of K onto u-perp equals the orthogonal projection of q, must q be the centre of symmetry? The authors need this conjecture for their higher-dimensional nested floating-body Conjecture 2 and explicitly state they could not prove or refute it. We prove Conjecture 3 locally near every ellipsoid, in an explicit smooth topology, and give a quantitative inverse estimate. We do not assert Conjecture 2 or a global result. The full conjecture includes arbitrary convex bodies and remains beyond this proof.

Translate q to zero. Let h be support function of K on S^{n−1}; define h_e(v)=[h(v)+h(−v)]/2. Write s=(n−2)/2, choose integer K0=16n+18, and define the vector raw projected first-moment function

    M_h(u)= (1/|S^{n−2}|) ∫_{P_{u⊥}K} x dx,

viewed in R^n (its value lies in u-perp). Lebesgue measure in the (n−1)-dimensional hyperplane is used; normalization by fixed sphere area is merely for convenient Funk constants. Vanishing M_h is exactly the zero-centroid condition, since the projection has positive volume.

**Theorem.** For every n≥3 there are ε_n,C_n>0 such that if h∈C^{K0}(S^{n−1}) is a convex-body support function with ||h−1||_{C^{K0}}≤ε_n, then

    ||h−h_e||_{L²(S^{n−1})} ≤ C_n ||M_h||_{H^s(S^{n−1};R^n)}.     (1)

Consequently M_h≡0 forces h=h_e, hence K=−K. The exact same local rigidity holds in a C^{K0} affine-normalized neighborhood of any centered ellipsoid. The constants in (1) are for the unit-ball normalization; no global stability, low-regularity, or Hausdorff bound asserted. The vector Sobolev norm is componentwise in fixed Euclidean coordinates.

## 2. Projected-domain shape derivative

Write Σ=S^{n−1}. For fixed u let H=u-perp and Σ_u=Σ∩H=S^{n−2}. The support function of the projection in H is precisely the restriction h|Σ_u. The usual spherical support Hessian in H is Q_{h,u}=∇²_{Σ_u}(h|Σ_u)+(h|Σ_u)g, acting on T_vΣ_u. These equators are totally geodesic so the intrinsic Hessian equals the restriction of the ambient sphere Hessian to T_vΣ_u=H∩v-perp. The C² smallness condition at h=1 implies this Hessian-plus-h matrix is uniformly positive along the interpolation below. The projection is strictly convex with smooth normal parametrization

    x_{h,u}(v)=h(v)v+∇_{Σ_u}h(v)
             =h(v)v+P_{H∩v⊥}∇_Σ h(v),

and its boundary surface Jacobian is det Q_{h,u}(v) >0. This follows by differentiating the displayed support parametrization in tangential directions (the normal coefficient cancels), with eigenvalues its principal radii of curvature.

For h_t varying smoothly and f=∂_t h_t, the velocity of x_{h_t,u}(v) is f(v)v+∇_{Σ_u}f(v), whose outward normal component is f(v). Applying the ordinary moving-domain integral derivative to each coordinate function x_i (no explicit time dependence), or the divergence theorem for any smooth extension of boundary velocity, gives

    D M_h[f](u)=∫_{Σ_u} f(v) W_h(u,v) dσ_u(v),        (2)
    W_h(u,v)= (h(v)v+P_{H∩v⊥}∇_Σ h(v)) det Q_{h,u}(v),

where σ_u is normalized surface measure on Σ_u. All hypotheses hold uniformly in u and t since h≥1−ε>0 and the support Hessians are uniformly positive and sufficiently differentiable. Formula (2) is for the raw moment, not the normalized centroid, avoiding an extra denominator derivative. At h=1, W_1(u,v)=v.

The interpolation h_t=h_e+t(h−h_e), t∈[0,1], consists of support functions of convex bodies by Minkowski interpolation: h_e is support of (K+(−K))/2; reflection preserves C^{K0} norm so ||h_t−1||≤ε_n. Put f=h−h_e, odd under antipodal reflection. Then M_{h_e}=0 by symmetry in every projected hyperplane. The classical fundamental theorem of calculus for each u gives

    M_h(u)= L f(u)+ ∫_0^1 T_{W_{h_t}−v} f(u) dt,      (3)

with L f(u)=∫_{Σ_u} f(v)v dσ_u(v) and T_W f(u)=∫_{Σ_u} W(u,v)f(v)dσ_u(v). We justify the norm-level assertion next, including finite-regularity operator control.

## 3. Unweighted Funk transform has an inverse on the odd input via vector multiplication

Define the scalar normalized Funk transform Fg(u)=∫_{Σ_u}g(v)dσ_u(v). By the spherical harmonic Funk–Hecke formula its eigenvalue on harmonics of degree ℓ is zero if ℓ odd; at ℓ=2k it is

    λ_{2k}=(-1)^k ∏_{i=1}^k (2i−1)/(n+2i−3)
           =(-1)^k Γ(k+1/2) Γ((n−1)/2) /
                    [Γ(1/2) Γ(k+(n−1)/2)].

Empty product=1. One can see this directly from the normalized Gegenbauer polynomial C^{(n−2)/2}_{2k}(0)/C^{(n−2)/2}_{2k}(1): the recurrence/generating function gives the numerator at zero and denominator at one, and cancellation or gamma duplication yields the displayed ratio. The gamma quotient is comparable in absolute magnitude to (1+k)^{−(n−2)/2} for all k≥0, by Stirling with the finite first indices absorbed into constants. Classical Funk formula and Sobolev isomorphism prior; see M. Quellmalz, The Funk–Radon transform for hyperplane sections through a common point, Analysis and Mathematical Physics (2020), DOI10.1007/s13324-020-00383-2, Proposition6.1; no new transform theorem claimed.

Using spectral Sobolev norm with eigenvalues ℓ(ℓ+n−2) for −Δ_Σ yields
 ||Fg||_{H^s}≤C||g||_2 for all g, and ||g||_2≤C||Fg||_{H^s} for even g. When f odd, each coordinate g_i(v)=v_i f(v) is even. Since Σ_i v_i²=1, summing these estimates gives

    ||Lf||_{H^s} ≥ c_n ||f||_2.                        (4)

In particular there is no odd harmonic nullspace. A scalar Funk transform alone on f would vanish and is not the mechanism.

## 4. Weighted Funk perturbation bound without invoking an unproved generalized Radon theorem

We prove a concrete estimate on the compact incidence manifold I={(u,v)∈Σ×Σ:u·v=0}. If a vector weight W there admits a C^{4N} extension A to Σ×Σ with N=4n+4, then

    ||T_W f||_{H^s} ≤ C_n ||A||_{C^{4N}} ||f||_2.      (5)

This holds componentwise; prove scalar case. Choose real L²-orthonormal harmonics Y_{ℓ,a}, a=1,...,d_ℓ, with d_ℓ≤C(1+ℓ)^{n−2}. Expand A(u,v)=Σ a_{ℓ a,j b} Y_{ℓ,a}(u)Y_{j,b}(v). Apply (1−Δ_u)^N(1−Δ_v)^N by integration by parts against a basis pair to get

    |a_{ℓ a,j b}|≤ C ||A||_{C^{4N}} (1+ℓ)^{−2N}(1+j)^{−2N},

uniform in a,b, because the product sphere has finite measure, normalized harmonics have product L² norm one, and the applied differential operator total order 4N. The harmonic eigenfunction C^r bound ||Y_{ℓ,a}||_{C^r}≤C_r(1+ℓ)^{r+n} follows from Sobolev embedding H^{r+n}→C^r and its exact spectral norm. For any integer r≥s (take r=ceil(s)+1≤n), multiplication by smooth ψ has H^s operator norm ≤C||ψ||_{C^r}: integer H^r via Leibniz with equivalent derivative norm, L² via sup, interpolation gives H^s; this uses only compact smooth sphere Sobolev theory.

Each separated term contributes Y_{ℓ,a}(u) F(Y_{j,b}f)(u), bounded in H^s norm by C (1+ℓ)^{r+n}(1+j)^n ||f||_2, using unweighted mapping in Section 3. After including d_ℓ,d_j, double sum converges absolutely, because exponents r+2n−2−2N and 2n−2−2N are both less than −1. Same decay gives uniform convergence of the A-series on product sphere, so for smooth f the integrated series represents T_W pointwise, and then the H^s norm estimate holds by the triangle inequality and extends to L² by density. This proves (5), avoiding potential derivative loss or handwaved pseudodifferential estimates.

For the needed W_h−v we construct extension with small norm. In strip |u·v|<1/2 put v'= [v−(u·v)u]/sqrt(1−(u·v)^2). Then (u,v')∈I and map is smooth, equals v on I. Choose smooth cutoff χ of u·v equal one near zero and supported in that open strip. Define
 A_h(u,v)= χ(u·v)[W_h(u,v')−v']
inside strip, extend zero elsewhere. Formula W_h uses only h and its first two derivatives at v' and smooth orthogonal projections, in a compact incidence manifold; determinant of its restriction to the bundle E(u,v')=u-perp∩v'-perp depends smoothly on (u,v') and ambient Q_h. More explicitly one may take the full R^n determinant of Q restricted on E with identity on E⊥; extend Q_h to act on v'-tangent plane and project into E, then add projection onto E⊥. No global frame needed. At h=1, W_1=v', so A_1=0. Chain/Product rules through order 4N imply, on bounded C^{4N+2} neighborhood of h=1,

    ||A_h||_{C^{4N}} ≤ C_n ||h−1||_{C^{4N+2}}.

All constants finite: normalized strip denominator ≥√3/2 and smooth coefficients on compact manifold. K0=4N+2=16n+18. Combining (5) proves ||T_{W_{h_t}−v} f||_{H^s}≤ C_n ε_n||f||₂ uniformly in t. The coefficients depend continuously on h_t in C^{K0}, hence A in C^{4N}, and by (5) the t-integral in (3) is legitimate as a continuous H^s-valued function (also agrees pointwise for the smooth input f). This is the required finite-order small perturbation in exactly the inverse Funk Sobolev norm, not merely pointwise linearization.

## 5. Finish and affine invariance

By (3), (4), (5), ||M_h||_{H^s}≥(c_n−C_n ε_n)||f||₂. Choose ε_n small enough to ensure uniform convexity as before and C_n ε_n≤c_n/2. This proves (1). If M_h=0 then continuous f has L² norm zero, hence h(v)=h(−v) at all v. Support functions determine compact convex sets, so K=−K.

For affine-invariant rigidity, consider invertible linear map A after translating q to origin. For any target hyperplane H, the map P_H A from R^n to H has one-dimensional kernel ℓ=A^(−1)(H⊥). It factors as P_H A = B P_{ℓ⊥}, where B is the restriction to ℓ⊥ and a linear isomorphism onto H. Since centroids commute with invertible linear maps between equal-dimensional Euclidean spaces (constant Jacobian cancels), the zero projected-centroid property in all hyperplanes is invariant under A, using inverse A for converse. Any origin-centered ellipsoid maps to unit ball; if the transformed support is close to 1 in stated C^{K0}, rigidity follows and transforms back. No Euclidean norm quantitative estimate is claimed prior to normalization; centered ellipsoid local topology precisely defined by this transform.

## 6. Prior and remaining limitations

Direct source arXiv:2107.14755v1 Conj3 physical p6; primary paper's proof of Conj2 in dimension3 uses all projected chord midpoints, not the full centroid inverse theorem proved here locally. Direct conventional searches by exact source ID, authors plus projected centroid, and local projected-centroid symmetry/Funk found no matching local theorem. Related Goodey–Weil, Determination of convex bodies by directed projection functions, Mathematika (2006), DOI10.1112/S0025579300000024, concerns broader directed tensor data; not claimed identical. Balacheff–Solanes–Tzanev, The Santaló point for the Holmes-Thompson boundary area, Advances in Mathematics (2022), DOI10.1016/j.aim.2021.108118, expresses a dual point through average projected centroids; not a proof of this precise local implication based on inspected abstract. Classical Funk mapping and support shape calculus explicitly credited. Exact repository ID search 2107.14755 returned no matches before work. Specialty current catalogs not established accessible by conventional tool, priority provisional and further direct screening needed.

A suggested global route via cosine transform of surface first-moment measures has not yielded global inverse estimates. A polytope argument gives antipodal facet moment constraints but not immediately equality of support heights; this proof does not assert a resolution of that case. No global symmetry, arbitrary nonsmooth bodies, or Conj2 inferred. No external contacts or settled priority.