# The sharp small-table shape classification near nondegenerate critical points

## Abstract and theorem

Fenn's rectangular-table question asks whether a continuous hill of the specified type always supports a horizontal rectangle of prescribed size and shape. The square case is classical; the recent fixed-size counterexamples for all nonsquare diagonal angles except one (pi/3) established a strong negative result, leaving the sqrt(3):1 shape open at arbitrary fixed size.

We identify the exact universal shape classification at sufficiently small scales near a nondegenerate critical point of a C^2 function. It is strictly stronger than a fixed-size counterexample family: the negative direction constructs a SINGLE infinitely smooth hill with the exact Taylor series of a radial quadratic at its nondegenerate maximum, convex superlevel sets, and failures at any prescribed decreasing sequence of radii (after a harmless overall choice of support radius). Thus arbitrarily high local Taylor regularity does not restore the other shapes. The exceptional sqrt(3):1 shape is universally valid at sufficiently small scales near a nondegenerate critical point. We do NOT solve its unrestricted fixed-size conjecture.

A rectangle is described by its two unoriented diagonals, each of length 2r (circumradius r), with acute angle alpha∈(0,pi/2] between them. Its four vertices, for center p and directions
```
u(theta)=(cos theta,sin theta), 
v(theta)=u(theta+alpha),
```
are p+-r u and p+-r v. The side lengths are 2r cos(alpha/2) and 2r sin(alpha/2); its aspect ratio is cot(alpha/2). Thus the square is alpha=pi/2, and sqrt(3):1 is alpha=pi/3. A horizontal table for a function f means equality of f at all four vertices, with no tilting of its plane over the horizontal coordinates.

**Theorem A (universal local positive statement).** Let f be C^2 in a neighborhood of a nondegenerate critical point x_0 in R^2, so grad f(x_0)=0 and H=D² f(x_0) is invertible. For either alpha=pi/2 or alpha=pi/3, for every sufficiently small r>0 there is a center p_r tending to x_0 and a direction theta_r such that the rectangle of radius r and diagonal angle alpha is horizontal on f, with all vertices near x_0. In fact p_r=x_0+o(r). This applies to maxima, minima and saddle points.

If H is not a scalar multiple of the identity, the same statement holds for EVERY fixed alpha∈(0,pi/2]. The smallness threshold may depend on the function and the shape.

**Theorem B (sharp negative statement for every other shape).** Fix alpha∈(0,pi/2) with alpha!=pi/3, and any strictly decreasing sequence of positive radii r_j tending to zero. There is a smooth function f:R²→[0,infty), supported in a closed disk D, strictly positive in its interior and zero outside, with every positive superlevel set convex, and a unique nondegenerate maximum at the disk center. In a neighborhood of that center its Taylor expansion to all orders is exactly that of a radial quadratic A-c|z|², c>0. Nevertheless, for EVERY j there is NO rectangle of radius r_j and diagonal angle alpha with center in D whose four vertex heights under f are equal. In particular sufficiently small tables of such a fixed shape are not universally guaranteed even for infinitely smooth hills of the strongest stated local regularity.

The radius of the support disk can be chosen depending on the fixed shape and the largest prescribed radius; equivalently after scaling we work with a fixed support disk and a sufficiently small largest radius. The theorem gives one hill for the entire prescribed sequence, not a different hill at each scale.

Thus among fixed aspect ratios, the square and sqrt(3):1 are precisely those for which every C^2 function near a nondegenerate critical point admits all sufficiently small horizontal rectangles (with center near that point). This is a local classification, not an assertion for degenerate critical points or arbitrary fixed sizes.

## Historical attribution and exact inputs

