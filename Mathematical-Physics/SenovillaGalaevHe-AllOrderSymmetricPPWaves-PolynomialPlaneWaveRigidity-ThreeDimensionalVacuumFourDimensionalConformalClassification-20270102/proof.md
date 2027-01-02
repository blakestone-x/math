# Finite-order covariant curvature symmetry in pp-waves: all orders, three-dimensional Lorentzian metrics, and vacuum four-dimensional spacetimes

2 January 2027 — mathematical research manuscript.

## Abstract

A smooth Lorentzian pp-wave has a curvature tensor of finite covariant derivative order if and only if it is locally a polynomial plane wave. In local Brinkmann coordinates, \(\nabla^rR=0\) is equivalent, after removing affine transverse terms from the wave profile, to
\[
g=2\,du\,dv+\sum_{i=1}^{d}(dx^i)^2+x^{T}A(u)x\,du^2,
\qquad A(u)=A(u)^T,\quad \deg A\le r-1.
\]
This holds for every finite \(r\ge1\), without assuming analyticity, completeness or a field equation. The proof first obtains a finite transverse polynomial from spatial covariant derivatives. A weighted leading term of the geodesic differentiation operator then rules out every transverse degree above two by restricting to a radial critical direction of the leading homogeneous polynomial. In combination with He’s recently proved parallel-null-field theorem, it gives the full local classification of proper finite-order symmetric Lorentzian metrics in dimension three, of Einstein (hence vacuum) metrics in dimension four, and of conformally flat Lorentzian metrics in arbitrary dimension. We also give the aligned pure-radiation extension in dimension four. These are restricted classifications of the general higher-order symmetry problem; no classification of arbitrary Brinkmann metrics is asserted.

## 1. Problem and definitions

A connected smooth Lorentzian manifold is called \(r\)-symmetric if \(\nabla^rR=0\), and properly \(r\)-symmetric if also \(\nabla^{r-1}R\ne0\). Here \(R\) denotes the covariant Riemann curvature tensor and \(\nabla\) the Levi-Civita connection. These are full iterated covariant derivatives, not merely traced or symmetrized ones. Since \(\nabla^{r-1}R\) is parallel in the proper case, if it is nonzero anywhere it is nonzero everywhere on a connected manifold.

The classification is classical for \(r=1\). For \(r=2,3\), Blanco–Sánchez–Senovilla, Alekseevsky–Galaev and Galaev obtained the full Lorentzian local classification. In higher order, Senovilla [S24, Theorems 9–10 and discussion immediately following] identifies the unresolved exhaustion of the polynomial plane-wave models, beyond the known second and third orders. Galaev [G15, §9] derives the precise pp-wave profile for the third order by special low-order tensor identities, and his conclusion specifically describes the challenge of extending to higher order.

The first major general obstruction has since been resolved: He [H26, Theorem 1] proves that for every proper order \(r\ge2\) a connected simply connected Lorentzian manifold of dimension at least three admits a nonzero parallel null vector field. His discussion explicitly distinguishes this null-field theorem from classification of arbitrary resulting Brinkmann metrics at orders \(r\ge4\). We use that theorem as an antecedent, not as a new result.

In this manuscript, a pp-wave is a Lorentzian manifold admitting a local nonzero parallel null field \(p\) with
\[
R(X,Y)=0 \quad\text{for }X,Y\in p^\perp.
\tag{1}
\]
This is the standard narrower condition, not merely the existence of \(p\). Equivalently the induced connection on the Euclidean screen bundle \(p^\perp/\mathbb Rp\) is flat, and the metric is locally
\[
g=2\,du\,dv+\sum_{i=1}^d(dx^i)^2+2H(u,x)\,du^2,\qquad p=\partial_v.
\tag{2}
\]
We use the classical local pp-wave coordinate theorem (for instance [L06, Lemma 3 and Proposition 3], or [RAC23, §3.1]); the equivalence can also be seen by choosing an orthonormal parallel screen frame, integrating its commuting transverse fields modulo \(p\), and absorbing the resulting closed transverse cross term by changing \(v\). All normal-form arguments below are local on product coordinate boxes. A polynomial plane wave in our normalization has \(2H=x^TA(u)x\) with a symmetric matrix \(A(u)\) whose entries are polynomials.

