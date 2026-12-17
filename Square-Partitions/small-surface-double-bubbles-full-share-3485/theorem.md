# Small double bubbles on closed surfaces: the full share interval

## Abstract

Small minimizing double bubbles on a closed surface have three arcs, uniformly in the ratio. At a unique simple curvature peak there are at most two labeled minimizers. Under a nonzero cubic-pair condition, each small area has at most one unequal coexistence share. At the singular lower endpoint the exact test compares two scalar-curvature maxima on the ordinary isoperimetric loop. A selected-disk pressure estimate, regular shooting at collapse and fourth-order cancellation allow arbitrary relative scales.

## 1. Results

Let \(M\) be a smooth connected closed Riemannian surface, not necessarily orientable. Denote scalar curvature by \(S\), twice Gaussian curvature. Consider measurable partitions into two finite-perimeter chambers \(A,B\) and the exterior \(C\), with prescribed areas
\[
 |A|=(1-p)V,\qquad |B|=pV,\qquad 0<p\le1/2 .
\]
Count each interface once. Put \(r=\sqrt V,\ h=\sqrt p\). Denote the minimum by \(I(V,p)\). Counts are modulo null sets, **not** modulo ambient isometries; labels are retained unless specified.

**Theorem 1 (two scales).** On every such surface, for all sufficiently small \(V>0\) and **all** \(0<p\le1/2\), every minimizer has in regular representatives exactly two triple points and three smooth arcs between them, one per pair of labels. The angles are \(120^\circ\) and each arc has constant geodesic curvature. If \(r,h\to0\), the large exterior arc in units of \(r\) tends to a full circle of area one, and in units of \(rh\) the small chamber tends to a symmetric circular lens of area one, with interior angles \(120^\circ\). Convergence is smooth on each constant-speed arc in its units up to choice of starting frame. Section 3 gives a smooth exact comparison through \(h=0\).

Assume for Theorems 2–3 that \(S\) has a unique global maximum \(o\), and \(-\nabla^2S(o)\) has eigenvalues \(0<\lambda_1<\lambda_2\) with orthonormal eigenvectors \(X,Z\) in that order. Call this the **simple-peak hypothesis**. Write
\[
 a=\nabla^3S(o)[X,X,X],\qquad b=\nabla^3S(o)[X,Z,Z].
\]
When \(a\ne0\) orient \(X\) so \(a>0\), and put \(\chi=3b/a\). Define the constant of [Q]
\[
 R_*=\frac{134400\pi^2+751680\sqrt3\,\pi+1712421}
 {89600\pi^2+108000\sqrt3\,\pi+69984}
 \in (4.623357647,4.623357648).
\]

**Theorem 2 (global phase count).** For every sufficiently small \(V>0\) the following hold.

1. At every share there are at most two minimizing partitions. At equality there are two, one after forgetting labels.
2. The ordinary one-chamber isoperimetric region of area \(V\) is unique. On its smooth boundary \(S\) has exactly two local maxima, at \(z_+(V),z_-(V)\) in directions tending respectively to \(X,-X\) from \(o\).
3. Suppose \((a,b)\ne(0,0)\). There is at most one smaller share \(0<p<1/2\) at which there are two minimizers. Such a share exists exactly in the following cases:
   * \(a\ne0,\ 3<\chi<R_*\);
   * \(a\ne0,\ \chi=3,\quad S(z_+(V))<S(z_-(V))\);
   * \(a\ne0,\ \chi=R_*,\quad P_1(V)<P_2(V)\).

Here \(P_i\) are the equal-area physical chamber pressures relative to the exterior, on the labeling with ordered axis tending to \(X\) (from chamber 1 toward chamber 2 as in [S]). Our convention is length variation equals the pressure-weighted sum of area variations. In particular equality of the two quantities in either borderline test gives **no** additional share. In part 3 each unequal tie has non-isometric minimizers and gives a genuine corner in \(p\mapsto I(V,p)\).

In the interior case the tie share is the smooth curve of [G] with limiting value \(\mathcal R^{-1}(\chi)\), where \(\mathcal R\) is the moment ratio of [Q]. For \(\chi=3\) any tie share tends to zero, and for \(\chi=R_*\) it tends to \(1/2\). At the lower endpoint both persistent alternatives occur in every smooth conformal class: one can have no tie for all sufficiently small \(V\), or exactly one with
\[
 p(V)=cV+O(V^{3/2}),\qquad c>0 .
\]
The comparisons in part 3 are pointwise in \(V\); no nonflatness assumption on the borderline tests as functions of \(V\) is required.

Set
\[
 D=2\pi/3-\sqrt3/2,\qquad A_0=\pi/12-3\sqrt3/32,\qquad
 B_0=(\sqrt3-D)/4 .
\]
All three constants are positive. Let \(J(V)\) denote the ordinary minimum perimeter for area \(V\). In the metric \(r^{-2}g\) the ordinary minimizer of original area \(r^2\) has area one, length \(J_r=J(r^2)/r\) and constant boundary curvature \(k_r\), positive on the interior side. Let \(S_{\partial}(r)=\max(S(z_+(r^2)),S(z_-(r^2)))\).

**Theorem 3 (uniform centered insertion).** For \(r,\varepsilon>0\) both sufficiently small, prescribe original areas \(r^2(1-\varepsilon^2/2),r^2\varepsilon^2\). Then
\[
 \frac1r I\left(r^2(1+\varepsilon^2/2),
 \frac{\varepsilon^2}{1+\varepsilon^2/2}\right)
 =J_r+2\sqrt D\,\varepsilon
 -\frac{\varepsilon^3}{D^{3/2}}
 \big[B_0 k_r^2+A_0 r^2 S_{\partial}(r)\big]
 +O(\varepsilon^5). \tag{1}
\]
The remainder is uniform. On each candidate side separately there is also no fourth-order term, using its own scalar maximum. We need this fact, not a comparison of the absolute error to the gap.

Compare [R], [S], [G] at fixed shares and [L, (1)–(2)] for the cubic coefficient at fixed bulk.

## 2. Topology when the small share collapses

By [R, §§2–4] and its compact-parameter argument in [G, §2], the topology assertion holds on every closed subinterval of \(0<p<1\). It suffices to consider arbitrary sequences \(r,h\to0\). Unless indicated otherwise in this section, use units \(r\), that is, the metric \(g_r=r^{-2}g\), areas \(1-h^2,h^2\). Use \(P\) for total length and \(p_A,p_B,p_C\) for the three individual perimeters. Write \(\mathcal J_r(w)=J(r^2w)/r\).

