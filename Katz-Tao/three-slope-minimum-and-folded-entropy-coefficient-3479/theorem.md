# The minimizing three-slope orbit and the corrected continuous coefficient

**Abstract.** For rational sum–difference exponents with three tested directions, we prove an explicit lower bound in terms of the quadratic form \(a^2-ab+b^2\). Combined with the Katz–Tao bound, this determines the unique minimizing projective orbit: the ordinary sum and difference configuration. The numerical value of that minimum remains open here. A conditional-entropy formula for any finite list of tested slopes is the main tool. We also evaluate the corrected folded-entropy infimum associated with Tao's continuous-limit construction: it is \(\log(2/\sqrt3)\) for every real limiting slope. We do **not** prove a matching upper asymptotic for the discrete exponent.

## 1. Statements

A direction is a nonzero rational linear form on \(\mathbb Q^2\), modulo nonzero rational multiples. For \(k\ge2\) distinct tested directions \(L_i\) and another direction \(D\), write \(\operatorname{SD}(L_1,\ldots,L_k;D)\) for the least \(c\) such that
\[
 |D(E)|\le \left(\max_i |L_i(E)|\right)^c
 \qquad(\varnothing\ne E\subset\mathbb Q^2\text{ finite}).
\]
This is the finite-set formulation of [Tao, (1.1)–(1.2)][T]. It is invariant under invertible rational changes of variables and permutations of the tests. Two tests determine the pair, so \(c\le2\). All logarithms are natural.

Any three tests can be normalized to \(X,Y,X+Y\): write the third as a linear combination of the first two and absorb the two nonzero coefficients into them. Write the output in these coordinates as \(D=bX+aY\), with coprime integers \(a,b\), \(b>0\), \(a\notin\{0,b\}\). This is output slope \(a/b\) in the convention \(X+rY\). Put
\[
 m=a^2-ab+b^2,\qquad \kappa=\log(2/\sqrt3).
\]

**Theorem 1.** For every such normalized configuration,
\[
 \boxed{\displaystyle
 \operatorname{SD}(X,Y,X+Y;bX+aY)
 \ \ge\ 1+\frac{\log m}{\log(4m/3)}
 \ =\ 2-\frac{\kappa}{\tfrac12\log m+\kappa}.}
 \tag{1}
\]
Among all triples of tested directions and distinct outputs the minimizing configurations form **exactly one projective orbit**, represented by \(D=X-Y\) in this normalization. The normalized minimizing slopes are \(-1,2,1/2\). The minimum lies between \(1+\log3/\log4\) and \(11/6\), inclusive. Every other orbit has exponent at least \(1+\log7/\log(28/3)>11/6\).

Consequently, if \(b\to\infty\) and \(a/b\to\alpha\in\mathbb R\), the right side of (1) equals
\[
 2-\frac{\kappa}{\log b}+O_\alpha((\log b)^{-2}).
\]
Indeed \(m/b^2\to1-\alpha+\alpha^2>0\).

For a smooth compactly supported probability density \(f\) on \(\mathbb R^2\), let \(f_0,f_\infty,f_1\) be the densities of the two coordinates and their sum. Put \(B(f)=\max_{r=0,\infty,1}h(f_r)\), where \(h(g)=-\int g\log g\) is differential entropy and \(0\log0=0\). Write \(h_2\) for its two-dimensional version. For real \(\alpha\) put
\[
 f_{(\alpha)}(x,y)=\sum_{j\in\mathbb Z} f(x-\alpha j,y+j),
 \qquad (x,y)\in\mathbb R\times[0,1).
\]

**Theorem 2.** For every real \(\alpha\),
\[
 \boxed{\displaystyle \inf_f\bigl(2B(f)-h_2(f_{(\alpha)})\bigr)=\kappa.}
 \tag{2}
\]
The infimum is not attained in this class.

**Context and scope.** [Green–Ruzsa, §2][GR] use families of rational slopes of bounded height and tensor powers in the arithmetic Kakeya problem. [Tao, Theorem 1.3(i)][T] proves the order of the three-test deficit as a function of rational complexity and describes the motivation from AlphaEvolve's Gaussian-like examples. Here (1) is an explicit bound at every slope. For (2), we mean the **corrected** variational expression, not the printed formula in [Tao, v1, (1.9) and (5.1)][T]. The correction was already pointed out by [vengy][MO] and [Simd][MA]. In fact, with \(L=\log b\), \(A=h_2(f_{(\alpha)})\), \(B=B(f)\), the entropy estimates on p. 18 there give the ratio
\[
 \frac{2L+A+o(1)}{L+B+o(1)}
 =2-\frac{2B-A+o(1)}{L}.
\]
We evaluate that coefficient's infimum. This does not determine whether the asymptotic equality suggested after Tao's Theorem 1.4 holds with the corrected coefficient. References checked December 17, 2026; no exhaustive priority claim is made.

