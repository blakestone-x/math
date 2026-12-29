---
title: "Sharp edge-length volume bounds for simplex prisms in every dimension and three-dimensional prismoids"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For combinatorial simplex prisms of dimension d≥3, we establish the exact fixed-total-edge-length extremum, without parallel-base assumptions. In dimension three there is a unique genuine optimal right equilateral prism; from dimension four onward the supremum is the regular d-simplex volume, unattained by genuine prisms but approached by frusta. We additionally prove the sharp parallel-base prismoid theorem and arbitrary-pyramid theorem in three dimensions, and a strict planar-belt bipyramid bound. The unrestricted Melzak conjecture remains open."
---

# Statements and exact relation to prior work

Let L be the sum of genuine edge lengths in the one-skeleton of a full-dimensional convex polyhedron, V its volume. Melzak's 1965 conjecture asserts V≤sqrt(3)L³/2916 for all three-dimensional convex polyhedra, with the right equilateral triangular prism whose nine edges are equal achieving equality. Recent primary work of Kadlicskó–Lángi–Lyu states the unrestricted question remains open [2], and Xiaolong Li asks broader dimensional questions in MathOverflow 520015 [1].

We establish the following restricted statements.

**Theorem 1.** Every convex polyhedron combinatorially equivalent to a triangular prism satisfies

$$
V\le\frac{\sqrt{3}}{2916}L^3.
$$

Equality holds only for a right regular triangular prism with all nine edges L/9. Its triangular faces are not assumed parallel; its side faces need only be the genuine planar convex quadrilaterals of a combinatorial prism.

**All-dimensional supplement to Theorem 1.** Let the polytope be any convex combinatorial simplex prism Δ_(d−1)×[0,1] in R^d, with d≥4 and sum of actual edges L. Its volume is strictly below that of the regular d-simplex with the same L:

$$
\frac{\sqrt{d+1}}{d!2^{d/2}}[\frac{2L}{d(d+1)}]^d.
$$

That value is its exact supremum, approached by regular simplex frusta shrinking one base to an apex. It is not attained by any genuine full-dimensional simplex prism. The transition at dimension four is therefore exact.

**Theorem 2.** For a parallel-base prismoid with k≥3 vertices in each of two parallel facets and exactly k quadrilateral side faces joining corresponding edges,

$$
V\le\frac{L^3}{108 k^2\tan(\pi/k)}.
$$

For fixed k equality holds only for the right regular k-gon prism with all edges L/(3k); across k the maximum is at k=3. This includes homothetic frusta, equal-normal different base polygons and oblique translated prisms, but not arbitrary nonparallel k-gonal faces for k>3 or antiprisms.

**Theorem 3.** Every convex pyramid over any convex polygon satisfies V≤sqrt(2)L³/2592, equality only for the regular tetrahedron. In the square-base-count class k=4 the unique optimum is the right centered square pyramid of explicit aspect specified below.

**Theorem 4.** A convex bipyramid over a planar convex k-gon belt whose genuine edges are all the k belt edges and 2k lateral edges satisfies V≤L³/(675sqrt(15)), strictly smaller than the tetrahedral optimum. We do not claim sharpness in this class.

Melzak's tetrahedral inequality is classical [3]. Kyle Berger's dissertation is described by Scott [4] as establishing ordinary translated-base prisms and right regular pyramids; the latter source defines Berger's prism by a fixed translation vector. A later broad summary describes pyramids without the qualifier, but the original full Berger thesis could not be obtained. We credit the documented restricted results and present our broader explicit proof without definitive priority. An earlier Math Stack Exchange thread [5] describes analytic ordinary Cartesian prism proofs and reported Mathematica confirmation for combinatorial triangular prisms, not a displayed rigorous arbitrary-prism proof. Kadlicskó–Lángi–Lyu [2] also establish the ordinary prism/parallelohedron cases; those are not claimed here. Wang and Yang [6], inequalities (1.6)–(1.7′), give the classical fixed-total-edge regular simplex extremum in arbitrary dimension; Basit and Lángi [7], Theorem 7, establish the regular simplex minimum total k-content at fixed volume. These ingredients are credited, not claimed new. The distinct scopes include the sharp simplex-prism supremum in all dimensions, nonparallel triangular faces, parallel quadrilateral-sided prismoids beyond translates, arbitrary apex and polygon pyramids, and the explicit planar-belt upper. Scoped second prior search found no matching proof of the new broad scopes; priority remains provisional.

