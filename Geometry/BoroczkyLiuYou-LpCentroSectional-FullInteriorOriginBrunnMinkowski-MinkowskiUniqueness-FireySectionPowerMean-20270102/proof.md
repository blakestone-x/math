# Extending the nonsymmetric \(L_p\) centro-sectional Brunn–Minkowski and uniqueness range by sectionwise Firey addition

January 2, 2027. A companion to Károly J. Böröczky, Jiaqian Liu and Renqing You, *The \(L_p\) centro-sectional Minkowski problem*, arXiv:2606.25405v1 (24 June 2026). Their Theorems 1.2 and 1.3 establish nonsymmetric Minkowski uniqueness and the corresponding \(L_p\) Brunn–Minkowski inequality for \(p>\max\{m,mq\}\), \(q\ne0\), and the introduction gives logarithmic analogues. For origin-interior convex bodies we lower the sufficient threshold to \(p\ge\max\{1,mq\}\) for the inequality and include the equality and critical uniqueness conclusions for \(p>1\). We use the \(m\)-dimensional Firey Brunn–Minkowski inequality *before* averaging over the Grassmannian. The distinction between section dimension \(m\) and the exponent \(mq\) is decisive when \(q<1\). The source already proves stronger results for the origin-symmetric subclass, and we do not claim to improve that separate range. No necessity or general existence theorem is asserted.

## 1. Statements

Let \(n\ge2\), \(1\le m<n\), and write \(\mathcal K_{(o)}^n\) for compact convex bodies containing the origin in their interior. All Grassmannian measures are Haar probability measures. Define
\[
 \Psi_q(K)=\int_{G(n,m)}s_K(E)^q\,dE \quad(q\ne0),\qquad
 \Psi_0(K)=\int_{G(n,m)}\log s_K(E)\,dE,
 \quad s_K(E)=|K\cap E|_m .
 \tag{1}
\]
This is precisely the source's \(\widetilde\Psi_{m,q}\), Equations (10)–(11) and the \(q=0\) definition following (12). For \(p\ge1\) and \(\alpha,\beta>0\), let
\[
 M=\alpha\cdot K+_p\beta\cdot L,\qquad
 h_M=(\alpha h_K^p+\beta h_L^p)^{1/p}.                       \tag{2}
\]
Here \(\alpha\cdot K=\alpha^{1/p}K\), as in the source. Since \(p\ge1\), (2) is a support function and this operation is well-defined.

For \(q\in\mathbb R\), introduce the degree-\(p\) functional
\[
 \mathcal F_{p,q}(K)=
 \begin{cases}
  \Psi_q(K)^{p/(mq)},&q\ne0,\\[2mm]
  \exp\big((p/m)\Psi_0(K)\big),&q=0.
 \end{cases}                                                \tag{3}
\]
Its zero normalization is the continuous limit of the nonzero indices as \(q\to0\), since all sections of an origin-interior body have volumes bounded uniformly above and below by positive constants.

**Theorem A (extended nonsymmetric inequality).** For every real \(q\) and every \(p\ge1\) with \(p\ge mq\), and any \(K,L\in\mathcal K_{(o)}^n\), we have
\[
 \mathcal F_{p,q}(\alpha\cdot K+_p\beta\cdot L)
      \ge \alpha\mathcal F_{p,q}(K)+\beta\mathcal F_{p,q}(L).
 \tag{4}
\]
For \(p>1\), including the critical case \(p=mq>1\), equality holds exactly when \(K,L\) are positive dilates about the origin. The same equality assertion holds at \(p=1\) when \(m=1\), or when both bodies are origin-symmetric. We do not assert an equality classification at \(p=1,m\ge2\) for arbitrary nonsymmetric bodies. For \(q>0\), inequality (4) also holds for compact convex bodies containing the origin on their boundary, and even lower-dimensional compact convex sets containing the origin, with the same functional definition; the equality classification is asserted only under the origin-interior hypotheses just stated.

In particular, the ordinary logarithmic statement in the source is a consequence of the stronger exponential inequality at \(q=0\). For \(\alpha+\beta=1\), (4) gives
\[
 \Psi_0(M)\ge \frac m p
       \log\big(\alpha e^{p\Psi_0(K)/m}+\beta e^{p\Psi_0(L)/m}\big)
 \ge \alpha\Psi_0(K)+\beta\Psi_0(L).
 \tag{5}
\]
In the equality range of Theorem A, the last comparison between the left end and the right end of (5) is an equality exactly when \(K=L\).

