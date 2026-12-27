# The Bures–Hall von Neumann entropy CLT at every proportional aspect ratio

**AI-assisted manuscript, 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.** No software formalization or external acceptance claim.

Primary: Lu Wei, *Exact variance of von Neumann entanglement entropy over the Bures-Hall measure*, Phys. Rev. E 102, 062128 (2020), DOI10.1103/PhysRevE.102.062128, arXiv:2006.13746v1 https://arxiv.org/pdf/2006.13746. Its Eqs.(6)–(7) define physical induced Bures-Hall law of dimensions \(m\le n\). Eq.(12) gives exact variance; Eq.(14) standardizes entropy, and text around Eq.(16) (PDF pp.6–7) explicitly conjectures standard Gaussian convergence as \(m,n\to\infty\), \(m/n=c\in(0,1]\). Later Linfeng Wei et al., *Skewness of von Neumann entropy over Bures-Hall random states*, arXiv:2506.06663 https://arxiv.org/pdf/2506.06663, p5 Eq.(23) and p6 Eq.(27), reiterates the conjecture and proves vanishing third standardized cumulant, as further evidence rather than settlement. The 2026 paper L. Wei, Lu Wei and Y. Huang, *Spectral moments of Bures–Hall ensemble and applications to entanglement entropy*, arXiv:2602.00955, J. Phys. A DOI10.1088/1751-8121/ae791e, gives real spectral moment recurrence and rederives exact means, not a full entropy CLT in its stated results. These exact moment results are prior.

We prove the full Gaussian convergence, including the square hard edge \(m/n\to1\) at arbitrary approach rate, with convergence of every standardized moment. Core ingredients are established Bures matrix sampling, classical even-unitary decomposition, Breuer–Duits polynomial fluctuation theorem, Mingo–Śniady–Speicher second-order freeness and a uniform variance approximation in singular values rather than eigenvalues. No claim of new individual classical random-matrix theorem.

## 1. Statement and matrix model

