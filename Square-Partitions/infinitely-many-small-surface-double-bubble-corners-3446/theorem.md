# Infinitely many corners of the small double-bubble profile on one smooth torus

## Abstract

We construct a smooth metric on a two-torus for which the minimum perimeter separating two chambers of prescribed areas and the exterior is nondifferentiable at infinitely many total areas tending to zero, along **every fixed unequal positive area ratio**. At each of the constructed corners exactly two minimizers coexist, unrelated by any ambient isometry. The preferred direction from the larger chamber toward the smaller reverses across the corner. The scalar curvature has a unique nondegenerate maximum with distinct Hessian eigenvalues. The metric agrees there to infinite order with a real-analytic metric whose normalized minimum is analytic near zero. The two normalized profiles agree to every asymptotic order. The construction uses the exact frame reduction and axis selection for small double bubbles; a single family of annular conformal perturbations works simultaneously on increasing compact intervals of ratios.

## 1. Statement

For a smooth closed connected surface \((M,g)\) write \(I_g(A,p)\) for the minimum length among finite-perimeter partitions into two finite chambers of areas \((1-p)A,pA\) and the remaining exterior. All interfaces have unit tension and are counted once. We take \(0<p<1/2\), naming the larger chamber first; \(A=r^2\) is total occupied area. Write
\[
                         J_g(p,r)=I_g(r^2,p)/r .
\]
Minimizers are counted up to null sets, not modulo isometry.

**Theorem.** There are a real-analytic metric \(g_0\) and a smooth conformal deformation \(g\) of it on the same two-torus with the following properties.

1. Both scalar curvatures have their unique maximum at the same point \(o\), with negative definite Hessian of simple spectrum. All jets of the two metrics at \(o\) agree.
2. For every fixed \(0<p<1/2\), \(J_{g_0}(p,r)\) extends real analytically through \(r=0\), and for every positive integer \(N\)
   \[
                        J_g(p,r)-J_{g_0}(p,r)=O_N(r^N).
   \]
   The estimate is uniform on each compact subinterval of \(0<p<1/2\).
3. There are pairwise disjoint closed intervals of positive total areas tending to zero with the following property. On each compact subinterval of \(0<p<1/2\), for all sufficiently late area intervals, **every** such \(p\) has exactly one switching area in that interval. This area is interior and depends smoothly on \(p\). At it, \(A\mapsto I_g(A,p)\) has distinct one-sided derivatives and exactly two minimizing partitions, not related by an isometry of \((M,g)\). Elsewhere in the interval there is only one minimizing partition. Its two possible axial directions, defined below, interchange at the switch.

No count outside the designated intervals is intended. At the excluded equal ratio, [S, Theorem 2] instead gives uniqueness after forgetting the labels for sufficiently small areas. There is no uniform threshold asserted as a ratio tends to an endpoint.

## 2. The two smooth energies

We explain the use of [R] and [S] with parameters, including the distinction between a shooting competitor and a minimizer. Suppose \(S=\mathrm{Scal}_g\) has a unique maximum \(o\), and \(-\nabla^2S(o)\) has eigenvalues \(0<h_1<h_2\). Choose unit eigenvectors \(X_0,Z_0\) for \(h_1,h_2\), respectively. Fix a compact interval \(K\subset(0,1/2)\) of ratios.

Let \(B=B(p)\) be the standard planar double bubble of areas \(1-p,p\), in the coordinates of [R]: its vertices are \(0,L_0 e_1\), its outer centers \(c_1,c_2\) are ordered in the \(e_2\) direction, and their radii are \(R_1,R_2\). Define
\[
 f(y)=\min\left(0,\frac{|y-c_1|^2-R_1^2}{2R_1},
                   \frac{|y-c_2|^2-R_2^2}{2R_2}\right),
 \quad \beta=-\tfrac12\int f\,dy,\qquad Y=\mathbb E y ,
\]
where expectation uses the probability density \(-f/(2\beta)\). In axial and transverse order write
\[
                   x=(y-Y)\cdot e_2,\qquad z=(y-Y)\cdot e_1 .
\]

