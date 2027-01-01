# Exact three-arc minimizers for all sufficiently large even orders of constant width

## Abstract

The asymptotically optimal three-arc bodies constructed in the previous papers are in fact the exact, unique minimizers for every sufficiently large even order. We prove a stronger theorem in a continuously parametrized relaxation: among all planar convex bodies of sufficiently small perimeter whose antipodal curvature radii sum to at most one, the minimum-area body is the explicit three-arc construction. The proof uses the sharp asymptotic curvature-profile rigidity to pin down four uniformly bounded moment multipliers in a linearized optimization problem. Their limiting switching potentials have transversal crossings, forcing exactly three active arcs at every sufficiently small parameter. A tail comparison excludes additional arcs away from the limiting shape. The discrete constant-order-width constraints are then verified exactly, so no approximation or unproved finite-order ansatz is used. The threshold is not quantified.

## 1. The relaxed problem and result

For a planar convex body \(K\), let \(h_K(\theta)\) be its support function and \(\mu_K=h_K+h_K''\) its first area measure (in the distributional sense). Write \(P(K)\) and \(A(K)\) for perimeter and area. For \(0<t\le\pi\), consider the class \(\mathcal C_t\) given by
\[
 P(K)=t,\qquad d\mu_K=\rho(\theta)d\theta,\qquad
       0\le\rho(\theta),\qquad
       \rho(\theta)+\rho(\theta+\pi)\le1\quad\text{a.e.} \tag{1}
\]
The last condition is invariant under rotations and translations. It is equivalent to the measure inequality \(\mu_K+\mu_{-K}\le d\theta\), so in particular the absolute continuity written in (1) is automatic from the latter form.

Define
\[
 a(t)=\arcsin\big(\tfrac12\sin(t/2)\big),\qquad
 b(t)=t/2-a(t).
 \tag{2}
\]
Let \(L_t\) be the body whose curvature density equals one on
\[
 [-a(t),a(t)],\qquad
 \pi+[-t/2,-a(t)],\qquad \pi+[a(t),t/2]
 \tag{3}
\]
and zero elsewhere in a full normal period. These intervals, interpreted on the circle, are disjoint up to endpoints. They satisfy the first-moment closure
\[
 \int e^{i\theta}\rho(\theta)d\theta
 =2\sin a-2(\sin(t/2)-\sin a)=0.
\]
By the standard planar Minkowski existence theorem the density determines a genuine convex body, uniquely up to translation. It belongs to \(\mathcal C_t\). Its exact area, computed in the companion from its three circular arcs and chord triangle, is
\[
 A(L_t)=2\sin^2(b/2)\sin(a+t/2)
       +\tfrac12[2a-\sin(2a)+2(b-\sin b)]. \tag{4}
\]

**Theorem.** There exists \(t_0>0\) such that for every \(0<t<t_0\),
\[
             \min_{K\in\mathcal C_t}A(K)=A(L_t),
 \tag{5}
\]
and all minimizers are Euclidean isometric to \(L_t\).

In particular, consider the actual 2010 Ou–Pan constant-order-width problem, \(\sum_{j=0}^{k-1}h_K(\theta+2\pi j/k)=\Lambda>0\). For every sufficiently large even integer \(k\), put \(t=2\pi/k\). Then the exact minimum area is \(\Lambda^2 A(L_t)\), and its unique minimizer up to Euclidean isometry is the dilation \(\Lambda L_t\). The odd orders were solved exactly in the first companion. The order-two case is the classical Reuleaux triangle theorem and also agrees with (4). Thus only finitely many even orders remain outside these results; we neither quantify that finite set nor claim the formula for those orders.

We emphasize that (5) is for the stronger relaxation (1) and continuous small parameters, not merely for a subsequence of the discrete constraints. All asymptotic convergence facts used to prove (5) are consequences of the previous independent asymptotic and profile results, whose proofs do not depend on this exact finite-parameter theorem.

## 2. Relaxed existence and the asymptotic input

