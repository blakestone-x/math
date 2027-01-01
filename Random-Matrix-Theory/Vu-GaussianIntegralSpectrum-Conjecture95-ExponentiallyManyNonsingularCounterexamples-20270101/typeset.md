# Exponentially many nonsingular integral-spectrum sign matrices: a counterexample to Vu's Conjecture 9.5

Blake Stone — January 1, 2027

## Abstract

Van Vu's 2020 survey conjectures that the probability that every eigenvalue of an iid \(n\times n\) random sign matrix is a Gaussian integer is \(2^{-(1+o(1))n^2}\). We disprove that conjecture by constructing at least \(2^{(1/2-o(1))n^2}\) distinct **nonsingular** sign matrices with a common real integral spectrum, for every sufficiently large \(n\). The construction uses an invariant subspace of block-constant vectors, on which the matrix is upper triangular, while its induced action on the quotient is lower triangular. Their diagonal blocks have explicit nonzero integer eigenvalues; the unrestricted off-diagonal signs provide the entropy. A second family has exactly \(2^{\binom n2}\) sign matrices with the same characteristic polynomial: \(z^n\) for even \(n\), and \(z^{n-1}(z-1)\) for odd \(n\). Thus the conjectured exponential-rate constant \(1\) is at least twice the maximum possible constant. Both constructions are elementary and unconditional, independent of recent random-matrix singularity estimates. We do not assert the actual probability rate or any result for symmetric sign matrices.

## 1. Source statement and principal result

Let \(M_n\) denote a real \(n\times n\) matrix whose \(n^2\) entries are independent, uniformly distributed on \(\{-1,1\}\). This is exactly the model defined on printed page 1 of Vu's *Recent progress in combinatorial random matrix theory* [V]. Conjecture 9.5 on printed page 15 of its May 6, 2020 arXiv version states that the probability that every eigenvalue of \(M_n\) is a Gaussian integer is
\[
 2^{-(1+o(1))n^2}.
\]
Here Gaussian integers mean \(\mathbb Z[i]\); in particular ordinary real integers qualify. It is the **nonsymmetric** iid sign matrix \(M_n\), not the real Gaussian matrix, nor the separate symmetric ensemble \(M_n^{\rm sym}\) in Conjecture 9.4.

**Theorem 1.** For every sufficiently large \(n\) there exists a multiset \(\Lambda_n\) of \(n\) nonzero ordinary integers such that the number of \(n\times n\) sign matrices with eigenvalue multiset exactly \(\Lambda_n\) is at least
\[
 2^{n^2/2-O(n^{3/2}\sqrt{\log(n+1)})}.
 \tag{1}
\]
In particular
\[
 \Pr\bigl(M_n\text{ is nonsingular and }
                  \operatorname{spec}(M_n)\subseteq\mathbb Z\bigr)
 \ge 2^{-n^2/2-O(n^{3/2}\sqrt{\log(n+1)})}.
 \tag{2}
\]
Consequently the limsup of \(-n^{-2}\log_2\Pr(\operatorname{spec}(M_n)\subseteq\mathbb Z[i])\) is at most \(1/2\). This contradicts Conjecture 9.5's limit \(1\), even on the nonsingular subensemble.

**Theorem 2.** For every \(n\ge2\), at least \(2^{\binom n2}\) distinct sign matrices share the characteristic polynomial
\[
 p_n(z)=
 \begin{cases}
 z^n,&n\text{ even},\\
 z^{n-1}(z-1),&n\text{ odd}.
 \end{cases}
 \tag{3}
\]
For even \(n\) these matrices are nilpotent. In particular the unrestricted probability in Conjecture 9.5 is at least \(2^{-n(n+1)/2}\) for every \(n\ge2\).

Theorem 2 is a slightly sharper finite lower bound if zero eigenvalues are permitted. Theorem 1 shows why the refutation cannot be dismissed merely as an exceptional singular family.

