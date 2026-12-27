# Sharp c-affine surface area under each intrinsic-volume normalization

Candidate extension of the all-fixed-volume ICM2026 theorem (geometry lane, exact9652B `Artstein-Avidan-Chor-Caffine-Surface-Area-ICM2026-FixedVolume-OpenQuestion-AllDimensions-AllVolumes-Sharp-EuclideanBall-DoubleJensen-Review-20261228.md`, independently audited). The new statement treats every intrinsic-volume degree in every dimension, including mean width and all intermediate quermassintegrals. It depends on the preceding fixed-volume result for the low-radius branch, so those parts are not independent proofs of the ICM question. No new claim for fixed surface area, which the ICM author already notes follows from their prior argument, or unconstrained maximization.
Primary Shiri Artstein-Avidan, ICM2026 §6 Definition6.2, https://epubs.siam.org/doi/full/10.1137/25M1803334, lines478–484, distinguishes fixed surface area, unrestricted maximum (known) and small fixed volume (then unclear). Original Artstein-Avidan–Chor arXiv2505.19172v4 https://arxiv.org/html/2505.19172 Eq3, Eq4, Thm3, Remark4 supply radius representation, affine bound and ball formula. Classical Alexandrov–Fenchel mixed-volume inequalities, Maclaurin inequalities, Steiner formula and Minkowski uniqueness credited. Contemporary searches exact "c-affine surface area" with intrinsic volume/quermassintegral, relative affine surface area fixed intrinsic volume, authors and ICM found only their original results and related literature, no all-intrinsic-normalizations theorem. Direct registry and independent cold reviews remain required. 

## 1. Statement
Let n≥2, K an intersection of unit Euclidean balls with nonempty interior. Put κ_n = volume of B, ω_n=nκ_n, m=n−1, q=m/(n+1), A=nq, f(r)=r^A(1−r)^q (0≤r≤1); maximum at r*=n/(n+1). Define normalized intrinsic radius
    ρ_j(K)=[W_{n−j}(K)/κ_n]^(1/j),      1≤j≤n,
where W_l(K)=V(K[n−l],B[l]) are classical quermassintegrals, and thus intrinsic V_j(K)/V_j(B)=ρ_j^j. In particular ρ_n is volume radius, ρ_m is surface-area radius, and ρ_1 half mean width. Every ρ_j∈(0,1] since K is contained in a translate of B and mixed volumes monotone. The c-affine surface area in ICM Definition6.2 is Ωc(K).

**Theorem.** For each j∈{1,…,n} and every fixed ρ∈(0,1], among all K with ρ_j(K)=ρ,
   Ωc(K)≤ω_n f(ρ)=Ωc(ρ B).
Equality holds precisely for translates of ρB. This includes all admissible intrinsic-volume values. Scaling gives the radius-R version Ω_R(K)≤ω_n ρ^A(1−ρ/R)^q with ρ=ρ_j(K)≤R; equality same.

## 2. Radius density representation for intermediate normalizations
For j=n the theorem is the fixed-volume companion, so below j≤m. Since K is a Minkowski summand of unit ball, its homogeneous support function h is C¹,¹ off the origin (the complementary summand Hessian is positive and their distributional sum smooth, as in preceding proof). Tangential Hessian has nonnegative eigenvalues r_i(u)∈[0,1] for spherical Haar probability σ almost everywhere. For every t>0, K+tB has support h+t|x| with tangential Hessian eigenvalues r_i+t, a Lipschitz inverse Gauss map and its area measure density ω_n∏(r_i+t) against σ. The same holds at t=0. Thus Steiner differentiation gives
   S(K+tB)=d/dt Vol(K+tB)
      = Σ_{j=0}^{m} n binom(m,j) W_{n−j}(K) t^(m−j)
      = ω_n ∫∏_{i=1}^{m}(r_i(u)+t) dσ(u).
Equating polynomial coefficients proves
    ∫ e_j(r(u))/binom(m,j) dσ = W_{n−j}(K)/κ_n = ρ_j^j.     (1)
This derivation remains valid without smoothness; alternatively it is the usual support-Hessian mixed-area identity. Define s_j(u)=[e_j(r)/binom(m,j)]^(1/j). It lies in [0,1] and ∫ s_j^j=ρ_j^j.

Pointwise Maclaurin inequalities give (∏r_i)^(1/m)≤s_j≤(∑r_i)/m. AM–GM on complementary radii gives (∏(1−r_i))^(1/m)≤1−(∑r_i)/m≤1−s_j. By the source's Eq3 this yields
     Ωc(K)/ω_n ≤ ∫ f(s_j) dσ.                              (2)
