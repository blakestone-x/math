# Faceted zonoids whose polars are zonoids in every dimension

2 January 2027. Full analytic construction via reversal of a single-latitude zonoid and a positive hinge representation.

## 1. Historical question and exact scope

A zonoid is a Hausdorff limit of finite Minkowski sums of line segments, equivalently a centrally symmetric convex body whose centered support function is the cosine transform of a finite nonnegative even measure. Bolker's old conjecture that the only zonoids whose polars are zonoids in dimension≥3 are ellipsoids was disproved by Schneider in 1975 using sufficiently small smooth perturbations. Lonke 1997 established the strong restriction that all proper positive-dimensional faces of a body in this class must be facets, and exhibited nonsmooth faceted examples in dimensions three and four, namely certain barrel zonoids (sum of a Euclidean ball and a concentric equatorial disk). His concluding remarks explicitly say he knows no nonsmooth examples beyond barrels and conjecturally expects them in every dimension. In the 2007 AIM Fourier analytic methods in convex geometry workshop, Maria Alfonseca's actual participant question A.1 explicitly asks whether there exist n-dimensional zonoids having an (n−1)-dimensional symmetric face whose polars are zonoids in dimensions 5 and higher.

The related asymptotic Banach–Mazur question (Schneider AIM Problem 1.02) has already been answered negatively in September 2026 by Ryabogin and Zvavitch [RZ]. Their Gaussian zonoid of revolution and its polar are zonoids in every dimension, with dimension-independent Banach–Mazur distance approximately 1.10, and yield a real infinite-dimensional isometric counterexample as well. Their actual §3.3 explicitly says the polar's highly flat exposed pole is still a singleton, not a facet; their §4 develops a complete-monotonicity mechanism via Gaussian scale mixtures. We credit this method and result in full. Here the distinct problem is the existence of genuine codimension-one facets in all dimensions, not whether smooth or flat-to-all-orders examples or dimension-independent nonellipsoidal examples exist. We replace the Gaussian cloud by a uniform spherical latitude and prove the necessary complete monotonicity by a different elementary polynomial induction.

**Theorem.** For every integer d≥3, there exists a full-dimensional centered zonoid in R^d having a centrally symmetric (d−1)-facet, whose polar is also a zonoid. For each even n≥4 a concrete pair is
 Z_n = {body with support h_{Z_n}(t,x)=E|t+U·x|},
 K_n=Z_n°,
where U is uniform on S^{n−2}⊂R^{n−1}, t∈R and x∈R^{n−1}. Both bodies are zonoids, and K_n has two opposite unit-radius horizontal (n−1)-ball facets at t=±1. For odd d take n=d+1 even and the central section containing the t-axis, which equals the orthogonal projection by symmetry, with the polar equality in that subspace; both bodies remain zonoids and the facets remain full codimension one.

In fact the chosen even-dimensional polar support profile H satisfies that G(y)=H″(√y) is completely monotone for all y>0. We give an analytic uniform proof valid for every even dimension, with no numerical or finite dimension certificate dependency. A fixed-dimension integer coefficient check at n=64 was a supplementary route during discovery and is retained only as an optional diagnostic, not as a premise of the theorem. The result answers the stated AIM genuine-facet existence question affirmatively in every dimension (d≥5 its newly sought range).

## 2. Rotational single-latitude construction and its polar profile

Fix n≥4 and write R^n=R×R^{n−1} with axial t and horizontal x. Let U be uniform on the unit sphere S^{n−2} of the horizontal subspace. Define Z_n by
 h_{Z_n}(t,x)=E|t+U·x|.
This is the support of a centered zonoid: integrate support functions of the symmetric segments [−(1,U),(1,U)] in (t,x) coordinates, which is a positive finite measure of segment generators; approximate that integral uniformly on the unit sphere by finite sums. It is a full-dimensional convex body because this support function is positive for any nonzero vector (the distribution of U is not supported on a proper hyperplane, and |t+U·x| is nonzero on a positive-measure set for any (t,x)≠0). Continuity and compactness of the unit sphere supply strictly positive lower and finite upper bounds.

