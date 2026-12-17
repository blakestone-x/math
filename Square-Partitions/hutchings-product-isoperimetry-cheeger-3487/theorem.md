# Product isoperimetry without regularity assumptions: a Cheeger criterion for any finite number of chambers

## Abstract

Let \(B\) be a fixed compact connected Riemannian manifold. If the Cheeger constant of another compact manifold \(Y\) is sufficiently large, the least-perimeter partitions of \(B\times Y\) with prescribed volume fractions are exactly the products of minimizing partitions of \(B\) with \(Y\). The threshold is uniform on compact subsets of the positive volume simplex. There is no dimension restriction, smoothness assumption on the minimizing interfaces, or uniqueness or nondegeneracy hypothesis. All interface tensions are equal.

This gives the product conclusion in the conjecture of Hutchings for a small homothetic factor. More generally, divergence of the Cheeger constant is necessary and sufficient for a sequence of factors to have the eventual product property on every fixed base. The proof uses a quadratic supporting inequality in the space of labeled partitions. To obtain it, we minimize the average perimeter of a finite family with a penalty for disagreement and a constraint only on its **mean** volumes. Local averaging on a tree of regular interface patches provides the estimate needed to correct each member to the mean. No global graph describing a minimizer is required.

## 1. Theorems

Manifolds are smooth, compact, positive-dimensional and connected unless otherwise specified. Smooth boundary is allowed. All perimeters are relative to the interior, including in products; the outer walls are free. Use the ordinary Riemannian measures and the orthogonal product metric.

Let \(r\ge2\) be the number of labels. A partition \(\mathcal E=(E_1,\ldots,E_r)\) is taken up to null sets. Write
\[
 P(\mathcal E)=\tfrac12\sum_{i=1}^r\operatorname{Per}(E_i),\quad
 v(\mathcal E)=(|E_1|,\ldots,|E_r|),\qquad
 d(\mathcal E,\mathcal F)=\tfrac12\sum_i|E_i\triangle F_i|.
\]
Thus \(P\) counts each interface once and \(d\) is the volume where the labels disagree. Infinite cost is allowed. On the base \(B\), write \(V=|B|\), \(\Delta=\{x_i\ge0,\ \sum x_i=V\}\), and \(I(x)\) for the least perimeter at volumes \(x\in\Delta\). Fix a compact set \(K\) in the relative interior of \(\Delta\). Write
\[
 h(Y)=\inf_{0<|A|\le |Y|/2}\frac{\operatorname{Per}_Y(A)}{|A|}.
\]

**Theorem A (exact products).** There are \(h_0,c>0\), depending only on \(B,r,K\), such that if \(h(Y)\ge h_0\) and \(x\in K\), then
\[
          I_{B\times Y}(|Y|x)=|Y|\,I(x) .
\]
All minimizers are products \(\mathcal F\times Y\) with \(\mathcal F\) minimizing on \(B\) at \(x\), and conversely. More precisely, let \(\mu\) be the interface measure of any finite-perimeter competitor \(\mathcal E\) at these product volumes, \(N_Y\) the fiber component of its unit normal, and \(\pi\) projection onto \(Y\). Write
\[
   \lambda=\frac{d\mathrm{vol}_Y}{|Y|},\qquad
   \nu=\frac{1}{|Y|}\pi_\#(|N_Y|\mu)=g\lambda+\nu^s,\quad
   \nu^s\perp\lambda,\qquad \Phi(z)=\sqrt{1+z^2}-1\quad(z\ge0).
\]
Then
\[
       \frac{P(\mathcal E)}{|Y|}
          \ge I(x)+c\left(\int_Y\Phi(g)\,d\lambda+\nu^s(Y)\right).    \tag{1}
\]
There is no dependence on the dimension or geometry of \(Y\) beyond \(h(Y)\).

**Theorem B (universal criterion).** For a sequence \(Y_j\) and a fixed \(r\ge2\), the following are equivalent:

1. \(h(Y_j)\to\infty\).
2. For every fixed base \(B\) and compact positive volume range \(K\) as above, the product conclusion of Theorem A holds for all sufficiently large \(j\), uniformly on \(K\).
3. On each circle of length \(L>0\), at the single vector of fractions
\[
                      (1/2,\,1/[2(r-1)],\ldots,1/[2(r-1)]),
\]
the minimum value on the product eventually equals the value of the product partition.

The threshold in 3 may depend on \(L\). In particular this is a criterion for **universal** eventual products, not a claimed necessary condition on one given base.

**Theorem C (quadratic support and pressures).** For some \(C=C(B,r,K)\), for every \(x\in K\) and every reference partition \(\mathcal W\) of \(B\) there is a vector \(p\in\mathbb R^r\), \(\sum_i p_i=0,\ |p|\le C\), such that for every partition \(\mathcal F\) of \(B\),
\[
 P(\mathcal F)\ \ge\ I(x)+p\cdot(v(\mathcal F)-x)
                                   -C\,d(\mathcal F,\mathcal W)^2 .   \tag{2}
\]
There is no volume condition on \(\mathcal W\). If \(\mathcal W\) is itself minimizing at \(x\), \(p=p_{\mathcal W}\) is its pressure vector, in the convention \(\delta P=p\cdot\delta v\) on interior flows. In particular for minimizers \(\mathcal W,\mathcal Z\) at \(x,y\in K\), increasing \(C\) if necessary,
\[
 \begin{aligned}
 |p_{\mathcal W}-p_{\mathcal Z}|&\le C\,d(\mathcal W,\mathcal Z),\\
 |I(y)-I(x)-p_{\mathcal W}\cdot(y-x)|
                            &\le C\,d(\mathcal W,\mathcal Z)^2 .
 \end{aligned}                                                      \tag{3}
\]
Here and below vector norms are Euclidean. The error depends on the distance of the partitions, not merely their volumes. This does not imply differentiability of \(I\) at a tie.

