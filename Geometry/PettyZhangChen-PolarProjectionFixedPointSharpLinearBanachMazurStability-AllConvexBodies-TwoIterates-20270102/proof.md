# Sharp linear Banach–Mazur stability for polar projection fixed points and two-step returns

January 2, 2027. Arbitrary nonsmooth convex bodies in dimension at least three. Quantitative companion to the exact fixed-point theorems of Zhang and Chen; distinct from stability of the classical Petty projection inequality (a volume deficit).

## 1. Exact residual and theorem

For n≥3 let B be the Euclidean unit ball in R^n, κ_j=|B_2^j|, and p=n−1≥2. A convex body K below is full-dimensional and has the origin in its interior, but need not be centered or symmetric unless explicitly stated. Its projection body ΠK has support h_{ΠK}(u)=|P_{u⊥}K|_{n−1} on S^{n−1}. Define the polar projection map and a convenient normalization
 T(K)=(ΠK)°,    U(K)=κ_p T(K).
The normalization gives U(B)=B, and since T is homogeneous of degree −p, scalar multiplication of the operator makes no difference to whether an iterate returns to K up to a scalar.

For j=1 or 2 let the residual be
 e_j(K)=1/2 osc_{u∈S^{n−1}} [log ρ_{U^j(K)}(u)−log ρ_K(u)],
where osc means maximum minus minimum and ρ_K is the positive radial function about the origin. Equivalently,
 e_j(K)=inf_{a>0} inf{e≥0: exp(−e)a K⊆U^j(K)⊆exp(e)a K}.                 (1)
The equality follows by taking the best constant logarithmic midpoint; the same inclusion residual results if radial functions are replaced by support functions. Define the centered ellipsoid logarithmic distance
 d_0(K)=inf{log b:b≥1, E⊆K⊆b E for some origin-centered ellipsoid E}.
For K=−K this is precisely the usual logarithmic Banach–Mazur distance to an ellipsoid without translations.

**Theorem 1.** For every fixed n≥3 there are constants c_n,C_n>0 such that for every such convex body K and j=1,2,
                 c_n d_0(K) ≤ e_j(K) ≤ C_n d_0(K).                      (2)
In particular the optimal universal small-residual exponent is one: the centered Banach–Mazur distance is linearly comparable to the projective fixed-point defect, including arbitrary nonsmooth convex bodies. No bound on the optimal dimensional constants is asserted. No positive-curvature, smoothness, or symmetry assumption is required. The result is a stability theorem for the operator return itself, not for a volume-functional inequality.

As direct consequence, the Horváth–Lángi touching-translate convex-hull volume condition has sharp linear stability: for a centrally symmetric K with n≥3 recentered at its symmetry center, put
 V_{max}=max_{v∈∂(2K)} |conv(K∪(K+v))|,
 V_{min}=min_{v∈∂(2K)} |conv(K∪(K+v))|.
Then
 c'_n d_0(K) ≤ log(V_{max}/V_{min}) ≤ C'_n d_0(K).                    (3)
This is a corollary of the j=1 result and the classical segment formula, not a first solution of the exact translative constant-volume conjecture.

**Exact zero-set input and attribution.** Yiqian Zhang, *A solution to Petty's polar projection problem*, actual arXiv:2611.17926v1, November 13, 2026, Theorem 1.1, https://arxiv.org/html/2611.17926v1, proves that T(K)=aK implies an origin-centered ellipsoid in n≥3 for arbitrary K containing the origin. Sihan Chen, *Fixed points of the polar projection body operator and its square*, actual Hexagon preprint 2611.00401v1 dated November 12, 2026, Theorem 1.1, https://hexagonmath.org/pdf/2611.00401v1, proves the same exact conclusion for T²(K)=bK as well (and for T itself), using his flux identity Lemma 2.1, section comparison Proposition 3.1, and James's characterization. We use these exact established zero-set statements as explicit inputs for global compactness; we do not claim either classification as new. The new work is the linear quantitative estimate and its nonsmooth proof. We checked the latter source's actual five-page argument and it does not state a quantitative return-defect stability theorem.

## 2. Affine invariance, elementary upper estimate, and reduction to symmetric bodies

The segment formula |K+[0,v]|=|K|+h_{ΠK}(v), or the orthogonal projection determinant, gives
 Π(AK)=|det A| A^{-T} ΠK,    U(AK)=|det A|^{-1} A U(K)
for every invertible linear A. The operator U reverses inclusions and is homogeneous of degree −p, hence U^j(AK) is a positive scalar multiple of A U^j(K) for j=1,2. By (1), e_j is invariant under invertible linear changes and so is d_0. Every origin-centered ellipsoid is a fixed point up to dilation, by the displayed covariance and U(B)=B.

