# Four observations: the uniform-mixture conjecture is true

Blake Stone — 31 December 2026

## Abstract

Theodore Zhu's 2022 dissertation revises his earlier conjecture about the number of distinct values in an infinite exchangeable sample: the convex hull of the laws from discrete uniform populations should remain exact for sample sizes four and five, but fail for every sample size at least six. The thesis records the earlier negative cases six and seven and the extreme-point result due to Yuri Yakubovich. We prove the positive assertion for sample size four. An invertible affine change of coordinates maps the uniform occupancy laws to the cubic moment curve at the reciprocal integers and zero. Its two families of supporting polynomials reduce the problem to explicit inequalities in the second, third and fourth power sums of an arbitrary probability vector. One family follows from pairwise averaging or merging; the other combines an elementary sharp constrained third-moment bound with one exceptional constrained quartic minimization. No finite bound on the number of atoms, or numerical facet truncation, is needed. The positive sample-size-five assertion is not addressed here.

## 1. Statement and exact source

For an infinite exchangeable sequence of real random variables let K_4 be the number of distinct observations among its first four terms. Write v_m for the law of K_4 from independent uniform sampling on m distinct values, m=1,2,..., and v_infty for the point mass at four (the nonatomic sampling case).

**Theorem.** The set of all possible laws of K_4 from infinite exchangeable sequences is exactly conv{v_m : m=1,2,...,infty}. It is a compact convex set, and every one of its generating uniform laws is exposed. In particular every such occupancy law is a mixture of at most four of the uniform laws, allowing the nonatomic case.

This proves the n=4 positive case of Zhu's revised conjecture, *Some Problems on the Convex Geometry of Probability Measures*, University of California, Berkeley dissertation, Summer 2022, Chapter 2, p.8, §2.3. The initial preprint of *The distribution of the number of distinct values in a finite exchangeable sequence*, arXiv:2103.07518v1, Conjecture 2(ii), subsequently Electronic Journal of Probability 27 (2022), 1–25, DOI10.1214/22-EJP815, conjectured the assertion for all n. The author's dissertation explicitly credits Yakubovich (2021 unpublished) for the extreme-point theorem for all n and a negative example at n=7; the dissertation additionally gives a negative n=6 example and leaves the positive n=4,5 and all-larger-n negative assertions conjectural. The n≥8 negative assertion is proved in the separate companion paper. We do not claim a new extreme-point theorem (we include its short special n=4 verification only for completeness), or address n=5.

By de Finetti's theorem, every infinite exchangeable sequence is a mixture of iid laws. It will suffice to prove inclusion in the displayed convex hull for every iid law, and then use compactness and convexity to pass to the mixture. The reverse inclusion is immediate by choosing a random uniform population and then sampling independently from it.

## 2. Occupancy probabilities and affine moment coordinates

For a finite discrete probability vector p=(p_i), p_i≥0, Σp_i=1, put s_j=Σ p_i^j. Label the probabilities of the four possible values of K_4 by q_1,...,q_4. Counting equality patterns of the four draws gives

q_1=s_4,
q_2=4s_3+3s_2^2−7s_4,
q_3=6(s_2−2s_3−s_2^2+2s_4),                  (1)
q_4=1−q_1−q_2−q_3.

Indeed q_2 consists of the multiplicity patterns 3+1 and 2+2, whose probabilities are 4(s_3−s_4) and 3(s_2^2−s_4). The 2+1+1 pattern gives q_3: choose the repeated pair in six ways, and conditional on its common label i the other two labels must be distinct and different from i. The factor is (1−p_i)^2−(s_2−p_i^2). Multiplying by p_i^2 and summing gives (1).

On the affine simplex of q define linear coordinates

M_3=q_1,
M_2=q_2/7+M_3,
M_1=q_3/6+3M_2−2M_3.                       (2)

This is an invertible affine coordinate system, and (1) gives

M_1=s_2−(2/7)s_3+(2/7)s_2^2,
M_2=(4s_3+3s_2^2)/7,
M_3=s_4.                                    (3)

For a uniform population of size m, s_j=m^{1−j}; hence (2) gives the point (x,x²,x³), x=1/m, and the nonatomic law corresponds to x=0. Let C be the convex hull of these cubic moment-curve points for x in E={0,1,1/2,1/3,...}. The generating set is compact, and Caratheodory's theorem gives compactness of C and at most four generating points per convex combination. It also gives the same properties for the original q coordinates. For any x_0∈E the linear functional in moment coordinates corresponding to the polynomial (x−x_0)^2 vanishes uniquely at the generator x_0 and is nonnegative on all generators. So these points are exposed; this is the elementary moment-curve reason underlying the previously known result of Yakubovich.

