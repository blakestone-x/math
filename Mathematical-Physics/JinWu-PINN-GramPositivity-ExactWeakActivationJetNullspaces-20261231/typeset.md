# Exact nullspaces of initialization Gram matrices for differential-collocation neural networks

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Jin and Wu's study of stochastic-gradient methods for two-layer physics-informed neural networks assumes positivity of two population Gram matrices. Their concluding section identifies positivity for a broader class of activation functions as an open theoretical task. We give an exact nullspace and rank characterization for both the output-parameter and hidden-parameter Gram matrices of arbitrary finite point-jet collocation. Every locally weakly differentiable, nonpolynomial activation gives precisely the nullspace forced by linear dependencies between the prescribed collocation functionals, provided the relevant feature moments are finite and the initialized affine ridge parameters have positive density almost everywhere. Polynomial activations give an equally explicit rank criterion using polynomial restrictions. The proof does not require analyticity, derivatives of arbitrarily high order, nonparallel point assumptions, or global growth conditions beyond feature integrability. A compactly supported convolution in the bias variable, followed by differentiation of the smoothed function in the slope parameter, recovers every polynomial moment of a putative annihilating jet.

## 1. Source and general finite-collocation model

Bangti Jin and Longjun Wu, *Convergence of Stochastic Gradient Methods for Wide Two-Layer Physics-Informed Neural Networks for the Poisson Equation*, arXiv:2508.21571v2, 4 July 2026, https://arxiv.org/pdf/2508.21571v2, consider a two-layer network with affine ridge activation and the empirical Poisson residual and Dirichlet boundary losses. Their Assumption 2.2, Eqs. (6)–(9), requires both expected initialization Gram matrices \(G_a^\infty,G_w^\infty\) to be positive definite. Appendix A.2, Lemma A.2 treats ReLU cubed and smooth nonpolynomial activations at distinct sample points, referring for the smooth case to the argument in its [55, Lemma 2]. The final §6 explicitly identifies the positivity of the infinite Gram matrix for broader activation classes as a theoretical question.

We use the following abstraction of these exact matrices. Fix an input dimension \(d\geq1\), a maximum jet order \(r\geq0\), and a finite set of points \(x_1,\ldots,x_\ell\in\mathbb{R}^d\), which we may assume distinct by combining identical-point terms. Let there be \(N\) real linear functionals on smooth functions, each a finite combination of derivative evaluations at these points:
\[
 L_j f=\sum_{i=1}^{\ell}\sum_{|\alpha|\leq r}
            c_{ji\alpha}\,\partial^\alpha f(x_i),
 \qquad j=1,\ldots,N.
 \tag{1}
\]
Here \(\alpha\) is a multi-index, the coefficients \(c_{ji\alpha}\in\mathbb{R}\) incorporate all fixed differential-operator coefficients and positive loss scalings, and \(\partial^0 f=f\). The functionals themselves need not be independent. Each can involve one or several points, and distinct functionals may involve the same point and different jet orders. This includes collocation for linear constant- or variable-coefficient differential operators and linear differential boundary conditions.

Let \(\sigma:\mathbb{R}\to\mathbb{R}\) have weak derivatives to order \(r\), locally integrable, i.e. \(\sigma\in W^{r,1}_{\rm loc}(\mathbb{R})\). For affine parameters \(\omega=(v,b)\in\mathbb{R}^d\times\mathbb{R}\) define the real feature
\[
 F_j(v,b)=\sum_{i,\alpha} c_{ji\alpha}\,v^\alpha
                  \sigma^{(|\alpha|)}(v\cdot x_i+b).
 \tag{2}
\]
Derivatives in (2) are their weak derivative representatives, evaluated for almost all parameters. This is the literal chain-rule feature \(L_j[\sigma(v\cdot x+b)]\) when smooth; formula (2) is its definition in the weak setting. Any two representatives of the weak derivative differ only on a Lebesgue-null set of arguments, whose preimage under \((v,b)\mapsto v\cdot x_i+b\) is Lebesgue-null by Fubini. Thus (2) is well defined up to parameter null sets.