If E⊆K⊆bE with b≥1, then U(K) is between b^{-p}U(E) and U(E), and U²(K) is between U²(E) and b^{p²}U²(E). Since U^j(E) is a dilate of E and E⊆K⊆bE, (1) gives
 e_1(K)≤(p+1)log b/2,     e_2(K)≤(p²+1)log b/2.
Taking the infimum yields the upper half of (2) immediately.

To prove the lower half it is enough to treat symmetric K. In fact U^j(K) is origin-symmetric for j≥1. Write e=e_j(K); the optimal a in (1) exists by positivity and compactness of the sphere (or pass to a limiting sequence). Reflection of the sandwich and combining inclusions yields
 exp(−2e) K⊆−K⊆exp(2e)K.
Therefore the symmetric convex body K_s=(K+(-K))/2 satisfies
 exp(−2e)K⊆K_s⊆exp(2e)K.                                               (4)
This uses only convexity and the preceding comparison, and holds even if the original origin is far from the centroid. Iterating monotonicity and homogeneity gives U^j(K_s) within exp(±2p^j e) of U^j(K). Comparing sandwiches in (1) gives
 e_j(K_s)≤(1+2+2p^j)e_j(K).
Moreover any E⊆K_s⊆b E supplies exp(−2e)E⊆K⊆b exp(2e)E by (4), so d_0(K)≤d_0(K_s)+4e. Consequently the lower bound for symmetric bodies implies the stated result for every origin-containing K with a dimensional constant. All remaining analytical work can be done for symmetric bodies.

## 3. Near-sphere estimates that require no smoothness

Work on S^p=S^{n−1} with geodesic distance, normalized surface probability ω, and standard spherical derivatives. Constants in this section may depend on n and on a fixed elementary factor C_* in the near-sphere assumption. Suppose
 (1−C_*δ)B⊆K⊆(1+C_*δ)B,   0<δ≪1,   K=−K.
Write
 f=(h_K−1)/δ,     r=(ρ_K−1)/δ,    k=(h_{K°}−1)/δ,
 g=(h_{ΠK}/κ_p−1)/δ.                                                    (5)
All four are uniformly bounded in sup norm: this follows from inclusions, polarity, monotonicity and homogeneity of projection radii of balls. At a differentiability point of any support function h of a body near B, its supporting point has norm at most 1+C_*δ and scalar product with the direction at least 1−C_*δ. Hence its tangential component has length O(√δ). The same bound controls spherical differences globally: for any unit u,v a supporting point at u gives
 h(u)−h(v)≤h(u)(1−u·v)+ O(√δ)|u−v|.
Swap directions for the reverse and partition a short geodesic, removing the quadratic term sum by refinement. This proves Lip(h)=O(√δ), without using differentiability along exceptional curves. Apply also to K° (whose support is comparably close to one) and use ρ_K=1/h_{K°}: the functions f,r,k in (5) have geodesic Lipschitz constants at most C/√δ. Also
 r=−k+O(δ) uniformly.                                                    (6)

For the positive operator R denote the normalized Funk transform
 RF(u)=average over θ∈S^p∩u⊥ of F(θ). 
For a bounded function F and t>0 let
 L_tF(u)=sup{|F(θ)|: dist(θ,u)≤t}.
The following elementary local envelope facts are central.

* If the radial and support functions of a convex body are within O(δ) of one, each maximizing direction in h(u)=max_θ ρ(θ)u·θ lies within C√δ of u: its dot product with u must be at least (1−Cδ)/(1+Cδ). Similarly, each minimizing supporting direction in ρ(u)=min_{v·u>0} h(v)/(u·v) lies in this neighborhood. The minimum formula is the intersection-of-halfspaces description of K; positivity and compactness guarantee attainment (denominator too small cannot minimize). Thus
  r(u)≤f(u)≤sup_{dist(v,u)≤C√δ} r(v).                                   (7)
  Here the upper bound uses u·v≤1 and the lower takes v=u. For the polar body K°, the analogous minimizing formula gives, using h_K=1/ρ_{K°},
  |f(u)|≤C L_{C√δ} k(u).                                                 (8)
  Indeed the normalized radial deviation of K° lies between the infimum of k on that neighborhood and k(u), and reciprocal changes are bounded by an absolute factor near one.