For a polynomial R(x)=r_0+r_1 x+r_2 x²+r_3 x³, use the notation L(R)=r_0+r_1 M_1+r_2 M_2+r_3 M_3.

## 3. The exact discrete moment-curve test

For m≥1 write a=1/m,b=1/(m+1). We shall prove

L(x(x−a)(x−b))≥0                       for m≥1,     (4)
L((1−x)(x−a)(x−b))≥0                   for m≥2.     (5)

These inequalities are necessary and sufficient for membership in C.

Necessity follows because each displayed polynomial is nonnegative on E: there is no reciprocal integer strictly between a and b. To see sufficiency without an unproved infinite-facet assertion, consider the finite polytopes C_T generated by x=0 and x=1/j, 1≤j≤T, T≥3. They are full-dimensional in R³ by the Vandermonde determinant, and every facet has exactly three distinct generators: any four are affinely independent. Its supporting affine function is a nonzero cubic with those three simple roots, since restrictions of affine functions to the moment curve are polynomials of degree at most three. Orient it nonnegative on the polytope. For positive cubic leading coefficient, the smallest root must be the smallest generator 0 (negative sign below that root), and the other two roots must be successive positive generators (negative sign between them). These are exactly (4) for 1≤m<T. For negative leading coefficient the largest root must be the largest generator 1, and the first two roots successive generators. These give (5) for 2≤m<T, except for the pair 0 and 1/T, which gives the one closing facet L((1−x)x(x−1/T))≥0.

Suppose (4)–(5) hold. Taking m→∞ in (5) gives L((1−x)x²)≥0. If this value is positive, the closing facet holds for all sufficiently large T; all other finite-polytope facets already hold, so the vector is in C_T⊂C. If it is zero, take a convex combination with arbitrarily small positive weight on the generator x=1/2. This preserves (4)–(5) and makes L((1−x)x²)>0. Each approximating vector is in C, so the original vector is in C by compactness. This proves sufficiency, including the accumulating endpoint 0.

## 4. The upper facets

For m≥2 expand (5) using (3). Its left side equals

F_+(p)=−s_4+C_+s_3+D_+s_2²−(a+b+ab)s_2+ab,
C_+=[4+6(a+b)+2ab]/7,
D_+=[3+a+b−2ab]/7.                         (6)

Since a=1/m,b=1/(m+1), a+b−2ab=(2m−1)/(m(m+1))≤1/2 for m≥2: equivalently (m−1)(m−2)≥0. Thus D_+≤1/2.

Fix any finite probability simplex. Among its minimizers of F_+ (which exist by compactness), choose one with the smallest number of positive coordinates. For any two positive coordinates x,y, fix their sum u=x+y and the remaining coordinates. With v=xy, their contributions to the power sums are u²−2v, u³−3uv, and u⁴−4u²v+2v². It follows that (6) is a quadratic polynomial in v∈[0,u²/4] with leading coefficient −2+4D_+≤0. Hence it is concave on that interval. If x,y are unequal and positive, the current value v is strictly interior. A concave function that attains its global minimum at an interior point must be constant on the interval (use the chord between endpoints and the concavity slopes); in particular replacing v by 0 is another minimizer. This merges x,y and decreases the number of positive coordinates, contrary to the choice of minimizer. Therefore all positive coordinates of this minimizer are equal. Its F_+ value is a generator evaluation of the polynomial in (5), nonnegative. Thus F_+≥0 on the entire finite simplex. This proves all upper facets.

## 5. General lower-facet bounds

Expanding (4) gives

F_−(p)=s_4−C_- s_3−D_- s_2²+ab s_2,
C_-=[4(a+b)+2ab]/7,
D_-=[3(a+b)−2ab]/7,                         (7)

with C_-+D_-=a+b. The m=1 case has C_-=1,D_-=1/2,ab=1/2; its F_− is exactly q_3/12 by (1), so is nonnegative.

Assume m≥2 and denote t=s_2 and V=s_3−t². Take a random variable P taking value p_i with probability p_i. Then EP=t, E P²=s_3, E P³=s_4 and V=Var(P)≥0. Direct expansion of (7) gives

F_−=t(t−a)(t−b)+(2t−C_-)V+E[P(P−t)^2].    (8)

