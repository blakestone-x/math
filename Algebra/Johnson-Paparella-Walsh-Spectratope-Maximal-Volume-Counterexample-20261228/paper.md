# Walsh spectratopes are not volume-maximal, even within symmetric doubly stochastic realizations

Two independent internal mathematical and source audits passed; priority provisional. No external acceptance, no Lean claim.

## Source and exact scope

Charles R. Johnson and Pietro Paparella, Perron spectratopes and the real nonnegative inverse eigenvalue problem, Linear Algebra Appl.493 (2016),281–300, DOI10.1016/j.laa.2015.11.033, arXiv1508.07400v2 https://arxiv.org/pdf/1508.07400, printed §5 p16, explicitly asks whether the projected Perron spectratope of the canonical Hadamard (Walsh) matrix has maximal volume among all Perron spectratopes. Their preceding determinant argument proves maximality only if the spectratope is the simplex spanned by the normalized matrix rows. Their notation H_k is Walsh of order 2^k; here use W_m for Walsh of order m. Their Cor5.4 establishes the Walsh spectratope is the convex hull of its rows and §5 states its projected volume. We disprove the maximal-volume question for every Walsh order ≥8, even for strong Perron similarities with first column the all-ones vector and a uniform inverse first row, whose entire normalized spectra are simultaneously realizable by symmetric doubly stochastic matrices. In fact we also obtain an explicit lower bound bounded away from zero at every order for a different strong similarity family, using symmetric nonnegative matrices without doubly stochastic constraint. No claim about the actual global maximal volume or order 4 maximality.

## Definition

For real invertible n×n Q with first column e, define P(Q)={x=(1,x_2,...,x_n):Q diag(x) Q^-1≥0 entrywise}. Project onto the last n−1 coordinates; denote this ordinary Euclidean volume V(Q). This equals intrinsic volume in the x_1=1 coordinate hyperplane. Left multiplication of Q by a positive diagonal matrix and right multiplication by an invertible diagonal matrix preserve P(Q), because the first operation gives positive diagonal similarity of the realized matrices and the second commutes with diag(x). If the first column of an orthogonal U is e/sqrt(n), multiply it by sqrt(n) to obtain the source normalization; the realized matrices are unchanged and symmetric, and Ae=e makes them doubly stochastic. If U's first column is a strictly positive unit vector u, positive diagonal left normalization makes it e; the resulting stochastic matrices are diagonally similar to symmetric nonnegative matrices.

By Johnson–Paparella Cor5.4 and the simplex determinant formula, V(W_m)=v_m=m^(m/2)/(m−1)! for m a power of 2. This is a known prior formula, not our invention.

## 1. Exact symmetric doubly stochastic two-block construction

Let m=2^r≥2. Write U_m=W_m/sqrt(m) and let v_2,...,v_m be its nonconstant orthonormal columns, orthogonal to e_m. Define an orthogonal basis U of R^(2m) by the following columns:
- constant vector (e_m,e_m)/sqrt(2m);
- block contrast (e_m,−e_m)/sqrt(2m);
- (v_j,0), j=2,...,m;
- (0,v_j), j=2,...,m.

They are an orthonormal basis by direct inner products. Multiply only the first column by sqrt(2m) to obtain Q with first column e_(2m), and inverse first row e_(2m)^T/(2m). No other column is strictly positive, indeed each is zero-sum, so Q is a strong Perron similarity in the source sense. It realizes a strictly positive matrix at x_2=...=x_(2m)=0, namely J_(2m)/(2m).

Write the coordinates as x=(1,t,z_2,...,z_m,w_2,...,w_m). In the original orthonormal basis representation, the realized symmetric matrix has 2×2 block form:
A_11 = ((1+t)/(2m)) J_m+sum_{j=2}^m z_j v_j v_j^T,
A_22 = ((1+t)/(2m)) J_m+sum_{j=2}^m w_j v_j v_j^T,
A_12=A_21^T=((1−t)/(2m))J_m.
Set a=(1+t)/2. Nonnegativity forces t≤1 from off-diagonal blocks. Each diagonal block has all row sums a because v_j⊥e_m; hence t≥−1 necessary. For a>0, nonnegativity of A_11 is exactly z∈a times the projected P(W_m), by division by a; similarly w independently. For a=0, a nonnegative block with zero row sums is the zero matrix, forcing all z,w=0, exactly the same scaling convention. Conversely these conditions guarantee every entry nonnegative, so they describe the entire projected spectratope, not merely a lower bound. Its realized matrix always has full row sums one and is symmetric. For −1<t<1 and z,w in the relative interior of their scaled polytopes, all entries are strictly positive: each block entry is a nonzero linear affine expression positive at z=w=0, so cannot vanish on interior; cross blocks strictly positive.

