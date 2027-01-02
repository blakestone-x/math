# The exact determinant-endpoint order spectrum of the q-permanent, and a universal monotonicity interval

## Abstract

For a positive semidefinite Hermitian matrix of order \(n\), rank \(r\), and strictly positive diagonal, the possible orders of vanishing of its inversion-weighted permanent at \(q=-1\) are exactly all integers between \(\lceil(n-r)/2\rceil\) and \(\min(n-r,\lfloor n/2\rfloor)\). The minimum occurs generically. The proof expands the Kendall inversion kernel into comparison-character tensor squares and uses rank obstruction by alternation, followed by a simultaneous degenerating change of basis. For nonsingular matrices the derivative at the determinant endpoint is strictly positive unless the matrix is diagonal. We also prove a universal interval of strict monotonicity, of length \(2/\binom n2\), and a rank-sensitive larger interval for singular matrices. These results provide a structural endpoint answer to the Bapat–Lal monotonicity problem; they do not claim monotonicity over the entire negative parameter interval. All arguments apply to complex Hermitian matrices as well as real symmetric matrices.

## 1. Definitions and main results

For an \(n\times n\) matrix \(A\), define

\[
 P_q(A)=\sum_{\sigma\in S_n}q^{\operatorname{inv}(\sigma)}
              \prod_{i=1}^n A_{i,\sigma(i)}.
\tag{1}
\]

Thus \(P_{-1}=\det\), \(P_0=\prod_i A_{ii}\), and \(P_1=\operatorname{per}\). We write \(N=\binom n2\). This is the Bapat–Lal inversion-weighted permanent in its original labeling; no invariance under arbitrary simultaneous row and column permutation will be assumed.

**Theorem 1.** Let \(A\) be Hermitian positive semidefinite, with all diagonal entries positive and rank \(r\). Define \(m(A)\) as the order of its polynomial \(P_q(A)\) at \(-1\), with order zero when its value there is nonzero. Then

\[
 \left\lceil\frac{n-r}{2}\right\rceil\leq m(A)
 \leq \min\left(n-r,\left\lfloor\frac n2\right\rfloor\right).
\tag{2}
\]

Every integer in this interval is attained, including by a real symmetric positive semidefinite matrix. The lower bound is attained on a relatively open dense subset of the rank-\(r\) positive-diagonal positive semidefinite cone, over either the real or complex field. In Gram-factor coordinates, its complement is contained in the zero set of a nonzero real polynomial and hence has Lebesgue measure zero.

**Theorem 2.** Let \(A\) be Hermitian positive semidefinite, with strictly positive diagonal, \(n\geq2\), and not diagonal. Then \(P_q(A)\) is strictly increasing for

\[
 -1\leq q\leq -1+\frac2N.
\tag{3}
\]

If \(A\) is singular, the stronger interval

\[
 -1\leq q\leq -1+\frac{2m(A)}N
\tag{4}
\]

has this property. In particular, one can replace \(m(A)\) in (4) by \(\lceil(n-r)/2\rceil\). For positive definite \(A\), with \(B=A^{-1}\),

\[
 2P'_{-1}(A)\ \geq\
 N\det A\left[\left(\det A\prod_i B_{ii}\right)^{1/N}-1\right].
\tag{5}
\]

The right side is strictly positive if \(A\) is not diagonal. A positive-diagonal singular matrix has positive derivative at the endpoint if and only if \(m(A)=1\). If even one diagonal entry is zero, its corresponding entire row and column vanish and the polynomial is identically zero. The \(n=1\) case of Theorem 1 has order zero, and the polynomial is constant.

Theorem 1 concerns the complete attainable rank/order spectrum, not a lower bound alone. The universal monotonicity interval in (3) is not asserted optimal.

## 2. Comparison-character tensor squares

Use the convention that the Hermitian inner product is conjugate-linear in its first argument. Choose Gram vectors \(v_i\) in a real or complex Hilbert space of dimension \(r\), so \(A_{ij}=\langle v_i,v_j\rangle\). Put \(x=v_1\otimes\cdots\otimes v_n\), and let \(U_\sigma\) permute tensor slots:

\[
 U_\sigma x=v_{\sigma^{-1}(1)}\otimes\cdots
                         \otimes v_{\sigma^{-1}(n)}.
\]