Its polar K_n has gauge h_{Z_n}; equivalently
 K_n={ (t,x): E|t+U·x|≤1}.
Horizontal rotational symmetry and axial reflection hold for both bodies; axial reflection holds because U has symmetric law and absolute value.

For r=|x|>0, the norm is r F(t/r), where V is the first coordinate of U and
 F(z)=E|z+V|.
The law of V has density c(1−v²)^β on (−1,1), with β=(n−4)/2≥0 and c>0 the probability normalization. This standard spherical coordinate density follows by parametrizing the sphere with latitude v and the horizontal S^{n−3} equators (surface Jacobian proportional to (1−v²)^{(n−4)/2}). F is even, smooth for 0≤z<1, positive. For z≥1, F(z)=z exactly; for 0≤z<1 differentiation of the integral gives
 F′(z)=2c∫₀^z (1−w²)^β dw,
 F″(z)=2c(1−z²)^β>0.
Set
 C₀(z)=F(z)−zF′(z).
Directly by symmetry of the density, or integrating C₀′=−zF″ and C₀(1)=0, we obtain
 C₀(z)=c/(β+1)(1−z²)^{β+1}.
In particular F(0)=C₀(0)>0.

Since F(z)≥|z|, K_n has |t|≤1, and at t=1 it has precisely the horizontal closed unit ball: for r≤1 the integrand 1+U·x is nonnegative, giving expectation1; for r>1 it is negative on a positive-measure spherical cap, giving strictly larger expectation. Thus the support faces of K_n at axial normals are centrally symmetric horizontal (n−1)-balls. The remaining task is to prove K_n itself is a zonoid for the chosen dimensions.

Let H(s)=h_{K_n}(s,e) where e is any fixed horizontal unit vector and s≥0. By rotational symmetry, Jensen's elementary coordinate reduction, and symmetry in t, maximizing the linear functional reduces to t≥0 and x=r e, r≥0. For r>0 put z=t/r. On the radial constraint rF(z)≤1 the maximum is (1+sz)/F(z). For z≥1 this equals s+1/z, with maximum at z=1. The case r=0 gives value at most s. On z∈[0,1), the derivative of the ratio has the sign of sC₀(z)−F′(z). The function
 s(z)=F′(z)/C₀(z)
increases strictly from0 to∞, since
 ds/dz=F″(z)F(z)/C₀(z)^2>0,
and F′→1, C₀→0 as z→1. Thus for each finite s≥0 there is a unique maximizing z=z(s) in [0,1), and
 H(s)=1/C₀(z),
 H′(s)=z/F(z),
 H″(s)=C₀(z)^3/[F(z)^3 F″(z)].
The middle formula is the ordinary envelope derivative at the unique smooth optimum: differentiating ((1+sz)/F(z)) the z-derivative term vanishes. Differentiating z/F(z) and using ds/dz gives the last formula. These formulas at s=0 follow by continuous extension and the even smoothness of F. As s→∞, H′(s)→1. Also
 lim_{s→∞}(H(s)−s)=1.
For a direct proof, the facet contains (1,e), giving H(s)−s≥1. Maximizers (t_s,r_s e) remain in fixed compact K_n; the lower bound and bounded r_s force t_s→1, so every convergent subsequence of r_s has limit at most1 by the facet description. Since H(s)−s=r_s−s(1−t_s)≤r_s, its upper limit is at most1. This proves the limit.

We will use the integrability facts
 ∫₀^∞H″(s) ds=1,   ∫₀^∞ s H″(s) ds<∞.
