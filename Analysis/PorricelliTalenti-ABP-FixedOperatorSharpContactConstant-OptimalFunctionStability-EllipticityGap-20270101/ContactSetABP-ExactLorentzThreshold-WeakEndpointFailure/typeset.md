# The exact Lorentz-space threshold of contact-set Alexandrov–Bakelman–Pucci estimates

## Abstract

For each fixed bounded open domain and each fixed uniformly elliptic measurable matrix field in every dimension, we identify the complete Lorentz scale in which the Alexandrov–Bakelman–Pucci estimate can depend only on the PDE cost on the global upper contact set. The estimate holds exactly for \(p>n\), or \(p=n\) with secondary Lorentz exponent \(q\le n\). In particular every larger critical Lorentz space \(L^{n,q}\), including weak \(L^n\), fails even for the Laplacian on a ball. A multiscale construction divides bounded contact slopes into thin disjoint-width slabs, placing their corresponding primal contacts in separated quadratic cores of widely different radii. The \(L^n\) cost remains nonzero, but all the larger critical Lorentz norms tend to zero. This is distinct from improvements to the integrability exponent when the norm is taken over the whole domain.

## 1. Setting and theorem

Let \(n\ge1\), let \(\Omega\subset\mathbb R^n\) be any nonempty bounded open set, and fix a measurable symmetric matrix field \(A\) on \(\Omega\) such that \(aI\le A(x)\le bI\) almost everywhere for constants \(0<a\le b<\infty\). For \(u\in C^2(\Omega)\cap C(\overline\Omega)\) with \(u=0\) on \(\partial\Omega\), put \(Lu=\operatorname{tr}(A D^2u)\). The global upper contact set is
\[
 \Gamma^+_u=\{x\in\Omega:\ \exists q\in\mathbb R^n,\ 
      u(x)+q\cdot x=\max_{y\in\overline\Omega}(u(y)+q\cdot y)\}.
\]
At any such point necessarily \(q=-\nabla u(x)\) and \(-D^2u(x)\ge0\). We use the nonnegative contact cost, extended by zero elsewhere,
\[
 f_u(x)=\mathbf1_{\Gamma^+_u}(x)
   \frac{((-Lu(x))_+)}{(\det A(x))^{1/n}}. \tag{1}
\]
All definitions allow measurable coefficients and use almost-everywhere values in norms.

For \(0<p<\infty\), \(0<q\le\infty\), define the Lorentz quasinorm on \(\Omega\) by the decreasing rearrangement \(f^*(t)\):
\[
 \|f\|_{p,q}=
 \begin{cases}
 \left(\displaystyle\int_0^{|\Omega|}[t^{1/p}f^*(t)]^q\,dt/t\right)^{1/q},
       &q<\infty,\\
 \displaystyle\sup_{0<t<|\Omega|}t^{1/p}f^*(t),&q=\infty.
 \end{cases} \tag{2}
\]
The \(p=\infty\) case below means the ordinary essential supremum \(L^\infty\), not a different two-parameter convention at that index.

**Theorem.** For every fixed pair \((\Omega,A)\) as above, there is a finite constant independent of \(u\) such that
\[
        \max_{\overline\Omega}u\le C_{\Omega,A,p,q}\|f_u\|_{p,q}
        \tag{3}
\]
for all admissible \(u\) if and only if
\[
          p>n\quad\text{or}\quad p=n,\quad q\le n, \tag{4}
\]
with the ordinary \(L^\infty\) endpoint also valid. In the failing range \(p<n\) or \(p=n,\ q>n\), there are nonnegative \(u_N\in C_c^\infty(\Omega)\) with maximum exactly one and \(\|f_{u_N}\|_{p,q}\to0\). The same construction works for all \(q\in(n,\infty]\) simultaneously at \(p=n\). The result remains true if the denominator \((\det A)^{1/n}\) is omitted, because for this fixed field it lies between \(a\) and \(b\).

