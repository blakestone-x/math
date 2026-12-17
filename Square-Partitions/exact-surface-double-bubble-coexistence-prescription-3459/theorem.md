# Prescribing the entire small-area coexistence curve of a surface double bubble

## Abstract

Fix an unequal pair of positive area shares. In every conformal class on every closed connected surface, the curve of nearby shares admitting two perimeter-minimizing double bubbles can be prescribed as an arbitrary smooth germ in total area. This is an exact realization, not just a prescription of the Taylor series. At the fixed share the set of areas of nonuniqueness can consequently be any relatively closed set near zero; the set of corners can independently be any subset of its isolated points. All these latter examples can have the same infinite metric jet at the unique scalar-curvature maximum. The proof uses the small-cluster frame reduction, a finite-dimensional stationarity test, and a right inverse for a moving boundary integral with strictly delayed traces. The inverse is used in Hamilton's Nash–Moser submersion theorem.

## 1. Statements

On a connected smooth closed surface \(M\), let \(I_g(V,p)\) be the minimum perimeter separating two chambers of areas \((1-p)V,pV\) and their exterior. Competitors are finite-perimeter partitions, all tensions are one, and interfaces are counted once. We count labeled minimizers up to null sets, not modulo isometries. It suffices to take \(0<p\le1/2\). Smoothness of a germ on \(V\ge0\) means smoothness up to zero. Statements about germs allow shrinking the positive interval, with the interval allowed to depend on the data.

Let \(S\) denote scalar curvature. We use the following peak conditions from [G]:

* \(S\) has a unique maximum \(o\), where \(-\nabla^2 S\) has eigenvalues \(0<h_1<h_2\), with orthonormal eigenvectors \(X,Z\), respectively.
* At \(o\), put \(a=\nabla^3S[X,X,X]\), \(b=\nabla^3S[X,Z,Z]\). For a given \(p_0\in(0,1/2)\) require
  \[
                         a\ne0,\qquad 3b/a=\mathcal R(p_0).
                                                               \tag{1}
  \]
  Here \(\mathcal R\) is the Euclidean moment quotient of [Q], recalled in §2.

**Theorem 1 (exact realization).** For every conformal class of smooth metrics on \(M\), every \(p_0\in(0,1/2)\) and every smooth real germ \(H\) with \(H(0)=p_0\), there is a smooth metric in this class satisfying the peak conditions for which the unequal-share coexistence curve is exactly
\[
                                  p=H(V).
\]
More precisely, for each \(\delta\in(0,1/2)\) and all sufficiently small \(V>0\), in \(\delta\le p<1/2\) there are two minimizing partitions when \(p=H(V)\) and one otherwise. At coexistence the two partitions are not related by any ambient isometry, and the minimum as a function of \(p\) has different one-sided derivatives. No uniform conclusion is asserted as a share vanishes.

In fact, start with **any** smooth metric satisfying the peak conditions whose coexistence curve has the Taylor series of \(H\) at zero. The realizing metric can then be taken in any prescribed smooth neighborhood of that metric, by a conformal change flat at \(o\) supported in any prescribed neighborhood of \(o\).

**Theorem 2 (closed sets of nonuniqueness).** Fix the surface, conformal class and \(p_0\) as above. Let \(F\) be any relatively closed subset of \((0,\epsilon)\), and \(C\) any subset of the isolated points of \(F\). There is a metric satisfying the peak conditions such that for all sufficiently small \(V>0\):

1. \(I_g(V,p_0)\) has two minimizing partitions exactly on \(F\), and one off it.
2. The function \(V\mapsto I_g(V,p_0)\) is nondifferentiable exactly on \(C\), with a corner at each of these points.

These are the only restrictions on the two sets as germs under the peak conditions. The family realizing all choices of \(F,C\) can use the **same infinite metric jet** at its peak and agree outside any preassigned neighborhood of that peak. More generally, the order of contact of the two competing lengths can be any specified positive integer at each isolated point, independently; the corners are precisely the order-one contacts.

For instance \(F\) can be a union of rescaled Cantor sets and isolated points accumulating on them and at zero. Taking \(F\) to be an interval reaching zero instead gives exact coexistence for every small area, despite \(a\ne0\). Neither a symmetry nor a formal degeneracy of the peak Hessian is needed.

## 2. Formal preparation