Use the source's centro-sectional measures \(\widetilde A_{m,q}(K,\cdot)\), and its \(L_p\) measures \(\mu_{p,q}(K,\cdot)=\widetilde A_{m,q,p}(K,\cdot)=h_K^{-p}\widetilde A_{m,q}(K,\cdot)\), Equation (17).

**Theorem B (extended nonsymmetric Minkowski and uniqueness).** In the range of Theorem A and for origin-interior bodies, if \(q\ne0\) we have
\[
 \int_{S^{n-1}}\frac{h_L^p}{h_K^p}\,d\widetilde A_{m,q}(K)
 \ge m\,\Psi_q(K)^{1-p/(mq)}\Psi_q(L)^{p/(mq)}.
 \tag{6}
\]
At \(q=0\) we have the stronger-than-linear logarithmic form
\[
 \int_{S^{n-1}}\frac{h_L^p}{h_K^p}\,d\widetilde A_{m,0}(K)
 \ge m\exp\!\left(\frac p m(\Psi_0(L)-\Psi_0(K))\right).
 \tag{7}
\]
In every equality-classified range of Theorem A, equality in (6) or (7) is equivalent to positive dilation. Consequently:
* If \(p>1\) and \(p>mq\), for every real \(q\), equality of the two \(L_p\) centro-sectional measures of \(K,L\in\mathcal K_{(o)}^n\) implies \(K=L\). In fact the same is true at \(p=1>mq\) in the equality-classified cases of Theorem A.
* If \(p=mq>1\), equality of the two measures of origin-interior bodies holds precisely for positive dilates. This also holds at \(p=mq=1\) in the equality-classified cases of Theorem A.

These improve the original nonsymmetric range when \(1<p\le m\) and \(mq<p\) (and give the analogous inequality and critical endpoint transfer). For \(q=0\), (7) implies the source's linear logarithmic inequality since \(e^x\ge1+x\). We neither assert the optimality of the parameter threshold nor claim that boundary-origin problems have the same uniqueness or existence behavior.

## 2. Local Firey inequality on every plane

Fix an \(m\)-plane \(E\). For any vector \(v\in\mathbb R^n\), the support function of a convex subset of \(E\) evaluated at \(v\) is the same as its support function evaluated at the orthogonal projection \(P_Ev\). Because \(K\cap E\subset K,\ L\cap E\subset L\), with nonnegative support functions, it follows from (2) that
\[
 h_{\alpha\cdot(K\cap E)+_p\beta\cdot(L\cap E)}(v)
 \le h_M(v)
\]
for every ambient vector. The body on the left lies in \(E\); hence
\[
 \alpha\cdot(K\cap E)+_p\beta\cdot(L\cap E)
       \subset M\cap E.                                    \tag{8}
\]
In particular no incorrect identification of the support of a section with the restriction of the ambient support function is used.

We give the section inequality and its equality conditions directly. Let \(X,Y\) be \(m\)-dimensional convex bodies containing the origin in their interior relative to \(E\), and set \(a=|X|_m^{1/m}\), \(b=|Y|_m^{1/m}\). Write \(R=(\alpha a^p+\beta b^p)^{1/p}\). When \(p>1\), let
\[
 \lambda=\alpha a^{p-1}/R^{p-1},\qquad
 \mu=\beta b^{p-1}/R^{p-1}.
\]
Hölder's inequality for two positive terms gives
\[
 \lambda h_X(v)+\mu h_Y(v)
        \le (\alpha h_X(v)^p+\beta h_Y(v)^p)^{1/p}
\]
in every direction \(v\in E\), because
\(\big(\alpha(a/R)^p+\beta(b/R)^p\big)^{(p-1)/p}=1\).
The ordinary Brunn–Minkowski inequality followed by inclusion therefore gives
\[
 |\alpha\cdot X+_p\beta\cdot Y|_m^{1/m}
 \ge |\lambda X+\mu Y|_m^{1/m}\ge\lambda a+\mu b=R.            \tag{9}
\]
If equality holds, the full-dimensional nested convex bodies in the first inclusion have equal volume and hence coincide. Their support functions coincide. Strict Hölder equality in every direction now forces \(h_X(v)/a=h_Y(v)/b\) (all nonzero-direction supports are strictly positive), so \(X,Y\) are positive origin dilates. The converse is immediate. For \(p=1\), (9) is the classical Brunn–Minkowski inequality with \(\lambda=\alpha,\mu=\beta\); its equality case is homothety up to translation, including intervals when \(m=1\).

