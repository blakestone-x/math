# Origin-dependence and equality corrections for L_p relative surface areas

Candidate correction of literal assertions in Elisabeth M. Werner and Diliya Yalikun, *Ball-convex bodies and L_p relative surface areas*, Advances in Mathematics 498 (July 2026), 111035, DOI 10.1016/j.aim.2026.111035. Direct final full article https://www.sciencedirect.com/science/article/pii/S0001870826002574, §§3.1–3.3, equation (14), Proposition 3(ii), Theorem 4 and §4 Proposition 5. The same statements appear in arXiv:2512.19836v1, Dec 22, 2025, https://arxiv.org/html/2512.19836, §§3.1–3.3. The final printed paper still explicitly calls the functional rigid-motion invariant, assumes only an interior origin, asserts the classical uncentered affine upper bound, and asserts that Hölder equality occurs only for ellipsoids. These literal statements fail. We give all-p translation classification, exact shifted-sphere threshold for failure of the printed upper bound for every p>1, sharp origin-to-boundary divergence asymptotics on positively curved bodies, and explicit nonellipsoidal Hölder equality examples, even when centered. The Hölder inequalities themselves, as well as the moment log-convexity, are valid; it is their equality scope (and the unrelated centering statements) that needs correction.

The classical centering requirement is prior: Werner–Ye, *New L_p affine isoperimetric inequalities*, Adv. Math. 218 (2008) 762–780, DOI 10.1016/j.aim.2008.02.002, direct https://arxiv.org/pdf/0711.1867, Theorem 4.2 explicitly assumes centroid at the origin. We credit this and do not claim to discover classical affine area origin dependence. Petty's characterization of ellipsoids by constant centro-affine curvature on the entire boundary, source Theorem 2, applies in its stated C² positive-curvature setting. Distinct is the exact correction and all-p boundary phase for the newer weighted relative functionals, with a centered nonellipsoid attaining the literal weighted equality. No official erratum is claimed. The live repo search exact 2512.19836 and author/functional returned zero; indexed primary exact searches located the published final and original paper, but no matching correction. Direct source and independent priority/math review remain appropriate. This is separate from the p=1 fixed-volume sharp c-affine theorem.

## 1. Definition and the literal origin-dependence problem

Let n≥2, m=n−1, R>0, K an R-ball-convex body with origin in its interior. Let Ω_p^R be exactly Definition 1 and equation (9) in Werner–Yalikun:

    Ω_p^R(K)=∫_{∂K} κ(x)^[p/(n+p)] h(x)^[-n(p−1)/(n+p)]
                    ∏_{i=1}^m (1−1/(R κ_i(x)))^[1/(n+1)] dμ_K(x),

where h(x)=x·N_K(x)>0, κ=∏κ_i, and μ_K is boundary surface measure. The parameter range is p∈R\{−n} plus endpoints p=±∞ with their limiting exponents. In §3.2 the paper states rigid-motion invariance; merely fixing 0∈int(K) does not make translating this formula legitimate without changing its value.

Suppose first that K is smooth, with support h_0 on S^m and curvature-radius matrix A(u)=∇²_S h_0+h_0I everywhere positive definite and strictly below R I. For z∈int(K), changing the origin to z is equivalent to evaluating K−z. Under Gauss-map change of variables using ordinary sphere area dS (not normalized), put

    a= n(1−p)/(n+p),   b=−a,   W_p(u)=(det A(u))^[n/(n+p)]
                                      (det(I−A(u)/R))^[1/(n+1)].

For p=±∞ set a=−n and n/(n+p)=0. Then exactly

    F_p(z):=Ω_p^R(K−z)=∫_{S^m} W_p(u)(h_0(u)−z·u)^a dS(u). (1)

The positive continuous weight W_p is independent of z, and uniformly bounded above and below for a fixed smooth strictly R-ball-convex K. Differentiation on compact interior subsets gives

    ∇F_p(z)=−a∫W_p(u)(h_0−z·u)^(a−1) u dS,
    ∇²F_p(z)=a(a−1)∫W_p(u)(h_0−z·u)^(a−2) uu^T dS.       (2)

The matrix integral is positive definite (every nonzero vector has nonzero dot product with u on a positive-area set). Consequently the exact origin-dependence phase on every such body is:

