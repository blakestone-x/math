# Positive reconstruction in the smooth dual from truncated algebraic moments

Internal mathematical note and independent proof, 26 December 2026. The two constructions below give the same guarantee. The first uses fixed smooth features at a finite list of scales. The second verifies a proposed simplification using a single extra scalar feature adapted to the observed data.

## Statement

Let \(Q=[-1,1]^k,\ s=2r-1,\ r\ge1\) and
\[
 \|g\|_{s,r}=\max_{|\alpha|\le s} r^{-|\alpha|}\|\partial^\alpha g\|_{\infty,Q}.
\]
Let rational numbers \(m_\alpha\) for \(|\alpha|\le s\) approximate all the corresponding monomial integrals of a positive measure \(\mu\) with at most \(r\) distinct sites in \(Q\). Write \(e\) for the largest absolute error. Given \(m\) and rational \(0<\epsilon\le1\), one can compute a finite positive measure \(\nu\) with rational sites in \(Q\) and rational weights for which
\[
                 |(\nu-\mu)g|\le C_k^r(e+\epsilon)\|g\|_{s,r}
                 \quad (g\in C^s(Q)).
\]
The measure may be zero. The bit cost for fixed \(k\) is polynomial in \(r\), the input length and \(\log(1/\epsilon)\) for dyadic accuracy. There is no separation, lower weight or total mass promise. The construction uses no knowledge of \(e\) or \(\mu\), so the estimate holds for each admissible truth. We write \(C_k^r\) for a bound with a possibly larger base at each step. Complex tests follow by linearity, or by the same absolute value inequalities.

## A finite-feature fitting subroutine

We use a map \(\Phi:Q\longrightarrow\mathbb R^d\), rational targets \(y\), and a rational bound \(K\) on mass. The desired objective is \(\|\nu\Phi-y\|_\infty\). All maps below are continuous, piecewise rational and of polynomial description size on the cells of a polynomial list of rational affine hyperplanes. They have effective uniform size and Lipschitz bounds \(B,L\) of polynomial bit length, with \(B,L\ge1\). On each open or lower-dimensional cell, rational denominators may be taken strictly positive. At a removable zero a separate formula on that cell suffices. A sum of polynomially many such functions on a cell can be combined by clearing denominators in polynomial bit time for fixed \(k\).

Here are details of obtaining a rational positive fit to within additive \(\epsilon\) of the best value at mass at most \(K\). Write \(V=\{0\}\cup\{K\Phi(x):x\in Q\}\), and \(R\ge1+\|y\|_\infty+KB\). By convex separation or minimax the optimal objective is
\[
   D=\max_{\|a\|_1\le1}\min_{v\in V}a\cdot(y-v).
\]
For a threshold \(t\), run rational ellipsoid feasibility in dimension \(d\) on the displayed unit ball and inequalities \(a\cdot(y-v)\ge t\). Put \(\eta=\epsilon/16\). Cut a query outside the ball by the sign inequality. At a query inside, test for a violation \(a\cdot(y-v)<t-\eta\), including the column zero. This is a fixed-dimensional real semialgebraic decision problem in \(x\). One can enumerate the realized sign cells of the affine hyperplanes and clear denominators on each. Equivalently use sign-invariant cylindrical decomposition first for the break hyperplanes, and test each realized sign pattern separately. At fixed dimension both the number of cells and the cost of decision are polynomial in the degrees, number of polynomials and coefficient bits. Given a strict violation by \(\eta\), retain one by rational bisection of boxes in \(Q\) using the same strict decision until the diameter is less than \(\eta/(2KL)\). A rational point of the final box gives a violated cut with a rational column of polynomial length, even if it crosses a break surface. If no such violation exists, \(D\ge t-\eta\).