# A sharp scalar inequality

Let 0≤p≤1, 0≤d≤p, with d²≤4(1−p)². Define

$$
G(p,d)=(p^2+d^2/3)\sqrt{(1-p)^2-d^2/4}.
$$

We show G≤4/27 with equality only p=2/3,d=0. Square and differentiate in t=d². The derivative sign, apart from positive p²+t/3, equals (2/3)(1−p)²−p²/4−t/4. The stationary t_*=(8/3)(1−p)²−p² must be clipped to its feasible interval. Let p_lo,p_hi solve p/(1−p)=sqrt(4/3),sqrt(8/3) respectively. Then 0<p_lo<p_hi<2/3. For p≤p_lo, t_*≥p², and p² feasible, so optimum d=p. For p≥p_hi the optimum is d=0, and G=p²(1−p)≤4/27 uniquely at p=2/3.

In the middle region the optimum has 0≤t_*≤p² and t_*<4(1−p)². Write q=p²+(4/3)(1−p)², u=sqrt((1−p)²−t/4). Then G=(q−(4/3)u²)u, maximized at u²=q/4 with value q^(3/2)/3. Convexity of q in p shows this value is at most its endpoint maxima; both endpoints are strictly below the global value once the d=p case is bounded.

For d=p, G=(4/3)p²sqrt(1−2p+3p²/4). The square of the expression after the factor 4/3 has its unique positive maximum on [0,2/3] at p_*=(10−2sqrt(7))/9, the interior root of 9p²−20p+8. It lies in (523/1000,524/1000). Since 1−2p+3p²/4 decreases on this interval, the square maximum is bounded by the exact rational

$$
\frac{187474821209627}{15625000000000000}<\frac{1}{81}.
$$

Thus the expression is less than 1/9, making G(p,p)<4/27. The middle region endpoints are strictly below 4/27; this completes the scalar bound and unique equality. The included Fraction checker verifies the rational brackets.


# All-dimensional combinatorial simplex prisms

Write d=q+1, q≥2. The following gives the all-dimensional supplement, and an alternative route to the triangular prism theorem.

# 1. Exact signed volume identity without parallelism

Realize the centered unit-side regular q-simplex Delta in R^q with vertices v_i (i=0,...,q), satisfying sum v_i=0 and sum v_i v_i^T = (1/2) I. Consequently |v_i|=R=sqrt(q/[2(q+1)]) and sum_{i<j} (v_i-v_j)(v_i-v_j)^T=(q+1)I/2. Its q-volume C_q=sqrt(q+1)/(q! 2^(q/2)).

Label corresponding vertices of P as a_i,b_i. Their means a_bar,b_bar differ by d_bar, and affine base maps x -> a_bar+U x, x -> b_bar+W x send v_i to a_i,b_i respectively. Let F(x,t)=(1-t)(a_bar+Ux)+t(b_bar+Wx) on Delta x [0,1]. On each boundary face it takes values in the corresponding convex face of P, because all the involved vertices lie there and the interpolation has nonnegative barycentric weights. A face-preserving piecewise linear homeomorphism of the boundaries exists, e.g. from barycentric subdivision of the common face lattice; straight-line homotopy to F on the boundary remains in each face. The signed degree with respect to an interior point is thus +/-1. Equivalently apply Stokes to a primitive of Euclidean volume: boundary homotopy lies in the (q-dimensional) boundary so integrals of the pulled-back q-form agree; a face-wise PL extension homeomorphism to interiors is obtained by coning from interior points. Hence absolute signed integral of determinant of DF equals true vol(P), regardless of possible noninjective interpolation.

The columns for x are (1-t)U+tW; the t-column is d_bar+(W-U)x. Since the determinant is linear in the last column and the mean x over Delta is zero, the integral equals
  vol(P)=C_q |int_0^1 det([(1-t)U+tW, d_bar]) dt|.
The integral would vanish if d_bar=0, impossible for full dimension. Put h=|d_bar|>0 and project orthogonally onto d_bar^perp, using any orthonormal identification with R^q. Let A=pi U, B=pi W. Then
  vol(P)<=C_q h int_0^1 |det((1-t)A+tB)| dt.

# 2. Nuclear norm tight-frame reduction