* p=1: constant (translation invariant).
* p=0: affine-linear in z; constant precisely when ∫W_0(u)u dS=0.
* 0<p<1: strictly concave.
* −n<p<0, 1<p<∞, p<−n, p=±∞: strictly convex.

For centrally symmetric bodies and their symmetry center, F_p is even, so the unique maximum in the concave case and unique minimum in the convex cases occur at that center. This does not assert an interior extremum for every nonsymmetric body when the boundary limits are finite. Orthogonal changes of coordinates fixing the origin do preserve the functional. No valuation failure for a common fixed origin is asserted.

## 2. Shifted balls: exact violation threshold for Proposition 3(ii)

Use a ball of radius 0<ρ<R, translated so that the origin has displacement tρ from its center, 0≤t<1. The support relative to that origin is ρ(1−t u_1) up to reflection, and the curvature weight is constant. Let U be the first coordinate of a uniform point on S^m, and for b=n(p−1)/(n+p) (b=n at p=±∞), write

    J_b(t)=E(1−tU)^(−b).

Then the ratio of the actual relative surface area of the translated ball to the classical isoperimetric right-hand side in printed Prop. 3(ii) is, for p≥0,

    Ω_p^R(translated ρB) /
       [n κ_n^[2p/(n+p)] (κ_nρ^n)^[(n−p)/(n+p)]]
      = (1−ρ/R)^[m/(n+1)] J_b(t),                            (3)

using limiting exponents for p=∞. Formula (3) follows from the curvature det A=ρ^m, h=ρ(1−tU), and scaling exponent m n/(n+p)−b=n(n−p)/(n+p). In particular the centered ball has the displayed constant less than the ordinary affine upper bound.

For every p>1, hence b>0, J_b(t) is strictly increasing on (0,1) and J_b(0)=1. This follows from strict convexity of even F_p on the translated balls, or pairing U with −U in the derivative. Its limit at t=1 equals

    J_b(1)=2^(−b) B(m/2−b,m/2)/B(m/2,m/2)       if b<m/2,
            +∞                               if b≥m/2.       (4)

Indeed V=(1−U)/2 is Beta(m/2,m/2). The beta integral proves the finite formula and the divergence, by monotone convergence on the paired integrand (pairing makes it increasing in t for b>0). The finite limit is strictly larger than 1.

The condition b≥m/2 for p>1 is exactly p≥n. Hence:

* For each 1<p<n, there exists an origin still strictly inside the radius-ρ ball violating the printed isoperimetric upper bound if and only if
      ρ/R < 1−J_b(1)^[−(n+1)/m].
  This is sharp within the translated-ball family; equality in the radius condition only reaches the printed bound in the excluded boundary-origin limit, not at an interior origin.
* For every n≤p≤∞ and every 0<ρ<R, the same family has unbounded Ω_p^R as t→1, at unchanged volume.
* Therefore printed Prop. 3(ii) actually fails for every p>1 in the stated class, including the relative upper bound itself and not merely its intermediate as_p inequality. The classical as_p upper bound in equation (14) already fails for any nonzero shifted sphere when p>1 because J_b(t)>1. The earlier Werner–Ye centroid hypothesis repairs that classical comparison; the uncentered source statement omitted it. For p=0 the ordinary volume equality is classical and is separate from weighted Ω_0.

This also shows the rigid-motion assertion fails for all p other than 0 and1 on the simple ball family (p=−n excluded). For shifted balls in 0<p<1, F_p strictly decreases as |z| increases; in the two convex ranges it strictly increases. The p=0 correction on non-symmetric K is supplied in Section 4 below.

## 3. General positive-curvature boundary blow-up, exact coefficients

Retain the smooth strictly R-ball-convex assumptions of Section 1. Fix q∈∂K with outer unit normal u_0. Set z_δ=q−δu_0 for δ>0 sufficiently small; these points lie strictly inside K. This follows from local positive curvature and smoothness, or an interior tangent ball. Let A_0=A(u_0). For exponents b>0, the exact phase as δ→0 is:

    b<m/2: F_p(z_δ)→∫ W_p(u)(h_0(u)−q·u)^(−b)dS(u)<∞;
    b=m/2: F_p(z_δ)~ [W_p(u_0) 2^(m/2) π^(m/2)/
                       (sqrt(det A_0) Γ(m/2))] log(1/δ);
    b>m/2: F_p(z_δ)~ [W_p(u_0) 2^(m/2) π^(m/2)Γ(b−m/2)/
                       (sqrt(det A_0) Γ(b))] δ^(m/2−b).       (5)

