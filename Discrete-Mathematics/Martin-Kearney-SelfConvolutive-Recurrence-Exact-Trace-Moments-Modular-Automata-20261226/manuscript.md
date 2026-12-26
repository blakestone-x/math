# All-parameter moment and trace classification, and exact modular dynamics of the Martin–Kearney self-convolutive recurrence

**Post-audit status (December 26, 2026):** This mathematical proof passed two independent cold mathematical and source-scope checks, recorded in [prior-audit.md](prior-audit.md) and [geometry-audit.md](geometry-audit.md). The pre-publication source below is retained for reproducibility (SHA-256 before this status note: 2b6aa458bab6577aabd69a7316177079385e88c747611b36619bfc1814e9d23b). Historical candidate wording below is superseded only as to internal mathematical audit completion. Literature screening is documented; novelty remains provisional and no human peer review or first-priority claim is made.

R. J. Martin and M. J. Kearney, *An exactly solvable self-convolutive recurrence*, Aequationes Mathematicae 80 (2010), 291–318, arXiv:1103.4936v1, Eq. (1), §5 printed pp22–25 (arXiv PDF pp22–25), ask whether their trace-of-iterated-operator representation extends to all sequences, and ask number-theoretic questions such as the behavior of \(u_n\) modulo a fixed integer. We give: (i) an exact complete classification for ordinary normalized traces of finite matrices, a universal explicit rank-one weighted tridiagonal trace, and complete positive Hamburger/Stieltjes moment criteria; (ii) an exact complete eventual-periodicity criterion modulo every positive integer for all integer parameter triples, and effective finite automata for every prime power, including the nonperiodic cases. This does not claim a trace of powers of an unspecified physical Hamiltonian or resolve all exact-value zero sets.

Prior explicitly credited: the underlying Riccati-to-Stieltjes-fraction transformation is classical, especially A. N. Stokes, *Continued fraction solutions of the Riccati equation*, Bull. Austral. Math. Soc.25 (1982), DOI10.1017/S0004972700005219. Several individual recurrences of Martin–Kearney are explicitly linked to Stokes in the OEIS (A005411, A005412, A111529, A292186). We do not claim novelty for this fraction mechanism, Jacobi/Motzkin correspondence, Hankel criteria, or the algebraic-series automaticity/diagonal machinery (Furstenberg, Christol, Denef–Lipshitz, Rowland–Yassawi, DOI10.5802/jtnb.901). The contribution is the complete source-specific trace-realizability and modular classification with explicit all-parameter reductions and algorithm. Direct conventional source/title/author plus modular and trace queries yielded Stokes and those individual OEIS connections, but no matching complete classification. Live repo exact source 1103.4936 and self-convolutive recurrence queries zero before and after, latest bea85decdda95380954b49a3536fc7d81bbafb74 unrelated. Priority provisional, proof candidate pending independent audit.

## 1. Recurrence, universal Jacobi/S fractions

Use \(A=\alpha_1\), \(B=\alpha_2\), \(C=\alpha_3\), and put \(a=2A+B\). The source recurrence is

\(u_1=1,\quad u_n=(A n+B)u_{n-1}+C\sum_{j=1}^{n-1}u_j u_{n-j}\quad(n\ge2)\).

Set \(m_k=u_{k+1}\) (\(k\ge0\)), \(M(z)=\sum_{k\ge0}m_k z^k\). The recurrence uniquely specifies formal series with constant 1 by

