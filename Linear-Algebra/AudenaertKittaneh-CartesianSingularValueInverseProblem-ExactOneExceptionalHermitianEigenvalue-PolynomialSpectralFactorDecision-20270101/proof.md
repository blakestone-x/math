# Exact inverse Cartesian singular values with one exceptional Hermitian eigenvalue

## Abstract

Audenaert and Kittaneh posed the inverse problem of deciding which singular-value list of \(A+iB\) is possible when the spectra of both Hermitian summands \(A,B\) are prescribed. We give a full necessary and sufficient criterion, constructive reconstruction and polynomial-bit decision algorithm for the case where either summand has at most one exceptional eigenvalue: \(B=\beta I+bvv^*\), with arbitrary real \(\beta,b\) and arbitrary Hermitian \(A\). Signed spectra, repeated eigenvalues, zero singular values and cancellation of \(\beta+b\) are included. The criterion is a scalar polynomial spectral factorization with nonnegative simple residues. The crucial point is that testing the allowed signs of real roots can be done with a parity-state dynamic program, not an exponential search over factors. In the unshifted rank-one case the test reduces to an especially simple perfect matching between the absolute factor roots and the interlacing intervals of \(A\). All feasible lists have a real-symmetric realization for both \(A\) and \(B\). The unrestricted historical problem is not asserted solved.

## 1. Problem and statement

Audenaert and Kittaneh, *Problems and conjectures in matrix and operator inequalities*, arXiv:1201.5232v3, printed p. 16, §10, Problem 8, prescribe the eigenvalues of two Hermitian matrices \(A,B\) and the singular values of \(A+iB\), and ask for a necessary and sufficient criterion for realizability. We solve the subproblem in which the eigenvalues of one summand consist of \(n-1\) copies of \(\beta\) and one copy of \(\beta+b\). This includes \(b=0\) and is equivalent, for \(b\ne0\), to \(B=\beta I+bvv^*\) for some unit vector \(v\). Since \((A+iB)^*=A-iB\) and multiplying a matrix by \(i\) preserves singular values, interchanging \(A,B\) also preserves the realizability question.

Fix real numbers \(a_1\le\cdots\le a_n\), \(\beta,b\), and nonnegative numbers \(s_1,\ldots,s_n\) (the target singular values; order is irrelevant). Define the monic polynomials
\[
P(x)=\prod_{i=1}^n(x-a_i),\qquad
S(y)=\prod_{i=1}^n(y-s_i^2).
\]
For \(b=0\) the answer is simply equality of the multisets \(\{s_i^2\}\) and \(\{a_i^2+\beta^2\}\), so henceforth assume \(b\ne0\). Define the even real polynomial
\[
D(x)=(x^2+\beta^2)P(x)P(-x)-(-1)^n x^2 S(x^2+\beta^2).
\tag{1}
\]
The degree-\(2n+2\) terms cancel; because \(D\) is even its degree is at most \(2n\).

**Theorem A (spectral factor criterion).** The prescribed data are realizable if and only if there is a real polynomial \(T\) of degree at most \(n\) such that
\[
 T(x)T(-x)=D(x),
\tag{2}
\]
and the rational function
\[
 F(x)=\frac{T(x)-\beta P(x)}{b\,xP(x)}
\tag{3}
\]
has a partial-fraction expansion
\[
 F(x)=\sum_{a\in\mathcal A}\frac{w_a}{x-a},
 \qquad w_a\ge0,\quad \sum_{a\in\mathcal A}w_a=1.
\tag{4}
\]
Here \(\mathcal A\) is the set of distinct values among the \(a_i\); a zero weight is allowed. In particular the denominator factor \(x\) in (3) introduces no extra pole unless \(0\in\mathcal A\). The criterion produces a realization with \(A=\operatorname{diag}(a_i)\) and \(v\) real: for each distinct \(a\) put \(\sqrt{w_a}\) in one associated coordinate, and zero in its other coordinates.

**Theorem B (efficient exact decision).** For arbitrary real data, the conditions of Theorem A are equivalent to the explicit finite sign-and-multiplicity test in §§3–4. Given the data as binary-rational numbers, this test runs in deterministic time polynomial in the total input bit length, without assuming distinct eigenvalues, singular values, or nonzero factor roots. A witness can be specified by a real polynomial factor given by a list of selected algebraic roots, formula (3), and the nonnegative residue formula in §3. This is a polynomial-size algebraic expression for a witness (we do not promise that expanded minimal polynomials of all witness entries have polynomial size).