Apply (9) to \(X=K\cap E,\ Y=L\cap E\), use (8), and raise to \(p\). We obtain the pointwise comparison
\[
 s_M(E)^{p/m}\ge
       \alpha s_K(E)^{p/m}+\beta s_L(E)^{p/m} .              \tag{10}
\]
When \(p>1\), equality for a given plane implies both that its section summands are positive origin dilates and that its inclusion (8) is an equality of sets. The latter follows from equality of their \(m\)-volumes and positivity of these volumes. At \(p=1\), equality still implies equality in (8) and the classical homothety case of (9).

## 3. The correct outer power mean, including negative indices

For a positive continuous function \(f\) on the Grassmannian, write
\[
 P_r(f)=
 \begin{cases}
 (\int f^r)^{1/r},&r\ne0,\\
 e^{\int\log f},&r=0 .
 \end{cases}
\]
If \(r\le1\), this is a positively homogeneous, monotonically increasing and superadditive functional on positive functions. Here is a direct proof of superadditivity, including the change of inequality direction at negative \(r\). Set \(a_0=P_r(f), b_0=P_r(g)\), and normalize \(F=f/a_0, G=g/b_0\). For \(R=\alpha a_0+\beta b_0\), the function \((\alpha f+\beta g)/R\) is the convex combination \(\theta F+(1-\theta)G\) with \(\theta=\alpha a_0/R\in(0,1)\). If \(0<r<1\), concavity of \(x^r\) gives \(\int(\theta F+(1-\theta)G)^r\ge1\); if \(r<0\), convexity of \(x^r\) gives the integral at most 1, and the final power \(1/r\) reverses the inequality. At \(r=0\), concavity of \(\log\) gives mean logarithm at least zero. At \(r=1\), ordinary linearity gives equality. Thus
\[
 P_r(\alpha f+\beta g)\ge\alpha P_r(f)+\beta P_r(g),\quad r\le1.
 \tag{11}
\]
At every \(r<1\), equality in (11) holds if and only if \(F=G\) almost everywhere, by strict convexity or concavity of the scalar function used. For \(r=1\), there is no such restriction. Also \(P_r\) is strictly increasing under a pointwise increase that is strict on a set of positive probability, for every finite real \(r\), including negative \(r\).

Set \(r=mq/p\le1,\ f(E)=s_K(E)^{p/m},\ g(E)=s_L(E)^{p/m}\). Direct substitution into (3) gives \(\mathcal F_{p,q}(K)=P_r(f)\), including \(r=0\). Apply monotonicity and (11) to (10), proving (4). All functions of the planes here are continuous: the central section volume is the polar integral of a continuous radial \(m\)-th power over the section sphere, and it varies continuously under rotations. A strict continuous inequality on even one plane holds on an open set of positive Haar probability. Thus if equality holds in (4), equality holds in (10) at every plane; and if \(r<1\) there is also a constant positive ratio between \(s_K^{p/m},s_L^{p/m}\).

For \(q>0\) and sets containing the origin but without the interior condition, approximate \(K,L\) by \(K+\epsilon B,L+\epsilon B\) with \(\epsilon\downarrow0\). These approximations are decreasing, and the support formula (2) shows their Firey sums also decrease with uniform support limit the sum of the limiting sets. Sections are nested compact sets whose volumes converge to those of the limiting sections by continuity from above (including zero volumes). The section powers \(q>0\) are uniformly bounded, so dominated convergence proves (4) in this case. No extension of the equality classification to this boundary regime is needed.

## 4. Exact equality for \(p>1\), including the critical endpoint

Suppose first \(p>1,m\ge2\). Equality in (10) at every plane implies that on each plane \(K\cap E=t_E(L\cap E)\) for a positive number \(t_E\). Any two unit directions lie in one \(m\)-plane through the origin (if linearly dependent, extend their common line to such a plane). Hence \(\rho_K(u)/\rho_L(u)=\rho_K(v)/\rho_L(v)\) for every pair \(u,v\). The bodies are positive origin dilates. This argument works equally when \(r=1\); it does not require the strictness of the outer inequality.

