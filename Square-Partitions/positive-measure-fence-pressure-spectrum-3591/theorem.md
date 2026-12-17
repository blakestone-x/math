# Any nonround planar counterexample maximizer needs a continuum of fence pressures

**Theorem.** Fix \(0<a<|K|/2\), and suppose \(K\) is a local maximizer among equal-area planar convex bodies of the relative profile at area \(a\). Let \(\mathcal P\) be the set of unsigned curvatures of its minimizing one-arc interfaces, with a segment counted as zero. If \(\mathcal P\) has Lebesgue measure zero, then either \(K\) is a disk or \(I_K(a)<I_{D}(a)\) for the equal-area disk \(D\). In particular any nonround maximizing competitor that ties or beats the disk must have a positive-measure set of pressures, as well as a genuine interior kink of its volume profile. This rules out a finite or countable collection of different pressures, not just a single pressure. It does not rule out a continuum.

The structural inputs from [3528, exact theorem](https://github.com/blakestone-x/math/blob/7d11605ea1b04a04f911441451b2f61eabfec353/Square-Partitions/convex-relative-extremizer-regularity-3528/theorem.md) are: \(K\) is \(C^{1,1}\); every exposed boundary point is an endpoint of a minimizing one-arc interface; these interfaces form a compact family; each is a proper orthogonal cap or segment, with nonnegative curvature \(k\) and \(kL<\pi\) for the common free length \(L=I_K(a)\). All usages below concern these one-arc minimizers, not an assertion that other minimizers cannot exist. Uniquely exposed points here mean points whose supporting face in the unique outward normal is a singleton; this agrees with exposure because the wall is \(C^1\).

## 1. Curved contacts: the pressure varies locally Lipschitzly

Orient the wall counterclockwise by arclength \(s\), let \(p=\gamma(s)\), \(T=T(s)\) be its unit tangent and let \(J\) rotate by \(\pi/2\). A positive-curvature oriented starting cap is
\[
 E_{p,T,k}=K\cap\{F_{p,T,k}(x)>0\},\qquad F_{p,T,k}(x)=T\cdot(x-p)-\tfrac{k}{2}|x-p|^2 .
\]
The ending-cap orientation uses \(-T\) instead. At \(k=0\) this is the corresponding half-plane. For fixed \(p,T\) caps are nested in \(k\). At any realized cap choose a small interior rectangle in \(K\) about an interior fence point other than \(p\). On a suitably oriented rectangle, \(\partial_{x_1}F\) is bounded above and below by positive constants, and all nearby level-zero graphs remain inside a smaller part of it for a fixed transverse interval. Also \(|x-p|^2/2\) is bounded below there. For two \(k\)'s sufficiently close and the same nearby \(p,T\), the roots in each such section differ by at least a fixed constant times their difference, by the mean value theorem. Hence the cap area decreases by at least a fixed constant times the change in \(k\), uniformly near the realized cap. This gives uniqueness of the radius at the required area for each orientation, even as a comparison with distant \(k\)'s by nesting.

On a fixed disk containing \(K\), variation of \(p,T\) changes \(F\) uniformly by at most \(C(|\Delta p|+|\Delta T|)\) for the bounded \(k\)'s here. Also \(|\nabla_x F|^2=1-2kF\), so a sufficiently narrow band \(|F|\le\delta\) has area \(O(\delta)\) in that disk by coarea: the levels are circles/lines, and their intersections with a disk of radius \(D\) have length bounded by a multiple of \(D\), uniformly. For circles of radius at most \(2D\) use their full circumference; larger circles intersect in at most one minor arc with chord at most \(2D\), hence length at most \(\pi D\). This proves the requisite Lipschitz bound for the area as a function of \(p,T\). Compactness of the minimizing arc family and uniqueness in the given orientation imply continuous \(k(s)\) on each orientation's contact set, including any positive-pressure point under consideration. Combining the area bounds, and Lipschitzness of \(p,T\), gives local Lipschitzness of \(k(s)\) there. The curved contact sets and their local pieces are Borel by compactness and the orientation formulas. Apply the one-dimensional area formula to any local real-valued Lipschitz extension of \(k\). Since the contact range is Lebesgue-null, its derivative vanishes for almost every \(s\) in the contact set. One may use countably many local neighborhoods covering all positive-pressure contacts.

At the first endpoint \(p\) of a curved cap and its last endpoint \(q\), in counterclockwise order along the wall part of the cap, the wall tangent turning angle is \(\theta=\pi-kL\in(0,\pi)\), by the two right angles and the cap boundary turning theorem. With \(R=1/k\), both tangents pass through the center and the two circle-radius vectors give
\[
 q=p+R(T_p+T_q),\qquad T_q=\operatorname{Rot}_{\theta}T_p.
\]
(The direction \(T_p\) enters the disk and the direction \(T_q\) exits, fixing signs.) Differentiate the explicit Lipschitz formula for \(q\), using a local Lipschitz extension of \(k\) with \(k'=0\) at almost every contact. At a non-isolated contact point of differentiability, a sequence of nearby contacts forces the derivative \(q'\) to be tangent to the \(C^1\) wall at \(q\), because the images are on the wall. Isolated points are countable and irrelevant. Projection onto \(JT_q\) gives
\[
 0=-\sin\theta+R\kappa_p(1+\cos\theta),\qquad
 \kappa_p=k\cot(kL/2).
\]
The same equation holds at an ending contact: write the partner as \(q=p-R(T_p+T_q)\) with \(T_q=\operatorname{Rot}_{-\theta}T_p\) and project again. This uses only tangent differentiability at the moving endpoint and the other endpoint wall being \(C^1\).

For completeness the calculation without imposing \(k'=0\) gives the exact contact relation
\[
 \kappa_p=k\cot(kL/2)\pm\psi(k)k',\qquad
 \psi(k)=\frac{kL-\sin(kL)}{k(1-\cos(kL))},
\]
with plus at the start and minus at the end (and \(\psi(k)\to L/3\) at zero). This follows by differentiating \(R=1/k\) and \(\theta=\pi-kL\) in the same projection, without assuming an open contact interval. It provides an explicit differential condition for the remaining varying-pressure case.

## 2. Straight contacts: derivative of the fixed side area

For a straight cap with moving endpoint \(p\), the partner is \(q=p+LJT_p\) and \(T_q=-T_p\). At a contact, write \(t\) for the partner's arclength in a local wall chart. Extend \(t\) locally Lipschitzly off the contact set using the arclength coordinate of the local \(C^1\) graph composed with the explicit ambient formula \(q=p+LJT_p\): use tangent projection to the graph and then its arclength. When \(q\) lies on the wall the coordinate is exact. Define \(Q=\gamma(t)\) for this extension. At an accumulation contact where derivatives exist, the derivative of \(Q\) agrees with that of the explicit partner formula, as the two coincide along contacts, so \(Q'=(1-L\kappa_p)T_p\). The oriented counterclockwise side of the segment has area
\[
 A(s)=\frac12\int_s^{t(s)}\gamma(u)\times T(u)\,du+\tfrac12 Q(s)\times p(s),
\]
choosing the continuous arc lift from \(p\) to \(Q\). Here \(\times\) is the signed planar cross product. At contacts this volume is one of \(a,|K|-a\). Continuity and \(a<|K|/2\) make the value constant along all sufficiently nearby contacts. Its derivative therefore vanishes at every differentiable accumulation contact. Differentiation at those points gives
\[
 0=\tfrac12(q-p)\times(Q'+p')=-\tfrac L2(2-L\kappa_p).
\]
Thus the wall curvature is \(2/L\) almost everywhere on straight contacts as well. No regularity of the contact set or pointwise second variation at both endpoints is needed.

## 3. Largest wall curvature from least pressure; comparison

Let \(k_*=\min\mathcal P\), attained by compactness. The function \(k\cot(kL/2)\) decreases for \(0<k<\pi/L\) and has limit \(2/L\) at zero: the derivative of \(t\cot t\) has the sign of \(\sin t\cos t-t<0\). Write \(\kappa_*=k_*\cot(k_*L/2)\) with this continuous convention, and \(R_*=1/\kappa_*\). By (3528) every exposed point is in one of the three orientation contact sets above. The remaining points lie in straight faces, whose interiors have zero curvature and whose endpoints are countable. The preceding a.e. equations give \(0\le\kappa\le\kappa_*\) almost everywhere on the wall.

Here is a direct parallel-set argument, avoiding regularity of the inner body. Set \(z(s)=\gamma(s)+R_*JT(s)\); then \(z'=(1-R_*\kappa)T\) a.e., a nonnegative scalar multiple of the wall tangent. For each \(s_0\), the vector \(-JT(s_0)\) supports the closed image \(z\) at \(z(s_0)\). In fact \((z(s)-z(s_0))\cdot(-JT(s_0))\) is the integral of the nonnegative speed coefficient times minus the sine of the nondecreasing tangent-angle difference. This integrand is nonpositive until the turn reaches \(\pi\), nonnegative afterwards, and has total integral zero by periodicity; every partial integral is nonpositive. Taking \(M\) as the convex hull of the image gives \(h_M=h_K-R_*\) in every direction, hence \(K=M+D_{R_*}\). Its area is at least \(\pi R_*^2\), strictly unless \(M\) is a point (any nontrivial segment in \(M\) adds positive area).

If \(k_*>0\), choose a minimizing cap of that curvature, with wall travel \(p\to q\) and tangent turn \(\theta=\pi-k_*L<\pi\). Its chord is \((T_p+T_q)/k_*\), which equals \(R_*\int_{\arg T_p}^{\arg T_q}T(\xi)\,d\xi\) by \(R_*=\tan(k_*L/2)/k_*=1/[k_*\tan(\theta/2)]\). It follows that
\[
 \int_{p}^{q}(1-R_*\kappa(s))T(s)\,ds=0
\]
(using the chain rule for the wall tangent angle). All tangent directions here lie in an angle of width \(<\pi\); projection onto the central tangent forces \(1-R_*\kappa=0\) a.e. on this wall piece, an exact radius-\(R_*\) circular arc. Thus the minimizing cap has the same area and length as the ordinary orthogonal disk cap in \(D_{R_*}\), with \(a<\pi R_*^2/2\).

If \(k_*=0\), choose a straight minimizing chord. Orthogonality at both endpoints forces these to be opposite support points with support distance \(L\) in the direction of the chord. Since \(K=M+D_{L/2}\), \(M\) has zero width in that direction. It is a segment or a point. In the former case \(K\) is a stadium. For \(a\le\pi(L/2)^2/2\) use the ordinary radius-\(L/2\) disk cap at one circular end (its wall portion lies wholly in that semicircular end). For larger \(a\le|K|/2\), a translated straight chord perpendicular to the segment gives \(I_K(a)\le L\): the exact-area parallel sweep has length at most the width \(L\).

Finally the disk fence at fixed positive area \(a\) strictly increases with radius so long as the area remains at most half. Write \(I_{D_R}(a)=R f(a/R^2)\). The derivative is \(f(s)-2s f'(s)>0\), since the unit disk fence curvature is \(f'(s)\) by the explicit orthogonal-arc formula, and its cap has strictly less area than the sector cut by its two endpoint tangent rays, so \(2s f'(s)<f(s)\) (also clear at half). See [Andrews–Bryan, Proposition 1](https://maths-people.anu.edu.au/~andrews/CSF_IP.pdf) for the exact disk formula, or 3528 §1 for the sector argument. This establishes strict comparison whenever \(M\) is nontrivial and the relevant cap is circular; in the stadium larger-area branch use in addition monotonicity of the disk profile up to half, to bound it below by its value at the half-area of \(D_{L/2}\), strictly greater than \(L\).

The pressure null criterion now implies the theorem. At any differentiability point of \(a\mapsto I_K(a)\), all active pressures coincide: use a local exact volume repair of either sign on the interior of each minimizing arc to obtain \(I_K(a+t)\le I_K(a)+kt+O(t^2)\). Thus a counterexample extremizer must also be at a nondifferentiability point (the profile is concave by the cited Ritoré–Vernadakis result as in 3528). Countability of kink areas for any fixed body does **not** solve the conjecture, since the maximizing body may change with \(a\). A positive-measure pressure spectrum is a necessary condition, with no claim yet that it is impossible. Wang–Wang (https://arxiv.org/abs/2104.04954) proved fixed smooth endpoint comparisons, four-vertex two-axis cases and smooth circle perturbations, not this conditional intermediate-share restriction. No priority or external review claim.