## 2. Block-constant invariant subspace

Partition the coordinate set into \(m\) nonempty ordered groups with sizes \(g_1,\ldots,g_m\). Write a matrix \(A\) in rectangular blocks \(A_{ij}\) of size \(g_i\times g_j\). In this section assume each block has **constant row sum**, where the row sum is allowed to depend on the block. Let that sum be \(c_{ij}\).

For each group \(i\), let \(\mathbf1_i\) denote its all-ones vector, embedded in the ambient space \(\mathbb R^n\), and put
\[
 V=\operatorname{span}(\mathbf1_1,\ldots,\mathbf1_m).
\]
The constant-row-sum condition gives
\[
 A\mathbf1_j=\sum_i c_{ij}\mathbf1_i.
\]
Thus \(V\) is invariant and the matrix of \(A|_V\) in this basis is \(C=(c_{ij})\).

The quotient \(\mathbb R^n/V\) is canonically the direct sum of the spaces \(Q_i=\mathbb R^{g_i}/\mathbb R\mathbf1\). The induced block map \(\bar A_{ij}:Q_j\to Q_i\) is well-defined by the same row-sum condition. In particular if \(A_{ij}\) has all rows identical, its entire image lies in \(\mathbb R\mathbf1\) and its quotient map is zero.

Choose any basis of \(V\) and extend it to an ambient basis (for example by choosing a basis in each group quotient and lifting). The ambient operator is block upper triangular with diagonal blocks \(C\) and the quotient operator \(\bar A\). Hence
\[
 \det(zI_n-A)=\det(zI_m-C)\det(zI_{n-m}-\bar A).
 \tag{4}
\]
This exact identity needs neither orthogonality, symmetry nor diagonalizability.

We exploit it by imposing the following opposite triangular orientations:
- for \(i<j\), the rectangular block \(A_{ij}\) has identical rows, so its quotient map vanishes, while its constant row sum is unrestricted;
- for \(i>j\), every row of \(A_{ij}\) has sum zero, so \(c_{ij}=0\), while its quotient map is unrestricted.

These conditions make \(C\) upper triangular and \(\bar A\) block lower triangular in the ordered group quotients. Thus all eigenvalues are determined by the original diagonal blocks alone, regardless of the selected off-diagonal signs. (4) is the precise mechanism: the upper- and lower-triangular quotient parts do not interact in the characteristic polynomial.

An upper block \(A_{ij}\) has exactly \(2^{g_j}\) choices of its common sign row. A lower block \(A_{ij}\), when \(g_j\) is even, has exactly \(\binom{g_j}{g_j/2}^{g_i}\) choices, since every row may independently be any balanced sign row. This is the only parity restriction on the construction: a group of odd size, if any, may be placed last, where no lower block has that group's column index.

## 3. Nonsingular family

Choose an even positive integer \(g\ge4\) with \(g=o(n)\), and set \(s=\lfloor n/g\rfloor-1\). Use \(s\) initial groups of size \(g\) and a final group of size
\[
 g_{s+1}=n-sg\in[g,2g).
\]
All nonfinal groups have even size. The final size may be even or odd. For every group \(i\), prescribe
\[
 A_{ii}=J_{g_i}-2I_{g_i},
 \tag{5}
\]
where \(J_k\) is the all-ones matrix. This is a sign matrix with diagonal \(-1\) and off-diagonal \(1\). On the constant line it acts by \(g_i-2\), and on the quotient by \(-2I\), since \(J_{g_i}\) has image in the constant line. Each \(g_i\ge4\), so both of these numbers are nonzero integers.