### The homothetic-factor question

Hutchings' conjecture, recorded in [M, Conjecture 3.13] from a 2001 communication, asks at a fixed volume fraction, when a factor \(M\) in \(M\times N\) is replaced by a sufficiently small homothetic copy, that “an isoperimetric region is the product of \(M\) with an isoperimetric region in \(N\).” For \(r=2\), take \(B=N\), \(Y=sM\). Theorem A gives this conclusion for **every** minimizing region, since \(h(sM)=h(M)/s\to\infty\). The positivity of \(h(M)\) is the usual BV Poincaré inequality on compact connected manifolds, also with smooth boundary. Enlarging the other factor is equivalent by overall scaling.

[V, Theorem 4.2] proves the fixed-fraction product conclusion assuming the boundaries of the isoperimetric regions in the unscaled factor are \(C^{2,\alpha}\). We do not impose that hypothesis. In particular singularities of base minimizers away from selected regular patches cause no restriction. The same argument gives every fixed number of labels.

We take the shrinking factor connected, as is essential: if it consists of two identical disjoint copies, selecting one copy times the whole connected base has zero relative perimeter at half volume and is not of the asserted form. Section 9 extends the result to a possibly disconnected **base** at any one fixed positive volume vector.

## 2. Compactness and exact volume changes

We use the standard compactness, lower semicontinuity, structure, slicing, coarea and chain rules for BV functions and finite Caccioppoli partitions [BV, G]. In particular the interface measure is half the sum of the variation measures of the indicators; almost everywhere on it exactly two labels meet and the measure has multiplicity one. All arguments concerning first variations and regular patches are in the interior.

The minimum \(I\) exists and is bounded above on the whole simplex. For a bounded-cost family of trials, cover \(B\) by finitely many coordinate boxes, using half boxes at a boundary. Disjointify in order by removing earlier boxes. Within each piece sweep by one coordinate. The volumes of the partial pieces vary continuously and their relative perimeters are uniformly bounded by the box-face costs and a coordinate cut. Concatenating the sweeps gives nested sets of all volumes with uniformly bounded perimeter; taking successive differences gives the trials. The direct BV method gives attainment.

At a positive-volume partition \(\mathcal E\), the derivative of its volumes under smooth interior flows maps onto
\[
                           T=\{a:\ \sum a_i=0\}.
\]
Indeed a vector annihilating all the integrals \((\int_{E_i}\operatorname{div}Z)_i\) gives a linear combination of the indicators with zero distributional gradient on the connected interior. All its coefficients must be equal. Choose \(r-1\) vector fields giving an invertible matrix onto \(T\), and compose their flows with independent times.

The same flows correct **mean** volumes. If \(\rho_i\) are weighted averages of indicators of label \(i\), their transformed mean volumes are \((\int_B \rho_i\,\operatorname{Jac}\psi)_i\) under the common map \(\psi\). When \(\rho\) is sufficiently close in \(L^1\) to the indicator vector of \(\mathcal E\), the derivative matrix stays uniformly invertible and second derivatives in the times are bounded. Thus any small required mean-volume change \(a\in T\) is obtained exactly with times \(O(|a|)\), by the inverse function theorem, with smooth dependence on \(a\) and uniform bounds on the first two derivatives of the inverse. Such a map multiplies each perimeter by at most \(1+C|a|\) and each disagreement **squared** by at most \(1+C|a|\), by the surface and volume Jacobians respectively. The same uniform bounds hold near any compact family of characteristic vectors of positive-volume partitions, using finitely many sets of fields.

We record also the flow displacement bound. For a smooth interior field \(Z\) with flow \(\psi_s\) and interface measure \(\mu_{\mathcal E}\),
\[
 \limsup_{s\to0}\frac{d(\psi_s\mathcal E,\mathcal E)}{|s|}
                          \le \int |Z|\,d\mu_{\mathcal E}.          \tag{4}
\]
For a smooth scalar function integrate its derivative along flow lines and change variables; the inverse flow Jacobians are \(1+O(|s|)\). Apply this estimate to strict BV approximations of each indicator, passing to the limit first at fixed \(s\) using weak convergence of the variation measures on the field support. Take the half-sum, then let \(s\to0\). In particular the correcting maps move a partition of bounded perimeter by \(O(|a|)\) in disagreement distance.

Compactness of the bounded-perimeter families with volumes in a closed interior neighborhood of \(K\) gives uniform volume changes there. Applied to minimizers at nearby volumes in both directions this yields local Lipschitz continuity, uniformly near \(K\). In particular
\[
                I(v)\ge I(x)-C|v-x|,\qquad x\in K,\ v\in\Delta ,     \tag{5}
\]
using the global bound if \(v\) is not close. Constants denoted by \(C\) may increase from line to line.

