# Symmetric Hadamard extensions of optimal Werner–Holevo random-unitary decompositions and odd-dimensional unistochastic rays

## Abstract

We extend Eriksson's skew-Hadamard near-matching construction of optimal random-unitary decompositions for symmetric Werner–Holevo channels to the case of symmetric real Hadamard matrices of order \(d+1\), still requiring a real Hadamard of order \((d+1)/2\). The key is an explicit unitary construction for the entire unistochastic ray between the identity and the flat bistochastic matrix of odd order \(d\), given a symmetric real Hadamard of order \(d+1\). The Paley type-II construction and symmetric doubling then give the optimal mixed-unitary rank \(d(d+1)/2\) in every dimension \(d=2^k(q+1)-1\), where \(q\equiv1\pmod4\) is an odd prime power and \(k\ge2\). This includes additional composite dimensions such as \(247\), outside the explicitly certified and displayed unconditional skew families of Eriksson's prior. A crossed-product lift also gives optimal rank in \(d=2h^2-1\) for every existing real Hadamard order \(h\ge2\). We also remove the matching-invariant diagonal and edge-modulus assumptions from his obstruction theorem by a simple dimension argument, proving a full equivalence within that support ansatz. The skew-Hadamard construction itself and its infinite families are expressly credited to Eriksson. No all-odd resolution is asserted.

## 1. Problem and results

Let \(S_d=\{X\in M_d(\mathbb C):X^T=X\}\) and use the Hilbert–Schmidt inner product. Its complex dimension is \(d(d+1)/2\). The symmetric Werner–Holevo channel is
\[
\Phi_d(X)=\frac{\operatorname{Tr}(X)I+X^T}{d+1}.
\]
Its Choi matrix is \(2P_{\rm sym}/(d+1)\) under unnormalized vectorization, and hence its Choi rank is \(r_d=d(d+1)/2\). The mixed-unitary rank is at least this rank and attains it if and only if \(S_d\) has a Hilbert–Schmidt orthogonal basis of unitary matrices [1, Theorem 19]. Indeed if the basis matrices are \(U_j\) with \(\operatorname{Tr}(U_j^*U_l)=d\delta_{jl}\), their normalized vectorizations form an orthonormal basis of the Choi support and
\[
\frac1{r_d}\sum_{j=1}^{r_d}|\operatorname{vec}U_j\rangle\langle\operatorname{vec}U_j|
=\frac2{d+1}P_{\rm sym}=J(\Phi_d).
\]
Conversely exactly \(r_d\) unitary Kraus columns form a square tight frame on the Choi support and are orthogonal with equal weights.

A real Hadamard matrix of order \(n\) is a sign matrix \(H\) with \(HH^T=nI\). It is symmetric if \(H=H^T\), skew Hadamard if \(H+H^T=2I\). These are different hypotheses. In particular a symmetric Hadamard need not be a skew Hadamard. A symmetric **conference** matrix of order \(n\) has zero diagonal, sign off-diagonal, and square \((n-1)I\); it too is different from a symmetric Hadamard.

**Theorem 1 (odd-order unistochastic ray).** Let \(d\ge3\) be odd, and suppose a symmetric real Hadamard of order \(d+1\) exists. For every real \(a\ge b\ge0\) with \(a+(d-1)b=1\), there exists a symmetric unitary \(W\in M_d(\mathbb C)\) satisfying
\[
|W_{ii}|^2=a,\qquad |W_{ij}|^2=b\quad(i\ne j).
\]
Equivalently the full ray from the identity matrix to the flat bistochastic matrix is unistochastic for this odd size \(d\). Row and column permutations give the corresponding rays attached to other permutation matrices, without asserting symmetry of those permuted preimages.

**Theorem 2.** If, furthermore, a real Hadamard of order \(m=(d+1)/2\) exists, the mixed-unitary rank of \(\Phi_d\) is \(dm\), with an explicit uniform decomposition. In particular the conclusion holds for \(d=2^k(q+1)-1\), where \(q\equiv1\pmod4\) is any odd prime power and \(k\ge2\).