Let \(\rho_{m,n}\) have the fixed-trace physical Bures-Hall density
\[
 {\rm const.}\,\delta(1-\sum_i\lambda_i)
 \prod_{i=1}^m\lambda_i^{n-m-1/2}
 \prod_{i<j}\frac{(\lambda_i-\lambda_j)^2}{\lambda_i+\lambda_j},\qquad
 \lambda_i>0.
\]
Write \(S=-{\rm Tr}\rho\log\rho\) (natural log; other bases simply rescale). For every sequence \(m,n\to\infty\), \(1\le m\le n\), \(m/n\to c\in(0,1]\),
\[
 \boxed{\displaystyle
 \frac{S-\mathbb E S}{\sqrt{\operatorname{Var}S}}
 \Rightarrow N(0,1),\quad
 n(S-\mathbb E S)\Rightarrow N(0,1/2).}\tag{1}
\]
All real absolute moments and integer signed moments of both scaled centered statistics converge. Equivalently all standardized cumulants of order at least three vanish. (Source text's possible reference to vanishing higher "moments" is interpreted as cumulants; Gaussian even moments are of course nonzero.)

Sampling result (prior): take an \(m\times n\) complex Ginibre matrix \(G\) with independent standard complex normal entries of variance one and an independent \(m\times m\) unitary \(U\) with Haar density proportional to \(|\det(I+U)|^{2(n-m)}\). Then \(\rho\) has the law of
\[
 \frac{(I+U)GG^*(I+U)^*}{\operatorname{Tr}[(I+U)GG^*(I+U)^*]}.
\]
This is standard induced Bures sampling, e.g. Sarkar–Kumar, *Bures–Hall Ensemble: Spectral Densities and Average Entropies*, arXiv:1901.09587 https://arxiv.org/pdf/1901.09587 Eq.(7), and its fixed-trace counterpart Eq.(34). Their optional overall deterministic scale cancels here. See also Forrester–Kieburg, *Relating the Bures measure to the Cauchy two-matrix model*, Commun. Math. Phys. 342 (2016), 151–187. We use the model exactly, not a Haar approximation for rectangular dimensions.

Set \(H=G/\sqrt n\), \(C=(I+U)(I+U)^*\), \(W=HH^*\), and consider the positive semidefinite matrix \(X=C^{1/2}WC^{1/2}\). By polar decomposition of \(I+U\) and conditional left-unitary invariance of \(G\), this has the required unnormalized eigenvalues up to harmless scaling. \(C,W\) are independent, \(W\) unitarily invariant; \(0\le C\le4I\). For any polynomial \(P\), \(\operatorname{Tr}P(X)=\operatorname{Tr}P(CW)\) by cyclicity. Entropy is invariant under overall rescaling of \(X\). Put
\[
 A_m=m^{-1}\operatorname{Tr} X,\qquad
 B_m=m^{-1}\operatorname{Tr}f(X),\quad f(x)=x\log x,\ f(0)=0,
\]
so exactly
\[
 S=\log m+\log A_m-B_m/A_m. \tag{2}
\]

## 2. Exact splitting of the circular Jacobi population

Let \(d=n-m\). Eigenangles \(\theta_i\in(-\pi,\pi)\) of \(U\) have density proportional to
\(\prod_{i<j}|e^{i\theta_i}-e^{i\theta_j}|^2\prod_i|1+e^{i\theta_i}|^{2d}\).
The Cayley transform \(y_i=\tan(\theta_i/2)\) turns this into a real orthogonal-polynomial ensemble
\[
 {\rm const.}\prod_{i<j}(y_i-y_j)^2\prod_{i=1}^m(1+y_i^2)^{-n}. \tag{3}
\]
Indeed pair distances contribute one factor \((1+y_i^2)^{-(m-1)}\) per label, angle Jacobian contributes one, and determinant tilt contributes \(d\). Thus the unnormalized Cauchy weight is even with exponent \(n\), not \(m\).

The following parity splitting is classical even-unitary superposition (see Bornemann–Forrester, *Singular Values and Evenness Symmetry in Random Matrix Theory*, arXiv:1503.07383 https://arxiv.org/pdf/1503.07383 Eq.(5) and their cited earlier result). We give the exact elementary determinant proof to pin down all dimension/weight parameters, which is important for the Bures application.

Let \(\ell_e=\lceil m/2\rceil\), \(\ell_o=\lfloor m/2\rfloor\). For a bounded nonnegative function \(h\) of \(y^2\), Andréief's determinant identity gives the multiplicative expectation of \(\prod_i h(y_i^2)\) as a ratio of Gram determinants of monomials \(1,y,\dots,y^{m-1}\) with weights \((1+y^2)^{-n}h(y^2)\) and without \(h\). The mixed odd powers integrate to zero by symmetry (absolute integrability even at \(n=m\): highest degree \(2m-2\) times weight \(O(|y|^{-2m})\)). By grouping even and odd indices each determinant factors. Substituting \(t=y^2\) into each block, the even block is exactly the determinant for a size-\(\ell_e\) unitary ensemble of nonnegative \(t\) with weight \(t^{-1/2}(1+t)^{-n}\), and the odd block similarly size-\(\ell_o\) with weight \(t^{1/2}(1+t)^{-n}\). Thus the unordered squared points are the union of two independent such ensembles, by uniqueness of their generating functionals. We do not claim independence of the original signed \(y_i\) or their angles.

Transform \(u=(1+t)^{-1}\in(0,1)\) in a block of size \(\ell\) and parameter \(\eta=\mp1/2\). The resulting Jacobi UE weight is
\[
 u^{\,n-\eta-2\ell}(1-u)^\eta.
\]
Indeed each Vandermonde denominator \(u_i u_j\) squared contributes \(u^{-2(\ell-1)}\), Jacobian contributes \(u^{-2}\), and old weight gives \(u^{n-\eta}(1-u)^\eta\). With \(x=2u-1=\cos\theta\), the block becomes the usual Jacobi UE of size \(\ell\), weight \((1-x)^\alpha(1+x)^\beta\) with
\[
 (\alpha_e,\beta_e)=(-1/2,n+1/2-2\ell_e),\qquad
 (\alpha_o,\beta_o)=(+1/2,n-1/2-2\ell_o). \tag{4}
\]
Both parameters are at least \(-1/2\) for all \(n\ge m\); in particular \(\beta=d\pm1/2\) in each parity, with sign swapped between block assignments for odd vs even \(m\). The \(m\) eigenvalues of \(C\) are exactly \(2+2x\) for the union of these independent blocks. Population trace polynomials can thus be treated via two independent standard unitary Jacobi ensembles.

## 3. Polynomial fluctuations and second-order limit distribution

The following facts about polynomial statistics of triangular Jacobi UE's can be checked from their classical orthonormal recurrence
\[
 x p_k=a_{k+1}p_{k+1}+b_kp_k+a_kp_{k-1},\quad
 b_k=\frac{\beta^2-\alpha^2}{(2k+\alpha+\beta)(2k+\alpha+\beta+2)},
\]
\[
 a_k=\frac{2}{2k+\alpha+\beta}\sqrt{
 \frac{k(k+\alpha)(k+\beta)(k+\alpha+\beta)}
 {(2k+\alpha+\beta-1)(2k+\alpha+\beta+1)}}. \tag{5}
\]
Exceptional removable values at very small indices take their standard continuous extensions. These are the ordinary Jacobi formulas, e.g. DLMF18.9 and normalization; all entries bounded by 1 because they represent multiplication by x on \([-1,1]\).

Write \(b=1/c-1\ge0\). Both blocks have \(\ell/m\to1/2\), \(\alpha=\pm1/2\), \(\beta/m\to b\). For fixed \(\varrho>0\) and \(k/m\to\varrho\), the formulas yield
\[
 b_k\to\frac{b^2}{(2\varrho+b)^2},\qquad
 a_k\to\frac{2\varrho(\varrho+b)}{(2\varrho+b)^2}.
\]
Near \(k=\ell\), every fixed integer-offset coefficient tends to constants \(b_*=(1-c)^2,\ a_*=c(2-c)/2>0\). Thus the triangular recurrence has a single, constant Laurent right limit (including arbitrary sequences \(n-m=o(m)\) at \(c=1\)). Theorem2.1/Corollary2.2 and its cumulant proof Section5 of J. Breuer and M. Duits, *Central Limit Theorems for Biorthogonal Ensembles and Asymptotics of Recurrence Coefficients*, J. Amer. Math. Soc.30 (2017) 27–66, arXiv:1309.6224 https://arxiv.org/pdf/1309.6224 (PDF pp7 and30), imply that every fixed polynomial statistic, centered by its exact finite mean, is asymptotically Gaussian with every moment, and its limiting covariance for two real polynomials \(P,Q\) is the polarization of
\(\sum_{k\ge1}k|\widehat{P(b_*+2a_*\cos\theta)}_k|^2\).
The theorem explicitly allows varying biorthogonal ensembles and a right limit; compact support avoids tail issues. Joint moment convergence follows by cumulant polarization of all polynomial linear combinations. Independence of the blocks gives the same conclusion for their union (and doubles the common limit covariance).

First-order limits exist as well: for a fixed polynomial \(P\), expectation of its block sum is \(\sum_{k<\ell}(P(J))_{kk}\) for the half-infinite Jacobi recurrence matrix \(J\). Each diagonal depends only on finitely many local coefficients, uniformly bounded. For \(k/m\to\varrho>0\) the preceding limits give the integral of \(P(b(\varrho)+2a(\varrho)\cos\theta)\) over uniform θ. Riemann summation away from \(\varrho=0\) and boundedness on its arbitrarily short omitted interval give the normalized limit. This also shows that the limit of \(m^{-1}\mathbb E\operatorname{Tr}C\) is at least2: the limiting diagonal of each \(x\) block is nonnegative. Thus \(C\) has a second-order limit distribution in the standard sense (normalized trace-means have limits, unnormalized trace covariances have limits, and all unnormalized trace cumulants of order ≥3 vanish). All claims about boundary \(c=1\) follow from the same nondegenerate Laurent limit, not a regularity assumption at its lower spectral edge.

\(W=GG^*/n\) has a second-order limit distribution by the standard complex Wishart polynomial fluctuation theorem (Mingo–Speicher, Part I, *Gaussian and Wishart matrices and cyclic Fock spaces*, J. Funct. Anal.235 (2006) 226–270, also the finite Wick expansion in genus and aspect ratio). In the setting \(m/n\to c>0\), scaling by n instead of m merely multiplies the monomials by known powers of a deterministic converging factor \(m/n\); no rate needed for exact centering. \(C\) and \(W\) are independent and \(W\) is unitarily invariant; Corollary3.16 of Mingo–Śniady–Speicher, *Second order freeness and fluctuations of random matrices II. Unitary random matrices*, Adv. Math.209 (2007) 212–240, arXiv:math/0405258 https://arxiv.org/pdf/math/0405258 (PDF p27), gives a joint second-order limit distribution and second-order freeness. Therefore for every finite set of polynomials,
\[
 \big(\operatorname{Tr}P_j(X)-\mathbb E\operatorname{Tr}P_j(X)\big)_j
\]
converges jointly Gaussian with all mixed moments; the normalized trace means converge. The matrices in the theorem are of size m (even on triangular n sequence). We only need existence of the polynomial covariances, not their explicit free-probability evaluation.

For the extension to \(x\log x\), a generic polynomial approximation in eigenvalue sup norm alone is insufficient, because sums have m terms and derivatives of xlogx diverge at zero. The following new-to-this-application bound controls the **centered** trace remainder in a uniform variance norm using the singular-value formulation.

## 4. Uniform Poincaré control via singular values

We can realize the unordered eigenvalues of \(X\) using the independent Jacobi blocks of Section2 and an independent Gaussian \(G\). Given their \(x_i\), set \(\phi_i=\arccos x_i\in(0,\pi)\), \(D=\mathrm{diag}(2\cos(\phi_i/2))\), \(L=D H\). Conditional on \(C\)'s eigenvalues, left-unitary Gaussian invariance gives the law of the eigenvalues of \(X\) as \(LL^*\); choose the within-block angle order arbitrary but fixed, e.g. sorted. No eigenvector differentiation is required.

A block's density in the sorted region \(0<\phi_1<\cdots<\phi_\ell<\pi\) is proportional to
\[
 \prod_i \sin(\phi_i/2)^{2\alpha+1}\cos(\phi_i/2)^{2\beta+1}
 \prod_{i<j}\sin((\phi_i+\phi_j)/2)^2\sin((\phi_j-\phi_i)/2)^2.
\]
This is obtained from \(dx=\sin\phi\,d\phi\) and the cosine difference formula; order reversal has no effect. The negative log density has Hessian bounded below by \((\ell-1)I\): endpoint terms are convex since their exponents in (4) are nonnegative; each pair contributes quadratic form
\[
 \tfrac12\csc^2((\phi_i+\phi_j)/2)(v_i+v_j)^2
 +\tfrac12\csc^2((\phi_j-\phi_i)/2)(v_j-v_i)^2
 \ge v_i^2+v_j^2.
\]
Summing gives the bound. The ordered region is convex; the classical Brascamp–Lieb/strong-log-concavity Poincaré inequality gives \(\operatorname{Var} F\le(\ell-1)^{-1}\mathbb E\|\nabla_\phi F\|^2\). To apply with singular endpoints, restrict to nested convex compact subchambers \(\phi_1>\epsilon,\ \phi_{j+1}-\phi_j>\epsilon,\ \phi_\ell<\pi-\epsilon\), where the potential is smooth and Hessian bound unchanged; the strong convexity Poincaré inequality for density restricted to a convex domain holds with reflecting boundary (also follows by smooth convex penalization). Pass to limit by monotone domain expansion and dominated integrability of function/gradient. The exponents \(-1/2\) give zero endpoint coefficient, hence no negative-curvature term at the hard edge. For all large m both \(\ell\ge2\). Tensorizing independent blocks and Gaussian variables (real and imaginary entries of \(G\) each variance 1/2) yields
\[
 {\rm Var}(F)\le\mathbb E\mathcal E(F),\qquad
 \mathcal E(F)=\tfrac12\|\nabla_G F\|_F^2+
 \sum_{b=e,o}\frac{\|\nabla_{\phi_b}F\|^2}{\ell_b-1}. \tag{6}
\]
These are ordinary Euclidean derivatives in real coordinates, no unproved measure comparison to Haar group.

For a real function \(r(x)\) on \(x\ge0\) such that \(g(s)=r(s^2)\) is \(C^1\) for \(s\ge0\) with \(g'(0)=0\), let \(F=\operatorname{Tr}r(LL^*)=\sum_{i\le m}g(s_i(L))\). The singular-value derivative or the Hoffman–Wielandt/Mirsky inequality plus local Lipschitz estimate gives
\[
 \|\nabla_L F\|_F\le\sqrt m\sup_{0\le s\le\|L\|_{\mathrm{op}}}|g'(s)|.
\]
Indeed the directional derivative of a sum of singular-value functions is bounded by \(\sqrt m \sup|g'|\) times Frobenius perturbation, using the segment mean-value inequality and the square-summed difference of ordered singular values. It is enough to have this a.e. for locally Lipschitz \(F\); no differentiability at repeated singularities is required. Extending the interval by an arbitrarily small amount then shrinking gives the same bound. Since \(\|D\|_{\rm op}\le2\), and the derivative of \(2\cos(\phi/2)\) is bounded by 1,
\[
 \|\nabla_G F\|_F\le\frac2{\sqrt n}\|\nabla_L F\|_F,\qquad
 \|\nabla_\phi F\|\le\|H\|_{\rm op}\|\nabla_L F\|_F.
\]
For the last estimate, a directional angle variation changes \(L\) by \(\mathrm{diag}(d_i'v_i)H\), whose Frobenius norm is at most \(\|H\|_{\rm op}\|v\|\). Thus with a constant uniform in the sequence,
\[
 \mathcal E(F)\le C(1+\|H\|_{\rm op}^2)
 \sup_{0\le s\le2\|H\|_{\rm op}}|g'(s)|^2. \tag{7}
\]
This bound is the crucial step: no derivative division by small singular values.

The Gaussian matrix \(H=G/\sqrt n\), \(m\le n\), has \(\|H\|_{\rm op}\) bounded in every fixed moment uniformly, and for a sufficiently large absolute K, \(\mathbb E[(1+\|H\|_{\rm op})^r\mathbf1_{\|H\|_{\rm op}>K}]\to0\) for every fixed r (even exponentially). For completeness use a 1/4-net on each complex unit sphere, of cardinal ≤9^{2m} and ≤9^{2n}; \(\|H\|_{\rm op}\) is bounded by twice the maximum of \(|u^*Hv|\) over the two nets. Each such complex Gaussian has variance \(1/n\), tail \(e^{-nt^2}\). Union bound and integration give the assertions for any sufficiently large fixed K. This also handles fixed polynomial growth of any derivative outside the approximation interval.

For \(f(x)=x\log x\), \(s\mapsto f(s^2)\) has derivative \(2s(1+\log s^2)\) for \(s>0\), extending continuously with value0 at s=0. Extend as an odd function to \([-2K,2K]\); approximate uniformly to accuracy \(\varepsilon\) by an odd polynomial (symmetrize Weierstrass approximation). Its integral from zero is an even polynomial \(P(s^2)\), so \(P\) is an ordinary polynomial, with \(P(0)=f(0)=0\). Both value and singular derivative approximation are uniform on the compact interval, the latter within \(\varepsilon\).

Apply (6)–(7) with \(r=f-P\). On \(\|H\|\le K\) the bound is \(C_K\varepsilon^2\); on the complement the derivative grows only polynomially with \(\|H\|\) (fixed P), so expectation on that complement tends to zero. Consequently
\[
 \limsup_{m,n\to\infty}\operatorname{Var}[\operatorname{Tr}(f-P)(X)]
 \le C_K\varepsilon^2. \tag{8}
\]
Also uniform value approximation and operator tails show the normalized expected f trace is the limit of normalized polynomial traces; in particular \(\mathbb E B_m\) has a finite deterministic limit. All \(f(0)\) uses continuous extension. This argument covers the square case \(c=1\), where assuming a positive spectral gap would be invalid.

## 5. Gaussian extension and centered moments

By Section3 each polynomial vector together with \(\operatorname{Tr}X\), centered by exact means, has a Gaussian limit with finite covariances. Let \(P_k\) approximate f with derivative error tending to zero on the fixed compact interval. Bound (8) shows the centered vectors' \(L^2\) approximation errors vanish in the iterated limit. Their limiting covariance matrices therefore form a Cauchy sequence entrywise: use \(\sqrt{\operatorname{Var}(\cdot)}\) triangle inequality and Cauchy–Schwarz; boundedness of all these variance norms follows from comparison to any fixed approximating polynomial. Thus the covariance of the actual centered pair converges to its limiting matrix \(\Sigma\). Convergence in distribution follows via characteristic functions and \(L^2\) control of the difference, then letting k→∞. Explicitly,
\[
 (m(A_m-\mathbb E A_m),m(B_m-\mathbb E B_m))\Rightarrow N_2(0,\Sigma),
\]
with covariance convergence, possibly degenerate as a vector. It is not assumed that second-order freeness directly applies to non-polynomial f.

We require uniform higher moments both for the entropy normalization and the all-moments statement. For \(r=f\) or the polynomial \(r(x)=x\), the bound (7) gives uniformly bounded \(\mathbb E[\mathcal E(F)^p]\) for every fixed \(p\), by the Gaussian operator norm moments. Together with (6) this yields bounded all even moments of \(Z=F-\mathbb E F\). Here is an explicit induction: starting with variance bound, apply (6) to \(Z^k\) for integers \(k\ge2\):
\[
 \mathbb E|Z|^{2k}\le(\mathbb E Z^k)^2
 +k^2\mathbb E[|Z|^{2k-2}\mathcal E(F)]
 \le(\mathbb E Z^k)^2+k^2(\mathbb E|Z|^{2k})^{1-1/k}
 (\mathbb E\mathcal E(F)^k)^{1/k}.
\]
The first term is bounded by the previous \(2k-2\) moment, and the last sublinear power can be absorbed to bound the \(2k\)-th moment. All finite-dimensional moments exist from polynomial growth in Gaussian norm and bounded angles; standard truncation applies if needed in (6). Thus centered trace moments of every order are uniformly bounded. Their convergence follows from the distributional limit and uniform integrability from still higher moments. This argument also applies to polynomial traces, consistently with the prior CLT.

## 6. Exact normalization and variance

Let \(a_m=\mathbb E A_m,\ b_m=\mathbb E B_m\); they converge to \(a>0,\ b_0\), respectively, by Sections3 and4. In particular \(\mathbb E A_m=m^{-1}\mathbb E\operatorname{Tr}C\), since \(\mathbb E W=I\), and the first-order population limit is at least2. Write \(\Delta A=A_m-a_m,\ \Delta B=B_m-b_m\); moments satisfy \(\mathbb E|\Delta A|^p+\mathbb E|\Delta B|^p=O(m^{-p})\) for each fixed p.

On \(|\Delta A|\le a_m/2\), Taylor of (2), or exact expansion of inverse and log, yields
\[
 S-\log m-(\log a_m-b_m/a_m)
 =\left(\frac1{a_m}+\frac{b_m}{a_m^2}\right)\Delta A
  -\frac{\Delta B}{a_m}
 +O((\Delta A)^2+|\Delta A\Delta B|).
\]
All constants uniform since \(a_m\) bounded away from zero and \(b_m\) bounded. After multiplying by m the remainder tends to zero in every fixed \(L^p\) on this event. On its complement, the entropy bound \(0\le S\le\log m\) controls the unexpanded quantity by \(O(m\log m)\); the complement has probability \(O(m^{-r})\) for arbitrary fixed r by the high-moment bound of ΔA, and the linear terms have bounded uniform high moments. Thus the scaled remainder on the complement also vanishes in every fixed \(L^p\). Centering the equation by the true entropy mean only subtracts the mean of the vanishing \(L^p\) remainder. It follows that \(m(S-\mathbb E S)\) converges Gaussian with variance equal to the limit of its actual variance, and with every absolute moment.

The exact variance from source Eq.(12) is
\[
 V_{m,n}
 =-\psi_1(mn-m^2/2+1)
 +\frac{2n(2n+m)-m^2+1}{2n(2mn-m^2+2)}\,\psi_1(n+1/2).
\]
Using \(\psi_1(x)\sim1/x\), one computes
\[
 m^2 V_{m,n}
 \longrightarrow-\frac{2c}{2-c}
 +\frac{c(4+2c-c^2)}{2(2-c)}
 =\frac{c^2}{2}>0.
\]
This elementary consequence of prior variance is not claimed new; it certifies the limiting scalar Gaussian variance, ruling out degeneracy. Multiplying by \(n/m\to1/c\) gives (1), including all moments. For \(m=n\) or any \(m/n\to1\), no other rate assumption or separate hard-edge theorem is needed.

## 7. Scope, prior, and review status

The result answers exactly Wei Eq.(16) for the induced physical fixed-trace Bures-Hall ensemble on complex states, both rectangular and square limiting aspect ratios. No claim for arbitrary \(\alpha>-1\) outside physical integer-dimensional sampling, real/quaternion versions, vanishing ratio \(m/n\to0\), non-Gaussian Ginibre replacements, finite-size convergence rates, or mesoscopic CLTs. The proof additionally shows Gaussian centered global linear statistics for functions whose singular-value version \(g(s)=f(s^2)\) is \(C^1\), with \(g'(0)=0\), and whose values and derivatives have at most polynomial growth, in the same proportional setting, together with covariance and moment convergence, by exactly Sections3–5. No claim of universal limiting covariance independent of the aspect ratio or of a new general CLT theorem for existing classical ensembles.

* Prior Wei 2020 variance/mean and 2025 skewness, 2026 spectral moments directly checked above. Source conjecture is actual distributional convergence.
* Prior induced Bures representation Sarkar–Kumar arXiv1901.09587, Eqs7,34; Forrester–Kieburg 2016.
* Prior parity decomposition of singular values for even unitary ensembles Bornemann–Forrester arXiv1503.07383 Eq5, citing earlier result; direct Gram determinant proof given to ensure exact physical parameters. No first split claim.
* Prior Breuer–Duits JAMS2017 Thm2.1, Cor2.2, Section5 moment proof and right-limit method; exact triangular recurrence limit checked. Classical Jacobi polynomials.
* Prior Mingo–Speicher Part I Wishart second-order limit; Mingo–Śniady–Speicher Part II Thm3.15/Cor3.16 independent unitarily invariant family criterion, directly checked. No general free probability novelty.
* Standard strong log-concavity Brascamp–Lieb Poincaré inequality, Gaussian Poincaré, Euclidean subchamber approximation, singular-value perturbation inequality, Weierstrass, and delta method are prior. The explicit angle strong-convexity and singular-value weighted approximation are the mechanism permitting the endpoint and all ratios in this Bures model, rather than invoking an unverified extension to non-polynomial free trace statistics.
* Live internal repo exact source 2006.13746 was absent when checked before investment and prior to freeze; conventional indexed source/title/Bures-Hall entropy CLT/second-order-freeness and 2025–26 follow-up searches identified no completed exact entropy CLT. Specialist direct registry coverage remains incomplete. No absolute novelty or publication claim.