## 2. An exact conditional-entropy formula

Let \((X,Y)\) run over finitely supported rational-valued pairs, without any independence requirement. Write \(H\) for Shannon entropy and set
\[
 T=H(D),\qquad R=H(X,Y\mid D),\qquad M=\max_i H(L_i)
\]
with the forms evaluated at this pair.

**Lemma.** For any list of tests and output as in §1,
\[
 \operatorname{SD}(L_1,\ldots,L_k;D)
 =\sup_{M>R}\frac{T-R}{M-R}. \tag{3}
\]

To see that the supremum is at least the set exponent, take one representative in \(E\) for each distinct output and use the uniform law on these representatives. Then \(R=0\), \(T=\log|D(E)|\), and \(M\le\log\max_i|L_i(E)|\). For nonconstant output we have \(M>0\) since two tests separate points. Constant outputs impose no restriction.

For the reverse inequality fix a law with \(M>R\) and \(T>R\), since nonpositive ratios need no proof. We can approximate its probabilities by rationals on the same finite support and pass to the limit by continuity. Change variables and clear denominators so that \(X,Y\) are integer digits, \(D=X-Y\), and \(L_i=c_iX+d_iY\) with integer coefficients and \(c_i+d_i\ne0\). Indeed choose an independent coordinate \(Y\) alongside \(D\), set \(X=D+Y\), and scale both coordinates together as needed. None of the entropies changes.

Let \(n\) grow through multiples of the probability denominator. Take all pairs of length-\(n\) words \((x,y)\) of the prescribed joint type, i.e. with the digit pairs occurring in their prescribed exact counts. The number of possible difference words \(z=x-y\) is
\(\exp(nT+o(n))\). Each has the same number \(J_n=\exp(nR+o(n))\) of witnesses: partition positions by the digit of \(z\) and within each part use the multinomial count for the prescribed digit pairs. These estimates follow from Stirling's formula. Each tested word has the prescribed marginal type for that form, so there are at most \(\exp(nM)\) possible words per test. Indeed under the corresponding independent product law each such word has probability \(\exp(-nH(L_i))\).

Use a random common affine slice of the words. Related type-class slices appear in [Mergen, §III][M]; the issue here is to retain many distinct target values in the presence of multiple witnesses. Fix an integer \(C>1\) larger than twice the maximum absolute input digit and larger than all \(|c_i+d_i|\). By Bertrand's postulate choose a prime
\[
 J_n+n+C<p<2(J_n+n+C).
\]
Take a uniformly random linear form \(\lambda\) on \(\mathbb F_p^n\) and an independent uniform \(u\in\mathbb F_p\). Keep pairs with \(\lambda x=\lambda y=u\), reducing words modulo \(p\) only for these tests.