**Theorem 1.** In every dimension \(d+2\ge3\) and every finite order \(r\ge1\), a smooth pp-wave is \(r\)-symmetric if and only if locally its metric is of the form (2) with \(2H=x^TA(u)x\), where \(A=A^T\) and \(\deg A\le r-1\). The order is proper if and only if \(A^{(r-1)}\) is not identically zero (for \(r\ge2\), equivalently the degree of the matrix polynomial is exactly \(r-1\)). No completeness is required.

**Theorem 2.** The following classifications hold for every proper order \(r\ge2\).

(i) Every connected smooth properly \(r\)-symmetric Lorentzian three-manifold is locally a metric
\[
2\,du\,dv+dx^2+a(u)x^2\,du^2,\qquad \deg a=r-1.
\]

(ii) Every connected smooth properly \(r\)-symmetric Lorentzian Einstein four-manifold is locally Ricci-flat, with metric
\[
2\,du\,dv+dx_1^2+dx_2^2+x^TA(u)x\,du^2,\qquad
 A=A^T,\quad \operatorname{tr}A=0,\quad\deg A=r-1.
\]
The converse holds. More generally, the same local polynomial-plane-wave classification without the trace-zero requirement holds if the metric has Ricci tensor of aligned pure-radiation type with respect to a parallel null direction. By this condition we mean \(\operatorname{Ric}=\phi\,g(p,\cdot)^2\) with a local nonzero parallel null field \(p\); no additional assumption on the function \(\phi\) is made.

(iii) Every connected smooth conformally flat properly \(r\)-symmetric Lorentzian manifold of dimension at least four is locally
\[
2\,du\,dv+|dx|^2+a(u)|x|^2\,du^2,\qquad \deg a=r-1.
\]
The converse holds.

For the nonproper cases, one can either apply these statements at the actual least order \(r_0\ge2\), or use the classical locally symmetric classification if \(\nabla R=0\). In (i) and (iii) the locally symmetric alternatives need not admit a parallel null field. In (ii) even the Ricci-flat locally symmetric alternatives are familiar classical cases; no priority concerning those is claimed.

## 2. Covariant curvature and the geodesic polynomial identity

We fix the curvature sign convention for which \(R_{uiuj}=-H_{ij}\) in (2). The argument is unchanged under the opposite curvature sign. In the coordinates (2), the inverse metric has
\[
g^{uv}=g^{vu}=1,\quad g^{vv}=-2H,\quad g^{ij}=\delta_{ij},
\quad g^{uu}=g^{ui}=g^{vi}=0.
\]
The only potentially nonzero Christoffel symbols are
\[
\Gamma^i_{uu}=-H_i,\qquad
\Gamma^v_{uu}=H_u,\qquad
\Gamma^v_{ui}=\Gamma^v_{iu}=H_i,
\tag{3}
\]
where subscripts on \(H\) denote ordinary partial derivatives. They follow by substituting the inverse metric in the usual Levi-Civita formula; in particular all \(\Gamma^u_{ab}\) and all symbols with a lower \(v\) vanish.

Put \(\beta_i=du\wedge dx^i\). Equation (3) gives
\[
\nabla du=0,\qquad \nabla dx^i=H_i\,du\otimes du,\qquad
\nabla\beta_i=0.
\tag{4}
\]
The curvature tensor is
\[
R=-\sum_{i,j}H_{ij}\,\beta_i\otimes\beta_j.
\tag{5}
\]
Indeed the curvature computed from (3) has, up to curvature symmetries, only components \(R_{uiuj}=-H_{ij}\). This is precisely (5). The tensors \(\beta_i\otimes\beta_j\) are linearly independent as ordered tensor products, since their evaluations on the ordered vector pairs \((\partial_u,\partial_i)\) isolate the coefficients. As they are parallel, iterating (4) gives the exact identity
\[
\nabla^kR=-\sum_{i,j}(\nabla^k H_{ij})\otimes\beta_i\otimes\beta_j
\tag{6}
\]
for every \(k\ge0\), where \(\nabla^k H_{ij}\) is the full covariant derivative of the scalar function \(H_{ij}\).

