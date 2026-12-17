# Small double bubbles on closed surfaces: an exact frame-bundle reduction

## Abstract

Fix any positive area ratio. On any smooth closed Riemannian surface, every sufficiently small minimizing double bubble consists of three arcs joining two triple points. After scaling to fixed areas the arcs, parametrized at constant speed, differ by \(O(r^2)\) in every fixed smooth norm from their Euclidean standard counterparts, where \(r\) is the square root of the total occupied area. We give an exact smooth reduction of the minimum to the three-dimensional orthonormal frame bundle. The proof excludes even a collapsing pair of extra triple points by a length argument, then shoots three curves with independently adjustable curvatures. The comparison family need not impose stationarity at its second vertex.

## 1. Precise statement

Let \(M\) be a connected smooth compact Riemannian surface without boundary. Let \(p_1,p_2>0\), \(p_1+p_2=1\), be fixed. Write \(I_M(r^2p)\) for the least length separating two finite-perimeter chambers and the exterior, with prescribed finite areas \(r^2p_1,r^2p_2\). Competitors are partitions modulo null sets and the cost is half the sum of the three chamber perimeters. Write \(\mathcal F M\) for the bundle of all orthonormal frames \(A:\mathbb R^2\to T_aM\), both orientations allowed.

Normalize a Euclidean standard double bubble \(B\) of areas \(p\) by placing its two vertices at \(0,L_0 e_1\), \(L_0>0\), and choosing the second coordinate direction \(e_2\) from the first outer circle center toward the second. Call the three interfaces \(01,12,20\), with \(0\) exterior. Parametrize each arc **from** \(0\) **to** \(L_0e_1\) at constant speed on \([0,1]\). Let their initial unit tangents be \(v_l\), where \(l\) is the unordered label pair, and write \(P_*=P(B)\).

**Theorem.** There exist \(r_0>0\) and a smooth function \(F(a,A,r)\) on \(\mathcal F M\times(-r_0,r_0)\), constructed by the finite shooting system in §4, such that for \(0<r<r_0\)
\[
              I_M(r^2p)=r\min_{(a,A)\in\mathcal F M} F(a,A,r).
                                                                    \tag{1}
\]
Each frame gives a genuine competitor supported in a normal disk, with length \(rF(a,A,r)\). Every minimizing partition has, in regular representatives, a theta network: exactly three smooth arcs joining two different vertices, each interface a single arc, meeting at \(120^\circ\) at both ends. It occurs for exactly two frames minimizing (1), one choice of initial vertex for each. Here the chambers remain labeled even at equal areas.

In the scaled normal coordinates \(x=\exp_a(rAy)\), the corresponding three constant-speed parametrizations for the scaled metric converge to the normalized parametrizations of \(B\) with error \(O(r^2)\) in every fixed \(C^k([0,1])\) norm. In fact the whole family in (1) has this estimate, smoothly in the frame parameters, and \(F=P_*+O(r^2)\). The constants and the smallness threshold may depend on the area ratio. No uniform assertion about a vanishing ratio is made.

## 2. Blowup, pressure and a length density bound

We use [L, Theorems A–B] with all tensions one. Minimizers exist; for small \(r\) each occupied support is connected and has diameter at most \(Cr\). Moreover
\[
                      r^{-1}I_M(r^2p)\longrightarrow P_* .
\]
The Euclidean minimum and the uniqueness of \(B\) up to rigid motions are the ordinary planar double-bubble theorem; see [MN, Theorem 1.13] with all three labels counted. We use the surface regularity of [M, Theorem 2.3, modified problem (4), Steps 2–3, and §2.4]: minimizing representatives have finite networks of smooth arcs of constant geodesic curvature, meeting in threes at \(120^\circ\), with possible smooth closed curves. The modified problem uses rectifiable current boundaries, with their union counted once, i.e. the BV perimeter convention here. In the small-volume setting all occupied boundaries lie in a single coordinate disk by [L], so the local use of currents and the volume-restoring variations in that argument require no global choice of orientation. Alternatively the argument in §3.1 gives the regular network directly by planar improved convergence, after which the constant-geodesic-curvature equation follows from the first variation on each open arc. At a triple point the three labels are distinct, since each pair of local sectors shares an edge.

