# Curvature jets select the axis and the labeled sides of small double bubbles

## Abstract

For two fixed positive area proportions on a closed Riemannian surface, we compute the first term of the minimum that selects an axis. Its coefficient involves the covariance of a Euclidean double-bubble potential and the Hessian of scalar curvature at its maxima. The bubble axis favors the direction of least decrease. At a unique nondegenerate maximum with distinct Hessian eigenvalues there are at most two labeled minimizing partitions for all sufficiently small total areas. Equal areas give uniqueness without labels. A third-moment condition gives labeled uniqueness for unequal areas. We exhibit a single smooth metric on a torus for which this holds for **every fixed unequal ratio**, with a threshold allowed to depend on the ratio. The calculation uses the exact frame-bundle reduction [R] and scalar stress identity [C], not a quantitative stability conjecture.

## 1. Notation and statements

Let \(M\) be a connected smooth closed Riemannian surface. Let \(S=\mathrm{Scal}\) (twice Gaussian curvature), \(S_*=\max_M S\), and \(Z=\{S=S_*\}\). Fix \(p_1,p_2>0\) with \(p_1+p_2=1\). Write \(I_M(r^2p)\) for the minimum perimeter of a two-chamber partition with areas \(r^2p_1,r^2p_2\) and the remaining area exterior, over finite-perimeter competitors, counting each interface once.

Let \(B\) be the standard Euclidean double bubble of areas \(p\) as normalized in [R]: vertices \(0,L_0e_1\), and unit vector \(e_2\) from the first outer circle center toward the second. We call \(e_2\) the axis direction. Write \(c_i,R_i\) for the two outer centers and radii and \(P_*=P(B)\). Define
\[
 f(y)=\min\left(0,\ \frac{|y-c_1|^2-R_1^2}{2R_1},\
                        \frac{|y-c_2|^2-R_2^2}{2R_2}\right),\qquad
 \beta=-\tfrac12\int_{\mathbb R^2} f(y)\,dy>0 .
\]
Use \(\mathbb E\) for integration against the probability density \(-f/(2\beta)\), and let
\[
 Y=\mathbb E y,\qquad
 \Sigma=\mathbb E (y-Y)^{\otimes2},\qquad
 T=\mathbb E (y-Y)^{\otimes3}.
\]
By reflection through the axis, \(\Sigma\) is diagonal with entries \(\lambda_\perp,\lambda_\parallel\), and \(T\) vanishes on components with an odd number of first indices. We prove
\[
       0<\lambda_\perp<\lambda_\parallel,\qquad
                     T_{112}\ne0\quad\text{if }p_1\ne p_2.       \tag{1}
\]
A further constant \(\gamma\) is given by explicit two-parameter integrals in §3.

For \(a\in Z\), let \(0\le h_1(a)\le h_2(a)\) be the eigenvalues of \(-\nabla^2 S(a)\). Put
\[
          D_*=\min_{a\in Z}
                [\lambda_\parallel h_1(a)+\lambda_\perp h_2(a)].
\]

**Theorem 1 (minimum and axis selection).** As \(r\downarrow0\),
\[
 \frac{I_M(r^2p)}r
   =P_*-\beta S_* r^2+
       \left(\gamma S_*^2+\tfrac\beta2 D_*\right)r^4+o(r^4).
                                                                    \tag{2}
\]
Every limiting center of a minimizing sequence lies in \(Z\) and attains \(D_*\). Its limiting unoriented axis is in the \(h_1\)-eigenspace. Here a minimizing sequence means a sequence of **actual minimizing partitions** with \(r\to0\). The center and axis are read from either initial-vertex frame \((a,A)\) of [R]: the center is \(b=\exp_a(rAY)\) and the axis is the line of \(Ae_2\) transported along this short geodesic. In fact \(|\nabla S(b)|=O(r^2)\). At a nondegenerate limiting maximum the center therefore lies at distance \(O(r^2)\) from that maximum along the converging subsequence.