For any q-by-q M, write tau(M)=sum singular values, the nuclear norm. There is orthogonal O (via SVD, also for singular M) with trace(O^T M)=tau(M). For any finite vector tight frame sum uu^T=c I with |u|=r for every u, we have
  c tau(M)=sum <Ou,Mu> <= r sum |Mu|.
Apply the unit edge frame to A,B. The real base edge lengths are at least their projected lengths. Define surrogate perimeters
  P_A=(q+1) tau(A)/2, P_B=(q+1) tau(B)/2, p=P_A+P_B.
True base edge sum >=p. Both P_A,P_B>0 because each q-dimensional base map has rank q, and projection to a hyperplane in R^(q+1) reduces rank at most one; q>=2. Therefore p>0 and z=|P_A-P_B|/p belongs to [0,1), strictly excluding 1.

For lateral edges d_i=b_i-a_i=d_bar+(W-U)v_i, sum_i d_i=(q+1)d_bar. Minkowski in R^2 applied to (signed component along d_bar, norm of perpendicular component) gives
  sum |d_i| >= sqrt((q+1)^2 h^2 + [sum |(B-A)v_i|]^2).
Use vertex tight frame and reverse triangle inequality for nuclear norm:
  sum |(B-A)v_i| >= tau(B-A)/(2R)
    >= |tau(B)-tau(A)|/(2R)
    = |P_B-P_A|/((q+1)R) = eps p z,
where eps^2=2/[q(q+1)]. Thus
  L >= p+sqrt((q+1)^2 h^2+eps^2 z^2 p^2).

Absolute determinant is product singular values, so |det M| <= (tau(M)/q)^q. Nuclear norm triangle inequality gives tau((1-t)A+tB)<= (1-t)tau(A)+t tau(B). Integration over t, using sum P_A+P_B=p and their normalized difference z, yields
  vol(P) <= C_q h [p/(q(q+1))]^q f_q(z^2),
where
  f_q(x) = int_0^1 [1+(2t-1)sqrt(x)]^q dt
     = sum_{i=0}^{floor(q/2)} binom(q,2i)x^i/(2i+1).
The symmetry under t -> 1-t means which base is larger is irrelevant.

# 3. Exact scalar optimization

Normalize L=1 by homogeneity. Let x=z^2 in [0,1), r=(1-p)/p; p in (0,1) from h>0. Combining prior inequalities reduces to
  vol(P)<= C_q/[ (q+1) (q(q+1))^q ] * f_q(x) sqrt(r^2-eps^2 x)/(1+r)^(q+1),
with r>eps sqrt(x) and eps^2=2/[q(q+1)].
For each fixed x>=0, the r-dependent expression vanishes at the lower endpoint and tends to zero at infinity. Log derivative is r/(r^2-eps^2 x) - (q+1)/(1+r), whose unique zero solves q r^2-r-(q+1)eps^2 x=0. Its positive solution lies in the interior, and is
  y=q r=(1+sqrt(1+8x))/2 in [1,2],  x=y(y-1)/2.
It is the unique maximum. The log derivative of the optimized expression with respect to x (interior derivative, endpoint one-sided) is
  f'_q(x)/f_q(x) - eps^2/[2(r^2-eps^2 x)]
  = f'_q(x)/f_q(x) - q/[y(q+y)].
This follows either chain rule with stationary r or direct differentiation, using r^2-eps^2 x=r(1+r)/(q+1).

For q=2, f_2=1+x/3. The derivative is negative for 1<=y<2 since y(2+y)<2(3+x) iff y<2. Thus maximum x=0, y=1, p=2/3, r=1/2. Here h=1/9 and tau(A)=tau(B)=2/9, giving vol <= sqrt(3)/2916 =1/(972sqrt(3)).

For q≥3, the coefficients b_j=binom(q,2j)/(2j+1) of f_q are nonnegative and b_1=q(q−1)/6≥1=b_0. The constant coefficient of (1+x)f'_q−f_q is b_1−b_0≥0, and each positive-degree coefficient with index j is (j+1)b_(j+1)+(j−1)b_j≥0. Hence f'_q/f_q≥1/(1+x). Moreover
 y(1+y/q)−(1+x)=(y−1)(1−y/2)+y²/q>0
for 1≤y≤2. Thus the optimized log derivative is strictly positive for every q≥3, throughout x∈[0,1]. This direct coefficient argument also checks q=3,4 without separate root estimates.

Consequently for q>=3 the strict maximum over closed relaxed x in [0,1] is x=1, y=2, p=q/(q+2), r=2/q. Since both genuine projected bases have positive nuclear norm, x<1 and every genuine prism is strictly below that maximum.

