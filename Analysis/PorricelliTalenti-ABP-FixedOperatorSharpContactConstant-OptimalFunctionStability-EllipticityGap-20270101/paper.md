# Sharp contact-set ABP constants for fixed operators, optimal cone-profile stability, and a strict concave ellipticity gap

## 1. Statements and scope

Let \(n\ge2\), \(K\subset\mathbb R^n\) be a convex body, and \(\Omega=\operatorname{int}K\). For \(u\in C(K)\) with \(u=0\) on \(\partial K\), write \(M=\max_Ku>0\), and define its (global) upper contact set
\[
 \Gamma^+_u=\{x\in\Omega:\ \exists p\in\mathbb R^n,\ u(y)+p\cdot(y-x)\le u(x)\quad(y\in K)\}.
\]
Below the same slope is written \(q=p\), a subgradient of \(-u\). For \(u\in C^2(\Omega)\), put \(H=-D^2u\); it is positive semidefinite at every contact point. Let \(A:\Omega\to\operatorname{Sym}^+(n)\) be a fixed measurable matrix field with \(aI\le A(x)\le bI\) almost everywhere, \(0<a\le b<\infty\). Write \(Lu=\operatorname{tr}(A D^2u)\). Define
\[
 \mathcal E_A(u)=\frac{|K|}{n^n M^n}
   \int_{\Gamma^+_u}\frac{((-Lu)_+)^n}{\det A}\,dx,\quad
 \mathfrak m(K)=\min_{z\in\Omega}|K|\,|(K-z)^\circ|,
 \quad m_n=\inf_K\mathfrak m(K).
\]
Here \(C^\circ=\{q:h_C(q)\le1\}\) denotes the polar with respect to zero. The minimum defining \(\mathfrak m(K)\) is attained uniquely at the Santaló point. All assertions involving measurable coefficients use almost-everywhere equations. The exponent-only results below do not assume a formula for \(m_n\).

**Theorem A (fixed-operator exact optimum).** For every such \(K,A\),
\[
 \inf_{\substack{u\in C^\infty(\Omega)\cap C(K),\ u|_{\partial K}=0\\ \max u>0}}
    \mathcal E_A(u)=\mathfrak m(K). \tag{1}
\]
In fact the upper bound is achieved as a limiting sequence of nonnegative \(C_c^\infty(\Omega)\) bumps. For any interior Lebesgue point \(z\) of \(A\), their limiting energy is \(|K|\,|(K-z)^\circ|\), with maximum at \(z\). Thus the sharp ABP estimate measured on the contact set holds with the exact fixed-domain constant for EVERY fixed uniformly elliptic measurable operator, including the Laplacian. If \(Lu\ge f\) a.e., the same coefficient bounds the norm of \(f^-/(\det A)^{1/n}\) on the contact set. Moreover for every fixed \(K,A\), there is no finite contact-set-only ABP constant with any power \(0<p<n\), even though the full-domain exponent can be improved. The same bumps have maximum one and contact-set \(L^p\) cost tending to zero. For \(p\ge n\), existence of a finite constant follows from (1) and Hölder (the ordinary \(p=\infty\) endpoint included). Thus \(p=n\) is the exact threshold for a contact-set-only estimate, even for the Laplacian.