**Theorem 3 (support-only version of the near-matching criterion).** For odd \(d\ge3\), fix a partition of the off-diagonal unordered pairs of the \(d\)-vertex complete graph into \(d\) near-perfect matchings \(M_x\), each isolating vertex \(x\). There is an orthogonal basis consisting of \(m\) symmetric unitaries supported on the diagonal and \(M_x\) for each \(x\), if and only if both of the following exist:

(a) a real Hadamard of order \(m\);

(b) a matrix \(A\) with
\[
A^*A=(d/m)I,\qquad |A_{xx}|=1,\qquad
|A_{ix}|=1/\sqrt{d+1}\quad(i\ne x). \tag{1}
\]
This equivalence uses only the support constraint, not matching-invariant prescribed diagonal or edge moduli. It sharpens the necessity assumptions in [4, Theorem 6], whose obstruction and matching construction are credited explicitly.

## 2. Symmetric-Hadamard core gives the entire ray

A symmetric real Hadamard \(H\) of order \(d+1\) may be normalized to have first row and column all \(+1\): multiply globally by \(-1\) if necessary so the first diagonal entry is one, then conjugate by a diagonal sign matrix with first entry one and remaining entries the first row. These operations preserve symmetry and the Hadamard identity. Write
\[
H=\begin{pmatrix}1&\mathbf1^T\\\mathbf1&K\end{pmatrix}.
\]
The real symmetric core \(K\) has sign entries including its diagonal, and since \(H^2=(d+1)I\),
\[
K\mathbf1=-\mathbf1,\qquad K^2=(d+1)I-J,\qquad J=\mathbf1\mathbf1^T. \tag{2}
\]

For given \(a\ge b\ge0\) with \(a+(d-1)b=1\), set
\[
x_-=\max\{0,(2b-a)/(d+1)\},\qquad x_+=b/(d+1).
\]
These endpoints are ordered because \(a\ge b\). On \([x_-,x_+]\) define
\[
F(x)=2\sqrt{x(a-2b+(d+1)x)}+(d+1)x .
\]
The radicand is nonnegative, and both nonnegative factors inside the square root are increasing in \(x\). Thus \(F\) is continuous and strictly increasing unless the interval is a singleton. At the lower endpoint the square-root term vanishes, and \(F(x_-)=\max\{0,2b-a\}\le b\). At the upper endpoint,
\[
F(x_+)=b+2\sqrt{b(a-b)/(d+1)}\ge b.
\]
There is a unique \(x\in[x_-,x_+]\) with \(F(x)=b\), including the singleton case. Set
\[
t=\sqrt x,\qquad s=\sqrt{a-2b+(d+1)x},\qquad u=\sqrt{b-x}.
\]
All are real nonnegative and
\[
s^2=a-2b+(d+1)t^2,\qquad 2st=b-(d+1)t^2,\qquad u^2=b-t^2. \tag{3}
\]
The root \(x\) may also be specified algebraically by squaring its explicit equation and choosing the unique solution obeying the original unsquared equation and interval. No numerical approximation is required for existence.

Define
\[
W=isI+uK+itJ. \tag{4}
\]
The matrix is symmetric. Its off-diagonal entries \(\pm u+it\) have squared modulus \(u^2+t^2=b\). Diagonal entries \(\pm u+i(s+t)\) have squared modulus
\[
u^2+(s+t)^2=b+s^2+2st=b+a-2b+(d+1)t^2+b-(d+1)t^2=a.
\]

To prove unitarity, \(K\) is Hermitian and commutes with \(J\) by (2). On the constant vector \(W\) has eigenvalue \(-u+i(s+dt)\); on its perpendicular space \(K^2=(d+1)I\), so the eigenvalues are \(\pm\sqrt{d+1}u+is\), according to the sign of each eigenvalue of \(K\). The latter have squared modulus
\[
(d+1)u^2+s^2=(d+1)b-(d+1)t^2+a-2b+(d+1)t^2=1.
\]
The constant eigenvalue has the same squared modulus, as the difference is
\[
u^2+(s+dt)^2-\big((d+1)u^2+s^2\big)
=d(-u^2+2st+dt^2)=0
\]
by (3). The commuting real symmetric matrices give an orthonormal common eigenbasis, so \(W^*W=I\). At \(b=0\), this construction gives \(W=iI\); at \(a=b\), it gives \(s=0,t^2=b/(d+1)\) and remains valid. This proves Theorem 1 at both endpoints as well as throughout the ray.