In dimension one \(B\) is a circle or interval. The minimum \(k\) when all labels are present is \(r\) or \(r-1\), respectively, by counting jumps and arranging consecutive intervals. For any random partition with mean volumes \(x\in K\), a missing label in a realization forces \(|v-x|\ge\min_{x\in K,i}x_i>0\). Therefore
\[
    P(\mathcal F)\ge k-C|v(\mathcal F)-x|^2,\qquad
    \mathbb E P(\mathcal F)\ge I(x)-C'\mathbb E d(\mathcal F,\mathcal W)^2
\]
for any reference \(\mathcal W\), since the variance of \(v\) is bounded by its mean squared distance to \(v(\mathcal W)\) and \(|v(\mathcal F)-v(\mathcal W)|\le\sqrt r\,d(\mathcal F,\mathcal W)\). This proves the finite-mixture inequality used in §6 directly in dimension one. Assume \(\dim B\ge2\) in §§3–5.

## 3. Finite mixtures: why tiny weights are harmless

First we prove the following claim. For \(k\le r\), let \(\lambda_1,\ldots,\lambda_k>0\) sum to 1, with \(\lambda_1=\max_i\lambda_i\). Given partitions \(\mathcal E_i\) of the base, put
\[
 \begin{gathered}
 v_i=v(\mathcal E_i),\qquad P_i=P(\mathcal E_i),\qquad
 x=\sum_i\lambda_i v_i\in K,\\
 d_i=d(\mathcal E_i,\mathcal E_1),\qquad
 D=\sum_i\lambda_i d_i^2,\qquad \bar d=\sum_i\lambda_i d_i .
 \end{gathered}
\]
Then with one finite \(A=A(B,r,K)\),
\[
                      \sum_i\lambda_i P_i+A D\ \ge\ I(x).            \tag{6}
\]
In these sections \(i\) indexes partitions, not labels.

Suppose the claim fails for a sequence \(A\to\infty\). Keep the weights and mean target of each violation fixed, and **minimize** the left side under the mean constraint, allowing the individual volumes to vary. This is possible by the direct method: each of the finitely many weights is positive for that problem and the penalty is continuous in measure. Continue to denote these minimizing families by \(\mathcal E_i\); their objective is strictly below \(I(x)\). Pass to a subsequence with \(k\) fixed and \(x\) convergent. No positive lower bound on the other weights is assumed.

We have \(|v_i-x|\le\sqrt r(d_i+\bar d)\). By (5) and strict violation,
\[
                  A D\le C\bar d\le C\sqrt D,\qquad
                  \sqrt D\le C/A .
\]
Isolating the first perimeter and using (5) on the others gives \(P_1\le I(x)+C/A\), since \(\lambda_1\ge1/r\). The first partition therefore converges after extraction to a minimizing partition \(\mathcal E_*\) of the limiting positive volumes. The mean indicator vector converges to that same characteristic vector since its \(L^1\) distance is at most \(2\bar d\).

For \(i>1\) replace \(\mathcal E_i\) by \(\mathcal E_1\). The mean volume error is at most \(\sqrt r\,\lambda_i d_i=O(A^{-1})\); the new mean indicator vector still approaches the same limit. By §2 a single common diffeomorphism restores the mean exactly, increasing the new objective by at most \(C\lambda_i d_i\). Indeed before restoration the new objective is bounded by the old one plus \(\lambda_iP_1\), and the common map controls even the large-coefficient penalty multiplicatively. Minimality and division by \(\lambda_i\) give
\[
               P_i+A d_i^2\le P_1+C d_i .
\]
Using (5) again yields \(A d_i^2\le C(d_i+1/A)\), so
\[
              d_i\le C/A,\qquad |P_i-I(x)|\le C/A                 \tag{7}
\]
for every \(i\). Thus all the partitions converge to \(\mathcal E_*\) in measure and all their perimeter measures converge weakly in the interior to its perimeter measure, by local lower semicontinuity and convergence of totals.

## 4. Regular patches shared by the family

Let \(\mu_i\) be the interface measure of \(\mathcal E_i\). For every smooth compactly supported interior vector field \(Z\),
\[
                  |\delta\mu_i(Z)|\le C\int |Z|\,d\mu_i,            \tag{8}
\]
where the left side is absolute first variation of the multiplicity-one interface varifold. Indeed vary just member \(i\) by the flow of \(Z\). Write \(e(s)=d(\psi_s\mathcal E_i,\mathcal E_i)\). The mean correction by a common map costs at most \(C\lambda_i e(s)\), by §2. When \(i>1\) the penalty increase before this correction is at most
\[
                   A\lambda_i(2 d_i e(s)+e(s)^2).
\]
When \(i=1\) it is at most \(A(2\bar d e(s)+e(s)^2)\). In either case the limsup of the increase divided by \(|s|\) is bounded by \(C\lambda_i\int|Z|\,d\mu_i\), by (4), (7) and \(\lambda_1\ge1/r\). Here \(s\to0\) first at fixed \(A\). The perimeter term differentiates by the tangential Jacobian. Minimality for both signs and division by \(\lambda_i\) prove (8). The limiting minimizer has the analogous bound directly by (4) and volume correction.

We detail the use of regularity. Form the adjacency graph of the \(r\) limiting labels, joining labels with a positive interior interface measure. This graph is connected: a union of whole graph components would otherwise have zero interior perimeter and intermediate volume. Select a spanning tree. For each tree edge take a different interior point of the indicated interface with density one for the interface varifold and with the two labels meeting in the reduced-boundary sense. Such points have full interface measure on that pair. We need only one regular patch for each of these \(r-1\) edges, regardless of the singularities elsewhere.

