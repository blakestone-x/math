# Santaló’s hyperbolic mean-curvature problem: exact small-area minimizers for arbitrary convex bodies

## 1. Problem and the new small-area regime

Santaló posed the inequality
\[
 M(\partial K)\ge \sqrt{16\pi S(\partial K)+4S(\partial K)^2}
 \tag{1}
\]
for compact convex bodies in hyperbolic three-space of curvature \(-1\), where \(S\) is the area and \(M\) is the total mean curvature with the **trace** convention (sum of the two principal curvatures). This expression is attained by geodesic balls. Naveira and Solanes showed that (1) fails in general for large area by considering flat double disks. Fang Hong, *On Santaló’s Problem*, arXiv:2606.01771v5 (22 November 2026), https://arxiv.org/html/2606.01771v5, gives further non-smooth drum competitors and studies the minimization of \(M\) at prescribed \(S\). The paper’s Proposition 1.1 proves a geodesic sphere must be the minimizer among \(C^2\) strictly convex full-dimensional minimizers, but does not assume all minimizers are of that type; indeed the large-area and intermediate-area competitors prove that smooth convexity cannot hold universally. Its Theorem 1.3 excludes vertices with three-dimensional normal cones but does not settle the remaining possible singular minimizers.

We establish the exact unrestricted small-area regime of the historical problem, and a quantitative small-diameter statement. No smoothness, strict convexity, horospherical convexity, rotational symmetry, or central symmetry is assumed.

**Theorem A (small-diameter sharp inequality).** There exist universal constants \(d_*>0\), \(c_*>0\) such that every nonempty compact hyperbolically convex set \(K\subset\mathbb H^3\) with \(\operatorname{diam}_{\mathbb H^3}K\le d_*\) satisfies
\[
 M(K)^2\ge16\pi S(K)+4S(K)^2 .
 \tag{2}
\]
Equality is possible only for a geodesic ball, allowing radius zero for a singleton. The area and total mean curvature of general compact convex sets are understood in the usual outer-parallel limit sense, as in the source. In particular, a two-dimensional flat disk has its two faces counted.

More precisely, one can choose a hyperbolic isometry and then the Beltrami–Klein unit-ball model so that the Euclidean support function \(h\) of the image of K has zero first spherical-harmonic component. Put \(r=(4\pi)^{-1}\int_{S^2}h\). In that position,
\[
 M(K)^2-16\pi S(K)-4S(K)^2
 \ge c_*\int_{S^2}\bigl((h-r)^2+|\nabla h|^2\bigr)\,du .
 \tag{3}
\]
Here the gradient and integration are in the round metric on \(S^2\). The coordinate position is part of the statement, and is constructed below for every sufficiently small compact convex set.

**Theorem B (exact small-area minimizers).** There exists a universal \(S_*>0\) such that, for every \(0<S\le S_*\), the minimum of total mean curvature over all compact hyperbolically convex sets with area S is exactly
\[
 \sqrt{16\pi S+4S^2}.
 \tag{4}
\]
The only minimizers are geodesic balls, up to hyperbolic isometry. The statement includes arbitrary nonsmooth boundaries and lower-dimensional convex competitors; it is not a result only for smooth minimizers. No conclusion about the complete area range is asserted.

Our proof uses the Euclidean support function in Klein coordinates and the exact hyperbolic first and second fundamental form. The genuinely useful estimate is that **both Hessian-weighted curvature measures admit quadratic control by the same unweighted \(H^1\) energy**. This allows one to perturb the Euclidean Minkowski deficit even for arbitrary convex bodies, whose Euclidean support Hessian need not be bounded. Merely using a smooth small perturbation of a sphere would not suffice to prove Theorem B.

## 2. Centering a small convex set by a hyperbolic isometry

