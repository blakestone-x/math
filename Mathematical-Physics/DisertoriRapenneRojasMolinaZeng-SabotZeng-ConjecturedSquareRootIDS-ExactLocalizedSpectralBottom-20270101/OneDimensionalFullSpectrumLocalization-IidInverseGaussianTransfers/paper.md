# Full-spectrum localization of the one-dimensional Sabot–Zeng operator by independent inverse-Gaussian transfer matrices

Blake Stone — January 1, 2027

## Abstract

For every fixed positive coupling, the one-dimensional Sabot–Zeng supersymmetric random Schrödinger operator has almost surely pure point spectrum with exponentially decaying eigenfunctions and strong dynamical localization on every compact energy interval. The potential is correlated, but it has an exact two-sided representation by independent oriented inverse-Gaussian edge variables. An explicit energy-dependent transfer matrix in an edge-coordinate gauge is independent and identically distributed. Its Lyapunov exponent is positive at every real energy: at zero the matrices are triangular with a strictly nonzero drift, while at every other energy the generated group is noncompact and strongly irreducible. Crucially, positivity alone is not used as a substitute for spectral localization: uniform directional lower-tail growth and an independent last-edge anti-concentration estimate give the finite-volume Green-function suitability required by the bootstrap multiscale analysis. We thereby strengthen the low-dimensional lower-edge answer to Open Question 3 of Disertori–Rapenne–Rojas-Molina–Zeng to the entire spectrum in dimension one. The statement concerns the actual stationary correlated field, not an independent-site replacement.

## 1. Statement and conventions

Fix \(W>0\). Let \(\beta=(\beta_i)_{i\in\mathbb Z}\) have the stationary Sabot–Zeng potential law with nearest-neighbor coupling \(W\). Use the normalized operator
\[
 (Hf)_i=-f_{i+1}-f_{i-1}+\frac{2\beta_i}{W}f_i.
 \tag{1}
\]
This is \(H_\beta/W\) in [D, Eq. (10)], and differs by a deterministic positive factor from the unnormalized operator commonly denoted \(H_\beta\). All spectral conclusions transfer to the latter by scaling energy. The operator is essentially self-adjoint on finitely supported vectors, with self-adjoint domain that of its diagonal multiplication operator, since hopping is bounded. It is nonnegative, as is also immediate from the factorization in Section 2 below.

**Theorem 1.** For every fixed \(W>0\), the spectrum of (1) is almost surely pure point (the spectral measures are pure point) and its eigenfunctions decay exponentially. For every compact interval \(I\subset\mathbb R\), every \(p\ge0\), and every lattice site \(x\),
\[
 \mathbb E\left[
 \sup_{\|g\|_\infty\le1}
 \sum_{y\in\mathbb Z}(1+|y-x|)^p
 \left|\langle\delta_y,g(H)1_I(H)\delta_x\rangle\right|^2
 \right]<\infty .
 \tag{2}
\]
Here the supremum is over bounded Borel functions \(g\). In particular it bounds all time evolution on the projected compact energy range. A common probability-one event for all compact intervals, powers, and lattice starting sites follows via countable interval and integer-power exhaustion. There is no assertion of uniformity in the coupling or in unbounded energy ranges.

The standard nearest-neighbor transfer matrices at every fixed deterministic real energy \(e\) have positive top Lyapunov exponent \(\gamma(e)>0\). At zero,
\[
 \gamma(0)=-\mathbb E\log A_0>0,
 \tag{3}
\]
where \(A_0\) is the inverse-Gaussian random variable in (4).

The primary motivating problem is [D, printed pp. 9–10, Open Question 3], which asks about dynamical localization at the spectral band edges for arbitrary fixed \(W\), especially weak disorder. The prior [L] establishes full lower-edge localization for all positive \(W\) in dimensions 1 and 2 using zero-energy Green estimates. The result here is full spectrum in dimension 1, including all strictly positive energies where positivity of zero-energy inverse entries no longer applies. We do not claim full-spectrum localization in dimension 2.