Choose every upper and lower block independently exactly as in Section 2. Lower choices exist because all their column groups have even size. By the invariant decomposition (4),
\[
 \det(zI_n-A)=(z+2)^{n-(s+1)}
                     \prod_{i=1}^{s+1}(z-(g_i-2)).
 \tag{6}
\]
This characteristic polynomial is fixed across the entire family. Its roots are all real, integral and nonzero. For example the determinant of each matrix is exactly
\[
 (-2)^{n-(s+1)}\prod_{i=1}^{s+1}(g_i-2)\ne0 .
\]
No cancellation of the off-diagonal block choices is being counted: their sign entries themselves specify the matrix, so two distinct choices produce distinct matrices.

To lower-bound the number of matrices, count only choices among the first \(s\) groups and fix some allowed choices in blocks involving the final group. For each unordered pair of distinct initial groups, the upper block contributes \(2^g\) choices, and the lower block \(\binom{g}{g/2}^{g}\) choices. Thus the family size is at least
\[
 \bigl(2^g\binom{g}{g/2}^{g}\bigr)^{\binom s2}.
 \tag{7}
\]
The central binomial coefficient is the largest of the \(g+1\) binomial coefficients summing to \(2^g\), so
\[
 \log_2\binom{g}{g/2}\ge g-\log_2(g+1).
\]
Taking binary logs in (7) gives
\[
 \begin{aligned}
 \log_2 |\mathcal F_n|
 &\ge \binom s2\,\bigl(g+g^2-g\log_2(g+1)\bigr)\\
 &\ge \frac{n^2}{2}-O\left(ng+\frac{n^2\log(g+1)}g\right).
 \end{aligned}
 \tag{8}
\]
Indeed \(n-2g<sg\le n-g\), so \(\binom s2g^2=((sg)^2-sg^2)/2=n^2/2-O(ng)\); the negative term is at most \(n^2\log_2(g+1)/(2g)\), and the extra positive \(g\) term can be dropped.

Taking
\[
 g=2\left\lfloor \frac{\sqrt{n\log(n+1)}}{2}\right\rfloor
\]
for sufficiently large \(n\) gives an even \(g\ge4\) with \(g=o(n)\) and both errors in (8) of order \(n^{3/2}\sqrt{\log(n+1)}\). This proves (1). Since each sign matrix has probability exactly \(2^{-n^2}\), it proves (2) as well.

For comparison, taking a fixed even size \(g\ge4\) and \(n=gm\) gives the exact explicit count
\[
 \left[2^{g}\binom g{g/2}^{g}\right]^{\binom m2}
\]
and fixed spectrum \(g-2\) repeated \(m\) times and \(-2\) repeated \(n-m\) times. Letting \(g\) grow is what brings the lower-bound exponent arbitrarily close to \(n^2/2\). The all-\(n\) proof above avoids any reliance on a subsequence.

## 4. Exact half-dimensional singular families

Let \(n=2m\). Use \(m\) groups of size 2. Choose each diagonal block independently to have the form
\[
 \begin{pmatrix}a_i&-a_i\\a_i&-a_i\end{pmatrix},
 \qquad a_i\in\{-1,1\}.
 \tag{9}
\]
Both its constant-line action and its quotient action vanish. The upper blocks have identical rows and each has \(2^2=4\) choices; the lower blocks have independent zero-sum rows and also have \(2^2=4\) choices. The invariant-subspace proof (4) gives \(\det(zI-A)=z^{2m}\), since the two respective diagonal operators are strictly upper and strictly lower triangular. Cayley–Hamilton makes the full \(A\) nilpotent (its nilpotency index need not be two).

The count is
\[
 2^m\,4^{m(m-1)}=2^{2m^2-m}=2^{\binom{2m}2}.
 \tag{10}
\]
For \(n=2m+1\) use the same \(m\) size-two groups, then add one size-one final group with diagonal entry \(+1\). Each upper block from an initial group to the last (size \(2\times1\)) has identical rows, hence two choices. Each corresponding lower block (size \(1\times2\)) has one balanced row, hence two choices. The last quotient space is zero-dimensional. The characteristic polynomial becomes \(z^{2m}(z-1)\), and the count is
\[
 2^m\,4^{m(m-1)}\,4^m
   =2^{2m^2+m}=2^{\binom{2m+1}2}.
 \tag{11}
\]
This proves (3), with no parity exception. In the odd case, the matrix is singular for \(m\ge1\). If one permits \(-1\) for the last diagonal sign instead, one gets an additional disjoint family with the same number of matrices and characteristic polynomial \(z^{n-1}(z+1)\).

