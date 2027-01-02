# The hyperbolic floating-area supremum is infinite at every positive volume

We refute the hyperbolic-space conjecture of Besau–Werner, posed in §5.2 of their 2016 preprint *The floating body in real space forms*. They ask whether geodesic balls maximize the hyperbolic floating area at prescribed volume. In fact the supremum is infinite in every dimension n≥2, at every positive prescribed volume, even if one restricts to compact real-analytic strictly positively curved convex bodies. The obstruction is a narrow tube of exactly calibrated length around a geodesic. The same exact formula treats every positive finite curvature power of the L_p type.

## 1. Statement and conventions

Use real hyperbolic n-space H^n of constant sectional curvature -1, n≥2. A convex body is a compact geodesically convex set with nonempty interior. At regular boundary points write \kappa for its extrinsic generalized Gauss–Kronecker curvature, i.e. the nonnegative product of principal curvatures using the convention in which the outward normal of a geodesic sphere of radius r has principal curvatures \coth r. Write dA_h for hyperbolic hypersurface area.

For \alpha>0 put
\[
 {\cal A}_\alpha(K)=\int_{\partial K}\kappa(K,x)^\alpha\,dA_h(x).
\]
The floating area in Besau–Werner, arXiv:1606.07690v1, Theorem 1.2, is exactly \Omega^{-1}(K)={\cal A}_{1/(n+1)}(K). Their §5.2, equation (5.6), defines the supremum over all convex bodies of prescribed hyperbolic volume and conjectures that a geodesic ball attains it. There is no additional condition of horospherical convexity, bounded diameter, or smoothness in this source problem.

**Theorem 1.** Fix V>0. For every n≥2,
\[
 \boxed{\quad
 \sup_{K:\ {\rm vol}_h(K)=V}\Omega^{-1}(K)=+\infty .
 \quad}                                                            \tag{1}
\]
This remains true among convex bodies with real-analytic boundary and everywhere strictly positive principal curvatures. More generally, for all n≥3 and all \alpha>0, and for n=2, 0<\alpha<1, the same infinite supremum holds with \Omega^{-1} replaced by {\cal A}_\alpha. In particular all finite p>0 with \alpha=p/(n+p) are covered in every n≥2. For the limiting power \alpha=1, the supremum is still infinite when n≥3, but in n=2 the integral equals 2\pi+V on every smooth convex body by Gauss–Bonnet and is at most that value for arbitrary convex bodies.

The result also holds in every fixed negative curvature -c² by metric scaling (volume and area scale with finite nonzero factors and principal curvatures scale reciprocally). The analogous curvature powers above are explicitly defined here; we do not assume that the source gives a particular L_p duality convention in hyperbolic space.

## 2. Exact convex tube with fixed volume

We use the hyperboloid model
\[
 X=(X_0,X_1,X_\perp)
 \in\mathbb R^{n+1}, \quad
 X_0^2-X_1^2-|X_\perp|^2=1,\quad X_0>0
\]
with its induced hyperbolic metric. Fermi coordinates around the geodesic X_\perp=0 are
\[
 X_0=\cosh \rho\cosh t,\quad X_1=\cosh \rho\sinh t,\quad
 X_\perp=\sinh \rho\,u,\quad
 \rho\ge0,\quad t\in\mathbb R,\quad u\in S^{n-2}.                    \tag{2}
\]
For n=2 the sphere S^0 consists of the two transverse signs. Direct differentiation of (2) in the Lorentz metric gives the line element
\[
 d\rho^2+\cosh^2\rho\,dt^2+\sinh^2\rho\,g_{S^{n-2}}.                 \tag{3}
\]
Define the truncated radius-\varepsilon tube of length L>0 by
\[
 K_{\varepsilon,L}=\{0\le\rho\le\varepsilon,\ |t|\le L/2\}.
\]
It is important that this set is geodesically convex, rather than merely a coordinate cylinder. Indeed its Klein coordinates (z,y)=(X_1/X_0,X_\perp/X_0) satisfy
\[
 z=\tanh t,\qquad |y|=\tanh\rho/\cosh t.
\]
Thus the image of K_{\varepsilon,L} is exactly the intersection
\[
 z^2+\frac{|y|^2}{b^2}\le1,\qquad |z|\le d,\qquad
 b=\tanh \varepsilon\in(0,1),\quad d=\tanh(L/2)\in(0,1).             \tag{4}
\]
It is a Euclidean convex body, and
\[
 z^2+|y|^2\le b^2+(1-b^2)d^2<1.
\]
The Klein geodesics are straight line segments, so (4) is compactly contained in the open Klein ball and proves the required convexity exactly. The two end faces lie in totally geodesic hyperplanes z=±d.