Stop the rational ellipsoid procedure after the standard polynomial volume bound for a ball of radius \(\eta/(8dR)\) in the unit Euclidean ball. If it produces no approximate dual witness, the LP restricted to the gathered columns and zero has optimum at most \(t+\eta\). Indeed, otherwise a vector satisfying all gathered data inequalities with margin greater than \(\eta\) in the unit \(\ell^1\) ball, shrunk by the factor \(1-\eta/(4R)\), leaves a Euclidean ball of the indicated radius feasible for every cut. This contradicts the volume bound, including when central cuts were used. Solve the restricted primal LP in rational arithmetic to obtain an actual upper bound and positive fit. Bisection starting with the fit zero and lower bound zero, updating one side by \(t\pm\eta\), yields an upper fit within \(\epsilon\) of optimum after \(O(\log(R/\epsilon))\) tests. A basic solution or affine dependence elimination needs at most \(d+1\) columns. All cuts have polynomial encoding bounds independent of the ellipsoid query history because the column sites need only the uniform bisection precision above. Standard rational ellipsoid and LP algorithms therefore suffice. In the uses below \(K\ge2\).

## Common steps

Set \(K=2(1+|m_0|)\), \(E=e+\epsilon\), and \(M=\mu(Q)\). Every fit has mass at most \(K\). If \(M>K\), then \(e\ge M-|m_0|\ge M/2\) and the conclusion follows directly. Otherwise apply the subroutine first with the monomials and targets \(m\), obtaining \(\nu_0\). Its monomial discrepancies from \(\mu\) are at most \(2E\).

