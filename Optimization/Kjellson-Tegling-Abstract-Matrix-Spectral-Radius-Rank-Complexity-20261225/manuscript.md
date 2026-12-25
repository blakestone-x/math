# Rank bounds and parameterized complexity of a nonnegative spectral-radius maximum

**Status (25 December 2026):** mathematically checked in two independent internal prose audits, not externally reviewed, formally verified, or priority-settled. The theorem is an abstract matrix-optimization extension, not a resolution of an explicitly named conjecture. The original exact mathematical version was 17382 UTF-8 bytes, SHA-256 `2a4a54c1641877166b905b69e585a91f35546da1124b6a3d9dfed4e9b861aafd`. This revision changes review status and adds the two audit records only. This is an abstract finite-dimensional matrix optimization theorem. It neither analyzes a specific dynamical system nor supplies a practical destabilization procedure.

## 1. Statement and relationship to prior work

For a nonnegative real \(n\times n\) matrix \(M\), \(n\geq1\), let
\[
\Delta_n=\{g\in\mathbb R^n:g\geq0,\quad \mathbf1^Tg=1\},\qquad
V(M)=\max_{g\in\Delta_n}\rho(\operatorname{diag}(g)M).
\tag{1}
\]
Here rank always means **ordinary real rank**, not nonnegative rank. The following assertions apply to this purely algebraic optimization problem.

**Theorem 1.** If \(r=\operatorname{rank}M>0\), there is a maximizer of (1) with at most \(r\) nonzero coordinates. Equivalently,
\[
V(M)=\max_{1\leq |S|\leq r}V(M[S,S]).
\tag{2}
\]
This bound is sharp even for strictly positive symmetric matrices, for every positive \(r\leq n\).

**Theorem 2.** For rational input, exact comparison of \(V(M)\) with a rational threshold is in XP when parameterized by \(r\). In particular, every fixed ordinary rank admits a deterministic polynomial-bit-time algorithm for the exact comparison problem. An exact real algebraic representation of \(V(M)\) can also be obtained in XP. For \(r=0\), the value is zero.

**Theorem 3.** Exact threshold comparison is W[1]-hard for the same parameter, even on strictly positive symmetric integer matrices with polynomially bounded entries. A separate rescaling gives W[1]-hardness with fixed threshold (1) and rational entries bounded away from zero and infinity. The reduction has an inverse-polynomial additive separation between YES and NO values. Consequently an FPT exact algorithm parameterized solely by ordinary rank would imply FPT = W[1]. The reduction also shows that the symmetric standard simplex quadratic maximum is W[1]-hard parameterized by ordinary matrix rank.

No W[1]-membership or equality of parameterized complexity classes is asserted. In particular, the conclusion about lack of FPT is conditional, not an unconditional lower bound.