This is a size-shifted symmetric-Hadamard criterion. The robust-Hadamard theorem of Rajchel-Mieldzioć–Gąsiorowski–Życzkowski [6] gives unistochastic rays under a robust Hadamard hypothesis of the **same** matrix size; their Appendix D, Lemma 7.2, rules out robust Hadamard matrices at odd sizes. The present construction instead uses a symmetric real Hadamard at size \(d+1\), not a same-order robust matrix. We make no claim that unistochastic rays themselves are new or that this criterion is necessary.

## 3. The optimal channel decomposition: credited matching step

Choose \(a=(d+1)/(2d)\) and \(b=1/(2d)\) in Theorem 1. Then \(A=\sqrt{d/m}\,W\) satisfies (1). Multiply each column by the conjugate of its unmatched entry so that \(A_{xx}=1\); (1) remains true.

We recall the elementary near-matching step underlying Eriksson [4, Theorem 2 and Remark 7], in the form needed for this new diagonal profile. On \(\mathbb Z_d\) let
\[
M_x=\{\{x+h,x-h\}:1\le h\le m-1\}.
\]
Each isolates \(x\), and the unique matching for a pair \(\{i,j\}\) of distinct vertices is \(x=(i+j)/2\), since two is invertible modulo odd \(d\). Thus the matchings partition off-diagonal unordered pairs, also at composite \(d\).

For a fixed \(x\) denote its column by \(a_i^{(x)}\). On each edge \(e=\{i,j\}\in M_x\) choose \(\beta_e^2=-d a_i^{(x)}a_j^{(x)}\). Its squared modulus is \(d/(d+1)\). The symmetric block with diagonal \(a_i^{(x)},a_j^{(x)}\) and off-diagonal \(\beta_e\) is unitary: row norms are one and the cross term is
\[
a_i^{(x)}\overline{\beta_e}+\beta_e\overline{a_j^{(x)}}
=\frac{a_i^{(x)}|\beta_e|^2+\beta_e^2\overline{a_j^{(x)}}}{\beta_e}=0.
\]
Both diagonal entries may receive a common real sign and off-diagonal entries an independent real sign. The isolated vertex has unit diagonal entry.

For a real Hadamard \(G=(g_{kt})_{0\le k,t<m}\), enumerate matched edges by \(k=1,\ldots,m-1\). Define \(U_{x,t}\) by giving its entire diagonal the vector \(g_{0t}a^{(x)}\), each symmetric edge \(k\) the entries \(g_{kt}\beta_e\), and every other off-diagonal entry zero. It is a direct sum of the checked unitary singleton and blocks, hence symmetric unitary. The entire diagonal has squared norm \(d/m\), and each entire off-diagonal edge pair has squared norm \(2d/(d+1)=d/m\). These are disjoint coordinates. Therefore within group \(x\), \(\operatorname{Tr}(U_{x,t}^*U_{x,v})=(d/m)\sum_k g_{kt}g_{kv}=d\delta_{tv}\). Between distinct matching groups only diagonal overlaps remain; they vanish by (1). The \(dm\) orthogonal unitaries form a basis and the Choi argument in Section 1 finishes the first assertion of Theorem 2.

This matching mechanism and the profile target (1) are not a priority claim. The new ingredient supplied here is the symmetric-Hadamard core solution of the profile problem, and hence the distinct dimension-family extension of that mechanism.

## 4. Additional unconditional composite dimensions

### 4.1. Paley-II towers

