# Krishnapur–Yogeshwaran finite-perimeter covariance extension: anisotropic common-jump formula for general stationary random measures

Mathematical research candidate, 25 December 2026. Krishnapur and Yogeshwaran [1], arXiv:2411.08848v2, Theorem 3.1(2) and the paragraph immediately after it on printed p17, explicitly expect their surface-order covariance formula for C¹ domains to extend to Lipschitz domains or even sets of finite perimeter. We establish precisely the finite-perimeter extension in every dimension, and more generally the bilinear common-jump formula for BV test functions with one bounded factor. Their exact covariance representation, C¹ theorem, and all earlier variance and planar isotropic results are prior. In particular [1] already credits Levi–Marzo–Ortega-Cerdà [3] for determinantal finite-perimeter variance, Sodin–Wennman–Yakir [4, Thm1.3] for planar isotropic covariance beyond smooth curves, and Antezana–Levi–Marzo–Ortega-Cerdà [2] for BV variance asymptotics of isotropic point processes, including weaker spectral-integrability hypotheses and logarithmic/fractional regimes. We do not claim those prior results. Our distinct scope is all stationary random measures in [1]'s covariance-measure setting, with no isotropy, exact general BV bilinear covariance on aligned common jump surfaces, and hence the conjectured full finite-perimeter extension. Internal mathematical audits and provisional priority review are required.

## 1. Statement

Let X be a stationary random measure on R^d, d≥1, in the covariance framework of [1], with finite first and second intensities on bounded regions. Write its reduced covariance measure as C=λ_D δ_0+K, where λ_D is the diagonal intensity and K is the even signed truncated correlation measure. Assume K has finite total variation and

    λ_D+K(R^d)=0,               ∫ |z| |K|(dz)<∞.                         (1)

These are exactly the hyperuniform cancellation and first absolute moment assumptions of [1, Theorem 3.1(2)], with no isotropy of K assumed. In terms of C they are C(R^d)=0 and finite first absolute moment. For real test functions f,g∈L¹(R^d)∩L²(R^d), write X_L(f)=∫ f(u/L) X(du). All such statistics are well-defined and finite-variance by [1]'s covariance formula (2.3). Equivalence of a.e.-equal Lebesgue representatives also holds for stationary random measures in this setting because the intensity is a constant times Lebesgue measure, so the expected mass of a Lebesgue-null set is zero.

For a BV function f its approximate jump set is J_f, and the jump normal ν_f (unit vector) is defined up to reversing both the normal and the two one-sided approximate traces f^+,f^−. At H^{d−1}-almost every point of J_f∩J_g the two tangent hyperplanes agree, so align both jump orientations with a common unit normal n(x), and write

    [f]_n(x)=f^+(x)−f^−(x),     [g]_n(x)=g^+(x)−g^−(x).

The product is independent of the simultaneous reversal of n. For n on the unit sphere define the direction-dependent surface coefficient

    γ(n) := −(1/2) ∫ |z·n| K(dz).                                        (2)

This is a finite continuous even function by (1).

**Theorem.** Let f,g∈BV(R^d)∩L²(R^d), with at least one of f,g bounded. Here BV includes membership in L¹. Then

    lim_(L→∞) L^(1−d) Cov(X_L(f),X_L(g))
      = ∫_(J_f∩J_g) γ(n(x)) [f]_n(x)[g]_n(x) dH^(d−1)(x).                (3)

The integral is absolutely convergent. If at least one of the functions has no approximate jumps, this surface-order limit is zero. In particular for measurable finite-volume sets A,B of finite perimeter, not necessarily connected, bounded, open, or full-dimensional in a topological sense,

    lim_(L→∞) L^(1−d) Cov(X(LA),X(LB))
       = ∫_(∂*A∩∂*B) ε(x) γ(n_A(x)) dH^(d−1)(x),                        (4)

