# The real-to-complex factor-width rank ratio can attain its sharp upper bound two

2 January 2027. Exact rank-five rational witness, strengthening the 2026 Shitov counterexample. 

## 1. Problem, prior result, and main theorem

For a real or complex Hermitian positive semidefinite matrix \(A\) of order \(n\), its factor-width-\(k\) rank \(\operatorname{frank}_{\mathbb F}(A,k)\), where \(\mathbb F=\mathbb R\) or \(\mathbb C\), is the smallest number of columns in a factorization \(A=QQ^*\) with \(Q\) over \(\mathbb F\) and at most \(k\) nonzero entries in each column. For a real matrix with finite such rank, Johnston, Moein and Plosker established the inequality
\[
 \operatorname{frank}_{\mathbb C}(A,k)
 \le\operatorname{frank}_{\mathbb R}(A,k)
 \le 2\operatorname{frank}_{\mathbb C}(A,k) .                 \tag{1}
\]
Their Corollary 1 in *The factor width rank of a matrix*, Linear Algebra Appl. 716 (2025), 32–59, DOI [10.1016/j.laa.2025.03.016](https://doi.org/10.1016/j.laa.2025.03.016), follows by replacing every complex column by its real and imaginary parts: the real part of \(zz^*\) equals \(xx^T+yy^T\) for \(z=x+iy\). The support of each real vector is contained in that of \(z\). Their Question 1 asked whether the real and complex ranks always agree. They proved equality for \(k=1,2,n\).

**Exact adverse prior, explicitly credited.** Yaroslav Shitov, *Using the FitzGerald–Horn theorem with GPT-5.5*, July 10, 2026, DOI [10.13140/RG.2.2.24873.15204](https://doi.org/10.13140/RG.2.2.24873.15204), already answered Question 1 negatively. His Theorem 7 constructs a real \(20\times20\) rank-four Gram matrix whose complex factor-width-15 rank is four and whose real factor-width-15 rank exceeds four. That primary manuscript also proves the separate Johnston–Moein–Plosker Hadamard-power Conjecture 1 by a local FitzGerald–Horn/Schur argument. Neither discovery is claimed here; both were independently encountered and set aside on finding his actual primary text. The present result answers the quantitative extremal question suggested by (1), which is stronger than strict inequality.

**Theorem 1 (sharp attainment).** There exists a real symmetric rational positive semidefinite \(55\times55\) matrix \(A\) of rank five for which
\[
 \operatorname{frank}_{\mathbb C}(A,44)=5,\qquad
 \operatorname{frank}_{\mathbb R}(A,44)=10.                      \tag{2}
\]
In particular the factor two in (1) is exactly attainable. The witness and proof of both minimal ranks are finite, rational, and explicit: no numerical optimization or asymptotic limiting separation is needed. Moreover Section 6 proves that ordinary rank five is the least possible for exact factor-two saturation.

The construction separates two tasks. First identify five real two-dimensional planes \(P_j\subset\mathbb R^5\) for which the fifteen symmetric rank-two coefficients are independent while a complex orthonormal basis has its \(j\)-th vector in the complexified \(P_j\). Then encode membership in a union of those planes as an exact sparsity constraint on an ordinary Gram factorization.

## 2. Exact five-plane unitary certificate

Use the following integer matrices:
\[
 X=\begin{pmatrix}
12500&-2025&2700&-2304&1728\\
0&12500&0&0&0\\
0&2700&10000&300&-9600\\
0&0&-7500&6400&-4800\\
0&-2880&6000&7680&4240
\end{pmatrix},\qquad
Y=\begin{pmatrix}
0&-2160&4500&5760&3180\\
0&0&0&7500&-5625\\
0&4500&3375&-2880&2160\\
0&6000&0&5625&7500\\
9375&2700&-3600&3072&-2304
\end{pmatrix}.
\]
Write \(D=15625=5^6\) and let \(x_j\), \(y_j\) be the \(j\)-th columns of \(X/D\), \(Y/D\), respectively. The complex matrix \(U=(X+iY)/D\) is unitary. For a short independent structural verification use row rotations acting on indices \(0,\ldots,4\) (zero-based). At every step let \(c=4/5\), \(s=3/5\). A real rotation \(R_{ab}\) multiplies the pair of selected rows by
\[
 \begin{pmatrix}c&s\\-s&c\end{pmatrix},
\]
and a complex rotation \(C_{ab}\) multiplies them by
\[
 \begin{pmatrix}c&is\\is&c\end{pmatrix}.
\]
Both are unitary and leave the other rows fixed. Starting from the identity, apply, in the displayed temporal order,
\[
 R_{43},\quad C_{13},\quad R_{23},\quad C_{34},
 \quad R_{42},\quad C_{40}.
\]
Multiplying all entries by \(5^6\) gives the displayed \(X+iY\). Equivalently, a direct integer check gives \(XX^T+YY^T=D^2I_5\) and \(YX^T-XY^T=0\). In particular,
\[
 I_5=\sum_{j=1}^5(x_jx_j^T+y_jy_j^T)
     =\sum_{j=1}^5(x_j+iy_j)(x_j+iy_j)^*.                  \tag{3}
\]

We need the additional, much stronger property that the following fifteen matrices form a real basis of \(\operatorname{Sym}_5(\mathbb R)\):
\[
 x_jx_j^T,\quad y_jy_j^T,\quad x_jy_j^T+y_jx_j^T
                    \quad(j=1,\ldots,5).                    \tag{4}
\]
Here is a small exact finite certificate. Use the integer columns \(X_j,Y_j\), i.e. multiply every listed matrix by \(D^2\). Form a \(15\times15\) integer matrix \(M\) by using the upper triangular coordinate order \((a,b)\), \(1\le a\le b\le5\), lexicographically, and concatenating the three columns for each consecutive \(j\) in the order of (4). Then
\[
                     \det M\equiv15\pmod {101}.             \tag{5}
\]
This may be checked by the simple elimination diagnostic in the companion file, or by integer fraction-free elimination. Since 101 is prime and the residue is nonzero, this proves real and rational linear independence exactly. The test is not a floating-point approximation.

Define \(P_j=\operatorname{span}_{\mathbb R}\{x_j,y_j\}\). Every \(P_j\) has dimension two. Indeed if \(x_j,y_j\) were dependent, its three matrices in (4) could not be independent. In particular the orthogonal complement \(P_j^\perp\) has dimension three. Moreover any two distinct planes have intersection \(\{0\}\): a nonzero \(v\) in their intersection would give the same nonzero matrix \(vv^T\) in the spans of the two corresponding triples of (4), contradicting independence. Finally the direct-sum statement
\[
 \operatorname{Sym}_5(\mathbb R)=
 \bigoplus_{j=1}^5 \{Z\in\operatorname{Sym}_5(\mathbb R):
                              \operatorname{im}Z\subset P_j\} \tag{6}
\]
holds. Indeed the space indexed by \(j\) is naturally the three-dimensional space of symmetric forms on \(P_j\), with the indicated three independent generators.

## 3. Encode the union of planes by exact sparsity

For every \(j\), choose a rational ordered basis \(b_{j,0},b_{j,1},b_{j,2}\) of \(P_j^\perp\). This can be entirely deterministically specified, if desired: take the nullspace of the \(2\times5\) rational matrix with rows \(x_j^T,y_j^T\); row-reduce and use the standard basis of its three increasing-index free variables. For each integer \(t=0,\ldots,10\), take a row vector
\[
                 w_{j,t}^T=b_{j,0}^T+t b_{j,1}^T+t^2 b_{j,2}^T.
\]
Let \(W\) be the \(55\times5\) real rational matrix consisting of these rows, ordered first by \(j\), then by \(t\). Each block of eleven rows spans \(P_j^\perp\): any three distinct parameter values give independent coefficient vectors by the Vandermonde determinant. The row span of \(W\) is all of \(\mathbb R^5\), since \(\ker W=\bigcap_jP_j=\{0\}\).

The key property, equally valid over the two ground fields, is
\[
 \#\operatorname{supp}(Wz)\le 44
 \quad\Longleftrightarrow\quad
 z\in\bigcup_{j=1}^5(P_j\otimes_{\mathbb R}\mathbb F).          \tag{7}
\]
If \(z\) belongs to one of the planes (or its complexification), all eleven rows of that block annihilate it. Conversely, if \(z\) belongs to none, then in each block the degree-at-most-two polynomial
\[
 w_{j,t}^Tz=b_{j,0}^Tz+t b_{j,1}^Tz+t^2 b_{j,2}^Tz
\]
is nonzero, because the three basis vectors span the orthogonal complement (the defining equations complexify over \(\mathbb C\)). It has at most two distinct roots in the field, and therefore at most two of the eleven entries of that block vanish. Across all five blocks at most ten entries vanish, leaving at least 45 nonzeros. This proves (7), including \(z=0\).

Set \(A=WW^T\). It is a real rational positive semidefinite Gram matrix, of rank five.

## 4. Exact minimal complex and real ranks

The complex factorization \(A=(WU)(WU)^*\) has five columns, each of width at most 44 by (7), since the \(j\)-th column of \(U\) belongs to \(P_j\otimes\mathbb C\). No factorization can have fewer than five columns because \(\operatorname{rank}A=5\). This proves the first equality in (2).

For the real lower bound consider any factorization \(A=QQ^T=\sum_{\ell=1}^m q_\ell q_\ell^T\) with real columns of support size at most 44. Its column range lies in \(\operatorname{ran}A=\operatorname{ran}W\), since \(\ker(QQ^T)=\ker Q^T\). Consequently there are unique real vectors \(z_\ell\in\mathbb R^5\) with \(q_\ell=Wz_\ell\), as \(W\) has full column rank. Multiplying \(W(\sum_\ell z_\ell z_\ell^T)W^T=WW^T\) by any left inverse of \(W\) on the left and its transpose on the right gives
\[
                       \sum_\ell z_\ell z_\ell^T=I_5.          \tag{8}
\]
By (7), every nonzero \(z_\ell\) lies in one and only one \(P_j\). Group the summands by that index into
\[
 B_j=\sum_{\ell:z_\ell\in P_j,\ z_\ell\ne0}z_\ell z_\ell^T,
 \qquad B_j\succeq0,\quad \operatorname{im}B_j\subset P_j.
\]
The decomposition (6) makes the equality \(\sum_j B_j=I_5\) unique. By (3) that unique solution is
\[
                        B_j=x_jx_j^T+y_jy_j^T.
\]
Every \(B_j\) has rank two, since \(\{x_j,y_j\}\) is linearly independent. Every group therefore needs at least two nonzero real columns; in total \(m\ge10\). Conversely, the ten columns \(Wx_j,Wy_j\) provide an exact real factorization by (3), each of width at most 44 by (7). This proves the second equality in (2).

Observe that a failure of a square real orthogonal factorization alone would give only \(m>5\); the direct-sum certificate (6) is what rules out all intermediate counts six, seven, eight and nine. It is precisely this strengthening that saturates the factor-two bound.

## 5. General reusable construction and extension

The proof yields a general finite-dimensional reduction. Suppose \(U\in\mathbb C^{r\times r}\) is unitary with columns \(u_j=x_j+iy_j\), and the \(3r\) real symmetric matrices \(x_jx_j^T,y_jy_j^T,x_jy_j^T+y_jx_j^T\) are linearly independent. Assume \(r\ge3\). Set \(M=r(r-3)+1\), \(n=rM\), \(k=(r-1)M\). Encode each two-plane using \(M\) rows of the rational or real moment curve of degree \(r-3\) in its \((r-2)\)-dimensional orthogonal complement. For a vector outside every plane the number of zero entries is at most \(r(r-3)=M-1\); inside one plane at least \(M\). Each group spans (indeed \(M\ge r-2\) for \(r\ge3\)), and independence implies pairwise trivial plane intersection. Thus (7) remains exact and the same proof gives
\[
              \operatorname{frank}_{\mathbb C}(A,k)=r,\qquad
              \operatorname{frank}_{\mathbb R}(A,k)=2r.        \tag{9}
\]
This is a sufficient construction criterion, not a necessary classification of all equality cases.

For every positive integer \(q\), take the block diagonal direct sum of \(q\) copies of the particular five-dimensional rational complex unitary from Section 2, now in dimension \(r=5q\). Its \(3r\) matrices in the criterion are independent: each occupies its own five-dimensional coordinate block, and (4) holds separately there. The construction just given gives real rational matrices of arbitrarily large rank with exactly the ratio two. Note that this uses a new global row encoding at each rank, rather than assuming an unproved direct-sum additivity law for factor-width rank.

No assertion is made about the smallest order \(n\) or smallest width \(k\) permitting exact equality in (1), nor about equality restricted to entrywise nonnegative matrices. The ordinary-rank minimum is proved separately below. The original strict-inequality question is Shitov's established antecedent. Our theorem proves the stronger sharp extremal constant and an explicit finite family.

## 6. Exact minimum ordinary rank for saturation

The construction's ordinary rank five is the smallest possible for equality in the factor-two bound. More generally, let \(A\ne0\) be any real positive semidefinite matrix of ordinary rank \(r\), with finite complex width-\(k\) rank \(N\), and suppose
\[
               \operatorname{frank}_{\mathbb R}(A,k)=2N.       \tag{10}
\]
Then necessarily \(3N\le r(r+1)/2\), so \(r\ge5\).

To prove this, take a minimal complex representation \(A=\sum_{j=1}^N u_ju_j^*\), with \(u_j=x_j+iy_j\), \(x_j,y_j\) real. For every \(j\) its real and imaginary parts lie in the real subspace \(E=\operatorname{ran}_{\mathbb R}A\). Indeed for any real \(z\in\ker A\), the equality \(z^*Az=\sum_j|z^*u_j|^2=0\) forces \(z^Tx_j=z^Ty_j=0\). Also each pair occupies at most \(k\) original coordinates, because both supports are contained in that of the complex column. Put \(B_j=x_jx_j^T+y_jy_j^T\), and \(P_j=\operatorname{span}_{\mathbb R}\{x_j,y_j\}\). The realification identity gives \(A=\sum_j B_j\). Under (10), every \(B_j\) must have rank two: if one had rank at most one, its contribution to the realification could be replaced by at most one real rank-one column supported on the same coordinates, contradicting (10).

Consider the linear summation map
\[
 \bigoplus_{j=1}^N \operatorname{Sym}(P_j)\longrightarrow
            \operatorname{Sym}(E),\qquad (H_j)_j\longmapsto\sum_jH_j,
                                                               \tag{11}
\]
where \(\operatorname{Sym}(P_j)\) is the three-dimensional space of real symmetric operators on the ambient Euclidean space with range contained in \(P_j\). If this map had a nontrivial kernel, choose symmetric \(H_j\) in that kernel, not all zero. Change every sign simultaneously if necessary so that one \(H_j\) has a strictly negative quadratic value on its \(P_j\). For \(t\ge0\) small, all \(B_j+tH_j\) are still positive definite on their respective \(P_j\) because \(B_j\) is positive definite there; all vanish identically on \(P_j^\perp\). For some finite positive \(t\) at least the selected block ceases to be positive semidefinite. The set of \(t\ge0\) for which all blocks remain positive semidefinite is the intersection of closed convex intervals (linear matrix pencils), contains a neighborhood of zero within the half-line, and is bounded above. At its maximum \(t_*>0\), at least one block is singular on its plane, or else strict positivity of the finitely many restrictions would allow a larger value. We have
\[
 \sum_j(B_j+t_*H_j)=A,\qquad B_j+t_*H_j\succeq0.
\]
Each summand still uses only the original coordinates of \(u_j\): its range is contained in \(P_j\) and it is symmetric. Spectral decomposition therefore writes each summand as at most two real rank-one matrices of support at most \(k\), and one uses at most one. This contradicts (10). Hence (11) is injective.

Since \(\dim E=r\), the injectivity forces
\[
                       3N\le\binom{r+1}{2}.                   \tag{12}
\]
The ordinary matrix rank satisfies \(N\ge r>0\). Combining these inequalities gives \(6\le r+1\), hence \(r\ge5\). The witness of Theorem 1 has \(r=N=5\), so it attains the minimum permissible nonzero ordinary rank and saturates (12) as well. 

This argument provides a general necessary condition for exact factor-two saturation: in *every* minimal complex width-\(k\) decomposition the independent two-plane symmetric coefficient spaces must sum directly. It does not assert this condition sufficient for arbitrary \(A\), because other real support patterns could allow shorter representations. The separate exact support encoding (7) supplies sufficiency for the constructed family.

## References

- Nathaniel Johnston, Shirin Moein, Sarah Plosker, *The factor width rank of a matrix*, LAA 716 (2025), 32–59, DOI 10.1016/j.laa.2025.03.016. Author version arXiv:2405.11556; actual published Corollary 1 and Question 1 in §2.2.
- Yaroslav Shitov, *Using the FitzGerald–Horn theorem with GPT-5.5*, July 10, 2026, DOI 10.13140/RG.2.2.24873.15204. Author-posted primary manuscript https://www.researchgate.net/publication/408732286_Using_the_FitzGerald--Horn_theorem_with_GPT-55. Actual §2 Theorem 7 gives order 20 width 15, complex rank four, real rank strictly larger; §1 solves fractional-power conjecture. The union-of-planes sparsity device is conceptually related to his block vanishing construction; our new ingredient is independent complete symmetric coefficient spaces, forcing every local rank and the exact factor two.
- Erik Boman, Doron Chen, Ojas Parekh, Sivan Toledo, *On factor width and symmetric H-matrices*, LAA 405 (2005), 239–248, classical factor width definition.

Mathematical proof and exact diagnostic independently reviewed; see verification record below.


## Verification and scoped source record

The exact diagnostic `FactorWidthRank-SharpRealComplexRatioTwo-ExactDiagnostic-20270102.js` (1,603 bytes) independently checks the integer complex unitarity identities and the determinant residue 15 modulo 101. Its V8 replay returned PASS for 25 integer Gram entries and all fifteen symmetric coefficients. The deduction of counts 5 and 10 is the mathematical argument, not an empirical low-rank fitting search.

- Independent prior/math audit: HARD, first on the 12,964-byte core, including independent transcription of X and Y and exact modular elimination with residue 15; then on the 16,668-byte version including the rank-minimal perturbative section. Reconstructed rational support encoding, local symmetric coefficient independence, lifting real factors, rank-two uniqueness, arbitrary multiple-of-five family, and the injectivity/dimension bound.
- Independent combinatorics audit: HARD on the complete 16,668-byte mathematical version, including rational unitary and determinant, exact plane membership, uniqueness of every PSD block, and finite first-singular boundary perturbation giving rank minimality.
- Fresh title/abstract screen of WRS 14,045 and AIRR 5,380 records returned no factor-width rank/ratio match; separate targeted exact current search found the cited Shitov antecedent and the recently published Shaked–Monderer article *On factor-width ranks*, LAA 752 (2027), 308–331, DOI [10.1016/j.laa.2026.09.011](https://doi.org/10.1016/j.laa.2026.09.011), whose actual abstract covers width-two ranks, width-three bounds, and improved upper bounds; its full published text was not accessible in the focused search. No exact sharp field-ratio saturation was found in that abstract. This is a scoped search, not a proof of priority.
- Another adjacent primary deposit, M. Nowicki and Eve, *Counterexamples to Direct-Sum Additivity of Factor-Width-k Rank for Every k ≥ 4 over the Real and Complex Fields*, October 4, 2026, DOI [10.5281/zenodo.23140997](https://doi.org/10.5281/zenodo.23140997), concerns joint versus separate block factorizations over each field, with a 50% supremal saving and attained rank-dependent absolute count ceilings. Its description explicitly distinguishes its nonattained 50% limit from finite counterexamples. We acknowledge its related sparse-ray encoding; its objective is not the ratio of real and complex factor-width ranks of a single real matrix considered here.