## 2. Exact stationary inverse-Gaussian edge representation

Let \(A_i\), indexed by \(i\in\mathbb Z\), be independent identically distributed positive variables with density
\[
 \rho_W(a)=\sqrt{\frac{W}{2\pi}}\,
 a^{-3/2}\exp\!\left[-\frac W2(a+a^{-1}-2)\right],
 \qquad a>0 .
 \tag{4}
\]
This is the inverse-Gaussian law with mean 1 and shape \(W\). Its density is bounded, and both \(A_i\) and \(A_i^{-1}\) have moments of every positive order. The familiar inverse-Gaussian integral, or elementary Gaussian integration, gives
\[
 \mathbb E\exp[-\tfrac W2(sA_i+t/A_i)]
 =(1+t)^{-1/2}\exp[-W(\sqrt{(1+s)(1+t)}-1)]
 \tag{5}
\]
for \(s,t\ge0\). Indeed the integral of \(a^{-3/2}\exp[-(b a+c/a)/2]\) on \((0,\infty)\) is \(\sqrt{2\pi/c}\exp[-\sqrt{bc}]\) for \(b,c>0\).

Define
\[
 2\widetilde\beta_i=W(A_i+A_{i-1}^{-1}).
 \tag{6}
\]
For every finitely supported nonnegative \(\lambda\), the Laplace transform of \(\widetilde\beta\) is, by (5),
\[
 \begin{aligned}
 \mathbb E e^{-\sum_i\lambda_i\widetilde\beta_i}
 &=\prod_{i\in\mathbb Z}
 \mathbb E e^{-\frac W2(\lambda_i A_i+\lambda_{i+1}/A_i)}\\
 &=\prod_{i\in\mathbb Z}(1+\lambda_i)^{-1/2}
  \exp[-W\sum_{i\in\mathbb Z}
  (\sqrt{(1+\lambda_i)(1+\lambda_{i+1})}-1)] .
 \end{aligned}
 \tag{7}
\]
Only finitely many factors differ from 1. This is exactly the stationary Sabot–Zeng transform [SZ, Proposition 1]; see also [D, Eq. (3)]. Uniqueness of finite-dimensional Laplace transforms proves equality in law of the entire field. Thus (6) is an exact stationary representation, including the correlations of adjacent sites. It is consistent with the classical independent inverse-Gaussian tree edge ratios [CZ, Section 2]. It needs no choice of a distinguished finite pin.

The operator in this representation satisfies on finitely supported \(f\)
\[
 \langle f,Hf\rangle
 =\sum_i\left|\sqrt{A_i}f_i-\frac{f_{i+1}}{\sqrt{A_i}}\right|^2\ge0 .
 \tag{8}
\]
All finite principal restrictions are positive definite almost surely by the finite marginal law [D, Theorem 4]. The law is stationary and ergodic because it is a shift-equivariant local factor of the iid field. Potential variables on two finite vertex sets at distance at least two are independent as families, because their sets of incident oriented edge indices are disjoint. The analogous statement for any finite collection also follows immediately.

## 3. Independent energy-dependent transfer matrices

Consider a real solution of \(Hu=eu\). Its recurrence is
\[
 u_{i+1}=(A_i+A_{i-1}^{-1}-e)u_i-u_{i-1}.
 \tag{9}
\]
Put \(v_{i-1}=A_{i-1}^{-1}u_i-u_{i-1}\) and \(v_i=A_i^{-1}u_{i+1}-u_i\). Equivalently \(v_i=(u_{i+1}-A_i u_i)/A_i\). Then (9) is exactly
\[
 \binom{u_{i+1}}{v_i}=M_{A_i}(e)\binom{u_i}{v_{i-1}},\qquad
 M_a(e)=
 \begin{pmatrix}a-e&1\\-e/a&1/a\end{pmatrix}.
 \tag{10}
\]
Its determinant is 1. For each fixed energy the matrices along the chain are iid. The standard transfer from \((u_i,u_{i-1})\) to \((u_{i+1},u_i)\) is conjugated by the two endpoint matrices
\[
 S_a=\begin{pmatrix}1&0\\1/a&-1\end{pmatrix},\qquad
 S_a^{-1}=S_a .
 \tag{11}
\]
Their log norms are integrable, and in fact have exponential moments, because of (4). For the norm of the length-\(n\) product, this changes its logarithm by at most the sum of the log norms of the two endpoint gauges. Dividing by \(n\) makes this error tend to zero almost surely: the tail probabilities at each linear threshold are summable, and Borel–Cantelli applies. Therefore the usual transfer Lyapunov exponent agrees with that of the iid matrices in (10).