where ∂* denotes the reduced boundary, n_A,n_B are outward measure-theoretic normals, and ε=+1 when n_A=n_B, −1 when n_A=−n_B (zero otherwise, a null exceptional set on the common reduced boundary). In particular disjoint reduced boundaries give zero coefficient; shared interface with opposite sides gives negative sign. Formula (4) recovers [1, Eq. (3.1)] in its C¹ case. It proves the p17 finite-perimeter expectation in [1], using the exact reduced-boundary interpretation that is invariant under null-set changes. 

Moreover γ(n)≥0 in every direction and has the exact spectral expression

    γ(n) = (1/π) ∫_0^∞ Ĉ(t n)/t² dt,                                    (5)

using Fourier convention Ĉ(ξ)=∫ e^(i ξ·z) C(dz). Thus γ(n)=0 iff Ĉ(t n)=0 for all real t. No positivity in every direction is assumed. For any finite collection of bounded BV test functions, the limiting covariance matrix is the Gram matrix of their aligned jump functions on the union of their jump hypersurfaces with common weight γ(n); a linear combination has zero normalized variance limit exactly when its jump combination vanishes H^{d−1}-almost everywhere on the positive-γ part. These are covariance/variance limits, not a general Gaussian central limit theorem.

The volume-order part of [1, Theorem 3.1(1)] also holds for all real L¹∩L² test functions without any BV assumption whenever K has finite total variation, whether or not the cancellation in (1) holds:

    lim_(L→∞) L^−d Cov(X_L(f),X_L(g)) = C(R^d) ∫ f g.                    (6)

This is an immediate standard consequence of the prior covariance identity and L² translation continuity; it is included for completeness, not asserted as new.

## 2. Exact directional BV jump-product limit

We first prove a geometric/analytic lemma. It uses the classical BV slicing and reduced-boundary structure, not a new general BV representation theorem. By symmetry assume g bounded. For z∈R^d,

    H_t(z)=(1/t)∫ [f(x+t z)−f(x)][g(x+t z)−g(x)] dx,     t>0.

We claim

    H_t(z) → ∫_(J_f∩J_g) [f]_n[g]_n |z·n| dH^(d−1),                    (7)
    |H_t(z)| ≤ 2∥g∥∞ |z| |Df|(R^d)      for all t>0,z.                  (8)

The bound follows from the BV translation inequality ∥f(·+t z)−f∥₁≤t |z| |Df|(R^d), also immediate by slicing or approximation with smooth functions. In (7) the integral is absolutely bounded by 2∥g∥∞ |z| times the total f jump variation and hence by the same RHS.

For the proof of (7), z=0 is trivial. Put e=z/|z|. Decompose x=r+u e with r∈e^⊥ and u∈R. The classical BV slicing theorem (Ambrosio–Fusco–Pallara [5], Theorems 3.107–3.108) asserts for this fixed e that for H^{d−1}-almost every r the restrictions F_r(u)=f(r+u e), G_r(u)=g(r+u e) are BV functions on R, and the integrals of their one-dimensional variation measures equal the directional total variations |D_e f|(R^d), |D_e g|(R^d). The jump part also slices: for almost every such line the one-dimensional jumps correspond exactly, up to null-set choices, to intersections with the approximate jump sets having nonzero projected normal e·ν. At those intersections the jump of the increasing-u trace equals the ambient jump oriented toward e, i.e. ambient trace difference times sign(e·ν). We use these standard slicing facts for the same fixed direction e in both functions, so their exceptional base sets can be united. The projection formula for countably rectifiable hypersurfaces has Jacobian |e·n|; points with |e·n|=0 project to a null set. These facts also follow from the coarea form of the BV slicing theorem and the area formula.

We now need a one-dimensional identity, valid for any real F,G∈BV(R), one may be unbounded across different slices but each one-dimensional BV representative has finite total variation. Let m=DF,n=DG be their finite signed derivative measures. For ℓ>0,

    F(u+ℓ)−F(u)=m((u,u+ℓ]),
    G(u+ℓ)−G(u)=n((u,u+ℓ])

for almost every u, using the right-continuous representative with arbitrary endpoint convention on a null set. Multiplying, integrating over u, and using Fubini for signed finite measures gives exactly

    (1/ℓ)∫ (F(u+ℓ)−F(u))(G(u+ℓ)−G(u)) du
       = ∬ (1−|v−w|/ℓ)_+ m(dv)n(dw).                                    (9)

