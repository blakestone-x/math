# The complexity of determinant-power normalizers for every positive rational exponent other than one

Blake Stone — independent mathematical research with substantial AI assistance, December 25, 2026.

## 1. Main theorem and precise computational problem

For an \(N\)-by-\(N\) real positive definite symmetric matrix \(A\), put
\[
Z_p(A)=\sum_{S\subseteq[N]}\det(A_{S,S})^p,\qquad \det(A_{\emptyset,\emptyset})=1.
\]
Here the exponent \(p=a/b>0\) is a fixed positive rational in lowest terms, with positive integers \(a,b\) independent of the input. We take the positive real power. For rational matrices this value need not be rational, so an unqualified claim of ordinary integer-valued \(\#P\)-completeness would be inappropriate. We formulate the following computational tasks in the ordinary binary Turing model.

**Precision evaluation:** Given a binary-encoded rational SPD matrix \(A\) and a positive integer \(K\) in unary, output an integer \(k\) representing the dyadic rational \(k/2^K\), within absolute error \(2^{-K}\) of \(Z_p(A)\).

**Unit absolute error:** Given a binary-encoded integer SPD matrix \(A\), output an integer within absolute error 1 of \(Z_p(A)\).

Both fixed output grids always admit an answer by rounding; the binary output length is bounded by the magnitude of the answer and the specified precision. The unary encoding of \(K\) expresses that output precision is counted as part of the input size. All queries below have polynomially bounded \(K\), polynomial input bit length and magnitude of \(Z_p(A)\) at most \(2^{\mathrm{poly(input\ size)}}\); thus there is no hidden exponentially long output demand.

**Theorem.** For every fixed rational \(p>0\), \(p\ne1\), each task above is \(\#P\)-hard under deterministic polynomial-time Turing reductions. Both statements hold even on integer symmetric positive definite matrices with strictly positive entries and strict row diagonal dominance. For precision evaluation the hardness also holds for rational SPD matrices with strictly positive entries in an arbitrarily small fixed operator-norm neighborhood of the identity, and on rational SPD matrices \(0\prec A\prec I\). The unit-absolute-error statement in the latter bounded domains is not claimed.

At \(p=1\), \(Z_1(A)=\det(I+A)\), so exact evaluation of rational \(A\) is polynomial-time, and both approximation tasks are polynomial-time. At \(p=0\) on positive principal minors \(Z_0(A)=2^N\). Together these facts classify polynomial-time precision evaluation for fixed nonnegative rational exponents, subject to the usual \(\mathrm{FP}\ne\#P\) assumption.

This resolves the positive rational-exponent cases of Ohsaka and Matsuoka's 2024 open Question Q1, explicitly including their example \(p=1.1=11/10\). The source asks about exact evaluation when \(p\) is not a positive even integer. In our precise numerical model even unit absolute accuracy for suitably encoded integer SPD inputs is already intractable. Any exact evaluator with an output representation permitting polynomial-time approximation from its output would therefore be intractable. We do **not** claim \(\#P\)-membership for fractional-exponent algebraic outputs, fixed-factor relative approximation hardness, or hardness for arbitrary irrational exponents. The integer case has a separate exact \(\#P\)-completeness proof via paired selectors in our companion manuscript. The known \(p=2\) SPD exact counting hardness due to Gurvits/Barvinok is explicitly prior.

The central mechanism is to use a single scalar subset fugacity, extrapolate that polynomial to \(-1\), and thereby isolate the first full-support Taylor coefficient. That coefficient is a signed cycle-count polynomial. An odd-subdivision argument independently proves hardness of that polynomial even on symmetric binary graph adjacency matrices.

## 2. The coefficient extraction identity

For a real \(N\)-by-\(N\) matrix \(B\), define the weighted cycle-cover polynomial
\[
F_p(B)=\sum_{\sigma\in S_N}(-p)^{c(\sigma)}\prod_{i=1}^N B_{i,\sigma(i)},
\tag{1}
\]
where \(c(\sigma)\) counts all permutation cycles, including fixed points. Thus the usual fermionant convention is \((-1)^N F_p(B)\); we work directly with (1) to remove any sign-convention ambiguity.

For \(t\) near zero and a formal scalar \(q\), set
\[
H_B(t,q)=\sum_{S\subseteq[N]}q^{|S|}\det(I_S+tB_S)^p .
\tag{2}
\]
For complex small \(t\), use the analytic branch of \(\det(I_S+tB_S)^p\) having value 1 at zero. For real small \(t\) giving positive definite matrices this agrees with the positive real power.

**Lemma 1 (full-support coefficient).** The analytic series in \(t\) at zero satisfies
\[
H_B(t,-1)=t^NF_p(B)+O(t^{N+1}).
\tag{3}
\]
In particular every coefficient of degree below \(N\) is zero.

**Proof.** For each \(S\), as a convergent series near zero, or formally in \(t\),
\[
\det(I_S+tB_S)^p
=\exp\left(p\sum_{\ell\ge1}
\frac{(-1)^{\ell-1}}{\ell}\,t^\ell\operatorname{tr}(B_S^\ell)\right).
\tag{4}
\]
The equality follows from the matrix logarithm power series (or the elementary log determinant identity near the identity). Expand each trace into ordered closed walks of length \(\ell\) on vertices in \(S\). A term in the exponential expansion is a list of such walks with total length equal to its \(t\)-degree. Its support \(U\) is the set of visited vertices. Its coefficient and edge-weight product do not depend on \(S\), provided \(S\supseteq U\). Summing against \((-1)^{|S|}\) in (2) gives
\[
\sum_{S\supseteq U}(-1)^{|S|}
=(-1)^{|U|}(1-1)^{N-|U|},
\]
equal to zero unless \(U=[N]\), and equal to \((-1)^N\) in that case. This cancellation applies term by term to each finite Taylor coefficient.

A list of closed walks of total length \(j\) visits at most \(j\) distinct vertices (count each walk's starting vertex only once, omitting its repeated final vertex). Consequently nothing survives for \(j<N\). For \(j=N\), surviving full-support terms visit each vertex exactly once across the list, so every walk is a simple directed cycle and the cycles are vertex-disjoint; a loop is allowed as length one. They thus give precisely a permutation of all \(N\) vertices. A simple cycle of length \(\ell\) occurs \(\ell\) times in the trace, one per choice of starting vertex, canceling the factor \(1/\ell\) in (4). For a permutation with \(c\) cycles, ordering the cycles gives \(c!\) choices in the \(c\)-th exponential power, canceling its reciprocal factorial. The cycle coefficient before summing over \(S\) is \(p^c(-1)^{N-c}\) times its edge product. The full-support inclusion–exclusion factor \((-1)^N\) changes this coefficient to \((-p)^c\). Summing over permutations gives exactly (1), establishing (3). \(\square\)

The use of a single scalar \(q\), rather than separate fugacities for the \(N\) vertices, is essential for a polynomial-query reduction. The cancellation at \(q=-1\) is implemented offline by interpolation at positive fugacities; no actual queried matrix will have negative principal minors.

## 3. Symmetric graph cycle-cover hardness by odd subdivision

We prove the hardness of (1) on symmetric binary graph adjacency matrices directly. The standard \(\#P\)-complete source is the number of perfect matchings of a bipartite graph, equivalently the permanent of its binary biadjacency matrix (Valiant 1979).

Let \(G=(V,E)\) be a simple undirected graph on \(n=2m\) vertices; for this reduction \(G\) is bipartite. For a positive integer \(\ell\), let \(G_\ell\) replace each edge by an internally vertex-disjoint path of length \(2\ell+1\), with \(2\ell\) private internal vertices; its symmetric binary adjacency matrix \(B_\ell\) has order \(N_\ell=n+2\ell |E|\). There are no loops or other new edges.

A nonzero term of \(F_p(B_\ell)\) is a directed permutation cycle cover of \(G_\ell\), with weight \(x^c\), where \(x=-p\) is a fixed nonzero rational. A length-two directed cycle is a transposition along one undirected edge. Any longer cycle has distinct predecessor and successor at each vertex. If such a cycle reaches a private internal vertex of a subdivision path, which has degree exactly two, it must travel through the entire path from one original endpoint to the other, because a simple directed cycle cannot immediately reverse over a single edge. A longer cycle cannot consist entirely of internal vertices, as the internal vertices of each path form a path, not a cycle. Hence each longer cycle is obtained by subdividing a directed simple cycle of the original graph. Its reverse orientation is a separate valid cycle, exactly as in the permutation sum. The projected long cycles cannot use one original edge twice or revisit an original vertex; since the original graph is simple, their lengths are at least three.

Every subdivision path not traversed by a longer cycle has all its internal vertices in transpositions. It has precisely two possible types of tiling by these transpositions, according as its endpoints participate through this path:
- Neither endpoint is matched along this path. The \(2\ell\) internal vertices have a unique adjacent perfect matching, giving \(\ell\) transpositions.
- Both endpoints are matched along this path. The first and last path edges then participate as transpositions, and the remaining \(2\ell-2\) internal vertices have a unique adjacent perfect matching, giving \(\ell+1\) transpositions altogether.

The case of exactly one matched endpoint leaves an odd number of internal vertices for adjacent transpositions and is impossible. These facts also hold when \(\ell=1\): in the second type the remaining internal sequence is empty. Endpoints belonging to longer cycles or to another matching edge are unavailable and fit the first type. Each original vertex not on a longer cycle must be matched through one incident path, and the both-endpoint condition forces these paths to form a matching on the original vertices not covered by longer cycles. Conversely any collection of pairwise vertex-disjoint directed simple cycles of \(G\) of length at least three and a matching covering all remaining original vertices uniquely gives a permutation cover of \(G_\ell\). In the directed cycle collection we count both orientations separately, consistent with (1).

Let \(d\) be the total number of original edges traversed by the directed long cycles and \(c_L\) be their number, and \(r=(n-d)/2\) the number of matched original edges. There are \(d\) traversed paths, \(r\) paths of the both-endpoints type, and \(|E|-d-r\) of the no-endpoints type. Each traversed path produces no separate transpositions; the directed cycles contribute \(c_L\) cycles globally. Thus the weight \(x^c\) of the expanded cover equals
\[
x^{\ell(|E|-d-r)+(\ell+1)r+c_L}
=x^{\ell |E|}\,(x^{-\ell})^d\,x^{r+c_L}.
\]
The exponents \(d\) obey \(0\le d\le n\), since the projected long cycles are vertex-disjoint. Define the polynomial
\[
J_G(z)=\sum_{\mathcal D,M} z^{d(\mathcal D)} x^{|M|+|\mathcal D|},
\]
summing over the described directed long-cycle collections and complementary matchings. The preceding bijection proves the **exact** identity
\[
x^{-\ell|E|}F_p(B_\ell)=J_G(x^{-\ell}),
\quad\deg J_G\le n,\quad
J_G(0)=x^m\,\#\operatorname{PM}(G).
\tag{5}
\]
Here \(\#\operatorname{PM}\) denotes the number of perfect matchings. For any fixed \(p>0\), \(p\ne1\), the \(n+1\) rational nodes \(x^{-\ell}\), \(\ell=1,\ldots,n+1\), are distinct because \(|x|\ne1\). Hence polynomial interpolation of (5) gives \(J_G(0)\) and the perfect-matching count exactly. The orders \(N_\ell\) are polynomial in the graph encoding length. Because \(p\) is fixed rational, every power of \(x\) appearing in (5) and all nodes have polynomial bit lengths. For binary adjacency, \(b^{N_\ell}F_p(B_\ell)\) is an integer bounded in absolute value by \(N_\ell!\max(a,b)^{N_\ell}\), so the rational answers have polynomial encoding length. The Lagrange expressions at the distinct rational nodes use polynomially many products, quotients and sums of polynomial-bit rationals. Products and common denominators over polynomially many polynomial-bit quantities still have polynomial bit lengths. Thus this is an ordinary deterministic polynomial-time Turing reduction from perfect-matchings counting to exact evaluation of \(F_p\) on symmetric binary matrices, not a symbolic or unit-cost real-RAM reduction.

This argument does not need an additional assumption about the complexity of a fermionant at \(p=11/10\), \(p=1/2\), or any other rational parameter on symmetric matrices. Earlier general fermionant counting hardness and directed-planar results for parameters above 2 are prior context cited below; (5) supplies the precise symmetric input class needed here.

## 4. Recovering the coefficient with polynomial precision

We now reduce the exact rational computation of \(F_p(B)\) for a symmetric integer matrix \(B\) with strictly positive entries to polynomially many evaluations of \(Z_p\). Section 5 removes the strictly positive requirement on \(B\).

Put \(R_0=\max(1,\max_i\sum_j |B_{ij}|)\). Let \(\kappa\) be a nonnegative integer with \(2^\kappa\ge2R_0\), chosen minimally, and let \(r=2^{-\kappa}\). For every principal submatrix \(B_S\) and every complex \(t\) with \(|t|\le r\), the matrix logarithm series for \(I_S+tB_S\) converges absolutely. In (4), writing \(s=|S|\),
\[
|\operatorname{tr}(B_S^j)t^j|
\le s (R_0 |t|)^j\le N2^{-j}.
\]
Thus the absolute value of the logarithm of its determinant is bounded by \(N\log 2\). The analytic power has modulus at most \(2^{pN}\). It follows that on \(|t|\le r\),
\[
|H_B(t,-1)|\le M:=2^{\lceil(1+p)N\rceil}.
\tag{6}
\]
Cauchy's coefficient estimate and (3) therefore give, for real \(0<t\le r/2\),
\[
\left|t^{-N}H_B(t,-1)-F_p(B)\right|
\le \frac{M r^{-(N+1)}t}{1-t/r}
\le 2 M\,2^{\kappa(N+1)}t .
\tag{7}
\]
Since \(B\) is an integer matrix, \(F_p(B)\) has denominator dividing \(b^N\). Let \(\beta=\lceil\log_2 b\rceil\), allowing \(\beta=0\) when \(b=1\). Choose a positive integer \(T\), divisible by \(b\), satisfying
\[
T\ge \max\{\kappa+2,\,\lceil(1+p)N\rceil+
\kappa(N+1)+N\beta+4\}.
\tag{8}
\]
Set \(t=2^{-T}\) and \(Q=2^T\). Then \(t\le r/4\), and (7) is at most \(2^{-N\beta-3}\le1/(8b^N)\). The integer \(T\) is polynomial in the input bit length: \(\kappa\) is logarithmic in the weighted row-sum bound. The constraint of divisibility by the fixed denominator costs only a fixed additive amount. No asymptotic limit or unknown coefficient bound is used.

The polynomial \(q\mapsto H_B(t,q)\) has degree at most \(N\). For \(j=1,\ldots,N+1\), set
\[
A_j=j^b(QI_N+B),\qquad q_j=Q^{a/b}j^a.
\tag{9}
\]
Because \(T\) is divisible by \(b\), the \(q_j\) are distinct positive integers and the \(A_j\) are symmetric integer matrices with strictly positive entries. Their diagonals exceed the absolute offdiagonal row sums by at least \(j^b(Q-R_0)\ge2\). Gershgorin's theorem for real symmetric matrices (or the quadratic-form diagonal dominance bound) shows they are SPD, and every principal submatrix is SPD. For each \(S\),
\[
\det((A_j)_S)^p=q_j^{|S|}\det(I_S+tB_S)^p,
\]
by scalar multiplication of a determinant. Therefore \(Z_p(A_j)=H_B(t,q_j)\) exactly.

Let \(L_j(q)=\prod_{i\ne j}(q-q_i)/(q_j-q_i)\) be the scalar Lagrange polynomials. In particular
\(H_B(t,-1)=\sum_j L_j(-1)Z_p(A_j)\).
Define the explicit positive integer
\[
D=(N+1)(1+\max_j q_j)^N .
\]
Since the nodes are distinct integers, the absolute values of all denominator differences are at least one; hence \(\sum_j |L_j(-1)|\le D\).
If \(\widetilde Z_j\) are dyadic evaluations with absolute error at most \(2^{-K}\), the value \(\widetilde H=\sum_jL_j(-1)\widetilde Z_j\), computed by exact rational arithmetic, differs from \(H_B(t,-1)\) by at most \(D2^{-K}\). Choose the integer
\[
K=TN+\lceil\log_2 D\rceil+N\beta+4.
\tag{10}
\]
Consequently
\[
|t^{-N}\widetilde H-t^{-N}H_B(t,-1)|
\le \frac1{16 b^N}.
\]
Together with (7) this is a total error less than \(1/(2b^N)\) from \(F_p(B)\). We recover \(b^NF_p(B)\) by ordinary nearest-integer rounding of \(b^N t^{-N}\widetilde H\), including its sign; division by \(b^N\) gives the exact rational answer.

Every \(q_j\) and \(A_j\) has polynomial bit size because \(a,b\) are fixed and \(T\) polynomial. The precision \(K\) is likewise polynomial, since \(\log D=O(N(T+\log(N+1)))\) for fixed \(p\). The integer part of each answer has polynomial length: (6) applied to each term before summing gives, for real \(q_j>0\), \(Z_p(A_j)\le (1+q_j)^N2^{pN}\). Each dyadic answer on the specified denominator \(2^K\) therefore has polynomially many bits. The Lagrange coefficients have products of at most \(N\) polynomial-bit rational differences, and the final rational operations and rounding have polynomial bit complexity. All input and output sizes, numbers of queries, and arithmetic operations remain polynomial in the original bit size. We have not used an exact oracle for a number in an algebraic extension of potentially exponential degree.

## 5. Entry positivity and symmetric input reduction

The matrices \(B_\ell\) in (5) are symmetric binary and have many zero entries. For any symmetric integer \(B\), in particular such an adjacency matrix, the function
\[
u\longmapsto F_p(B+uJ_N)
\]
is a rational polynomial of degree at most \(N\), directly from the product in (1). Here \(J_N\) is the all-ones matrix. For \(N+1\) distinct integer \(u>1+\max_{ij}|B_{ij}|\), all entries of \(B+uJ_N\) are positive. Use Section 4 to recover \(F_p(B+uJ_N)\) exactly at every such node, and interpolate at \(u=0\). The shift sizes and output rationals are polynomial-bit, as are the interpolation denominators and numerators. Consequently we can evaluate every \(F_p(B_\ell)\) in the deterministic reduction (5) using only the strictly positive integer SPD queries (9). Interpolation in \(u\) occurs **after** the exact rounding of each fermionant evaluation, so large Lagrange weights at this outer step do not require any unaccounted-for precision.

This proves \(\#P\)-hardness of precision evaluation on the claimed integer class. For \(p=1\), the interpolation nodes in (5) do not remain distinct as \(\ell\) varies, consistent with the easy determinant identity.

## 6. Unit absolute error hardness

We next show that even a fixed absolute error 1 suffices for the same reduction. This strengthens the bit-precision formulation and makes the output-representation issue particularly transparent.

Each integer SPD query \(A\) constructed in (9) has positive entries and row dominance margin at least two. For an integer \(D_*>N+1\), append one row and column:
\[
\widehat A=
\begin{pmatrix}
 A & \boldsymbol 1\\
 \boldsymbol 1^\top & D_*
\end{pmatrix}.
\tag{11}
\]
Every entry remains positive. Each original row loses exactly one unit of its dominance margin, but stays strictly dominant. The last row is strictly dominant. Thus \(\widehat A\) is again a symmetric positive definite integer matrix in the promised class.

For a subset \(S\) of the original vertices, put \(u_S=\boldsymbol1_S^\top A_S^{-1}\boldsymbol1_S\) if \(S\ne\emptyset\), and \(u_\emptyset=0\). Each positive definite principal submatrix inherits the row dominance margin (and therefore has smallest eigenvalue at least one), so \(0\le u_S\le |S|\le N\). Schur complementation of (11) gives
\[
\det\widehat A_{S\cup\{N+1\},S\cup\{N+1\}}
=\det A_S\,(D_*-u_S).
\]
Grouping the subsets that do and do not contain the appended vertex yields
\[
\frac{Z_p(\widehat A)}{1+D_*^p}-Z_p(A)
=\frac{D_*^p}{1+D_*^p}
\sum_{S\subseteq[N]}\det(A_S)^p\big[(1-u_S/D_*)^p-1\big].
\tag{12}
\]
For \(D_*\ge2N\) the mean value theorem on \([1/2,1]\) gives
\(|(1-u_S/D_*)^p-1|\le C_p u_S/D_*\), with \(C_p=p\max(1,2^{1-p})\), a finite fixed constant. In particular the absolute value of (12) is at most \(C_p N Z_p(A)/D_*\). If an oracle returns an integer \(\widehat Z\) with \(|\widehat Z-Z_p(\widehat A)|\le1\), then
\[
\left|\frac{\widehat Z}{1+D_*^p}-Z_p(A)\right|
\le C_p N Z_p(A)/D_*+D_*^{-p}.
\tag{13}
\]
A polynomial-exponent explicit upper bound on \(Z_p(A)\) is known from Section 4; for example \(2^U\ge (1+q_j)^N 2^{pN}\) for a computable integer \(U\) of polynomial size. Let \(c_p\) be an integer \(\ge1+\max(0,\log_2 C_p)\), fixed in advance. Choose \(D_*=2^{bM_*}\) with an integer \(M_*>0\) sufficiently large that
\[
D_*\ge 2N+2,\qquad
bM_*\ge K+U+\lceil\log_2 N\rceil+c_p+4,\qquad
aM_*\ge K+4.
\]
All are explicit linear or logarithmic polynomial bounds on \(M_*\). Then \(D_*^p=2^{aM_*}\) is an exactly known integer, and the right-hand side of (13) is less than \(2^{-K-2}\). Divide exactly and round to the prescribed dyadic grid with denominator \(2^K\); the added rounding error is at most \(2^{-K-1}\). Together with the error less than \(2^{-K-2}\) before rounding, the resulting value is within \(2^{-K}\) of \(Z_p(A)\), as required for every precision query in Section 4. The enlargement adds one dimension, all integers have polynomial bit lengths, and the oracle answers still have polynomial integer parts by Hadamard's bound on their positive principal determinants. Thus a unit-absolute-error algorithm running in polynomial time on the positive integer SPD class would solve the precision-hardness task used in the reduction, and hence the permanent, in polynomial time.

The unit absolute error refers to the unnormalized partition function, not its logarithm or a relative error. Enlarging \(D_*\) changes the value scale; (13) is not a fixed-factor relative approximation hardness reduction. We do not claim a contradiction to known relative-approximation algorithms for special domains.

## 7. Rational positive definite kernels near the identity or below it

The precision construction has the following additional restrictions, without use of the large-entry amplification in Section 6. Given a fixed \(\epsilon>0\), choose a fixed positive rational \(\eta\) sufficiently small that \((1+\eta)^b<1+\min(\epsilon,1)/4\). For each \(N\), choose distinct positive rational \(y_j=1+j\eta/(N+2)\), \(j=1,\ldots,N+1\). Their powers \(q_j=y_j^a\) are distinct positive rationals of polynomial bit size. Instead of (9) query
\[
A_j=y_j^b(I_N+tB).
\]
These yield exactly the same \(Z_p(A_j)=H_B(t,q_j)\). Choose \(T\) in (8) still larger if needed so \(tR_0<\min(\epsilon,1)/8\). Then
\(\|A_j-I\|_{\mathrm{op}}\le|y_j^b-1|+y_j^b t\|B\|_{\mathrm{op}}<\epsilon\)
using symmetry and the absolute row-sum bound on \(\|B\|_{\mathrm{op}}\). They have strictly positive entries, are positive definite, and remain strictly diagonally dominant. All nodes and matrices have polynomial input bit lengths. Compute a positive integer \(D\) at least \(\sum_j|L_j(-1)|\) exactly from these rational nodes, for instance one plus its ceiling; the bit length of \(D\) is polynomial because each Lagrange expression is a product and quotient of polynomially many polynomial-bit rationals and one sums \(N+1\) of them. Formula (10), using this \(D\), gives the same rounding proof. Output magnitudes bounded by (6) and \((1+\max q_j)^N\) remain polynomial-bit. Hence precision hardness persists in every fixed such neighborhood.

For the restriction \(0\prec A\prec I\), choose instead distinct rational \(y_j\in(1/4,1/2)\) with polynomial bit lengths, and the same formula \(A_j=y_j^b(I+tB)\) with \(tR_0\le1/4\). The eigenvalues lie between positive numbers and \(2^{-b}(1+1/4)<1\). The same interpolation and precision estimates hold. These normalized kernels are rational, not integer, and only the precision statement is made for them. Taking \(\epsilon\) rational smaller than a given real positive neighborhood radius suffices for the first restriction.

## 8. Independent exact finite regressions

As a finite check of signs, loops, subset cancellation and the subdivision mechanism, we used arithmetic modulo the prime 1009 with \(p=11/10\) represented using the inverse of 10. This is a check, not a proof of computational complexity.

For dimensions \(N=1,\ldots,5\), twenty seeded integer matrices per dimension, half symmetrized, used entries in \([-4,4]\). We formed \(\det(I_S+tB_S)=\sum_{U\subseteq S}\det(B_U)t^{|U|}\) by direct modular Gaussian elimination of each principal minor, then raised the polynomial to \(11/10\) through degree \(N\) using the generalized binomial expansion in its nonconstant part. Summing the degree-\(N\) coefficients with \((-1)^{|S|}\) exactly agreed on all 100 inputs with direct permutation enumeration of \(\sum_\sigma(-11/10)^{c(\sigma)}\prod B_{i,\sigma(i)}\). The proof's trace-log expansion was not used in generating the checked coefficients.

We also directly enumerated sparse-graph permutation covers of odd subdivisions \(\ell=1,\ldots,5\) of four graphs on four vertices, without using the decomposition of Section 3. We interpolated their normalized sums at \(z=(-11/10)^{-\ell}\) modulo 1009 (these five nodes are distinct). The recovered perfect-matching counts were 2 for the four-cycle, 1 for the four-vertex path, 0 for the three-leaf star, and 1 for the triangle with a pendant edge. In the four-cycle, each subdivided graph has exactly four directed permutation covers (two matching tilings and two cycle orientations), making the competing terms particularly transparent. These checks include symmetry, cycles of length at least three, no matching, and an original nonbipartite graph.

## 9. Source attribution and scope

- N. Ohsaka and T. Matsuoka, *Computational complexity of normalizing constants for the product of determinantal point processes*, Theoretical Computer Science 997 (2024), 114513, arXiv:2111.14148. Direct secondary-free primary source https://arxiv.org/pdf/2111.14148, Section 2.1 pp. 10–11 (P/P0 matrices and SPD distinguished), Section 4 Theorem 4.1 and Corollary 4.2 (prior positive even integer UP-hard and Mod3P-hard), Section 8.1 Theorem 8.1 (fractional \(p>1\) P0-matrix approximation at bounded treewidth), Section 9 Q1 p. 54 (explicit \(p=3\) and \(p=1.1\)). The paper distinguishes \(P_0\) matrices accepted for defining DPP laws from PSD matrices commonly used; our SPD promise is a genuine stronger restriction. No claim is made about the remaining Q2–Q5, which address FPT and other questions.
- L. Gurvits, *On the complexity of mixed discriminants and related problems*, MFCS 2005; A. Barvinok, *Stability and complexity of mixed discriminants*, arXiv:1806.05105v2, Section 1.2 explicitly states prior \(p=2\) SPD #P-hardness. Barvinok also gives quasi-polynomial relative-approximation guarantees in certain domains and recalls standard exact interpolation arguments. https://arxiv.org/pdf/1806.05105. The \(p=2\) exact hardness is not new.
- N. Ohsaka, *Unconstrained MAP inference, exponentiated determinantal point processes, and exponential inapproximability*, AISTATS 2021, arXiv:2109.00727. That prior derives relative approximation hardness for extremely large fixed positive exponents; it does not provide the present all-rational exponent unit absolute error hardness at arbitrary fixed fractional \(p\), or the precise near-identity high-precision restriction.
- N. de Rugy-Altherre, *Determinant versus permanent: salvation via generalization? The algebraic complexity of the Fermionant and the Immanant*, arXiv:1309.2156, Theorem 1 and discussion after its proof give exact rational-input fermionant hardness for fixed rational parameter outside 0,1. Mertens and Moore, *The complexity of the fermionant and immanants of constant width*, Theory of Computing 9 (2013), 273–282, establish hardness for adjacency matrices of planar directed medial graphs when the parameter exceeds 2, and parity hardness at 2 on symmetric planar graph adjacency matrices. These prior counting-hardness results motivate (1), but our odd-subdivision proof directly treats symmetric 0/1 input at all positive rational parameters different from one, so does not assume unrestricted hardness transfers to the symmetric case.
- L. G. Valiant (1979), permanent of binary matrices is #P-complete. Classical log-determinant series, inclusion-exclusion, Schur complementation and polynomial interpolation are used as established tools. We do not claim those tools as original.

Indexed searches on December 25, 2026 for fractional determinant-power normalization complexity, fermionant Taylor coefficients and rational positive exponents returned the above primary works and related constrained DPPs, with no matching fractional reduction found. Direct WRS search on the same date over 12,447 works and 12,635 PDFs gave zero matches for exact arXiv:2111.14148, no relevant map of title/summary "fractional exponent determinantal point process" (one unrelated signed-flux paper P009940), zero title/summary "fermionant principal minor powers", and zero full-text matches for "Ohsaka Matsuoka fractional determinant" and "fermionant determinant principal minor fractional". This is provisional priority screening, not a definitive novelty determination.

The companion symmetric paired-selector paper establishes exact ordinary counting completeness for all fixed **integer** \(p\ge2\), including odd ones. This paper is its stronger fractional-rational precision and absolute-error extension; do not count the two as independent resolutions of the same integer subproblem. The full positive rational portion of Q1 is addressed mathematically in an explicit bit model; real irrational exponents and representations whose exact outputs cannot be efficiently approximated are outside the statement. This is a research candidate pending independent audits and external mathematical review; no Lean verification or external acceptance is asserted.