For \(e=\{i,j\}\), \(i<j\), set

\[
 s_e(\sigma)=\operatorname{sign}(\sigma^{-1}(j)-\sigma^{-1}(i)).
\]

The number of pairs \(e\) for which \(s_e(\sigma)\ne s_e(\tau)\) is the number of inversions of \(\sigma^{-1}\tau\). Indeed, list the labels in \(\tau\)-order; their positions in \(\sigma\)-order are the list \(\sigma^{-1}\tau(1),\ldots,\sigma^{-1}\tau(n)\). Also \(\prod_e s_e(\sigma)=\operatorname{sgn}(\sigma)\).

Set \(p=(1+q)/2\). A pair of comparison signs contributes \(1\) if equal, and \(q\) if opposite, through the formula

\[
 p+(1-p)s_e(\sigma)s_e(\tau).
\]

Multiplying over all pairs proves

\[
 q^{\operatorname{inv}(\sigma^{-1}\tau)}
 =\sum_{S\subseteq\binom{[n]}2}
    p^{|S|}(1-p)^{N-|S|}
    \operatorname{sgn}(\sigma)\operatorname{sgn}(\tau)
     \prod_{e\in S}s_e(\sigma)s_e(\tau).
\tag{6}
\]

The subset \(S\) indexes the comparisons omitted from the full sign product. Define its tensor feature

\[
 W_S=\sum_{\sigma\in S_n}\operatorname{sgn}(\sigma)
             \prod_{e\in S}s_e(\sigma)\, U_\sigma x.
\tag{7}
\]

Since \(U_\sigma^*U_\tau=U_{\sigma^{-1}\tau}\), its inner product with \(x\) is the product in (1) indexed by the inverse permutation. Inversion number is unchanged by inversion of the permutation. Summing over \(\sigma,\tau\), every relative permutation occurs \(n!\) times. Consequently

\[
 \boxed{P_q(A)=\frac1{n!}\sum_{S\subseteq\binom{[n]}2}
              p^{|S|}(1-p)^{N-|S|}\|W_S\|^2.}
\tag{8}
\]

This is an exact polynomial identity, not an asymptotic identity. In particular, its coefficients in the unnormalized Bernstein basis are nonnegative. It is another direct proof of positivity for \(-1\leq q\leq1\). Positivity of the inversion kernel is classical in the theory of deformed Fock spaces; the omitted-comparison expansion is useful here because it makes the endpoint order explicit.

All the Gram vectors are nonzero, so \(P_0(A)>0\). At least one feature in (8) is nonzero. At \(p=0\) the first nonzero power has strictly positive coefficient: it is the sum of squared norms with that smallest subset size divided by \(n!\). No cancellation with larger subset sizes is possible. Hence

\[
 m(A)=\min\{|S|:W_S\ne0\}.
\tag{9}
\]

The empty subset is the full alternating tensor; its squared norm is \(n!\det A\).

## 3. Lower bound by untouched-slot alternation

Fix \(S\). Let \(D\) be the set of labels incident to no pair of \(S\). Its size is at least \(n-2|S|\). For a transposition \(\pi\) of any two labels in \(D\), one has \(s_e(\pi\sigma)=s_e(\sigma)\) for every \(e\in S\), because \(\pi\) fixes both endpoints of every such pair. Changing the summation variable in (7) therefore gives

\[
 U_\pi W_S=-W_S.
\]

Thus the feature alternates in the slots labeled by \(D\). If \(|D|>r\), this alternating tensor is zero: expand in an orthonormal basis of \(r\) vectors; every basis tensor repeats a coordinate among those slots, and interchange of the repeated positions forces its coefficient to be zero. Therefore

\[
 W_S=0\quad\text{if}\quad n-2|S|>r.
\]

Formula (9) proves the lower bound in (2).

## 4. Upper bound by degeneration to coordinate species

First note two exact invariances of vanishing of each individual feature (7). Under a common invertible linear transformation \(T\) of the Gram-vector span, \(W_S\) is transformed into \(T^{\otimes n}W_S\), because this tensor power commutes with slot permutations. Under independent nonzero scalings \(v_i\mapsto a_i v_i\), every term in (7) is multiplied by the same nonzero scalar \(\prod_i a_i\). Thus in either operation the feature is zero if and only if it was zero before.