The first is H′∞−H′(0)=1. The second follows either from the just-proved support limit and integration by parts, or from explicit asymptotics: as z→1, F→1, F′→1, C₀ proportional to (1−z²)^{β+1}, F″ proportional to (1−z²)^β. Hence s comparable to (1−z²)^{−(β+1)}, and H″ comparable to s^{−2−1/(β+1)}, giving the weighted tail integrability. Near0 all functions are smooth finite.

## 3. A positive hinge-mixture criterion for the polar support

For the same ambient n and β, suppose
 G(y):=H″(√y)=∫₀^∞ (q−y)_+^β dλ(q)
for a positive Borel measure λ on (0,∞), where the equality may initially hold almost everywhere and integrals are finite. For β=0 interpret the kernel as the indicator q>y. Define
 dη(q)=(1/(2c))q^{β+1/2}dλ(q).
This is a finite measure and has finite moment ∫√q dη(q): by Tonelli,
 ∫₀^∞H″(s)ds = [∫₀^1(1−v²)^βdv]∫ q^{β+1/2}dλ(q),
 ∫₀^∞sH″(s)ds = [1/(2(β+1))]∫ q^{β+1}dλ(q).
Both left sides were verified finite. These statements also justify any rearrangements for the support function below.

Consider the finite continuous homogeneous function
 h_*(t,x)=∫₀^∞ E|t+√q U·x| dη(q).
It is a zonoid support: for each q the integrand is the support of an integral of symmetric segments, the aggregate generator norm integral is bounded by ∫(1+√q)dη<∞, so after normalizing generators onto the sphere gives a finite positive even generating measure. Normalize symmetry if needed by including each opposite segment direction.

Write H_*(s)=h_*(s,e). For q>0 the second derivative of E|s+√q V| as a distribution on R is the nonnegative ordinary density
 (2c/√q)(1−s²/q)_+^β
with the kernel zero outside |s|<√q; any endpoint convention has no effect a.e. This follows by the second distributional derivative of |s+a| being twice the delta at −a, or direct absolutely continuous differentiation of its integral against the sphere-coordinate distribution. Tonelli against compactly supported nonnegative test functions now gives
 H_*″(s)=∫ (2c/√q)(1−s²/q)_+^β dη(q)=G(s²)=H″(s)
a.e. on s>0. Both H_* and H are even and differentiable at0 with derivative0. For H_* this follows by dominated convergence from the Lipschitz derivative bound1 and the absence of an atom at V=0 for any q>0; η is finite. Hence their difference is the same constant on positive and negative axes, by distributional second derivatives and their equal derivative0. The derivative H_*′(s)→η((0,∞)) by dominated convergence at infinity, since each integrand derivative tends to1. Equality of H′∞ and H_*′∞ therefore gives η total mass1.

Finally H_*(s)−s→0 as s→∞: for each q the expectation tends to s, with |E|s+√q V|−s|≤√q, integrably under η. Thus H(s)−H_*(s)→1 by the facet limit in §2, and the constant difference is exactly1. By evenness, rotations and homogeneity this means on all R^n
 h_{K_n}(t,x)=|x|+h_*(t,x).
The formula for x≠0 extends to x=0 by continuity. The first term is the support of the horizontal unit disk, itself a zonoid (Euclidean ball in its hyperplane, generated by uniform horizontal segments with a positive normalization). Both terms are nonnegative zonoid supports, hence K_n is a zonoid. This proves sufficiency of the hinge representation with explicit finite positive mass. No inversion of an unsigned distribution is being inferred from a numerical sign test.

## 4. Exact algebraic reduction in even dimension

Take even n=2m+4, integer m≥0, so β=m. Put
 v=z²/(1−z²)≥0,   P_m(v)=∫₀¹ [1+(1−t²)v]^m dt,
 Q_m(v)=1+2(m+1)v P_m(v).
These are positive polynomials on the nonnegative half-line. We compute s(z) and H″ in this parameter exactly. Substituting w=zt in F′ gives
 F′(z)=2c z∫₀¹(1−z² t²)^m dt
       =2c z (1+v)^{-m}P_m(v).