Indeed the allowed u for both v,w lying in (u,u+ℓ] has length (ℓ−|v−w|)_+. The integrability for Fubini follows already from the bound 1 on the kernel against |m|⊗|n|, finite on R². The kernel tends pointwise to the indicator {v=w}. Dominated convergence against this product of finite signed measures gives the limit

    Σ_v m({v}) n({v}),                                                   (10)

summing only the shared atoms. This follows by the Fubini formula for the diagonal, or by countability of the atom sets. The atoms are exactly the signed differences of the one-dimensional BV traces. Thus (10) contains only the common jumps; no diffuse variation or Cantor part contributes. This argument is the elementary derivative-measure version of the jump-product limit, with all slice regularity supplied by the standard BV theorem above.

Apply (9)–(10) on almost every line with ℓ=t |z|. For every ℓ the absolute value of the one-dimensional normalized product is bounded by 2∥g∥∞ |DF_r|(R), using the translation inequality in one dimension. Fubini and the integrability of the slice variation give dominated convergence over r. Hence the limit H_t(z) is |z| times the integral over r of the sum of products of common jumps on that line. On J_f∩J_g the countably rectifiable sets have common tangent hyperplanes H^{d−1}-almost everywhere: standard uniqueness of approximate tangent plane on their intersection gives this, so their normals differ by sign only. Choose the same n for both. At an actual transverse line crossing, both increasing-u signed jumps are the aligned ambient trace differences [f]_n,[g]_n each multiplied by sign(e·n); their product is therefore [f]_n[g]_n. The area formula for the orthogonal projection onto e^⊥, restricted to J_f∩J_g, turns the integral over base points of the sum over intersections into

    ∫_(J_f∩J_g) [f]_n[g]_n |e·n| dH^(d−1).

The formula applies to each positive and negative part, which are integrable because [g]_n is bounded by 2∥g∥∞ and ∫_(J_f)|[f]| dH^(d−1)≤|Df|(R^d). Non-transverse intersections have zero projection Jacobian. This proves (7) after multiplication by |z|. When d=1 there is simply the single line calculation (9) and H⁰ counting measure. The reasoning works for unbounded spatial supports because the total variations are finite, not because of compact support of the functions.

For indicators, there is also a shorter check requiring only the standard directional translation formula for BV total variation. Let f=1_A,g=1_B,h=f−g∈{−1,0,1}. For any translate increment Δ, the integer values give the elementary identities

    2 (Δf)(Δg) = |Δf|+|Δg|−(Δh)²,
    (Δh)² = 2|Δh|−|Δ|h||.

Taking integrals and dividing by t, the four absolute differences converge individually to directional total variations. For a point only on one reduced boundary, the resulting combination is zero (jump sizes 1,0,1,1 or 0,1,1,1); on the common boundary with same sides it is +|z·n| (sizes 1,1,0,0), and with opposite sides it is −|z·n| (sizes 1,1,2,0). This uses the usual trace and BV chain rule on the common rectifiable surface and supplies another exact proof of the finite-perimeter geometric lemma sought in [1]. The general slicing argument above does not rely on the finite-valued identity and includes all BV jump amplitudes.

## 3. Covariance limit and orientation for finite-perimeter sets

By [1, Eq. (2.3)] and evenness of K, cancellation (1) gives for real f,g∈L¹∩L²

    Cov(X_L(f),X_L(g))
      = −(1/2) L^d ∫ K(dz) ∫ [f(x+z/L)−f(x)][g(x+z/L)−g(x)] dx.         (11)

To see this directly, the covariance identity without cancellation has term L^d C(R^d)∫fg plus L^d ∫ K(dz) ∫ f(x)(g(x−z/L)−g(x))dx. Expand the product of increments in (11); invariance of Lebesgue measure for translations and K even identify the two cross terms. All absolute integrals exist by finite total variation of K and L² Cauchy–Schwarz; the δ_0 part may alternatively be included as C since its increments vanish. Thus (11) is the exact credited covariance identity used already in [1]'s C¹ proof.

