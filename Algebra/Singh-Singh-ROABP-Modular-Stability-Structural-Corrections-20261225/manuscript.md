# A fixed-input obstruction to the Singh–Singh modular stability conjecture for ROABPs

Independently internally audited research and correction note, 25 December 2026. Exact source: Shalender Singh and Vishnupriya Singh, *An Algebraic Rigidity Framework for Order-Oblivious Deterministic Black-Box PIT of ROABPs*, arXiv:2602.13449v1, physical PDF pp. 4 and 26–29, particularly §4.7.2 Conjecture 4.7.2 and Proposition 4.7.3. The conjecture is false already at constant width and individual degree one over a fixed algebraically closed field of characteristic zero. The obstruction simultaneously annihilates the polynomial for every modular parameter \(g\), not merely one tailored to \(g\). We give a precise counterexample, an exact formula on linear forms, and the elementary \(n\)-dependent sparse bound which does survive. This concerns the specified substitution family only and does not settle general deterministic polynomial identity testing.

## 1. Exact setup

For a field \(\mathbb K\), prime \(r\) different from its characteristic, and \(g\in\mathbb F_r^\times\), let
\[
 R_r=\mathbb K[\lambda]/(\lambda^r-1),\qquad
 \Gamma_g(x_i)=\lambda^{g^i\bmod r}\in R_r.
\]
Write \(B_r(C)=\{g\in\mathbb F_r^\times:C(\Gamma_g)\equiv0\}\).
The primary source §2.1 uses widths \(w\), individual degree \(d\) and product form \(e_1^\top A_1(x_1)\cdots A_n(x_n)e_w\), each matrix polynomial univariate of degree at most \(d\). It considers an algebraically closed field of characteristic zero or sufficiently large characteristic. In ordinary diagonal ROABP terminology boundary vectors may be arbitrary; we distinguish that convention below.

Conjecture 4.7.2 proposes a polynomial \(R(w,d)\) independent of \(n\) and an absolute \(\epsilon>0\) such that for every nonzero width-\(w\), degree-\(d\) ROABP polynomial and every prime \(r\ge R(w,d)\), the number of bad parameters is at most \(r^{1-\epsilon}\). Here §2.1 and §2.8 expressly specify individual degree. The source's own Example 4.7.3 acknowledges that two monomials may collide for a particular chosen \(g\); it distinguishes its conjecture by requiring one fixed polynomial and many bad \(g\). The following construction satisfies that quantifier order.

## 2. Universal bad sets at width two and one

**Theorem 1.** For every prime \(r\ge3\), there is a nonzero width-two ROABP of total as well as individual degree one, with coefficients in \(\{-1,0,1\}\), for which \(B_r(C)=\mathbb F_r^\times\). In particular no proposed threshold depending only on \(w,d\), polynomial or otherwise, can imply the asserted bad-set estimate uniformly in the number of variables.

Take \(n=r\) and
\[
 C(x_1,\ldots,x_r)=x_1-x_r.
\]
For every \(g\ne0\) in \(\mathbb F_r\), Fermat's identity gives \(g^r=g\). Therefore \(\Gamma_g(x_1)=\Gamma_g(x_r)\), so \(C(\Gamma_g)=0\) as a ring element, not merely after evaluation at one root. The polynomial is fixed before \(g\) is chosen. Its width-two decomposition in the exact source's endpoint convention is
\[
 A_1(x_1)=\begin{pmatrix}x_1&1\\0&0\end{pmatrix},
 \quad A_r(x_r)=\begin{pmatrix}0&1\\0&-x_r\end{pmatrix},
 \quad A_i=I_2\ (1<i<r).
\]
Direct multiplication with \(e_1^\top\) and \(e_2\) gives \(x_1-x_r\). It is nonzero over \(\mathbb C\), the fixed field used here, and indeed over any field. For any proposed finite \(R(2,1)\) and \(\epsilon>0\), choose a prime sufficiently large that \(r\ge R(2,1)\) and \(r-1>r^{1-\epsilon}\). This contradicts the conjecture's bound. The same example uses width exactly two in the ordinary minimal-width sense: a width-one ROABP is a product of univariate polynomials, whereas \(x_1-x_r\) is not such a product.

The gap does not stem from allowing unused variables. Replacing each intermediate identity by \(x_i I_2\) yields the nonzero multilinear polynomial \((x_1-x_r)\prod_{2\le i<r}x_i\), genuinely dependent on every variable, with the same complete modular collapse. Its total degree grows but its individual degree remains one as required. If total-degree-one and genuine dependence on every variable are both desired, use \(n=2(r-1)\) and
\[
 C=\sum_{i=1}^{r-1}(x_i-x_{i+r-1}).
\]
This is computed by width-two upper-triangular accumulator matrices \(A_i=\begin{pmatrix}1&a_ix_i\\0&1\end{pmatrix}\), where the first \(r-1\) coefficients \(a_i=1\) and the rest \(a_i=-1\); the \(e_1,e_2\) boundary entry is the sum. Each pair has equal modular exponent because \(g^{r-1}=1\), so again all \(g\) are bad.

