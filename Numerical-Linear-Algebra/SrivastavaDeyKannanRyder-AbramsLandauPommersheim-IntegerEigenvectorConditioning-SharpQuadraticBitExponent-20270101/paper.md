# The quadratic bit exponent of eigenvector conditioning for bounded integer matrices

## Abstract

Srivastava's 2023 survey, Question 4, asks for the optimal bound on the best eigenvector condition number of diagonalizable integer matrices; the estimate there has logarithm of order \(\widetilde O(an^3)\), where \(a\) is the entry bit length. We prove an upper bound with \(\widetilde O(an^2)\), including repeated eigenvalues without assuming that the characteristic polynomial is squarefree. We also establish a matching lower bound \(\Omega(an^2)\) for all integer height bounds at least one, even for zero-one matrices at height one, up to the logarithmic factor in dimension of the upper bound. Thus the optimal bit exponent is quadratic, in the logarithmic-factor convention of the source, and is exactly quadratic in dimension and linear in entry bit length when the height is at least a fixed positive power of dimension. The upper argument uses all pairwise eigenvalue differences together via the discriminant of the squarefree minimal polynomial, avoiding a repeated worst-gap estimate. The lower argument uses the large characteristic-polynomial family of Abrams, Landau, Pommersheim and Srivastava, restricted to simple spectra with just a common zero, and an integer triangular coupling which preserves diagonalizability at this shared eigenvalue. A close pair of *different* irreducible eigenvalues then forces a large spectral projection in the coupled matrix. The prior small-eigenvalue-gap results alone do not imply large eigenbasis condition numbers; our construction makes that implication quantitative. No runtime improvement for the full Jordan-form algorithm is asserted.

## 1. The statement and its exact source

Let \(n\ge 2\), \(H\ge1\) be integers, and write
\[
K(n,H)=\max\{\kappa_{\rm eig}(A): A\in\mathbb Z^{n\times n},
\ |A_{ij}|\le H,\ A\text{ diagonalizable over }\mathbb C\},
\qquad
\kappa_{\rm eig}(A)=\inf_{A=VDV^{-1}}\|V\|_2\|V^{-1}\|_2,
\]
where \(D\) is diagonal and no normalization restriction is imposed in the infimum. This is precisely the condition number in Eq. (5) of Srivastava [1]. A normalized eigenbasis means every column of \(V\) is of Euclidean norm one; our upper bound constructs one and our lower bound holds even without that normalization.

**Theorem.** For all such matrices, if \(m\) is the number of distinct eigenvalues, then
\[
\kappa_{\rm eig}(A)\le m(2nH)^{m(m-1)/2}. \tag{1}
\]
The same bound holds for at least one normalized eigenbasis. There are absolute constants \(c>0\) and \(n_0\) such that, uniformly for integers \(H\ge1\) and \(n\ge n_0\),
\[
\exp(c n^2\log(H+1))\le K(n,H)\le n(2nH)^{n(n-1)/2}. \tag{2}
\]
The lower bound can be realized with **nonnegative** integer entries. More precisely, for each sufficiently large power of two \(k\) and each integer \(h\ge2\) coprime to five we construct a diagonalizable matrix of dimension \(4k+2\), entries in \(\{0,\ldots,h\}\), satisfying
\[
\kappa_{\rm eig}(A)\ge
\frac{h^{(k^2-3)/2}}{C\,5^{(2k-3)/2}(2k+1)((2k+1)h)^{2k}} \tag{3}
\]
for one absolute constant \(C\). Its only repeated eigenvalue is zero, with algebraic and geometric multiplicity two.