At x=1, the bound is achieved in the limiting geometry consisting of a unit-edge regular (q+1)-simplex scaled to L=1: base a_i=s v_i, apex b_i=h e perpendicular directly above center, s=2/[(q+1)(q+2)], h=s sqrt((q+2)/(2(q+1))). Then base cost p=q(q+1)s/2=q/(q+2), each lateral length s, all projections and tight-frame inequalities attain equality, A=sI, B=0, determinant bound exact. Thus relaxation value is that simplex's volume. Approximate it by regular simplex frusta with top vertices b_i=delta s v_i+h e for delta>0 approaching zero. These are true combinatorial Delta_q x I convex polytopes (parallel noncoincident bases homothetic, all expected facets), edge sum tends to 1, and volume tends to limiting simplex. Rescale to exact L. This proves exact supremum and nonattainment.

# 4. q=2 equality

At x=0, p=2/3, maximizing all inequalities forces h=1/9 and each projected/real base edge length sum equality with surrogate; all base edges therefore perpendicular to d_bar. The lateral lower bound becomes sqrt(9h^2 + (sum |(B-A)v_i|)^2), so equality with 3h forces (B-A)v_i=0 all i, thus A=B. Equality in |det A|<= (tau(A)/2)^2 forces equal singular values (positive by volume). Hence A= (1/9)O with O orthogonal, projected and true bases are congruent equilateral triangles, all lateral edges are d_bar, perpendicular to both bases. This is exactly right equilateral prism of side and height 1/9, attaining the bound. All statements scale with L.



# Arbitrary combinatorial triangular prisms: a signed-volume identity (alternative 3D derivation)

Let bottom and top facet vertices a_i,b_i, i=1,2,3, correspond through the lateral edges. Write d_i=b_i−a_i, a_i(t)=a_i+t d_i, d=(d_1+d_2+d_3)/3. For the standard triangle Δ={(s,u):s,u≥0,s+u≤1} define the polynomial map from Δ×[0,1] into the polyhedron's ambient space,

$$
F(s,u,t)=a_1(t)+s(a_2(t)-a_1(t))+u(a_3(t)-a_1(t)).
$$

At top and bottom it is the affine triangular parametrization. On each lateral face it is bilinear interpolation of the four corresponding vertices, hence maps into the convex planar quadrilateral of that face. We do not assume that the interior parametrization is injective or that the interpolated triangles are parallel slices.

Triangulate the side quadrilaterals compatibly and let H be a face-preserving PL homeomorphism of the abstract prism boundary onto the polyhedron boundary. F|boundary and H are homotopic there by the facewise straight interpolation in each convex face. With ω=(1/3) contraction of the Euclidean volume form with the position vector, dω is the volume form. Stokes' theorem gives ∫F*dω=∫boundary F*ω=±V: the last equality holds by degree ±1, or directly by applying Stokes face by face to the homotopy into a planar face (rank≤2 makes the pullback of dω vanish; side contributions cancel). Thus the signed determinant calculation gives actual volume without an unproved slicing assumption.

On Δ, all barycentric weights integrate to 1/6 and area is 1/2. Its two base derivatives are a_2(t)−a_1(t), a_3(t)−a_1(t); the t derivative is the barycentric combination of d_i. Therefore

$$
V=\frac{1}{2}|\int_0^1
\det(a_2(t)-a_1(t),a_3(t)-a_1(t),d)\,dt|.
$$

Positive V forces d≠0.

# Projection and the triangular-prism inequality

Let h=||d||>0 and project orthogonally onto the plane normal to d. Let P_0,P_1 denote the projected base perimeters and P(t) the projected interpolated triangle perimeter. The triangle inequality gives P(t)≤(1−t)P_0+tP_1. The area of any triangle is at most perimeter squared divided by 12sqrt(3), including degenerate triangles. The signed-volume identity and the triangle area bound imply

$$
V\le\frac{h}{36\sqrt{3}}(P_0^2+P_0P_1+P_1^2).
$$

By the reverse triangle inequality, with π the projection, |P_0−P_1|≤Σ_i||πd_(i+1)−πd_i||≤2Σ_i||πd_i||. Each lateral edge length equals the norm in R² of (n·d_i,||πd_i||), where n=d/h. Summing using Minkowski yields

