# All positive real determinant exponents: a precise SPD precision-hardness classification

Blake Stone — independent mathematical research with substantial AI assistance, December 25, 2026.

## Statement and computational interpretation

For a fixed real constant \(p>0\) and a rational symmetric positive definite (SPD) matrix \(A\), write
\[
Z_p(A)=\sum_{S\subseteq[N]}\det(A_{S,S})^p,\qquad \det A_{\emptyset,\emptyset}=1.
\]
The exponent is held fixed, not part of the computational input. All powers in actual inputs are positive real powers. We consider the following two multivalued numerical oracle problems:
* **Precision evaluation.** On binary-encoded \(A\) and precision \(K\ge1\) in unary, output an integer \(k\) satisfying \(|k/2^K-Z_p(A)|\le 2^{-K}\).
* **Unit absolute error.** On a binary-encoded integer matrix \(A\), output an integer \(k\) satisfying \(|k-Z_p(A)|\le1\).

Both output grids admit a value by rounding the true number. The output length is polynomial in input length (including \(K\)) for fixed \(p\), by the elementary determinant bound below. The reductions must work for every valid choice of these outputs, without assuming consistent rounding. We use ordinary deterministic binary Turing reductions.

**Theorem.** For **every fixed real \(p>0\) other than \(p=1\)**, each of these numerical tasks is \(\#P\)-hard even when restricted to integer SPD matrices with strictly positive entries and strict row diagonal dominance. For precision evaluation the hardness also holds on rational SPD matrices with strictly positive entries in any fixed positive operator-norm neighborhood of the identity, and on such matrices \(0\prec A\prec I\). No unit absolute-error hardness is asserted in the latter bounded domains. For \(p=1\), exact rational evaluation by \(Z_1(A)=\det(I+A)\) is polynomial-time, as are the two numerical tasks; \(p=0\) is trivial with positive principal minors.

This theorem is a fixed-exponent, oracle-relative formulation. For arbitrary real \(p\), including a noncomputable constant, we do not presume access to its digits or assert that the oracle itself is computable. Rather, for each fixed \(p\ne1\) the specified numerical \(Z_p\) oracle computes every \(\#P\) function by a polynomial-time Turing reduction. The reduction's finite program may contain rational upper and lower bounds for \(p\) and its separation from one; the required precision for the actual value of \(p\) is extracted from scalar evaluations of the same oracle. In particular the theorem applies to every efficiently computable irrational exponent, as well as every rational positive exponent. No ordinary \(\#P\)-membership assertion about unrestricted real outputs, no fixed-factor relative approximation hardness, and no claim about symbolic representations unable to provide numerical precision is made.

The theorem extends our rational-exponent proof candidate (companion, December 25, 2026) to all real positive exponents. Ohsaka and Matsuoka's 2024 Question Q1 explicitly asks intractability for exponents outside the positive even integers, including \(p=3\) and \(p=1.1\); the theorem gives a positive answer in this explicit precision/absolute-error model for all nontrivial positive real exponents, even on the ordinary symmetric positive definite class. The earlier \(p=2\) SPD exact hardness and very-large-exponent relative inapproximability are prior work; this result is not a new claim about those special cases. The present extension is not counted as a second independent resolution of the rational subproblem.

## 1. Two algebraic identities (reconstructed from our rational companion)

Fix \(p>0\), and put \(x=-p\). For any \(N\)-by-\(N\) matrix \(B\) define
\[
F_p(B)=\sum_{\sigma\in S_N}x^{c(\sigma)}
\prod_{i=1}^N B_{i,\sigma(i)} ,
\]
where \(c(\sigma)\) counts permutation cycles including fixed points. This convention differs from the conventional fermionant by \((-1)^N\). For small complex \(t\) define
\[
H_B(t,q)=\sum_{S\subseteq[N]}q^{|S|}\det(I_S+tB_S)^p
\tag{1}
\]
by the analytic power branch taking value 1 at zero. We have
\[
H_B(t,-1)=t^N F_p(B)+O(t^{N+1}).
\tag{2}
\]
Indeed expand
\(\det(I_S+tB_S)^p=\exp\big(p\sum_{j\ge1}(-1)^{j-1}t^j \operatorname{tr}(B_S^j)/j\big)\).
A term of degree \(d\) is a list of closed walks of total length \(d\) with support \(U\). Its coefficient is independent of \(S\supseteq U\); multiplying by \((-1)^{|S|}\) and summing over \(S\) annihilates it unless \(U=[N]\), and then multiplies it by \((-1)^N\). For \(d<N\) full support is impossible. For \(d=N\) it forces every vertex to occur exactly once among the walks, not counting the repeated final endpoint of each walk. These are precisely vertex-disjoint simple directed cycles of a permutation, loops allowed. Trace starting points cancel the factors \(1/j\), cycle orderings cancel the factorial in the exponential, and the sign \((-1)^{N-c(\sigma)}\) multiplied by \((-1)^N\) gives \((-1)^{c(\sigma)}\). This establishes (2) for any real fixed \(p\); the argument is about finite Taylor coefficients and does not need rationality of \(p\).

Second, let \(G=(V,E)\) be a simple bipartite graph on \(n=2m\) vertices, and let \(G_\ell\) replace each original edge by a private path of length \(2\ell+1\), with \(2\ell\) internal vertices, \(\ell\ge1\). Write \(B_\ell\) for its symmetric binary adjacency matrix. The cycle-cover decomposition yields
\[
x^{-\ell |E|} F_p(B_\ell)=J_G(x^{-\ell}),
\qquad \deg J_G\le n,\qquad
J_G(0)=x^m\#\operatorname{PM}(G).
\tag{3}
\]
To recall the proof, in every permutation cover of the expanded graph, a directed cycle of length at least three traversing a path must traverse it completely by internal degree two. Such cycles project to vertex-disjoint simple directed cycles in the original graph, with the two orientations counted separately. Every remaining path has all private vertices in adjacent transpositions, uniquely: either neither original endpoint participates (giving \(\ell\) transpositions), or both participate (giving \(\ell+1\)); exactly one endpoint is impossible by parity. Thus all original vertices outside the long-cycle collection are covered by a matching. Conversely those original cycles and matching determine exactly one cover of the expanded graph. If \(d\) original vertices lie on the long cycles, their number is \(c_L\) and the remaining matching contains \(r=(n-d)/2\) edges, the cover weight is \(x^{\ell(|E|-d-r)+(\ell+1)r+c_L}=x^{\ell|E|}(x^{-\ell})^d x^{r+c_L}\). The corresponding degree-\(d\) summand defines \(J_G\). Its constant term is precisely matching-only weight, proving (3). This identity is real-algebraic and works for irrational \(p\) as well. The challenge is to recover the integer matching count using finite numerical accuracy rather than the rational rounding of intermediate \(F_p\) values in the prior companion.

## 2. A stable Lagrange interpolation bound

We record an elementary explicit conditioning estimate. Let \(q_0,\dots,q_d\) be distinct real nodes satisfying \(|q_i|\le R\) and \(|q_i-q_j|\ge\gamma\) when \(i\ne j\), with \(R\ge2\), \(0<\gamma\le1\). Let the values \(v_i\) and the fixed evaluation point \(s\) have modulus at most \(R\). For approximations \(\widetilde q_i,\widetilde v_i\) satisfying absolute errors at most \(\eta\le\gamma/4\), use exact rational arithmetic (if the approximations are rational) to form the Lagrange evaluation at \(s\) with the approximate nodes and values. Its difference from the true evaluation is at most
\[
D(d,R,\gamma)\,\eta,\quad
D(d,R,\gamma)=(d+1)(Rd+1)\left(\frac{16R}{\gamma^2}\right)^d .
\tag{4}
\]
For proof, let \(f_{ji}=(s-q_i)/(q_j-q_i)\) for \(i\ne j\). Each exact or approximate factor has modulus at most \(\Lambda=16R/\gamma^2\), since the numerator is at most \(2R+1\) in modulus and the approximate denominator is at least \(\gamma/2\). Their difference is bounded by
\[
2\eta/\gamma+8R\eta/\gamma^2\le\Lambda\eta.
\]
Telescoping the product of the \(d\) factors gives
\(|\widetilde L_j-L_j|\le d\Lambda^d\eta\) and \(|\widetilde L_j|\le\Lambda^d\).
Summing the differences
\(\widetilde L_j\widetilde v_j-L_j v_j=\widetilde L_j(\widetilde v_j-v_j)+(\widetilde L_j-L_j)v_j\)
gives (4). This proof includes \(d=0\) and the approximate nodes remain distinct.

Whenever \(d\) is polynomial in an underlying input size and \(\log R,\log(1/\gamma)\) are polynomial, the logarithm of \(D\) is polynomial. All exact rational arithmetic on polynomial-bit approximations is polynomial-time: each Lagrange denominator and numerator is a product of at most \(d\) differences of polynomial-bit rationals, and at most \(d+1\) Lagrange expressions are summed. The estimate is about additive absolute precision, not a claim of good numerical conditioning in fixed machine precision.

## 3. Fixed constants and extracting a numerical exponent

Fix in the program positive rationals \(c,\delta\) and a positive integer \(C\), with
\[
0<c<\min(p/2,1/2),\qquad
0<\delta<\min(|p-1|,1/2),\qquad C>\max(p+1,2).
\tag{5}
\]
These constants exist for every fixed \(p>0\), \(p\ne1\). We do not need to compute them from \(p\) uniformly; they specify a finite reduction for this particular fixed exponent. They can be chosen dyadic or integer.

We can estimate \(p\) to \(2^{-J}\) in time polynomial in \(J\) using a precision oracle on positive scalar integer matrices. Query the one-dimensional matrix \([2]\); its value is \(1+2^p\), so after subtracting 1 the result approximates \(2^p\). The latter lies in a known compact subinterval of \((0,\infty)\) depending only on (5). Use \(p=\log(2^p)/\log 2\). The logarithm is Lipschitz on this compact interval, so requesting \(J+O_p(1)\) bits followed by a polynomial-time logarithm evaluation gives the required estimate. For explicitness the convergent series
\(\log u=2\sum_{k=0}^\infty ((u-1)/(u+1))^{2k+1}/(2k+1)\)
has geometric uniform remainder on any fixed compact subinterval of positive real numbers. Truncation at \(O_p(J)\) terms and sufficiently precise rational arithmetic computes the needed logarithms. Here \(\log 2\) is fixed nonzero, so division is uniformly stable. All quantities are positive for sufficiently accurate input; increase the fixed extra precision if necessary. Thus even if \(p\) itself has no computable digit expansion, the required approximation is available using the oracle, not as an external computational assumption.

## 4. Approximating \(F_p(B)\) to any polynomial precision

Let \(B\) be an arbitrary symmetric integer \(N\)-by-\(N\) matrix with positive entries, and let \(J\ge1\) specify additive target error \(2^{-J}\). We construct an approximation to \(F_p(B)\) using only the positively entered strictly diagonally dominant integer SPD precision oracle. Here and below precision requirements \(J\) will be polynomially bounded in the original perfect-matching input size.

Set \(R_0=\max(1,\max_i\sum_j |B_{ij}|)\), \(\kappa=\lceil\log_2(2R_0)\rceil\) and \(r=2^{-\kappa}\). On \(|t|\le r\), every principal matrix satisfies \(\|tB_S\|_\infty\le1/2\), the logarithm series in (1) converges, and
\[
|\operatorname{tr}(B_S^j)t^j|\le |S|\,2^{-j},
\quad |\det(I_S+tB_S)^p|\le 2^{CN},
\quad |H_B(t,-1)|\le 2^{(C+1)N}=:M .
\]
By Cauchy's coefficient estimate and (2), for positive \(t\le r/2\),
\[
|t^{-N}H_B(t,-1)-F_p(B)|\le2M2^{\kappa(N+1)}t .
\tag{6}
\]
Choose integer \(T\ge\max(\kappa+2,(C+1)N+\kappa(N+1)+J+4)\), and set \(t=2^{-T}\), \(Q=2^T\). By (6) the analytic truncation error is at most \(2^{-J-3}\).

Use \(N+1\) integer matrices
\[
A_j=j(QI_N+B),\qquad j=1,\ldots,N+1.
\]
They have symmetric positive integer entries and dominance margins at least \(j(Q-R_0)\ge2\). Hence they are SPD. The exact identity is
\[
Z_p(A_j)=H_B(t,q_j),\qquad q_j=(jQ)^p .
\tag{7}
\]
Unlike the rational case, we do not try to make \(q_j\) exactly rational: they are unknown real interpolation nodes. They are accessible by the **same** oracle on the scalar integer matrices \([jQ]\), since \(Z_p([jQ])-1=q_j\). Thus we can approximate each node \(q_j\) and each value \(v_j=Z_p(A_j)\) to whatever polynomial precision is needed.

Their magnitudes satisfy
\[
q_j\le ((N+1)Q)^C=:Q_{\max},\qquad
v_j\le (1+Q_{\max})^N\,2^{CN}.
\]
For adjacent \(j\), the mean value theorem applied to \(y^p\) on \([1,N+1]\) gives
\(q_{j+1}-q_j=Q^p p \xi^{p-1}\ge c/(N+1)\);
indeed for \(p\ge1\) the power factor is at least one, while for \(p<1\) it is at least \(1/(N+1)\). So all node spacings are bounded below by \(\gamma=c/(N+1)\in(0,1]\). Take any explicitly computed rational \(R\ge2\) at least \(Q_{\max}\), the value bound and the modulus of \(-1\), for example integer ceiling of their sum plus 2. Both \(\log R\) and \(\log(1/\gamma)\) are polynomial in \(N,\log R_0,J\).

Let \(D=D(N,R,\gamma)\) as in (4). Request scalar and matrix answers with error \(2^{-K}\) for an integer \(K\) such that
\[
2^{-K}\le\min\{\gamma/4,\; 2^{-J-3}t^N/D\}.
\tag{8}
\]
This \(K\) is polynomial by the stated bounds and can be computed directly from the rational quantities in (8), e.g. by integer bit comparisons. Interpolate the approximate values at the approximate nodes to \(-1\), producing a rational \(\widetilde H\). The true polynomial in \(q\) has degree at most \(N\), and (4),(8) give
\(|t^{-N}\widetilde H-t^{-N}H_B(t,-1)|\le2^{-J-3}\).
Together with (6), the rational number \(t^{-N}\widetilde H\) approximates \(F_p(B)\) within \(2^{-J-2}<2^{-J}\). If a fixed dyadic output for this subroutine is desired, round to denominator \(2^J\), increasing error by at most \(2^{-J-1}\), still leaving total less than \(2^{-J}\). No rationality of \(p\) or of the intermediate fermionant has been assumed. No very accurate difference of two uncontrolled real oracle answers is taken; (8) explicitly accounts for the worst-case cancellation.

For a general symmetric integer \(B\) with possibly zero or negative entries, evaluate \(F_p(B+u J_N)\) at \(N+1\) distinct positive integer \(u>1+\max|B_{ij}|\), then extrapolate to \(u=0\). Here \(J_N\) is the all-ones matrix. Directly from the cycle-cover formula it is a degree-\(\le N\) polynomial in \(u\), for every real \(p\). If its sample errors are at most \(\eta\), the evaluation error is at most \(\eta (N+1)(1+u_{\max})^N\), since all integer difference denominators are nonzero integers. To reach error \(2^{-J}\) simply request that many additional bits in the subroutine above (one more bit for dyadic rounding if used). This additional precision is polynomial. All actual queried integer matrices, including positive scalar ones, satisfy the promised SPD/positivity/dominance class with row margin at least two. This proves a numerical \(F_p\) evaluation subroutine for arbitrary symmetric integer matrices with polynomial precision.

## 5. Stable subdivision interpolation and final integer rounding

We now give a wholly explicit error budget for the outer interpolation in (3). Let \(n=2m\ge2\), \(e=|E|\), and \(N_*=n+2(n+1)e\). If \(e=0\), the answer is zero without queries; assume \(e\ge1\). For all \(\ell=1,\ldots,n+1\), the order of \(B_\ell\) is at most \(N_*\). Define the following positive rational bounds (using the fixed \(c,C,\delta\) from (5)):
\[
R_F=(N_*C)^{N_*},\quad
L_*=(n+1)e,\quad
R=\left\lceil 2+c^{-(n+1)}+c^{-L_*}R_F+(nC)^n\right\rceil,
\quad \gamma=\delta C^{-(n+2)}.
\]
Directly from the permutation formula, \(|F_p(B_\ell)|\le R_F\). Thus the exact nodes \(z_\ell=x^{-\ell}\) and values \(v_\ell=x^{-\ell e}F_p(B_\ell)\) in (3) have moduli at most \(R\), and \(|J_G(0)|\le C^m n!\le R\). The nodes are separated by at least \(\gamma\). To see this, their absolute values are at least \(C^{-(n+1)}\). If their signs differ, their distance is at least twice that minimum. If signs agree, the ratio of the larger absolute value to the smaller is at least \(\max(p,p^{-1})\), whose distance from one is at least \(|p-1|/C>\delta/C\). This proves the stated spacing for all \(p>0\), \(p\ne1\).

Let \(\widetilde p\) be a rational approximation to \(p\) within \(\varepsilon\le\min(c,1/2)\). It follows from (5) that \(c\le\widetilde p\le C\). Put \(\widetilde x=-\widetilde p\). For any integer exponent \(k\ge1\) the function \(v\mapsto(-v)^{-k}\) on the interval between \(p\) and \(\widetilde p\) has derivative in modulus at most \(k c^{-k-1}\); its modulus is at most \(c^{-k}\). Consequently, if we obtain rational \(\widetilde F_\ell\) with \(|\widetilde F_\ell-F_p(B_\ell)|\le\varepsilon\) using Section 4, the approximate nodes and values
\[
\widetilde z_\ell=\widetilde x^{-\ell},\qquad
\widetilde v_\ell=\widetilde x^{-\ell e}\widetilde F_\ell
\]
satisfy absolute errors at most \(E_0\varepsilon\) with, for example,
\[
E_0=1+(n+1)c^{-(n+2)}+c^{-L_*}+R_F L_*c^{-L_*-1}.
\]
This follows by bounding the node difference by the derivative, and expanding the value difference as
\(\widetilde x^{-\ell e}(\widetilde F_\ell-F_p(B_\ell))
+(\widetilde x^{-\ell e}-x^{-\ell e})F_p(B_\ell)\).
Define
\[
D_0=D(n,R,\gamma),\qquad
E_1=1+c^{-m}D_0 E_0+ R m c^{-m-1}.
\]
Choose a positive dyadic \(\varepsilon\le\min(c,1/2,\gamma/(4E_0),1/(4E_1))\), strictly smaller than the latter bound if equality occurs. All these constants have bit lengths polynomial in the original graph encoding length since \(c,C,\delta\) are fixed, \(N_*,L_*\) polynomial, and \(\log R,\log(1/\gamma)\) polynomial. Therefore \(\log(1/\varepsilon)\) is polynomial and the choice is effective by rational arithmetic.

Get \(\widetilde p\) with this accuracy from Section 3, and \(\widetilde F_\ell\) with this accuracy from Section 4 (including the outer positivity shift). Interpolate the approximate values \(\widetilde v_\ell\) at the approximate nodes \(\widetilde z_\ell\) to zero, by exact rational Lagrange arithmetic. Equation (4) and the choice of \(\varepsilon\) show that the result \(\widetilde J\) differs from \(J_G(0)\) by at most \(D_0E_0\varepsilon\). The final rational quantity \(\widetilde x^{-m}\widetilde J\) differs from the integer \(\#\operatorname{PM}(G)=x^{-m}J_G(0)\) by at most
\[
c^{-m}D_0E_0\varepsilon + |J_G(0)|\,m c^{-m-1}\varepsilon
\le E_1\varepsilon<1/2.
\]
Nearest-integer rounding recovers the matching count exactly. This is the only rounding-to-an-unknown-lattice step in the outer reduction; unlike the rational version, no intermediate value is assumed to have any rational denominator.

The numbers of oracle calls, integer matrix sizes, required unary precisions and all intermediate rational bit lengths are polynomial. Powers of a rational \(\widetilde x\) use polynomial exponents, so numerator and denominator lengths remain polynomial; the estimates (4) and (8) require only polynomially many requested bits. Standard exact rational arithmetic may be used throughout after each oracle answer; no real arithmetic unit-cost model is involved. The \(\#P\)-complete bipartite perfect-matching counting problem thus reduces to the claimed SPD precision oracle for each fixed real \(p>0,p\ne1\).

## 6. Unit absolute error, without computing \(D_*^p\) exactly

We simulate every integer precision query of the reduction using the unit absolute-error oracle. Let \(A\) be one of the positively entered integer SPD queries, of order \(N\), with row dominance margin at least two. This includes the scalar queries in Sections 3–4, namely \([2]\) and \([jQ]\). Let \(2^U\) be a computable integer power of two bounding \(Z_p(A)\) from above. For instance, with \(M_A=\max(1,\max|A_{ij}|)\), Hadamard's bound \(\det A_S\le(N M_A)^N\) and fixed upper bound \(C>p\) give \(Z_p(A)\le 2^N (N M_A)^{CN}\). An appropriate \(U\) is polynomial in the query encoding length.

Choose a large integer \(D_*\), and append a row and column
\[
\widehat A=
\begin{pmatrix}A&\boldsymbol1\\\boldsymbol1^\top&D_*\end{pmatrix}.
\]
For \(D_*>2N+1\) this matrix is again symmetric positive integer strictly diagonally dominant and SPD. For every original subset \(S\), \(u_S=\boldsymbol1_S^\top A_S^{-1}\boldsymbol1_S\) is between zero and \(N\) (define zero for the empty set), by the eigenvalue lower bound at least one from diagonal dominance. Schur complementation gives
\(\det \widehat A_{S\cup\{N+1\}}=\det A_S(D_*-u_S)\).
Put \(d_*=1+D_*^p\). Grouping subsets as in the rational companion gives
\[
0\le Z_p(A)-Z_p(\widehat A)/d_*
\le 2C N Z_p(A)/D_*,
\tag{9}
\]
because \(0\le u_S/D_*\le1/2\) and the derivative of \(v^p\) on \([1/2,1]\) is bounded by \(2C\). Also \(Z_p(\widehat A)\le d_* Z_p(A)\).

We do not assume \(D_*^p\) is exactly accessible. Query the unit-error oracle on both \(\widehat A\) and the positive scalar integer matrix \([D_*]\), obtaining integers \(\widetilde Z\) and \(\widetilde d\) within 1 of \(Z_p(\widehat A)\) and \(d_*\), respectively. Then \(\widetilde d\ge D_*^p>0\), and the elementary quotient estimate gives
\[
\left|\frac{\widetilde Z}{\widetilde d}-\frac{Z_p(\widehat A)}{d_*}\right|
\le \frac{1+Z_p(A)}{D_*^p}.
\]
Combining this with (9) gives the explicit error bound
\[
\left|\frac{\widetilde Z}{\widetilde d}-Z_p(A)\right|
\le 2CN\,2^U/D_* + (1+2^U)/D_*^c .
\tag{10}
\]
Choose \(D_*=2^M\) with integer \(M\) large enough that \(D_*>2N+1\) and both terms on the right of (10) are at most \(2^{-K-3}\), for the required precision \(K\). For example it suffices to enforce
\(M\ge K+U+\lceil\log_2(2CN)\rceil+3\) and
\(cM\ge K+U+4\).
These are polynomial bounds because \(c>0\) is fixed and \(U,K\) polynomial in the underlying input size. The resulting integer \(D_*\), enlarged matrix and oracle outputs have polynomial bit lengths. Rounding the rational \(\widetilde Z/\widetilde d\) to the prescribed dyadic grid of denominator \(2^K\) adds absolute error at most \(2^{-K-1}\); by (10) total error is less than \(2^{-K}\). Thus two unit-error queries provide a valid integer precision answer, including for the scalar exponent calibration and fugacity queries. This proves the integer SPD unit absolute-error hardness without assuming any computability or exact algebraic representation of the real exponent.

## 7. Rational matrices close to the identity and operator-bounded kernels

The precision hardness also holds in the stated rational SPD subdomains by changing only the node-scale queries and the scalar calibration.

Fix \(\epsilon>0\). Choose a rational \(\eta_0>0\) with \(\eta_0<\min(\epsilon,1)/8\). Replace the matrices and scales in (7) by
\[
a_j=1+j\eta_0/(N+2),\qquad A_j=a_j(I+tB),\qquad q_j=a_j^p,
\quad j=1,\ldots,N+1.
\]
Every scalar matrix \([a_j]\) lies within the \(\epsilon\)-neighborhood of the identity, and \(t R_0\) can be made less than \(\min(\epsilon,1)/8\) by increasing the polynomially bounded \(T\) by a fixed constant. Then \(A_j\) has strictly positive entries, is strictly diagonally dominant and SPD, and
\(\|A_j-I\|_{\rm op}\le |a_j-1|+a_j tR_0<\epsilon\).
Its determinant power scales as in (7) with \(q_j=a_j^p\); obtain nodes from scalar oracle queries \(Z_p([a_j])-1\). On the fixed compact scale interval \([1,1+\eta_0]\) the derivative \(p a^{p-1}\) has a fixed positive lower bound, which can be chosen rational depending only on (5) and \(\eta_0\). Hence node spacings are at least a positive fixed multiple of \(1/(N+2)\), and the stable interpolation estimates (4),(8) apply with the obvious corresponding bounds \(R,\gamma\). Exponent calibration uses any fixed rational scalar \(a_0>1\) within this neighborhood instead of \([2]\): \(p=\log(Z_p([a_0])-1)/\log a_0\), equally stable on the fixed compact range.

For \(0\prec A\prec I\) take distinct rational scales \(a_j=1/4+j/(4(N+2))\in(1/4,1/2)\) and \(tR_0\le1/4\). Each eigenvalue of \(a_j(I+tB)\) is positive and less than \((1/2)(5/4)<1\), and all entries positive. The scalar calibration now uses \([1/2]\), with \(\log(1/2)\ne0\). The node-spacing argument on \([1/4,1/2]\) again gives a fixed positive lower derivative bound and the precision interpolation works identically. All queries in these restricted cases are rational, not necessarily integer. No amplification by a large additional diagonal entry is made in either restricted setting; only the high-precision theorem is claimed there.

## 8. Source comparison and scope

The original question is N. Ohsaka and T. Matsuoka, *Computational complexity of normalizing constants for the product of determinantal point processes*, Theoretical Computer Science 997 (2024), 114513, arXiv:2111.14148, §9 Q1, numbered p. 54 (PDF p. 53 zero-based), https://arxiv.org/pdf/2111.14148. It explicitly gives \(p=3\) and \(p=1.1\) as examples of non-even exponents. Section 2 distinguishes P/P0 matrices and the commonly used PSD subclass; the present positive SPD inputs are legal and more restricted. Section 4 Theorem 4.1 and Corollary 4.2 establish earlier positive-even UP and Mod3P lower bounds; section 8.1 gives a fractional-exponent approximation result at bounded treewidth. This paper does not address Q2–Q5.

Prior exact ordinary counting hardness for \(p=2\) on SPD matrices follows from Gurvits (2005), explicitly recalled by A. Barvinok, *Stability and complexity of mixed discriminants*, arXiv:1806.05105v2 §1.2 (https://arxiv.org/pdf/1806.05105). Prior relative inapproximability for very large fixed exponents is N. Ohsaka, AISTATS 2021, arXiv:2109.00727. These results are distinct from the arbitrary fixed-exponent precision/absolute-error problem in the present theorem. General fermionant hardness is known, including de Rugy-Altherre arXiv:1309.2156 for fixed rational parameters and Mertens–Moore's planar directed medial-graph hardness for parameters above 2 and symmetric planar parity hardness at parameter 2. The explicit symmetric graph identity (3), derived in our prior rational companion, avoids depending on any unrestricted-to-symmetric transfer or any exact computation of irrational-parameter fermionants.

The exact coefficient identity, symmetric odd subdivisions, and the unit-absolute-error giant-diagonal principle were developed in the rational companion *The complexity of determinant-power normalizers for every positive rational exponent other than one*, version 2, December 25, 2026, with finite exact modular regressions for \(p=11/10\). Those identities apply unchanged for real \(p\). The new proof in this extension treats unknown real interpolation nodes and constants, estimates all perturbations with polynomially many bits, calibrates the exponent from the available oracle, and rounds only the final integer perfect-matching count.

The direct priority gate for the same original source, fractional determinant exponent and fermionant normalization searches on December 25, 2026 found no overlapping full positive rational result (see companion). That evidence also found no general arbitrary-real precision reduction, but priority remains provisional. We assert no resolution of symbolic exact-real output complexity absent an efficient numerical output representation, no absolute-error guarantee in the bounded rational domains, no fixed-factor relative lower bound and no external peer review or Lean verification. The candidate theorem is subject to fresh independent mathematical and priority audits.
