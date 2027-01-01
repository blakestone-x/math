# The parameterized intractability of low-rank permanents and Hamiltonian sums

Blake Stone — January 1, 2027

## Abstract

Barvinok's 1996 theorem gives polynomial-time algorithms for permanent and Hamiltonian-sum evaluation on matrices of each fixed rank, with polynomial exponent depending on rank. We prove an exact parameterized obstruction: under a single fixed-parameter metric reduction from counting multicolored cliques, each function is #W[1]-hard with respect to rational rank, even for nonnegative integer matrices having only a parameter-bounded number of distinct columns. For the permanent the result holds even when each row has nonzero entries in at most two distinct column types. We further prove the same hardness under a single metric reduction for permanents of completely positive integer matrices given explicitly as integer nonnegative Gram matrices, parameterized by their rank or by the number of columns of the Gram factor. The reduction converts clique consistency into flow conservation on a small directed network with finite unary arc domains. Its exact count is one coefficient of a product of homogeneous bivariate polynomials. Certified rational approximations to their complex linear factors, followed by constant-dimensional sign-and-phase digit encoding in a single nonnegative integer permanent, recover that coefficient exactly. A rank-preserving Gram completion transfers the result to completely positive matrices. These are exact-counting lower bounds in the binary bit model, not hardness claims for approximation or bounded entry alphabets.

## 1. Precise setting and prior work

For an order-\(N\) matrix \(A=(a_{ij})\), define
\[
 \operatorname{per}(A)=\sum_{\sigma\in S_N}\prod_{i=1}^N a_{i,\sigma(i)},\qquad
 \operatorname{ham}(A)=\sum_{\substack{\sigma\in S_N\\
                        \sigma\text{ consists of one }N\text{-cycle}}}
                       \prod_{i=1}^N a_{i,\sigma(i)} .
\]
The second convention counts directed cyclic permutations, not rotations of a chosen starting point. For symmetric matrices the conventional undirected cycle count divides by two when \(N\ge3\), but our Hamiltonian hardness statement is directed. The entries are binary-encoded nonnegative integers. Rank is over \(\mathbb Q\), equivalently over \(\mathbb R\) here.

A fixed-parameter metric reduction from a parameterized counting function \(F\) to \(G\) is a deterministic algorithm that constructs one instance \(y\) of \(G\), with its parameter bounded by a function of the source parameter \(k\), and computes \(F(x)\) from \(x\) and the single exact integer \(G(y)\); the two computations use \(f(k)|x|^{O(1)}\) bit operations, including writing and reading the integers involved. This implies hardness under ordinary fixed-parameter Turing reductions. Counting multicolored cliques with \(k\) color classes is #W[1]-hard: from counting \(k\)-cliques create \(k\) color copies of the source vertices, with an intercolor edge exactly when the originals are distinct and adjacent. Every source clique is counted \(k!\) times, which can be divided out. We use this standard source problem, and no assertion of membership in #W[1] is made for the target functions.

**Theorem 1.** Exact permanent evaluation on nonnegative integer matrices is #W[1]-hard under a single fixed-parameter metric reduction, parameterized by rational rank. The same holds parameterized by the number of distinct columns, even with each row supported on at most two column types.

**Theorem 2.** The same metric hardness holds for permanents of entrywise nonnegative integer positive semidefinite matrices that admit a supplied factorization \(A=CC^{\mathsf T}\) with \(C\) a nonnegative integer matrix, parameterized either by rank or by the number of columns of \(C\).

**Theorem 3.** Exact directed Hamiltonian-sum evaluation on nonnegative integer matrices is #W[1]-hard under a single fixed-parameter metric reduction, with respect to rank or the number of distinct columns.