C₀(z)=c/(m+1)(1+v)^{-(m+1)}.
Thus
 s=2(m+1)√[v(1+v)] P_m(v),
 y=s²=4(m+1)² v(1+v)P_m(v)^2,
 F=C₀(1+sz)=C₀ Q_m(v).
The formula for H″ in §2 now gives
 G(y(v))=H″(s)= (1+v)^m/[2c Q_m(v)^3].
Indeed H″=C₀³/(F³ F″)=1/(Q³·2c(1+v)^{-m}). All constants are positive and explicit. Moreover y(v) maps [0,∞) increasingly bijectively to [0,∞), smooth with derivative strictly positive at every finite v including0, because the displayed polynomial y has all positive coefficients except its zero constant term and positive linear coefficient.

It suffices to establish
 (-1)^{m+1} d^{m+1}G(y)/dy^{m+1} ≥ 0, y≥0.
Then the positive hinge density is λ(dq)=((-1)^{m+1}/m!)G^{(m+1)}(q)dq. Indeed G is smooth on the half-line by the polynomial y inverse and positive denominator. As v→∞, y has degree2m+2 with positive leading coefficient and G has order v^{−2m−3}. The operator d/dy=(y′)^{-1}d/dv applied to a rational function of order v^{-a}, a>0, lowers its asymptotic order by at least 2m+2: expand in powers of 1/v or use polynomial differentiation, and y′ has order v^{2m+1}. Consequently every derivative through order m+1 decays at the corresponding inverse-power rates; all lower derivatives tend to zero, and integrating repeatedly from infinity is justified absolutely (or integrate Taylor with integral remainder to finite boundary and let the boundary tend to∞). This yields
 G(y)=((-1)^{m+1}/m!)∫_y^∞(q−y)^m G^{(m+1)}(q)dq
exactly the required representation. To check the finite endpoint y=0, smoothness ensures no hidden singular measure, and the tail bound ensures integrability. Thus the sign conclusion in this dimension is a sufficient analytic criterion reducing to an explicit rational derivative test.

## 5. The dimension-uniform complete-monotonicity proof

This is the decisive step. Keep n even, n=2m+4, m a nonnegative integer. For the polar profile formulas in §2 use the parameter
 w=1−z²∈(0,1],  Φ(w)=F(√(1−w)),
 J(w)=∫₀¹(1−t²+w t²)^m dt.
J is a polynomial of degree m with nonnegative coefficients, positive on [0,1] (for m=0 it is identically one). Differentiating F via F′ as above, with the value at z=0 taken by continuity, yields exactly
 Φ′(w)=−F′(z)/(2z)=−c∫₀¹(1−z² t²)^m dt=−c J(w).
Consequently Φ is a positive polynomial on (0,1], and Φ^{(j)}(w)≤0 for every integer j≥1 there: J and all of its derivatives are nonnegative (eventually zero). Define B(w)=1/Φ(w)>0. All derivatives of B are nonnegative on (0,1]. Indeed, differentiate BΦ=1 k times; for k≥1,
 Φ B^{(k)}=−Σ_{j=1}^k binom(k,j) Φ^{(j)} B^{(k−j)}≥0
by induction on k starting from B>0. This is a pointwise exact sign property, not a power-series approximation.

Put N=2m+3. From §2 we have
 G(y(w))=H″(s)=C₀³/(F³ F″)=C_1 w^N B(w)^3
with constant C_1>0. The relation between y=s² and w gives, for z>0 and then by the continuous limit z→0,
 −dy/dw=(F′(z)/z) F″(z) F(z)/C₀(z)^3
         =C_2 J(w) Φ(w) w^{−N},     C_2=4(m+1)^3/c>0.