**Theorem C (unshifted rank one).** When \(\beta=0\), the test simplifies to a bipartite perfect matching of at most \(n-1\) absolute root copies against the \(n-1\) closed intervals \([a_i,a_{i+1}]\), as specified in §5. That characterization does not need the more general parity-state algorithm.

## 2. Exact determinant identity

There is no loss in taking \(A\) diagonal and \(B=\beta I+bvv^*\) with \(\|v\|=1\). Let \(w_i=|v_i|^2\). These satisfy \(w_i\ge0,\ \sum_iw_i=1\); conversely any such weights are realized by a real vector. For a spectral variable \(x\) away from the finitely many poles put
\[
F(x)=\sum_i\frac{w_i}{x-a_i},\quad
Q(x)=P(x)F(x),\quad T(x)=\beta P(x)+b xQ(x).
\tag{5}
\]
Here \(Q\) is real monic of degree \(n-1\). All formulas are valid with repeated \(a_i\), since repeated denominators can be collected.

Write \(M=A+iB\). Its squared singular values are the eigenvalues of the Hermitian positive semidefinite matrix
\[
M^*M=A^2+\beta^2 I+(2\beta b+b^2)vv^*
                +ib(Avv^*-vv^*A).
\]
Put
\[
g=\sum_i\frac{w_i}{x^2-a_i^2},\qquad
h=\sum_i\frac{a_iw_i}{x^2-a_i^2},\qquad
j=\sum_i\frac{a_i^2w_i}{x^2-a_i^2}=x^2g-1.
\]
The last equality uses normalization. With \(X=[v,\ Av]\) and
\[
K=\begin{pmatrix}2\beta b+b^2&-ib\\ib&0\end{pmatrix},
\qquad
X^*(x^2 I-A^2)^{-1}X=\begin{pmatrix}g&h\\h&j\end{pmatrix},
\]
the standard determinant lemma gives
\[
\begin{aligned}
\frac{\det((x^2+\beta^2)I-M^*M)}{\det(x^2I-A^2)}
&=\det\left(I_2-K\begin{pmatrix}g&h\\h&j\end{pmatrix}\right)\\
&=1-(2\beta b+b^2)g-b^2(gj-h^2)\\
&=1-2\beta b g-b^2(x^2g^2-h^2)\\
&=1-\beta b\frac{F(x)-F(-x)}{x}+b^2F(x)F(-x).
\end{aligned}\tag{6}
\]
The signs use \(\det K=-b^2\), \(F(x)=xg+h\), \(F(-x)=-xg+h\). The calculation is an identity of rational functions, so potential poles are handled upon multiplying denominators, not by excluding any eigenvalue.

Since \(\det(x^2I-A^2)=(-1)^n P(x)P(-x)\), equation (6) yields for the actual squared-singular characteristic polynomial \(S_{\rm act}\)
\[
\begin{aligned}
 (x^2+\beta^2)P(x)P(-x)&-(-1)^n x^2 S_{\rm act}(x^2+\beta^2)\\
 &=P(x)P(-x)
    \big[\beta^2+\beta b x(F(x)-F(-x))-b^2x^2F(x)F(-x)\big]\\
 &=T(x)T(-x).
\end{aligned}\tag{7}
\]
Hence any actual realization gives (2)–(4). Conversely suppose they hold. Choose the diagonal \(A\) and real \(v\) described in Theorem A; then its rational function is exactly (3). Apply (7) to this realization and subtract (1)–(2). The resulting polynomial identity gives
\[
x^2(S_{\rm act}(x^2+\beta^2)-S(x^2+\beta^2))\equiv0.
\]
Since substitution of the nonconstant polynomial \(x^2+\beta^2\) is injective, \(S_{\rm act}=S\). Nonnegative target \(s_i\) then determines the actual singular-value multiset, including zeros. This proves Theorem A.

## 3. Exact local tests for a factor \(T\)

There is one degenerate case: if \(D\equiv0\), (2) forces \(T=0\). Then (3) is \(-\beta/(bx)\), so (4) holds precisely when \(\beta+b=0\) and \(P(0)=0\). In that case a unit vector in the zero eigenspace realizes the data by the preceding theorem. Otherwise answer no. In the rest of the argument \(D\not\equiv0\).