Choose \(r\) linearly independent rows and make them the coordinate vectors \(e_1,\ldots,e_r\) by a common invertible transformation. For every row vector, choose the largest coordinate index on which it is nonzero; say this is \(j(i)\), with nonzero coefficient \(c_i\). Apply the common diagonal transformation with entries \(t,t^2,\ldots,t^r\), and scale row \(i\) by \(c_i^{-1}t^{-j(i)}\). As \(t\to+\infty\), the rows tend to \(e_{j(i)}\). Every coordinate species occurs, because the chosen independent rows remain their own coordinate vectors throughout. Let \(A_*\) be the Gram matrix of the limiting coordinate vectors. All its diagonal entries are one. Any feature that vanished originally vanishes throughout this family and hence at the limit. By (9),

\[
 m(A)\leq m(A_*).
\tag{10}
\]

It remains to bound the order for a coordinate-species matrix without making any forbidden relabeling. Partition \([n]\) into species \(I_1,\ldots,I_r\), with sizes \(n_a\geq1\). The nonzero products in (1) are precisely permutations in the subgroup \(H=\prod_a S_{I_a}\) preserving the species. Each such product is one. Consequently

\[
 P_q(A_*)=\sum_{\sigma\in H}q^{\operatorname{inv}(\sigma)}.
\tag{11}
\]

For interleaved species one cannot simply multiply ordinary q-factorials, because cross-species inversions can occur. Instead apply exactly the scalar version of (6) on the subgroup. Every relative permutation occurs \(|H|\) times, and therefore

\[
 P_q(A_*)=\frac1{|H|}\sum_S p^{|S|}(1-p)^{N-|S|}
    \left|\sum_{\sigma\in H}\operatorname{sgn}(\sigma)
                \prod_{e\in S}s_e(\sigma)\right|^2.
\tag{12}
\]

For a single species of size \(l\), its ordered internal labels form an ordinary symmetric group on \(l\) objects. Its inversion enumerator is

\[
 \sum_{\pi\in S_l} q^{\operatorname{inv}(\pi)}
     =\prod_{j=1}^l(1+q+\cdots+q^{j-1}).
\tag{13}
\]

This follows by inserting the last, largest letter, with exactly \(0,\ldots,l-1\) additional inversions. At \(q=-1\), precisely the even-\(j\) factors vanish and each vanishes simply: for even \(j\), use \((1-q^j)/(1-q)\), whose derivative there is nonzero. Thus the order is \(\lfloor l/2\rfloor\).

Apply the scalar expansion (12) to this single species. By the same positive-leading-coefficient argument as in (9), some subset \(S_a\) of within-species pairs, of size exactly \(\lfloor n_a/2\rfloor\), has nonzero signed comparison sum on its own permutation group. Take \(S=\bigcup_a S_a\). For a permutation in \(H\), its sign is the product of signs of its restrictions; internal comparison signs depend only on the internal permutation and the inherited order on that species. This remains true when species interleave. Therefore the signed sum in (12) factors into the product of the nonzero internal signed sums. In particular,

\[
 m(A_*)\leq\sum_{a=1}^r\left\lfloor\frac{n_a}2\right\rfloor
 \leq\min\left(\sum_a(n_a-1),\left\lfloor\frac n2\right\rfloor\right).
\]

Together with (10), this proves the upper bound in (2).

## 5. Exact attainable spectrum and genericity

Take contiguous species instead, i.e. block diagonal all-one matrices of orders \(n_1,\ldots,n_r\). These have rank \(r\), have diagonal one, and are real positive semidefinite. Contiguity eliminates all cross-species inversions, so now (13) gives exactly

\[
 m(A)=\sum_a\lfloor n_a/2\rfloor.
\tag{14}
\]

Write \(d=n-r\) for the surplus over one element per species and let \(e\) be the number of species of even size. Then (14) equals \((d+e)/2\). The available values of \(e\) are exactly the integers \(0\leq e\leq\min(r,d)\) having the same parity as \(d\). Indeed, start with \(e\) species of size two and \(r-e\) species of size one; add the remaining \(d-e\) elements in pairs to any species. Their parities stay unchanged. Conversely each even species uses at least one surplus element, and parity gives \(e\equiv d\pmod2\). The smallest possible \(e\) is zero when \(d\) is even and one when \(d\) is odd. The largest is the largest integer of parity \(d\) no greater than \(\min(r,d)\). Thus (14) takes every integer between \(\lceil d/2\rceil\) and \(\min(d,\lfloor n/2\rfloor)\).

