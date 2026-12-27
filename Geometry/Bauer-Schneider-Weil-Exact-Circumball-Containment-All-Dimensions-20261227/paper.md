# Exact circumball-containment probabilities and hemisphere-restricted simplex moments in all dimensions

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority remains provisional.

## Source and scope

Christina Bauer and Rolf Schneider, *Extremal problems for geometric probabilities involving convex bodies*, Advances in Applied Probability 27 (1995), 20–34, DOI https://doi.org/10.2307/1428092, proved that the Euclidean ball uniquely maximizes the probability that the smallest enclosing ball of n independent uniform points in a convex body K is itself contained in K. The maximizer is prior, not a new claim. Rolf Schneider, *Discrete aspects of stochastic geometry*, 2002 Handbook chapter, §12.2 printed p.12, https://home.mathematik.uni-freiburg.de/rschnei/Handbook.Schneider.pdf, identifies its value as missing for d>2. Rolf Schneider and Wolfgang Weil, *Stochastic and Integral Geometry*, Springer 2008 DOI https://doi.org/10.1007/978-3-540-78859-1, Theorem 8.6.9 pp.369–371 and paragraph immediately following, explicitly identify the missing maximum values except n=2 or d=2, and the associated sphere integrals M(q,k) as the obstacle. Direct source PDF https://www.math.u-szeged.hu/~kevei/tanitas/irodalom/Schneider%20%26%20Weil%20-%20Stochastic%20and%20Integral%20Geometry.pdf. Theorem 8.6.10 on the circumSPHERE through d+1 points is a different, already evaluated problem.

Here we derive both missing quantities via the same book's classical kinematic formula, then give the all-dimensional diagonal Morse constants for Poisson–Delaunay complexes. The latter are directly connected to Edelsbrunner–Nikitenko–Reitzner, *Expected sizes of Poisson–Delaunay mosaics and their discrete Morse functions*, AAP49 (2017) 745–767, arXiv:1607.05915 https://arxiv.org/abs/1607.05915. Their general formula uses spherical expectations; their Table 1 supplies small-dimensional numerical values. We credit their entire probabilistic representation; only the explicit general diagonal evaluation is proposed here. No claim about off-diagonal interval constants.

Priority screen: direct primary text and bibliography as above; multiple conventional queries for Bauer Schneider circumball probability, kinematic formula circumball, origin-containing simplex moments, Delaunay critical sphere simplex moments, and indexed aiXiv yielded no exact general coefficient formula. Live GitHub blakestone-x/math searches before and after for Bauer Schneider circumball, Schneider Weil circumball probability, and 1607.05915 gave empty exact results. This is provisional, not proof of novelty; direct specialist archives require independent review.

## 1. Statements