In particular \(\nabla^rR=0\) implies \(\nabla^r H_{ij}=0\). Taking all derivative directions spatial gives
\[
\partial_{x_{a_1}}\cdots\partial_{x_{a_r}}H_{ij}=0
\tag{7}
\]
because \(\nabla_{\partial_a}\partial_b=0\) for all spatial \(a,b\). Hence all spatial derivatives of \(H\) of total order \(r+2\) vanish. On a coordinate box \(I\times B\) with \(B\) a convex ball about \(x=0\) (translate the original coordinates if necessary), Taylor's formula with its integral remainder therefore gives
\[
H(u,x)=\sum_{|\gamma|\le r+1} h_\gamma(u)x^\gamma,
\tag{8}
\]
where the finitely many coefficients are smooth functions of \(u\). This is an exact local polynomial in \(x\), not an asymptotic expansion.

A second consequence of (6) is more restrictive. At any given \((u,x)\) and any real velocity \(w\in\mathbb R^d\), choose the affinely parametrized geodesic with \(\dot u=1,\dot x=w\) at that point (the initial \(v,\dot v\) may be arbitrary). Local smooth geodesic existence suffices. By (3), along it
\[
\dot u=1,\qquad \dot x=w,\qquad \dot w=\nabla_xH(u,x).
\tag{9}
\]
Repeated differentiation of a scalar \(f\) along an affinely parametrized geodesic equals \(\nabla^k f\) contracted with \(k\) copies of the parallel tangent. Consequently, if \(\nabla^rR=0\), (6) implies at every such point
\[
\mathcal D^r H_{ij}(u,x)=0,\qquad
\mathcal D=\partial_u+\sum_a w_a\partial_{x_a}
                  +\sum_a H_a(u,x)\partial_{w_a}.
\tag{10}
\]
Here the left side is regarded as a function on \((u,x,w)\); the function to which \(\mathcal D\) is initially applied is independent of \(w\).

Equivalently, this identity can be read directly from curvature on the geodesic. For the tangent \(T\) with \(\dot u=1\), \(E_i=\partial_i-w_i\partial_v\) is parallel along the geodesic, since \(\nabla_T\partial_i=H_i\partial_v\), \(\partial_v\) is parallel, and \(\dot w_i=H_i\). Then \(R(T,E_i,T,E_j)=-H_{ij}\) by (5), and its \(r\)-th time derivative vanishes. This yields (10) without relying on any screen-frame identification across different geodesics.

## 3. Weighted leading term excludes every higher transverse degree

Suppose, aiming for a contradiction, that the polynomial (8) has degree at least three at some parameter. Choose \(m\ge3\) to be the largest degree whose homogeneous coefficient polynomial is not identically zero on \(I\); let \(H_m(u,x)\) be that homogeneous part. (Thus \(m\le r+1\).) Choose \(u_0\in I\) such that \(H_m(u_0,\cdot)\ne0\). These choices do not assume that the degree is constant for every \(u\).

Place weights \(2\) on each \(x_a\) and \(m\) on each \(w_a\). Coefficients depending only on \(u\) are assigned weight zero. A monomial \(x^\alpha w^\gamma\) has weight \(2|\alpha|+m|\gamma|\). Multiplication by \(w_a\) followed by \(\partial_{x_a}\) raises the weight by precisely \(m-2>0\), if the result is nonzero. Since \(\partial_{x_a}H_m\) has weight \(2(m-1)\), the operation \((\partial_{x_a}H_m)\partial_{w_a}\) has the same weight increment \(2(m-1)-m=m-2\). All remaining terms of \(\mathcal D\) have strictly smaller weight increment: \(\partial_u\) has increment zero, and \((\partial_{x_a}H_j)\partial_{w_a}\) for \(j<m\) has increment \(2j-2-m\le m-4\). Coefficient differentiation in \(u\) cannot change this count.

