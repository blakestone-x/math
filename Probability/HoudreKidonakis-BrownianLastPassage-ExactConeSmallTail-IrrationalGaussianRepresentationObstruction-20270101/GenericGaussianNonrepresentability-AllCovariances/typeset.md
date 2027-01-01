# Generic failure of every finite Gaussian representation for nonisotropic Brownian last passage

Blake Stone — January 1, 2027

## Abstract

The exact small-tail exponent derived in the preceding cone comparison is irrational for almost every trace-zero covariance in every row dimension at least three. The exceptional rational-exponent set is meagre and Lebesgue null; it is contained in a countable union of proper real-analytic level sets. Consequently almost every such covariance, and almost every strictly positive doubly stochastic Markov chain on at least three ordered states, has a Brownian longest-increasing-subsequence limit which is not the largest eigenvalue of any finite jointly Gaussian Hermitian matrix, even allowing nonzero means and singular covariances. The result does not classify the remaining exceptional covariances.

## 1. Exact setting

Fix \(m\ge3\) and put \(d=m-1\). Let \(H=\mathbf1^\perp\subset\mathbb R^m\), and let \(\mathcal S_+(H)\) be the open cone of positive-definite symmetric operators on \(H\), with ordinary Lebesgue measure in the vector space of symmetric matrices. Extend \(\Sigma\in\mathcal S_+(H)\) to vanish on \(\mathbb R\mathbf1\). Let \(B\) be trace-zero Brownian motion with covariance \(\Sigma\), and define
\[
 F_\Sigma=\max_{0=t_0\le t_1\le\cdots\le t_m=1}
               \sum_{i=1}^m[B_i(t_i)-B_i(t_{i-1})].
\]
Put \(D x=(x_i-x_{i+1})_{i=1}^{d}\). Its restriction to \(H\) is a linear isomorphism; let \(Q=D\Sigma D^T\), which ranges over all positive definite real symmetric \(d\times d\) matrices.

Let \(C(Q)=Q^{-1/2}(0,\infty)^d\), with spherical section \(\Omega(Q)=C(Q)\cap S^{d-1}\). Let \(\lambda_1(Q)\) be its first Dirichlet eigenvalue of the spherical Laplacian, and set
\[
 b(Q)=d+2\left[\sqrt{\lambda_1(Q)+(d/2-1)^2}-(d/2-1)\right]. \tag{1}
\]
The preceding lower-tail paper [1], based on the classical Bañuelos–Smits cone kernel [2], proves
\[
 \Pr(F_\Sigma\le u)=\Theta(u^{b(Q)})\quad (u\downarrow0). \tag{2}
\]
Its Gaussian-semialgebraic obstruction proves that an irrational \(b(Q)\) excludes every finite Gaussian Hermitian matrix law, with no constraint on mean, covariance rank, diagonal and off-diagonal correlation or matrix size. We use (2) and that obstruction directly.

**Theorem 1.** For every \(m\ge3\), \(b(Q)\) is a nonconstant real-analytic function on the connected open positive-definite cone. Consequently
\[
 \mathcal R=\{Q:b(Q)\in\mathbb Q\}
\]
is contained in a countable union of closed-relative proper real-analytic zero sets, each of measure zero and empty interior. Thus the set on which no finite Gaussian Hermitian representation exists contains a dense \(G_\delta\) set of full Lebesgue measure. The exceptional set of covariances that can have such a representation is meagre and null.

**Theorem 2.** Consider either the open set of all strictly positive doubly stochastic \(m\times m\) transition matrices, with its Lebesgue measure in the affine space of matrices with row and column sums one, or the strictly positive symmetric stochastic subfamily with Lebesgue measure in its own affine span. For every \(m\ge3\), a dense \(G_\delta\) set of full measure consists of transition matrices whose stationary-uniform longest weakly increasing subsequence Brownian limit is not a largest eigenvalue of any finite jointly Gaussian Hermitian matrix. The same holds for the intersection with any nonempty open subfamily of these transitions. This includes arbitrarily small open neighborhoods of the iid uniform transition matrix.