Suppose \((V,B)\) has a Lebesgue density positive almost everywhere on \(\mathbb{R}^{d+1}\), and each \(F_j(V,B)\) has finite second moment. The output-parameter infinite Gram matrix is
\[
   (G_a)_{jk}=E[F_j(V,B)F_k(V,B)].
 \tag{3}
\]
If \(\sigma\in W^{r+1,1}_{\rm loc}\), then (2) has locally integrable weak derivatives in all parameters; write \(\nabla F_j\) for their ordinary chain-rule formulas a.e. In particular
\[
 \frac{\partial F_j(v,b)}{\partial b}
     =\sum_{i,\alpha} c_{ji\alpha}\,v^\alpha
                       \sigma^{(|\alpha|+1)}(v\cdot x_i+b).
 \tag{4}
\]
The slope derivatives also have the terms differentiating \(v^\alpha\). For completeness, the weak chain rule can be obtained by approximating each \(\sigma^{(k)}\) locally in \(W^{1,1}\) by smooth functions: their affine compositions and their first derivatives converge locally in \(L^1\) by Fubini in \(b\) and boundedness of \(v\) on compact parameter sets. The polynomial factors and their derivatives are bounded there. This proves the asserted weak derivative formulas.

Assume also that these gradient features have finite second moments. Define the hidden-parameter Gram matrix by
\[
 (G_w)_{jk}=\kappa E[\langle\nabla F_j(V,B),\nabla F_k(V,B)\rangle],
 \quad \kappa>0.
 \tag{5}
\]
The constant \(\kappa=E[A^2]>0\) arises from an independent initialized output coefficient \(A\). Both (3) and (5) are the single-neuron expectation formulas for the network \(m^{-1/2}\sum_{\nu=1}^m A_\nu\sigma(v_\nu\cdot x+b_\nu)\): the output derivatives give \(m^{-1/2}F_j\); hidden derivatives give \(m^{-1/2}A_\nu\nabla F_j\). For independent identically distributed neurons, taking expectation of the empirical Jacobian Gram cancels the \(m^{-1}\) normalization. In the source, \((V,B)\) is standard Gaussian and \(A\) is Rademacher, so \(\kappa=1\). No additional assumption on the distribution of observed PDE forcing or boundary data enters these initialization matrices.

Write \(\mathcal{P}_p\) for the vector space of real polynomials in \(d\) variables of total degree at most \(p\), and write \(L_u=\sum_{j=1}^N u_j L_j\) for \(u\in\mathbb{R}^N\).

**Theorem (exact rank and nullspace).**

(A) Suppose \(\sigma\) does not agree almost everywhere with a polynomial. Then
\[
 \ker G_a=\{u:L_u=0\text{ on }C^\infty(\mathbb{R}^d)\}.
 \tag{6}
\]
With the additional gradient hypotheses of (5),
\[
 \ker G_w=\ker G_a.
 \tag{7}
\]
Thus each Gram matrix is strictly positive definite exactly when the given collocation functionals are linearly independent.

(B) If \(\sigma\) agrees almost everywhere with a nonzero polynomial of exact degree \(p\), then
\[
 \ker G_a=\{u:L_u|_{\mathcal{P}_p}=0\}.
 \tag{8}
\]
If \(p\geq1\), the gradient Gram matrix satisfies \(\ker G_w=\ker G_a\), whereas for \(p=0\) the gradient Gram matrix is zero. If the activation is zero almost everywhere, both Grams are zero. In particular polynomial activations of insufficient degree cannot distinguish independent jets and can never yield rank exceeding \(\dim\mathcal{P}_p=\binom{d+p}{p}\).