Work in the Beltrami–Klein model \(B^3=\{x\in\mathbb R^3:|x|<1\}\). Hyperbolic geodesic segments are Euclidean line segments as sets; hyperbolic convexity is therefore Euclidean convexity. The coordinate point x corresponds to the upper unit hyperboloid vector
\[
 F(x)=\frac{(1,x)}{\sqrt{1-|x|^2}}
\]
in the Lorentz form \(-X_0Y_0+X_{\rm sp}\cdot Y_{\rm sp}\). In particular \(\operatorname{dist}_{\mathbb H^3}(0,x)=\operatorname{arctanh}|x|\).

First place a point of K at the origin by an isometry. If its hyperbolic diameter is at most d, its entire Klein image lies in the Euclidean ball of radius \(R=\tanh d\le d\).

We will further center it while retaining a comparable radius bound. For a compact Euclidean convex set C, its Steiner point is
\[
 s(C)=\frac{3}{4\pi}\int_{S^2}h_C(u)u\,du.
\]
We use only the elementary properties that this point lies in C, depends continuously on the support function in the uniform norm, is translation equivariant, and is rotation equivariant. For completeness, containment follows for smooth support functions by integrating the supporting-point map \(h u+\nabla h\): spherical integration by parts gives its average equal to the above expression. Every general convex set follows by smooth support approximation. The other properties follow directly from the formula.

For \(|a|<1\), let \(T_a\) be the Lorentz boost sending a to the origin. In Klein coordinates this is
\[
 T_a(x)=
 \frac{x+\frac{\gamma-1}{|a|^2}(a\cdot x)a-\gamma a}
      {\gamma(1-a\cdot x)},\qquad
 \gamma=(1-|a|^2)^{-1/2},
 \tag{5}
\]
with \(T_0(x)=x\). This follows by applying the usual Lorentz boost to \((1,x)\) and dividing the spatial coordinates by its new time coordinate; the common hyperboloid normalization cancels. The quotient \((\gamma-1)/|a|^2\) extends continuously to \(1/2\) at a=0. For \(|x|\le R\), \(|a|\le2R\), and R sufficiently small, (5) implies the uniform estimate
\[
 |T_a(x)-(x-a)|\le C R^3.
 \tag{6}
\]
Indeed the numerator differs from \(x-a\) by \(O(R^3)\), while the denominator is \(1+O(R^2)\) bounded away from zero.

Write \(C\) for the initial Klein set. Both \(T_a(C)\) and \(C-a\) are compact convex sets, and (6) bounds their Euclidean Hausdorff distance by \(CR^3\). The support formula for s shows
\[
 |s(T_a(C))-(s(C)-a)|\le C'R^3.
\]
The continuous map \(a\mapsto a+s(T_a(C))\) consequently maps the closed ball \(|a|\le2R\) into itself when R is sufficiently small, since \(|s(C)|\le R\). Brouwer’s fixed point theorem gives an a in that ball such that \(s(T_a(C))=0\). The new set lies in the ball of radius \(4R\), by (6). Its support function h therefore has zero first harmonic:
\[
 \int_{S^2} h(u)u\,du=0,
 \tag{7}
\]
and, because its Steiner point lies in the set, \(h\ge0\).

This construction works for every compact convex set, including a degenerate one. In the centered position, if the set lies in a Euclidean ball of radius \(\rho\), its support h obeys \(|h|\le\rho\) and \(|\nabla h|\le\rho\) almost everywhere. Indeed at differentiability points \(x=h u+\nabla h\) is a supporting point of the set, and its norm is at most \(\rho\). This uses no second derivative bound.

## 3. Exact hyperbolic curvature in Klein support coordinates

We first prove the estimates for smooth support h with \(Q=\nabla^2 h+hI\) positive definite, representing a smooth strictly convex Euclidean body of radius at most \(\rho<1/4\). Then the radial projective model gives the corresponding positively curved hyperbolic body. The extension to arbitrary convex sets will be made in §5.

