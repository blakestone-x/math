# Exact partial-ignorance communication tables for complex and real qutrits, and the minimal-dimension boundary in every dimension

**Reviewed mathematical result, 25 December 2026.** Two separate internal cold mathematical audits of the exact original version (21960 UTF-8 bytes, SHA-256 `17046c0fb3241db5e4899a6427d1558963286b638dfabe35ffad2350b0400205`) passed. This revision changes only review status and attribution, not mathematics. It is not human-peer-reviewed, formally verified, or priority-settled. The new restriction is the exact high-exclusion/minimal-dimension boundary, and consequently the complete three-dimensional communication tables. Several low-exclusion constructions and general matrix-factorization tools used below are explicitly known. No full all-dimension communication table or ultraweak comparison classification is claimed.

## 1. Problem, conventions and results

For \(n\ge2\) and \(1\le t\le n-1\), let \(C(n,t)\) be the row-stochastic real matrix whose rows are indexed by \(t\)-subsets \(T\subset[n]\) and columns by \(j\in[n]\), with entries
\[
 C(n,t)_{Tj}=
 \begin{cases}
 0,&j\in T,\\
 1/(n-t),&j\notin T.
 \end{cases}
 \tag{1}
\]
Over \(\mathbb F=\mathbb C\) or \(\mathbb R\), a dimension \(d\) implementation means a single measurement \(M_1,\ldots,M_n\succeq0\) on \(\mathbb F^d\), summing to the identity, and a positive semidefinite trace-one operator \(\rho_T\) for every row such that
\[
 \operatorname{tr}(\rho_T M_j)=C(n,t)_{Tj}.
 \tag{2}
\]
In the complex case operators are Hermitian; in the real case they are real symmetric. Arbitrary mixed states and non-rank-one effects are allowed in the definition. There is no shared randomness, conditioning on externally hidden auxiliary information, entanglement assistance, or input-dependent choice of measurement.

