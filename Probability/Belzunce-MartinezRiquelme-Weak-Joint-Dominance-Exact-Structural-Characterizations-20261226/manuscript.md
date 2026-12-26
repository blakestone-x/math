# Exact test-function, transport, transformation and compounding characterizations of weak joint stochastic dominance

Independently internally audited mathematical manuscript, 26 December 2026. Source F. Belzunce and C. Martínez-Riquelme, *A new stochastic dominance criterion for dependent random variables with applications*, arXiv:2601.17511v1 (24 Jan 2026; preprint displays Insurance: Mathematics and Economics 108 (2023) 165–176). It explicitly asks for an integral representation at the end of §2 and for transformation families and transitivity conditions in §5; it also proposes a multivariate extension. Here we give exact maximal test classes, a sharp characterization of common scalar transformations, a necessary and sufficient copula condition for universal transitivity, simultaneous multivariate transport structure, and a correction to Theorem 2.12. The order itself is prior, independently introduced as dif-stochastic dominance by Montes–Salamanca–Montes (2020), as the source acknowledges. No priority or external-review claim.

## 1. Definitions and main results

For real random variables X,Y on a common probability space write
\[
X\preceq Y\quad\Longleftrightarrow\quad D=X-Y\le_{\rm st}-D,
\]
the weak joint stochastic order of the source. It uses the actual joint distribution, not just marginal laws. Here \(\le_{\rm st}\) denotes usual stochastic dominance, equivalent to \(\mathbb P(D>t)\le\mathbb P(-D>t)\) for every real t. For \(\mathbb R^d\)-valued X,Y the same definition uses the usual multivariate stochastic order: expectation inequalities for every bounded Borel coordinatewise nondecreasing function, equivalently existence of a coordinatewise ordered coupling (Strassen theorem).

The principal conclusions are:

1. The exact maximal class of test functions \(g:(\mathbb R^d)^2\to\mathbb R\) satisfying
\(\mathbb Eg(X,Y)\le\mathbb Eg(Y,X)\) for every ordered pair is
\[
\boxed{g(x,y)-g(y,x)=\psi(x-y),\qquad
\psi(-z)=-\psi(z),\quad \psi\text{ coordinatewise nondecreasing}.}
\tag{1}
\]
This is understood for Borel g and laws for which both expectations are finite (or bounded g without additional assumptions). Testing this class characterizes the order. Thus (1) supplies the precise integral representation requested and identifies every valid test, rather than merely one sufficient family.
2. A law of D satisfies \(D\le_{\rm st}-D\) iff it is a probability mixture of elementary laws \(\tfrac12(\delta_x+\delta_z)\) with \(x+z\le0\) coordinatewise. The extreme points of this convex set are \(\delta_x\) for \(x\le0\), and the two-point equal-weight laws above with distinct x,z and at least one of x,z not coordinatewise nonpositive.
3. For real-valued f, the property \(X\preceq Y\Rightarrow f(X)\preceq f(Y)\) for every pair holds iff \(f(t)=c+at\), \(a\ge0\).
4. A fixed bivariate copula C guarantees transitivity for every triple whose successive differences have that copula, with any compatible marginals satisfying the two given weak joint comparisons, iff C is radially symmetric.
5. For fixed nonnegative integer counts N,M jointly distributed and independent of the independent paired summands, the implication from every paired comparison to the compound comparison is valid universally for nonnegative paired summands iff \(N\le M\) almost surely. For unrestricted real paired summands it is valid universally iff \(N=M\) almost surely. In particular the source Theorem 2.12 cannot be valid as stated with only \(N\le_{\rm st}M\).

We prove the multivariate results in their full stated dimension and the scalar transformation, copula and compounding criteria separately.

## 2. Maximal Shanthikumar–Yao-style test class

Put \(h(x,y)=g(x,y)-g(y,x)\). Necessity of (1) follows using only two-point probability spaces.

Suppose h has nonpositive expectation on every pair satisfying the order. For arbitrary points \(p=(x,y),q=(x',y')\) with \(x-y=x'-y'\), give equal probability to p and the coordinate-swapped point \(q^{\rm swap}=(y',x')\). Its difference law is symmetric, so it satisfies both comparison directions. Swapping the entire random pair changes the sign of h; hence \(\mathbb Eh=0\). This yields \(h(p)=h(q)\). Thus h depends on the difference only: \(h(x,y)=\psi(x-y)\), with \(\psi(z)=h(z,0)\) Borel and necessarily odd by antisymmetry. Diagonal z=0 gives zero.