The last term is nonnegative. When t≥C_-/2 and t is outside the open interval (b,a), the first two terms are nonnegative as well. When t≤C_-/2, Cauchy–Schwarz gives s_4≥s_3²/t (t>0 on any finite discrete probability simplex); writing w=s_3/t gives

F_−≥t(w²−C_-w−D_-t+ab)
    ≥t(ab−C_-²/4−D_-C_-/2)≥0.              (9)

The last inequality is an explicit identity:

ab−C_-²/4−D_-C_-/2
   =3(m−1)(3m+4)/[49m²(m+1)²]≥0.

Thus only t∈(b,a) requires further work. This interval is above C_-/2 for m≥2 because C_-/b=(8+6/m)/7<2.

## 6. Sharp constrained third moment and the case m≥3

We first prove the elementary constrained bound on s_3. On a finite probability simplex, fix t∈(1/(m+1),1/m) and minimize s_3 subject to s_2=t. The feasible set is compact. Restrict a minimizer to the open face of its positive coordinates. It cannot be uniform because t is strictly between consecutive reciprocal integers. The two equality-constraint gradients (1,...,1) and (2p_i)_i are therefore linearly independent. The multiplier condition reads 3p_i²=λ+2μp_i on all positive coordinates, so these have at most two distinct values, necessarily two, x<y. If the smaller value x occurs twice, use the tangent variation (+1,−1) in two of those equal coordinates and zero elsewhere. This annihilates the derivatives of both constraints. The second-order necessary condition (the constraint manifold is smooth in the positive face by the implicit function theorem) says 6x−2μ≥0. But the multiplier quadratic has roots x,y, so 2μ=3(x+y), giving 6x−2μ=3(x−y)<0, a contradiction. Hence the smaller mass is a singleton and the remaining r masses all equal y. With 0<x<y, write u=x/y∈(0,1); then y=1/(r+u), and s_2=(r+u²)/(r+u)² is strictly between 1/(r+1) and 1/r (both comparisons by elementary multiplication). It follows that r=m. We have proved that the minimum s_3 for the prescribed t is attained at the vector consisting of m equal masses 1/(m+u) and the smaller mass u/(m+u); all remaining coordinates are zero. No assumption on the support size of the initial vector was used.

At such a minimizer the size-biased random variable takes values y and x with probabilities my and x. Its variance is

V_min=m u(1−u)²/(m+u)^4.

Also
a−t=u[2m−(m−1)u]/[m(m+u)²],
t−b=m(1−u)²/[(m+1)(m+u)²].

Consequently for every vector of the prescribed t,

V/[(a−t)(t−b)]≥m(m+1)/[2m−(m−1)u]≥(m+1)/2.              (10)

For m≥3, the factor needed to control the negative first term of (8) is

t/(2t−C_-)≤ b/(2b−C_-)=7m/[6(m−1)]≤(m+1)/2.

Here the first inequality uses that t/(2t−C_-) decreases for t>C_-/2. The last is equivalent to 3m²−7m−3≥0, true at m=3 and increasing thereafter. Combining (8) and (10) yields F_−≥0 for every t∈(b,a) when m≥3.

## 7. The remaining lower facet m=2

Now a=1/2,b=1/3 and C_-=11/21,D_-=13/42. Assume t∈(1/3,1/2). With t fixed, minimizing F_− is equivalent to minimizing s_4−(11/21)s_3 on the finite simplex subject to s_2=t. Choose among its minimizers one maximizing s_3; this exists by compactness. As before, on its open positive face it is nonuniform and the two constraints have independent gradients. Thus with C_-=11/21 the multiplier equation is

4p_i³−3C_-p_i²−2μp_i−λ=0.                 (11)

The positive coordinates have at most three distinct values. We claim they have at most two. Suppose three distinct positive values x,y,z occur; choose one coordinate of each. Their sum S=x+y+z=3C_-/4 by Vieta in (11). Hold every other coordinate fixed and vary these three preserving their sum S and sum of squares. The resulting local constraint manifold is a smooth curve, because x,y,z are distinct. Its tangent derivative of their cube sum is nonzero: the gradients of sum, square sum, and cube sum are linearly independent by the Vandermonde determinant for distinct x,y,z. Thus the cube sum can be increased by a small positive-face variation. On this curve the first two elementary symmetric polynomials of the three coordinates are constant; by Newton identities their fourth-power sum minus C_- times their cube sum equals a constant plus (4S−3C_-) times the third elementary symmetric polynomial. This coefficient vanishes because S=3C_-/4. Hence the variation preserves the minimum of s_4−C_-s_3 but can increase s_3, contradicting its choice. This proves the claim. (The Newton identities here are p_3=S³−3Se_2+3e_3 and p_4=S⁴−4S²e_2+2e_2²+4Se_3.)