Write \(\deg D=2d\) and let \(D_{\rm lead}\) be its leading coefficient. Any factor satisfying (2) has degree \(d\) with real leading coefficient \(t_*\ne0\) obeying \((-1)^d t_*^2=D_{\rm lead}\). Thus first require \((-1)^dD_{\rm lead}>0\). The possible leading coefficients are the two signed square roots of this positive value. To get (4), require in addition
\[
\begin{cases}
d=n,\ t_*=\beta+b,& \beta+b\ne0,\\
d\le n-1,& \beta+b=0.
\end{cases}\tag{8}
\]
Indeed these conditions are exactly \(F(x)=1/x+O(x^{-2})\) at infinity. For \(\beta+b=0\), any of the two signs obeying the degree test can be tried. All following tests are for one fixed choice of \(t_*\).

Suppose \(a\ne0\) is a root of \(P\) of multiplicity \(p_a\ge1\). Write
\[
P(x)=(x-a)^{p_a}P_a(x),\ P_a(a)\ne0,\qquad
T(x)=(x-a)^{k_a}T_a(x),\ T_a(a)\ne0.
\]
Because the term \(\beta P\) in the numerator of (3) already vanishes to order \(p_a\), the condition that \(F\) have at most a simple pole at \(a\) is exactly \(k_a\ge p_a-1\). When \(k_a=p_a-1\), the residue is
\[
w_a=\frac{T_a(a)}{b\,a P_a(a)}.
\tag{9}
\]
It is nonzero and is required to be positive. When \(k_a\ge p_a\), the pole is removable and \(w_a=0\). Thus the nonzero pole tests depend only on the root multiplicity \(k_a\) and the sign of the first nonzero local coefficient \(T_a(a)\). They never require an estimate of its magnitude. If \(a\ne0\) is not a root of \(P\), there is no test there.

For zero put \(p_0=\operatorname{ord}_0 P\), which can be zero, \(P_0=P/x^{p_0}\), and \(\ell=\operatorname{ord}_0 T\).
* If \(p_0=0\), \(F\) must have no pole at zero. This means exactly \(T(0)=\beta P(0)\).
* If \(p_0>0\), require \(\ell\ge p_0\); otherwise \(F\) has a pole of order at least two. If this requirement holds, its residue at zero is
\[
 w_0=\frac{T_0-\beta P_0(0)}{bP_0(0)}\ge0,\qquad
 T_0=\begin{cases}
   \text{coefficient of }x^\ell\text{ in }T,&\ell=p_0,\\
   0,&\ell>p_0.
 \end{cases}
\tag{10}
\]
These are the only possible poles of (3). Thus (8)–(10) and the no-extra-pole condition at zero are necessary and sufficient: a rational function satisfying them has only simple poles with nonnegative residues, no polynomial part, and the coefficient of \(1/x\) at infinity is their sum, which is one by (8). This also proves the stated reconstruction formula.

## 4. Factor selection by parity-state dynamic programming

We now decide whether some \(T\) satisfying (2) passes the preceding local tests without enumerating exponentially many factors.

### 4.1 Root orbits and multiplicities

The real even polynomial \(D\) has roots with the following symmetry.
* The root zero, when present, has even multiplicity \(2\ell\). A possible \(T\) has precisely multiplicity \(\ell\) there.
* For every real \(u>0\), each of \(+u,-u\) has a common multiplicity \(m(u)\) in \(D\). The corresponding multiplicities in \(T\) may be any \(k(u),m(u)-k(u)\), \(0\le k(u)\le m(u)\).
* A purely imaginary nonzero pair \(iu,-iu\), \(u>0\), has a common multiplicity \(m\) in \(D\). Since \(T\) is real, both roots of that pair must have the same multiplicity in \(T\), necessarily \(m/2\). Thus \(m\) must be even.
* All other nonreal roots form four-element orbits \(z,\overline z,-z,-\overline z\). The common multiplicity \(m\) in \(D\) may be split in any way between the two conjugate pairs in \(T\), with the same multiplicities within each pair and the two choices summing to \(m\).