Fix \(e\ne0\). The closed subgroup of \({\rm SL}(2,\mathbb R)\) generated by the support is noncompact since \(a\) ranges over all positive reals and the matrix norms grow without bound as \(a\to\infty\). It is strongly irreducible, as follows. Suppose a finite nonempty family of real projective lines is invariant. For every member \([x:y]\), continuity in \(a\in(0,\infty)\) implies \(M_a(e)[x:y]\) must be independent of \(a\), because it takes values in a finite set. Write \(z=y-ex\). The image vector equals
\[
 (a x+z,\ z/a).
\]
If \(z\ne0\), the ratio of its first to second coordinate is \(a^2 x/z+a\), a nonconstant polynomial. This is impossible. If \(z=0\), the line is \([1:e]\) and its image is \([1:0]\). The latter has \(z=-e\ne0\), also impossible in the same invariant family. Hence there is no finite invariant projective set. Proximality can also be checked directly: for sufficiently large \(a\), the trace \(a-e+1/a>2\), so \(M_a(e)\) has real eigenvalues of unequal positive absolute values. All positive moments of the matrix norm and inverse matrix norm are finite by (4).

Furstenberg's theorem now gives a unique stationary probability measure \(\nu_e\) on the real projective line and the strictly positive top exponent
\[
 \gamma(e)=\int\int \log\frac{\|M_a(e)z\|}{\|z\|}\,
                       \rho_W(a)\,da\,\nu_e(d[z])>0 .
 \tag{12}
\]
The classical result applies to noncompact strongly irreducible real \(2\times2\) unimodular products with finite logarithmic moment; see [F], and the modern form in [BL, Chapter III]. This proves positivity of the ordinary transfer exponent at every fixed \(e\ne0\).

At \(e=0\), the matrices are upper triangular with diagonal \(A_i,A_i^{-1}\). Since \(\mathbb EA_i=1\) and the distribution is nondegenerate, strict Jensen gives \(\mu=\mathbb E\log A_i<0\). The diagonal products have exponents \(\mu,-\mu\) by the strong law. The upper right entry of the product is a sum of \(n\) terms, each a product of at most \(n-1\) consecutive \(A_i\)'s and reciprocal \(A_i\)'s, with the switch at a single index. Writing \(T_j=\sum_{i=1}^j\log A_i\), each term has logarithm \(T_n-T_j-T_{j-1}\) for some \(1\le j\le n\). The strong law implies \(\max_{j\le n}|T_j-j\mu|=o(n)\); thus each logarithm is at most \(-n\mu+o(n)\) uniformly in \(j\). The \(n\) factor contributes only \(o(n)\). The growth of the second diagonal entry gives the matching lower bound. This proves (3).

## 4. Uniform directional growth, proved from the iid cocycle

We give the lower-tail estimate required later rather than assuming that Lyapunov positivity alone proves localization. Fix \(e\ne0\), abbreviate \(M=M_A(e)\), and let \(P\) denote the projective Markov transition operator induced by \(M\). The function
\[
 f([z])=\mathbb E\log(\|Mz\|/\|z\|)
\]
is continuous and bounded on the compact projective line, because the integrand is continuous and its absolute value is at most \(L=\log\|M\|\) for Euclidean operator norm (unimodular matrices have equal norms of matrix and inverse). Here \(\mathbb E e^{qL}<\infty\) for every finite \(q>0\). The projective operator \(P\) is Feller by dominated convergence.

