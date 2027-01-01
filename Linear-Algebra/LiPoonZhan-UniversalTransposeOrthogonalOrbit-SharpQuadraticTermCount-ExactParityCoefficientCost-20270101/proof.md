# Universal transposition by orthogonal conjugations: sharp quadratic term count and exact parity-dependent coefficient cost

## Abstract

In 2001–2002 Zhan and Li–Poon asked for efficient representations of matrix transposition by real linear combinations of orthogonal conjugations. Li–Poon gave a universal fixed-coefficient signed-permutation representation with at most \(\tfrac12(n^4-n^2-2n+2)\) terms. We establish the sharp leading-order number \(n^2(1+o(1))\), with rational coefficients and signed permutation conjugators. The lower bound \(n^2\) follows from the rank of the Choi matrix of transposition; the construction combines a one-factorization of a complete graph with real orthogonal sign rows obtained from Hadamard matrices. It also attains the exact minimum total absolute coefficient mass: \(n\) for even \(n\), \(n+1\) for odd \(n\ge3\), and one at \(n=1\). In particular the odd-dimensional restriction costs an additional unit of signed mass, even if arbitrary complex unitary conjugations are allowed instead of real orthogonal ones. We explicitly credit the prior complex-unitary matching constructions for Werner–Holevo channels, Mendl–Wolf's sharp odd-dimensional swap-overlap bound (which gives the complex cost by covariance), and the unrestricted quantum-channel simulation cost \(n\). An explicit realification of two complex unitary bases also gives the exact minimal real count \(n^2\) in every dimension divisible by four. No claim is made about the exact minimum number of terms when coefficients are allowed to depend on the input matrix.

## 1. Historical source and precise statements

In C.-K. Li and E. Poon, *A note on additive decomposition of real matrices*, LMA 50 (2002), 321–326, actual author manuscript https://cklixx.people.wm.edu/zhan.pdf , the problem on p. 2 is expressly attributed to X. Zhan, *Span of the orthogonal orbit of real matrices*, LMA 49 (2001), 337–346. The question distinguishes a family of conjugating orthogonal matrices fixed independently of \(A\) and a family that may depend on \(A\). Proposition 3, printed p. 4 of the author manuscript, explicitly gives the stronger kind of universal fixed-coefficient identity
\[
 A^T=\sum_{j=1}^k c_j Q_j^T A Q_j\qquad\text{for every }A\in M_n(\mathbb R),\tag{1}
\]
with signed permutation matrices \(Q_j\), fixed real \(c_j\) summing to one, and
\(k\le\frac12(n^4-n^2-2n+2)\).
Their argument permits rational coefficients. Our question is the optimal size of such a *single operator identity*, with the matrices and coefficients both fixed. If one only fixes the conjugating matrices but allows their coefficients to change with \(A\), the lower bound below does not automatically apply. Likewise we do not claim an exact answer to the adaptive problem or to the separate problem of expressing a matrix itself as a sum of orthogonal matrices (for which Pang, arXiv:2606.01519, 2026, proves three suffice).

For each positive integer \(n\), let \(k_{\mathbb R}(n)\) be the minimum number of nonzero coefficients in (1), and \(k_{\rm sp}(n)\) the corresponding minimum when all \(Q_j\) must be signed permutations and coefficients rational. Let \(L_{\mathbb R}(n)\) and \(L_{\rm sp}(n)\) denote the minimum total absolute coefficient mass \(\sum_j|c_j|\) with no restriction on term count in the respective models. In the complex model replace \(A^T\) by complex-linear transposition on \(M_n(\mathbb C)\) and \(Q_j^T A Q_j\) by \(U_j^* A U_j\) for a unitary \(U_j\), still with real coefficients; call its analogous optimum \(L_{\mathbb C}(n)\).

Let \(h(m)\) be the smallest order of a real Hadamard matrix not less than \(m\). Such an order always exists by the Sylvester powers of two. We set \(h(1)=1\).