For \(m=1\), the equality in (8) has an additional useful consequence, even when \(p=1\). For the line through unit direction \(u\), its section intervals have endpoints \(-\rho_K(-u),\rho_K(u)\) and \(-\rho_L(-u),\rho_L(u)\). Formula (2) in dimension one gives the endpoints of their Firey interval sum explicitly. The equality of sets in (8) therefore implies
\[
 \rho_M(u)^p=\alpha\rho_K(u)^p+\beta\rho_L(u)^p
 \quad\text{for every }u .                                  \tag{12}
\]
Fix \(u\) and take any unit supporting normal \(v\) of \(M\) at the point \(\rho_M(u)u\) on its boundary. Since \(M\) contains an origin ball, \(h_M(v)=\rho_M(u)(u\cdot v)>0\), in particular \(u\cdot v>0\). Using the two radial points as competitors for the support values of \(K,L\), and then (12), gives
\[
\begin{split}
 h_M(v)&=(\alpha h_K(v)^p+\beta h_L(v)^p)^{1/p}\\
 &\ge(\alpha(\rho_K(u)u\cdot v)^p+
         \beta(\rho_L(u)u\cdot v)^p)^{1/p}\\
 &=\rho_M(u)u\cdot v=h_M(v).
\end{split}
\]
Consequently equality holds separately for both support values, because the two coefficients and the radial support competitors are strictly positive. Thus the radial boundary points of \(K,L\) in the direction \(u\) have at least one common unit outer normal.

For completeness, on a sphere direction \(u\) at which both radial functions are differentiable, this common normal determines their logarithmic spherical derivatives. The homogeneous gauge of \(K\) equals \(h_{K^\circ}\) and is Lipschitz, as \(K\) contains an origin ball; its restriction is \(1/\rho_K\). At a differentiability direction the gradient of this homogeneous function is the unique supporting polar point. Explicitly, for the common normal \(v\), that point is \(v/h_K(v)=v/(\rho_K(u)u\cdot v)\). It has tangent component \(P_{u^\perp}v/(\rho_K(u)u\cdot v)\). Therefore
\[
 \nabla_S\log\rho_K(u)=-\frac{P_{u^\perp}v}{u\cdot v}
                      =\nabla_S\log\rho_L(u).
\]
Equivalently one can derive this by differentiating the orthogonality of the supporting normal to radial graph tangents. The two radial functions and their logarithms are Lipschitz on the sphere, since they are reciprocals of bounded positive support functions. They are differentiable almost everywhere. Their difference of logarithms has zero weak tangential gradient almost everywhere, so is constant on the connected sphere \(S^{n-1}\) (standard local Sobolev constancy, for example mollify in connected Euclidean charts and use overlapping charts). This proves positive origin dilation when \(m=1\), even in the critical case \(r=1\), and for \(p=1\) as well.

Finally if \(p=1,m\ge2\) and both bodies are origin-symmetric, their central section homothety case of ordinary Brunn–Minkowski is necessarily a centered dilation, since each full-dimensional bounded centrally symmetric section has unique center. The first argument above then applies. Conversely if \(K,L\) are origin dilates, equality holds directly in (4) in every parameter case by degree-\(p\) homogeneity and (2). This proves all asserted equality cases.

## 5. Differentiation, logarithmic strengthening and uniqueness

We use the exact source first variation for origin-interior convex bodies, Equations (13)–(14), with the measure notation (16)–(17). For \(p\ge1\), let \(K_t=K+_p t\cdot L\), \(t\ge0\). The formula is
\[
 \frac{d}{dt}\Big|_{t=0+}\Psi_q(K_t)=
 \begin{cases}
 \dfrac q p\int h_L^p\,d\mu_{p,q}(K), &q\ne0,\\[2mm]
 \dfrac1p\int h_L^p\,d\mu_{p,0}(K), &q=0 .
 \end{cases}                                                \tag{13}
\]
The minor index typo in the source's printed zero-case equation does not affect this convention: the measure is its explicit definition (16) with section exponent \(-1\) and support multiplier \(h_K^{-p}\) from (17). All support and section functions are bounded away from zero in the current regime. Its mass identity, either by the dual Radon formula or by taking \(L=K\) in (13) and differentiating \((1+t)^{1/p}K\), is
\[
 \int h_K^p\,d\mu_{p,q}(K)=
 \begin{cases}
 m\Psi_q(K), &q\ne0,\\
 m, &q=0 .
 \end{cases}                                                \tag{14}
\]
Also \(\mu_{p,q}(cK)=c^{mq-p}\mu_{p,q}(K)\), including \(q=0\) with degree \(-p\), by (16): the factors have respective degrees \(1-p,m-n,m(q-1),n-1\) under scaling of boundary points and their areas.

