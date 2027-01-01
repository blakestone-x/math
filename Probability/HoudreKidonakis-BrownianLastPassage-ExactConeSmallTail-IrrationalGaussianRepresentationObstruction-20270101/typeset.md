# Nonisotropic Brownian last passage: exact small-tail exponents and an obstruction to every finite Gaussian matrix representation

Blake Stone — January 1, 2027

## Abstract

For trace-zero Brownian last passage with arbitrary covariance nondegenerate on the trace-zero hyperplane, the exact logarithmic lower-tail exponent is the sum of the adjacent-difference dimension and twice the characteristic exponent of its whitened positive cone. In three rows this turns Houdré–Kidonakis's wedge upper estimate into a matching two-sided order. Their own reversible three-state example has irrational exponent, which, by subanalytic integration, is impossible for the largest eigenvalue of **any** finite Gaussian Hermitian matrix, centered or not, regardless of its size or covariance degeneracy. This strengthens their three-by-three obstruction, without claiming the first nonisotropic obstruction.

## 1. Setting and main results

Let \(m\ge2\), \(d=m-1\), and let \(B=(B_1,\ldots,B_m)\) be Brownian motion starting at zero, with covariance \(\mathbb E B(t)B(t)^T=t\Sigma\). Assume \(\Sigma\mathbf1=0\) and that \(\Sigma\) is positive definite on \(\mathbf1^\perp\). The pathwise trace is identically zero. Define
\[
 F=\max_{0=t_0\le t_1\le\cdots\le t_m=1}
      \sum_{i=1}^m[B_i(t_i)-B_i(t_{i-1})].
\]
Write \(X_i=B_i-B_{i+1}\) for \(1\le i\le d\), and let \(Q\) be the covariance of \(X(1)\). The difference map has kernel \(\mathbb R\mathbf1\), so \(Q\) is positive definite. Let
\[
 C=Q^{-1/2}(0,\infty)^d.
\]
For \(d\ge2\), its spherical section is an open spherical simplex. Let \(\lambda_1>0\) be the first Dirichlet eigenvalue of \(-\Delta_{S^{d-1}}\) there, and put
\[
 p=\sqrt{\lambda_1+(d/2-1)^2}-(d/2-1).
\]
For \(d=1\) put \(p=1\).

**Theorem 1.** For every such covariance,
\[
 0<\liminf_{\epsilon\downarrow0}\epsilon^{-d-2p}\Pr(F\le\epsilon)
 \le\limsup_{\epsilon\downarrow0}\epsilon^{-d-2p}\Pr(F\le\epsilon)<\infty. \tag{1}
\]
Consequently \(\log\Pr(F\le\epsilon)/\log\epsilon\to d+2p\).

**Theorem 2.** If \(g:\mathbb R^r\to[0,\infty)\) is continuous, semialgebraic and positively homogeneous of degree one and \(Z\) is a standard Gaussian, then
\[
 \lim_{\epsilon\downarrow0}
 \frac{\log\Pr(g(Z)\le\epsilon)}{\log\epsilon}
\]
is a nonnegative rational number. The same rationality conclusion holds for continuous nonnegative convex semialgebraic functions that attain zero; if the infimum is zero but is not attained, the probability decays faster than every power. In particular, if \(d+2p\) is irrational, the law in Theorem 1 cannot equal the largest eigenvalue of any jointly Gaussian Hermitian matrix of finite size, centered or not.

**Corollary.** For three rows with adjacent-difference correlation \(\rho\in(-1,1)\), the exact exponent is \(2+2\pi/\arccos(-\rho)\). In the three-state Markov example of Houdré–Kidonakis [1, Example 5.4], \(\rho=-13/14\); this exponent is irrational. Their Brownian law is not representable as a largest eigenvalue of any finite Gaussian Hermitian matrix.

The statements concern order and exponent, not an exact leading constant. The matrix obstruction includes nonzero deterministic means and singular covariance.

## 2. The killed-cone estimate