Let \(w=\nabla h\), and denote the Euclidean supporting point by \(x=h u+w\). Set
\[
 s=1-|x|^2=1-h^2-|w|^2,\qquad b=1-h^2.
\]
All matrices below are in orthonormal tangent coordinates on the round unit sphere \(S^2\). The first fundamental form follows by differentiating \(F(x)\) in the Lorentz form, noting \(dx=Q\,du\):
\[
 I_{\mathbb H}=\frac1s\,Q\left(I+\frac{w w^T}{s}\right)Q.
\]
The unit outer normal in the hyperboloid model is
\[
 N=\frac{(h,u)}{\sqrt b}.
\]
Indeed its Lorentz squared norm is 1, it is Lorentz-orthogonal to \(F(x)\), and it points outward since u is the Euclidean outer normal of the supporting plane. Differentiating \(N\) and \(F(x)\), the terms containing the derivatives of the normalizing factors vanish in their Lorentz inner product: \((h,u)\) is orthogonal to \((1,x)\), and the two differentiated unnormalized vectors have the same orthogonality because \(u\cdot dx=0\) and \(dh=du\cdot x\). The remaining term is \(du\cdot dx\). Thus, with the positive curvature convention for the outward normal,
\[
 II_{\mathbb H}=\frac{Q}{\sqrt s\,\sqrt b}.
\]
These expressions give the exact area and curvature density:
\[
 \begin{split}
 S(h)&=\int_{S^2}\det Q\,\frac{\sqrt{1-h^2}}{(1-h^2-|w|^2)^{3/2}}\,du,\\
 M(h)&=\int_{S^2}
 \frac{\operatorname{tr}Q-(1-h^2)^{-1}w^T\operatorname{cof}(Q)w}
      {1-h^2-|w|^2}\,du .
 \end{split}
 \tag{8}
\]
To verify the second formula explicitly, the inverse of \(I+ww^T/s\) is \(I-ww^T/b\); hence
\[
 I_{\mathbb H}^{-1}=s Q^{-1}(I-ww^T/b)Q^{-1}.
\]
The area element is \(\det Q\,\sqrt b/s^{3/2}\). Multiplying the trace of \(I_{\mathbb H}^{-1}II_{\mathbb H}\) by this area element leaves \(s^{-1}\operatorname{tr}(\operatorname{cof}Q(I-ww^T/b))\). In dimension two \(\operatorname{tr}(\operatorname{cof}Q)=\operatorname{tr}Q\), proving (8).

For a constant support h=r, these formulas give the exact ball values
\[
 S_r=\frac{4\pi r^2}{1-r^2},\qquad
 M_r=\frac{8\pi r}{1-r^2},\qquad
 M_r^2-16\pi S_r-4S_r^2=0 .
 \tag{9}
\]
The hyperbolic radius of this ball is \(\operatorname{arctanh}r\).

## 4. Uniform quadratic estimates for the curvature weights

Write
\[
 r=\frac{1}{4\pi}\int_{S^2}h,\qquad g=h-r,\qquad
 E=\int_{S^2}\bigl(g^2+|w|^2\bigr)du .
\]
We have \(0\le r\le\rho\), \(|g|\le2\rho\), \(0\le h\le\rho\), \(|w|\le\rho\). Constants below are absolute for \(\rho<1/4\), regardless of any \(C^2\) norm of h. All integrations are on the round \(S^2\).

The tensor Q is Codazzi, because the commutator of third derivatives of a scalar on the unit sphere cancels the derivatives of \(hI\). Therefore its cofactor \(C=\operatorname{cof}Q=(\operatorname{tr}Q)I-Q\) is divergence free. In dimension two \(CQ=(\det Q)I\), \(C\ge0\), and \(\operatorname{tr}C=\operatorname{tr}Q\). Consequently,
\[
 2\det Q=C:Q=\operatorname{div}(Cw)+h\operatorname{tr}Q.
 \tag{10}
\]
These identities are pointwise for smooth h. They will be used both to integrate by parts and to exploit positivity; no upper pointwise bound on Q is required.