Next take any \(z_1\le z_2\) coordinatewise. Give equal probability to a pair with difference \(z_1\) and to a pair with difference \(-z_2\). This difference variable satisfies \(D\le_{\rm st}-D\): couple \(z_1\) to \(z_2\), and \(-z_2\) to \(-z_1\), both coordinatewise ordered. The expectation inequality is \((\psi(z_1)-\psi(z_2))/2\le0\), proving coordinatewise monotonicity.

Conversely if h has representation (1), then
\(\mathbb Eh(X,Y)=\mathbb E\psi(D)\le\mathbb E\psi(-D)=-\mathbb E\psi(D)\)
whenever integrable, hence it is nonpositive. The expectation inequality for integrable unbounded monotone ψ follows by symmetric finite truncation and dominated convergence. If g(X,Y),g(Y,X) are integrable, then their difference is integrable and this reasoning applies.

It remains to verify that the class characterizes the order, rather than merely being a consequence. Given any bounded coordinatewise nondecreasing Borel \(\phi\) on \(\mathbb R^d\), the function \(\psi(z)=\phi(z)-\phi(-z)\) is odd and coordinatewise nondecreasing. Take \(g(x,y)=\psi(x-y)/2\), which belongs to (1), and its antisymmetric expectation inequality becomes \(\mathbb E\phi(D)\le\mathbb E\phi(-D)\). Such tests define the order. This proves the exact maximal representation.

Equivalently one can write every g in the class uniquely as \(s(x,y)+\psi(x-y)/2\) with s symmetric, so arbitrary symmetric terms cancel and play no order-theoretic role. This answers the scalar integral representation question and applies directly to the proposed multivariate order.

For clarity in dimension one, an equivalent complete elementary test family consists of signed threshold functions
\[
\psi_t(d)=\mathbf1_{d>t}-\mathbf1_{d<-t},\qquad t\ge0.
\]
Indeed these are odd increasing; their expectation inequalities are exactly the nonnegative-threshold inequalities. Those inequalities alone imply the corresponding comparison at every negative threshold, with no continuity assumption: for s>0 take \(t\uparrow s\), \(t\ge0\), giving \(\mathbb P(D\ge s)\le\mathbb P(D\le-s)\); rearranging gives \(\mathbb P(D>-s)\le\mathbb P(-D>-s)\). Thus the continuity assumption in the source Remark 2.5 is unnecessary for this reduction. Inclusive endpoint tests follow by monotone limits. In integral form all odd nondecreasing scalar functions can be represented through nonnegative Stieltjes increments of their restriction to \(d>0\): use \(\operatorname{sgn}(d)\) for its right limit at zero, integrate signed indicators \(\operatorname{sgn}(d)\mathbf1_{|d|\ge t}\) against its nonatomic Stieltjes increments, and for each positive jump location t split the jump into inclusive and strict signed thresholds according to the chosen value at t. All coefficients are nonnegative, and the usual pointwise Stieltjes reconstruction gives the function. Bounded functions avoid convergence issues; integrable unbounded tests are obtained by truncation. This adds a literal threshold integral form, including atomic distributions.

## 3. Transport decomposition and extreme laws

Let \(\mathcal K_d\) be the convex set of probability measures \(\mu\) on \(\mathbb R^d\) such that \(\mu\le_{\rm st}\check\mu\), with \(\check\mu\) the reflection image \(x\mapsto-x\). Convexity follows by linearity of the bounded monotone tests.

If \(\mu\in\mathcal K_d\), the standard Strassen monotone-coupling theorem for the coordinatewise order on Euclidean space gives random vectors U,V with laws \(\mu,\check\mu\), respectively, and \(U\le V\) almost surely. Set \(Z=-V\), so U and Z both have law μ and \(U+Z\le0\). Averaging their marginal laws gives
\[
\mu=\int\tfrac12(\delta_x+\delta_z)\,d\pi(x,z),\quad
\pi\{x+z\le0\}=1,
\tag{2}
\]
where \(\pi=\mathcal L(U,Z)\). Conversely an elementary pair law with \(x+z\le0\) is in \(\mathcal K_d\) by coupling x to −z and z to −x; then every probability mixture is too. This proves the exact transport characterization in all dimensions, including possibly mixed-sign x,z and atoms. It is important that the coupling in (2) is of the law of differences, not a claim that the original X,Y can be corrected independently.