**Theorem 2 (count and directed selection).** Assume \(Z=\{b_*\}\) with \(0<h_1(b_*)<h_2(b_*)\). Choose a frame \(U:\mathbb R^2\to T_{b_*}M\) taking \(e_2\) to a unit \(h_1\)-eigenvector and \(e_1\) to a unit \(h_2\)-eigenvector. Define
\[
       \mathcal J(U)=\mathbb E\,
          (\nabla^3S)_{b_*}\big[U(y-Y),U(y-Y),U(y-Y)\big].
\]
At this critical point the third derivative is symmetric. Reversing \(Ue_1\) leaves \(\mathcal J\) unchanged; reversing \(Ue_2\) negates it. Under these hypotheses (2) sharpens to
\[
 \frac{I_M(r^2p)}r
   =P_*-\beta S_* r^2+
      \left(\gamma S_*^2+\tfrac\beta2 D_*\right)r^4
           -\tfrac\beta6|\mathcal J(U)|\,r^5+O(r^6).             \tag{3}
\]
For all sufficiently small \(r>0\) there are at most two labeled minimizing partitions, up to null sets, **without quotienting by isometries of the surface**. For equal areas there is exactly one after forgetting the labels. If \(\mathcal J(U)\ne0\) there is exactly one labeled minimizer, and the limiting direction from the first outer center toward the second is the sign for which \(\mathcal J>0\). This is the direction of the limiting rescaled figure; no circularity of the actual arcs in a varying metric is presumed.

The hypotheses of the directed conclusion are nonvacuous for every fixed unequal ratio. On the torus \((\mathbb R/2\pi\mathbb Z)^2\), in coordinates \(x,z\), consider
\[
  g=e^{2\epsilon H}(dx^2+dz^2),\qquad
  H=\tfrac12\cos x+\cos z+\alpha\sin x(1-\cos z)^2 .              \tag{4}
\]
For all sufficiently small fixed \(\alpha,\epsilon>0\), this **same metric** works for every fixed positive unequal ratio. See §6.

## 2. Strict inequalities for the potential moments

For this section use \(x\) along the axis and \(z\) transverse to it, centered transversely on the line of centers. The unnormalized density \(w=-f\) is the maximum of zero and two downward circular paraboloids. By layer cake each positive superlevel is a union of at most two disks with centers on the \(x\)-axis.

