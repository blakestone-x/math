# Completely positive matrices of asymptotically maximal completely positive semidefinite rank: a binary joint-partition rigidity principle

2 January 2027. Independent companion to the two Gribling–de Laat–Laurent questions. Completed proof, independently cold-audited and screened for exact current antecedents.

## Abstract

For the maximum of the real or complex completely positive semidefinite rank over completely positive matrices of order \(n\), we establish the sharp asymptotic leading constant \(1/2\). In particular this maximum is \((1/2+o(1))n^2\), rather than linear or merely superlinear. The upper bound is the elementary classical Carathéodory bound on completely positive rank, whereas a new constructive lower bound achieves \(n^2/2-O(n^{5/3}(\log n)^{2/3})\). We prove a finite joint-partition rigidity theorem: binary marginal refinements of a family of commuting classical partitions force all positive semidefinite Gram representations to commute, with only a logarithmic-square overhead per pair of partitions. A finite-dimensional marginal moment argument then forces approximately \(n^2/2\) nonzero scalar atoms, despite allowing arbitrary real or complex matrix-valued Gram factors. The result strengthens the negative answer to Question 2.5 of Gribling, de Laat and Laurent (2017); we make no claim for maximal rank over the larger completely positive semidefinite cone.

## 1. Definitions and antecedents

For a real symmetric matrix \(A\), the completely positive rank \(\operatorname{cpr}(A)\) is the smallest number \(d\) of nonnegative real coordinates in a Gram realization \(A_{ij}=u_i^Tu_j\), \(u_i\in\mathbb R_+^d\), when one exists. Such matrices comprise the cone \(\mathrm{CP}_n\). Write \(\operatorname{cpsdr}_{\mathbb F}(A)\) for the minimum order \(d\) of real symmetric or complex Hermitian positive semidefinite matrices \(X_i\) with \(A_{ij}=\operatorname{Tr}(X_iX_j)\), for \(\mathbb F=\mathbb R,\mathbb C\) respectively.

The basic inequalities for a completely positive matrix are
\[
 \operatorname{cpsdr}_{\mathbb C}(A)\le
 \operatorname{cpsdr}_{\mathbb R}(A)\le \operatorname{cpr}(A)
 \le \frac{n(n+1)}2.
\tag{1}
\]
The last inequality follows by conic Carathéodory in the space of real symmetric \(n\times n\) matrices, applied to the sums of nonnegative rank-one outer products defining CP. We use this classical upper bound, not a new CP rank upper estimate. It removes any concern about attainment of the maximum: each possible rank is an integer in a finite nonempty set.