Let d≥1, n≥2 be integers, B the closed Euclidean unit ball in R^d, κ_j=π^{j/2}/Γ(1+j/2), including κ_0=1. Set D=d(n−1). Define
\[
 f_d(z)=\sum_{j=0}^d\frac{\kappa_{d-j}}{j!\kappa_j}z^j,\qquad
 g_d(z)=f_d(z)/\kappa_d-1,\qquad
 a_j=[z^d]g_d(z)^j \ (1\le j\le d),\quad a_{d+1}=0.
\]
For arbitrary compact convex K with interior, let J_D(K)=∫_K dist(x,∂K)^D dx. Let E be the event that the smallest enclosing ball of n independent uniform points in K is contained in K. Then
\[
 I_{d,n}=d!\kappa_d [z^d]f_d(z)^n,\quad
 {\mathbb P}_K(E)=\frac{I_{d,n}J_D(K)}{|K|^n}.
\tag{1}
\]
Consequently the exact maximum probability, attained precisely at Euclidean balls (Bauer–Schneider), is
\[
 p_n(B)=\frac{d!\kappa_d^2 [z^d](1+g_d(z))^n}{\binom{dn}{d}}.
\tag{2}
\]
Let M(q,k) denote the unnormalized spherical integral over q+1 points on S^{q−1}, of their Euclidean q-simplex volume to power k, restricted to simplices containing the origin. For every positive integer q,k set ambient dimension d=q+k−1 and
\[
 b_{dq}=\frac{\prod_{i=d-q+1}^d i\kappa_i}{\prod_{i=1}^q i\kappa_i}.
\]
Then
\[
 M(q,k)=\frac{d\,d!\,\kappa_d^{q+2}}{b_{dq}(q!)^k}
           \big(q a_{q+1}+(q+1)a_q\big).
\tag{3}
\]
This evaluates all positive integer moments of the origin-containing random spherical simplex: normalized conditional expectations divide (3) by the surface measure of the origin-containing event. The measure equals 2^{-q}(qκ_q)^{q+1}, by the classical antipodal sign argument (also Wendel's theorem); hence its compactly supported volume distribution is uniquely determined. No claim of elementary density.

Conditional on E, the number Q+1 of boundary points of the smallest ball (2≤Q+1≤min(n,d+1) almost surely) has the exact probability
\[
 {\mathbb P}(Q=q\mid E)=
 \frac{\binom n{q+1}(q a_{q+1}+(q+1)a_q)}
 {(n-1)[z^d](1+g_d(z))^n}.
\tag{4}
\]
It is independent of K and of the conditional center and radius. For K=B, radius R|E~Beta(D,d+1), and C/(1-R)|E is independently uniform in B.

## 2. Translation quotient

For y=(y_2,...,y_n) with y_i=x_i−x_1, y_1=0, write r(y), c(y) for the radius and center of the smallest enclosing ball of {0,y_2,...,y_n}. Existence follows from continuous coercive maximum distance; uniqueness follows because the average of two distinct candidate centers at equal optimal radius has strictly smaller maximum squared distance, by the parallelogram identity. Radius is continuous, homogeneous under positive scaling, and positive except at the all-zero tuple. Center transforms equivariantly by translations and dilations and is continuous by compactness and uniqueness. The quotient feasible unit set is compact, has positive volume, and is exactly the set where
\[
 B\cap(B+y_2)\cap\cdots\cap(B+y_n)\ne\varnothing.
\]
Indeed a member of the intersection is an admissible center of radius one. Since r(ty)=t r(y), its quotient volume at threshold r is I_{d,n}r^D, where
\[
 I_{d,n}=\int_{(\mathbb{R}^d)^{n-1}} V_0(B\cap(B+y_2)\cap\cdots\cap(B+y_n))\,dy.
\tag{5}
\]
Here V_0 is 1 for a nonempty compact convex set and 0 for the empty set.

The linear coordinate change x_i=x_1+y_i (i≥2) has absolute Jacobian one. The enclosing ball of the original tuple is x_1+c(y)+r(y)B. For fixed y satisfying E, the admissible x_1 set is therefore (K⊖r(y)B)−c(y), where erosion K⊖rB={z:z+rB⊂K}. All x_i automatically belong to K, so no constraints were dropped. Fubini and the push-forward distribution of quotient Lebesgue measure by r yield
\[
 |K|^n p_n(K)=D I_{d,n}\int_0^\infty r^{D-1}|K⊖rB|\,dr=I_{d,n}J_D(K).
\]
The second equality is layer cake; Tonelli handles all boundaries. This factorization agrees with the prior source. The same calculation with a bounded measurable center/radius test function instead of 1 shows the conditional joint density, with respect to dc dr, is
\[
 \frac{D}{J_D(K)}r^{D-1}1_{\{c+rB\subset K\}},\qquad r>0.
\tag{6}
\]
In B, |B⊖rB|=κ_d(1−r)^d for 0≤r≤1. Hence J_D(B)=κ_d/\binom{D+d}{d} and the asserted beta and normalized-center laws follow directly. The beta integral and factorization also show the known maximizing inequality from SW Eq.(8.62); its strict equality case is prior, no need to reprove it.

## 3. Exact coefficient from the classical multiple kinematic formula

Use intrinsic volumes with Steiner normalization |L+tB|=Σ_{i=0}^d κ_{d-i}V_i(L)t^{d-i} and V_i(empty)=0. Let W_i(L)=i!κ_i V_i(L)/(d!κ_d). In the source SW (5.4), the kinematic constants are c_j^k=k!κ_k/(j!κ_j). Thus Theorem 5.1.3, or its iterated version Theorem 5.1.5 pp.175–177, with probability Haar rotation and Lebesgue translation, reads
\[
 \int_{\mathbb R^d} W_j(L\cap(B+x))\,dx
 =\sum_{i=j}^d W_i(L)W_{d+j-i}(B).
\tag{7}
\]
Rotation averaging is immaterial because B is fixed by every rotation. The formula includes lower-dimensional nonempty compact convex L; an empty intermediate intersection contributes zero. In particular all terms are nonnegative, so induction and Tonelli are valid.

Steiner for the unit ball gives V_{d-j}(B)=κ_d\binom dj/κ_j. Consequently W_{d-j}(B)=κ_{d-j}/(j!κ_j)=[z^j]f_d. By (7), if W_{d-j} is encoded by coefficient z^j then integration of one further translated ball is ordinary convolution of coefficients, truncated at degree d. Iterating n−1 times starting with B proves that the integral of W_0 of the intersection in (5) equals [z^d]f_d^n. Since W_0=V_0/(d!κ_d), this proves (1), then (2).

Checks: d=1 has f_1(z)=2+z/2, hence p_n=1. n=2, the quotient feasible set is 2B, with I_{d,2}=2^dκ_d, and (2) gives source value 2^d/binom(2d,d). For d=2, f_2(z)=π+z+z²/(2π); coefficient of z² in its n-th power is (n²/2)π^{n−2}, giving I_{2,n}=n²π^{n−1} and source p_n=n/(2n−1). Fixed d as n→∞, coefficient leading term comes from d linear factors:
\[
 \lim_{n\to\infty}p_n(B)=\frac{d!\kappa_d^{2-d}}{d^d}\left(\frac{\kappa_{d-1}}2\right)^d.
\]
In d=3 this is π²/48. The formula applies for every finite n,d, without an asymptotic regime or numerical integration.

## 4. Extracting every missing restricted simplex moment

We reproduce the essential structure of the prior source's pp.369–371 support-stratum decomposition to check normalization. For a continuously distributed tuple, the set of boundary points of its minimal ball has cardinal q+1 between 2 and d+1 almost surely. More than d+1 boundary points, or affine dependence among at most d+1 points, lie in zero sets of nonzero polynomial determinants. The center is in the convex hull of boundary points by the first-order condition for minimizing the maximum of squared distances; conversely this condition ensures minimality, by taking the corresponding weighted average of squared distances to any candidate center. Almost surely the center lies in the relative interior of the support simplex, because a redundant additional point on the sphere determined by a smaller subset has probability zero by conditioning on that subset. These facts hold including d=1, where two distinct extremal points suffice.

Fix the support labels 1,...,q+1. Apply affine Blaschke–Petkantschin SW Theorem 7.2.7, Eq.(7.14), with b_{dq} as in Eq.(7.8): integrating q+1 points over their q-dimensional affine span E gives factor b_{dq}(q!)^{d-q} Δ_q^{d-q}, E measure from probability Haar subspaces and Lebesgue perpendicular shifts. Within E apply spherical Blaschke–Petkantschin SW Theorem 7.3.1: x_i=c+ru_i, u_i∈S^{q−1} in the parallel subspace, measure factor q! Δ_q(u) r^{q²−1}. In the first Jacobian Δ_q(x)=r^q Δ_q(u). The remaining n−q−1 points each range over the interior ball, volume κ_d r^d, on E; multiply by (κ_d r^d)^{n−q−1}. The support condition is precisely 0∈conv(u_1,...,u_{q+1}), hence the sphere integral is M(q,d−q+1). The r power is q²−1+q(d−q)+d(n−q−1)=D−1. For each orientation of the q-plane, integration over its perpendicular shift and center results in dc on ambient R^d, by the orthogonal decomposition. The support label choice gives binom(n,q+1). Therefore total support-class probability is
\[
 \frac{J_D(K)}{D|K|^n}
 \binom n{q+1}\kappa_d^{n-q-1}b_{dq}(q!)^{d-q+1} M(q,d-q+1).
\tag{8}
\]
All the center/radius dependence is the same factor in (6); thus support statistics are independent of both conditional variables and the container. Formula (8) is exactly the prior source's decomposition, not a novelty claim.

Compare the sum over q in (8) to (1), cancel J_D(K)>0, multiply by D, and divide by κ_d^n:
\[
 \sum_{q=1}^d \binom n{q+1}\frac{b_{dq}(q!)^{d-q+1}M(q,d-q+1)}
 {\kappa_d^{q+1}}
 =d(n-1)d!\kappa_d[z^d](1+g_d)^n.
\tag{9}
\]
Because g_d has no constant term, the coefficient on right is Σ_{j=1}^d binom(n,j)a_j. All expressions are polynomials in n and identity holds at every integer n≥2. Use
\[
 (n-1)\binom nj=(j-1)\binom nj+(j+1)\binom n{j+1}.
\]
Binomial polynomials are independent by their distinct degrees, giving coefficient equality for every q, which is (3). Conversely substituting (3) in (8) and dividing by (1) proves (4). If d fixed and n→∞, q=d dominates (4), so with conditional probability tending to one the minimal ball has d+1 active points. For q=d and k=1, (3) simplifies to M(d,1)=d(d+1)κ_d²(κ_{d−1}/2)^d, reproducing M(2,1)=6π². For q=1, direct evaluation M(1,k)=2^{k+1} (two ordered antipodal pairs) matches (9) at n=2. These checks explicitly use unnormalized spherical Lebesgue measure, including counting measure on S^0.

## 5. Poisson–Delaunay critical simplices, every ambient dimension

Let Π be homogeneous Poisson intensity λ>0 in R^d. In the Delaunay/Čech radius filtration, a critical q-simplex for q≥1 is characterized (almost surely) by q+1 affinely independent vertices whose intrinsic circumball center belongs to the relative interior of the simplex, and whose ambient open circumball is empty of other points. This is the standard geometric characterization used by ENR 2017; degeneracy with extra boundary points has probability zero. We count per unit ambient volume of centers and with circumradius ≤t. The Poisson multivariate Mecke formula for unordered q+1 tuples contributes λ^{q+1}/(q+1)! and the void probability e^{-λκ_d r^d}. Apply exactly the support-stratum BP transformation of §4 without interior points, with center restricted to an arbitrary measurable bounded window W. This yields count expectation divided by |W|:
\[
 \frac{\lambda^{q+1}}{(q+1)!}b_{dq}(q!)^{d-q+1} M(q,d-q+1)
 \int_0^t r^{dq-1}e^{-\lambda\kappa_d r^d}\,dr.
\]
Changing u=λκ_d r^d gives the known gamma radius factor with total intensity at t=∞
\[
 \lambda\,\frac{b_{dq}(q!)^{d-q+1}\Gamma(q)M(q,d-q+1)}{d(q+1)!\kappa_d^q}
 =\lambda\,\frac{d!\kappa_d^2\Gamma(q)}{(q+1)!}
       (q a_{q+1}+(q+1)a_q).
\tag{10}
\]
For finite t multiply (10) by the Gamma(q,1) CDF at λκ_d t^d. The q=0 critical vertices have intensity λ and radius 0. In d=2 this gives critical edges intensity 2λ and critical triangles λ, consistent with ENR's small-dimensional calculations and Euler relation. Formula (10) is an explicit coefficient evaluation of the general prior representation of the *diagonal* Morse constants (critical intervals), not a claim to compute noncritical interval constants.

## 6. Reproducibility and limitations

Every coefficient is a finite positive sum of gamma values at integer or half-integer arguments; the polynomial method uses no approximate quadrature. The result employs two classical exact integral-geometric formulas and standard Poisson Mecke, all credited. The new proposed bridge is the translation-quotient kinematic evaluation followed by binomial coefficient inversion of the older support-stratum identity; it directly yields the missing probability and simplex moments. No claim about unrestricted nonball minimum-enclosing-body analogues, nonuniform samples, covariance, or off-diagonal Delaunay intervals. The statement awaits independent mathematical and priority audits.

**Additional prior attribution (27 December 2026).** Edelsbrunner–Nikitenko–Reitzner arXiv:1607.05915 Eq. (42), crediting Günter Rote, already gives the critical-edge coefficient 2^(d−1) in every dimension. Formula (10) recovers that known q=1 case, as well as the earlier small-dimensional cases; the general higher-index coefficient evaluation is the distinct extension. The 2016 article [Random circles in the d-dimensional unit ball](https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/random-circles-in-the-ddimensional-unit-ball/1F36A1825C3956745B234EE6A071C31E) treats the circumference through three points, not the all-n minimal enclosing ball here.