### Uniformity in the ratio

The normalized reference arcs and their curvatures vary smoothly with \(p\). Here is a direct justification and a check of the order of the radii. Take first radius 1 and second radius \(h\), centers on a line at axial coordinates 0 and \(d=\sqrt{1-h+h^2}\), by the contact angles. The scores for **maximum** in this convention are zero and
\[
              w_1=(1-u^2-v^2)/2,\qquad
              w_2=(h^2-(u-d)^2-v^2)/(2h)
\]
in axial and transverse coordinates \(u,v\). The second score has
\(\partial_h w_2\ge(1-(d')^2)/2>0\) by completing a square. The second chamber therefore grows with strictly positive area derivative (use a compact subarc of its exterior circle), while the first shrinks. The area share of chamber two has positive derivative. The areas are smooth in \(h\): near each regular tie its score difference is a coordinate, and at a vertex the two independent differences are coordinates by transversality. Together with interior charts and a smooth partition of unity these give integrals over fixed local inequalities. This also gives smooth moments. At \(h=1\) areas are equal by reflection. Thus \(R_1>R_2\) here. Invert the share locally, scale to total area one and normalize the vertices. Circle or line arcs depend smoothly, including their lengths and constant-speed parametrizations. This argument also works near equality.

The reduction in [R] is uniform for \(p\in K\). To specify why, any exceptional sequence would have a subsequence \(p_j\to p_*\in K,\ r_j\downarrow0\). The localization and leading comparison in [L, Theorems A–B] are uniform in volume proportions, so the scaled supports stay in a fixed ball, the lengths tend to \(P(B(p_*))\) and both limiting areas are positive. In [R, §§2–3] the limit is then \(B(p_*)\) up to rigid motion. The two pressure-correcting fields are chosen on the two limiting outer arcs; their area Jacobian stays invertible by convergence. The bounded-curvature length-density argument excluding extra vertices and closed curves applies unchanged, since its only limiting network data are the two distinct vertices, the three regular arcs, and their fixed meeting angles. Thus the normalized minimizing arcs converge to the reference at \(p_*\), also to the moving reference by continuity. The two shooting Jacobians of [R, §4] are invertible at this limit. The implicit function theorem with \(p\) as a parameter supplies the same exact family in a neighborhood of \(p_*\), ruling out the exceptional sequence. Compactness gives uniformity. In particular each minimizing partition is represented by exactly two minimizing frames, one starting at either vertex.

### Branches

Write \(\widehat F(b,U,p,r)\) for the smooth normalized competitor length in [S, §5]. The frame \(U\) at \(b\) is obtained from the starting vertex frame \((a,L)\) by setting \(b=\exp_a(rLY)\) and parallel transporting \(L\). This change is a diffeomorphism, inverted by reversing \(r\). Near \(o\) use base coordinates \(b\) and a local angle coordinate \(\theta\) in each orientation component. By [S, (13)–(14)], each of the four frames
\[
           b=o,\qquad Ue_2=\sigma X_0,\quad Ue_1=\tau Z_0,
                        \qquad \sigma,\tau\in\{+1,-1\},          \tag{1}
\]
continues uniquely to a smooth branch of solutions of
\[
          r^{-2}\partial_b\widehat F=0,\qquad
          r^{-4}\partial_\theta\widehat F=0.                    \tag{2}
\]
The divided equations extend smoothly at zero. The base block of their Jacobian there is \(-\beta\partial_b^2S(o)\), the upper right block vanishes, and the angle entry is
\(\beta(\lambda_\parallel-\lambda_\perp)(h_2-h_1)>0\), the two \(\lambda\)'s being the axial and transverse variances of the indicated density. All estimates are uniform on \(K\): the reference data are smooth and all these strict inequalities persist on compact intervals. The branches have \(b=o+O(r^2)\) in local coordinates and \(U=U(0)+O(r)\) in local frames. Every minimizing frame belongs to one of these branches by the limiting selection in [S], uniformly by the same subsequence argument, since the Taylor expansion is smooth in \(p\).

Let \(F_{\sigma,\tau}(p,r)\) be the four values of \(\widehat F\) and set
\[
             E_\sigma=(F_{\sigma,+}+F_{\sigma,-})/2,\qquad
             D_g=E_+-E_- .                                      \tag{3}
\]
The signs refer to the neighborhoods of (1), not to an assertion that the actual direction is exactly an eigenvector. Swapping the starting vertex of a minimizing network reverses the transverse vector in the limit and preserves the axial vector. Indeed in the normalized Euclidean figure reflection across the axis interchanges the vertices while fixing both labeled chambers. The normalized convergence in [R, §3], and the fact that the recentering transports over distance \(O(r)\), give the same sign rule for small \(r\), uniformly on \(K\). Thus if one frame minimizes, both branches of that axial sign attain the minimum. The frame count in [R] gives exactly one labeled minimizer for that sign. It follows that
\[
          J_g(p,r)=\min(E_+(p,r),E_-(p,r)),                       \tag{4}
\]
with two labeled minimizers exactly when \(D_g=0\), and one otherwise. This averaging argument does not assume that both frames of a *losing* sign have equal value.

### Dependence on the metric

We record three details of this local construction used below.

* With \(p\) fixed and a real-analytic metric in a neighborhood of \(o\), the branch values are real analytic in \(r\) across zero. Normal-coordinate metrics, parallel transport and the shooting solutions depend analytically on their finite parameters by analytic ordinary differential equations and the analytic implicit function theorem. Arc integrals can be taken on fixed compact parameter intervals. Dividing out the vanishing powers in (2) preserves analyticity. Hence either the two energies agree near zero or their difference has fixed nonzero sign for small positive \(r\). In either case the normalized minimum for positive \(r\) has an analytic extension.
* All derivatives at \(r=0\) of the four branch values depend only on the metric jets at \(o\). The scaled normal-coordinate metric is evaluated at \(ry\) on a fixed bounded set. At zero its derivatives, including base and frame derivatives, are determined by the metric jets at the base point, by differentiating the geodesic and transport equations. Differentiating the two nonsingular shooting systems and then (2) determines the jets of the branches. The divisions in (2) require finitely many extra derivatives at each order, not information off the base point. Consequently metrics with identical jets at \(o\) have branch values differing by \(O_N(r^N)\) for every \(N\), uniformly on \(K\). Taking the minimum preserves this **value** estimate; it need not preserve smoothness.
* We will vary the metric within a small smooth neighborhood, keeping its jets at \(o\) fixed and using the same local frame coordinates by orthonormalization. For each fixed compact \(K\), near any such metric the local branches exist on a common small \(r\)-interval and depend continuously on the metric in the smooth topology, including one \(r\)-derivative of the values. Indeed smooth convergence of metrics gives smooth convergence on compact parameter sets of the normal-coordinate metrics, the transport maps and the orbit arcs, by ordinary differential equation dependence. The two shooting systems then have converging smooth implicit solutions. The same holds for the divided systems (2), by Taylor's formula with integral remainder before division. All uses of the implicit function theorem here are finite dimensional with uniformly invertible Jacobian near the reference roots; continuity for varying equations follows, for example, by the common local contraction estimate after multiplying by the inverse reference Jacobian. One may use fixed small disjoint closed coordinate boxes about (1) for the four roots. At zero the base equation has only \(o\) near the maximum and the angular equation there has only the indicated direction in each box. Compactness away from a smaller root neighborhood excludes other solutions in these boxes for small \(r\). For a smooth one-parameter variation of the metric the local branches depend smoothly on the parameter. Only this local dependence, not uniform global minimality over a space of metrics, is used for the perturbations.

## 3. An analytic starting metric and the perturbation formula

Take \(M=(\mathbb R/2\pi\mathbb Z)^2\) with coordinates \(u,v\), set \(H=\tfrac12\cos u+\cos v\), and fix \(0<\epsilon<1/3\). Put
\[
                      g_0=e^{2\epsilon H}(du^2+dv^2).
\]
Its scalar curvature is \(\epsilon q e^{-\epsilon q}\) for \(q=\cos u+2\cos v\), strictly increasing as a function of \(q\in[-3,3]\). Its unique maximum is the origin \(o\); the coordinate Hessian there is
\(-\epsilon e^{-3\epsilon}(1-3\epsilon)\operatorname{diag}(1,2)\).
Use coordinates \(X=e^{3\epsilon/2}u,\ Z=e^{3\epsilon/2}v\) near \(o\), orthonormal at \(o\), so that \(X_0=\partial_X,\ Z_0=\partial_Z\) in (1). The isometry \(u\mapsto-u\) reverses the axial sign. Thus for all sufficiently small areas on each \(K\) both signs minimize and all four branch values agree. The same statement about the four **values** holds on any metric agreeing with \(g_0\) near \(o\) for sufficiently small \(r\), since the shots, their defining equations and the recentering near each root use only that neighborhood.

We consider deformations \(e^{2w}g_0\) where \(w\) is smooth, all its derivatives including its value at \(o\) vanish, and its \(C^4\) norm is sufficiently small. Such metrics still have their unique scalar maximum at \(o\) with the same Hessian. In fact scalar curvature varies continuously in \(C^2\) here, strict concavity persists on a small convex coordinate neighborhood, the origin stays critical, and the complement has a fixed strict gap for the original metric.

For \(p\in K\), put
\[
                      T_2(p)=\mathbb E[xz^2],\qquad
                      T_4(p)=\mathbb E[xz^4].
\]
Both are strictly negative. By [S, §2], the conditional axial mean at transverse squared coordinate \(z^2\) is nonincreasing and strictly decreasing over an interval of positive slice mass, in the direction from the larger outer radius to the smaller. Translation by the mean and positive rescaling do not affect this property. Taking covariance with \(z^2\) or \(z^4\) gives the signs, by averaging the product of differences over two independent samples of \(z^2\).

Let \(\psi\) be a smooth function supported in a compact annulus of the \(X,Z\) plane. For small \(\rho>0\) put
\[
         g_{\rho,a}=\exp(2a\psi(X/\rho,Z/\rho))g_0
\]
in the chart and \(g_0\) elsewhere. For \(t\) ranging over any fixed compact positive interval,
\[
 \lim_{\rho\downarrow0}
 \left.\partial_a D_{g_{\rho,a}}(p,\rho t)\right|_{a=0}
           =4\beta t^2\,
              \mathbb E[(\Delta\psi)(tx,tz)]                    \tag{5}
\]
**when \(\psi\) is odd in \(X\) and even in \(Z\)**. The convergence is uniform in \(p\in K\), including one derivative in \(t\); \(\Delta\) here is the ordinary plane Laplacian.

To prove (5), consider one branch, and denote the original finite chambers by \(U_i\) and the interface network by \(\Gamma\) at \(a=0,\ r=\rho t\). At this parameter the branch is a true minimizing network. Write \(P_i\) for its pressure multipliers, with the convention that shape derivatives of length equal \(\sum_i P_i\) times the respective area derivatives. Differentiation of the branch value at zero gives
\[
 \frac1r\int_{\Gamma}\psi(X/\rho,Z/\rho)\,d\ell
     -\frac{2}{r}\sum_{i=1}^2 P_i
                    \int_{U_i}\psi(X/\rho,Z/\rho)\,dV .           \tag{6}
\]
Indeed the direct derivatives of length and area elements are \(\psi\) and \(2\psi\) times those elements. Since both prescribed areas are exact for all shots, the area derivatives due to shape motion must cancel the direct ones. Stationarity eliminates the shape motion in length. This calculation is valid for variations of the parametrized arcs with common moving endpoints: the boundary terms cancel by the triple angles and the interior terms are the pressure differences times the normal displacements. No stationarity of perturbed losing branches is required.

In coordinates \((X/r,Z/r)\) the arcs converge to the arcs of \(B\) mapped by
\[
                     y\longmapsto(\sigma x,\tau z).
\]
This includes the translation by \(-Y\): the starting vertex is obtained by reversing the transport used in §2 from \(b=o+O(r^2)\). The length and area elements divided by \(r,r^2\) converge to the Euclidean ones, and \(rP_i\to k_i=1/R_i\) by the scaled curvature on the outer arcs with outward area variation. These rescaled data extend smoothly to \(r=0\) by the shooting construction, so after putting \(r=\rho t\) the convergence also holds with one \(t\)-derivative. For the area integrals this follows, for example, by integrating a primitive of the scaled smooth density times the test function around the three arcs. All arguments of \(\psi\) in these variables are \(t\) times the rescaled coordinates. Thus the limit of (6), writing \(\psi_t(y)=\psi(t\sigma x,t\tau z)\), is
\[
      \int\psi_t\,d\mu_B-2\sum_i k_i\int_{B_i}\psi_t\,dy
                      =-\int f\,\Delta_y\psi_t\,dy ,
\]
where \(\mu_B\) counts ordinary interface length once. The equality follows from the distributional trace of [C, (13)], namely \(\Delta f=2\sum_i k_i1_{B_i}-\mu_B\), or by integrating by parts on the three cells. As \(\Delta_y\psi_t=t^2(\Delta\psi)(t\sigma x,t\tau z)\), averaging over \(\tau\) and subtracting the two signs proves (5).

## 4. Forcing a whole interval of ratios to switch

Start temporarily with the polynomial
\[
                      Q(X,Z)=XZ^4-XZ^6 .
\]
Using \(Q\) in the right hand side of (5) and dividing by \(t^5\) gives
\[
                    G(p,t)=4\beta(12 T_2-30t^2 T_4).             \tag{7}
\]
Its derivative in \(t>0\) is strictly positive, and it has a unique positive simple zero at
\[
                   t_*(p)=\sqrt{2T_2(p)/(5T_4(p))}.
\]
Choose \(0<l<u<\infty\) strictly bracketing all these zeros on \(K\). The endpoint signs \(G(p,l)<0<G(p,u)\) and positivity of \(\partial_t G\) on \(K\times[l,u]\) hold with uniform strict margins.

We can realize the same three strict inequalities with an annularly supported \(\psi\) in place of \(Q\). Cut off radially outside a ball strictly containing all \(t(x,z)\) in the expectations for \(p\in K,\ t\in[l,u]\). Also cut off inside a small radius \(\eta\), to vanish for radius at most \(\eta/2\) and equal one from radius \(\eta\) until the outer cutoff. On the inner ball the error of the Laplacian is \(O(\eta^3)\) and of its first derivatives \(O(\eta^2)\), by scaling the smooth cutoff and using the order-five vanishing of \(Q\). Thus the right hand side of (5) divided by \(t^5\) becomes arbitrarily close to \(G\) in value and first \(t\)-derivative. Both reflection parities of \(Q\) are preserved.

With \(\psi,l,u\) fixed in this way, take \(\rho>0\) sufficiently small in (5). The unperturbed gap is identically zero throughout the rectangle. Consequently for all sufficiently small \(a>0\) the function
\[
                         t^{-5}D_{g_{\rho,a}}(p,\rho t)           \tag{8}
\]
is strictly negative at \(l\), strictly positive at \(u\), and has strictly positive \(t\)-derivative on the entire rectangle. Indeed, divide (8) by \(a\) and let \(a\to0\) at this fixed \(\rho\); the convergence to the first variation is uniform with one \(t\)-derivative by smooth dependence on the fixed compact set.

The same construction applies if the starting metric is any of our metrics agreeing with \(g_0\) in a neighborhood of \(o\), with \(\rho\) sufficiently small depending on that neighborhood. To see this precisely, the four \(g_0\) branches have centers at distance \(O(r^2)\) and use a disk of radius \(C_K r\) around \(o\) including the transport paths and the normal-coordinate regions needed for the arcs and area integrals. For all \(t\in[l,u]\) these disks and the bump support lie strictly in the agreement neighborhood when \(\rho\) is sufficiently small. The four local equations, their solutions and their first variations at \(a=0\) then agree with those from \(g_0\) by local uniqueness. Only a neighborhood of each branch root at the indicated scales is needed here, not an agreement disk containing an entire fixed coordinate box of frames. No lower bound on \(a>0\) is needed.

## 5. Passing to a single smooth metric

Let
\[
             K_j=[1/(j+4),\,1/2-1/(j+4)],\qquad j=1,2,\ldots .
\]
These compact intervals increase to \((0,1/2)\). Start with \(w_0=0\). Given a smooth \(w_{j-1}\) that vanishes near \(o\), use §4 on \(K_j\) with starting metric \(e^{2w_{j-1}}g_0\), obtaining a bump \(\psi_j\) and numbers \(l_j,u_j\). Choose \(\rho_j\) so small that §4 applies, the support annulus is strictly inside the empty central disk of the preceding bumps, and the scale intervals
\[
                         I_j=[\rho_j l_j,\rho_j u_j]
\]
satisfy \(\max I_j<2^{-j}\) and, for \(j>1\), \(\max I_j<\tfrac12\min I_{j-1}\). We also choose \(\rho_j\) small enough that the branch roots are the unique roots in the four fixed local boxes from §2 for this starting metric on \(K_j\times I_j\). For that compact parameter set the same local root property persists under a sufficiently small smooth perturbation. Set
\[
            w_j=w_{j-1}+a_j\psi_j(X/\rho_j,Z/\rho_j)
\]
with \(a_j>0\) so small that the local roots persist, (8) has the three strict inequalities just proved, and the smallness conditions below are met.

For completeness, we describe how to keep the infinitely many tests strict. Work in the closed subspace of smooth functions flat at \(o\), with the complete metric
\[
      d(v,w)=\sum_{m\ge0}2^{-m-1}\min(1,\|v-w\|_{C^m})
\]
using any fixed smooth background norms. Choose \(0<\delta_0\le1\) so the \(\delta_0\)-ball of zero is within the \(C^4\)-small neighborhood of §3. After step \(j\) choose \(0<\delta_j\le1\) such that in the \(\delta_j\)-ball of \(w_j\) the four branches on \(K_j\times I_j\) are still the unique local roots in the boxes and the endpoint and derivative tests of (8) still hold. This is possible by the metric dependence in §2 and compactness of the test rectangle. When choosing \(a_j\) require
\[
               d(w_j,w_{j-1})<
                    2^{-j-1}\min_{0\le i<j}\delta_i .
\]
This is possible since the bump at each step has fixed positive scale before its amplitude is chosen. Then \(w_j\to w\) smoothly, \(w\) is flat at \(o\), and \(d(w,w_i)<\delta_i\) for every \(i\ge0\). Put \(g=e^{2w}g_0\). The intervals in the theorem are the squares of the \(I_j\).

Fix now any compact interval \(K\subset(0,1/2)\). For all sufficiently large \(j\) we have \(K\subset K_j\). For the **final fixed metric**, (4) holds on \(K\) at all sufficiently small \(r\). The local roots retained at those scales by our construction are the ones in (4), by uniqueness in the same boxes. Hence the three tests of (8) on each sufficiently late interval imply a unique sign change for every \(p\in K\), with \(\partial_rD_g\ne0\) at the zero. The switching scale is smooth in \(p\) by the implicit function theorem. The sign changes from negative to positive as \(r\) increases; (4) proves both the count and the reversal of direction. The two smooth values \(r E_\sigma(p,r)\), viewed as functions of \(A=r^2\), have derivative difference at a crossing equal to
\[
              \frac1{2r}\partial_r(rD_g)=\tfrac12\partial_rD_g\ne0.
\]
Their minimum thus has a genuine corner. This is a differentiability statement for the actual perimeter, not only for the normalized function or a formal coefficient.

Finally any isometry of \(g\) fixes \(o\) and preserves each of the two Hessian eigenspaces. Its derivative there is one of the four diagonal sign choices. There are at most four such isometries, since an isometry on a connected manifold is determined by its value and derivative at one point (use short exponential coordinates and continue). None can reverse \(X_0\): otherwise, at a fixed unequal ratio and along the sequence of left endpoints with unique positive-sign minimizer, its images would have limiting axial sign negative, contrary to uniqueness. Here the action on the limiting direction follows by applying the derivative to the ordered outer centers in the rescaled limit, or by the natural action on the two initial-vertex frames. Consequently none exchanges the opposite signs at sufficiently late switches. This last assertion is uniform on \(K\) by compactness: an exceptional sequence has a limiting ratio in \(K\) and a subsequence with one fixed isometry. Since the three regions have distinct areas for small \(A\) and \(p\in K\), even an unlabeled isometry cannot circumvent this argument.

The analytic and infinite-order comparison claims follow from §2 and the equality of metric jets. This completes the proof. In particular no test based solely on the full metric jet at the unique curvature maximum can in general distinguish the two behaviors.

## Dependencies and comparison

* [R] [Small double bubbles on closed surfaces: an exact frame-bundle reduction](https://github.com/blakestone-x/math/blob/158c520dbd4c83eedffb03cec2d0f73974c22d51/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md), SHA-256 6162cb2d7f58a2414ad24cd9266472075c00eef3297946958581d28ab4ae1365, especially §§2–5.
* [S] [Curvature jets select the axis and the labeled sides of small double bubbles](https://github.com/blakestone-x/math/blob/5835518f3ef024990e4efd7af9e845e47a5a4401/Square-Partitions/curvature-axis-selection-small-double-bubbles-3441/theorem.md), SHA-256 883c9436ec35f5487e9f553f081621b09152fa46bb1088335c2c6adfd8f6691b, §§2, 4–5. The decreasing conditional mean, not only the third-moment sign, is used.
* [L] [Small clusters with metric surface tensions: a uniform Euclidean comparison and a sharp connectedness criterion](https://github.com/blakestone-x/math/blob/2c18d4d12a5afd7d79abdada9567d704daf0f5d4/Square-Partitions/small-metric-cluster-localization-and-connectedness-3415/theorem.md), Theorems A–B.
* [C] [Curvature selection for small clusters and the scalar stress of quadratic diagrams](https://github.com/blakestone-x/math/blob/ab698fab9151abbc47b2887cc9fcad672b1b0531/Square-Partitions/metric-cluster-curvature-selection-3419/theorem.md), §4, distributional identity (13).
* For related one-region questions, see S. Nardulli, [The isoperimetric profile of a compact Riemannian manifold for small volumes](https://arxiv.org/abs/0710.1396), and R. Grimaldi, S. Nardulli and P. Pansu, [Differentiability of the isoperimetric profile and topology of analytic Riemannian manifolds](https://arxiv.org/abs/1207.5616). The present conclusion concerns two positive finite areas tending to zero together on a smooth surface.

Literature screen December 17, 2026: small-volume clusters, geometric profile regularity, analytic metrics, transitions and curvature selection. This is not a claim of historical priority, external peer review or formal verification.
