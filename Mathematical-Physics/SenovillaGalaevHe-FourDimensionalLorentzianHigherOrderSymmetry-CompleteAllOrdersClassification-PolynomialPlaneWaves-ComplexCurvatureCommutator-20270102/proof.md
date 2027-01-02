# Complete local classification of four-dimensional proper higher-order symmetric Lorentzian manifolds

2 January 2027 — research manuscript.

## Abstract

Every smooth properly \(r\)-symmetric Lorentzian four-manifold, for every integer \(r\ge2\), is locally a polynomial plane wave:
\[
g=2\,du\,dv+(dx^1)^2+(dx^2)^2+x^T A(u)x\,du^2,
\quad A=A^T,\quad \deg A=r-1.
\]
Conversely every such metric has the stated proper order. This extends the classical second- and third-order classifications to every finite order in spacetime dimension four, without the Einstein, conformally flat, pp-wave, or fixed transverse connection hypotheses.

We use He’s recently established arbitrary-order parallel-null-field theorem, not as a new contribution. With its associated two-dimensional screen, the transverse surfaces must have constant curvature by the Riemannian higher-order symmetry theorem. A nonzero screen-curvature region is locally symmetric, by reducing its mixed curvature to a scalar Killing-potential equation, eliminating the curved scale via a rational pole obstruction, and excluding a residual magnetic rotation by parallel-frame geodesic curvature. Thus proper higher-order symmetry forces flat screen slices. For the remaining mixed curvature, a complex eigenpair and null-frame shift construct a curvature endomorphism fixing one vector and acting nontrivially on the other. Repeated ordered curvature commutators on the scalar screen-curvature two-form then give a nonzero factorial identity, contradicting its finite-order covariant derivative vanishing. This forces the pp-wave condition and the previously proved all-order pp-wave classification finishes the result. The local classification in general dimension above four remains outside the theorem.

## 1. Statement and antecedents

On a connected smooth Lorentzian manifold write \(\nabla^rR=0\) for the full ordered \(r\)-th covariant derivative of the curvature tensor, not a symmetrized or traced condition. The order \(r\ge2\) is proper when \(\nabla^{r-1}R\ne0\). In this case \(\nabla^{r-1}R\) is nonzero at every point, because it is parallel and the manifold is connected.

**Theorem 1.** Let \(r\ge2\) and let \((M,g)\) be a connected smooth Lorentzian manifold of dimension four. If it is properly \(r\)-symmetric then every point has a coordinate neighborhood in which
\[
g=2\,du\,dv+dx_1^2+dx_2^2+x^T A(u)x\,du^2,\qquad
A(u)=A(u)^T,\quad \deg A=r-1 .
\tag{1}
\]
Here the entries of \(A\) are real polynomials, with at least one entry of degree exactly \(r-1\). Conversely, (1) with that degree condition is properly \(r\)-symmetric. No global causal, completeness, simple-connectivity or field-equation assumption is required for this local theorem. A nonsimply-connected original manifold need not carry a global parallel null field.

The classical second-order results of Blanco–Sánchez–Senovilla and Alekseevsky–Galaev, and Galaev’s third-order theorem, already prove this statement at \(r=2,3\) (including the full higher-dimensional local classification at those orders). Senovilla [S24, Theorems 9–10 and the discussion after Theorem 10] and Galaev [G15, Conclusion] explicitly identify the general exhaustion for \(r\ge4\) as unresolved. We distinguish the present four-dimensional all-order result from the full arbitrary-dimensional problem.

There are two nonclassical inputs. First, He [H26, Theorem 1] proves that every connected simply connected properly \(r\)-symmetric Lorentzian manifold of dimension at least three admits a global nonzero parallel null field for every \(r\ge2\). His discussion on p. 5 explicitly stops short of classifying the resulting arbitrary higher-order Brinkmann metrics. We use this prior result on the universal cover, for the local purpose. Second, the all-order pp-wave classification [P27, Theorem 1] proves that if the metric is already a pp-wave, meaning \(R(X,Y)=0\) for all \(X,Y\in p^\perp\) for its parallel null field \(p\), then \(\nabla^rR=0\) holds exactly for the polynomial plane-wave metrics, with the stated proper degree condition. Its proof and its restricted four-dimensional Einstein/conformal corollaries do not assume or establish the present arbitrary four-dimensional reduction to pp-waves. We will establish that reduction here.

In addition we use the classical positive-definite Riemannian higher-order symmetry theorem [T72; S24, Theorem 6(a)] and the standard Brinkmann and pp-wave local coordinate theorems [L06; RAC23].

## 2. General Brinkmann coordinates and horizontal frame

Pass locally through the universal cover to obtain a nonzero parallel null field \(p\) by [H26]. The general local Brinkmann coordinate theorem gives
\[
g=2\,du\,dv+h_u(x)+2\,du\,A(u,x)+2H(u,x)du^2,
\qquad p=\partial_v ,
\tag{2}
\]
where \(h_u\) is an arbitrary smooth two-dimensional positive-definite metric, \(A=A_i(u,x)dx^i\) an arbitrary real transverse one-form, \(H\) a smooth real function, and all coefficients are independent of \(v\). We write \(2du\,A\) for the symmetric cross term, so \(g_{ui}=A_i\). No simplification of \(h_u\) or \(A\) has yet been imposed.