Statements (6)–(8) give all null vectors, not merely a sufficient condition for positivity. For data at distinct points as above, the rank in (6) is simply the row rank of the explicit finite matrix of coefficients \(c_{ji\alpha}\). The polynomial rank in (8) is that of the matrix \((L_j x^\eta)_{j,\,|\eta|\leq p}\). The regularity assumptions on \(\sigma\) are only those ensuring the corresponding features and derivatives are defined; finiteness of their second moments is an explicit hypothesis, not an automatic conclusion for arbitrary weak activations. In the source's Gaussian initialization and polynomial-growth class, these moments are finite.

## 2. The bias-convolution lemma

Fix a finite point-jet functional \(L\) of the form (1). Define \(F_L\) as in (2). Since the slopes are bounded on compact parameter sets and each affine argument is a translation of \(b\), Fubini and local integrability of \(\sigma^{(k)}\) give \(F_L\in L^1_{\rm loc}(\mathbb{R}^{d+1})\).

Assume \(F_L(v,b)=0\) for Lebesgue-almost every \((v,b)\). Let \(\psi\in C_c^\infty(\mathbb{R})\) and define the convolution \(\tau=\sigma*\psi\). It is smooth on \(\mathbb{R}\), with derivatives of every order obtained by differentiation of the compact test function; for \(0\leq k\leq r\), weak differentiation also gives \(\tau^{(k)}=\sigma^{(k)}*\psi\). All integrals converge locally because the support of \(\psi\) is compact. Convolution of \(F_L\) in its bias variable alone gives the identity
\[
  (F_L *_b \psi)(v,b)
       =\sum_{i,\alpha} c_{i\alpha}v^\alpha\,
                      \tau^{(|\alpha|)}(v\cdot x_i+b)
       =L[\tau(v\cdot x+b)].
 \tag{9}
\]
For almost every fixed \(v\), \(F_L(v,\cdot)=0\) almost everywhere, so the convolution in (9) vanishes for all \(b\). The right side is continuous jointly in \(v,b\) since \(\tau\) is smooth. The set of such \(v\)'s has full Lebesgue measure and is therefore dense. Hence the right side of (9) in fact vanishes for every \(v,b\). This is the step allowing differentiation at the specific slope \(v=0\), even though the original random features are defined only almost everywhere.

For every multi-index \(\eta\), differentiate this smooth identity in \(v\) and evaluate at \(v=0\). The functional \(L\) commutes with the parameter derivatives, since it is a fixed finite combination of derivatives in the input variable at fixed points, and the joint function is smooth. The slope differentiation of the ridge itself is \(\partial_v^\eta\tau(v\cdot x+b)=x^\eta\tau^{(|\eta|)}(v\cdot x+b)\). Thus
\[
 0= L(x^\eta)\tau^{(|\eta|)}(b)\qquad\text{for every }b\in\mathbb{R}
 \quad\text{and every }\psi\in C_c^\infty.
 \tag{10}
\]
This equation makes no assumption of high classical derivatives of the original activation.

If \(\sigma\) is not a polynomial almost everywhere, no distributional derivative of any order \(k\geq0\) is identically zero. Indeed the vanishing of its \(k\)-th derivative for \(k\geq1\) characterizes distributions that are polynomials of degree less than \(k\) (successively integrate a constant distribution), and the case \(k=0\) is the zero polynomial. For each \(k\), choose a compactly supported smooth test \(\psi\) for which \((\sigma*\psi)^{(k)}(0)\ne0\). Such a test exists because this expression is the pairing of the nonzero distribution \(\sigma^{(k)}\) with the reflected test \(\psi(-\cdot)\). Applying (10) to this test for \(k=|\eta|\) gives \(L(x^\eta)=0\). Therefore \(L\) annihilates every polynomial.