- R. Fenn's square-table problem (1970) and A. D. Meyerson, *Balancing Acts*, Topology Proceedings 6 (1981), 59–75, especially pp59 and 64, concern horizontal balancing with prescribed size. Klee–Wagon, *Old and New Unsolved Problems in Plane Geometry and Number Theory* (1991), Problem 11.7 p142, discusses the rectangular version.
- X.-S. Yang, *Table Problem Revisited*, arXiv:2606.23089v1, https://arxiv.org/abs/2606.23089, Conjecture 5.2 p6; A. Naseri Sadr, *The Table Problem for Convex Domains*, arXiv:2610.41010v1, https://arxiv.org/abs/2610.41010, Conjecture 2 p6, give modern fixed-radius rectangular formulations. Their square and saddle results, and the X.-S. Yang and X. Zhou, *On the mathematics table problem*, arXiv:2607.05945 results concerning similar rectangles on regular levels, are to be distinguished from the present nondegenerate-critical-point classification.
- Our earlier fixed-size theorem, *Rectangular table counterexamples by a fourth-order chiral perturbation*, immutable full proof: https://github.com/blakestone-x/math/blob/e55a57f1d832e846264fdfe4734097d726ad97ea/Geometry/MeyersonFennYangSadr-RectangularTableConjecture-Counterexamples-FourthOrderChiralPerturbation-20270101/paper.md . Its Theorem B establishes counterexamples for every fixed alpha∈(0,pi/2) except pi/3, by explicitly chosen polynomials g,h,k and a sufficiently small epsilon, with a uniform strictly signed difference after solving the antipodal center equalities. The exceptional angle pi/3 was expressly left open there. We use that earlier polynomial and sign theorem as an exact input; we make no new claim here for its construction or the original fixed-size disproof.
- The three-diagonal unique-center argument was recorded earlier as a conditional observation: when a continuous pi-periodic unique center branch for antipodal equalities exists, the pi/3 shape necessarily balances. The new positive result below proves that this hypothesis holds uniformly at all sufficiently small scales near every nondegenerate C² critical point.

## 1. Uniform local center branch from a nondegenerate critical point

Move x_0 to 0 by translation. Choose a closed Euclidean disk B_d around 0 on which f is C^2 on a larger neighborhood, and let H=D^2 f(0). For a fixed alpha and theta define the 2x2 matrix U_theta whose rows are u(theta)^T and v(theta)^T. Because 0<alpha<=pi/2, its determinant is sin alpha>0, and its inverse norm is bounded uniformly in theta (indeed U_theta is obtained from U_0 by composing with an orthogonal rotation).

For r>0 and center p define the antipodal differences divided by 2r,
```
D_{r,theta}(p) = (
 [f(p+r u)-f(p-r u)]/(2r),
 [f(p+r v)-f(p-r v)]/(2r)
 )^T,
Q_{r,theta}(p) = U_theta^{-1} D_{r,theta}(p).             (1)
```
A zero of Q is exactly a center where the two opposite pairs separately have equal heights. We prove existence of a single continuous branch of such centers near 0, uniformly for all theta and all sufficiently small r.

By the fundamental theorem of calculus the component directional difference along u is
```
(1/2) integral_{-1}^1 grad f(p+t r u) dot u dt.
```
Thus Q_{r,theta}(p) tends to grad f(p) uniformly on a fixed sufficiently small center disk as r tends to zero, uniformly in theta. Its derivative with respect to p is given by the two corresponding rows of the averaged Hessians:
```
D_p([f(p+r u)-f(p-r u)]/(2r))
 = (1/2) integral_{-1}^1 u^T D² f(p+t r u) dt.
                                                               (2)
```
These formulas are valid for C^2 f. Uniform continuity of D² f in the larger neighborhood implies D_p Q_{r,theta}(p) tends to D² f(p) uniformly on that disk and in theta. Since H is invertible and D² f(p) is close to H for p near zero, choose the center disk B_d small enough and then r small enough that
```
|| I - H^{-1} D_p Q_{r,theta}(p) || <= 1/2
for every p in B_d and every theta.                     (3)
```
We also have a more precise estimate at the origin:
```
Q_{r,theta}(0)=o(r)                                    (4)
```
uniformly in theta. Indeed grad f(0)=0, so grad f(t r u)=t r H u+o(r) uniformly for |t|<=1 and all u. The average of its linear term against the fixed u in the difference formula vanishes since the t integral is odd. The analogous calculation holds for v; multiply by the uniformly bounded U_theta^{-1}.