The word generic is used in the precise measure and Baire-category senses above, not in the sense that all nonisotropic covariances are excluded. For example, the usual isotropic GUE case is not contradicted.

## 2. Analytic dependence of the first cone eigenvalue

Set \(\Omega_0=(0,\infty)^d\cap S^{d-1}\), a connected spherical simplex with Lipschitz boundary. Define the smooth sphere diffeomorphism
\[
 \varphi_Q(y)=\frac{Q^{-1/2}y}{|Q^{-1/2}y|},\qquad
  y\in S^{d-1}.
\]
Its inverse is \(x\mapsto Q^{1/2}x/|Q^{1/2}x|\), and it maps \(\Omega_0\) onto \(\Omega(Q)\). The positive definite square-root and inverse square-root matrix functions are real analytic on the positive cone. For example, near any positive definite matrix, solve \(R^2=Q\) for the positive symmetric \(R\): at \(R_0>0\) the derivative \(X\mapsto R_0X+XR_0\) is invertible on symmetric matrices (in its eigenbasis its multipliers are sums of positive eigenvalues), so the analytic implicit function theorem applies. Ordinary matrix inversion is analytic.

Pull the round sphere metric back by \(\varphi_Q\), denoting its positive metric on the fixed tangent bundle by \(g_Q\), its volume factor relative to the original spherical metric by \(J_Q>0\), and its inverse metric by \(g_Q^{-1}\). The metric, inverse and volume factor are locally real-analytic functions of \(Q\) in the uniform coefficient norm on the compact whole sphere. Here are explicit reasons for the uniform analytic assertion. On a compact sphere and a neighborhood of any fixed \(Q_0>0\), \(|Q^{-1/2}y|\) is bounded away from zero uniformly in \(y\). The formula for \(\varphi_Q\) and its derivative consists only of matrix multiplication and division by positive powers of this norm. The scalar square root and reciprocal admit convergent local power series in a uniform neighborhood of each positive denominator; compactness gives uniform radii. In a finite sphere atlas, the pulled back metric and its determinant have uniform positive bounds, so the same argument applies to their inverses and volume factors. Equivalently these operations are the analytic multiplication, inversion, and positive square-root operations in the Banach algebra of continuous matrix or scalar fields, with local uniform convergence. On the fixed spherical simplex these coefficients remain bounded, including up to its corners.

For clarity, we give the elementary analytic-form argument rather than invoking any smooth-boundary shape derivative. Let \(\mathcal H=H_0^1(\Omega_0)\) be the fixed real Hilbert space with its usual Sobolev norm. Define bounded symmetric forms on it by
\[
 M_Q(u,v)=\int_{\Omega_0}u v J_Q\,d\sigma,\qquad
 L_Q(u,v)=\int_{\Omega_0}g_Q^{-1}(du,dv)J_Q\,d\sigma,\qquad
 A_Q=L_Q+M_Q. \tag{3}
\]
Via the standard fixed Hilbert Riesz isomorphism, regard them as bounded operators on \(\mathcal H\). They depend real analytically in operator norm by the uniform coefficient analyticity just proved. Locally, \(A_Q\) is uniformly coercive and bounded, since the pulled back metric is uniformly equivalent to the round metric, with bounded positive \(J_Q\). Lax–Milgram gives its bounded inverse. That inverse is norm-analytic locally by the operator Neumann series. \(M_Q\) is compact, because the embedding \(\mathcal H\hookrightarrow L^2(\Omega_0)\) is compact on a bounded Lipschitz domain (or by restriction of the compact Sobolev embedding on the whole sphere after extending by zero). Thus
\[
 T_Q=A_Q^{-1}M_Q
\]
is a norm-analytic family of compact operators on a single Hilbert space. In the equivalent \(A_Q\) inner product it is self-adjoint positive. Its nonzero eigenvalues are exactly the reciprocals \(1/(1+\lambda_j(Q))\) of the Dirichlet spectrum pulled back from \(\Omega(Q)\) through \(\varphi_Q\). In particular its largest eigenvalue \(\mu_1(Q)=1/(1+\lambda_1(Q))\) is simple and isolated: the first Dirichlet eigenvalue on a connected domain is simple by the positivity and simplicity theorem for the Dirichlet ground state, and self-adjointness gives algebraic as well as geometric simplicity. These facts apply to the spherical simplex; no \(C^2\) boundary regularity is required.