We record why this forces every coefficient of the finite point-jet \(L\) to vanish. At a fixed point \(x_i\), set
\[
 P_i(x)=\prod_{j\ne i}\|x-x_j\|^{2(r+1)} ,
\]
where an empty product is 1. This polynomial is nonzero at \(x_i\), and vanishes to order at least \(2(r+1)\) at every other sample point. For any prescribed real Taylor jet of order \(r\) at \(x_i\), the corresponding Taylor polynomial divided locally by \(P_i\) is smooth there. Take its Taylor polynomial of order \(r\) and multiply it by \(P_i\); the product is a polynomial with exactly the desired jet at \(x_i\), and all jets through order \(r\) vanish at the other sample points. By choosing the jet with exactly one unit derivative component and all others zero, one sees that \(L\) annihilates every polynomial only if each combined coefficient \(c_{i\alpha}\) is zero. This is elementary finite Hermite interpolation, including the case of coincident functionals at a point. Conversely all zero coefficients imply the annihilation identity on all smooth functions and on the weak features (2).

We have proved that for a nonpolynomial activation, \(F_L=0\) a.e. if and only if \(L=0\) as a finite-jet functional.

## 3. Output Gram and hidden Gram

For (3), the quadratic form is \(u^T G_a u=E[F_{L_u}(V,B)^2]\). It vanishes exactly when \(F_{L_u}=0\) almost surely. The law of \((V,B)\) has a density positive almost everywhere, so this is equivalent to Lebesgue-a.e. vanishing. The lemma proves (6). Because \(G_a\) is positive semidefinite, a zero quadratic form is equivalent to membership in its matrix nullspace.

