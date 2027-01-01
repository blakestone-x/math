# Sharp Hausdorff stability of spindle extremality in every intrinsic-volume order and three curvatures

Blake Stone — January 1, 2027

## Abstract

For ball bodies of fixed generating radius and circumradius in a compact interior range, we prove optimal Hausdorff stability of the reverse circumradius inequalities. The sharp power is \(2/d\) for every intrinsic-volume index, including volume, in dimension \(d\ge2\). The result holds in Euclidean space, hyperbolic space and subhemisphere spherical space with the appropriate Crofton functionals. Unlike the fixed-inradius lens stability theorem, the top index does not have a worse power. The spindle's smooth side has positive mixed density even at the top index, and the fixed circumradius controls possible tip displacements. We prove a lower deficit from any smooth-side protrusion using the dual seam cut and a transfer from a support loss on the lens to a support gain on the spindle. Moving one additional point outward at the spindle equator, and taking its ball convex hull with the spindle, gives matching sharp examples for all indices, with a support-direction patch estimate in every curvature.

## 1. Statement and scope

Let \(d\ge2\), \(r>0\), with \(r<\pi/2\) in the unit spherical case. Work in \(M^d=\mathbb R^d,\mathbb H^d,\mathbb S^d\). Let the circumradius \(a\) of an \(r\)-ball body \(K\) range over a fixed compact interval \(I\subset(0,r)\). Write \(S_a\) for the \(r\)-spindle, the \(r\)-ball convex hull of two points at distance \(2a\). Let \(J_k=V_k\) be ordinary Euclidean intrinsic volume, or in the curved spaces the invariant Crofton measure of incident codimension-\(k\) totally geodesic planes, any fixed positive standard normalization. Define
\[
 D_k(K)=J_k(K)-J_k(S_a),\qquad
 \mathcal D(K)=\inf_{S\cong S_a}d_H^M(K,S).
\tag{1}
\]
The complete reverse circumradius inequality gives \(D_k(K)\ge0\).

**Theorem.** There are \(C,\epsilon_0>0\) depending only on \(I,r,d\) and the normalization such that, simultaneously for every \(1\le k\le d\), whenever \(D_k(K)\le\epsilon_0\),
\[
                          \boxed{\mathcal D(K)\le C D_k(K)^{2/d}.}
\tag{2}
\]
This is sharp at each fixed circumradius \(0<a<r\): there are \(r\)-ball bodies \(K_\eta\) of that same circumradius with
\[
                 \mathcal D(K_\eta)\asymp\eta,\qquad
                 D_k(K_\eta)\asymp\eta^{d/2}
                 \quad(1\le k\le d,\ \eta\downarrow0).
\tag{3}
\]
These statements are uniform away from the two radius endpoints, not up to them. Euclidean scaling can normalize \(r=1\). The curved functionals are Crofton measures, not uncorrected curvature integrals.