These statements follow by taking multiplicities in \(D=T(x)T(-x)\). Conversely any such choices, together with the selected real leading coefficient \(t_*\) satisfying its square relation, determine a real polynomial \(T\) with exactly the required product; the degree is \(d\) automatically. For a real input \(x\), every conjugate-pair factor \((x-z)(x-\overline z)\) with \(z\) nonreal is positive, as is every positive power thereof. Consequently the nonreal choices do not affect the signs in (9). Nor do they affect the magnitude of the first nonzero coefficient at zero: both paired alternatives have the same absolute product of roots. One may therefore make an arbitrary legal choice of all off-axis conjugate pairs at the end. The tests below do not depend on that choice.

Write
\[
 R=\ell+\sum_{u>0}m(u),
\tag{11}
\]
the total real-root multiplicity of any possible \(T\). This is fixed from \(D\), including multiplicities of zero.

### 4.2 Descending absolute values

Take the decreasing list of distinct positive magnitudes \(u\) that occur either as a positive real root of \(D\) (equivalently \(-u\) is a root) or as the magnitude of a nonzero root of \(P\). At magnitudes not appearing in \(D\) set \(m(u)=0\), so the only available choice is \(k(u)=0\). At the step for \(u\), maintain the parity of
\[
 K_{>u}=\sum_{v>u} k(v).
\]
The deterministic number \(M_{>u}=\sum_{v>u}m(v)\) is precomputable. Initially the parity state is zero. Choose \(k=k(u)\in\{0,\ldots,m(u)\}\). The local coefficients at the two real points, after dividing out exactly their respective root multiplicities in \(T\), have signs
\[
\begin{aligned}
 \operatorname{sgn}T_{+u}(u)&=\operatorname{sgn}(t_*)\,(-1)^{K_{>u}},\\
 \operatorname{sgn}T_{-u}(-u)&=\operatorname{sgn}(t_*)\,
 (-1)^{R-(M_{>u}-K_{>u})-(m(u)-k)}.
\end{aligned}\tag{12}
\]
Indeed a real root contributes a negative factor when it lies strictly to the right of the evaluation point, and the factors for roots equal to the point have been removed. For \(+u\) precisely \(K_{>u}\) roots lie to its right. For \(-u\) precisely \(M_{>u}-K_{>u}\) roots lie strictly to its left, and \(m(u)-k\) are equal to it; subtract those from \(R\). Nonreal conjugate pairs give positive factors as already noted. Thus these signs require only the current parity, the trial \(k\), and fixed data.

If \(+u\) or \(-u\) is a pole location of \(P\), test its local multiplicity and, when needed, the residue sign (9), using (12) and the fixed sign of \(b\,aP_a(a)\) at that point. This depends only on the current and prospective parity states, never on the unprocessed root choices of smaller magnitude. For a successful transition update the parity to \(K_{>u}+k\pmod2\). Otherwise discard the transition. Since there are only two parity states, ordinary dynamic programming keeps track of all possibilities and can retain one predecessor for reconstructing a witness path.

At the end the surviving states encode the parity of \(K=\sum_{u>0}k(u)\). It remains to test zero. The magnitude of the first nonzero Taylor coefficient of \(T\) at zero is directly determined from the corresponding coefficient of \(D\):
\[
 C_0=\sqrt{(-1)^\ell [x^{2\ell}]D(x)}>0.
\tag{13}
\]
If the radicand is not strictly positive, no candidate factor can exist. The sign of this coefficient of \(T\) is \(\operatorname{sgn}(t_*)(-1)^K\), because every positive real root supplies one negative constant, every negative real root supplies a positive constant, and every conjugate pair supplies a positive constant. Thus its value is determined by the endpoint parity. For each surviving state compute this signed coefficient, apply the test at zero in §3 with \(T(0)=0\) if \(\ell>0\), and otherwise with that coefficient. For \(p_0>0\) use (10), discarding states with \(\ell<p_0\). Accept exactly when a state passes.

Necessity follows by running the steps with the multiplicities of any feasible factor. Conversely any accepting path determines the real root multiplicities, the previously checked imaginary pairs and any arbitrary legal off-axis choices determine the remaining factors, and their product with leading coefficient \(t_*\) obeys (2). Equations (12)–(13) show that all local residue tests and (8) hold. The partial fractions (4) then give a realization. This proves the finite test.

