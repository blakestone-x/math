# Exact maximum nullity of the three-layer twisted clique circulants, and a 15-vertex counterexample

2 January 2027. Manuscript with independent mathematical reconstruction.

## Abstract and theorem

Duong, Kroschel, Riddell, Vander Meulen and Van Tuyl (2020), Remark 4.9, ask whether maximum nullity equals zero forcing for the twisted clique-cycle circulants
\[
           C_{mn}(1,m,2m,\ldots,m\lfloor n/2\rfloor).
\]
We give the complete three-layer formula, valid for every \(n\ge3\). Maximum nullity is \(2n-\lfloor(n-1)/2\rfloor\), whereas ordinary zero forcing is \(2n-1\) by the source. Therefore equality fails exactly for \(n\ge5\), with an unbounded linear gap. In particular the connected 15-vertex circulant \(C_{15}(1,3,6)\) has maximum nullity eight and zero forcing number nine. We provide an explicit integer rank-seven symmetric witness as well as a general construction. The rank lower bound uses the skew part of the weighted cyclic wrap matching after an invertible off-diagonal pivot; the attaining construction uses the real Fourier rotation planes and generic symmetric perturbations. It holds with arbitrary signature, not merely PSD matrices.

## 1. Source and notation

The exact source is Linh Duong, Brenda K. Kroschel, Michael Riddell, Kevin N. Vander Meulen and Adam Van Tuyl, *Maximum nullity and zero forcing of circulant graphs*, Special Matrices 8 (2020), 221–234, DOI 10.1515/spma-2020-0106, author PDF https://arxiv.org/pdf/1906.03079 . Their Theorem 4.3 (PDF p.8) computes the zero forcing number of the entire family, their Theorems 4.5 and 4.7 establish equality for four and six layers, and Remark 4.9 (PDF p.10) asks the general equality question for it. Their §6 general concluding question asks equality for all circulant graphs; this theorem also answers that negatively. This is the exact three-layer case, not yet a claim about every other layer count or the separate cycle-on-cycle torus questions.

For \(n\ge3\), let
\[
               G=C_{3n}(1,3,6,\ldots,3\lfloor n/2\rfloor).
\tag{1}
\]
The circulant \(C_N(S)\) has vertex set \(\mathbb Z_N\) and two distinct vertices adjacent iff their difference belongs to \(\{\pm s:s\in S\}\). The graph is connected because difference one is an edge. Split the vertices into three groups, labeled by residue modulo three: each vertex is \(j+3i\), \(0\le j<3,\ i\in\mathbb Z_n\). Each group is a clique of size \(n\); the cross edges are the identity matching between groups 0–1 and 1–2 and a cyclic wrap matching between groups 2–0, obtained by adding one to \(2+3i\) to reach \(0+3(i+1)\). By reversing the cyclic internal indexing if necessary, the bottom-left wrap block has pattern of the cyclic permutation matrix \(P\) with \(P_{i,i-1}=1\), and the top-right block has its transpose pattern. This matches the source torus graph (and reversing \(P\) has no bearing on the results).

Write \(M(G)\) for the maximum nullity of real symmetric matrices whose off-diagonal entries are nonzero exactly at graph edges, diagonals unrestricted; let \(Z(G)\) denote ordinary zero forcing. The source's Theorem 4.3 proves \(Z(G)=2n-1\). The classical inequality \(M\le Z\) follows because kernel entries at any initial forcing set determine the rest, by consecutively applying the matrix row equations at legal sources.

**Theorem.** For every \(n\ge3\),
\[
                 M(G)=2n-\lfloor(n-1)/2\rfloor,\qquad Z(G)=2n-1.
\tag{2}
\]
The same maximum nullity holds for complex Hermitian matrices with the required graph. In particular the gap is \(\lfloor(n-1)/2\rfloor-1\), positive precisely for \(n\ge5\), and unbounded. No claim of a least-order counterexample is made; the fifteen-vertex instance is an explicit example with exact parameters.

## 2. Three layers: exact rank lower bound from the skew cycle