Multiply (11) by L^(1−d), use t=1/L, and apply (7) pointwise for every z. The dominating estimate (8) is integrable with |K| by (1), so dominated convergence gives (3) after Fubini, justified again by the absolute bound for the common jump integral. If neither function jumps, or if their common jump set is null, the coefficient is zero. The decay statement is only little-o(L^(d−1)); no stronger rate is inferred. Any fixed f,g may be unbounded as spatial domains as long as the indicated BV and integrability assumptions hold; only at least one amplitude function is required bounded.

For a finite-volume finite-perimeter set A, its indicator is BV∩L∞∩L². Its jump set equals the reduced boundary ∂*A up to H^{d−1}-null sets; orient the common normal as n_A outward. The trace jump [1_A]_n=-1, since the positive halfspace is exterior. For n_B=n_A the B jump is −1, giving product +1; for n_B=−n_A the B jump is +1, giving −1. Their common boundary normals are parallel a.e. as above. Substitution in (3) gives (4) with the exact sign convention of [1, Eq. (3.1)]. Topological boundary is not used for general finite-perimeter sets: modifying a null subset cannot change either the random statistic a.s. or the reduced-boundary formula. For bounded C¹ domains, topological boundary and reduced boundary agree up to null sets, yielding exactly the prior theorem.

The volume-order statement (6) drops the cancellation and first-moment assumptions. From the prior covariance identity, after dividing by L^d, the cross translation integral tends pointwise in z to zero by strong continuity of translations of g in L² and Cauchy–Schwarz against f. It is uniformly bounded by 2∥f∥₂∥g∥₂, integrable against finite |K|. This proves (6) and makes clear it is standard and independently of the new geometric lemma.

## 4. Spectral surface coefficient and finite-family structure

Let C be the reduced covariance measure, finite, real and even, with C(R^d)=0. Its Fourier transform Ĉ is real continuous and nonnegative everywhere: the covariance convolution quadratic form is nonnegative on compactly supported smooth functions, hence by Plancherel and standard approximation on all Schwartz functions, and a negative value of the continuous Fourier transform on any open set would contradict that quadratic form (take a smooth Fourier-side test localized there). Use Fourier convention without a factor 2π in the exponential, as stated. The elementary integral identity

    |u|=(2/π)∫_0^∞ [1−cos(tu)]/t² dt

and the finite first absolute moment allow Fubini with the finite signed measure C: the absolute integral is proportional to ∫|z·n||C|(dz)<∞. Hence

    γ(n)=−(1/π)∫_0^∞ ∫[1−cos(t n·z)] C(dz) dt/t²
        =(1/π)∫_0^∞ Ĉ(t n) dt/t²,

because the total mass is zero and the δ_0 contribution to |z·n| vanishes. This proves (5), nonnegativity, and the exact zero criterion: a continuous nonnegative function on t>0 has zero integral against positive weight t^−2 iff identically zero there, and continuity, evenness and Ĉ(0)=0 extend this to all real t. No stronger positivity claim for every n follows solely from the stated assumptions.

For bounded BV functions f_1,…,f_m, let J=∪_{i=1}^m J_(f_i), a countably (d−1)-rectifiable set. Choose a measurable orientation on its normal line at a.e. point, common to every J_(f_i) containing that point, as multiple present jump-set tangent hyperplanes coincide there (finite union of exceptions). Define j_i=[f_i]_n on J_(f_i), zero on JJ_(f_i). The weighted functions γ(n)^(1/2) j_i are square-integrable on J, since γ bounded and j_i²≤2∥f_i∥∞ |j_i|. By (3) every matrix entry is their L² Gram inner product. This proves the claimed nullspace characterization of the limiting covariance matrix: for real coefficients c_i, its quadratic form equals ∫_J γ(n)(Σ c_i j_i)² dH^(d−1), zero iff the sum vanishes a.e. on {γ(n)>0}. No identification of a limiting Gaussian process or assertion that a zero coefficient excludes smaller-order fluctuations is made. In the isotropic case γ is constant and the result reduces to a multiple of the signed common-interface measure for indicators and the common aligned jump integral for general BV. This explicit directional coefficient is useful also when anisotropy matters.