### 4.3 Complexity

For rational input \(a_i,\beta,b,s_i\), the products \(P,S,D\) have rational coefficients of polynomial binary length: multiplying at most \(O(n)\) factors of rational input height and expanding via coefficient convolution increases the bit length by at most a polynomial in total input length. Squarefree decomposition and real-root isolation with multiplicities for rational univariate polynomials, and comparison of those roots with rational inputs, are standard deterministic polynomial-bit algorithms (e.g. subresultant Sturm methods and polynomial root-separation bounds). They determine real \(D\)-root magnitudes, their multiplicities and exact equality with the pole locations. Purity of imaginary roots can be tested using the real polynomial \(D(iy)\), which has real rational coefficients because \(D\) is even; its nonzero real roots correspond to the purely imaginary roots of \(D\) with equal multiplicities. These two computations suffice to check all preliminary orbit conditions: any remaining nonreal roots are off-axis quadruplets automatically from evenness and real coefficients. In particular no splitting field computation or enumeration of complex sign assignments is needed for deciding feasibility.

There are at most \(2n\) relevant positive magnitudes, two states per step, and at most \(m(u)+1\) trials for each state at that step; their total is \(O(n)\) once the sorted list and multiplicities are known, or \(O(n^2)\) by the looser uniform bound. All local signs of \(P_a(a)\) can be obtained by counting the roots \(a_i>a\), or exact rational evaluation after division; residues need only the signs (9). Leading coefficient and zero tests (8),(10),(13) require only exact comparison of a rational number with a signed square root of a rational number. Those operations require polynomial bit length and time by clearing denominators and comparing squares with the appropriate signs. Hence the overall decision is deterministic polynomial time in the usual binary model.

For an algebraic witness one may additionally isolate complex roots of \(D\) (standard polynomial-bit root isolation for rational univariate polynomials) or specify an off-axis orbit by its isolated representative in the first quadrant and its conjugate; choose the entire multiplicity of one representative conjugate pair. A product of at most \(n\) root factors, the selected leading coefficient, (3) and the residue expressions specify \(v\) and the matrices. Each root itself can be represented by the polynomial \(D\) and a rational isolating box of polynomial bit size. This gives an exact expression-level witness of polynomial length without a claim that evaluating a minimal polynomial for the full composed expression has polynomial degree. The argument also works if the data are arbitrary reals with exact root and order information, as a mathematical necessary-and-sufficient test rather than a claim about a particular computational representation.

### 4.4 Exact enumeration of simultaneous unitary equivalence classes

The decision algorithm also counts the number of simultaneous unitary equivalence classes of all realizing pairs \((A,B)\) in deterministic polynomial bit time. This sharpens the criterion into a finite classification, even if many individual pairs occur in continuous unitary orbits.

For \(b\ne0\), after diagonalizing \(A\) the vector \(v\) is determined up to a scalar phase by \(B=\beta I+bvv^*\). The commuting unitary group of the fixed diagonal \(A\) is the product of the unitary groups of its distinct eigenspaces. This group acts transitively on vectors with prescribed norm in each eigenspace: choose a separate unitary taking the component of one to the component of the other, including zero components. Thus two realizing pairs are simultaneously unitarily equivalent if and only if their weights \(w_a\) agree. Distinct weights cannot be equivalent, because \(w_a=\|E_A(\{a\})v\|^2\) is invariant, where \(E_A(\{a\})\) is the spectral projection. By (3)–(5) the weight list determines \(F\) and \(T\), and conversely the residues of \(F\) determine the weights, so feasible factors \(T\) are in bijection with the equivalence classes.

If \(D=0\), its separate test gives either zero or one class. For \(D\ne0\), count rather than merely track reachable parity states in §4.2. Initialize the empty-path count of the zero parity to one and the other to zero; each allowed multiplicity choice \(k(u)\) propagates the current count to its determined next parity, adding the counts for different choices or predecessor states. Distinct paths encode distinct real multiplicity lists, each listed exactly once; repeated roots are not individually labelled or permuted. The future transitions and the terminal zero test depend only on the parity state and fixed data, so this dynamic count does not merge inequivalent possibilities incorrectly. Sum the accepting counts for the allowed leading-coefficient choices. If \(\beta+b=0\), the two signs satisfying the degree condition, when both feasible, encode genuinely different factors and hence genuinely different classes. Otherwise only the fixed leading coefficient in (8) can occur.