Indeed dy/dz=2F′F″F/C₀³ and dw/dz=−2z; substitute F′/z=2cJ, F″=2c w^m, C₀=c w^{m+1}/(m+1). The y↔w map decreases from y=∞ at w→0 to y=0 at w=1, and is smooth and nondegenerate at every finite y including zero. Therefore the negative differentiation operator in y is exactly a positive scalar times
     L = (w^N B(w)/J(w)) d/dw.
To prove complete monotonicity it is enough to prove L^k(w^N B^3)≥0 for every integer k≥0 throughout (0,1].

We prove a stronger algebraic induction. After k iterations the expression is a finite sum of terms
   w^ℓ A(w) [Π_{i=1}^h B^{(γ_i)}(w)] / J(w)^r,
where A is a polynomial with nonnegative coefficients, γ_i are nonnegative integers (h can depend on the term), and the integer powers ℓ,r are **common to all terms** at that iteration:
    ℓ=N+k(N−1),  r=2k.
Each term is nonnegative pointwise for 0<w≤1. Initially k=0 take ℓ=N, r=0, A=1 and three factors B^{(0)}, giving w^N B^3 exactly.

Suppose a term of this form is given and write D(w)=Π_i B^{(γ_i)}(w). Applying L and grouping differentiation of the monomial, polynomial and denominator together gives
 L[w^ℓ A D/J^r]
   = [w^{ℓ+N−1} B / J^{r+2}]
       [(ℓ J A + w J A′ − r w J′ A) D + w J A D′].
For the key polynomial
    ℓ J A + w J A′ − r w J′ A,
write A=Σ_i A_i w^i, J=Σ_{j=0}^m J_j w^j. The contribution from each pair of monomials to degree i+j is exactly
     (ℓ+i−rj) A_i J_j.
Every one is nonnegative, because
     ℓ+i−rj ≥ ℓ−rm
       = N+k(N−1)−2km = N+2k >0.
This uniform inequality is the reason the argument works in every even dimension; no coefficient bounds, root locations, or finite truncation assumptions on k are needed. Also w J A has nonnegative coefficients; D′ expands by the product rule into a finite sum of products of higher B derivatives, all nonnegative. The extra factor B is another allowed derivative factor of order zero. Thus the two bracketed contributions are finite sums of the same allowed type, with new powers
    ℓ_new=ℓ+N−1=N+(k+1)(N−1),   r_new=r+2=2(k+1).
This completes the induction. Therefore
 (-1)^k G^{(k)}(y)≥0
for every nonnegative integer k and every y>0, for every even ambient n=2m+4. Continuity at zero also holds from the explicit formulas. In particular the required derivative of order m+1 has the correct sign in §4. All integrability and derivative-decay hypotheses for the m-hinge representation there are already verified from the rational formula. Thus the positive mixture construction in §3 proves K_n zonoidal for every even n≥4. No computer calculation or asymptotic sign assertion is used in this proof.

This also parallels the already established Ryabogin–Zvavitch general support-profile criterion: their Lemma4.1 obtains a Gaussian scale-mixture representation once G is completely monotone and the tangent intercept has nonnegative finite limit. In our construction that intercept is lim(H−sH′)=1 by the support/derivative formulas and asymptotic estimates. We give the elementary finite-order positive sphere-hinge mixture of §3 rather than invoke their general theorem; the distinct new part is the uniform complete monotonicity for the compact single-latitude polar, which creates an actual facet.

## 6. Descent, all-dimensional conclusion and Gaussian limit (prior BM problem)

Let E⊂R^n contain the axis and any d−1-dimensional horizontal subspace. Both K_n and Z_n are invariant under orthogonal reflection across E. For any point in either body its orthogonal projection onto E is its midpoint with its reflection, hence lies in the body. Thus orthogonal projection onto E equals central section on E. Since a linear image of a zonoid is a zonoid, both sections are zonoids. Their polar relationship within E is exact: the polar in E of K_n∩E is π_E Z_n by the usual section/projection duality for full-dimensional polar bodies (or extension of a support/norm functional by Hahn–Banach), and that equals Z_n∩E. The section K_n∩E has the same axial support t=±1 and unit-radius horizontal ball in E, hence a centrally symmetric (d−1)-facet. Given any d≥3 choose even n≥4 (n=d if d even, n=d+1 if odd) and apply this exact descent. This completes the all-dimensional theorem.

