# Sharp quantitative stability of the fixed-volume c-affine isoperimetric inequality

Companion to the complete fixed-volume inequality for c-affine surface area, answering the open volume-normalization question in Artstein-Avidan's ICM 2026 invited lecture, DOI 10.1137/25M1803334, §6 after Definition 6.2. The exact underlying theorem is the double-Jensen fixed-volume manuscript frozen at SHA c42bfafa631bbff1133f0315123e5172ef7b68ce6f287c2df6139af1b77ad4b1. We retain its definitions and reproduce the needed scalar inequalities below. The new claim is quantitative global stability, not another named open-question count. The deficit is equivalent to a quadratic H² support-function distance modulo translations. The sharp Hausdorff modulus changes at ambient dimension five, with a necessary logarithm at the critical dimension. Neither exact optimal numerical constants nor uniformity as prescribed volume approaches zero or the unit ball are claimed.

Exact prior: Artstein-Avidan–Chor, arXiv:2505.19172v4 (Aug 20, 2025), https://arxiv.org/html/2505.19172, Eq. (3), classical affine isoperimetric bound Eq. (4), unconditional Theorem 3, fixed-radius ball value Remark 4, surface-area comparison Lemma 9. Schütt–Werner–Yalikun introduced the relative affine surface area via ball floating bodies, arXiv:2504.15488 and JLMS112 (2025). Their newer *Ball-convex bodies and L_p relative surface areas*, arXiv:2512.19836, https://arxiv.org/html/2512.19836, Proposition 3(ii), contains the uncorrected standard L_p affine isoperimetric upper bound, not the fixed-volume deficit stability; direct page has no stability match. Ordinary affine isoperimetry, isoperimetry, support-function geometry, first mixed-volume variation, spherical harmonic estimates, Sobolev and Bernstein estimates are standard. The mathematical contribution here is sharp global equivalence of this particular c-affine deficit to the H² norm and the resulting all-dimensional optimal Hausdorff orders (including logarithm). The spherical critical Sobolev mechanism itself is classical. Contemporary indexed searches for exact functional and Hausdorff stability found none, author Arnon Chor's current site lists the above 2025 paper, direct WRS exact source IDs and author and Diderot exact source and topic searches were clear for the base theorem. Priority remains provisional pending independent audits.

## 1. The statement

Fix n≥2, m=n−1 and an in-range radius 0<ρ<1. Let K be any nonsingleton intersection of unit Euclidean balls in R^n with |K|=κ_nρ^n. Let h=h_K on the unit sphere S^m, σ normalized sphere measure, B the unit ball. Write

    D(K)=[Ωc(ρB)−Ωc(K)]/ω_n,
    Ωc(ρB)=ω_n ρ^A(1−ρ)^q,   A=nm/(n+1), q=m/(n+1).

For a support function h define C_h=∇²_S h+h I acting on tangent spaces. Let P_1 be the L² projection onto the degree-one spherical harmonics; these are precisely translation support functions. Set

    v=h−P_1 h−ρ,        δ=inf_{x∈R^n} d_H(K,x+ρB).

Then there are positive finite constants depending only on n,ρ such that, on the entire original class,

    c ||v||_{H²(S^m)}² ≤ D(K) ≤ C ||v||_{H²(S^m)}².             (1)

Here the spectral H² norm uses weights (1+λ_k)^2 on squared coefficients and σ; equivalent standard conventions only rescale constants. Equivalently D is comparable to ∫||C_h−ρI||_F² dσ. For sufficiently small D>0,

    δ ≤ C Ψ_m(D),    Ψ_m(D)=
      sqrt(D)                           if m<4 (n≤4),
      sqrt(D log(1/D))                  if m=4 (n=5),
      D^(2/m)                           if m>4 (n≥6).          (2)

All three orders are optimal: for each fixed ρ there exist smooth positive-curvature unit-ball summands of volume exactly κ_nρ^n, with D_j→0 but δ_j≥c Ψ_m(D_j). Thus no smaller-order universal modulus is possible in any dimension, even on smooth strictly ball-convex bodies. The conclusion is sharp in asymptotic order, not a best-constant formula.

## 2. Geometry and the two scalar Jensen tangents

A ball body K is a summand of B: h_K+h_L=1 for a complementary support function. The homogeneous support functions have positive semidefinite distributional Hessians whose sum is the locally bounded Hessian of Euclidean norm off the origin. Hence h∈C^{1,1}(S^m), 0≤C_h≤I almost everywhere. The principal radii r_i are its m eigenvalues, and the exact source radius formulas, valid also when some r_i=0, are

    Ωc/ω_n=∫Φ(r)dσ,  Φ(r)=(∏r_i)^[n/(n+1)] (∏(1−r_i))^[1/(n+1)],
    Ω/ω_n=∫s^A dσ,  S/ω_n=∫s^m dσ,  s=(∏r_i)^(1/m).