## 5. Prior comparison and theorem scope

[1] M. Krishnapur and D. Yogeshwaran, *Stationary random measures: covariance asymptotics, variance bounds and central limit theorems*, Indian Journal of Pure and Applied Mathematics 57 (2026), 2639–2677, DOI 10.1007/s13226-026-01080-9, arXiv:2411.08848v2, https://arxiv.org/pdf/2411.08848v2 . Direct source Theorem 3.1(2) gives C¹-domain covariance with exact sign and normals in Eq. (3.1), and the immediately following p17 text explicitly expects Lipschitz/finite-perimeter extension. Their Lemma 3.2 is the geometric common-boundary translation-product limit for C¹ domains, and their proof of Theorem 3.1 already uses the exact difference-product covariance formula. The finite-perimeter and general BV extension here uses classical slicing and the derivative-measure formula (9), not a claim to have discovered the covariance representation.

[2] J. Antezana, M. Levi, J. Marzo, J. Ortega-Cerdà, *Functions of Bounded Variation and Point Processes*, arXiv:2606.08304v2, https://arxiv.org/pdf/2606.08304v2, June 2026. In particular Theorem 1.2 gives radial nonlocal BV jump formulas, and Theorem 1.4 gives BV linear-statistic variance asymptotics in isotropic point-process settings under spectral small-frequency conditions, including logarithmic/fractional regimes. Their results include finite-perimeter variance and bounded-BV jump variance (and by polarization the corresponding isotropic covariance); these portions are prior. The present result treats the different anisotropic general stationary-random-measure framework under the finite signed reduced-covariance first moment, giving exact directional weighting of common jump traces. We do not claim their weaker integrability/logarithmic regimes.

[3] M. Levi, J. Marzo, J. Ortega-Cerdà, *Linear statistics of determinantal point processes and norm representations*, IMRN 2024(19), 12869–12903. Earlier finite-perimeter point-process variance cited by [1, Ref42].

[4] M. Sodin, A. Wennman, O. Yakir, *The Random Weierstrass Zeta Function II. Fluctuations of the Electric Flux Through Rectifiable Curves*, Journal of Statistical Physics 190(10) (2023), 164. Their Theorem 1.3 is the planar isotropic common-boundary covariance predecessor explicitly credited by [1, Ref56]. J. Jalowy and H. Stange, *Box-covariances of hyperuniform point processes*, SPA 199 (2026), 104996, arXiv:2506.13661, discusses the finite-regularity extension expectation in [1] and establishes its distinct box results.

[5] L. Ambrosio, N. Fusco, D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford, 2000, Chapter 3, especially Theorems 3.107–3.108, DOI 10.1093/oso/9780198502456.003.0003. Standard BV slicing, sectional trace/jump formula and rectifiability; also standard rectifiable area/projection formula. No claim of first discovery of the deterministic BV jump-product principle. An adjacent online treatment, OurBigBook, `BV jump-product limit with one bounded factor`, https://ourbigbook.com/codex/variational-regularization , gives a related common-oriented-trace slicing argument; external priority remains provisional.

Conventional primary/adjacent searches verified latest [1] v2 still poses the finite-perimeter expectation despite [2]'s June 2026 results. A separate direct prior lane searched the 12,447-work WRS catalog: exact 2411.08848, exact 2506.13661, Krishnapur–Yogeshwaran covariance Lipschitz were zero; broader hyperuniform covariance finite perimeter returned a specialized signed Gaussian Weyl–Heisenberg charge disk variance paper unrelated to the general covariance statement. Internal exact IDs and author phrase searches returned zero. These checks are provisional, not proof of complete novelty. The surface covariance formula for finite-perimeter sets and anisotropic stationary-random-measure bilinear jump extension are the proposed contributions. No general variance order positivity, all-domain CLT, or human expert acceptance/machine formalization asserted.