As a separate contextual consequence, our faceted examples converge in their rescaled meridian profile to the Gaussian family of Ryabogin–Zvavitch [RZ], whose nonconvergence of Banach–Mazur distance to one is already established by their 2026 paper. To see the relationship explicitly, for an even n let V_n be the first coordinate of U uniform on S^{n−2}, and rescale horizontal coordinates to the gauge
 f_n(t,r)=E|t+r W_n|, W_n=√(n−1)V_n.
The same profile is valid for the descended odd dimension n−1 by the section equality. The distribution W_n converges to a standard normal G₀ with convergence of first absolute moments: use the Gaussian representation of the uniform sphere, W_n=√(n−1)g₁/(Σ_{j=1}^{n−1}g_j²)^{1/2}, with independent standard normals g_j, and the strong law. Uniform integrability follows from E W_n²=1, so E|W_n−g₁|→0 in this coupling. Consequently
 |f_n(t,r)−E|t+rG₀|| ≤ r E|W_n−g₁|
uniformly for 0≤r≤1 and all t. The Gaussian meridian norm is continuous strictly positive on t²+r²=1, and its lower bound there is independent of ambient dimension by rotational symmetry. Thus the rescaled K_n are multiplicatively (1+o(1))-close as unit balls of norms to the Gaussian profile bodies in their respective dimensions. Their Banach–Mazur distances to the Euclidean ball therefore tend to the same previously known Gaussian constant (polarity and horizontal rescaling preserve Banach–Mazur distance; [RZ, Theorem 5.3] computes the constant independently of dimension). In particular these new faceted bodies furnish a geometric compact-latitude realization of that already settled nonround asymptotic phenomenon, not a first counterexample to Schneider's asymptotic question. No infinite-dimensional faceted analogue is asserted.

## 7. References, exact antecedents and supplementary check

[L] Yossi Lonke, *On zonoids whose polars are zonoids*, Israel Journal of Mathematics 102 (1997), 1–12, DOI 10.1007/BF02773792, actual arXiv:math/9707210v1 https://arxiv.org/pdf/math/9707210 . Printed §2, p.10 Remark1 gives the exact radius-one four-dimensional barrel polar as uniform generating measure on two latitude two-spheres |u₄|=1/√2, which is our unnormalized support E|t+U·x| in dimension4 up to its computed constant. Remark3 says the conventional barrel B_{n,r}=unit n-ball plus radius-r equatorial ball has no zonoid polar for n≥6. The introductory theorem excludes intermediate proper faces. We credit these exactly. Our construction deliberately reverses the latitude representation and changes the polar body with dimension; it is not the d>4 ordinary barrel. The own previous January 1 complete barrel phase extends ordinary barrel nonexistence to n5 and remains consistent.

[A] Maria Alfonseca, participant contribution A.1, AIM *Fourier analytic methods in convex geometry*, actual workshop question PDF https://aimath.org/WWN/fourierconvex/fourierconvex.pdf#page=3 . The literal question asks for zonoids with an (n−1)-dimensional symmetric face whose polars are zonoids in dimensions five and higher. The present theorem gives affirmative existence in every such dimension, using the compact single-latitude construction.