The theorem also gives the sharp integrability threshold for an inequality \(Lu\ge F\) with the norm of \(\mathbf1_{\Gamma^+_u}F^-/(\det A)^{1/n}\), since on contacts \((-Lu)_+\le F^-\), and the counterexamples take \(F=Lu\). In particular the negative examples meet the PDE with equality. If \(A\) is constant, all data there are smooth.

## 2. The positive range

Assume \(M=\max u>0\), since otherwise (3) is immediate. If \(z\in\Omega\) is a maximum, then for \(|q|<M/\operatorname{diam}\Omega\) the maximum of \(u(x)+q\cdot(x-z)\) occurs in the interior: its value at \(z\) is \(M\), while boundary values are strictly below \(M\). Hence this open slope ball is contained in \(-\nabla u(\Gamma^+_u)\). The contact set is relatively closed because the global test for the unique slope \(-\nabla u(x)\) is continuous. The gradient area formula, applied on an exhaustion by relatively compact subsets, and the matrix AM–GM inequality give
\[
 \omega_n(M/\operatorname{diam}\Omega)^n
 \le\int_{\Gamma^+_u}\det(-D^2u)
 \le n^{-n}\int_\Omega f_u^n . \tag{5}
\]
Here \(\omega_n\) is the volume of the Euclidean unit \(n\)-ball; the determinant is nonnegative on contacts. This is the classical contact-set ABP argument. It holds even when \(\Omega\) has no boundary regularity or convexity.

For completeness the required Lorentz inclusions are elementary. For any nonincreasing rearrangement and \(0<t<|\Omega|\), the quantity \(s^{1/p}f^*(s)\) on \(s\in[t/2,t]\) is at least \(2^{-1/p}t^{1/p}f^*(t)\). Thus for finite \(q>0\) the supremum of \(t^{1/p}f^*(t)\) is at most a fixed \((p,q)\)-constant times its \(L^q(dt/t)\) quasinorm. For \(q=\infty\) this is the definition. If \(p=n\), \(q\le n\), apply
\[
 \int_0^{|\Omega|}[t^{1/n}f^*(t)]^n\,dt/t
 \le \left(\sup_t t^{1/n}f^*(t)\right)^{n-q}
       \int_0^{|\Omega|}[t^{1/n}f^*(t)]^q\,dt/t
\]
(and the identity at \(q=n\)). This bounds \(\|f\|_n\) by a constant times \(\|f\|_{n,q}\). If \(p>n\), the supremum bound \(f^*(t)\le C t^{-1/p}\|f\|_{p,q}\) instead yields the same conclusion with a volume-dependent constant, since \(\int_0^{|\Omega|}t^{-n/p}dt<\infty\). The ordinary \(L^\infty\) inclusion is immediate. Together with (5), these prove sufficiency of (4).

## 3. A single smooth bump rules out \(p<n\) for every \(q\)

Translate a ball \(B(0,r)\subset\Omega\) to the origin. Fix a smooth profile \(\phi:[0,\infty)\to[0,1]\) such that
\[
 \phi(s)=1-s\quad(0\le s\le1/4),\qquad
 \phi(s)\le3/4\quad(s\ge1/4),\qquad
 \phi(s)=0\quad(s\ge1).
\]
For example multiply \(1-s\) by a smooth nonincreasing cutoff equal to one through \(1/4\) and zero before 1. All products are nonnegative.