Take any real symmetric matrix with graph \(G_{3,n}\) (the same proof works for complex Hermitian). Its matching block matrices between groups 0–1 and 1–2 are invertible diagonal matrices with all diagonal entries nonzero. By a nonsingular diagonal congruence, choosing the scales sequentially along the two matchings, normalize both to the identity. This preserves the graph and rank. In the Hermitian case use conjugate-transpose congruence: choose the first group's scaling equal to identity, the second to invert the first normalized block, and then choose the third to invert the resulting second matching block; the conjugate-transpose scaling on corresponding row blocks makes the transposed blocks also identity. The wrap block is then a weighted cyclic monomial matrix \(T\), of the same pattern as \(P\), with every cyclic edge weight nonzero. The diagonal blocks are symmetric (Hermitian) with all required off-diagonal entries nonzero. Thus we have a matrix of the form
\[
                           K=
                     \begin{pmatrix}
                            A&I&T^*\\
                            I&B&I\\
                            T&I&C
                     \end{pmatrix}.
\tag{4}
\]
Here and below \(*\) is transpose in the real case and conjugate transpose in the complex case. Pivot on the identity subblock in row group zero and column group one, by swapping that column block to first position. Subtract the first row block times \(B\) on the left from the second row block, and subtract the first row block from the third. Eliminating the remaining top row entries by column operations gives the exact rank formula
\[
             \operatorname{rank} K=n+
                \operatorname{rank}
                   \begin{pmatrix}
                       I-BA&I-BT^*\\
                       T-A&C-T^*
                   \end{pmatrix}.
\tag{5}
\]
In particular
\[
                     \operatorname{rank}K\ge n+\operatorname{rank}(T-A).
\tag{6}
\]
Since \(A=A^*\), the elementary subadditivity of rank yields
\[
                    2\operatorname{rank}(T-A)\ge
                     \operatorname{rank}[(T-A)-(T-A)^*]
                       =\operatorname{rank}(T-T^*).
\tag{7}
\]
The form \(T-T^*\) is weighted skew adjacency of an \(n\)-cycle. Write \(T_{i,i-1}=p_i\ne0\). Its kernel vectors satisfy, in cyclic coordinates,
\[
                            p_i x_{i-1}-\overline{p_{i+1}} x_{i+1}=0
\tag{8}
\]
(the bar is omitted over the reals). Because the coefficients on both neighbors are nonzero and the two neighbors are distinct for \(n\ge3\), two consecutive initial coordinates determine a kernel vector by the recurrence; the final cyclic equations can only restrict those choices further. The kernel dimension is therefore at most two and the rank is at least \(n-2\). Over the reals one may also use evenness of skew-matrix rank, but it is not necessary: combining (6)–(8) and integrality gives
\[
                  \operatorname{rank}K\ge
                n+\left\lceil\frac{n-2}{2}\right\rceil
                  =n+\left\lfloor\frac{n-1}{2}\right\rfloor .
\tag{9}
\]
This is the required lower bound for arbitrary signed matrices. In particular for \(n=5\) it already gives \(M(G_{3,5})\le8<Z(G_{3,5})=9\), irrespective of the attaining construction next.

## 3. Three layers: matching general real symmetric construction

Take the unweighted real cyclic permutation \(P\). Put \(r=\lfloor(n-1)/2\rfloor\). Its standard real Fourier decomposition consists of \(r\) mutually orthogonal two-dimensional rotation planes with angles \(\theta_j=2\pi j/n\in(0,\pi)\), \(1\le j\le r\), together with the real eigenline of eigenvalue \(1\) and (if \(n\) is even) the eigenline of eigenvalue \(-1\). This follows from Fourier diagonalization of the cyclic shift and grouping conjugate characters into real cosine and sine vectors. Each standard coordinate vector has a nonzero projection into each such plane, because the cosine and sine values at that coordinate cannot both vanish. In the \(j\)-th plane choose oriented orthonormal vectors \(e_j,f_j\) giving the rotation matrix
\[
                              \begin{pmatrix}c_j&-s_j\\ s_j&c_j\end{pmatrix},
                   \qquad c_j=\cos\theta_j,\quad s_j=\sin\theta_j>0 .
\]
Define \(n\times r\) real matrices \(X,Y\) by their columns
\[
                         X_j=e_j,\qquad
                         Y_j=t_j e_j-2s_j f_j ,
\tag{10}
\]
where \(t_j\) is real. Then
\[
                     XY^{\mathsf T}-YX^{\mathsf T}=P-P^{\mathsf T}.
\tag{11}
\]
Indeed in each plane the antisymmetric part of \(e_j(t_j e_j-2s_jf_j)^{\mathsf T}\) is \(\begin{pmatrix}0&-2s_j\\2s_j&0\end{pmatrix}\), exactly the antisymmetric part of the rotation, and it vanishes on the real eigenlines. Thus \(A=P-XY^{\mathsf T}\) is symmetric. Its block in the \(j\)-th rotation plane is
\[
                              \begin{pmatrix}c_j-t_j&s_j\\s_j&c_j\end{pmatrix},
\]
and on real eigenlines it equals \(P\). For each \(j\), choose \(t_j\) avoiding any root of the affine determinant \(c_j(c_j-t_j)-s_j^2\); if \(c_j=0\) the determinant is already \(-s_j^2\ne0\). This makes \(A\) invertible.