Define the homogeneous top operator
\[
\mathcal D_0=\sum_a w_a\partial_{x_a}
                +\sum_a (\partial_{x_a}H_m(u,x))\partial_{w_a}.
\tag{11}
\]
For each fixed constant \(e\in\mathbb R^d\) the polynomial \(f=e^T(\operatorname{Hess}_xH)e\) has weight at most \(2m-4\) and homogeneous part of that weight \(f_m=e^T(\operatorname{Hess}_xH_m)e\). It follows by expanding the product \(\mathcal D^r\), or by induction on the number of factors, that its component of weight \(2m-4+r(m-2)\) is exactly
\[
\mathcal D_0^r f_m.
\tag{12}
\]
Indeed, to reach that weight all \(r\) factors must take their maximal increment \(m-2\), and the initial polynomial must take its maximal weight; every term with a lower increment or starting weight has strictly smaller resulting weight. This remains true if a maximal-increment term vanishes.

By (10), \(\mathcal D^r f=0\) for every \(x\in B\), every \(w\in \mathbb R^d\), and every \(u\in I\). For each fixed \(u\) this is a real polynomial identity in \(x,w\), so all of its homogeneous components vanish identically. In particular at the chosen \(u_0\), (12) is an identity in all real \(x,w\). We now disprove that identity by a specific choice of \(e\).

Let \(P(x)=H_m(u_0,x)\). Choose a unit vector \(e\) at which \(|P|\) has a positive maximum on the unit sphere. This is possible because \(P\ne0\) and the sphere is compact; at such a point \(P\ne0\), so its tangential gradient vanishes. Euler's identity for homogeneous polynomials yields
\[
\nabla P(e)=mP(e)e=:c e,\qquad c\ne0.
\tag{13}
\]
Writing \(x=Xe,\ w=Ve\), homogeneity gives \(\nabla P(Xe)=c X^{m-1}e\). Thus the two-dimensional linear subspace of phase directions \((Xe,Ve)\) is invariant under the polynomial vector field \(\mathcal D_0\) at \(u=u_0\); its restricted vector field is
\[
V\partial_X+cX^{m-1}\partial_V.
\tag{14}
\]
Along this subspace
\[
f_m(u_0,Xe)
 = \frac{d^2}{dX^2}P(Xe)
 = (m-1)cX^{m-2}.
\tag{15}
\]

Because a real polynomial identity extends identically to complex variables, it suffices to exhibit a complex analytic integral curve of (14) on which the \(r\)-th derivative of (15) does not vanish. Put
\[
a=\frac2{m-2}>0,\qquad
C^{m-2}=\frac{a(a+1)}c
\]
with any nonzero complex root \(C\). On a real interval near \(t=0\) (or a complex disc about zero choosing the analytic branch of \((1+t)^{-a}\)), define
\[
X(t)=C(1+t)^{-a},\qquad V(t)=X'(t).
\]
Then
\[
X''(t)=a(a+1)C(1+t)^{-a-2}
      =cX(t)^{m-1}
\]
because \(a(m-1)=a+2\) and the chosen root satisfies the coefficient identity. This is an integral curve of the complexified vector field (14), where \(\mathcal D_0\) acts by ordinary differentiation. The function (15) along it equals
\[
(m-1)c C^{m-2}(1+t)^{-2}
=(m-1)a(a+1)(1+t)^{-2}.
\]
Its \(r\)-th derivative at zero is the nonzero number
\[
(-1)^r(r+1)!\,(m-1)a(a+1).
\]
This contradicts the polynomial identity (12).

The complex curve has been used only to disprove a polynomial identity in the highest homogeneous part of (10); it is not asserted to be a physical geodesic or to lie in the coordinate box, and no analytic continuation of the original smooth metric is assumed. All coefficients in the complexified polynomial calculation were fixed at \(u_0\). Therefore no degree \(m\ge3\) can occur in (8).

