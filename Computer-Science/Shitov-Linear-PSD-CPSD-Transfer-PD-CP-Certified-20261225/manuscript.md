# Exact linear-order transfer from PSD rank to completely positive semidefinite rank on positive definite completely positive matrices

**Independently audited mathematical construction, 25 December 2026; novelty unconfirmed.** Yaroslav Shitov already proves that both the real and complex positive semidefinite rank and the real and complex completely positive semidefinite rank decision problems are existential-theory-of-the-reals complete: *Further \(\exists\mathbb R\)-Complete Problems with PSD Matrix Factorizations*, Foundations of Computational Mathematics 24(4) (2024), 1225–1248, online June 2023, [DOI 10.1007/s10208-023-09610-1](https://doi.org/10.1007/s10208-023-09610-1), Theorems 3.4 and 3.10 (as explicitly indexed by the Schaefer–Cardinal–Miltzow compendium, entries A22–A23). We make no claim to those general results. We independently derive and give a particularly simple exact map of rectangular PSD rank to symmetric CPSD rank of order three times the sum of the two aspect dimensions, with the explicit stronger promise of **positive definite completely positive input and a supplied rational nonnegative Gram factor**, and the same exact rank shift for real and complex factors. The full text of Shitov's 2024 paper could not be retrieved via the public indexed document tool; thus an exact comparison of its construction with the map here remains outstanding and priority remains unconfirmed; no claim of first discovery of this stronger class is made. The theorem below is self-contained except for the credited prior hardness of PSD rank used in its corollary.

## 1. Definitions and primary statement

Let \(F=\mathbb R\) or \(\mathbb C\). Write \(\mathcal H_+^k(F)\) for the real symmetric or complex Hermitian positive semidefinite matrices of order \(k\). For a rectangular entrywise nonnegative matrix \(A\in\mathbb R_+^{p\times q}\), define
\[
  r_F(A)=\min\{k:A_{ij}=\operatorname{Tr}(P_iQ_j),\
          P_i,Q_j\in\mathcal H_+^k(F)\}.
\]
For a real symmetric matrix \(Z\) define
\[
  c_F(Z)=\min\{k:Z_{ab}=\operatorname{Tr}(X_aX_b),\
          X_a\in\mathcal H_+^k(F)\},
\]
with value \(+\infty\) if impossible. These are PSD rank and CPSD rank, respectively. Empty dimension is allowed only for the zero matrix; equivalently one may handle the zero input separately under the convention that ranks start at one. The trace in each expression is real and nonnegative, as follows from cyclicity and positive semidefiniteness. A **completely positive** matrix has an entrywise nonnegative real matrix \(B\) with \(Z=BB^{\mathsf T}\), which is a stronger membership property than CPSD: use the rows of \(B\) as diagonal PSD factors. CP rank is the minimum number of columns of this \(B\), not CPSD rank.

**Theorem.** Write \(s=p+q\), where \(p,q\ge1\). There is an explicit polynomial-bit-time map from each rational nonnegative \(p\times q\) matrix \(A\) to a rational symmetric positive definite completely positive matrix \(Z(A)\) of order \(3s\), together with a rational entrywise nonnegative matrix \(B\) of width \(4s+\min(p,q)\) satisfying \(BB^{\mathsf T}=Z(A)\), such that simultaneously
\[
  \boxed{c_{\mathbb R}(Z(A))=2s+r_{\mathbb R}(A),
       \qquad c_{\mathbb C}(Z(A))=2s+r_{\mathbb C}(A).}
 \tag{1}
\]
In particular the real-complex dimension gap transfers exactly.

**Corollary.** For each field \(F=\mathbb R,\mathbb C\), the exact CPSD-rank threshold problem is \(\exists\mathbb R\)-complete on rational positive definite completely positive inputs with a supplied explicit rational nonnegative Gram factor. This is for variable rank thresholds and exact feasibility, not approximate or robust membership, unbounded dimension membership, or fixed-dimension hardness. The generic hardness result is prior to the present paper.

## 2. Trivial factorization and constants

Let
\[
 k_0=\min(p,q),\qquad L=\max(1,\max_{i,j} A_{ij}).
\]
Take the explicit nonnegative rational factorization \(A=U_0V_0^{\mathsf T}\) of width \(k_0\), using \(U_0=A,V_0=I_q\) if \(q\le p\), and \(U_0=I_p,V_0=A^{\mathsf T}\) otherwise. Put
\[
  G_L=U_0U_0^{\mathsf T},\quad G_R=V_0V_0^{\mathsf T},
 \qquad m=1+s^2L,\qquad M=2m^2,\qquad c=M+sL^2+1.
 \tag{2}
\]
In particular \(c>2m\), since \(m>1\). The values in (2) are rational and are computed directly from the input. They need not be optimized.

We will use the following elementary bound on arbitrary optimal PSD factors. Suppose \(k=r_F(A)>0\), so \(k\le k_0\) by the diagonal factorization just displayed. For an arbitrary pair of size-\(k\) PSD factor families \(P_i,Q_j\), let \(T=\sum_iP_i\). Every \(P_i\) vanishes on \(\ker T\), since its quadratic form there is nonnegative and their sum is zero. If \(T\) is singular, compression of both families to its support preserves all cross traces; this contradicts the minimum \(k\). Consequently \(T\) is positive definite in a minimal-dimensional factorization. The congruences
\[
 \widehat P_i=T^{-1/2}P_iT^{-1/2},\qquad
 \widehat Q_j=T^{1/2}Q_jT^{1/2}
\]
preserve PSD over \(F\) and all cross traces. Relabel these factors as \(P_i,Q_j\). Then
\[
  \sum_iP_i=I_k,\quad 0\preceq P_i\preceq I_k,\quad
  \operatorname{Tr}Q_j=\sum_i A_{ij}\le pL.
 \tag{3}
\]
Denote their respective real Gram matrices in the trace inner product by
\[
  H_L=(\operatorname{Tr}P_iP_{i'})_{i,i'},\quad
  H_R=(\operatorname{Tr}Q_jQ_{j'})_{j,j'}.
\]
Both are positive semidefinite real matrices (also in the complex Hermitian case, since the traces are real). Their norms obey
\[
  \|H_L\|_{\rm op}\le\operatorname{Tr}H_L
       =\sum_i\|P_i\|_F^2\le\sum_i\operatorname{Tr}P_i=k,
\qquad
  \|H_R\|_{\rm op}\le\operatorname{Tr}H_R
       \le q(pL)^2\le s^3L^2.
 \tag{4}
\]
Here the usual PSD eigenvalue inequality \(\|Q_j\|_F^2\le(\operatorname{Tr}Q_j)^2\) was used. By (2), \(M> s^3L^2\) and \(M>k_0\). For zero \(A\) use empty factors and \(H_L=H_R=0\) instead, so the same residual estimates below hold.

## 3. Explicit target and its positive definiteness

The base indices consist of \(p\) left and \(q\) right indices. Add \(p\) left marker pairs and \(q\) right marker pairs, two anchor indices per pair. There are \(2s\) anchor indices in all, and the full order is \(3s\).

The anchor-to-anchor principal block of \(Z\) is \(I_{2s}\). Each left base index has entry \(c\) with every left anchor and entry zero with every right anchor. Each right base index has entry \(c\) with every right anchor and zero with every left anchor. The remaining base blocks are
\[
 \begin{split}
 Z_{LL}&=2p c^2J_p+M I_p+G_L,\\
 Z_{RR}&=2q c^2J_q+M I_q+G_R,\\
 Z_{LR}&=A,\qquad Z_{RL}=A^{\mathsf T}.
 \end{split}\tag{5}
\]
All entries are explicitly rational and nonnegative. Let \(E\) be the \(s\times2s\) base–anchor block. Its Gram contribution \(EE^{\mathsf T}\) is precisely the two baseline blocks \(2p c^2J_p\) and \(2q c^2J_q\) with zero cross. Therefore the Schur complement of \(I_{2s}\) in \(Z\) is
\[
 M I_s+\begin{pmatrix}U_0\\ V_0\end{pmatrix}
               \begin{pmatrix}U_0\\ V_0\end{pmatrix}^{\mathsf T}
 \succ0, \tag{6}
\]
since \(U_0V_0^{\mathsf T}=A\). This proves positive definiteness without knowing any optimum.

## 4. A rational nonnegative Gram factor supplied with the input

Set \(a=(3/5,4/5)\) and \(b=(-4/5,3/5)\). These are orthonormal rational vectors. Allocate two private coordinates to each of the \(2s\) anchors, and \(k_0\) additional common coordinates. In its private coordinates an anchor row equals \(a\); elsewhere it is zero. Thus the anchors have Gram \(I_{2s}\).

For the \(j\)-th marker pair on one side, \(j=1,\dots,d\) with \(d=p\) or \(q\), place in each of its two anchors' private coordinates the vector
\[
   c a + m\,\mathbf 1\{i=j\} b \tag{7}
\]
for base row \(i\) on that side. Put zero in those coordinates for all opposite base rows. The anchor inner product is \(c\). Each vector in (7) is entrywise strictly positive because its first entry is at least \((3c-4m)/5>0\) and its second entry at least \(4c/5>0\).

For any two base rows \(i,i'\) on the same side, summing the inner products of (7) over the two private coordinate pairs per marker gives
\[
  \sum_{j=1}^d 2(c^2+m^2\mathbf1\{i=j\}\mathbf1\{i'=j\})
    =2dc^2+M\mathbf1\{i=i'\}. \tag{8}
\]
Finally put rows \(U_0,V_0\) in the \(k_0\) common coordinates for the left and right bases respectively, and zero there for all anchors. Together (7)–(8), these common coordinates, and the orthogonality of the private coordinate sets produce exactly (5) and the prescribed anchor blocks. All coordinates in this ordinary Gram factor \(B\) are rational and nonnegative. Its width is \(4s+k_0\). This is also a supplied rational diagonal PSD factorization of \(Z\) if desired. Its construction takes polynomial bit time: (2) and (5) use sums and products of polynomially many input-sized rationals, and the factor (7) consists of a constant number of rational operations per entry.

## 5. Upper bound on CPSD rank by noncommuting two-dimensional marker blocks

Take size-\(k=r_F(A)\) PSD factors in the normalized form (3). The exact within-side residual real matrices
\[
    R_L=M I_p+G_L-H_L,\qquad
    R_R=M I_q+G_R-H_R
 \tag{9}
\]
are positive definite by (4), \(G_L,G_R\succeq0\), and the choice of \(M\). Each residual diagonal entry is at most \(M+k_0L^2\le M+sL^2\). For the side of size \(d\), choose a real \(d\times d\) matrix \(Y\) with \(R=2YY^{\mathsf T}\), obtained from a PSD square root. Consequently every entry satisfies
\[
    |Y_{ij}|\le\sqrt{(M+sL^2)/2}<c. \tag{10}
\]
There is no requirement that these optimal witness factors be rational.

Use a Hilbert space of dimension \(k+2s\) decomposed orthogonally into the common \(k\)-dimensional space and one two-dimensional space per marker pair. For the two anchors in a marker pair use its two coordinate rank-one projections, extended by zero on all other blocks. They give anchor Gram \(I_{2s}\). For base row \(i\) in its own side's marker pair \(j\), put the real symmetric PSD block
\[
     C_{ij}=\begin{pmatrix}c&Y_{ij}\\Y_{ij}&c\end{pmatrix}.
 \tag{11}
\]
Indeed its eigenvalues are \(c\pm Y_{ij}>0\). Its inner product with each of the two rank-one anchor projections is \(c\). Put zeros on all opposite marker pairs. On the common block, take the original \(P_i\) or \(Q_j\) as appropriate. This is a full family of block-diagonal PSD matrices over \(F\) (the two-dimensional blocks are real even when \(F=\mathbb C\)).

The within-side marker contribution has entries
\[
  \sum_{j=1}^d\operatorname{Tr}(C_{ij}C_{i'j})
    =2d c^2+2(YY^{\mathsf T})_{ii'}
    =2d c^2+R_{ii'}. \tag{12}
\]
The common block contributes \(H_L,H_R,A\) and their transposes. Thus (9)–(12) realize exactly \(Z\) in PSD dimension \(k+2s\). This establishes the upper inequality in (1). Notice why the saturated off-diagonal marker degree of freedom is useful: each anchor trace fixes the two diagonal entries, yet the off-diagonal entry freely fills a Gram residual without increasing dimension beyond the two anchors.

## 6. Matching lower bound, including arbitrary non-block-diagonal factorizations

Let an arbitrary CPSD factorization of \(Z\) over \(F\) have dimension \(r\). Its anchor factors \(D_a\) are nonzero PSD matrices with squared Frobenius norm one and satisfy
\(\operatorname{Tr}(D_aD_{a'})=0\) for all unequal anchors. For any PSD \(X,Y\),
\[
 \operatorname{Tr}(XY)=\|X^{1/2}Y^{1/2}\|_F^2=0
 \quad\Longrightarrow\quad
 XY=YX=0,
 \tag{13}
\]
and their ranges are orthogonal. Indeed \(X^{1/2}Y^{1/2}=0\), so its range relation implies the orthogonality of the ranges of \(X^{1/2},Y^{1/2}\), which coincide with the ranges of \(X,Y\) respectively. Thus the anchor ranges are pairwise orthogonal nonzero subspaces. Let \(V_L\) be their direct sum for the left anchors, \(V_R\) for the right anchors, and \(V_0=(V_L\oplus V_R)^\perp\). In particular
\[
    \dim V_L\ge2p,\qquad \dim V_R\ge2q,\qquad
    \dim V_0\le r-2s. \tag{14}
\]
By the zero entries between each left base factor \(P_i'\) and each right anchor, (13) forces \(P_i'\) to vanish on \(V_R\) and have range contained in \(V_L\oplus V_0\). Similarly each right base factor \(Q_j'\) vanishes on \(V_L\) and has range in \(V_R\oplus V_0\).

The original factorization need not be block diagonal on the remaining support. To verify the key trace identity, use the orthogonal decomposition \(V_L\oplus V_R\oplus V_0\). The two block matrices have the forms
\[
 P_i'=\begin{pmatrix}P_{LL}&0&P_{L0}\\0&0&0\\P_{0L}&0&P_{00}\end{pmatrix},
\qquad
 Q_j'=\begin{pmatrix}0&0&0\\0&Q_{RR}&Q_{R0}\\0&Q_{0R}&Q_{00}\end{pmatrix}.
\]
All terms except the \(00\) product vanish in their trace inner product: the only common pair of possible nonzero block indices is \((0,0)\). Hence
\[
 A_{ij}=\operatorname{Tr}(P_i'Q_j')=
       \operatorname{Tr}(P_{00}Q_{00}). \tag{15}
\]
The compressions \(P_{00},Q_{00}\) to \(V_0\) are PSD over the same field. Equation (15) is therefore a PSD factorization of the original \(A\) in dimension \(\dim V_0\). By (14), \(r\ge2s+r_F(A)\). This matches the upper bound and proves (1); unused residual dimensions or higher-rank anchor factors do not evade it.

## 7. Complexity scope and exact field correspondence

Decision hardness is now immediate from the credited Shitov PSD-rank hardness theorems: map \((A,k)\) to \((Z(A),B,2s+k)\). The assigned threshold has polynomial bit length; if \(k\ge k_0\), the original instance is trivially yes, and the exact identity is still valid. The map is the same rational construction for either \(F=\mathbb R\) or \(\mathbb C\). To express membership in \(\exists\mathbb R\) for the promised class, first verify exactly the supplied rational nonnegative factor and positive definiteness by rational multiplication and elimination, rejecting invalid inputs if desired. If the threshold is at least the supplied factor width, the answer is yes because diagonal PSD factors give that width. Otherwise the dimension bound is polynomial in the explicit input size even if encoded in binary. Parametrize each real PSD factor as \(Y_aY_a^{\mathsf T}\) with a real square matrix \(Y_a\); for complex use \(Y_aY_a^*\), and represent each entry by its real and imaginary parts. The trace Gram equalities are polynomial equations of degree at most four in polynomially many real variables. Thus a polynomial-size existential real formula suffices, including the zero case and invalid-certificate rejection. This argument does **not** imply the same membership bound for unpromised CPSD matrices with binary-encoded arbitrarily large rank thresholds; it applies here because of the explicit bounded-width certificate. No claim about unbounded CPSD membership is made.

Equation (1), besides giving the decision reduction, preserves the exact real-complex CPSD rank gap from the original PSD rank gap. The output belongs to the real rational CP cone even if the minimum CPSD rank requires genuinely complex factors. We do not claim the analogous reduction over the rational field, since (3) and the residual square root may need irrational entries. The theorem supplies rational feasible factors, not a rational minimal one.

## 8. Prior context and limits

[1] Yaroslav Shitov, *The complexity of positive semidefinite matrix factorization*, SIAM Journal on Optimization 27(3) (2017), 1898–1909, [arXiv:1606.09065](https://arxiv.org/abs/1606.09065), [doi:10.1137/16M1080616](https://doi.org/10.1137/16M1080616). Real PSD rank general hardness prior.  
[2] Yaroslav Shitov, *Further \(\exists\mathbb R\)-Complete Problems with PSD Matrix Factorizations*, Foundations of Computational Mathematics 24 (2024),1225–1248, [doi:10.1007/s10208-023-09610-1](https://doi.org/10.1007/s10208-023-09610-1). General real/complex CPSD-rank hardness and bounded CPSD-rank detection are prior. The author abstract and the next source corroborate these facts. The full primary article was unavailable in publicly indexed sources consulted; hence the exact prior scope of a positive-definite/CP-certified restriction and rank-shift constructions must not be represented as exhaustively settled.  
[3] Marcus Schaefer, Jean Cardinal, Tillmann Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, [arXiv:2407.18006](https://arxiv.org/abs/2407.18006), entries A22–A23. Explicitly cites [2], Theorems 3.4 and 3.10, for the complex PSD rank and both CPSD rank hardness cases.  
[4] Anupam Prakash, Jamie Sikora, Antonios Varvitsiotis, Zhaohui Wei, *Completely positive semidefinite rank*, [arXiv:1604.07199](https://arxiv.org/abs/1604.07199). Definitions, PSD-rank comparison, orthogonal PSD-support mechanisms and graph structure are prior.  
[5] Sander Gribling, David de Laat, Monique Laurent, *Matrices with high completely positive semidefinite rank*, [arXiv:1605.00988](https://arxiv.org/abs/1605.00988), LAA 513 (2017), 122–148, [doi:10.1016/j.laa.2016.10.015](https://doi.org/10.1016/j.laa.2016.10.015). CP versus CPSD height separation and connection to quantum correlation dimensions are prior.  
[6] Shitov's earlier CP-rank reduction uses support-separated graph markers to transfer nonnegative rank, not PSD rank; see *A universality theorem for nonnegative matrix factorizations*, [viXra:2101.0167v1](https://vixra.org/pdf/2101.0167v1.pdf), §4. A companion linear positive-definite CP-rank transfer in this research program uses full-rank weighted triangle-free markers and ordinary Gram residuals, which motivated the present simplification. Here the private two-dimensional PSD blocks offer variable off-diagonal entries while the diagonal anchor pair is fixed, and the lower bound uses PSD range orthogonality rather than coordinate support counting. This mathematical relation is disclosed; no generic first hardness claim.

Priority screening on 25 December 2026: direct WRS title/summary catalog (12,447 papers, 12,637 versions), exact DOI 10.1007/s10208-023-09610-1, "cpsd rank hardness", "positive definite cpsd rank", and "PSD rank CPSD transfer" gave no entries; broad "completely positive semidefinite rank" gave numerous adjacent quantum matrix papers, not an immediately matching title. Indexed conventional searches for CPSD threshold hardness, PSD-to-CPSD transfer, Shitov full text, and direct indexed Hexagon/EvidencePress exact terms found the credited general prior but no matching stronger theorem. Internal exact DOI hits one existing quantum divisibility proof citing it, and broad CPSD-rank hits the prior CP (not CPSD) companion and other science notes; no matching internal target was found. These are scoped negative searches, not a conclusive first-priority determination. In particular [2] full text is an explicit outstanding comparison. The exact original mathematical manuscript (18,658 bytes, SHA-256 `5151433927c748b424f7125dfcd7d79e447ee23bccddbba7f13fee35e7d3834a`) received two independent internal mathematical cold audits, both passing: `Shitov-PSD-CPSD-Linear-Rank-Transfer-Director-Independent-Cold-Audit-20261225.md` and `Shitov-Linear-PSD-CPSD-Rank-Transfer-Independent-Taranenko2-Cold-Audit-20261225.md`. These status and attribution revisions do not alter the mathematics. This is a verified internal derivation with novelty explicitly unconfirmed, not an externally peer-reviewed or Lean-formalized result.