If both x,z are coordinatewise nonpositive, their elementary mixture decomposes further into the two point masses, themselves in \(\mathcal K_d\). A point mass \(\delta_x\) belongs to the set iff \(x\le0\), and then is extreme even in the larger space of all probability measures. For distinct x,z with \(x+z\le0\) and x not coordinatewise nonpositive, consider any law supported on \(\{x,z\}\) with mass p at x. In a monotone coupling with its reflection, mass at x cannot couple to −x since \(x\nleq -x\), and must couple to −z whose total mass is 1−p. Thus any such law in \(\mathcal K_d\) has \(p\le1/2\). The law with p=1/2 is therefore extreme: in any convex decomposition both laws must be supported on the same two-point set, both p-values at most 1/2, and their average 1/2 forces equality. The argument is symmetric if z is the point not coordinatewise nonpositive.

Conversely (2), splitting elementary mixtures whose both atoms are nonpositive, represents every law as a mixture of the listed extreme laws. If a law not itself on the list were extreme, the mixing family could not be almost surely the same probability measure as that law. There would then be a bounded Borel test with nonconstant integral across that family: use a countable determining family for probability laws on Euclidean space, e.g. bounded continuous functions approximating rational rectangles, and note that if every integral were constant the measures would agree almost surely. Split the mixing family at a level where the chosen integral is nonconstant on two subsets of positive mixing probability. Their normalized averages are distinct elements of the convex set, contradicting extremality. Thus the list is exhaustive. No infinite-dimensional compactness of this set of probability measures is asserted or needed.

In the scalar case this says exactly that every reflection-dominated law is a mixture of negative (or zero) point masses and equal-mass pairs \((a,-b)\), \(0<a\le b\). It provides a concrete probabilistic structure for the new order, stronger than only testing marginal tail differences.

## 4. All universally preserving common scalar transformations

Let \(f:\mathbb R\to\mathbb R\) be an arbitrary function such that \(X\preceq Y\) implies \(f(X)\preceq f(Y)\) for every pair (f Borel if one wishes to apply this to all random variables; finite-support tests suffice for necessity). Constant pairs x≤y satisfy the order, which forces \(f(x)\le f(y)\). Thus f is nondecreasing.

For any d>0 and base points x,y take the random pair with probability one half at \((x+d,x)\) and one half at \((y,y+d)\). Its difference distribution is symmetric, so both comparison directions hold. Applying f to both directions implies that the two-point difference law of transformed pairs is also symmetric (stochastic comparison both ways is equality in law with its reflection). The two values are
\(\alpha=f(x+d)-f(x)\ge0\), and \(-\beta=f(y+d)-f(y)\le0\). Symmetry of an equal two-point law with these signs implies \(\alpha=\beta\), including zero. Thus for every d>0 the increment \(f(x+d)-f(x)\) is independent of x. Taking x=0 yields a function \(F=f-f(0)\) additive for positive increments, and by subtraction additive on the whole line. Since F is nondecreasing, the usual rational approximation for additive monotone functions gives \(F(x)=ax\) with \(a\ge0\). Conversely a nonnegative affine transformation simply multiplies the difference by a, and preserves the order. This completely answers the source §5 common-marginal-transformation question at the universal level; pair-specific nonaffine functions may of course succeed for particular distributions.

## 5. Sharp transitivity criterion for the copula of successive differences

For fixed bivariate copula C, realize \((U,V)\) with that copula and uniform margins on (0,1). Call C radially symmetric if \((U,V)\) has the same law as \((1-U,1-V)\). When arbitrary marginals are specified, use this common quantile representation \(A=F^{-1}(U),B=G^{-1}(V)\): for distributions with atoms this fixes an unambiguous realization using the prescribed copula latent uniforms. The inverse is the left generalized quantile; choices at null sets of u do not matter.

**Theorem (sharp copula condition).** The following are equivalent:
- For every such pair of margins with \(A\le_{\rm st}-A\) and \(B\le_{\rm st}-B\), the sum satisfies \(A+B\le_{\rm st}-(A+B)\).
- C is radially symmetric.