For (5), similarly
\[
 u^T G_w u=\kappa E\|\nabla F_{L_u}(V,B)\|^2 .
\]
If this is zero, every component, including the bias derivative, vanishes a.e. But (4) is precisely the feature \(F_{L_u}\) with activation replaced by \(\sigma'\). If \(\sigma\) is nonpolynomial as a distribution, then \(\sigma'\) is also nonpolynomial: otherwise integrating the polynomial weak derivative gives a polynomial plus a constant. Moreover \(\sigma'\in W^{r,1}_{\rm loc}\) by the gradient hypothesis. Applying the lemma to the bias component yields \(L_u=0\). The converse is direct from the gradient formulas. This proves (7), and shows that just the bias-gradient submatrix alone has the same nullspace in the nonpolynomial case. No subtle joint dependence of the remaining slope derivatives is needed.

If \(\sigma\) is \(C^r\) (or \(C^{r+1}\) for (5)), the feature is continuous, and every probability measure of full topological support suffices for these arguments in place of positive almost-everywhere density: zero quadratic form gives zero everywhere by continuity. For merely weak regularity the stronger density assumption is used, so the conclusion does not depend on how derivative values are chosen on null sets.

## 4. The polynomial alternative

Suppose \(\sigma\) equals a nonzero polynomial of degree \(p\geq0\), using its polynomial representative. Then \(F_L(v,b)=L[\sigma(v\cdot x+b)]\) is a polynomial in the affine parameters. A zero quadratic form in (3) makes this polynomial vanish a.e. and hence identically. Differentiating in \(v\) at zero, now directly without convolution, gives
\[
 0=L(x^\eta)\sigma^{(|\eta|)}(b)
\]
for every \(\eta\). For each \(|\eta|\leq p\), the corresponding derivative polynomial is nonzero, so \(L(x^\eta)=0\). Conversely \(\sigma(v\cdot x+b)\in\mathcal{P}_p\) for each parameter, so if \(L\) annihilates \(\mathcal{P}_p\), all these ridge features vanish identically. This proves (8).

For the hidden Gram when \(p\geq1\), vanishing quadratic form implies \(\nabla F_L(v,b)\equiv0\) as a polynomial vector and thus \(F_L\) is a constant polynomial on the connected affine-parameter space. Evaluate at \(v=0\): \(F_L(0,b)=L(1)\sigma(b)\). Because \(\sigma\) is nonconstant, this is independent of \(b\) only when \(L(1)=0\). The constant value of \(F_L\) is therefore zero. This proves membership in the output nullspace. Its converse follows by differentiation of the identically zero feature. If \(p=0\), all features are constant with respect to \((v,b)\), so the hidden Gram is zero regardless of the prescribed functionals. The zero activation gives both zero. This proves (B).

The rank formulas now follow from the rank-nullity theorem applied to the linear maps \(u\mapsto L_u\) and \(u\mapsto L_u|_{\mathcal{P}_p}\), respectively.

## 5. Application to the source and scope

For the source Poisson equation, its interior functionals are \(L_p=n_1^{-1/2}\Delta|_{x_p}\) and its boundary functionals are \(L_{n_1+q}=\sqrt{\gamma/n_2}\,\mathrm{ev}_{y_q}\), read directly from its Eq. (4)–(7). They are independent if all interior sampling points are distinct among themselves and all boundary sampling points are distinct among themselves: at each distinct point the value evaluation and Laplacian evaluation have independent jet coefficients, even if an interior and boundary point were formally the same. This independence follows from the finite Hermite interpolation in §2. Duplicate samples of the same type lead exactly to duplicate functionals and their corresponding nullspaces; independent boundary conditions using different derivatives at the same point can be included without any distinct-point requirement across functionals.

Thus for every nonpolynomial \(\sigma\in W^{3,1}_{\rm loc}\) whose output and hidden features have finite second moments under the source initialization, both expected Gram matrices are positive definite for independent collocation samples. In particular, the nonpolynomial activations with the piecewise regularity and polynomial-growth Lipschitz hypotheses of its Assumption 2.1 have the needed weak derivatives and integrability; the theorem removes the extra Assumption 2.2 for such activations at independent jets. This includes its RePU examples, as well as nonanalytic smoothings or finite-regularity nonpolynomial choices. Higher-order PDE residuals and other linear differential point constraints are covered by choosing \(r\) and the functionals accordingly. The claim is only about the expected initialization matrices: the source's separate training analysis, finite-width control and convergence hypotheses must still be met. No extension to nonlinear residuals or to sample-size-uniform quantitative lower bounds on the least eigenvalue is implied.

## References and attribution

* B. Jin and L. Wu, *Convergence of Stochastic Gradient Methods for Wide Two-Layer Physics-Informed Neural Networks for the Poisson Equation*, arXiv:2508.21571v2, 4 July 2026, https://arxiv.org/pdf/2508.21571v2. Direct Assumptions 2.1–2.2, Eqs. (6)–(9), Appendix A.2 Lemma A.2 (including its existing ReLU-cubed and smooth nonpolynomial result) and §6 consulted. The source already treats positivity for those important special cases and formulates a broader question. The new scope is the exact nullspace for arbitrary finite point jets, finite weak derivative orders, and polynomial alternative, not a first smooth-nonpolynomial positivity assertion.
* K. Hornik, M. Stinchcombe and H. White, *Universal approximation of an unknown mapping and its derivatives using multilayer feedforward networks*, Neural Networks 3 (1990), 551–560, DOI 10.1016/0893-6080(90)90005-6. Classical derivative universal approximation; also K. Hornik, *Approximation capabilities of multilayer feedforward networks*, Neural Networks 4 (1991), 251–257, DOI 10.1016/0893-6080(91)90009-T.
* M. Leshno, V. Y. Lin, A. Pinkus and S. Schocken, *Multilayer feedforward networks with a nonpolynomial activation function can approximate any function*, Neural Networks 6 (1993), 861–867, DOI 10.1016/S0893-6080(05)80131-5. Classical nonpolynomial approximation condition with affine thresholds. These results supply closely related approximation-theoretic antecedents; neither the bias-convolution idea nor polynomial approximation is claimed as a new foundational discovery. The above proof isolates the finite-jet rank criterion directly without invoking a general approximation theorem.