Write \omega_{n-2}=|S^{n-2}|, with \omega_0=2. The volume element from (3) is \cosh \rho\,\sinh^{n-2}\rho\,d\rho\,dt\,d\sigma(u). Consequently
\[
 {\rm vol}_h(K_{\varepsilon,L})=
 \frac{L\omega_{n-2}}{n-1}\sinh^{n-1}\varepsilon.
\]
For every \varepsilon>0 choose
\[
 L=L_\varepsilon=\frac{(n-1)V}
                         {\omega_{n-2}\sinh^{n-1}\varepsilon}.      \tag{5}
\]
This gives exact prescribed volume V, not merely an asymptotic equality. Every such tube is a compact convex body; its length is finite for each \varepsilon and grows without bound as \varepsilon decreases.

## 3. Exact curvature integral, including the planar case

On the smooth lateral side \rho=\varepsilon,\ |t|<L/2, the unit outward normal is \partial_\rho. In a warped product of the form (3), its principal curvature in a unit t-direction is (\cosh\rho)'/\cosh\rho=\tanh \rho, and its principal curvatures in the n−2 sphere directions are (\sinh\rho)'/\sinh\rho=\coth \rho. These formulas follow directly from the metric-compatible connection: if a coordinate tangent vector field W is independent of \rho, then its radial covariant derivative has tangential component (\partial_\rho g(W,W))/(2g(W,W)) W; torsion freedom gives the same component for \nabla_W\partial_\rho. Thus on the side
\[
 \kappa=(\tanh\varepsilon)(\coth\varepsilon)^{n-2}
        =(\tanh\varepsilon)^{3-n}.                                 \tag{6}
\]
The lateral area is
\[
 L\omega_{n-2}\cosh\varepsilon\,\sinh^{n-2}\varepsilon.
\]
The end facets are totally geodesic and have curvature zero. Their intersections with the side are of codimension one in the boundary (two endpoint pairs in n=2), hence have zero hypersurface area and do not contribute to the generalized-curvature integral used in the source. Therefore for every \alpha>0, the exact formula, using (5), is
\[
\begin{aligned}
 {\cal A}_\alpha(K_{\varepsilon,L_\varepsilon})
 &= L_\varepsilon\omega_{n-2}
    \cosh\varepsilon\,\sinh^{n-2}\varepsilon
     (\tanh\varepsilon)^{(3-n)\alpha}\\
 &= (n-1)V(\tanh\varepsilon)^{-1+(3-n)\alpha}.                       \tag{7}
\end{aligned}
\]
In particular for the original floating-area exponent \alpha=1/(n+1),
\[
 {\cal A}_{1/(n+1)}(K_{\varepsilon,L_\varepsilon})
 = (n-1)V(\tanh\varepsilon)^{-2(n-1)/(n+1)}
 \ \longrightarrow\ +\infty .
\]
This already proves (1) in the exact class posed by Besau–Werner. For n≥3 the exponent in (7) is ≤−1 for every \alpha>0. For n=2 it is \alpha−1, which is negative for 0<\alpha<1. This establishes all the claimed infinite suprema apart from the optional smoothness strengthening, proved next.

For n=2,\alpha=1, the smooth Gauss–Bonnet theorem with ambient curvature −1 gives \int_{\partial K}\kappa\,ds=2\pi+{\rm vol}_h(K), with our nonnegative outward curvature convention; the usual inward-normal positive geodesic curvature has the same magnitude. For nonsmooth convex curves the total turning curvature measure includes possible nonnegative singular turning in addition to the generalized geodesic curvature density, and has that same total by convex Gauss–Bonnet (or smooth approximation). Hence its density integral is at most 2\pi+V. Smooth geodesic disks attain this. This identifies the planar limiting power, rather than claiming divergence there.