For b≤0 the original integrand has nonnegative exponent and finite boundary limit by dominated continuity (with exponent zero interpreted as identically one). All coefficients in (5) use unnormalized ordinary sphere measure and the physical length δ. At p=n, b=m/2 exactly; every p>n and every p<−n (including p=±∞) lies in the power-divergent range. For 1<p<n the finite limit is strict in general but no universal boundary comparison is asserted beyond the translated-sphere formula.

Here is the local proof. As K is strictly convex with smooth unique normals, h_0(u)−q·u is nonnegative and vanishes only at u=u_0. Its spherical Hessian at u_0 is A_0 (the coordinate-linear function has Hessian −(q·u_0)I and q·u_0=h_0(u_0)), and its value and spherical gradient both vanish there. In normal coordinates y∈R^m about u_0,

    h_0(u(y))−z_δ·u(y)
      = δ + (1/2)y^T A_0 y + o(|y|²)+O(δ|y|²).

This is uniformly comparable to δ+|y|² in a sufficiently small fixed patch, since A_0 positive definite; outside it the denominator is bounded away from zero for all sufficiently small δ. The area-chart Jacobian tends to one as y→0, and the continuous weight tends to W_p(u_0). For b<m/2 use local domination C|y|^−2b. For b>m/2 rescale y=sqrt(2δ) A_0^−1/2 w, apply dominated convergence using C(1+|w|²)^−b integrable over R^m, and use

    ∫_{R^m}(1+|w|²)^−b dw=π^(m/2) Γ(b−m/2)/Γ(b).

For b=m/2, use the change y=sqrt(2) A_0^−1/2 w. For any prescribed small relative tolerance, fix the coordinate patch small enough and δ small, so the local denominator is within multiplicative tolerance of δ+|w|², and the weight and Jacobian within tolerance of their positive limits. The transformed patch contains and is contained in two fixed positive-radius Euclidean balls. For either radius r, using polar coordinates,

    ∫_0^r s^(m−1)(δ+s²)^−m/2 ds = (1/2)log(1/δ)+O_{m,r}(1).

This follows by s=sqrt δ t and comparing t^(m−1)(1+t²)^−m/2 with 1/t for t≥1; their difference is integrable. The sphere factor |S^(m−1)|/2=π^(m/2)/Γ(m/2), and the Jacobian 2^(m/2)/sqrt(det A_0), yield the log coefficient by letting the tolerance tend to zero. This proves (5). The same derivation is uniform for varying q on a fixed compact smooth body with eigenvalues of A and I−A/R uniformly positive and the relevant C² and weight moduli uniform; we only need the stated fixed-q result.

## 4. Origin dependence at p=0 and exact Hölder equality criterion

For any body in the full source class, let the positive relative affine boundary measure be

    dm(x)=∏_{i=1}^m (κ_i(x)−1/R)^[1/(n+1)] dμ_K(x),
    X(x)=κ(x)^[1/(n+1)] / (x·N_K(x)).

On the support in the measure-theoretic sense, the generalized principal curvatures exist and are finite positive at almost every normal boundary point, and the denominator is strictly positive. Source definitions give

    Ω_p^R(K)=∫ X(x)^β(p) dm(x),    β(p)=n(p−1)/(n+p).         (6)

This is an ordinary Mellin-moment family, with β increasing on (−n,∞). Assume m is nonzero, exactly the positive-weight condition of Theorem 4 (here dm denotes a measure, not the integer m). For the strict parameter inequalities of Theorem 4, equality in the claimed Hölder inequality holds if and only if **X is constant dm-almost everywhere**. This is the standard equality condition for Hölder applied to two distinct powers of the same strictly positive variable. The finite source parameter range p>−n is the one in which these moments are finite. The same condition characterizes the absence of strictness in Proposition 5's corresponding nontrivial moment monotonicity (for distinct interior parameters, avoiding undefined p=0 quotients). On smooth strictly R-ball-convex bodies this measure has positive density on the whole boundary; continuity and Petty's Theorem 2 imply that constant X is equivalent to an ellipsoid centered at the chosen origin. The full stated class permits zero density on entire boundary patches, so that implication is false there.

