# The Brannan–Clark–Kepler coefficient-cone volume conjecture: affirmative with a quantitative persistence bound

January 2, 2027. A direct new application of classical random-polynomial persistence and existing residue-class tests; no new persistence theorem is asserted.

## 1. Statement and source question

Jared Brannan, Benjamin J. Clark and Garrett Kepler, *Properties of the cone of polynomials of fixed degree that preserve nonnegative matrices*, arXiv:2402.04508, August 2024 revision, https://arxiv.org/pdf/2402.04508 [BCK], Conjecture 5.8 on printed p.8, ask whether for every fixed positive integer n the normalized Euclidean coefficient-ball volume of degree-at-most-m polynomials preserving entrywise nonnegative matrices of order n tends to zero as m→∞. More precisely let
\[
 {\cal P}_{n,m}=\{(c_0,\ldots,c_m)\in\mathbb R^{m+1}:
 \sum_{r=0}^m c_r A^r\ge0\text{ entrywise for every real }A\ge0
 \text{ of size }n\times n\}
\]
and let \(B^{m+1}\) be the Euclidean unit ball. Their conjecture asks whether
\[
 \mu_{n,m}:=\frac{\operatorname{vol}_{m+1}({\cal P}_{n,m}\cap B^{m+1})}
 {\operatorname{vol}_{m+1}(B^{m+1})}\longrightarrow0
\]
for fixed n. This is the ordinary nonnegative-matrix polynomial functional calculus of Loewy and London, not entrywise application of a scalar function. Their separate Conjecture 5.7 concerning monotonicity of the unnormalized volumes is not claimed here.

**Theorem.** For every fixed n≥1,
\[
 \mu_{n,m}\le m^{-3n/8+o(1)}\quad(m\to\infty).
\tag{1}
\]
In particular Conjecture 5.8 holds. For n=1 the exponent is exact:
\[
 \mu_{1,m}=m^{-3/8+o(1)}.
\tag{2}
\]
More explicitly let \(p_k\) be the probability that a real polynomial of degree k with independent standard real Gaussian coefficients is nonnegative throughout the nonnegative real axis. For m≥n−1,
\[
 \mu_{n,m}\le\prod_{r=0}^{n-1}p_{\lfloor(m-r)/n\rfloor}.
\tag{3}
\]
This finite bound also applies when n varies with m. No matching exponent is claimed for fixed n≥2.

## 2. Gaussian angle and independent congruence classes

The coefficient set is a closed convex cone: the defining inequalities are closed linear halfspaces for each fixed matrix and entry, and scaling by any positive scalar preserves them. Uniform direction on the Euclidean sphere has the same law whether obtained radially from a uniformly volume-distributed point of the unit ball or from a standard rotationally invariant Gaussian vector in \(\mathbb R^{m+1}\). Thus
\[
 \mu_{n,m}=\mathbb P\{Q_m\in {\cal P}_{n,m}\},\qquad
 Q_m(x)=\sum_{j=0}^m g_j x^j,\quad g_j\overset{\rm iid}{\sim} N(0,1).
\tag{4}
\]

Let C be the cyclic permutation matrix of order n. For every t>0, \(tC\) is an allowed nonnegative input, and \(C^n=I\). The entries of Q_m(tC) at offset r modulo n are the residue sum
\[
 \sum_{\substack{0\le j\le m\\j\equiv r\bmod n}}g_jt^j
 =t^r\sum_{\ell=0}^{\lfloor(m-r)/n\rfloor}g_{r+n\ell}(t^n)^\ell .
\tag{5}
\]
Therefore membership in \({\cal P}_{n,m}\) implies that for every residue \(r=0,\ldots,n-1\), the scalar polynomial on the right after the factor \(t^r\) is nonnegative for all positive arguments. Continuity gives nonnegativity also at zero. This necessary condition is precisely Clark–Paparella [CP], Corollary 4.5, and not a new positivity criterion.

The n residue coefficient lists are disjoint and hence are independent Gaussian vectors. Applying (4) and (5) proves (3). When n=1 the cycle matrix is just the scalar 1, so equality with p_m is exact.

## 3. The scalar positive-half-line persistence exponent

We record carefully the precise known inputs and the short positive-axis deduction, since no probability of positivity is being assumed for the full matrix cone.

Let \(Q_k(x)=\sum_{j=0}^k g_jx^j\) as in (4). Two established random-polynomial persistence facts are:

* Dembo–Mukherjee [DM], *No zero-crossings for random polynomials and the heat equation*, arXiv:1208.2382, prove for independent centered real Gaussian coefficients with a regularly varying variance profile that the probability of no roots on [0,1] is \(k^{-b_\alpha+o(1)}\). For i.i.d. standard Gaussians \(\alpha=0\), and the exponent \(b_0\) is the persistence exponent of the stationary covariance \(\operatorname{sech}((t-s)/2)\).
* Poplavskyi–Schehr [PS], *Exact persistence exponent for the 2D-diffusion equation and related Kac polynomials*, Phys. Rev. Lett. 121 (2018), 150601, arXiv:1806.11275, identify \(b_0=3/16\) and the no-real-root exponent \(3/4\) for even-degree real Gaussian Kac polynomials. We use only the asymptotic exponents, not a prefactor.

Almost surely the leading coefficient is nonzero, there is no root at a prescribed fixed endpoint, and all roots are simple (the discriminant is a nonzero polynomial in an absolutely continuous coefficient vector). Thus nonnegativity on [0,1], or on the real axis, or on a half-axis, almost surely coincides with strict positivity everywhere on that set. Symmetry of the Gaussian law under simultaneous sign reversal makes the probability of strict positivity one half the probability of no real roots on the corresponding connected set.

