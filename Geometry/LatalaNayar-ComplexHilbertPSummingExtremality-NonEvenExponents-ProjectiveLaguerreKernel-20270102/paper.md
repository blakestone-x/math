# Complex Hilbert p-summing extremality also fails at every non-even exponent

## Abstract

The real Latała–Nayar Hilbert-extremality question has a negative answer for every non-even p>2 and every real dimension n≥2, by a negative spherical absolute-power kernel mode (separate companion). We establish the exact complex analogue, with complex dimension n≥2 and real-analytic complex norms arbitrarily close to Hilbert norm. A bidegree harmonic and its complex Gaussian conditional Laguerre polynomial provide the negative eigenvalue. In complex dimension two at p=3, the four tetrahedral projective directions already give an explicit strict example. The self-testing integral is universally Hilbert-bounded precisely at the even exponents. The full p=4 bound follows from the previously established complex sharp fourth sensitivity theorem; no other even-exponent full bound is asserted.

## 1. Normalization and extremal problem

On a complex n-dimensional Banach space F, let
\[
\pi_p(F)^p=\sup_{(x_i)}\frac{\sum_i\|x_i\|^p}
{\sup_{\|y\|_{F^*}\le1}\sum_i|\langle x_i,y\rangle|^p}
\]
denote the absolute p-summing norm of its identity, where the complex dual is represented in fixed coordinates by the Hermitian pairing. Let σ be uniform probability on the complex unit sphere and
\[
c_{n,p}^{\mathbb C}=\int|\langle u,e_1\rangle|^p\,d\sigma(u)
=\frac{\Gamma(1+p/2)\Gamma(n)}{\Gamma(n+p/2)}.
\tag{1}
\]
The expression follows by complex Gaussian polar decomposition, or the Beta(1,n−1) law of the squared first coordinate. The complex Hilbert p-summing value is exactly \((c_{n,p}^{\mathbb C})^{-1/p}\). For the upper inequality average the denominator of the definition over unit dual directions. For the lower inequality approximate σ by finite atomic probabilities and use uniform convergence on the compact family of unit test directions.

**Theorem.** In every complex dimension n≥2, for every real non-even p>2, there is a complex normed space F arbitrarily close to \(\ell_2^n(\mathbb C)\) in Banach–Mazur distance with
\[
\pi_p(F)>\pi_p(\ell_2^n(\mathbb C)).
\tag{2}
\]
Its norm is real analytic away from zero, and every strict comparison admits a finite-vector witness.

The proof is an adaptation of the real harmonic-kernel mechanism, but the exact complex spherical multiplier is derived independently below.

For a finite spanning measure μ on complex n-space, define
\[
H_\mu(y)^p=\int|\langle x,y\rangle|^p\,d\mu(x),\qquad
S_p(\mu)=\int H_\mu^*(x)^p\,d\mu(x),
\quad H_\mu^*(x)=\sup_{H_\mu(y)\le1}|\langle x,y\rangle|.
\]
These are complex norms H and H*, with spanning interpreted over the complex field. For compactly supported μ, the identity p-summing comparison for the space with norm H* gives
\[
\pi_p(F)^p\ge S_p(\mu).
\tag{3}
\]
For finite μ=Σ w_iδ_{u_i}, apply the definition to \(x_i=w_i^{1/p}u_i\): the denominator is exactly one. For general compact support, approximate by finite positive atomic measures, keeping the norm fixed; the strong integral converges by continuity and the weak integral uniformly over the compact unit ball of H by equicontinuity and finite nets. In particular, for probability μ on the sphere,
\[
\pi_p(F)^p\ge S_p(\mu)\ge
\int\frac{d\mu(u)}{\int|\langle u,v\rangle|^p\,d\mu(v)}.
\tag{4}
\]
The last inequality uses the single test \(y=u/H_\mu(u)\) in the dual norm. Conversely, each finite sequence in a complex space has p-summing ratio at most the sensitivity of its counting measure on its complex span: if W is the weak moment to power 1/p then \(H_\mu(y)\le W\|y\|_{F^*}\) and duality reverses this inequality. For a proper span use complex Hahn–Banach to evaluate the weak norm on the span. A measure of smaller dimension can be extended by adding unit atoms on new independent axes, preserving its old restricted dual norm. Thus the supremum p-summing problem is again exactly the supremum of finite spanning total sensitivities in fixed complex dimension.

## 2. Projective harmonic multiplier