The results answer the exact parameterized complexity question for the weighted functions treated by A. Barvinok, *Two algorithmic results for the traveling salesman problem*, Mathematics of Operations Research 21 (1996), 65–84, DOI 10.1287/moor.21.1.65. His fixed-rank algorithms have running times \(N^{O(r)}\) for the permanent and \(N^{O(r^2)}\) for the Hamiltonian sum, where \(r\) is rank. Courcelle–Makowsky–Rotics, Discrete Applied Mathematics 108 (2001), §1.2 Theorem 2, explicitly restates these rank-dependent bounds and contrasts them with fixed-parameter tractability under other structural parameters. Arvind–Chatterjee–Datta–Mukhopadhyay, FSTTCS 2018, DOI 10.4230/LIPIcs.FSTTCS.2018.7, arXiv:1808.10787 (Fact 1.2, Theorem 1.3, §2/3), gives another \(N^{O(r)}\) rank-permanent algorithm via polynomial ideal membership and emphasizes the coefficient interpretation. Their separate W[1]-hardness for arbitrary arithmetic-circuit univariate ideal membership parameterized by number of generators, and the related 2019 hardness for rectangular permanents over noncommutative matrix rings, do not give the present commutative scalar permanent reduction.

In the PSD setting Meiburg's Algorithmica paper (2023), §4.3, explicitly places the rank-parameterized exact problem in XP, and his June 2023 UCSB dissertation *Complexity of Finding and Measuring Ground States in Quantum Systems*, Chapter 6, PDF p.193, describes an intended future W[1]-hardness proof for the estimation problem. His thesis-defense slides also announce low-rank PSD permanent W[1]-hardness. We prominently credit this announcement; the present result supplies a distinct exact #W[1] counting reduction with explicit binary bit bounds and a supplied nonnegative integer Gram factor, not a first assertion of the broad decision-hardness possibility. The published FOCS 2022 / Algorithmica 2023 inapproximability theorem concerns different parameters and does not give the current rank-parameterized exact metric reduction.

Grier–Schaeffer, *New hardness results for the permanent using linear optics*, CCC 2018, arXiv:1610.04670v2 §5.1 Theorem 12, proves #P-hardness of positive-definite integer permanents via a symmetric block embedding, a diagonal shift, and one-evaluation coefficient recovery. We credit both those algebraic devices in full. The full diagonal shift in their proof increases rank to the matrix order. Section 5 below uses instead a rank-bounded Gram completion that transfers the parameter and preserves complete positivity with an integer factor.

Our own earlier December 2026 proof of exact FPT counting of perfect matchings for bounded neighborhood diversity concerns matrices with a fixed finite alphabet and bounded row and column types (unweighted or type-homogeneous weights). It is not contradicted by the present weighted hardness: here the number of distinct *rows* or of distinct integer entries need not be bounded. The present reduction also uses polynomially many bits per entry, not necessarily polynomially bounded *magnitudes*. No inapproximability or nonnegative rank smaller than the supplied dimension is claimed.

## 2. A parsimonious finite-domain conservation encoding of cliques

Let \(H\) be a simple \(k\)-partite graph with nonempty color classes \(V_1,\ldots,V_k\), on \(n\) labelled vertices, \(k\ge2\). Empty classes or a missing pair of intercolor edges are immediate zero-count cases; the cases \(k<2\) also have directly computable counts and need no oracle. They can be accommodated in a metric reduction by making a dummy fixed query whose answer is ignored.

Label vertex \(j\in[n]\) by
\[
 s_j=j+2n j^2 .
\]
These positive distinct integers are at most \(K=n+2n^3\). They form a Sidon set including sums of two equal labels: if \(s_a+s_b=s_c+s_d\), reduce modulo \(2n\) to get \(a+b=c+d\), since each of the integer sums belongs to \([2,2n]\), a complete interval of length less than \(2n\). Dividing the remaining equality by \(2n\) gives \(a^2+b^2=c^2+d^2\), hence \(ab=cd\). The unordered pairs of indices coincide. In particular, when one summand is required from \(V_i\) and the other from the distinct class \(V_j\), their ordered identity is recovered uniquely. Write \(S_i=\{s_v:v\in V_i\}\).