**Diagonal interpretation.** In the usual diagonal model with arbitrary boundary vectors, \(C=x_1-x_r\) is computed by
\[
 (1,-1)\,\operatorname{diag}(x_1,1)\,
 I_2\cdots I_2\,\operatorname{diag}(1,x_r)\,(1,1)^\top.
\]
Thus even the substantive standard-boundary interpretation of their Proposition 4.7.3 is false. Under their literal §2.1 requirement \(e_1^\top(\cdots)e_w\), a width-two product of entirely diagonal matrices has zero \((1,2)\) entry identically; its nonzero subclass is empty and that special proposition would instead be vacuous. We do not claim to refute a vacuous subclass. Theorem 1 by explicit non-diagonal endpoint matrices refutes the main conjecture in the exact literal model regardless.

**Theorem 2 (width one over the source field).** Fix \(\mathbb K=\mathbb C\). For every prime \(r\ge3\) a nonzero width-one ROABP, of individual degree one and depending on every variable, also has \(B_r(C)=\mathbb F_r^\times\).

Let \(\zeta\in\mathbb C\) be a primitive \(r\)-th root. Use the \(r\) distinct indices \(i_a=1+a(r-1)\), \(0\le a<r\), so \(n=1+(r-1)^2\), and define
\[
 C=\prod_{a=0}^{r-1}(x_{i_a}-\zeta^a)
    \prod_{\substack{1\le j\le n\\j\notin\{i_a:a=0,\ldots,r-1\}}}x_j.
\]
Every factor is a nonzero univariate polynomial of degree one in its own variable, yielding exactly width one, \(e_1=e_w=1\). Every variable is active. For every \(g\in\mathbb F_r^\times\), \(g^{i_a}=g\), so the first product maps to
\[
 \prod_{a=0}^{r-1}(\lambda^g-\zeta^a)
 =(\lambda^g)^r-1=0\quad\text{in }R_r.
\]
This gives complete collapse, simultaneously for all \(g\), at width one over the same fixed algebraically closed field for arbitrarily large \(r\). The roots-of-unity coefficients are allowed by the source. By contrast, a width-one polynomial with rational coefficients and individual degree \(<r-1\) cannot vanish in \(R_r\) at a primitive \(r\)-th root under any nonzero \(g\): every nonzero univariate factor of that degree is nonzero at \(\zeta^{g^i}\) by the degree of the rational cyclotomic polynomial. Thus the width-one obstruction uses the source's allowed field in an essential way for tiny individual degree. The width-two integer obstruction does not.

## 3. Exact bad sets for linear polynomials

The elementary arithmetic causes a large bad set even before the complete period can fit among the indices. For \(1\le i<j\le n\), take \(C=x_i-x_j\). Then
\[
 B_r(C)=\{g:g^{j-i}=1\},\qquad
 |B_r(C)|=\gcd(j-i,r-1).
\]
Indeed the two monomials in the quotient ring have identical exponents exactly in this case; the standard monomials \(1,\lambda,\ldots,\lambda^{r-1}\) are a basis over \(\mathbb K\). The group \(\mathbb F_r^\times\) is cyclic of order \(r-1\), giving the count. For odd \(r\) and \(n=(r+1)/2\), choosing \(i=1,j=n\) makes exactly \((r-1)/2\) bad parameters, even though \(n<r\).

More generally let \(C=a_0+\sum_{i=1}^n a_i x_i\) be a nonzero affine linear polynomial over any field \(\mathbb K\), and put \(F(z)=\sum_{i=1}^n a_i z^{i-1}\in\mathbb K[z]\). If \(a_0\ne0\) then \(B_r(C)=\varnothing\), because the other monomials have nonzero exponents modulo \(r\), and cannot cancel the coefficient of \(\lambda^0\). When \(a_0=0\), the exact formula is
\[
 |B_r(C)|=\sum_{\substack{\ell\mid r-1\\ z^\ell-1\mid F(z)}}\varphi(\ell). \tag{1}
\]
For a parameter \(g\) of multiplicative order \(\ell\), the exponents \(g^i\) are equal precisely when \(i\) are congruent modulo \(\ell\); different residue classes produce different nonzero exponents. Thus the coefficient sums in the quotient are exactly the sums over these residue classes, all of which vanish if and only if \(F\) has zero remainder modulo \(z^\ell-1\). Summing the Euler totients over the allowed orders proves (1), including fields where \(z^\ell-1\) need not be squarefree. Nothing requires factoring \(F\) to justify the identity. This also explains why periodic aliases affect a sizeable family of \(g\), not just accidental collisions between tailored monomials.

## 4. A corrected sparse guarantee