A still simpler special case for even \(n\) is \(B\otimes \begin{pmatrix}1&-1\\1&-1\end{pmatrix}\), with any sign matrix \(B\) of size \(n/2\). The tensor factor squares to zero, so every such matrix squares to zero, providing \(2^{n^2/4}\) matrices. We mention it because it also directly disproves the conjectured rate; (10) gives a much larger family by permitting independent upper and lower triangular induced operators.

## 5. Reproducible exact diagnostic

The companion `VuIntegralSpectrumExactDiagnostic.py` constructs randomly selected members of the displayed families using a fixed pseudorandom seed, then computes their characteristic polynomials exactly over the integers using the traces of matrix powers and Newton's identities. It tests the size-two nilpotent/singleton constructions in every dimension 2 through 14, and the nonsingular constructions for six group profiles (including odd final size). The exact replay reports `PASS 228 exact integer characteristic-polynomial checks`. No floating-point diagonalization or approximate eigenvalue comparison is involved. These finite checks are supplementary to, not a replacement for, the invariant-subspace proof.

## 6. Scope and source comparison

The examples are completely nonsymmetric sign matrices. In Theorem 1 their determinant is nonzero and every root is a real integer. They satisfy Vu's actual Gaussian-integer-spectrum event even without using nonreal integer roots. They do not imply that almost all matrices have integral spectrum, and (1)–(3) are lower bounds, not an upper bound matching the new exponent. In particular the exact limiting rate, if it exists, remains undetermined by this paper. We also do not claim that the symmetric integral-spectrum Conjecture 9.4 fails; the independent opposite triangular choices used here are incompatible with imposing symmetry.

[V] Van H. Vu, *Recent progress in combinatorial random matrix theory*, Probability Surveys **18** (2021), 179–200, arXiv:2005.02797v1 (May 6, 2020), https://arxiv.org/pdf/2005.02797 . Actual pp.1 and 15 define the iid sign matrix and state Conjecture 9.5, respectively (published pp.179 and 193). The adjacent Conjecture 9.4 is explicitly about the symmetric matrix and is different.

[ACBS] O. Ahmadi, N. Alon, I. F. Blake and I. E. Shparlinski, *Graphs with integral spectrum*, Linear Algebra and its Applications **430** (2009), 547–552. This concerns symmetric adjacency matrices and is an antecedent credited by Vu. [V] also credits Costello and Williams for stronger upper bounds on the symmetric integral-spectrum problem; none of our constructions contradict those bounds.

The block-constant invariant-subspace principle (sometimes expressed in terms of equitable partitions) and the characteristic-polynomial factorization for an invariant subspace are classical. The contribution here is the particular opposite-triangular sign-block construction and its entropy count as a direct counterexample to the stated nonsymmetric random-sign conjecture. Direct targeted searches on the exact Gaussian integral spectrum conjecture, on nilpotent sign matrices and on nonsymmetric integer-spectrum random sign matrices found no matching counterexample. The WRS 14,045-record and AIRR 5,021-record raw indices likewise have no matching title or abstract for the exact conjecture, its source ID or the construction's key phrases. The public repository's relevant untruncated category trees (Random-Matrices, Random-Matrix-Theory, Probability, Linear-Algebra, Numerical-Analysis, Numerical-Linear-Algebra, Combinatorics and Algebraic-Combinatorics) likewise contain no matching earlier title; the official OpenAI math catalogue supplies no exact integral-spectrum or nilpotent-sign title hit. This bounded comparison is not a proof of bibliographic priority.