* In the target hyperplane u⊥, the orthogonal projection A=P_{u⊥}K has support equal to h_K restricted to the sphere of u⊥. Its radial function in that sphere therefore obeys the same minimizing local envelope, with minimizer within C√δ in the ambient geodesic distance. Writing s_u(θ)=(ρ_A(θ)−1)/δ, we have for θ∈u⊥
  r(θ)≤s_u(θ)≤f(θ),     |s_u(θ)|≤L_{C√δ} f(θ).                         (9)
  The first inequality is because the central section is contained in the projection, the second because radial ≤ support. The absolute bound follows from the local minimizing formula on the equator: its denominator ≤1 gives a lower bound 1+δ inf f, while taking v=θ gives the upper bound. Expanding the exact p-dimensional radial-volume formula h_{ΠK}(u)/κ_p=average_{θ⊥u} ρ_A(θ)^p and using uniform boundedness gives
  p Rr(u)−Cδ≤g(u)≤p Rf(u)+Cδ,                                          (10)
  |g(u)|≤C R(L_{C√δ}f)(u).                                              (11)
  For (11) directly use the Lipschitz bound of x↦x^p near one, which has no additive error. 

These inequalities are valid for all convex bodies in the stated near-sphere class, and avoid a potentially false Fréchet derivative claim for the projection-volume functional in the uniform support norm.

## 4. Compactness of normalized projection perturbations in L²

We prove the following analytic lemma, the essential regularizing input.

**Lemma 2.** For any sequence δ_l↓0 and symmetric convex K_l satisfying the near-sphere assumption of §3 with fixed C_*, the normalized projection functions g_l in (5) form a relatively compact set in L²(S^p).

We give all estimates in detail. Let dS_K be the surface area measure on S^p; the notation |S^p| dω denotes the unnormalized sphere area, identical to S_B. For fixed g, spherical harmonic coefficients of h_{ΠK} are those of the cosine transform of S_K divided by two. On S^p, distributionally
 (Δ_S+p)|u·v| = 2 δ_{u·v=0}
where the delta means unnormalized equatorial area. Away from the equator the signed linear function has eigenvalue −p and cancels; across the equator the transverse first derivative jumps by two, proving the formula. By the Funk–Hecke formula, the eigenvalue of normalized R on degree 2j harmonics is
 r_{2j}=(-1)^j (1·3···(2j−1))/(p(p+2)···(p+2j−2)),   r_0=1,
while odd harmonics are killed. This is the standard Gegenbauer value at zero divided by the value at one, obtainable also by the elementary Gegenbauer recurrence. In particular |r_ℓ|≤C(1+ℓ)^{-s} for even ℓ, where s=(p−1)/2, by the displayed product (or the gamma ratio); the only eigenvalue satisfying 1+p r_ℓ=0 among even degrees is ℓ=2, and the only satisfying 1−p² r_ℓ²=0 is likewise ℓ=2, because |p r_2|=1 and subsequent absolute values strictly decrease for p≥2. 

For degree ℓ≥2 the eigenvalue of Δ_S+p is p−ℓ(ℓ+p−1), of absolute order ℓ². Consequently the unnormalized cosine transform, and hence the map S_K ↦ h_{ΠK}, has multiplier bounded by C(1+ℓ)^{−s−2} on every such even degree. Odd modes of S_K vanish by symmetry; the centered projection body also kills odd modes. The degree-zero coefficients in g are uniformly bounded already. Our estimates below concern only degrees ℓ≥2.

Let P_L be orthogonal projection onto all spherical harmonics with degree L≤ℓ<2L, for dyadic integers L≥2. Distributional projections of finite measures are understood via their coefficients in the finite-dimensional harmonic band. Use the same notation for the unnormalized and normalized sphere measures with fixed-dimensional constants. We claim the exact two bounds
 ||P_L(S_K−S_B)||₂ ≤ Cδ L²                          (L≤δ^{-1/2}),      (12)
 ||P_L(S_K−S_B)||₂ ≤ C δ^{p/4} L^{p/2}               (L≥δ^{-1/2}).      (13)
These follow from near-sphere radial geometry and elementary local Sobolev estimates; the detailed argument follows.

The Lipschitz radial parametrization x(θ)=ρ(θ)θ of ∂K is one-to-one and has surface area density
 J(θ)=ρ(θ)^p √(1+|∇ρ(θ)|²/ρ(θ)^2)=1+O(δ)
with respect to unnormalized sphere area, and at almost every θ its outer unit normal is
 ν(θ)=[ρ(θ)θ−∇ρ(θ)]/√(ρ(θ)^2+|∇ρ(θ)|²).
These are the usual radial graph metric and normal formulas, valid almost everywhere by the area formula for a Lipschitz parametrization and the formula for its weak first derivative; at regular points the displayed normal is perpendicular to the derivatives of the graph and is outward since its dot product with θ is positive. The radial bounds and Lip ρ=O(√δ) show
 dist(ν,θ)≤C√δ,    tangent geodesic displacement Exp_θ^{-1}(ν)=−∇ρ(θ)+O(δ)