\(M=1+a z M+A z^2 M'+C z M^2\).                            (1)

For all parameters, including all degeneracies, the Stieltjes-type continued fraction has successive coefficients

\(\ell_{2j+1}=a+C+jA,\quad \ell_{2j+2}=C+(j+1)A\qquad(j\ge0)\).              (2)

That is \(M=1/(1-\ell_1 z/(1-\ell_2 z/(1-\cdots)))\) as a formal power series. A zero numerator terminates the fraction there. To verify directly (Stokes' classical transformation), for generic \(\ell=a+C\) substitute \(M=1/(1-\ell z N)\) into (1). Taking its reciprocal first gives \(A z^2(1/M)'=(1/M)^2-(1-a z)(1/M)+Cz\); substitution and simplification give

\(N=1+(A-a)zN+A z^2 N'+(a+C)zN^2.\)

Thus a single step replaces \((a,C)\) by \((A-a,a+C)\), and the next fraction numerator is \(A+C\). Two steps restore a and replace C by C+A. Iteration gives (2). Work first over the rational function field in A,a,C; the identities specialize to all parameters because each coefficient of the formal S-fraction depends on finitely many \(\ell_i\) polynomially. This also handles cases where division by \(\ell_i\) for naive derivation would be illegitimate.

Contracting the S-fraction in the usual way or grouping Dyck excursions yields its J-fraction with diagonal coefficients

\(b_0=a+C,\quad b_j=a+2C+2Aj\ (j\ge1)\),

and products of off-diagonal coefficients

\(c_j=(Aj+C)(a+C+A(j-1))\ (j\ge1)\).                       (3)

Explicitly \(M=1/(1-b_0 z-c_1 z^2/(1-b_1 z-c_2 z^2/(1-\cdots)))\). The contraction formula \(b_0=\ell_1,b_j=\ell_{2j}+\ell_{2j+1},c_j=\ell_{2j-1}\ell_{2j}\) follows by algebraic elimination of every other tail or the ordinary Dyck-to-Motzkin path grouping.

Define the infinite tridiagonal matrix J indexed by nonnegative integers with diagonal b_j, upper superdiagonal 1, lower subdiagonal c_j. It maps finitely supported sequences to finitely supported sequences. Then for all parameters

\(m_k=(J^k)_{00}=\operatorname{Tr}(P_0 J^k)\),             (4)

where \(P_0\) is projection onto the first coordinate and the rank-one expression on the right is defined on finitely supported sequences and extends to a bounded rank-one operator on \(\ell^2\), because the first row of \(J^k\) has finite support. This is a genuine rank-one weighted trace, not an unweighted trace of the whole infinite operator's powers. The identity follows by sums over length-k Motzkin paths (up steps weight 1, level steps b_j, down steps c_j), whose generating function is exactly the J-fraction by first-return decomposition. It gives a canonical all-parameter iterated tridiagonal operator realization with no complex-zero search. For computation, only its leading (k+1)-dimensional part is needed. An exact independent BigInt check of recurrence vs matrix walks at all A,a,C∈{-3,...,3}, k=1,...,10 matched all 3430 cases; this is supplementary to the formal proof.

## 2. Moment classification

Throughout this section all parameters are real. Define Hankel determinants \(\Delta_N=\det[m_{i+j}]_{i,j=0}^N\), and shifted \(\Delta'_N=\det[m_{i+j+1}]_{i,j=0}^N\). Equation (4) gives exact formulas

\(\Delta_N=\prod_{j=1}^N c_j^{N+1-j},\quad
\Delta'_N=\Delta_N\prod_{j=0}^N (a+C+jA).\)               (5)

Proof: let the rows of R_N be \(e_0^T J^i\), \(0\le i\le N\), restricted to coordinates 0..N; they are lower triangular with diagonal 1 since the unique length-i walk attaining coordinate i always goes up. The columns of Q_N are \(J^j e_0\) restricted to the same coordinates, forming an upper triangular matrix with diagonal \(c_1\cdots c_j\) from a unique farthest walk. The Hankel matrix is \(R_N Q_N\). The shifted one is \(R_N J_{0:N} Q_N\), since the row and column supports are within these coordinates. Write \(d_j=a+C+jA\), \(e_j=C+jA\) for \(j\ge1\), \(e_0=0\). Then \(J_{0:N}=L U\) where L has unit diagonal and lower subdiagonal e_j, U has diagonal d_j and upper superdiagonal 1, because b_j=d_j+e_j, c_j=e_j d_{j-1}. Taking determinants gives (5), including zeros.

**Hamburger criterion.** The sequence is the moment sequence of a positive probability measure on R iff either all c_j are positive, or some c_j is zero and all c_i with \(1\le i<j\) are positive for the first such zero. Equivalently, inspect until the first nonpositive c_j: it must be zero (or there must be no such index). If a first negative precedes all zeros, \(\Delta_j<0\), impossible for a positive moment Gram matrix. If all c_j>0, all leading Hankel determinants are positive, hence each finite Hankel matrix is positive definite by Sylvester's criterion; the classical Hamburger theorem gives a measure. If the first nonpositive c_j is zero, the J-fraction terminates at dimension j, and the leading j×j J is similar to a real symmetric Jacobi matrix with off-diagonal sqrt(c_i)>0 (diagonal similarity). Its spectral measure in the first coordinate is a probability measure for (4). This also covers j=1.

**Stieltjes criterion.** The sequence is the moment sequence of a positive probability measure supported on [0,∞) iff either every \(\ell_i\) in (2) is positive, or the first nonpositive \(\ell_i\) is zero. Indeed if the first negative is at odd index \(2j+1\), all preceding c_i through j are positive, while \(\Delta'_j<0\) by (5), including j=0. If it is at even index \(2j\), then c_j<0 and prior c_i>0, so \(\Delta_j<0\). Both contradict positive semidefinite unshifted and shifted moment matrices. If all \(\ell_i>0\), both Hankel leading minors positive by (5), hence classical Stieltjes theorem applies. If a zero occurs first at index \(2j\), the finite J representation of dimension j has positive d_0,...,d_{j-1}, e_i>0 for internal lower entries; its symmetric Jacobi matrix is the product \(L_s L_s^T\) with lower bidiagonal \(L_s\) having diagonals sqrt(d_i) and subdiagonals sqrt(e_i), as follows by multiplying. If the zero occurs at index \(2j+1\), the dimension is j+1 and the final d_j=0, earlier d_i and internal e_i positive; the same factorization is positive semidefinite, including the singleton zero case. Thus these finite spectral measures are supported on [0,∞).

These sign criteria reduce to the two explicit affine sequences (2) or the explicit quadratic sequence (3), so they classify every real parameter triple constructively; no analytic special-function singularity test is required. All positive measures in the two criteria are determinate. In the finite case the zero norm of the annihilating polynomial forces any representing measure onto its finitely many roots, and the masses are determined by a Vandermonde system. In the infinite Hamburger case the symmetric weights b_i and sqrt(c_i) grow at most linearly in i. Its length-2k walks from the origin stay below height 2k; at most \(3^{2k}\) walks, each product magnitude at most \([C(1+k)]^{2k}\), so \(m_{2k}^{1/(2k)}\le C'(1+k)\). Carleman's criterion (or the usual Jacobi essential-self-adjointness theorem using \(\sum 1/\sqrt{c_i}=\infty\)) gives Hamburger determinacy, also implying Stieltjes determinacy. These are standard moment-problem tools.

## 3. Exact finite normalized trace classification

We now interpret the source trace question literally as asking whether a fixed finite complex matrix T exists satisfying

\(m_k=\frac1{\dim T}\operatorname{Tr}(T^k)\quad\text{for every }k\ge0.\)       (6)

Complex matrices are allowed; if desired real matrices may be used whenever the construction below has conjugate eigenvalues with equal multiplicities, because conjugate blocks can be realized as real 2×2 blocks. No diagonalizability hypothesis is needed for necessity; traces of powers count algebraic eigenvalue multiplicities even for Jordan blocks. The complete criterion for real A,a,C is:

- If \(a+C=0\), yes, \(T=(0)\).
- If \(A=C=0\), yes, \(T=(a)\).
- If \(A\ne0\) and \(C\ne0\) and \(C/A\) is a negative integer, yes (includes the classical Laguerre family).
- If \(A\ne0\), \(C\ne0\), \(C/A\) is not a negative integer, and \((a+C)/A=-j\) for an integer \(j\ge1\), yes if and only if \(a/A\) is a nonnegative rational number.
- In every remaining case, no.

Proof. The proper formal Stieltjes transform \(F(w)=w^{-1}M(1/w)=\sum_{k\ge0} m_k w^{-k-1}\) is rational iff the J-fraction terminates, equivalently at least one coefficient in (2) vanishes. Indeed termination gives a finite matrix formula. If no c_j vanishes, every \(\Delta_N\ne0\) by (5), whereas a rational proper transform implies a constant-coefficient linear recurrence for sufficiently large k and finite Hankel rank (its finite-shift columns span a finite-dimensional space). Thus it cannot be rational. If the first zero c_j occurs at j, the rational denominator after cancellation has exact degree j: it is at most j by the leading finite matrix of size j, and any smaller degree would give Hankel rank smaller than j, contradicting \(\Delta_{j-1}\ne0\). For a proper rational transform the linear recurrence starts at the denominator degree, by multiplying its expansion at infinity, so the Hankel rank bound is immediate.

Necessarily (6) makes F rational of the form \((1/d)\sum_{\lambda\ {\rm distinct}} \operatorname{mult}(\lambda)/(w-\lambda)\), with only simple poles, positive rational residues summing to one. Conversely, any proper rational transform with only simple poles and positive rational residues summing to one has a realization (6) by using its poles as diagonal entries with multiplicities in a common denominator. A missing pole simply has zero weight.

If A,C are nonzero, substitute \(M(1/w)=wF(w)\) in (1) to obtain the exact rational Riccati identity (where applicable)

\(A F'=1/w+(a-A)F/w-F+C F^2.\)                           (7)

Whenever F is rational, all its poles are simple: a pole of order h>1 would cause the quadratic term of order 2h, which cannot be canceled by the derivative or the \(F/w\) term of order at most h+1, including at w=0. Matching the double-pole coefficients at any nonzero pole \(\lambda\) of residue q gives \(-A q=Cq^2\), hence q=−A/C. At zero, matching gives \(-A q=(a-A)q+Cq^2\), hence q=−a/C if that pole occurs. The sum of residues is one from \(F(w)\sim1/w\).

If \(C=-mA\) for integer m≥1, the even coefficient \(\ell_{2m}\) is zero, so rational denominator degree≤m. Every nonzero pole has positive rational residue 1/m. If zero is a pole, its residue equals 1−l/m, where l is the number of nonzero poles, and l≤m−1 if zero occurs. Thus all weights are nonnegative rational (strictly positive for actual poles), yielding (6). This includes overlaps with earlier zero odd coefficients. In fact dimension m suffices by multiplicities one for each nonzero pole and \(m-l\) at zero; this is consistent with the source's Laguerre trace.

If C/A is not a negative integer, A,C≠0 and \(a+C=-jA\) with integer j≥1, its only possible first zero is \(\ell_{2j+1}\); hence dimension j+1, with d_j=0. The finite J determinant is zero by the LU formula, and proper rational F has denominator of full degree j+1 with no cancellations, so it has a zero pole. All poles simple by (7); j distinct nonzero poles have residue \(1/(a/A+j)\), and zero has residue \((a/A)/(a/A+j)\). Exactly when \(a/A\) is nonnegative rational are these compatible with ordinary trace weights (in this subcase a=0 cannot occur, since it would also make C/A a negative integer; strict positive weights therefore hold when allowed). The conditions are necessary since the nonzero residues must be positive rational and the zero residue positive rational; sufficient by choosing their least common denominator. Nonreal poles occur in conjugate pairs because F has real coefficients, and get the same real residues. If A,C both nonzero but no numerator in (2) vanishes, F is nonrational and (6) impossible.

If \(a+C=0\), (1) admits M=1 and uniqueness gives m_k=0 for k≥1; the trivial zero matrix works. If A=C=0, (1) gives \(M=1/(1-a z)\) and scalar works. If A=0,C≠0 and \(a+C\ne0\), every \(\ell_i\ne0\), so not rational. Finally if A≠0,C=0,a≠0, (1) reduces to product recurrence \(m_k=\prod_{i=0}^{k-1}(a+iA)\). If it never terminates, nonrational. If it terminates, it is a nonconstant polynomial series M with at least m_1=a≠0, and F has a pole of order≥2 at zero. Such a transform cannot be a normalized trace. This completes the classification, including all edge cases.

Thus the literal ordinary finite trace proposal cannot extend to every sequence, even among positive sequences (e.g. A=1,a=1,C=0 gives factorials, exceeding any finite-matrix power trace's exponential bound). The universal weighted trace (4) is exact, but is transparently a rank-one/vector-state construction, not the source's unweighted normalized finite trace or a physical system identification.

## 4. Exact congruence periodicity criterion for all integer parameters

Assume A,a,C∈Z and let modulus M_0≥2. Then \(m_k\bmod M_0\) (equivalently the shifted \(u_n\) sequence) is eventually periodic if and only if for every prime divisor p of M_0,

\(p\nmid A\quad\hbox{or}\quad p\mid C(a+C).\)               (8)

In particular the same criterion decides eventual periodicity modulo every power p^h of a fixed prime p, independently of h. Proof:

(i) If p∤A, there exists j≥0 with \(a+C+jA\equiv0\bmod p^h\), e.g. the residue class j among 0,...,p^h−1 solving a linear congruence. Thus a numerator \(\ell_{2j+1}\) is zero modulo p^h and the S-fraction terminates over this ring, with a rational generating series Q^{-1}P for polynomial denominator constant 1. Rational power series over a finite ring with unit constant denominator have eventually periodic coefficients: beyond numerator degree they follow a fixed finite-memory recurrence, the state vector of the last finitely many coefficients lies in a finite set, so deterministic transition eventually cycles.

(ii) If p divides A and divides C(a+C), one of the two alternating coefficient sequences in (2) is divisible by p identically. The coefficient m_k of the S-fraction is the weighted sum of Dyck paths of length 2k, each down step from height i weighted by \(\ell_i\), unmatched up step weights 1. This standard first-return correspondence is purely polynomial over any ring. Every path reaching height 2h must later make at least one down step from each height 1,...,2h, and among these at least h weights are p-divisible. Its total weight is zero modulo p^h. Therefore truncating to paths of height≤2h−1 (i.e. the finite fraction with numerators up through \(\ell_{2h-1}\)) gives the full series modulo p^h, regardless of whether an individual numerator is zero modulo p^h. Again this is rational with denominator constant 1 and yields eventual periodicity.

(iii) If p divides A but p does not divide C(a+C), reduce (1) modulo p:

\(M=1+a z M+C z M^2\quad\text{over }\mathbb F_p[[z]].\)

For odd p this formal series is not rational over \(\mathbb F_p(z)\): its quadratic discriminant is \((1-a z)^2-4Cz\), which is not a rational-function square. If a≠0 in the field, its discriminant as a polynomial in z is \(16C(a+C)\ne0\), so it has distinct roots over the algebraic closure, an obstruction to a square. If a=0 the polynomial is of degree one since C≠0, also not a square. If p=2, the bad case forces C=1,a=0, and \(M=1+z M^2\) has the unique solution \(\sum_{j\ge0} z^{2^j-1}\) (direct squaring), whose gaps between ones are unbounded but it has infinitely many ones: it cannot be eventually periodic. Over a finite field a series has eventual periodic coefficients iff rational; the forward direction sums a geometric periodic tail, and the reverse was proved in (i). Thus the bad case fails periodicity already mod p, and hence fails for all p^h.

By Chinese remainder, a sequence modulo M_0 is eventually periodic iff it is eventually periodic modulo each constituent prime power (a common multiple of periods after the latest preperiod suffices). This proves (8). Moreover the proof gives finite recurrence descriptions in all periodic cases, so preperiod, period, and every residue's exact eventual occurrence counts per period can be computed by deterministic state cycling, no p-adic analytic special functions required.

## 5. Effective prime-power automata also in all nonperiodic cases

Even when (8) fails, for every prime p and h≥1 the sequence modulo p^h is p-automatic. More precisely we give an effective finite automaton for any integer triple and p^h, using standard Furstenberg diagonal and Cartier-section machinery. The general automaticity result for algebraic integer series mod prime powers is classical (Christol/Denef–Lipshitz; Rowland–Yassawi 2015), but the application here follows from an explicit periodically lifted S-fraction.

The alternating affine coefficients (2) are periodic modulo p^h with period L=2p^h starting at \(\ell_1\). Lift one period arbitrarily to integer representatives and repeat periodically to obtain integer weights λ_1,...,λ_L, λ_{L+j}=λ_j. Its formal S-fraction \(\widetilde M(z)\in\mathbb Z[[z]]\) agrees coefficientwise with M modulo p^h because each coefficient is a polynomial in finitely many weights (weighted Dyck paths). Let the single-step Möbius maps be \(T_j(Y)=1/(1-\lambda_j zY)\). Periodicity yields \(\widetilde M=T_1\circ\cdots\circ T_L(\widetilde M)\). Compute their product matrix
\(\begin{pmatrix}a_*(z)&b_*(z)\\c_*(z)&d_*(z)\end{pmatrix}=
\prod_{j=1}^L \begin{pmatrix}0&1\\-\lambda_j z&1\end{pmatrix}\).
This gives the polynomial relation

\(c_* \widetilde M^2+(d_*-a_*)\widetilde M-b_*=0.\)

At z=0 all factors are the idempotent matrix \(\begin{pmatrix}0&1\\0&1\end{pmatrix}\); hence that polynomial equals Y−1 at z=0. In particular it is not identically zero and has Y-derivative one at (0,1), so the formal integer series with constant 1 is uniquely specified.

For a direct algorithm let f(z)=\(\widetilde M(z)-1\), and P(z,Y) be the preceding polynomial after Y→Y+1, so P(0,0)=0 and P_Y(0,0)=1. The Furstenberg rational series

\(R(X,Y)=\frac{Y^2 P_Y(XY,Y)}{P(XY,Y)}\)

has integer numerator and a denominator of constant 1 after canceling one factor Y; its diagonal coefficient \([X^nY^n]R\) equals \([z^n] f(z)\). For clarity, factor P(z,Y)=(Y−f(z))U(z,Y) in formal power series with U a unit. Then the diagonal of R is the constant term in Y of \(R(z/Y,Y)=Y^2/(Y-f(z))+Y^2 U_Y/U\). In the z-adically expanded first term \(\sum_{k\ge0}f(z)^k Y^{1-k}\), its constant term is f(z); the other term has only positive Y degrees. This proves the diagonal identity formally. Adding the constant 1 to R represents \(\widetilde M\). Write the resulting rational function N(X,Y)/Q(X,Y), Q(0,0)=1.

Here is an explicit finite-state construction modulo p^h (standard Cartier argument supplied to make implementation precise). Set r=p^{h-1}. The polynomial congruence

\(Q(X,Y)^{p^h}\equiv Q(X^p,Y^p)^r\pmod{p^h}\)

follows by the freshman's dream mod p and iterating: if U≡V mod p^s then U^p≡V^p mod p^{s+1}. Define the section \(\Lambda_{d,d}\) for 0≤d<p by keeping monomials \(X^iY^j\) with both i,j≡d mod p and mapping their exponents to ((i−d)/p,(j−d)/p). Apply it to rational series written with common denominator Q^r. The result is exactly

\(\Lambda_{d,d}(S/Q^r)=\Lambda_{d,d}(S Q^{p^h-r})/Q^r\pmod{p^h}.\)

Indeed multiply numerator and denominator by \(Q^{p^h-r}\), use the polynomial congruence on the denominator, and pull out \(Q(X^p,Y^p)^{-r}\) through the section operator. Use numerator polynomials modulo p^h as states, start at \(S_0=N Q^{r-1}\), and on digit d update \(S\mapsto\Lambda_{d,d}(S Q^{p^h-r})\). In either variable separately, all degrees stay bounded by \(\max(\deg S_0,r\deg Q)\) under this operation because \((p^h-r)/p=(p-1)r/p\). Thus there are finitely many states over the finite ring. Output the constant coefficient of the current numerator (Q(0,0)=1). Reading the base-p digits of n from least significant to most obtains the diagonal coefficient at n by successive sections. Reading leading zero digits has no effect on output (as expected). This deterministic finite automaton yields \(m_n\bmod p^h\) exactly, including the nonperiodic cases.

For any target residue, its accepted canonical base-p numerals form an effectively regular language (reverse the digit order if desired and exclude noncanonical leading zeroes). In particular it is decidable whether the set of indices attaining that residue is finite or infinite, by the ordinary reachable-cycle test in the accepting automaton; if finite the indices can be listed, if infinite the automaton exactly specifies them, and finite prefix counts follow by digit DP. The same applies to \(u_n=m_{n-1}\) by shifting the input integer (or shifting the language, a standard finite-state operation). This gives an explicit constructive answer to the source's questions about modular residue occurrences, including e.g. residue 3 mod 7. We do not assert an analogous single-base automaton for arbitrary products of distinct bad primes (their CRT data uses different digit bases), nor solve exact integer value occurrence without a modulus.

## 6. Scope and interpretation

The source's physical trace interpretation remains a different question: a universal explicit first-vector matrix element and rank-one trace do not identify a physical dynamics. The ordinary finite normalized trace criterion above demonstrates exactly when that stronger natural interpretation is possible and when it is not. Classical Stokes fraction coefficients and moment theory are fully credited; the new-target claim is their complete source-specific trace/positivity and modular periodicity/automata applications, provisional pending priority review. No p-adic special-function analytic continuation or general zero-set theorem is asserted.

No external communication, submission or GitHub modification has been made for this candidate.