We first record the precise small-endpoint consequence of Bañuelos–Smits [2, Lemma 1]. If \(x\in C\) and \(K\subset C\) is compact with positive \(d\)-dimensional volume, standard Brownian motion started at \(\epsilon x\), killed upon exit from \(C\), satisfies
\[
 \Pr_{\epsilon x}(\tau_C>1,\ W(1)\in\epsilon K)
    \asymp_{x,K,C}\epsilon^{d+2p}. \tag{2}
\]
Here the time argument is fixed at 1, and both endpoints shrink toward the vertex.

For clarity this follows directly from the published cone heat kernel, rather than from the survival exponent alone. Write \(a=d/2-1\), let \(\lambda_j\) be the spherical Dirichlet spectrum in increasing order with multiplicities, \(\alpha_j=\sqrt{\lambda_j+a^2}\), and use orthonormal eigenfunctions \(m_j\). For polar arguments \(r\theta,s\eta\), the kernel at time 1 is
\[
 (rs)^{-a}e^{-(r^2+s^2)/2}
   \sum_{j\ge1} I_{\alpha_j}(rs)m_j(\theta)m_j(\eta), \tag{3}
\]
where \(I_\alpha\) is the modified Bessel function. The spherical simplex satisfies the regularity hypotheses of [2]: it is a connected proper domain, with an exterior cone at each boundary point. The first eigenfunction can be chosen strictly positive and its eigenvalue is simple. In (3) substitute \(r=\epsilon |x|\), \(s=\epsilon |y|\). The first term, divided by \(\epsilon^{2p}\), converges uniformly for \(y\in K\) to
\[
 \frac{2^{-\alpha_1}}{\Gamma(\alpha_1+1)}
     |x|^p|y|^p m_1(x/|x|)m_1(y/|y|).
\]
The other terms tend uniformly to zero after this normalization. Indeed the eigenfunction bounds and eigenvalue growth in [2, formulas (2.3)–(2.4) and their following convergence argument] bound their normalized terms by a summable sequence, since for small \(z\), \(I_{\alpha_j}(z)\) is bounded by a constant times \(z^{\alpha_j}\) with factorial-type decay in \(\alpha_j\); and \(\alpha_j>\alpha_1\) for \(j>1\). Integrating over \(\epsilon K\), with volume Jacobian \(\epsilon^d\), proves (2). In dimension one, \(C=(0,\infty)\), and reflection gives instead
\[
 (2\pi)^{-1/2}\left(e^{-\epsilon^2(x-y)^2/2}-
 e^{-\epsilon^2(x+y)^2/2}\right)
 \sim 2xy\epsilon^2/\sqrt{2\pi}
\]
uniformly on compact positive \(y\); this proves (2) for \(d=p=1\).

## 3. Pathwise comparison and the exact exponent

Telescoping adjacent rows yields
\[
 F=B_m(1)+\max_{0\le t_1\le\cdots\le t_d\le1}
                       \sum_{i=1}^d X_i(t_i). \tag{4}
\]
The endpoint trace condition gives
\[
 B_m(1)=-\frac1m\sum_{i=1}^d iX_i(1). \tag{5}
\]
The full last-passage functional dominates every \(B_i(1)\), by staying entirely in row \(i\). Since these endpoint values sum to zero, \(F\ge0\).

**Upper comparison.** On \(F\le\epsilon\), every endpoint lies between \(-(m-1)\epsilon\) and \(\epsilon\), hence \(|X_i(1)|\le m\epsilon\). Restricting to the path using rows \(i,i+1\) with a single switch at \(t\) gives
\[
 B_{i+1}(1)+X_i(t)\le F.
\]
It follows that \(X_i(t)\le m\epsilon\) for every \(0\le t\le1\). Set \(b=m+1\), and consider the standard Brownian motion
\[
 W(t)=Q^{-1/2}(b\epsilon\mathbf1-X(t)).
\]
It starts at \(\epsilon bQ^{-1/2}\mathbf1\). The event \(F\le\epsilon\) implies that \(W\) stays strictly inside \(C\) through time 1, and ends in
\[
 \epsilon K_{\rm up},\qquad K_{\rm up}
    =Q^{-1/2}[b-m,b+m]^d.
\]
The strict shift makes this compact endpoint set lie inside the cone; no boundary estimates or equivalence between open and closed path events are needed. Applying (2) gives the upper inequality of (1).