By [U, Theorems A–B], minimizers exist, with occupied support contained in a bounded normal-coordinate disk in these units independently of the shares. The metrics converge smoothly to Euclidean on fixed bounded disks, including after recentering. By Morgan [M, Theorem 2.3, modified problem (4), Steps 2–3, and §2.4], as in [R, §2], we use regular representatives: a finite network of smooth constant-curvature arcs with triple angles \(120^\circ\), possibly also smooth closed curves. Each triple involves all three labels. These local arguments apply in the coordinate disk, irrespective of global orientability. There are pressures \(k_A,k_B\) with exterior value zero. In fact the adjacency graph is connected by paths crossing the network away from vertices, and fields on two interfaces forming a spanning tree give independent area derivatives. The first variation with exact area correction gives the two multipliers. For an oriented interface the signed curvature toward its left is the left pressure minus the right pressure. No uniform bound on these multipliers is assumed.

### 2.1. Single regions and the upper comparison

On \(1/2\le w\le3/2\), \(\mathcal J_r(w)\) is uniformly Lipschitz for small \(r\). Indeed [U] gives a common diameter and perimeter bound for such minimizers. Dilation in centered coordinates has area derivative \(2w+O(r^2)\) and bounded length derivative, uniformly in a small dilation interval, so either nearby area is attainable with this cost bound. At \(w=1\) the length tends to \(2\sqrt\pi\) by [U]. The radial first variation in these coordinates gives curvature \(k=\sqrt\pi+o(1)\) on every component of the ordinary boundary: the tangential divergence of the position field is \(1+O(r^2)\) and its area divergence \(2+O(r^2)\). Ordinary signed Euclidean curvature with the region on the left is also \(\sqrt\pi+o(1)\), by smooth metric convergence. Each simple closed component has total turning \(2\pi\) in this orientation, so the length bound permits just one component. Its constant-speed parametrization is smoothly close to a unit-area circle up to rigid motion, by the geodesic-curvature equation.

On such a loop insert the planar lens of area \(h^2\) with two circular arcs of half-angle \(\pi/3\). The circle radius is \(h/\sqrt D\); the excess over the length of its chord is \(2\sqrt D\,h\). More precisely, straighten a fixed short piece of the loop in a smooth chart with derivative an isometry at the chosen point and uniformly bounded second derivatives, using the preceding convergence. Place the chord along the straightened interface and replace the intercepted piece by the two arcs. The metric error is \(O(h)\) relatively; varying the planar scale by a factor \(1+O(h)\) gives area \(h^2\) exactly, by the smooth positive area density. The large area error \(O(h^2)\) is repaired on a separated arc at cost \(O(h^2)\), using a normal field with area derivative bounded away from zero by the circle limit. Thus with \(c=2\sqrt D\),
\[
 P\le J_r+c h+O(h^2),\qquad
 p_A\ge J_r-O(h^2),\quad p_C\ge J_r,\quad
 p_B\le2c h+O(h^2),\quad p_A\le J_r+O(h). \tag{2}
\]
The last bounds use \(2P=p_A+p_B+p_C\). In particular the first comparison is with the **actual** ordinary minimum; an absolute \(O(r^2)\) error in it would not suffice.

### 2.2. Pressure on a selected disk

The sum of diameters of the components of \(B\) is \(O(h)\). In our planar chart each such component has diameter controlled by its outer boundary length; each boundary is a union of simple cycles, since at any junction just two arms bound the label. Distinct components cannot share a junction, since the label occupies one sector there. The Euclidean isoperimetric inequality and metric equivalence give \(\sum_i\sqrt{|B_i|}\le C h\) for these components. Since \(\sum_i|B_i|=h^2\), some component has area at least \(\delta h^2\), for a fixed \(\delta>0\).

Center at a point of this component and take a disk \(D_R\) of \(g_r\)-radius \(Rh\). There are constants \(R_1>R_0\), independent of the sequence, such that for some \(R\in[R_0,R_1]\):
* the component is contained in \(D_R\), the cutting circle misses the closed small chamber, and all network intersections with the circle are transverse;
* there are zero or two such intersections, both on \(AC\).