For completeness, the simple eigenvalue is analytic locally by the following contour argument. Complexify the fixed space. The real-analytic operator map admits a local holomorphic extension in the finitely many independent matrix coordinates. At a fixed \(Q_0\), choose a circle about \(\mu_1(Q_0)\) containing no other spectrum. For \(Q\) sufficiently close, the resolvent \((\zeta I-T_Q)^{-1}\) on the circle has a locally uniformly convergent Neumann expansion around \(T_{Q_0}\). The Riesz projection \(P_Q\), its contour integral divided by \(2\pi i\), is therefore analytic. It has rank one for close \(Q\), since its norm distance to the rank-one projection \(P_{Q_0}\) is less than one. For a fixed nonzero eigenvector \(u_0\) and any bounded linear functional \(\ell\) with \(\ell(u_0)\ne0\), the function
\[
  \frac{\ell(T_Q P_Q u_0)}{\ell(P_Q u_0)}
\]
is analytic, and is exactly the eigenvalue on the range of \(P_Q\). For real \(Q\) near \(Q_0\), this is the largest eigenvalue. Indeed the Rayleigh variational quotient \(M_Q(u,u)/A_Q(u,u)\) changes uniformly by \(o(1)\) for nonzero \(u\), by uniform equivalence and norm-continuity of the two forms, so its supremum remains near \(\mu_1(Q_0)\). By the isolated spectral contour it must equal the analytic branch. This proves real analyticity of \(\lambda_1(Q)=1/\mu_1(Q)-1\) locally at every \(Q_0\), hence on the entire cone. Formula (1) is real analytic too because its square-root argument is strictly positive.

This analysis is an application of classical domain perturbation principles (cf. Lamberti–Lanza de Cristoforis [3]); the proof above explicitly handles the spherical nonsmooth domain via its fixed Sobolev space.

## 3. Nonconstancy via product cones

Take
\[
 Q_\rho=\begin{pmatrix}1&\rho\\\rho&1\end{pmatrix}\oplus I_{d-2},
 \qquad-1<\rho<1.
\]
For \(d=2\) omit the last block. The cone \(C(Q_\rho)\) is the direct orthogonal Cartesian product of the two-dimensional wedge of opening \(\theta=\arccos(-\rho)\) and \(d-2\) positive half-lines. Brownian motion in it, killed on exiting, is the product of independent wedge and half-line motions killed on exit from their respective regions. More explicitly, start at \(\epsilon x\) with all component starts in their interiors and take endpoint compact sets \(\epsilon K\) which are products of one compact wedge subset and \(d-2\) compact positive half-line intervals. The intersection event of no exits and the prescribed endpoints is a product event. The wedge exponent from the cone estimate in [1, Section 2] is \(2+2\pi/\theta\); the one-dimensional reflection exponent there is 3 for each half-line. Therefore this product event has order
\[
 \epsilon^{\,2+2\pi/\theta+3(d-2)}.
\]
But the same cone kernel estimate in ambient dimension \(d\) says that this event has order \(\epsilon^{b(Q_\rho)}\): the compact product endpoint set has positive volume and lies strictly in the cone interior. Two positive finite two-sided power bounds for the same event must have the same exponent. Consequently
\[
 b(Q_\rho)=2+2\pi/\arccos(-\rho)+3(d-2). \tag{4}
\]
This proves nonconstancy on the whole positive-definite cone. It equivalently proves additivity of the cone characteristic exponent on this product, without requiring a separate spherical-coordinate separation theorem.

## 4. Genericity