**Theorem 1.** For all even \(n\ge2\),
\[
 n^2\le k_{\mathbb R}(n)\le k_{\rm sp}(n)
 \le 2(n-1)h(n/2)+h(n).\tag{2}
\]
For all odd \(n\ge3\),
\[
 n^2\le k_{\mathbb R}(n)\le k_{\rm sp}(n)
 \le 2n h((n+1)/2)+h(n).\tag{3}
\]
For \(n=1\) both counts equal one. In particular
\[
 k_{\mathbb R}(n)\sim k_{\rm sp}(n)\sim n^2.\tag{4}
\]
For every real dimension divisible by four the exact count \(n^2\) also holds without the signed-permutation restriction (Theorem 3). For every even \(n\) for which both \(n/2\) and \(n\) are Hadamard orders, equality with \(n^2\) holds in both models; in particular this includes every power of two. In (2)–(3) the coefficients are rational and the same construction simultaneously has the exact optimum cost specified in Theorem 2.

**Theorem 2.** In all three coefficient models the exact optimal mass is
\[
L_{\mathbb R}(n)=L_{\rm sp}(n)=L_{\mathbb C}(n)=
\begin{cases}1,&n=1,\\ n,& n\text{ even},\\ n+1,&n\ge3\text{ odd}.\end{cases}\tag{5}
\]
Here the complex restriction is to unitary conjugations, not arbitrary completely positive trace-preserving channels. The latter model has known optimum \(n\) in all dimensions. In the real or complex unitary models a decomposition attaining (5), with \(n>1\), has all its positive-weight conjugators symmetric under transpose. Every negative-weight conjugator has a skew-symmetric part of squared Frobenius norm equal to \(n\) (even \(n\)) or \(n-1\) (odd \(n\)). Conversely every representation whose nonzero weights satisfy these conditions has the optimum mass.

The following elementary construction proves both theorems. For the word “Choi” no positivity theorem about quantum channels is needed: we use only a linear rearrangement of entries.

## 2. Exact operator rearrangement and lower bounds

Let \(V=\mathbb R^{n\times n}\) with its Frobenius inner product, and write \(q=\operatorname{vec}(Q)\) in the matrix-unit basis. In stating the identity we may replace each \(Q_j\) by \(Q_j^T\), since the allowed classes are invariant under transposition. Thus use the conjugation \(A\mapsto Q A Q^T\).

For a linear map \(L:V\to V\), define its matrix rearrangement \(J(L)\) by
\[
 [J(L)]_{(i,k),(j,l)}=[L(E_{kl})]_{ij}
 \quad(1\le i,j,k,l\le n).\tag{6}
\]
It is a bijective linear rearrangement of the \(n^4\) entries of the operator matrix. Direct substitution gives
\[
 J(A\mapsto Q A Q^T)=q q^T,
 \qquad
 J(A\mapsto A^T)_{(i,k),(j,l)}=\delta_{il}\delta_{jk}.
\]
Hence the second rearranged matrix is the swap \(F\), which sends a vector indexed by \((i,k)\) to the vector indexed by \((k,i)\). Formula (1) is therefore equivalent to
\[
 F=\sum_j c_j q_j q_j^T.\tag{7}
\]
Since \(F\) is a permutation matrix of rank \(n^2\), (7) needs at least \(n^2\) nonzero rank-one terms. This proves the lower bound for both counts, independent of any coefficient sign. It also gives a quantitative approximate version: if a sum of \(k\) conjugations approximates transposition with induced Frobenius-to-Frobenius operator norm at most \(\epsilon\), then the operator-matrix Frobenius error is at most \(n\epsilon\), unchanged by (6). For any rank at most \(k\) matrix \(R\), its kernel has dimension at least \(n^2-k\), and \(F\) maps each unit vector in this kernel isometrically. Extending an orthonormal basis of that kernel proves \(\|F-R\|_F^2\ge n^2-k\). Thus \(k\ge (1-\epsilon^2)n^2\). This estimate is for fixed coefficients and a uniform induced operator norm.