uniformly almost everywhere. Indeed the tangent component of ν is −∇ρ divided by a denominator 1+Oδ, and converting the chord to the tangent logarithm changes it by Oδ (even a cubic bound holds). Thus S_K is exactly the pushforward of J dσ by ν; in particular its total mass is bounded, and for every cap of radius t,
                  S_K(cap)≤C(t+√δ)^p                              (14)
(with a larger absolute dimensional constant when the right side is not small). No absolute continuity of S_K is assumed: facets may give atoms.

We use a basic scaled local-sup Sobolev estimate for test functions φ in the band P_L. For any fixed derivative order j and any fixed constant A>0,
 || sup_{dist(x,y)≤A/L} |∇^j φ(y)| ||_{L²_x}
      ≤ C_{j,A} L^j ||φ||₂.                                             (15)
To prove it, cover the sphere by balls of radius 1/L with bounded overlap even after enlargement by a fixed factor (take a maximal separated net). On each enlarged coordinate ball apply the usual Sobolev embedding into C⁰ after rescaling the coordinate radius by L to a fixed ball, using any integer number of derivatives greater than p/2. This gives
 sup_{ball} |∇^j φ|² ≤ C L^p Σ_{m≤M} L^{-2m}int_{enlarged ball} |∇^{j+m} φ|²
(up to bounded chart equivalences and lower-order derivatives, absorbed since L≥1). Multiply by the covering ball measure O(L^{-p}) and sum with bounded enlarged overlap. The standard harmonic spectral derivative estimate ||∇^m φ||₂≤C_m L^m ||φ||₂ follows from the eigenvalues ℓ(ℓ+p−1) and elliptic Sobolev estimates on the sphere (equivalently repeated integrations of covariant derivative commutators). This yields (15). The same rescaled inequality without multiplying by L^{-p} gives
 Σ_{cover balls} sup_{ball}|φ|²≤ C L^p ||φ||₂².                         (16)
These statements hold with uniform constants for L≥2, and require no spectral asymptotic assumption beyond the sphere Laplacian.

For (12), test against any smooth φ in band P_L with ||φ||₂=1. By radial pushforward,
 ∫φ d(S_K−S_B)=∫[φ(ν(θ))J(θ)−φ(θ)]dσ(θ).
Taylor-expand φ along the short geodesic from θ to ν(θ); the preceding displacement and J estimates give
 φ(ν)J−φ(θ)
   =−∇φ(θ)·∇ρ(θ)
      + O(δ) [|φ(θ)|+|∇ φ(θ)|
                    +sup_{dist(θ,w)≤C√δ}|∇²φ(w)|]
as a pointwise absolute remainder bound. For example the J−1 term multiplying φ(ν) can be expanded by the same Taylor estimate and absorbs its lower-order contributions. Since ρ is Lipschitz, integration by parts on the sphere gives
 −∫∇φ·∇ρ = ∫Δ_S φ (ρ−1).
Its absolute value is at most Cδ ||Δ_S φ||₂≤Cδ L². When L≤δ^{-1/2}, the Taylor neighborhood radius is at most C/L and all remainder integrals are bounded by Cδ(1+L+L²) via (15) and Cauchy–Schwarz. This proves (12) by band duality.

For (13), choose a covering by 1/L balls as above. The total mass over that covering is bounded (bounded overlap), and by (14) the maximum mass of any such ball is at most Cδ^{p/2} when L≥δ^{-1/2}. Hence for any φ in the band,
 |∫φ dS_K|
 ≤ Σ_i S_K(B_i) sup_{B_i}|φ|
 ≤ [Σ_i S_K(B_i)^2]^{1/2}[Σ_i sup_{B_i}|φ|²]^{1/2}
 ≤ C δ^{p/4} L^{p/2} ||φ||₂,
using bounded total mass and (16). The integral against S_B vanishes for a positive-degree band. This proves (13), including atomic S_K.

Apply the harmonic multiplier estimate C L^{−s−2} for hΠ to (12), (13) and divide by κ_p δ. We obtain
 ||P_L g||₂≤ C L^{-s}                              (L≤δ^{-1/2}),
 ||P_L g||₂≤ C δ^{p/4−1} L^{-3/2}                  (L≥δ^{-1/2}).       (17)
For low bands the squared norm tail above any fixed L_0 is summable and bounded by C L_0^{-2s}, since the dyadic s is strictly positive for p≥2. For all high bands together (where L starts at order δ^{-1/2}), the squared sum is bounded by
 C δ^{p/2−2} (δ^{-1/2})^{-3}= C δ^{(p−1)/2},
which tends to zero. A single transition band may use either comparable case. The finitely many low harmonic coefficients are bounded by the uniform sup bound. The tail estimates imply relative compactness in L² along any sequence δ→0, by finite-dimensional subsequences and the uniform eventual tail bound. This proves Lemma 2. This is why the actual dimension p≥2 enters; when p=1 the low band bound would not decay and the exact fixed-point theorem already fails.