Let \(q\equiv1\pmod4\) be an odd prime power with quadratic character \(\chi\) on \(\mathbb F_q\), \(\chi(0)=0\). The matrix \(C_{xy}=\chi(y-x)\) has \(C^T=C\), zero diagonal, sign off-diagonal and \(C\mathbf1=0\). Its product satisfies \(C^2=qI-J\): for diagonal entries the sum is \(q-1\); for distinct rows the sum reduces to \(\sum_z\chi(z(z+1))=-1\). Indeed the number of pairs solving \(w^2=z(z+1)\) equals \(q+\sum_z\chi(z(z+1))\) and also \(q-1\), because \((2z+1-2w)(2z+1+2w)=1\) bijectively parametrizes them by the nonzero first factor.

The symmetric conference matrix \(F=\left(\begin{smallmatrix}0&\mathbf1^T\\\mathbf1&C\end{smallmatrix}\right)\) has \(F^2=qI\). Thus
\[
H_s=\begin{pmatrix}F+I&F-I\\F-I&-F-I\end{pmatrix}
\]
is a symmetric real Hadamard of order \(2(q+1)\): sign entries, symmetry, and square \(2(q+1)I\) follow directly from \(F^2=qI\) and the commuting blocks. This is the classical Paley type-II construction, included for self-contained existence rather than claimed new.

The tensor product of any symmetric real Hadamard with \(\left(\begin{smallmatrix}1&1\\1&-1\end{smallmatrix}\right)\) is again a symmetric real Hadamard of twice the order. After \(k-1\) doublings, \(k\ge2\), its order is \(2^k(q+1)\) and the immediately preceding stage is a real Hadamard of half that order. The two hypotheses of Theorem 2 hold with \(d=2^k(q+1)-1\), proving the asserted tower.

