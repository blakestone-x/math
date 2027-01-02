# Sharp total fourth-power sensitivity and the fourth joint moment in Ball's Santaló inequality

## Statements

There are two independent mathematical contributions. The first is a sharp refinement of total ℓ4-sensitivity of an arbitrary linear subspace (equivalently a finite spanning measure). The second combines this with the previously established all-positive directional polar moment-body inclusion to obtain the exact full fourth joint moment inequality for even polar pairs. The original p=2 joint inequality of Ball was proved by Böröczky–Patsalos–Saroglou, arXiv:2602.20325; it is not claimed new. The earlier directional all-p extension did not establish full higher joint moments.

Let μ be a finite nonnegative measure on R^n, with finite fourth absolute moment, such that its support is not contained in any proper linear subspace. Define

`H_μ(v)=(∫ |x·v|⁴ μ(dx))^{1/4},   H_μ^*(x)=sup_{v≠0}|x·v|/H_μ(v).`

Both are norms on R^n. The total fourth-power sensitivity is

`S_4(μ)=∫ H_μ^*(x)^4 μ(dx).`                          (1)

**Theorem A.** For every such μ,

`S_4(μ) ≤ n(n+2)/3,`                                   (2)

with the exact equality characterization described below in L4 Lewis position: the fourth-moment weighted angular probability measure must be a spherical projective fourth-moment design (its entire fourth tensor equals the rotation-invariant one). This includes the uniform spherical measure and finite weighted spherical fourth designs. No symmetry assumption on μ is needed.

For a real matrix M of full column rank n having nonzero row vectors m_i (zero rows may be removed), its ordinary ℓ4 row sensitivity is

`s_i= sup_{v≠0} |m_i·v|⁴/Σ_j |m_j·v|⁴.`

Apply (2) to the sum of point masses μ=Σ_i δ_{m_i}: the exact total sensitivity bound is Σ_i s_i≤n(n+2)/3, including the finite sharp constant. For rank r replace n by r by restriction to the row span. This improves the ordinary dimension-squared worst-case bound by a factor tending to three; it is a statement about exact total sensitivity, not a new row-sampling algorithm.

**Theorem B.** Suppose f,g are nonnegative Borel functions of positive finite integrals and finite fourth absolute moments on R^n; f is even. Suppose a measurable radial target ρ:[0,∞)→[0,∞) has c=∫ |x_1|⁴ ρ(|x|²)dx finite and positive, and

`f(x)g(y)≤ρ(x·y)²   whenever x·y>0.`                  (3)

Then

`∫∫ |x·y|⁴ f(x)g(y)dxdy ≤ [n(n+2)/3] c²`
`                              = ∫∫ |x·y|⁴ ρ(|x|²)ρ(|y|²)dxdy.`       (4)

The right-hand equality is simply radial integration. The estimate is exact for the two standard polar targets:

(i) If K is any origin-symmetric convex body and L⊆K° a convex body with the origin in its interior, then

`∫_K∫_L (x·y)⁴ dxdy ≤ 3n κ_n²/[(n+2)(n+4)²],`          (5)

where κ_n is Euclidean n-ball volume. Equality holds exactly when K is an origin-centered ellipsoid and L=K°.

(ii) If f,g are positive continuous functions under (3) with ρ(s)=e^{−s/2}, then

`∫∫ (x·y)⁴ f(x)g(y)dxdy ≤ 3n(n+2)(2π)^n,`              (6)

with equality exactly for the reciprocal Gaussian pairs
f(x)=a e^{−xᵀAx/2}, g(y)=a^{−1}e^{−yᵀA^{-1}y/2}, a>0, A positive definite symmetric.
The inequality itself holds without positive-continuity assumptions as in (3); the equality characterization above is restricted to that positive continuous class. In particular it applies to f=e^{−φ}, g=e^{−φ*} for an even convex function whenever the stated integrability holds. No all-p joint-moment or finite-radius coupled Santaló conclusion is asserted.

## 1. Normalization and Lewis position, with a direct proof