By (4), \(\mathcal F_{p,q}(K_t)\ge\mathcal F_{p,q}(K)+t\mathcal F_{p,q}(L)\). Differentiate at zero and apply (13) with the chain rule. The derivative is
\[
 \frac{d}{dt}\Big|_{0+}\mathcal F_{p,q}(K_t)
 =\begin{cases}
 \dfrac1m\Psi_q(K)^{p/(mq)-1}\int h_L^p\,d\mu_{p,q}(K),&q\ne0,\\[2mm]
 \dfrac1m e^{p\Psi_0(K)/m}\int h_L^p\,d\mu_{p,0}(K),&q=0 .
 \end{cases}
\]
This yields (6) and (7) without reversing any sign incorrectly for negative \(q\): the two negative factors \(q/p\) and \(p/(mq)\) cancel. For the linear log version (compare source Equation (26)), \(m e^{p d/m}\ge m+pd\) with equality only at \(d=0\), where \(d=\Psi_0(L)-\Psi_0(K)\).

To check equality in the differentiated conclusions, the scalar function \(t\mapsto\mathcal F_{p,q}(K_t)\) is concave for \(t\ge0\). Indeed the convex interpolation of two support \(p\)-th powers along this path is the support \(p\)-th power at the interpolated parameter; (4) applies exactly to that interpolation. Consequently this function lies below its right tangent at zero. If equality holds in (6) or (7), that tangent has slope \(\mathcal F_{p,q}(L)\), the same as the superadditive lower bound. The function therefore equals its lower affine bound identically. Taking \(t=1\) and using the equality classification of Theorem A in the asserted parameter cases proves that \(K,L\) must be dilates. The converse follows by direct differentiation. For (5) and the linear logarithmic form, equality further imposes \(\Psi_0(L)=\Psi_0(K)\), which forces the dilation factor to be 1.

Finally suppose \(\mu_{p,q}(K)=\mu_{p,q}(L)\), in one of the equality-classified cases of Theorem A, and \(q\ne0\). Then (14) gives \(\int h_L^p\,d\mu_{p,q}(K)=m\Psi_q(L)\). Apply (6) and its swap to get
\[
 \Psi_q(L)^{1-p/(mq)}\ge \Psi_q(K)^{1-p/(mq)}
       \quad\text{and the reverse inequality}.
\]
If \(p\ne mq\), the exponent is nonzero, so \(\Psi_q(K)=\Psi_q(L)\). Then equality in (6) gives dilation, and the equality of positive section moments (homogeneity degree \(mq\ne0\)) forces identity. If \(p=mq\), both tangent inequalities already equalities by (14), so again dilation follows. By the degree-zero measure scaling noted above every positive dilation has the same measure in this critical case. If \(q=0\), (14) gives the constant mass identity
\(\int h_L^p\,d\mu_{p,0}(K)=m\).
Equation (7) and its swap force equality of the logarithmic section averages, then equality in (7) gives dilation, and scaling of \(\Psi_0\) by \(m\log c\) gives \(K=L\). These arguments prove the claims of Theorem B.

## Prior scope

K. J. Böröczky, J. Liu and R. You, [*The \(L_p\) centro-sectional Minkowski problem*](https://arxiv.org/html/2606.25405v1), arXiv:2606.25405v1, Theorems 1.2 and 1.3, Equations (23)–(26) and Section 7, prove the nonsymmetric inequality and uniqueness when \(p>\max\{m,mq\}\), the stated logarithmic inequalities, and stronger symmetric-subclass conclusions (Theorem 7.10 and Theorem 1.5, credited). Their variation measure and its homogeneity are prior, and are used directly in (13)–(14). Their boundary-origin existence/uniqueness analysis is a separate matter and is not replaced. Our contribution is the direct sectionwise Firey inclusion (8), applying the classical Firey/Brunn–Minkowski inequality in the individual sections before taking the outer power mean, which extends the sufficient interior-origin nonsymmetric range. The zero-index exponential inequality is the natural continuous power-mean limit; the weak linear log comparison alone is not a new statement. The elementary proof (9) is included to make the exact origin-dilation condition explicit. No claim that the new sufficient threshold is optimal is made.

Current-source and internal verification: the original Böröczky–Liu–You arXiv:2606.25405v1 Theorems 1.2 and 1.3 and Equations (13)–(17), (20), (23)–(26), including their separate even-class Theorem 7.10, were directly checked. Canonical broad alias screening passed. Fresh focused direct searches and live WRS/AIRR screening at 08:12 UTC on January 2, 2027 (14,045 and 5,366 records respectively) returned no exact nonsymmetric sectionwise Firey extension or strengthened zero-index comparison in this scope. Four independent mathematical cold reconstructions (director and three reviewers) checked the complete 19,275-byte proof core, including the negative outer powers, strict origin-dilation and the critical line-section case, exact log derivative and uniqueness. These are internal mathematical checks, not external peer review or a machine-checked proof.
