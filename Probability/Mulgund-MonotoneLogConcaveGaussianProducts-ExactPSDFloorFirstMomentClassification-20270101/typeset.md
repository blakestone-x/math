# A local-to-global theorem for products of monotone log-concave Gaussian factors under arbitrary covariance floors

Blake Stone — January 1, 2027

## Abstract

For arbitrary bounded nonnegative nonconstant nonincreasing log-concave functions \(g_i:\mathbb R\to[0,\infty)\) of positive standard Gaussian mass, and any positive-semidefinite floor \(0\preceq B\preceq I\), we classify exactly when every correlation matrix \(R\succeq B\) satisfies \(\mathbb E_R\prod_i g_i(X_i)\ge\prod_i\mathbb Eg_i(Z)\). The complete criterion depends only on the Gaussian-normalized first moments \(a_i=-\mathbb E[Zg_i(Z)]/\mathbb Eg_i(Z)>0\). Writing \(Q=I-B\) and \(\ell_i=a_i\sqrt{Q_{ii}}\), the inequality is universal exactly when \(a^{\mathsf T}Qa=(2\max_i\ell_i-\sum_i\ell_i)_+^2\), equivalently when \(Qa=0\) or \(Q\) is a rank-one matrix with one strictly dominant signed weighted coordinate. Failure gives strict counterexamples arbitrarily near independence. Thus the local first-variation test completely determines global validity for this entire functional class, including lower orthants, soft thresholds, decreasing exponential plateaus and logistic sigmoid factors. The proof uses the established centered Gaussian product inequality together with a new general one-dimensional centering potential and the exact Gram geometry of our preceding orthant companion.

## 1. The theorem

Throughout \(Z\sim N(0,1)\), \(\gamma\) is its law, and \(m\ge1\). Each \(g_i\) is bounded, measurable, nonnegative, log-concave, nonincreasing and nonconstant modulo Lebesgue-null sets; its Gaussian mass \(p_i=\int g_i\,d\gamma\) is positive. Log-concavity is understood in the extended-valued convention \(\log0=-\infty\). One may freely choose the usual log-concave representative at a support endpoint, because every coordinate of every correlation matrix has a continuous standard Gaussian distribution. Define
\[
 P_R=\mathbb E_{X\sim N(0,R)}\prod_{i=1}^m g_i(X_i),\qquad
 a_i=-\frac{\int xg_i(x)\,d\gamma(x)}{p_i}.
\]
All \(a_i>0\): with independent standard Gaussians \(Z,Z'\),
\[
 2\mathbb E[Zg_i(Z)]=\mathbb E[(Z-Z')(g_i(Z)-g_i(Z'))]<0.
\]
The integrand is nonpositive and is negative on a set of positive product measure because the factor is nonconstant and nonincreasing.

Let \(0\preceq B\preceq I\), \(Q=I-B\), \(q_i=Q_{ii}\), and \({\cal C}(B)=\{R=R^{\mathsf T}:R\succeq B,\ R_{ii}=1\}\). Put \(\ell_i=a_i\sqrt{q_i}\) and \(\delta=(2\max_i\ell_i-\sum_i\ell_i)_+\).

**Theorem.** The following are equivalent:

1. \(P_R\ge P_I=\prod_i p_i\) for every \(R\in{\cal C}(B)\).
2. Every admissible covariance segment from independence has nonnegative derivative there: \(\frac d{ds}P_{(1-s)I+sR}|_{s=0}\ge0\) for all \(R\in{\cal C}(B)\).
3. \(a^{\mathsf T}Qa=\delta^2\).
4. Either \(Qa=0\), or \(Q=vv^{\mathsf T}\ne0\) has rank one and, after optionally changing the sign of \(v\), there exists \(i_0\) such that
\[
 v_{i_0}>0,\qquad v_j\le0\ (j\ne i_0),\qquad
 a_{i_0}v_{i_0}>\sum_{j\ne i_0}a_j|v_j|.
\]