[RZ] Dmitry Ryabogin and Artem Zvavitch, *Zonoids whose polars are zonoids: the Banach–Mazur distance need not tend to one*, actual arXiv:2609.10852v1 https://arxiv.org/html/2609.10852v1 (September 9, 2026). The preprint's Theorem1.1 and §5 already answer Schneider AIM Problem1.02 negatively by Gaussian zonoids of revolution in every dimension with BM approximately1.10; Theorem1.2 gives the real infinite-dimensional example. Its §3.2 gives the analogous polar meridian calculation, §3.3 explicitly states both axial support faces are singletons even at the polar's flat-to-all-orders pole, not facets, and §4 Lemma4.1 / Theorem4.2 establish a complete-monotonicity based Gaussian mixture representation. These are exact antecedents, fully credited; our uniform operator induction is for the different compact single-latitude profile giving genuine facets.

[S] Rolf Schneider, *Zonoids Whose Polars are Zonoids*, Proc. AMS 50 (1975), 365–368, DOI 10.2307/2040568. Classical smooth perturbation counterexample to Bolker's conjecture credited fully.

The positive-mixture sufficiency, coordinate integrals, polar maximization, all-order complete monotonicity and dimension descent are proved explicitly. No arbitrary-profile classification is claimed. A supplementary exact BigInt check at n=64 had verified the signs of the finite derivative rational numerators before the uniform proof; it is retained as an independent diagnostic but is not needed for any theorem.

Independent cold reconstructions and scoped current-prior receipts are recorded below.

Supplementary diagnostic receipt (not a proof premise): for m=30, n=64, the earlier exact polynomial recurrence in v=z²/(1−z²) used integer scaling D=(2m+1)!, P=D P_m, Q=D Q_m, R=(v(1+v)P²)′. With A₀=(1+v)^m, a_k=3+k, b_k=2k and A_{k+1}=A_k(a_kQ′R+b_kQR′)−A_k′QR, each rational derivative sign is A_k/(Q^{a_k}R^{b_k}) times positive constants. The complete BigInt checker separately executed by the author, discovery peer and root returned all 32 arrays of strictly positive coefficients, lengths 31+91k for k=0,…,31, ending at 2,852. The uniform analytic proof in §5 makes this finite computation entirely unnecessary. No numerical extrapolation is used.

## Independent and current-prior receipts
The full 23,345-byte all-dimensional analytic manuscript was independently reconstructed in cold audits by prior and discovery, including the uniform every-order coefficient induction, positive hinge representation and intercept, actual facet and projection/section polarity, and Gaussian limit with explicit existing BM prior. Root cold reconstruction was separately HARD. The exact n64 supplementary checker independently re-executed by discovery and root, all arrays strictly positive. Fresh final all-dimensional prior screening at 15:30 UTC January 2, 2027, direct independent searches and Hexagon including polar zonoid/facet/all dimensions/single-latitude/reverse barrel, returned only Lonke's actual 1997 dimensions three and four, the unrelated computational polarzonoids package and adjacent Gaussian work. Native dual AIRR5,397/WRS14,045 claim-only broad search 15:19 covered all dimensions, not only n5 or n6, with no exact facet bi-zonoid all-dimensional result. RZ September 2026 actual full paper explicitly says its polar pole is a singleton, not a facet; its complete-monotonicity method and already answered BM question are credited. No priority claim beyond this scoped search or first smooth nonellipsoid result. The theorem established here is precisely the remaining genuine symmetric facet existence in all d≥5 and independently the construction works d≥3.

Immutable own distinct barrel-family predecessor, directly checked abstract: https://github.com/blakestone-x/math/blob/d492ceb845baa3ca06cccd4935a0cfabcdf62529/Geometry/Lonke-BarrelZonoids-ExactPolarPhase-AllDimensions-SharpThreeDAbelThreshold-20270101/paper.md (blob acf42aaded2f7e97917c29f06b32366196d4fbad). It gives exact r≤√2 in dimension3, r≤1 in dimension4, and no positive-radius ordinary barrel polar among zonoids in every dimension≥5. The present reversed compact-latitude family is different for n≥5 and supplies the general facet examples that predecessor did not assert.