## 5. Local envelopes of L²-convergent rescaled perturbations

We also need a general elementary lemma to transfer L² compactness through polarity without differentiating the support/radial change.

**Lemma 3.** Suppose t_l↓0, bounded functions a_l on S^p have |a_l|≤C and Lip(a_l)≤C/t_l, and a_l→A in L². For each fixed A_0>0, if b_l satisfies
 a_l(u)≤b_l(u)≤sup_{dist(u,v)≤A_0 t_l} a_l(v)
and |b_l|≤C', then b_l−a_l→0 in L². If also A=0, then L_{A_0 t_l}a_l→0 in L¹ and L².

Proof: first use a fixed smooth function ψ approximating A in L², and write e_l=a_l−ψ, whose Lipschitz constant is at most C'/t_l for all large l (constant may incorporate fixed ψ; for the eventual limit one can use C+1 by taking l large). Fix ε>0. Every marked point y with |e_l(y)|>ε has a ball of radius c ε t_l on which |e_l|>ε/2. Take a maximal disjoint subcollection of these equal small balls (or the usual five-ball covering; the finite compact sphere makes this straightforward), so their fixed enlargements cover all marked points. The set where L_{A_0 t_l} e_l>ε is within A_0 t_l of a marked point, hence covered by the corresponding enlarged balls of radius C(A_0+ε)t_l. Ball volume comparison on the fixed sphere gives, uniformly for large l (assuming ε≤1),
 ω({L_{A_0 t_l}e_l>ε})
 ≤ C_{A_0} ε^{-p} ω({|e_l|>ε/2})
 ≤ C_{A_0} ε^{-p−2} ||e_l||₂².                                        (18)
The radii can be chosen slightly smaller to handle strict marks, or used in a maximal finite separated point set whose enlarged balls cover all; the same estimate follows. Since ||e_l||₂→||A−ψ||₂, for fixed ε the limsup of this exceptional measure can be made arbitrarily small through smooth approximation. On the other hand
 0≤b_l−a_l≤ L_{A_0 t_l}e_l + |e_l| + ω_ψ(A_0 t_l),
where ω_ψ denotes the uniform modulus of continuity. This goes to zero in measure by (18) and the smooth approximation argument, then in L² by boundedness. For A=0 choose ψ=0 directly; (18) and boundedness give the local-sup convergence in both L¹ and L². This proves the lemma.

In particular for any near-sphere sequence (5) with δ_l↓0 and radial perturbations r_l converging in L², take t_l=√δ_l, a_l=r_l, b_l=f_l. Their scaled Lipschitz property and (7) give
 f_l−r_l→0 in L²,                                                       (19)
so (10) identifies the projection limit g_l→p R A in L² if r_l→A. The boundedness of R on L² follows either Jensen/Fubini or its harmonic eigenvalues. Both lower and upper bounding functions in (10) converge in L² to the same function, which yields the assertion for g_l by the pointwise sandwich (and the uniform Oδ remainder).

## 6. Global normalization and infinitesimal spectral limit

Assume K is symmetric. We prove the lower half of (2) by contradiction for fixed j=1 or 2. Otherwise there exists a sequence K_l with e_j(K_l)>0 and d_0(K_l)/e_j(K_l)→∞. John's theorem gives d_0(K_l)≤log√n, so e_j(K_l)→0. Put K_l in symmetric John's position B⊆K_l⊆√n B. By compactness of these support functions pass to a Hausdorff limit K_∞, still full-dimensional and symmetric. Projection volumes are continuous under Hausdorff convergence (uniformly in u, either by sandwich of convex bodies with uniform inradius, or compactness of the projected bodies), and polarity is continuous for bodies uniformly containing the origin in their interiors. Thus U and U² and the residual (1) are continuous on this compact class. The limit is an exact return under U^j up to scale. By Zhang [Z] for j=1 or Chen [C] for j=2, K_∞ is an origin-centered ellipsoid. Its maximal inscribed centered John ellipsoid is B: this property passes to the limit since any larger ellipsoid strictly scaled inward would be contained in nearby K_l, contradicting their John's position. Since K_∞ itself is an ellipsoid, K_∞=B. Hence our subsequence K_l→B.

Apply one further linear change to each K_l, now setting its uniform covariance equal to σ_l² I and its volume equal to κ_n. For example first apply a covariance inverse square-root, then a common scalar to fix the volume. Near B these maps can be chosen tending to the identity by continuity of covariance and volume. The new K_l still tend to B, with both d_0 and e_j unchanged by affine invariance. Unlike John's position alone, this normalization gives exact scalar covariance and volume constraints.