**Theorem B (function stability, sharp exponent).** Suppose \(u\) is continuous and concave, zero on \(\partial K\), with \(M>0\). Let \(z\) be any maximum, \(Q=(K-z)^\circ\), and
\[
 k_z(x)=M(1-g_{K-z}(x-z)),\qquad
 \Delta=\frac{|K|\,|\partial(-u)(\Omega)|}{M^n}-|K|\,|Q|.
\]
The subgradient here is taken on \(K\), and \(g_C\) is the Minkowski gauge. Then
\[
 0\le u-k_z,\qquad
 \left(\frac{\|u-k_z\|_\infty}{M}\right)^n\le C_n\Delta. \tag{2}
\]
The power \(1/n\) on the right after taking the root is optimal uniformly over convex bodies and continuous concave functions; it is already optimal for one fixed simplex and its barycenter cone, hence for a Mahler-optimal domain wherever (M) holds. In addition if \(\delta=\|u-k_z\|_\infty/M\), \(0<t<1\), and \(\delta<t/2\), then the normalized Monge–Ampère mass outside the inner homothet \(z+t(K-z)\) is bounded by
\[
 \frac{|K|}{M^n}\,\mathcal M_{-u}
   \big(\{x\in\Omega:g_{K-z}(x-z)\ge t\}\big)
 \le \Delta+\frac{2n\delta}{t}|K|\,|Q|. \tag{3}
\]
For a continuous not necessarily concave \(u\), (2)–(3) apply to its least concave majorant (rather than to \(u\) itself), with the appropriate Monge–Ampère measure. No curvature concentration claim is made for the ordinary Hessian of a nonconcave bump off its contact set.

**Theorem C (bounded ellipticity prohibits concave sharpness).** There is \(c_n>0\), depending only on \(n\), such that for every \(K\), every such \(A\) with \(\operatorname{ess\,sup}\lambda_{\max}(A)/\lambda_{\min}(A)\le\kappa\), \(\kappa\ge1\), and every concave \(u\in C^2(\Omega)\cap C(K)\) of zero boundary value and positive maximum,
\[
       \mathcal E_A(u)\ge m_n+c_n\kappa^{-n(n-1)}. \tag{4}
\]
In the concave case the contact set is all of \(\Omega\), so this is strict improvement over even the universal unrestricted sharp constant. The exponent of \(\kappa\) in (4) is a proved lower bound, not claimed sharp. The argument works with \(m_n\) defined variationally, without assuming Mahler's conjecture.

**Conditional all-dimensional sharp geometric value.** The OpenAI September 22 2026 general Mahler manuscript and its claimed Lean formalization (family 087) assert the exact input
\[
 m_n=\frac{(n+1)^{n+1}}{(n!)^2},\qquad
 \mathfrak m(K)=m_n\ \Longleftrightarrow\ K\text{ is a simplex}. \tag{M}
\]
Taking (M) as input, (1) gives the exact volume-normalized coefficient
\[
 \sup u \le
 \frac{(n!)^{2/n}}{n(n+1)^{(n+1)/n}}
 |K|^{1/n}\left\|\frac{f^-}{(\det A)^{1/n}}\right\|_{L^n(\Gamma^+_u)}
 \quad(Lu\ge f), \tag{5}
\]
for every dimension and fixed operator, and this coefficient is sharp on simplexes. The sharp value itself is the immediate Mahler–Talenti transfer, which Porricelli's paper explicitly identifies and already proves in dimensions 2 and 3. The new assertions concern fixed operators in (1), function-profile deficit in (2)–(3), and the concave gap (4). In dimensions where (M) is independently known, (5) and its gap are unconditional on the new input.

## 2. Contact slopes and the universal lower bound

Translate and scale vertically so \(z=0\), \(M=1\). Write \(Q=K^\circ\). For every \(q\in\operatorname{int}Q\), the maximum of \(u(x)+q\cdot x\) on \(K\) is attained in the interior, because its value is at least 1 at the origin while its boundary maximum is \(h_K(q)<1\). Consequently \(\operatorname{int}Q\) lies in the contact slope image
\[
 S_u=\{q:\ \max_K(u(x)+q\cdot x)\text{ is attained at an interior point}\}.
\]
For smooth \(u\), \(S_u=-\nabla u(\Gamma^+_u)\), and \(H\ge0\) on \(\Gamma^+_u\). The contact set is Borel: for smooth \(u\), the global support test is closed relative to \(\Omega\) by continuity. The locally Lipschitz gradient area formula on an exhaustion of \(\Omega\) gives
\[
 |Q|\le |S_u|\le \int_{\Gamma^+_u}\det H
 \le n^{-n}\int_{\Gamma^+_u}\frac{(\operatorname{tr}AH)^n}{\det A}.
 \tag{6}
\]
The last step is matrix AM–GM for \(A^{1/2}HA^{1/2}\ge0\), and \(\operatorname{tr}AH=-Lu\ge0\) there. The inclusion of the open polar suffices for Lebesgue volume. It needs neither uniqueness of the maximizing point nor global concavity. The same inclusion for continuous concave \(u\) gives \(|\partial(-u)(\Omega)|\ge|Q|\), since \(S_u=\partial(-u)(\Omega)\). Multiplication by \(|K|\) restores the energy normalization. For \(Lu\ge f\), at contacts \(0\le-Lu\le f^-\). This proves every lower bound in (1), (5), and the nonnegativity of \(\Delta\).