First,
\[
 \int|w|^2\operatorname{tr}Q
 =-2\int \nabla^2h(w,w)+2\int h|w|^2
 \le4\int h|w|^2
 \le4\rho E,
 \tag{11}
\]
because \(\nabla^2 h=Q-hI\) and Q is positive semidefinite. Similarly
\[
 \int g^2\operatorname{tr}Q
 =-2\int g|w|^2+2\int h g^2
 \le C_1\rho E.
 \tag{12}
\]
Also, exactly,
\[
 \int g\operatorname{tr}Q
 =-\int|w|^2+2\int g^2,
 \tag{13}
\]
since \(\int g=0\).

For weights involving the determinant, multiply (10) by \(|w|^2\) and integrate by parts. Using \(C\nabla^2h=C(Q-hI)=(\det Q)I-hC\), the resulting equality is
\[
 \begin{split}
 \int |w|^2\det Q
 &=-\int w^T\nabla^2h\,Cw+\frac12\int h|w|^2\operatorname{tr}Q\\
 &=-\int |w|^2\det Q+\int h w^TCw
    +\frac12\int h|w|^2\operatorname{tr}Q .
 \end{split}
\]
Hence positivity of C and (11) give
\[
 \int |w|^2\det Q\le C_2\rho^2 E.
 \tag{14}
\]
Indeed \(w^TCw\le |w|^2\operatorname{tr}Q\). Multiplying (10) instead by \(g^2\) gives
\[
 \int g^2\det Q=-\int g w^TCw+\frac12\int h g^2\operatorname{tr}Q
 \le C_3\rho^2 E
 \tag{15}
\]
by (11)–(12).

The remaining linear determinant moment is also quadratic in deviations, up to a single factor \(\rho\). From (10),
\[
 \int g\det Q=-\frac12\int w^TCw+\frac12\int hg\operatorname{tr}Q.
\]
Integrating by parts in the second term,
\[
 \int hg\operatorname{tr}Q
 =-\int (2h-r)|w|^2+2\int h^2g.
\]
Since \(h=r+g\) and \(\int g=0\), the last integral is \(2r\int g^2+\int g^3\). Thus by (11),
\[
 \left|\int g\det Q\right|\le C_4\rho E .
 \tag{16}
\]

Finally the unweighted determinant has the classical Euclidean support identity
\[
 \int\det Q=\int h^2-\frac12\int|w|^2
 =4\pi r^2+\int g^2-\frac12\int|w|^2 .
 \tag{17}
\]
It follows at once from (10) with multiplier 1 and integration by parts in \(\frac12\int h\operatorname{tr}Q\). Also \(\int\operatorname{tr}Q=2\int h=8\pi r\).

### 4.1 Taylor comparison with the ball

On the fixed neighborhood \(|h|,|w|\le1/4\), the two weights
\[
 F(h,w)=(1-h^2-|w|^2)^{-1},\qquad
 G(h,w)=\frac{\sqrt{1-h^2}}{(1-h^2-|w|^2)^{3/2}}
\]
are smooth with absolutely bounded second derivatives. At \((r,0)\) they have the same constant and linear terms
\[
 F(r,0)=G(r,0)=\frac1{1-r^2},\qquad
 \partial_hF(r,0)=\partial_hG(r,0)=\frac{2r}{(1-r^2)^2},
\]
and their w-derivatives vanish there. In particular, putting \(F_0=(1-r^2)^{-1}\), \(F_1=2r/(1-r^2)^2\),
\[
 F(h,w)=F_0+F_1g+O(g^2+|w|^2),\qquad
 G(h,w)=F_0+F_1g+O(g^2+|w|^2).
 \tag{18}
\]
The constants are uniform; the remainder bounds are pointwise.