We construct a small directed multigraph \(D\), whose arcs have finite allowable sets of nonnegative integer flow values. The graph is used only to specify equations, so parallel distinguished arcs are permitted. For each pair \(i<j\) create two vertices \(u_{ij},v_{ij}\) and a central arc \(u_{ij}\to v_{ij}\) with domain
\[
 S_{ij}=\{s_a+s_b:a\in V_i,\ b\in V_j,\ ab\in E(H)\}.
\]
For each color \(i\), cyclically order the \(k-1\) pair tests containing \(i\), using for example increasing lexicographic pair order. Add a wire arc from the exit vertex of each such test to the entry vertex of the next such test, cyclically including the last-to-first connection. Every arc on wire \(i\) has domain \(S_i\). For \(k=2\) each wire is a distinguished arc from the sole exit to the sole entry, so there are two parallel wire arcs. There are exactly \(r=2\binom k2=k(k-1)\) vertices and \(m=3\binom k2\) arcs. At each entry vertex two wires arrive and one central arc leaves. At each exit one central arc arrives and two wires leave. Every domain is a nonempty subset of \([B]\) where \(B=2K\).

Require flow conservation at every vertex of \(D\), that is,
\[
             \sum_{e\text{ enters }v} q_e
             =\sum_{e\text{ leaves }v}q_e,\qquad q_e\in S_e .
\]
There is a bijection between these assignments and multicolored cliques. A clique assigns the label of its color-\(i\) vertex to every arc of wire \(i\), and the sum to the corresponding central arc; all constraints hold. Conversely at a pair test conservation gives that the two incoming labels and two outgoing labels have the same sum, namely the central arc value. Sidon uniqueness and disjoint color label sets force each outgoing color label to equal its incoming label. Moving around each cyclic wire forces the same label at all its occurrences. Every central arc sum is in the allowed edge-sum set, so the uniquely decoded labels are adjacent in \(H\). Thus all colors select a clique. Its labels determine every arc value uniquely, including central values. This proves the bijection without additional multiplicity.

Use one formal variable \(X_v\) per vertex of \(D\), and for every arc \(e:u\to v\) define
\[
 p_e(X_u,X_v)=\sum_{a\in S_e} X_u^{B-a}X_v^a,\qquad
 P(\mathbf X)=\prod_{e\in E(D)}p_e(X_{\mathrm{tail}(e)},X_{\mathrm{head}(e)}).
\]
Each factor is homogeneous of degree \(B\) with \(0,1\) coefficients. Let \(N=mB\) be the total degree and set \(h_v=B\,\deg_D^+(v)\), so \(\sum_v h_v=N\). In each product monomial the exponent at \(v\) equals
\[
 B\,\deg_D^+(v)+\sum_{e\text{ enters }v}a_e-\sum_{e\text{ leaves }v}a_e.
\]
Consequently the coefficient
\[
                         T=[\mathbf X^{\mathbf h}]P                    \tag{1}
\]
is the number of conserved assignments and exactly the clique count. Distinguishing the arcs in the product counts independent choices once each; no ambiguity results from their monomials being equal across parallel arcs. Both \(B=O(n^3)\) and \(N=O(k^2n^3)\) are polynomial in the source size with an exponent independent of \(k\).

## 3. Effective linear factorization and a single low-rank nonnegative integer permanent

The need for complex coefficients in factoring each bivariate polynomial is the key reason that the preceding nonnegative unary domain encoding can yield hardness despite the FPT algorithms for bounded finite alphabets.

For each arc \(e\), let
\[
 f_e(z)=\sum_{a\in S_e} z^a,\qquad d_e=\deg f_e\le B.
\]
It is monic with integer coefficients in \(\{0,1\}\). Write its complex roots, with multiplicity, as \(\rho_{e,1},\ldots,\rho_{e,d_e}\). The Cauchy bound gives \(|\rho|\le2\): a monic polynomial with all other coefficients of absolute value at most one has no root of modulus greater than two, by comparison of the leading monomial with the geometric series of lower monomials. Zero and repeated roots are permitted; no division by a root or by a root separation will occur. The fundamental theorem of algebra yields the homogeneous factorization
\[
 p_e(X_u,X_v)
      =X_u^{B-d_e}\prod_{j=1}^{d_e}(X_v-\rho_{e,j}X_u).          \tag{2}
\]
Its scalar multiplier is exactly one, because the top coefficient of \(f_e\) is one. Concatenating all these factors, including the monomial factors, writes \(P\) as a product of exactly \(N\) linear forms, every form supported on at most two of its \(r\) variables.