## 4. Real-analytic strictly positively curved examples of exact volume

We now prove that the divergence above persists even under real analyticity and strictly positive principal curvatures. Fix \varepsilon and the exact L_\varepsilon temporarily, so b,d in (4) are fixed strictly below one. For integers m≥2 in the Klein model define
\[
 Q_1(z,y)=z^2+|y|^2/b^2,\qquad Q_2(z,y)=z^2/d^2,
 \qquad
 C_m=\{ Q_1^m+Q_2^m\le1\}.                                         \tag{8}
\]
Both summands are convex polynomials. At every nonzero point, Q_1>0 and
\[
 \nabla^2(Q_1^m)=mQ_1^{m-1}\nabla^2 Q_1+
                    m(m-1)Q_1^{m-2}\nabla Q_1\otimes\nabla Q_1
\]
is positive definite. The second polynomial has nonnegative Hessian. The gradient of the total defining polynomial does not vanish on its level 1, because its scalar product with (z,y) is 2m at that level by homogeneity. Hence \partial C_m is compact real analytic with positive definite Euclidean second fundamental form. It is a strictly convex body. The hyperbolic second fundamental form of such a Klein hypersurface is also positive definite: straight lines in these coordinates are unparameterized hyperbolic geodesics, so the connection correction \Gamma(v,v) for any tangent vector v is parallel to v and disappears when projected to the normal line. The Euclidean and hyperbolic supporting normal covectors are positive scalar multiples of the same conormal, so the sign of the quadratic second fundamental form is unchanged. This verifies positive hyperbolic principal curvatures.

We have
\[
 2^{-1/(2m)} K_{\varepsilon,L}\ \subset C_m\subset K_{\varepsilon,L}. \tag{9}
\]
Indeed Q_i≤1 on K, so dilating by 2^{-1/(2m)} makes each Q_i^m≤1/2, while either summand ≤1 implies Q_i≤1. The lower dilation factor tends to one, and all sets lie in a fixed compact subset of the open Klein ball. Thus hyperbolic volumes of C_m tend to V from below by continuity (the Klein hyperbolic density is smooth and bounded on that compact set).

By (9), the volume of 2^{1/(2m)} C_m is at least V. For large m this larger scaled body is still compactly contained in the open Klein ball. The volume as a function of positive Euclidean dilation scale is continuous and strictly increasing on this interval, since C_m has the origin in its interior and hyperbolic volume density is strictly positive. Consequently there is s_m∈[1,2^{1/(2m)}] with
\[
 {\rm vol}_h(s_m C_m)=V.                                            \tag{10}
\]
In particular s_m→1. Dilation preserves the real-analytic and Euclidean positive-curvature properties, and the resulting body stays inside the Klein ball, hence has strictly positive hyperbolic principal curvatures as above.