Let δ_l=||h_{K_l}−1||∞>0. It tends to zero; no K_l is B since their residual is positive. Since (1−δ_l)B⊆K_l⊆(1+δ_l)B, we have d_0(K_l)≤log[(1+δ_l)/(1−δ_l)]=O(δ_l). Our assumed ratio implies
                 e_j(K_l)=o(δ_l).                                      (20)
Normalize radial/support/polar/projection perturbations as in (5). The choice of δ_l gives ||f_l||∞=1. For each intermediate body K_l^(a)=U^a(K_l), a=0,1,2, the near-sphere inclusion holds with O(δ_l) because U reverses order, is homogeneous of degree −p and fixes B. Define corresponding f_l^(a),r_l^(a),k_l^(a),g_l^(a) all with the *same* denominator δ_l (not its own closeness); the lemmas above permit a fixed larger C_* for a=1,2. In particular by the exact radial relation of U,
     ρ_{K_l^(a+1)}(u)=κ_p/h_{Π K_l^(a)}(u)
so
     r_l^(a+1)=−g_l^(a)+O(δ_l) uniformly.                               (21)

By (1) and (20), for scalars b_l tending to one we have
 exp(−o(δ_l)) b_l K_l⊆ K_l^(j)⊆ exp(o(δ_l)) b_l K_l.
Both bodies have radius 1+O(δ_l), so b_l=1+O(δ_l). After taking a subsequence a_l=(b_l−1)/δ_l converges to a real number a. The residual becomes
          r_l^(j)−r_l^(0)=a+o(1) uniformly.                            (22)
Here the constant a can replace a_l at o(1) cost; multiplying 1+δ_l r by b_l adds a_l at first order with cross term Oδ_l.

By Lemma 2 for K_l^(j−1), g_l^(j−1) is relatively compact in L². Equations (21),(22) imply r_l^(0) is relatively compact in L²; pass to a further subsequence r_l^(0)→F. By (19),(10), g_l^(0)→p RF, then r_l^(1)→−p RF by (21). If j=2 apply the same argument to this already convergent r_l^(1), giving g_l^(1)→−p² R²F and r_l^(2)→p² R²F. Passing (22) to L² yields respectively
           −p RF−F=a   if j=1,
           p² R²F−F=a  if j=2.                                        (23)

The exact normalization determines the low moments of F. The radial volume formula and |K_l|=κ_n give ∫ (1+δ_l r_l^(0))^n dω=1; boundedness and expansion imply ∫ r_l^(0)dω=O(δ_l), hence mean F=0. Scalar covariance of the uniform law exactly means for every trace-zero symmetric matrix A,
 ∫_{K_l} x^T A x dx=0.
In radial coordinates this becomes ∫ (1+δ_l r_l^(0))^{n+2} θ^T A θ dω=0. The degree-two harmonic θ^T A θ has zero mean; expand the power, divide by δ_l, and let l→∞ to obtain ∫ F θ^T A θ dω=0. Thus every degree-two spherical harmonic coefficient of F is zero. Symmetry also makes F even. Averaging (23) yields a=0 since R preserves means. Section 4's harmonic kernel calculation shows both operators in (23) have no nonzero even-degree kernel except degree two (and degree zero is already removed). Completeness of spherical harmonics in L² implies F=0. Consequently along this subsequence
          r_l^(0)→0, f_l^(0)→0 in L²,    a=0,                           (24)
where the second by (19). We emphasize that (24) alone does not contradict ||f_l^(0)||∞=1: thin spikes must still be excluded. The next step provides that uniform upgrade.

## 7. Two Radon passes turn L² vanishing into uniform vanishing

We first record a simple averaging identity. With R normalized as above, its square has a positive rotation-invariant kernel on S^p (acting on even functions here) equal to a fixed positive constant times
                   (1−(u·v)²)^{-1/2}                                 (25)
with respect to spherical area. This can be derived directly by writing the two equator constraints as delta integrals and integrating out the middle normal w: the kernel before normalization is ∫ δ(u·w)δ(v·w)dσ(w). For v not parallel to u, first restrict to w⊥u and then the second coarea factor is |P_{u⊥}v|^{-1}; the remaining sphere in the perpendicular intersection has fixed area. This is (25), including for p=2 where the remaining sphere is zero-dimensional. Convergence and the formula for bounded measurable functions follow from coarea and Fubini, or first for continuous functions and then positive monotone approximation. Since p≥2 the singularity of order one in p spherical dimensions is integrable at both antipodal poles. Rotational invariance gives uniform integrability of the kernel in u. In particular, for any uniformly bounded functions F_l→0 in L¹,
                ||R² |F_l| ||∞→0.                                   (26)