For genericity, let \(V\) range over real \(n\times r\) full-column-rank arrays with no zero row, or complex arrays with the same properties, using real coordinates for their real and imaginary parts. The coefficient of \(p^{\lceil d/2\rceil}\) in \(P_{2p-1}(VV^*)\) is a real polynomial in these coordinates. The witness just constructed shows that it is not identically zero, in either field. Its zero set has empty interior and Lebesgue measure zero. The lower bound shows the coefficient is positive whenever it is nonzero. This proves density and the measure-zero statement in factor coordinates. Continuity proves relative openness on the Gram cone itself. For any Gram matrix in that cone, choose a full-rank factor, approximate it by factors outside the zero set, and take their Gram matrices; positive diagonal and rank are preserved in the approximating domain. This gives relative density on the Gram cone. The case \(r=n\) agrees with the ordinary determinant and needs no additional argument.

## 6. Universal strict monotonicity close to the determinant endpoint

The following elementary Gram inequality is the usual determinant lower bound for the Schur power matrix. We supply a direct tensor proof in the precise normalization needed here. Let \(G\) be the permutation-indexed Gram matrix of \(U_\sigma x\). For positive definite \(A\), choose a triangular Gram factor with \(v_i\in\operatorname{span}(e_1,\ldots,e_i)\), and with nonzero coefficient \(c_i\) of \(e_i\). Project each permuted tensor onto the subspace spanned by basis tensors whose \(n\) coordinates are all distinct. In the expansion of \(x\), the only term with all distinct coordinates chooses coordinate \(i\) in row \(i\). To see this, row one must choose coordinate one; inductively, row \(i\) must choose the only unused coordinate among \(1,\ldots,i\). The same holds after every slot permutation, since the projection commutes with all slot permutations. Thus the projected tensors are \((\prod_i c_i)U_\sigma(e_1\otimes\cdots\otimes e_n)\), mutually orthogonal with common squared norm \(\det A\). The orthogonal complementary projections give a positive semidefinite Gram matrix, proving

\[
 G\succeq (\det A)I.
\tag{15}
\]

For singular \(A\) this is immediate because \(G\succeq0\) and \(\det A=0\).

Every feature vector in (7) has a coefficient vector of length \(\sqrt{n!}\) with entries \(+1\) or \(-1\). Consequently its normalized squared norm in (8) is at least \(\det A\). Define \(a_S=\|W_S\|^2/n!-\det A\geq0\); the empty feature has \(a_\emptyset=0\). Summing the constant \(\det A\) across all subsets with weights \(p^{|S|}(1-p)^{N-|S|}\) gives precisely \(\det A\), since the weights sum to \((p+1-p)^N=1\). We conclude

\[
 P_{2p-1}(A)-\det A=
 \sum_{S\ne\emptyset}a_S p^{|S|}(1-p)^{N-|S|}.
\tag{16}
\]

For a nondiagonal positive-diagonal Gram matrix, at least one \(a_S\) is strictly positive. Indeed, evaluate at \(p=1/2\): the left side is \(\prod_i A_{ii}-\det A>0\) by Hadamard's inequality and its equality characterization (for a singular matrix the product is already strictly positive).

For \(1\leq k\leq N\), the derivative of \(p^k(1-p)^{N-k}\) on \(0<p<1\) has the sign of \(k-Np\). This follows directly by logarithmic differentiation, also for \(k=N\). Every nonempty feature therefore has strictly increasing weight on \(0<p<1/N\). With a positive coefficient in (16), the polynomial is strictly increasing on this open interval. Continuity and integration of its strictly positive derivative inside the interval give strict increase on its closure. This proves (3), including \(N=1\) by the same linear formula. For singular matrices, (9) implies \(a_S=0\) below \(|S|=m(A)\), so the same argument works on \(0<p<m(A)/N\), proving (4).

## 7. A quantitative positive derivative for positive definite matrices

Let \(A\) be positive definite and \(n\geq2\). Use increasing two-element index pairs \(I=\{i,j\}\), \(J=\{k,l\}\). Define two matrices in these indices,