Let \(\gamma=\gamma(e)>0\). The Cesàro averages \(N^{-1}\sum_{j=0}^{N-1}P^j f\) converge uniformly to \(\gamma\): if not, take a sequence of starting lines \(z_N\) contradicting uniform convergence, and a subsequential weak limit on the compact projective line of the empirical measures \(N^{-1}\sum_{j<N}P^{*j}\delta_{z_N}\). The difference of their pushforward by \(P^*\) and themselves, tested against any continuous function, is bounded by twice the supremum norm divided by \(N\). Thus the limit is stationary. Uniqueness gives \(\nu_e\), and integrating \(f\) contradicts the chosen sequence by (12).

For some fixed \(N\), consequently,
\[
 \inf_{\|z\|=1}\mathbb E X_z\ge N\gamma/2,\qquad
 X_z=\log\|M_N\cdots M_1z\|.
 \tag{13}
\]
The additive norm cocycle gives the equality of the expectation with the sum of iterates of \(f\). Moreover \(|X_z|\le\sum_{j\le N}L_j\). For \(0<s\le1\), the Taylor inequality
\[
 e^{-sX_z}\le1-sX_z+\tfrac12s^2 X_z^2 e^{|X_z|}
\]
has a uniformly integrable remainder, by the exponential moments above and fixed \(N\). Choosing a fixed sufficiently small \(s>0\) gives a number \(r<1\) such that
\[
 \sup_{\|z\|=1}\mathbb E\|M_N\cdots M_1z\|^{-s}\le r.
 \tag{14}
\]
Now condition successively on each completed independent length-\(N\) block, normalizing its nonzero output vector. Iteration of (14) gives \(r^k\) for \(kN\) steps. For a remaining block of length \(<N\), use \(\|M_j w\|\ge\|w\|/\|M_j^{-1}\|\) and the finite norm moments. There are constants \(C,\alpha>0\) so that
\[
 \sup_{\|z\|=1}\mathbb E\|M_n\cdots M_1z\|^{-s}\le C e^{-\alpha n}.
 \tag{15}
\]
In particular, for \(0<\kappa<\alpha/s\), there are constants \(C,c>0\) with
\[
 \sup_{\|z\|=1}
 \mathbb P\{\|M_n\cdots M_1z\|<e^{\kappa n}\}
 \le C e^{-cn}.
 \tag{16}
\]
This fixed-energy directional lower large-deviation estimate is also classical in random products (Le Page), but the short proof above uses only Furstenberg's stationary theorem and finite moments. It makes the required uniformity over the initial direction explicit. Constants may depend on \(e,W\).

## 5. Independent endpoint smoothing and the finite-volume resolvent

The transfer norm in (16) is not in itself a lower bound for the first coordinate. An independent last edge is enough here. For any unit real vector \((x,y)\), set \(z=y-ex\). Then for \(A\) distributed as (4),
\[
 \sup_{x^2+y^2=1}\mathbb P(|Ax+y-ex|\le\varepsilon)
 \le C_{e,W}\sqrt{\varepsilon}\qquad(0<\varepsilon\le1).
 \tag{17}
\]
To see this, first consider \(\varepsilon\) smaller than a positive constant depending on \(|e|\). If \(|x|\ge\sqrt{\varepsilon}/8\), boundedness of the density of \(A\) bounds the probability by \(16\|\rho_W\|_\infty\sqrt{\varepsilon}\). If \(|x|<\sqrt{\varepsilon}/8\), on \(A\le\varepsilon^{-1/2}\) one has \(|Ax|<1/8\), \(|ex|<1/8\) for sufficiently small \(\varepsilon\), and \(|y|>3/4\). Hence the displayed small absolute value is impossible on that event. The complementary probability is at most \(\mathbb E A\,\sqrt{\varepsilon}\) by Markov's inequality. Enlarging the constant covers the remaining \(\varepsilon\).