Multiply the resulting count by \(\prod_{\mathcal O}(1+m_{\mathcal O})\), over off-axis nonreal four-element orbits of \(D\), with \(m_{\mathcal O}\) their common root multiplicity. Each factor \(1+m_{\mathcal O}\) counts the multiplicity assigned to one fixed conjugate pair, with the complementary multiplicity on the other. There is no extra permutation factor: the orbit and its two conjugate pairs can be distinguished canonically by taking the member with positive real and imaginary parts. Purely imaginary orbits have their uniquely fixed multiplicities or give rejection as before. These nonreal choices do not affect any tests in §4.2, as proved there. The off-axis multiplicity histogram can be found from the ordinary squarefree decomposition of \(D\), subtracting from each multiplicity stratum its real and purely imaginary root counts, then dividing the remaining number of distinct roots by four. No extra complex-root comparisons are required. The total number of factor assignments is at most \(2\prod_{\text{real pairs}}(1+m)\prod_{\mathcal O}(1+m_{\mathcal O})\le2^{d+1}\), since \(1+m\le2^m\) for nonnegative integers \(m\), and the sum of these \(m\)'s is at most the degree \(d\) of \(T\). Consequently the integer DP counts have \(O(n)\) bits; the extra products and sums preserve the polynomial-time bound. For \(b=0\) the direct scalar test already gives either zero or one simultaneous unitary class. This establishes the exact count, not just a bound on the number of solutions.

## 5. Simplified matching for the unshifted case

When \(\beta=0\) and \(b\ne0\), \(T=b xQ\). Cancelling \(x^2\) in (7) gives the simpler identity
\[
 S(x^2)=(-1)^n\left[P(x)P(-x)+b^2Q(x)Q(-x)\right].
\tag{14}
\]
In this case the weights in (4) are equivalent to \(Q\) being monic of degree \(n-1\) with roots \(q_1\le\cdots\le q_{n-1}\) satisfying
\[
 a_i\le q_i\le a_{i+1}\quad(1\le i<n).
\tag{15}
\]
To verify necessity, for positive weights on distinct poles the function \(F=\sum w_i/(x-a_i)\) is strictly decreasing between its poles, from \(+\infty\) to \(-\infty\), giving one zero in each consecutive interval; if some weights vanish or poles repeat, the result follows by approximating the pole list by distinct poles and the weight list by positive weights, then passing to the roots of the associated monic \(Q\) (continuous as an ordered list for real-rooted polynomials). For sufficiency with repeated poles, (15) implies \(Q\) contains at least \(p_a-1\) roots at \(a\) for every multiplicity \(p_a\) of \(P\). Factor the common forced divisor \(\prod_{a\in\mathcal A}(x-a)^{p_a-1}\) from both. The reduced denominator is monic with simple distinct roots, and the reduced numerator is monic of degree one less with one root in each closed gap between the distinct roots (take the interval slots between successive distinct root groups; the repeated-root slots supplied exactly the removed common forced zeros). At each denominator root, the residue of the reduced quotient is the ratio of numerator value to derivative of denominator. This is nonnegative by the alternating signs of interlacing monic polynomials, including zero if a numerator root coincides. The sum of residues is one from the degree and leading coefficients. Hence \(Q/P\) has precisely the probability-weight form. This proves equivalence also at repeated and zero poles.

Compute the even polynomial
\[
 U(x)=\frac{(-1)^n S(x^2)-P(x)P(-x)}{b^2}.
\tag{16}
\]
Require that its degree is \(2n-2\), its leading coefficient is \((-1)^{n-1}\), and all its roots are real. For \(n=1\) the required polynomial is just the constant 1, so the test is vacuous after this coefficient condition. Check zero multiplicity \(2r\) even; all other roots occur as symmetric pairs \(\pm u\) of equal multiplicity \(m(u)\) since \(U\) is even. A factor \(Q\) in (14) has \(r\) zero roots and, for every \(u>0\), a total of \(m(u)\) roots drawn from the pair \(\pm u\). Conversely any such monic \(Q\) satisfies \(Q(x)Q(-x)=U(x)\) by roots and leading coefficient.