Both individual factors are bounded separately, so (2) holds regardless monotonicity of f. At 0<s_j<1, if equality holds in this positive integrand bound then AM–GM for complementary radii forces every r_i identical: indeed the product complementary mean attains 1−s_j only if both intervening inequalities are equality. For m=1 the radius equality is direct.

## 3. Small intrinsic radius
Assume 0<ρ=ρ_j(K)≤r*. Classical Alexandrov–Fenchel applied to W_l implies log-concavity W_l²≥W_{l−1}W_{l+1}. Normalizing by W_n=κ_n and reversing the index gives a log-concave sequence a_d=W_{n−d}/κ_n, a_0=1. Thus a_d^(1/d) is nonincreasing in d≥1, by monotonic average increments of the concave log sequence. In particular ρ_n(K)≤ρ_j(K)=ρ. By the established fixed-volume companion,
    Ωc(K)/ω_n ≤ f(ρ_n(K)) ≤ f(ρ).
The last inequality uses f strictly increasing on [0,r*]. This proves the small-radius whole range; equality in the first inequality already forces a translate of ρ_n B by the fixed-volume theorem, and equality in second forces ρ_n=ρ (strict monotonicity even at endpoint). No new equality case for AF required.

## 4. Large intrinsic radius: exact scalar concave envelope
Assume ρ≥r* and j≤m. Put a=A/j>0, b=1/j>0, and G(t)=t^a(1−t^b)^q continuous on [0,1]. Then G(s_j^j)=f(s_j). We show there is a continuous concave majorant H of G agreeing with G above a threshold t0<(r*)^j, strictly concave on (t0,1). This is enough for Jensen at large ρ. In fact H is the least concave majorant.
For t∈(0,1) set z=t^b. Product differentiation gives
 G''(t)=t^(a−2)(1−z)^(q−2)[a(a−1)(1−z)^2
                  −qb(2a+b−1)z(1−z)+q(q−1)b²z²].           (3)
Since j≤m, a=A/j≥A/m=n/(n+1)>1/2, so 2a+b−1>0. If a≤1, every term nonpositive and last two strictly negative; take t0=0, H=G. If a>1, define
     z0=(a−1)/(a−1+qb)=(A−j)/(A+q−j), t0=z0^j.
This is unique maximizing z of G(t)/t=t^(a−1)(1−t^b)^q; its derivative changes + to − at z0, and G'(t0)=G(t0)/t0, so tangent through (0,0). Moreover the bracket in (3) divided by (1−z)^2 is a strictly decreasing quadratic in x=z/(1−z)≥0:
     a(a−1) − qb(2a+b−1)x + q(q−1)b² x².
At x0=(a−1)/(qb) it equals
     −(a−1)(a+b−1) + ((q−1)/q)(a−1)^2 <0.
Therefore G''(t)<0 for every t≥t0, t<1. Define H(t)=t G(t0)/t0 on [0,t0], H=G on [t0,1]. It is a majorant since G/t maximal at t0, continuous at endpoints, has matching derivative there, linear followed by strictly decreasing derivatives and hence concave. Any concave majorant must lie above its linear chord between 0 and t0 (there H=G), and above G thereafter; thus H is least. Strict threshold z0<r* follows from j>0, q>0 and elementary comparison (A−j)/(A+q−j)<A/(A+q). This also holds t0=0 case.

Now (1),(2), Jensen for H give
     Ωc(K)/ω_n ≤ ∫G(s_j^j)≤∫H(s_j^j)≤H(ρ^j)=G(ρ^j)=f(ρ).
For r*≤ρ<1, mean ρ^j lies strictly above t0 and strictly below1. The tangent to H at mean has equality only at mean: strict concavity for t≥t0, and linear part with greater slope than tangent at mean, giving strict inequality there too. Consequently equality in Jensen implies s_j=ρ a.e. Equality in pointwise (2), target positive, forces every r_i=ρ a.e. Surface-area measure is ω_n ρ^m σ, so Minkowski uniqueness gives K translate of ρB. At ρ=1, (1) with 0≤e_j/binom≤1 yields e_j/binom=1 a.e., hence all r_i=1 (each r_i belongs to at least one j-fold monomial, all ≤1). Same Minkowski uniqueness. Conversely constant radii sphere attains equality directly.

## 5. Scaling and scope
For R>0 apply to K/R, all intrinsic radii scale linearly since W_{n−j} degree j. Ω_R(K)=R^A Ω_c(K/R) as in previous proof. This yields the stated radius-R theorem. All fixed intermediate intrinsic volumes generalized, not just j=m/n. The classical AF and support-Hessian/Steiner identities and original c-affine definition are credited explicitly; novelty is the intrinsic-volume interpolation, low branch from full fixed-volume theorem and high branch scalar concave envelope. No new claim of the original fixed-surface-area or unconstrained max. No general non-ball-body or anisotropic norm analogue. No public edits.