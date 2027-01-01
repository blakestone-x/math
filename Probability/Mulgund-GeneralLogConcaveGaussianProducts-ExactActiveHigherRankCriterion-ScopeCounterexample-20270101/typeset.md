# Gaussian product comparison for arbitrary log-concave factors: exact full-rank active covariance-deficit criterion and a sharp scope boundary

Blake Stone — January 1, 2027

This is a short addendum to the companion *A local-to-global theorem for products of monotone log-concave Gaussian factors under arbitrary covariance floors*. Here the factors need not be monotone, and may have zero or signed Gaussian first moments. We obtain an exact criterion throughout the higher-rank range, and show that deleting monotonicity from the complete rank-one-complement classification would be false.

## 1. Result

Let \(g_1,\ldots,g_m\) be bounded nonnegative measurable log-concave functions on \(\mathbb R\), with \(p_i=\mathbb Eg_i(Z)>0\) for \(Z\sim N(0,1)\). Constants are allowed. Define
\[
 a_i=-\mathbb E[Zg_i(Z)]/p_i,\quad
 P_R=\mathbb E_{X\sim N(0,R)}\prod_i g_i(X_i),\quad P_I=\prod_i p_i .
\]
Let \(0\preceq B\preceq I\), \(Q=I-B\), and consider every correlation matrix \(R\succeq B\). Let \(S=\{i:a_i\ne0\}\) be the active set. Write
\(\ell_i=|a_i|\sqrt{Q_{ii}}\) and \(\delta=(2\max_i\ell_i-\sum_i\ell_i)_+\).

**Theorem.**

(a) If \(Qa=0\), then \(P_R\ge P_I\) for every such \(R\), including singular ones.

(b) If \(\operatorname{rank}Q_{SS}\ge2\), then \(P_R\ge P_I\) for every such \(R\) **if and only if** \(Qa=0\). If \(Qa\ne0\), there are strictly violating positive definite correlations arbitrarily close to \(I\). In particular when every \(a_i\ne0\), this is the complete classification for \(\operatorname{rank}(I-B)\ge2\).

(c) Without monotonicity the full first-order criterion \(a^{\mathsf T}Qa=\delta^2\) is not sufficient in general: the failure already occurs for \(m=2\), rank-one \(Q\), and compact interval indicators with strictly negative first moments.

No strictness of the affirmative inequality or classification of the remaining rank-one active-block cases is claimed. The case \(a=0\) belongs to (a).

## 2. Centering potential on the exact interval

Fix one factor \(g\) with mass \(p>0\). Its essential positive support is an interval with endpoints \(l<u\) in the extended reals. It has nonempty interior because the Gaussian mass is positive. Let \(a=-\mathbb E[Zg(Z)]/p\). Its weighted Gaussian mean is strictly between \(l\) and \(u\) (with infinite endpoints interpreted ordinarily), so \(a\) belongs to the open interval
\[
 {\cal D}=(-u,-l).
\]
For \(s\in\mathbb R\) put \(L(s)=\log\mathbb Eg(Z-s)\). Gaussian convolution gives a finite smooth function, concave by Prékopa. For each \(s\), if \(\mathbb E_s\) is the normalized law with density \(g(x-s)\varphi(x)\), differentiation after translation gives \(L'(s)=-\mathbb E_s X\), \(1+L''(s)=\operatorname{Var}_s X>0\). In particular \(L'(0)=a\), of any sign.

For \(b\in{\cal D}\) define
\[
 {\cal F}(b)=\min_{\alpha\in\mathbb R}
    \log\int e^{\alpha x}g(x-b)\,d\gamma(x)
 =\min_\alpha\{\alpha^2/2+L(b-\alpha)\}.
\]
The shifted support meets both open half-lines in intervals of positive mass, giving coercivity of this integral as \(\alpha\to\pm\infty\) by restricting to one strictly signed interval for each direction. The logarithmic objective is strictly convex in \(\alpha\) because its second derivative is the variance under its normalized positive tilted density. Its unique minimizer satisfies
\(\alpha=L'(b-\alpha)\); by the implicit function theorem it is smooth, and the envelope derivative gives \({\cal F}'(b)=\alpha\). Neither derivative need have a predetermined sign. By the trial \(\alpha=0\), \({\cal F}\le \log\|g\|_\infty\). The infimum of concave functions of \(b\) is concave, and at \(b=a\), the minimizing \(\alpha=a\) gives
\[
 {\cal F}(a)=\log p+a^2/2.
\]

At a finite left endpoint \(b=-u\), \(g(x-b)\) vanishes for almost every \(x>0\). Thus at this boundary the fixed-tilt integral tends to zero as \(\alpha\to+\infty\), by dominated convergence on \(x\le0\). Its continuity for fixed \(\alpha\) as a function of \(b\) follows from its Gaussian completion-of-square expression. Taking an arbitrary sufficiently large fixed positive \(\alpha\) and approaching the boundary proves \({\cal F}(b)\to-\infty\). At a finite right endpoint \(b=-l\), the same proof uses \(x\ge0\) and \(\alpha\to-\infty\). Infinite endpoints need no boundary condition.

The stationarily tilted factor \(f(x)=e^{\alpha x}g(x-b)\) is log-concave, has positive Gaussian mass and zero first moment. It is bounded: on each compact interval this follows from boundedness of \(g\) and the exponential. If it were unbounded on the right, concavity of \(\log f\) on the interior of its support would preclude any pair of positive interior points with strictly decreasing values, since the secant slope would then bound \(\log f\) above by a decreasing affine function thereafter. The support must extend to \(+\infty\) in this case; hence \(f\) would be nondecreasing almost everywhere, including its zero part to the left. It would be nonconstant, and its first Gaussian moment strictly positive by the independent-copy covariance identity. This use of the identity is justified by the bound \(f\le\|g\|_\infty e^{\alpha x}\), which makes the absolute Gaussian moments finite. The contradiction excludes unboundedness on the right. The reflected argument excludes unboundedness on the left, so the centered factor meets the boundedness assumption in Mulgund's Lemma 4.1. None of this argument assumes monotonicity of \(g\).