Write \(a_k=\mathbb P\{Q_k(x)\ge0 \ \forall x\in[0,1]\}\). By [DM,PS],
\[
 a_k=k^{-3/16+o(1)}.
\tag{6}
\]
Reversing the independent coefficient list shows that the probability of nonnegativity on [1,∞) is the same a_k: multiply by the positive argument to the kth power and substitute its reciprocal. We use the standard association inequality for a centered Gaussian family with pairwise nonnegative covariance (Pitt [P]); increasing events on the evaluated Gaussian variables are positively correlated. Apply first to finite subsets of the two intervals, and pass to countable dense sets and continuity of polynomial sample paths. On the positive axis the covariance is
\[
 \mathbb E Q_k(x)Q_k(y)=\sum_{j=0}^k(xy)^j\ge0.
\]
Hence the two positive-axis subinterval positivity events have probability of intersection at least their product:
\[
 p_k\ge a_k^2=k^{-3/8+o(1)}.
\tag{7}
\]

For even k the same covariance is nonnegative for **every** real x,y. Indeed for r=xy<0 the finite geometric sum \((1-r^{k+1})/(1-r)\) is positive since k+1 is odd; for r≥0 this is obvious. Apply Gaussian association to the two real half-axes. By replacing x by −x (flipping the signs of the odd-index independent Gaussian coefficients), the two half-axis positivity events have identical probability p_k. Therefore
\[
 p_k^2\le
 \mathbb P\{Q_k(x)\ge0\ \forall x\in\mathbb R\}
 = k^{-3/4+o(1)}\qquad(k\text{ even}),
\tag{8}
\]
where the last exponent follows from [PS] and sign symmetry. This yields the matching upper bound \(p_k\le k^{-3/8+o(1)}\) for even k.

To cover odd degrees observe the elementary coupling inequality \(p_{k+1}\ge p_k/2\): on the event of positive-axis nonnegativity for Q_k, appending an independent nonnegative leading coefficient preserves this event, and the new coefficient is nonnegative with probability one half. Thus when k is odd, \(p_k\le2p_{k+1}\) and \(p_k\ge p_{k-1}/2\). The even-degree logarithmic exponent consequently transfers to odd degrees as well. Together with (7)–(8), this proves
\[
 p_k=k^{-3/8+o(1)}\qquad(k\to\infty).
\tag{9}
\]
This deduction only uses positivity of the covariance for even degree; one cannot use that covariance statement at negative xy in general for odd degree.

For fixed n each \(\lfloor(m-r)/n\rfloor\) is asymptotic to m/n. Inserting (9) into the finite product (3) gives (1) and the scalar equality (2). For a uniform version, given \(\delta>0\) choose a finite \(C_\delta\) so that \(p_k\le C_\delta(k+1)^{-3/8+\delta}\) for all k≥0; also \(p_k\le1/2\) by symmetry. If m≥n−1 then every residue length \(k_r+1\) is at least \(\lfloor(m+1)/n\rfloor\). Consequently
\[
 \mu_{n,m}\le
 \left[\min\{1/2,C_\delta\lfloor(m+1)/n\rfloor^{-3/8+\delta}\}\right]^n
 \quad(0<\delta<3/8).
\tag{10}
\]
This gives a quantitative simultaneous-degree/order bound whenever the residue classes are nonempty. It is not an asymptotic formula for the full matrix cone at n≥2.

## 4. Exact references and limitations

[BCK] Brannan–Clark–Kepler, *Properties of the cone of polynomials of fixed degree that preserve nonnegative matrices*, arXiv:2402.04508, https://arxiv.org/pdf/2402.04508 . Actual printed p.8, Conjecture 5.8 is the normalized volume tending to zero; Conjecture 5.7 is the distinct unnormalized-dimensional-volume inequality and remains open in this proof.

[CP] B. J. Clark and P. Paparella, *Polynomials that preserve nonnegative matrices*, LAA 637 (2022), 110–118, https://arxiv.org/pdf/2109.03360 . Actual Proposition 4.4 and Corollary 4.5 establish the cycle-residue scalar nonnegativity test used in (5).

[DM] A. Dembo and S. Mukherjee, *No zero-crossings for random polynomials and the heat equation*, Ann. Probab., arXiv:1208.2382, https://arxiv.org/pdf/1208.2382 . The root-free [0,1] exponent and stationary covariance are the specific imported result.

[PS] M. Poplavskyi and G. Schehr, *Exact persistence exponent for the 2D-diffusion equation and related Kac polynomials*, Phys. Rev. Lett. 121 (2018), 150601, DOI 10.1103/PhysRevLett.121.150601, https://arxiv.org/pdf/1806.11275 . The exact \(b_0=3/16\) and even-degree no-real-root exponent \(3/4\) are prior and credited.

[P] L. D. Pitt, *Positively correlated normal variables are associated*, Ann. Probab. 10 (1982), 496–499. Standard Gaussian positive association inequality. 

This note is a quantitative direct deduction for a recognized source conjecture, not a first result about Kac root gaps or a full classification of \({\cal P}_{n,m}\). An independent source screen found no exact later statement of the coefficient-cone volume bound, including current direct BCK follow-up queries and fresh WRS14,045/AIRR5,372 at 10:20 UTC. The companion sign-pattern theorem is independent of this volume argument.


Director and independent combinatorics cold HARD on the complete argument, including exact Gaussian solid angle, cyclic residue independence, even-degree covariance association, half-interval persistence input and odd-degree coupling. Independent prior screen scoped GREEN as above. All mathematical claims frozen.