Zero entries in \(v\) are allowed. The zero-sum case belongs to \(Qa=0\). If the conditions fail, there are positive definite admissible correlations arbitrarily close to independence with \(P_R<P_I\). The positive conclusion includes singular correlations. No assertion of strictness in all affirmative cases is required or made here.

For instance \(g_i(x)={\bf1}_{x\le t_i}\) gives \(a_i=\varphi(t_i)/\Phi(t_i)\) and recovers the preceding exact orthant classification. The same numerical test applies to soft lower thresholds such as \(g_i(x)=(1+\exp(\lambda_i(x-t_i)))^{-1}\), \(\lambda_i>0\), and to \(g_i(x)=\exp(-\lambda_i(x-t_i)_+)\). It also covers cutoffs multiplied by decreasing log-concave tails, subject to the stated boundedness and nonconstancy. If \(B=uu^{\mathsf T}\) for a unit vector \(u\) and \(m\ge3\), the universal condition is simply \(a\in\operatorname{span}(u)\); in particular for the uniform floor \(J/m\) it is equality of the normalized negative first moments, not equality of the factor shapes.

## 2. Independence derivative and exact Gram criterion

Write every admissible correlation as \(R=B+T\) with \(T\succeq0\) and \(T_{ii}=q_i\). The baseline independence is \(T=Q\). For any symmetric zero-diagonal direction \(A\), differentiation of the Gaussian density in a neighborhood of \(I\) gives
\[
 \left.\frac d{ds}P_{I+sA}\right|_{s=0}
 =\frac{P_I}{2}a^{\mathsf T}Aa.
\]
Indeed the density derivative is \(\tfrac12(x^{\mathsf T}Ax-\mathrm{tr}A)\prod_i\varphi(x_i)\), and boundedness of all factors gives integrable domination uniformly in a small positive-definite neighborhood. The diagonal terms vanish and independence factors the off-diagonal integrals into the two negative first moments and the remaining masses. Consequently the derivative toward \(R=B+T\) equals \(P_I(a^{\mathsf T}Ta-a^{\mathsf T}Qa)/2\).

For a Gram representation \(T_{ij}=\langle t_i,t_j\rangle\) with row lengths \(\sqrt{q_i}\),
\[
 a^{\mathsf T}Ta=\left\|\sum_i a_it_i\right\|^2 .
\]
The attainable magnitudes of the sum of vectors of prescribed lengths \(\ell_i\) form the interval \([\delta,\sum_i\ell_i]\). This elementary polygon statement follows by induction: adding length \(s\) to an attainable interval \([L,H]\) gives the connected union of intervals \([|x-s|,x+s]\) over \(x\in[L,H]\), with upper endpoint \(H+s\) and lower endpoint the distance from \(s\) to \([L,H]\). The formula follows from this recursion; planar realizations suffice for \(m\ge2\), and \(m=1\) is immediate. Thus the minimum squared resultant is \(\delta^2\). When \(\delta=0\), equality for \(Q\) means \(Qa=0\). When \(\delta>0\), equality in the two triangle inequalities for the unique dominant length forces all other nonzero Gram vectors collinear and antiparallel to the dominant vector. This is exactly (4); conversely such a rank-one pattern attains the minimum. These arguments include zero lengths.

Therefore (2), (3), and (4) are equivalent, and (1) implies (2). Failure of (3) gives a minimizing \(T\) with strictly negative derivative along \(I+s(T-Q)\). This segment is admissible and positive definite for \(0\le s<1\), proving strict failure arbitrarily near \(I\).

It remains to prove global sufficiency from the same first-order test.

## 3. The general one-dimensional centering potential