**Primary motivation and prior credit.** This is the objective studied by Elsner and Hadeler, *Maximizing the spectral radius of a matrix product*, Linear Algebra Appl. 469 (2015), 153–168, DOI [10.1016/j.laa.2014.10.046](https://doi.org/10.1016/j.laa.2014.10.046). C. Kjellson and E. Tegling, *Computing Robustness to Sparse Diagonal Uncertainty*, [arXiv:2609.14445v2](https://arxiv.org/html/2609.14445v2), 5 December 2026 (journal DOI [10.1109/LCSYS.2026.3759334](https://doi.org/10.1109/LCSYS.2026.3759334)), identify this objective in their Proposition 2, eq. (3). Their Theorem 4 credits Elsner–Hadeler for the positive-matrix reciprocal sum-of-ratios formula. Their Proposition 5 gives a dominated-coordinate elimination criterion, eq. (9) gives a quadratic system for nonnegative matrices, and Proposition 6 decomposes by irreducible diagonal blocks. Neither the ordinary-rank support theorem nor the rank-parameter classification, is stated in that source; its general computational scalability question motivates the present abstract theorem. It is not claimed that the source explicitly asks the rank-parameter question.

Unrestricted NP-hardness, including graph adjacency objectives and the connection with maximum clique, is already known. See K. Dasaratha, B. Golub and A. Shah, *Equity Pay In Networked Teams*, [arXiv:2308.14717](https://arxiv.org/abs/2308.14717), and the classic Motzkin–Straus theorem, T. S. Motzkin and E. G. Straus, *Maxima for graphs and a new proof of a theorem of Turán*, Canadian J. Math. 17 (1965), 533–540. The symmetric quadratic equivalence below is included for completeness, not as a first result. The distinction is a parameterized reduction producing matrices of ordinary rank bounded solely by the number of colors, unlike the unrestricted adjacency-matrix reduction.

## 2. Sparse support: a fixed-image argument

Continuity of the spectral radius and compactness of the simplex ensure attainment. Write \(\lambda=V(M)\). If \(\lambda=0\), every point of the simplex is a maximizer, including every basis vector. Suppose now \(\lambda>0\), and choose a maximizing \(g\). By the Perron–Frobenius theorem, there is \(y\geq0\), \(y\ne0\), such that
\[
\operatorname{diag}(g)My=\lambda y.
\]
Let \(b=My\), so \(b\geq0\). If \(b_i=0\), then \(y_i=0\), and if \(b_i>0\), then \(y_i/b_i=g_i/\lambda\). In particular \(b\ne0\) and
\[
\sum_{i:b_i>0}\frac{y_i}{b_i}\leq\frac1\lambda.
\tag{3}
\]

Keep the image \(b\) fixed, and consider the linear program
\[
\min\left\{\sum_{i:b_i>0}\frac{z_i}{b_i}:z\geq0,\quad Mz=b,
\quad z_i=0\text{ whenever }b_i=0\right\}.
\tag{4}
\]
The vector \(y\) is feasible. Restricted to the sublevel of its objective, the feasible set is closed and bounded: only indices with strictly positive \(b_i\) can be nonzero, and each has positive objective coefficient. Thus an optimal \(z\) exists. Among minimizers choose one of smallest support \(S\).

If \(|S|>r\), the columns \(M[:,S]\) are linearly dependent. There is a nonzero vector \(h\) supported on \(S\) with \(Mh=0\). Replace \(h\) by its negative if necessary so that the objective change \(\sum_{i\in S}h_i/b_i\leq0\). Since all displayed coefficients are positive, this sign choice forces at least one strictly negative component of \(h\). Move \(z\) to \(z+th\) with
\[
t=\min_{i:h_i<0}\frac{z_i}{-h_i}>0.
\]
This preserves the constraints and nonnegativity, does not increase the objective, and eliminates at least one positive coordinate without creating any outside \(S\). Optimality then contradicts minimality of the support. Hence \(|S|\leq r\).

Define \(a_i=z_i/b_i\) when \(b_i>0\) and \(a_i=0\) otherwise. Since \(Mz=b\ne0\), \(z\ne0\), so \(\alpha=\sum_i a_i>0\). The identity
\[
\operatorname{diag}(a)Mz=z
\]
holds in every coordinate, including those with \(b_i=0\). Consequently \(g'=a/\alpha\in\Delta_n\) yields
\[
\rho(\operatorname{diag}(g')M)\geq1/\alpha\geq\lambda
\]
by (3)–(4). It is therefore a global maximizer and its support is contained in \(S\). This proof does not assume irreducibility, strict positivity, or a rational optimal eigenvector.

If \(g'\) is supported on \(S\), order its coordinates first. The resulting matrix has block form
\[
\begin{pmatrix}\operatorname{diag}(g'_S)M[S,S]& *\\0&0\end{pmatrix},
\]
whose spectral radius equals its upper-left block's spectral radius. Conversely every simplex vector on \(S\) extends by zero. These two observations give (2).

## 3. Symmetric matrices and sharpness

For symmetric \(M\geq0\),
\[
V(M)=\max_{x\in\Delta_n}x^TMx.
\tag{5}
\]
To see the upper bound, \(\operatorname{diag}(g)M\) and \(\operatorname{diag}(\sqrt g)M\operatorname{diag}(\sqrt g)\) have the same characteristic polynomial by the determinant identity for \(AB\) and \(BA\), valid also for zero coordinates of \(g\). The second matrix is symmetric and nonnegative. Its spectral radius is its largest eigenvalue, attained on a nonnegative unit vector \(u\). Put \(x_i=\sqrt{g_i}u_i\). Cauchy–Schwarz gives \(\sum_i x_i\leq1\). If \(x\ne0\), nonnegativity of its quadratic value permits rescaling \(x\) to have sum one without decreasing that value. If \(x=0\), the value is zero, and the bound holds trivially. This proves one inequality. For the reverse, given simplex \(x\), choose \(g=x\) and \(u_i=\sqrt{x_i}\). The Rayleigh quotient is exactly \(x^TMx\).

For any \(n\geq r\geq1\), partition \([n]\) into \(r\) nonempty classes. Let \(M_{ij}=2\) if \(i,j\) are in different classes and \(M_{ij}=1\) otherwise. Its ordinary rank is \(r\): it is the pullback of \(2J_r-I_r\) by a full-row-rank incidence matrix of the classes; that middle matrix is invertible (eigenvalues (2r-1) and (-1)). With \(s_a=\sum_{i\text{ in class }a}x_i\), one has \(x^TMx=2-\sum_{a=1}^r s_a^2\). The unique class-mass maximizer is \(s_a=1/r\) for each \(a\). By (5), any maximizing \(g\) must be supported on every class: a missing class for \(g\) is also missing from the Rayleigh vector construction of \(x\), and rescaling cannot introduce it. This gives sharpness for all dimensions and ranks, including \(r=1\).

## 4. Exact rank-parameter upper bound

For a rational threshold \(c\), each principal block \(A=M[S,S]\) with \(s=|S|\leq r\) has \(V(A)\geq c\) exactly when the following existential real formula holds:
\[
\begin{gathered}
g\geq0,\quad y\geq0,\quad \mathbf1^Tg=\mathbf1^Ty=1,\quad
\lambda\geq0,\quad\lambda\geq c,\\
g_i\sum_{j=1}^s A_{ij}y_j=\lambda y_i\quad(1\leq i\leq s).
\end{gathered}
\tag{6}
\]
The forward direction selects a Perron vector and normalizes it. Conversely the nonzero vector \(y\) certifies an eigenvalue \(\lambda\geq0\), so the spectral radius is at least \(\lambda\). No requirement that a feasible eigenpair in (6) itself be Perron is needed.

The formula has \(2s+1\) variables, \(O(s)\) degree-at-most-two equations and inequalities. Clearing denominators has bit cost polynomial in the input length. A standard exact decision method for the existential theory of the reals therefore solves this fixed-dimensional instance in \(f(r)\operatorname{poly}(L)\) bit time, where \(L\) is the input bit length; for example J. Renegar, J. Symbolic Computation 13 (1992), 255–299, DOI [10.1016/S0747-7171(10)80003-3](https://doi.org/10.1016/S0747-7171(10)80003-3). Enumerating \(\sum_{s=1}^r\binom ns\leq r n^r\) supports gives an XP algorithm. One may use the same formula with \(\lambda\) free and eliminate the other variables, obtaining a univariate semialgebraic set whose maximum is \(V(A)\). The set is compact: feasible \(\lambda\) is at most the maximal row sum of \(A\) and the simplex variables lie in a compact domain. Exact univariate real algebraic endpoint isolation and comparison across the finitely many supports likewise give the value in XP. The rank-zero zero matrix is separately trivial.

## 5. Parameterized lower bound

We reduce from Multicolored Clique, the standard W[1]-hard parameterized problem in a graph partitioned into \(k\) color classes; one must choose exactly one vertex of each class so that they form a clique. Assume \(k\geq2\). Empty classes or a color pair with no joining edge are immediate NO instances and can be mapped to fixed trivial NO values. Thus assume all the following groups are nonempty.

Create a disjoint index group \(U_a\) of choices of vertices in color \(a\), and for each unordered pair \(a<b\) create a disjoint index group \(E_{ab}\) of choices of edges between those two colors. Let
\[
G=k+\binom{k}{2}
\]
be the number of groups, and let \(x\) range over the simplex indexed by all choices. Assign the original vertices injective positive integer labels \(v(i)\), at most the number of original vertices. Give the choices in each group \(H\) distinct positive integer labels \(\ell_i\), using consecutive integers within that group. An edge choice \(e\in E_{ab}\) has endpoint labels \(v_a(e),v_b(e)\), which are the labels of its original endpoints.

Write \(S=\sum_i x_i\), \(s_H=\sum_{i\in H}x_i\), \(m_{H}=\sum_{i\in H}\ell_i x_i\) and \(u_H=\sum_{i\in H}\ell_i^2 x_i\). Likewise write \(b_a=\sum_{i\in U_a}v(i)x_i\) and \(b_{ab,a}=\sum_{e\in E_{ab}}v_a(e)x_e\), with the analogous \(b_{ab,b}\). Define the homogeneous quadratic
\[
F(x)=\sum_H(s_H-S/G)^2
+\sum_H(s_Hu_H-m_H^2)
+\sum_{a<b}\left[(b_{ab,a}-b_a)^2+(b_{ab,b}-b_b)^2\right].
\tag{7}
\]
All three families of summands are nonnegative for \(x\geq0\). For the second family this follows from
\[
s_Hu_H-m_H^2=\sum_{i<j:\ i,j\in H}(\ell_i-\ell_j)^2x_ix_j.
\tag{8}
\]
The first family vanishes on the simplex exactly when every group has mass \(1/G\). Because the labels within a group are distinct and the mass is positive, the second family then vanishes exactly when each group has selected a single choice with that mass. Finally the third family vanishes exactly when each selected edge's endpoints equal the selected vertex choices in the corresponding two vertex groups (injectivity of the original vertex labels is used here). Hence
\[
\min_{x\in\Delta}F(x)=0\quad\Longleftrightarrow\quad
\text{the input has a multicolored clique}.
\tag{9}
\]
The reverse case has a strictly positive minimum by compactness.

Let \(A\) be the symmetric matrix of the quadratic form \(F(x)=x^TAx\). Its rank is bounded by
\[
\operatorname{rank}A\leq G+3G+2\binom{k}{2}.
\tag{10}
\]
Indeed each first-family square is rank at most one. A product of two linear forms has symmetric matrix of rank at most two; subtracting another linear square raises the bound by at most one. Each consistency square again has rank at most one. These are rank bounds on the actual symmetric coefficient matrix, not on a matrix of Boolean constraints of another formulation.

The matrix \(A\) is rational: its only possible denominators can be cleared by multiplication by \(2G^2\) (the factor two takes care of cross terms). Put \(A'=2G^2 A\), an integer symmetric matrix. Let \(B=1+\max_{ij}|A'_{ij}|\), and set
\[
M=BJ-A'.
\tag{11}
\]
It is symmetric and strictly positive integer-valued. Its rank is at most \(1+4G+2\binom{k}{2}=O(k^2)\). Its dimension is the number of input choices, polynomial in the original graph size, and every entry has polynomially bounded magnitude: the labels are at most the original vertex or edge count, \(G=O(k^2)\), and (7) has \(O(k^2)\) terms. Thus explicit construction of the full matrix takes polynomial time. By (5), (9) and (11),
\[
V(M)=B-2G^2\min_{x\in\Delta}F(x)\leq B;
\qquad
V(M)\geq B\ Longleftrightarrow\ \text{a clique exists}.
\tag{12}
\]
This is a parameterized many-one reduction, establishing W[1]-hardness.

Alternatively take \(C=2B\) and \(M'=J-A'/C\). Every entry is in \((1/2,3/2)\), its ordinary rank has the same upper bound, and the fixed decision threshold is (1). For a preidentified NO instance the one-dimensional matrix \([3/4]\) at threshold (1) works; for the integer version use \([1]\) at threshold (2). The parameter remains bounded in both branches.

### Quantitative separation

Let \(L_0\geq1\) be an integer upper bound for every auxiliary label and original vertex label in (7). If
\[
F(x)\leq\eta=(100 G L_0)^{-2},
\tag{13}
\]
then every group mass satisfies \(s_H\geq1/G-\sqrt\eta\geq1/(2G)\). Choose \(i_H\) attaining \(w_H=\max_{i\in H}x_i\). By (8) and integrality of distinct group labels,
\[
\eta\geq\sum_{i<j\in H}x_ix_j
=\frac{s_H^2-\sum_{i\in H}x_i^2}{2}
\geq \frac{s_H(s_H-w_H)}2.
\]
Thus the mass off the chosen index is at most \(4G\eta\). For any assignment of labels \(a_i\in[1,L_0]\) to the choices of group \(H\),
\[
\left|\sum_{i\in H}a_ix_i-\frac{a_{i_H}}G\right|
\leq L_0\sqrt\eta+4L_0 G\eta.
\tag{14}
\]
Apply (14) to each vertex and edge endpoint label assignment occurring in a consistency square in (7). If a chosen edge endpoint differs from its chosen vertex, the two integer labels differ by at least one, so that square imposes
\[
1/G\leq (1+2L_0)\sqrt\eta+8L_0G\eta
\leq \frac{3}{100G}+\frac{8}{10000GL_0}<1/G,
\]
a contradiction. All the chosen assignments therefore agree, producing a clique. In a NO instance, (13) is impossible; in particular its minimum exceeds \(\eta\). This supplies explicit inverse-polynomial additive separation in the rational rescaling as well, namely \(2G^2\eta/C\). The result excludes an FPT algorithm guaranteed to give absolute additive error strictly less than one third of this precision scale if FPT differs from W[1]. It does not exclude fixed-accuracy approximation schemes or establish approximation hardness at constant error.

## 6. Scope and priority checks

The contribution is the sharp ordinary-rank support theorem for all nonnegative matrices and the rank-parameter exact complexity obstruction, including the structured positive symmetric reduction and the inverse-polynomial gap. No first claim is made for the spectral maximum objective, the Perron eigen-equation reformulation, generic NP-hardness, or symmetric quadratic equivalence. There is no system-specific interpretation.

Primary arXiv2609.14445v2 text inspected through §§III–IV and conclusion; relevant statements above checked directly. Prior ordinary searches included low-rank standard quadratic programming, copositivity parameterized by ordinary rank, Elsner–Hadeler, and Dasaratha–Golub–Shah, and did not find the rank theorem or matching parameterized reduction. The exact legacy Elsner–Hadeler DOI and abstract were retrieved; full article was not independently obtained, so priority concerning older work remains provisional. Direct WRS catalog (12,447 papers, 12,637 versions, 25 December) exact source identifier, Kjellson–Tegling, sparse diagonal uncertainty, and rank quadratic programming simplex returned zero. The five hits for “spectral radius low rank” and “maximizing the spectral radius of a matrix product” are unrelated; the most plausible WRS-P002396 was inspected and addresses Van Name's finite-auxiliary spectral quotient, not (1). Internal Github exact-source search returned no result. Indexed site-scoped Evidence Press, Hexagon, ReductionResearch and LeftToSolve queries found no relevant match; these are not exhaustive direct catalog clearance. No externally reviewed or machine-verified status is claimed.

## 7. Independent mathematical review

Two separate internal cold proof reviews reconstructed the fixed-image support argument, symmetric equivalence and sharp family, fixed-dimension exact algebraic decision, multiclass graph reduction and quantitative gap. Both found the mathematical claims correct as scoped. They did not establish exhaustive novelty; in particular the full legacy Elsner–Hadeler article remains unexamined.

- Director independent cold audit: `Kjellson-Tegling-Abstract-Spectral-Radius-Rank-Director-Independent-Cold-Audit-20261225.md` (1912 bytes).
- Recovery4 independent cold audit: `Kjellson-Tegling-Abstract-Spectral-Radius-Sparse-Support-Independent-Recovery4-Cold-Audit-20261225.md` (6324 bytes; SHA-256 `20392b0e1ad573cd4b89036b35b719252857510dcc8729912129376eea2d002a`).

No machine verification, human peer review, or application-specific claim is made.