First consider one such union \(D\) of positive area. Its section over \(x\) is \((-u(x),u(x))\) when nonempty. Let \(c(x)\) be the axial coordinate of the center of the disk giving the larger half-width there. It is nondecreasing on the nonempty sections, since the difference of the squared half-widths of the right and left disks is affine increasing on their overlap (or compare the two quadratics before taking positive parts). Write \(m_D\) for the axial centroid. On the active pieces \(u u'=-(x-c(x))\). Integrating the derivative of \((x-m_D)u^3\), with zero terms at outer endpoints and cancellation at switches, gives
\[
             \int_D z^2=\int_D (x-m_D)(x-c(x)).
\]
Thus \(\int_D (x-m_D)^2-\int_D z^2=\int_D(x-m_D)c(x)\ge0\), the sign following from monotonicity, or by averaging the product of two ordered differences. This is strict when both distinct centers control sets of positive area. For all sufficiently low positive levels that is the case, since the original outer circles intersect transversely at the two vertices. Replacing \(m_D\) by the global mean in the left variance only increases it. Integration in the level proves \(\lambda_\parallel>\lambda_\perp\), and positivity is immediate.

For the third moment, unequal areas imply unequal radii: equal radii give equal chambers by reflection. After relabeling, a translation and positive scaling take the larger radius to \(1\), its center to \(0\), and the smaller radius to \(h\in(0,1)\), its center to \(d>0\). This normalization preserves the sign question for the direction from larger to smaller radius. Write \(t=z^2\). The slice density in \(x\) is proportional to
\[
 w_t(x)=\max\left(0,\frac{1-t-x^2}{2},
                           \frac{h^2-t-(x-d)^2}{2h}\right).
\]
We show that its axial mean \(m(t)\) is nonincreasing, and strictly decreasing on an interval of positive slice mass.

When \(t\ge h^2\) and \(t<1\) the mean is zero. For \(0\le t<h^2\) set \(a=\sqrt{1-t}, b=\sqrt{h^2-t}\). If \(d\ge a+b\), the two pieces are disjoint and their mass ratio (right to left) is \(b^3/(ha^3)\), strictly decreasing with \(t\); hence their combined mean decreases. If \(a\ge d+b\), the first parabola dominates throughout the support of the second: the difference of the second and first is increasing there, since its derivative \(x-(x-d)/h\) is at least \(d-(1-h)b/h\ge d-(1-h)>0\), using transversality of the original circles. At \(d+b\) the difference is nonpositive. In this case the mean is zero.

In the remaining case \(a-b<d<a+b\), the same derivative test gives a unique switch \(c\in(d-b,a)\) between the two positive parabolas. It satisfies \(c>d/2\), since the first parabola has larger value at the midpoint of the centers (or the overlap starts to the right of that midpoint). Put
\[
  L=a+c,\quad R=b+d-c,\quad \delta=a^2-c^2=(b^2-(d-c)^2)/h .
\]
Then \(L>R>0\) and \(0<\delta<LR\), the latter since \(a-c<b+d-c\). In distances \(s\) extending from \(c\) toward the left and right endpoints respectively, the two densities are
\[
      \tfrac12(1-s/L)(\delta+Ls),\qquad
      \tfrac12(1-s/R)(\delta+Rs/h).
\]
Consequently the mass \(M\) and signed first moment \(N\) about \(c\) satisfy
\[
 12M=3\delta(L+R)+L^3+R^3/h,\qquad
 24N=2\delta(R^2-L^2)+R^4/h-L^4 .
\]
At fixed \(x\), differentiating the original weight in \(t\) contributes \(-1/2\) on the left and \(-1/(2h)\) on the right; moving boundary terms cancel at the tie and vanish at the ends. Thus \(m'(t)<0\) precisely when the mean for the piecewise constant weights \(1,1/h\) exceeds the actual mean. Subtracting \(c\) from each, the desired comparison is
\[
               \frac{R^2/h-L^2}{2(L+R/h)}>\frac NM .
\]
Indeed put \(q=R/L\) and \(\eta=\delta/L^2\). Multiplying \((R^2/h-L^2)\,12M-(L+R/h)\,24N\) by \(h/L^5\) gives
\[
       (q-\eta)(1-q)(1+q)^2
                    +\eta(1-h)(1+2q^2+3q)>0 .
\]
The regimes fit by continuity, with \(a-b\) increasing and \(a+b\) decreasing. At \(t=0\) there is strict overlap, by the transverse circle intersections, so the decrease is strict on a nonempty interval. Under the normalized joint density,
\[
            \mathbb E[(x-\mathbb E x) z^2]
                =\operatorname{Cov}(m(z^2),z^2)<0
\]
by the ordered-differences covariance formula and positive slice mass there. This proves (1); reversal of the axis changes this last sign. For equal areas Euclidean uniqueness and exchange of chambers force equal radii, and the centered third tensor is zero by the two reflections.

## 3. The constant-curvature coefficient

Let \(J(\xi)\) be the value of the shooting construction [R, §4] for the local metric of **constant scalar curvature** \(\xi\), at fixed areas \(p\), in normal coordinates. Only a fixed disk and small \(|\xi|\) are needed. The value is frame independent by local isometry. The same implicit-function proof applies to this smooth one-parameter family of metrics with value \(I\) at \(\xi=0\), the Euclidean metric. We give an integral recipe not requiring solution of the shooting equations.

In a conformal chart use metric \((1+\xi|y|^2/8)^{-2}I\); direct differentiation of the conformal factor gives scalar curvature \(\xi\). Apply the map
\[
       y\longmapsto e^u
           \frac{y+t|y|^2 e_2}{1+2t y_2+t^2|y|^2}
\]
to \(B\). The combined linear length factor is
\[
           \Lambda(y)=
          \frac{e^u}{1+2t y_2+(t^2+\xi e^{2u}/8)|y|^2}.
\]
Choose the unique small \(u(\xi),t(\xi)\) with \(u(0)=t(0)=0\) satisfying
\[
                     \int_{B_i}\Lambda^2\,dy=p_i,\quad i=1,2 .
\]
The area Jacobian at zero is invertible by the centroid calculation of [R, §4]. This defines analytic functions near zero. The mapped curves still meet at \(120^\circ\) and have constant geodesic curvatures: generalized circles have that property for the displayed metric. In detail, with Euclidean signed curvature \(k\), unit speed Euclidean tangent and positive unit normal \(N\), the signed metric curvature equals
\((1+\xi|y|^2/8)k+(\xi/4)y\cdot N\); differentiating along a Euclidean circle or line gives zero. After expressing these arcs in normal coordinates at the first vertex and rotating the frame to point at the second, the parameters lie in the locally unique branch of [R, (4)–(6)]. Hence
\[
 J(\xi)=\int \Lambda\,d\mu_B,\qquad
 \gamma=\frac{J''(0)}{2},                                      \tag{5}
\]
where \(\mu_B\) is ordinary Euclidean interface length counted once. Thus \(\gamma\) is specified by integration over the fixed standard figure and differentiation of two scalar equations with nonsingular Jacobian.

We will use
\[
                       J(\xi)=P_*-\beta\xi+\gamma\xi^2+O(\xi^3).
                                                                    \tag{6}
\]
For the linear term one can take the round unit sphere and scale the normal coordinates by \(r\). Its scaled scalar curvature is \(\xi=2r^2\); (1) of [R] gives scaled minimum \(J(2r^2)\) because all frames have the same value. Theorem 2 and (14) of [C] give \(P_*-2\beta r^2+o(r^2)\). Since (5) is analytic at zero this identifies the derivative from both signs. No global classification of negative-curvature minimizers has been used.

## 4. Comparing jets in exact area coordinates

Let \(F(a,A,r)\) be the smooth shooting value of [R]. Work in its scaled normal coordinates, initially denoted by \(x\). Compare the two scaled metrics
* the actual metric of [R], of scalar curvature \(r^2 S(\exp_a(rAx))\);
* the constant-curvature model of §3 with \(\xi=r^2 S(a)\), also in normal coordinates.

In each metric separately pass to the area coordinates
\[
     y_1=x_1,\qquad y_2=\int_0^{x_2}\sqrt{\det g(x_1,t)}\,dt .
\]
The maps are the identity plus \(O(r^2)\), smooth with all fixed derivatives on bounded sets. Call the two resulting metrics \(G,\bar G\). They have determinant one. Their expansions start with the same second-order term:
\[
   \bar G=I+O(r^2),\qquad
   G-\bar G=r^3 D_3+r^4 D_4+r^5 D_5+O(r^6).                     \tag{7}
\]
At critical points of \(S\) one also has \(D_3=0\). Indeed the normal polar metric before area correction is \(d\rho^2+j(\rho,\theta)^2d\theta^2\), with \(j(0)=0,\ j'(0)=1\) and
\(j''+\frac12r^2 S(\exp_a(rA\rho v_\theta))j=0\) for unit polar direction \(v_\theta\), using \(S(a)\) instead in the model. The coefficients through order two agree and those through order three agree when \(dS_a=0\). This determines the smooth Cartesian jets off the origin and hence everywhere by continuity. The same orders of agreement hold after the area changes. All expansions here are smooth Taylor expansions in \(r\); remainder estimates hold in every fixed smooth norm in the compact frame parameters and on fixed coordinate balls, unless a comparison is specified only at a critical point.

Set \(\mathcal L D=\partial_i\partial_j D_{ij}-\Delta\operatorname{tr}D\), the scalar-curvature linearization at \(I\), as follows by differentiating the Christoffel formula (summation over repeated indices). The unit determinants imply
\[
        \operatorname{tr}D_3=\operatorname{tr}D_4=0 .
\]
Since both metrics start at \(I+O(r^2)\), the nonlinear part of the scalar-curvature difference in (7) is \(O(r^5)\). Expanding the exact scalar curvatures gives
\[
   \mathcal L D_3=dS_a(Ay),\qquad
   \mathcal L D_4=\tfrac12(\nabla^2S)_a[Ay,Ay] .                 \tag{8}
\]
Indeed \(x=y+O(r^2)\) has no effect at these orders. At a critical point the determinant comparison gives \(\operatorname{tr}D_5=0\), the nonlinear difference starts at order six, and substitution of \(x=y+O(r^2)\) contributes no order-five term because \(dS_a=0\). Hence there
\[
             \mathcal L D_5=\tfrac16(\nabla^3S)_a[Ay,Ay,Ay].     \tag{9}
\]

Let \(U,\bar U\) denote the arcs from the respective shootings, now written in their area coordinates on common parameter intervals. Their Euclidean areas are **exactly** \(p\). In any fixed smooth norm the arcs are \(O(r^2)\) from \(B\), and \(U-\bar U=O(r^k)\), with \(k=3\) in general and \(k=4\) at a critical point. Here arc subtraction means subtraction of the labeled parametrizations. To justify the latter order, the two initial normal-coordinate metrics have identical jets through order \(k-1\). Differentiating the smooth shooting equations [R, (4)–(6)] successively, the same invertible parameter Jacobian at zero gives identical jets of the parameters through order \(k-1\), and hence of the curves by the differential equations. The subsequent area changes also agree to those orders.

For a tensor \(D\) write \(K_D(B)=\frac12\int(I-\nu\otimes\nu):D\,d\mu_B\). Then
\[
             F(a,A,r)-J(r^2S(a))=K_{G-\bar G}(B)+O(r^{k+2}).    \tag{10}
\]
Here is why no unknown first response of the arcs contributes at these orders. Write \(P_g(V)\) for the length functional in a metric \(g\) on the three parametrized arcs of \(V\). In a small \(C^1\) neighborhood of the regular reference parametrizations with common endpoints the Euclidean length and the two signed face areas are smooth functionals, the latter by Green's formula. The Euclidean length minus a fixed linear combination of these areas has zero differential at \(B\). In fact the two area derivatives are independent by [R, §4]; any first-order area-preserving variation with shared endpoints can be corrected by these two parameters to preserve areas exactly, with zero first derivative of the correcting parameters. Small such variations preserve embedding and incidence, so Euclidean minimality gives the claimed stationarity. Thus
\[
                        P_I(U)-P_I(\bar U)=O(r^2 r^k)
\]
by the common exact areas and the Taylor estimate for that stationary functional. The same order bounds the difference of \(P_{\bar G}-P_I\) on these two curves, since this functional has first derivative \(O(r^2)\). Next, \(P_G-P_{\bar G}\) has first derivative \(O(r^k)\), so evaluating this difference at \(U\) rather than \(B\) costs only \(O(r^{k+2})\). At \(B\) its linearization in the metric gives (10), since the higher terms in the difference have size \(O(r^2 r^k)\). These bounds follow also by differentiating the length integrand \(\sqrt{\dot y^\mathsf T g(y)\dot y}\) on fixed intervals with speed bounded away from zero. This proves (10) for the entire frame family, not only at a minimizing frame.


For any trace-free \(D\) near \(B\), equation (13) of [C] and two integrations by parts give
\[
                    K_D(B)=\tfrac12\int f\,\mathcal L D\,dy
                           =-\beta\,\mathbb E(\mathcal L D).
                                                                    \tag{11}
\]
Indeed the quadratic scores defining \(f\) have gradient difference of length one on every contact by [C, §5] or [R, §4]. The distribution \(D^2 f-I\Delta f\) equals the tangential interface stress minus a scalar matrix times a density, and this last term pairs to zero. One can cut off \(D\) outside a neighborhood of the compact occupied set before integrating.

Combining (6)–(11), and denoting the fifth Taylor coefficient by \(J_5\), gives
\[
\begin{aligned}
 F(a,A,r)={}&P_*-\beta r^2 S(a)-\beta r^3 dS_a(AY)\\
 &+r^4\left(\gamma S(a)^2-\tfrac\beta2
          \mathbb E(\nabla^2S)_a[Ay,Ay]\right)
            +r^5 J_5(a,A)+O(r^6),\\
 J_5(a,A)={}&-\tfrac\beta6\mathbb E(\nabla^3S)_a[Ay,Ay,Ay]
                                      \quad\text{if }dS_a=0 .
\end{aligned}                                                       \tag{12}
\]
In particular the formula for \(J_5\) is only a value at a critical point, not an assertion about its derivatives there. The unrestricted Taylor coefficient is smooth by [R].

## 5. Recentering, minimization and the count

Let \(\tau_r(a,A)=(b,U)\) with \(b=\exp_a(rAY)\) and \(U\) parallel transport of \(A\) along this geodesic. The velocity transports to \(UY\); thus \(\tau_r\) is a diffeomorphism with inverse \(\tau_{-r}\). Define
\(\widehat F(b,U,r)=F(\tau_{-r}(b,U),r)\), where the pair in the first argument supplies the original point and frame. Then
\[
\begin{aligned}
 \widehat F(b,U,r)&=P_*-\beta r^2 S(b)+r^4G_4(b,U)+r^5G_5(b,U)+O(r^6),\\
 G_4(b,U)&=\gamma S(b)^2-\tfrac\beta2\,
       \mathbb E(\nabla^2S)_b[U(y-Y),U(y-Y)],\\
 G_5(b,U)&=-\tfrac\beta6\,
       \mathbb E(\nabla^3S)_b[U(y-Y),U(y-Y),U(y-Y)]
                                         \quad\text{if }dS_b=0 .
\end{aligned}                                                       \tag{13}
\]
To see the cancellations, Taylor expand at \(b\) along velocity \(-UY\), with all frame vectors parallel. The terms of order \(r\) inside \(S(a)+r\,dS_a(AY)\) cancel, and those of order \(r^2\) sum to \(-\tfrac12(\nabla^2S)_b[UY,UY]\). This gives the centered second moment in (13). At a critical point the first derivative of the \(S^2\) term vanishes, and the curvature commutator acting on \(dS\) is zero, so \(D=(\nabla^3S)_b\) is symmetric. Writing \(V=UY,\ W=Uy\), the contractions contributing to \(G_5/(-\beta)\) there are
\[
 -\tfrac16D[V,V,V]+\tfrac12D[V,V,V]
       -\tfrac12\mathbb E D[V,W,W]+\tfrac16\mathbb E D[W,W,W].
\]
Since \(\mathbb E W=V\), this is \(\tfrac16\mathbb E D[W-V,W-V,W-V]\). Smoothness and uniformity through any fixed number of frame derivatives in the unrestricted expansion follow from smoothness on the compact frame bundle near \(r=0\).

By [R, (1)], \(I_M(r^2p)/r=\min\widehat F(\cdot,\cdot,r)\). Every accumulation frame of its minimizers is over \(Z\) by (13) and \(\beta>0\). Compare to a frame minimizing \(G_4\) over \(Z\): the term \(\beta r^2(S_*-S(b))\) is nonnegative. Subtract \(P_*-\beta r^2 S_*\), divide by \(r^4\), and pass to a convergent subsequence of minimizing frames. The lower limit is at least the value of \(G_4\) at the limiting frame, and the upper limit at most the minimum of \(G_4\) over \(Z\). This proves both the quartic expansion and the limiting selection. Indeed with \(H=-\nabla^2 S\) at any \(b\in Z\), the contraction in \(G_4-\gamma S_*^2\) equals
\[
   \tfrac\beta2\left[
         \lambda_\perp\operatorname{tr}H+
        (\lambda_\parallel-\lambda_\perp)H[Ue_2,Ue_2]\right].
\]
By (1) its minimum in the frame is obtained exactly when \(Ue_2\) lies in the lower eigenspace, including the repeated-eigenvalue case. This gives \(D_*\) and (2). Taking derivatives of (13) along horizontal frame directions at a minimizing frame gives \(|\nabla S(b)|=O(r^2)\). Invertibility of the Hessian at a nondegenerate limiting maximum yields the stated distance estimate, completing Theorem 1.

Under the hypotheses of Theorem 2 there are exactly four possible limiting frames from this test, by independently choosing the signs of the two eigenvectors. Near each, use local base coordinates \(q=(q_1,q_2)\) and a fiber angle \(\theta\) in the appropriate local component of the orthogonal frame bundle. For \(r>0\), the critical equations are equivalent to
\[
 \left(r^{-2}\partial_q\widehat F,\ r^{-4}\partial_\theta\widehat F\right)
                                  =(0,0).                        \tag{14}
\]
This system extends smoothly to zero by (13), since \(S\) has no angle dependence. Its Jacobian with respect to \(q,\theta\) at each limiting frame is block lower triangular, with invertible upper block \(-\beta\,\partial_q^2 S(b_*)\) and bottom-right entry
\[
       \partial_\theta^2 G_4
        =\beta(\lambda_\parallel-\lambda_\perp)(h_2-h_1)>0.
\]
The implicit function theorem gives a unique nearby critical branch for each of the four frames. All minimizing frames must lie on these branches for sufficiently small \(r\), since otherwise compactness would give a different accumulation frame or violate local uniqueness. Each branch has angular displacement \(O(r)\) by smoothness, and base displacement \(O(r^2)\) by the base equation as above.

On every branch, evaluating (13) at the limiting frame instead of the actual one costs \(O(r^6)\): the scalar term is critical in the base, \(G_4\) is critical in the angle, and \(G_5\) is smooth. By reflection symmetry of the centered moments the four \(G_5\) values are \(-\beta\mathcal J(U)/6\) twice and \(+\beta\mathcal J(U)/6\) twice. Minimizing gives (3), and if \(\mathcal J(U)\ne0\), at most two branches can attain the minimum, both with the stated limiting direction.

The two-to-one correspondence of [R] between minimizing frames and labeled minimizers survives the diffeomorphism \(\tau_r\). Thus there are at most two labeled minimizers in general and, when \(\mathcal J(U)\ne0\), exactly one by existence. When the areas are equal, swapping two positive disjoint chambers always gives a different labeled minimizer. Hence there are exactly two in that case, representing precisely one unlabeled partition. This completes the proof of Theorem 2.

## 6. One surface selecting all fixed unequal ratios

For (4) the scalar curvature is
\[
               S=-2\epsilon e^{-2\epsilon H}
                             (\partial_x^2+\partial_z^2)H .
\]
As \(\alpha,\epsilon\to0\) with \(\epsilon>0\), \(S/\epsilon\) converges in \(C^2\) to \(\cos x+2\cos z\). The origin stays critical, since the perturbing part of \(H\) vanishes to fifth order there. It is the unique maximum for sufficiently small positive \(\alpha,\epsilon\): the limiting function has a strict gap off a small convex coordinate neighborhood and is strictly concave throughout that neighborhood, both properties stable under the indicated perturbation. At the origin
\[
 \partial^2 S=\epsilon e^{-3\epsilon}(-1+3\epsilon)
                          \begin{pmatrix}1&0\\0&2\end{pmatrix},
 \qquad
 \partial_x^3 S=0,\quad
 \partial_x\partial_z^2 S=-12\alpha\epsilon e^{-3\epsilon}.
\]
Indeed the leading odd term in \(H\) is \(\alpha xz^4/4\). Covariant derivatives of \(S\) of orders two and three agree there with these coordinate derivatives since \(dS=0\) and the Christoffel symbols vanish by \(dH=0\).

Take \(Ue_2=e^{-3\epsilon/2}\partial_x\) and \(Ue_1=e^{-3\epsilon/2}\partial_z\). These are the required unit eigenvectors. Thus
\[
           \mathcal J(U)=3e^{-9\epsilon/2}
                            (\partial_x\partial_z^2 S)\,T_{112}
                         \ne0
\]
for every positive unequal ratio by §2. For \(R_1>R_2\) this sign is positive, so the limiting direction toward the smaller radius is the positive \(x\)-direction. The choice of the two metric parameters did not depend on the areas, but neither the branch neighborhoods nor the allowable \(r\) are asserted uniform as one area proportion tends to zero or the two proportions approach equality.

## Dependencies and comparison

* [R] [Small double bubbles on closed surfaces: an exact frame-bundle reduction](https://github.com/blakestone-x/math/blob/158c520dbd4c83eedffb03cec2d0f73974c22d51/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md), SHA-256 6162cb2d7f58a2414ad24cd9266472075c00eef3297946958581d28ab4ae1365, especially (1) and §§4–5. This supplies the exact minimum, its smooth parametrization and the frame multiplicity, not merely a family of stationary examples.
* [C] [Curvature selection for small clusters and the scalar stress of quadratic diagrams](https://github.com/blakestone-x/math/blob/ab698fab9151abbc47b2887cc9fcad672b1b0531/Square-Partitions/metric-cluster-curvature-selection-3419/theorem.md), SHA-256 81a896a41422bac23a20ae16683e6c5ea1df2632b4e58309e67575052c272b25, Theorem 2 and §§4–5.
* G. Di Matteo and A. Malchiodi, [Double Bubbles with High Constant Mean Curvatures in Riemannian Manifolds](https://arxiv.org/pdf/2112.08269). Their prescribed-curvature construction poses a different problem from identifying and counting the global minimizers at two prescribed areas.

The scope here is fixed ratios on closed surfaces. Nothing is inferred about minimizers at arbitrary volumes or with vanishing ratios. The literature screen on December 17, 2026 covered small-volume clusters, Riemannian double bubbles and curvature expansions. No claim of bibliographic priority, formal verification or external peer review.