Indeed split (25) into the part bounded by a large M and the remaining positive tail, whose integral is uniformly small over u when M is large, then take l→∞ for the bounded part.

There is also an elementary shift inequality for local suprema under R: if v is at geodesic distance ≤t from u, a rotation carrying u to v with rotation angle ≤t sends its equator to that of v and displaces every θ by at most t. By positivity,
 sup_{dist(u,v)≤t} R(L_s F)(v) ≤ R(L_{s+t} F)(u)                       (27)
for any F and s,t≥0. All constants on t here are fixed; in particular they do not depend on l.

Let t_l=√δ_l and suppress the index l on the near-sphere functions. By (11),
 |g^(a)|≤C R L_{c t_l} f^(a)      (a=0,1).
By (8), and k^(a)=−r^(a)+Oδ_l from (6), any intermediate body also satisfies
 |f^(a)|≤C L_{c t_l} r^(a)+Oδ_l.                                     (28)
We permit a fixed larger c,C throughout, since all near-sphere constants are uniform.

For j=1, (22) with a=0 and (21) give r^(0)=r^(1)+o(1)=−g^(0)+o(1) uniformly. Thus (28), (11) and (27) imply
 |f^(0)|≤C L_{c t_l} g^(0)+o(1) ≤ C R L_{C t_l} f^(0)+o(1).