The source is T. Heinosaari and O. Kerppo, *Communication of partial ignorance with qubits*, J. Phys. A: Math. Theor. 52 (2019), 395301, DOI [10.1088/1751-8121/ab3ae4](https://doi.org/10.1088/1751-8121/ab3ae4), [arXiv:1903.04899v2](https://arxiv.org/pdf/1903.04899v2). Its Section 4, equations (23)–(25), uses precisely (1)–(2), called \(C^{\mathrm{opt}}_{n,t}\); its Section 5 and end of Section 6 leave the general communication tables open. The subsequent paper T. Heinosaari, O. Kerppo and L. Leppäjärvi, *Communication tasks in operational theories*, J. Phys. A 53 (2020), 435302, DOI [10.1088/1751-8121/abb5dc](https://doi.org/10.1088/1751-8121/abb5dc), [arXiv:2003.05264](https://arxiv.org/pdf/2003.05264), denotes the same matrix up to row order by \(G_{n,t}\). Following Example 4, that paper explicitly notes a lack of useful bounds for \(1<t<n\) apart from its earlier general bounds and known \(G_{4,2}\).

**Theorem 1 (all dimensions, exact minimal-dimension boundary).** Every implementation of (1) has \(d\ge t+1\). Suppose \(d=t+1\). Then:

- Over \(\mathbb R\), implementation is possible if and only if \(n=d\) or \(n=d+1\).
- Over \(\mathbb C\) and \(d\ge3\), implementation is possible if and only if \(n=d\) or \(n=d+1\).
- Over \(\mathbb C\) and \(d=2\), implementation is possible precisely for \(n=2,3,4\), the already known qubit result.

In the feasible cases \(n=d,d+1\), every dimension-\(d\) implementation has pure states and rank-one effects, and is unique up to orthogonal/unitary transformation for the fixed labels (vector phases do not affect effects or states). For \(n=d\) it is the orthogonal-basis realization; for \(n=d+1\) it is the Parseval regular-simplex frame. The known complex qubit \(n=4\) case does not need a new uniqueness argument here.

**Theorem 2 (full dimension-three tables).** A complex qutrit implements exactly the following (and no others):
\[
\begin{array}{c|c}
t & n\\ \hline
1 & 2,3,\ldots,9\\
2 & 3,4
\end{array}
\]
A real qutrit implements exactly:
\[
\begin{array}{c|c}
t & n\\ \hline
1 & 2,3,\ldots,6\\
2 & 3,4
\end{array}
\]
The complex and real \(t=1\) rows and the individual complex and real \(n=4,t=2\) example are already consequences of the 2015–2020 literature. The new ingredient is ruling out the remaining higher-exclusion cases, including \(n\ge5,t=2\), and the general boundary theorem. We give explicit constructions also for the real qutrit.

**Theorem 3 (dimension compression, general bounds).** Whenever \(C(n,t)\) is implementable in dimension \(d\), for each integer \(0\le s<t\), the matrix \(C(n-s,t-s)\) is implementable in dimension at most \(d-s\). In particular, using the usual real dimension of the relevant Hermitian or symmetric matrix space gives
\[
\begin{split}
 n-t+1&\le(d-t+1)^2 &&(\mathbb C),\\
 n-t+1&\le\frac{(d-t+1)(d-t+2)}2 &&(\mathbb R).
\end{split}
\tag{3}
\]
For \(d\ge3\), the sharper exact \(n\le d+1\) boundary in Theorem 1 is not simply the complex linear-dimension bound (3).

For clarity, an implementation in lower dimension extends to a larger one by embedding all states into a subspace and distributing the extra identity over the effects, e.g., entirely to one effect. The tables are not assuming exact rank of the ambient Hilbert space beyond dimension.

## 2. Exclusion forces strict growth of ranges

For positive semidefinite operators \(X,Y\) over either field,
\[
 \operatorname{tr}(XY)=0\ \Longleftrightarrow\
 \operatorname{ran}X\perp\operatorname{ran}Y.
 \tag{4}
\]
Indeed \(\operatorname{tr}(XY)=\|X^{1/2}Y^{1/2}\|_F^2\); this vanishes exactly when the ranges are orthogonal.

Assume (2). Write \(U_j=\operatorname{ran}M_j\); each \(U_j\ne0\), because \(j\) has positive probability in some row. For every \(t\)-set \(T\) and \(j\notin T\), we have
\[
 U_j\not\subseteq\sum_{i\in T}U_i.
 \tag{5}
\]
Otherwise (4) would imply \(\rho_T\) annihilates \(U_j\), contradicting its positive probability in (1). More generally (5) holds with \(T\) replaced by any set \(A\) of at most \(t\) indices not containing \(j\): extend \(A\) to a \(t\)-set that still avoids \(j\), possible since \(n\ge t+1\).

It follows that for any ordered list of distinct \(j_1,\ldots,j_k\) of length \(k\le t+1\), adjoining each \(U_{j_i}\) strictly increases the dimension of the previous sum. In particular,
\[
 \dim\left(\sum_{i=1}^k U_{j_i}\right)\ge k.
 \tag{6}
\]
This proves the universal bound \(d\ge t+1\). It also gives the stronger estimate \(d\ge\operatorname{rank}(M_j)+t\) for every \(j\), by starting a list of \(t+1\) indices with \(j\).

The rank lower bound \(t+1\) is consistent with standard triangular-submatrix lower bounds on psd rank, and the proof is included to establish the rigidity and compression that follow. It is not claimed as a first general psd-rank support technique.

## 3. Minimal dimension is equivalent to a constant-modulus Plücker frame

Now suppose \(d=t+1\). By the last estimate every \(M_j\) has rank one, so each can be written
\[
 M_j=v_jv_j^*, \quad v_j\ne0,\qquad \sum_jv_jv_j^*=I_d,
 \tag{7}
\]
where \(^*\) denotes conjugate transpose or transpose as appropriate. Moreover every \(d\)-subset of the columns \(v_j\) is a basis by (6), since it spans a \(d\)-dimensional space. Each \((d-1)\)-set \(T\) therefore spans a hyperplane, and (4) forces \(\rho_T=u_Tu_T^*\), where \(u_T\) is any unit vector orthogonal to the hyperplane.

Fix \(T\). Choose a unitary or orthogonal basis whose last vector is \(u_T\), and let the first \(d-1\) basis vectors span the column hyperplane. Expanding the determinant of \(d\) columns along the last row shows that for any \(j\notin T\),
\[
 |\det[v_i:i\in T;\ v_j]|
     =g_T\,|\langle u_T,v_j\rangle|,
 \tag{8}
\]
where \(g_T>0\) is the absolute determinant of the coordinates of the \(d-1\) independent columns in an orthonormal basis of their hyperplane, independent of \(j\). Since the Born probabilities in (1) are equal on \(j\notin T\), (8) shows all determinants for bases extending fixed \(T\) have the same modulus. Any two \(d\)-subsets can be connected by exchanges of one index: replace one element outside the second set by one inside the second until they coincide. Consecutive subsets have \(d-1\) common elements. Therefore all maximal minors of the \(d\times n\) column matrix \(V=[v_1,\ldots,v_n]\) have a common positive modulus.

Conversely, suppose any rank-\(d\) matrix \(W\) over the field has all its maximal minors of the same nonzero modulus. Then \(WW^*\) is positive definite, and define
\[
 V=(WW^*)^{-1/2}W.
 \tag{9}
\]
We obtain \(VV^*=I_d\); multiplying on the left by a fixed invertible matrix multiplies all maximal minors by the same determinant, preserving their equal positive modulus. Define effects and pure states as in (7) and (8). Every excluded \(T\) has exactly the intended zeros. Equation (8) shows each probability on its complement is equal and positive. Their sum is one by (7), so they equal \(1/(n-d+1)\). Thus (2) holds for \(t=d-1\).

We have established the exact equivalence between (2) in minimal dimension and the existence of a full-rank constant-modulus maximal-minor matrix. This is the bridge to complex-unimodular matroid theory. The exclusion of uniform minors \(U_{2,5}\) and \(U_{3,5}\) from complex-unimodular matroids is classical; see Y.-B. Choe, J. G. Oxley, A. D. Sokal and D. G. Wagner, *Homogeneous multivariate polynomials with the half-plane property*, Adv. Appl. Math. 32 (2004), 88–187, [arXiv:math/0202034v2](https://arxiv.org/pdf/math/0202034v2), especially Theorems 8.9 and 8.15(b) and the paragraph before Section 9 (DOI [10.1016/S0196-8858(03)00078-2](https://doi.org/10.1016/S0196-8858(03)00078-2)). We do not claim that excluded-minor theorem as new. The following elementary proof specializes the needed obstruction and suffices on its own.

## 4. Equal-minor obstruction and realizations

Assume a matrix \(W\) exists as in Section 3. Normalize its first \(d\) independent columns to \(I_d\) by left multiplying by their inverse. All maximal minors now have modulus exactly one.

Each entry of every further column has absolute value one, by considering the basis made of that column and all but one identity column. Suppose there are at least two further columns \(a,b\). Replacing two distinct identity columns by \(a,b\) in the maximal minor gives
\[
 |a_i b_j-a_j b_i|=1\qquad(i\ne j).
 \tag{10}
\]
In the complex case set \(z_i=a_i/b_i\). All \(z_i\) lie on the complex unit circle, and since \(|b_i b_j|=1\), (10) gives \(|z_i-z_j|=1\) for all distinct \(i,j\). Such a set has at most two points: if any first point is rotated to 1, the only two points at distance 1 from it on the unit circle are \(e^{i\pi/3}\) and \(e^{-i\pi/3}\), which have mutual distance \(\sqrt3\ne1\). Thus for \(d\ge3\) there cannot be two further columns. In the real case all \(z_i\) are \(\pm1\), and distance exactly 1 is impossible for even two indices; hence for every \(d\ge2\) there cannot be two further columns.

For the remaining complex \(d=2\) case, \(n\le d^2=4\) follows from the ordinary rank of \(C(n,1)\): after a row permutation it is \((J-I)/(n-1)\), invertible for \(n\ge2\). A complex \(d\)-dimensional Hermitian trace pairing factors any table through a real vector space of dimension \(d^2\), so a table rank larger than \(d^2\) is impossible. This is also the source's already known Proposition 1 and Theorem 1.

Existence for \(n=d\) is realized by \(W=I_d\). For \(n=d+1\), take \(W=[I_d\mid\mathbf1_d]\), with all maximal determinants \(\pm1\). The normalized realization (9) is over both fields. For complex \(d=2,n=4\), take
\[
 W=\begin{pmatrix}1&0&1&1\\0&1&1&e^{i\pi/3}\end{pmatrix}.
\]
All its six maximal determinants have modulus one, including \(e^{i\pi/3}-1\) in the last pair. This recovers the known qubit exception by the same method. Hence the existence classification of Theorem 1 is complete.

### Rigidity

In minimal dimension, states and effects have already been forced to rank one. When \(n=d\), (7) makes the square matrix \(V\) unitary/orthogonal, so the effects are an orthogonal basis and each excluded-set state is its remaining basis projection.

When \(n=d+1\), the nullspace of the Parseval \(d\times(d+1)\) matrix \(V\) is one-dimensional. The cofactor vector, whose coordinates are the alternating-sign maximal determinants omitting each column, is nonzero and spans this nullspace (by determinant expansion with duplicated row). Normalize it to a unit vector \(w\). Its coordinates have modulus \(1/\sqrt{d+1}\), by the equal-minor result. Since \(VV^*=I\), the column Gram matrix is
\[
 V^*V=I_{d+1}-ww^*.
 \tag{11}
\]
Rephase each column of \(V\) so that all coordinates of the corresponding null vector become equal to \(1/\sqrt{d+1}\). This is permitted over both fields and changes no effect \(v_jv_j^*\). The Gram matrix becomes \(I_{d+1}-J_{d+1}/(d+1)\), identical to that of the Parseval regular simplex. Two full-row-rank matrices with the same Gram matrix differ by a unitary or orthogonal matrix on the left: the linear map taking one list of columns to the other is well-defined (their linear relations are the common kernel of the Gram matrix) and preserves all inner products, hence is an isometry of their full spans. States are the unique hyperplane-complement projectors and transform accordingly. This proves the rigidity assertion.

An immediate exact near-diagonal psd-rank consequence: for \(n=t+3\) and \(t\ge2\), the minimum complex or real dimension is \(t+2=n-1\). Theorem 1 excludes \(d=t+1\) and (6) excludes lower dimensions. A realization in dimension \(n-1\) uses the same Parseval simplex of \(n\) columns as (11) and for each excluded \(t\)-set the normalized orthogonal projection onto its complement span, of dimension \(n-1-t\). Permutations of the simplex labels are implemented by orthogonal transformations fixing the all-ones vector in its standard model; therefore permutations fixing \(T\) preserve that state and act transitively on the remaining labels, so their probabilities are uniform. The same construction gives dimension \(n-1\) for arbitrary \(1\le t\le n-2\). This is a construction, not a claim of optimality there. The case \(t=1,n=4\) gives complex minimum 2 and real minimum 3, known.

## 5. Compression and recursive dimension bounds

Given a dimension-\(d\) implementation and any \(s\)-set \(A\subset[n]\), \(0\le s<t\), restrict to
\[
 H_A=\left(\sum_{i\in A}U_i\right)^\perp.
\]
Its dimension is at most \(d-s\) by (6). Every state indexed by \(T\supseteq A\), \(|T|=t\), is supported in \(H_A\) by (4). Compress the effects for \(j\notin A\) to \(H_A\). They are PSD and sum to the identity of \(H_A\), since compressed excluded effects vanish. Index the resulting states by \(T\setminus A\) and remaining columns by \([n]\setminus A\). Their entries are exactly \(C(n-s,t-s)\), as the surviving denominator is still \(n-t\). This proves the first assertion of Theorem 3.

With \(s=t-1\), the compressed table is \(C(n-t+1,1)\), of ordinary rank \(n-t+1\). The real dimension of Hermitian matrices on a complex \(h\)-dimensional space is \(h^2\), and symmetric matrices on a real such space have dimension \(h(h+1)/2\). The factorization through the bilinear trace pairing therefore gives (3).

Also, fixing \(t\) and reducing \(n\) by restricting labels preserves implementability in the same dimension; the argument in the next section handles the normalization. This is a statement about existence of realizations on a Hilbert space, not a claim that the tables are ultraweakly comparable by stochastic maps.

## 6. Complete qutrit tables

### General restriction of labels

If \(C(N,t)\) has a realization in dimension \(d\), choose a subset \(J\subset[N]\) of \(n\ge t+1\) labels and retain rows whose excluded set \(T\) lies in \(J\). Let
\[
 E=\sum_{j\in J}M_j,\qquad
 a=\frac{n-t}{N-t}>0.
\]
The surviving probabilities sum to \(a\) for every such row. On \(\operatorname{ran}E\), set
\[
 M_j'=E^{-1/2}M_jE^{-1/2},\quad
 \rho_T'=E^{1/2}\rho_TE^{1/2}/a
 \qquad(j\in J).
 \tag{12}
\]
The inverse is taken only on the positive spectral support of \(E\). Every \(M_j\) for \(j\in J\) annihilates \(\ker E\), since \(M_j\preceq E\). The effects in (12) sum to the support identity, and states have trace one because \(\operatorname{tr}(\rho_TE)=a\). Cyclicity of trace gives their probabilities as the old ones divided by \(a\), exactly \(C(n,t)\). The support dimension is at most \(d\) and may be enlarged by padding if desired.

This is the familiar psd-factorization submatrix normalization principle, explicitly already used by Heinosaari–Kerppo–Leppäjärvi 2020 after their Example 4 to establish all smaller uniform-antidistinguishability matrices. We provide the exact measurement normalization to cover both fields, singular support, and all fixed \(t\), without suggesting novelty for the underlying operation.

### Complex dimension three, \(t=1\)

The ordinary rank \(n\) of \(C(n,1)\) is at most 9 when implemented by complex qutrits. The remaining cases \(n\le9\) are already achievable via a known qutrit SIC and the restriction principle. Here are explicit coordinates to keep the conclusion self-contained. Write \(\omega=e^{2\pi i/3}\) and take the nine unit vectors
\[
 (0,1,-\omega^a)/\sqrt2,\quad
 (-\omega^a,0,1)/\sqrt2,\quad
 (1,-\omega^a,0)/\sqrt2,\qquad a=0,1,2.
 \tag{13}
\]
These are the standard Hesse SIC lines. Distinct vectors within one displayed group have inner product of magnitude \(1/2\), using \(|1+\omega|=|1+\omega^2|=1\); vectors in different groups share a single nonzero coordinate and again have inner product magnitude \(1/2\). Their projectors \(P_i\) sum to \(3I_3\), since every diagonal occurs in two groups, and the off-diagonal sums use \(1+\omega+\omega^2=0\). Thus \(M_i=P_i/3\) are a POVM and \(\rho_i=(I-P_i)/2\) are density matrices. Their overlap is zero when the labels agree and \((1-1/4)/6=1/8\) otherwise. This realizes \(C(9,1)\), and (12) yields all \(2\le n\le9\). The original source's Example 3 provides exactly this SIC-to-uniform-antidistinguishability mechanism in any dimension possessing a SIC; no first novelty for \(t=1\) is asserted.

### Real dimension three, \(t=1\)

The ordinary rank \(n\) is at most 6 because the dimension of real symmetric \(3\times3\) matrices is 6. Here the familiar six equiangular icosahedral lines furnish the matching construction. Put \(\phi=(1+\sqrt5)/2\) and choose the six unit vectors
\[
 \frac{(0,1,\pm\phi)}{\sqrt{1+\phi^2}},\quad
 \frac{(\pm\phi,0,1)}{\sqrt{1+\phi^2}},\quad
 \frac{(1,\pm\phi,0)}{\sqrt{1+\phi^2}}.
 \tag{14}
\]
Every distinct pair has inner product of magnitude \(\phi/(1+\phi^2)=1/\sqrt5\): within a group use \(1-\phi^2=-\phi\), and across groups use their unique shared nonzero coordinate. The six projectors sum to \(2I_3\), with off-diagonal contributions canceling in sign pairs. Thus \(M_i=P_i/2\) and \(\rho_i=(I-P_i)/2\) realize off-diagonal probability \((1-1/5)/4=1/5\) and diagonal zero. By (12), every \(2\le n\le6\) is feasible. This is an explicit use of a classical real equiangular tight frame, not a new frame construction or a first real t=1 table: Fawzi–Gouveia–Parrilo–Robinson–Thomas, arXiv:1407.4095, Example 5.1, already give the exact real psd rank of every derangement matrix, which implies this row by the standard normalized measurement conversion (12).

### Both fields, \(t\ge2\)

By (6), \(t\ge3\) is impossible in dimension three. For \(t=2\), the dimension is exactly \(t+1\), with \(d\ge3\); Theorem 1 gives \(3\le n\le4\), and the basis and simplex constructions realize both. This is the step that completes the tables, proving impossibility for larger \(n\) even with general mixed states and arbitrary PSD effects.

## 7. Prior and scope

Primary 2019 source directly inspected in the latest v2 PDF: §§4–5 specify the table and examples; at the end of §6 the general question about implementable \((n,t)\) remains stated. The source proves the complex qubit table, the rebit table, and gives a **real** explicit \(n=4,t=2\) qutrit realization in Example 5. These are exact prior and are credited. The 2020 follow-up §5 Example 4 and immediate paragraphs prove the known \(t=1\) reduction to SIC/PSD rank results and subset normalization, and state that they have no useful further \(1<t<n\) bounds besides their general bound and the example \(G_{4,2}\). Kerppo's *Partial-ignorance communication tasks in quantum theory*, Phys. Rev. A 105 (2022), 062607, [arXiv:2202.08581](https://arxiv.org/abs/2202.08581), DOI [10.1103/PhysRevA.105.062607](https://doi.org/10.1103/PhysRevA.105.062607), explicitly treats a different generalized setting in which Bob has an input and multiple possible measurement choices. The present theorem is only about the original single-measurement exact table (1).

The constant-modulus minor classification is adjacent classical complex-unimodular and regular matroid theory, explicitly credited in §3; we claim neither first matroid representation results nor new equiangular frame constructions. General older triangular-submatrix lower bounds on psd rank, e.g., H. Fawzi, J. Gouveia, P. A. Parrilo, R. Z. Robinson, R. R. Thomas, *Positive semidefinite rank*, Math. Program. 153 (2015), 133–177, [arXiv:1407.4095](https://arxiv.org/abs/1407.4095), DOI [10.1007/s10107-015-0922-1](https://doi.org/10.1007/s10107-015-0922-1), are also acknowledged. Their Example 5.1 gives the exact real psd rank of every derangement matrix \(J-I\), so the real t=1 row is prior; the explicit icosahedral construction is included only for self-containedness. The new scoped contribution is the exact operational reduction and boundary rigidity, ruling out the previously unresolved higher-exclusion qutrit cases, and the residual-dimension bound.

Direct WRS search as of 25 December 2026 (12447 works, 12637 versions) yielded zero for 1903.04899, 10.1088/1751-8121/ab3ae4, 2003.05264, “qutrit partial ignorance,” “hypersimplex positive semidefinite rank.” Broad “uniform antidistinguishable” and “communication tables qutrit” returned off-target work; WRS-P002736-v1 was directly inspected and concerns multi-measurement Hesse–Torpedo score and entanglement-assisted witness, not the present table. Internal exact source and qutrit communication table searches returned zero. Conventional queries for partial-ignorance qutrit implementation, equal-modulus minors, and uniform matroids retrieved the primary sources and credited adjacent results, not the present high-exclusion boundary or full qutrit tables. More expansive alternatives and external priority are not exhaustively settled.

This proof does not settle SIC existence in every dimension, all cases \(2\le t<d-1\) for arbitrary larger dimensions, the entire ultraweak preordering of the tables, or any experimental/hardware question.

## 8. Mathematical cold review

- Director independent proof review: `Heinosaari-Kerppo-Partial-Ignorance-Qutrit-Minimal-Boundary-Director-Independent-Cold-Audit-20261225.md` (2117 bytes).
- Predual2 independent mathematical proof review: `Heinosaari-Kerppo-Qutrit-Partial-Ignorance-Equal-Minor-Boundary-Independent-Cold-Audit-Predual2-20261225.md` (6944 bytes; SHA-256 `656437ca39154c7c86717ceaec2cd96b03855a5743269022a403a3526a2e7afc`).

Both reviewed the exact v1 manuscript and found its mathematics correct, including the complete three-dimensional tables, common-range exclusion argument, minimal-rank rigidity, equal-modulus determinants, exact obstruction, and normalization. No human or formal proof review or exhaustive novelty claim is made.