Take any sequence of minimizers with \(r_j\downarrow0\) and use scaled normal coordinates at an occupied support point with any frame. They lie in a fixed bounded ball with room to spare. The scaled metric \(g_j\) converges smoothly to the Euclidean metric there. By BV compactness, after extraction, the clusters converge in measure to a Euclidean standard double bubble of areas \(p\), not yet necessarily normalized. Indeed lower semicontinuity and convergence of total lengths force equality in the Euclidean problem. Write \(B'\) for this limit and \(\Gamma\) for its network. The length measures \(\mu_j\) of the scaled networks converge weakly to ordinary length on \(\Gamma\): localized lower semicontinuity and equality of the total masses imply this, since the metric multipliers tend uniformly to one.

The scaled geodesic curvatures are uniformly bounded. Choose two smooth compactly supported vector fields near interior points of the \(01\) and \(02\) arcs of \(B'\), with nonzero normal flux there and supports missing the other arcs. Their two finite-chamber area derivative vectors form an invertible matrix at \(B'\), hence uniformly so for the scaled minimizers by convergence of the divergence integrals. Their length derivatives are bounded by the total lengths times uniform bounds on the covariant derivatives. Correcting any other infinitesimal variation by these two fields, using the implicit function theorem to preserve both areas exactly, gives Lagrange multipliers bounded independently of \(j\). Testing on the interior of any arc shows its signed geodesic curvature is, up to orientation, a difference of two of these pressures, with exterior pressure zero. Thus the bound holds on every arc. In our bounded rescaled coordinates this also bounds ordinary Euclidean curvature, by uniform metric equivalence and bounded Christoffel symbols.

Here is the local consequence needed below. For \(x_j\to x\) in the support ball and \(s_j\downarrow0\),
\[
  \limsup_j \frac{\mu_j(B^{g_j}_{s_j}(x_j))}{s_j}
       \le
 \begin{cases}
  0 & x\notin\Gamma,\\
  2 & x\text{ on a smooth arc interior of }\Gamma,\\
  3 & x\text{ a vertex of }\Gamma .
 \end{cases}                                                       \tag{2}
\]
For clarity, set \(d=d_{g_j}(x_j,\cdot)\) and \(L(s)=\mu_j(B^{g_j}_s(x_j))\). For all small radii there is a common constant \(C\) such that \(e^{Cs}L(s)/s\) is nondecreasing. To see this, \(d\nabla d\) is smooth at the center with covariant derivative \(I+O(d^2)\) in normal coordinates, uniformly for the rescaled metrics. Integrate its tangential divergence over the network inside a regular radius \(s\). Vertex contributions cancel by the angle condition, the integrated curvature term is at most \(CsL(s)\) in absolute value, and the endpoint sum at the cutting circle is \(s\sum|\partial_\tau d|\), at most \(s L'_a(s)\) by one-dimensional coarea. Here \(\tau\) is unit tangent and \(L'_a\) is the absolutely continuous derivative; the singular part of \(DL\) is nonnegative. This gives the monotonicity, increasing \(C\) as needed. Use a fixed small outer radius whose Euclidean circle carries no limiting mass, pass to the limit by weak convergence and smooth metric convergence, then let that radius decrease to zero. This proves (2).

In particular any sequence of network points limits only onto \(\Gamma\), since each has infinitesimal length density at least two in the radius convention of (2). Any limit of triple points is a triple point of \(\Gamma\), by the same observation with three. Conversely every point of \(\Gamma\) is approached by network points by weak convergence.

## 3. Ruling out a collapsing pair of vertices

Suppose two or more vertices approach a single limit vertex. Choose a closest pair \(P_j,Q_j\) among all distinct vertices, with distance \(d_j\to0\) for \(g_j\). All outgoing arcs can be followed for length \(d_j\) before another vertex can be reached. A self-loop at any vertex would use the same pair of labels there twice, which is impossible. After rescaling by \(d_j^{-1}\) at \(P_j\), with \(Q_j\) on the positive first axis, each bounded-length segment of the rescaled arcs differs by \(o(1)\) in \(C^1\) from its initial straight ray, by the curvature bound. We use these units for the following count.

The ball of radius \(6/5\) at \(P_j\) contains the three initial unit segments from \(P_j\), of total length three. Consider the initial half-unit segments from \(Q_j\). A segment can overlap a segment already counted only along an edge joining the two vertices of length at most \(3/2\); there are no intervening vertices on these initial portions. At most one such short joining edge is possible, since any such edge starts from \(P_j\) in direction \(e_1+o(1)\), and the angles are fixed.

* If there is such an edge, the two other rays at \(Q_j\) have dot product \(1/2+o(1)\) with \(e_1\). Each contributes a further \(8/25\) inside the ball, because
  \[
       1+8/25+(8/25)^2 < (6/5)^2.
  \]
* If there is no such edge, choose a ray at \(Q_j\) with limiting first component nonpositive (the three outgoing tangents sum to zero in the limit, after extraction). It contributes \(1/2\), since \(1+1/4<(6/5)^2\); the other two contribute at least \(19/100\) each by the triangle inequality.

In both cases the total exceeds \(3(6/5)\) by a fixed positive amount, contradicting (2) at radius \((6/5)d_j\). This excludes any such collapse.

Each of the two limit vertices must be approached by a vertex. Otherwise, on a subsequence a fixed neighborhood of it is vertex free. A network point converging to that vertex then lies on an arc extending a fixed positive distance in both directions in the neighborhood. By the curvature bound a subsequence of these subarcs converges in \(C^1\) to a regular arc through the vertex, contained in \(\Gamma\) by (2). This is impossible because none of the three outgoing tangent rays there are opposite. For closed curves one may parametrize periodically; equivalently, a regular closed curve with uniformly bounded Euclidean curvature and unit speed has length bounded below, since its tangent cannot turn enough to close on an arbitrarily short interval.

Consequently there are exactly two vertices for all large \(j\). There are no additional smooth closed curves: otherwise use the upper length bound, the preceding lower length bound and the curvature bound to extract a closed regular \(C^1\) limit in \(\Gamma\). Such a curve could not pass through a vertex, or close while lying in an open arc. The three arms at either vertex must therefore join the other vertex. They constitute one arc per label pair.

The three joining arcs converge separately in \(C^1\) after extraction and constant-speed parametrization. Their lengths are bounded above and bounded away from zero by the distinct limiting endpoints. Each limiting regular curve lies in \(\Gamma\) with no vertex in its interior, so it traverses one reference arc without reversal. The three together cover \(\Gamma\) by weak convergence, hence each reference arc occurs once. Labels agree by convergence in measure on the two sides of each interior subarc. In particular, normalizing at either initial vertex with first frame vector pointing toward the other vertex and second vector chosen for the prescribed cyclic order of labeled arcs gives precisely \(B\) in the limit. The reflection interchanging the endpoints of \(B\) preserves both labels, because its outer circles and middle circle or line have the common symmetry axis through the outer centers. Signed scaled curvatures converge as well: they are bounded constants along each parametrized arc, and passing to a subsequential limit in the constant-geodesic-curvature equation identifies them with the curvatures of \(B\). This sequential proof works for all sufficiently small minimizers, since an exceptional sequence would have just such a subsequence.

### 3.1. An alternative check using planar improved convergence

There is a second way to justify the topology and \(C^1\) conclusion. The point needing care is that Euclidean almost minimality as in [CLM, (1.15)] does not follow just by saying smooth metrics are close. We give the transfer.

After extraction work in one fixed smooth isothermal chart around the limit of the chosen support points. Center and dilate it at those points so the scaled metric reads \(\lambda_j^2 I\), with \(\lambda_j(0)=1\) and \(\lambda_j\to1\) smoothly on a fixed large ball containing the supports well inside. Extend the partitions by exterior. We have the same compactness and standard limit as in §2, up to a rigid motion. For notation take \(\mu_U\) to be the Euclidean perimeter measure counting interfaces once and \(d(U,W)\) to be half the sum of the three symmetric-difference areas.

For sufficiently small fixed ball radius \(s_0>0\), every competitor \(W\) agreeing with the scaled minimizer \(U\) outside a compact subset of a ball of radius \(s<s_0\) satisfies, for test balls meeting the occupied support,
\[
       \int \lambda_j\,d(\mu_U-\mu_W)\le C d(U,W).                \tag{3}
\]
Only the large chart is involved. Indeed choose **two** separated systems of two area-correcting fields as in §2 on disjoint subarcs of the two outer limit arcs. One system misses the test ball with room to spare. The two area errors for density \(\lambda_j^2\) are \(O(d(U,W))=O(s^2)\), uniformly correctable by flows of that system at parameter size \(O(d(U,W))\): the first derivatives are uniformly invertible and second derivatives uniformly bounded by differentiating the smooth change-of-variables formula. On the correcting supports \(W=U\), so the cost of correction is at most a constant times this parameter size by the uniform length bound. This proves (3) by exact minimality. The radius can be taken so small neither finite chamber can disappear in the ball.

To remove the weight, put \(h=1/\lambda_j\) and \(D=\frac12\sum_{i=0}^2|\chi_{U_i}-\chi_{W_i}|\). Use (3) on the competitor equal to \(W\) in \(\{h>t\}\) and \(U\) elsewhere. This agrees with \(U\) off the same compact change set. For a.e. \(t>0\) the original two measures do not charge the level and the BV gluing cost there is the integral of \(\lambda_j D\) in length measure, taking the usual precise representatives. Indeed almost every level is regular, and the exceptional sets of points without approximate values meet almost every level in length zero by coarea. Thus
\[
 \int_{\{h>t\}}\lambda_j\,d(\mu_U-\mu_W)
       \le C d(U,W)+\int_{\{h=t\}}\lambda_j D\,d\mathcal H^1 .
\]
Integrate from zero to \(\sup h\) in the large chart. The left is the unweighted perimeter difference; the last term becomes \(\int\lambda_j D|\nabla h|\), bounded by \(C d(U,W)\). For test balls disjoint from the occupied support the Euclidean comparison is automatic. Localizing back to each ball gives exactly [CLM, (1.15)–(1.16)] with common constants. The reference cluster is bounded and \(C^{2,1}\) in their sheetwise sense. Their Theorem 1.5 therefore gives \(C^1\)-close diffeomorphisms of the whole boundary preserving the singular set. This excludes hidden junctions as well. Passing back to scaled normal charts preserves this conclusion because after subsequences the coordinate changes converge smoothly to rigid motions on the bounded region.

## 4. An exact smooth shooting family

Write
\[
       g_{a,A,r}=r^{-2}(\exp_a(r A\,\cdot))^*g .
\]
On a fixed large coordinate ball this extends smoothly through \(r=0\), with \(g_{a,A,0}=I\) and \(\partial_r g_{a,A,r}|_{r=0}=0\): its entries are the normal-coordinate metric coefficients evaluated at \(ry\). Uniformity follows from compactness of \(\mathcal F M\). Denote by \(J_{a,A,r}\) the positive quarter-turn for this metric in the oriented coordinate plane.

For a scalar \(\theta\) near zero, shoot three arcs from \(0\) with initial unit directions \(R_\theta v_l\), where \(R_\theta\) is ordinary rotation. The metric at \(0\) is Euclidean. Use the equations in arclength \(s\),
\[
       \nabla_s\dot y_l=k_l J_{a,A,r}\dot y_l,\qquad
       y_l(0)=0,\qquad \dot y_l(0)=R_\theta v_l .
\]
The three constant signed curvatures \(k_l\) and three stopping lengths \(s_l>0\) are independent unknowns near those of \(B\). First solve the six endpoint equations
\[
                          y_l(s_l)=L e_1                           \tag{4}
\]
for these six unknowns as functions of \(L,\theta,a,A,r\), with \(L\) near \(L_0\). Smooth dependence of the curves up to and a little beyond the reference times follows from the ordinary differential equations. The endpoint Jacobian in each pair of unknowns is invertible at \(r=0\): varying length gives the terminal unit tangent, while varying curvature gives a vector whose component along the positive terminal normal is
\[
          \int_0^{s_l} t\cos(k_l(t-s_l))\,dt
          =\frac{1-\cos(k_l s_l)}{k_l^2}
\]
with limiting value \(s_l^2/2\) at \(k_l=0\). It is positive since the endpoints are distinct. This formula follows by differentiating the Euclidean velocity \(R_{k_lt+\theta}v_l\). The implicit function theorem proves the asserted local solution and uniqueness.

The resulting arcs are embedded and disjoint except for their common endpoints, with the reference chamber incidence. Indeed away from small endpoint neighborhoods use compact separation of distinct arcs and \(C^1\) stability of a regular embedding. Near either common endpoint, each arc is in its own narrow cone with strictly increasing projection away from the endpoint along its initial outgoing direction; this is preserved by sufficiently small \(C^1\) perturbations with common endpoints. The two bounded faces, labeled as in \(B\), have areas depending smoothly on the parameters: integrate the primitive
\[
       \left(\int_0^{y_1}\sqrt{\det g_{a,A,r}(t,y_2)}\,dt\right)dy_2
\]
around their oriented boundaries.

We show that at \(r=0\) the area Jacobian in \((L,\theta)\) is invertible. Let the outer circle centers and radii of \(B\) be \(c_i,R_i\). In our normalization \(c_1\cdot e_2<c_2\cdot e_2\) and the centers lie on the perpendicular bisector of the vertex chord. The standard Euclidean cells are the regions of strictly least score among
\[
        f_0=0,\qquad f_i(y)=\frac{|y-c_i|^2-R_i^2}{2R_i}
                          \quad (i=1,2).                        \tag{5}
\]
For instance [MN, Definitions 1.1, 1.4, Remark 1.6 and Corollary 10.3] give the spherical Voronoi representation. Under \(X=(2y,1-|y|^2)/(1+|y|^2)\), multiplying its affine scores by \((1+|y|^2)/2\) and subtracting the exterior score gives quadratics \(k_i|y|^2/2+b_i\cdot y+d_i\) satisfying \(|b_i|^2-2k_i d_i=1\) on each outer pair, so their gradient has length one on the respective circle. The sign is negative inside that disk on the chamber side, giving exactly (5). Coincident centers would give identical outer circles through the vertices, impossible at the prescribed angles.

The finite chamber centroids have distinct second coordinates. Reflect about the line through \(c_1\) perpendicular to \(e_2\): a point of chamber 1 on its higher side stays in chamber 1 upon reflection, because \(f_1\) is unchanged and \(f_2\) increases. Thus the centroid of chamber 1 has second coordinate at most \(c_1\cdot e_2\), and symmetrically that of chamber 2 is at least \(c_2\cdot e_2\).

Apply to the Euclidean cluster, near its compact occupied set, the two-parameter family
\[
        y\longmapsto e^u
        \frac{y+t|y|^2 e_2}{1+2t\, y\cdot e_2+t^2|y|^2}.
\]
For small \(u,t\) the maps are conformal and preserve generalized circles, being compositions of inversions, translation and dilation, smooth at \(0\). They fix the first vertex. Rotate the image back about \(0\) to place the other vertex on the positive first axis. Initial directions have all undergone one common rotation. The images are therefore in the family (4) by local uniqueness, with their signed curvatures and lengths close to the reference, including at a flat separating arc. The Euclidean area derivatives at zero, with columns \(u,t\), are
\[
                  \left(2p_i,\ -4\int_{B_i}y\cdot e_2\,dy\right),
                            \qquad i=1,2.
\]
For the second column take the divergence of \(|y|^2e_2-2(y\cdot e_2)y\); the final rotation does not affect area. The determinant is nonzero by the centroid separation. Factoring this Jacobian through \((L,\theta)\) proves the required rank.

We can thus solve the two remaining equations
\[
                        \mathrm{Area}_i=p_i,\qquad i=1,2        \tag{6}
\]
for \(L,\theta\). The reference root and both invertible Jacobians at \(r=0\) are the same at every frame. The local implicit-function solutions agree by uniqueness in a common small neighborhood of that root, with a common radius in \(r\), by compactness of the frame bundle. This gives the smooth global construction. All first \(r\)-derivatives at zero of the parameters and arcs vanish because the first metric derivative vanishes. In particular with \(s=s_l t,\ 0\le t\le1\), the claimed \(O(r^2)\) estimates follow by Taylor's theorem, in every fixed smooth norm, including derivatives in the frame variables.

## 5. Why the reduction is exact

Set \(F(a,A,r)=\sum_l s_l(a,A,r)\). For \(r>0\) small the scaled disk maps injectively into \(M\); (6) gives precisely the prescribed areas after multiplying by \(r^2\), and the length is \(rF\). No artificial boundary is created since the occupied region lies strictly inside the disk. No condition has been imposed on the angles at the terminal vertex or on the sum of the signed curvatures: the family is admissible, not assumed stationary.

Conversely, take any minimizing cluster, choose either vertex as \(a\), and choose \(A e_1\) to point along the unique short geodesic to the other vertex. Of the two possible choices of \(A e_2\), exactly one makes the cyclic order of the outgoing labeled interfaces agree with the reference. By §3 all normalized data are near the reference for sufficiently small \(r\), and the signs and common initial rotation lie in the chosen branch. The actual arcs have constant geodesic curvatures and solve (4)–(6), so by uniqueness they are precisely the constructed arcs. Every minimizing network is therefore attained, and the upper comparison by actual competitors gives (1). Conversely every frame attaining the minimum gives a minimizing partition. The only freedom in encoding a fixed labeled minimizer is the choice of its initial vertex, proving the exact two-to-one assertion. This does not by itself count the distinct global minimizers as the surface varies.

## References and scope

* [L] [Small clusters with metric surface tensions: a uniform Euclidean comparison and a sharp connectedness criterion](https://github.com/blakestone-x/math/blob/2c18d4d12a5afd7d79abdada9567d704daf0f5d4/Square-Partitions/small-metric-cluster-localization-and-connectedness-3415/theorem.md), SHA-256 4c0b1ee25b7779c1cd95f92330b74762803053dec23849b381015f3c470e6dda, Theorems A–B.
* [M] F. Morgan, [Soap bubbles in \(\mathbb R^2\) and in surfaces](https://msp.org/pjm/1994/165-2/pjm-v165-n2-p07-s.pdf), Theorem 2.3 and §2.4.
* [CLM] M. Cicalese, G. P. Leonardi and F. Maggi, [Improved convergence theorems for bubble clusters. I. The planar case](https://arxiv.org/pdf/1409.6652), (1.15)–(1.16) and Theorem 1.5.
* [MN] E. Milman and J. Neeman, [The Structure of Isoperimetric Bubbles on Euclidean Space and the Sphere](https://arxiv.org/pdf/2205.09102), Definitions 1.1 and 1.4, Remark 1.6, Corollary 10.3 and Theorem 1.13.
* [DM] G. Di Matteo and A. Malchiodi, [Double Bubbles with High Constant Mean Curvatures in Riemannian Manifolds](https://arxiv.org/pdf/2112.08269).
* [NP] S. Nardulli and A. Pratelli, [Connectedness properties of small minimal clusters in Riemannian or Finsler manifolds](https://arxiv.org/pdf/2504.20587v2).

The reduction here is for **global perimeter minimizers at two fixed areas scaled together** on closed surfaces. It is not an assertion about all stationary networks. In particular the prescribed-curvature construction in [DM] poses a different variational question. A limited literature screen on 17 December 2026 checked small-volume cluster localization, planar regularity, improved convergence and Riemannian double bubbles. No priority, external peer review or formal verification is asserted.