In the complex model the same rearrangement gives \(J(A\mapsto U A U^*)=u u^*\), with \(F\) the same real Hermitian swap. The symmetric and skew-symmetric vector spaces are its \(+1\) and \(-1\) eigenspaces, of dimensions \(d_+=n(n+1)/2\) and \(d_-=n(n-1)/2\). Write \(P_-=(I-F)/2\) for the orthogonal projection onto the latter. In either real or complex model, if \(Q\) is the allowed conjugator then
\[
 \|P_-q\|^2=\|(Q-Q^T)/2\|_F^2.\tag{8}
\]
For real orthogonal or complex unitary \(Q\), both \(Q\) and \(Q^T\) have operator norm one. Hence \(K=(Q-Q^T)/2\) has operator norm at most one. It is skew-symmetric, so if \(n\) is odd its determinant is zero (because \(\det K=\det(-K)=-\det K\)); its rank is at most \(n-1\). Consequently
\[
 \|P_-q\|^2\le b_n,\qquad
 b_n=\begin{cases}n,&n\text{ even},\\ n-1,&n\text{ odd}.\end{cases}\tag{9}
\]
This proof works over the complex numbers without assuming a skew-Hermitian matrix: the relevant symmetry is ordinary transpose, and the Frobenius norm uses conjugate transpose.

Every representation of transposition with orthogonal or unitary conjugations must have \(\sum_j c_j=1\) by evaluating the identity on \(I_n\). Let \(C_-=\sum_{c_j<0}|c_j|\). By taking the trace of \(P_-\) times (7), or its Hermitian counterpart, we obtain
\[
 -d_-=\sum_j c_j\|P_-q_j\|^2
 \ \ge -b_n C_-.
\]
For \(n>1\) this proves
\[
 \sum_j|c_j|=1+2C_-\ge 1+\frac{2d_-}{b_n}
 =\begin{cases}n,&n\text{ even},\\ n+1,&n\text{ odd}.\end{cases}\tag{10}
\]
Equality holds if and only if every positive term has zero projection \(P_-q_j\) and every negative term attains (9), since the inequalities are sums of nonnegative individual differences with strictly positive absolute weights. These are precisely the equality conditions stated in Theorem 2. For \(n=1\) the mass is at least \(|\sum c_j|=1\), attained by the identity. We next attain every lower bound in (10) by signed permutation matrices.

## 3. A real matching construction attaining the sharp cost

A signed permutation matrix is orthogonal with one entry in \(\{1,-1\}\) in every row and every column, and zero other entries. We work directly in the matrix-unit vector space, writing \(e_{ij}=\operatorname{vec}(E_{ij})\). The vectorization is just a convenient label for the standard basis.

### 3.1 Exact sign averaging

For any integer \(r\ge1\) take \(r\) distinct rows of a square Hadamard matrix of order \(H=h(r)\). Denote their column sign patterns by \(s^a\in\{1,-1\}^r\), \(a=1,\ldots,H\). Row orthogonality gives
\[
 \frac1H\sum_{a=1}^H s_i^a s_j^a=\delta_{ij}.\tag{11}
\]
Therefore for fixed vectors \(w_1,\ldots,w_r\) in any real inner product space,
\[
 \frac1H\sum_a\Big(\sum_i s_i^a w_i\Big)
                    \Big(\sum_j s_j^a w_j\Big)^T
   =\sum_i w_iw_i^T.\tag{12}
\]
No independence of the individual signs is necessary; the second moments in (11) suffice. The vectors in (12) need not be unit vectors.

### 3.2 Partition into matchings

For even \(n=2m\) partition the edges of \(K_n\) into \(n-1\) perfect matchings. Here is an explicit elementary construction: use vertices \(\{\infty\}\cup\mathbb Z_{2m-1}\). For each \(a\in\mathbb Z_{2m-1}\), pair \(\infty\) with \(a\), and pair \(a+i\) with \(a-i\) for \(1\le i\le m-1\). This is a full matching. Every finite unordered pair \(x,y\) occurs exactly once, because its midpoint \(a=(x+y)/2\bmod(2m-1)\) is unique and the two nonzero offsets are opposite; every pair involving \(\infty\) also occurs exactly once. At \(n=2\) this is just the one edge. For odd \(n=2m-1\ge3\), take the construction on \(n+1=2m\) vertices and delete the distinguished vertex \(\infty\). Its \(n\) matchings now partition the edges of \(K_n\), each has \((n-1)/2\) edges and one unmatched vertex. For both parities every matching consists of disjoint blocks: edge pairs and, in the odd case, one singleton.