The minimum in \(\mathcal C_t\) exists for every \(0<t\le\pi\). The trial (3) gives nonemptiness. Fixed perimeter gives bounded diameter, and translation followed by Blaschke selection gives a Hausdorff limit of any minimizing sequence. The measure inequality in (1) passes to the limit by weak continuity of the first area measure, or directly from the uniform support-function convergence and \(h+h''\). Perimeter and area pass continuously as well. A lower-dimensional nontrivial segment has atomic first area measure and cannot satisfy the measure cap, while a point has perimeter zero. Therefore the minimum is attained at a genuine body.

The two companion papers establish the exact sharp small-perimeter asymptotic and curvature-profile rigidity for even constant-order widths. Their proofs apply without change to all minimizing sequences in the relaxed class \(\mathcal C_t\), with \(t\downarrow0\) continuously. We specify why this extension does not add an assumption:

* The trial (3) is valid in the relaxation for every real \(0<t\le\pi\), and its area is \(7t^3/192+O(t^5)\) by (4).
* The thin-body normalization and angular localization in the first paper, Section 5, use only the perimeter \(t\), the area upper bound \(O(t^3)\), first-moment closure and the antipodal cap \(\rho+\rho(\cdot+\pi)\le1\). The exact orbit condition was used there solely to infer this cap for even orders. The two-density real-line energy lemma and escaped-moment correction do not involve the integer order at all.
* Thus the lower bound \(A(K_t)/t^3\ge7/192-o(1)\) and the matching sharp limit apply to relaxed minimizers.
* The second companion's equality argument uses the same cap, closure and exact sharp asymptotic. It consequently proves its first-moment weighted \(L^1\) rigidity for these relaxed minimizers as well.

More precisely, for any sequence \(t\downarrow0\) and relaxed minimizers \(K_t\), rotate so a diameter direction is vertical. Divide the normal angle into \(I=(-\pi/2,\pi/2)\) and \(I+\pi\). The companion proves that, after centering the angular coordinate at the common resultant argument and scaling it by \(t^{-1}\), the corresponding densities converge (after selecting the order or passing to a subsequence) in first-moment weighted \(L^1(\mathbb R)\) to
\[
 f_*(u)=\mathbf1_{[-1/4,1/4]}(u),\qquad
 g_*(u)=\mathbf1_{[-1/2,-1/4]\cup[1/4,1/2]}(u). \tag{6}
\]
We recall that this conclusion includes uniform first absolute moment bounds and excludes their escape. The proof of the companion remains valid for the arbitrary parameters here because all its cited hypotheses have just been checked.