Use rational directions \(\theta\) on a tensor grid \(\Theta\) of \([-1/k,1/k]^k\). In each variable after rescaling to \([-1,1]\), take nearest-node distance at most \(1/(4k(2r)^2)\). Then \(\#\Theta=O_k(r^{2k})\), \(\|\theta\|_1\le1\), and for arbitrary \(v_i\in\mathbb R^k\)
\[
 \max_{\theta\in\Theta}\prod_{i=1}^r|\theta\cdot v_i|^2
 \ \ge\ \tfrac12(\mathrm e k)^{-2r}\prod_{i=1}^r\|v_i\|_\infty^2.               \tag{1}
\]
For nonzero \(v_i\), condition on all but its largest coordinate of a uniform direction. Since \(\frac12\int_{-1}^1\log|u+a|\,du\ge-1\) for real \(a\), the average log of each absolute projection is at least \(\log\|v_i\|_\infty-\log k-1\). Sum and use the maximum on the direction cube. The product of squares is a polynomial of coordinate degrees at most \(2r\), so the univariate Markov inequality and coordinate telescoping retain at least half the maximum on the grid. A zero vector is immediate.

Denote projection by \(x\mapsto\theta\cdot x\) by a subscript \(\theta\) on measures. For each direction take an \(r\)-node positive Gaussian quadrature \(\eta_\theta\) for \((\nu_0)_\theta\), using the projected measure itself if it has at most \(r\) sites. The moments through degree \(s\) agree. They consequently differ from those of \(\mu_\theta\) by at most \(2E\) since each projected monomial has coefficient sum in absolute value at most one. On the union of two supports of size at most \(r\), any \(C^s\) function \(b\) is interpolated by its Newton polynomial of degree at most \(s\) with absolute coefficient sum at most
\[
               \sum_{l=0}^s \frac{(2r)^l}{l!}\|b\|_{s,r}
               \ \le\ \exp(2r)\|b\|_{s,r}.
\]
This follows from the simplex formula for divided differences and the factor bound \(1+|u|\le2\) on the nodes. Thus
\[
                  |(\eta_\theta-\mu_\theta)b|\le 2E\exp(2r)\|b\|_{s,r}.       \tag{2}
\]

The quadrature construction has polynomial bit complexity to any polynomial number of precision bits. If there are more than \(r\) projected sites, solve the positive definite rational Hankel system for the monic degree-\(r\) orthogonal polynomial. The usual sign-change argument gives \(r\) simple interior roots in the convex hull of the support. Integrate the Lagrange basis for these roots against the projected measure to obtain weights. Division by the orthogonal polynomial proves exactness through \(2r-1\), so each weight equals the integral of the squared basis polynomial and is positive. Rational minors have polynomial bit bounds and the nonzero discriminant after clearing denominators bounds gaps below by \(2^{-\mathrm{poly}}\) since all roots lie in \([-1,1]\). Standard univariate real root isolation and rational interval evaluation of the Lagrange formulas yield all required weights and nodes. To see the precision cost directly, every gap product is at least \(2^{-\mathrm{poly}}\), all numerator factors have size at most two, and the measure has mass at most \(K\). A polynomial number of guard bits suffices for absolute error \(2^{-\mathrm{poly}}\). Evaluating continuous Lipschitz features at rounded rational nodes avoids any exact comparison of algebraic nodes with breakpoints.

## From the weighted product to all smooth tests

For a list \(A=(a_1,\ldots,a_r)\) in \(Q\), allowing repetitions, define
\[
 R_A(x)=\max_i\|x-a_i\|_\infty,\qquad
 J_A(x)=\frac{\prod_i\|x-a_i\|_\infty^2}{R_A(x)}
\]
with value zero when the denominator vanishes. For \(\|g\|_{s,r}\le1\) there is a polynomial \(P_A g\) of total degree at most \(s\), with absolute coefficient sum at most \(\exp(2kr)\), such that
\[
                         |g(x)-P_Ag(x)|\le C_k^r J_A(x).                    \tag{3}
\]
In particular \(P_Ag=g\) at the listed sites.

To check the endpoint derivative order, use the doubled list \(u_0,\ldots,u_s\) of \(A\). For a list of \(l+1\) nodes let brackets denote the integral on their affine simplex in barycentric coordinates, of total mass \(1/l!\) even for repeated nodes. The Kergin polynomial is
\[
   \sum_{l=0}^s [u_0,\ldots,u_l]\,D_{x-u_0}\cdots D_{x-u_{l-1}}g .
\]
The directional derivatives act on the argument of \(g\), holding \(x\) fixed. The \(l\)th summand has coefficient sum at most \((2kr)^l/l!\). The simplex identity
\([F,a]b-[F,b_0]b=[F,a,b_0]D_{a-b_0}b\)
follows by integrating along the last two barycentric coordinates at fixed sum. It proves permutation symmetry by swapping adjacent nodes. The term ending at the first swapped position changes by the derivative \(D_{a-b_0}\) and the following term by its negative. All others agree. The same identity telescopes to show that replacing the last node by \(x\) makes the displayed sum exactly \(g(x)\). Move a farthest occurrence to the last position and subtract. Only the two order-\(s\) simplex integrals remain, bounded in absolute sum by \(2(kr)^s J_A(x)/s!\). This proves (3) using only \(C^s\). The formula holds also for \(k=1\).

For any positive fit \(\nu\) whose monomial errors from the truth are \(O(C_k^r E)\), it now suffices to have \(\nu J_A\le C_k^r E\) for the true list of sites padded by repetitions. Positivity bounds the integrated remainder and the monomial estimate controls \(P_Ag\). The case \(M=0\) only uses the mass estimate.

## Construction I. A fixed list of smooth tests at several scales

Take \(c\) to be the barycenter of \(\nu_0\), using zero if \(\nu_0\) is empty. This is a rational point of \(Q\). Define a clipped polynomial
\[
 \chi(w)=\frac{\int_0^w [v(1-v)]^s\,dv}{\int_0^1[v(1-v)]^s\,dv}\qquad(0\le w\le1)
\]
extended by zero to the left and one to the right. Put \(q(v)=1\) on \(|v|\le1\), \(q(v)=1/|v|\) on \(|v|\ge2\), and
\[
 q(v)=1-\chi(|v|-1)+\chi(|v|-1)/|v|
 \quad(1<|v|<2).
\]
This positive \(C^s\) function satisfies \(1/(1+|v|)\le q(v)\le3/(1+|v|)\). For each direction, dyadic \(D\) from \(2^{-\lceil\log_2(K/\epsilon)\rceil}\) to \(4\), and \(0\le j\le2r\), use
\[
 b_{\theta,D,j}(u)=D^s v^j q(v),\qquad v=(u-\theta\cdot c)/D.
\]
As univariate tests on \([-1,1]\) they satisfy \(\|b_{\theta,D,j}\|_{s,r}\le C^r\) uniformly in \(D\). On \(|v|\le2\), derivatives of order \(l\le s\) of \(v^j q(v)\) are bounded by \(C^r(Cr)^l\). Indeed the normalizing inverse in \(\chi\) is \((2s+1)!/(s!)^2\), the polynomial after translation has coefficient sum bounded exponentially in \(r\), and derivatives of the reciprocal on the transition interval cost at most \(l!\). On \(|v|\ge2\) the expression is \(\pm v^{j-1}\), also valid for \(j=0\), so the bound becomes \(C^r(Cr)^l|v|^{s-l}\). The derivative rescaling \(D^{s-l}\), \(D\le4\), and \(|Dv|\le2\) prove the claim. The break hyperplanes, degrees, coefficient bits, and count of these functions are polynomial for fixed \(k\).

Fit these functions of \(u=\theta\cdot x\) in addition to the original moments \(m\). Set their targets to rational approximations to \(\eta_\theta b_{\theta,D,j}\) within \(\epsilon\). By (2) the truth is feasible within \(C^r E\), so the resulting positive fit \(\nu\) has these feature errors and monomial errors from the truth bounded by \(C^r E\). In particular \(\nu(Q)\le M+C^r E\). When \(E\ge M/4\) this alone proves the assertion.

For \(E<M/4\) we have \(\|c-\bar x_\mu\|_\infty\le8E/M\) by the first fit's mass and first moment errors. Choose for the proof a scale \(D\) satisfying
\[
  \max(\operatorname{diam}_\infty A,E/M)\le D\le2\max(\operatorname{diam}_\infty A,E/M).
\]
The range covers this choice since \(E/M\ge\epsilon/K\). For \(a_i\) in the true list, \(w_i=\theta\cdot(a_i-c)/D\) has absolute value at most nine. Thus the nonnegative function
\[
 U_\theta(x)=D^s q(v)\prod_i(v-w_i)^2,\qquad v=\theta\cdot(x-c)/D,
\]
is a linear combination of the fitted features at this scale with absolute coefficient sum at most \(10^{2r}\). It vanishes on the truth. Consequently \(\nu U_\theta\le C^r E\). Pointwise,
\[
 U_\theta(x)\ge
       \frac{\prod_i|\theta\cdot(x-a_i)|^2}{D+|\theta\cdot(x-c)|}.
\]
Where \(R_A(x)\ge E/M\), we have \(D\le4R_A(x)\) and \(|\theta\cdot(x-c)|\le R_A(x)+8E/M\), since \(\bar x_\mu\) is in the convex hull of \(A\). Sum over directions and use (1) to dominate \(J_A\) there up to \(C_k^r\). Where \(R_A(x)<E/M\) we have \(J_A(x)\le R_A(x)^s\le E/M\). Integrating, using the mass bound and absorbing \(\#\Theta\) into \(C_k^r\), proves \(\nu J_A\le C_k^r E\). This concludes Construction I.

## Construction II. One additional scalar feature

This section checks the proposed simplification independently. In dimension one let \(B=(b_i)_{1\le i\le r}\) and define \(R_B,J_B\) as before. For \(0<\tau\le1\) use the proxy
\[
 F_{B,\tau}(t)=
       \frac{\prod_i(t-b_i)^2}{\sqrt{\tau^2+r^{-1}\sum_i(t-b_i)^2}}.
\]
Its limit \(F_B\) satisfies \(J_B\le F_B\le\sqrt r\,J_B\) including the common zero. Uniformly in \(B,\tau\) one has \(\|F_{B,\tau}\|_{s,r}\le C^r\). Indeed put \(d^2=\tau^2+r^{-1}\sum_i(t-b_i)^2\) at a real point \(t\in[-1,1]\). For \(|z-t|\le d/4\) the squared denominator changes by at most \(9d^2/16\) by Cauchy–Schwarz. Take the holomorphic square root on that disk. Arithmetic–geometric mean gives
\[
     \prod_i|z-b_i|^2 \le \left(r^{-1}\sum_i|z-b_i|^2\right)^r
                      \le (5d/4)^{2r}.
\]
This averaging step avoids a loss \(r^r\) from replacing all factors by their maximum. Cauchy's estimate now bounds order \(l\le s\) by \(C^r l!4^l d^{s-l}\le C^r r^l\), since \(d\le\sqrt5\). Any bound against all smooth tests with the norm \(\|\cdot\|_{s,r}\) therefore applies to \(F_B\) with an extra \(C^r\) factor by bounded convergence. It is unnecessary that \(J_B\) itself be \(C^s\).

For any rounded list \(B'\) with coordinate errors at most \(\rho\) in \([-1,1]\),
\[
                   |J_B(t)-J_{B'}(t)|\le (2r+1)2^{2r-2}\rho .
\]
To see this let \(R\ge R'\) be the two radii in decreasing order. The numerator difference is at most \(2r\rho R^{2r-1}\) by telescoping. Divide by \(R\), then bound the smaller numerator times the reciprocal difference by \(\rho (R')^{2r-2}\) when \(R'>0\). The case \(R'=0\) simply drops the second term. The same estimate applies when the argument \(t\) changes by \(\rho\).

For every direction pad the Gaussian list to \(r\) by repetitions, taking all zeros for empty quadrature, and round it in \([-1,1]\) to a rational list \(B_\theta\) within \(\epsilon/K\). Use the single extra feature
\[
                      \Psi(x)=\sum_{\theta\in\Theta}J_{B_\theta}(\theta\cdot x),
                      \qquad \text{target }0.
\]
Each denominator is a maximum of two affine functions given by the extreme rounded sites. Its only possible zero is a common site, where the function is defined separately by zero. All hypotheses of the fitting subroutine hold by the preceding Lipschitz estimate, the rational hyperplane arrangement and the polynomial size of the direction set. The proxy and (2) imply
\[
       \mu_\theta J_{B_\theta}
            \le\mu_\theta F_{B_\theta}
            \le C^r E+\sqrt r\,\eta_\theta J_{B_\theta}
            \le C^r E.
\]
In the last step the unrounded list has zero product on its own quadrature and the mass of each quadrature is at most \(K\). Thus \(\mu\Psi\le C_k^r E\), and the fit of this feature together with the moments has \(\nu\Psi\le C_k^r E\) and monomial errors at most \(C_k^r E\). Nonnegativity gives the individual projected product bounds for \(\nu\) as well as \(\mu\).

For every direction apply (3) in one variable on the rounded list to compare \(\nu_\theta\) and \(\mu_\theta\) against an arbitrary \(C^s\) test. Both remainders integrate to at most \(C_k^r E\) times the test norm. The polynomial estimate uses the projected moment errors through \(s\). This yields
\[
                 |(\nu_\theta-\mu_\theta)b|\le C_k^r E\|b\|_{s,r}.
\]
Apply it to the smooth proxy and pass to the limit for the projected true list \(A_\theta\). Since \(F_{A_\theta}\) vanishes on \(\mu_\theta\), we obtain \(\nu_\theta J_{A_\theta}\le C_k^r E\). Finally \(R_{A_\theta}(\theta\cdot x)\le R_A(x)\) and (1) imply
\[
               J_A(x)\le C_k^r\sum_{\theta\in\Theta}J_{A_\theta}(\theta\cdot x)
\]
also at common zeros. This proves the needed weighted bound and completes the check.

## Scope and limitations

The output is a positive finite fit with a polynomial bound on its number of sites. The argument does not impose the original \(r\)-site count on the output. It is essential that the comparison measure be positive in the remainder estimate, and essential that the truth have a list of at most \(r\) nodes. The procedure fits all total degrees through \(2r-1\), including the constant. Fewer moments cannot yield the same vanishing-error assertion for \(k\ge1\). Along a coordinate line the even and odd parts of an alternating finite difference of order \(2r-1\) each have \(r\) sites and agree through degree \(2r-2\), while a degree \(2r-1\) polynomial separates them. Exact algebraic realization at \(\epsilon=0\) is a separate question. The constants allow exponential growth in \(r\) at fixed \(k\), and the bit algorithm uses fixed-dimensional semialgebraic feasibility. No dimension-uniform complexity claim follows.

## Literature comparison

* [Wu and Yang, Sections 2.1 and 3, Algorithm 1, Propositions 1–2 and Remark 1](https://arxiv.org/pdf/1807.07237) use denoising of the moment vector and positive Gaussian quadrature. They distinguish the \(2r-1\) threshold for two \(r\)-atomic probabilities from the \(2r\) threshold for comparison with an unrestricted probability. Their Lemma 10 uses interpolation to bound higher moments. In one dimension the smooth-test argument (2) is a direct consequence of these classical interpolation and quadrature tools.
* [Doss, Wu, Yang and Zhou, Sections 3.2 and 4.1](https://arxiv.org/pdf/2002.05818) fit projected measures for the Wasserstein loss. Their Theorem 4.2 and Lemma 4.3 compare Gaussian convolutions and higher moment tensors for two finite mixing measures using projected moments. [Fan and Li, Theorems 4.1, 5.2, B.16](https://arxiv.org/pdf/2207.13008) give separation-free algorithms using one- and two-dimensional projected moments and a two-support transport bound with exponent \(1/(2r-1)\). Their higher-dimensional construction gives an \(r\)-atomic transport approximation. Transport control at that exponent alone would give only a fractional power for a smooth test, whereas the present smooth norm has linear error.
* [Wei, Mukherjee and Nguyen, Algorithm 4 and Theorem 3.19](https://arxiv.org/pdf/2304.10052) consider best moment fits over the original \(r\)-atomic class. Their comparison includes \(W_{2r-1}^{2r-1}\) and the moment discrepancy. A sufficiently accurate global minimizer in that class automatically has a smooth-test bound by Kergin interpolation on the union of the two supports. The fixed-dimensional bit problem studied here treats \(r\) as a growing input and allows a larger positive output support.
* [Kurmanbek and Robeva, Theorems 2.2 and 3.7](https://arxiv.org/pdf/2210.09979) study positive super-resolution for tensor products of Chebyshev systems with a different noisy loss and geometry-dependent parameters. [Karapetyan, Ma, Wodecki and Marecek](https://arxiv.org/pdf/2605.21644) study univariate recovery for laws with atoms and continuous parts under a separation condition.
* Algorithmic primitives are the standard polynomial bit algorithms for ellipsoid cuts and rational LPs as in Grötschel, Lovász and Schrijver, *Geometric Algorithms and Combinatorial Optimization* (Springer, 1988), and fixed-dimensional real decision as in Renegar, *On the computational complexity and geometry of the first-order theory of the reals*, Parts I–III, J. Symbolic Computation 13 (1992), 255–352. The interpolation formula is classical Kergin interpolation. All estimates used for its remainder are given above.

The candidate addition is the deterministic positive realization of the smooth-test guarantee in polynomial bit time in the growing support bound at fixed dimension, via the extra fitted features that handle an output with more than \(r\) sites. This is a targeted comparison and does not establish worldwide priority.