This is a stability enhancement of the full Euclidean reverse circumradius inequality (Bezdek–Lángi–Naszódi Conjecture 3.15, [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), §3.2 Eq.22), together with its curved analogues. The survey's Theorem 3.13 credits Bezdek for ordinary volume, and Drach–Tatarko [arXiv:2511.11901v1](https://arxiv.org/html/2511.11901v1), Theorem B, establishes the Euclidean mean-width case. Our [full Euclidean support sweep](https://github.com/blakestone-x/math/blob/86a1f8675260f86eb59696f789c71c699cead7ee/Geometry/BezdekDrachTatarko-BallBodies-FullSpindleConjecture-AllIntrinsicVolumes-MonotoneSupportSweep-20270101/paper.md), curved companions, and [unified stronger stochastic spindle order](https://github.com/blakestone-x/math/blob/8c3aed9fe04a8eae80195dfbe6aa291f5d32a1bb/Geometry/Bezdek-BallBodies-SpindleStochasticProjectionOrder-AllCurvatures-HalfSpindleReduction-20270101/paper.md) already prove the exact extremal inequalities. The present new conclusion is the optimal quantitative deficit-distance power, not a new first extremality claim. We use our [sharp fixed-inradius stability companion](https://github.com/blakestone-x/math/blob/044e0a7dac5168db0300e5f86d034c7d1b9fb36c/Geometry/BezdekDrachTatarko-ReverseInradius-SharpHausdorffStability-AllIntrinsicVolumes-ThreeCurvatures-20270101/paper.md)'s chart and seam estimates; that primal result has power \(2/(d+2)\) at the top index rather than \(2/d\). The planar stability work by Drach–Tatarko, *Stability of reverse isoperimetric inequalities in the plane: Area, Cheeger, and inradius*, [DOI 10.1112/blms.70292](https://doi.org/10.1112/blms.70292), is for reverse inradius, fixed-perimeter volume and Cheeger inequalities, not this fixed-circumradius spindle normalization. We do not claim a global endpoint exponent.

## 2. Chart conventions and imported elementary stability tools

In the centered identity, Klein or gnomonic chart, we use ordinary convex bodies and ordinary support functions \(h_D(u)\). Chart and geodesic Hausdorff distances are uniformly equivalent on compact centered balls, strictly inside the Klein unit ball or the spherical hemisphere as applicable. Write
\[
       A=
       \begin{cases}
       a,&\mathbb R^d,\\
       \tanh a,&\mathbb H^d,\\
       \tan a,&\mathbb S^d
       \end{cases}
\tag{4}
\]
for the chart circumradius. A radius-\(r\) ball with center \(y\) has chart test \(F_y(x)\le0\) with
\[
     F_y(x)=
 \begin{cases}
 |x-y|^2-r^2,&\mathbb R^d,\\
 Y_0-Y_{\rm sp}\cdot x-\cosh r\sqrt{1-|x|^2},&\mathbb H^d,\\
 \cos r\sqrt{1+|x|^2}-Y_0-Y_{\rm sp}\cdot x,&\mathbb S^d .
 \end{cases}
\tag{5}
\]
These tests are uniformly strongly convex in \(x\), with bounded derivatives in \(x,y\), on our compact chart regions. For any generating balls with centers a fixed positive distance inside the radius-\(r\) ball about the chart origin, they have uniform slack \(F_y(0)\le-c<0\).

We recall three facts proved in the full lens theorem and the primal stability companion.

(i) Write \(D^r=\{y:d(y,x)\le r\ \forall x\in D\}\). Ball bodies satisfy \(D=D^{rr}\). If \(K\subset L\) are ball bodies containing a common positive centered inball and \(L\) is contained in a centered radius uniformly below \(r\), then
\[
               d_H(K,L)\asymp d_H(K^r,L^r)
\tag{6}
\]
in the centered chart. This is a Hausdorff *comparison* in the curved case, not a Minkowski summand equality. To recall its proof, if \(C=K^r\supset L^r\) protrudes by \(\delta\), \(F_c(x)\le C\delta\) for every \(x\in L,c\in C\) by (5), and at zero it is uniformly strictly negative. Convexity puts \((1-O(\delta))L\) inside \(K\). The reverse follows with roles of the bodies and duals exchanged. The bounded radii and common inball ensure compact regions and the required slack in both applications.

(ii) For nested convex chart bodies \(D_1\subset D_2\) in a fixed compact region, the curved Crofton deficit of each index is comparable to their ordinary chart intrinsic-volume deficit:
\[
 J_k(D_2)-J_k(D_1)\asymp V_k(D_2)-V_k(D_1).
\tag{7}
\]
Indeed \(J_k\) is the integral over Haar \(k\)-planes \(E\) of \(\int_{P_E D}w_{d,k}(|z|)dz\) with smooth positive radial density \(w\), bounded above and below on the compact chart. The difference for nested projections is comparable to the unweighted difference, then Kubota gives (7). In Euclidean this is equality.

(iii) Nested lens seam estimate from the primal stability proof: let \(C\subset L\) be ball bodies, \(L\) a centered same-parameter lens of axis \(p\), and \(K=C^r\supset S=L^r\). Choose \(c\in K\setminus S\) of chart distance \(\eta>0\) from \(S\), its nearest \(c_0\in S\), and \(v=(c-c_0)/\eta\). If \(c_0\) is not a tip, its unique active equatorial generating center \(y_0=B e\) lies on the seam of \(L\), with \(B\) the seam chart radius. Then there is a patch of seam points \(y'=B e'\), \(|e'-e|\le c\sqrt\eta\), on which
\[
                        h_L(e')-h_C(e')\ge c'\eta .
\tag{8}
\]
For reference, its proof uses only elementary local geometry. \(F_{y_0}(c_0)=0\) and its outward gradient aligns with \(v\), with nonzero uniform magnitude. By symmetry of the distance test this implies \(F_c(y_0)\ge c\eta\). The transverse parts of \(c_0,v\) are parallel to \(e\), hence \(F_c(Be')-F_c(Be)=O(|e'-e|^2)\) on the seam, so \(F_c(y')\ge c\eta\) for the patch. The two generating lens ball normals \(n_\pm\) satisfy \(n_\pm\cdot(y'-x)\ge c|y'-x|^2\) for \(x\in L\), by strong convexity of (5). The outward normal of \(B(c_0,r)\) at \(y_0\) belongs to the lens normal cone, and upon rotating from \(e\) to \(e'\) gives a direction \(\widetilde n_0\) in the normal cone at \(y'\). The transverse middle normal \(e'\) admits \(e'-\lambda\widetilde n_0=\alpha_+ n_++\alpha_- n_-\) with fixed small \(\lambda>0\) and uniformly positive \(\alpha_\pm\), by the transverse angle of the two generating balls staying bounded away from zero. The outward direction \(n'_c\) of the ball test gradient at \(y'\) satisfies \(|n'_c-\widetilde n_0|\le C(|e'-e|+\eta)\), and \(n'_c\cdot(y'-x)\ge c\eta\) for \(x\in C\), since \(F_c(x)\le0\). Combining these and completing the square gives \(e'\cdot(y'-x)\ge c\eta-C'(|e'-e|+\eta)^2\ge c'\eta\), which is (8) after reducing the patch radius. Constants are uniform for a compact interior parameter range. This estimate uses the lens geometry, not an unproved curved dual support-sum identity.

We also use the following elementary curvature-bound observation. Any chart ball-body intersection with a common positive centered inball, compact chart domain and uniformly strongly convex ball tests (5) has a uniform strong support inequality 
\[
              u\cdot(x_u-x)\ge c|x_u-x|^2
                 \qquad(x\in D)
\tag{9}
\]
at each support direction \(u\) and its exposed point \(x_u\). For finitely many generating balls, the normal cone at the point is the positive cone of their active outer normals, by the inball constraint qualification; represent \(u\) as their nonnegative combination and sum the supporting quadratic inequalities from (5). The sum of the coefficients of unit normals is at least one. For an arbitrary intersection approximate it from outside by finite subintersections. All approximants may be kept in a fixed compact chart by initially taking a finite collection of constraints that already excludes the complement of a larger compact chart region; such a collection exists by compactness, first bounding the sets by one generating ball in noncompact models. They retain the common inball. Pass their uniform inequalities (9) to the limit. This also proves unique exposed points and a uniformly Lipschitz support gradient, since applying (9) at two normals gives \(|x_u-x_v|\le|u-v|/(2c)\). The chart support is \(C^{1,1}\) with positive semidefinite curvature-radius matrices uniformly bounded above almost everywhere. All mixed area measures with arguments from such bodies and the chart unit ball have uniformly bounded densities, using the standard mixed area density formula or smooth rotation averaging and weak convergence. In particular for nested bodies of this class one has the upper estimate
\[
 V_k(D_2)-V_k(D_1)\le C\int(h_{D_2}-h_{D_1})\,d\sigma
                                  \quad(1\le k\le d).
\tag{10}
\]
Indeed telescope the \(k\) mixed-volume slots, and bound each resulting integral by the uniform mixed area density times the nonnegative support difference. No pointwise monotonicity of curvature measures is asserted.

## 3. Linear contact defect for the dual stochastic projection profile

Let \(o\) be a circumcenter of the original \(K\). As in the stochastic spindle proof, there is a finite balanced set \(P\subset S^{d-1}\), \(2\le |P|\le d+1\), with contacts \(\exp_o(ap)\in K\) and \(0\in\operatorname{conv}P\). Put \(h(u)=\max_{p\in P}p\cdot u\), \(S_e(u)=|e\cdot u|\), and let \(\delta_*(P)=\inf_e\max_{p\in P}|p-\{\pm e\}|\). The balanced spherical Voronoi theorem gives \(h\ge_{\rm st}S_e\), strict for nonantipodal \(P\). Our earlier endpoint/local lens proof, Lemma 2.2, gives the following quantitative contact estimate: for small \(\delta_*(P)\), choose \(e\in P\) and \(\delta=\max_{p\in P}|p-\{\pm e\}|\le2\delta_*(P)\) so that
\[
                          \|h-S_e\|_\infty\le\delta,\qquad
                         \int(h-S_e)d\sigma\ge c_d\delta.
\tag{11}
\]
The argument splits the contact directions into two near-antipodal clusters, uses balance to bound \(\delta\) by their transverse diameters, and integrates the maximum of a diameter pair over each hemisphere: transverse averages cancel and the average absolute difference gives a linear term, whereas the axial loss is \(O(\delta^2)\). Compactness of balanced lists of length at most \(d+1\) controls the configurations a fixed distance away from every antipodal pair by strict Voronoi comparison.

In the chart the fixed-axis spindle has exact form (stochastic spindle paper)
\[
         S_a=\{x:\Psi(|x|^2)+|x_\perp|\le C_1\},
\tag{12}
\]
where \(x_\perp=P_{p^\perp}x\) and \(\Psi\) is strictly increasing, smooth, derivative bounded above and below on the compact parameter interval. The constant is chosen so that \(\Psi(A^2)=C_1\). Explicitly if \(b\) is the geodesic seam radius of the dual lens, then
\[
 (\Psi(q),C_1)=
 \begin{cases}
 (q/(2b),(r^2-b^2)/(2b)),&\mathbb R^d,\\
 (-(\cosh r/\sinh b)\sqrt{1-q},-\cosh b/\sinh b),&\mathbb H^d,\\
 ((\cos r/\sin b)\sqrt{1+q},\cos b/\sin b),&\mathbb S^d.
 \end{cases}
\tag{13}
\]
Here \(b^2=r^2-a^2\), \(\cosh b=\cosh r/\cosh a\), or \(\cos b=\cos r/\cos a\), respectively. Its conditional projection radius \(R_S(t,s)\) for \(t=|p\cdot u|\) and \(s\in[0,1]\) the relative orthogonal complement component is the maximal \(z\in[0,A]\) for which
\[
 \min_{0\le y\le\sqrt{A^2-z^2}}
 \left\{\Psi(z^2+y^2)+
          \sqrt{z^2+y^2-(zt+s\sqrt{1-t^2}y)^2}\right\}\le C_1 .
\tag{14}
\]
This exact formula and its strict increase in \(t\) were proved in the stochastic spindle theorem by the positive-half-spindle inclusion and optimal lift. The radii \(R_S\) have a uniform positive lower bound on the compact parameter range because the spindles contain a common small centered ball.

We record a uniform quantitative version on every fixed middle band \([\tau,1-\tau]\):
\[
              R_S(t_2,s)-R_S(t_1,s)\ge c_\tau(t_2-t_1)
                   \quad(\tau\le t_1<t_2\le1-\tau).
\tag{15}
\]
Indeed take \(z=R_S(t_1,s)>0\), an optimizer \(y_1\) in (14), and write \(y_1=\lambda z\sqrt{1-t_1^2}/t_1\). At \(t_2\) choose \(y_2=\lambda z\sqrt{1-t_2^2}/t_2\le y_1\). With this substitution the squared expression under the radical is
\[
          z^2(1-t^2)\left[(1-s\lambda)^2+
                                 \frac{\lambda^2(1-s^2)}{t^2}\right].
\tag{16}
\]
If \(\lambda\le1/2\), the bracket is at least \(1/4\) and nonincreasing in \(t\). Thus the squared equatorial norm decreases by at least a constant times \(t_2-t_1\), and the square root does too (it is uniformly bounded above). If \(\lambda>1/2\), \(y_1,y_2\) have uniformly positive lower bounds on the band and their decrease is at least a constant times \(t_2-t_1\), because the derivative of \(\sqrt{1-t^2}/t\) is strictly negative and bounded away from zero there. Then \(\Psi(z^2+y^2)\) decreases by at least that order, and (16) is nonincreasing. In either case the objective at \(t_2\) is \(\le C_1-c(t_2-t_1)\). The squared-radius constraint has uniformly proportional slack by the upper derivative bound for \(\Psi\). The objective as a function of \(z\) for fixed \(y,t,s\) is uniformly Lipschitz: the radical is the norm of the projection of a two-coordinate vector onto a unit-direction perpendicular subspace (or equivalently a positive semidefinite quadratic form with operator norm at most 1). Thus \(z\) may be increased by \(c'(t_2-t_1)\) while maintaining feasibility. This proves (15).

The stochastic projection proof gives the deficit bounded below by a positive dimensional factor times
\[
       \int[G(h(u))-G(S_e(u))]d\sigma(u),\quad
       G(t)=\int f(R_S(t,s))\,d\nu_{d,k}(s),
\tag{17}
\]
where \(f(R)=R^k\) in Euclidean and \(f(R)=\int_0^R w_{d,k}(v)v^{k-1}dv\) in the curved charts. Haar conditioning makes \(\nu_{d,k}\) independent of \(P,u\). Since \(f'\) is bounded below on the positive compact range of possible radii, (15) implies \(dG\ge c\,dt\) in Stieltjes measure on a middle band.

The nonnegative tail gap \(T(t)=\sigma(h>t)-\sigma(S_e>t)\) has total integral at least \(c_d\delta\) by (11). Its integral on \([0,\tau]\) is at most \(\delta\,\sigma(S_e\le\tau+\delta)\), and on \([1-\tau,1]\) at most \(\delta\,\sigma(S_e\ge1-\tau-\delta)\), by uniform closeness in (11). Choose \(\tau\) and then \(\delta\) small enough that their sum is at most \(c_d\delta/2\) (sphere-coordinate tails vanish at the endpoints). Applying the Stieltjes representation to (17) yields the linear inequality
\[
                                 D_k(K)\ge c\delta .
\tag{18}
\]
The lists a fixed distance from antipodal pairs give a positive uniform gap on the compact parameter interval by strict Voronoi comparison and continuity of \(R_S\). Thus every sufficiently small deficit lies in the near-pair case and (18) holds.

Choose one positive and one negative contact from the two clusters. Their geodesic distance is \(2a'=2a-O(\delta^2)\), their midpoint \(o'\) differs from \(o\) by \(O(\delta)\), by the Euclidean square formula or the cosine law (uniform away from degenerate parameters). Their spindle \(S'\) of radius \(a'\) is contained in \(K\), since every generating ball of \(K\) contains both points and therefore their ball hull. Let \(L'=(S')^r\). In the chart about \(o'\), \(K\) is contained in a radius-\((a+O(\delta))\) centered ball, strictly smaller than \(r\), and it contains the positive centered spindle inball of \(S'\). Thus all bodies and duals satisfy the compact nesting hypotheses of Section 2. Centered spindle profiles depend Lipschitz on their parameter on compact interior intervals: the dual lens profiles do by reciprocal homotheties using (5) and strict origin slack, and then dual Hausdorff Lipschitz continuity follows by (6) for nested parameter lenses. For clarity, the centered dual lenses with generating centers \(\pm ap\) (in geodesic axial coordinates) decrease as \(a\) increases, and their dual spindles increase; alternatively the spindles are the ball hulls of nested axial segments. The Hausdorff Lipschitz comparison yields Lipschitz Crofton/intrinsic measures by inclusions, uniform inballs and the chart weighted-projection formula. Hence
\[
   J_k(K)-J_k(S')\le D_k(K)+C\delta^2\le C'D_k(K).
\tag{19}
\]
Changing \(S'\) to the same-axis spindle of radius \(a\) costs \(O(\delta^2)\) in Hausdorff distance. We will bound the distance of \(K\) to \(S'\).

## 4. Nested spindle lower deficit: side and tip are different

Work in the chart centered at \(o'\), call the contained spindle \(S\) and its radius parameter \(a'\) simply \(a\) for local calculations, and write its dual lens \(L\). The original body \(K\supset S\) has dual \(C=K^r\subset L\). Let \(\eta=d_H(K,S)>0\) in this chart, attained at a point \(c\in K\), with nearest point \(c_0\in S\). Take \(v=(c-c_0)/\eta\), its outward unit normal at \(c_0\). We can assume \(\eta\) small: if the nested deficit in (19) tends to zero, compactness, continuity and strict intrinsic/Crofton monotonicity for nested convex bodies with uniform inballs imply the chart gap tends to zero.

If \(c_0\) is a tip of \(S\), its normal cone has an axial component bounded uniformly away from zero for every unit direction in it, by the spindle equation (12) (its subgradient at the tip is a fixed positive axial vector plus a bounded transverse unit ball). Consequently \(|c|\ge A+c_0'\eta\), where \(A\) is the chart radius of the tip. But the chart outer radius of \(K\) exceeds \(A\) by only \(O(\delta)\), from the original circumradius and midpoint displacement in Section 3. Thus
\[
                              \eta\le C\delta\le C'D_k(K).
\tag{20}
\]
This is stronger than the power in (2). For this tip argument it is essential that \(S\) was extracted from balanced farthest contacts of a body having prescribed circumradius; arbitrary nested ball bodies need not have this tip control.

Suppose next that \(c_0\) lies on the smooth spindle side. Apply the seam estimate (8) to the nested dual pair \(C\subset L\); its protruding dual center is \(c\in K=C^r\) at distance \(\eta\) from \(S=L^r\). There is a seam patch \(y'=B e'\), \(|e'-e|\le c_1\sqrt\eta\), such that every \(x\in C\) satisfies
\[
                              B-e'\cdot x\ge c_2\eta .
\tag{21}
\]
We now convert this support loss of the lens dual into a support gain of the spindle itself. This is the crucial step for curved spaces; it does not use a Euclidean Minkowski summand identity.

Let \(p\) be the spindle axis. For a fixed \(e'\) on this patch, consider the spindle side points \(c'\) with transverse direction \(-e'\) and axial chart coordinate \(p\cdot c'\) in a fixed sufficiently small interval \([-\zeta,\zeta]\) about zero. They form a smooth profile, uniformly separated from both tips; the unique active lens seam center of each is \(y'=Be'\). In particular \(F_{c'}(y')=0\) by symmetry of distance. To estimate \(F_{c'}(x)\) for \(x\in C\subset L\), use the two ball constraints defining \(L\). For clarity write each chart test (5) as
\[
                       F_y(x)=H(|x|^2)-L_y\cdot x-A_y ,
\tag{22}
\]
where the radial function \(H\) is independent of \(y\): it is \(q\) in Euclidean, \(-\cosh r\sqrt{1-q}\) in hyperbolic and \(\cos r\sqrt{1+q}\) in spherical space. The linear coefficient \(L_y\) is \(2y\) in Euclidean or \(Y_{\rm sp}\) in the curved models, and \(A_y\) is the appropriate constant from (5). The two lens-generating centers at axial distance \(a\) give
\[
                      H(|x|^2)+A_*|x\cdot p|\le H(B^2),
\quad
 A_*=
    \begin{cases}
       2a,&\mathbb R^d,\\
       \sinh a,&\mathbb H^d,\\
       \sin a,&\mathbb S^d .
    \end{cases}
\tag{23}
\]
At the seam equality holds. Since \(c'\) has transverse direction \(-e'\), \(P_{p^\perp}L_{c'}=-\lambda_{c'}e'\) with \(\lambda_{c'}>0\). Subtract the identity \(F_{c'}(y')=0\) from (22) and use (23) to obtain the exact upper estimate
\[
 F_{c'}(x)\le -(A_*-|p\cdot L_{c'}|)|p\cdot x|
                            -\lambda_{c'}(B-e'\cdot x).
\tag{24}
\]
The side points are chosen in a compact central interval of the spindle; as \(\zeta\) shrinks, \(|p\cdot L_{c'}|\) is uniformly small, and \(\lambda_{c'}\) bounded below by a positive constant (the spindle equatorial radius is uniformly positive). Thus both coefficients in (24) are uniformly positive. Equation (21) yields
\[
                      F_{c'}(x)\le -c_3\eta\qquad (x\in C).
\tag{25}
\]
Let \(u\) be the outer chart unit normal of \(S\) at \(c'\). The center-variable Lipschitz bound of (5) is uniform on our compact chart, so translating \(c'\) to \(c'+c_4\eta u\) for sufficiently small fixed \(c_4>0\) leaves all tests in (25) nonpositive. Hence \(c'+c_4\eta u\in C^r=K\). It follows that
\[
                              h_K(u)-h_S(u)\ge c_4\eta .
\tag{26}
\]
As \(c'\) ranges over those side points and \(e'\) ranges over the seam patch, the corresponding normals \(u\) sweep a fixed positive axial interval about zero and a transverse spherical patch of angular radius \(c_5\sqrt\eta\) about \(-e\). This follows directly by differentiating (12): the outward normal is parallel to
\(2\Psi'(|c'|^2)c'+P_{p^\perp}c'/|P_{p^\perp}c'|\);
its transverse direction is \(-e'\), its axial component is zero at the equator, and its derivative with respect to the axial position is uniformly positive near zero (since \(\Psi'>0\) and the transverse component is uniformly positive). Thus the patch has spherical measure at least \(c\eta^{(d-2)/2}\), including the dimension-two convention of a single transverse direction.

The smooth side of (12) has positive definite second fundamental form: \(\Psi(|x|^2)\) is uniformly strongly convex on the compact region, and the transverse norm is convex and smooth off the axis. On the central side-normal belt just used, the curvature radii are bounded below by a positive constant, since that patch is smooth, with bounded Hessian and uniformly nonzero gradient in a compact parameter family. Therefore the mixed area density \(dS(S[k-1],B_d[d-k])/d\sigma\) is uniformly positive on this patch for **all** \(1\le k\le d\), including \(k=d\). For nested \(K\supset S\), telescope mixed volumes, retaining just the term with the other arguments all from \(S\):
\[
 V_k(K)-V_k(S)\ge c_{d,k}\int(h_K-h_S)\,dS(S[k-1],B_d[d-k]).
\tag{27}
\]
This uses ordinary nonnegative mixed-volume increments when replacing an argument by a contained convex body. Equations (26), (27), and (7) give
\[
                         J_k(K)-J_k(S)\ge c\eta^{d/2},
                                      \qquad 1\le k\le d .
\tag{28}
\]
This proves the lower deficit in the side case. In particular the volume estimate is genuine and uses smooth strictly positive side curvature density, unlike the primal lens seam where the top area density vanishes.

Combine (19), (20), and (28) and change the extracted spindle radius back to the prescribed circumradius at cost \(O(\delta^2)\) in Hausdorff distance. This proves (2), with all the chart-to-geodesic equivalences on compact regions understood. 

## 5. The sharp spindle family

Fix \(a,r\) in the permitted range, and let \(S,L=S^r\) be the centered spindle and its dual lens, with axis \(p\). Write \(b\) for the geodesic radius of the lens seam and \(B\) for its radius in the chart. Choose \(e\perp p\). The spindle side midpoint \(c_0\) on the ray \(e\) has geodesic radius \(r-b<a\). Move it outward a geodesic distance \(\eta>0\) to \(c_\eta\) with radius still below \(a\), and set
\[
                  K_\eta = ( L\cap B(c_\eta,r))^r
                         = (S\cup\{c_\eta\})^{rr}.
\tag{29}
\]
This ball hull contains \(S\) and \(c_\eta\). It is contained in the centered radius-\(a\) ball because that ball is itself an \(r\)-ball body when \(a\le r\), as can be seen by intersecting all radius-\(r\) balls centered at geodesic distance \(r-a\) from \(o\): every point of the smaller ball is included by the triangle inequality, while any point outside is separated by an oppositely placed center along its radial geodesic. For the spherical case the separation is also valid past the needed radius, or follows from the geodesic diameter cap formula; the hull is contained in any generating radius-\(r\) ball containing this smaller ball. More directly in the hemisphere, the intersection of these balls equals that smaller ball by balancing all center directions and taking the direction opposite any proposed point (its distance exceeds \(r\)). Since \(S\cup\{c_\eta\}\subset B(o,a)\), monotonicity of \(r\)-ball convex hull gives the containment. The two antipodal axis endpoints of \(S\) are still in \(K_\eta\), so its circumradius is exactly \(a\).

Let \(C_\eta=L\cap B(c_\eta,r)\). By the nested primal clipping estimates (proved there directly from (5)), \(d_H(C_\eta,L)\le C\eta\), and the only seam points of \(L\) omitted by \(C_\eta\) lie on a spherical patch of angular radius \(C\sqrt\eta\) about \(-e\) in the equatorial \(S^{d-2}\). Opposite seam point \(+B e\) is retained, and both smooth lens facet patches near the axial support points are unchanged for small \(\eta\). Recall the elementary inequality behind this: the supporting ball \(B(c_0,r)\) satisfies
\(F_{c_0}(x)\le-c(B+x\cdot e+|x\cdot p|)\) on \(L\) by (23) and its positive transverse coefficient; moving its center by \(\eta\) changes \(F\) by \(O(\eta)\). In particular removed seam points must have \(B+x\cdot e=O(\eta)\), the indicated angular patch. The Hausdorff upper follows by scaling \(L\) inward by \(1-O(\eta)\), since \(c_\eta\) has strict center slack at the origin.

By (6) the corresponding nested spindle gap is \(d_H(K_\eta,S)\le C\eta\), with an actual support excess at \(e\) of at least \(c\eta\) from \(c_\eta\). The key additional upper estimate is that the set of directions with positive support difference has spherical measure \(O(\eta^{(d-2)/2})\) for \(d\ge3\). In \(d=2\) this estimate is tautological (power zero), and no nearby-seam-direction argument is needed.

For \(d\ge3\), take any point \(x\in K_\eta\) with nonzero transverse component \(x_\perp\). Let \(e_x=x_\perp/|x_\perp|\). If the opposite seam point \(-B e_x\) is retained in \(C_\eta\), its ball constraint \(x\in B(-Be_x,r)\) is exactly the full spindle inequality (12) at that point \(x\), by maximizing distance over the equatorial sphere. Thus if \(x\notin S\), the seam point \(-B e_x\) is omitted and
\[
                                 |e_x-e|\le C\sqrt\eta .
\tag{30}
\]
Whether this point is omitted or not, there is a retained seam point within angular distance \(C\sqrt\eta\) of it: if already retained use it; otherwise leave the small cap of removed directions on the connected transverse sphere \(S^{d-2}\) of positive dimension. Its center constraint gives
\[
                     \Psi(|x|^2)+(1-C\eta)|x_\perp|\le C_1,
\tag{31}
\]
because the only difference from the farthest equatorial constraint is the cosine of this small angle. Thus reducing \(x_\perp\) by the factor \(1-C\eta\), at the same axial coordinate, produces a point of \(S\) by monotonicity of \(\Psi\). Denote the transverse radius of the spindle section at axial coordinate \(z\) by \(R_S(z)\). Then for every \(x\in K_\eta\),
\[
                   |x_\perp|\le (1+C'\eta)R_S(x\cdot p).
\tag{32}
\]
This also holds for an axial point trivially; axial coordinates lie within the spindle endpoint range because the circumradius is preserved.

If \(h_{K_\eta}(u)>h_S(u)\), its unique support point \(x\) is outside \(S\), and both \(u_\perp,x_\perp\) are nonzero (on axial normals the common circumball and tips give equality). Since \(S\) is rotationally symmetric, it contains at the same axial coordinate as \(x\) a section-radius point aligned with the direction \(u_\perp/|u_\perp|\). Consequently, writing \(\theta\) for the angle between \(x_\perp\) and \(u_\perp\),
\[
    |x_\perp|\cos\theta>R_S(x\cdot p),\qquad
    \cos\theta>1/(1+C'\eta)
\tag{33}
\]
by (32). Here \(R_S(x\cdot p)>0\) because \(x\) is nonaxial and (32) holds; alternatively zero radius occurs only at tips where the common circumball forces axial points. Equations (30) and (33) imply that the transverse direction of \(u\) lies in a cap of radius \(C''\sqrt\eta\) about \(e\). Under normalized spherical measure on \(S^{d-1}\) its transverse direction is uniform on \(S^{d-2}\) by axial rotation invariance (the axial poles are null). The resulting angular measure is \(O(\eta^{(d-2)/2})\), as claimed.

Together with the Hausdorff bound above this gives
\[
                   \int(h_{K_\eta}-h_S)d\sigma=O(\eta^{d/2}).
\tag{34}
\]
Apply the uniform-bound estimate (10) to the nested spindle pair \(S\subset K_\eta\) (their generating equatorial/dual centers stay in a compact radius range, and they contain the same positive inball). Then by (7)
\[
                     J_k(K_\eta)-J_k(S)=O(\eta^{d/2})
                                 \qquad(1\le k\le d).
\tag{35}
\]
This includes volume, not just the intermediate indices.

## 6. Sharp distance after re-centering and reorienting

We complete (3) by checking that the support excess cannot be absorbed by moving the comparison spindle. In the example \(+Be\) remains in \(C_\eta\), so \(K_\eta\subset B(+Be,r)\); the outer chart support of this ball in direction \(-e\) is precisely the spindle equatorial radius (the geodesic distance \(r-b\) along that opposite ray). Because \(S\subset K_\eta\),
\[
     h_{K_\eta}(-e)=h_S(-e),\qquad
     h_{K_\eta}(e)-h_S(e)\ge c\eta .
\tag{36}
\]
Both tip-normal caps also retain fixed open patches. To justify this for all dimensions, the retained part of \(C_\eta\) contains open smooth lens facet patches around the opposite axial points of \(L\), as noted after (29). A point \(y\) of the smooth facet of \(L\) corresponding to a generating center \(x_0=\exp_o(ap)\) (the spindle tip) satisfies \(d(y,x_0)=r\); the ball \(B(y,r)\) contains \(K_\eta=C_\eta^r\) and is tangent at \(x_0\). At the axial facet point its outer chart normal is precisely \(p\), and nearby facet points in \(C_\eta\) yield outer chart normals in an open neighborhood of \(p\). For instance the map from the smooth geodesic radius-\(r\) sphere centered at \(x_0\) to unit outward tangent directions at \(x_0\) of the reverse balls \(B(y,r)\) is the radial direction map with sign reversal, a smooth local diffeomorphism; straight-chart normal directions are themselves smoothly equivalent to tangent directions. Hence all those normals expose the same tip \(x_0\) of \(K_\eta\). The other tip is analogous. We obtain on a fixed open patch near \(p\) the symmetry relation
\[
         h_{K_\eta}(u)=h_{K_\eta}(-u)=h_S(u),\qquad
                       x_{K_\eta}(-u)=-Ap.
\tag{37}
\]
This argument also covers \(d=2\), where the transverse seam sphere consists of only two points.

Suppose a sequence of congruent comparison spindles \(S_\eta'\) were at Hausdorff distance \(\varepsilon_\eta=o(\eta)\) from \(K_\eta\), with midpoint centers \(z_\eta\). The centers are bounded and tend to the original center \(o\), using the unique midpoint/circumcenter of \(S\) (the two axis endpoints at distance \(2a\) fix it) and the convergence of the bodies. In the spherical case the midpoint is inside the bodies, so its limit is not the antipode. Centered chart coordinates have \(z\to0\). Since \(S_\eta'\) is invariant under geodesic point reflection \(\sigma_z\), the geodesic distance \(d_H(K_\eta,\sigma_z K_\eta)\le2\varepsilon_\eta\).

Use the same local reflection expansion as in the primal stability theorem:
\(\sigma_z(x)=-x+2(I+\kappa xx^{\mathsf T})z+O(|z|^2)\), \(\kappa=0,-1,+1\), uniformly on the compact chart. The estimate (9) gives the differentiated support expansion uniformly in \(\eta\),
\[
 h_{\sigma_z K_\eta}(u)=h_{K_\eta}(-u)
     +2\langle (I+\kappa x_{K_\eta}(-u)x_{K_\eta}(-u)^{\mathsf T})u,z\rangle
     +O(|z|^2).
\tag{38}
\]
Indeed a maximizing point of the perturbed objective stays within \(O(|z|)\) of its unique old exposed point, by the quadratic support loss (9) and the spatial \(O(|z|)\) Lipschitz bound of the first-order perturbation. On the fixed patch in (37), the coefficient vectors in (38) are \((I+\kappa A^2pp^{\mathsf T})u\); these span the whole chart space since \(I+\kappa A^2pp^{\mathsf T}\) is invertible (in hyperbolic \(A<1\)). Choose \(d\) fixed basis directions from the patch. Equations (37)–(38) and the chart version of the reflection-distance bound then yield
\(|z|\le C\varepsilon_\eta+C|z|^2\), hence \(|z|=O(\varepsilon_\eta)\). Thus \(\sigma_z K_\eta\) is within chart \(O(\varepsilon_\eta)\) of \(-K_\eta\). Equation (36) forces \(d_H(K_\eta,-K_\eta)\ge c\eta\); this contradicts \(\varepsilon_\eta=o(\eta)\). It follows that the infimum distance to congruent spindles is at least \(c\eta\), and the comparison with the original spindle gives the matching upper bound \(C\eta\).

Finally the upper stability estimate (2), already proved, imposes the matching lower deficits \(D_k(K_\eta)\ge c\mathcal D(K_\eta)^{d/2}\ge c'\eta^{d/2}\) for every index. Together with (35) this proves (3).

## 7. Why the two sharp powers differ at the top order

In the primal lens problem, a local seam cut forces a support deficit throughout a patch of angular measure \(\eta^{(d-2)/2}\); the lens has one zero curvature radius on that normal belt. Thus all non-top indices register the linear support cut against a positive mixed density, but volume instead sees a thinner wedge removal of order \(\eta^{(d+2)/2}\). In this dual spindle problem, the same seam cut of its ball-dual lens forces an outward support gain at a smooth side belt of the spindle, via (24)–(26). This belt has all curvature radii positive, so even volume registers the same power \(\eta^{d/2}\). The prescribed circumradius and the linear balanced-contact defect rule out poorly controlled tip protrusions. Both the sharp example and the lower bound are therefore governed by the same dual seam geometry, with no use of an invalid curved Minkowski summand identity.