The positive-definite cone is open and connected (in fact convex). For any rational number \(q\), the real-analytic function \(b(Q)-q\) is not identically zero by (4). Its zero set is closed relative to this cone, has empty interior by the analytic identity theorem, and has Lebesgue measure zero by the standard analytic zero-set theorem [4, Proposition]. Take the union over the countable set of rational numbers. The resulting exceptional set is meagre and null, and its complement is a dense \(G_\delta\) by Baire (it also has full measure in every open subset). The obstruction of [1] applies at every point of this complement. This proves Theorem 1, including the claimed covariance-space statement since \(D|_H\) is an invertible linear change of variables under congruence.

Note that the set of irrational-exponent covariances is not asserted open; nor is any converse asserted at a rational exponent. The numerical values of \(b(Q)\) need not be computed to reach the generic conclusion.

## 5. Positive doubly stochastic Markov transitions

We first consider the reversible slice, then the full nonreversible family.

Let \(P\) be strictly positive, stochastic and symmetric. The uniform vector is stationary. Write \(\Pi=m^{-1}\mathbf1\mathbf1^T\) and \(S=P|_H\). All eigenvalues of \(S\) belong to \((-1,1)\) by irreducibility and aperiodicity of the strictly positive matrix, and \(P=\Pi+S\) where \(S\) is extended by zero in direction \(\mathbf1\). The allowable \(S\) form an open nonempty set in the vector space of symmetric operators on \(H\), because positivity is given by finitely many strict linear inequalities, and \(S=0\) is the iid uniform matrix. In fact that set is convex.

For the stationary chain, the lag-\(k\) covariance matrix of indicator vectors on \(H\) is \(m^{-1}S^k\). Symmetry makes the negative lag covariance equal to the positive one. Summing the absolutely convergent series of lag covariances yields the asymptotic covariance on \(H\),
\[
 \Sigma(P)=\frac1m\left(I_H+2\sum_{k\ge1}S^k\right)
   =\frac1m(I_H+S)(I_H-S)^{-1}. \tag{5}
\]
This is the covariance entering the Brownian subsequence limit of Houdré–Kidonakis [5, Section 1, Markov-word limiting functional], and is positive definite. The stationary probabilities of all letters are equal, so the maximal-probability block comprises every letter and the full trace-zero Brownian last-passage functional is the limit, not a projection from a larger unequal-probability block.

The Cayley transform in (5) is a real-analytic diffeomorphism from the open set of symmetric \(S\) with \(-I_H<S<I_H\) onto \(\mathcal S_+(H)\), with inverse
\[
 S=(m\Sigma-I_H)(m\Sigma+I_H)^{-1}. \tag{6}
\]
Thus its restriction to strictly positive stochastic matrices has open image, and composing with \(D\Sigma D^T\) yields a real-analytic diffeomorphism onto an open subset of the positive-definite \(d\)-dimensional matrix cone. A diffeomorphism preserves null sets in both directions locally, since it and its inverse are locally Lipschitz on compact neighborhoods, and preserves relative Baire category. Alternatively \(b(D\Sigma(P)D^T)-q\) is analytic and cannot vanish identically on any nonempty open subset because the image is open. The generic conclusion of Theorem 1 therefore carries over on the symmetric slice, including every nonempty relatively open subfamily.