## 3. Exact trial equality suffices

Factor any admissible \(R=B+T\) as \(CC^{\mathsf T}\) with \(C=[B^{1/2}\ V]\), \(VV^{\mathsf T}=T\succeq0\). Assume \(Qa=0\); take \(y_0=(B^{1/2}a,0)\). Then
\[
 Cy_0=Ba=a,\qquad \|y_0\|^2=a^{\mathsf T}Ba=\|a\|^2.
\]
For the individual potentials above maximize \(J(y)=\sum_i{\cal F}_i((Cy)_i)-\|y\|^2/2\) on the open set \((Cy)_i\in{\cal D}_i\). The trial lies there exactly, with \(J(y_0)=\log P_I\). The upper bounded potentials, quadratic coercivity and both finite boundary divergences give a maximizer \(y_*\) in the domain. At stationarity \(y_*=C^{\mathsf T}\alpha\), \(b=Cy_*=R\alpha\), with \(\alpha_i={\cal F}_i'(b_i)\). The previous section verifies that \(e^{\alpha_i x}g_i(x-b_i)\) are bounded nonnegative log-concave centered factors of masses \(\exp{\cal F}_i(b_i)\).

Apply the established centered Gaussian product inequality (Mulgund, arXiv:2607.14087v4, Lemma 4.1; the centered forward–reverse Brascamp–Lieb input cited there), valid for arbitrary correlation matrices including singular ones. Gaussian exponential tilting gives
\[
 e^{\alpha^{\mathsf T}R\alpha/2}P_R
 \ge \exp\left(\sum_i{\cal F}_i(b_i)\right).
\]
Thus \(P_R\ge\exp J(y_*)\ge\exp J(y_0)=P_I\), proving (a). This argument uses exact equality of the trial coordinates, not coordinatewise monotonicity.

## 4. Active-block necessity and sharp failure of unrestricted equivalence

The same density derivative as in the preceding companion, valid by boundedness alone, is
\[
 \left.\frac d{ds}P_{I+s(T-Q)}\right|_{s=0}
   =\frac{P_I}{2}(a^{\mathsf T}Ta-a^{\mathsf T}Qa).
\]
Here \(T\succeq0\) has prescribed diagonal \(Q_{ii}\). The Gram resultant minimum is \(\delta^2\), including signed and zero \(a_i\): the active vectors \(a_i t_i\) have lengths \(|a_i|\sqrt{Q_{ii}}\), and inactive Gram vectors can be assigned arbitrary directions of their prescribed lengths without affecting the sum. The number of dimensions needed is at most \(m\); in \(m=1\) the assertion is immediate. The minimum and equality in the reverse triangle inequality are exactly the elementary polygon argument of the monotone companion.

Consequently universality always requires \(a^{\mathsf T}Qa=\delta^2\); otherwise a minimizer yields strictly violating correlations arbitrarily close to independence. If \(\delta=0\), equality implies \(Qa=0\) by positive semidefiniteness. If \(\delta>0\), attaining the minimum forces every nonzero active Gram vector of \(Q\) collinear: all but the unique dominant active vector must be antiparallel after weighting by the signed \(a_i\). An active coordinate with zero diagonal has zero Gram vector. Therefore \(\operatorname{rank}Q_{SS}=1\). Under the hypothesis in (b), this is impossible. Necessity of \(Qa=0\) and sufficiency (a) prove (b), with the claimed strict-failure conclusion.

Finally take \(m=2\), \(B=J_2/2\) where \(J_2\) is the all-ones matrix, and let \(g_1={\bf1}_{[-4,-3]}\), \(g_2={\bf1}_{[-2,-1]}\). Both factors are bounded log-concave with positive masses and strictly negative weighted Gaussian means, so \(a_i>0\). Here
\[
 Q=\frac12\begin{pmatrix}1&-1\\-1&1\end{pmatrix},\qquad
 a^{\mathsf T}Qa=(a_1-a_2)^2/2=\delta^2 .
\]
Thus all local covariance derivatives are nonnegative at independence. The rank-one correlation \(R=J_2\succeq B\) is admissible; it makes \(X_1=X_2\) almost surely, and the disjoint intervals give \(P_R=0<P_I\). This proves (c) and shows exactly why monotonicity was essential for the full local-to-global theorem in the rank-one-complement exception. Continuity even gives positive definite counterexamples sufficiently near that rank-one correlation, though not necessarily arbitrarily near independence.

## Sources

The classical centered Gaussian product inequality is an input, in A. Mulgund, *Stochastic Domination of Gaussian Maxima: A Resolution of the Weak Simplex Conjecture*, arXiv:2607.14087v4, Lemma 4.1, https://arxiv.org/html/2607.14087v4 . Its one-dimensional orthant potential and Gaussian variational argument (Proposition 5.3 and §5.3) and the centered forward–reverse Brascamp–Lieb antecedent of Milman–Nakamura–Tsuji are explicitly credited. The companion monotone-log-concave theorem extends the potential and provides the Gram classification. The present short addendum removes monotonicity from the zero-deficit-direction regime, combines this with the exact active-block necessity, and records the counterexample delimiting the full functional classification. It makes no new priority claim for the centered inequality itself.