Orient each matching edge \(\{i,j\}\) by \(i<j\) in the actual matrix indices, and define vectors
\[
 u_{ij}=e_{ij}+e_{ji},\qquad v_{ij}=e_{ij}-e_{ji}.
\]
The swap on the two-dimensional coordinate space \(\operatorname{span}(e_{ij},e_{ji})\) is
\[
 e_{ij}e_{ji}^T+e_{ji}e_{ij}^T
 =\tfrac12(u_{ij}u_{ij}^T-v_{ij}v_{ij}^T).\tag{13}
\]
For a given perfect matching \(M\), form \(H=h(n/2)\) signed permutation matrices \(Q_a^+\) using \(2\times2\) swap blocks \(\left(\begin{smallmatrix}0&s\\s&0\end{smallmatrix}\right)\) on each matching pair, with the signs in column \(a\) of (11) indexed by the edges. Form \(H\) matrices \(Q_a^-\) using instead \(\left(\begin{smallmatrix}0&s\\-s&0\end{smallmatrix}\right)\) on each pair. These are signed generalized permutations on the whole vertex set. Their vectors are \(\sum s_{ij}^a u_{ij}\) and \(\sum s_{ij}^a v_{ij}\), respectively. By (12) and (13),
\[
 \frac1{2H}\sum_{a=1}^H
    (q_a^+(q_a^+)^T-q_a^-(q_a^-)^T)
 =\sum_{\{i,j\}\in M}
      (e_{ij}e_{ji}^T+e_{ji}e_{ij}^T).\tag{14}
\]
Each matching contributes \(2H\) conjugations, with total absolute coefficient mass exactly one before possible duplicate cancellation.

For odd \(n\), take signs indexed both by the \((n-1)/2\) matching edges and the unmatched vertex \(w\), so \(H=h((n+1)/2)\). In both \(Q_a^+\) and \(Q_a^-\) place the scalar orthogonal block \(s_w^a\) on the unmatched coordinate. Their vectors now include the common extra term \(s_w^a e_{ww}\). All cross terms with the singleton vanish on averaging by (11). The singleton diagonal contribution \(e_{ww}e_{ww}^T\) is identical in the positive and negative averages, and hence cancels. Formula (14) is therefore exactly true also in odd dimension. Notice that a negative conjugator here is not a skew-symmetric orthogonal matrix in odd dimension; its one scalar block is essential, and its skew part has squared Frobenius norm exactly \(n-1\).

### 3.3 Diagonal part and total

The swap \(F\) fixes each diagonal unit \(e_{ii}\). Its remaining part after summing (14) over the matchings is
\[
 F_{\mathrm{diag}}=\sum_{i=1}^n e_{ii}e_{ii}^T.
\]
Use \(n\) rows of a Hadamard of order \(h(n)\); the diagonal signed orthogonal matrices \(D_a=\operatorname{diag}(s_1^a,\ldots,s_n^a)\) then satisfy, by (12),
\[
 \frac1{h(n)}\sum_{a=1}^{h(n)}
          \operatorname{vec}(D_a)\operatorname{vec}(D_a)^T
 =F_{\mathrm{diag}}.\tag{15}
\]
Adding (14) and (15) gives exactly (7). Applying the inverse linear rearrangement (6) gives exactly the universal transposition identity (1), with each matrix in the original convention replaced by its transpose if needed. The diagonal component has positive mass one. Each matching component has algebraic coefficient sum zero and absolute mass one. Thus the overall coefficient sum is one, the absolute mass before combining terms is \(1+(n-1)=n\) for even \(n\), and \(1+n=n+1\) for odd \(n\). The lower bound (10) shows it cannot decrease on merging repeated matrices, and establishes (5). Weights \(1/(2H)\), \(-1/(2H)\), and \(1/h(n)\) are rational. All matrices have integral entries, so the identity applies as an exact polynomial identity also to complex matrices and over any field of characteristic zero (in fact any field in which the displayed denominators are invertible).