These are the same standard formulas used in the fixed-volume theorem. Set f(s)=s^A(1−s)^q. Two-column generalized Hölder gives Φ(r)≤f(s), with equality at interior s and positive f(s) only when all radii are equal.

Put r*=n/(n+1). If ρ≤r*, use t=s^A, t0=ρ^A, the ordinary affine isoperimetric inequality ∫t≤t0, and the strictly concave function

    F(t)=t(1−t^(1/A))^q=f(s).

If ρ≥r*, use t=s^m, t0=ρ^m, the ordinary Euclidean isoperimetric inequality ∫t≥t0, and the strictly concave function

    G(t)=t^[n/(n+1)](1−t^(1/m))^q=f(s).

The scalar second derivatives are those in the fixed-volume proof. For completeness, F''=p q t^(p−1)(1−t^p)^(q−2)[−1−p+(1+pq)t^p]<0 with p=1/A. For G and a=n/(n+1), b=1/m, z=t^b, it is t^(a−2)(1−z)^(q−2) times

    a(a−1)(1−z)^2−qb(2a+b−1)z(1−z)+q(q−1)b²z²<0.

The f derivative changes sign from positive to negative at r*. Consequently, writing Q for F or G as appropriate, Q'(t0)(∫t−t0)≤0. This includes equality of the branches at r*. The precise tangent deficit is nonnegative and satisfies

    Q(t0)+Q'(t0)(t−t0)−Q(t) ≥ c(n,ρ)(t−t0)^2
                            ≥ c'(n,ρ)(s−ρ)^2                (3)

for every t∈[0,1]. Indeed the ratio of the first left-hand side to (t−t0)^2 is continuous and positive off t0, extends with limit −Q''(t0)/2>0 at t0, and remains strictly positive at both endpoints by strict concavity. Compactness gives its minimum. The second ratio follows similarly from the strict monotonicity of the fixed power map and its positive derivative at s=ρ; no uniformity at ρ=0 or1 is needed.

Subtracting Ωc from its ball value and inserting the scalar bound yields the exact decomposition

    D= f(ρ)−∫f(s) dσ + ∫[f(s)−Φ(r)]dσ
      ≥ c∫(s−ρ)^2 dσ + ∫[f(s)−Φ(r)]dσ.                      (4)

The first inequality follows by integrating (3) and using the sign of the linear tangent term. No lower bound on Q'' near endpoint t=0 is required.

## 3. Quantitative anisotropy of the curvature radii

We show that on the compact interior range |s−ρ|≤η, with η=min(ρ,1−ρ)/2,

    f(s)−Φ(r) ≥ c∑_{i=1}^m (r_i−s)^2.                        (5)

For m=1 this is automatic since the sum is zero. For m≥2, note each r_i≥s^m≥(ρ/2)^m=:l>0 because all other r_j≤1. If all r_i<1 let x_i=log r_i and g(x)=log(1−exp x). On [log l,0) one has g''(x)=−exp x/(1−exp x)^2≤−l. The strong concavity inequality at their mean x̄=log s gives

    ∑g(x_i) ≤ m g(x̄) − (l/2)∑(x_i−x̄)^2.

Exponentiating, and using |log r_i−log s|≥|r_i−s| because both r_i,s≤1, shows

    Φ(r) ≤ f(s) exp[−(l/(2(n+1)))∑(r_i−s)^2].

Since f(s) is bounded below by a positive constant on the stated compact interval and the sum of squares is bounded by m, we use 1−exp(−cy)≥c' y for 0≤y≤m and obtain (5). If some r_i=1, Φ(r)=0 and (5) holds directly, or by continuity from below. On the remaining set |s−ρ|>η, the sum ∑(r_i−ρ)^2≤m≤mη^−2(s−ρ)^2.

Combining (4), (5) and the scalar triangle inequality ∑(r_i−ρ)^2≤2∑(r_i−s)^2+2m(s−ρ)^2 yields the global coercive estimate

    D ≥ c ∫∑(r_i−ρ)^2 dσ = c ∫||C_h−ρI||_F² dσ.           (6)

No curvature lower bound on K is used; radii zero and one were allowed.

## 4. Equivalence to H² and the reverse bound under the exact volume constraint

The projection P_1 removes translations and has C_{P_1 h}=0. Hence C_h−ρI=C_v=∇²_S v+vI. The trace is (Δ_S+m)v. With λ_k=k(k+m−1) the eigenvalues of −Δ_S, and v having zero degree-one part,

    ||C_v||_2² ≥ (1/m)||(Δ_S+m)v||_2² ≥ c_m ||v||_{H²}²,