Fix an output word \(z\). It has a nonzero digit because \(T>0\), and it remains nonzero modulo \(p\). The event \(\lambda z=0\) has probability \(1/p\). Conditional on this event, the \(J_n\) witness tests \(\lambda x=u\) each have probability \(1/p\) and are pairwise independent. In fact \(x-x'\) for two distinct witnesses cannot be a multiple \(\eta z\) modulo \(p\). Sum over positions where the same fixed nonzero digit \(e\) of \(z\) occurs. The two \(x\)-digit multisets on these positions coincide by the joint type, so \(0=\eta e\cdot\#\{j:z_j=e\}\) in \(\mathbb F_p\). Since \(p>n\) and \(0<|e|<p\), this forces \(\eta=0\); then \(x=x'\) over the integers and so \(y=y'\). Thus the difference of the two linear tests is uniform on the conditioned space, while the independent \(u\) makes the first test uniform even given \(\lambda\).

The conditional hit count has mean \(\mu=J_n/p\le1\) and second moment at most \(\mu+\mu^2\). By Cauchy–Schwarz the chance of at least one hit is at least
\[
 \frac{\mu}{1+\mu}\ge \frac{1}{4(n+C+1)} .
\]
Still conditional on \(\lambda z=0\), each retained tested word \(w\) must satisfy \(\lambda w=(c_i+d_i)u\). For any fixed candidate \(w\) this identity has probability \(1/p\) even given \(\lambda\). Reject the whole slice if any test has more than \(8k(n+C+1)\exp(nM)/p\) distinct retained words. The conditional rejection probability is at most \(1/[8(n+C+1)]\) by Markov's inequality and the union bound.

Thus each \(z\) survives in an unrejected slice with probability at least \(1/[8p(n+C+1)]\). By linearity of expectation some unrejected slice has at least \(\exp(n(T-R)+o(n))\) outputs and at most \(\exp(n(M-R)+o(n))\) values of each test, since \(\log p=nR+o(n)\). Encode each coordinate word by the same integer linear map \(x\mapsto\sum_j x_j B_0^j\), with \(B_0\) an integer greater than twice the largest absolute output digit and greater than one. Distinct output words remain distinct by reduction one digit at a time, and the test counts cannot increase. Taking logarithms and passing to the limit proves (3). \(\square\)

## 3. From a planar law to the projective classification

Use primitive integer representatives for all the forms. For a smooth compactly supported density \(f\) on the plane write \(h_L\) for the differential entropy of its projection by \(L\), and \(B_*=\max_i h_{L_i}\). Then
\[
 \operatorname{SD}\ \ge\
 \frac{2h_D-h_2(f)}{B_*+h_D-h_2(f)}
 \qquad\text{if }B_*+h_D-h_2(f)>0. \tag{4}
\]
Indeed take the law on \(\mathbb Z^2\) with masses proportional to \(f(i/N,j/N)\). Its entropy is \(2\log N+h_2(f)+o(1)\). Each projected entropy is \(\log N+h_L+o(1)\): a primitive row \(L\) extends to a unimodular integer matrix; in these coordinates the rescaled marginal masses \(N\Pr(L=j)\) converge uniformly to the marginal density at \(j/N\) by uniform Riemann sums on a compact rectangle. The normalization divided by \(N^2\) tends to one. The entropy estimates follow by continuity of \(-t\log t\) on bounded intervals including zero, and Riemann summation. As \(R=H(X,Y)-T\), substitution in (3) proves (4).

Use the centered Gaussian with covariance
\[
 Q=\begin{pmatrix}1&-1/2\\-1/2&1\end{pmatrix}.
\]
It is admissible by approximation: multiply its density by smooth cutoffs between zero and one, equal to one on balls of increasing radii and compactly supported, and renormalize. The densities and their fixed projections converge pointwise and are eventually bounded by twice the respective Gaussian densities. The bound \(|t\log t|\ll\sqrt t\) on each bounded interval gives integrable domination for all these entropy integrals.

The three test variances are all one, the output variance is \(m\), and \(\det Q=3/4\). With \(h_0^*=\frac12\log(2\pi e)\) the corresponding entropies are
\[
 B_*=h_0^*,\qquad h_D=h_0^*+\tfrac12\log m,\qquad
 h_2=2h_0^*-\kappa .
\]
These give (1) by (4).

For completeness \(m\) is invariant under reordering the normalized tests: the group is generated by swapping \(X,Y\) and by replacing them by \(X+Y,-Y\); on the coefficients these operations exchange the entries or replace \(a\) by \(b-a\), preserving primitivity and \(m\). The projective transformation fixing all three directions is the identity, since fixing the two axes forces a diagonal matrix and fixing their sum forces equal diagonal entries.

Coprimality gives \(m\) odd by reduction modulo two; modulo three \(m\equiv(a+b)^2\). The identity \(4m=(2a-b)^2+3b^2\) shows that \(m=1\) gives only test directions and that \(m=3\) gives precisely \(-1,2,1/2\) as output slopes. The transformations just described permute these transitively. All other admissible \(m\) are at least seven. The right side of (1) is increasing in \(m\), and the value at seven exceeds \(11/6\) since \(7>(4/3)^5\). On the orbit of \(-1\), [Katz–Tao, Theorem 1.1, (4)][KT] gives the upper bound \(11/6\) by taking the two coordinate projections as the vertex sets and \(E\) as the graph. This proves the classification. \(\square\)

## 4. The continuous coefficient

Folding can only reduce entropy:
\[
 h_2(f_{(\alpha)})\le h_2(f).
\]
In fact \(-(\sum p_j)\log(\sum p_j)\le-\sum p_j\log p_j\) for nonnegative summands. Integrate this for the folded sum, using that the shifted strips partition the plane.

The sharp Young inequality in the needed form is
\[
 Z=\int_{\mathbb R^2}(p(x)q(y)r(x+y))^{2/3}\,dx\,dy
 \le \sqrt3/2
 \tag{5}
\]
for probability densities. We recall a proof for the smooth compactly supported inputs here, including strictness, using the geometric Brascamp–Lieb heat flow [Bennett–Carbery–Christ–Tao, Example 1.6 and Proposition 2.8][BL].

Take \(v_1=(1,0)\), \(v_2=(-1/2,\sqrt3/2)\), \(v_3=v_1+v_2\). Then \(\sum_i (2/3)v_i v_i^{\mathsf T}=I\) and \(z\mapsto(v_1\cdot z,v_2\cdot z)\) has Jacobian \(\sqrt3/2\). Evolve \(p,q,r\) by convolution with the heat kernel \((4\pi t)^{-1/2}\exp(-s^2/(4t))\), obtaining \(p_i(t,s)\). Set \(F(t,z)=\prod_i p_i(t,v_i\cdot z)^{2/3}\), and let \(s_i=\partial_s\log p_i(t,v_i\cdot z)\). Direct differentiation gives
\[
 (\partial_t-\Delta_z)F
 =F\left(\tfrac23\sum_i s_i^2-
 \left|\tfrac23\sum_i s_i v_i\right|^2\right)
 =\tfrac29 F(s_1+s_2-s_3)^2 .
\]
Hence \(\int F(t,z)\,dz\) is nondecreasing. On compact time intervals inside \(t>0\), the heat kernel and bounded initial supports give Gaussian decay of \(F\) and polynomial bounds on the first two spatial logarithmic derivatives and the logarithmic time derivative, by differentiating the kernel under the integral. This justifies integration by parts and differentiation. As \(t\to\infty\), substitute \(z=\sqrt t\,w\); the integrand including the Jacobian converges to \((4\pi)^{-1}e^{-|w|^2/4}\), with Gaussian domination by bounded initial supports. Thus the limit is one. At zero use Fatou's lemma to get (5) after the coordinate change.

Equality would force the integral to be constant for all \(t>0\). The displayed square would vanish everywhere, so at any fixed \(t>0\) the logarithmic derivatives satisfy \(s_1(x)+s_2(y)=s_3(x+y)\) as functions of the scalar arguments. Differentiating forces all three to be affine. But \(s_1(x)+x/(2t)\) is the mean of \(u/(2t)\) under the probability law proportional to \(p(u)\exp(-(x-u)^2/(4t))\,du\). It is bounded and strictly increasing: its derivative is the positive variance of \(u\) under that law divided by \(4t^2\). This contradicts affinity. Thus (5) is strict for the inputs used here.

Apply (5) with \(p=f_0,q=f_\infty,r=f_1\). Then \(Z>0\), since wherever \(f>0\) the three marginal densities are positive. Nonnegative relative entropy of \(f\) with respect to the density \((pqr)^{2/3}/Z\) gives
\[
 2B(f)-h_2(f)
 \ \ge\ \tfrac23\big(h(p)+h(q)+h(r)\big)-h_2(f)
 \ \ge\ -\log Z\ >\ \kappa.
\]
All logarithmic integrals here are finite by the corresponding marginal entropy integrals. This proves the strict lower bound for every admissible folded density as well.

Finally, the smooth cutoff Gaussians from §3 give \(2B(f)-h_2(f)\to\kappa\). A common positive dilation of both variables and a translation leave this difference invariant: the marginal entropies all change by the log of the scale, and joint entropy by twice that log. For each cutoff shrink and translate so its support lies in \(0<y<1\). The fold then has just the unshifted term on the defining strip, for every \(\alpha\). This proves sharpness and nonattainment in (2). \(\square\)

[T]: https://arxiv.org/pdf/2511.15135v1
[KT]: https://arxiv.org/pdf/math/9906097v3#page=1
[GR]: https://arxiv.org/pdf/1712.02108#page=7
[MO]: https://mathoverflow.net/questions/516805/
[MA]: https://mathoverflow.net/a/516806
[BL]: https://arxiv.org/pdf/math/0505065v5
[M]: https://www.gokhanmergen.com/agentic-information-theory/papers/sum-difference-entropy-extremals.pdf#page=7