\[
 C_{I,J}=\det A[I,J],\qquad S_{I,J}=\operatorname{per}A[I,J].
\]

The first is the exterior square of \(A\) in the canonical orthonormal wedge basis. The second is the principal submatrix of the symmetric square of \(A\) on the off-diagonal basis vectors \((e_i\otimes e_j+e_j\otimes e_i)/\sqrt2\). Both are positive definite.

For a fixed domain pair \(I\), separate permutations into those sending \(i,j\) to \(k,l\) in that order (\(k<l\)) and those sending them in opposite order. The first group contributes the usual signed complementary determinant times \(A_{ik}A_{jl}\). Swapping the images flips the sign of each permutation, so multiplying each summand by \(+1\) for no inversion and \(-1\) for inversion replaces their signed pair contribution by \(A_{ik}A_{jl}+A_{il}A_{jk}\), times the complementary determinant and cofactor sign. Summing over all domain pairs gives the sign-weighted factor \(N-2\operatorname{inv}(\sigma)\) on each original summand. Since differentiating (1) at \(-1\) gives its factor \(-\operatorname{inv}(\sigma)\operatorname{sgn}(\sigma)\), we obtain

\[
 N\det A+2P'_{-1}(A)=
 \sum_{I,J}(-1)^{i+j+k+l}\operatorname{per}A[I,J]\det A[I^c,J^c].
\tag{17}
\]

Jacobi's complementary minor formula identifies each signed complementary determinant as \((\det A)(C^{-1})_{J,I}\). Hence