## 3. A fixed operator has the sharp contact-set constant

Let \(z\) be any interior Lebesgue point of \(A\), translate to zero, and write \(A_0=A(z)\) using its precise Lebesgue representative. Ellipticity ensures \(A_0\) is positive definite. Let \(B=A_0^{-1}\). Fix \(\phi\in C^\infty([0,\infty))\) with the following properties: \(0\le \phi\le1\), \(\phi(s)=1-s\) for \(0\le s\le1/4\), and \(\phi(s)\le3/4\) for \(s\ge1/4\), with \(\phi(s)=0\) for \(s\ge1\). Such \(\phi\) is obtained by multiplying \(1-s\) by a smooth nonincreasing cutoff equal to 1 up to \(1/4\) and to 0 before 1.

For small \(\epsilon>0\), set
\[
 u_\epsilon(x)=\phi(x^TBx/\epsilon).
\]
It is nonnegative, lies in \(C_c^\infty(\Omega)\), and has maximum 1 at zero. Fix \(r>0\) with \(rB_2^n\subset K\). Its support is contained in the ball of radius \(R_\epsilon=\sqrt{\epsilon\lambda_{\max}(A_0)}<r/2\).

If \(x\in\Gamma^+_{u_\epsilon}\) and \(q=-\nabla u_\epsilon(x)\), then
\[
 u_\epsilon(x)+q\cdot x\ge \max(1,h_K(q)).
 \tag{7}
\]
Such an interior \(x\) cannot have \(u_\epsilon(x)=0\): for \(q\ne0\), interiority gives \(q\cdot x<h_K(q)\); for \(q=0\), (7) contradicts \(u_\epsilon(x)=0\). Hence \(|x|\le R_\epsilon\), and (7) implies \(r|q|\le1+R_\epsilon|q|\). Thus \(|q|\le2/r\), and then \(u_\epsilon(x)\ge1-2R_\epsilon/r>3/4\) for all sufficiently small \(\epsilon\). Every contact point lies in the EXACT quadratic part. There
\[
 H=(2/\epsilon)B,\qquad
 q=(2/\epsilon)Bx,\qquad x=(\epsilon/2) A_0q. \tag{8}
\]
In particular the contact set lies in a ball of radius \(C\epsilon\), not merely a ball of radius \(C\sqrt\epsilon\).