The following direct root bound is the usual sparse-polynomial isolation argument specialized to the exact modular family; we do not claim a new general sparse PIT result. If \(C=\sum_{a\in S} c_a x^a\ne0\) has \(s=|S|\) monomials, each coefficient \(c_a\ne0\), individual degree at most \(d<r\), then
\[
 |B_r(C)|\le\min(r-1,(s-1)(n-1)). \tag{2}
\]
Fix one exponent vector \(a^0\). If its image exponent \(\sum_i a_i^0g^i\bmod r\) differs from every other support image, its quotient-ring coefficient is \(c_{a^0}\ne0\). Any bad \(g\) must therefore satisfy at least one equality with another \(a\in S\). Dividing their difference by \(g\ne0\) yields a nonzero polynomial
\[
 \sum_{i=1}^n(a_i-a_i^0)z^{i-1}\in\mathbb F_r[z]
\]
of degree at most \(n-1\). Nonzeroness follows from distinct exponents and \(|a_i-a_i^0|\le d<r\). It has at most \(n-1\) roots in \(\mathbb F_r\), independent of the characteristic of \(\mathbb K\) (exponent arithmetic takes place in \(\mathbb F_r\), coefficient cancellation in \(\mathbb K\)). Union over \(s-1\) differences proves (2). In particular \(r-1>(s-1)(n-1)\) guarantees some good parameter. If a quantitative sparseness bound \(r^{1-\epsilon}\) is wanted, it suffices to impose \((s-1)(n-1)\le r^{1-\epsilon}\), as well as \(r>d\). For a two-term linear form, the preceding exact example attains \(n-1\) whenever \(n-1\mid r-1\); the \(n\)-dependence cannot be generally removed.

## 5. Fixed finite families and implications

Any fixed finite set of primes \(\mathcal R\), chosen independently of \(n\), can be defeated simultaneously by one input. Put \(L=\operatorname{lcm}\{r-1:r\in\mathcal R\}\) and \(C=x_1-x_{1+L}\) in \(1+L\) variables. For each \(r\in\mathcal R\), \(g^L=1\) for all nonzero \(g\) modulo \(r\), so all its substitutions annihilate \(C\). The width-two and degree-one representation above applies without change in endpoint products.

Consequently the specific modular-hashing correctness step of source §4.7.5 and the conditional algorithm with this same family in §7 fail on these instances if fed the original variable-indexed polynomial directly. This establishes failure of the conjecture as stated, not failure of arbitrary modular algorithms that choose moduli depending on \(n\), change the assignments, or first use a separately justified reduction. We do not adjudicate the validity of the source's other, nonmodular algorithms or its proposed structural variable reduction. In particular there is no claim to resolve the general black-box PIT problem.

## 6. Source and priority record

Primary source arXiv:2602.13449v1, https://arxiv.org/pdf/2602.13449 , §2.1, §2.8 (individual degree, standard endpoints, field); §§4.7.1–4.7.5 (substitution, full conjecture, special diagonal proposition, proposed conditional test); §7 conditional algorithm. The source's own two-monomial Example 4.7.3 is prior for collisions tailored to a single \(g\). We use periodicity to produce one fixed polynomial annihilated by all \(g\) for arbitrarily large allowed primes, even at width one in the stated field. Classical Fermat, cyclic group size, cyclotomic degree and sparse root-union bound are not novelty claims.

Exact internal GitHub source-ID search yielded zero. Direct World Research State catalogue (12,447 works) exact arXiv2602.13449 and “modular stability ROABP” both yielded zero. Conventional title/author/counterexample queries recovered the original primary paper and mirrors, not a matching explicit refutation. Indexed Hexagon/Ideosphere/EvidencePress/AIRR/LeftToSolve/aiXiv/Valency queries did not reveal a matching claim; LeftToSolve direct exact page could not be retrieved, and Hexagon direct catalogue access had earlier returned HTTP403, not circumvented. Direct EvidencePress releases catalog contained neither ROABP nor modular stability. Searches remain provisional, not exhaustive priority certification. No external human-expert review or Lean verification is claimed.

## 7. Independent review and version record

Two separate independent mathematical reviewers passed the exact original frozen manuscript (12453 bytes; SHA-256 `3df8285fe66a200d147044d9014541b9092e5066abb55c9744d7f3158ac3a0bd`). The first review was 7332 bytes, SHA-256 `b228292a83ce047e038cb29dfc31638e9a90daa219cf105aabc811d4f7d40643`; the second was 5677 bytes, SHA-256 `74fc1fe79b09f034f9a7b77571a802c975d7279f6bd5bc95b7aa1f09fef29d51`. Both reviewed the precise formal conjecture and the source's informal caveat about degenerate cases: the latter is not a stated formal exclusion of our examples. This version changes review status and provenance only; mathematical content and scope are unchanged. It is an internally reviewed disproof of the stated finite-width modular conjecture and related specific assertions, not a proof that general deterministic PIT or all possible modular hashing schemes fail.

**End of internally reviewed manuscript.**