Let a=p/2>−1 and let P be a polynomial on complex n-space, homogeneous of bidegree (j,j) in z and conjugate z, satisfying
\[
\sum_{\ell=1}^n\partial_{z_\ell}\partial_{\bar z_\ell}P=0.
\]
Write Y=P restricted to the sphere. For every unit y we claim
\[
\int|\langle u,y\rangle|^{2a}Y(u)\,d\sigma(u)
=c_{n,2a}^{\mathbb C}\,b_j(n,a)Y(y),
\quad
b_j(n,a)=\prod_{r=0}^{j-1}\frac{a-r}{n+a+r}.
\tag{5}
\]
To prove this, let G be a standard complex Gaussian vector with density \(\pi^{-n}e^{-|z|^2}\), write G=RΘ with independent radial variable R and uniform Θ, and rotate y to e1 by a unitary map. For a single complex Gaussian Z, the squared magnitude X is unit exponential. The finite Gaussian moment formula
\(\mathbb E Z^m\bar Z^k=0\) for m≠k and m! for m=k shows that transverse conditional averaging of P is exactly
\[
\mathbb E[P(G)\mid G_1=t]
=(e^{\sum_{\ell\ge2}\partial_{z_\ell}\partial_{\bar z_\ell}}P)(te_1).
\]
By harmonicity, commuting constant derivatives and bidegree, this equals
\[
(e^{-\partial_{z_1}\partial_{\bar z_1}}P)(te_1)
=P(e_1)L_j^\#(|t|^2),
\quad
L_j^\#(x)=\sum_{r=0}^j
\frac{(-1)^r(j!)^2}{r!((j-r)!)^2}x^{j-r}.
\tag{6}
\]
Indeed the transverse heat operator is finite, and 
\( \partial_{z_1}^r\partial_{\bar z_1}^r (z_1^j\bar z_1^j)=((j!)/(j-r)!)^2 |z_1|^{2(j-r)}\).
The scalar monic Laguerre polynomial in (6) satisfies the Rodrigues identity \(e^{-x}L_j^\#(x)=(-1)^j(d/dx)^j(x^j e^{-x})\), by the ordinary product differentiation formula. Consequently
\[
\frac{\mathbb E X^aL_j^\#(X)}{\mathbb E X^a}
=\prod_{r=0}^{j-1}(a-r).
\tag{7}
\]
For example prove this first at every integer a≥j by j integrations by parts, with vanishing endpoints, and then extend by polynomial identity: expanding (6) and using \(\Gamma(a+s+1)/\Gamma(a+1)=\prod_{r=1}^s(a+r)\) makes the left side a polynomial in a throughout a>−1. Finally, \(R^2\) has Gamma(n,1) law, so \(\mathbb E R^{2a+2j}/\mathbb E R^{2a}=\prod_{r=0}^{j-1}(n+a+r)\). This proves (5) for every y by unitary covariance. No normalization of surface area is hidden, since σ is probability.

For p>2 non-even, choose j=⌊a⌋+2; then exactly one numerator in b_j is negative and |b_j|<1. The real polynomial
\[
Y(u)=\Re(u_1^j\overline{u_2}^{\,j})
\]
is nonzero, harmonic of bidegree (j,j), phase invariant, of zero mean, and satisfies |Y|≤1. Harmonicity follows because each complex coordinate in either monomial appears only holomorphically or only antiholomorphically; zero integral also follows by rotating the first coordinate phase. For μ_t=(1+tY)σ and 0<|t|<1, (5) gives
\[
H_t(y)^p=c|y|^p(1+t bY(y/|y|)),
\qquad c=c_{n,p}^{\mathbb C},\quad b=b_j(n,a)<0.
\tag{8}
\]
Substituting into (4),
\[
\pi_p((\mathbb C^n,H_t^*))^p
\ge c^{-1}\int\frac{1+tY}{1+t bY}\,d\sigma
=c^{-1}\left[1-t^2 b(1-b)
\int\frac{Y^2}{1+t bY}\,d\sigma\right]>c^{-1}.
\tag{9}
\]
The identity uses only \(\int Y=0\); the strict inequality is exact for every allowed t. Compact approximation gives the finite witness.

Formula (8) shows that H is a complex norm real analytic off zero, and it converges uniformly on the unit sphere to \(c^{1/p}|\cdot|\) as t→0. For the analyticity of the dual, the Hessian of the real strictly convex function H^p/p, in real direction v, is
\[
D^2(H^p/p)(y)[v,v]=\int\left(|A|^{p-2}|B|^2+
(p-2)|A|^{p-4}(\Re(\overline A B))^2\right)d\mu_t(u),
\quad A=\langle u,y\rangle,\ B=\langle u,v\rangle.
\]
At A=0 interpret the second term as zero, its absolute value being bounded by a constant times |A|^{p−2}|B|². Differentiation under the integral is justified by p>2 and compact support. For y,v≠0 the first term is strictly positive on the complement of two null complex equators; hence the Hessian is positive definite. Real Fenchel conjugation, with pairing Re〈x,y〉, gives (H*)^{p'}/p' since phase rotation achieves absolute pairing and the radial supremum is the usual scalar Young dual. Strict convexity, superlinearity, and analytic positive Hessian imply the gradient is bijective off zero with analytic inverse. Thus H* is real analytic off zero. Two-sided norm bounds from (8) and their duals prove convergence in complex Banach–Mazur distance to one. This completes (2).

## 3. Four explicit vectors in complex dimension two at p=3

Put \(u_0=(1,0)\) and
\[
u_s=(1/\sqrt3,\sqrt{2/3}\,e^{2\pi i(s-1)/3}),
\qquad s=1,2,3.
\]
They are unit vectors, and \(|\langle u_i,u_j\rangle|^2=1/3\) for all distinct i,j: for indices ≥1 this follows from the real part −1/2 of the nontrivial cube roots of unity. Thus these are the standard tetrahedral equiangular projective lines, not a new SIC construction. Let μ be uniform on these four directions. Then
\[
H_\mu(u_i)^3=A=(1+1/\sqrt3)/4 < 2/5=c_{2,3}^{\mathbb C},
\]
where the strict comparison is equivalent to \(25<27\). The test vectors \(x_i=4^{-1/3}u_i\) give
\[
\pi_3((\mathbb C^2,H_\mu^*))^3\ge 1/A>5/2
=\pi_3(\ell_2^2(\mathbb C))^3.
\]
The strict inequality is entirely algebraic.

## 4. Exact even-exponent phase for self-testing

For p=2k an even positive integer, \(K(u,v)=|\langle u,v\rangle|^{2k}\) is nonnegative and positive semidefinite: it is the Gram kernel of the complex tensor \(u^{\otimes k}\otimes\bar u^{\otimes k}\). Against σ its mean in either variable is the constant c in (1). For any spanning spherical probability μ put \(D(u)=\int K(u,v)d\mu(v)>0\) and \(s(u)=1/D(u)\). Positivity on the finite signed measure \(s\mu-(\int s\,d\mu)\sigma\) gives
\[
c(\int s\,d\mu)^2\le \iint K(u,v)s(u)s(v)d\mu(u)d\mu(v).
\]
The kernel is real and nonnegative, so \(2ab\le a^2+b^2\) and symmetry show that the last expression is at most \(\int s(u)^2 D(u)d\mu(u)=\int s\,d\mu\). Hence the self-testing integral in (4) is at most 1/c, attained by σ. Together with (9) this gives the exact parity phase of the self-testing inequality for complex n≥2, p≥2.

For the full p-summing constant at p=4, the already established sharp complex sensitivity theorem gives \(S_4(\mu)\le n(n+1)/2\) for every finite spanning measure, and the reverse norm-transfer bound in §1 therefore proves the Hilbert maximum since \(c_{n,4}^{\mathbb C}=2/[n(n+1)]\). This is only a corollary of that prior theorem; the full even p≥6 comparison is not asserted here.

## Sources and scope

The real Banach question is Rafał Latała and Piotr Nayar, *Hadamard products and moments of random vectors*, Advances in Mathematics 375 (2020), 107414, DOI 10.1016/j.aim.2020.107414, arXiv:1907.09812, after Corollary 2, author manuscript p. 2: https://www.mimuw.edu.pl/~rlatala/papers/Zpoptimalrev.pdf#page=2 . The complex comparison studied here is the natural field analogue, not asserted to be literally included in the source's real formulation. The separate real companion establishes the negative answer, and the present work independently derives the projective harmonic multiplier and the complex negative result. The finite tetrahedral configuration is classical. The p=4 positive result is imported from the previous complex L4 sensitivity/ETF/SIC companion. The immutable real companion is https://github.com/blakestone-x/math/blob/19bc6690ae08f6a4eda542f197b95943d1227a8c/Geometry/LatalaNayar-HilbertPSummingExtremality-NegativeEveryNonEvenExponentAllDimensions-HarmonicKernel-20270102/paper.md . The immutable complex L4 sensitivity theorem is https://github.com/blakestone-x/math/blob/19bc6690ae08f6a4eda542f197b95943d1227a8c/Geometry/L4Sensitivity-FiniteRowSharpBound-EquiangularTightFrameCharacterization-20270102/proof.md . No external peer review or formal proof is claimed.

## Independent checks and current-source scope

Three independent cold readers reconstructed the 11,130-byte mathematical text, including complex Gaussian finite transverse heat operator, bidegree harmonicity, monic Laguerre scalar moment identity and radial Gamma ratio, exact negative projective eigenvalue, analytic dual and real Hessian, tetrahedral comparison, and even self-testing positive-kernel argument. All reported no mathematical gap under the separately pinned complex p=4 sensitivity theorem. Focused complex identity p-summing/Hilbert/non-even searches found only the actual real Latała–Nayar problem and adjacent complex convexity resources. Fresh 09:05 UTC raw World Research State 14,045 / AI Research Review 5,368 title and abstract sweep for Latała/p-summing found only unrelated S-inequality and Khintchine records. The scoped complex claim is distinct from the two immutable real and fourth-moment parents pinned above; no global priority, external review or formal verification is asserted.

The director independently reconstructed the 12,545-byte final version, verifying complex Gaussian heat conditioning, the Rodrigues polynomial identity and Gamma ratio, the negative projective multiplier, analytic dual Hessian inverse, exact tetrahedral strictness, even positive-kernel phase and the pinned complex p=4 source. No gap found.