In particular, writing \(a=\log_2(H+1)\), the optimal worst-case logarithmic order is between \(c'a n^2\) and \(O(n^2(a+\log n))\). For \(H\ge n^\varepsilon\) at any fixed \(\varepsilon>0\) these two expressions have the same order \(\Theta_\varepsilon(n^2\log H)\). For \(1\le H<n^\varepsilon\), the asserted matching is up to logarithmic factors in dimension, not an exact constant or an elimination of every logarithm. In the \(O^*\) notation of [1], \(2^{O^*(an^2)}\) replaces the previous \(2^{O^*(an^3)}\) upper bound, and its quadratic exponent and linear height exponent cannot be improved in that convention. The height-one lower bound holds already for zero-one matrices, by the additional lift in §5.1.

The source is N. Srivastava, *The Complexity of Diagonalization*, [arXiv:2305.10575v1](https://arxiv.org/html/2305.10575v1), invited ISSAC 2023 survey, Section 2, actual Eq. (5), Eq. (6) and Question (Q4). The stated source upper estimate comes from Dey–Kannan–Ryder–Srivastava [2], whose §4 discussion and concluding questions also discuss the same bottleneck. Their results include algorithms for the more general Jordan form, which need control of specific similarities involving a Frobenius canonical form. Here we answer the optimum-condition-number question for diagonalizable matrices using a different eigenbasis and not a runtime claim for their algorithm.

## 2. Upper bound: isolating one eigenvalue in the integer discriminant

Let the distinct eigenvalues be \(\lambda_1,\ldots,\lambda_m\). Since \(A\) is diagonalizable, its minimal polynomial over \(\mathbb C\) is
\[
p(z)=\prod_{i=1}^m(z-\lambda_i).
\]
It is the squarefree part of the monic integer characteristic polynomial of \(A\); indeed take the quotient by its monic greatest common divisor with its derivative over \(\mathbb Q\). Factoring into monic irreducible integer polynomials by Gauss's lemma shows that \(p\in\mathbb Z[z]\), including when the characteristic polynomial has repeated roots. Its discriminant is a nonzero integer. Thus
\[
1\le |\operatorname{disc}p|^{1/2}
   =\prod_{1\le j<\ell\le m}|\lambda_j-\lambda_\ell|. \tag{4}
\]
All eigenvalues satisfy \(|\lambda_j|\le\|A\|_2\le nH\). Fix \(i\). Separate the factors involving \(i\) in (4), bounding every remaining factor from above by \(2nH\). This proves
\[
\prod_{j\ne i}|\lambda_i-\lambda_j|\ge
(2nH)^{-(m-1)(m-2)/2}. \tag{5}
\]
The spectral projection \(P_i\) of \(A\) onto the eigenspace \(E_i\) for \(\lambda_i\), along the sum of all other eigenspaces, is exactly the polynomial
\[
P_i=\prod_{j\ne i}\frac{A-\lambda_j I}{\lambda_i-\lambda_j}.
\]
This is verified by its actions on the eigenspace direct sum, without any assumption on the dimension of \(E_i\). Each numerator norm is at most \(2nH\). Submultiplicativity and (5) therefore give
\[
\|P_i\|_2\le (2nH)^{m(m-1)/2}. \tag{6}
\]
For \(m=1\), both products are empty and \(P_1=I\), with the same bound.

For completeness, let \(U_i\) be an isometry from \(\mathbb C^{\dim E_i}\) onto \(E_i\) (its columns are an orthonormal basis of that eigenspace), and concatenate \(V=[U_1\ \cdots\ U_m]\). The direct sum of the eigenspaces ensures \(V\) invertible, and its columns are normalized. For a block vector \(y=(y_i)\),
\[
\|Vy\|\le\sum_i\|y_i\|\le\sqrt m\,\|y\|.
\]
For any \(x\), the blocks of \(V^{-1}x\) equal \(U_i^*P_ix\), because \(P_ix\in E_i\) and this decomposition is unique. Hence
\[
\|V^{-1}x\|^2=\sum_i\|P_ix\|^2
 \le m\big(\max_i\|P_i\|\big)^2\|x\|^2.
\]
Combining these two estimates with (6) proves (1). This argument directly constructs the usual column-normalized form; it does not use a possibly poorly conditioned Frobenius similarity. It also shows why inserting a bound on the smallest eigenvalue gap separately into all \(m-1\) denominator factors wastes a full power of \(n\).

We will use the elementary converse estimate
\[
\kappa_{\rm eig}(A)\ge\max_i\|P_i\|_2. \tag{7}
\]
For every diagonalization \(A=VDV^{-1}\), \(P_i=VQ_iV^{-1}\) where \(Q_i\) is the diagonal orthogonal coordinate projection onto the entries of \(D\) equal to \(\lambda_i\). Therefore \(\|P_i\|\le\|V\|\|V^{-1}\|\), and (7) follows by the infimum. Projection norms and their relation to the best conditioned block-diagonalizing similarity have a classical extensive literature; in particular see Demmel [4]. For the distinct-eigenvalue case, Shah–Srivastava–Zeng [5, Eq. (15)] also record this projection sandwich; their Proposition 2.1 bounds the conditioning of an arbitrary matrix of norm at most one by \(n2^n\eta^{1-n}\) in terms of the minimum gap \(\eta\). Our upper estimate instead keeps the full product of eigenvalue differences and uses its arithmetic integral discriminant, not a repeated minimum-gap estimate. Our new use of the projections is this arithmetic estimate and the integer construction below, not the underlying projection inequality.

## 3. A large squarefree integer-matrix family with disjoint nonzero spectra

We adapt the *prior* lower Hessenberg matrix family and modular irreducibility argument of Abrams–Landau–Pommersheim–Srivastava [3, §§2,3,5]. Their Theorem 3.1 is the characteristic-polynomial bijection, and their Lemma 5.1 and Section 5 supply the mod-five irreducibility construction. We impose additional simple-spectrum and common-eigenvalue constraints explicitly and count the resulting members; this is needed for the subsequent coupling, not a first claim about a large set of eigenvalues or small eigenvalue gaps.

Let \(k\ge2\) be a power of two, \(h\ge2\) an integer coprime to five, and \(s=2k+1\). Index a matrix \(B\) by \(-k,-k+1,\ldots,k\). Put on its superdiagonal
\[
B_{i,i+1}=1\ (-k\le i\le0),\qquad
B_{i,i+1}=h\ (1\le i<k).
\]
Each lower-left entry \(B_{ab}\), \(1\le a\le k,\ -k\le b\le-1\), is an independently selectable digit in \(\{0,\ldots,h-1\}\). All other entries are zero. This is precisely the family of [3, §2].

Its characteristic polynomial has the expansion
\[
\chi_B(t)=t^{2k+1}-
\sum_{\ell=2}^{2k} c_\ell\,t^{2k-\ell},
\qquad
c_\ell=\sum_{a-b=\ell} B_{ab}\,h^{a-1}. \tag{8}
\]
To verify it, any nonidentity permutation in the determinant expansion must contain at least one lower-left entry. The only directed simple cycles in this matrix pattern follow consecutive superdiagonal edges from some \(b<0\) up to \(a>0\), then the edge from \(a\) to \(b\): a second lower-left jump in a cycle would revisit the central vertex 0. All such cycles include vertex 0, so a permutation has at most one nontrivial cycle. Its length is \(\ell+1\), its positive weight \(B_{ab}h^{a-1}\), and its contribution to the monic determinant is minus that weight times \(t^{2k-\ell}\). This gives (8).

For \(\ell\) fixed the exponent \(a-1\) ranges over consecutive integers with minimum \(s_\ell=\max(0,\ell-k-1)\) and length \(L_\ell=\min(\ell-1,2k+1-\ell)\). Thus
\[
c_\ell=h^{s_\ell}q_\ell,\qquad
0\le q_\ell<h^{L_\ell},\quad q_\ell\in\mathbb Z.
\]
Every choice of the \(q_\ell\)'s is independent and uniquely determines the \(k^2\) digits, with \(\sum L_\ell=k^2\), by uniqueness of base-\(h\) representations. These observations are also the elementary coefficient-bijection proof of [3, Theorem 3.1].

We now fix \(q_{2k}=0\) and \(q_{2k-1}=2\), which are allowed since the respective digit lengths are 1 and 2 and \(h\ge2\). All other \(q_\ell\) independently range over the multiples of five in their allowed intervals. The resulting characteristic polynomial is \(\chi_B(t)=t\,p_B(t)\), where \(p_B\) is monic of degree \(2k\) and its constant term is \(-2h^{k-2}\ne0\). Reduction modulo five gives
\[
p_B(t)\equiv t^{2k}-2h^{k-2}\pmod5. \tag{9}
\]
Since \(k\) is an even power of two, \(h^{k-2}\) is a nonzero square mod five, and \(2h^{k-2}\) is a quadratic nonresidue. The binomial in (9) is irreducible over \(\mathbb F_5\) by the classical finite-field binomial criterion [3, Lemma 5.1]. Here is a direct verification in this particular case. Write \(2k=2^r\), \(r\ge2\). For any root \(\alpha\) of \(t^{2^r}-b\), with \(b\) a nonresidue in \(\mathbb F_5\), \(b\) has multiplicative order four, so \(\alpha\) has order exactly \(2^{r+2}\). Its degree over \(\mathbb F_5\) is the smallest positive \(d\) with \(2^{r+2}\mid 5^d-1\). For \(j\ge0\), \(v_2(5^{2^j}-1)=j+2\) by induction (initial value two, and the additional factor \(5^{2^j}+1\equiv2\bmod4\) at each squaring). Multiplication of the exponent by any odd positive integer does not change the valuation, since the geometric sum of an odd number of odd terms is odd. Thus the smallest such \(d\) is \(2^r\). Each root has full degree, proving irreducibility. This also establishes separability, but over characteristic zero it already follows from irreducibility.

Since the polynomial is monic, mod-five irreducibility proves irreducibility over \(\mathbb Q\). All \(B\)'s in our family have simple spectrum: \(p_B\) has distinct roots in characteristic zero, none equal to zero. Distinct digit choices give distinct monic irreducible \(p_B\)'s, so their nonzero spectra are disjoint. Zero is their sole common eigenvalue. In particular every member of the family is diagonalizable over \(\mathbb C\).

The number \(N_{k,h}\) of permitted matrices is at least
\[
N_{k,h}\ge
\frac{h^{k^2-3}}{5^{2k-3}}. \tag{10}
\]
Indeed there are \(2k-1\) digit groups, of which two are fixed with total digit length three; each other group has exactly \(\lceil h^{L_\ell}/5\rceil\) allowed multiples of five including zero, at least \(h^{L_\ell}/5\). No endpoint loss from a small digit group is needed. This estimate is uniform even for fixed \(h=2\).

Pick one nonzero eigenvalue from each member. They are all distinct and lie in the complex disk \(|z|\le sh\), because the matrix norm is at most \(sh\). For \(N_{k,h}\ge4\), two such points \(\lambda,\mu\) satisfy
\[
0<|\lambda-\mu|\le C_0 sh\, N_{k,h}^{-1/2}. \tag{11}
\]
For example the disks of radius half the smallest pairwise distance are disjoint and lie in the disk with radius \(sh\) plus that half-distance; comparison of their areas proves (11) with an absolute constant. Denote their corresponding distinct matrices by \(B_1,B_2\), so \(\lambda\in\sigma(B_1)\setminus\{0\}\), \(\mu\in\sigma(B_2)\setminus\{0\}\). The product of all the \(2k\) roots of \(p_{B_1}\) has absolute value \(2h^{k-2}\ge1\). The other \(2k-1\) roots have modulus \(\le sh\). Hence
\[
|\lambda|\ge (sh)^{-(2k-1)}. \tag{12}
\]
Notice that the cited small-gap construction by itself would not prove our lower bound: a block-diagonal matrix could have tiny gaps yet very well conditioned eigenspaces. A suitable upper triangular coupling is the essential further step.

## 4. A bounded integer coupling that preserves diagonalizability

Let \(u^*\) be a unit left eigenvector of \(B_1\) for \(\lambda\), so \(u^* B_1=\lambda u^*\), and let \(v\) be a unit right eigenvector of \(B_2\) for \(\mu\). Choose coordinate indices \(i,j\) such that
\[
|u^* e_i|\ge s^{-1/2},\qquad |e_j^*v|\ge s^{-1/2}.
\]
Such coordinates exist by the Euclidean normalization, including for nonreal eigenvalues. Form the integer matrix
\[
C=\begin{pmatrix}
B_1&B_1e_ie_j^*\\
0&B_2
\end{pmatrix}. \tag{13}
\]
Here \(B_1e_i e_j^*\) simply places one column of \(B_1\) into one column of the off-diagonal block and zeros elsewhere; its entries lie in \(\{0,\ldots,h\}\). In particular there is no product of two large integer entries, and no noninteger change of basis in the constructed matrix.

The characteristic polynomial of \(C\) is \(t^2p_{B_1}(t)p_{B_2}(t)\). Every nonzero eigenvalue is simple since the two polynomials are distinct irreducibles. At zero, take a nonzero \(x_0\in\ker B_1\) and \(y_0\in\ker B_2\). The vectors
\[
(x_0,0),\qquad (-e_ie_j^*y_0,y_0)
\]
are linearly independent and in \(\ker C\), as is checked directly from (13). Therefore the geometric multiplicity of zero is its algebraic multiplicity two; \(C\) is diagonalizable. The factor \(B_1\) inserted into the coupling is what guarantees semisimplicity at the shared eigenvalue.

Let \(P^C_\mu\) be the spectral projection of \(C\) at \(\mu\), and apply it to the unit vector \(w=(0,v)\). The lower block of \(P^C_\mu w\) is exactly \(v\): the lower projection onto the second block intertwines \(C\) with \(B_2\), so the polynomial formula for the spectral projection passes to \(B_2\) and acts as the identity on \(v\). The upper component \(x\) of \(P^C_\mu w\) satisfies
\[
(\mu I-B_1)x=B_1e_ie_j^*v
\]
since \(P^C_\mu w\) lies in the \(\mu\)-eigenspace. The matrix \(\mu I-B_1\) is invertible by disjointness of the nonzero spectra. Applying \(u^*\) yields
\[
|u^*x|=\frac{|\lambda|\,|u^*e_i|\,|e_j^*v|}{|\mu-\lambda|}
\ge \frac{|\lambda|}{s|\mu-\lambda|}.
\]
Using \(\|P^C_\mu\|\ge\|P^C_\mu w\|\ge |u^*x|\) and (7), we conclude
\[
\kappa_{\rm eig}(C)\ge
\frac{|\lambda|}{s|\mu-\lambda|}
\ge
\frac{\sqrt{N_{k,h}}}{C_0 s(sh)^{2k}}. \tag{14}
\]
Equations (10) and (14) are exactly (3). Since all estimates used unit eigenvectors or spectral projections, the lower bound is robust to arbitrary scaling or selection of the eigenbasis, precisely as required by the source's infimum.

## 5. Uniform dimension and height; asymptotic sharpness

For arbitrary sufficiently large \(n\) and \(H\ge2\), let \(k\) be the largest power of two with \(4k+2\le n\). Then \(k\) is between \((n-2)/8\) and \((n-2)/4\). Given any integer \(H\ge2\), choose \(h=H\) when \(5\nmid H\) and \(h=H-1\) otherwise. In particular \(2\le h\le H\), \(5\nmid h\) and \(\log h\ge c_1\log H\) for one absolute positive constant. The matrix (13) in dimension \(4k+2\) may be padded with a zero diagonal block to obtain dimension exactly \(n\), without changing the entry bound or diagonalizability. Its spectral projection at the nonzero eigenvalue \(\mu\) is padded by zero and has the same norm. Thus (14) is still a lower bound on the condition number in dimension \(n\), including for any eigenbasis with no block restrictions.

The logarithm of (3) is bounded below by
\[
\frac{k^2-3}{2}\log h-\frac{2k-3}{2}\log5
-\log(C_0s)-2k\log(sh).
\]
Here the terms after the first are bounded in absolute value by \(O(k(1+\log k+\log h))\), with an absolute constant. Since \(\log h\ge\log2>0\), for all sufficiently large \(k\) this expression is at least \(\tfrac14 k^2\log h\), uniformly in \(h\). Combining with \(k\ge(n-2)/8\) proves the absolute lower bound in (2) for \(H\ge2\), since \(\log H\) and \(\log(H+1)\) are comparable there, and (1) gives the upper bound. The refined statements of asymptotic order follow by comparing \(\log(nH)=\log H+\log n\) to \(\log H\). 

### 5.1. The height-one endpoint via an invariant-image lift

We give a binary realization retaining the same quadratic lower exponent, stronger than simply lifting a close eigenvalue pair when diagonalizability might fail. Use the constructed matrix \(C\) with \(h=2\), of dimension \(4k+2\). Its diagonal entries are all zero, since the superdiagonal/lower-left pattern of its two diagonal blocks has zero diagonal. Thus \(C'=C+I\) still has entries in \(\{0,1,2\}\). It is diagonalizable and invertible: the spectrum of \(C\) consists of zero and roots of irreducible polynomials of degree \(2k\ge4\), so \(-1\) is not an eigenvalue. The shift does not change its eigenspaces or spectral projections, and \(\kappa_{\rm eig}(C')=\kappa_{\rm eig}(C)\).

Replace each entry \(b\) of \(C'\) by the following two-by-two block:
\[
0\mapsto\begin{pmatrix}0&0\\0&0\end{pmatrix},\qquad
1\mapsto\begin{pmatrix}1&0\\1&0\end{pmatrix},\qquad
2\mapsto\begin{pmatrix}1&1\\1&1\end{pmatrix}.
\tag{15}
\]
This produces a zero-one matrix \(D\) of dimension \(8k+4\). Every block maps into the one-dimensional span of \((1,1)^\top\), and acts on this span as multiplication by \(b\). The map \(J\) sending each old coordinate \(x_\ell\) to the block \(x_\ell(1,1)^\top/\sqrt2\) is an isometry. Hence \(\operatorname{im}D\subseteq\operatorname{im}J\) and \(DJ=JC'\). In orthogonal coordinates adapted to \(\operatorname{im}J\) and its orthogonal complement,
\[
D=\begin{pmatrix}C'&E\\0&0\end{pmatrix}
\]
for some block \(E\). Since \(C'\) is invertible, the zero eigenvalue is semisimple: every vector \(y\) in the complementary coordinate space has the unique kernel lift \((-C'^{-1}Ey,y)\), giving geometric multiplicity equal to the algebraic multiplicity, namely the dimension of the complement. All its nonzero eigenvalues retain their original eigenspace multiplicities, because any corresponding eigenvector has zero complementary component. Thus \(D\) is diagonalizable.

For each nonzero eigenvalue \(\zeta\) of \(C'\), the spectral projections of \(D\) and \(C'\) at \(\zeta\) obey \(P^D_\zeta J=JP^{C'}_\zeta\). This follows either by the eigenspace decomposition or by restricting the polynomial projection of \(D\) via \(DJ=JC'\). The isometry gives \(\|P^D_\zeta\|\ge\|P^{C'}_\zeta\|\). In particular take \(\zeta=\mu+1\ne0\) with the large projector from (14) (the shift preserves that projector). By (7), \(\kappa_{\rm eig}(D)\) has the same lower bound in (14), for \(h=2\). For general sufficiently large \(n\), choose the largest power of two \(k\) with \(8k+4\le n\) and pad \(D\) with a zero diagonal block. The nonzero spectral projector and diagonalizability are preserved, and \(k\ge(n-4)/16\). This proves an absolute \(\exp(c_2 n^2)\) lower estimate for zero-one matrices, completing (2) at \(H=1\) after decreasing the absolute constant if needed. Unlike the eigenvalue-only double cover in [3, Corollary 1.2], (15) maps the whole enlarged space into the invertible diagonalizable restriction's invariant subspace; this ensures the extra zero eigenvalues are all semisimple rather than introducing unverified Jordan blocks.

In summary the eigenbasis-conditioning bottleneck identified by [1] can be reduced from a cubic to a quadratic exponent for every diagonalizable integer matrix, and one cannot reduce the quadratic dimension exponent or the linear bit-height exponent in the source's logarithmic-factor notation. The proof does not address Question 3 about Hermitian eigenvalue separation (Hermitian matrices all have \(\kappa_{\rm eig}=1\)); Questions 1 and 2 about actual algorithmic complexity; or the non-diagonalizable Jordan-form condition of a specifically computed similarity. In particular a small worst-case bound for the *optimal* eigenbasis is not a proof that an existing algorithm constructs that eigenbasis or enjoys the same bit-complexity improvement.

## References and priority

[1] N. Srivastava, *The Complexity of Diagonalization*, invited ISSAC 2023 survey, arXiv:2305.10575v1, Section 2 Eqs. (5), (6), and Q4. Actual source: https://arxiv.org/html/2305.10575v1 .

[2] P. Dey, R. Kannan, N. Ryder, N. Srivastava, *Bit Complexity of Jordan Normal Form and Polynomial Spectral Factorization*, ITCS 2023, LIPIcs 251, article 42, DOI 10.4230/LIPIcs.ITCS.2023.42. Actual primary PDF: https://drops.dagstuhl.de/storage/00lipics/lipics-vol251-itcs2023/LIPIcs.ITCS.2023.42/LIPIcs.ITCS.2023.42.pdf . Lemma 8 supplies the condition estimate for the specific Frobenius/Jordan similarity, and §4, p. 42:16, Question 1 explicitly asks whether the cubic exponent can be improved to quadratic for the more general Jordan-form similarity. Our theorem resolves the optimal diagonalizable eigenbasis question, not that entire algorithmic problem.

[3] A. Abrams, Z. Landau, J. Pommersheim, N. Srivastava, *On Eigenvalue Gaps of Integer Matrices*, arXiv:2212.07032v2 (2023), actual source https://arxiv.org/html/2212.07032v2 . Their §§2–3 give the Hessenberg digit matrix family and coefficient bijection (Theorem 3.1), and §5 gives the large irreducible-polynomial subfamily via mod-five binomials (Lemma 5.1 and Theorem 1.3). Their many-eigenvalues and small-gap results are fully credited. We use their family with additional squarefree and common-root constraints, then an off-diagonal coupling to convert spectral proximity into ill-conditioning while retaining diagonalizability; we do not assert a new eigenvalue-gap bound.

[4] J. Demmel, *The Condition Number of Similarities that Diagonalize Matrices*, technical report UCB/CSD-83-127, 1983, https://www2.eecs.berkeley.edu/Pubs/TechRpts/1983/CSD-83-127.html . The relation between projector norms and condition numbers for diagonalizing similarities is classical, as are integer minimal polynomials and discriminants. We assert the quadratic optimal-order bound and its matching-height lower construction rather than novelty of these elementary ingredients.

[5] R. Shah, N. Srivastava, E. Zeng, *Sparse Pseudospectral Shattering*, arXiv:2411.19926, actual source https://arxiv.org/html/2411.19926 , §2 Proposition 2.1 and Eq. (15). Their distinct-spectrum minimum-gap bound and projection comparison are directly credited; their random sparse perturbation theory is not needed for our deterministic bounded-integer problem.

The exact source Q4 and its normalization were directly checked. Initial own-repository, World Research State/AIRR and current targeted search did not find this quadratic condition-number theorem. Independent cold audit and latest exact source/own gates are required before publication.


## Final audit receipt

The complete mathematical core (23,585 bytes, including §5.1) received three independent cold HARD mathematical reviews from the root, prior-art and combinatorics lanes. They reconstructed the squarefree integer discriminant, the normalized eigenbasis projection sandwich, the full Hessenberg digit count and mod-five root order, the disjoint irreducible spectral packing, the bounded integer coupling including semisimplicity at zero, the isolated projector lower bound, the zero-one lift preserving invertibility of the restriction and semisimplicity of the extra zero spectrum, and the uniform height and dimension estimates. No mathematical gap was found. The final source-context attribution to Shah–Srivastava–Zeng is editorial only, with actual §2 source verified. Fresh full repository snapshot `baa6d55ae08ad7a8b63ab6e9595cefdc22eb31e8` (87,683 paths) was screened for normalized Srivastava integer/eigenvector conditioning and Dey–Kannan–Ryder Jordan aliases, with no matching packet. Targeted current source and raw registry broad searches found the credited antecedents and no matching integer quadratic conditioning theorem. This is a scoped priority assessment, not a claim that every possible source was reviewed. Frozen for publication; no Jordan-form algorithmic runtime or exact fixed-height logarithmic optimum asserted.