Here are the inputs and how they are used. The sharp range and strict derivative in [Q] are computer-assisted. The **geometric**, not the generic nonzero-speed, part of [G, §§2–4] applies under (1). In the unit-area standard planar figure of shares \(1-p,p\), write \(R_i,c_i\) for outer radii and centers,
\[
 f_p(y)=\min\left(0,\frac{|y-c_1|^2-R_1^2}{2R_1},
                        \frac{|y-c_2|^2-R_2^2}{2R_2}\right),
 \quad \beta=-\tfrac12\int f_p,\quad Y=\mathbb E y ,
\]
where the probability density is \(-f_p/(2\beta)\). Let \(x,z\) denote the coordinates relative to \(Y\) along the ordered center axis \(e_2\) and the vertex chord \(e_1\), respectively. Set \(T_{2m}=\mathbb E[xz^{2m}]\). We use \(T_{2m}(p)<0\) for \(m\ge1,\ p<1/2\), and
\(\mathcal R=-\mathbb E[x^3]/T_2\), with \(\mathcal R'(p)>0\).

Put \(r=\sqrt V\). For fixed \(g\) satisfying the peak conditions and \(p\) near \(p_0\), there are four smooth recentered critical shot lengths \(F_{\sigma,\tau}(p,r)\) **divided by \(r\)**, indexed by the limiting directions \(e_2\mapsto\sigma X,\ e_1\mapsto\tau Z\), \(\sigma,\tau=\pm1\). They extend in signed \(r\). Define
\[
 E_\sigma=(F_{\sigma,+}+F_{\sigma,-})/2,\qquad
 D_g=E_+-E_-,\qquad L_g=D_g/r^5 .
\]
By [G, (2)–(4)], \(I_g(r^2,p)/r=\min(E_+,E_-)\); the two signs tie exactly at coexistence. The quotient \(L_g\) is smooth and even in \(r\), and
\[
                L_g(p,0)=-\tfrac{\beta}{3}T_2(p)(3b-a\mathcal R(p)).
                                                               \tag{2}
\]
It vanishes simply in \(p\) at \(p_0\). Its zero near there is therefore a smooth curve \(p=P_g(r^2)\), unique on compact unequal-share ranges as specified in Theorem 1. The isometry and share-corner assertions follow from [G, §4]. In particular it suffices to solve
\[
                            D_g(H(r^2),r)=0                      \tag{3}
\]
for every sufficiently small positive \(r\).

First choose a metric in the given conformal class with the peak conditions. The perturbations in [G, §4] give the unique simple peak, and fifth-degree conformal exponents near \(o\) then assign \(a,b\) arbitrarily: in coordinates \(\xi,\zeta\) orthonormal along \(X,Z\) at zero, the exponents \(u\xi^5+v\xi\zeta^4\) give changes \(-240u,-48v\). Shrinking the cutoff makes their \(C^4\) size arbitrarily small even for fixed large coefficients.

We can make (3) hold formally to every order. The order five coefficient vanishes by (2); even coefficients vanish. For \(j\ge1\), a conformal exponent equal to \(u\xi\zeta^{2j+4}\) near zero leaves every coefficient of \(D_g(p,r)\) of order \(<2j+5\) unchanged as a function of \(p\). By [G, (6)] it changes the coefficient of \(r^{2j+5}\) after substituting \(p=H(r^2)\) by
\[
                   4u\beta(p_0)(2j+4)(2j+3)T_{2j+2}(p_0)\ne0
                                  \quad\text{if }u\ne0 .
\]
Choose \(u\) successively to cancel this coefficient. At stage \(j\) cut the monomial off in so small a ball that the exponent has \(C^{j+4}\) norm \(<2^{-j}\epsilon_0\); this is possible since its degree is \(2j+5\). The sum converges smoothly. With \(\epsilon_0\) small the unique simple peak persists throughout, and its position and Hessian stay fixed. Each coefficient is continuous in the smooth topology by [G, §2]. This yields a baseline \(g_*\) with
\[
                         D_{g_*}(H(r^2),r)\ \text{flat at }0 .    \tag{4}
\]
Conversely (4) holds for any baseline in the last assertion of Theorem 1, by factoring \(L_{g_*}\) along its simple root. A flat metric change preserves (4), since each Taylor coefficient uses only finitely many metric derivatives at the peak. It need not preserve (3); it is precisely this remaining freedom that we use.

## 3. The tame calculus used below

We give details because smooth dependence without estimates would not suffice. We use [Ham, Part III, Theorem 1.1.3]: a smooth tame map on an open set of a tame Fréchet space into a tame Fréchet space is locally onto if its derivative admits a smooth tame family of linear right inverses on that open set. We also use [Ham, Part II, Theorem 3.1.1]: a smooth tame family of linear bijections with a continuous tame inverse family has a smooth tame inverse family. Both will be applied on whole neighborhoods, not just at the base point.

Use \(C^\infty\) on compact intervals, circles, products and coordinate boxes with the increasing \(C^k\) norms. A tame estimate means locally an output norm of order \(k\) is bounded by \(C_k\) times one plus the input norms of order \(k+d\), for all sufficiently large \(k\) with a fixed loss \(d\). Smooth tame means the same property for all iterated derivatives as joint maps, allowing a different loss for each derivative order. We use the closed subspaces
\[
  \mathcal Z_T=\{b\in C^\infty([0,T]): b^{(j)}(0)=0\ \forall j\},
  \qquad
  \mathcal Z_T^\circ=\{f\in C^\infty([0,T]\times S^1):
                           \partial_\rho^j f(0,\cdot)=0\ \forall j\}.
\]
All these spaces are tame with the indicated grading. Here are verifications and some operational details.

* Smooth functions on tori are tame, for example by grouping Fourier coefficients in blocks \(e^n\le 1+|\nu|<e^{n+1}\). The block map into Hamilton's exponentially decreasing sequence space of copies of \(\ell^1\) is tame by integration by parts with a fixed extra number of derivatives greater than the dimension. Restricting each block to its frequencies and summing the Fourier series gives a tame left inverse; real parts recover real functions. Intervals and products are tame retracts by extension, and flatness at a boundary face is also a tame retract condition. Indeed extend a flat function by zero to negative arguments. To retract an arbitrary function on the doubled interval, subtract the extension of its negative-side restriction and take the positive side.
* For clarity, fixed extensions used here can be taken with no derivative loss. At the left endpoint, for \(u<0\) extend \(b\) by
  \[
          \sum_{j\ge0} A_j\,(\chi b)(-2^j u),\qquad
          A_j=\prod_{i\ge0,\ i\ne j}\frac{1+2^i}{2^i-2^j},
  \]
  with a smooth cutoff equal to one near zero and vanishing before the far endpoint, extending the product by zero there. The factors for \(i<j\) contribute \(2^{-j(j+1)/2}\) times a uniformly bounded product; those for \(i>j\) give a uniformly bounded product as well, since the products of \(1+2^{-i}\) and of \((1-2^{-i})^{-1}\) for positive \(i\) converge. These bounds hold for truncations. Lagrange interpolation at 1 from the finite nodes \(-2^j\) and dominated convergence give \(\sum_j A_j(-2^j)^k=1\) for every \(k\). Thus derivatives match, with order-\(k\) bounds by \(C_k\|b\|_{C^k}\). Reflection and products give the other extensions, also with passive variables. Using outer cutoffs embeds boxes in tori. Division by a fixed power \(u^j\) on functions vanishing to that order on \(u=0\) loses only \(j\) derivatives by Taylor's integral formula.
* Products, fixed integrations, smooth finite-dimensional operations and composition of smooth functions on these compact parameter sets are smooth tame. One can extend slightly beyond the boxes and apply the chain rule and interpolation [Ham, II, §2.2]. In particular on \(C^1\)-bounded sets a derivative of order \(i\), \(1\le i\le k\), costs at most the exponent \((i-1)/(k-1)\) of \(1+\|\cdot\|_{C^k}\), for \(k\ge2\). In an order \(k\) composition term with \(j\) derivatives on the outer function and inner orders summing to \(k\), the exponents sum to \((j-1+k-j)/(k-1)=1\). Derivatives of the map itself use differentiated functions and products by the same rules. Fixed-dimensional coordinate changes and compact subcharts cause no change to these bounds.
* We will solve finite-dimensional implicit equations and ordinary differential equations with compact **parameter** sets, retaining estimates in all parameters. For a smooth equation \(B(y,z(y))=0\) with a uniformly invertible \(B_z\), the local root depends smoothly and tamely on the function \(B\). Indeed its \(C^1\) norm is bounded locally; on differentiating \(k\ge2\) times the top derivative of \(z\) is isolated by \(B_z\). The remaining composition terms above have exponent in the high norm of \(z\) strictly less than one, so Young's inequality absorbs an arbitrarily small multiple of \(\|z\|_{C^k}\), leaving \(C_k(1+\|B\|_{C^k})\). The first variation is \(-B_z^{-1}\dot B\) evaluated at the root, and subsequent variations follow by differentiation. Finite-dimensional implicit differentiation along parameter lines gives these derivatives in every \(C^k\), continuously; the formulas give tameness.
* For \(z_v=B(v,y,z)\) with initial data \(z_0(y)\) on a fixed bounded time interval and trajectories staying in a compact interior chart, the solution operator is likewise smooth tame. On a sufficiently small low-norm neighborhood of the data, existence on this interval and \(C^1\) bounds follow by continuous dependence and the linearized equations. Pure order-\(k\) derivatives in \(y\) satisfy linear equations with bounded coefficient \(B_z\), plus the same lower products as in the implicit case. Grönwall's inequality then bounds them by
  \[
      C_{k,\eta}(1+\|B\|_{C^k}+\|z_0\|_{C^k})+\eta\|z\|_{C^k}
  \]
  with arbitrarily small \(\eta>0\). Mixed order-\(k\) derivatives involving time use at most \(k-1\) derivatives on the right hand side and have the same bound. Absorb the last term. Continuous dependence in each smooth norm follows inductively from the differentiated equations. The first variation solves the linear initial-value equation with coefficient \(B_z\) along the solution and forcing \(\dot B\) along it. These derivatives exist in every smooth norm by ordinary differentiation along parameter lines, and their formulas are continuous tame by the estimate just given applied also to linear systems. Iteration proves smooth tameness.

## 4. A cone separating two boundary traces

Work in the \(X,Z\) coordinates centered at the peak, calling the first coordinate axial. The two limiting figures in these coordinates have planar maps
\[
                              y\longmapsto(\sigma x,\tau z).
\]
For fixed \(\sigma\) the resulting labeled sets are independent of \(\tau\) by transverse reflection. The origin is strictly inside the larger chamber. In addition, there is a compact angular interval \(J\) of positive length such that, for every ray in \(J\), both figures meet it only in a segment of the larger chamber from the origin to its exposed outer arc. These arcs are transverse to the rays. The positive-sign endpoint is uniformly farther from the origin along these rays.

To prove this, before centering and area normalization put the outer centers at \((0,0),(d,0)\), radii \(1,h\), where \(0<h<1,\ d=\sqrt{1-h+h^2}\). With coordinates \(u,v\) in this plane, the density before normalization is the maximum of zero and the two scores
\[
           w_1=(1-u^2-v^2)/2,\qquad
           w_2=(h^2-(u-d)^2-v^2)/(2h).
\]
Its axial mean \(\mu\) satisfies \(0<\mu<d/2\). Reflection across \(u=0\) proves the first inequality as \(w_1\) is even and \(w_2\) favors the positive side, strictly on an exposed patch. For \(u<d/2\), \(w_1(u,v)\) dominates both \(w_1(d-u,v)\) and \(w_2(d-u,v)\), since the latter has the same distance to its center as \((u,v)\) has to the origin but a smaller radius. Strictness on a positive-mass patch gives the second inequality. On \(u=\mu\),
\[
               2h(w_1-w_2)=1-2d\mu+(1-h)(\mu^2+v^2)>0
\]
since \(d<1\). Thus the centered vertical ray meets only the first disk's exposed boundary, and the same holds on a sufficiently small angular neighborhood, by compact support and transversality. After centering, the outer radius along unit direction \(n\) for the two signs, up to a common scaling, is
\[
            -\sigma\mu n_1+\sqrt{1-\mu^2+\mu^2 n_1^2}.
\]
Take \(J\) close to vertical on the side \(n_1<0\), away from vertical itself. All assertions persist on slightly larger intervals and under small \(C^1\) perturbations of the networks with the same incidence. The strict ordering can be very small as \(p_0\) approaches equality; here \(p_0\) is fixed.

## 5. A nonsingular two-scale family of shots

Let \(s\) be a small signed real parameter, \(0\le t\le2,\ r=st\), and set \(p=H(r^2)\). Use a fixed smooth coordinate chart at \(o\), orthonormal there in order \(X,Z\). Let \(v\) be its coordinate divided by \(r\). Choose \(R\) so large that all the bounded disks needed for the reference arcs and their small variations, multiplied by \(0\le t\le2\), lie strictly inside the radius \(R\) disk. For \(f\) near zero in \(\mathcal Z_R^\circ\), and a fixed integer \(N\ge6\), consider in the \(v\)-plane the metric with coefficient matrix
\[
      G_{s,t,f}(v)=e^{2s^N f(t|v|,\arg v)}\,g_*(st v).            \tag{5}
\]
A fixed radial cutoff equal to one on all tested disks and zero near \(R\) is understood on \(f\). For \(s,t>0\) this is exactly the metric of the surface under the change of coordinates and division of lengths by \(r\), if we replace \(g_*\) by
\[
      g_{s,f}(w)=\exp\big(2s^N f(|w|/s,\arg w)\big)\,g_*(w)      \tag{6}
\]
in the chart, with the same cutoff, and leave it unchanged outside. Here \(w\) denotes the original physical coordinate. For fixed \(s>0\) this change is smooth and flat at the peak, by flatness in the polar variable. We do **not** use a tame polar-to-Cartesian extension through the origin.

### 5.1 Local coordinates on the comparison family

Use three parameters \(z'=(c,\alpha)\), \(c\in\mathbb R^2\), \(\alpha\in\mathbb R\), near zero in each of the four sign boxes. For the baseline \(f=0\), use the recentered family of [G, §2] with base point of coordinate \(r c\) and frame rotated by \(\alpha\) from the corresponding signed frame in a smooth local orthonormal trivialization. Its scaled arcs in \(v\)-coordinates are smooth in \((r,z')\) across \(r=0\). Indeed the initial point, reverse transport, and normal-coordinate shooting map are smooth; the physical points vanish at \(r=0\) so division by \(r\) is removable. The limiting arcs are the reference figure with the indicated signs, rotated by \(\alpha\) and translated by \(c\).