Let \(B=[a,b]\cap\mathbb Z\) be any finite interval and \(H_B\) its principal restriction, with boundary values zero. Fix an energy \(e\ne0\). Take the left Dirichlet solution \(u_{a-1}=0,u_a=1\) of (9), computed through \(b+1\). At any \(x\in[a,b]\),
\[
 z_x=(u_x,v_{x-1})\ne0
\]
is measurable with respect to the independent edge variables of indices \(a-1,\ldots,x-1\). In particular it is independent of \(A_x,\ldots,A_b\). This includes the random gauge at the left endpoint, so no assumption of independence of the original site potentials has been made.

Let \(n=b-x\). By (16), conditionally on this initial vector, except with probability at most \(Ce^{-cn}\) the vector \(z_b=M_{A_{b-1}}(e)\cdots M_{A_x}(e)z_x\) has norm at least \(e^{\kappa n}\|z_x\|\). The variable \(A_b\) is independent of \(z_b\). By (17) with \(\varepsilon=e^{-\kappa n/2}\), except with probability at most \(C e^{-\kappa n/4}\),
\[
 |u_{b+1}|\ge e^{-\kappa n/2}\|z_b\|
 \ge e^{\kappa n/2}\|z_x\|.
 \tag{18}
\]
The finite Green function to the rightmost endpoint has the exact identity
\[
 \left|(H_B-e)^{-1}(x,b)\right|=\frac{|u_x|}{|u_{b+1}|}.
 \tag{19}
\]
Indeed the vector \(u_x/u_{b+1}\) for \(x\in B\) satisfies the homogeneous equation at every site before \(b\), and its residual at \(b\) is exactly 1 by (9) and the removed right boundary term. The denominator is almost surely nonzero for the deterministic fixed energy: the finite marginal law is absolutely continuous on an open set, and the characteristic polynomial at this energy is a nonzero polynomial in the site diagonal entries. Alternatively (17) and the nonzero state at \(b\) show directly that the probability of its vanishing is zero, with the case \(u_b=0\) giving a nonzero deterministic remaining coordinate.

Since \(|u_x|\le\|z_x\|\), (18)–(19) imply
\[
 \mathbb P\{|(H_B-e)^{-1}(x,b)|>e^{-\kappa(b-x)/2}\}
 \le C e^{-c(b-x)}
 \tag{20}
\]
after adjusting \(C,c>0\) for lengths 0 or 1. The same bound for the left endpoint with \(x-a\) in place of \(b-x\) follows by reflection of the interval: the original stationary \(\beta\)-law is reflection invariant by (7). A second simultaneous independent-edge representation is therefore unnecessary. The constants are uniform in the location and length of the interval and the indicated \(x\). For every \(x\) in the middle third, the two endpoint distances are proportional to the interval length. The union bound proves that for every fixed suitability power \(\theta>0\), principal intervals of sufficiently large admissible side length are \(\theta\)-suitable at energy \(e\) with probability tending to 1 exponentially, up to a linear prefactor. The actual boundary belt in [K, Eqs. (4.21)–(4.23)] consists, on the discrete one-dimensional box of even geometric side length L, of its two endpoint lattice sites (distance L/2−1 from the center). Thus its inner-to-boundary operator norm is at most the sum of the relevant matrix entries in absolute value; that polynomial prefactor is absorbed into the exponential estimate.

We use precisely the one-layer internal hopping boundary of the principal interval. For the discrete Schrodinger operator with nearest-neighbor hopping, the resolvent identity crosses the two endpoint edges, so this is the natural boundary observable. Suitability is not being inferred from localization of the transfer product at one deterministic site without controlling the whole inner interval: the union bound is over all inner sites and both ends.

## 6. Verification of the multiscale hypotheses