To transfer the curvature contribution, consider any compact relatively open lateral patch of (4) lying a fixed positive distance from the ends, for example the lateral surface with |t|≤L/4. Here Q_1=1 and Q_2≤q<1 uniformly for some q depending on the fixed L. On a compact neighborhood of this patch with Q_2 bounded by a constant q'<1, the defining equation for (8) is equivalent to
\[
 Q_1-(1-Q_2^m)^{1/m}=0 .
\]
The second term converges to 1 in C^k for every fixed k on that neighborhood: each differentiated Q_2^m term is bounded by a polynomial in m times (q')^{m-k}, which tends to zero, and 1-Q_2^m is uniformly bounded below. The gradient of Q_1 is nonzero on its level 1. In finitely many normal-coordinate charts this defining equation therefore gives C² convergence of the actual analytic boundary graphs to the lateral graphs (indeed C^k for every fixed k). The scales s_m→1 preserve this C² convergence on the corresponding patches. The smooth hyperbolic metric on the fixed compact neighborhood means that area and principal curvatures converge uniformly there, with positive limiting curvatures (6). Their integrated \kappa^\alpha contributions therefore converge to the limiting lateral-patch contribution.

The patch |t|≤L/4 accounts for half the full lateral contribution in (7), because the metric density and side curvatures are independent of t and the patch includes every transverse u. Thus for each \varepsilon>0 and large enough m depending on \varepsilon and \alpha, the smooth exact-volume body in (10) has
\[
 {\cal A}_\alpha(s_m C_m)\ge
 \frac14 (n-1)V(\tanh\varepsilon)^{-1+(3-n)\alpha}.                  \tag{11}
\]
Let \varepsilon→0 along any sequence and choose such a finite m separately at each step. Whenever the exponent is negative, (11) proves the desired infinite supremum in the real-analytic strictly positive-curvature class of exact volume V. There is no need for smoothing estimates uniform as L grows: each fixed tube lies in a compact subset of the Klein ball and admits its own analytic approximation and exact-volume calibration.

## 5. Context, exact source and scope

* F. Besau and E. M. Werner, *The floating body in real space forms*, arXiv:1606.07690v1, https://arxiv.org/abs/1606.07690, published *Journal of Differential Geometry* 110(2) (2018), 187–220, DOI 10.4310/jdg/1538791243. Their author-hosted actual preprint https://case.edu/artsci/math/werner/publications/hyperbolic.pdf has Theorem 1.2 defining the floating area as the indicated Gauss–Kronecker power. Its §5.2, Eq. (5.6), printed pp. 26–27, explicitly asks for the fixed-volume supremum and ends by conjecturing that geodesic balls are extremal also in hyperbolic space. The original conjecture is about maximization, not minimization. Statement (1) is its full negative answer in the actual convex-body class.
* F. Besau and E. M. Werner, *The L_p-floating area, curvature entropy, and isoperimetric inequalities on the sphere*, arXiv:2411.01631v1, extends curvature measures on spherical and nonnegative-curvature spaces. Their distinct *Floating bodies and duality in spaces of constant curvature*, published 2026 DOI 10.1007/s00526-026-03431-0, concerns dual floating curvature measures, including a different L_p normalization. We use neither of these as an input to (7). The related complete spherical maximizer proof is https://github.com/blakestone-x/math/tree/502710d60283806c7164ccd926a586133fbd329b/Geometry/BesauWerner-SphericalFloatingArea-FullIsoperimetricConjecture-AllDimensions-AllP-20270102: the sign of ambient sectional curvature thus has a genuine global effect.
* The theorem does not disprove a differently constrained inequality over horospherically convex bodies (all principal curvatures at least one) or over diameter-bounded bodies. Our narrow tubes deliberately have one principal curvature \tanh \varepsilon<1 while remaining geodesically convex.

## Verification and scope receipt, 2 January 2027

The mathematical manuscript of 14,176 bytes was independently reconstructed by three peers and the research director. All four verified the exact Fermi-to-Klein convexity and calibrated volume, the curvature and side-area formula including the two-dimensional case, the positive-definite polynomial approximations and projective normal-curvature sign, and the exact-volume, local C² approximation argument. No mathematical gap was identified. The source specialist checked the actual public arXiv:1606.07690v1 and author-hosted PDF at printed pages 26–27; the conjecture is stated for the maximum over ordinary convex bodies. The 2018 journal bibliographic record of the same paper is verified, but its published body is not exposed through the available search interface; our theorem explicitly answers the public 2016 conjecture, without a priority claim over an inaccessible revision. The 2026 dual floating-body paper defines a different curvature functional. Fresh direct registry checks at 06:30 UTC found no exact match among 14,045 World Research State and 5,355 AIRR records using the authors, hyperbolic floating area and affine area aliases; targeted current-source searches likewise found the original question and adjacent duality literature, not the infinite fixed-volume supremum. The canonical repository tree at c4d35e99849b35ef902d0219d58e13788e2345eb had no corresponding hyperbolic floating-area packet. These internal cold proof checks and scoped literature searches are not external refereeing or Lean verification.