The invariant (1) is unchanged by invertible linear pushforward of μ: H_{A#μ}(v)=H_μ(Aᵀv), and H_{A#μ}^*(Ax)=H_μ^*(x). It is also unchanged by multiplying μ by a positive scalar. We may therefore choose an L4 Lewis position.

Here is a direct construction, avoiding reliance on algorithmic Lewis-weight theorems. Minimize

`J(A)=∫ |Ax|⁴ μ(dx)`

over positive definite symmetric A with det A=1. The spanning and finite fourth moment assumptions give c_0=min_{|v|=1}∫|v·x|⁴ μ(dx)>0 by continuity and compactness. Hence J(A)≥c_0‖A‖_{op}⁴ (project onto a top eigenvector), so a minimizing sequence has bounded operator norm. The fixed determinant then bounds the least eigenvalue away from zero. The minimum exists by compactness and continuity.

Let A_0 be a minimizer. It also minimizes over all real det-one linear maps, by polar decomposition and rotational invariance of Euclidean norm. Hence for every traceless symmetric B the first variation through e^{tB}A_0 vanishes:

`0=4∫ |A_0x|² (A_0x)ᵀB(A_0x) μ(dx).`

Differentiation under the integral is justified by a uniform fourth-moment majorant for small t. Consequently ∫|z|²zzᵀ μ_0(dz) is a positive scalar times I for μ_0=A_{0#}μ. Its trace is ∫|z|⁴ μ_0(dz). Let this latter mass be C>0, and define angular probability σ on S^{n−1} by the radial pushforward of |z|⁴ μ_0(dz)/C under z→z/|z| (zero vectors have zero weight). Then

`E_σ uuᵀ=I/n.`                                       (7)

Let
`h(v)^4= E_σ |u·v|⁴.`
Because H_{μ_0}=C^{1/4}h, homogeneity of its dual and the angular measure definition give the exact identity

`S_4(μ)= E_σ s(u),    s(u)=max_{|v|=1} |u·v|⁴/E_σ |w·v|⁴.`         (8)

The denominator is bounded away from zero on the sphere even without spanning arguments, since (7) and Cauchy–Schwarz imply E|w·v|⁴≥1/n². The maximum exists; s is continuous and finite.

## 2. Rank-sensitive sharp sensitivity via the quadratic lift

Assume n≥2; n=1 gives (2) with equality directly by homogeneity. Let ℋ be the real inner-product space of traceless symmetric n×n matrices with Frobenius product. Its dimension is

`d_0=n(n+1)/2−1=(n−1)(n+2)/2.`

Write U(u)=uuᵀ−I/n∈ℋ and define the positive semidefinite covariance operator

`T=E_σ U(u)⊗U(u),`

where (U⊗U)H=〈U,H〉U. By (7), E U=0 and ‖U‖²=1−1/n. Let d=rank T>0. In fact U(u)∈range T for σ-almost every u: for an orthonormal basis of ker T the squared scalar products have expectation zero, so all vanish simultaneously almost everywhere. Define for such u the leverage scalar

`a(u)=〈U(u),T^+ U(u)〉,`

where T^+ is the inverse on range T and zero on its orthogonal complement. Then

`E_σ a(u)=tr(T^+T)=d.`                               (9)

We have the dimensionally exact operator bound T⪯I_ℋ/n. Indeed, for every H∈ℋ,

〈H,TH〉=E(uᵀHu)²≤E(uᵀH²u)=tr(H²)/n,

by ordinary Cauchy–Schwarz with |u|=1, then (7). Thus T^+⪰ nI on its range. Since ‖U‖²=(n−1)/n,

`a(u)≥n−1.`                                          (10)

For arbitrary unit v, put V=vvᵀ−I/n, and b=〈V,TV〉≥0. The exact denominator decomposes as

`E_σ(w·v)⁴ = E(1/n+〈U(w),V〉)²=1/n²+b.`              (11)

Here the centered term has zero mean by (7). Also the numerator is controlled by both its unit-vector trivial upper bound and the covariance Cauchy bound:

`(u·v)²=1/n+〈U(u),V〉 ≤ min(1,1/n+√(a(u)b)).`          (12)

The latter inequality follows by writing the scalar product as
〈(T^+)^{1/2}U,T^{1/2}V〉 since U belongs to range T.

Combining (11)–(12), setting c=1/n and a=a(u), gives

`|u·v|⁴/E|w·v|⁴ ≤ min(1,(c+√(ab))²)/(c²+b).`

As b ranges over [0,∞), this last upper envelope attains its maximum at

`b_0=(1−c)²/a.`

To check it exactly: for b≤b_0 use (c+√(ab))²/(c²+b). Its derivative as a function of √b is nonnegative up to √b=c√a (differentiate, or apply the elementary scalar product ratio). Condition (10), a≥n−1=(1−c)/c, ensures b_0≤c²a. For b≥b_0 the upper envelope is 1/(c²+b), decreasing. Thus pointwise

`s(u) ≤ n² a(u)/[a(u)+(n−1)²].`                       (13)

This is stronger than the usual Lewis upper bound. The function of a on the right is strictly concave, so by (8)–(9),

`S_4(μ) ≤ n² d/[d+(n−1)²] ≤ n²d_0/[d_0+(n−1)²]=n(n+2)/3.`        (14)

We have proved a rank-sensitive bound depending on the actual quadratic-lift rank d in Lewis position. It also follows from (9)–(10) that d≥n−1. The visible rank-sensitive upper bound is attained, for example, by angular measures supported on an orthonormal basis when d=n−1, and by spherical fourth-moment designs for d=d_0.

### Exact equality

For the first inequality in (14), equality holds if and only if T is a scalar multiple of the orthogonal projection onto its range. More precisely,

`T=[(n−1)/(nd)] Π_range(T).`                            (15)

Indeed equality forces a=d almost everywhere by strict concavity. It also forces pointwise equality in (13) almost everywhere. Choose a maximizing v in (8) for such u. The scalar upper envelope has a unique maximum at b_0, including the endpoint case a=n−1 (strict increase before and strict decrease after the crossover). Equality at that maximum forces |u·v|=1 by (12), hence v=±u and V=U. The covariance Cauchy–Schwarz equality then forces T U to be proportional to U. More explicitly, T^{1/2}U and (T^+)^{1/2}U are proportional, so T U=λ_u U; since a=d and ‖U‖²=(n−1)/n, λ_u=(n−1)/(nd). The vectors U(u) for almost every u span range T by the definition of its covariance (otherwise a nonzero vector in that range would have zero quadratic form). This proves (15).

Conversely if (15) holds, then a=d, and at v=u we have b=(n−1)²/(n²d)=b_0. The exact quotient (11)–(12) is the right-hand side of (13), so equality follows.

The universal coefficient requires full rank d=d_0 in addition to (15). Since d_0=(n−1)(n+2)/2, this says exactly T=2I_ℋ/[n(n+2)]. For every v, (11) then yields E|u·v|⁴=3|v|⁴/[n(n+2)]. Conversely this quartic identity is equivalent to the full rotation-invariant fourth moment tensor by polarization, and given (7) implies T=2I/[n(n+2)]. Thus equality in (2) is exactly the angular fourth-design condition claimed. The uniform sphere attains it, since its fourth moment E u_1⁴=3/[n(n+2)] (standard rotational symmetry or Gaussian polar integration). The finite matrix constant is also sharp, not merely a continuum limit: approximate the uniform sphere by finite weighted measures with converging fourth tensors, or use the following exact finite design. Give total mass 2/(n+2) to the uniform coordinate-axis probability on ±e_i, and total mass n/(n+2) to the uniform sign probability on {±1/√n}^n. Both are isotropic; the mixed fourth moments satisfy E u_i⁴=3/[n(n+2)] and E u_i²u_j²=1/[n(n+2)] for i≠j, and sign symmetry annihilates all odd-coordinate terms. Encode each weighted atom u with row w^{1/4}u. Its Lewis angular measure is exactly the displayed design, giving equality in (2) for a finite real matrix.

## 3. Transfer to the full joint fourth moment

Use the all-positive directional moment-polar inclusion from the existing proof packet, immutable source

https://raw.githubusercontent.com/blakestone-x/math/723c2dead3f1cf2ca2b9cffb8871a0d58c83ef0d/Geometry/BoroczkyPatsalosSaroglou-Ball-AllRealMomentPolarInclusion-FunctionalGeometricDuality-20270102/proof.md

Theorem A is its geometric case and Theorem B its functional case. Its exact normalization is: put b_f(v)=(∫|x·v|^p f(x)dx/c)^{1/p}, and Z_f={v:b_f(v)≤1}; similarly g. Under (3) for real p>0, and even f, the inclusion is Z_g°⊆Z_f. For convex Z_f (in particular at p=4), the support functions are h_{Z_g°}=b_g and h_{Z_f}=b_f^*. Hence at p=4, with the unnormalized H_f=H_{f dx}=c^{1/4} b_f and H_g similarly,

`H_g(x)/c^{1/4}≤ c^{1/4} H_f^*(x),`
`H_g(x)^4≤ c² H_f^*(x)^4.`                            (16)

Notice the factor c², not c⁴: c is the raw one-direction fourth integral, not its fourth root. Integrating (16) against f(x)dx, using Tonelli and Theorem A of the present note,

`∫∫ |x·y|⁴ f(x)g(y)dxdy =∫ H_g(x)^4 f(x)dx`
`                            ≤ c² S_4(f dx) ≤ c² n(n+2)/3.`

The spanning requirement for f dx is automatic from its positive finite integral as a Lebesgue density. For the radial target f_0(x)=ρ(|x|²), put J=∫|x|⁴ f_0(x)dx; Euclidean polar coordinates yield c=J E_{sphere}u_1⁴=3J/[n(n+2)]. Thus ∫∫|x·y|⁴ f_0(x)f_0(y)dxdy=cJ=c²n(n+2)/3, proving (4). No radial-target equality is claimed unless it forms an admissible pair; the ball and Gaussian do.

For the geometric case take f=1_K, g=1_L and ρ=1_[0,1]. Polar containment ensures the pairing constraint for positive inner products. The earlier theorem gives the same inclusion with c=b_{n,4}=3κ_n/[(n+2)(n+4)]. Formula (4) becomes (5). That prior theorem proves strictness in every nonzero support direction unless K and L are reciprocal ellipsoids. Thus unless they are such ellipsoids, (16) is strictly smaller on every x≠0, and on a set of positive f-measure, yielding strictness of the joint inequality. For reciprocal ellipsoids, linear change x=A u, y=A^{-T} v preserves both the pairing and the product of Lebesgue volume elements, so equality follows from the ball.

For the Gaussian case c=3(2π)^{n/2}, giving (6). Under positive continuity the earlier theorem's exact contact characterization (its Eq. (6)) states that equality in even one direction occurs precisely for the reciprocal Gaussian functions written above. Otherwise (16) is again strict for all x≠0 and integrating gives strictness. Reciprocal Gaussians give equality by linear change and cancellation of their opposite multiplicative factors. No extra equality assertion outside the earlier theorem's verified regularity hypotheses is made.

## 4. Consequences and boundaries

The p=4 statement is a full joint higher-moment theorem, in contrast to the prior directional inclusion. For even convex Legendre pairs in the Gaussian target, it gives the Gaussian-sharp fourth coefficient in the coupled moment expansion, in addition to the p=0 and p=2 antecedents. It does not prove the complete finite-radius coupled inequality, which would need all higher moments or a different summation argument.

The pointwise bound (13) can also be expressed in terms of the angular weights and quadratic lifted leverage scores for finite matrices. In a Lewis normalization with angular mass weights w_i summing to one, let λ_i=w_i a(u_i) be the leverage scores of the centered traceless quadratic lift. The ordinary ℓ4 row sensitivity satisfies

`s_i ≤ n² w_i λ_i/[λ_i+(n−1)²w_i].`

Both sides are computed from the finite angular frame; summing recovers (14). The proof needs no assumptions on the number of rows, equal weights, or symmetries.

## 5. Source scope and pending independent review

- K. J. Böröczky, K. Patsalos and C. Saroglou, *On Ball's conjectured Santaló type inequality*, arXiv:2602.20325v3 (actual primary), Theorems 1.2–1.3 and Corollary 1.4 prove the p=2 joint and directional inequalities and functional p=2 variant. They are expressly credited.
- The immutable all-real directional extension cited in §3 is the key imported tool for p=4 and proves the precise normalization and contact statements. No re-proof of the Yao–Yao equipartition or weighted-orthant transfer is claimed.
- Lp Lewis weights and usual general total sensitivity bounds d^{max(1,p/2)} are classical in subspace sampling. See e.g. Woodruff–Yasuda, *Sharper Bounds for ℓ_p Sensitivity Sampling*, PMLR (2023), and related work in their primary papers. The new content here is the sharp L4 finite coefficient, rank-sensitive and pointwise refinements, equality classification, and its full polar fourth-moment transfer. Lewis normalization was also given directly in §1.
- Related higher-moment or coupled Santaló questions and newer preprints are to be screened separately before release; no unrestricted all-p higher-joint or finite-radius claim.

Current raw registry, canonical own repository, independent cold proof and exact source verification receipts pending.

## Final independent verification and priority receipt
Four independent cold reconstructions (director, discovery, combinatorics, and prior lanes) returned HARD on the exact 16,032-byte mathematical proof, including determinant-one Lewis normalization, quadratic-lift rank and scalar envelope, sharp equality and explicit finite design, normalized moment-polar transfer with c², exact radial/ball/Gaussian constants, and contact-based equality in the stated classes. Current direct primary search and WRS 14,045 / AIRR 5,340 raw broad screening found no matching exact L4 sensitivity coefficient or full fourth joint Santaló inequality; prior ordinary Lewis bounds, BPS original p=2, λ-convex directional adjacent work and our immutable all-p directional theorem are explicitly credited. Director's fresh main tree e4ccd5cc broad L4SharpSensitivity/FourthMoment Ball Santaló aliases returned zero matching own packets. No general real-p or even-p joint extension is claimed.