Apply (18) to M in (8). The constant trace term gives \(M_r\); the linear term is \(O(\rho E)\) by (13). The remainder integrated against \(\operatorname{tr}Q\) is \(O(\rho E)\) by (11)–(12). The other term in M is bounded in magnitude by a constant times \(\int |w|^2\operatorname{tr}Q\), using \(0\le C\) and the lower bounds on all denominators. Therefore
\[
 M(h)=M_r+O(\rho E).
 \tag{19}
\]
Likewise the constant determinant term in S, by (17), gives \(S_r+F_0(\int g^2-\frac12\int|w|^2)\). The linear term is \(O(\rho^2E)\) by (16), and the remainder is \(O(\rho^2E)\) by (14)–(15). Thus
\[
 S(h)=S_r+\frac1{1-r^2}\left(\int g^2-\frac12\int|w|^2\right)
           +O(\rho^2 E).
 \tag{20}
\]
All estimates remain uniform even if a sequence of smooth support functions has arbitrarily large positive Hessian eigenvalues.

### 4.2 Strict coercivity for small bodies

By \(|h|,|w|\le\rho\) and the nonnegative curvature weights, (8) and (17) imply \(0\le M(h)\le C\rho\) and \(0\le S(h)\le C\rho^2\); the same holds for \(M_r,S_r\). (Alternatively (19)–(20) and \(E\le C\rho^2\) imply these bounds.) Equations (19)–(20) consequently give
\[
 \begin{split}
 M(h)^2-16\pi S(h)-4S(h)^2
 &= \frac{16\pi}{1-r^2}
 \left(\frac12\int|w|^2-\int g^2\right)+O(\rho^2E).
 \end{split}
 \tag{21}
\]
Here the constant ball terms cancel exactly by (9), and \(M(h)^2-M_r^2=O(\rho^2E)\), \(S(h)^2-S_r^2=O(\rho^2E)\).

By construction, \(\int g=0\) and \(\int g u=0\). The first nonzero allowed spherical Laplace eigenvalue on \(S^2\) is therefore \(2(2+1)=6\), so the sharp degree-at-least-two Poincaré inequality gives \(\int|w|^2\ge6\int g^2\). In particular,
\[
 \frac12\int|w|^2-\int g^2\ge\frac27 E.
 \tag{22}
\]
Indeed if \(A=\int g^2\), \(B=\int|w|^2\), then \(B\ge6A\), and \(B/2-A-2(A+B)/7=(3B-18A)/14\ge0\).

Choose a universal \(\rho_0>0\) small enough that the absolute \(O(\rho^2E)\) term in (21) is at most half the lower bound \( (32\pi/7)E\) furnished by (22), whenever \(\rho\le\rho_0\). This proves
\[
 M(h)^2-16\pi S(h)-4S(h)^2\ge c_* E .
 \tag{23}
\]
In particular the deficit is strictly positive unless h is constant. This proof made no assumption that h is \(C^2\)-close to a sphere.

## 5. Arbitrary compact convex sets

We justify passage to nonsmooth and degenerate sets, including the curvature measure continuity needed here.

In a Klein chart, for every compact convex set C, there exist \(C^\infty\) support functions \(h_j\) of full-dimensional bodies \(C_j\), with \(\nabla^2 h_j+h_j I>0\), such that \(C\subset C_j\), \(h_j\to h\) uniformly, and \(h_j\to h\) in \(H^1(S^2)\). For example convolve h by a nonnegative smooth approximate identity on the rotation group, averaging the rotated support functions; then add a positive constant \(\epsilon_j\to0\) larger than the uniform approximation error. The smoothing is a support function, so its smooth curvature tensor is positive semidefinite; addition of \(\epsilon_j\) makes it positive definite. The final addition guarantees \(h_j\ge h\), hence containment. Convergence of the gradient in \(L^2\) follows either from the standard approximate identity property on Sobolev functions or from the continuous rotational action on \(H^1\) and Jensen’s inequality. The first harmonics remain zero because averaging rotated functions preserves the zero component and adding a constant does not introduce a first harmonic. The supports stay nonnegative, and the sets remain in radius \(\rho+o(1)\), because uniform support distance equals Euclidean Hausdorff distance.