By Allard regularity [A, Theorem 2.1], on disjoint smaller neighborhoods of these points all the approximating interfaces, for all sufficiently large indices, are single graphs with common bounded slopes, separating the same two labels. Here are the details ensuring uniformity.

* One may work in a smooth isometric Euclidean embedding on the compact interior neighborhoods (extend the metric on a smaller chart to a closed manifold and use Nash's smooth isometric embedding theorem). Estimate (8) gives uniformly bounded generalized mean curvature also in the ambient space. In fact projecting an ambient field onto the tangent bundle of the manifold leaves in the tangential divergence only an additional normal-field term bounded by the second fundamental form times the size of the field.
* At each chosen limit point use a small continuity radius, so that the varifold mass divided by the volume of the Euclidean tangent disk is below \(1+\delta_0/2\) and the radius times the common curvature bound is below \(\delta_0/2\), with the small constant of [A] for a fixed Hölder exponent. Apply the theorem also at centers of the approximating supports tending to that point. Such centers exist by weak convergence. At the chosen radius the bounds with \(\delta_0\) follow by the same convergence, squeezing moving balls between concentric balls of slightly different radii. The densities are one almost everywhere by the partition structure.
* The resulting single graphs on smaller balls have uniform \(C^{1,\alpha}\) bounds in suitable rotated coordinates. These bounds follow from the estimate of [A], since the rescaled oscillation is bounded. After subsequences the rotations converge and the graphs converge in \(C^1\) on smaller patches to the limiting sheet: the weak length or area measure limit identifies the graph there. Thus common manifold coordinates over the limiting tangent plane work after further shrinking. Each of the two sides has constant label by zero interior perimeter away from the graph, and the labels agree with the limit by convergence in measure. There are only finitely many patches and members.

Use local coordinates \((y,z)\), \(y\in\mathbb R^b,\ b=\dim B-1\), in each such patch, with volume element \(dy\,dz\). This is obtained from graph coordinates of density \(\rho(y,s)>0\) by \(z=\int_0^s\rho(y,a)\,da\). Restrict to a fixed smaller open box so that the graphs \(z=u_i(y)\) lie strictly between its top and bottom with a uniform margin. We may take the horizontal domain to be a cube \(Q_{2R_0}=(-2R_0,2R_0)^b\), with \(0<R_0\le1/2\). The graphs have uniformly bounded values and first derivatives.

## 5. Simultaneous smoothing and individual volume restoration

We prove a difference estimate on any of these patches. Set
\[
              \bar u=\sum_i\lambda_i u_i,\qquad w_i=u_i-\bar u .
\]
We have
\[
    \int |w_i|\,dy\le d_i+\bar d,\qquad
    \sum_i\lambda_i\left(\int|w_i|\,dy\right)^2\le4D,                \tag{9}
\]
because \(\int|u_i-u_1|\) is the disagreement volume in the patch. We claim
\[
             \sum_i\lambda_i\int_{Q_{R_0}}|\nabla w_i|^2\,dy
                                   \le C D.                       \tag{10}
\]

For \(R_0\le r'<R\le2R_0\) choose a smooth cutoff \(\chi\in[0,1]\) equal to 1 on \(Q_{r'}\), supported in \(Q_R\), with \(|\nabla\chi|^2\le C\chi/(R-r')^2\), by squaring a cutoff. Replace every graph at once by
\[
                         u_i^*=\bar u+(1-\chi)w_i .
\]
The weighted mean graph stays unchanged pointwise. Thus the mean volumes are exactly preserved by the volume coordinates, since the same two labels are on the same sides for every member. All distances to member 1 weakly decrease: between two graphs each vertical column of disagreement shrinks by factor \(1-\chi\). The penalty therefore cannot increase, so the weighted perimeter cannot decrease.

For the metric \(G\) in these coordinates the graph integrand is
\[
              F(y,z,p)=\sqrt{(-p,1)^T G^{-1}(y,z)(-p,1)}
\]
because the volume density is one. On compact coordinate and bounded slope ranges \(F_{pp}\) is uniformly positive definite, by strict convexity of this norm along the affine vectors \((-p,1)\); all second derivatives there are bounded. Also \(F_{pp}\) is bounded above for **all** slopes on the compact coordinate range, directly from the norm formula.

Suppress \(y\) and put \(Z_i=(u_i,\nabla u_i)\), \(\bar Z=(\bar u,\nabla\bar u)\), \(Z_i^0=(1-\chi)Z_i+\chi\bar Z\). The Hessian in \((z,p)\) has quadratic form bounded below by \(c|\dot p|^2-C|\dot z|^2\) on these bounded segments, by absorbing the mixed term. Hence
\[
 \begin{aligned}
 F(Z_i^0)&\le (1-\chi)F(Z_i)+\chi F(\bar Z)
       -\chi(1-\chi)(c|\nabla w_i|^2-Cw_i^2),\\
 \sum_i\lambda_i F(Z_i)&\ge F(\bar Z)
              +\sum_i\lambda_i(c|\nabla w_i|^2-Cw_i^2).
 \end{aligned}
\]
The constants can be chosen common after decreasing \(c>0\). To pass from \(Z_i^0\) to the new graph, add \(-w_i\nabla\chi\) in the slope alone. The additional cost is at most
\[
            -F_p(Z_i^0)\cdot w_i\nabla\chi+Cw_i^2|\nabla\chi|^2,
\]
even for steep cutoffs by the all-slope bound. In the weighted sum of linear terms subtract \(F_p(\bar Z)\) using \(\sum_i\lambda_i w_i=0\). The residual is bounded in absolute value by
\[
     C|\nabla\chi|\sum_i\lambda_i(|w_i|+|\nabla w_i|)|w_i|
     \le \sum_i\lambda_i
       \left(\tfrac c2\chi|\nabla w_i|^2+
                         \frac{C}{(R-r')^2}w_i^2\right).
\]
Using the nondecrease of weighted area gives the Caccioppoli inequality
\[
 T(r'):=\sum_i\lambda_i\int_{Q_{r'}}|\nabla w_i|^2
       \ \le\ \frac{C}{(R-r')^2}\sum_i\lambda_i\int_{Q_R} w_i^2 .     \tag{11}
\]

For completeness subdivide \(Q_R\) into equal cubes of side between \(\kappa(R-r')/2\) and \(\kappa(R-r')\) with \(0<\kappa<1\). On each cube use Poincaré with its own average, then bound the sum of squared absolute integrals by the square of their sum. From (9), (11) we obtain
\[
 T(r')\le C\kappa^2 T(R)+C\kappa^{-b}(R-r')^{-b-2}D .
\]
Choose \(\kappa\) with \(C\kappa^2<2^{-b-3}\) and iterate on radii \(2R_0-2^{-j}R_0\), \(j\ge0\). The geometric sum converges and the final \(T\)-term vanishes since slopes are bounded. This proves (10); there is no need for uniform bounds on second derivatives of the graphs.

We can now correct each member separately to **exactly** \(x\). In each patch \(e\) of the spanning tree choose a fixed smooth bump \(\psi_e\) of integral one supported in \(Q_{R_0}\). Adding \(a_{ie}\psi_e\) to that graph of member \(i\) transfers volume \(a_{ie}\) from the upper to the lower label. The oriented tree incidence matrix gives an isomorphism \(\mathbb R^{r-1}\to T\). Use its inverse on \(x-v_i\) to choose \(a_i=(a_{ie})_e\). Then
\[
       \sum_i\lambda_i a_i=0,\qquad
       \sum_i\lambda_i |a_i|^2\le C D,\qquad
       \max_i|a_i|=O(A^{-1}).
\]
The patches are disjoint and the shifts remain within the height margins.

Let \(L_i\) be the vector of first area derivatives in these bump directions and \(\bar L\) the same vector evaluated on the mean graphs. Each entry integrates \(F_z\psi_e+F_p\cdot\nabla\psi_e\). By bounded second derivatives on bounded slopes, the entry differences are controlled by \(C\int_{Q_{R_0}}(|w_i|+|\nabla w_i|)\) in the respective patches. Thus (9)–(10) imply
\[
                        \sum_i\lambda_i|L_i-\bar L|^2\le C D .
\]
The new perimeters are at most \(P_i+L_i\cdot a_i+C|a_i|^2\) by Taylor expansion. They are all at least \(I(x)\). In the weighted average the common term \(\bar L\cdot a_i\) cancels, so Cauchy–Schwarz gives
\[
                         I(x)\le\sum_i\lambda_iP_i+C D .
\]
The constant is independent of \(A\) along the extracted sequence. This contradicts strict violation for \(A\to\infty\) and proves (6). Although the regular patches were chosen after extraction, the contradiction proves a single finite constant on the stated compact data. It does not give an effective value.

## 6. From finite mixtures to pressure supports

Fix an arbitrary reference \(\mathcal W\). For a finite family with \(k\le r\) and a largest weight in position 1,
\[
       D\le 2(1+r)\sum_i\lambda_i d(\mathcal E_i,\mathcal W)^2
\]
by the triangle inequality and \(\lambda_1\ge1/r\). With (6), or the one-dimensional argument of §2, this gives
\[
   \sum_i\lambda_i\left[P(\mathcal E_i)+C d(\mathcal E_i,\mathcal W)^2\right]
                  \ge I(x),\qquad \sum_i\lambda_i v_i=x\in K .       \tag{12}
\]
It holds for **arbitrary finite** families: minimize the left side in the weights of that fixed family with the mean volumes fixed. A minimizing extreme point has at most \(r\) positive weights by linear algebra, because the volume constraints have at most rank \(r\) and their sum already fixes the total weight. Infinite-cost members with positive weights are harmless.

For \(z\in\Delta\) take the infimum of the left side of (12) over finite mixtures of mean \(z\). This defines a convex function \(G_{\mathcal W}\) by mixing mixtures. It lies between zero and a uniform finite constant by §2 and \(d\le V\). At \(x\in K\), \(G_{\mathcal W}(x)\ge I(x)\). A supporting affine function at this interior point has slope \(p\in T\) uniformly bounded, by testing over a fixed relative ball around \(x\). Its lower bound holds also at the boundary of \(\Delta\), by using segments to the boundary. Taking one-member families at \(v(\mathcal F)\) proves (2).

This argument applies to an arbitrary distribution of partitions without assuming that they form only finitely many phases. For example, whenever \(\mathbb E v(\mathcal E)=x\in K\), integrating (2) at fixed \(\mathcal W\) gives
\[
             \mathbb E P(\mathcal E)\ge I(x)-C\,\mathbb E d(\mathcal E,\mathcal W)^2 .
\]
One may then average over an independent copy as reference. No selection of slopes depending measurably on that copy is required.

If \(\mathcal W\) minimizes at \(x\), applying (2) to both signs of a smooth flow and using (4) yields \(\delta P=p\cdot\delta v\). Surjectivity of the volume derivative proves uniqueness with the prescribed zero sum. The correcting maps of §2 realize small volume changes \(a\in T\) from \(\mathcal W\) by partitions \(\mathcal W_a\) with
\[
 d(\mathcal W_a,\mathcal W)\le C|a|,\qquad
 P(\mathcal W_a)=I(x)+p_{\mathcal W}\cdot a+O(|a|^2).
\]
The bounds are uniform by the finite choice of flows, the smooth surface Jacobians and the bounded perimeters. This upper bound for \(I(x+a)\) and (2) prove the second inequality in (3), first for nearby volumes and then for the others by boundedness and \(|v(\mathcal W)-v(\mathcal Z)|\le\sqrt r\,d(\mathcal W,\mathcal Z)\).

Write \(d_0=d(\mathcal W,\mathcal Z)\). Applying (2) with reference \(\mathcal W\) to a volume change \(a\) from \(\mathcal Z\) gives
\[
 I(x)+p_{\mathcal W}\cdot(y+a-x)-C(d_0+C|a|)^2
                  \le I(y)+p_{\mathcal Z}\cdot a+C|a|^2 .
\]
It follows that \((p_{\mathcal W}-p_{\mathcal Z})\cdot a\le C(d_0+|a|)^2\). For small positive \(d_0\), take \(|a|=d_0\) in the direction of the pressure difference if it is nonzero. For larger \(d_0\) use the uniform bound, and at zero use uniqueness. This proves (3) and Theorem C.

## 7. The fiber estimate

For a partition of \(B\times Y\) write \(\mathcal E_s\) for its slice on \(B\) at \(s\in Y\). Expectations on \(Y\) use probability \(\lambda\); pairs \(s,t\) are independent. We prove, with \(h=h(Y)\ge4\) and \(\nu,g,\Phi\) from Theorem A,
\[
 \begin{gathered}
   \mathbb E_{s,t}\Phi(d(\mathcal E_s,\mathcal E_t))
           \le\frac{20}{h-1}\mathcal R,\qquad
   \mathcal R=\int_Y\Phi(g)\,d\lambda+\nu^s(Y).                      \tag{13}
 \end{gathered}
\]
Use the usual BV derivative on \(Y\) divided by \(|Y|\) when comparing with normalized measures below.

Let \(p_i(b)=\int_Y\mathbf1_{E_i}(b,s)\,d\lambda(s)\) and put
\[
 w(s)=\int_Y d(\mathcal E_s,\mathcal E_t)\,d\lambda(t)
     =\int_B \left(1-\sum_i p_i(b)\mathbf1_{E_i}(b,s)\right)\,db .
\]
Here \(db\) denotes volume on \(B\). The normalized variation measure of \(w\) is bounded by \(\nu\): in differentiating the sum in \(Y\), subtract \(1/2\) from each coefficient \(p_i\) since the indicators sum to one. The new coefficients are bounded in absolute value by \(1/2\). Integrating the fiber variation measures by BV slicing gives precisely the stated bound. Also
\[
 \mathbb E w
   =\int_B\sum_i p_i(b)(1-p_i(b))\,db
   \le\frac2h\,\nu(Y) .
\]
Indeed \(p(1-p)\le\min(p,1-p)\) and each label on the fiber satisfies the Cheeger inequality, with the sum of perimeters twice the interface cost.

Choose a median \(m\) of \(w\). Since \(m\le2\mathbb E w\), convexity and the 1-Lipschitz property give
\[
       \Phi(m)\le\Phi(4\nu(Y)/h)\le (4/h)\Phi(\nu(Y))
                                            \le(4/h)\mathcal R .
\]
Apply coarea and the Cheeger inequality to the positive part of \(\Phi(w)-\Phi(m)\), supported on at most half the volume. By the BV chain rule, the absolutely continuous variation of \(\Phi(w)\) is bounded by \(\Phi'(w)g\,\lambda\) and the singular part by \(\nu^s\). For \(a,z\ge0\), convexity gives
\[
 \Phi'(a)z\le \Phi(z)+a\Phi'(a)-\Phi(a)
     =\Phi(z)+1-\frac1{\sqrt{1+a^2}}\le\Phi(z)+\Phi(a).
\]
Consequently
\[
       \mathbb E\Phi(w)\le\frac4h\mathcal R+
                               \frac1h(\mathcal R+\mathbb E\Phi(w)).
\]
Finally \(d(\mathcal E_s,\mathcal E_t)\le w(s)+w(t)\) by averaging the triangle inequality through a third slice. Since \(\Phi(a+b)\le2(\Phi(a)+\Phi(b))\) by convexity and \(\Phi(2a)\le4\Phi(a)\), (13) follows.

### 7.1. Retaining the vertical cost

On \(Y\) write \(f(s)=P(\mathcal E_s)\). Slicing gives \(|Y|^{-1}\pi_\#(|N_B|\mu)=f\lambda\), where \(N_B\) is the base component of the interface normal. The total variation of the projected vector measure \((f\lambda,\nu)\) is at most the projected normalized total interface measure, since \(|N_B|^2+|N_Y|^2=1\). Thus
\[
                 \frac{P(\mathcal E)}{|Y|}
              \ge\int_Y\sqrt{f^2+g^2}\,d\lambda+\nu^s(Y).             \tag{14}
\]
This keeps singular fiber changes, including jumps between partitions.

Apply (2) at a fixed reference \(\mathcal W\) to each slice and call the right side \(S(s)\). There is \(M\ge1\), depending only on the base data, such that \(S(s)\le M\), since \(I,p\) and the volume simplex are bounded. As \(f\ge\max(0,S)\),
\[
                       \sqrt{f^2+g^2}\ge S+M^{-1}\Phi(g) .
\]
Indeed \(\sqrt{a^2+g^2}-a\) decreases in \(a\ge0\) and at \(M\) is at least \(\Phi(g)/M\). Integrate in (14); the linear term of \(S\) vanishes by the mean volumes. Now average over \(\mathcal W=\mathcal E_t\). Since \(d\le V\) gives \(d^2\le(\sqrt{1+V^2}+1)\Phi(d)\), we obtain
\[
          \frac{P(\mathcal E)}{|Y|}
          \ge I(x)+
          \left(\frac1M-\frac{20C(\sqrt{1+V^2}+1)}{h-1}\right)\mathcal R .
\]
Choosing \(h_0\ge4\) so the coefficient is at least \(1/(2M)\) proves (1). The product competitors realize the minimum. Conversely \(\mathcal R=0\) gives zero fiber derivatives, hence almost every fiber has one label up to null sets by connectedness of the interior of \(Y\). The cost of the resulting product is \(|Y|\) times its base perimeter, proving Theorem A.

## 8. Necessity for a universal product theorem

The implications \(1\Rightarrow 2\Rightarrow3\) in Theorem B follow from Theorem A. If \(h(Y_j)\) does not diverge, there are a finite \(C\) and a subsequence with sets \(A_j\subset Y_j\) of fractions \(0<\theta_j\le1/2\) satisfying
\[
                    \operatorname{Per}(A_j)/|Y_j|\le C\theta_j .
\]
Take one circle of length \(L\) with \(CL<r\). Its base minimum at the specified fractions is \(r\). Put only label 1 over \(A_j\). On its complement use consecutive intervals on the circle of fractions
\[
          \frac{1/2-\theta_j}{1-\theta_j},
              \qquad \frac{1}{2(r-1)(1-\theta_j)}
                        \quad\text{for each of the other labels}.
\]
This gives exactly the required volumes, omitting the first interval when it has zero length. The normalized perimeter is at most
\[
                   r(1-\theta_j)+LC\theta_j<r.
\]
Indeed the circle slices over the complement cost at most \(r\), and along the cut the set of disagreement is at most the whole circle. The strict loss holds even if \(\theta_j\to0\). This proves \(3\Rightarrow1\).

One may even require universality only on bases of any one fixed positive dimension. For dimension greater than one take the preceding circle times a sufficiently small fixed flat torus of the remaining dimension. Theorem A on the circle ensures the base minimum is the circle minimum times the extra volume. Extrude the same countercompetitor through that extra factor.

## 9. Disconnected bases at fixed volumes

Suppose the compact base has several connected components \(B_a\). For each **fixed** positive vector \(x\) the exact product and all-minimizer assertions still hold for sufficiently large \(h(Y)\). We give the proof, since a limiting allocation may have zero entries even at strictly positive total label volumes.

First note a uniform small-volume observation on each fixed connected component \(B_a\). For sets in \(B_a\times Y_j\) of normalized volume \(w_j=|E_j|/|Y_j|\to0\), \(w_j>0\), with \(h(Y_j)\to\infty\),
\[
                  \frac{\operatorname{Per}(E_j)}{|Y_j|w_j}
                  \longrightarrow\infty .                         \tag{15}
\]
Otherwise on a subsequence the normalized perimeter is \(O(w_j)\). Let \(z(b)\) be the fraction occupied on the fiber at \(b\in B_a\). Slicing and the Cheeger inequality give
\(\int_{B_a}\min(z,1-z)=o(w_j)\), and \(|Dz|(B_a^\circ)=O(w_j)\) by projection. Every level set \(\{z>s\}\) for \(1/4\le s\le3/4\) has volume \(w_j+o(w_j)\) uniformly since the difference from \(z\) is bounded pointwise by \(3\min(z,1-z)\). Coarea now contradicts the small-volume relative isoperimetric bound \(c w_j^{(d-1)/d}\) on the fixed component of dimension \(d\), with the constant lower bound in dimension one. This bound follows also from the BV Sobolev inequality on finitely many smooth charts and half charts.

Consider any sequence of minimizing product-space partitions at volumes \(|Y_j|x\). Pass to a limit of the finite tables of label volumes on the components, divided by \(|Y_j|\). Call the positive entries of the limit **active**. Each component has at least one active label. Write \(w_a\) for the total normalized volume of the inactive labels on component \(a\) in the current table, and \(w=\sum_a w_a\to0\).

If \(w>0\) along a subsequence, on each component with \(w_a>0\) merge the union of inactive labels into an active label sharing the largest interface with that union. At least \(1/r\) of the perimeter of the union disappears, since the old internal interfaces of the union disappear and the old interfaces with the receiving label are removed. By (15) the total saving divided by \(|Y_j|\) is larger than any fixed multiple of \(w\) for all sufficiently large indices. There are only finitely many components. The modified tables have only active entries, all bounded below on that support. Their column sums may differ from the required \(x_i\) by \(O(w)\).

These errors can be repaired within the active support. Take the bipartite graph of components and labels with the active entries as edges. On each connected block the total required label volume equals the sum of the component volumes, by the limiting table and the **fixed** vector \(x\). Thus the column discrepancies sum to zero there. On a spanning tree of each block solve for edge increments having these prescribed column corrections and zero row corrections. Orient edges from component to label and solve the zero-sum incidence equations by successive leaf elimination. All changes are \(O(w)\), so active entries stay positive.

On each component before and after this table repair, the least normalized perimeter for its active labels is just the base minimum by Theorem A, uniformly on a compact positive neighborhood of the limiting active entries. With one active label it is zero. By §2 the total increase in these minima is at most \(O(w)\). Hence product partitions realizing the repaired table have strictly smaller total perimeter than the original minimizer, a contradiction. Therefore \(w=0\) eventually. Every component must then itself attain its minimum for its assigned volumes, and Theorem A implies a product on each, hence globally. This sequential argument proves the fixed-volume assertion without requiring the base to be connected. No uniform estimate across changing support blocks on a disconnected base is intended.

## 10. Consequences and comparison

* For \(B^m,Y^n\) fixed, the metric \(\lambda^{2n}g_B+\lambda^{-2m}g_Y\) is an overall rescaling of \(g_B+\lambda^{-2(m+n)}g_Y\). For all sufficiently large \(\lambda\) the profile at fractions in a compact positive range is therefore **exactly** \(\lambda^{-n}|Y|I(x)\), where the volume vector in the rescaled product is \(|Y|x\). This assertion with a uniform range uses connected factors. It requires no concavity of the single- or multi-volume profiles.
* The fiber estimate also applies to the uniform rectangular family in [T]. For \(B=S^1_1\times S^1_H\), \(H\ge1\), \(r=3\), normalized areas at least \(\eta>0\), that paper's (9) has error \(A[\Phi(d)+\Phi(|v-x|)]\) and right side bounded above by \(3+A\), uniformly in \(H\). Its averaging argument bounds the mean error by \(4A\,\mathbb E\Phi(d)\) after taking the independent reference. Thus (13)–(14) give (1) uniformly over **all** these bases for sufficiently large \(h(Y)\), replacing the small flat factor in [T] by any compact connected fiber satisfying this bound. The complete slab test and area formula there follow unchanged: its excluded low-area strips need only a lifted trial, not a product classification at vanishing normalized volumes. This consequence uses [T]; Theorems A–C and §9 do not.
* Small volume of the fiber by itself is not the criterion. For example a flat product with one fixed circle and another shrinking circle has cuts of bounded ratio along the fixed circle. Conversely no injectivity-radius, curvature, or dimension control is required in Theorem A. The proof does not assert an effective threshold, classification of the unscaled minimizers, or a common threshold down to zero volume.

### Sources and scope of comparison

* [M] F. Morgan, [In polytopes, small balls about some vertex minimize perimeter](https://arxiv.org/pdf/math/0404357v3#page=12), Conjecture 3.13 and reference [H], attributing the conjecture to M. Hutchings.
* [V] E. Vernadakis, [Isoperimetric Regions in Anisotropically Scaled Product Manifolds](https://arxiv.org/pdf/2512.09490v1#page=12), Theorem 4.2.
* J. M. Ruiz and A. Vázquez Juárez, [Isoperimetric estimates in the product of small and large volume manifolds](https://arxiv.org/pdf/2601.06421v2), Theorems 1.1–1.2, for scalar comparison estimates under concavity and a product regime on a sphere times a two-torus. M. Ritoré and E. Vernadakis, [Large isoperimetric regions in the product of a compact manifold with Euclidean space](https://arxiv.org/abs/1312.1581), concern a different, noncompact setting.
* [A] G. De Philippis, C. Gasparetto and F. Schulze, [A short proof of Allard's and Brakke's regularity theorems](https://arxiv.org/pdf/2306.02490v3#page=3), Theorem 2.1. We use the bounded generalized mean curvature version of Allard's theorem.
* [BV] L. Ambrosio, N. Fusco and D. Pallara, [Functions of Bounded Variation and Free Discontinuity Problems](https://academic.oup.com/book/53762), Oxford, 2000. [G] F. Maggi, [Sets of Finite Perimeter and Geometric Variational Problems](https://www.cambridge.org/core/books/sets-of-finite-perimeter-and-geometric-variational-problems/F8D0DABFFFB0D444C5AD5D37B3E3DBC1), Cambridge, 2012, including the slicing, first-variation and cluster chapters. The relative and Riemannian BV facts used here are local in smooth charts; total variations on the interiors are obtained by exhaustion.
* [T] [All phases under thin flat factors, and the exact Double Slab area fraction](https://github.com/blakestone-x/math/blob/7e05888cb8f8d4733f7b7682198875948011617b/Square-Partitions/thin-flat-products-all-phases-and-exact-slab-law-3481/theorem.md), §§4–7. That proof uses classification and a compactification specific to long rectangular bases. The finite-mixture proof here avoids both on each fixed compact base.

A literature screen on December 17, 2026 checked anisotropically scaled product isoperimetry, the cited conjecture, small-factor limits and cluster pressure estimates. The comparison above states differences from the indicated results, not a claim of historical priority. No formal verification or external peer review is asserted.