Put \(F=-A^{-1}Y\). We may ensure simultaneously that **each row of \(X\) and each row of \(F\) is nonzero**, before imposing dense off-diagonals on \(A\). Indeed every \(X_j=e_j\) and \(F_j=-A^{-1}Y_j\) is a nonzero vector in its rotation plane. Rotating the chosen orthonormal basis by an arbitrary angle in that plane commutes with \(P\), preserves the above formulas and determinants, and rotates both these nonzero vectors by the same angle. Each coordinate functional restricts nontrivially to that plane, as noted above. Therefore only finitely many angles can make a given coordinate of either of these vectors vanish; avoid all such angles, separately for each plane. This ensures every row is nonzero (in fact every entry is nonzero at this stage).

Now vary \(Y\) to \(Y+X D\) with a small real symmetric \(r\times r\) matrix \(D\). This preserves (11), since the added term \(XDX^{\mathsf T}\) is symmetric. Replace \(A\) accordingly by \(A-XDX^{\mathsf T}\) and \(F\) by \(-A^{-1}Y\) for the new choices. Invertibility of \(A\) and nonzeroness of every row of \(F\) persist in an open neighborhood of \(D=0\) by continuity. The rows of \(X\) remain nonzero. Each off-diagonal entry of \(A-XDX^{\mathsf T}\) is a nonconstant affine function of \(D\): its variable part is \(-x_i D x_j^{\mathsf T}\) with both row vectors nonzero, and this linear form is nonzero as follows by taking a rank-one test matrix \(ww^{\mathsf T}\) where \(w\) has nonzero dot products with both row vectors. Consequently a finite union of proper affine zero sets cannot fill that small open neighborhood. Choose \(D\) there avoiding all of them. With these final \(X,Y,A,F\), \(A\) is symmetric invertible and all off-diagonals are nonzero. Formula (11) still gives
\[
                     A=P-XY^{\mathsf T}=P^{\mathsf T}-YX^{\mathsf T},
             \qquad I-A^{-1}P^{\mathsf T}
                        =-A^{-1}YX^{\mathsf T}=FX^{\mathsf T}.
\tag{12}
\]

Choose a symmetric positive definite \(r\times r\) matrix \(H\), and set
\[
                 B=A^{-1}+FHF^{\mathsf T},\qquad
                 C=PA^{-1}P^{\mathsf T}+XH^{-1}X^{\mathsf T}.
\tag{13}
\]
By the nonzeroness of every row of \(F\) and \(X\), each off-diagonal entry is a nonconstant affine function of \(H\) or of \(H^{-1}\), respectively. The finite proper affine zero sets have empty interior, and inversion is a homeomorphism of the positive definite cone. Thus choose \(H\) in that open cone avoiding their union; then both \(B,C\) are symmetric with no zero off-diagonal. This completes the graph requirement for the three diagonal blocks of
\[
                           K=
                     \begin{pmatrix}
                            A&I&P^{\mathsf T}\\
                            I&B&I\\
                            P&I&C
                     \end{pmatrix}.
\tag{14}
\]
Take its symmetric Schur complement relative to the invertible \(A\). Using (12)–(13), it is exactly
\[
               \begin{pmatrix}
                       FHF^{\mathsf T}&FX^{\mathsf T}\\
                       XF^{\mathsf T}&XH^{-1}X^{\mathsf T}
               \end{pmatrix}
               =
                  \begin{pmatrix}F\\XH^{-1}\end{pmatrix}
                           H
                  \begin{pmatrix}F\\XH^{-1}\end{pmatrix}^{\mathsf T}.
\tag{15}
\]
The bottom block \(XH^{-1}\) has column rank \(r\) since \(X\) consists of distinct orthonormal vectors and \(H\) is invertible. Hence (15) has rank exactly \(r\), and by Schur complementation (14) has rank \(n+r\). It is real symmetric and has exactly graph \(G_{3,n}\); no positivity of the full matrix was required. Combining with (9) proves the exact maximum-nullity formula (2) in both signed field classes.

### 3.1 Explicit integer witness at fifteen vertices