\[
 \frac{2P'_{-1}(A)}{\det A}=\operatorname{tr}(SC^{-1})-N.
\tag{18}
\]

The determinant of the exterior square equals \((\det A)^{n-1}\) by diagonalizing \(A\). Similarly the determinant of the full symmetric square equals \((\det A)^{n+1}\) (each eigenvalue appears twice in its own diagonal tensor and once in each mixed tensor). The complementary principal submatrix of the inverse symmetric square on the diagonal basis \(e_i\otimes e_i\) has entries \(B_{ij}^2\), where \(B=A^{-1}\). Its matrix is the Schur product \(B\circ B\), also positive definite. The principal complementary minor identity gives

\[
 \det S=(\det A)^{n+1}\det(B\circ B),\qquad
 \frac{\det S}{\det C}=(\det A)^2\det(B\circ B).
\tag{19}
\]

Here the entrywise square is not the squared magnitude; the formula is valid for complex Hermitian matrices as stated. We give the needed Oppenheim determinant inequality directly. Choose Gram vectors \(b_i\) for \(B\). Their tensors \(b_i\otimes b_i\) have Gram matrix \(B\circ B\). The distance of \(b_i\otimes b_i\) from the span of previous such tensors is at least the norm of its orthogonal projection onto the subspace
\((\operatorname{span}(b_1,\ldots,b_{i-1}))^\perp\otimes\mathbb C^n\), because this subspace is perpendicular to every previous tensor. This norm equals \(\|b_i\|\) times the distance of \(b_i\) from the span of the preceding vectors. Multiplying squared distances in the Gram–Schmidt determinant formula yields

\[
 \det(B\circ B)\geq(\det B)\prod_i B_{ii}.
\tag{20}
\]

The eigenvalues of \(SC^{-1}\) are positive, because it is similar to \(C^{-1/2}SC^{-1/2}\). Arithmetic-geometric mean, (19) and (20) give

\[
 \operatorname{tr}(SC^{-1})
 \geq N\left(\frac{\det S}{\det C}\right)^{1/N}
 \geq N\left(\det A\prod_i B_{ii}\right)^{1/N}.
\]

Substitution in (18) proves (5). Hadamard's inequality applied to \(B\) is strict unless \(B\), equivalently \(A\), is diagonal, so the claimed strictness follows. For a singular matrix, (8) and (9) immediately characterize the positive derivative as precisely order one.

## 8. Scope and context

The inversion-weighted permanent is order-label sensitive. The upper-bound argument deliberately treats interleaved coordinate species using signed internal features, rather than asserting a false permutation invariance or factorization. Rank alone does not determine the endpoint order, but Theorem 1 determines its exact possible values; generic and structured matrices can give different orders. The proof employs the classical positivity of the inversion kernel in an explicitly refined form, the classical determinant lower bound for the Schur power matrix (proved directly here), and the classical Oppenheim determinant inequality (also proved directly).

Bapat–Lal monotonicity over the whole range is a separate problem: Kitamura's complex counterexample and the companion real rank-three counterexample concern the other endpoint. The present results do not assert the conjecture over all negative q, do not give the maximal uniform monotonicity radius, and do not assert monotonicity of an individual Bernstein coefficient sequence. The exact rank/order classification and the endpoint monotonicity window are the claims.

## References and exact prior scope

- R. B. Bapat, *Interpolating the determinantal and permanental Hadamard inequality*, Linear Multilinear Algebra 32 (1992), 335–337; R. B. Bapat and A. K. Lal, *Inequalities for the q-permanent*, Linear Algebra Appl. 197–198 (1994), 397–409, DOI 10.1016/0024-3795(94)90497-9, https://www.sciencedirect.com/science/article/pii/0024379594904979. The original indexed abstract explicitly states the strict monotonicity conjecture for nondiagonal positive definite matrices. The 1992 paper gives order three (as documented by Mitchell).
- Marek Bożejko and Roland Speicher, *An example of a generalized Brownian motion*, Comm. Math. Phys. 137 (1991), 519–531. Inversion-kernel positivity and the q-Fock interpretation are classical and explicitly credited.
- Lon Mitchell, *A note on Bapat's q-permanent conjecture*, Operators and Matrices 14 (2020), 915–919, DOI 10.7153/oam-2020-14-56, https://files.ele-math.com/articles/oam-14-56.pdf . Actual printed pp. 915–918 verify the Gram formulation and positivity, equivalence to the singular-positive-diagonal extension (Theorem 1 and continuity), the rank-one factorial proof (Theorem 2), reduction to nullity one (Theorem 3), and order three. The present rank/order spectrum is different from these reductions, and its rank-one endpoint case already follows immediately from Mitchell's exact product. His full rank-one monotonicity result is stronger than our universal interval specialized to rank one.
- R. B. Bapat and V. S. Sunder, *An extremal property of the permanent and the determinant*, Linear Algebra Appl. 76 (1986), DOI 10.1016/0024-3795(86)90220-X, https://www.sciencedirect.com/science/article/pii/002437958690220X . The exact Schur power matrix minimum eigenvalue is the determinant, explicitly stated in the primary abstract; (15) is this classical bound, not a first proof claim. The Schur-product determinant bound (20) is Oppenheim's classical inequality.
- Carlos M. da Fonseca and Dev D. Goyal, *Real positive definite counterexamples to a monotonicity conjecture for the q-permanent*, arXiv:2611.14694v1, https://arxiv.org/abs/2611.14694 . Their reported counterexamples occur for parameters greater than one and are distinct from the determinant-endpoint results. Kitamura's complex counterexample and the separately audited real rank-three construction concern the permanent endpoint; neither is re-proved here.
- January 2, 00:40 UTC, fresh external gate scanned WRS 14,045 and AIRR 5,302 records for q-permanent, Bapat, determinant-rank endpoint and vanishing multiplicity aliases. WRS had no matches; AIRR only permanent-on-top and Bapat–Sunder unrelated to the new scope. Direct current searches and actual Mitchell body found the distinct antecedents above, not the full rank/order spectrum. Independent cold reviews by prior and comb reconstructed all claims of the exact 20,714-byte mathematical baseline. Final own-tree and director receipt pending.
- Immutable real counterexample predecessor: *The real symmetric Bapat–Lal q-permanent monotonicity conjecture is false*, https://github.com/blakestone-x/math/blob/6df1595d230b648f5bf5ace8eab330c7af7bdbe6/Linear-Algebra/BapatLal-Kitamura-DaFonsecaGoyal-RealQPermanentMonotonicity-FullNegative-RankThreeSphericalOrderedWedge-20270102/proof.md . Fresh own canonical gate b66d2640da20c9a704a542eda245767a7fa975ec: full-tree BapatLal endpoint/rank-order aliases zero. This companion is not a duplicate of the real negative theorem or the structured forest theorem. Prior and comb independently gave cold HARD on all sections of 20,714-byte mathematical baseline; final editorial changes only complete references and these receipts.