Gribling, de Laat and Laurent, *Matrices with high completely positive semidefinite rank*, Linear Algebra and its Applications 513 (2017), 122–148, [DOI 10.1016/j.laa.2016.10.015](https://doi.org/10.1016/j.laa.2016.10.015), [actual author PDF](https://optimization-online.org/wp-content/uploads/2016/05/5448.pdf), Question 2.5 asks whether every CP matrix of order \(n\) has CPSD rank at most \(n\). Their Proposition 2.2–2.3 provides examples of quadratic CP rank but linear CPSD rank; their exponential CPSD-rank examples are in the larger CPSD class. Gribling's 2018 thesis, Chapter 2, Question 2.4 explicitly asks the CP-subclass question over either real or complex field.

Our [companion proof of both GdLL Questions 2.4 and 2.5](https://github.com/blakestone-x/math/blob/2a4c6eff4c07200e1f87d6a0da2d5dd0a5a7200e/Linear-Algebra/GriblingDeLaatLaurent-CompletelyPositiveSemidefiniteRank-Questions24and25-ExactHadamardDichotomy-C4FreeSignlessLaplacianRigidity-20270102/proof.md) establishes a negative answer to the latter, using the common-sum identity and a four-cycle-free bipartite weighted signless Laplacian. Its explicit projective-plane construction attains CPSD rank of order \(n^{3/2}\). We reuse the common-sum idea here, but not the C4-free hypothesis: instead a sparse auxiliary system of joint refinements forces exact commutativity. The new lower construction attains the leading constant in (1) asymptotically, over both fields and with equality of the three ranks for every constructed finite matrix. Importantly, the underlying grid level-indicator columns and finite support-fiber lower technique already occur in Bomze–Schachinger–Ullrich (2015), Lemmas 2.1–2.3 and Theorem 2.2, for ordinary CP rank. Our additional binary joint indicators extend that classical construction to force every matrix-valued CPSD realization to be commuting; the CP-only antecedent does not impose these relations on PSD factors.

## 2. A finite binary joint-partition theorem

Fix integers \(t\ge2\), \(k\ge2\), and let \(b=\lceil\log_2 k\rceil\). The sample space is the finite grid
\[
 \Omega=[k]^t.
\]
Choose an injective binary coding \(c:[k]\to\{0,1\}^b\), for example the \(b\)-bit expansions of \(0,\ldots,k-1\). For \(a\in\Omega\), write \(a_i\) for its \(i\)-th coordinate and \(c_p(a_i)\) for bit \(p\). Our finite family \(\mathcal F\) of indicator functions on \(\Omega\) has the following indexed members:

* for every \(1\le i\le t\), \(1\le l\le k\), the level indicator
  \(f_{i,l}(a)=\mathbf1_{a_i=l}\);
* for every \(1\le i<j\le t\), \(1\le p,q\le b\), and \(\epsilon,\eta\in\{0,1\}\), the joint bit indicator
  \[
  g_{i,j,p,q;\epsilon,\eta}(a)
       =\mathbf1_{c_p(a_i)=\epsilon,\ c_q(a_j)=\eta}.
  \tag{2}
  \]

The count, allowing duplicate or identically zero functions, is
\[
 N(t,k)=tk+4\binom t2 b^2.
\tag{3}
\]
For every nonnegative weight array \(w=(w_a)_{a\in\Omega}\), form
\[
 A(w)_{f,g}=\sum_{a\in\Omega}w_a f(a)g(a),
 \qquad f,g\in\mathcal F.
\tag{4}
\]
This is CP: its factor vectors have coordinates \(\sqrt{w_a}f(a)\).

Define the sparsity number
\[
 \sigma(A)=\min\{\#\{a:w'_a>0\}:w'\ge0,\ A(w')=A\}.
\tag{5}
\]
This minimum exists since the fiber is nonempty and the support count takes only finitely many integer values.

**Theorem 1.** Every real or complex CPSD Gram factorization of \(A(w)\) has simultaneously diagonalizable factors. More precisely, after restricting to their effective common support, it is an orthogonal direct sum of blocks indexed by \(\Omega\), on each of which every factor is either zero or the same positive definite operator according to the corresponding indicator value. Consequently,
\[
 \operatorname{cpsdr}_{\mathbb C}(A(w))
 =\operatorname{cpsdr}_{\mathbb R}(A(w))
 =\operatorname{cpr}(A(w))=\sigma(A(w)).
\tag{6}
\]
The entire feasible classical weight fiber in (5) describes the allowed aggregate squared block weights. No assumption on positivity of \(w\), beyond nonnegativity, is needed.

### Proof: linear identities become exact operator identities

If \(\sum_f \alpha_f f=0\) as functions on \(\Omega\), where \(\alpha_f\) are real, then any CPSD Gram realization \(X_f\) of (4) obeys \(\sum_f\alpha_f X_f=0\). Indeed
\[
 \Big\|\sum_f\alpha_f X_f\Big\|_{\mathrm{HS}}^2
 =\sum_{f,g}\alpha_f\alpha_g A(w)_{f,g}
 =\sum_a w_a\Big(\sum_f\alpha_f f(a)\Big)^2=0.
\tag{7}
\]
This also transfers identities valid only on the positive-weight support. The Hilbert–Schmidt norm is positive definite on Hermitian as well as real symmetric matrices.

For every coordinate family \(i\), the sum of its level indicators is identically one. Every joint-bit family, with \(i,j,p,q\) fixed and all four values of \(\epsilon,\eta\), also sums to one. Thus by (7) their operator sums are all exactly the same PSD operator \(S\). Different indicators within any one of these families have disjoint support and zero Gram inner product. PSD matrices with zero trace product have orthogonal ranges: if \(\operatorname{Tr}(XY)=0\), then \(X^{1/2}YX^{1/2}\) is PSD with trace zero and hence zero; equivalently \(Y^{1/2}X^{1/2}=0\), proving orthogonality of the ranges.

Each family therefore decomposes \(S\) as a sum of PSD operators with orthogonal ranges. Remove the common kernel of \(S\), on which every factor is zero (since each is PSD and included in a decomposition of \(S\)). If there is no remaining space then \(A=0\), with the result in the convention of zero rank for the zero matrix. Otherwise \(S\) is invertible on the remaining space \(H\). Within each family the orthogonal support projections form a resolution of the identity on \(H\). Every factor has the form \(SP=PS\) for its support projection \(P\): multiply the sum of the family on either side by \(P\) and the other factors vanish. In particular all projections commute with \(S\). We denote those for the level family by \(P_{i,l}\), and those for the joint-bit family by \(R_{i,j,p,q;\epsilon,\eta}\). All can be zero, in which case the same formulas apply.

The bit projection for coordinate \(i\), bit \(p\), value \(\epsilon\) is
\[
 B_{i,p,\epsilon}:=\sum_{l:\ c_p(l)=\epsilon} P_{i,l}.
\tag{8}
\]
It is a projection because the level family is orthogonal, and \(B_{i,p,0}+B_{i,p,1}=I_H\). Projections for bits of the same coordinate commute as sums within one resolution.

For every pair \(i<j\), the elementary marginal identities of (2) hold as functions:
\[
 \sum_\eta g_{i,j,p,q;\epsilon,\eta}
 =\sum_{l:\ c_p(l)=\epsilon} f_{i,l},
 \qquad
 \sum_\epsilon g_{i,j,p,q;\epsilon,\eta}
 =\sum_{l:\ c_q(l)=\eta} f_{j,l}.
\]
By (7), and then multiplying by the inverse of the common \(S\) on \(H\), these give the exact projection identities
\[
 B_{i,p,\epsilon}=\sum_\eta R_{i,j,p,q;\epsilon,\eta},\qquad
 B_{j,q,\eta}=\sum_\epsilon R_{i,j,p,q;\epsilon,\eta}.
\tag{9}
\]
The four \(R\)'s constitute one orthogonal resolution of \(I_H\), so the two bit projections in (9) commute, and their product is exactly
\[
 B_{i,p,\epsilon}B_{j,q,\eta}
 =R_{i,j,p,q;\epsilon,\eta}.
\tag{10}
\]
This proves that all bits of all coordinates commute. The injectivity of the codes now gives
\[
 P_{i,l}=\prod_{p=1}^b B_{i,p,c_p(l)}.
\tag{11}
\]
For clarity, expand the right side as a product of sums of mutually orthogonal \(P_{i,l'}\). Only those \(l'\) having every bit identical to \(l\) survive, and there is precisely one such \(l'\). Thus all level projections commute across coordinates. Equation (10) also shows that every joint-bit projection belongs to their common commutative algebra. This reasoning uses the common support, where the inverse of \(S\) exists, and never assumes that the original factors were projections.

### Proof: atom decomposition and rank identity

For \(a\in\Omega\) set
\[
 E_a=\prod_{i=1}^t P_{i,a_i}.
\tag{12}
\]
These are mutually orthogonal projections summing to \(I_H\), by (11) and the complete level resolutions. They all commute with \(S\). For every \(f\in\mathcal F\), its factor in the original representation is exactly
\[
 X_f=S\sum_{a\in\Omega} f(a)E_a.
\tag{13}
\]
For level indicators this follows directly from (12) and the other coordinate resolutions; for joint-bit indicators it follows from (8) and (10). Thus all factors commute, and they are simultaneously diagonalizable over either field by the spectral theorem. On each nonzero atom space \(E_aH\), the restriction of \(S\) is positive definite and all factors restrict as asserted.

Define
\[
 w'_a=\operatorname{Tr}(S^2E_a)\ge0 .
\tag{14}
\]
Because \(S\) is positive definite on \(H\), \(w'_a>0\) precisely when \(E_a\ne0\). Equations (13)–(14) give \(A=A(w')\). The number of nonzero \(E_a\) is at most \(\dim H\), so every CPSD rank is at least \(\sigma(A)\), including factorizations with an arbitrary unused common kernel. Conversely, any array realizing the minimum (5) gives an explicit CP Gram realization in \(\sigma(A)\) nonnegative scalar coordinates. Inequalities (1) give (6). This completes the proof.

For a nonzero matrix there is no convention issue about its minimum factor dimension. If the zero matrix is assigned rank one rather than zero in a convention requiring positive ambient order, (6) is interpreted with that harmless exception.

## 3. Forcing an exact quadratic number of nonzero atoms

For the same \(t,k\), set
\[
 m(t,k)=1+t(k-1)+\binom t2(k-1)^2.
\tag{15}
\]
We show there are rational CP matrices of order \(N(t,k)\) with all three ranks exactly \(m(t,k)\).

Take level \(k\) as the distinguished base level in each coordinate. On \(\Omega\) consider the following list of functions \(\mathcal H\):
\[
 1,\qquad \mathbf1_{a_i=l}\ (l<k),\qquad
 \mathbf1_{a_i=l,\ a_j=h}\ (i<j,\ l,h<k).
\tag{16}
\]
There are \(m=m(t,k)\) functions. Write \(v_a=(h(a))_{h\in\mathcal H}\in\mathbb Q^m\). The list is linearly independent, and the \(m\) tuple columns indexed by
\[
 \Omega_0=\{a\in\Omega:\#\{i:a_i\ne k\}\le2\}
\tag{17}
\]
are a basis of \(\mathbb Q^m\). To see this directly, order both columns and rows by zero, one or two nonbase coordinates, with a fixed ordering within each class. At the all-base tuple only the constant is one. At a one-nonbase tuple the constant and corresponding single-level indicator are one. At a two-nonbase tuple the constant, its two single-level indicators, and the corresponding unique two-coordinate indicator are one. After eliminating the lower-order coordinates the matrix is the identity, hence its determinant under consistent ordering is one.

The moment vector
\[
 y=\sum_{a\in\Omega} w_a v_a
\tag{18}
\]
is completely determined by the Gram matrix \(A(w)\), even if one discards all the auxiliary joint-bit factors. Indeed the constant moment is the sum of the diagonal entries of any level family; the single moments are level-family diagonal entries; and the pair moments are the inter-coordinate level entries. No additional assumption on the weights is involved.

Let \(\mathcal Z\) be the finite union of linear subspaces of \(\mathbb R^m\) spanned by at most \(m-1\) columns \(v_a\) of the full grid. Each of these subspaces is proper. The open simplicial cone
\[
 \mathcal U=\left\{\sum_{a\in\Omega_0}u_a v_a:\ u_a>0\right\}
\tag{19}
\]
has nonempty interior by the basis property. It cannot be contained in a finite union of proper linear subspaces; for example each is contained in the zero set of a nonzero linear form, and the product of these forms is a nonzero polynomial whose zero set has empty interior. Thus \(\mathcal U\setminus\mathcal Z\) is a nonempty open set. Since the basis is rational, it contains a point \(y\) with all \(u_a\) positive rational. Define \(w_a=u_a\) on \(\Omega_0\), and zero elsewhere.

For any other nonnegative array \(w'\) such that \(A(w')=A(w)\), (18) gives the same \(y\). If \(w'\) had at most \(m-1\) nonzero entries, then \(y\in\mathcal Z\), a contradiction. Hence \(\sigma(A(w))\ge m\). The defining array \(w\) has exactly \(m\) nonzero entries, giving the opposite inequality. Theorem 1 establishes the exact conclusion.

**Theorem 2.** For every \(t,k\ge2\), there is a rational completely positive matrix of order \(N(t,k)\) with
\[
 \operatorname{cpsdr}_{\mathbb C}=
 \operatorname{cpsdr}_{\mathbb R}=
 \operatorname{cpr}=m(t,k).
\tag{20}
\]
Every CPSD factorization of this matrix is commuting. The matrices can be constructed with rational weights and integer indicator entries, so the resulting Gram entries are rational; the square roots in the factors need not be rational.

The finite hyperplane avoidance can also be made deterministic, with no probabilistic or generic-existence assumption. Enumerate the basis columns of (17) as \(v_0,\ldots,v_{m-1}\). For each of the finitely many proper subspaces in \(\mathcal Z\), choose a nonzero rational row vector annihilating it. The polynomial \(\sum_{j=0}^{m-1} T^j \ell(v_j)\) for this row is nonzero since the basis spans \(\mathbb R^m\). In fact one explicit integer choice works for every subspace at once. For a subspace spanned by columns of rank \(r<m\), choose \(r\) independent columns and \(r\) pivot rows of their \(m\times r\) matrix, then one additional row. The signed maximal cofactors of this \((r+1)\times r\) matrix, with zeros on the unused rows, give a nonzero integral annihilator \(\ell\) of the subspace with coefficients of magnitude at most \(r!\), by the determinant expansion of a binary matrix. For \(r=0\) use any coordinate row. Consequently each integer \(\ell(v_j)\) has magnitude at most \(m r!\le m!\), and at least one is nonzero. Set \(T=m!+2\). In the nonzero polynomial \(\sum_j\ell(v_j)T^j\), the highest nonzero term has magnitude at least \(T^d\), while the lower terms have total magnitude at most \(m!\sum_{j<d}T^j<T^d\). Thus no such polynomial can vanish. Taking the explicit integer weights \(u_j=(m!+2)^j\) proves (20) without any search. These weights may be large; no small-height assertion is needed.

## 4. Sharp global asymptotic, including all orders

For each field define
\[
 Q_{\mathbb F}(n)=\max_{A\in\mathrm{CP}_n}
 \operatorname{cpsdr}_{\mathbb F}(A).
\tag{21}
\]
We prove
\[
 \boxed{\quad
 \frac{n^2}{2}-O\!\left(n^{5/3}(\log n)^{2/3}\right)
 \ \le\ Q_{\mathbb C}(n)\le Q_{\mathbb R}(n)
 \ \le\ \frac{n(n+1)}2.
 \quad}
\tag{22}
\]
In particular
\[
 \lim_{n\to\infty}\frac{Q_{\mathbb C}(n)}{n^2}
 =\lim_{n\to\infty}\frac{Q_{\mathbb R}(n)}{n^2}=\frac12 .
\tag{23}
\]

The upper bound is exactly (1). For the lower, let \(L=\lceil\log_2 n\rceil\) and, for sufficiently large \(n\), choose
\[
 t=\left\lfloor (n/L^2)^{1/3}\right\rfloor,\qquad
 H=2t^2L^2,\qquad
 k=\left\lfloor\frac{n-H}{t}\right\rfloor.
\tag{24}
\]
Both \(t,k\) tend to infinity, \(H=o(n)\), and \(k\le n\), so \(b\le L\). Equation (3) implies
\[
 N(t,k)\le tk+2t^2L^2\le n.
\tag{25}
\]
Padding a CP matrix by zero rows and columns preserves each of the three ranks: the original factors extend by zeros, and restriction of any factorization to the old indices gives the reverse inequality. Thus (20) gives \(Q_{\mathbb C}(n)\ge m(t,k)\).

The floor in \(k\) yields \(tk\ge n-H-t\), and hence \(t(k-1)\ge n-H-2t\). By (15),
\[
 m(t,k)\ge
 \binom t2(k-1)^2
 =\tfrac12(1-1/t)[t(k-1)]^2
 \ge \tfrac12(1-1/t)(n-H-2t)^2 .
\tag{26}
\]
The last lower bound is applicable for all sufficiently large \(n\) since the quantity being squared is nonnegative. Its deficit from \(n^2/2\) is bounded by \(n^2/(2t)+n(H+2t)\). Substituting (24) yields \(O(n^{5/3}L^{2/3})\), proving (22). Rounding and padding are valid for every sufficiently large integer \(n\), not merely a subsequence.

A fixed \(t=2\) particularly simple construction, with all \(k^2\) grid atoms having arbitrary positive weights, has \(N=2k+4\lceil\log_2 k\rceil^2\) and exact rank \(k^2\), because the original row-column pair moments prescribe every atom individually. More groups and the finite moment argument in §3 yield the stronger coefficient \(1/2\) in (23). This also proves the same leading coefficient for the maximum CP rank, which is classical or follows already from prior CP rank constructions; the new feature here is equality with CPSD rank of a family achieving that coefficient.

## 5. Strictly positive definite witnesses and support mechanism

For fixed \(n,d\), the CPSD rank-at-most-\(d\) stratum is closed in real symmetric matrices: factor tuples can be padded to fixed order \(d\), their Hilbert–Schmidt norms are bounded by the convergent diagonal Gram entries, and finite-dimensional compactness gives a convergent PSD tuple along a subsequence. Hence any matrix from Theorem 2 with rank \(m\) has a neighborhood on which complex CPSD rank is at least \(m\) (use closedness at \(d=m-1\)). Adding sufficiently small rational \(\varepsilon(I+J)\), also after zero padding if needed, gives a rational CP, positive definite and strictly entrywise positive matrix with complex CPSD rank at least \(m\). The perturbation need not have commuting representations or exact rank \(m\). The asymptotic leading constant (23) therefore also holds if the maximum is restricted to strictly positive definite, strictly entrywise positive rational CP matrices (or the corresponding supremum, which is a finite integer maximum when nonempty).

For the weighted bipartite signless Laplacian of the companion result, the all-representations-commute property admits a simple exact support converse. Its C4-free direction was proved there. If a four-cycle exists, let \(\alpha>0\) be the minimum of its four edge weights. Decompose the weighted graph into a four-cycle with each edge of weight \(\alpha\), and the remaining edge weights (zero weights may be discarded). On its two left and two right vertices, take scaled rank-one projections onto two orthonormal bases related by the real \(2\times2\) Hadamard orthogonal matrix, with factors \(\sqrt{2\alpha}P_i\), \(\sqrt{2\alpha}Q_j\). Within each side Gram entries are \(2\alpha\) on the diagonal and zero off-diagonal, and every cross entry is \(\alpha\). These are exactly the four-cycle weighted signless-Laplacian entries. Its left and right projections do not commute. Take the orthogonal direct sum with the classical edge-coordinate factorization of the remainder, extending the four-cycle factors by zero on vertices outside that cycle. This realizes the entire weighted matrix and still has noncommuting factors. Thus for weighted bipartite signless Laplacians, every CPSD representation is commuting if and only if the support has no four-cycle, over either field. The joint-refinement construction in §2 escapes the \(n^{3/2}\) support-density limitation by using additional Gram identities beyond this special support class.

### Synchronous local correlations: an exact dimension consequence

Normalize a nonzero constructed matrix by \(\sum_a w_a\). Each original coordinate partition and each four-outcome joint-bit partition is a measurement setting; for two settings the corresponding cross block of the normalized Gram is the joint distribution of their deterministic outcomes under the shared tuple \(a\). Thus it is a classical local synchronous correlation (diagonal setting blocks have no off-diagonal mass, and all setting-pair block sums equal one). In the model with a single pure bipartite state and no external shared randomness, Gribling–de Laat–Laurent, *Bounds on entanglement dimensions and quantum graph parameters via noncommutative polynomial optimization*, Mathematical Programming 170 (2018), 5–42, [DOI 10.1007/s10107-018-1287-z](https://doi.org/10.1007/s10107-018-1287-z), [actual Proposition 1](https://pmc.ncbi.nlm.nih.gov/articles/PMC6435212/), identify the minimum local dimension of a synchronous correlation with the CPSD rank of its matrix. Padding the varying answer sets by unused zero outcomes if necessary does not change the rank: the Gram matrix is merely extended by zero rows and columns. Our exact finite examples therefore require local dimension \(m(t,k)\) in that single-pure-state model, with asymptotic leading one-half when counted by the original setting-outcome labels \(N(t,k)\) before any gratuitous zero padding. The joint tuple strategy is already classical; this is a shared-randomness resource statement, not a violation of Bell inequalities or a lower bound in a model with free external shared randomness. We make no assertion of optimality measured by a uniform padded answer alphabet.

## 6. Scope and verification status

[GdLL] Gribling, de Laat and Laurent, cited in §1. Their questions and their prior quadratic CP/linear CPSD example are credited explicitly. This paper gives a sharp global asymptotic strengthening of the negative answer to their Question 2.5, not a result about the potentially unbounded rank of arbitrary CPSD matrices.

[BSU15] I. M. Bomze, W. Schachinger and R. Ullrich, *New Lower Bounds and Asymptotics for the cp-Rank*, SIAM Journal on Matrix Analysis and Applications 36(1) (2015), [DOI 10.1137/140973207](https://doi.org/10.1137/140973207), [actual author PDF](https://optimization-online.org/wp-content/uploads/2014/06/4392.pdf), Lemma 2.1 (finite support-rank fiber), Lemmas 2.2–2.3 (copositive zero and rowwise product construction), Theorem 2.2 (binary identity-factor product) and Corollary 2.1 (ordinary maximal CP rank asymptotic leading constant one-half). Their binary product of identity matrices is precisely the same kind of grid level-indicator family used in our original coordinates; we reproduce a simple moment proof of its finite support lower bound, and do not claim that step or classical grid construction as new. Their restriction to scalar CP realizations uses a copositive exposing matrix. The key new argument here is the binary joint-refinement augmentation that forces *all PSD matrix-valued Gram factors* to commute, thereby preserving the leading classical coefficient in CPSD rank.

[L26] Y. Lavi, *A linear gap for the maximal cp-rank*, [arXiv:2610.02289](https://arxiv.org/abs/2610.02289), followed by *A constant gap for the maximal cp-rank*, 25 November 2026, [actual author manuscript](https://hexagonmath.org/pdf/2611.01023v1). These recent classical CP rank estimates sharpen the ordinary maximal CP rank to n²/2−n/2+O(1) in the latter report. We do not claim these sharper lower-order results for CPSD rank, nor any first asymptotic for ordinary CP rank.

The general use of faithful tracial projection identities in synchronous correlations is also antecedent, in particular A. Duman, *Exact complexity of quantum correlation membership on one rational quadratic curve*, 20 December 2026, [Hexagon 2612.04833v1](https://hexagonmath.org/pdf/2612.04833v1), §2 and subsequent encoded-game construction. That work addresses undecidability of membership rather than the sharp CPSD rank of completely positive matrices. We make no general claim of novelty for using projection identities or joint measurable refinements. The classical probability moment dimension and binary indicator identities are elementary and proved here. The key mechanism is the additional joint-bit partitions forcing exact projection commutation by Gram identities, combined with a moment-fiber support lower bound. No complexity or exact lower-order asymptotic coefficient for \(Q_{\mathbb F}(n)\) is asserted. The finite sparse Gram construction attains (20); the error term in (22) is one constructive bound and is not claimed optimal. The independent finite diagnostic `GriblingDeLaatLaurent-CPSD-QuadraticMaximalRank-BinaryPartitionExactDiagnostic.js` checked six parameter instances, 79,168 exact binary marginal identities, the triangular atom basis, and 14 padding parameter choices. This diagnostic is supplementary, not a substitute for the analytic proof. Three independent cold mathematical reviews (including the deterministic integer-weight argument) reconstructed the proof without finding a gap. Fresh title/abstract screening of the 14,045 WRS and 5,391 AIRR records for CPSD/completely positive semidefinite rank with quadratic, partition, commuting, projector or refinement aliases found no exact match. Separate current direct searches of CP-subclass maximal CPSD rank, commuting projection encodings and classical synchronous local dimension found the explicitly credited GdLL, BSU, Lavi, Duman and noncommutative optimization antecedents, but not this CP-subclass quadratic asymptotic construction. The parent proof is pinned in §1. These are scoped internal research checks, not peer review or a claim of exhaustive priority.