**Explicit non-symmetric equality example.** Let 0<ρ<R and choose R−ρ<a<R. Set K=ρB∩(a e_1+RB). The origin lies inside both balls. The body is R-ball-convex: ρB is a Minkowski summand of RB, equivalently an intersection of radius-R balls; intersection preserves the class. The two sphere boundaries meet transversely since R−ρ<a<R+ρ, and both have nonempty relatively open patches on ∂K. The ridge of intersection has surface measure zero. On the small-sphere patch, κ_i=1/ρ>1/R, x·N=ρ and κ=ρ^−m, so X is the same positive constant ρ^[−1−m/(n+1)] throughout. On the large-sphere patch κ_i=1/R, so the measure dm vanishes. Thus (6) satisfies the equality condition in every eligible strict-parameter Hölder inequality, but K is not an ellipsoid: its boundary has two distinct open spherical patches of different radii, with a transverse ridge. This refutes literal Theorem 4 and the strictness claim of Proposition 5.

The same K disproves rigid-motion invariance at p=0, completing the all-p counterexample coverage. Equation (11) gives Ω_0^R(K−z)=Ω_0^R(K)−z·J for any z∈int K, where

    J=∫_{∂K} N_K(x)∏(1−1/(Rκ_i(x)))^[1/(n+1)] dμ_K(x).

Only the small sphere patch contributes. With x=ρu that patch is the spherical cap u_1≥c, c=(ρ²+a²−R²)/(2aρ)∈(−1,1). Reflection symmetry about the axis makes J a multiple of e_1, with positive first component proportional to

    ∫_c^1 t(1−t²)^[(n−3)/2] dt=(1−c²)^[(n−1)/2]/(n−1)>0.

For any small z=ε e_1 still in the interior the value therefore changes. The scalar formula remains valid on the nonsmooth ridge because that set has μ_K-measure zero. Combined with shifted balls, the source functional is translation invariant on the entire class only at p=1.

**Centered nonellipsoid equality.** Even restoring centroid-at-origin does not repair Theorem 4 equality. Choose

    R−ρ<a<sqrt(R²−ρ²),

which is a nonempty range for every 0<ρ<R, and set K_sym=ρB∩(a e_1+RB)∩(−a e_1+RB). This is centrally symmetric, with origin (and centroid) at zero, and an R-ball-convex body. On the small sphere the surviving patch is c≤u_1≤−c with −1<c<0, a belt with nonempty relative interior. On either large sphere there is an open contributing boundary patch: for example near x=(a−R)e_1 on the ball centered at a e_1, one has |x|=R−a<ρ and |x+a e_1|=|2a−R|<R, so the other constraints are strict. Intersections of distinct sphere boundaries are codimension-one in the boundary and have zero surface measure. Exactly the same X constant on the small-sphere belt, dm zero on the remaining large-sphere patches, and nonellipsoidal geometry yield all Hölder equalities under the original and centered hypotheses.

In particular, although the strict weighted inequalities can determine that X is constant on the positively weighted boundary, they supply no equality information on curvature-radius-R parts. The corrected condition above is necessary and sufficient; it does not assert a new complete geometric classification of all such degenerate bodies. The centered examples show that merely adding the missing centroid assumption in the separate Proposition 3(ii) cannot restore the weighted ellipsoid-only characterization.

## 5. Scope and prior

All counterexamples use exactly Definition 1; the published final §3.2 and §3.3 retains the literal assertions. The standard classical L_p affine inequality and its centroid condition are previously established and explicitly credited, and we make no novelty claim for the elementary observation that a support function changes under translation. The newer quantitative statements are the full relative-area translation phase (2), exact shifted-ball upper-bound violation threshold (3)–(4), sharp boundary asymptotic (5), and the centered and noncentered exact equality/translation corrections. The Hölder log-convexity argument and classical Petty ellipsoid theorem are standard and retained where their assumptions actually hold. No π-normalization or arbitrary rough-body boundary asymptotic beyond the stated smooth class is implied. Independent review requested.