We need a bit-effective approximation, not exact arithmetic in a potentially huge number field. We use the classical deterministic polynomial-bit-complexity complex-root isolation and refinement theorem for integer polynomials: for an integer polynomial of degree \(d\) and coefficient bit length \(\tau\), all roots with their multiplicities can be enclosed in isolating disks of radius \(2^{-b}\) in a number of bit operations polynomial in \(d,\tau,b\). See Mehlhorn–Sagraloff–Wang, arXiv:1301.4870v2, Theorems 3–5 and the integer specialization, *From approximate factorization to root isolation with application to cylindrical algebraic decomposition*, J. Symbolic Computation 66 (2015), 34–69, DOI 10.1016/j.jsc.2014.02.001. Their specific bound for integer coefficients is \(\widetilde O(d^3+d^2\tau+db)\), including multiple roots, and the number of distinct roots required by the general oracle formulation is obtained here from the degree of \(\gcd(f_e,f'_e)\) via the ordinary exact square-free calculation. We only require the polynomial bound, not the sharp complexity or the fastest asymptotic factorization analysis. The algorithm is applicable even to a polynomial with zero or clustered roots.

Choose a common integer precision \(b=4N+20\) and put \(Q=2^b\). Refine disks far enough (radius less than \(2^{-b-4}\)) that rounding the real and imaginary parts of their rational centers to multiples of \(1/Q\) gives Gaussian-rational approximations \(\widehat\rho\) with \(|\widehat\rho-\rho|<2^{-b+1}\); repeat each center by its computed multiplicity. Their real and imaginary parts have absolute value less than three. Replacing every \(\rho\) by \(\widehat\rho\) in (2) gives \(N\) Gaussian-rational forms \(\widehat L_\ell\) and the product \(\widehat P\). We may bound the error directly in the sum-of-absolute-coefficients norm \(\|F\|_1\). It is submultiplicative, and each exact and approximated factor has norm at most four, while their corresponding differences have norm at most \(2^{1-b}\). The telescoping product identity implies
\[
 \|\widehat P-P\|_1
 \le N\,2^{1-b}4^{N-1}<\tfrac14.                            \tag{3}
\]
Thus \([\mathbf X^{\mathbf h}]\widehat P\) determines the integer (1) uniquely by rounding its real part to the nearest integer. A rational-output approximation suffices even when the true root is zero, multiple, or arbitrarily near another root. The error bound is absolute on the entire polynomial and does not depend on conditioning or on the value of the desired coefficient. All approximate linear coefficients have denominators dividing \(Q\), numerators of \(b+O(1)\) bits, and at most two nonzero entries per form. Section 3 uses only a standard polynomial-time root algorithm for univariate integer polynomials, rather than simultaneous factorization over an exponentially large algebraic extension.

Write the scaled forms as
\[
 Q\widehat L_\ell=\sum_{v=1}^{r}(a_{\ell v}+i b_{\ell v})X_v,
 \qquad a_{\ell v},b_{\ell v}\in\mathbb Z,\quad
 |a_{\ell v}|+|b_{\ell v}|\le 8Q .
\]
Introduce two independent scalar formal variables \(U,V\). For an integer \(a\) put \(a^+=\max(a,0)\), \(a^-=\max(-a,0)\), and define the coefficient polynomials
\[
 c_{\ell v}(U,V)=a_{\ell v}^+ +a_{\ell v}^-U+b_{\ell v}^+V+b_{\ell v}^-UV.
\]
All coefficients are nonnegative integers. At \(U=-1,V=i\) their values are \(a_{\ell v}+i b_{\ell v}\), because \(UV=-i\). In each variable their degrees are at most one. Let \(A(U,V)\) be the order-\(N\) matrix with row \(\ell\) consisting of \(h_v\) copies of \(c_{\ell v}(U,V)\) for \(v=1,\ldots,r\), with the same ordering of column types in every row. For any scalar values in a commutative ring, the coefficient identity for repeated columns is
\[
 \operatorname{per} A(U,V)
  =\left(\prod_v h_v!\right)[\mathbf X^{\mathbf h}]
           \prod_{\ell=1}^{N} \left(\sum_v c_{\ell v}(U,V)X_v\right).     \tag{4}
\]
Indeed an assignment of a type \(v\) to each row, using every type exactly \(h_v\) times, corresponds to \(\prod_v h_v!\) bijections to individually labelled columns, each contributing the same product. No approximation is used in (4).

Put \(F(U,V)=\operatorname{per}A(U,V)\). Its coefficients are nonnegative integers and its degree in each variable is at most \(N\), by the permanent expansion. From (4) at \((-1,i)\) we have exactly
\[
 [\mathbf X^{\mathbf h}]\widehat P
             = \frac{F(-1,i)}{Q^N\prod_v h_v!}.               \tag{5}
\]
To obtain \(F\) using a *single* nonnegative integer permanent, choose
\[
 R=1+ N!(8Q)^N
\]
and evaluate the two variables at \(U=R,\ V=R^{N+1}\). By positivity of coefficients, their sum is \(F(1,1)\le N!(8Q)^N<R\), since each entry of \(A(1,1)\) is at most \(8Q\). Thus every coefficient is a valid single digit in base \(R\). If \(F(U,V)=\sum_{p,q=0}^N f_{pq}U^pV^q\), its encoded value is
\[
            F(R,R^{N+1})=\sum_{p,q=0}^N f_{pq} R^{p+(N+1)q}.
\]
All digit positions \(p+(N+1)q\) are distinct, and there are no carries. One exact permanent evaluation of the nonnegative integer matrix
\[
                         A_*=A(R,R^{N+1})
\]
therefore recovers every \(f_{pq}\) by ordinary base-\(R\) digit extraction. Sum the signed integer complex values \(f_{pq}(-1)^p i^q\) exactly, form (5), and round its real part using (3). This returns \(T\) exactly. The use of two formal scalar variables is independent of the source parameter: it merely encodes four possible real/imaginary signs, so the number of digits is polynomial in \(N\), not \(N^{O(r)}\).

The matrix \(A_*\) has at most \(r=k(k-1)\) distinct columns, because each group in (4) consists of identical columns. Rank is at most \(r\), and each row is nonzero on at most two of these prescribed column types. (If different prescribed column types happen to coincide, the number of actual nonzero column types can only decrease.) The input includes its exact integer entries; no oracle for arbitrary algebraic numbers or for variable coefficient fields is used.

Let us make the bit complexity explicit. We have \(b=O(N)\), and
\(\log_2 R=O(Nb+N\log N)\).
Each entry of \(A_*\) is at most \(8Q\, R^{N+2}\), so its binary length is \(O(b+(N+2)\log R)\), a polynomial in \(N\). The oracle result has at most \(O((N+1)^2\log R)\) bits by digit encoding, or by the ordinary permanent magnitude bound. All factorials, common denominators, and exact Gaussian-integer sums in (5) have polynomial binary length. Extracting \((N+1)^2\) base digits, evaluating (5) with exact rational arithmetic, and rounding all take polynomial bit time. Constructing the full square matrix, the univariate polynomials of degree \(B\), and the approximations to their roots likewise takes polynomial bit time, even with coarse classical algorithms. Since \(N=O(k^2n^3)\), these polynomial exponents are independent of \(k\). The one oracle parameter is at most \(k(k-1)\). Thus the construction is genuinely a single fixed-parameter metric reduction, not a reduction requiring \(n^{f(k)}\) work, and Theorem 1 follows.

A consequence is that a deterministic \(f(r)\operatorname{poly}(\text{binary input length})\)-time exact algorithm for rational-rank permanents, even under the additional repeated-column restriction above, would give an FPT algorithm for counting cliques, contrary to the usual #W[1]-hardness assumption. The result also implies W[1] decision intractability of the **exact evaluation task** under such an algorithm by deciding whether the recovered clique count is positive. It does not claim that merely testing positivity of a nonnegative permanent is hard; that test is ordinary matching existence.

## 4. Rank-preserving transfer to weighted directed Hamiltonian sums

Let \(A\) be any order-\(N\) nonnegative integer matrix, and let \(J\) denote its order-\(N\) all-ones matrix. Define
\[
            C=\begin{pmatrix}0&A\\J&0\end{pmatrix}.            \tag{6}
\]
Every permutation contributing to \(\operatorname{ham}(C)\) alternates between the two sets of \(N\) indices. It comprises a bijection \(\sigma\) from the first set to the second and a bijection \(\tau\) back; its weight equals \(\prod_i A_{i,\sigma(i)}\). This permutation on \(2N\) indices consists of a single cycle precisely when the permutation \(\tau\sigma\) of the first set consists of one \(N\)-cycle. For each fixed \(\sigma\), exactly \((N-1)!\) choices of \(\tau\) satisfy this condition, including the \(N=1\) case with \(0!=1\). Therefore
\[
                     \operatorname{ham}(C)=(N-1)!\operatorname{per}(A).  \tag{7}
\]
The row/column blocks have disjoint support, so \(\operatorname{rank} C=\operatorname{rank} A+1\) for \(N\ge1\); the bound \(\le r+1\) suffices. The columns in the first block are all identical, and the columns in the second are determined by the columns of \(A\). Thus the number of distinct columns is at most one greater. This is one exact metric reduction with no signed weights. Compose it with Section 3 to prove Theorem 3 (using the directed permutation convention defined in Section 1). This complements both exact rank-dependent algorithms of Barvinok1996.

The formula does not assert analogous hardness for the symmetric undirected Hamiltonian polynomial; matrix (6) is in general nonsymmetric. Theorem 3 makes no claim about the approximate traveling salesman optimization problem, which is a different problem.

## 5. Completely positive permanent with a supplied integer Gram factor

Apply the Section 3 construction to obtain the nonnegative integer \(A_*\) of order \(N\). Its prescribed \(r\) column types give an explicit nonnegative integer factorization
\[
               A_*=XY^{\mathsf T},                            \tag{8}
\]
where \(X,Y\) have \(N\) rows and \(r\) columns, \(X\) has the prescribed column-type vectors as its columns, and each row of \(Y\) is a single unit vector indicating the column type of that row index. Thus no nonnegative factorization algorithm is needed; the factorization is read off from the construction.

For a scalar \(t\) define the symmetric order-\(2N\) matrix polynomial
\[
 M(t)=\begin{pmatrix}
          tXX^{\mathsf T}&XY^{\mathsf T}\\
          YX^{\mathsf T}&tYY^{\mathsf T}
       \end{pmatrix}.
\]
This has rank at most \(2r\) for every \(t\), as seen by factoring through the block diagonal rectangular matrix \(\operatorname{diag}(X,Y)\) and the order-\(2r\) middle matrix
\(\begin{pmatrix}tI&I\\ I&tI\end{pmatrix}\).
For \(t\ge1\) this middle matrix is positive semidefinite, with eigenvalues \(t+1,t-1\). All entries of \(M(t)\) are nonnegative integers when \(t\) is a nonnegative integer. To produce an **integer** nonnegative Gram factor as well, choose \(t=1+s^2\) for a positive integer \(s\). Then
\[
 M(1+s^2)=
 \begin{pmatrix}X\\Y\end{pmatrix}\begin{pmatrix}X\\Y\end{pmatrix}^{\mathsf T}
   +s^2\begin{pmatrix}XX^{\mathsf T}&0\\0&YY^{\mathsf T}\end{pmatrix}.
\]
Explicitly the concatenated factor is
\[
 W=\left[\begin{pmatrix}X\\Y\end{pmatrix}
              \ \begin{pmatrix}sX\\0\end{pmatrix}
              \ \begin{pmatrix}0\\sY\end{pmatrix}\right],
 \qquad M(1+s^2)=WW^{\mathsf T}.                              \tag{9}
\]
Every entry of \(W\) is a nonnegative integer and it has at most \(3r\) columns. This proves complete positivity with a supplied factor and, independently, the matrix rank bound \(2r\).

At \(t=0\), a nonzero permanent term of \(M(0)\) is a permutation mapping each of the two \(N\)-element blocks to the other. The two bijections are independent, so
\[
                \operatorname{per} M(0)
                  =\operatorname{per}(A_*)\operatorname{per}(A_*^{\mathsf T})
                  =\operatorname{per}(A_*)^2.                 \tag{10}
\]
Since \(M(t)\) is an integer polynomial matrix, its permanent is an integer polynomial in \(t\). Consequently for any positive integer \(t\), its numerical value modulo \(t\) equals the constant coefficient (10) modulo \(t\).

Let \(H=\max(1,\max_{ij}(A_*)_{ij})\), so \(0\le\operatorname{per}(A_*)\le N!H^N\). Choose \(s=1+N!H^N\), and \(t=1+s^2\). Then
\[
                 0\le\operatorname{per}(A_*)^2<t .
\]
One exact oracle query for \(\operatorname{per}M(t)\), with the integer factor (9) supplied, recovers \(\operatorname{per}(A_*)^2\) exactly by the ordinary least nonnegative residue modulo \(t\). Its nonnegative integer square root gives \(\operatorname{per}(A_*)\) since the latter is nonnegative. This also works when the constant coefficient is zero. Decode this one recovered value as in Section 3 to obtain the clique count.

The bit length of \(s,t\) is \(O(N\log N+N\log H)\), polynomial in the bit size already established in Section 3. Forming (9), evaluating its Gram matrix, reading the oracle integer, taking the residue and integer square root all have polynomial bit complexity: the oracle value is bounded by \((2N)!\) times the maximal entry of \(M(t)\) to the power \(2N\). The parameter rank is at most \(2k(k-1)\), and supplied column count at most \(3k(k-1)\). The two metric maps compose into one exact query to the final Gram-permanent instance. Unlike adding a large multiple of the identity, the parameter remains bounded independently of \(N\). Thus Theorem 2 follows. We use the Grier–Schaeffer block and one-evaluation logic, not a claim of novelty for the ordinary nonparameterized PSD permanent hardness theorem.

## 6. Scope, references, and priority screen

The construction gives a reusable exact-counting reduction from conserved unary flow domains on a directed network with a parameter-bounded number of vertices. Linear factorization is effective because each arc polynomial is bivariate and homogeneous. The recovery uses a constant number of scalar variables for signs, not a multivariate radix with a parameter-dependent number of dimensions. The exact bit complexity, nonnegative integer entries, and Gram factor are essential parts of the result. It offers no hardness claim for FPRAS, relative approximation, additive approximation, or a fixed finite entry alphabet. In particular the nonnegative integer matrix arising in Section 3 can have large magnitudes encoded in polynomial binary length; replacing such entries by unary parallel edges would not preserve the established input size.

Closest primary references:

- A. Barvinok, *Two algorithmic results for the traveling salesman problem*, Math. Oper. Res. 21 (1996), 65–84, DOI https://doi.org/10.1287/moor.21.1.65. Fixed-rank algorithms for both exact functions, fully credited.
- B. Courcelle, J. A. Makowsky and U. Rotics, *On the fixed parameter complexity of graph enumeration problems definable in monadic second-order logic*, Discrete Applied Mathematics 108 (2001), 23–52, https://www.sciencedirect.com/science/article/pii/S0166218X00002213, §1.2 Theorem 2 exact Barvinok comparison.
- V. Arvind, A. Chatterjee, R. Datta and P. Mukhopadhyay, *Univariate ideal membership parameterized by rank, degree, and number of generators*, FSTTCS 2018, DOI https://doi.org/10.4230/LIPIcs.FSTTCS.2018.7, arXiv https://arxiv.org/abs/1808.10787. Fact 1.2 and Theorem 1.3 establish the permanent coefficient connection and the alternate XP algorithm. Their parameterized hardness results concern more general ideal-membership input circuits, a distinct problem.
- V. Arvind, A. Chatterjee, R. Datta and P. Mukhopadhyay, *Fast exact algorithms using Hadamard product of polynomials*, FSTTCS 2019, Theorem 13. Rectangular permanent over a noncommutative matrix ring is #W[1]-hard parameterized by its number of rows, distinct from low *rational rank* for ordinary scalar square integer matrices.
- K. Mehlhorn, M. Sagraloff and P. Wang, *From approximate factorization to root isolation with application to cylindrical algebraic decomposition*, J. Symbolic Computation 66 (2015), 34–69, DOI https://doi.org/10.1016/j.jsc.2014.02.001, primary https://arxiv.org/abs/1301.4870v2, Theorems 3–5, integer root refinement. Direct full authors' PDF https://pure.mpg.de/rest/items/item_1940878_3/component/file_1940877/content . The classical Pan root-finding antecedent is explicitly credited there.
- D. Grier and L. Schaeffer, *New hardness results for the permanent using linear optics*, CCC 2018, DOI https://doi.org/10.4230/LIPIcs.CCC.2018.19, primary https://arxiv.org/html/1610.04670v2 §5.1 Theorem 12 and its proof. Ordinary nonparameterized positive-definite hardness, symmetric block embedding and radix evaluation are credited in Sections 1,5; their full-rank shift does not preserve a rank parameter.
- A. Meiburg, *Inapproximability of positive semidefinite permanents and quantum state tomography*, Algorithmica 85 (2023), 3828–3854, DOI https://doi.org/10.1007/s00453-023-01169-1, §4.3, direct published PDF https://inspirehep.net/files/7f3b8041be3e1029b06d8dfb8031fdb5 . Rank-related XP statement and classical approximation-hardness result. His 2023 thesis *Complexity of finding and measuring ground states in quantum systems*, UCSB https://escholarship.org/uc/item/3pr5r3gv (PDF p.193 Chapter 6), and thesis-defense slides https://ohaithe.re/papers_presentations/Thesis_Defense.pdf (slide text announcing low-rank PSD permanent W[1]-hardness) are clearly adjacent announced work, not used as a proof of our claims. No claim that the general possibility of low-rank W[1]-hardness was first recognized here.
- R. Curticapean, *Counting problems in parameterized complexity*, IPEC 2018, DOI 10.4230/LIPIcs.IPEC.2018.1, §2 standard counting-clique hardness and parameterized Turing reduction framework.

Current targeted searches included the exact primary author and title combinations, low-rank ordinary, PSD and nonnegative matrix permanents, #W[1] rank/count hardness, weighted Hamiltonian rank hardness, and bounded-column-type terms. They returned the credited exact XP algorithms, the separate general circuit and noncommutative hardness, the Meiburg announced W[1] direction and nonparameterized approximation literature, but no matching exact #W[1] single-query metric result. The user's own repository broad search for low-rank permanent rank hardness, plus raw WRS 14,045 records and AIRR 5,021 records, gave no equivalent result. A separate own December 30 weighted degree-list spanning-tree result uses this same elementary Sidon labelling idea but quadratic assignment cost and radix compensation rather than the conservation network and bivariate factorization. We credit the common Sidon trick and do not claim that elementary labeling itself is novel. The present counting hardness rests on the distinct conserved wire network and exact coefficient recovery.

Independent exact mathematical review passed. Current source-priority review is separately recorded.

## Reproducible finite diagnostic

The companion `Barvinok-LowRankPermanent-Hamiltonian-ExactCountingDiagnostic-20270101.py` checks exact finite integer instances of the wire-network count and homogeneous target coefficient, signed and complex coefficient recovery via two-variable radix packing, Gram representation and integer residue extraction, and the directed Hamiltonian cycle identity. Its additional repeated, irrational and zero-root example uses decimal numerical approximations to choose dyadic rational roots, then verifies the resulting polynomial coefficient errors and integer recovery with exact rational arithmetic. It is an illustration, not an implementation or general verification of the cited root-isolation theorem.

Python replay, exit status zero:

```
PASS network=276 coefficient=156 digit_pack=60 integer_Gram=40 Hamiltonian=40 irrational_repeated_zero_root_case=1
```
