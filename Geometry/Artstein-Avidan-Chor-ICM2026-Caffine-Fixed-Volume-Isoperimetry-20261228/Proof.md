# Fixed-volume c-affine isoperimetry, including the small-volume range posed at ICM 2026

Candidate with two independent mathematical/source audits: complete affirmative answer to the volume-normalized question stated in Shiri Artstein-Avidan, *A Duality Inspired Journey in Convex Geometric Analysis*, ICM 2026 invited lecture proceedings, pp. 619–635, DOI 10.1137/25M1803334, direct full text https://epubs.siam.org/doi/full/10.1137/25M1803334, §6, immediately after Definition 6.2. The author explicitly leaves unclear whether the Euclidean ball maximizes the c-affine surface area at fixed enclosed volume in the range 0<V<κ_n(n/(n+1))^n. We prove it for every admissible fixed volume and the equality statement up to translation, in every dimension n≥2 and on the full original class, not just smooth bodies. No new claim about the already solved unconditional maximizer.

Exact prior: Artstein-Avidan–Chor, *Some inequalities of isoperimetric type for the c-affine surface area*, arXiv:2505.19172v4, original May 25, 2025, latest August 20, direct https://arxiv.org/html/2505.19172. Their Definition 1, equations (3)–(4), Theorem 3, Remark 4 and Lemma 9 provide the curvature-radius representation, classical affine isoperimetry, unconditional optimal radius, the ball formula, and a surface-area comparison. Schütt–Werner–Yalikun arXiv:2504.15488 introduced the relative affine surface area via ball floating bodies and obtained the uncorrected classical affine upper bound. The ordinary affine and Euclidean isoperimetric inequalities and volume invariance under translation are standard. Distinct here is that a single scalar curvature-geometric-mean inequality, followed by Jensen in two different variables according to which side of the unconstrained maximizing radius one lies, gives the sharp fixed-volume formula. The small-volume half is the ICM open question. The large-volume half also follows from the previous surface-area bound and ordinary isoperimetry, and our unified Jensen derivation independently supplies it.

Live repository searching exact 2505.19172, c-affine surface area and author pair returned zero. Indexed exact author/functional queries, ICM DOI, WRS, Left to Solve and Project Diderot domain searches returned the original paper and lecture, but no matching fixed-volume answer. A Pith report on the 2025 paper discusses a separate Hölder equality issue; our argument uses neither that theorem nor its asserted equality. No claim of exhaustive registry coverage or priority beyond this provisional check. Independent mathematical and source/registry audits requested.

## 1. Statement and conventions

Let B=B_2^n be the unit Euclidean ball, κ_n its volume, ω_n=nκ_n the surface area of its boundary, and σ normalized Haar probability on S^(n−1). Let S_n be all nonempty intersections of unit balls, equivalently Minkowski summands of B. A nonsingleton K∈S_n has interior. Fix V∈(0,κ_n], and write ρ=(V/κ_n)^(1/n)∈(0,1]. The c-affine surface area is

    Ωc(K)=∫_{∂K} ∏_{i=1}^{n−1}(κ_i(K,x)−1)^(1/(n+1)) dμ_K(x),

where κ_i are generalized principal curvatures at the almost-everywhere normal points and μ_K is ordinary surface area, with the precise source convention for nonsmooth bodies.

**Theorem.** For every such K with volume V,

    Ωc(K) ≤ ω_n ρ^[n(n−1)/(n+1)] (1−ρ)^[(n−1)/(n+1)]
          = Ωc(ρ B).

Equality holds if and only if K is a translate of ρB. The formula is attained by ρB∈S_n. At V=κ_n the only admissible K itself is a translate of B, and both sides are zero.

All radius-R analogues follow by scaling: if R>0 and K is an intersection of radius-R balls, replace κ_i−1 by κ_i−1/R, set ρ=(V/κ_n)^(1/n)≤R, and replace (1−ρ) in the formula by (1−ρ/R). No smoothness, symmetry, or strict curvature hypothesis is needed.

## 2. Curvature geometric mean reduction

Write m=n−1; A=nm/(n+1), q=m/(n+1). By the source Eq. (3), the principal curvature radii r_i(u)∈[0,1] are defined as the tangent eigenvalues of the Alexandrov Hessian of the homogeneous support function at almost every u, allowing zero eigenvalues at nonsmooth features. The exact integral formulas are

    Ωc(K)/ω_n = ∫ [∏r_i(u)]^[n/(n+1)] [∏(1−r_i(u))]^[1/(n+1)] dσ(u),
    Ω(K)/ω_n  = ∫ [∏r_i(u)]^[n/(n+1)] dσ(u),
    S(K)/ω_n  = ∫ ∏r_i(u) dσ(u),

where Ω is ordinary affine surface area and S ordinary surface area. These formulas are valid on S_n because h_K+h_L=1 for a complementary summand L: both are convex homogeneous support functions, so their distributional Hessians on R^n\{0} are positive semidefinite measures whose sum is the smooth Hessian of |x|. Each is absolutely continuous and locally bounded; the support functions are locally C^{1,1}, and the tangent Hessian of h_K is between 0 and I. The corresponding surface area measure is absolutely continuous with density det(∇²_S h_K+h_K I); no singular component has been dropped. The source itself verifies these radius formulas at generalized normal points. Alternatively the stated density follows from the area formula for the Lipschitz inverse Gauss map u↦∇h_K(u) and the almost-everywhere unique normal on the boundary. The analogous affine formula follows by reciprocal curvature at points with positive Jacobian; where det=0 the radius integrand is zero.