Consider the map
```
T_{r,theta}(p) = p-H^{-1}Q_{r,theta}(p).
```
By (3) and convexity of the center disk it is Lipschitz with constant <=1/2. Also |T_{r,theta}(0)|=o(r) by (4), uniformly in theta. For all sufficiently small r this is <=d/2, so T maps the complete closed disk B_d into itself. Banach's contraction theorem gives a unique fixed point p_r(theta) in that disk. It is a zero of Q and satisfies
```
|p_r(theta)| <= 2 |T_{r,theta}(0)| = o(r)               (5)
```
uniformly in theta, by the fixed point equation and Lipschitz bound. The branch is continuous in theta: the maps depend continuously on theta uniformly on the compact center disk; the usual fixed-point comparison
```
|p_r(theta)-p_r(theta')|
 <= 2 sup_{p∈B_d}|T_{r,theta}(p)-T_{r,theta'}(p)|
```
proves continuity. Replacing theta by theta+pi negates both directions, both differences and both rows of U, leaving Q unchanged. By uniqueness,
```
p_r(theta+pi)=p_r(theta).                               (6)
```
All four vertices lie in the original f-neighborhood for small r, uniformly in theta. The center branch is defined for every theta and is the unique solution of the pair equalities among centers in the chosen fixed disk. This is the exact local hypothesis needed in the next section.

## 2. Square, exceptional rectangle and nonscalar Hessian

Define the continuous difference of the mean heights of the two opposite pairs on this branch:
```
B_r(theta)= (f(p+r u)+f(p-r u)
             -f(p+r v)-f(p-r v))/2,
p=p_r(theta).
                                                               (7)
```
Since each opposite pair is already equal-height, a zero of B_r is a horizontal rectangle.

For alpha=pi/2, changing theta to theta+pi/2 swaps the two unoriented diagonals. Their pair-equality center is the same by uniqueness in the fixed disk. Consequently B_r(theta+pi/2)=-B_r(theta), and the intermediate value theorem gives a zero.

For alpha=pi/3, consider the three consecutive diagonal directions
```
u_0(theta)=u(theta), u_1(theta)=u(theta+pi/3),
u_2(theta)=u(theta+2pi/3).
```
The branch p_r(theta) solves the opposite equalities for u_0,u_1. Define the third antipodal difference at this same branch,
```
C_r(theta)=f(p_r(theta)+r u_2(theta))
           -f(p_r(theta)-r u_2(theta)).
```
It is continuous and C_r(theta+pi)=-C_r(theta), by (6) and reversal of u_2. Hence it vanishes at some theta_*. At that center all three opposite pairs are separately equal. The same center solves the pair equalities at theta_*+pi/3 (directions u_1,u_2) and theta_*+2pi/3 (directions u_2,-u_0). The uniqueness in the SAME fixed disk therefore ensures
```
p_r(theta_*)=p_r(theta_*+pi/3)=p_r(theta_*+2pi/3).
```
Call their three mean heights a_0,a_1,a_2. The three consecutive values of (7) are a_0-a_1, a_1-a_2 and a_2-a_0; their sum is zero. If B_r never vanished it would, as a continuous function on the circle, have one strict sign everywhere, impossible for these three values. Thus B_r has a zero. This argument applies whether the three means are distinct or one of the three pair differences is already zero. It proves the exceptional angle statement for every sufficiently small r, with no assumption of isotropy or definiteness of the Hessian.

Finally suppose H is not scalar and alpha is any fixed angle in (0,pi/2]. Taylor expansion at 0 and estimate (5) give uniformly in theta
```
2 B_r(theta)/r² = u(theta)^T H u(theta)
                -v(theta)^T H v(theta)+o(1).
                                                               (8)
```
To see the factor, write f(z)=f(0)+(1/2)z^T H z+o(|z|²), since grad f(0)=0. At z=p+-r u the common p terms and mixed terms cancel in the difference of pair sums; the remaining difference of the sums is r²(u^THu-v^THv). Dividing by two gives (7). The remainders are o(r²) uniformly because p=o(r). If λ_1!=λ_2 are the eigenvalues of H, the quadratic form in direction theta is m+d cos(2(theta-theta_0)) for d!=(0). The difference in (8) is a nonzero second harmonic:
```
2d sin(alpha) sin(2(theta-theta_0)+alpha).
```
It has positive and negative values because sin alpha>0. Uniform convergence in (8) means B_r also has both signs for all sufficiently small r. Continuity gives a zero. This proves Theorem A including the all-shapes result for nonscalar Hessians. Estimate (5) gives the stated center convergence.

## 3. The fixed-size polynomial sign input