We will need the centering to be exact rather than by a small further angular rotation. In fact the common resultant argument in this diameter frame is already zero. Indeed (1) gives a bounded curvature density, hence no flat boundary segments (a nontrivial straight boundary segment would give a positive atom of its outward normal's first area measure). Consequently each support point is unique. Pick lower and upper diameter endpoints \(x_-,x_+\), with \(x_+-x_-=(0,D)\), \(D=\operatorname{diam}(K_t)>0\). They are the support points of normals \((0,-1)\), \((0,1)\): if the projection of any point in the corresponding normal direction exceeded the endpoint projection, its distance to the opposite endpoint would exceed \(D\). The boundary parametrization by normal has derivative \(\rho(\theta)(-\sin\theta,\cos\theta)\) almost everywhere. Therefore
\[
 x_+-x_-=\int_{-\pi/2}^{\pi/2}\rho(\theta)(-\sin\theta,\cos\theta)d\theta
\]
has horizontal component zero and positive vertical component. It follows that the first half's vector \(\int_Ie^{i\theta}\rho(\theta)d\theta\) is positive real. The second reparametrized half's vector equals it by closure. Thus the companion's exact centering angle is zero in this frame.

Define the rescaled densities on the common interval \(I_t=(-\pi/(2t),\pi/(2t))\) by
\[
 f_t(u)=\rho(tu),\qquad g_t(u)=\rho(\pi+tu), \tag{7}
\]
extended by zero off \(I_t\). If needed rotate the whole body by \(\pi\), interchanging the two halves, to take the limit order in (6). This orientation leaves the diameter vertical and exact centering intact. The total and moment constraints now read EXACTLY
\[
 \int(f_t+g_t)=1,\qquad
 \int(f_t-g_t)\cos(tu)=0,\qquad
 \int f_t(u)\frac{\sin(tu)}t du=
 \int g_t(u)\frac{\sin(tu)}t du=0, \tag{8}
\]
where every integral is over \(I_t\), and \(f_t,g_t\ge0,\ f_t+g_t\le1\). The first identity is perimeter; the second is equality of real resultants; the last two are the exact diameter centering.

The exact area formula from the two half-circle split gives
\[
   4 A(K_t)/t^3={\cal G}_t(f_t)+{\cal G}_t(g_t),\qquad
   {\cal G}_t(f)=\iint_{I_t^2}K_t(u,v)f(u)f(v)\,du\,dv,
 \quad K_t(u,v)=\frac{\sin(t|u-v|)}t. \tag{9}
\]
It holds for any pair obeying (8) and the density cap: the cross term of the two half-circle boundary integrals vanishes by the equality of the first moments, and each self-term is the displayed sine kernel. The kernel is nonnegative within \(I_t^2\), since \(t|u-v|\le\pi\).

Every such feasible pair determines a density on the original normal circle with perimeter \(t\), antipodal cap, and first-moment closure. Its nonzero absolutely continuous measure determines a genuine relaxed body via Minkowski existence; hence every feasible pair is a valid competitor for the original area minimum. This point is important: the extra individual sine-zero constraints merely select a subset of feasible competitors, not an invalid relaxation, and the original minimizer lies in it. Consequently \((f_t,g_t)\) minimizes (9) under (8) and the density cap.

## 3. Uniformly bounded moment multipliers

Suppose, towards proving (5), that there is a sequence \(t\downarrow0\) of relaxed minimizers. We will show that, after passing to a subsequence with the ordered convergence (6), every sufficiently small member is exactly (3). This sequential assertion will imply the uniform threshold.

Define their continuous potentials on \(I_t\) by
\[
 U_{f,t}(u)=\int_{I_t}K_t(u,v)f_t(v)\,dv,\qquad
 U_{g,t}(u)=\int_{I_t}K_t(u,v)g_t(v)\,dv . \tag{10}
\]
First variation of (9) along any line segment to another pair satisfying the linear constraints (8) and pointwise cap shows that the original pair also minimizes the linear cost
\[
 {\cal L}_t(F,G)=\int_{I_t}(U_{f,t}F+U_{g,t}G)\,du
\]
over that feasible set. The common derivative factor two is irrelevant.

To get Lagrange multipliers with uniform bounds, allow the four moment values in (8) to vary, while retaining the pointwise simplex cap. Denote the moment map by \(\mathcal M_t(F,G)\) in the order (8), and the target by \(m_0=(1,0,0,0)\). For each fixed \(t\), the interval \(I_t\) is bounded; the simplex-bounded densities form a weak-star compact convex set and their moment and cost maps are continuous. The optimal linear cost \(v_t\) as a function of the attainable moments is therefore finite convex on its domain, attained at each attainable vector.

There is a fixed ball about \(m_0\) of moments attainable by densities supported in one fixed compact interval \([-R,R]\), for all sufficiently small \(t\). For example fix \(R=2\) (contained in \(I_t\) eventually). Take \(F=G=1/(4R)\) on \([-R,R]\), and zero off it. This gives precisely \(m_0\). Their pointwise bounds are strict on that interval. Perturb them independently by small constants \(c_F,c_G\) and slopes \(d_F u,d_G u\) within the interval, retaining the strict slack. The induced moment changes are
\[
 \begin{split}
 &2R(c_F+c_G),\\
 &\left(\int_{-R}^R\cos(tu)du\right)(c_F-c_G),\\
 &\left(\int_{-R}^R u\frac{\sin(tu)}t du\right)d_F,\qquad
 \left(\int_{-R}^R u\frac{\sin(tu)}t du\right)d_G .
 \end{split}
\]
All symmetry-induced cross terms vanish. The two nonconstant displayed integrals tend respectively to \(2R\) and \(2R^3/3\), so this linear moment map is invertible with uniformly bounded inverse. A sufficiently small fixed coefficient neighborhood corresponds to a fixed moment neighborhood and keeps the pointwise slack. This proves the assertion.

For \(u\in[-R,R]\), nonnegativity of \(K_t\) on supported pairs and \(K_t(u,v)\le|u-v|\) imply by the uniform mass and first absolute moment bounds from Section 2 that
\[
 0\le U_{f,t}(u),\, U_{g,t}(u)\le C_R
\]
uniformly in \(t\). The admissible compact moment perturbations above thus have uniformly bounded linear cost. Since the kernel is nonnegative everywhere in \(I_t^2\), the cost is nonnegative for all competitors. It follows that \(0\le v_t\le C'\) on the fixed moment ball, with constants independent of \(t\).

Choose a supporting subgradient of the convex value function \(v_t\) at the interior point \(m_0\). It exists by the elementary supporting-hyperplane theorem for finite convex functions on the interior of their domain. The bound on a fixed ball implies a uniform bound on the norm of every such subgradient: apply its supporting inequality to points at a fixed positive distance in the two directions of any unit vector, and use \(0\le v_t\le C'\). Taking the negatives of its four coordinates as multipliers, denoted \(\lambda_t,\mu_t,\alpha_t,\beta_t\), we obtain the following adjusted potentials:
\[
 \begin{split}
 W_{f,t}(u)&=U_{f,t}(u)+\lambda_t+\mu_t\cos(tu)
                        +\alpha_t\frac{\sin(tu)}t,\\
 W_{g,t}(u)&=U_{g,t}(u)+\lambda_t-\mu_t\cos(tu)
                        +\beta_t\frac{\sin(tu)}t .
 \end{split} \tag{11}
\]
The minimizing pair satisfies, almost everywhere in \(I_t\),
\[
 (f_t(u),g_t(u))\in
 \operatorname*{argmin}_{a,b\ge0,\ a+b\le1}
              (W_{f,t}(u)a+W_{g,t}(u)b).
 \tag{12}
\]
Indeed the supporting inequality gives an unconstrained minimum of the moment-adjusted linear cost over all density pairs with the simplex cap. Minimization of that integral is pointwise: at each point select a least of the three continuous costs at the vertices \((0,0),(1,0),(0,1)\), with ties broken measurably. If (12) failed on a positive-measure set this selection would strictly lower the integral. Thus (12) holds. The multiplier bounds derived above apply to (11), regardless of possible ties or nonuniqueness at a finite \(t\).

## 4. Determine the limiting switching potentials

Pass to a further subsequence so the bounded multipliers converge to \(\lambda,\mu,\alpha,\beta\). On each fixed compact interval in \(u\), the potentials (10) converge in \(C^1\) to
\[
 U_f(u)=\int|u-v|f_*(v)dv,\qquad
 U_g(u)=\int|u-v|g_*(v)dv .
\]
Here is a justification of the required differentiability and uniform convergence. The first derivative in \(u\) of \(K_t(u,v)\), off \(u=v\), is \(\operatorname{sgn}(u-v)\cos(t|u-v|)\), bounded by one. The densities have no atoms, so differentiation under integration gives a continuous first derivative; continuity follows by dominated convergence, since the only moving discontinuity is at \(v=u\). The weighted \(L^1\) convergence (6) bounds the difference of the functions on every fixed compact interval by \(\int(|u|+|v|)|f_t-f_*|(v)dv\to0\), and their derivative differences by \(\int|f_t-f_*|\to0\). The remaining kernel difference against the fixed compactly supported \(f_*\) and its derivative tends uniformly to zero on compact \(u\)-intervals, by the elementary sine and cosine limits (the shared sign discontinuity causes no difference at the single integration point). The same holds for \(g\). The multiplier terms of (11) converge in \(C^1\) there as well. Thus their limiting functions are
\[
 W_f(u)=U_f(u)+\lambda+\mu+\alpha u,\qquad
 W_g(u)=U_g(u)+\lambda-\mu+\beta u. \tag{13}
\]

The pointwise minimization rule passes in the following strong enough sense. On the interior of an interval where \(f_*=1\), one must have \(W_f\le\min(0,W_g)\) everywhere: a strict opposite inequality at a point would persist on a nonempty subinterval for all sufficiently small \(t\), and (12) would force \(f_t=0\) there, contradicting \(L^1\) convergence. Similarly for intervals where \(g_*=1\). On an open interval where both limits vanish, both limiting potentials must be nonnegative, since a strictly negative one on a subinterval would force \(f_t+g_t=1\) there by (12). By continuity it follows at the two outer endpoints \(u=\pm1/2\) that \(W_g(u)=0\), and at the two color-switching endpoints \(u=\pm1/4\) that \(W_f(u)=W_g(u)\). These equalities determine all four multipliers uniquely.

For explicitness,
\[
 \begin{array}{c|cc}
 u & U_f(u)&U_g(u)\\ \hline
 \pm1/4&1/8&3/16\\
 \pm1/2&1/4&1/4
 \end{array}
\]
by direct integration of (6). Thus \(\beta=0,\lambda-\mu=-1/4\), and \(\alpha=0,\lambda+\mu=-3/16\). Equivalently \(\lambda=-7/32,\mu=1/32\). Hence every multiplier limit in the chosen ordered frame is the same, and
\[
          W_f=U_f-3/16,\qquad W_g=U_g-1/4. \tag{14}
\]
The formulas for \(x=|u|\) are elementary:
\[
 U_f(u)=
 \begin{cases}x^2+1/16,&0\le x\le1/4,\\ x/2,&x\ge1/4,\end{cases}\qquad
 U_g(u)=
 \begin{cases}
 3/16,&0\le x\le1/4,\\
 x^2-x/2+1/4,&1/4\le x\le1/2,\\
 x/2,&x\ge1/2 .
 \end{cases} \tag{15}
\]
They show in particular the following strict cost pattern:
* For \(|u|<1/4\), \(W_f<\min(0,W_g)\).
* For \(1/4<|u|<1/2\), \(W_g<\min(0,W_f)\).
* For \(|u|>1/2\), both are strictly positive.

At \(u=\pm1/4\) the common switching value is negative, namely \(-1/16\), and the difference \(W_f-W_g\) has derivative of absolute value \(1/2\), with sign positive at \(+1/4\) and negative at \(-1/4\). At \(u=\pm1/2\), \(W_g\) vanishes with derivative of absolute value \(1/2\), with sign positive at \(+1/2\) and negative at \(-1/2\), while \(W_f=1/16>0\). All four relevant switching roots are transversal.

## 5. Uniform exclusion of active tails

Convergence on fixed intervals alone would not rule out small additional active arcs at widely separated parameters. We establish a uniform bound on every active location.

Fix a bulk interval \([-R_0,R_0]\) with \(R_0>1/2\), say \(R_0=1\). The masses of \(f_t,g_t\) there tend to \(1/2\) by (6). For every \(u\in I_t\) and \(|v|\le R_0\), the angle subtraction identity gives
\[
 K_t(u,v)\ge
       \cos(tR_0)\frac{|\sin(tu)|}t-|v|
\]
for small \(t\), since \(t|u-v|\le\pi\) and \(|\sin(tv)|\le t|v|\). Integrating only against the compact bulk and using nonnegativity of the kernel on all other pairs gives
\[
     U_{f,t}(u),\,U_{g,t}(u)\ge c\,\frac{|\sin(tu)|}t-C
                    \quad(u\in I_t)
 \tag{16}
\]
with a fixed \(c>0\) and finite \(C\). The uniform moment bounds from Section 2 would also suffice for the subtracted constant. The limits found in Section 4 give \(\alpha_t,\beta_t\to0\) along our subsequence, while \(\lambda_t,\mu_t\) are bounded. Substituting (16) into (11) yields
\[
    W_{f,t}(u),\,W_{g,t}(u)
       \ge \tfrac c2\frac{|\sin(tu)|}t-C'
       \ge \tfrac c\pi |u|-C',
                    \quad u\in I_t
 \tag{17}
\]
for all sufficiently small \(t\). The last step uses \(|tu|\le\pi/2\). Thus both potentials are positive outside some single fixed compact interval \([-R_1,R_1]\), and (12) forces both densities zero there. This excludes all remote contacts, not just a vanishing fraction of their mass.

## 6. Exact active intervals and closure

On the fixed compact interval of (17), we have \(C^1\) convergence to (14). Take four small pairwise disjoint neighborhoods of \(-1/2,-1/4,1/4,1/2\). Away from them, the strict cost inequalities in Section 4 hold with uniformly positive separation on each closed remaining subinterval, and therefore hold for the finite-parameter potentials for all sufficiently small \(t\).

Near a switching point \(\pm1/4\), both finite-parameter potentials are strictly negative, by uniform convergence to the negative common value there. Their difference has derivative uniformly bounded away from zero with the designated sign throughout a smaller fixed neighborhood, by the \(C^1\) convergence and continuity of the limiting derivative. Since the difference has opposite signs at the two ends of that neighborhood (from the limiting strict pattern), it has exactly one zero there, by monotonicity and the intermediate value theorem. Likewise, near an outer point \(\pm1/2\), \(W_{f,t}\) remains strictly positive and \(W_{g,t}\) has exactly one simple zero in the neighborhood, with the prescribed sign change. These are the only places where the pointwise minimizing vertex in (12) can change. Ties at the finitely many zeros do not affect densities.

Consequently, for all sufficiently small \(t\) in our sequence, there exist ordered endpoints \(u_1<u_2<u_3<u_4\) near \(-1/2,-1/4,1/4,1/2\), respectively, such that exactly
\[
       f_t=\mathbf1_{(u_2,u_3)},\qquad
       g_t=\mathbf1_{(u_1,u_2)\cup(u_3,u_4)}
                 \quad\text{a.e. on }\mathbb R .
 \tag{18}
\]
In particular their sum fills a SINGLE interval, not only in the limit. This conclusion relies on the strict inequalities off switches and derivative transversality at switches; it is not inferred from \(L^1\) convergence alone.

Return to original normal angles, with \(A=t u_1,B=t u_4,C=t u_2,D'=t u_3\). All endpoints lie in a small fixed angular neighborhood of zero. Perimeter, or the total mass in (8), gives \(B-A=t\). The individual sine-zero constraints in (8) give zero imaginary part of the full occupied interval's angular resultant, and
\[
           \int_A^B e^{i\theta}d\theta
        =2\sin(t/2)e^{i(A+B)/2}.
\]
Since the midpoint is near zero and \(\sin(t/2)>0\), this forces \(A=-t/2,B=t/2\). Likewise the middle interval's sine integral is zero and its length is positive, so its midpoint \((C+D')/2\) is zero. Denote its half-length by \(a'\in(0,t/2)\). Closure, including the cos-difference condition in (8), says that its real resultant equals half that of the full interval:
\[
                2\sin a'=\sin(t/2).
\]
For small \(t\) this gives the unique solution \(a'=a(t)\) in (2). Thus \((A,C,D',B)=(-t/2,-a(t),a(t),t/2)\), exactly. Undo the half-period reparametrization in (7) and obtain precisely the normal density (3), up to the earlier rotation by \(\pi\) or global Euclidean motion. The classical planar Minkowski uniqueness theorem then identifies the body itself up to translation.

We have shown that, from any sequence \(t\downarrow0\) of relaxed minimizers, one may pass to a subsequence (choosing the orientation and limiting order as above) along which every sufficiently small member is isometric to \(L_t\). If the claimed threshold \(t_0\) did not exist, one could choose for arbitrarily small \(t\) a relaxed minimizer not isometric to \(L_t\) and form a sequence of such counterexamples. The preceding conclusion contradicts that sequence. Therefore there is \(t_0>0\) so that every relaxed minimizer for \(0<t<t_0\) is exactly \(L_t\) up to isometry. Feasibility of \(L_t\) proves its optimality and the area formula (5).

## 7. Transfer to the literal Ou–Pan question

For even \(k\) and \(t=2\pi/k\), scale a body of constant \(k\)-order width \(\Lambda\) by \(1/\Lambda\). Its curvature density obeys the orbit condition
\(\sum_{j=0}^{k-1}\rho(\theta+jt)=1\) almost everywhere, from differentiating the support constraint in distributions. This implies the antipodal cap since \(\pi=(k/2)t\), and its perimeter is \(t\). Hence it belongs to \(\mathcal C_t\). Conversely, the explicit relaxed minimizer (3) satisfies the exact orbit condition for even \(k\): modulo \(t\), its middle interval and its two opposite outer portions partition a full base period, since the antipodal shift is a multiple of \(t\). By the support-measure equivalence established in the first companion, it satisfies the constant-order-width constraint. Therefore for every sufficiently large even \(k\), the relaxed optimality and uniqueness transfer exactly to the original question, giving area \(\Lambda^2 A(L_t)\) as asserted.

For odd orders the optimum is the lens by the first companion, and \(k=2\) is classical. The result leaves only a finite (not explicitly determined) set of even orders \(k\ge4\); it is not an unconditional claim about all finite orders. In the smooth strictly convex subclass the values are interpreted as infima by the support convolution and disk mixing approximation already proved in the first paper. This theorem also identifies the full compact-convex minimizers in the relaxed small-perimeter problem independently of whether \(t\) is an integer-order parameter.

## 8. References and scope

* Ke Ou and Shengliang Pan, *Some remarks about closed convex curves*, Pacific Journal of Mathematics **248** (2010), 393–401, DOI 10.2140/PJM.2010.248.393, https://msp.org/pjm/2010/248-2/pjm-v248-n2-p08-s.pdf . The literal Question on p. 399 asks the area-minimizing curve of prescribed constant order width \(w_k\). Their perimeter and Fourier constraints are credited.
* Blake Stone, *Minimum area of constant-order-width curves: exact odd-order minimizers and a sharp even-order asymptotic*, https://github.com/blakestone-x/math/blob/623a05894f3b9471a8ecf7f413426e1aec8396de/Geometry/OuPan-ConstantOrderWidth-ExactOddMinimizers-SharpEvenAsymptoticParity-20270101/paper.md . Supplies the trial construction, sharp two-density Gini lemma and limiting area. The present proof uses those arguments unchanged for the continuous relaxed constraint in Section 2.
* Blake Stone, *Constant even-order width: rigidity of the sharp anisotropic limiting shape*, https://github.com/blakestone-x/math/blob/23bd89b026db21a48aa6d98883f34e87915c3fb4/Geometry/OuPan-ConstantOrderWidth-ExactOddMinimizers-SharpEvenAsymptoticParity-20270101/UniqueEvenAsymptoticCurvatureAndAnisotropicShape/paper.md . Supplies the weighted curvature convergence (6), with full equality analysis and exclusion of first-moment escape. Its proof is independent of the present finite-parameter optimality theorem.
* A. A. Borisenko and K. Drach, *Isoperimetric inequality for curves with curvature bounded below*, Mathematical Notes **95** (2014), 590–598, DOI 10.1134/S0001434614050034. This exact reverse isoperimetric result is the geometric input for the odd-order lens theorem, not a solution of the different antipodal-cap minimum in the present relaxation.

The variational linearization and strict limiting switch analysis here concern the relaxed bound \(\rho(\theta)+\rho(\theta+\pi)\le1\) and small perimeter. They do not claim new reverse isoperimetric inequalities for general single-density curvature bounds, or new results on ordinary constant width under symmetry constraints.