Take \(u_\epsilon(x)=\phi(|x|^2/\epsilon)\), \(0<\sqrt\epsilon<r/2\). The maximum is one, the support is compact inside \(\Omega\). For a contact pair \((x,q)\), the support-function bound
\[
     u_\epsilon(x)+q\cdot x
     \ge \max(1,h_{\overline\Omega}(q)),\qquad
     h_{\overline\Omega}(q)=\max_{y\in\overline\Omega}q\cdot y\ge r|q| \tag{6}
\]
holds. Indeed for \(q\ne0\), the support maximum is achieved at a boundary point, where \(u_\epsilon=0\); for \(q=0\) the same inequality is automatic. Interior points with \(u_\epsilon=0\) cannot be contacts: for \(q\ne0\), \(q\cdot x<h_{\overline\Omega}(q)\), and for \(q=0\) the maximum is one. Thus \(|x|\le\sqrt\epsilon\), and (6) gives \(|q|\le2/r\). The first bound in (6) then implies \(u_\epsilon(x)>3/4\) for small \(\epsilon\). Every contact is in the exact quadratic core, where
\[
       -D^2u_\epsilon=(2/\epsilon)I,\qquad x=(\epsilon/2)q. \tag{7}
\]
Consequently \(|\Gamma^+_{u_\epsilon}|=O(\epsilon^n)\) and \(0\le f_{u_\epsilon}\le C/\epsilon\) on that set, by the fixed ellipticity bounds. The Lorentz quasinorm of a function bounded by \(C/\epsilon\) and supported on volume \(C'\epsilon^n\) is at most \(C''\epsilon^{n/p-1}\) for \(q<\infty\) (integrate \(t^{q/p-1}\)) and for \(q=\infty\) (take the supremum). Thus it tends to zero for every \(p<n\). This is the same contact localization mechanism as the companion's fixed-operator sharp constant, which additionally adapts the quadratic Hessian to a Lebesgue point of \(A\).

## 4. Multiscale bumps rule out \(L^{n,q}\) for every \(q>n\)

The key is to divide the slope cost among many small contact cells, while assigning radically different amplitude scales to those cells. We give an explicit construction that needs no distributional assumptions on \(A\).

Fix a unit direction \(e\), and let \(P=4/r\). Choose \(s>0\) so small that
\[
 s\le r/8,\qquad sP\le1/8.
\]
For each integer \(N\ge2\), take \(\Delta=s/N\) and centers \(x_i=i\Delta e\), \(1\le i\le N\). Define equally spaced slope cutpoints
\[
 t_i=-P+2Pi/N,\qquad 0\le i\le N.
\]
Define heights \(h_1=1\) and
\[
        h_{i+1}-h_i=-\Delta t_i,\qquad 1\le i<N. \tag{8}
\]
Their deviations from 1 are at most \(sP\), so \(7/8\le h_i\le9/8\).

Choose \(\epsilon_*=\epsilon_*(N)>0\) sufficiently small and set
\[
       \epsilon_i=\epsilon_*\,2^{-i},\qquad
       u_N(x)=\sum_{i=1}^N h_i\phi(|x-x_i|^2/\epsilon_i).
       \tag{9}
\]
Require at least the following finitely many conditions:
\[
 \sqrt{\epsilon_*}<\min(\Delta/4,r/16,1/(16P)),\qquad
 \frac{\epsilon_*P^2}{4(7/8)\Delta}\le \frac{P}{N}. \tag{10}
\]
These are all upper bounds on a positive \(\epsilon_*\), so such a choice always exists. The supports in (9) are disjoint, and all lie in \(B(0,r/4)\subset\Omega\). In particular \(u_N\in C_c^\infty(\Omega)\), \(0\le u_N\le9/8\), and \(M_N=\max u_N=\max_i h_i\in[1,9/8]\).

### Contacts in each bump are quadratic

If \((x,q)\) is any contact pair, then the analogue of (6) gives \(u_N(x)+q\cdot x\ge h_{\overline\Omega}(q)\). Again \(x\) cannot have \(u_N(x)=0\). Since such an \(x\) belongs to one of the supports and \(|x|\le r/4\), we have
\[
 r|q|\le9/8+(r/4)|q|,\qquad |q|\le 3/(2r)<P.
\]
Suppose \(x\) is in bump \(i\). Comparing its contact value with the value at its own center gives
\[
 u_N(x)+q\cdot (x-x_i)\ge h_i,\qquad
 u_N(x)\ge h_i-P\sqrt{\epsilon_i}>3h_i/4
\]
by (10) and \(h_i\ge7/8\). Thus the contact lies in the exact quadratic core of bump \(i\). There the slope is unique, the position and slope are linearly related, and the contact value is
\[
 \begin{split}
 -D^2u_N(x)&=(2h_i/\epsilon_i)I,\qquad
 x=x_i+\frac{\epsilon_i}{2h_i}q,\\
 u_N(x)+q\cdot x
   &=h_i+q\cdot x_i+\frac{\epsilon_i}{4h_i}|q|^2 .
 \end{split} \tag{11}
\]

### Neighbor comparisons bound the slope cell volume

For \(i<N\), compare the contact value in (11) with the value \(h_{i+1}+q\cdot x_{i+1}\) at the next center, not with that center's optimizing slope. Equation (8) gives
\[
      q\cdot e\le t_i+\frac{\epsilon_i|q|^2}{4h_i\Delta}
                 \le t_i+P/N . \tag{12}
\]
For \(i>1\), comparison with the previous center gives
\[
      q\cdot e\ge t_{i-1}-\frac{\epsilon_i|q|^2}{4h_i\Delta}
                 \ge t_{i-1}-P/N . \tag{13}
\]
For \(i=1\), the missing lower bound is furnished by \(q\cdot e\ge-P=t_0\); for \(i=N\), the missing upper bound is furnished by \(q\cdot e\le P=t_N\). Thus the possible slope vectors for contacts in every bump \(i\), including the two extreme indices, lie in the ball of radius \(P\) intersected with a slab of thickness at most \(4P/N\) in the \(e\) direction. A direct slicing bound gives volume at most
\[
      (4P/N)\omega_{n-1}P^{n-1}\qquad(\omega_0=1). \tag{14}
\]
No assertion that the slope cells are disjoint or attain all of these bounds is needed.

Let \(G_i\) be the portion of the upper contact set in the support of bump \(i\). By the injective linear relation (11) and the uniform lower bound for \(h_i\), (14) implies
\[
              |G_i|\le C_1\epsilon_i^n/N. \tag{15}
\]
Here and below the constants depend on \(n,r,a,b\) but not on \(N,i,\epsilon_*\). By the Hessian relation in (11) and the uniform ellipticity bounds, there is \(C_2\) with
\[
       0\le f_{u_N}(x)\le C_2/\epsilon_i\quad(x\in G_i),\qquad
       f_{u_N}=0\ \text{off}\ \bigcup_iG_i. \tag{16}
\]
Both (15) and (16) hold for any measurable fixed operator \(A\); we did not need to choose the centers among its Lebesgue points.

### Lorentz calculation

Set \(a_i=C_2/\epsilon_i\), strictly increasing with \(i\), and
\[
 W_i=\sum_{j=i}^N \frac{C_1\epsilon_j^n}{N}
       \le C_3\epsilon_i^n/N,\qquad W_{N+1}=0 .
 \tag{17}
\]
For sufficiently small \(\epsilon_*\) we have \(W_1<|\Omega|\), which can be added to (10). Since portions of \(f_{u_N}\) exceeding \(a_i\) are contained in \(\bigcup_{j>i}G_j\), their total volume is at most \(W_{i+1}\). Hence its decreasing rearrangement satisfies
\[
 f^*_{u_N}(t)\le a_i\quad(W_{i+1}<t\le W_i),
 \qquad f^*_{u_N}(t)=0\quad(t>W_1)
 \tag{18}
\]
up to endpoint conventions irrelevant to integration and to the essential supremum. For \(q<\infty\), (2), (17), and (18) give
\[
 \begin{split}
 \|f_{u_N}\|_{n,q}^q
 &\le \sum_{i=1}^N a_i^q\int_{W_{i+1}}^{W_i}t^{q/n-1}\,dt\\
 &\le (n/q)\sum_{i=1}^N a_i^q W_i^{q/n}\\
 &\le C(n,q,r,a,b)\,N^{1-q/n}.
 \end{split} \tag{19}
\]
For \(q=\infty\),
\[
 \|f_{u_N}\|_{n,\infty}\le\max_i a_i W_i^{1/n}
 \le C\,N^{-1/n}. \tag{20}
\]
Thus for every \(q>n\), including infinity, the relevant norms tend to zero. Dividing \(u_N\) by \(M_N\in[1,9/8]\) fixes its maximum at exactly one, does not change its contact set (slopes simply scale), and divides its cost by \(M_N\). Equations (19)–(20) remain valid. This proves the necessity of (4), and closes the full Lorentz-scale classification.

## 5. Interpretation and relation to the source

For \(p=n,q=n\), the bound (19) is merely constant-order, as it must be by the elementary ABP estimate (5). The geometric splitting of the bounded slope range keeps the total image volume substantial, despite spreading the cost among \(N\) geometrically spaced levels. Larger critical Lorentz spaces aggregate these levels with the smaller exponent \(N^{1/q}\), producing the failure. The construction is explicitly nonconcave, and the theorem does not assert the same critical Lorentz failure in the globally concave subclass. No full-domain estimate is contradicted: a large part of the Hessian of these compact bumps lies outside their contact set.

Primary source and exact scope: Antonio Porricelli, *Sharpness and planar stability of the Alexandrov–Bakelman–Pucci estimate: a convex geometric approach*, Ricerche di Matematica, DOI 10.1007/s11587-026-01184-8 (21 September 2026), https://link.springer.com/article/10.1007/s11587-026-01184-8 , especially Theorems 5.4–5.5 and (5.8), which use a contact-set norm and examine its sharp constant. The classical slope-image/matrix AM–GM proof and the polar refinement are not new. The companion fixed-operator theorem studies sharp constants at \(L^n\) and introduces a single quadratic-core bump (Blake Stone, *Sharp contact-set ABP constants for fixed operators, optimal cone-profile stability, and a strict concave ellipticity gap*, https://github.com/blakestone-x/math/blob/615134d2883d26cc60657b3539febd05fa0754ca/Analysis/PorricelliTalenti-ABP-FixedOperatorSharpContactConstant-OptimalFunctionStability-EllipticityGap-20270101/paper.md ). Here the separate claim is the complete contact-only Lorentz scale, requiring the multi-bump slope-cell decomposition to exclude even the critical weak endpoint. The present argument works for every fixed domain and operator, and does not need a Mahler input or even domain convexity.

For comparison with current full-domain work, Shibing Chen, Neil S. Trudinger and Xu-Jia Wang, *Sharp maximum estimates for linear uniformly elliptic equations with measurable coefficients*, arXiv:2610.23596v1 (16 October 2026), https://arxiv.org/html/2610.23596v1 , studies the norm on ALL of \(\Omega\) in (1.2), solves the historical Pucci exponent conjecture in Theorem 1.1 and gives the more general ellipticity range in (1.8)–(1.9). The distinct contact-only threshold above does not limit their results.

Classical full-domain Lorentz endpoint: Stefan Steinerberger, *An Endpoint Alexandrov Bakelman Pucci Estimate in the Plane*, Canadian Mathematical Bulletin (DOI 10.4153/CMB-2018-037-7), https://doi.org/10.4153/CMB-2018-037-7 , discusses the full-domain Laplacian \(L^{n/2,1}\) endpoint for \(n\ge3\) and a logarithmic replacement in the plane. These much weaker full-domain integrability requirements are fully compatible with failure of the larger critical Lorentz classes when the cost is restricted to the upper contact set.

The current targeted literature searches found the classical ABP contact estimate and recent exact full-domain exponent results, as well as Lorentz endpoint full-domain Laplacian estimates; the exact contact-only Lorentz threshold and the multi-bump proof are the distinct subject here.