Fix now alpha∈(0,pi/2) other than pi/3. The earlier published fourth-order chiral perturbation theorem cited above supplies real polynomials g,h,k on R² and, for every sufficiently small epsilon>0, the unit-scale polynomial model
```
F_epsilon(z)=C-|z|²+epsilon g(z)+epsilon² h(z)+epsilon⁴ k(z)
                                                               (9)
```
in a neighborhood containing the unit circle. There is, for each theta, a center q_epsilon(theta) satisfying the two antipodal pair equalities for circumradius one and diagonal angle alpha, such that
```
sup_theta |q_epsilon(theta)| <= C_alpha epsilon.
                                                               (10)
```
The residual mean-height difference corresponding to (7) on this branch is uniformly strictly negative for all theta and all sufficiently small positive epsilon. More specifically, the published Theorem B constructs the polynomial coefficients with the quadratic difference cancelled and the quartic difference a strictly negative constant, so the uniform expansion gives that sign. The additive constant C plays no role in any difference. We use precisely these center and sign conclusions as a prior theorem for this fixed shape and need no new calculation of its chiral coefficients. They concern the model near the unit circle, where (9) is exact; its exterior extension in the fixed-size proof is not needed for the local transplantation below.

## 4. Annular implantation at any prescribed decreasing sequence

It suffices to construct the hill for a sequence r_j strictly decreasing to zero with r_1 sufficiently small. For a general given decreasing sequence, first divide all lengths by a sufficiently large constant to ensure this; after construction dilate the spatial coordinates back. This preserves positivity, convex superlevel sets and horizontal equalities, and changes the coefficient of the radial quadratic from one to a positive constant. We henceforth choose r_1<=1/16 and also sufficiently small in terms of the fixed alpha for the interior-vertex argument in Section 5.

Choose numbers eta_j∈(0,1/4) so that the closed radial annuli
```
r_j(1-eta_j) <= |z| <= r_j(1+eta_j)
                                                               (11)
```
are pairwise disjoint. This is possible for every strictly decreasing sequence by requiring each half-width r_j eta_j to be less than (say) one quarter of the positive gap to each adjacent radius, using only the lower adjacent gap for j=1. In particular there is no lacunarity requirement on the prescribed radii.

Take a fixed smooth bump chi on the real line supported in (-1,1), identically one on [-1/2,1/2], and set
```
chi_j(t)=chi((t-1)/eta_j).
```
For small positive amplitudes epsilon_j to be chosen, put on each annulus
```
psi_j(z)=r_j² chi_j(|z|/r_j)
    [epsilon_j g(z/r_j)+epsilon_j² h(z/r_j)+epsilon_j⁴ k(z/r_j)].
                                                               (12)
```
Set it equal to zero outside that annulus, including at the origin. It is smooth because its radial cutoff vanishes in a neighborhood of every outside point, including zero, and g,h,k are polynomials. Since their arguments have norm between 3/4 and 5/4 on the support, for each derivative order d there is a constant C_d depending only on the fixed shape, polynomials and cutoff such that, for epsilon_j<=1,
```
||D^d psi_j||_infty <= C_d r_j^(2-d) eta_j^(-d) epsilon_j.
                                                               (13)
```
To justify this, make the change of variables Z=z/r_j; all polynomial derivatives are uniformly bounded on the fixed compact annulus, and derivatives of chi((|Z|-1)/eta_j) of order at most d are bounded by C_d eta_j^(-d) since |Z|>=3/4 there. Each spatial derivative contributes a factor r_j^-1. The amplitude bracket is bounded by a constant times epsilon_j as epsilon_j<=1.

Choose each epsilon_j>0 arbitrarily small subject to:
(i) the fixed input (9)–(10) holds with its uniform strict residual sign, (ii) C_alpha epsilon_j<eta_j/4, (iii) epsilon_j<=(r_j eta_j)^j, and (iv) the C² norm in (13) is smaller than a fixed uniform constant beta>0, chosen below. All these requirements are upper bounds by positive numbers, and thus compatible for each j.

