# Exact rational prepare-and-measure dimension and Hilbert's tenth problem: a field-preserving one-level reduction

Blake Stone — 1 January 2027

## Abstract

We establish an exact field-preserving transformation of any rational nonnegative matrix into a stochastic communication matrix. Its minimum prepare-and-measure dimension, with state and measurement matrices required to have entries in a prescribed field, is precisely one greater than the positive semidefinite rank over that field. The construction works simultaneously over the rationals, Gaussian rationals, reals and complex numbers, with a single fixed-probability inconclusive outcome and one additional deterministic preparation. Unlike the standard normalization of a positive semidefinite factorization over the complex or real numbers, it needs no square root of a rational positive definite matrix in the coefficient field. Together with the rational PSD-rank reduction proved in [S], it yields a polynomial-time many-one equivalence between Hilbert's tenth problem over the rationals and exact rational-state/rational-POVM dimension, even under a promise that the prescribed dimension is achievable with arbitrary real states and POVMs. This is about exact arithmetic realizability, not approximate physical synthesis or unrestricted quantum certification.

## 1. Statement and scope

Let \(F\) be one of \(\mathbb Q,\mathbb R,\mathbb Q(i),\mathbb C\), and write \(F\)-PSD for real symmetric or complex Hermitian positive semidefinite matrices with entries in \(F\). Positivity is the usual real or complex positivity, not a formal order on the Gaussian rationals. Let \(r_F(A)\) denote the PSD rank of a nonnegative rational matrix \(A\), that is, the least d for which factors \(P_i,Q_j\) are \(F\)-PSD of order d and
\[
 A_{ij}=\operatorname{Tr}(P_iQ_j).
\]
For technical convenience the zero matrix has rank zero, with empty factors; if only positive sizes are permitted, treat the zero case separately.

For a rational column-stochastic matrix \(M\) define its exact field-restricted prepare-and-measure dimension \(D_F(M)\) as the least positive integer d for which there exist \(F\)-PSD states \(\rho_j\) and effects \(E_i\) of order d satisfying
\[
 \operatorname{Tr}(\rho_j)=1,\qquad \sum_iE_i=I_d,\qquad
 M_{ij}=\operatorname{Tr}(E_i\rho_j).
\tag{1}
\]
The single measurement is shared over all preparation labels. There is no shared classical randomness between preparation and measurement and no mixture of different POVMs depending on the preparation label. The matrices define one exact family of state preparations and one exact POVM. No claim about rational amplitudes or a rational unitary dilation is made.

The usual unrestricted equality \(D_{\mathbb C}(M)=r_{\mathbb C}(M)\) (and its real analogue) is classical; see Lee, Wei and de Wolf [L, Lemma 5]. Its proof normalizes a positive definite sum of factors by a unitary diagonalization and inverse square root. Such a congruence need not have rational entries. It is therefore not legitimate to apply that same-dimension normalization automatically to rational factors.

**Theorem 1.** Let \(A\in\mathbb Q_{\ge0}^{p\times q}\) be nonzero and have no zero columns, and let \(a_j=\sum_{i=1}^p A_{ij}>0\). Fix any rational \(0<\varepsilon<1\), let \(P_{ij}=A_{ij}/a_j\), and define
\[
 M_\varepsilon(A)=
 \begin{pmatrix}
 \varepsilon P & 0_{p\times1}\\
 (1-\varepsilon)\mathbf 1_q^T & 1
 \end{pmatrix}.
\tag{2}
\]
Then
\[
 D_F(M_\varepsilon(A))=r_F(A)+1
 \quad(F=\mathbb Q,\mathbb R,\mathbb Q(i),\mathbb C).
\tag{3}
\]
The map (2) is a polynomial-time transformation in binary bit length when \(\varepsilon\) is fixed, or supplied as a binary rational. Its output is a rational stochastic matrix. All original preparations yield the final outcome with the same fixed probability \(1-\varepsilon\), while a single additional preparation yields that outcome with probability one.

For a nonzero A with zero columns, delete them first (PSD rank is unchanged). If desired, append copies of the last column of (2) on their labels, without affecting the proof or dimension. The all-zero input can be recognized directly and mapped to the one-outcome one-preparation table, whose dimension is one.

The additional preparation is essential to our lower-bound mechanism: it certifies a nontrivial subspace invisible to every original outcome. The extra dimension in (3) is an exact equality for this padded table, not an assertion that every unstabilized stochastic table has rational dimension one greater than rational PSD rank.

## 2. Two field-preserving linear algebra facts