because |m−λ_k|/(1+λ_k) is bounded positively for k=0 and every k≥2. The reverse ||C_v||_2²≤C_m||v||_{H²}² follows from the standard Bochner identity on the unit sphere: ∫|∇² v|²=∫(Δv)^2−(m−1)∫|∇v|², plus the zero-order term. It extends to H² by density, including m=1. Thus (6) proves the first half of (1).

For the reverse inequality, use the exact fixed-volume condition to control the first-order linear term. Consider the interpolated support h_t=ρ+t v, 0≤t≤1. It is the Minkowski convex combination of ρB and the translated K with degree-one part removed, hence defines a convex body for every t and a ball summand. Its curvature matrix C_t=ρI+t C_v has eigenvalues in [0,1]; for t<1 it is positive definite. Standard Minkowski mixed-volume differentiation, valid for arbitrary convex bodies along such a Minkowski segment, gives

    V'(t)=ω_n∫ v det C_t dσ.

This follows either by differentiating the mixed-volume polynomial or by first variation against the difference of the two supports. The equality of surface area measures with the radius determinant is justified by the source formulas and Lipschitz support maps. The volumes at t=0,1 are equal exactly, so

    0=∫_0^1∫v det C_t dσ dt
      =ρ^m ∫v dσ + O(||v||_2 ||C_v||_2).

Indeed det on symmetric 0≤C≤I is Lipschitz in the Frobenius norm with fixed m, giving |det C_t−ρ^m|≤C_m t||C_v||_F. Thus |∫v dσ|≤C||C_v||_2² by the H² equivalence. Since ∫Δv=0, also |∫tr C_v|≤C||C_v||_2².

View Φ as a matrix function on 0≤C≤I:

    Φ(C)= (det C)^[n/(n+1)] (det(I−C))^[1/(n+1)].

It is continuous on the full compact matrix interval and smooth near ρI. Its derivative there is a constant multiple ℓ tr C_v by rotational invariance (or direct determinant differentiation). There is a global quadratic remainder bound

    |Φ(C)−Φ(ρI)−ℓ tr(C−ρI)| ≤ C(n,ρ)||C−ρI||_F².

Near ρI this is ordinary Taylor with uniformly bounded second derivative; outside a sufficiently small neighborhood use compactness and the lower bound on the squared distance. This handles possible singular endpoints of the matrix domain without differentiating there. Integrating and using the preceding fixed-volume estimate proves

    D ≤ C (|∫tr C_v|+||C_v||_2²) ≤ C'||v||_{H²}².

Together with (6), this proves global two-sided quadratic stability (1).

## 5. From H² to the sharp Hausdorff modulus

For support functions d_H(K,L)=||h_K−h_L||∞. Therefore δ=inf_{linear spherical ℓ}||v−ℓ||∞, where v is the canonical first-harmonic-free support difference. It obeys

    δ≤||v||∞≤(1+||P_1||_{C→C})δ

since v=(I−P_1)(v−ℓ). The finite-dimensional projection norm depends only on m. Translating K first so that it is contained in the unit ball gives |h|≤1; then removing P_1 preserves a dimensionally uniform bound on h−P_1h. With 0≤C_h≤I, we obtain ||Δ_S v||∞≤C_{m,ρ}. All assertions continue in the weak almost-everywhere sense from C^{1,1} regularity.

Let P_t=e^{tΔ_S} be the heat semigroup. The maximum principle (or contraction and the integral generator formula, by smooth approximation) gives ||v−P_t v||∞≤t||Δ_S v||∞≤Ct. For spherical harmonics Y_{k,j} orthonormal under σ, the addition formula ∑_j|Y_{k,j}(x)|²=d_k for the multiplicity d_k applies at every x. The spectral expression and Cauchy–Schwarz give

    ||P_t v||∞ ≤ ||v||_{H²} [∑_{k≥0} d_k e^(−2λ_k t)/(1+λ_k)^2]^(1/2).

For m≥2, d_k≈_m k^(m−1) for k≥1; this follows from the dimension formula binom(k+m,m)−binom(k+m−2,m). For m=1, d_k=2 for k≥1. Since λ_k≈k², comparison of the sum with the integral of k^(m−5)e^(−c k² t) gives, for 0<t≤1/2, an upper bound C times 1 if m<4, log(1/t) if m=4, and t^−(m−4)/2 if m>4. In the first case let t→0. In the second choose t=sqrt(D) (for D small). In the last choose t=D^(2/m), balancing t against sqrt(D)t^−(m−4)/4. The first half of (1) now yields exactly (2).

## 6. Exact-volume sharp examples, with smooth radii strictly between 0 and 1