$$
\sum_i\|d_i\|\ge\sqrt{9h^2+(P_0-P_1)^2/4}.
$$

The signed first components n·d_i need not all be positive; their sum is 3h, which suffices. Original base perimeter sum is at least the projected one. Put p=(P_0+P_1)/L, d_0=|P_0−P_1|/L. Then h≤(L/3)sqrt((1−p)²−d_0²/4). The volume bound becomes

$$
V\le\frac{L^3}{144\sqrt{3}}G(p,d_0)
\le\frac{\sqrt{3}}{2916}L^3.
$$

For equality p=2/3,d_0=0, h=L/9. All projected base edge lengths must equal their original lengths, making both triangle planes normal to d. Lateral lengths sum to 3h=||Σd_i||; equality of the Euclidean triangle inequality gives all d_i nonnegative multiples of n. With the base planes parallel, their signed heights equal, so d_i=d. Thus one has a right prism. Equality in the triangle area bound forces equilateral bases of side L/9. Conversely this prism attains the claimed volume.

# Parallel-base prismoids for arbitrary k

For the class in Theorem 2, project the two parallel bases into their common plane, of perimeters P_A,P_B, at altitude h apart. The corresponding oriented base edges are positively parallel: the side quadrilateral is planar and convex, and the supporting lines in the two parallel planes have corresponding outward normal. Consequently horizontal slices are Minkowski interpolations with k parallel edge directions and perimeter (1−t)P_A+tP_B.

The classical convex regular k-gon isoperimetric inequality is A≤P²/[4k tan(π/k)]. Integrating the horizontal slice areas gives

$$
V\le\frac{h}{16k\tan(\pi/k)}
[(P_A+P_B)^2+(P_A-P_B)^2/3].
$$

Let w_i be the horizontal lateral displacements. Exactly as above, |P_A−P_B|≤2Σ||w_i||, so lateral sum S≥sqrt(k²h²+(P_A−P_B)²/4). Normalize p=(P_A+P_B)/L and d_0=|P_A−P_B|/L. The scalar inequality gives V≤L³ G(p,d_0)/[16k²tan(π/k)]≤L³/[108k²tan(π/k)]. Equality forces p=2/3,d_0=0, h=L/(3k) and every w_i=0; base equality makes the base regular. Thus all edges equal, and the stated right prism is unique up to similarity/isometry.

For integer k≥3, f(k)=k²tan(π/k) increases: for real k≥4 use derivative sign 2tan t−t sec²t with t=π/k≤π/4, where sin(2t)≥4t/π>t; f(3)=9sqrt(3)<16=f(4). The largest prismoid ratio is therefore at k=3.

# All convex pyramids

Let base area A and perimeter P have k vertices, apex height h, horizontal distances r_i from its projection to the base vertices. No restriction on where the apex projects. From consecutive edge triangles Σr_i≥P/2, hence lateral sum S≥sqrt(k²h²+P²/4). Defining p=P/L gives h≤(L/k)sqrt(1−2p+3p²/4) for p≤2/3. Polygon area and the scalar bound above give V≤L³ M/[12f(k)], with M=max p²sqrt(1−2p+3p²/4)<1/9. For k≥5, f(k)≥25tan(π/5)>25/sqrt(2) since tan²(π/5)=5−2sqrt(5)>1/2. Therefore V/L³<sqrt(2)/2700<sqrt(2)/2592.

For k=4, if d1,d2 are base diagonal lengths, A≤d1d2/2≤(d1+d2)²/8 and Σr_i≥d1+d2. Thus S≥sqrt(16h²+8A) and P≥4sqrt(A). Put p=4sqrt(A)/L. Then

$$
\frac{V}{L^3}\le\frac{p^2\sqrt{1-2p+p^2/2}}{192},\quad 0\le p\le2-\sqrt{2}.
$$

The numerator squared has derivative p³(4−10p+3p²). Its unique maximum is p0=(5−sqrt(13))/3 in (464/1000,465/1000). Exact rational bracketing gives square-numerator upper 209978199207/25000000000000<8/729, the square corresponding to the tetrahedral ratio after multiplying by 192. Thus k=4 is strictly below the tetrahedron. The exact optimal value in this class is L³ p0²sqrt(1−2p0+p0²/2)/192, with regular square base of edge p0L/4 and centered apex at height (L/4)sqrt(1−2p0+p0²/2). Equality follows from the perimeter/area and diagonal inequalities, and their equality places the projected apex at the square's diagonal intersection.