Construct a bipartite graph with one part consisting of \(r\) copies of the absolute value zero and \(m(u)\) copies of each positive magnitude \(u\), and the other part consisting of the \(n-1\) interlacing interval slots \([a_i,a_{i+1}]\). Join a magnitude copy to a slot if the slot contains at least one of the two signed values \(\pm u\) (for zero just one choice). There are \(n-1\) magnitude copies by the degree condition. A perfect matching is necessary from (15). Conversely assign each matched slot any allowed sign of its matched magnitude; successive slots are ordered and share at most their common endpoint, so the resulting ordered \(q_i\) satisfy (15) automatically, including equality at repeated endpoints. The reconstructed monic \(Q\) has the required signed-root counts and product, so Theorem A yields the realization. This proves Theorem C. The matching algorithm is deterministic polynomial time with rational inputs and exact real-root comparisons.

## 6. Sources, scope, and verification

Primary source: K. M. R. Audenaert and F. Kittaneh, *Problems and conjectures in matrix and operator inequalities*, arXiv:1201.5232v3, actual https://arxiv.org/pdf/1201.5232, printed p. 16, §10, Problem 8. It asks the unrestricted Hermitian-pair singular-value inverse problem. Here only one spectrum of the prescribed pair is assumed to have a single exceptional eigenvalue. The result does not address arbitrary ranks, arbitrary prescribed multiplicities of two distinct eigenvalues, or other inverse questions in the paper.

The determinant lemma, Cauchy interlacing and the scalar probability-weight quotient of interlacing polynomials are classical. Related inverse work on non-selfadjoint Jacobi matrices with rank-one imaginary part: Y. Arlinskii and E. Tsekanovskii, arXiv:math/0602033, reconstructs from complex eigenvalues, not the singular-value data with prescribed Hermitian part here. We credit the classical rank-one resolvent mechanism; the new contributions are the exact scalar product identity for shifted rank one, its simultaneous pole-sign constraints, and the parity-state feasibility decision (plus the simpler matching formulation for unshifted rank one).

For the standard polynomial-bit root-isolation input used in §4.3, see M. Sagraloff, *On the Complexity of Real Root Isolation*, arXiv:1011.0344, https://arxiv.org/abs/1011.0344 (integer squarefree case after denominator clearing and squarefree decomposition), and M. Sagraloff and K. Mehlhorn, *From approximate factorization to root isolation with application to cylindrical algebraic decomposition*, J. Symbolic Comput. 65 (2014), https://www.sciencedirect.com/science/article/pii/S0747717114000200 (complex isolation and refined disks for integer polynomials). These standard algorithmic inputs are not claimed new.

An independent exact integer-arithmetic diagnostic checked (7) at 3,600 combinations of dimension 1–5, signed/repeated/zero integer entries of A, signed beta and b, positive rational weights and integer spectral arguments x. It formed the similar matrix obtained from M^*M by diagonal scaling of the nonzero coordinates of v, cleared the common weight denominator, and computed the resulting complex integer determinant by permutation expansion. The imaginary parts vanished and every scalar product identity was exact. This is a diagnostic only, not a substitute for the proof.

Independent verification and prior receipt: the prior and combinatorics reviewers independently cold-reconstructed the full 22,646-byte mathematical draft, including the rank-two determinant signs, degree cancellation, real and nonreal root orbits, both parity-state local signs, zero residues, repeated pole matching, and rational bit decision. Both found no gap. The current exact primary search located the original unrestricted Audenaert–Kittaneh problem and adjacent rank-one Jacobi complex-eigenvalue inverse work, but no matching singular-value criterion for the one-exceptional-eigenvalue subproblem. Live WRS (14,045 entries) and AIRR (5,295 entries) broad Audenaert–Kittaneh/Cartesian/rank-one aliases returned distinct trace, means and compression results, not this factorization. Own main 974d75620… full tree returned no exact Audenaert–Kittaneh, Cartesian-singular or one-exceptional aliases. Scoped checks do not amount to external peer review or a priority guarantee.
Final incremental cold receipt: both independent reviewers also reconstructed the complete §4.4 classification/counting addition in the 28,524-byte manuscript, including the weight-vector unitary orbit criterion, distinct leading signs in the cancellation case, real parity-path counting, off-axis four-orbit multiplicity histogram from squarefree strata, and the linear-bit integer count bound. Both found no gap.