Use as fixed data the baseline initial vertex and the three directions of the baseline initial unit tangents in these coordinates, **including** the small common angle solved for in [R, §4]. For (5) retain that vertex and those directions, adjusting speeds to metric unit speed. The initial meeting angles stay \(120^\circ\) by conformality. Shoot arcs of three independent constant signed curvatures, with three independent stopping lengths. Require a common terminal point \(B\), now a free two-dimensional unknown, and the two areas \(1-p,p\).

The six endpoint equations have invertible Jacobian in the curvatures and lengths at the Euclidean model by [R, §4]. The remaining area Jacobian in \(B\) is invertible there as well. Indeed translate the initial point to zero and rotate the terminal chord to the first axis. The variables are then chord length and the negative of the chord-angle change, which is the common change of initial directions in this rotated frame. These are nonsingular coordinates since the chord is nonzero, and the Euclidean area Jacobian in just those variables is the one in [R, §4]. This proves solvability and local uniqueness in each box. For \(f=0\) the baseline shots solve the equations and so are recovered exactly.

All the equations, solutions, and arc data are smooth tame with parameters, on a common small neighborhood of \((s,f)=(0,0)\). For the important polar issue, the limiting arcs are bounded away from the origin by §4. Keep the whole arc ODE in compact annuli by shrinking the boxes and parameter neighborhood and allowing small extra times. There the metric, all needed spatial derivatives, and the initial normalization are obtained by ordinary smooth tame composition, including at \(t=0\). To compute areas of the faces use the primitive of \(m(v)\,dv_1\wedge dv_2\), \(m=\sqrt{\det G_{s,t,f}}\),
\[
             (v_1\,dv_2-v_2\,dv_1)\int_0^1 u\,m(uv)\,du .
\]
For fixed \(v\) on the annulus, the polar arguments of \(f\) in the integral are \(tu|v|\) and \(\arg v\), with a smooth extension in \(u\) to zero. This proves tameness with no derivatives through a Cartesian polar singularity. Embedded incidence in the solved family follows by \(C^1\) openness at the reference arcs with their distinct endpoint tangents, as in [R, §4].