Let \(q=\partial_u-Hp\). For a transverse vector field \(X\) in the \(x\)-coordinates, let \(\bar X=X-A(X)p\) be its horizontal representative. Then \(p,q\) are null, \(g(p,q)=1\), and all horizontal vectors are orthogonal to \(p,q\) with inner product \(h_u\). For \(u\)-independent transverse lifts,
\[
[\bar X,\bar Y]=\overline{[X,Y]}-d_x A(X,Y)p,\qquad
[q,\bar X]=(XH-\dot A(X))p.
\tag{3}
\]
Dot or prime denotes \(u\)-differentiation in the displayed coordinates. Write \(D^u\) for the transverse Levi-Civita connection of \(h_u\) and define endomorphism \(B\) and vector \(Z\) by
\[
h_u(BX,Y)=\tfrac12\big(\dot h_u(X,Y)+d_x A(X,Y)\big),\qquad
h_u(Z,X)=\dot A(X)-d_xH(X).
\tag{4}
\]
The Koszul formula gives
\[
\begin{aligned}
&\nabla p=0,\qquad
\nabla_{\bar X}q=\overline{BX},\qquad
\nabla_q q=\bar Z,\\
&\nabla_{\bar X}\bar Y
   =\overline{D^u_XY}-h_u(BX,Y)p,\qquad
\nabla_q\bar X=\overline{BX}-h_u(Z,X)p .
\end{aligned}
\tag{5}
\]
If \(X\) has \(u\)-dependent coefficients, add \(\overline{\dot X}\) to the last identity.

For explicit verification, use (3) in the Koszul expression for \(2g(\nabla_{\bar X}q,\bar Y)\): the only remaining terms are \(\dot h_u(X,Y)\) and \(g(q,[\bar Y,\bar X])=d_x A(X,Y)\). Since \(q,p\) are null with \(p\) parallel, this derivative is horizontal. Similarly \(2g(\nabla_q q,\bar X)=-2g(q,[q,\bar X])=2(\dot A-d_x H)(X)\). The transverse component of \(\nabla_{\bar X}\bar Y\) is the Koszul expression for \(D^u_XY\); its null part is \(-g(\bar Y,\nabla_{\bar X}q)p\), yielding the fourth formula. Torsion freeness with (3) gives the last formula. These calculations do not require the transverse connection to be fixed in \(u\).

We use the curvature operator \({\cal R}(X,Y)=[\nabla_X,\nabla_Y]-\nabla_{[X,Y]}\) and the covariant convention
\[
R(X,Y,V,W)=g({\cal R}(X,Y)W,V).
\tag{6}
\]
In this convention \(R_{uiuj}=-H_{ij}\) in a Euclidean pp-wave. By parallelness of \(p\) and algebraic curvature symmetries, \(R\) vanishes with \(p\) in any slot. Moreover for every \(k\ge0\),
\[
\nabla^kR\text{ vanishes if any curvature or derivative slot is }p.
\tag{7}
\]
For curvature slots this follows by differentiating their zero identities since \(\nabla p=0\). In Brinkmann coordinates all coefficients and every curvature derivative component are \(v\)-independent (induct using Christoffel symbols), and all Christoffel symbols with a lower \(v\) vanish. Hence an outermost derivative along \(p=\partial_v\) gives zero. The inner derivative slots vanish by differentiating their zero identities with the parallel field \(p\). This proves (7).

The all-transverse curvature is exactly
\[
R(\bar X,\bar Y,\bar V,\bar W)=R_{h_u}(X,Y,V,W).
\tag{8}
\]
This follows from the fourth formula of (5), since all its null additions are multiples of \(p\) and \([\bar X,\bar Y]\) differs from the horizontal lift of \([X,Y]\) only by a multiple of the parallel field \(p\). The fully spatially restricted \(k\)-th covariant derivative is likewise \((D^u)^k R_{h_u}\): every derivative slot and curvature slot is horizontal, so the corrections along \(p\) in (5) vanish by (7), and at fixed \(u\) ordinary transverse derivatives are \(D^u\). Thus
\[
(D^u)^rR_{h_u}=0.
\]
The local Riemannian higher-order symmetry theorem implies \(D^uR_{h_u}=0\) for every \(u\). In dimension two, \(R_{h_u}\) equals the Gaussian curvature times the usual metric area tensor, so \(D^uR_{h_u}=0\) is precisely that its Gaussian curvature is constant in \(x\) on a connected coordinate slice:
\[
K=K(u).
\tag{9}
\]

## 3. Local gauge with fixed transverse connection on constant-curvature regions