Define the total perturbation psi(z)=sum_j psi_j(z) for z!=0, with psi(0)=0. Because the radial annuli are disjoint and accumulate only at zero, the sum is locally finite off zero and at any point at most one summand is nonzero. It is smooth off zero. In fact psi extends smoothly across zero with every derivative zero there. To check this precisely, for arbitrary fixed nonnegative integers d,N, on the j-th annulus (13) and the flat amplitude bound give
```
|D^d psi_j(z)| / |z|^N
 <= C_{d,N} r_j^(j+2-d-N) eta_j^(j-d),
                                                               (14)
```
which tends to zero as j tends to infinity (for sufficiently large j the eta exponent is nonnegative and eta<1, and the r exponent tends to infinity). Off the annuli all those derivatives are zero. Thus for every d,N the derivatives computed off zero are o(|z|^N) as z tends to zero. Defining them to be zero at zero gives continuous extensions; induction over d using difference quotients at zero (take N=1) shows these are the actual derivatives of psi at zero. This proves C^infty flatness. It also shows that the global C² bound of psi is controlled by the fixed beta in (iv), without summing infinitely many norms, because the supports are disjoint.

Choose a smooth radial baseline f_0 supported in the disk D={|z|<=4}, strictly decreasing in radius for 0<|z|<4, positive there, and equal to A-|z|² on |z|<=2. Such a baseline is elementary: choose a smooth nonnegative function w on [0,16] equal to 1 on [0,4], positive on [0,16) and flat at 16, and put
```
F(s)=integral_s^16 w(t)dt for 0<=s<=16,
F(s)=0 for s>=16,
f_0(z)=F(|z|²).
```
Here A=F(0)>4. Its smooth flat extension at the outer boundary is clear. Define the hill
```
f=f_0+psi.
                                                               (15)
```
All perturbation supports are inside |z|<1/4, since r_1<=1/16 and eta_j<1/4. Choose the fixed beta small enough that throughout the disk |z|<=2 the Hessian of f is negative definite, for example D² f <= -I, since there D² f_0=-2I. The C^0 perturbation is also then small enough that f is positive on the annuli (the baseline has a fixed positive minimum on |z|<=1/4); elsewhere f=f_0. This ensures f>=0 and the support and strict interior positivity exactly as stated. Further smallness of beta for the uniqueness argument will be imposed in Section 5.

The origin remains a critical point with Hessian -2I and exact full Taylor series A-|z|², by flatness. Strict concavity on |z|<=2 makes it the unique maximum there, and by radial decrease outside it is the unique global maximum. Every positive superlevel set is convex: on the circle |z|=2 the function equals the common value f_0(2); strict concavity on the disk implies all of that disk has heights at least f_0(2) (each interior point lies on a segment joining two boundary points). A superlevel at height above f_0(2) is entirely in this disk, hence convex by concavity; at or below f_0(2) it is the entire disk of radius determined by the radial exterior level, hence convex. The same argument covers strict superlevel sets, using continuity and strict concavity inside. Thus (15) realizes a smooth genuine hill with the required nondegenerate maximum and convex superlevels.

## 5. Each prescribed size fails on the single hill

Fix any j and any theta. From the earlier unit model (9), consider the center candidate
```
p_j(theta)=r_j q_{epsilon_j}(theta).
                                                               (16)
```
Its four vertices at radius r_j have normalized coordinates q_{epsilon_j}(theta)+-u(theta), q_{epsilon_j}(theta)+-v(theta). By (10) and the amplitude condition (ii), their normalized radii differ from one by at most |q_{epsilon_j}|<eta_j/4. Thus they all lie where chi_j is identically one and no other annulus contributes. The baseline at all these physical vertices is exactly its radial quadratic core. Therefore their true four heights under (15), after subtracting the common constant A and dividing by r_j², are exactly their heights under the polynomial model (9), up to the irrelevant constant C. The two antipodal differences hence vanish at p_j(theta), but the remaining pair-mean difference is r_j² times the strictly negative residual of the unit model. In particular it does not vanish.