By Fubini, exact (2m−1)-dimensional volume is
V(Q)=int_{−1}^1 a^(2m−2) v_m² dt = 2 v_m²/(2m−1).
Therefore its ratio to W_(2m)'s known projected volume is
V(Q)/v_(2m) = 2^(1−m) binom(2m−2,m−1).
For m≥3 this is strictly >1: writing r'=m−1 gives binom(2r',r')=prod_{j=1}^{r'}(r'+j)/j≥2^r', with strict inequality at j<r' when r'>1. At m=2 equality. Since m is a power of 2, all orders 2m≥8 give strict counterexamples. At the first order 8, exact volumes are 128/63 for Q and 256/315 for W_8, ratio 5/2. This answers the original universal maximality question negatively even under the additional symmetric doubly stochastic restrictions. It does not assert a larger volume for order 4.

This construction can use entirely rational Q: take first e_(2m), contrast (e_m,−e_m), zero-extended nonconstant columns of W_m. Independent column rescaling to the described U changes no realized matrices. In particular the first size-eight witness is explicit with entries in {−1,0,1}, has orthogonal columns of differing norms, and needs no numerical solver.

## 2. Recursive exact volume family

The identical block argument works replacing U_m by any orthogonal basis with constant first column, since the matrix entries of diagonal blocks are simply a times the scaled local normalized similarity. Starting V_2=2, recursively use the same two-block construction at every dyadic size. Its exact volume B_(2m)=2 B_m²/(2m−1). Thus for n=2^k,
B_n=prod_{j=1}^k (2/(2^j−1))^(n/2^j).
In particular log B_n/n=sum_{j≤k} 2^(−j)log(2/(2^j−1)) tends to a finite real constant (absolute summability). This is an explicit family with volumes exponential in n rather than superexponentially small. Walsh v_n satisfies log v_n=−(n/2)log n+O(n) by Stirling. Hence the ratio of this symmetric doubly stochastic family's volume to Walsh is exp((n/2)log n+O(n)), another strong quantitative failure of the conjectured maximality. This is not an upper bound on the true optimum.

## 3. Uniform-order box family with lower volume near one

For any n≥2, take a strictly positive rational unit vector u=(u_0,u_1,...,u_(n−1)), with u_0 near one. Construct an orthogonal matrix U by its first column u and remaining columns given by the block matrix
U=[u_0, −u'^T; u', I−u'u'^T/(1+u_0)],
u'=(u_1,...,u_(n−1))^T.
Since ||u'||²=1−u_0², direct block multiplication yields U^T U=I. Set Q=diag(u)^−1 U; its first column is e and its inverse first row is (u_i²)_i>0. Every other U column is orthogonal to u>0 and so has mixed signs; positive row scaling preserves this, hence Q is strong. It realizes strictly positive u u^T before left normalization at x_i=0, and strictly positive row-stochastic after.

For x=(1,x_1,...,x_(n−1)) with 0≤x_i≤u_0, the symmetric matrix A=U diag(x) U^T is positive semidefinite, so diagonals nonnegative. For distinct leaves i,j, direct product expansion gives
A_ij=u_i u_j[1−(x_i+x_j)/(1+u_0)+sum_l u_l²x_l/(1+u_0)²] >0,
because x_i+x_j≤2u_0<1+u_0. For root and leaf i,
A_0i=u_i[u_0−x_i+sum_l u_l²x_l/(1+u_0)]≥0.
Indeed strict positivity even at x_i=u_0 follows from x_i>0 giving positive sum. At x_i<u_0 term u_0−x_i>0. Diagonal entries actually strictly positive due first rank-one term u_i² and all x≥0. Thus every matrix is strictly positive, simultaneously symmetric before normalization and diagonally similar to row stochastic afterward. It follows that projected P(Q) contains the box [0,u_0]^(n−1), so V(Q)≥u_0^(n−1), arbitrarily close to one for any fixed order.

For a concrete rational vector choose t=1/(10n), u_0=(1−(n−1)t²)/(1+(n−1)t²), all u_i=2t/(1+(n−1)t²). Then u_0>1−1/(50n), and Bernoulli yields V(Q)≥u_0^(n−1)>49/50 uniformly. This provides a second quantitative counterexample across all Walsh orders n≥8; indeed v_8=256/315<49/50 and v_n decreases along dyadic orders n≥8. To check monotonicity, v_(2m)/v_m=(2m)^m/(m^(m/2)prod_{j=m}^{2m−1} j)≤2^m/m^(m/2)<1 for m≥8. Symmetric matrices in this family are not generally doubly stochastic (after normalization they are reversible row-stochastic with weights u_i²), unlike the exact two-block family.

## 4. Literature and priority

Current repository exact-ID 1508.07400 search returned no file before investment. Conventional current searches for Perron spectratope maximal volume / Walsh volume counterexample and exact source ID found the 2016 question, Johnson–Paparella 2017 Row cones arXiv1611.02752 (direct PDF no mention of volume), 2025 Transactions arXiv2409.07682v4 (complex Perron similarities, DFT/Walsh extrema, no volume maximum question resolution in direct PDF search), and Gershnik–Lewis–Paparella arXiv2508.02830, J. Algebra694 (2026), §5 Thm5.2 explicit volume formula for real character-table ideal Perron similarities, distinct from maximal volume among arbitrary similarities. Artemis and Paparella arXiv2606.02865 concerns completely extremal ideal similarities and character tables, principally a different conjecture. The source's restriction to row-span simplex spectratopes is essential: our Q generally has more vertices, so its larger volume does not contradict determinant maximality for simplex spectratopes. Classical Soules positive-vector orthogonal bases (1983), Elsner–Nabben–Neumann (1998) binary-tree construction, Devriendt et al. arXiv1909.11282 partially ordered sufficient cone, binary Haar-type orthogonal basis and block diagonal spectral decomposition, row normalization, Fubini, determinant and Stirling are all established ingredients. No priority asserted for these mechanisms.

Direct WRS questions page worldresearchstate.com/research/answers/ returned no visible matching Perron spectratope on its paginated current page; full catalogue not certified in this run. Targeted WRS, AI Proof Watch, Hexagon, Left to Solve indexed exact-title searches found no matching result; direct full-text specialty archive search remains provisional. A TrueTuring entry for the 2025 paper Q9.1 is different (Hadamard-product closed cone/polytope realizability), not the 2016 maximal-volume question. No first priority claim. Two independent internal mathematical/source audits passed; current primary revisions checked; specialist priority remains provisional.