Fix one factor \(g\) of the stated class, let \(p=\mathbb Eg(Z)>0\), \(a=-\mathbb E[Zg(Z)]/p>0\), and let \(u=\sup\{x:g(x)>0\}\in\mathbb R\cup\{+\infty\}\) using essential support. Since \(g\) is nonincreasing, its essential support is the half-line extending to \(u\), or all of \(\mathbb R\). In the finite \(u\) case its normalized Gaussian weighted mean \(\mathbb E[Zg(Z)]/p\) is strictly less than \(u\), hence \(a>-u\).

Define the smooth function \(L(s)=\log\int g(x-s)\,d\gamma(x)\) on all real \(s\). Its integral is positive by the support and Gaussian density. Differentiation after substituting \(z=x-s\) is justified by boundedness and Gaussian decay, locally uniformly in \(s\). It gives
\[
 L'(s)=-\mathbb E_s X,\qquad
 1+L''(s)=\operatorname{Var}_s(X)>0,
\]
where \(\mathbb E_s\) denotes the law with density proportional to \(g(x-s)\varphi(x)\). The first derivative is strictly positive by the same independent-copy monotonicity argument in §1 applied to the shifted factor. Prékopa's theorem gives concavity of \(L\): the Gaussian density times \(g(x-s)\) is jointly log-concave in \((x,s)\), and the marginal integral is log-concave. The ordinary Gaussian convolution justification also handles indicators and discontinuities at the support endpoint, with no derivative of \(g\) being required.

