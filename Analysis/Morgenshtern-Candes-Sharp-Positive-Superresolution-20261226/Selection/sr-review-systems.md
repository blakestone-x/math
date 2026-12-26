# Independent review of the Haar-space selection estimate and polynomial powers

26 December 2026. I reviewed Selection/systems.tex, SHA-256 prefix ab987ac1f753, including its use of the interpolation estimate in tie.tex and the revised references. The section is correct under the standard interpretation of the test-space dual norms. I found no mathematical gap in the compact approximation or in the power \(2n-2\) for algebraic polynomials.

The main editorial qualification is that the displayed dual expressions on arbitrary signed measures are **seminorms on measures**, and norms on their restrictions to the test spaces. The denominator in \(D\) is genuinely positive on the specified supports. In the compactness sentence use “sets of nonnegative measures of mass at most a fixed constant are compact in the topology of weak convergence against continuous functions.” These refinements avoid ambiguity about Banach-space weak topology and about arbitrary bounded subsets being closed.

## Compact Haar condition and duality

The Haar assumption implies independence of the evaluations on every list of at most \(n+1\) distinct sites. Extend such a list to \(n+1\) sites. The resulting square evaluation map is injective, hence onto. The positive moment cone \(C\) is closed because the value at the constant one bounds mass and the underlying space is compact. Its dual is exactly \(\{p\in V:p\ge0\}\) by the point masses. It is full dimensional by the independence just proved.

For \(u=M\omega\), the values \(u(p)\) are strictly positive on nonzero members of the dual cone by full support. Their minimum over the nonnegative unit sphere is strictly positive. Thus \(u\) is interior and the normalized dual section is compact. For \(t\ge0\) the condition \(b-tu\in C\) is equivalent to the existence of a representative from which \(t\omega\) can be removed. This proves the minimization formula and attainment. Every minimizing polynomial forces every residual representative onto its zero set because the polynomial and residual are both nonnegative and their integral is zero. There are at most \(n\) possible sites, so the weights are unique. This applies also if the residual vanishes or \(X\) has exactly \(n+1\) points.

The norm of \(u\) on \(V\) is one, and that of \(\omega\) on \(W\) is at most one. No equality for the latter is needed. The minimum of the normalized functionals has Lipschitz constant at most \(B\) because the individual functionals have that dual estimate.

## Finite and compact estimates

On a finite \(X\) the normalized dual section is a compact polytope. There are finitely many affine functions on the segment to compare. On each closed piece, including its endpoints by continuity, a common vertex minimizes. Persistent ties do not obstruct this subdivision. Hence the residual difference on that piece has support within the same set of at most \(n\) sites. This is the reason the proof needs \(D\) for \(n\) sites even if the two original residuals could together use \(2n\). The bound
\[
 D\|b_v-b_w-(t(b_v)-t(b_w))u\|_{V^*}
 \le D(1+B)(w-v)\|b-c\|_{V^*}
\]
is correct. Zero residual difference is immediate. The uniform term contributes the additional \(B\), and the pieces have total parameter length one.

For compact metric \(X\), the sets \(X_j\) can be chosen nested and dense in the limit with the fixed residual supports included at every step. Their covering radii tend to zero by compactness. Assigning each point to a nearest site, breaking ties by a fixed order, is measurable. Adding a vanishing uniform component gives \(\omega_j\) as required. The restriction of \(V\) is injective on \(X_j\). The original sup norm on \(X\) and its dual are the norms to keep. For \(W\), one can evaluate the finite measures directly on the original unit ball. Neither injectivity of the restriction of \(W\) nor compactness of its unit ball is necessary. Equivalently the quotient norm on restrictions gives the same supremum. This keeps the finite-site constant at most \(D\) and the uniform functional norm at most one.

The normalized finite dual sets have finite maxima \(B_j\) since the \(\omega_j\) charge every site and restriction is injective. If maximizers \(p_j\) had unbounded norms, take a subsequence of \(p_j/\|p_j\|_{\infty,X}\) converging uniformly in \(V\). Its limit has norm one and is nonnegative on the dense union by nestedness. Uniform convergence and weak convergence of probabilities show that its integral is zero, contradicting full support. A bounded maximizing subsequence has a further limit nonnegative with integral one. This proves the claimed \(\limsup\).

The original support polynomial for \(b\) is nonzero on at least one point of each \(X_j\) because that set contains \(n+1\) distinct sites. Dividing by its positive \(\omega_j\)-integral proves optimality of the proposed \(\xi_b+t(b)\omega_j\). The same applies at \(c\). The left norm is lower semicontinuous under weak convergence of the signed differences since it is the supremum of absolute continuous evaluations. The right norm converges by finite dimensionality. This passage never requires the weak convergence \(\omega_j\to\omega\) to imply convergence in \(W^*\).

## Trigonometric specialization

Grid nonnegativity suffices for the coefficient bound because each degree-\(r\) polynomial coefficient is recovered by pairing with a Fourier monomial on \(N>2r\) sites. Its modulus is bounded by the grid mean for a nonnegative sampled polynomial. Thus \(B\le2r+1\) even in the full-circle norm. A test \(G\) through \(H\) can be interpolated by applying the divided-difference estimate in tie.tex to \(z^r G(z)\) at at most \(2r\) sites. The largest divided-difference order is \(2r-1\). Multiplication of the Newton interpolant by \(z^{-r}\) gives a degree-\(r\) trigonometric test of norm at most \(C^r(H/r)^{2r-1}\). For real test values take its real part. The supremum over complex tests for a real signed measure equals the real supremum by rotating the pairing and taking a real part. For \(2H\ge N\), possible high-frequency aliasing causes no difficulty because the full-circle unit ball is restricted, as the manuscript specifies. This proves the stability inequality in Theorem 1. The application to residual minimizers still uses the feasibility and low-frequency comparison in tie.tex.