This is exactly a universal transitivity guarantee over successive differences A=X−Y, B=Y−Z: their sum is X−Z, and any A,B can be so realized by taking \(X=A+B,\ Y=B,\ Z=0\).

For sufficiency, let \(F_-^{-1},G_-^{-1}\) denote quantiles of reflected margins. Stochastic dominance of each margin gives \(F^{-1}(u)\le F_-^{-1}(u)\), and similarly for G, a.e. in u (indeed for the usual quantile convention everywhere in (0,1)). Also \(F_-^{-1}(u)=-F^{-1}(1-u)\) a.e.; the right hand side is a nondecreasing quantile representation with the correct reflected marginal, which agrees a.e. with the generalized quantile. Radial symmetry now implies
\[
(F_-^{-1}(U),G_-^{-1}(V))
\stackrel d=(-F^{-1}(U),-G^{-1}(V)).
\]
The left-hand vector coordinatewise dominates \((A,B)\) on this shared uniform space. Summation gives the desired comparison in law.

For necessity, choose every pair of centered uniform margins
\[
A=\alpha(U-1/2),\qquad B=\beta(V-1/2),\quad \alpha,\beta>0.
\]
Each is symmetric about zero. If the universal property holds, \(A+B\le_{\rm st}-(A+B)\). They are bounded with equal means zero; stochastic dominance with equal finite means forces equality in distribution (e.g. the nonnegative quantile differences have integral zero). Therefore the bounded variable \(\alpha(U-1/2)+\beta(V-1/2)\) has symmetric law for every positive α,β.

Write \(u=U-1/2,v=V-1/2\). For every positive odd integer m, the polynomial
\[
\mathbb E(\alpha u+\beta v)^m
=\sum_{j=0}^m\binom mj\alpha^j\beta^{m-j}\mathbb E[u^jv^{m-j}]
\]
vanishes for every α,β>0. A real polynomial vanishing on the open positive quadrant is identically zero, so all mixed odd-total-degree moments vanish. Every mixed even-total-degree moment already agrees with the corresponding moment of (−u,−v). Thus all polynomial expectations agree under the laws of \((u,v)\) and \((-u,-v)\). They are probability measures on the compact square \([-1/2,1/2]^2\). Polynomial density in continuous functions on this square (Stone–Weierstrass) implies equality of measures, i.e. radial copula symmetry.

This is a necessary and sufficient condition on the *fixed copula* for universal transitivity, not a necessary condition for an individual triple to happen to be transitive. Independent differences satisfy it, as do other radially symmetric copulas, but marginal order of successive differences alone cannot guarantee transitivity. It answers the source's conditional question without imposing unrealistically strong pairwise independence of all three variables.

## 6. Correction and exact repair of random-sum preservation

Interpret the source Theorem 2.12 for nonnegative integer counts N,M (bounded by n if only n pairs are supplied), jointly distributed and independent of an independent sequence of paired variables \((X_i,Y_i)\). All pairs individually satisfy \(X_i\preceq Y_i\). Put
\[
X^{(N)}=\sum_{i=1}^N X_i,\qquad Y^{(M)}=\sum_{i=1}^M Y_i,
\]
with empty sums zero. Counts are almost surely finite when the sequence is infinite. The following is a sharp universal statement for each fixed count coupling:

(a) For **all independent nonnegative paired variables** satisfying the pair order, \(X^{(N)}\preceq Y^{(M)}\) holds iff \(N\le M\) almost surely.

(b) For **all independent real paired variables** satisfying the pair order, it holds iff \(N=M\) almost surely.

For nonnegative sufficiency in (a), condition on N=n,M=m with n≤m. The difference is
\[
\sum_{i=1}^n(X_i-Y_i)-\sum_{i=n+1}^m Y_i.
\]
Each paired difference is stochastically dominated by its negative, and each extra \(-Y_i\) is pointwise nonpositive, hence stochastically dominated by its negative. The involved variables over disjoint indices are independent conditional on counts, because the entire count vector is independent of the paired variables. The usual stochastic order is preserved under independent convolution, giving the conditional reflection dominance; averaging the inequalities gives the unconditional comparison. If N=M no sign restriction on summands is needed, proving the sufficiency in (b).