Let s=(∏r_i)^(1/m). Generalized Hölder for the m two-element sequences (r_i,1−r_i) gives

    (∏r_i)^(1/m)+(∏(1−r_i))^(1/m) ≤ ∏(r_i+1−r_i)^(1/m)=1.

For m=1 this is identity; for m≥2 and 0<s<1, equality with both products positive occurs exactly when all r_i are equal. This follows from the equality condition of Hölder (the two-coordinate vectors have equal sum 1); if some r_i=0 or 1 and 0<s<1, the same inequality is strict unless all are equal. Thus

    Ωc(K)/ω_n ≤ ∫ f(s) dσ,   f(s)=s^A(1−s)^q.                  (1)

All formulas extend continuously to s=0,1. The scalar f on [0,1] is increasing up to r*=A/(A+q)=n/(n+1), decreasing afterwards, and has unique maximum at r*.

## 3. Small volumes: affine isoperimetry plus Jensen

Assume 0<ρ≤r*. Ordinary affine isoperimetry (Artstein-Avidan–Chor Eq. (4)) gives

    ∫ s^A dσ=Ω(K)/ω_n ≤ ρ^A.                                  (2)

Define p=1/A=(n+1)/(nm)>0, and put F(t)=t(1−t^p)^q on [0,1]. Then f(s)=F(s^A). The function F is strictly concave on (0,1), continuous at endpoints. Indeed, for z=t^p,

    F'(t)=(1−z)^(q−1)[1−(1+pq)z],
    F''(t)=p q t^(p−1)(1−z)^(q−2)[−(1+p)+(1+pq)z]<0          (3)

because 0<q<1, p>0 and 0<z<1. It is increasing on [0,(r*)^A], as also follows immediately from the monotonicity of f and pq=1/n. Jensen, (2) and the increasing branch therefore imply

    ∫ f(s)dσ=∫F(s^A)dσ ≤ F(∫s^A dσ) ≤ F(ρ^A)=f(ρ).

This proves the desired sharp upper bound, including the entire explicit previously unclear small-volume range. No inference from the unrestricted affine equality shape (ellipsoids) is made: the actual curvature equality below forces balls.

## 4. Large volumes: ordinary isoperimetry plus a different Jensen variable

Assume r*≤ρ<1. Ordinary Euclidean isoperimetry gives

    ∫s^m dσ=S(K)/ω_n ≥ ρ^m.                                    (4)

Set a=n/(n+1)∈(1/2,1), b=1/m>0, and G(t)=t^a(1−t^b)^q. Then f(s)=G(s^m). Again G is continuous on [0,1] and strictly concave on (0,1). A direct differentiation with z=t^b yields

    G''(t)=t^(a−2)(1−z)^(q−2) [
        a(a−1)(1−z)^2
        −qb(2a+b−1)z(1−z)
        +q(q−1)b² z²
    ] <0.                                                     (5)

All terms in brackets are negative for 0<z<1 since a>1/2, b>0 and 0<q<1. The function G is decreasing on [(r*)^m,1]. Thus Jensen, (4) and the decreasing branch give

    ∫ f(s)dσ=∫G(s^m)dσ ≤ G(∫s^m dσ) ≤ G(ρ^m)=f(ρ).

Both branches meet at r* and agree. If ρ=1, K is contained in a translate of the unit ball and has the same volume, hence equals that translate by convexity and closedness; no endpoint differentiability is needed.

## 5. Equality and scaling

For 0<ρ<1 the target f(ρ) is positive. Equality in either chain requires equality in strict Jensen. Because F and G are strictly concave over the entire closed interval in the sense of strict secants, s is constant almost everywhere. Equality in the monotone comparison on the relevant branch then forces s=ρ (also at r*). Equality in (1) and positivity of f(s) force equality in the two-column Hölder inequality for almost every u, so r_1=...=r_m=ρ almost everywhere. For m=1 the same conclusion is immediate. Consequently the surface area measure of K is ω_nρ^mσ, exactly that of ρB. Minkowski's uniqueness theorem gives K equal to ρB up to translation. Conversely a translate of ρB has constant radii and attains equality directly from the defining formula. The endpoint ρ=1 was handled above.

For R>0, write K'=K/R. Principal curvatures obey κ_i(K,x)=κ_i(K',x/R)/R, and dμ_K=R^m dμ_{K'}, hence Ω_R(K)=R^[m−m/(n+1)] Ωc(K')=R^A Ωc(K'). Substituting radius ρ/R into the unit-radius sharp theorem yields Ω_R(K)≤ω_nρ^A(1−ρ/R)^q, with the identical uniqueness statement. This is simply scaling the source Remark 2 convention, not a different open claim.

The proof is a deterministic inequality on the exact original class; the underlying classical isoperimetric comparison is prior, as are all source normalization and curvature identities. The genuine claimed advance is the missing fixed-volume sharp optimizer and value, by a short two-variable Jensen argument. External priority and independent full proof audits remain required.