For the full doubly stochastic set, again write \(P=\Pi+S\), now with arbitrary real-linear \(S:H\to H\) extended by zero along \(\mathbf1\). Row and column sums one are equivalent to these two invariance conditions. The strictly positive matrices are parametrized by an open convex nonempty set of \(S\), including zero. For every real \(x\in H\setminus\{0\}\), strict Jensen inequality in each positive row gives
\[
 \|Sx\|^2=\sum_i (\sum_jP_{ij}x_j)^2<\sum_{i,j}P_{ij}x_j^2=\|x\|^2.
\]
The strictness follows because a nonzero vector of mean zero is nonconstant, and every row has strictly positive weights on all coordinates. Compactness of the unit sphere of \(H\) gives \(\|S\|<1\). The lag covariance on \(H\) is \(m^{-1}S^k\) or its transpose depending on lag orientation; the full two-sided sum is independent of that convention. Its exact sum is
\[
 \Sigma(P)=\frac1m\left[(I_H-S)^{-1}+(I_H-S^T)^{-1}-I_H\right]. \tag{7}
\]
This matrix is positive definite by the identity, with \(A=I_H-S\),
\[
 A^{-1}+A^{-T}-I=A^{-T}(A^T+A-A^TA)A^{-1}
  =A^{-T}(I-S^TS)A^{-1}\succ0.
\]
The middle quadratic form is strictly positive by \(\|S\|<1\); no normality or commutativity of \(S\) and \(S^T\) is used. Formula (7) is real analytic throughout the open connected doubly stochastic parameter domain. The composition \(S\mapsto b(D\Sigma(P)D^T)\) is therefore real analytic, and is not constant there: its restriction to the symmetric slice is not constant because (5)–(6) have open image and the nonconstant real-analytic \(b\) cannot be constant on any open set. As in Section 4, the rational level sets of this composition are proper real-analytic null sets with empty interior in the full parameter space. Thus their complement is dense \(G_\delta\) and of full Lebesgue measure in the doubly stochastic affine space. The limit is again the full trace-zero Brownian functional because the stationary probabilities are uniform. This completes Theorem 2 on both parameter spaces.

The usual common rescaling of the Brownian limit does not affect the exponent \(b\); the source's normalization convention therefore poses no issue for the obstruction. No claim is made about representing full Young-diagram paths in an infinite-dimensional or non-Gaussian model.

## References and priority scope

[1] Blake Stone, *Nonisotropic Brownian last passage: exact small-tail exponents and an obstruction to every finite Gaussian matrix representation*, January 1, 2027, Sections 2–5, companion paper in this research packet. Immutable source: https://github.com/blakestone-x/math/blob/116d7d12904685412e4e77ff51487350c73018ca/Probability/HoudreKidonakis-BrownianLastPassage-ExactConeSmallTail-IrrationalGaussianRepresentationObstruction-20270101/paper.md . The two-sided cone order and rational-exponent obstruction, including noncentered Gaussian matrices, are direct inputs.

[2] R. Bañuelos and R. G. Smits, *Brownian motion in cones*, Probability Theory and Related Fields **108** (1997), 299–319, DOI 10.1007/s004400050111, Lemma 1, https://www.math.purdue.edu/~banuelos/Papers/cones.pdf .

[3] P. D. Lamberti and M. Lanza de Cristoforis, *An analyticity result for the dependence of multiple eigenvalues and eigenspaces of the Laplace operator upon perturbation of the domain*, Glasgow Mathematical Journal **44** (2002), 29–43, DOI 10.1017/S0017089502010157. https://www.cambridge.org/core/journals/glasgow-mathematical-journal/article/an-analyticity-result-for-the-dependence-of-multiple-eigenvalues-and-eigenspaces-of-the-laplace-operator-upon-perturbation-of-the-domain/02040795882264FC6D7810E270B1D8C2 . Classical analytic domain-perturbation antecedent. The spherical form argument is given explicitly here rather than relying on an exact coincidence of boundary regularity hypotheses.

[4] B. S. Mityagin, *The Zero Set of a Real Analytic Function*, arXiv:1512.07276, https://arxiv.org/abs/1512.07276 . Standard null-zero-set theorem.

[5] Christian Houdré and Dorian Kidonakis, *Markovian Random Words, a Gaussian Random Matrix Model and Beyond*, arXiv:2610.12950v1 (9 October 2026), https://arxiv.org/html/2610.12950v1 , especially Theorem 5.3, Example 5.4, Remark 6.4. Their three-state examples exclude centered matrices of the same size, and these are essential antecedents. The present assertion is a generic full-covariance and full doubly stochastic transition-space obstruction to any finite Gaussian size. Current direct targeted searches for analytic covariance cone exponents, irrational Brownian last-passage tails and generic Gaussian matrix nonrepresentability found classical spectral perturbation papers, but no identical generic obstruction. No novelty is claimed for classical perturbation theory, cone kernels, Gaussian semialgebraic probability, or the source examples.