For necessity in (a), if \(\mathbb P(N>M)>0\) then for some positive integer j,
\(p=\mathbb P(N\ge j>M)>0\), since \(\{N>M\}\) is the countable union of these events. Set every pair except j to the deterministic (0,0). For pair j choose (10,8) or (0,3) with probability one half each, independently of counts. This pair is nonnegative and satisfies the individual weak joint order: its difference takes 2 and −3 equiprobably, and these two atoms are dominated by their reflected law, as one can check by coupling 2 to 3 and −3 to −2.

Now take threshold t=9. On events both counts include j the difference equals 2 or −3, so neither it nor its negative exceeds 9. When neither includes it the difference is zero. When only M includes j the difference is −8 or −3, so neither it nor its negative exceeds 9. When only N includes j the difference is 10 or 0, and its reflection is nonpositive. Hence
\[
\mathbb P(X^{(N)}-Y^{(M)}>9)=p/2>0,\quad
\mathbb P(Y^{(M)}-X^{(N)}>9)=0,
\]
contradiction. This proves necessity of \(N\le M\) almost surely, not just a stochastic comparison of their marginals. For (b), necessity already forces \(N\le M\) almost surely by (a); if \(\mathbb P(M>N)>0\), choose a j with \(\mathbb P(M\ge j>N)>0\), set pair j to the constant (−1,−1) and all others to zero. Then the compound difference equals +1 with positive probability and is otherwise zero, so it cannot be dominated by its negative. This proves (b).

A particularly simple counterexample to the literal source Theorem 2.12, even with nonnegative summands, has all \(X_i=Y_i=1\) and the count pair \((N,M)\) uniformly distributed among \((1,2),(2,3),(3,1)\). The marginal count laws are equal, so \(N\le_{\rm st}M\) holds. Compound difference is \(-1,-1,2\) equiprobably, which exceeds threshold 3/2 with probability 1/3 while its negative never does. This alone refutes the printed assertion. Statements (a),(b) give a sharp distribution-free correction and identify precisely why merely using a monotone coupling of the *marginal* counts would change the original joint dominance comparison. Requiring a particular count coupling is essential.

## 7. Source and priority

- Belzunce and Martínez-Riquelme, arXiv:2601.17511v1, https://arxiv.org/abs/2601.17511 and full text https://arxiv.org/pdf/2601.17511 . Definition 2.2 gives difference/reflection order; §2 following Theorem 2.13 explicitly asks for the Shanthikumar–Yao-style integral representation; Theorem 2.12 states random-sum preservation under marginal stochastic count ordering; Remark 2.5 assumes continuity for positive-threshold reduction. §5 item 1 asks for transformation families preserving the criterion and conditions for transitivity, and item 2 proposes its multivariate extension. These are precisely the questions addressed here. A counterexample to a printed statement is a candidate correction, not an accepted published erratum.
- I. Montes, J. J. Salamanca and S. Montes, *A modified version of stochastic dominance involving dependence*, Stat. Probab. Lett. 165 (2020), 108848, https://doi.org/10.1016/j.spl.2020.108848 . Prior dif-stochastic dominance and equivalent absolute-regret ordering, connections to standard stochastic order under copula assumptions. The source explicitly acknowledges the prior definition and regret interpretation. Those ideas and ordinary increasing-function characterization of stochastic dominance are not new here.
- J. G. Shanthikumar and D. D. Yao (1991), joint stochastic orders and test-function approach as cited by the source §2. The result here is the exact maximal weak-joint test class, not the general method of antisymmetric joint test functions.
- V. Strassen (1965), *The existence of probability measures with given marginals*, Ann. Math. Statist. 36, 423–439, the standard monotone-coupling theorem used in the multivariate decomposition, not a novel transport existence theorem.

Conventional priority searches on 26 December 2026 for exact source ID 2601.17511, weak joint stochastic dominance integral representation, dif-stochastic dominance regret and related copula terminology found the primary source and Montes et al. prior definition and regret equivalence, not the exact maximal class, transport extreme laws, sharp radial copula criterion, affine characterization, or sharp count-coupling repair in this combination. Repository source-ID search gave no result. This is a limited conventional gate, not proof that no earlier result exists, and prior standard stochastic-order machinery is credited. The mathematical conclusions are structural and apply to arbitrary probability laws, not empirical financial returns or a validated trading strategy. No formal verification or external peer review.