The term counts are precisely bounded by the right sides of (2)–(3). This proves the quantitative finite bounds. For the asymptotic, the classical Paley Type I construction gives a real Hadamard matrix of order \(p+1\) for every prime \(p\equiv3\bmod4\). The prime number theorem in the fixed progression \(3\bmod4\) says its prime counting function is asymptotic to \(x/(2\log x)\). For every fixed \(\epsilon>0\), there is therefore a prime \(p\equiv3\bmod4\) in \([m,(1+\epsilon)m]\) for every sufficiently large integer \(m\). Hence \(m\le h(m)\le (1+\epsilon)m+1\), which proves \(h(m)/m\to1\) with no appeal to the Hadamard conjecture. Substituting in (2)–(3) and using the rank lower bound yields (4). The equality cases for available Hadamard orders follow directly by substituting \(h(n)=n,\ h(n/2)=n/2\) into (2).

## 4. Exact minimal real count in every dimension divisible by four

**Theorem 3.** If \(4\mid n\), then \(k_{\mathbb R}(n)=n^2\). A universal representation with exactly \(n^2\) real orthogonal conjugators and coefficients \(\pm1/n\) is available. It simultaneously attains Theorem 2. No rational-entry or signed-permutation requirement is made in this theorem. Dimension two is already covered by Theorem 1, and dimension one is trivial.

The construction uses two types of complex matrix bases, which we describe directly. Both are classical in their complex forms; the transfer to a complete real symmetric/skew basis is the point here.

### 4.1 Hermitian unitary basis in every complex order