### 5.2 Removing the degeneracy in the critical equations

Write \(W_{\sigma,\tau}(z',s,t,f)\) for the scaled total length of this family. For \(f=0\), [S, (13)] gives, up to terms independent of \(z'\),
\[
 W_{\sigma,\tau}(z',s,t,0)
  =r^4\left(\tfrac{\beta(p_0)}2\,(-\nabla^2 S)_o[c,c]
          +G_4(o,U_\alpha,p_0)\right)+O(r^5),                   \tag{7}
\]
where the scalar curvature is that of \(g_*\), \(U_\alpha\) is the rotated signed limiting frame and \(G_4\) is the quartic coefficient of [S]. This is a smooth Taylor expansion including \(z'\)-derivatives. In particular the order-four critical system at zero has invertible Jacobian: the base block is positive definite and the angular entry is \(\beta(\lambda_\parallel-\lambda_\perp)(h_2-h_1)>0\), using the covariance eigenvalues of [S].

The change in \(W_{\sigma,\tau}\) from \(f=0\) is \(s^N\) times a smooth tame function flat in \(t\) at zero. To see this, temporarily use an independent scalar in place of \(s^N\) in the exponent of (5), and integrate its derivative along the segment from zero to \(s^N\). The differentiated data involve the factor \(f(t|v|,\arg v)\) or its spatial derivatives on the annuli, and the radial primitive just described. All have zero \(t\)-jet at zero. The resulting differentiated shots have zero \(t\)-jet there by the differentiated ODE and implicit equations, or by recursively differentiating the systems at zero. The same reasoning holds for \(z'\)-derivatives.

Thus
\[
                  (s^4t^4)^{-1}\partial_{z'}W_{\sigma,\tau}=0    \tag{8}
\]
extends to a smooth tame equation: the perturbation term after division has a factor \(s^{N-4}\), with only a fixed division in \(t\) on a flat function. At \(s=0\) its root is \(z'=0\) for all \(0\le t\le2\). The uniform implicit calculus of §3 yields four unique nearby critical branches, smoothly and tamely depending on \((s,f)\) as functions of \(t\). At \(t=0\) the roots are still zero. Denote the critical values by \(W^c_{\sigma,\tau}\).

### 5.3 Why each critical network is stationary

We need this also for a branch not giving the minimum. Orient all three arcs from the initial point \(A\) to \(B\). Let \(J_0\) be a fixed metric quarter-turn in the coordinate orientation, \(T_i\) the unit tangents, \(k_i\) the signed curvatures with normal \(J_0T_i\). For an arc variation with velocity \(Y_i\) and common endpoint velocities set
\[
                           q_i=\int_i\langle Y_i,J_0T_i\rangle\,dl .
\]
The two signed area derivatives at fixed metric are differences of these three numbers, since the oriented boundary of each finite face uses one forward and one backward arc. For the three parameter variations preserving the areas, \(q_i=q\) is common. Initial balance and the length first variation give
\[
              \delta W=\left\langle\sum_i T_i(B),\delta B\right\rangle
                                          -\left(\sum_i k_i\right)q .
\]
The three parameter variations span \((\delta B,q)\). At the limiting Euclidean model they give translations and a rotation, so can move \(B\) arbitrarily and also rotate about \(B\) with \(B\) fixed. The latter gives
\[
               \int_i \langle J_0(v-B),J_0T_i\rangle\,dl
                                  =-\tfrac12|A-B|^2\ne0 .
\]
Full rank persists by the smooth dependence already proved. At a critical value, terminal balance and \(\sum_i k_i=0\) therefore both hold. This is full constrained stationarity: on arbitrary variations with common endpoints the length derivative is \(\sum_{j=1}^2\Pi_j\,\delta\mathrm{Area}_j\). Indeed the linear form \(-\sum_i k_i q_i\) annihilates the common-flux line, and the two area differences form coordinates on its quotient. The pressures \(\Pi_j\) are fixed linear combinations of the signed curvatures in each incidence and vary smoothly and tamely. They tend to \(1/R_j\).

Reversing the initial vertex gives the same physical network on the opposite transverse branch. Here are details to avoid assuming this from stationarity alone. The map of the three parameters \(z'\) to initial position and the direction of one prescribed labeled initial tangent has invertible derivative at the Euclidean model, where these data vary by rigid motions. Cyclic ordering fixes the remaining two directions. At the former terminal vertex the reversed arcs are balanced, with initial data close to those of \((\sigma,-\tau)\): the limiting reflection reverses the chord, not the ordered center axis. The nonsingular initial-data map in that box therefore represents these data. By uniqueness of the endpoint and area solutions the resulting arcs coincide, and stationarity makes them critical in that box. Hence by (8) and its local uniqueness
\[
                      W^c_{\sigma,+}=W^c_{\sigma,-}=:W^c_\sigma .
\]
This argument applies for \(st\ne0\), and continuity gives the identity on the axes as well.

For fixed \(s>0,f\) and sufficiently small \(t>0\), these are precisely the critical branches of [G] for (6), at \(p=H(s^2t^2)\). In fact the network is small in the physical chart and approaches its indicated reference when scaled. Take its initial point, and use the ordered chord in metric normal coordinates there to choose the first frame vector, with the orientation fixed by the labels. Its three initial tangents have a single common angular offset from the reference. It then solves exactly the shooting equations in [R, §4], with data tending to the reference, so local uniqueness identifies the shots. Its stationarity makes the recentered frame critical in that family, and its limiting frame is the indicated signed one. Uniqueness in [G, (1)] applies. This identification only needs a sufficiently small \(t\)-window for the **final fixed metric**. We have not assumed a uniform global minimizing theorem on an infinite-dimensional neighborhood.

## 6. The scaled map and its linearization

Set \(\mathcal E=\mathcal Z_R^\circ\), \(\mathcal Y=\mathcal Z_1\). On \(0\le t\le1\) consider
\[
         \mathcal D(s,f)(t)=s^{-N}\big(W^c_+(s,t,f)-W^c_-(s,t,f)\big).
                                                               \tag{9}
\]
This extends across \(s=0\) to a smooth tame map from a neighborhood of \((0,0)\) in \(\mathbb R\times\mathcal E\) to \(\mathcal Y\), with \(\mathcal D(0,0)=0\). For \(f=0\) this follows from (4): the baseline difference is exactly \(D_{g_*}(H(r^2),r)\) for positive \(r\) by §5 and [G], and the signed family is smooth through zero. A flat function of \(st\) divided by \(s^N\) extends as \(t^N\) times a flat function of \(st\). For the remaining part integrate from \(0\) to \(f\) along the line segment. Differentiating a critical value in the \(f\) direction holds \(z'\) fixed because its variation term is zero. The derivative of the length at fixed \(z'\) has the factor \(s^N\) and is flat in \(t\) after removing that factor by §5.2. This proves the claimed extension, also for derivatives of the map.

Here is the exact derivative in a direction \(\psi\in\mathcal E\) supported where the fixed cutoff is one. Write \(\phi(v)=\psi(t|v|,\arg v)\), \(\Gamma_\sigma\) for the union of the three arcs and \(\Omega_{i,\sigma}\) for the two cells in the scaled metric (5). By §5.3,
\[
 D_f\mathcal D(s,f)\psi
   =\sum_{\sigma=\pm1}\sigma\left\{
         \int_{\Gamma_\sigma}\phi\,dl
          -2\sum_{i=1}^2\Pi_{i,\sigma}\int_{\Omega_{i,\sigma}}\phi\,dA
                              \right\}.                         \tag{10}
\]
Indeed the direct length variation has factor \(s^N\phi\); each shape area variation cancels its direct metric counterpart \(2s^N\int\phi\,dA\) by the exact area equations. Constrained stationarity gives the length effect of these shape variations. The factor \(s^N\) cancels in (9). The identity holds on the parameter axes by continuity.

### 6.1 Moving radial coordinates on the cone

Write \(n(\theta)=(\cos\theta,\sin\theta)\), \(\theta\in J\) as in §4. The two exposed boundaries in the cone have the form
\[
  v=\lambda_\sigma(t,\theta)n(\theta),\qquad
  U_\sigma(t,\theta)=t\lambda_\sigma(t,\theta),\qquad 0\le t\le2.
\]
Dependence on \((s,f)\) is suppressed. These functions are smooth tame by transversality, the arc parametrization and §3. At \(s=0\), the \(\lambda_\sigma\) are independent of \(t\), with \(\lambda_+>\lambda_->0\) on \(J\). On a smaller parameter neighborhood both \(U_\sigma\) have uniformly positive \(t\)-derivatives. Shrink \(J\) and the neighborhood so that constants \(d_1<d_2\) satisfy
\[
                \sup_J U_+(1,\cdot)<d_1<d_2<\inf_J U_+(2,\cdot)
\]
uniformly; the fixed radial cutoff is one throughout this range and below it. Let \(T_+(\rho,\theta)\) be the tame inverse of \(U_+(\cdot,\theta)\) on \(0\le \rho\le d_2\). Its value at zero is zero; near this endpoint the implicit argument can also be made using fixed smooth extensions to negative \(t\). Put
\[
  a_+(t,\theta)=t,\quad a_-(t,\theta)=T_+(U_-(t,\theta),\theta)
                                            \quad(0\le t\le1).
\]
At \(s=0\), \(a_-=t\lambda_-/\lambda_+\). Thus after shrinking there is \(0<c_*<1\) with
\[
           0<\partial_t a_-\le c_*,\qquad 0\le a_-\le c_* t .      \tag{11}
\]
The ratios \(a_\sigma/t\) extend smoothly and tamely.

Take a fixed nonnegative smooth \(\eta\) supported in the interior of \(J\), with positive integral, and a smooth radial cutoff \(\chi\) equal to one through \(d_1\) and zero near and beyond \(d_2\). For \(b_0\in\mathcal Y\), let \(\widetilde b_0\) be its fixed tame extension through 1 to \([0,2]\). Use the directions
\[
       \psi(\rho,\theta)=\eta(\theta)\chi(\rho)
                                   \widetilde b_0(T_+(\rho,\theta))  \tag{12}
\]
extended by zero off the patch. These are flat at \(\rho=0\) and depend smoothly and tamely on the parameters and \(b_0\), linearly in \(b_0\). The use of a **moving** coordinate is only to choose a right inverse at each point of the nonlinear problem. Formula (10) is applied to this direction, not differentiated through the choice of direction.

Let \(\ell_\sigma(t,\theta)\) be the metric speed of the exposed arc in angle and \(m(v)=\sqrt{\det G_{s,t,f}(v)}\) as before. The length terms of (10) give
\[
       A(t)b_0(t)-\int_J\eta(\theta)\ell_-(t,\theta)
                                      b_0(a_-(t,\theta))\,d\theta ,
 \qquad A(t)=\int_J\eta(\theta)\ell_+(t,\theta)\,d\theta\ge A_*>0.
\]
Only the larger chamber contributes to each area integral. In the \(v\)-plane integrate radially from zero to \(\lambda_\sigma\), substituting \(t|v|=U_+(a_\sigma u,\theta)\), \(0\le u\le1\). With \(w=a_\sigma u\), its contribution including sign is
\[
 \int_J\int_0^1 B_\sigma(t,\theta,u)\, b_0(u a_\sigma(t,\theta))\,du\,d\theta ,
\]
where
\[
 B_\sigma=-2\sigma\Pi_{1,\sigma}\eta(\theta)
       (a_\sigma/t)^2 u\,\lambda_+(w,\theta)\,\partial_t U_+(w,\theta)\,
       m\!\left((a_\sigma/t)u\lambda_+(w,\theta)n(\theta)\right).    \tag{13}
\]
Here \(\partial_t U_+(w,\theta)\) means the first-variable derivative evaluated at \(w\). This substitution includes the polar Jacobian \(|v|\,d|v|\). All coefficients are smooth tame up to the axes: in the last factor the polar inputs to \(f\) are \(U_+(w,\theta),\theta\), even as \(u\to0\). These formulas account for the entire response, since the rays meet no other arcs or chambers inside the support.

### 6.2 A smooth tame right inverse

Divide the equation for (10) by \(A(t)\). With (12), the resulting operator on \(\mathcal Y\) has form \(I+K\), where \(K b_0\) is the sum of integrals of
\[
                C(t,y)b_0(\varphi(t,y))
\]
over fixed compact \(y\)-domains, with smooth tame coefficients. There is one term with \(\varphi=a_-\) and two with \(\varphi=u a_\sigma\). Thus \(|\partial_t\varphi|\le1\), \(\varphi(0,y)=0\). The trace term has \(\varphi/t\le c_*<1\); the other two have \(\varphi/t\le u\). All the unweighted \(C\)'s are bounded uniformly in a parameter neighborhood.

Write \(b_0=t^L b_1\) for a fixed large integer \(L\), and divide the right hand side by \(t^L\) as well. On flat functions these are mutually inverse tame operations. The resulting \(I+K_L\) replaces each coefficient \(C\) by \(C_L=C(\varphi/t)^L\). For a single \(L\) we have locally uniformly
\[
       \sup_t\sum_{\rm terms}\int |C_L(t,y)|\,dy
                    \le C_0\big(c_*^L+(L+1)^{-1}\big)<1/2=:\nu.   \tag{14}
\]
We prove the required inverse estimates, rather than inferring smooth inversion from a sup-norm Neumann series alone.

For a smooth right hand side \(b_2\), the equation \(b_1+K_L b_1=b_2\) has a unique continuous solution by (14). It is smooth. Indeed in derivative order \(k\) the top term of \(\partial_t^k K_L b_1\) has coefficient \(C_L(\partial_t\varphi)^k\) on \(b_1^{(k)}(\varphi)\); it has the same bound \(\nu\). The other terms use strictly lower derivatives of \(b_1\). On any fixed \(C^k\) space the operator is a contraction in an equivalent norm \(\sum_{i=0}^k \epsilon^i\|b_1^{(i)}\|_\infty\), taking \(\epsilon>0\) sufficiently small for that \(k\) and bounded coefficients through order \(k\). The solutions for all \(k\) agree. This also gives continuity in every \(C^k\) by subtracting the equations: apply the locally bounded inverse to the change of data and the change of operator acting on the fixed old solution. For flat \(b_2\) evaluation at zero in successive derivative orders forces flatness of \(b_1\), since the top coefficient there has absolute value at most \(\nu\) and all lower terms vanish by induction.

To check tameness let \(M_k=1+\sum(\|C_L\|_{C^k}+\|\varphi\|_{C^k})\), summing over terms. Work locally with \(M_1,\|b_2\|_{C^1}\) bounded, so \(\|b_1\|_{C^1}\) is bounded too. For \(k\ge2\), every nontop product in order \(k\) consists, up to constants, of
\[
          C_L^{(d)}(b_1^{(j)}\circ\varphi)
                     \prod_{i=1}^{j}\partial_t^{e_i}\varphi ,
 \qquad d+\sum e_i=k,\quad e_i\ge1,\quad j<k .
\]
The derivatives on coefficients here are in \(t\). For \(j\ge1\), interpolation as in §3 bounds the product by a constant times
\[
 M_k^{(\max(d-1,0)+k-d-j)/(k-1)}
           (1+\|b_1\|_{C^k})^{(j-1)/(k-1)} .
\]
The exponents sum to at most one, and the second is strictly less than one. For \(j=0\) the bound is a constant times \(M_k\). The same lower-order estimate applies below order \(k\), with the same interpolation endpoints. After absorption against \(1-\nu\) this yields
\[
                 \|b_1\|_{C^k}\le C_k(\|b_2\|_{C^k}+M_k).
\]
Thus the inverse family on \(\mathcal Y\) is continuous and tame. The forward linear family is smooth tame by composition, integration and fixed division. [Ham, II, Theorem 3.1.1] now gives smooth tameness of the inverse family. Undoing the weight, the division by \(A\), and using (12) gives a smooth tame family of linear right inverses \(R_{s,f}\) for \(D_f\mathcal D(s,f):\mathcal E\to\mathcal Y\).

## 7. Solving the nonlinear problem

Apply [Ham, III, Theorem 1.1.3] to
\[
                 (s,f)\longmapsto (s,\mathcal D(s,f))
                  \quad\text{in }\mathbb R\times\mathcal Y
\]
from an open neighborhood in \(\mathbb R\times\mathcal E\). A smooth tame linear right inverse to its derivative throughout this neighborhood sends
\[
             (\dot s,y)\longmapsto
                 \big(\dot s,\ R_{s,f}(y-\partial_s\mathcal D(s,f)\dot s)\big).
\]
Local surjectivity at \((0,0)\) thus gives solutions with output \((s,0)\) for arbitrarily small **positive** \(s\).

The physical metric (6) can be made close in any prescribed finite norm \(C^m\), \(m\ge4\), by using \(N>\max(m,5)\) from the outset and restricting the input neighborhood so that \(\|f\|_{C^{2m}}\) is bounded. Indeed the fixed-scale polar extension of \(f\) into the Cartesian disk has \(C^m\) norm at most \(C_m\|f\|_{C^{2m}}\). A Cartesian derivative of order \(j\le m\) is a sum of bounded angular factors times \(\rho^{i-j}\partial_\rho^i\partial_\theta^k f\) for \(i+k\le j\); use flatness and \(j-i\) radial integrations to cancel the negative power. This proves the bound, and further integrations prove smooth flatness at the center. This estimate with a doubled index is used only now, not as a tame estimate. The scaled exponent therefore has \(C^m\) size \(O(s^{N-m})\), with support shrinking to the peak. Finite norms suffice for any prescribed neighborhood in the smooth topology. The peak conditions persist and its metric jet is unchanged.

For one such fixed solution, §5.3 and (9) give (3) on a sufficiently small positive interval. The unique local zero of \(L_g\) is therefore exactly \(H(V)\). Section 2 gives the full stated counts, proving Theorem 1.

## 8. Prescribing closed sets and contact orders

For necessity under the peak conditions, the tie set at \(p_0\) near zero is the relatively closed zero set of \(P_g(V)-p_0\). At any positive area in this window the two competing physical lengths are smooth, with difference
\[
       rD_g(p_0,r)=V^3\big(p_0-P_g(V)\big)\,B(V),\qquad
       B(V)=\int_0^1\partial_p L_g(P_g(V)+u(p_0-P_g(V)),\sqrt V)\,du .
\]
The factor \(B\) is nonvanishing after decreasing the window by (2). The minimum of two equal smooth values has unequal one-sided derivatives exactly if their derivatives differ. At any accumulating zero all derivatives of the difference vanish by Taylor's theorem. Thus a corner must occur at an isolated tie, and at such a tie it occurs exactly for order one. Higher odd orders switch the preferred sign but give no derivative jump; even orders do not switch it.

For the converse choose any positive integer \(m_x\) for each isolated point \(x\) of \(F\), with \(m_x=1\) exactly for \(x\in C\). We construct a smooth real function \(h\) flat at zero, with zero set \(F\) on \((0,\epsilon)\), flat at every accumulation point of \(F\) there and with the prescribed orders at the isolated points.

Let \(F'\) be the relatively closed set of accumulation points in \((0,\epsilon)\) and \(U=(0,\epsilon)\setminus F'\). In each interval component of \(U\), the set of isolated zeros is locally finite. Choose signs on the complementary intervals by fixing one initial sign and reversing it exactly across points with \(m_x\) odd. This is consistent since between any two interior nonzero points there are only finitely many intervening zeros. On disjoint small intervals about the zeros use the functions \(\pm(V-x)^{m_x}\) with the chosen adjacent signs. One can choose these intervals locally finite in \(U\), for example with radii less than a quarter of the distance to the other zeros or to the component boundary. Interpolate to the signed constants on the remaining intervals by smooth cutoffs; the interpolation combines quantities of the same strict sign away from a zero. This gives a smooth \(h_0\) on \(U\) with the required isolated orders.

Take a countable locally finite smooth nonnegative partition of unity \((\eta_j)\) with compact supports in \(U\). Extend each \(\eta_j h_0\) by zero to the real line and set
\[
                   h=\sum_{j\ge1}
             \frac{2^{-j}\eta_j h_0}{1+\|\eta_j h_0\|_{C^j(\mathbb R)}} .
\]
For empty \(U\) take \(h=0\). Otherwise the sum converges smoothly and is flat off \(U\), including at zero. On \(U\) it is \(h_0\) times a strictly positive smooth function. This proves all the required sign and jet assertions, with no uniform separation of the isolated set and no bound on its assigned orders.

Use the formal construction of §2 **once** with constant target \(p_0\). The resulting baseline meets (4) also for every \(H=p_0+h\) just constructed. Such \(H\) remains in \((0,1/2)\) near zero. The second assertion of Theorem 1 now gives the exact curve with that same baseline jet. The physical-length factorization proves all assertions of Theorem 2.

## Dependencies, context and limits

* [G] [Generic uniqueness and the coexistence curve of small surface double bubbles](https://github.com/blakestone-x/math/blob/1d5227e179cc1df8bcc77aacd057c6f736323b17/Square-Partitions/generic-small-surface-double-bubble-phase-3454/theorem.md), SHA-256 f2b49549fec9b0652a24ce114272eed9e63caca5200cf90d8efef115efa6768b, especially §§2–4. We require only the geometric simple-root criterion and the triangular variation, not the generic nonzero-speed condition.
* [Q] [A sharp third-moment ratio for planar double bubbles](https://github.com/blakestone-x/math/blob/4a8ce14d2d5f433ec4e02b22c560cca034015af5/Square-Partitions/sharp-planar-double-bubble-moment-ratio-3450/theorem.md), including its [interval certificate](https://github.com/blakestone-x/math/blob/4a8ce14d2d5f433ec4e02b22c560cca034015af5/Square-Partitions/sharp-planar-double-bubble-moment-ratio-3450/verify.js).
* [R] [Small double bubbles on closed surfaces: an exact frame-bundle reduction](https://github.com/blakestone-x/math/blob/158c520dbd4c83eedffb03cec2d0f73974c22d51/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md), in particular §4.
* [S] [Curvature jets select the axis and the labeled sides of small double bubbles](https://github.com/blakestone-x/math/blob/5835518f3ef024990e4efd7af9e845e47a5a4401/Square-Partitions/curvature-axis-selection-small-double-bubbles-3441/theorem.md), especially (13)–(14).
* [Ham] R. S. Hamilton, [The inverse function theorem of Nash and Moser](https://doi.org/10.1090/S0273-0979-1982-15004-2), Bull. Amer. Math. Soc. (N.S.) 7 (1982), 65–222, Part II §§1–3 and Part III Theorem 1.1.3.

A related earlier construction, [infinitely many corners on one smooth torus](https://github.com/blakestone-x/math/blob/b891705a3fe5e5f63c219bb5f9c0c7968e84aad9/Square-Partitions/infinitely-many-small-surface-double-bubble-corners-3446/theorem.md), works simultaneously along every fixed unequal ratio. Here one prescribes a whole curve through **one** chosen unequal share and controls all sufficiently small areas, not just selected intervals. The cone and strict delay are not asserted at equal shares. No assertion concerns vanishing-share uniformity, analytic metrics or the large-volume regime. The literature screen of December 17, 2026 included surface double bubbles, Riemannian profile regularity, inverse profile questions and prescribed transitions. No bibliographic priority, external peer review or formal verification is claimed.