At such a point \(u_\epsilon(x)+q\cdot x=1+(\epsilon/4)q^TA_0q\le1+C'\epsilon\). Equations (6)–(7) give the slope sandwich
\[
 \operatorname{int}Q\subset S_{u_\epsilon}\subset(1+C'\epsilon)Q.
 \tag{9}
\]
Moreover (8) identifies the contact set bijectively with \(S_{u_\epsilon}\) by a linear change of variables. There is no determinant multiplicity. For \(A\equiv A_0\), the rightmost integral of (6) equals \(|S_{u_\epsilon}|\) exactly.

For general measurable \(A\), changing variables by (8) gives
\[
 \frac{\mathcal E_A(u_\epsilon)}{|K|}
 =\int_{S_{u_\epsilon}}
    \frac{\det A_0}{\det A((\epsilon/2)A_0q)}
    \left(\frac{\operatorname{tr}(A((\epsilon/2)A_0q)A_0^{-1})}{n}\right)^n dq. \tag{10}
\]
The matrix expression equals 1 at \(A_0\) and is Lipschitz in \(A\) on the compact ellipticity interval \([aI,bI]\). Its integrated deviation from 1 is bounded by a constant times
\(\epsilon^{-n}\int_{B(0,C\epsilon)}\|A(x)-A_0\|dx\), which tends to zero by the Lebesgue point property. The slope volume tends to \(|Q|\) by (9). This proves the desired limit at \(z\).

Lebesgue points have full measure and are dense in \(\Omega\). The polar volume \(z\mapsto|(K-z)^\circ|\) is continuous there (locally uniform positive support lower bounds and the radial polar volume formula). Choose Lebesgue points approaching the Santaló point and a diagonal bump sequence. This proves (1). If the PDE data are specified as \(f=Lu_\epsilon\), the negative part equals \(-Lu_\epsilon\) on the contact set. For continuous coefficients this \(f\) has the smoothness/continuity of the source's equation as needed. A fixed Laplacian and smooth bump suffice for sharpness within that smooth source framework.

The same construction classifies the contact-only integrability threshold: by (8)–(9), the contact set has volume \(O(\epsilon^n)\), its Hessian norm there is \(O(\epsilon^{-1})\), and the ratio \((-Lu)_+/(\det A)^{1/n}\) there is \(O(\epsilon^{-1})\) uniformly by ellipticity. Its \(L^p\) quasinorm is thus \(O(\epsilon^{n/p-1})\to0\) for \(0<p<n\), while the maximum stays one. For \(p\ge n\), (6) and Hölder on the finite-volume contact set give finite constants. Since the coefficient determinant is bounded above and below for the fixed field, the threshold is unchanged if the denominator is omitted. This proves the extra assertion. By contrast, sharp full-domain integrability ranges are substantially better: the recent Chen–Trudinger–Wang arXiv:2610.23596v1 Theorem 1.1 and general ellipticity statement (1.8)–(1.9) expressly study the cost on all of \(\Omega\) in (1.2), including the Pucci 1966 exponent conjecture. These results do not conflict with the contact-only threshold.

## 4. A sharp cone-function deficit estimate

Work first with concave \(u\), \(M=1\), peak zero. Concavity along every segment from zero to the boundary implies \(u(x)\ge1-g_K(x)=k_0(x)\). The affine invariant quantities \(\delta,\Delta\) are unchanged under any invertible affine spatial map (the gradient/subgradient image transforms by the inverse transpose). We may arrange \(|K|=1\) and \(\operatorname{diam}K\le D_n\), by John's ellipsoid theorem followed by scalar volume normalization; the peak is then translated to zero. For instance one may take \(D_n=2n\omega_n^{-1/n}\), where \(\omega_n=|B_2^n|\): map the inscribed John ellipsoid to the unit ball, obtain \(B\subset K'\subset nB\), and rescale by \(|K'|^{-1/n}\le \omega_n^{-1/n}\).

Assume \(\delta>0\), and choose a point \(y\) of maximal surplus. It cannot be the peak or boundary. Write \(y=\rho v\), \(0<\rho<1\), \(v\in\partial K\), so \(u(y)=1-\rho+\delta\), and choose a supporting vector \(q_0\) with \(h_K(q_0)=q_0\cdot v=1\). Then
\[
 h_K(q_0)-q_0\cdot y=1-\rho.
\]
For any
\[
 q\in B\big((1+\delta/4)q_0,\ \delta/(8D_n)\big)
\]
we have
\[
 h_K(q)-q\cdot y
 \le (1+\delta/4)(1-\rho)+2D_n\frac{\delta}{8D_n}
 \le 1-\rho+\delta/2 <u(y),
\]
where \(|x|,|y|\le D_n\) for \(x\in K\). Thus maximizing \(u(x)+q\cdot x\) gives a value strictly larger than all boundary values, so this ball lies in \(S_u\). It is disjoint from \(Q\): every such \(q\) satisfies \(q\cdot v>1+\delta/4-\delta/8>1\) because \(|v|\le D_n\). Together with \(\operatorname{int}Q\subset S_u\), this proves
\[
 \Delta=|S_u|-|Q|\ge \omega_n(\delta/(8D_n))^n. \tag{11}
\]
Undoing the affine and vertical normalizations gives (2), with \(C_n=(8D_n)^n/\omega_n\).

To prove (3), keep \(M=1\) and let \(s=2\delta/t\in(0,1)\) if \(\delta>0\). For \(q\in(1-s)\operatorname{int}Q\) and \(g_K(x)\ge t\),
\[
 u(x)+q\cdot x\le 1-g_K(x)+\delta+(1-s)g_K(x)
 \le1-\delta<1.
\]
All maximizers for these slopes lie in the inner homothet. The Monge–Ampère measure of the outside is the volume of its subgradient image, which misses \((1-s)\operatorname{int}Q\). Hence it is at most
\[
 |S_u|-(1-s)^n|Q|\le |S_u|-|Q|+ns|Q|.
\]
The case \(\delta=0\) is the cone itself, whose entire Monge–Ampère measure is concentrated at zero (the established Talenti cone property); alternatively let \(s\downarrow0\) in the same test. Rescale as before. This proves (3).

For a continuous nonconcave \(u\) of zero boundary data, its least concave majorant \(U\) on \(K\) is the upper boundary of the compact convex hull of the graph of \(u\). It has maximum \(M\), concavity, and zero boundary data: representing a boundary point as a convex combination of graph projections keeps all constituent projections in the same supporting face, where \(u=0\). It is continuous on the interior by concavity and at the boundary because any convergent sequence of graph convex combinations has a limiting combination by compactness and Carathéodory, whose height at a boundary point is necessarily zero. The contact slope images have the same volume. Indeed the finite convex function \(F(q)=\max_{K}(u(x)+q\cdot x)=\max_K(U(x)+q\cdot x)\) is globally Lipschitz, so it is differentiable at almost every \(q\). Every maximizing projection for either roof is in \(\partial F(q)\); at a differentiability point this is a singleton, and the projection is therefore the same for both maxima. Consequently the slope belongs to \(S_U\) exactly when it belongs to \(S_u\), outside a null set. This proves \(|\partial(-U)(\Omega)|=|S_u|\). Applying the proved theorem to \(U\) gives the stated envelope version, with its total polar deficit controlled by (6), including for the original nonconcave smooth PDE cost; no direct lower surplus claim is made for \(u\).

### Optimality of the exponent

Fix any nondegenerate simplex \(K=\operatorname{conv}(v_0,\ldots,v_n)\) centered at its barycenter zero, \(Q=K^\circ\), \(M=1\), peak zero, \(v=n^{-1}\sum_{i=1}^n v_i\) in the relative interior of the facet opposite \(v_0\), and \(y=\rho v\) with \(\rho=1/2\). For \(0<\delta<\rho\) let \(u_\delta\) be the concave upper roof of
\[
 \operatorname{conv}\big((K\times\{0\})\cup\{(0,1),(y,1-\rho+\delta)\}\big)
 \subset \mathbb R^{n+1}.
\]
This is a continuous polyhedral concave function, zero on the boundary, with maximum 1. Let \(k=1-g_K\). The concave function \(k+\delta\) is at least the heights of all generating points, so \(0\le u_\delta-k\le\delta\), with equality at \(y\).

For any contact slope \(q\), the maximum of \(u_\delta(x)+q\cdot x\) is
\[
 \max(h_K(q),\,1,\,1-\rho+\delta+q\cdot y).
\]
If \(q\notin Q\), the boundary value \(h_K(q)\) is larger than 1. If an interior maximum is attained, the third displayed term must be at least the boundary value: otherwise all maximizing convex combinations only use maximizing points of \(K\times\{0\}\), whose projections form a boundary face. Write \(L=h_K(q)=\max_{0\le i\le n} q\cdot v_i>1\) and \(\bar q=q\cdot v=n^{-1}\sum_{i=1}^n q\cdot v_i\). It follows that
\[
 (1-\rho)L+\rho(L-\bar q)\le1-\rho+\delta.
\]
Since \(L-\bar q\ge0\), this implies \(L\le1+\delta/(1-\rho)\); also \(L-\bar q\le\delta/\rho\), so each \(q\cdot v_i\ge L-n\delta/\rho\ge1-n\delta/\rho\) for \(1\le i\le n\). These \(n\) vectors are linearly independent because they are affinely independent in a supporting hyperplane not through zero. Consequently the linear isomorphism \(q\mapsto(q\cdot v_1,\ldots,q\cdot v_n)\) places \(S_{u_\delta}\setminus Q\) in a cube of side \(O_n(\delta)\) about the all-ones vector. Its volume in slope space is \(O_K(\delta^n)\), and (11) gives the matching lower order. No larger universal power than \(1/n\) in (2) is possible, even for this single simplex. Since its barycenter is the Santaló point, the example also proves sharpness of this power for the global geometric deficit if the Mahler simplex minimum (M) is used. The example is in the continuous concave class claimed; no \(C^2\) example is needed for sharpness in that class.

## 5. A uniform strict improvement for concave functions

We give a dimension-only constant, without trying to optimize it. Let \(|K|=M=1\) by scalar and vertical rescaling, and write \(E=\mathcal E_A(u)\), \(\eta=E-m_n\ge0\). These rescalings preserve the condition number and the energy. We may assume \(\eta\le1\), as a smaller \(c_n\le1\) makes (4) immediate otherwise. The volume product \(m_n\) is strictly positive and finite (John normalization and polar inclusion suffice), with \(m_n\le\omega_n^2\) from the ball. Therefore
\[
 E\le C_0(n)=1+\omega_n^2. \tag{12}
\]
The contact set of globally concave \(u\in C^2\) is the whole interior. For the nonnegative matrix \(H=-D^2u\), write
\[
 e_A(x)= n^{-n}\frac{(\operatorname{tr}AH)^n}{\det A}.
\]
Then pointwise
\[
 e_A\ge\det H,\qquad
 e_A\ge n^{-n}\kappa^{-(n-1)}(\operatorname{tr}H)^n. \tag{13}
\]
Indeed \(\lambda_{\min}(A)^n/\det A\ge\kappa^{-(n-1)}\) since one eigenvalue equals the minimum. This inequality is unchanged by arbitrary positive scalar multiples of \(A\).

Use a volume-preserving affine normalization \(x'=Tx\), with \(|\det T|=1\), and translate the maximum to zero, so \(K'\) has diameter at most \(D_n\) as in Section 4. The original operator is NOT assumed to have the same condition number after this spatial normalization. Instead retain (13) in original coordinates, and compare Hessians by
\[
 H(x)=T^T H'(x')T,\qquad H'=-D^2u'(x'),\quad
 \operatorname{tr}H\ge e^T H'e, \tag{14}
\]
where \(e\) is a unit eigenvector for the largest eigenvalue of \(TT^T\). This eigenvalue is at least 1 because \(|\det T|=1\). The trace bound follows by diagonalizing \(TT^T\) and using \(H'\ge0\).

The polar \(Q'=(K')^\circ\) has volume \(\le E\le C_0\) by (6), and contains \((1/D_n)B_2^n\). Its support point in the direction of a nearest boundary point (equivalently the radial point in a unit normal direction minimizing \(h_{K'}\)) has norm \(1/r\), where \(r\) is the radius of the largest centered ball contained in \(K'\). To see this, \(r=\min_{|\theta|=1}h_{K'}(\theta)\) and \(\theta/h_{K'}(\theta)\in Q'\). Convexity of \(Q'\) and the equatorial disk of radius \(1/D_n\) perpendicular to that direction show
\[
 |Q'|\ge \frac{\omega_{n-1}}{nD_n^{n-1}r}.
\]
Thus \(r\ge r_n:=\omega_{n-1}/(nD_n^{n-1}C_0)>0\). Reducing \(r_n\) if desired, we have the uniform bounds
\[
 r_n B_2^n\subset K'\subset D_nB_2^n. \tag{15}
\]
They hold with the maximum as origin. The normalized gauge \(g=g_{K'}\) satisfies \(g(x)\ge |x|/D_n\) and \(g(x)\le |x|/r_n\). The total Monge–Ampère measure of \(u'\) is the same as that of \(u\) because \(|\det T|=1\). For \(C^2\) convex functions it equals \(\det H'\,dx'\). By (6), (11), and the definition of \(m_n\),
\[
 \Delta=|\partial(-u')(\Omega')|-|Q'|\le E-|Q'|\le\eta,\qquad
 \delta=\|u'-(1-g)\|_\infty\le C_n^{1/n}\eta^{1/n}.
 \tag{16}
\]

We now quantify a strictly positive amount of a single directional Hessian away from the vertex, uniformly in its direction and in \(K'\). Put \(b=r_n/4\), and choose
\[
 h=\min(r_n/16,\ b r_n/(16 D_n))>0.
\]
Take the annular set \(Y=\{y\in e^\perp:h\le |y|\le2h\}\), of positive \((n-1)\)-volume since \(n\ge2\), and \(W=\{y+te:y\in Y,-b\le t\le b\}\). All these points lie strictly inside \(r_nB_2^n\), and have gauge at least \(h/D_n\). For every such \(y\),
\[
 g(y+be)+g(y-be)-2g(y)
 \ge 2b/D_n-4h/r_n\ge b/D_n. \tag{17}
\]
Here each endpoint has norm at least \(b\), and \(g(y)\le2h/r_n\); the definition of \(h\) gives even more than the last inequality. If \(4\delta\le b/(2D_n)\), the corresponding second difference for the convex function \(-u'\) is at least \(b/(2D_n)\): replacing \(g-1\) at the three points costs at most \(4\delta\).

The exact one-dimensional second-difference formula, integrated along the interval, is
\[
 -u'(y+be)-u'(y-be)+2u'(y)
    =\int_{-b}^b(b-|t|)\,e^TH'(y+te)e\,dt .
\]
The weight is at most \(b\), hence the integral without weight is at least \(1/(2D_n)\). Jensen's inequality along this interval, followed by integration over \(Y\), gives
\[
 \int_W (e^TH'e)^n dx'
 \ge |Y| (2b)^{1-n}(2D_n)^{-n}=:c_1(n)>0. \tag{18}
\]
This estimate neither presupposes a smooth gauge nor an \(L^n\) Hessian of the cone itself.

Let \(V=T^{-1}W\) in the original coordinates (including the translation above). Equations (13)–(14), (18), and the unit Jacobian imply
\[
 \int_V e_A \ge n^{-n}c_1(n)\kappa^{-(n-1)}=:c_2(n)\kappa^{-(n-1)}. \tag{19}
\]
Meanwhile apply the mass concentration estimate (3) to \(u'\) with \(t_0=h/D_n\) (reduce \(h\) so \(t_0<1\)). Provided \(\delta<t_0/2\), it bounds
\[
 \int_V\det H=\int_W\det H'
 \le\eta+ (2nC_0/t_0)\delta. \tag{20}
\]
The determinant equality uses \(|\det T|=1\). Because the total \(E-\int\det H\le\eta\) and the integrand \(e_A-\det H\ge0\), (19)–(20) yield
\[
 \eta\ge \int_V (e_A-\det H)
 \ge c_2(n)\kappa^{-(n-1)}-\eta-(2nC_0/t_0)\delta.
\]
Using (16) and \(\eta\le1\) gives
\[
 c_2(n)\kappa^{-(n-1)}
 \le 2\eta+(2nC_0/t_0)C_n^{1/n}\eta^{1/n}
 \le C_2(n)\eta^{1/n}. \tag{21}
\]
Thus \(\eta\ge[c_2(n)/C_2(n)]^n\kappa^{-n(n-1)}\). If either smallness condition on \(\delta\) in the argument fails, (16) already gives a positive dimension-only lower bound on \(\eta\), which implies the same conclusion after reducing \(c_n\), since \(\kappa\ge1\). This proves (4). In particular it was unnecessary to use any unverified quantitative Mahler stability inequality or compactness of the operator coefficients.

## 6. Sharpness, attribution and interpretation

The distinction between Theorems A and C matters. The contact-set estimate does not charge the Hessian away from the contact set. Compact nonconcave bumps put every contact into an exact quadratic (therefore isotropic with respect to the prescribed operator at a Lebesgue point) core, while their continuation to zero elsewhere is not charged. Concavity forces that continuation to remain above the cone; close to the optimal polar mass it must also stay uniformly close to the cone. The cone necessarily has transverse curvature outside its vertex, where the Monge–Ampère mass becomes small. With bounded ellipticity ratio the trace energy pays for that discrepancy, yielding (4). This proof makes no claim about the optimal constant with a full-domain \(L^n(f^-)\) cost for arbitrary nonconcave functions.

Primary source: Antonio Porricelli, *Sharpness and planar stability of the Alexandrov–Bakelman–Pucci estimate: a convex geometric approach*, Ricerche di Matematica (published 21 September 2026), DOI 10.1007/s11587-026-01184-8, https://link.springer.com/article/10.1007/s11587-026-01184-8 ; arXiv:2607.24388. Actual Theorem 1.1 proves planar DOMAIN Banach–Mazur stability; Section 3 cone comparison and Lemma 4.1 identify the optimal total polar mass; Section 5.2 matrix equality and Theorems 5.4–5.5 derive already sharp volume estimates in dimensions 2–3, and Eq. (5.8) is the fixed-peak polar coefficient. The text explicitly discusses all-d sharpness as connected to Mahler and describes asymptotic attainment with degenerating/unbounded ellipticity. Those inequalities, the geometric cone, polar slope inclusion, contact reduction, and Mahler transfer are entirely credited. The present work separates the fixed-matrix/contact sharpness mechanism from the concave restriction, and proves a new quantitative function-profile bound and concave gap relative to the optimal geometric value.

For the integrability comparison, Shibing Chen, Neil S. Trudinger and Xu-Jia Wang, *Sharp maximum estimates for linear uniformly elliptic equations with measurable coefficients*, arXiv:2610.23596v1 (16 October 2026), https://arxiv.org/html/2610.23596v1 ; actual Eq. (1.2) is a FULL-DOMAIN norm; Theorem 1.1 resolves the Pucci exponent conjecture, and (1.8)–(1.9) formulate the stronger general ellipticity exponent. We do not claim new full-domain exponent ranges.

Classical primary antecedent: G. Talenti, *Some estimates of solutions to Monge–Ampère type equations in dimension two*, Annali della Scuola Normale Superiore di Pisa (4) **8** (1981), 183–230, Section 6, https://www.numdam.org/item/ASNSP_1981_4_8_2_183_0.pdf . The extremal cone and its scalar estimate are not new.

The conditional input (M) is exactly the statement claimed in the official OpenAI family 087 documentation pinned at commit a2bbc6fd79ca59f967fa6599169d1e688ca75185, https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/087.md , with comparator https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/ComparatorChallenges/GeneralMahler.lean . The official documentation explicitly includes the nonsymmetric volume inequality and simplex equality cases, not the associated functional inequality. We use only that volume statement. We do not claim here an independent proof or replay of that comparator. Theorem A, B, C are independent of (M), and (5) is its precise downstream transfer.

The fixed-operator/contact-set and concave/full-domain distinctions specify the scope of the conclusions; the new general Mahler value is used only for the explicitly conditional formula (5).