We recall the applicable previously established discrete bootstrap multiscale analysis, not a new multiscale theorem. In [K] (Klein, revised survey mp_arc 04-1), the assumptions of its bootstrap theorem comprise independence at a distance, the Simon–Lieb inequality, eigenfunction decay inequality, finite-volume eigenvalue counting, a suitable Wegner estimate, and the generalized eigenfunction expansion conditions. See its Section 4.2 and Theorems 5.4, 6.1 and 6.5. Remark 4.6 explicitly permits a Hölder form \(Q\eta^\alpha L^d\), \(0<\alpha<1\), of the Wegner estimate in place of the Lipschitz form. We now check these conditions for (1).

* Independence at a distance holds for the actual finite restrictions because of (6)–(7), as already established. The independence concerns the entire sets of variables, not only pairs.
* The geometric resolvent inequality and the eigenfunction decay inequality are the ordinary deterministic discrete identities for nearest-neighbor hopping. All hopping amplitudes have absolute value 1. Splitting a principal interval across its endpoint edges and using the resolvent identity bounds the relevant cross resolvent by the product of the inner-to-boundary and boundary-to-outer resolvents, with the fixed finite boundary-edge count. Applying the same identity to a polynomially bounded generalized eigenfunction gives the eigenfunction decay inequality. The potential may be unbounded; it does not occur in the boundary hopping operator or these deterministic constants.
* The finite matrix eigenvalue count never exceeds its number of sites, so the deterministic eigenvalue counting assumption follows.
* The principal finite-volume law is the actual wired marginal law of the stationary potential, with external weights at interval endpoints; this follows from (7) or [D, Theorem 4]. The source [D, Theorem 2, Eq. (17)] proves, uniformly in the volume, energy, and \(\eta>0\), the expected normalized eigenvalue count in a window of radius \(\eta\) is at most \(4\sqrt{W/(2\pi)}\sqrt{\eta}\) for the normalized simple restriction (1). Markov gives the required Wegner probability estimate \(Q\sqrt\eta |B|\) at every energy. We use the simple/principal restriction, not the extra diagonal Dirichlet version of that source.
* The generalized eigenfunction expansion conditions are verified on the standard finitely supported operator core by choosing as the spatial weighting multiplier \(T\) the function \((1+|x|^2)^\nu\) with \(\nu>1/4\). Its inverse is Hilbert–Schmidt on \(\ell^2(\mathbb Z)\). For every spectral projection, the weighted trace is bounded deterministically by \(\sum_x(1+|x|^2)^{-2\nu}<\infty\). The usual lattice generalized eigenfunction expansion and its strengthened trace condition therefore hold, exactly as in [K, Eqs. (4.4)–(4.5) and (4.14)].

For every fixed \(e\ne0\), (20) verifies at a sufficiently large admissible length the initial finite-volume suitability from [K, Theorem 5.4], with any prescribed power greater than its required threshold and with probability exceeding the prescribed \(1-1/841\) in dimension one. This gives an open neighborhood of \(e\) in its multiscale region. At \(e=0\), we use the already available zero-energy estimate: [D, Theorem 7, Eq. (39)] bounds the fractional moment of the ratio of the principal Green entries by an exponential for all \(W>0\) in dimension one; [D, Lemma 16, Eqs. (69)–(73)] gives a uniform diagonal fractional moment for any power below \(1/2\). Their combination by Cauchy–Schwarz gives uniform exponential decay of the Green entry's \(1/8\) moment. The arbitrary-site diagonal bound follows from the same Schur formula with the nonnegative external endpoint contribution. Markov and the finite inner-to-boundary union give exactly the same initial suitability at zero. This is also the one-dimensional argument in [L] for the lower edge. In particular no positivity of the positive-energy resolvent is being invoked.

Consequently every \(e\ge0\) belongs to the multiscale region, and every \(e<0\) is outside the spectrum by (8). Theorems 6.1 and 6.5 of [K], applied to this verified multiscale region, give the pure point statement, exponentially decaying eigenfunctions, and the strong averaged Borel-functional localization estimate on each compact subinterval. The stretched-exponential spatial weight of the latter is stronger than any fixed polynomial weight in (2). For an arbitrary compact \(I\) use its finite cover by the resulting neighborhoods, split \(I\) into disjoint Borel pieces subordinate to this cover, and use the triangle inequality in the weighted \(\ell^2\) norm (which costs only the finite number of pieces, even after the supremum). Countably many compact intervals exhaust the spectrum and establish the stated common almost sure spectral conclusion. Stationarity provides the same estimates at every root.