Here is an independent fully rational special case for \(n=5\), with \(P\) the cyclic shift \(P_{i,i-1}=1\). Let
\[
 A=\begin{pmatrix}
 2&3&-2&2&-4\\3&4&-1&2&-7\\-2&-1&3&-2&3\\
 2&2&-2&2&-3\\-4&-7&3&-3&12
 \end{pmatrix},\qquad
 D=\begin{pmatrix}
 17&7&-7&-22&6\\7&2&-2&-8&2\\-7&-2&3&9&-2\\
 -22&-8&9&29&-7\\6&2&-2&-7&2
 \end{pmatrix}.
\]
Direct integer multiplication gives \(AD=I_5\). Take
\[
 X=\begin{pmatrix}1&0\\1&1\\-1&1\\1&-1\\-2&-1\end{pmatrix},
 \qquad
 F=\begin{pmatrix}-5&-12\\-2&-4\\2&5\\7&15\\-2&-4\end{pmatrix}.
\]
A further direct integer identity is \(I_5-DP^{\mathsf T}=FX^{\mathsf T}\).
Set \(B=D+FF^{\mathsf T}\), \(C=PDP^{\mathsf T}+XX^{\mathsf T}\), namely
\[
 B=\begin{pmatrix}
186&65&-77&-237&64\\65&22&-26&-82&22\\-77&-26&32&98&-26\\
-237&-82&98&303&-81\\64&22&-26&-81&22
\end{pmatrix},\quad
 C=\begin{pmatrix}
3&7&1&-1&-9\\7&19&7&-7&-25\\1&7&4&-4&-7\\
-1&-7&-4&5&8\\-9&-25&-7&8&34
\end{pmatrix}.
\]
All off-diagonals of \(A,B,C\) are nonzero; they are symmetric. In (14) their Schur complement on \(A\) is exactly the rank-two Gram matrix of the stacked \(F,X\) columns, since these have column rank two (already the first two rows of \(X\) are independent). Thus (14) is a 15-by-15 integer symmetric matrix with the required graph and rank seven. Together with (9), this certifies \(M=8\) exactly on \(G_{3,5}=C_{15}(1,3,6)\), while Duong et al. Theorem 4.3 gives \(Z=9\). The companion integer checker verifies these matrix products, graph support, and rank argument without floating point arithmetic.


## 4. Source and scope

The zero forcing number and the relevant open question are from [D20] above, with no novelty claim for the known \(Z\) formula. The exact unrestricted signed rank is the new result; it yields an explicit negative answer to the full circulant equality question. The earlier source's small cases with \(n=3,4\) (where equality holds) are not claimed as first results, while the new formula treats every \(n\). The witness is real symmetric, not asserted PSD or circulant. The proof of the lower bound covers every possible real symmetric and complex Hermitian matrix, not just the displayed constructions.

Our separate tower paper, https://github.com/blakestone-x/math/blob/8854c91b9c9a9b592ec397c787a07dbe80740f3c/Graph-Theory/DuongKroschelRiddellVanderMeulenVanTuyl-CirculantMaximumNullityZeroForcing-ExplicitCounterexamples-UnboundedGap-LexicographicTowers-20270102/proof.md , gives a different family of counterexamples by dimension and forcing recurrences. No part of that proof is needed for the present torus calculation.

[D20] L. Duong, B. K. Kroschel, M. Riddell, K. N. Vander Meulen, A. Van Tuyl, *Maximum nullity and zero forcing of circulant graphs*, Special Matrices 8 (2020), 221–234, DOI 10.1515/spma-2020-0106. Actual author PDF https://arxiv.org/pdf/1906.03079 , Theorem 4.3, Remark 4.9 and §6. Verification: independent director, prior and combinatorics mathematical reconstructions of the entire argument passed. The portable exact integer diagnostic `DuongThreeLayer15-ExactIntegerRankSevenCertificate.js` passed BigInt replay of the inverse and cross Schur identities, full graph support (15 vertices, 45 edges), and rank seven; the director independently recomputed the same block identities. The actual Duong et al. Theorem 4.3 and Remark 4.9 text were directly checked. Fresh direct and dual native current WRS (14,045 entries)/AIRR (5,394 entries) screens at 14:23 UTC January 2 found no exact antecedent to this three-layer rank formula. Nearest actual records concerned connected forcing for clique/cycle blocks with articulation, cyclic rank words, and ordinary forcing on bipartite graphs with one cubic shore; none covers the twisted clique-layer maximum-nullity problem. Native twisted double-loop distance/SNF work concerns different parameters. These are scoped internal proof and literature checks, not external review or a least-order claim.