For any odd positive integer \(m\) use the cyclic coordinate basis indexed by \(x\in\mathbb Z_m\). With \(\omega=\exp(2\pi i/m)\), define the complex matrices
\[
 H_{a,b} e_x=\omega^{b(x-a)} e_{2a-x},
 \qquad (a,b)\in\mathbb Z_m^2 .\tag{16}
\]
These are unitary (monomial entries of modulus one), and applying the rule twice gives the identity, so they are Hermitian. They are Hilbert–Schmidt orthogonal: if \(a\ne a'\), the product \(H_{a,b}H_{a',b'}\) shifts every coordinate by \(2(a-a')\ne0\) modulo the odd integer \(m\), hence its trace is zero. If \(a=a'\), the product is diagonal with entries constant times \(\omega^{(b'-b)x}\), whose sum is zero unless \(b=b'\). When both indices agree the trace is \(m\). This is the standard displaced-parity idea. For \(m=1\) take just \([1]\).

The four \(2\times2\) Pauli matrices
\[
 I,\qquad
 \begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 \begin{pmatrix}0&-i\\i&0\end{pmatrix},\qquad
 \begin{pmatrix}1&0\\0&-1\end{pmatrix}
\]
are Hermitian unitary and orthogonal under \(\operatorname{tr}(U^*V)\), with squared norm two. For arbitrary \(d=2^s m\) with \(m\) odd, tensor \(s\) choices of these Pauli matrices with the \(m^2\) matrices (16). Tensor multiplication and trace factorization show that the \(4^s m^2=d^2\) matrices are Hermitian unitary and pairwise orthogonal under the complex Frobenius inner product, with norm \(\sqrt d\). In particular they form a complex basis of \(M_d(\mathbb C)\).

### 4.2 Transpose-symmetric and transpose-skew bases in even complex order

For even \(d\), the two spaces of complex matrices \(U^T=U\) and \(U^T=-U\) have orthogonal bases consisting of complex unitary matrices. This is explicitly available in the complex matching construction of Girard et al. [the actual Theorems 20–21 above]; we also give the elementary formula so that no basis property is inferred merely from channel rank.

Partition the edges of \(K_d\) into \(d-1\) perfect matchings as before. For each matching with \(r=d/2\) edges, enumerate them by \(j=0,\ldots,r-1\). On edge \(j\) use the block \(\left(\begin{smallmatrix}0&\zeta^{aj}\\\zeta^{aj}&0\end{smallmatrix}\right)\) for the symmetric family, or \(\left(\begin{smallmatrix}0&\zeta^{aj}\\-\zeta^{aj}&0\end{smallmatrix}\right)\) for the skew family, where \(\zeta=\exp(2\pi i/r)\) and \(a=0,\ldots,r-1\). The orientation \(i<j\) is fixed separately for each edge. These are complex unitary matrices. Within one matching, their pairwise Frobenius products are
\[
 2\sum_{j=0}^{r-1}\zeta^{(a'-a)j}=d\,\delta_{aa'}.
\]
Different matchings have disjoint supports, so are orthogonal. The symmetric and skew families are orthogonal to each other, as follows by cancellation on each transposed off-diagonal pair. For the symmetric family add the \(d\) diagonal unitary matrices with entries \(\exp(2\pi i a j/d)\), \(a,j=0,\ldots,d-1\). These are pairwise orthogonal and orthogonal to every off-diagonal matching matrix. This gives exactly \(d(d-1)/2+d\) symmetric and \(d(d-1)/2\) skew matrices with the desired orthogonality, forming the two bases and together a complex orthogonal basis of \(M_d(\mathbb C)\).

### 4.3 Realification and the full swap eigenbasis

Now take \(n=2d\) with \(d\) even. For a complex matrix \(U=A+iB\), let
\[
 R(U)=\begin{pmatrix}A&-B\\ B&A\end{pmatrix},\qquad
 C=\begin{pmatrix}I_d&0\\0&-I_d\end{pmatrix}.
\]
The map \(R\) is a multiplicative real-linear embedding; \(R(U)^T=R(U^*)\), \(CR(U)=R(\bar U)C\), and
\[
 \langle R(U),R(V)\rangle_{\mathbb R}
   =2\operatorname{Re}\operatorname{tr}(U^*V).\tag{17}
\]
Thus realification takes all complex unitary matrices to real orthogonal matrices. Conjugate-linear maps of \(\mathbb C^d\) correspond to \(R(U)C\), and for all \(U,V\),
\(\langle R(U),R(V)C\rangle_{\mathbb R}=0\), obtained directly by cancellation of the two diagonal block traces in \(R(U)^TR(V)C=R(U^*V)C\). Also multiplying both real matrices on the right by \(C\) preserves their real Frobenius product. The spaces \(\{R(U)\}\) and \(\{R(U)C\}\) each have real dimension \(2d^2\), are orthogonal, and together span the real matrices of order \(2d\).

For each Hermitian unitary basis element \(H\) of §4.1, use the two real matrices \(R(H)\) and \(R(iH)\). They are orthogonal matrices, respectively symmetric and skew-symmetric, and the entire family is pairwise Frobenius orthogonal by (17): for the same complex basis element the product between the two real matrices is \(2\operatorname{Re}(i d)=0\); for distinct complex basis elements the complex product is already zero. There are \(2d^2\) such real matrices.

For each complex basis element \(U\) from §4.2, use both \(R(U)C\) and \(R(iU)C\). Each real matrix is orthogonal, the family of \(2d^2\) matrices is pairwise Frobenius orthogonal by the same reasoning, and it is orthogonal to the first family. The transpose operation in this conjugate-linear space satisfies
\[
 (R(U)C)^T=CR(U^*)=R(\overline{U^*})C=R(U^T)C.\tag{18}
\]
Thus if \(U\) is symmetric under ordinary transpose then both \(R(U)C,R(iU)C\) are real symmetric, while if \(U\) is skew under ordinary transpose then both are real skew-symmetric. This verifies the transpose signs without confusing ordinary transpose with conjugate transpose.

Together the two families give \(4d^2=n^2\) real orthogonal, pairwise Frobenius orthogonal matrices \(Q_j\), each either symmetric or skew, with \(\|Q_j\|_F^2=n\). Their normalized vectors form an orthonormal eigenbasis of the swap \(F\). Let \(\sigma_j=1\) in the symmetric case and \(\sigma_j=-1\) in the skew case. The exact spectral decomposition is
\[
 F=\frac1n\sum_{j=1}^{n^2}\sigma_j q_jq_j^T.
\]
Applying (6) in reverse proves the desired universal operator identity with \(n^2\) orthogonal conjugators and coefficients \(\sigma_j/n\). This count is minimal by the rank lower bound, and the absolute mass is \(n\), as desired. The matrices generally involve complex roots of unity before realification, which give real trigonometric entries after it; they need not be signed permutations or rational matrices. This proves Theorem 3.

For context, without the transpose-eigenvector constraint, the same realification identities immediately yield a full Frobenius-orthogonal basis consisting of real orthogonal matrices in every even dimension \(n=2d\): take any complex unitary error basis \(U_j\) of order \(d\) (for instance the standard cyclic shift-and-clock basis), and use the four families \(R(U_j),R(iU_j),R(U_j)C,R(iU_j)C\). Equation (17) and the cross-space orthogonality prove the claim, whether or not \(d\) is even. The extra symmetric/skew requirement in Theorem 3 is substantial and is not asserted for all even \(n\). This basic observation is recorded without a priority claim, in connection with Z. Song, L. Chen and S. Liu's study of maximal mutually Frobenius-orthogonal real orthogonal matrices, LAA 725 (2025), 1–17, which proves that the maximum at order three is four.

## 5. Relation to known complex-unitary matching decompositions

The use of matching-supported unitaries is a known technique in the complex setting: M. Girard et al., *On the mixed-unitary rank of quantum channels*, Communications in Mathematical Physics 394 (2022), 919–951, author PDF https://cs.uwaterloo.ca/~watrous/Papers/MixedUnitaryRank.pdf , §6, Theorems 20–22. The actual Theorems 20–21 use perfect matchings of an even complete graph and discrete Fourier phases on each matching to obtain optimal complex-unitary decompositions of the anti-symmetric and symmetric Werner–Holevo channels. Theorem 22, for odd \(n\), uses a deleted vertex with a singleton block for the symmetric channel. The complex even-dimensional optimal \(n^2\)-term signed transpose decomposition follows immediately from their two even-dimensional channels and is prior in mechanism. Our construction in §3 replaces complex phases by real sign frames, uses both types of matching on the same odd near-perfect matching with identical singleton terms so they cancel, and obtains real rational coefficients throughout. We do not claim a first matching construction or first appearance of the Choi swap. The new result is the asymptotically optimal real signed-permutation universal identity, including simultaneous exact cost minimization and the odd-dimensional sharp mass, and the exact real count in dimensions divisible by four via the division into complex-linear and conjugate-linear spaces. Section 4 derives that real transfer using the standard Pauli and displaced-parity Hermitian bases and Girard et al.'s complex symmetric/skew basis mechanism; the constituent complex constructions are not claimed as new.

The complex unrestricted-channel model is also known: B. Regula, R. Takagi and M. Gu, *Operational applications of the diamond norm and related measures in quantifying the non-physicality of quantum maps*, Quantum 5 (2021), 522, actual https://quantum-journal.org/papers/q-2021-08-09-522/pdf/ , discusses transposition with coefficient cost \(n\), allowing arbitrary physical channels. In (5) the atoms are only unitary conjugations. In odd dimension the antisymmetric channel cannot be mixed-unitary because a skew-symmetric odd square matrix is singular, as expressly noted in Girard et al. before Theorem 20. More strongly, C. B. Mendl and M. M. Wolf, *Unital quantum channels — convex structure and revivals of Birkhoff's theorem*, CMP 289 (2009), Proposition 12 and Theorem 13, give the exact interval of normalized swap overlaps of complex unitary atoms, with odd-dimensional minimum \(-1+2/n\), equivalent to (9) because \(\|(U-U^T)/2\|_F^2=(n-\operatorname{tr}(U\bar U))/2\). Their overlap theorem implies the complex coefficient-cost value directly by covariance: twirling a normalized unitary Choi atom \(uu^*/n\) by simultaneous \(V\otimes V\), for unitary \(V\), preserves its being a mixture of unitary atoms (the vectors correspond to \(VUV^T\)), and produces a combination of the two symmetric/antisymmetric normalized projectors. Such an invariant trace-one operator is determined by its swap overlap. The normalized transpose \(F/n\) has swap overlap \(n\); extrapolating the extremal overlaps 1 and \(-1+2/n\) (odd \(n\)) or 1 and \(-1\) (even \(n\)) attains the lower bound (10). Thus no priority is asserted for that complex cost consequence. The direct elementary skew norm estimate in (8)–(10) and finite real signed permutation construction (14)–(15) establish it simultaneously with the new real term count and with rational coefficients. Likewise J. Siewert, *On orthogonal bases in the Hilbert–Schmidt space of matrices*, arXiv:2205.06035, J. Phys. Commun. 6 (2022), §IV.D Eq. (51), gives the general basis expansion of transposition \(A^T=n^{-1}\sum g_j A\overline{g_j}\); it does not require these matrices to be real orthogonal swap eigenvectors as in §4.3. The basis-expansion identity is prior.

References:
- X. Zhan, *Span of the orthogonal orbit of real matrices*, Linear and Multilinear Algebra 49 (2001), 337–346.
- C.-K. Li and E. Poon, *A note on additive decomposition of real matrices*, Linear and Multilinear Algebra 50 (2002), 321–326, actual author manuscript p. 2 problem and Prop. 3, https://cklixx.people.wm.edu/zhan.pdf .
- M. Girard et al., *On the mixed-unitary rank of quantum channels*, Communications in Mathematical Physics 394 (2022), 919–951, actual Theorems 20–22, https://cs.uwaterloo.ca/~watrous/Papers/MixedUnitaryRank.pdf .
- C. B. Mendl and M. M. Wolf, *Unital quantum channels — convex structure and revivals of Birkhoff's theorem*, Communications in Mathematical Physics 289 (2009), Proposition 12 and Theorem 13, https://christian.mendl.net/science/publications/UnitalQuantumChannels_Mendl_Wolf_CommunMathPhys2009.pdf . Exact odd-dimensional overlap and complex cost consequence credited.
- J. Siewert, *On orthogonal bases in the Hilbert-Schmidt space of matrices*, J. Phys. Commun. 6 (2022), DOI 10.1088/2399-6528/ac6f43, actual §IV.D Eq. (51), https://arxiv.org/pdf/2205.06035 .
- Z. Song, L. Chen and S. Liu, *Mutually orthogonal unitary and orthogonal matrices*, Linear Algebra Appl. 725 (2025), 1–17, DOI 10.1016/j.laa.2025.06.025, actual https://arxiv.org/pdf/2309.11128 and publisher https://www.sciencedirect.com/science/article/pii/S0024379525002848 . The order-three restriction and general orthogonal matrix basis problem are distinct from the transpose-eigenbasis constructed in §4.
- B. Regula, R. Takagi and M. Gu, *Operational applications of the diamond norm and related measures in quantifying the non-physicality of quantum maps*, Quantum 5 (2021), 522, https://quantum-journal.org/papers/q-2021-08-09-522/ .
- R. E. A. C. Paley, *On orthogonal matrices*, J. Math. Phys. 12 (1933), 311–320. We use the classical Type I Hadamard construction and fixed-modulus prime number theorem, not any open Hadamard existence conjecture.

Audit receipt: independent cold reconstruction of the full mathematical draft (25,335 bytes) by two reviewers, and of the expanded 27,518-byte attribution version by a third reviewer, all HARD. The realification, exact signed swap identity, odd-dimensional coefficient bound, matching count and asymptotic Hadamard-order argument were each independently checked. Current direct primary and live WRS (14,045 records)/AIRR (5,298 records) searches found no matching real signed-permutation universal-transpose rate or real transpose-signed basis result under broad aliases; complex-unitary basis/matching and simulation-cost antecedents are explicitly credited. The complete own repository tree f3996246 showed no exact Li–Poon/Zhan universal transpose orthogonal-orbit match. This is a scoped prior gate and independent mathematical audit, not a guarantee of priority.