There are therefore exactly two positive values x<y. Suppose x occurs at least twice. The second-order necessary condition in the tangent direction exchanging two coordinates of value x gives 12x²−6C_-x−2μ≥0. The cubic in (11), divided by its leading coefficient, has roots x,y and a third real root z=3C_-/4−x−y by Vieta. Its derivative at x is 4(x−y)(x−z), so the condition implies x≤z, hence 2x+y≤3C_-/4=11/28. Because t is the size-biased average of the positive p_i, y≥t>1/3. It follows that y≤11/28 and x≤5/168. The number r of large coordinates y is either one or two (since y>1/3). If r=1 then

t=y²+(1−y)x≤(11/28)²+(2/3)(5/168)<1/3.

If r=2 then

t=2y²+(1−2y)x≤2(11/28)²+(1/3)(5/168)<1/3.

Both contradict the prescribed t. Thus x is a singleton, and as in Section 6 the other equal positive coordinates must number precisely two (since t∈(1/3,1/2)). Write u=x/y∈(0,1), y=1/(2+u).

For this constrained minimizer direct substitution into (7) gives

F_− = u(u−1)²(7u+6)/[21(u+2)^4]≥0.

For reproducibility this substitution uses s_j=(2+u^j)/(2+u)^j, j=2,3,4. The displayed factorization follows by expanding the degree-four numerator; no numerical approximation is involved. Every other probability vector of the same s_2 has F_− at least the constrained minimum, completing the m=2 proof.

Together Sections 4–7 prove both facet families for every finite discrete probability vector.

## 8. All iid laws and exchangeable mixtures

An arbitrary iid real distribution may have countably many atom masses p_i with sum≤1 and a nonatomic part. Formula (1) still holds with s_j=Σp_i^j for j≥2: a repeated value must be an atom, and a nonatomic draw almost surely differs from all other independent draws. The equality-pattern calculations apply verbatim (the contribution of all distinct draws is the complementary probability).

Approximate these power sums by finite probability vectors: retain the first T atom masses and split the remaining probability mass into T new equal masses. The retained sums increase to the true s_j and the extra contribution is at most T^{1−j}, tending to zero for j≥2. This also covers a purely nonatomic law. By (1) the occupancy-law coordinates converge, and compactness of C proves the inclusion for that iid law. By de Finetti, a general infinite exchangeable law has its occupancy probabilities given by averaging these iid probability vectors over the directing random law. The expectation of a random vector in a compact convex set is in the same set (for instance by its supporting halfspaces). The reverse inclusion, and at most four discrete-uniform/nonatomic laws by Caratheodory, were shown in Section 1. This completes the full n=4 positive case.

## References and exact scope

- Theodore Zhu, *The distribution of the number of distinct values in a finite exchangeable sequence*, Electron. J. Probab. 27 (2022), 1–25, DOI https://doi.org/10.1214/22-EJP815 , original arXiv https://arxiv.org/abs/2103.07518 v1, Conjecture 2.
- Theodore Zhu, *Some Problems on the Convex Geometry of Probability Measures*, UC Berkeley dissertation, Summer 2022, Chapter 2 p.8, §2.3, direct full text https://escholarship.org/content/qt8001f519/qt8001f519_noSplash_f6aa1c07889b907c7801a1bd12785354.pdf . The revised conjecture for n=4,5 and n≥6 is explicitly here; §2.3 pp.16–22 treats the moment-curve hull/facets, credits Yakubovich, gives n=6,7 negative cases and leaves general larger cases conjectural. We do not claim the moment-curve facet idea or the extreme-point property as novel.
- Yuri Yakubovich, *On the distribution of the number of distinct values in a finite sample*, unpublished 2021, as attributed by Zhu's dissertation reference [77]. No independent access to that manuscript; use the precise author's retrospective scope.
- Companion: *Uniform-support mixtures do not describe exchangeable occupancy laws for any sample size at least six*, same date, proves the previously conjectural n≥8 negative range. The conjectural positive n=5 case remains open here.
- Priors checked: direct source and author's full dissertation, current/historical exact author/title/n=4 searches, raw WRS/AIRR 14,045/5,021 records exact source and occupancy/convex hull/uniform support semantic variants. No later matching n=4 proof located. The elementary constrained moment argument is supplied fully rather than relying on any external entropy inequality.