For example \(q=61,k=2\) yields the composite \(d=247=13\cdot19\). It exceeds Ma's certified full range \(d\le68\) [3], does not occur in Eriksson's explicit Table 1, and is not in his displayed unconditional Mersenne or Paley-I doubled families. In fact \(d+1=248=8\cdot31\), not a power of two. A representation \(248=2^j(q'+1)\) with \(j\ge1\) and \(q'\equiv3\pmod4\) a prime power would require \(j=1\) since \(q'+1\) is divisible by four; it would force \(q'=123=3\cdot41\), not a prime power. This is a comparison with those displayed families, not a claim that no skew Hadamard of order 248 could be known by some independent method.

In combination with Eriksson's Paley-I towers, the mixed-unitary rank conclusion is now available for every \(d=2^k(q+1)-1\) with **either** odd prime-power residue class and \(k\ge2\). The \(q\equiv3\pmod4\) cases for \(k\ge1\) and the Mersenne family were already established in his Theorem 5 and are attributed to it.

### 4.2. A square-lift from every real Hadamard order

**Corollary 4.** For every real Hadamard matrix \(H=(H_{ij})\) of order \(h\ge2\), the symmetric Werner–Holevo channel in dimension \(d=2h^2-1\) has optimal mixed-unitary rank \(d(d+1)/2\). In particular the ordinary real Hadamard conjecture (existence in every order \(4t\)) alone would imply this for every \(d=32t^2-1\).

To see this, define a sign matrix \(B\) on ordered pairs of indices:
\[
 B_{(i,j),(k,l)}=H_{il}H_{kj}.
\]
It is symmetric by swapping the pairs. Its row-Gram entries are
\[
\sum_{k,l}H_{il}H_{kj}H_{i'l}H_{kj'}
=\left(\sum_l H_{il}H_{i'l}\right)
 \left(\sum_k H_{kj}H_{kj'}\right)
=h^2\delta_{ii'}\delta_{jj'},
\]
since the square Hadamard has both row and column orthogonality. Thus \(B\) is symmetric real Hadamard of order \(h^2\), and its tensor product with the symmetric order-two Sylvester matrix is symmetric real Hadamard of order \(2h^2=d+1\). The ordinary matrix \(H\otimes H\) has order \(h^2=(d+1)/2\). Applying Theorem 2 gives the corollary. The elementary symmetric-square Hadamard lift is only an antecedent construction used here, not claimed new as a Hadamard identity.

For a further explicit composite example \(h=148=2(73+1)\) is a real Hadamard order by the classical Paley-II construction for prime \(73\equiv1\pmod4\). The resulting \(d=43807=71\cdot617\) lies outside all the displayed unconditional Mersenne or single-prime-power Paley towers discussed above, including the symmetric tower: \(d+1=43808=2^5\cdot37^2\). For \(d+1=2^j(q+1)\) with \(j\ge1\), the only possible odd \(q\) occur for \(j=1,2,3,4\), giving respectively
\[
21903=3\cdot7^2\cdot149,\quad
10951=47\cdot233,\quad
5475=3\cdot5^2\cdot73,\quad
2737=7\cdot17\cdot23.
\]
None is a prime power. At \(j=5\), \(q=1368\) is even. Again this comparison does not exclude independent Hadamard constructions at this order.

## 5. Removing the matching-invariance hypothesis in the obstruction

We prove the necessity assertion in Theorem 3; its sufficiency is precisely the matching step in Section 3 using any profile (1).

Suppose there are \(d\) groups of \(m\) pairwise orthogonal symmetric unitaries supported on their respective matching and the diagonal, with all unitaries in different groups orthogonal too. The diagonal vectors from distinct groups have mutually orthogonal spans because all their off-diagonal supports are disjoint. Each group has a nonzero diagonal vector, since its isolated vertex has an entire unit row on the diagonal. These are \(d\) mutually orthogonal nonzero subspaces of a \(d\)-dimensional space. Each is thus one-dimensional. Multiplying individual matrices by scalar phases to make their isolated entry one, we conclude that **every diagonal vector in each fixed group is the same**. Call it \(a^{(x)}\). This removes the first part of hypothesis (ii) in Eriksson's Theorem 6.

For any matched edge the symmetric off-diagonal entry \(\beta_{e,t}\) must have squared magnitude \(1-|a_i^{(x)}|^2=1-|a_j^{(x)}|^2\), independent of \(t\), by row norms. A priori this might differ among edges. Use the unit Hilbert–Schmidt coordinate along the common diagonal vector and one unit coordinate for each unordered edge, namely the sum of its two standard matrix units divided by \(\sqrt2\). The group coordinates form a square \(m\times m\) matrix with columns
\[
(\|a^{(x)}\|,\sqrt2\beta_{1,t},\ldots,\sqrt2\beta_{m-1,t})^T.
\]
Its column Gram is \(dI\), so its row Gram is also \(dI\). The first row forces \(m\|a^{(x)}\|^2=d\), while each edge row forces \(2m|\beta_{e,t}|^2=d\). Thus all edge moduli agree even across edges, and are nonzero; every matched endpoint has squared diagonal modulus \(1-d/(2m)=1/(d+1)>0\). Cross-group diagonal orthogonality now gives exactly (1). This removes the remaining matching-invariant assumption in the earlier theorem.

On each edge, unitarity and the fixed modulus force \(\beta_{e,t}^2=-d a_i^{(x)}a_j^{(x)}\), as before. Thus the variation within each row is just a real sign. After multiplying rows by fixed phases and dividing by the common row-entry magnitude \(\sqrt{d/m}\), the square column-coordinate matrix becomes a real sign matrix whose Gram is \(mI\). It is the requisite real Hadamard matrix. This proves Theorem 3 without separately prescribing groupwise diagonals or matching-invariant edge moduli.

As in [4], real Hadamard existence requires \(4\mid m\) when \(m>2\): normalize one row to all ones, then a second row has equal plus and minus counts, and a third orthogonal to both must have equal counts separately on the two halves. Consequently \(d=3\) or \(d\equiv7\pmod8\) is necessary in this entire support ansatz. This is not an obstruction to arbitrary symmetric unitary bases; Ma's \(d=5\) result already lies outside this ansatz.

## 6. Priority and limitations

The Choi-rank equivalence, even-dimensional construction, \(d=3\) case and general conjecture are from Girard et al. [1]. The prime-dimensional \(d\equiv7\pmod8\) family is from Levick–Rahaman [2]. Ma [3] gives the all-small-dimension certification and chirped-circulant system; no small-dimension priority is asserted. Eriksson [4], dated December 26, 2026, Theorems 2 and 5 already proves the exact skew-Hadamard criterion, matching mechanism, Mersenne and Paley-I towers; his Theorem 6 gives the matching obstruction under (i) and (ii). We only extend that mechanism to a symmetric Hadamard core, the Paley-II tower, and the support-only necessity. His Theorem 8 is closely related but different: it uses a symmetric **conference** matrix of order \(d+1\) at \(d\equiv1\pmod4\) to give the single diagonal profile (1), where the real Hadamard of odd order \(m>1\) is unavailable. By contrast our symmetric **Hadamard** core has nonzero diagonal and a different square identity (2), applies in particular when \(d\equiv7\pmod8\) and the half-order matrix exists, and solves the whole ray. The general symmetric Werner–Holevo odd-order conjecture remains open outside known classes. In particular the method does not solve the remaining odd residue classes.

## References

[1] M. Girard, D. Leung, J. Levick, C.-K. Li, V. Paulsen, Y. T. Poon and J. Watrous, On the mixed-unitary rank of quantum channels, Communications in Mathematical Physics **394** (2022), 919–951; arXiv:2003.14405. https://arxiv.org/abs/2003.14405

[2] J. Levick and M. Rahaman, An extension of Bravyi–Smolin's construction for UMEBs, Quantum Information Processing **20** (2021), 369; arXiv:2105.00975v2, Theorem 3.8 and Corollary 3.12. https://arxiv.org/pdf/2105.00975v2

[3] Q. Ma, Orthogonal bases of symmetric unitary matrices in odd dimensions and the mixed-unitary rank of the symmetric Werner–Holevo channel, November 15, 2026, Hexagon 2611.00505v1, Theorems 5, 8 and 10, §5. https://hexagonmath.org/pdf/2611.00505v1

[4] L. Eriksson, Closed-Form Skew-Hadamard Optimal Random-Unitary Decompositions and UMEBs for Symmetric Werner-Holevo Channels, AIRR ARR-2026-3F51NCSW4N8N8AVT-v1, December 26, 2026, especially Theorems 2, 5, 6, 8 and Remark 7. https://airr.science/papers/ARR-2026-3F51NCSW4N8N8AVT/ARR-2026-3F51NCSW4N8N8AVT-v1.pdf

[5] QIQCOP Zoo, Optimal random-unitary decomposition of symmetric Werner–Holevo channels, op_a40ad449c54093d7. https://qiqc-op.com/problem/op_a40ad449c54093d7/ . The catalog statement points to [1]; [3,4] are subsequent progress relevant to the present scope.

[6] G. Rajchel-Mieldzioć, A. Gąsiorowski and K. Życzkowski, Robust Hadamard matrices, unistochastic rays in Birkhoff polytope and equi-entangled bases in composite spaces, Mathematics in Computer Science **12** (2018), 473–490; DOI 10.1007/s11786-018-0384-y; arXiv:1804.10715v2. https://arxiv.org/abs/1804.10715

## Validation and exact prior screen

The director and two independent mathematical reviewers reconstructed the entire 18,014-byte core and the added 1,903-byte square-lift argument without finding a gap. The direct primary screen verified Eriksson's exact skew-Hadamard overlap on December 26, 2026, and excluded every such rediscovery from the novelty scope. The fresh AIRR 5,340-record screen on January 2, 2027 found this exact skew antecedent and no matching symmetric-Hadamard size-shifted ray, Paley-II or ordinary-Hadamard-square optimal-rank extension. The preceding WRS 14,045-record search returned only unrelated nearby Werner–Holevo records; a fresh retry was temporarily unavailable. Current targeted primary-literature searches found the same-order robust-Hadamard ray theorem and finite-dimensional/prime-dimensional antecedents explicitly credited here. The direct repository alias gate found no exact earlier optimal-rank packet. These are scoped checks, not external peer review.

The optional exact integer and rational diagnostic verifies eight Paley-II examples and three ordinary-Hadamard-square examples (including dimension 287), 715 rational ray-grid polynomial coefficient and endpoint checks, all finite matching partitions and explicit composite arithmetic. The general proof uses no numerical certificate or exhaustive computation.