We repeatedly use the following elementary adjustment. Suppose u is smooth, with ||u||∞→0 and ||C_u||∞≤η for a sufficiently small fixed η<min(ρ,1−ρ)/4. Then h=ρ+u+c can be adjusted to exactly |K|=κ_nρ^n by a constant c satisfying |c|≤C∫|u|dσ. Indeed the path ρ+t u has radius matrix ρI+t C_u uniformly bounded above and below away from 0 and1, and hence its volume variation is bounded in magnitude by C∫|u| via the mixed-volume derivative. The derivative of volume in the constant support direction is ω_n∫det C_{ρ+u+c}, uniformly positive for |c| small, so the intermediate value theorem gives the claimed unique small c. The resulting C_h remains strictly between 0 and I and h and 1−h are support functions by the standard positive-curvature support criterion (their homogeneous Hessians are positive semidefinite). It therefore defines a smooth strictly ball-convex summand. Translation does not affect volume, curvature, or deficit. The canonical v=(I−P_1)u+c; boundedness of P_1 in both H² and C norms is allowed. We construct families with δ comparable to ||v||∞ by Section 5 and use D≈||v||_{H²}² from (1).

**Case m<4.** Choose a fixed nonzero real degree-two spherical harmonic Y, let u=εY for ε→0. Then |c|≤Cε, but in fact c=O(ε²): the first-order term in the volume variation vanishes since ∫Y=0 and the determinant difference is O(ε). Thus v=εY+c, H² norm comparable to ε, sup norm comparable to ε, and D comparable to ε². This proves sharp square-root order.

**Case m>4.** Fix pole p and a smooth nonnegative bump ψ supported in a unit ball of the tangent plane, ψ(0)=1. In normal coordinates around p use

    u_ε(exp_p y)=η ε ψ(y/sqrt(ε)),

extended by zero (smooth because ψ is compactly supported strictly inside the unit ball). The parameter η>0 is fixed sufficiently small depending on n,ρ and ψ. Normal-coordinate metric bounds give ||C_u||∞≤Cη uniformly, and the support has sphere measure O(ε^(m/2)). Pointwise |u|≤η ε, |∇u|≤Cη sqrt(ε), |∇²u|≤Cη. Thus ||u||_{H²}²≤Cη² ε^(m/2), while ∫|u|≤Cη ε^(1+m/2). Both the volume-adjusting constant and the removed first harmonic in C and H² norms are O(η ε^(1+m/2)); the latter bound follows from its finite coefficient integrals against bounded coordinate functions. So v(p)≥ηε/2 for small ε, δ≥cε, and D≤Cε^(m/2). The upper bound (2) applied to these bodies yields also D≥cε^(m/2). This proves optimality of the high-dimensional exponent 2/m.

**Case m=4.** Fix pole p and set Z_k(x,p)=∑_{j=1}^{d_k} Y_{k,j}(x)Y_{k,j}(p) using a real orthonormal harmonic basis. Let

    u_N(x)=ε_N ∑_{k=2}^N Z_k(x,p)/(1+λ_k)^2,
    ε_N=η/N²,

with fixed sufficiently small η>0. By the addition formula Z_k(p,p)=d_k, |Z_k(x,p)|≤d_k, and d_k≈k³. Thus

    u_N(p)≈ε_N log N,   ||u_N||∞≤Cε_N log N,
    ||u_N||_{H²}²≈ε_N² log N,   ||u_N||_2≤Cε_N.

The H² identity uses orthogonality and ∫ Z_k(x,p)^2 dσ=d_k; the L² sum ∑d_k/(1+λ_k)^4 converges. Along any unit-speed great circle Z_k is a trigonometric polynomial of degree at most k (restriction of a homogeneous harmonic polynomial). The classical trigonometric Bernstein inequality gives its second derivative uniformly bounded by k²d_k. This is exactly the covariant directional Hessian; hence ||C_{Z_k}||∞≤C(1+k²)d_k. Summing yields

    ||C_{u_N}||∞≤Cε_N∑_{k=2}^N (1+k²)d_k/(1+λ_k)^2
               ≤Cε_N N²=Cη.

Taking η small ensures eligibility for the exact-volume adjustment. The correction c_N obeys |c_N|≤C||u_N||_2=O(ε_N) and u_N has no degree-one or zero part. Therefore v=u_N+c_N has ||v||_{H²}²≈ε_N² log N and v(p)≥c ε_N log N. We obtain D≈ε_N² log N, log(1/D)≈log N, and δ≥c ε_N log N≈sqrt(D log(1/D)). This explicitly proves necessity of the critical logarithm, not merely the absence of a direct H² embedding.

This completes the sharp all-dimensional Hausdorff stability and the global H² equivalence. The dimensional transition is a property of the Euclidean Hausdorff metric modulo translations at fixed prescribed volume, not of the unconstrained Ωc maximum alone. No extrapolation to arbitrary L_p relative surface area or other intrinsic-volume normalizations is asserted here.