For k=3 use Melzak's classical tetrahedral inequality. Here is its short affine proof, also valid for simplices in any dimension n. Every nondegenerate simplex is an affine image of a regular simplex of side length s. By polar decomposition the linear part can be replaced by a positive definite symmetric T without affecting lengths or volume. Unit edge vectors u_e of the regular simplex form an isotropic frame, Σ_e u_e u_e^T=(m/n)I for m=n(n+1)/2 (by symmetry or direct coordinates). Then

$$
\sum_e s\|Tu_e\|\ge s\sum_e u_e^TTu_e
=s(m/n)\operatorname{tr}T\ge sm\det(T)^{1/n}.
$$

Volume scales by det T. Equality requires T scalar, hence regular simplex. In dimension three the result is sqrt(2)L³/2592. Together the pyramid classes prove Theorem 3.

# Planar-belt bipyramids

Let planar belt have area A/perimeter P and k vertices; the apices on opposite sides have positive heights h1,h2. With true belt and lateral edges as stipulated, let H=h1+h2, and S the total lateral length. The sums of the projected apical distances to all vertices are each at least P/2. Applying Minkowski to all 2k lateral edges gives S≥sqrt(k²H²+P²), so p=P/L≤1/2 and H≤(L/k)sqrt(1−2p). The convex bipyramid is the union of its two pyramids, V=AH/3. Thus V≤L³ p²sqrt(1−2p)/[12f(k)], maximized in p at 2/5 with numerator 4/(25sqrt(5)); f(k)≥9sqrt(3). This gives V≤L³/(675sqrt(15))<sqrt(2)L³/2592 by exact squaring. We do not assert equality or sharpness of this last bound.

# Verification and scope

Two independent internal reviewers reconstructed the all-dimensional nuclear-norm bound, face-preserving degree argument, scalar monotonicity, equality and degeneration; one supplied the shorter coefficient argument used here. A separate independent integral verifier checked 800 exact affine-transformed conical and parallel-lateral frusta in dimensions 4–7. In dimension three, independent reviews also reconstructed the scalar extrema and equality conditions. The included JavaScript verifier checked 4,800 exact projective fixtures, 4,608 with nonparallel bases. The included Python Fraction checker verifies both root brackets, strict comparisons, and 62 exact coefficient checks. The volume identities and inequalities, not numerical optimization, prove the results.

No claim is made for all convex polyhedra, arbitrary nonparallel nonsimplex-base prisms, antiprisms, or higher-dimensional unrestricted global optimality. The higher-dimensional result is solely for the combinatorial simplex-prism class. No outside referee or settled priority is claimed.

# References

[1] Xiaolong Li, Maximizing volume of convex polytopes with fixed total edge length, MathOverflow 520015 (December 2026). https://mathoverflow.net/questions/520015.

[2] Kadlicskó, Lángi and Lyu, arXiv:2312.08050v3 (2025); v1 Corollary 2 on ordinary prisms, v3 open conjecture and parallelohedra. https://arxiv.org/abs/2312.08050.

[3] Z. A. Melzak, Problems connected with convexity, Canadian Mathematical Bulletin 8 (1965), 565–573; An isoperimetric inequality for tetrahedra, Canadian Mathematical Bulletin 9 (1966), 667–669.

[4] Ryan C. Scott, Rice University thesis (2011), pp. 11–12, Definition 1.15 and Theorem 1.16 describing Berger's 2002 translated-base prism and right-regular-pyramid classes. https://repository.rice.edu/server/api/core/bitstreams/6097cd88-f47a-48c4-8265-9fd8cfcb5e9a/content#page=19.

[5] RavenclawPrefect, What is the largest volume of a polyhedron whose skeleton has total length 1?, Math Stack Exchange 4044670 (2021). https://math.stackexchange.com/questions/4044670.


[6] Wen Wang and Shiguo Yang, On Bonnesen-style isoperimetric inequalities for n-simplices, Mathematical Inequalities and Applications 18 (2015), 133–144, (1.6)–(1.7′). DOI 10.7153/mia-18-09.

[7] Bushra Basit and Zsolt Lángi, Discrete isoperimetric problems in spaces of constant curvature, Mathematika 69 (2023), 33–50, Theorem 7. DOI 10.1112/mtk.12175. Their classification for at most d+2 vertices is not a classification of 2d-vertex simplex prisms.