For \(b\) in the open interval \({\cal D}=(-u,\infty)\) (all \(\mathbb R\) if \(u=\infty\)), define
\[
 {\cal F}(b)=\min_{\alpha\in\mathbb R}
      \log\int e^{\alpha x}g(x-b)\,d\gamma(x)
 =\min_\alpha\{\alpha^2/2+L(b-\alpha)\}.
 \tag{1}
\]
The equality is Gaussian completion of the square. Because \(b>-u\), the shifted factor \(g(x-b)\) has positive mass on an interval strictly to the left of zero and on one strictly to the right. These two intervals show that the integral before the logarithm tends to infinity as \(\alpha\to-\infty\) and as \(\alpha\to+\infty\), respectively. Its logarithm is strictly convex in \(\alpha\), with second derivative equal to the strictly positive variance of \(x\) under its normalized tilted mass. Thus a unique finite minimizer \(\alpha(b)\) exists. Its derivative equation and the implicit function theorem give
\[
 \alpha(b)=L'(b-\alpha(b))>0,\qquad
 {\cal F}'(b)=L'(b-\alpha(b))=\alpha(b)>0.
 \tag{2}
\]
The latter uses the envelope derivative, with the minimizer smooth because the second derivative in \(\alpha\) is positive. At \(b=a=L'(0)\), the minimizer is \(\alpha=a\), so
\[
 {\cal F}(a)=\log p+a^2/2. \tag{3}
\]
The finite function \({\cal F}\) is concave because it is the infimum of the concave functions \(b\mapsto\alpha^2/2+L(b-\alpha)\); the hypograph of an infimum is an intersection of convex hypographs. It is bounded above by \(\log\|g\|_\infty\) by the trial \(\alpha=0\).

If \(u\) is finite, then \({\cal F}(b)\to-\infty\) as \(b\downarrow-u\). For each fixed \(\alpha>0\) the mass inside (1) is continuous in \(b\), by its completion-of-square formula. At \(b=-u\) the shifted factor vanishes for almost every \(x>0\); dominated convergence on \(x\le0\) gives \(\int e^{\alpha x}g(x+u)\,d\gamma(x)\to0\) as \(\alpha\to+\infty\). Choosing such a fixed \(\alpha\) arbitrarily large and then \(b\) close to the boundary proves the stated divergence using the upper bound in (1).

The optimizing function \(f_b(x)=e^{\alpha(b)x}g(x-b)\) is nonnegative and log-concave, has Gaussian mass \(\exp {\cal F}(b)>0\), and its first Gaussian moment is zero by stationarity in \(\alpha\). It is also bounded up to an immaterial endpoint representative. To prove this, \(\alpha(b)>0\) and boundedness of \(g\) give \(f_b(x)\to0\) on the left. If its log-concave support ends at a finite right endpoint, the exponential and \(g\) are bounded on the support. Otherwise, if \(\log f_b\) strictly decreases between any two points in its full support, concavity bounds it above thereafter by an affine function with negative slope; together with its left bound and its local boundedness this makes \(f_b\) bounded globally. If no such pair exists, \(f_b\) is nondecreasing, and is nonconstant because it is positive and tends to zero on the left. Its first moment would then be strictly positive by the independent-copy argument. This argument is legitimate even without boundedness, since \(f_b\le \|g\|_\infty e^{\alpha(b)x}\) gives finite absolute Gaussian first moment. It contradicts centering. This proves boundedness and completes all requirements of the centered product input.

## 4. Variational lower bound from a trial vector

We invoke the established centered Gaussian product inequality in the exact form used by Mulgund, arXiv:2607.14087v4, Lemma 4.1, from the centered Gaussian forward–reverse Brascamp–Lieb theorem: if \(X\sim N(0,R)\), \(R\) is any correlation matrix, and \(f_i\) are bounded nonnegative log-concave one-dimensional factors with positive standard Gaussian masses and zero standard Gaussian first moments, then
\[
 \mathbb E\prod_i f_i(X_i)\ge \prod_i\int f_i\,d\gamma.
 \tag{4}
\]
This established theorem, including its singular-covariance form, is an input here. We do not claim a new general Gaussian correlation theorem.

Factor \(R=CC^{\mathsf T}\) with possibly rectangular \(C\). We show that any vector \(y_0\) satisfying
\[
 Cy_0\ge a\ \hbox{coordinatewise},\qquad
 \|y_0\|^2\le\|a\|^2
 \tag{5}
\]
implies \(P_R\ge P_I\). Use the functions \({\cal F}_i\) of §3 and maximize
\[
 J(y)=\sum_i{\cal F}_i((Cy)_i)-\tfrac12\|y\|^2
\]
over the open convex set of \(y\) with \((Cy)_i\in{\cal D}_i\) for every \(i\). By \(a_i\in{\cal D}_i\), monotonicity and (3), the trial belongs to the domain and
\[
 J(y_0)\ge\sum_i{\cal F}_i(a_i)-\tfrac12\|a\|^2=\log P_I.
\]
Every \({\cal F}_i\) is bounded above; the quadratic penalty gives coercivity at infinity, and the boundary divergence of any factor with finite left endpoint gives coercivity toward the finite boundary of the open domain. Consequently the superlevel set at \(J(y_0)\) is nonempty and compact inside the domain; a maximizer \(y_*\) exists there.

Set \(b=Cy_*\), \(\alpha_i={\cal F}_i'(b_i)\). The interior stationarity equation gives \(y_*=C^{\mathsf T}\alpha\), \(b=R\alpha\), \(\|y_*\|^2=\alpha^{\mathsf T}R\alpha\). By §3 all \(f_i(x)=e^{\alpha_i x}g_i(x-b_i)\) satisfy (4). Gaussian exponential tilting, valid also for singular \(R\) by representing \(X=CZ'\) with a standard Gaussian lift, yields
\[
 e^{\alpha^{\mathsf T}R\alpha/2}P_R
   =\mathbb E_R\left[e^{\alpha^{\mathsf T}X}\prod_i g_i(X_i-b_i)\right]
   \ge\exp\left(\sum_i{\cal F}_i(b_i)\right).
\]
It follows that \(P_R\ge \exp J(y_*)\ge\exp J(y_0)\ge P_I\), establishing the trial criterion.

## 5. The exact Gram geometry supplies every required trial

Assume condition (4) of the theorem in §1. Fix arbitrary \(R=B+T\) with \(T=VV^{\mathsf T}\) as in §2. Take \(C=[B^{1/2}\ \ V]\), \(y_0=(B^{1/2}a,w)\). If \(Qa=0\), choose \(w=0\); then \(Cy_0=Ba=a\) and \(\|y_0\|^2=a^{\mathsf T}Ba=\|a\|^2\), as required.

Otherwise \(Q=vv^{\mathsf T}\) with a unique dominant index \(i_0\) as described. Put \(A_0=v^{\mathsf T}a>0\). The rows \(V_j\) have \(\|V_j\|=|v_j|\) because \(\mathrm{diag}(T)=\mathrm{diag}(Q)\). Define
\[
 w=(A_0/v_{i_0})V_{i_0}^{\mathsf T}.
\]
Then \(\|w\|^2=A_0^2\), \((Vw)_{i_0}=A_0v_{i_0}\), while for \(j\ne i_0\) the Cauchy–Schwarz bound gives \((Vw)_j\ge-A_0|v_j|=A_0v_j\). This includes zero rows. Thus \(Cy_0\ge Ba+A_0v=a\), and
\[
 \|y_0\|^2=a^{\mathsf T}Ba+A_0^2=a^{\mathsf T}(B+Q)a=\|a\|^2.
\]
In both cases the trial criterion (5) applies to every admissible covariance. Together with §2 this proves the full theorem.

## 6. Scope, signs, and attribution

The monotone directions may be independently reversed: for nondecreasing rather than nonincreasing \(g_i\), reflect its Gaussian coordinate and conjugate \(B,R,Q\) by the corresponding diagonal sign matrix. The theorem then uses the positive normalized absolute first moments in the reflected coordinates. This is an exact change of variables. Constant factors can be discarded, but this paper does not assert an arbitrary formula for the image of the covariance-floor family after discarding coordinates. It does not classify unrestricted nonmonotone log-concave factors.

The theorem is an extension of the exact orthant companion. Its substantive new ingredient is the one-dimensional centering potential (1) for all bounded monotone log-concave functions, including one-sided support, plateaus, smooth or nonsmooth tails, together with the proof that the stationarily tilted factors satisfy the bounded centered theorem. No strictness for general factors is inferred from a strictness theorem for truncated exponentials.

- A. Mulgund, *Stochastic Domination of Gaussian Maxima: A Resolution of the Weak Simplex Conjecture*, arXiv:2607.14087v4, https://arxiv.org/html/2607.14087v4 . Direct source Lemma 4.1 (centered log-concave factors), Proposition 5.3 and §5.3 (the one-dimensional truncated-exponential potential and its maximizing construction), Appendix B Proposition B.5 (strict truncated-exponential form), and §8 Open Problem 8.3 (the rank-one floor orthant question). These are essential antecedents.
- E. Milman, S. Nakamura, H. Tsuji, centered Gaussian forward–reverse Brascamp–Lieb inequality, in the specialization cited and used by Mulgund Lemma 4.1. The centered product theorem is credited in full; Su et al., arXiv:2608.19093 Lemma 10, is a related strict truncated-exponential antecedent.
- Classical Prékopa marginal log-concavity, Gaussian exponential tilting, and the independence derivative (the orthant case of Plackett, Biometrika 41 (1954), 351–360).
- Companion *A complete local-to-global classification of universal Gaussian lower-orthant thresholds under arbitrary positive-semidefinite covariance lower bounds* (2027), which proves exactly the Gram geometry, trial construction, and strictness for orthants. We reproduce the elementary geometry here for completeness and extend the functional potential.

Raw WRS (14,045 entries), AIRR (5,021 entries) and the existing repository (including the adjacent Kelvin Gaussian convex-intersection work) were screened for the precise source and functional scope. Broad current and historical searches for monotone log-concave Gaussian product inequalities with covariance lower bounds found the classical Gaussian comparison results and the established centered/forward–reverse Brascamp–Lieb machinery, not the stated complete first-moment criterion for arbitrary monotone factors and covariance floors. The direct Mulgund source's orthant and centered-factor inputs, together with our immediate orthant companion, are distinguished explicitly.