On a neighborhood where \(K(u)\ne0\), choose \(u_*\) in that interval and put \(a(u)^2=K(u_*)/K(u)>0\). The Riemannian metrics \(a(u)^{-2}h_u\) have the same constant Gaussian curvature \(K(u_*)\). There is a smooth \(u\)-dependent local coordinate identification of all these rescaled metrics with one fixed local constant-curvature metric \(h_0\). To see this directly, choose a fixed transverse point and a smooth orthonormal frame for the rescaled metrics there, then use their Riemannian exponential maps on a common small ball of tangent coordinates. The exponential maps and their inverse charts depend smoothly on parameters by smooth ODE dependence and the inverse function theorem (after shrinking the product neighborhood). The local metric in these normal coordinates is independent of \(u\), because the Gauss lemma and radial Jacobi equation in the prescribed constant curvature give the common polar form with radial factor solving \(s''+K(u_*)s=0,\ s(0)=0,s'(0)=1\). The polar form extends smoothly at the origin. Thus (2) in these \(u\)-dependent coordinates has
\[
h_u=a(u)^2 h_0
\tag{10}
\]
with \(A,H\) newly determined smooth functions. The \(du\,dx\) cross term can change, but remains arbitrary as allowed in (2). The common transverse connection will now be denoted \(D\). If \(K=0\) on a neighborhood, the identical normal-coordinate argument without rescaling yields \(h_u=dx_1^2+dx_2^2\), also with new unrestricted \(A,H\).

Choose a local orientation on the two-dimensional transverse chart and let \(J\) be its rotation by \(+\pi/2\) with respect to \(h_0\) (or the fixed Euclidean metric in the flat case). This is also the rotation for every \(h_u=a^2h_0\), and is independent of \(u\). Put \(\omega(X,Y)=h_u(JX,Y)\). Then \(D J=0\), \(D\omega=0\). Define real \(f=f(u,x)\) by
\[
d_x A=2f\omega .
\tag{11}
\]
For \(h_u=a^2 h_0\) put \(b=a'/a\); in the flat gauge let \(b=0\). From (4),
\[
B=bI+fJ,\qquad D_XB=df(X)J.
\tag{12}
\]

On either such neighborhood, the screen connection in the horizontal coordinates is \(D\) along \(\bar X\) and \(\partial_u+B\) along \(q\) by (5). Its curvature on \(q,\bar X\) is \(-D_XB=-df(X)J\), because \(D\) does not depend on \(u\) and the bracket \([q,\bar X]\) is along \(p\), whose induced connection derivative of the lifted frames is zero. Hence, with all capital spatial letters transverse, the exact curvature components are
\[
\begin{aligned}
R(\bar X,\bar Y,\bar V,\bar W)&=K\,\omega(X,Y)\omega(V,W),\\
R(q,\bar X,\bar Y,\bar W)&=df(X)\,\omega(Y,W),\\
R(q,\bar X,q,\bar Y)&=h_u(D_XZ-(B'+B^2)X,Y).
\end{aligned}
\tag{13}
\]
The first is the two-dimensional constant-curvature formula. The second is the screen-curvature calculation above lowered using (6): \(h_u(-df(X)JW,Y)=df(X)\omega(Y,W)\). For the third use (5) to compute the transverse component of \({\cal R}(\bar X,q)q\), which is \(D_XZ-(B'+B^2)X\): the bracket correction is along \(p\), hence zero on \(q\). The pair symmetries in (6) then give the stated component. There are no further independent curvature components by (7) and skew symmetry of each pair. This includes possible spatially varying \(f\).

## 4. A nonzero screen-curvature region cannot be proper higher-order symmetric

We give this step without assuming \(A=0\). Work on a neighborhood with \(K\ne0\) and (10).

### 4.1. Spatial derivative recurrence and a tensor rigidity lemma

For each \(k\ge0\) and specified set \(S\) of curvature-slot positions occupied by \(q\), write \(T_{k,S}\) for the restriction of \(\nabla^kR\) to all \(k\) derivative slots horizontal and all other curvature slots horizontal. Treat it as a tensor field on the transverse slice in all remaining arguments. From (5) and (7), the exact recurrence in new outermost spatial direction \(X\) is
\[
T_{k+1,S}(X,\ldots)
 =D_X T_{k,S}(\ldots)
  -\sum_{i\in S}T_{k,S\setminus\{i\}}
            (\ldots;\text{slot }i=BX,\ldots).
\tag{14}
\]
The derivative \(D_X\) acts on all the earlier derivative slots and the existing horizontal curvature slots. The actual Lorentzian correction to any such slot is along \(p\), so it vanishes by (7). The \(q\) slots contribute \(\nabla_{\bar X}q=\overline{BX}\), giving exactly the minus sum, with the displayed ordering. No derivative directions are interchanged. Only \(|S|=0,1,2\) need be considered, since the curvature skew pair identities persist under derivatives.

In particular \(T_{k,\varnothing}=0\) for every \(k\ge1\), by (8), (9). Thus when \(|S|=1\), (14) gives
\[
T_{k,S}=D^{k-1}T_{1,S},\quad k\ge1,
\tag{15}
\]
even when \(DB\ne0\). This follows inductively because the source in (14) is \(T_{k,\varnothing}=0\) for \(k\ge1\). Hence \(D^{r-1}T_{1,S}=0\) by the assumed \(\nabla^rR=0\).

We use the following Riemannian tensor lemma.

**Lemma.** On a connected locally symmetric nonflat locally irreducible Riemannian manifold, any smooth tensor \(U\) (of any finite tensor type) with \(\nabla^j U=0\) for some finite positive integer \(j\) is parallel.

**Proof.** If not, take the least vanishing order \(j_0\ge2\), set \(V=\nabla^{j_0-2}U\), and regard its nonzero parallel derivative \(T=\nabla V\) as a morphism \(\mathcal B:TL\to E\), where \(E\) is the appropriate tensor bundle of \(V\). The kernel is holonomy invariant, so \(\mathcal B\) is injective by irreducibility; if dimension of the tensor target is too small this already gives a contradiction. Otherwise use the Riemannian induced positive metrics to form the parallel left inverse \(\mathcal L=(\mathcal B^*\mathcal B)^{-1}\mathcal B^*\). The vector field \(Y=\mathcal L(V)\) satisfies \(\nabla_XY=X\), so the curvature commutator yields \({\cal R}_h(X,Z)Y=0\). Since the Riemannian curvature is parallel, Ambrose–Singer says its endomorphisms at a point generate the restricted holonomy Lie algebra (parallel transports of curvature give the same tensor). Its fixed-vector subspace is zero by irreducibility and nonflatness. Thus \(Y=0\) everywhere, a contradiction. No completeness is used.

Each nonzero constant-curvature two-dimensional Riemannian slice is locally irreducible: at any point the curvature endomorphisms include a nonzero multiple of \(J\), whose real two-dimensional representation is irreducible. Consequently (15) and the lemma imply \(D T_{1,S}=0\) for each one-\(q\) pattern.

### 4.2. The mixed curvature gives a Killing-potential equation

Take the pattern \(S=\{1\}\), so the curvature slots are \((q,\bar Y,\bar V,\bar W)\). By the second equation of (13), its first derivative has the transverse coefficient
\[
\begin{aligned}
T_{1,\{1\}}(X;Y,V,W)
 &=\big(D^2 f(X,Y)-K\omega(BX,Y)\big)\omega(V,W)\\
 &=\big(D^2 f(X,Y)+Kf\,h_u(X,Y)-Kb\,\omega(X,Y)\big)\omega(V,W).
\end{aligned}
\tag{16}
\]
For the first equality use (14) at \(k=0\); for the second use \(\omega(BX,Y)=b\omega(X,Y)-f h_u(X,Y)\). Since \(T_{1,\{1\}}\) is \(D\)-parallel, \(D\omega=0\), and \(K,b\) are independent of transverse \(x\), the symmetric tensor \(D^2 f+K f h_u\) is \(D\)-parallel. A parallel symmetric endomorphism of the real irreducible two-dimensional screen is a scalar; its trace shows the scalar is smooth in \(u\) and independent of \(x\). Thus
\[
D^2(f-f_0)=-K(f-f_0)h_u,\qquad
 f_0(u)=\frac{1}{2K}\operatorname{tr}_{h_u}(D^2 f+Kf h_u).
\tag{17}
\]
This is a scalar Killing-potential equation. Define a transverse vector field
\[
W=\frac1K J\operatorname{grad}_{h_u}(f-f_0).
\tag{18}
\]
Equation (17) and \(DJ=0\) give \(D_X W=-(f-f_0)JX\). Hence \(W\) is Killing for \(h_u\), and therefore for \(h_0\), because \(h_u=a^2h_0\) with \(a\) constant on each slice. Also
\[
d_x(W^\flat)=-2(f-f_0)\omega,\qquad W^\flat=h_u(W,\cdot).
\tag{19}
\]
This is obtained by subtracting \(h_u(D_YW,X)\) from \(h_u(D_XW,Y)\).

Use a local \(u\)-dependent coordinate change \(x=\phi_u(y)\), where \(\partial_u\phi_u=W(u,\phi_u)\) and \(\phi_{u_*}\) is the identity. Smooth local existence yields such a family on a smaller product box. Since every \(W(u,\cdot)\) is Killing for the single metric \(h_0\), its time-dependent local flow preserves \(h_0\): \(\partial_u(\phi_u^*h_0)=\phi_u^*{\cal L}_{W(u)}h_0=0\). It is orientation preserving as it starts at the identity. Thus the new transverse metric is still \(a^2h_0\). The cross one-form in the new coordinates is
\[
A_{\rm new}=\phi_u^*(A+W^\flat):
\]
this follows by substituting \(dx=d\phi_u\,dy+Wdu\) into (2), keeping the terms linear in \(du\,dy\). Consequently (11), (19) give
\[
d_y A_{\rm new}=2 f_0(u)\phi_u^*\omega=2 f_0(u)\omega.
\tag{20}
\]
The function \(H\) also changes smoothly via the \(du^2\) terms; no restriction is needed on its new value. We now use these new coordinates and rename \(f_0\) as \(f\). In particular
\[
f=f(u),\qquad DB=0,\qquad R(q,\bar X,\bar Y,\bar W)=0.
\tag{21}
\]

### 4.3. Vanishing screen acceleration and elimination of the curved scale

Under (21), the recurrence (14) simplifies further. With one \(q\), its zeroth derivative vanishes, its first derivative is an insertion of spatially parallel \(B\) into spatially parallel \(R_{h_u}\), and all higher derivatives with one \(q\) vanish (use (14) inductively). With two \(q\)'s, it follows that
\[
T_{1,S}=D T_{0,S},\quad
T_{2,S}=D^2 T_{0,S}+{\cal E}_S,\quad
T_{k,S}=D^k T_{0,S}\quad(k\ge3),
\tag{22}
\]
where \({\cal E}_S\) consists of two insertions of \(B\) into \(R_{h_u}\) with fixed signs, hence is \(D\)-parallel. The last identity follows by a further derivative and vanishing of the one-\(q\) restrictions at orders at least two. This is the same ordered recurrence for each particular slot pattern, not a commuting-derivative approximation.

For slots \((q,\bar X,q,\bar Y)\), the last formula in (13) and \(DB=DB'=0\) give
\[
D^kT_{0,S}=h_u(D^{k+1}Z,\cdot)
\]
with the appropriate remaining slots, for \(k\ge1\). Choose \(k=\max(r,3)\); this is zero by (22). By the Riemannian tensor lemma, \(Z\) is \(D\)-parallel. There is no nonzero parallel vector on a curved constant-curvature two-dimensional slice, so
\[
Z=0.
\tag{23}
\]

The two-\(q\) curvature component in (13) is symmetric in \(X,Y\). With (23) this says \(B'+B^2\) is selfadjoint. Writing \(B=bI+fJ\) and \(J^2=-I\), its skew part is \((f'+2bf)J\). Therefore
\[
f'+2bf=0,\qquad f(u)a(u)^2=\gamma
\tag{24}
\]
for a real constant \(\gamma\) on the neighborhood's \(u\)-interval.

Now \(\nabla_q q=0\) by (5), so a local integral curve of \(q\) is an affinely parametrized null geodesic with \(u'=1\) and constant transverse coordinate. Along it take an \(h_u\)-orthonormal transverse frame satisfying \(E_i'=-BE_i\) at the fixed transverse point, initialized orthonormally. Its norm and inner products are preserved because \(h_u'=2b h_u\) and the symmetric part of \(B\) is \(bI\). By (5), (23), each full horizontal lift \(\bar E_i\) is parallel along \(q\). Therefore
\[
R(\bar E_1,\bar E_2,\bar E_1,\bar E_2)=K(u)=K(u_*)a(u)^{-2},
\tag{25}
\]
and
\[
R(q,\bar E_i,q,\bar E_i)
=-\big(b'+b^2-f^2\big)
=-(a''/a-f^2)
\tag{26}
\]
are contractions of curvature by parallel fields along an affinely parametrized geodesic. Each has its \(r\)-th ordinary derivative zero by \(\nabla^rR=0\). Such a geodesic is available at every \(u\), so as scalar functions on the interval
\[
P=a^{-2},\qquad Q=a''/a-f^2
\]
are real polynomials. By (24), \(f=\gamma P\) and hence also \(a''/a=Q+\gamma^2P^2\) is a polynomial. Since \(a=P^{-1/2}\), this polynomial equals
\[
\frac34\left(\frac{P'}P\right)^2-\frac12\frac{P''}P.
\]
If \(P\) were nonconstant, a complex root \(z_0\) of multiplicity \(\mu\ge1\) would give a nonzero double pole with coefficient \(\mu(\mu+2)/4\), contradiction. Equivalently multiply the identity by \(P^2\) and compare the order \(2\mu-2\) of the leading term with the order at least \(2\mu\) of the polynomial left side. This is legitimate because the scalar polynomial identity holds on a real interval and therefore identically over \(\mathbb C\); nothing about complex geodesics in the original smooth manifold is presumed. Thus \(a\) is constant, so \(K\) is a nonzero constant, \(b=0\), and \(f\) is constant by (24).

### 4.4. Residual constant magnetic rotation is impossible

The remaining connection has
\[
B=fJ,\qquad Z=0,\qquad K\ne0,\quad f\text{ constant}.
\]
Suppose \(f\ne0\). Choose an arbitrary local affinely parametrized geodesic with \(\dot u=1\) and nonzero initial transverse velocity. Write its parallel tangent as
\[
T=q+\overline W+\chi p.
\]
Take a full parallel orthonormal frame \(E_1,E_2\) in \(p^\perp\) along this geodesic, initialized as an oriented horizontal frame. Existence is the usual parallel transport ODE; \(g(p,E_i)=0\) and their inner products are preserved. Their classes in the quotient screen remain oriented orthonormal, even if the full representatives acquire \(p\)-components. The metric screen connection preserves the orientation and its rotation \(J\), so in that parallel screen frame \(J\) is the constant standard \(90^\circ\) rotation matrix.

Define \(w_i=g(T-q,E_i)\). These are exactly the coordinates of \(W\) in the parallel screen frame, because the remaining component of \(T-q\) is along \(p\). Equation (5) gives
\[
w_i'=-g(\nabla_Tq,E_i)=-g(\overline{fJ W},E_i).
\]
Therefore \(w'=-fJw\). Its nonzero solutions rotate with constant angular frequency \(f\), have constant positive length, and are nonconstant. We may align the initial \(E_1\) with \(w(0)\), so \(w_1(t)=|w(0)|\cos(ft)\) after choosing the time origin. The frame alone is parallel, not tied to the changing \(q\).

By (13), (21), (23), the curvature has no mixed one-\(q\) component, its two-\(q\) component is \(f^2 h_u\), and its all-transverse component has curvature \(K\). Inserting \(T\) and the parallel \(E_i\), and ignoring their \(p\)-components using (7), gives
\[
R(T,E_i,T,E_i)=f^2+K\big(|w|^2-w_i^2\big).
\tag{27}
\]
For \(i=1\) this is a nonconstant quadratic trigonometric function on every open geodesic interval, because \(K\ne0,f\ne0,|w(0)|>0\). Its \(r\)-th derivative cannot vanish identically for any positive finite \(r\): it is a nonzero constant multiple of a sine or cosine of frequency \(2f\) for every such derivative. But \(T,E_i\) are fully parallel and \(\nabla^rR=0\) forces exactly this derivative to vanish. Contradiction.

Hence \(f=0\). Now \(a\) constant, \(f=b=Z=0\), so \(d_x A=0\), \(\dot A=d_x H\). By the local Poincaré lemma with smooth parameter \(u\) on a small coordinate ball, \(A=d_x\psi(u,x)\) for a smooth \(\psi\) (one may use the straight radial integration formula). Set \(v=z-\psi\); the cross term cancels and the new profile \(H-\psi_u\) depends only on \(u\). A further \(u\)-dependent change of \(z\) removes it. Thus the metric is locally \(2du\,dv+h_u\) with \(h_u=a^2h_0\) constant in \(u\) and locally symmetric. It is a product of a flat Lorentzian plane and a Riemannian constant-curvature surface, hence locally symmetric.

We have proved: on any open region where the Gaussian curvature \(K\) of the transverse slices is nonzero, a finite-order symmetric Brinkmann metric of dimension four is actually locally symmetric. In the properly \(r\)-symmetric connected manifold this is impossible at even one point, since if \(\nabla R=0\) on a neighborhood then \(\nabla^{r-1}R=0\) there, whereas that tensor is parallel and nowhere zero globally. Therefore
\[
K=0\text{ everywhere}.
\tag{28}
\]
No regularity or continuation argument across a transition of curvature sign or type is needed.

## 5. Flat screen slices: a complex curvature eigenpair excludes nonzero mixed curvature

We now work in the flat gauge of §3 with \(h_u=dx_1^2+dx_2^2\), so \(b=0\) and \(B=f(u,x)J\). The all-transverse curvature is zero; the possible mixed curvature is given by \(df(X)\omega(Y,W)\) in (13). We show \(d_x f=0\) pointwise by an algebraic curvature-commutator argument.

### 5.1. The scalar screen-curvature two-form

The positive-definite rank-two quotient bundle \(\mathcal S=p^\perp/\mathbb Rp\) has its metric connection induced by \(\nabla\), since \(p\) is parallel. On an oriented local chart its positive rotation \(J\) is parallel for this induced connection. The endomorphism curvature \(\mathcal R^{\mathcal S}\) of that connection is the projection of the full curvature endomorphism: for \(V\in p^\perp\), \(\mathcal R^{\mathcal S}(X,Y)[V]=[{\cal R}(X,Y)V]\). This quotient projection is parallel, as are the metric on the screen and \(J\). Since every skew endomorphism of an oriented Euclidean two-space is a scalar multiple of \(J\), define a real ordinary covariant two-form \(\mathcal F\) on spacetime by
\[
\mathcal R^{\mathcal S}(X,Y)=\mathcal F(X,Y)J.
\]
Explicitly \(\mathcal F=-\frac12\operatorname{tr}(J\mathcal R^{\mathcal S})\), showing the linear parallel contraction from \(R\) to \(\mathcal F\). Thus the given curvature hypothesis implies
\[
\nabla^r\mathcal F=0.
\tag{29}
\]
In the flat gauge (13) gives
\[
\mathcal F(q,\bar X)=-d_x f(X),\quad
\mathcal F(\bar X,\bar Y)=0,\quad \mathcal F(p,\cdot)=0.
\tag{30}
\]

We shall use only the values of these tensors at a single point, and extend their real multilinear identities to the complexified tangent space. This complexification is purely algebraic and does not assert a complex extension of the spacetime.

### 5.2. An exact complex null-frame adjustment

Suppose at a point \(\alpha=d_x f\ne0\). In the complexification of its real Euclidean horizontal screen, choose a nonzero eigenvector \(X\) of \(J\) with eigenvalue \(j\in\{i,-i\}\), such that \(\alpha(X)\ne0\). Such a choice exists because the complexification of a nonzero real covector is nonzero and the two eigenlines span. We write screen vectors as their horizontal lifts at this point without an overbar. The covector \(\alpha\) and scalar product \(h\) are extended complex bilinearly, and \(\alpha^\sharp\) denotes its \(h\)-dual.

Set \(A_0={\cal R}(q,X)\). Its induced screen endomorphism is \(-\alpha(X)J\) by (13), (30). Write \(U\) for the screen component of \(A_0q\); its value is otherwise arbitrary and may involve the two-\(q\) curvature.

For any complex screen vector \(Y\), define a null-frame shift
\[
q'=q+Y-\tfrac12 h(Y,Y)p,\qquad
X'=X-h(Y,X)p.
\tag{31}
\]
Then \(g(q',q')=0,\ g(p,q')=1,\ g(X',q')=g(X',p)=0\). Moreover by (7)
\[
A'={\cal R}(q',X')=A_0+{\cal R}(Y,X).
\tag{32}
\]
The induced screen endomorphism of \({\cal R}(Y,X)\) is zero because the slices are flat. Its action on \(q\) has screen component
\[
-\omega(Y,X)\alpha^\sharp .
\tag{33}
\]
Indeed for a screen vector \(V\), \(h({\cal R}(Y,X)q,V)=R(Y,X,V,q)=R(V,q,Y,X)=-R(q,V,Y,X)=-\alpha(V)\omega(Y,X)\) by (6), the pair symmetry, and (13). Also \({\cal R}(Y,X)Y\) has no screen component.

Combining (31)–(33), the screen component of \(A' q'\) is
\[
U-\alpha(X)JY-\alpha^\sharp\,\omega(Y,X)
=U-\big(\alpha(X) I+\alpha^\sharp X^T\big)JY,
\tag{34}
\]
where \(X^T\) is the covector \(h(X,\cdot)\) (and \(\omega(Y,X)=h(JY,X)\)). The two-by-two matrix \(\alpha(X)I+\alpha^\sharp X^T\) is invertible over \(\mathbb C\). The rank-one determinant formula gives
\[
\det\big(\alpha(X)I+\alpha^\sharp X^T\big)
=\alpha(X)^2\left(1+\frac{h(X,\alpha^\sharp)}{\alpha(X)}\right)
=2\alpha(X)^2\ne0.
\tag{35}
\]
Since \(J\) is invertible, choose \(Y\) so that (34) vanishes.

The resulting vector \(A'q'\) lies in \(p^\perp\) because \(A'p=0\) and \(A'\) is skew with respect to the complexified metric. With zero screen component it is a multiple of \(p\), and skewness gives \(g(A'q',q')=0\); since \(g(p,q')=1\), the multiple is zero:
\[
A'q'=0,\qquad A'p=0.
\tag{36}
\]
The screen subspace orthogonal to this new \(p,q'\) is therefore invariant under \(A'\). Its rotation there is still \(-\alpha(X)J\) on the quotient; \(X'\) represents the same screen class as \(X\). Since \(J X=jX\) in the quotient and the horizontal representative orthogonal to \(p,q'\) is unique, (36) implies
\[
A' X'=\lambda X',\qquad \lambda=-\alpha(X)j\ne0.
\tag{37}
\]
Finally (30), (31) show
\[
\mathcal F(q',X')=-\alpha(X)\ne0
\tag{38}
\]
since adding two horizontal vectors or \(p\) in those slots gives zero. Equations (36)–(38) give the required simultaneous curvature eigenpair for the actual endomorphism \(A'={\cal R}(q',X')\), not one unrelated to those vectors.

### 5.3. Iterated ordered commutators with their derivative slots retained

For any covariant tensor field \(S\), define \(\mathscr C S\) to be its two new outermost derivative slots antisymmetrized without normalization:
\[
(\mathscr C S)(V,W;\cdots)
=(\nabla^2 S)(V,W;\cdots)-(\nabla^2 S)(W,V;\cdots).
\]
Torsion freeness yields the exact covariant Ricci identity
\[
(\mathscr C S)(V,W;\cdots)
=({\cal R}(V,W)\cdot S)(\cdots),
\tag{39}
\]
where the dot is the curvature endomorphism acting on every covariant slot of the entire tensor \(S\): it is minus the sum of inserting that endomorphism into each slot. This formula is valid for \(S\) of arbitrary tensor order, including one already containing derivative slots.

Define \(S_0=\mathcal F\), and \(S_k=\mathscr C S_{k-1}\). Since covariant differentiation commutes with constant slot permutations, \(S_k\) is the corresponding unnormalized antisymmetrization of \(\nabla^{2k}\mathcal F\) in its ordered adjacent derivative pairs. In particular (29) implies
\[
S_k=0\quad\text{whenever }2k\ge r.
\tag{40}
\]
No formula differentiating \({\cal R}\) as if it were parallel is being used: the iteration is an antisymmetrization of the original full tensor derivatives, with (39) applied to the whole tensor already containing all older derivative slots.

Evaluate \(S_k\) at the alleged point of \(\alpha\ne0\) on \(k\) ordered copies of \((q',X')\) in its derivative-pair slots, and one further ordered copy in its two final original slots. Call this number \(s_k\), so \(s_0=\mathcal F(q',X')\ne0\). By (39) for the newest pair,
\[
s_k=(A'\cdot S_{k-1})(q',X';\,\ldots;\,q',X').
\]
There are exactly \(k\) pairs in the remaining tensor \(S_{k-1}\): \(k-1\) earlier antisymmetrized derivative pairs and the final original pair. The endomorphism acts as zero on every \(q'\) argument and as multiplication by \(\lambda\) on every \(X'\) argument, by (36), (37). Thus its full covariant-slot action gives
\[
s_k=-k\lambda s_{k-1}=(-\lambda)^k k!s_0.
\tag{41}
\]
This is nonzero for every \(k\), in contradiction to (40) for any integer \(k\) with \(2k\ge r\). The argument uses complex vectors only at the point and exact real-tensor identities extended multilinearly. No analytic extension of the metric is involved.

We conclude \(d_x f=0\) at every point of the flat gauge. Together with (28) and (13), both the all-screen and one-\(q\) curvature components vanish. Since all \(p\)-insertions vanish and the curvature pairs are skew, it follows that \(R(X,Y)=0\) for all \(X,Y\in p^\perp\). This is precisely the pp-wave condition.

## 6. Conclusion, converse, and exact scope

Theorem 1 now follows immediately from the all-order pp-wave classification [P27, Theorem 1]. Because the screen dimension is two, its polynomial symmetric Hessian \(A(u)\) is a two-by-two real matrix polynomial. Its degree is exactly \(r-1\) in the proper case, by the explicit curvature derivative relation in that theorem. Conversely such a polynomial plane wave has \(\nabla^rR=0\) and \(\nabla^{r-1}R\ne0\), as given by that relation. Any flat Euclidean product factor is already allowed by a degeneracy of this two-by-two matrix.

The curved-screen argument was local and proper symmetry excluded any point with nonzero \(K\), so there is no concealed assumption of constant curvature sign across the spacetime. The flat-screen commutator argument relies specifically on the oriented two-dimensional quotient, where its rotation curvature is a scalar two-form, and on the two-by-two null-frame shift determinant (35). Neither step asserts a corresponding unrestricted result in larger screen dimension.

For a connected four-manifold satisfying some finite-order condition which is not proper at the stated order, either it is locally symmetric or apply the result at its actual least positive derivative-vanishing order \(r_0\ge2\). The locally symmetric alternatives are classical; we make no new claim about that classification. For the complete simply connected case, the standard global passage is available directly: Blanco–Sánchez–Senovilla [BSS13, Proposition 3.9 and Lemma 3.10] show that the polynomial generalized Cahen–Wallach models are analytic and geodesically complete, and that a geodesically complete simply connected Lorentzian manifold locally isometric to such a model (possibly times a Riemannian symmetric space) is globally isometric to one of them. Applying their exact arbitrary-order model and local-to-global results to Theorem 1 gives the corresponding global four-dimensional classification under these additional hypotheses. This is a corollary of their prior extension lemma, not a new global-extension mechanism. No classification of nonsimply-connected quotients is asserted here.

## 7. References and current priority

[P27] *Finite-order covariant curvature symmetry in pp-waves: all orders, three-dimensional Lorentzian metrics, and vacuum four-dimensional spacetimes*, 2 January 2027 immutable https://github.com/blakestone-x/math/blob/43b998ff81ebd0e625d30d3b130b914a37f4de9c/Mathematical-Physics/SenovillaGalaevHe-AllOrderSymmetricPPWaves-PolynomialPlaneWaveRigidity-ThreeDimensionalVacuumFourDimensionalConformalClassification-20270102/proof.md. Arbitrary-order pp-wave theorem, restricted low-dimensional and curvature-restricted corollaries credited. We import only the pp-wave theorem once the present unrestricted four-dimensional reduction is established.

[H26] Zixuan He, *Global parallel null fields in simply connected Lorentzian manifolds of proper higher-order symmetry*, WRS-P005443 v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P005443/v/1/ . Actual Theorem 1 proves the parallel-null-field theorem used above; p. 5 explicitly excludes classifying the resulting Brinkmann metrics for orders \(r\ge4\). We do not claim novelty for the field-existence theorem.

[S24] José M. M. Senovilla, *Semi-Riemannian manifolds with linear differential conditions on the curvature*, Analysis and Mathematical Physics (2024), https://doi.org/10.1007/s13324-024-00923-0 . Actual Theorem 6(a) gives the classical Riemannian all-order symmetry rigidity; Theorems 9–10 and the paragraph following Theorem 10 state the known full classifications at the second and third orders and discuss their higher-order extension.

[G15] Anton S. Galaev, *Classification of third-order symmetric Lorentzian manifolds*, Classical and Quantum Gravity 32 (2015), 025001, https://arxiv.org/pdf/1407.3594 . Actual Theorem 1 and §9 establish the classical third-order local classification; the Conclusion explicitly asks about arbitrary \(r\ge4\).

[BSS13] O. F. Blanco, M. Sánchez, J. M. M. Senovilla, *Structure of second-order symmetric Lorentzian manifolds*, Journal of the European Mathematical Society 15 (2013), 595–634, https://arxiv.org/abs/1101.5503 . Classical second-order local and global results; in particular its proof addresses the full Brinkmann coordinate geometry for second order.

[T72] S. Tanno, *Curvature tensors and covariant derivatives*, Annali di Matematica Pura ed Applicata 96 (1972), 233–241. Classical positive-definite Riemannian rigidity as explicitly cited in [S24, Theorem 6(a)] and [G15].

[L06] Thomas Leistner, *Screen bundles of Lorentzian manifolds and some generalisations of pp-waves*, Journal of Geometry and Physics 56 (2006), 2117–2134, actual https://arxiv.org/pdf/math/0507048 . Lemma 3 and Proposition 3 give the standard pp-wave coordinate and curvature equivalences.

[RAC23] Cian Roche, Amir Babak Aazami and Carla Cederbaum, *Exact parallel waves in general relativity*, General Relativity and Gravitation 55 (2023), article 40, https://doi.org/10.1007/s10714-023-03083-x . Theorem 3.1 and Proposition 3.2 give the general adapted null-field coordinates, §3.1 the general Brinkmann metric form.

## 8. Independent verification and current prior gate

All three independent cold mathematical audits (root, prior, discovery) reconstructed the complete 35,930-byte mathematical draft, including all horizontal connection and curvature signs, the ordered spatial derivative recurrence, the positive-definite tensor rigidity lemma, the exact time-dependent Killing flow that removes the nonconstant magnetic coefficient, vanishing acceleration, the curved-scale double-pole obstruction and parallel-frame sinusoidal curvature exclusion, as well as the flat screen parallel scalar curvature projection, complex null shift, actual curvature eigenpair, and repeated antisymmetrized derivative identity with every earlier derivative slot retained. No gap was found under the explicitly cited He and pp-wave inputs.

The current prior gate used two independent normalized statement-only native rankings over WRS 14,045 records and AIRR 5,394 records at 14:46 UTC on 2 January 2027, together with current focused web and Hexagon searches. The nearest exact record was He WRS-P005443: its actual Theorem 1 resolves the null-field existence theorem and its p. 5 explicitly excludes the higher-order Brinkmann classification. Classical BSS13 second-order, Galaev15 third-order, Senovilla24 review, and newer restricted homogeneous/left-invariant classifications were checked. No arbitrary-order, unrestricted dimension-four classification was identified. An exact own repository path scan disclosed no corresponding earlier theorem before this work. The scope is dimension four, not unrestricted dimensional classification. This manuscript is frozen after independent mathematical HARD and current scoped GREEN, with the pp-wave theorem pinned immutably. The standard global corollary uses the explicit BSS13 Proposition 3.9 and Lemma 3.10, whose actual primary text was directly checked.