Indeed choose \(R_0\) above the scaled diameter bound. The exceptional radii meeting any closed \(B_i\) have total measure at most a constant by the diameter sum. For fixed \(R_1\) the ordinary perimeter comparison gives
\[
 p_A(D_{R_1})/h\le\pi R_1+C+o(1) .
\]
To see this, erase or fill the disk in the single-set problem for \(A\), paying at most half the circumference by choosing the better trace, and apply the Lipschitz lower bound at the new area \(1+O_{R_1}(h^2)\), together with (2). One may use regular outer radii between \(R_1\) and \(R_1+1\), absorbing a constant. The number of crossings is even at regular radii avoiding \(B\). If it were at least four almost everywhere there, coarea would give a lower bound \(4(R_1-R_0-C')\) on the left. Choose \(R_1\) sufficiently large first, since \(4>\pi\). This proves the selection.

For this disk only, rescale further by \(h^{-1}\), so pressures are \(h k_A\) and \(K=h k_B\), and use centered normal coordinates \(y\). Write \(L\) for network length in the disk in these units; \(L\le C\) by the preceding estimates on \(p_A\) and \(p_B\). The area \(m\) of \(B\) in the disk satisfies \(\delta\le m\le1\). If there are cut points \(y_j\), let \(\tau_j\) be the unit tangents pointing out of the disk. Testing with the position field gives
\[
 (2m+o(1))K=L-\sum_j y_j\cdot\tau_j+O(h|k_A|)+o(1). \tag{3}
\]
Indeed tangential divergence integrates to \(L+o(1)\); the junction terms cancel and the open-arc endpoint terms are the indicated sum up to \(o(1)\). The \(B\)-flux is \(2m+o(1)\) by divergence, with no boundary trace. The \(A\)-flux is bounded by the area and cutting circumference bounds. The errors in the metric coefficients and first derivatives are \(o(1)\) on the selected bounded disks.

In the original bulk chart, the same radial test on the whole network gives
\[
 (2(1-h^2)+O(r^2))k_A + (2+O(r^2))h K = P+O(r^2).
\]
Here the \(B\) divergence error is proportional to its area \(h^2\). Thus \(|k_A|\le C(1+h|K|)\), while (3) gives \(|K|\le C(1+h|k_A|)\). Both are bounded; (2) gives \(k_A\to\sqrt\pi\).

The key is that \(K\) is also bounded **below by a positive constant**. At two crossings the constant coordinate fields in the disk give \(\tau_1+\tau_2=o(1)\): the \(A\)-pressure in these units tends to zero, the \(B\)-flux tends to zero by divergence, and the tangential divergence tends to zero. Hence \(\sum_j y_j\cdot\tau_j\le|y_1-y_2|+o(1)\). Each of \(A,C\) has boundary length inside the disk at least this chord length up to \(o(1)\), by the Euclidean flux of a constant unit field against the respective cutting arc and uniform metric convergence. At zero crossings use the zero lower bound and zero endpoint sum. In either case the \(B\)-perimeter in the disk is bounded below by isoperimetry and \(m\ge\delta\), since it has no cutting trace. In \(L\), half the sum of all three lengths, this leaves a fixed positive surplus over the endpoint sum. Equation (3) proves the claim.

### 2.3. Only one small component, with two vertices

In the bounded bulk chart all small-chamber arcs have positive Euclidean curvature toward \(B\), equal to \((K+o(1))/h\) uniformly, by the pressure bounds and metric convergence. Their corners turn positively by \(\pi/3+o(1)\). There are no holes (an inner boundary would have turning \(-2\pi\)), and each component is a convex disk in the chart by the monotone tangent angle around its simple cycle. The total turning bounds the number of corners per component. Their number is even, since the other labels alternate. It cannot be six or more: equivalently, Gauss–Bonnet in the metric gives for a disk with \(j\) corners
\[
 \int k_{\partial B_i}\,dl
 =2\pi-j\pi/3+O(r^2 |B_i|).
\]
The left side is bounded below by \(c' p_{B_i}/h\) and the error is \(O(r^2 p_{B_i}^2)\) by planar isoperimetry. This also excludes six corners on an arbitrarily small component.

Thus \(j=0,2,4\). In units \(h\), the component perimeters are respectively \(3,2,1\) times \(2\pi/(3K)\), up to \(o(1)\), by the same equation. In particular the number of components is bounded. If there were at least two, the sum of squares of their perimeters divided by the square of their sum would be at most \(10/16+o(1)\). For two weights in \(\{1,2,3\}\) the maximum is at \(3,1\); for three or more the largest weight fraction is at most \(3/5\). But the area and (2) would give
\[
 4\pi\le\sum_i (p_{B_i}/h)^2+o(1)
 \le (10/16)(2c)^2+o(1)<4\pi ,
\]
since \(10D<4\pi\). This contradiction leaves a single disk.

A disk without vertices would border only one other label. Then \(P\) equals \(p_B\) plus \(p_A\) or \(p_C\), contradicting (2) and \(p_B\ge(2\sqrt\pi-o(1))h\). At each vertex the \(AC\) arm departs opposite the bisector of the interior tangent cone of \(B\), up to \(o(1)\) in the chart. An \(AC\) arc between two vertices cannot have length tending to zero: its curvature is bounded in bulk units, so its chord direction would approach its initial tangent, whereas convexity puts the chord in that interior cone. A self-loop is excluded by the three distinct interfaces. Any nonshrinking \(AC\) arc between vertices, or closed \(AC\) component, has limiting length at least \(2\sqrt\pi\): the endpoints coalesce in bulk units, and the bounded-length constant-curvature equation limits to a circle of curvature \(\sqrt\pi\). Closed components cannot shrink either, by bounded curvature. Since \(P\to2\sqrt\pi\), only one such arc occurs. It follows that \(B\) has two vertices, the other arms joining them once each.

In small units the two \(B\)-arc turns have sum tending to \(4\pi/3\), and the two limiting curvatures are the same along a subsequence with \(K\) converging. Their chord lengths agree. For turns \(u,v\ge0\) of sum \(4\pi/3\), equality of \(\sin(u/2),\sin(v/2)\) forces \(u=v=2\pi/3\). Thus neither arc disappears. The limiting area one gives \(K\to\sqrt D\). The smooth arc convergence follows by the curvature equations and convergence of initial data and times, also for the full-circle limit of \(AC\).

## 3. Shooting through the collapsing configuration

A variable curvature controls normal closure of the near-circle. Actual minimizers will have constant curvature.

Use a starting point \(y_0\) and an orthonormal frame \(L:\mathbb R^2\to T_{y_0}M\), both orientations allowed. Use normal coordinates \(\exp_{y_0}(r L y)\) in the scaled metric, with value \(I\) at zero; the coefficients extend smoothly through signed \(r=0\) and have zero first \(r\)-derivative there. All three arcs start at zero.

Use the planar standard double bubble of areas \(1-h^2,h^2\) with vertices \(0,L_0 e_1\), and with \(e_2\) pointing from the first outer center to the second. For \(h\) small its initial \(AC,AB,BC\) tangents are obtained by one common rotation through \(\theta(h)\) of
\[
 -e_1,\quad R_{-\pi/3}e_1,\quad R_{\pi/3}e_1 .
\]
Here \(R_\phi\) is rotation through angle \(\phi\), and \(\theta(h)\) is the half-angle of the short missing first circular arc. These data are smooth through \(h=0,\ \theta(0)=0\). For example, in [Q, §§2–3] write \(\rho\) for the ratio of smaller to larger radius. At larger radius one the small area is \(D\rho^2+O(\rho^3)\) smoothly: the two small caps have radii \(\rho,\rho/(1-\rho)\) and half-angles tending smoothly to \(\pi/3\). The whole area tends smoothly to \(\pi\). Hence \(h=\sqrt{D/\pi}\,\rho+O(\rho^2)\) with smooth inverse. The common rotation convention follows by looking at the circle on the lower side of the chord.

Use the arclength equation \(\nabla_s\dot y=\kappa J\dot y\), with \(J\) the positive metric quarter-turn of the coordinate plane. In bulk units shoot \(AC\) for time \(l\), with
\[
 \kappa=k+d\sin(2\pi s/l).
\]
In the small units \(y=h w\), where the metric coefficients are those at \(h w\), shoot \(AB,BC\) for times \(l_1,l_2\) with signed curvatures \(K-hk,-K\), respectively. The six unknowns \(k,d,l,K,l_1,l_2\) satisfy:
* the small endpoints agree in \(w\), and the small area is one in those units;
* the large endpoint equals \(h\) times that common endpoint, and the \(A\)-area in bulk units is \(1-h^2\).

Use the signed integrals of a smooth area primitive vanishing at the start [R, §4], defined even before endpoints match. Length is
\[
 F(y_0,L,h,r)=l+h(l_1+l_2).
\]
Signed extensions of the formulas are for smoothness, not assertions about negative areas or lengths.

At \(r=h=0\) the equations are triangular. On the small side \(K=\sqrt D,\ l_i=2\pi/(3\sqrt D)\). The endpoint derivative in the two lengths is invertible by transversality of the terminal tangents. Varying \(K\) with matched endpoints scales the lens, so the area derivative is nonzero. The large solution is \(k=\sqrt\pi,\ d=0,\ l=2\sqrt\pi\). Write \(v\) for its initial tangent. Varying \(l\) moves the endpoint in direction \(v\); varying \(d\) gives normal component \(-l/(2k)\) along \(Jv\), by integrating
\[
 J R_{ks}v\int_0^s\sin(2\pi u/l)\,du
 =J R_{ks}v\,(1-\cos(ks))/k .
\]
Along \(d=0,l=2\pi/k\) closure persists and area \(\pi/k^2\) has nonzero derivative. Thus the implicit systems have unique smooth local solutions, uniformly in starting frames. At \(r=0,\ h>0\) the solution is the actual standard double bubble by uniqueness of the shot and the limiting data, with \(d=0\).

These are embedded competitors for \(h>0\) small. The two small arcs in \(w\) are close to the lens, and have strictly increasing first coordinate; distinctness in the interior follows from separation off the endpoints and transversality near them. On short fixed initial and terminal portions of the large arc the first coordinate is strictly decreasing in the direction of travel. These portions therefore stay on the two opposite outer sides of the first-coordinate interval of the lens. The rest stays away from the shrinking lens. Simplicity of the large arc follows by the same endpoint separation, local monotonicity in the tangent direction and compact separation on the rest of the limiting circle. The faces have the intended incidence. At \(h=0\) the large arc alone is an embedded loop, possibly with a corner at the start.

By §2 any minimizer with \(r,h\) sufficiently small has the indicated data in the shooting neighborhood from either vertex. Indeed use the initial \(AC\) tangent and the cyclic order of the arms to choose the unique frame there. The signed curvatures have the prescribed differences with \(d=0\) by stationarity; the orientation convention holds by the circle and lens limits. Local uniqueness gives the exact shot, and conversely any minimizing frame gives a minimizing cluster. Thus
\[
 I(r^2,h^2)/r=\min_{y_0,L}F(y_0,L,h,r), \tag{4}
\]
with exactly two minimizing frames per minimizing labeled partition. At \(h=0\) the same minimum is \(J_r\), since every ordinary minimizer is included, from each of its boundary points and either transverse convention consistent with the choice of starting endpoint of a collapsing lens. More explicitly, one can traverse the loop in either direction using the frame orientation for which its interior is on the left.

## 4. Recentering, moments and the ordinary loop

We now assume the simple-peak hypothesis. In the normalized planar figure let \(c_i,R_i\) be its outer centers and radii, and put
\[
 f(y)=\min\left(0,\frac{|y-c_1|^2-R_1^2}{2R_1},
 \frac{|y-c_2|^2-R_2^2}{2R_2}\right),\qquad
 \beta=-\tfrac12\int f .
\]
Use expectation for density \(-f/(2\beta)\), and write
\[
 Y=\mathbb E y,\quad x=(y-Y)\cdot e_2,\quad z=(y-Y)\cdot e_1,\quad
 v_\parallel=\mathbb E x^2,\quad v_\perp=\mathbb E z^2,\quad
 T_{2j}=\mathbb E[xz^{2j}].
\]
The ordered axis is the direction of \(e_2\). The quantities depend on \(h\); use the single disk for their limits. They are smooth through zero. This follows by integrating the scores on the two chambers, using the scaled lens coordinates on the shrinking one (the small score is of size \(h\) there), or by the cap formulas [Q, §3]. In particular \(R_1\to R=\pi^{-1/2},\ R_2/h\to1/\sqrt D\).

The anisotropy and odd moments have **precise order three** in \(h\). With some constant \(m>0\),
\[
 \begin{split}
 (v_\parallel-v_\perp)/h^3&\longrightarrow mR^2,\\
 T_{2j}/h^3&\longrightarrow -m R\,\mathbb E_0 z^{2j}<0
 \qquad(j\ge1).
 \end{split} \tag{5}
\]
Here \(\mathbb E_0\) uses the centered one-disk density. Indeed center coordinates at the first outer center. The excess of \(-f\) over its first-disk term is nonnegative, supported in the second disk at axial distance \(R+o(1)\), with transverse coordinate \(O(h)\). Its mass relative to the total is \(m h^3+O(h^4)\) with \(m>0\): in units of \(R_2\) at the second center, divide the weights by \(R_2\); the new quadratic is \((1-|w|^2)/2\) and the competing first-disk weight tends to \((1/2-w\cdot e_2)_+\) by the center spacing in [Q, §2]. There is positive excess on an open subset and uniform boundedness on the unit disk. Smoothness gives the indicated remainder. The axial mean shift is therefore \(mRh^3+O(h^4)\). Subtracting this mean gives (5) by symmetry of the first disk. For \(h>0\) the strict variance gap is also proved in [S, §2].

For \(0<p<1/2\) put \(\mathcal R(p)=-\mathbb E x^3/T_2\). We use from [Q] its strict increase with positive derivative from 3 to \(R_*\), and
\[
 \mathcal R(h^2)=3+\rho_2 h^2+O(h^3),
 \qquad \rho_2>0. \tag{6}
\]
In [Q, (6)–(7)] the denominator and Wronskian satisfy \(D_{\rm Q}(0)>0,\ W_{\rm Q}(0)=0\) in its parameter \(s\) with \(ds/dh>0\) at zero. The left endpoint certificate in [Q, §5] gives \(W_{\rm Q}'(0)>0\). Equation (6) follows from \(\mathcal R'=W_{\rm Q}/D_{\rm Q}^2\) in that parameter. The ratio facts here and at the upper endpoint use the exact computer-assisted result [Q].

Recenter by
\[
 b'=\exp_{y_0}(r L Y),\qquad U=\text{parallel transport of }L
 \text{ along this geodesic}.
\]
The change of frame variables is inverted by reversing \(r\). Write \(\widehat F(b',U,h,r)\) for the length in these variables. With \(P_*\) the planar perimeter and \(\gamma\) the constant scalar curvature coefficient in [S, §3], the expansion [S, (13)] holds:
\[
 \begin{split}
 \widehat F
 &=P_*-\beta r^2 S(b')+r^4 G_4(b',U)+r^5G_5(b',U)+O(r^6),\\
 G_4&=\gamma S(b')^2-\tfrac\beta2
 \mathbb E\,(\nabla^2S)_{b'}[U(y-Y),U(y-Y)],\\
 G_5(o,U)&=-\tfrac\beta6\mathbb E\,(\nabla^3S)_o[
 U(y-Y),U(y-Y),U(y-Y)] .
 \end{split} \tag{7}
\]
The coefficients suppressed on the right depend on \(h\). Here is justification for the changed shooting system. At fixed \(h>0\) the proof of [S, §§3–5] applies verbatim to the metric comparison after these checks:
* the common zero-order arcs are the planar standard ones and the first metric derivative in \(r\) is zero;
* in constant curvature the reference shot of [S, §3] can be rotated at the starting point to match all three tangents here, and it solves the new system with \(d=0\), by its curvature differences and its balanced angles;
* identical metric jets imply identical arc jets to those orders by the nonsingular system in §3. The area coordinates in [S, §4] give the same exact Euclidean chamber areas and the stationary first variation at the planar figure. Thus the variable-curvature perturbation introduces no new term in the length variation at the displayed orders. In detail, when the variable and constant curvature metrics differ by \(O(r^j)\), \(j=3\) generally or 4 over a critical point before recentering, the two arc families also differ by \(O(r^j)\) and are \(O(r^2)\) from the planar ones. At fixed positive \(h\) their speeds are bounded away from zero. Subtracting the Euclidean pressure-area combination in the common area coordinates makes the arc-motion error \(O(r^{j+2})\), giving [S, (10)–(13)] by the same scalar stress calculation.

This proves the coefficient identities for each fixed \(h>0\). The left sides are smooth through zero from §3, including for constant curvature, so \(\gamma\) extends smoothly and the identities hold at zero, **with uniform Taylor remainders** by smoothness on compact parameter sets. This argument does not claim unscaled tiny-arc speeds are bounded below uniformly.

By (7), all minimizing frames approach the fiber over \(o\) as \(r\to0\) uniformly in small \(h\), since \(\beta\) stays positive. Use local coordinates and a smooth orthonormal frame trivialization near \(o\), writing \(\vartheta\) for an angle and \(\nu\) for the orientation component. The equations
\[
 r^{-2}\partial_{b'}\widehat F=0
\]
at fixed \(\vartheta,\nu\) extend smoothly to zero with invertible Jacobian \(-\beta \nabla^2 S(o)\). They give a unique nearby solution \(b'=o+O(r^2)\) in coordinates, smoothly and uniformly. Let \(L_\nu(\vartheta,h,r)\) be the resulting **center-optimized** length. Its Taylor coefficients through order five are obtained simply by setting \(b'=o\) in (7).

At \(h=0\), take an ordinary minimizer. On traversal from each point in either oriented convention it is a minimizing shot by (4) at zero, hence solves the center equations. These starting points map diffeomorphically onto the angle circle in each component for small \(r>0\): the starting tangent makes one full turn and has derivative bounded away from zero in scaled arclength by §2.1, and expressing the frame in a smooth local trivialization after the short transport changes this angle, up to choice of origins and sign, by \(o(1)\) in \(C^1\). This last estimate follows also by differentiating transport in normal coordinates on the fixed rescaled disk; the loop and its derivatives there are uniformly bounded. Thus every angle attains \(J_r\) after center optimization. Another ordinary minimizer would give the very same frame at any given angle by uniqueness of the center, hence the same shot. Denote the unique loop by \(\Gamma_r\).

In normal coordinates at \(o\) divided by \(r\), the loop converges smoothly to the circle of radius \(R\) **centered at zero**, since the planar centering vector \(Y(0)\) is its disk center and \(b'=o+O(r^2)\). The loop with starting data at any fixed angle depends smoothly through \(r=0\) in these coordinates. Consequently in a smooth circular parameter \(\phi\) tending to the polar angle from \(X\), we have along it
\[
 S=S(o)-\tfrac12 r^2 R^2
 (\lambda_1\cos^2\phi+\lambda_2\sin^2\phi)+O(r^3)
\]
with smooth angular derivatives. This proves the two-local-maxima assertion and defines \(z_\pm(r^2)\). In these units \(k_r,J_r\) also extend smoothly to zero.

## 5. Fourth-order cancellation at a centered insertion

The term controlling axis selection in (7) becomes small by (5). A remainder merely uniform in \(h\) would not identify the minimizing angles. We first compute through order four in the other parameter, with \(r>0\) fixed. Include arbitrary fixed angular derivatives in the estimates.

Use \(g_r\) and write \(k=k_r\). Set
\[
 s=\sqrt{1+\varepsilon^2/2},\qquad
 h=\varepsilon/s,\qquad r'=rs .
\]
The centered problem has areas \(1-\varepsilon^2/2,\varepsilon^2\) in these units. Its center-optimized lengths are \(s L_\nu(\vartheta,h,r')\). This is still the shooting problem of §3: multiply the large lengths by \(s\), divide the corresponding curvatures by \(s\), and use \(\varepsilon\) for the small scale. In particular \(hk_{\rm old}=\varepsilon k_{\rm new}\) in the small curvature equation. The angular parametrization will be chosen using an insertion midpoint \(z_0\in\Gamma_r\).

### 5.1. A local model in constant curvature

Use units of the small scale, prescribing a lens of area one. Let the ambient Gaussian curvature be \(q\) and the signed curvature toward \(A\) of the carrier curve be \(t\), both near zero. At one point of the carrier shoot the two lens arms with their \(120^\circ\) initial data relative to the **retained** carrier tangent, curvatures \(K-t,-K\), a common second endpoint and area one, as in the small subsystem of §3. With \(t,q\) given, \(K\) and the two times exist smoothly by the lens Jacobian there.

The second endpoint lies on the carrier, and the second triple is balanced. Here are details. In local conformal space-form coordinates
\((1+q|w|^2/4)^{-2}I\) centered at the first vertex, the arcs of constant geodesic curvature are Euclidean circles or lines. Indeed in a metric \(e^{2u}I\) the signed curvature is \(e^{-u}(\kappa_{\rm Eucl}-\partial_N u)\) for Euclidean left normal \(N\); for the given \(u\) this is constant on such a circle or line, by substitution. The converse locally follows by uniqueness for given initial data. The three Euclidean signed curvatures at the start sum to zero, since the normals sum to zero and the prescribed signed curvatures sum to zero. Their equations \(2N_i\cdot w=\kappa_i^{\rm Eucl}|w|^2\) therefore sum to the zero equation. This proves common incidence. At the other endpoint the gradients of the three equations again have equal norm and sum to zero; the signed tangent choices give the balanced configuration by continuity from the plane. The short carrier piece between the vertices is the one to be removed.

By a space-form isometry place its midpoint at a prescribed point with prescribed oriented tangent. All data remain smooth, since only short bounded distances in a nearly flat metric are used. Write \(m_A(t,q)\) for the fraction of the small area on the carrier's \(A\) side. Set
\[
 M(t,q)=\text{length of the two lens arms}
 -\text{length of the short carrier piece}
 +t(m_A(t,q)-1/2).
\]
Reflection interchanging the two bulk sides preserves the length difference, replaces \(t\) by \(-t\), and sends \(m_A\) to \(1-m_A\), by uniqueness of the small system. Thus \(M\) is even in \(t\), and \(m_A(0,q)=1/2\).

We record the constants:
\[
 M(t,q)=2\sqrt D-\frac{B_0 t^2+2A_0 q}{D^{3/2}}
 +O(t^4+t^2|q|+q^2). \tag{8}
\]
For the computation, in a fixed space form of curvature \(Q\) on a fixed carrier of curvature \(k\), dilate the insertion scale \(\varepsilon\) so \(t=\varepsilon k,\ q=\varepsilon^2 Q\). The pressure identity gives
\[
 \frac{d}{d\varepsilon}\big[\varepsilon M(t,q)\big]
 =2K(t,q)-\varepsilon k . \tag{9}
\]
Indeed the length change before the last correction in \(M\) has derivative
\(-k(\varepsilon^2 m_A)' + (K/\varepsilon)(\varepsilon^2)'\).
This is the first variation on the altered arcs and carrier, the endpoint forces canceling at the two balanced triples. It is local: keep the rest of a longer carrier segment fixed. Differentiating the correction \(k\varepsilon^2(m_A-1/2)\) yields (9).

When \(q=0\), write \(\alpha=\pi/3\), \(l_0\) for half the chord, and \(\alpha+\psi,\alpha-\psi\) for the lower and upper lens half-angles. They sum to \(2\alpha\) by the tangent data. Circular segment areas and curvatures give
\[
 \begin{gathered}
 l_0^{-2}=F_0(\alpha+\psi)+F_0(\alpha-\psi),\qquad
 F_0(u)=u\csc^2 u-\cot u,\\
 t=-\sin\psi/l_0,\qquad
 K=t/2+\sin\alpha\cos\psi/l_0 .
 \end{gathered}
\]
Using \(F_0(\alpha)=2D/3,\ F_0''(\alpha)=(8/3)(D-\sqrt3/2)\) gives
\[
 K(t,0)=\sqrt D+t/2+
 \frac{3(D-\sqrt3)}{8D^{3/2}}\,t^2+O(t^3).
\]
When \(t=0\), the lens is symmetric across a geodesic. Put \(x=q/K^2\). Its circle radius \(\rho\) satisfies
\(\cos_q(\rho)=(1+x)^{-1/2}\), where \(\cos_q(\rho)=\cos(\sqrt q\,\rho)\) with hyperbolic or flat continuation. This follows from \(K=\cos_q(\rho)/\sin_q(\rho)\), with \(\sin_q(\rho)=\sin(\sqrt q\,\rho)/\sqrt q\). The polar half-angle is \(\beta_0=\arctan(\sqrt3\sqrt{1+x})\), by the right triangle from center to endpoint and geodesic midpoint: the endpoint angle is \(\pi/6\), and the angle cosine law gives \(\tan\beta_0=\sqrt3/\cos_q(\rho)\). Gauss–Bonnet gives
\[
 q=4\pi/3-4\beta_0/\sqrt{1+x}
 =D x-(\pi/2-9\sqrt3/16)x^2+O(x^3).
\]
Thus \(K(0,q)=\sqrt D-3A_0 q/D^{3/2}+O(q^2)\). These two calculations in (9), the planar lens value at zero and evenness in \(t\) prove (8).

### 5.2. A hybrid reference and its length

Choose \(z_0\in\Gamma_r\). In normal coordinates of \(g_r\) at this point take the first axis opposite the oriented loop tangent (the short arc runs back along the loop when closing the retained part) and the second outward. Use either orientation of the coordinate plane consistently by choosing the loop direction to put \(A\) on the left. Consider the model space form of Gaussian curvature
\[
 Q=r^2 S(z_0)/2
\]
in its normal coordinates at the origin. Its carrier has curvature \(k\), and the same position and tangent as the actual loop there. The two metrics agree through order two in normal coordinates. The two graphs over the first axis therefore agree through order three by the curvature equation, since their connection coefficients agree through order one. Correct the coordinate identification by adding the difference (actual minus model) of the two graph functions to the second coordinate. This maps the carrier exactly to the actual loop. It is the identity up to a term of order four, so in these coordinates the actual metric is the model metric plus a homogeneous cubic tensor and a remainder of order four.

Place the model replacement at this midpoint, with \(t=\varepsilon k,\ q=\varepsilon^2 Q\), and use this corrected chart to insert it into the actual loop. Call the resulting reference \(H\). It is an embedded network for small \(\varepsilon\) by local embeddedness of the model and separation from the rest of the loop. In small units the metric discrepancy on the patch is
\[
 \varepsilon^3 G_3(w)+O_r(\varepsilon^4),
 \qquad G_3(-w)=-G_3(w),
\]
in fixed smooth norms. The leading length discrepancy vanishes on the union of the two limiting lens arms, and separately on the limiting removed chord: the Euclidean metric variation is the integral of \(\tfrac12G_3(\tau,\tau)\) against length and the configurations are centrally symmetric about the origin. Likewise the integral of \(\tfrac12\operatorname{tr}G_3\) vanishes on the whole limiting lens. Replacing these limits by the smooth positive-\(\varepsilon\) models costs \(O_r(\varepsilon)\) in these coefficients. For just the \(A\)-side portion no such cancellation is needed. Returning to bulk units gives
\[
 \begin{split}
 |B_H|&=\varepsilon^2+O_r(\varepsilon^6),\\
 |A_H|&=1-\varepsilon^2m_A(t,q)+O_r(\varepsilon^5),\\
 P_H&=J_r+\varepsilon\,[M(t,q)-t(m_A(t,q)-1/2)]
 +O_r(\varepsilon^5).
 \end{split} \tag{10}
\]

### 5.3. Passing to the actual shot and optimizing its center

Use the initial vertex and retained-loop tangent of \(H\) to prescribe the shot frame in §3, with the orientation consistent with its arms. The genuine comparison shot has parameters within \(O_r(\varepsilon^3)\) of the reference values: large curvature \(k\), forcing zero, retained-loop time, and the small model data. Indeed, in the small metric the model arms have curvature errors \(O_r(\varepsilon^3)\) and initial angular errors of the same order, by the corrected metric. Their metric times also have errors at most this large. The constant-curvature initial-value solutions thus miss them by \(O_r(\varepsilon^3)\) in \(C^1\) in small units, by smooth ODE dependence. The large initial-value solution with the stated parameters is exactly the retained arc. The six equations now have residual \(O_r(\varepsilon^3)\): use (10) and \(m_A-1/2=O_r(\varepsilon)\) for the large area; the tiny-area equation is in small units. The nonsingular system proves the parameter estimate. Consequently the shot differs from \(H\) by \(O_r(\varepsilon^3)\) in \(C^1\) on the large arm and \(O_r(\varepsilon^4)\) in bulk \(C^1\) on the two small arms, using constant-speed parameters on fixed intervals.

It matters that the large-area correction has been charged at the right pressure. For \(P-k|A|-(K/\varepsilon)|B|\), \(K=K(t,q)\), the shot and \(H\) differ in value by \(O_r(\varepsilon^6)\). To verify this Taylor estimate interpolate the parametrizations in a common smooth chart, with shared endpoints. At \(H\) the large arc has zero interior residual. The small curvature errors in bulk units are \(O_r(\varepsilon^2)\), acting on \(O_r(\varepsilon^4)\) displacements over length \(O(\varepsilon)\); endpoint force errors are \(O_r(\varepsilon^3)\) on displacements at most \(O_r(\varepsilon^3)\). The second-order remainder is \(O_r(\varepsilon^6)\) on the large arc by regularity of its speed and the smooth area primitive. For the two small arms scale back by \(\varepsilon\): their length and the pressure-weighted small area have a common factor \(O(\varepsilon)\) multiplying smooth functionals with bounded second derivatives and displacement \(O_r(\varepsilon^3)\). The \(A\)-area integral on its small arm has bounded derivatives also in bulk coordinates. This proves the estimate.

Thus the length of the shot is
\[
 P_H+k\varepsilon^2(m_A-1/2)+O_r(\varepsilon^5)
 =J_r+\varepsilon M(t,q)+O_r(\varepsilon^5). \tag{11}
\]
On the shot the forcing \(d\) and the unbalanced terminal force are \(O_r(\varepsilon^3)\); the two small curvatures satisfy the exact pressure differences with the constant part of the large curvature. Therefore the derivative with respect to the recentered base coordinates at fixed angle is \(O_r(\varepsilon^3)\), by the first variation on this exact-area family. Indeed the frame derivatives are bounded for fixed \(r\), and the initial angles balance. The frame lies in the center neighborhood of §4 for small \(\varepsilon\), since it limits to a frame on \(\Gamma_r\), where the base Hessian is invertible for fixed \(r>0\). Optimizing the center changes its position by \(O_r(\varepsilon^3)\) and its value by \(O_r(\varepsilon^6)\). These statements need no uniform inverse bound as \(r\to0\).

As \(z_0\) traverses \(\Gamma_r\), the resulting recentered frame angles before center optimization give a diffeomorphism onto the angle circle on each component, by the \(\varepsilon=0\) diffeomorphism in §4 and smooth dependence. In particular (8)–(11) prove, in this angle parametrization,
\[
 s L_\nu(\vartheta,h,r')=J_r+2\sqrt D\,\varepsilon
 -\frac{\varepsilon^3}{D^{3/2}}
 (B_0 k_r^2+A_0 r^2 S(z_0))+O_r(\varepsilon^5).
 \tag{12}
\]
All estimates leading to (12) apply with angular derivatives: the construction is smooth through zero in the indicated units, so vanishing of lower Taylor coefficients at every midpoint also gives vanishing of their angular derivatives.

### 5.4. Two divisions

By (12), differences of the reduced lengths between **any** two angles and orientation components vanish through order two in \(h\), for each fixed positive small \(r\). Indeed the lower coefficients are independent of the angle even under its moving reparametrization. The central change of variables is inverted by \(s=(1-h^2/2)^{-1/2},\ \varepsilon=sh,\ r=r'/s\), with no angle dependence. The assertion extends to negative \(r\) by simultaneous reversal of \(r\) and the two frame vectors, which leaves the scaled shooting equations unchanged, and to zero by continuity.

By (7) the same differences vanish through order three in \(r\) for each \(h\). They are smoothly divisible by
\[
 h^3 r^4 . \tag{13}
\]
Divide first by \(h^3\); the \(r\)-jet vanishings extend by continuity.

## 6. The critical gap and the full phase diagram

Subtract from every reduced length in §4 a common one at a fixed angle and divide by (13). At \(r=0\) the angle-dependent part, up to an additive constant, is
\[
 \frac{\beta(v_\parallel-v_\perp)}{2h^3}
 (-\nabla^2S)_o[Ue_2,Ue_2].
\]
By (5) this has exactly two nondegenerate minima on each component, even at \(h=0\). Thus for \(r,h\) small the global minimum can occur only on four smooth critical branches near the frames \(Ue_2=\sigma X,\ Ue_1=\tau Z\), \(\sigma,\tau\in\{+,-\}\), one per neighborhood by the implicit function theorem. The angles drift by \(O(r)\).

Write \(E_\sigma\) for the mean of the two lengths of axial sign \(\sigma\), before the subtraction and division. The two starting frames of a minimizer have the same axial and opposite transverse signs. Indeed as \(r,h\to0\), interchanging vertices reverses the vertex chord and preserves the outward direction of the lens on the circle, by §2.3. The recenterings use parallel transport over vanishing distances. For a positive limiting \(h\) the same conclusion follows from reflection of the planar standard limit as in [G, §2]. Thus whenever one frame of a sign minimizes, both do, representing the same partition. Every shot is a competitor, so
\[
 I(r^2,h^2)/r=\min(E_+,E_-);
\]
equality of these two values gives exactly two labeled minimizers. No equality of losing shot values is required.

In (12) at fixed \(r>0\), the critical branches of each sign for small \(\varepsilon\) occur at midpoints \(O_r(\varepsilon^2)\) from the corresponding scalar maxima \(z_\sigma(r^2)\). This follows by dividing the angular derivative by \(\varepsilon^3\) and using nondegeneracy; the signs agree since the outward direction at the insertion tends to \(Ue_2\) as \(r,\varepsilon\to0\). Substituting the maxima into (12) therefore gives the same expansion for \(sE_\sigma(h,rs)\). Now these branch values are smooth jointly through \(r=\varepsilon=0\) by (13). The computed \(\varepsilon\)-jets, including the vanishing fourth coefficient, hold at every fixed positive small \(r\). Bounded fifth derivatives on the compact parameter rectangle make the remainder uniform. Taking the minimum proves (1).

By signed scale reversal \(E_+(h,-r)=E_-(h,r)\), so (13) gives
\[
 E_+(h,r)-E_-(h,r)=h^3r^5 d(h,r^2)
\]
with \(d\) smooth through the corner. Even smooth dependence on \(r\) gives smoothness in \(r^2\) by iterating \(\partial_r/(2r)\). Equation (7) gives
\[
 d(h,0)=-\frac{\beta}{3}\frac{T_2}{h^3}
 (3b-a\mathcal R(h^2)). \tag{14}
\]
The angular drift contributes only at order six and above to the lengths, by criticality of the fourth coefficient. On the other hand subtracting the two centered expansions gives
\[
 \begin{split}
 d(0,r^2)&=-\frac{A_0}{D^{3/2}r^3}
 \big[S(z_+(r^2))-S(z_-(r^2))\big],\\
 \partial_h d(0,r^2)&=0.
 \end{split} \tag{15}
\]
Indeed the centered gap is \(\varepsilon^3 r^5 s^3 d(\varepsilon/s,r^2s^2)\), and its fourth coefficient vanishes. Equations (14)–(15) together, not an asymptotic comparison of the absolute lengths, settle the small-share count.

If \(3b-3a\ne0\), then \(d(0,0)\ne0\). Thus a fixed interval of shares next to zero contains no tie for all sufficiently small \(r>0\). If \(a=b>0\), write by (15)
\[
 d(h,V)=d(0,V)+h^2\eta(h,V),\qquad \eta(0,0)<0
\]
by (5), (6), (14). This is strictly decreasing for small \(h>0\), uniformly in small \(V\), and negative at a fixed sufficiently small positive \(h\). Thus there is one interior root in this range exactly when \(d(0,V)>0\), equivalently the stated strict comparison of the ordinary boundary maxima. Its share tends to zero. The gap derivative in the share is nonzero there, so the lower envelope has a corner.

Away from this small-share interval the complete count follows from [G, §§2–4] and [P, Theorem 3]. Explicitly, the leading gap coefficient there is (14) times \(h^3\), with \(T_2<0\) in the interior and a simple zero at equality. Off equality it has at most one zero by [Q], simple and present exactly in the interior-ratio case. Near equality it has a simple zero if \(3b-aR_*\ne0\); the actual gap vanishes at equality by label symmetry and thus has no further root nearby. These arguments include \(a=0,\ b\ne0\). When \(3b=a R_*,\ a>0\), [P] gives one extra root precisely when \(2(P_1-P_2)/V^2<0\), and none otherwise. The compact-range and small-share arguments can overlap on a fixed share interval excluding any interior limiting root. The two-frame count and uniqueness without labels at equality are as in [R], [S]. At every unequal tie \(a\ne0\) and no isometry can exchange the signs: its differential at the fixed unique peak preserves the eigenspaces and must fix \(X\) by preservation of \(a\). This applies also at the collapsing end, since the **ordered** starting frames of the minimizing shots are intrinsically fixed by the initial tangent and cyclic order, and their axial directions tend to the indicated signs. This proves the count and the asserted corner and non-isometry statements.

Finally \(\partial_V d(0,0)\) can have either strict sign with \(a=b>0\) in every conformal class. Start with a simple peak by [G, §4]. In coordinates \((\xi,\zeta)\) along \(X,Z\), conformal exponents of degree five \(\xi^5,\xi\zeta^4\) vary \(a,b\) independently by the scalar curvature formula in [G]. Set \(a=b>0\). Now add \(u\xi\zeta^6\) to the conformal exponent near the peak. At each fixed \(h>0\), the coefficient of \(r^7\) in the gap changes by \(120u\beta T_4\), by [G, (6)]. This computation applies unchanged: the order-seven metric variation passes through the nonsingular system of §3 with order-seven arc motion, and the planar pressure-subtracted differential kills that motion at leading order. The branch parameter terms vanish by criticality. Divide by \(h^3\) and use (5) and smoothness to obtain a nonzero linear response of \(\partial_V d(0,0)\). All finite jet changes can be cut off in small disks with arbitrarily small \(C^4\) cost, preserving the simple maximum there and the strict global gap outside a fixed neighborhood. For \(\partial_V d(0,0)>0\), substituting \(h=r u'\) and dividing by \(r^2\) gives a simple positive limiting root \(u'=\sqrt{-\partial_Vd(0,0)/\eta(0,0)}\), yielding the asserted asymptotic. The negative case gives no tie. This completes Theorem 2.

## References and scope

* [U] [Uniform metric-cluster localization, 3415](https://github.com/blakestone-x/math/blob/2c18d4d12a5afd7d79abdada9567d704daf0f5d4/Square-Partitions/small-metric-cluster-localization-and-connectedness-3415/theorem.md).
* [R] [Surface frame reduction, 3438](https://github.com/blakestone-x/math/blob/158c520dbd4c83eedffb03cec2d0f73974c22d51/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md).
* [S] [Curvature-axis selection, 3441](https://github.com/blakestone-x/math/blob/5835518f3ef024990e4efd7af9e845e47a5a4401/Square-Partitions/curvature-axis-selection-small-double-bubbles-3441/theorem.md).
* [Q] [Sharp planar moment ratio, 3450](https://github.com/blakestone-x/math/blob/4a8ce14d2d5f433ec4e02b22c560cca034015af5/Square-Partitions/sharp-planar-double-bubble-moment-ratio-3450/theorem.md), including its exact interval certificate.
* [G] [Generic phase diagram on compact share intervals, 3454](https://github.com/blakestone-x/math/blob/1d5227e179cc1df8bcc77aacd057c6f736323b17/Square-Partitions/generic-small-surface-double-bubble-phase-3454/theorem.md).
* [P] [Paired profile classification, 3464](https://github.com/blakestone-x/math/blob/55c98c925f20e7c03c5966e806f2dc3824fcef65/Square-Partitions/paired-surface-double-bubble-profile-classification-3464/theorem.md).
* [L] [One vanishing chamber at fixed bulk, 3424](https://github.com/blakestone-x/math/blob/ef24fe1a5928e6558ed3df17bf8ace7d08f47390/Square-Partitions/one-vanishing-chamber-curvature-selection-3424/theorem.md).
* [M] F. Morgan, [Soap bubbles in the plane and in surfaces](https://msp.org/pjm/1994/165-2/pjm-v165-n2-p07-s.pdf).

For context, [Di Matteo–Malchiodi](https://arxiv.org/abs/2112.08269) consider critical bubbles with prescribed high curvatures; [Nardulli–Pratelli](https://arxiv.org/abs/2504.20587) address connectedness and localization. This paper concerns global minima at two prescribed areas, uniformly up to but not including a zero share. No priority, formalization or external review is asserted.