We use the standard quermassintegral interpretation for hyperbolic convex sets, directly recorded in Hong §2.3, formulas (2.8)–(2.10). In dimension three the area is \(W_0(K)\), and the total mean curvature is \(W_1(K)+2V(K)\). The \(W_i\) are nonnegative constant multiples of the invariant measure of the totally geodesic subspaces of the corresponding dimension meeting K. Thus \(W_0,W_1\) are monotone under inclusion. In particular, for nonempty compact convex K and its closed outer \(t\)-neighborhood \(K_t\), the associated sets of incident geodesic subspaces decrease to the set of those incident with K as \(t\downarrow0\). To see this, for a fixed plane or line meeting every \(K_t\), take intersection points along a sequence \(t\downarrow0\) in the fixed compact \(K_1\), pass to a limit, and use closedness of the geodesic subspace. The invariant measure of the subspaces incident with a fixed compact set is finite: any such set lies in a geodesic ball, whose quermassintegrals are finite. Continuity of measure from above proves \(W_i(K_t)\to W_i(K)\). Ordinary volume is also continuous from above. This is precisely compatible with the outer-parallel definitions in the source and applies to a lower-dimensional K as well. We only use the monotonicity in (2.8) and the identity (2.9); no explicit coordinate formula for the Crofton measure is needed.

The sets \(C_j\) above are Euclidean outer approximants in a fixed compact subset of the unit ball. Euclidean and hyperbolic distances are uniformly comparable on this compact region. Hence \(K\subset K_j\subset K_{t_j}\) for some \(t_j\downarrow0\), and the preceding monotonicity and continuity prove \(S(K_j)\to S(K)\), \(M(K_j)\to M(K)\).

Choose the diameter threshold \(d_*\) in §2 small enough that \(4\tanh d_*\le\rho_0/2\) and that all boost estimates apply. Center K by that argument, and then approximate it in its centered chart as above. Its approximants, for all sufficiently large j, have radius \(\le\rho_0\). Applying (23) and taking the limit gives (3). If the deficit vanishes, the nonnegative \(H^1\) energy vanishes, so h equals a constant almost everywhere; by continuity it is constant everywhere. Since Euclidean support functions determine compact convex sets, the centered Klein image is a ball of radius r (or a singleton at zero if r=0). This proves the equality case and Theorem A without any regularity hypothesis.

## 6. From small diameter to the global small-area minimization

We need a diameter bound that excludes thin, long competitors of small area. For every compact convex K in \(\mathbb H^3\),
\[
 M(K)\ge 2\pi \operatorname{diam}_{\mathbb H^3}(K).
 \tag{24}
\]
Indeed choose diameter endpoints of K; the segment \(I\) of length \(L=\operatorname{diam}K\) joining them is contained in K. By monotonicity of \(W_1\) and \(V\ge0\), \(M(K)\ge W_1(K)\ge W_1(I)\). We compute \(W_1(I)\) directly from its outer parallel bodies, avoiding any normalization ambiguity in the Crofton formula.

The metric of \(\mathbb H^3\) in Fermi coordinates around the complete geodesic line of I is
\[
 d\rho^2+\cosh^2\rho\,dt^2+\sinh^2\rho\,d\theta^2
\]
with t arclength along the line. The part of the distance-\(\epsilon\) neighborhood of I with perpendicular foot in I is the cylindrical tube \(0\le t\le L,\ 0\le\rho\le\epsilon\); its volume is \(\pi L\sinh^2\epsilon\). The two ends of the neighborhood are two halves of radius-\(\epsilon\) geodesic balls centered at the endpoints, cut along the perpendicular totally geodesic planes. This description follows from the nearest-point projection onto the full geodesic: inside the segment its foot is the nearest segment point, and outside the t range the corresponding endpoint is the nearest point, for instance from the right-triangle identity \(\cosh d=\cosh\rho\cosh(t-t_0)\). Thus the full volume is
\[
 V(I_\epsilon)=\pi L\sinh^2\epsilon
       +2\pi(\sinh\epsilon\cosh\epsilon-\epsilon).
\]
The boundary pieces join with common tangent planes; their seam has zero surface area and no singular edge curvature. The boundary is \(C^{1,1}\) for \(\epsilon>0\), as also follows from the outer-parallel body property. Differentiating volume in the outward distance gives area, and differentiating area gives total mean curvature with the trace convention. This follows directly from the normal flow, or from its a.e. first variation for \(C^{1,1}\) parallel hypersurfaces. In particular
\[
 M(I_\epsilon)=
  2\pi L(\cosh^2\epsilon+\sinh^2\epsilon)
      +8\pi\sinh\epsilon\cosh\epsilon .
\]
Taking \(\epsilon\downarrow0\), the volume tends to zero and \(W_1(I)=\lim_{\epsilon\downarrow0}(M(I_\epsilon)-2V(I_\epsilon))=2\pi L\). This establishes (24).