## Interval calculation and endpoint obstruction

The derivative inequality is the classical higher-order Markov inequality with equality for \(T_H\) at one. Its normalization in the manuscript is correct. The polynomial differential equation
\[
 (1-x^2)T_H''(x)-xT_H'(x)+H^2 T_H(x)=0
\]
gives \((2j+1)T_H^{(j+1)}(1)=(H^2-j^2)T_H^{(j)}(1)\) by differentiating \(j\) times. In particular
\[
 \frac{T_H^{(j)}(1)}{j!}
 =\frac{2^j\prod_{l=0}^{j-1}(H^2-l^2)}{(2j)!}
 \le \frac{(\sqrt2 n)^{2j}}{(2j)!}(H/n)^{2j}
 \le e^{\sqrt2 n}(H/n)^{2j}.
\]
This gives a short explicit justification for the paper's looser \(e^{2n}\). The constant test covers \(j=0\). On \(m\le n\) sites the degree-\((m-1)\) Newton interpolant of each unit high test has sup norm at most
\[
 \sum_{j=0}^{m-1}2^j e^{\sqrt2 n}(H/n)^{2j}
 \le 2^n e^{\sqrt2 n}(H/n)^{2n-2}.
\]
Since \(B\le 2n+1\) by the arcsine substitution, the general estimate proves the asserted upper power with one absolute exponential base.

For \(j=n-1\), the positive and negative parts of the alternating difference at \(1-l\epsilon\) are exposed on the boundary. When \(n=2m\) both have \(m\) sites and squared factors fit exactly. When \(n=2m+1\) the positive part has \(m+1\) sites including the endpoint one. It is exposed by \(1-x\) times squares at its remaining \(m\) sites. The negative part uses at most \(m\) squares. For \(n=1\) this is one endpoint and the zero measure. All these representatives are forced by their moments, so the lower obstruction holds for every positive selection. Rescaled differences converge on each polynomial and consequently in the dual norms of both finite-dimensional spaces at fixed \(H,n\). The sharp Markov constants give the ratio in the paper. Every factor \((H^2-l^2)/(n^2-l^2)\) is at least \((H/n)^2\) for \(H\ge n\), including equality when \(l=0\).

## Literature and limits of the priority check

* Karlin and Studden's classical Chebyshev-space theory is relevant. I checked the interval boundary uniqueness and distinction between principal interior representations and boundary points in H. Dette and K. Schorning, [Complete classes of designs for nonlinear regression models and principal representations of moment spaces](https://arxiv.org/abs/1306.4872), §2 and Lemma 2.1, [Annals of Statistics 2013](https://doi.org/10.1214/13-AOS1108). Their two principal representations use different criteria from the removable full-support reference probability.
* P. J. di Dio and K. Schmüdgen, [The multidimensional truncated Moment Problem: Atoms, Determinacy, and Core Variety](https://arxiv.org/abs/1703.01497), Theorem 18, give a general determinacy criterion through independence of possible atoms. Their [The Moment Cone](https://arxiv.org/abs/1809.00584), §10, especially (32)–(33) and Proposition 75 of the linked preprint, [published 2022](https://doi.org/10.1016/j.jmaa.2022.126066), gives the maximal removable point-mass formula and attainment on the boundary of a closed pointed cone. Adding a formal new evaluation point with vector \(M\omega\) gives the same conic duality argument for the reference direction here. Thus the cone formula and boundary uniqueness should be treated as classical ingredients.
* Y. Wu and P. Yang, [Optimal estimation of Gaussian mixtures via denoised method of moments](https://arxiv.org/abs/1807.07237), §§2.1, 3 and 8.1, already use Gaussian quadrature, Newton and Hermite interpolation and stable divided differences in comparing atomic laws. Their Propositions 1–2 are Hölder estimates for Wasserstein distance under moment error. The section studied here asks for a Lipschitz selection in polynomial dual norms with explicit dependence on the target degree.
* I checked the metadata for [Markoff's higher derivative source](https://doi.org/10.1007/BF01456902), Math. Ann. 77 (1916), 213–258. The product formula itself was checked independently above.
* Earlier work specifically about continuous selections includes H. S. Bear, [Continuous selection of representing measures](https://doi.org/10.1090/S0002-9904-1970-12481-8), 1970, and A. Clausing and G. Mägerl, [Generalized Dirichlet problems and continuous selections of representing measures](https://doi.org/10.1007/BF02547974), 1975. I verified their metadata. Publisher access restrictions prevented checking their full arguments. I cannot exclude overlap with these or later work on representing-measure selections.
* I searched arXiv and Crossref under Chebyshev moment spaces, principal and canonical representations, maximal masses, continuous selections of representing measures, Lipschitz moment cones, quadrature stability, and Pisarenko retrieval. I found no verified prior statement of the precise combination of a compact Haar-space selector bound in terms of \(B,D\) and this degree-sharp algebraic specialization. This is a limited literature finding, not a priority claim.