Apply L_{c t_l} to this inequality and use (27) once more, obtaining
 L_{c t_l} f^(0)≤C R L_{C' t_l} f^(0)+o(1).
Apply (11) to g^(0), then (28) via the first inequality again if needed. In particular
 |g^(0)|≤C R² L_{C' t_l} f^(0)+o(1).
From (24) and Lemma 3 with A=0, L_{C' t_l} f^(0)→0 in L¹ and remains uniformly bounded. Equation (26) gives ||g^(0)||∞→0, then (28) and the uniform relation r^(0)=−g^(0)+o(1) give ||f^(0)||∞→0. This contradicts ||f^(0)||∞=1.

For j=2, (22) with a=0 gives r^(0)=r^(2)+o(1)=−g^(1)+o(1). Also r^(1)=−g^(0)+Oδ_l. The same envelope and shift estimates now give directly
 |f^(0)|≤C L_{c t_l} g^(1)+o(1)≤ C R L_{C t_l} f^(1)+o(1),
 |f^(1)|≤C L_{c t_l} g^(0)+o(1)≤ C R L_{C t_l} f^(0)+o(1).
Combining the two with a local supremum of the second and shift (27) gives
 |f^(0)|≤ C R² L_{C' t_l} f^(0)+o(1).
Again Lemma 3, (24), and (26) force uniform f^(0)→0, the same contradiction. No derivative of the self-map in an unjustified Banach norm or pointwise regularity of its surface measures is assumed. The second application uses exactly the same near-sphere scale δ_l and the exact radial identity (21).

Therefore the assumed sequences cannot exist for either j, and there is a dimensional constant C giving d_0(K)≤C e_j(K) on all symmetric convex bodies (if e_j bounded below the John's bounded distance already suffices). Section 2 extends this to arbitrary origin-containing bodies. Together with the opposite elementary estimate this completes (2).

## 8. Sharpness, translative volumes and dimension two

The comparison is already two-sided for every body, which is stronger than an order-sharp upper example. To make the small-defect meaning explicit, take a fixed nonzero real even spherical harmonic Y of degree four and h_τ=1+τ Y, τ→0 through nonzero small real values. Since Y is smooth with bounded Hessian, h_τ>0 and ∇²h_τ+h_τ I>0 for sufficiently small |τ|; thus these are smooth strongly convex symmetric bodies tending to B. They are not ellipsoids for τ≠0: the square of an ellipsoid support is a quadratic form on the sphere, whereas h_τ² has a nonzero degree-eight harmonic component. Indeed for a nonzero degree-four homogeneous harmonic polynomial P, P² is not divisible over C by Q=Σ x_i² (irreducible for n≥3 and no harmonic nonzero divisible by Q by Fischer decomposition), so its top harmonic component does not vanish. Lower-order 1+2τY cannot cancel degree eight. The distances d_0→0 are positive, and (2) then implies e_j→0 with d_0/e_j bounded between positive dimensional constants. Thus no o(e_j) universal upper estimate is possible, already on smooth positive-curvature bodies. This sharpness argument does not require choosing a special C² topology for the stability theorem.

For the translative corollary, recenter a centrally symmetric K. Two translates K and K+v touch with disjoint interiors exactly when v∈∂(K−K)=∂(2K). By convexity and Fubini along v,
 |conv(K∪(K+v))|=|K+[0,v]|=|K|+h_{ΠK}(v).
At v=2ρ_K(u)u the excess over |K| is 2ρ_K(u) h_{ΠK}(u). Therefore its logarithmic oscillation over touching v equals osc log(ρ_K h_{ΠK})=2 e_1(K), since ρ_{U(K)}=κ_p/h_{ΠK}. Write the minimum and maximum excess as A,B. Every such excess is at least |K|: the central chord parallel to u has length 2ρ_K(u), and by symmetry and concavity of parallel chord lengths it is the largest such chord. Thus Fubini yields |K|≤2ρ_K(u)|P_{u⊥}K|. In particular |K|≤A≤B. If total touching volumes vary by ratio (|K|+B)/(|K|+A), then
 1≤ (|K|+B)/(|K|+A) ≤ B/A,
and B/A = 1+(B−A)/A ≤ 1+2[(|K|+B)/(|K|+A)−1].
For x≥0, log(1+2x)≤2log(1+x). Hence
 log((|K|+B)/(|K|+A)) ≤ log(B/A) ≤2log((|K|+B)/(|K|+A)).
Apply (2) with j=1 to obtain (3). The exact translative conjecture is an antecedent established in Zhang and Chen, not claimed as new; this is a sharp rate.

The assumption n≥3 is essential. In the plane the projection body of a symmetric K is 2 J K with J a right-angle rotation. Therefore T²(K)=K for every origin-symmetric planar K, and the normalized U=κ_1 T=2T satisfies U²(K)=K as well. Nonellipsoidal exact one-step returns exist, e.g. the regular centered hexagon (Zhang Remark 3.1 and Chen Remark 4.1). Their residuals vanish despite positive distance to ellipses, so (2) cannot hold in dimension two. This is consistent with the loss of the positive exponent s in the harmonic compactness lemma at p=1.

## 9. Prior and verification status

[Z] Yiqian Zhang, *A solution to Petty's polar projection problem*, actual arXiv:2611.17926v1, November 13, 2026, Theorem 1.1, https://arxiv.org/html/2611.17926v1. [C] Sihan Chen, *Fixed points of the polar projection body operator and its square*, actual Hexagon 2611.00401v1, November 12, 2026, Theorem 1.1, https://hexagonmath.org/pdf/2611.00401v1; also its Lemma 2.1, Proposition 3.1 and Remark 4.1. We explicitly import these exact zero-set theorems, not their priority or peer-review status. The Petty projection volume inequality and nonpolar projection volume problem are distinct from the residual in (1). Our previous manuscript on optimal small-deficit BM powers for the Petty projection inequality, immutable https://github.com/blakestone-x/math/blob/4f50fda60a0826336116cf3ca24656889032e68f/Geometry/Boroczky-LinWu-Petty-Stability-OptimalBanachMazurRates-CriticalLogarithmicDimension-20270101/paper.md treats that different volume deficit.

All sphere harmonic, Sobolev, convex geometric volume/area, radial-support and compactness inputs are standard and are given explicit estimates or derivations wherever lack of uniformity could affect the result. In particular the high-frequency band bound accommodates atoms of surface area measure; no approximation by smooth bodies with hidden curvature constants is used. The linear rate is a nonlinear compactness and uniform-upgrade result, not a formal differentiation of projection volume in the sup-support topology.

## Verification and current-prior receipt

Root, prior, discovery and combinatorics independently cold-reconstructed the complete 34,247-byte mathematical draft; all HARD. Root also reconstructed the editorial-repaired 34,224-byte version in full, including the exact origin/affine comparison, local near-sphere envelopes, low/high harmonic band and mass estimates, Vitali transfer, affine harmonic constraints, R² supremum upgrade for both iterates, two-sided sharpness and translative/rate/n=2 scope. No gap found. The repair changed malformed text escapes to the intended gradient and norm notation; no mathematical change. The exact zero-set inputs are actual Zhang arXiv:2611.17926v1 Theorem 1.1 and Chen Hexagon 2611.00401v1 Theorem 1.1, the latter's Lemma 2.1 and Proposition 3.1 explicit; both input statements and their exact dimensions were checked.

Independent direct and native AIRR/WRS prior searches through 16:17 UTC were scoped GREEN for the polar first and second return *quantitative* residual, and the separate translative touching-volume stability search through 16:20 was also scoped GREEN. The nearest ordinary projection iteration C²/curvature-density theorems and prior Petty volume-inequality stability are different. Current own repository directory aliases at pinned main 4f50fda60a0826336116cf3ca24656889032e68f were actually read: the Geometry, Convex-Geometry, Metric-Geometry and Random-Geometry trees contain different Petty volume-deficit/equilateral/nonpolar-volume work, not this fixed-point residual theorem. The exact classifications and their Horváth–Lángi corollary are fully credited to Zhang and Chen. No first solution of the original exact conjectures is asserted.