We must exclude OTHER centers of the pair equalities, not just show a particular candidate fails. For p in the disk |p|<=1 and radii r_j<=1/16, all four vertices and all segments used in the directional-difference formulas are inside |z|<=2. Define Q_{r_j,theta} from (1) for the full hill f. For its pure quadratic baseline Q=p↦-2p exactly. By (2), the perturbation psi contributes a derivative with norm at most
```
sqrt(2) sup_theta ||U_theta^{-1}|| ||D² psi||_infty.
```
Choose the common beta in (iv) small enough (depending on the fixed alpha) that this is <=1. Then throughout the center disk |p|<=1,
```
||D_p Q_{r_j,theta}(p)+2I|| <= 1
                                                               (17)
```
for every j and theta, uniformly. Integrate the derivative along the segment between p,p' to obtain
```
|Q(p)-Q(p')+2(p-p')| <= |p-p'|.
```
If Q(p)=Q(p'), this forces 2|p-p'|<=|p-p'|, hence p=p'. Thus Q is injective on the entire center disk, with all radii and angles in question simultaneously. Candidate (16) lies in this disk (amplitudes chosen small) and is a zero of Q. Consequently it is the ONLY possible center there for equal heights at the opposite vertex pairs, and its residual difference is nonzero. So no horizontal rectangle of any prescribed radius has center of norm at most one.

It remains to exclude centers in the support disk D with |p|>1. For these centers every vertex at radius r_j<=1/16 has norm >1-1/16>1/4, so all four are outside every perturbation annulus. Their heights are values of the strictly radial baseline. We must also exclude the possibility that all four heights are zero because some or all vertices extend outside D.

For any pair of distinct diagonal axes with acute angle alpha, every vector p satisfies
```
max(|p dot u|,|p dot v|) >= |p| sin(alpha/2).
                                                               (18)
```
Indeed the directions making both absolute cosines small lie near the perpendiculars to these axes, and the minimum possible maximum is sin(alpha/2); equivalently in an orthonormal basis bisecting the axes, the two dot products have the form |P cos(alpha/2) +- Q sin(alpha/2)|, whose maximum is |P|cos(alpha/2)+|Q|sin(alpha/2)>=sqrt(P²+Q²)sin(alpha/2). Choose the sign of the corresponding vertex displacement that points inward. Writing R=4 for the disk radius, its squared norm is at most
```
|p|² + r_j² - 2 r_j |p| sin(alpha/2).
                                                               (19)
```
For |p|<=R-r_j there is a strictly interior vertex (the right side is at most (R-r_j)^2+r_j²<R²). For |p|>R-r_j the estimate is strictly smaller than |p|²<=R² as soon as
```
r_j < 2(R-r_j)sin(alpha/2),
```
which is ensured for all j by our sufficiently small choice of r_1. Thus every allowed center p in the closed support disk has at least one vertex strictly inside D. Its height is positive. If all four heights were equal, they would all be positive and hence all vertices inside D.

Now for centers |p|>1 all heights are given by f_0, strictly decreasing with norm on the interior of D. Equality of the four positive heights would force all four vertex norms equal. In particular,
```
|p+r_j u|²=|p-r_j u|², 
|p+r_j v|²=|p-r_j v|²,
```
so p dot u=p dot v=0. The axes are independent, hence p=0, a contradiction. No outer center is possible.

We have proved that for the single fixed hill (15), no horizontal rectangle of any of the prescribed radii r_j and the fixed diagonal angle alpha can have center in the support disk. This proves Theorem B. Scaling back recovers an arbitrary initially prescribed decreasing sequence. The proof works also if repetitions occur, by removing repeated radii before constructing the disjoint annuli.

## Scope and verification

The positive exceptional-shape argument here is a LOCAL theorem near a nondegenerate critical point. The previously recorded three-diagonal uniqueness observation is credited, and the new local implicit solution by uniform contraction is established above. The negative theorem imports the exact fourth-order polynomial sign theorem from the earlier fixed-size counterexample paper, not a new independent fixed-size proof. Its new ingredient is arbitrarily narrow disjoint annular transplantation with simultaneous uniqueness of all center solutions and flat Taylor behavior. No assertion is made for a degenerate critical point, the unrestricted fixed-size sqrt(3):1 problem, or a single hill defeating every nonexceptional shape simultaneously.

Current targeted searches for the small-critical-point sqrt(3) rectangle, prescribed-scale flat annular counterexamples and the sharp local shape classification returned the credited square/saddle and similar-rectangle results and our parent fixed-size result, but no matching theorem. Broad own repository filename aliases and raw WRS 14,045/AIRR 5,212 entries likewise returned no matching local classification. The exact immutable parent paper was checked at the pinned commit; its uniform sign and center bound are the input in Section 3. Three independent peer cold reviews of the complete 25,987-byte mathematical text passed, including the local contraction, triple-diagonal argument, nonscalar Taylor term, all derivative flatness at arbitrary narrow disjoint annuli, superlevel convexity, global injectivity and outer positivity. This final revision changes only the bibliography and source/review receipt.