We use elementary operations proved here so that no assumption of an orthonormal basis over \(F\) is hidden.

**Lemma 2.1 (compression).** Suppose \(V\subseteq F^d\) has an \(F\)-basis, and all \(P_i\) are \(F\)-PSD with range contained in the real or complex linear span of V. For \(B\) the d-by-k matrix of that basis, \(G=B^*B\) is invertible. Define \(C=G^{-1}B^*\). Then
\[
 \widehat P_i=CP_iC^*,\qquad \widehat Q_j=B^*Q_jB
\]
are \(F\)-PSD of order k and satisfy
\(\operatorname{Tr}(\widehat P_i\widehat Q_j)=\operatorname{Tr}(P_iQ_j)\).
Indeed \(BC\) is the orthogonal projector onto the span, and \(P_i=(BC)P_i(BC)^*\) by self-adjointness and its range condition. Cyclicity of the trace proves the identity. All the inverses and products remain over F. Any kernel or image of an F-entry matrix has an F-basis by Gaussian elimination, and the rank agrees with its rank after scalar extension.

**Lemma 2.2 (approximate metric normalization with exact pairing).** For a minimum positive-size \(F\)-PSD factorization of a nonzero matrix, \(T=\sum_iP_i\) is positive definite: otherwise each \(P_i\) vanishes on \(\ker T\), since its nonnegative quadratic form is bounded by that of T. All their ranges then lie in the lower-dimensional image of T, and Lemma 2.1 contradicts minimality. For any \(0<a<b<1\) there is an invertible S over F such that
\[
 aI\preceq STS^*\preceq bI.
\tag{4}
\]
Over the ambient real or complex field take \(S_0=\sqrt{(a+b)/2}\,T^{-1/2}\). Approximate \(S_0\) by an invertible S with entries in F sufficiently closely in operator norm. This is possible because \(\mathbb Q\) is dense in \(\mathbb R\) and \(\mathbb Q(i)\) is dense in \(\mathbb C\); invertibility and the strict interior of the two inequalities are open. For rational-real factors \(S_0\) is real. Now put
\[
 P_i'=SP_iS^*,\qquad Q_j'=S^{-*}Q_jS^{-1}.
\tag{5}
\]
These are genuine factors over F. The equality \(\operatorname{Tr}(P_i'Q_j')=A_{ij}\) is exact for every S, not approximate. The approximation is used only to achieve the two strict spectral inequalities, never to round an input or output probability. The proof is existential and does not require an efficient algorithm to find factors or S.

## 3. Exact upper dimension