## 7. Scope and references

The independent inverse-Gaussian ratio representation for tree VRJP, the Furstenberg theorem, random-product large-deviation methods, and the bootstrap multiscale machinery are all classical antecedents. The specific contribution is the entire-energy application to the actual stationary one-dimensional Sabot–Zeng potential: the correlated field has the exact oriented edge realization (6), the transfer cocycle is iid after the explicit gauge (10), has no exceptional nonzero energies, and the independent last-edge estimate proves the necessary finite-volume resolvent suitability. Classical one-dimensional Anderson results for iid site potentials do not directly apply to the neighboring correlations of (6). The lower-edge-only result [L] and the zero-energy estimates from [D] are explicitly credited. This manuscript makes no claim that Lyapunov positivity for general correlated models implies localization without additional hypotheses, no claim in dimension two away from the proven lower edge, and no new generic Anderson theorem.

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the vertex reinforced jump process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349. https://arxiv.org/pdf/1507.07944v4 . The stationary potential and its exact joint Laplace law.

[D] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531. https://arxiv.org/pdf/2211.10268v4 . Eqs. (3), (7)–(11), Theorems 2, 4, 7 and Lemma 16; Open Question 3, printed pp. 9–10.

[CZ] X. Chen and X. Zeng, *Speed of vertex-reinforced jump process on Galton-Watson trees*, J. Theoret. Probab. 31 (2018), 1166–1211. Classical independent inverse-Gaussian edge representation on a tree. The stationary law used here is also directly proved by (5)–(7), rather than relying on any unstated root-at-infinity construction.

[F] H. Furstenberg, *Noncommuting random products*, Trans. Amer. Math. Soc. 108 (1963), 377–428. https://people.math.harvard.edu/~ctm/home/text/class/harvard/219/21/html/home/sources/furstenberg.pdf . Classical positivity and projective stationary theorem.

[BL] P. Bougerol and J. Lacroix, *Products of Random Matrices with Applications to Schrödinger Operators*, Progress in Probability and Statistics 8, Birkhäuser (1985), Chapter III.

[K] A. Klein, *Multiscale analysis and localization of random operators*, author revised lecture notes, mp_arc 04-1, https://web.ma.utexas.edu/mp_arc/c/04/04-1.pdf ; also Panoramas et Synthèses 25 (2008), 121–159. Section 4, especially Remark 4.6, Theorems 5.4, 6.1, 6.5.

[L] B. Stone, *All-disorder low-dimensional lower-edge dynamical localization in the Sabot–Zeng model*, January 1, 2027. https://github.com/blakestone-x/math/blob/a691c7586e4d79156b55f74d660e7b4ddfae8f76/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/AllDisorderLowDimensionalLowerEdge-DynamicalLocalization/paper.md . Prior zero-energy initial suitability and low-dimensional lower-edge result.

## Appendix. Exact finite algebra diagnostic

The gauge identities (9)–(11) were checked in 1,260 exact rational cases, varying both neighboring positive edge variables, the initial solution vector, and the signed energy. In addition, for all intervals of lengths 1–6 with their length-plus-one edge variables in \(\{1/2,1,3/2\}\) and energies in \(\{-1,0,2/3,2,5\}\), the left Dirichlet solution was constructed by exact rational recurrence. In every case with nonzero terminal value, substituting its normalized column from (19) into the tridiagonal matrix gave exactly the right-end unit coordinate. The outputs were:

```text
PASS 1260 exact rational transfer/gauge/recurrence cases
PASS 16377 exact rational endpoint Green columns
```

These finite arithmetic checks are diagnostics of the algebra and do not replace the probability or multiscale proofs.