Now choose \(S_*>0\) so small that
\[
 \frac1{2\pi}\sqrt{16\pi S_*+4S_*^2}\le d_* .
\]
Let K have area \(0<S\le S_*\). If \(M(K)>\sqrt{16\pi S+4S^2}\), it is already strictly above the claimed minimum. Otherwise (24) forces \(\operatorname{diam}K\le d_*\). Theorem A applies and gives (2), so in fact equality follows, and the equality clause forces a geodesic ball. Conversely, the geodesic ball with the prescribed area exists uniquely up to isometry and has exactly that total mean curvature by (9). This proves Theorem B and its uniqueness, with no need to assume in advance that a minimizer is smooth or even full-dimensional.

## 7. Scope, direct sources, and priority

The 1963 conjecture (1) is false over its original unrestricted area range; the Naveira–Solanes counterexamples and Hong’s additional drum competitors are explicitly credited. The present theorem identifies a rigorously nonempty area interval where the sharp minimizer is nonetheless the geodesic ball among **all** compact convex sets, and gives a uniform support-function deficit for every sufficiently small-diameter body. It is not a proof of the full original Santaló conjecture and does not identify the sharp transition area or the minimizers in the intermediate or large-area regimes.

Direct primary source: Fang Hong, *On Santaló’s Problem*, arXiv:2606.01771v5, 22 November 2026, https://arxiv.org/html/2606.01771v5. The original formulation (1.1), sphere and disk values §2.1, Proposition 1.1’s two conditional classifications, Theorem 1.2’s intermediate area disproof and Theorem 1.3’s singularity restriction were directly checked. The outer-parallel convention and §2.3 intrinsic-volume representation (2.8) and (2.9) are the precise standard facts used for the nonsmooth limit and monotonicity. The independent own canonical full-tree search at main 883af692 found no matching Hong/Santaló hyperbolic Minkowski/minimum mean curvature manuscript. External current-priority and mathematical cold checks pending. No Lean verification claim.

## Final mathematical and priority receipts (January 2, 2027)

All four independent cold audits (research director, comb, discovery, and prior) reconstructed the exact 23,036-byte mathematical manuscript without a gap. They checked the uniform Lorentz boost and Brouwer–Steiner centering of arbitrary compact convex sets, the precise hyperbolic first and second fundamental forms and area/mean-curvature densities, divergence-free cofactor identities and uniform quadratic curvature-weight estimates, the ball subtraction and harmonic spectral gap, (H^1\) smooth outer approximation preserving centering, monotone outer-limit curvature measure continuity, and the explicit segment tube formula (M=2\pi L\) implying the global small-area conclusion. The prior lane independently reopened the exact actual Hong v5 formulas (2.8) and (2.9), including the general convex-body convention. A fresh topic-wide WRS (14,045 records) and AIRR (5,372 records) title and abstract scan at 10:41 UTC including hyperbolic Minkowski/mean curvature/Santaló/small area or diameter aliases in both orders found no exact match; current direct work likewise located the original counterexamples and Hong's smooth/degenerate conditional classifications, but not a small-area theorem for arbitrary convex bodies. The exact historical inequality fails in general; we establish its sharp validity and sole sphere minimizer on a nonempty sufficiently-small area range and make no claim about the exact transition value. These receipts record independent internal mathematical and scoped priority checks, not external peer review or formal verification.