Positive rational column scaling preserves \(r_F\): multiply or divide \(Q_j\) by the positive rational \(a_j\). Let \(r=r_F(A)=r_F(P)\) and choose minimal-size factors of P. Apply Lemma 2.2 with \(\varepsilon<a<b<1\). Then
\[
 T'=\sum_iP_i',\qquad
 aI\preceq T'\preceq bI,\qquad
 1=\sum_iP_{ij}=\operatorname{Tr}(T'Q_j').
\]
The last identity and the PSD inequality imply
\[
 \operatorname{Tr}(Q_j')\le 1/a.
\tag{6}
\]
In fact \(\operatorname{Tr}((T'-aI)Q_j')\ge0\) for PSD factors, whether or not they commute. Define the following matrices of size \(r+1\):
\[
 E_i=P_i'\oplus0\quad(1\le i\le p),\qquad
 E_0=(I_r-T')\oplus1,
\]
\[
 \rho_j=\varepsilon Q_j'\oplus(1-\varepsilon\operatorname{Tr}(Q_j'))
 \quad(1\le j\le q),\qquad
 \rho_*=0_{r\times r}\oplus1 .
\tag{7}
\]
All entries are in F. The effects are PSD since \(T'\preceq bI\), and sum exactly to \(I_{r+1}\). The states are PSD and have trace one, because the scalar in their last block is at least \(1-\varepsilon/a>0\). The trace against \(E_i\) for an ordinary state is exactly \(\varepsilon P_{ij}\). For the extra state it is zero, while its trace against \(E_0\) is one. The final outcome for an ordinary state is exactly \(1-\varepsilon\) by the sum-to-identity relation. Thus (2) is obtained exactly at dimension \(r+1\).

Notice that no rational square root of T, no rational spectral decomposition and no irrational scalar normalization is needed in (7). The normalized probabilities are rational before any factorization is chosen. The same table works simultaneously for the four fields.

## 4. Exact lower dimension

Suppose (1) realizes the table (2) in dimension d. Its last column is deterministic. For each original effect,
\[
 \operatorname{Tr}(E_i\rho_*)=0 .
\tag{8}
\]
For positive semidefinite matrices X,Y, zero trace of XY implies \(XY=YX=0\): the trace of \(Y^{1/2}XY^{1/2}\) vanishes, so the PSD matrix itself vanishes, hence \(X^{1/2}Y^{1/2}=0\). This ambient positivity argument does not require that the square roots belong to F. Since \(\rho_*\) has trace one, it has positive rank; consequently every original \(E_i\) is supported on \(V=\ker\rho_*\), an F-definable space of dimension at most \(d-1\).

Apply Lemma 2.1 to \(E_i,\rho_j\) in this V. The compressed pairs yield traces
\(\varepsilon P_{ij}\); divide the compressed second factor by the positive rational \(\varepsilon\) and multiply its jth factor by \(a_j\). This is an F-PSD factorization of A of size at most \(d-1\). Therefore \(r_F(A)\le d-1\). Combining with Section 3 proves (3). Rank zero in the empty-kernel case would force all ordinary interactions to be zero, contrary to the assumptions, so the compression is nondegenerate whenever A is nonzero.

## 5. Exact decision consequences

Let \(H10_{\mathbb Q}\) be the set of integer-coefficient multivariable polynomials that have a rational zero. Consider the decision problem with input a rational column-stochastic matrix M and a binary integer \(d\ge1\): is \(D_{\mathbb Q}(M)\le d\)? A rational state or effect here means a rational *symmetric matrix*, not a square factor with rational entries or a pure-state vector of rational coordinates.

The companion [S, Theorem 1] proves by a polynomial many-one reduction that \(H10_{\mathbb Q}\) is equivalent to rational PSD rank threshold, even for matrices with entries in \(\{0,1,2304\}\) with no zero row or column, and under the promise that the real PSD rank is at most the input threshold k. Apply (2) with, for instance, \(\varepsilon=1/2\), and replace k by d=k+1. Theorem 1 gives
\[
 r_{\mathbb Q}(A)\le k
 \quad\Longleftrightarrow\quad
 D_{\mathbb Q}(M_{1/2}(A))\le k+1.
\tag{9}
\]
Independently, its real version guarantees \(D_{\mathbb R}(M_{1/2}(A))\le k+1\) throughout the promised image. Thus the rational exact dimension problem is at least as hard as \(H10_{\mathbb Q}\) even on these tables and even when the corresponding arbitrary-real dimension is known to suffice. This is not a real feasibility or dimension-witness problem: those promised real experiments are always feasible.

For completeness the reverse reduction is also polynomial. Let M have m rows. The upper bound \(D_{\mathbb Q}(M)\le m\) holds by diagonal states consisting of its probability columns and coordinate effects. Dimension can be padded: append a zero block to every state, and a zero block to each effect except one, to which append the identity. Thus threshold d is equivalent to feasibility at d itself, and inputs d>m can be answered immediately. Every rational symmetric PSD matrix H of order d admits a rational rectangular Gram factor \(H=XX^T\) of width \(4d\): rational LDL elimination gives nonnegative rational diagonal pivots, each a sum of four rational squares by Lagrange's four-square theorem (write a positive rational u/v as a sum of squares by using the integer uv and dividing each square root integer by v). The forward and reverse Gram characterization is exact; it does not increase the claimed state-space dimension.

Substitute independent such rectangular Gram witnesses for all states and effects in (1). The trace-one conditions and sum-to-identity conditions are quadratic rational polynomial equations; the observed trace pairings are degree-four equations. The number of variables and expanded monomials is polynomial in the explicit table input size, since d≤m. Clear rational denominators and sum the squares of all equation residuals. The resulting integer-coefficient polynomial has degree at most eight, polynomial encoding length, and a rational zero if and only if the input dimension is feasible. Thus the two decision problems are polynomial-time many-one equivalent without any Diophantine undecidability assumption. The promised version inherits the same lower reduction and reverse equivalence.

The bounded-size rational realization problem is recursively enumerable by searching rational witnesses. If the announced result [O] on Hilbert's tenth problem over Q is accepted, then exact rational prepare-and-measure dimension is undecidable, of Turing degree \(0'\), even in the promised class. The stronger announced integer-definability route [BB] implies recursively enumerable completeness under computable many-one reductions, just as in [S]. These are explicitly conditional arithmetic consequences, not new independent proofs of undecidability over Q.

The equality (3) does hold for Gaussian-rational Hermitians, but (9) uses the symmetric rational PSD rank problem. We do not infer the identical Hilbert-tenth arithmetic classification for Gaussian-rational complex devices from it, or claim that a generic irrational experiment cannot be approximated efficiently by rational matrices. Exact zero probabilities in the distinguished preparation are part of the problem; approximate feasibility is a different decision question.

## 6. A simple exact fixture

Take \(P=I_2\), \(\varepsilon=1/2\). In dimension 2 choose PSD factors \(P_i=Q_i=e_ie_i^T\). Use \(S=(3/4)I_2\), so \(T'=(9/16)I_2\), \(P_i'=(9/16)e_ie_i^T\), \(Q_i'=(16/9)e_ie_i^T\). Equation (7) gives
\[
 E_1=\operatorname{diag}(9/16,0,0),\quad
 E_2=\operatorname{diag}(0,9/16,0),\quad
 E_0=\operatorname{diag}(7/16,7/16,1),
\]
\[
 \rho_1=\operatorname{diag}(8/9,0,1/9),\quad
 \rho_2=\operatorname{diag}(0,8/9,1/9),\quad
 \rho_*=\operatorname{diag}(0,0,1).
\]
All matrix entries are rational; the table is exactly (2). It cannot be realized in dimension two over any of the four fields, because (8) would compress the identity matrix to PSD rank at most one. In a one-dimensional factorization the entries are products of nonnegative scalars, and the identity has ordinary rank two. This fixture is only an algebraic check of the extra-level construction; the proof above applies to arbitrary matrices.

## References and attribution

[L] Troy Lee, Zhaohui Wei and Ronald de Wolf, *Some upper and lower bounds on PSD-rank*, [primary manuscript, Lemma 5](https://homepages.cwi.nl/~rdewolf/publ/other/LowerPSD.pdf). Section 4 gives the usual stochastic matrix normalization by diagonalization followed by a positive inverse square root, and explicitly identifies the normalized factors as the states and effects. This unrestricted PSD-rank/one-measurement dimension identification is prior, not claimed new.

[F] Samuel Fiorini, Serge Massar, Sebastian Pokutta, Hans Raj Tiwary and Ronald de Wolf, *Linear vs. semidefinite extended formulations: exponential separation and strong lower bounds*, [primary manuscript, §3](https://homepages.cwi.nl/~rdewolf/publ/qc/ext_form_qc_conf.pdf). Their rank-r factorization gives an r+1 dimensional communication protocol computing a matrix in expectation, a classical prior link between PSD factorization and a one-dimensional padding trick. Our statement is about a specified stochastic probability table, exact minimal dimension with a deterministic anchor, and retention of the factor coefficient field without a square root.

[GFR] Hamza Fawzi, João Gouveia and Richard Z. Robinson, *Rational and real positive semidefinite rank can be different*, Operations Research Letters 44 (2016), 59–60, [arXiv:1404.4864](https://arxiv.org/abs/1404.4864). Established strict rational-versus-real PSD-rank separation examples.

[S] Blake Stone, *Rational PSD rank and Hilbert's tenth problem: a constant integer palette and an always-real feasible promise*, January 1, 2027. [Immutable companion proof](https://github.com/blakestone-x/math/blob/9b361ebbeab03f0a3d55400b228972aedf997139/Linear-Algebra/Shitov-FawziGouveiaRobinson-RationalPSDRank-HilbertTenth-ConstantPaletteRealFeasiblePromise-20270101/paper.md).

[O] OpenAI, *Hilbert's tenth problem over the rational numbers*, family 004, October 6, 2026, [announced primary manuscript](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf), Theorem 1.1 and Corollary 7.1.

[BB] Manjul Bhargava and Ashay Burungale, *Hilbert's tenth problem over number fields*, [arXiv:2612.08971v2](https://arxiv.org/abs/2612.08971v2), Theorem A and Corollary 1.1(2), announced integer-definability result.

Conventional current targeted searches and direct raw WRS (14,045 entries) and AIRR (5,202 entries) rational prepare-measure/POVM/dimension/PSD-rank screening surfaced the classical unrestricted normalizations, rational PSD-rank separation, and unrelated quantum measurement problems, not the present field-safe deterministic-padding identity or the promised rational dimension reduction. Own-repository broad search found earlier nested communication-dimension and symmetric prepare-measure games, with operational settings different from this arithmetic exact-realizability question. No first unrestricted operational PSD-rank claim. Two independent cold mathematical reconstructions checked both field-safe factor directions and the exact decision reduction. The relevant untruncated own category trees and broad own semantic searches found no matching field-restricted deterministic-padding result.