We have proved that every finite-order symmetric pp-wave has
\[
H(u,x)=\tfrac12x^T A(u)x+b(u)\cdot x+c_0(u),\quad A=A^T,
\tag{16}
\]
with smooth coefficients on the coordinate box.

## 4. Exact polynomial profile, gauge, and converse

By (16), \(H_{ij}=A_{ij}(u)\). Since \(du\) is parallel and each entry depends only on \(u\), the full covariant derivatives are
\[
\nabla^k H_{ij}=A_{ij}^{(k)}(u)\,du^{\otimes k}.
\]
Together with (6) and the independence of the tensors, this proves the exact equivalence
\[
\nabla^r R=0\quad\Longleftrightarrow\quad A^{(r)}(u)=0.
\tag{17}
\]
On an interval the latter means that every matrix entry is an ordinary polynomial of degree at most \(r-1\). The corresponding \((r-1)\)-st derivative is nonzero exactly when the symmetry is proper.

For completeness we remove the affine terms in (16) directly. Choose a smooth local solution \(\ell:I\to\mathbb R^d\) of the linear ODE
\[
\ell''=A\ell+b.
\]
Set \(x=y+\ell(u)\) and \(v=z-\ell'(u)\cdot y+\psi(u)\). Substituting in (2), the \(du\,dy\) terms cancel and the new profile is
\[
\widetilde H(u,y)=H(u,y+\ell)-\ell''\cdot y
                               +\tfrac12|\ell'|^2+\psi'(u).
\]
The linear coefficient vanishes by the chosen ODE. Choose a smooth primitive \(\psi\) with
\[
\psi'=-\tfrac12\ell^T A\ell-b\cdot\ell-c_0-\tfrac12|\ell'|^2.
\]
Then \(\widetilde H=\tfrac12 y^TA(u)y\). This coordinate change has invertible triangular Jacobian and is valid locally. It does not change the polynomial coefficient matrix \(A\). Conversely, any metric of the asserted polynomial-plane-wave form has parallel \(\beta_i\), curvature (5), and satisfies (17). This proves Theorem 1.

## 5. Consequences for Lorentzian dimension three, Einstein four-manifolds, and conformally flat metrics

For a connected properly \(r\)-symmetric manifold, pass locally to the simply connected universal cover if necessary. Pullback preserves the metric, curvature, proper order and all these local questions. Theorem 1 of He [H26] therefore supplies a nonzero parallel null field \(p\). A nonzero parallel field is nowhere zero. All following identifications are local and descend as local normal forms; no global parallel field on a nonsimply-connected original manifold is asserted.

Choose a null frame \(p,q,e_1,\ldots,e_d\) with \(g(p,q)=1\), \(g(p,p)=g(q,q)=0\), and the \(e_i\) an orthonormal Euclidean screen basis orthogonal to \(p,q\). Parallelness of \(p\) implies \(R(X,Y)p=0\). By curvature skew symmetries and the pair exchange symmetry, any insertion of \(p\) in any covariant curvature slot gives zero. In particular \(\operatorname{Ric}(p,\cdot)=0\).

In this frame, the inverse metric has \(pq\) and \(qp\) entries one and screen entries \(\delta_{ij}\). Thus every Ricci trace reduces to its Euclidean screen contraction, because all traces with any \(p\) vanish. These algebraic facts will be used in each case.

### 5.1. Dimension three

Here the screen has dimension one, spanned by \(e_1\). The space \(p^\perp\) is spanned by \(p,e_1\). Curvature vanishes with \(p\) in a slot, and \(R(e_1,e_1)=0\) by skew symmetry. Hence \(R(X,Y)=0\) for all \(X,Y\in p^\perp\). This is the pp-wave condition (1), so Theorem 1 applies with a scalar \(1\times1\) matrix \(A=a\), proving (i). The converse follows from the exact curvature formula (17).

### 5.2. Dimension four, Einstein or aligned pure radiation

If the metric is Einstein, \(\operatorname{Ric}=\Lambda g\). Since \(\operatorname{Ric}(p,q)=0\) and \(g(p,q)=1\), necessarily \(\Lambda=0\). In the more general aligned pure-radiation case \(\operatorname{Ric}=\phi\,g(p,\cdot)^2\), the components \(\operatorname{Ric}(e_i,e_j)\) and \(\operatorname{Ric}(q,e_i)\) vanish as well.

The screen dimension is now two. The only independent curvature component with all four slots screen vectors is \(R(e_1,e_2,e_1,e_2)\). Because the Ricci screen contraction reduces to the screen sum, this component vanishes from \(\operatorname{Ric}(e_1,e_1)=0\). The only remaining possible curvature components with exactly one \(q\), three screen entries and no \(p\), up to symmetries, are
\[
R(q,e_1,e_1,e_2),\qquad R(q,e_2,e_1,e_2).
\]
The equations \(\operatorname{Ric}(q,e_2)=0\) and \(\operatorname{Ric}(q,e_1)=0\) respectively force these two components to vanish: each trace has only its single nonzero candidate (up to sign), the term with the screen index unequal to the screen argument of Ricci. Thus every possibly nonzero curvature component has two \(q\)'s, one in each skew pair. Consequently \(R(X,Y)=0\) on \(p^\perp\wedge p^\perp\); again this is (1). The pp-wave normal form and Theorem 1 now follow.

For the polynomial plane wave, (5) implies
\[
\operatorname{Ric}=-\operatorname{tr}(A(u))\,du\otimes du.
\tag{18}
\]
Thus the Einstein condition is precisely trace zero, whereas aligned pure radiation holds automatically without that restriction. Equation (17) gives the proper order. This proves statement (ii) and both converses.

### 5.3. Arbitrary dimension, conformally flat

Let \(N=d+2\ge4\), and assume the Weyl curvature vanishes. The algebraic curvature decomposition is \(R=g\owedge S\) for the Schouten tensor \(S\), up to a fixed global curvature-sign convention which is immaterial for vanishing. Explicitly, using the convention
\[
(g\owedge S)(X,Y,Z,W)
=g(X,Z)S(Y,W)+g(Y,W)S(X,Z)
-g(X,W)S(Y,Z)-g(Y,Z)S(X,W),
\]
a simultaneous overall sign change does not affect the following equations. In the standard convention
\[
S=\frac{1}{N-2}\left(\operatorname{Ric}
                   -\frac{\operatorname{scal}}{2(N-1)}g\right);
\]
with the opposite curvature convention the same formula is interpreted with its matching Ricci convention. In particular \(\operatorname{Ric}(p,\cdot)=0\) implies \(S(p,\cdot)=s\,g(p,\cdot)\) for a scalar \(s\).

The vanishing curvature component \(R(p,q,p,q)=0\) gives \(-2S(p,q)=0\). Hence \(s=0\), so \(S(p,\cdot)=0\). Then \(R(p,e_i,q,e_j)=0\) gives \(S(e_i,e_j)=0\), and \(R(p,q,q,e_i)=0\) gives \(S(q,e_i)=0\). The only possibly nonzero Schouten component is \(S(q,q)\). Equivalently
\[
S=S(q,q)\,g(p,\cdot)\otimes g(p,\cdot).
\]
Its Kulkarni–Nomizu product with \(g\) has possibly nonzero curvature components only of the form \(R(q,e_i,q,e_j)\), proportional to \(\delta_{ij}\). Thus (1) holds and Theorem 1 produces a polynomial plane wave. Its curvature components \(R_{uiuj}=-A_{ij}\) are scalar in the Euclidean screen; therefore \(A(u)=a(u)I_d\). Conversely, for any such profile the curvature formula (5) and (18) show that \(R\) is exactly its Schouten product, so the Weyl tensor vanishes (or directly \(W_{uiuj}=-A_{ij}+(\operatorname{tr}A/d)\delta_{ij}=0\), all other components being zero). Equation (17) gives the proper order. Statement (iii) follows.

## 6. Scope and references

The original general higher-order Lorentzian local classification problem asks for exhaustion of polynomial plane waves up to Riemannian locally symmetric factors, for every \(r\). Theorem 1 resolves the complete arbitrary-order pp-wave subclass, and Theorem 2 turns it into full local characterizations in the stated low-dimensional and curvature-restricted classes. The arbitrary nonflat screen-curvature or mixed-curvature Brinkmann case in larger dimension, or the unrestricted non-Einstein four-dimensional case, is not decided here. In particular the existence of a parallel null field alone is not identified with the pp-wave condition.

[S24] José M. M. Senovilla, *Semi-Riemannian manifolds with linear differential conditions on the curvature*, Analysis and Mathematical Physics (2024), DOI https://doi.org/10.1007/s13324-024-00923-0 . Actual Theorems 9–10 cover proper orders two and three and the paragraph after Theorem 10 identifies the open exhaustion for arbitrary \(r\ge4\).

[G15] Anton S. Galaev, *Classification of third-order symmetric Lorentzian manifolds*, Classical and Quantum Gravity 32 (2015), 025001, actual preprint https://arxiv.org/pdf/1407.3594 . Theorem 1 and §9 give the full third-order model classification, with a special pp-wave cubic-term argument; arbitrary higher order is discussed explicitly in the Conclusion.

[BSS13] O. F. Blanco, M. Sánchez, J. M. M. Senovilla, *Structure of second-order symmetric Lorentzian manifolds*, Journal of the European Mathematical Society 15 (2013), 595–634, https://arxiv.org/abs/1101.5503 . Full second-order classification, credited.

[H26] Zixuan He, *Global parallel null fields in simply connected Lorentzian manifolds of proper higher-order symmetry*, WRS-P005443 v1, 10 December 2026, https://worldresearchstate.com/research/papers/WRS-P005443/v/1/ . Actual Theorem 1 supplies the global null field on a connected simply connected properly \(r\)-symmetric manifold at all \(r\ge2\), and p. 5 explicitly excludes classification of the general resulting higher-order Brinkmann metrics. We use this exact theorem, and do not assert priority for the existence question.

[RAC23] Cian Roche, Amir Babak Aazami and Carla Cederbaum, *Exact parallel waves in general relativity*, General Relativity and Gravitation 55 (2023), 40, DOI https://doi.org/10.1007/s10714-023-03083-x . Standard Brinkmann/pp-wave coordinates, §3.1.

[L06] Thomas Leistner, *Screen bundles of Lorentzian manifolds and some generalisations of pp-waves*, Journal of Geometry and Physics 56 (2006), 2117–2134, actual https://arxiv.org/pdf/math/0507048 . Lemma 3 gives the local coordinate form (6), and Proposition 3 gives exactly the curvature characterization (8). These standard results trace back to Schimming; no new coordinate equivalence is claimed.

## 7. Verification and current scope gate

Three independent cold audits (root, prior, discovery) at the 23,623-byte complete mathematical draft reconstructed the parallel two-form curvature identity, spatial polynomial reduction, weighted geodesic leading coefficient and radial complex polynomial evaluation, affine gauge, and all the low-dimensional and conformally-flat null-frame reductions. The prior specialist directly checked He WRS-P005443 (actual Theorem 1 and page 5, explicitly excluding classification of higher-order Brinkmann metrics), Senovilla’s 2024 review and Galaev’s third-order theorem, and performed two independent statement-only normalized searches on WRS 14,045 records and AIRR 5,394 records at 14:32 UTC on 2 January 2027, plus current focused web and Hexagon searches. The nearest exact He null-field theorem is fully credited; no arbitrary-order pp-wave classification or the stated low-dimensional/Einstein/conformal restricted conclusions was found. Current scope is GREEN only for these stated classes. This manuscript is frozen after all three HARD mathematical audits and the current-prior gate; no claim is made for an arbitrary Brinkmann metric.