**Lower comparison.** Choose \(c=1/(4m)\), and apply (2) to
\[
 W'(t)=Q^{-1/2}(c\epsilon\mathbf1-X(t)),\qquad
 K_{\rm low}=Q^{-1/2}[c/2,3c/2]^d.
\]
On the event that \(W'\) stays inside \(C\) and ends in \(\epsilon K_{\rm low}\), every difference path satisfies \(X_i(t)<c\epsilon\), and \(|X_i(1)|\le c\epsilon/2\). Using (5) and \(\sum_{i=1}^d i=md/2\) gives \(|B_m(1)|\le dc\epsilon/4\). Formula (4) now gives
\[
 F\le dc\epsilon+dc\epsilon/4<\epsilon.
\]
The probability of this sufficient path event is bounded below by a positive constant times \(\epsilon^{d+2p}\), by (2). This closes the two-sided argument. Both compact endpoint sets have positive volume. No independence of adjacent differences is assumed.

## 4. Three rows, increasing exponents, and the exact source example

For \(d=2\), the opening angle of \(C\) is the angle between \(Q^{-1/2}e_1\) and \(Q^{-1/2}e_2\). If \(Q\) has correlation \(\rho\), the inverse-matrix formula gives cosine \(-\rho\). The first Dirichlet eigenvalue on the corresponding arc is \((\pi/\theta)^2\), where \(\theta=\arccos(-\rho)\); thus \(p=\pi/\theta\). This proves the corollary's exact exponent formula.

In [1, Example 5.4], the transition matrix of the reversible stationary uniform chain is
\[
 P=\frac16\begin{pmatrix}1&1&4\\1&4&1\\4&1&1\end{pmatrix}.
\]
The adjacent-difference covariance calculated there is
\[
 Q=\frac19\begin{pmatrix}14&-13\\-13&14\end{pmatrix}.
\]
It is positive definite. The angle \(\theta=\arccos(13/14)\) is not a rational multiple of \(\pi\): if it were, \(e^{i\theta}\) would be a root of unity, and \(2\cos\theta=e^{i\theta}+e^{-i\theta}=13/7\) would be a rational algebraic integer, hence an integer. This contradiction proves that \(\pi/\theta\), and therefore \(2+2\pi/\theta\), is irrational.

For comparison, the simple Gaussian-support argument of [1, Theorem 5.3] generalizes to an arbitrary prescribed matrix size \(N\): the linear support of a centered Gaussian Hermitian representation for a nonnegative law cannot contain a negative-definite matrix. Otherwise an open neighborhood relative to the support would give positive probability to a negative largest eigenvalue. In particular its real dimension is at most \(N^2-1\), and the probability of a small norm ball is at least a constant times \(\epsilon^{N^2-1}\) (or larger, if the support has lower dimension). An exponent greater than \(N^2-1\) is thus impossible at that prescribed size. The irrational exponent argument below is stronger because it rules out **all** finite sizes at once.

## 5. Rational exponents for homogeneous semialgebraic Gaussian laws

Here is the precise geometric input. Theorem 1.3 of Cluckers–Miller [3] states that constructible functions (the algebra generated by globally subanalytic functions and logarithms of positive globally subanalytic functions) are stable under integration. Their Section 1.2 explicitly identifies the earlier volume result of Comte–Lion–Rolin. One-variable globally subanalytic functions have convergent Laurent–Puiseux germs at zero, as recalled and proved in [4, Proposition 1.8.4]. We use these published statements only for a bounded semialgebraic family.

Let \(r\ge1\), and define
\[
 V(u)=\operatorname{vol}_r\{z:\ |z|\le1,\ g(z)\le u\},
       \quad 0<u<1.
\]
The family is semialgebraic and hence globally subanalytic; its indicator is globally subanalytic and integrable in \(z\). Thus \(V\) is constructible by [3]. It is positive for every \(u>0\): continuity on the sphere and homogeneity give \(g(z)\le M|z|\), so a sufficiently small ordinary ball is included. If \(g\equiv0\), the conclusion is immediate, and if \(r=0\) it is also immediate.

We explain why constructibility forces a rational leading logarithmic exponent, allowing cancellations and logarithmic factors. On a sufficiently small interval each globally subanalytic factor in a finite constructible expression for \(V(u)\) is either identically zero or is given by a convergent Laurent–Puiseux series. Taking a common integer denominator \(q\) for the finite list, use \(t=u^{1/q}\). A strictly positive factor inside a logarithm has the form \(t^k A(t)\), where \(k\) is an integer, \(A\) is analytic near zero and \(A(0)>0\); its logarithm is \(k\log t+\log A(t)\) with the last term analytic. Consequently, after collecting terms,
\[
 V(u)=\sum_{j=0}^{J} a_j(t)(\log u)^j,
\]
where every \(a_j\) is analytic except possibly a finite-order pole at zero. Not all are zero because \(V>0\). Among the nonzero \(a_j\), take their minimum Laurent order \(k_0\); among those at that order take the largest \(j=\ell\). The leading term of the resulting sum is nonzero and dominates all higher Laurent orders and lower log degrees. Thus, for some positive \(A\),
\[
 V(u)\sim A u^{k_0/q}(\log(1/u))^\ell.
\]
Boundedness of \(V\) forces \(k_0/q\ge0\). In particular \(\log V(u)/\log u\to k_0/q\in\mathbb Q_{\ge0}\).

It remains to replace the unit-ball volume by Gaussian mass. Gaussian density is bounded below by a positive constant on the unit ball, giving \(\Pr(g(Z)\le u)\ge c_r V(u)\). For the converse split space into shells \(k\le|z|<k+1\), \(k=0,1,\ldots\). By homogeneity,
\[
 \operatorname{vol}\{|z|\le k+1,g(z)\le u\}
   =(k+1)^r V(u/(k+1))\le(k+1)^rV(u).
\]
The Gaussian density on that shell is at most \((2\pi)^{-r/2}e^{-k^2/2}\). Summation gives a finite constant times \(V(u)\). These two bounds prove Theorem 2.

**Extension to nonhomogeneous convex functions.** Suppose \(g:\mathbb R^r\to[0,\infty)\) is continuous, convex and semialgebraic with infimum zero. If \(g(z_0)=0\) at some point, define \(V(u)\) instead using the ball \(\{|z-z_0|\le1\}\). This is again a bounded semialgebraic family, of positive volume for every \(u>0\) by continuity. The identical constructibility argument gives a rational logarithmic exponent for \(V\). For \(k+1\ge1\) and any \(z\) in the ball of radius \(k+1\) about \(z_0\) with \(g(z)\le u\), convexity implies
\[
 g\left(z_0+\frac{z-z_0}{k+1}\right)
 \le\frac{g(z)}{k+1}\le\frac{u}{k+1}.
\]
The volume of this sublevel set is at most \((k+1)^r V(u/(k+1))\). The Gaussian density on the unit ball about \(z_0\) is bounded below, and on the shell \(k\le|z-z_0|<k+1\) is bounded above by \((2\pi)^{-r/2}\exp[-(k-|z_0|)_+^2/2]\). Summing yields the same two-sided Gaussian-volume bounds, hence rationality.

If zero is not attained, define \(R(u)=\min\{|z|:g(z)\le u\}\) for every \(u>0\). Each sublevel set is nonempty and closed, and the minimum exists by compactness of bounded balls. The graph of \(R\) is semialgebraic by real quantifier elimination (equivalently, project the polynomially described feasible set and impose the quantified minimum condition). This is also the semialgebraic specialization of [4, Theorem 2.1.4]. We have \(R(u)\to\infty\) as \(u\downarrow0\), since a bounded subsequence of minimizing points would converge along a further subsequence to a zero. The convergent one-variable Puiseux expansion of \(R\) therefore has negative leading power: for some rational \(a>0\) and some \(c>0\), \(R(u)\ge c u^{-a}\) for all small positive \(u\). The Gaussian event is contained in \(\{|Z|\ge R(u)\}\), which by a standard Gaussian exponential-moment bound has probability at most \(2^{r/2}\exp(-R(u)^2/4)\). It decays faster than every positive power of \(u\). If \(\inf g>0\), the event is empty for sufficiently small \(u\), so it too cannot have a finite positive lower-tail power.

A jointly Gaussian Hermitian matrix of size \(N\), with arbitrary mean \(M\) and covariance including rank deficiency, can be written \(M+T Z\) for a real-linear map \(T:\mathbb R^r\to\mathcal H_N\) and standard full-support real Gaussian \(Z\). Largest eigenvalue is continuous and convex (as the supremum of Rayleigh quotients). Its sublevel set is semialgebraic: \(\lambda_{\max}(M+TZ)\le u\) exactly when \(uI-M-TZ\) is positive semidefinite, which is equivalent to nonnegative real principal minors. The graph of the largest eigenvalue is semialgebraic too, using in addition \(\det(uI-M-TZ)=0\). If its law is nonnegative, continuity and full support of \(Z\) show that \(g(z)=\lambda_{\max}(M+Tz)\ge0\) for every \(z\). The convex extension of Theorem 2 applies even when the support is an affine subspace, singular or of nonzero trace. The small-tail law in Section 4 has a finite positive irrational power and excludes every case of that extension.

This is a finite-dimensional obstruction; it does not exclude a random operator on an infinite-dimensional space or a non-Gaussian matrix construction.

## 6. Source scope and references

[1] Christian Houdré and Dorian Kidonakis, *Markovian Random Words, a Gaussian Random Matrix Model and Beyond*, arXiv:2610.12950v1 (9 October 2026), actual manuscript, https://arxiv.org/pdf/2610.12950 , Section 5, Theorems 5.2–5.3 and Example 5.4, also Remark 5.5 and Remark 6.4. Their three-state wedge upper estimate gives the same exponent on \(-1<\rho<-1/2\); their finite-support argument rules out a centered three-by-three Hermitian model, and their explicit reversible example is reused unchanged. Remark 6.4 asks about nonisotropic laws. We credit all of those results and do not claim the original counterexample or upper estimate. The incremental claims are the matching order for every nondegenerate trace-zero covariance in every row dimension, and the all-finite-size obstruction using a rationality theorem unrelated to the finite Gaussian support dimension.

[2] Rodrigo Bañuelos and Robert G. Smits, *Brownian motion in cones*, Probability Theory and Related Fields **108** (1997), 299–319, DOI 10.1007/s004400050111, https://www.math.purdue.edu/~banuelos/Papers/cones.pdf , Lemma 1 and formulas (2.2)–(2.4). Cone heat-kernel expansion and its spectral estimates are classical inputs, not new here.

[3] Raf Cluckers and Daniel J. Miller, *Stability under integration of sums of products of real globally subanalytic functions and their logarithms*, Duke Mathematical Journal **156** (2011), arXiv:0911.4373, https://arxiv.org/pdf/0911.4373 , Theorem 1.3 and Section 1.2 (Comte–Lion–Rolin antecedent). Rationality of semialgebraic volume leading powers is a consequence of this established integration theory; we claim the Brownian-law application, not a new general subanalytic integration result.

[4] Guillaume Valette, *On subanalytic geometry*, arXiv:2507.23622, https://guillaume-valette.u.matinf.uj.edu.pl/images/articles/subanalytic.pdf (p. 38, Proposition 1.8.4, and Theorem 2.1.4). Classical Puiseux germs are used in Section 5.

The current targeted comparison of the source and searches for Brownian last passage, irrational lower-tail exponents and finite Gaussian matrix representations located the source's same-size centered obstruction and classical cone/subanalytic antecedents, but no matching all-finite-size obstruction (including noncentered). The present scope is narrower than a general classification of nonisotropic laws, and does not identify their full distribution.
