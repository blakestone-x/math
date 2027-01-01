# Exact depolarizing-output majorization for every stabilizer state and every orthogonally decomposable pure state

## Abstract

The exact all-partial-sum conjecture of Song–Wang–Tomamichel–Fang [1] asks whether the output spectrum of an arbitrary input to a tensor power of a depolarizing channel is majorized by that of a pure product input. We prove the assertion exactly for two broad classes at arbitrary tensor power and throughout the full completely positive parameter range: (i) every stabilizer-state input (and every mixture of stabilizer states) in prime local dimensions, and more generally in prime-power local dimensions with their standard multi-qupit stabilizer structure; (ii) every orthogonally decomposable tensor state, including arbitrary GHZ superpositions, in every local dimension. The stabilizer argument writes the output spectrum as a classical additive syndrome law, then uses sequential coordinate-fibre rearrangement to align each conditional distribution. It works on both sides of the completely depolarizing parameter, including the negative-coefficient regime. The orthogonally decomposable proof is a direct block-matrix comparison and also covers heterogeneous depolarizing channels when all their nonidentity coefficients have the same sign. Tensor products of any such blocks and mixtures inherit the same majorization. This settles a substantial structured portion of the exact conjecture, but does not settle the unrestricted all-state assertion (AIM problem 1040).

The already known two-use assertion in all dimensions and the three-qubit assertion are explicitly credited to Fujiwara–Hashizume, Fannes–Haegeman–Mosonyi–Vanpeteghem, Song–Chen and Eriksson [2–5]. We make no first two-use claim. The new scope is the arbitrary-many-copy stabilizer and orthogonally decomposable classes.

## 1. Definitions and statement

For \(d\ge2\) write
\[
 D_{a,d}(X)=aX+\frac{1-a}{d}(\operatorname{Tr}X)I,\qquad
 -\frac1{d^2-1}\le a\le1,
 \tag{1}
\]
which is the completely positive range. In the notation of [1], \(a=1-p\). Put \(\beta=(1-a)/d\) and \(\alpha=a+\beta\). The eigenvalues of the output on any pure input are
\(\tau=(\alpha,\beta,\ldots,\beta)\);
they are not assumed listed in decreasing order. Recall that for real vectors of equal total sum \(x\prec y\) means the sum of the \(k\) largest coordinates of \(x\) is at most the corresponding sum for \(y\) for every \(k\). For density matrices write \(X\prec Y\) when their eigenvalue vectors have that relation. A finite vector is majorized by another exactly when it is the image under a doubly stochastic matrix (the classical Hardy–Littlewood–Pólya theorem).

**Theorem 1 (stabilizers).** Let \(q=p^k\) be any prime power and let each local \(q\)-dimensional site carry the standard \(k\)-qupit Pauli structure over the prime field \(\mathbb F_p\). For every \(n\ge1\), every stabilizer pure state \(\rho\) on the \(nk\) qupits, grouped into those \(n\) sites, and every CP-range \(a\) in (1),
\[
 D_{a,q}^{\otimes n}(\rho)\prec
    D_{a,q}^{\otimes n}(|0\rangle\langle0|^{\otimes n}).
 \tag{2}
\]
The same holds for convex mixtures of such stabilizer states. For \(k=1\) this is the usual stabilizer structure on prime-dimensional qudits. More generally one may choose a common prime \(p\) and unequal site dimensions \(q_i=p^{k_i}\) and arbitrary CP parameters \(a_i\), even with different signs; the output is then majorized by the corresponding heterogeneous pure-product output.

**Theorem 2 (orthogonal tensors).** Let local dimensions \(d_i\ge2\) be arbitrary, \(i=1,\ldots,n\), and let
\[
 |\psi\rangle=\sum_{j=1}^r\sqrt{\lambda_j}\,
       |v_{1j}\rangle\otimes\cdots\otimes |v_{nj}\rangle,\qquad
 \lambda_j\ge0,\quad\sum_j\lambda_j=1,
 \tag{3}
\]
where for every \(i\), the \(r\) local vectors \(v_{ij}\) are orthonormal. For homogeneous parameters \(a_i=a\) in the CP range of every site, or more generally whenever all nonzero \(a_i\) have the same sign,
\[
 \left(\bigotimes_{i=1}^n D_{a_i,d_i}\right)
        (|\psi\rangle\langle\psi|)
 \prec
 \left(\bigotimes_{i=1}^n D_{a_i,d_i}\right)
        (|0,\ldots,0\rangle\langle0,\ldots,0|).
 \tag{4}
\]
Every two-partite pure state has the form (3) by the Schmidt decomposition, giving a direct derivation of the previously known homogeneous two-use result and a heterogeneous same-sign version. The general \(n\) case applies to arbitrary-dimensional generalized GHZ states with arbitrary coefficients, and local-unitary equivalents. The result extends to product states of any blocks each satisfying either theorem, and arbitrary finite mixtures of those tensor-product inputs on the same sites.

Neither theorem asserts majorization for every input at arbitrary \(n\); in particular general magic states and pure tensors which do not have an orthogonal decomposition are not covered.

## 2. A coordinate-fibre rearrangement lemma

Let \(G_i\) be finite abelian groups, \(G=\prod_{i=1}^n G_i\). A probability on \(G\) is regarded as a finite real vector indexed by \(G\). Let \(Z=(Z_i)\) have independent coordinates, and conditional on \(Z=z\) let \(X=(X_i)\) have independent coordinates, where the conditional law of \(X_i\) depends only on \(z_i\) and is the vector \(u_{i,z_i}\). For an arbitrary deterministic function \(f:G\to G\), consider the law of \(Y=X+f(Z)\). Then let \(u_{i,z_i}^{\downarrow}\) denote the same probability vector rearranged in decreasing order along one fixed coordinate ordering (independent of \(z_i\)).

**Lemma 3.**
\[
 \mathcal L(Y)\prec
       \bigotimes_{i=1}^n\mathbb E_{Z_i} u_{i,Z_i}^{\downarrow}.
 \tag{5}
\]
No linearity of \(f\) is required.

**Proof.** The law of \(Y\) is the mixture of coordinate products
\[
 v(y)=\sum_z w_z\prod_i u_{i,z_i}(y_i-f_i(z)),
 \qquad w_z=\mathbb P(Z=z).
\]
We show how to rearrange one coordinate \(j\), leaving every other factor as it stands. For each fixed fibre with \(y_i\) specified for every \(i\ne j\), this vector along \(y_j\) is a nonnegative weighted sum of the shifted \(u_{j,z_j}\); the weights consist of \(w_z\) multiplied by the other coordinate factors evaluated at the fixed fibre. For any collection of vectors \(u_z\) and nonnegative weights \(c_z\), the triangle inequality for sums of the \(s\) largest coordinates gives
\[
 K_s\left(\sum_z c_z u_z\right)
       \le\sum_z c_z K_s(u_z)
       =K_s\left(\sum_z c_z u_z^\downarrow\right),
\]
where the last equality follows because all rearranged vectors are decreasing in the same ordering. Their total sums are equal. Thus this fibre is majorized by the fibre obtained by replacing every shifted \(u_{j,z_j}\) by its decreasing rearrangement. The argument applies also to fibres of zero total mass. Taking the direct sum of the doubly stochastic fibre transformations gives global majorization from the old law to the new law. Importantly the new law is again the same mixture of products, with precisely the \(j\)-th factor of every summand replaced and all other factors unchanged. Hence the next coordinate can be treated by exactly the same argument. After all \(n\) coordinates, the resulting vector is \(\sum_z w_z\otimes_i u_{i,z_i}^\downarrow\). Independence of the \(Z_i\) turns this mixture into the tensor product in (5). Transitivity of majorization proves the assertion. \(\square\)

This is a classical finite rearrangement argument. It does not assume the joint law was already sorted, or require a single permutation simultaneously sorting every fibre; each fibre has its own doubly stochastic map. The key is that the mixture remains factorized summand by summand under each step.

## 3. Stabilizer syndrome spectra

We first treat one common prime \(p\) and any grouping of \(N=k_1+\cdots+k_n\) qupits into sites. The prime-field Pauli label space is \(\mathbb F_p^N\oplus\mathbb F_p^N\), with standard alternating form
\[
 \omega((x,z),(x',z'))=x\cdot z'-z\cdot x'.
\]
A stabilizer pure state corresponds to a Lagrangian subspace \(L\), dimension \(N\) and isotropic for \(\omega\), together with a consistent assignment of Pauli phases. For qubits one uses the usual phase conventions so that the selected commuting stabilizer generators have the state as a common one-dimensional eigenvector. No phase convention affects the alternating commutation form.

For a Pauli label \(e=(x,z)\) let \(W_e\) be the associated product Pauli unitary. If the stabilizer state is \(|s\rangle\), the vectors \(W_e|s\rangle\) are joint eigenvectors of the \(N\) independent stabilizer generators, with eigenvalues shifted by the commutation phases. Two errors give the same syndrome if and only if \(e-e'\in L^\perp=L\). In that case they produce the same rank-one output projector; otherwise the joint eigenvalues differ at some generator and the output vectors are orthogonal. There are \(p^N\) syndromes, equal to the dimension of the whole signal Hilbert space. Thus for any classical Pauli error distribution, the output on \(|s\rangle\) is diagonal in this joint eigenbasis and its eigenvalue vector is exactly the distribution of the linear syndrome of the error. This is the usual syndrome decomposition of a Pauli channel on a stabilizer state; see [6].

The local depolarizing channel at a \(q_i=p^{k_i}\)-dimensional site is a random Pauli channel with weights
\[
 P_i(0,0)=\frac{1+(q_i^2-1)a_i}{q_i^2},
 \qquad
 P_i(x,z)=\frac{1-a_i}{q_i^2}\quad\text{for }(x,z)\ne(0,0),
 \tag{6}
\]
where \(x,z\in\mathbb F_p^{k_i}\). Both weights are nonnegative precisely over the full CP range of (1). Indeed uniform averaging over the \(q_i^2\) Pauli labels maps \(X\) to \((\operatorname{Tr}X)I/q_i\), and (6) gives exactly (1). The distribution is invariant under every invertible permutation of the nonzero Pauli labels associated with a local Clifford unitary. More generally the depolarizing channel is covariant under all local unitaries on that site. Across different sites the errors are independent.

### 3.1. Normal form with one pivot per qupit

We require a standard graph-state syndrome normal form; we include a linear-algebra proof to make its applicability to the grouped sites clear. Write the syndrome map \(S:\mathbb F_p^{2N}\to\mathbb F_p^N\) by choosing a basis \(\ell_1,\ldots,\ell_N\) of \(L\) and setting
\[
 S(e)=(\omega(\ell_j,e))_{j=1}^N.
\]
It has rank \(N\) and kernel \(L\). Its two columns associated to a given qupit are the images of the two standard Pauli coordinates at that qupit. For any subset \(J\) of the qupits, the span of all \(2|J|\) selected columns has dimension
\[
 \operatorname{rank}S|_{V_J}
 =2|J|-\dim(L\cap V_J)\ge |J|.
 \tag{7}
\]
Indeed the coordinate subspace \(V_J\) is a nondegenerate \(2|J|\)-dimensional symplectic space and its isotropic subspace \(L\cap V_J\) has dimension at most \(|J|\). By the independent-transversal (linear matroid Hall/Rado) theorem [7], condition (7) is sufficient to select exactly one column from each of the \(N\) pairs so that the selected columns are all independent. The simple special case can also be proved by induction: if a proper nonempty subset has equality in the rank condition, independently choose its transversal basis and pass to the quotient span for the remaining pairs; otherwise choose one nonzero column from the last pair and pass to its one-dimensional-span quotient, where every remaining proper nonempty subset retains the required rank. This inductive proof starts at one pair and gives the stated transversal directly.

Use a one-qupit Fourier Clifford if necessary to exchange the two coordinates (with its harmless sign), putting the selected column of each pair into the \(x\)-coordinate. Such a Clifford acts locally within its containing site. It is therefore allowed by the depolarizing covariance and changes neither the CP parameter nor the output spectrum. After an invertible change of basis in the syndrome space, the syndrome map now has form
\[
 S(x,z)=x+A z,\qquad x,z\in\mathbb F_p^N . \tag{8}
\]
This is the usual graph-state normal form (the isotropic condition implies symmetry of the graph matrix with the appropriate convention, but symmetry is not needed for our majorization argument). The construction is valid precisely because of the prime-field symplectic coordinates; it groups the qupits back into \(q_i=p^{k_i}\) sites without changing the site noise distributions (6). We do not assert graph normal form for arbitrary cyclic-module composite-dimensional Pauli groups.

### 3.2. Apply coordinate-fibre sorting

Group the coordinates of (8) by the sites, \(x=(x_i)\), \(z=(z_i)\) with \(x_i,z_i\in\mathbb F_p^{k_i}\). Under (6), the \(z_i\) are independent across sites. Given \(z\), the \(x_i\) are conditionally independent and their laws depend only on \(z_i\):
- If \(z_i\ne0\) with positive probability, all values of \(x_i\) have the same weight, so the conditional law is uniform.
- If \(z_i=0\), the value \(x_i=0\) has conditional weight proportional to \(P_i(0,0)\), and all other \(x_i\) have the same conditional weight proportional to \((1-a_i)/q_i^2\).

Branches with zero probability can be given arbitrary conditional laws. The conditional distributions all have their distinguished coordinate at zero. If \(a_i\ge0\) it is a peak, while if \(a_i<0\) it is a dip. There is consequently one fixed permutation at site \(i\) (put zero first in the peak case, last in the dip case, ties arbitrary) which puts *every* conditional profile in decreasing order. Hence the mean of their decreasing rearrangements is just a permutation of the unconditional \(x_i\) law. Summing (6) over \(z_i\) gives that unconditional law explicitly:
\[
 \mathbb P(x_i=0)=P_i(0,0)+(q_i-1)\frac{1-a_i}{q_i^2}
                =a_i+\frac{1-a_i}{q_i}=\alpha_i,\qquad
 \mathbb P(x_i\ne0\text{ at each value})=\frac{1-a_i}{q_i}=\beta_i .
 \tag{9}
\]
Equation (8) is exactly the random vector \(Y=X+f(Z)\) of Lemma 3 with \(f(z)=Az\) interpreted in the grouped coordinates. Therefore its law, which is the output eigenvalue vector on the stabilizer state, is majorized by
\(\bigotimes_i(\alpha_i,\beta_i,\ldots,\beta_i)\)
up to coordinate permutations. This is precisely the pure-product output spectrum.

The proof is unchanged at \(a_i=0\), \(a_i=1\) and the negative CP endpoint. In particular no division by a zero branch probability is needed. It is valid for arbitrary different CP parameters at the sites, including parameters of opposite signs, because each site has its own fixed sorting ordering. This proves Theorem 1 for pure stabilizer states. For mixtures, the convexity of all matrix Ky Fan functions \(K_s(X)=\sum_{l=1}^s\lambda_l^\downarrow(X)\) preserves every upper partial-sum bound. \(\square\)

The preceding argument is stronger than a comparison of purities, Rényi entropies, or Schatten norms: every Ky Fan inequality follows from the same classical syndrome rearrangement. Nothing is assumed about the entanglement structure of the stabilizer state; graph states, codes, cluster states and any mixtures of stabilizer states are included.

## 4. Orthogonal-tensor inputs (arbitrary local dimensions)

We prove Theorem 2 independently of the stabilizer structure. Local unitary covariance reduces (3) to
\[
 |\psi\rangle=\sum_{j=1}^r\sqrt{\lambda_j}|j,\ldots,j\rangle
\]
in local computational bases of dimensions \(d_i\). Put
\(\beta_i=(1-a_i)/d_i,\ \alpha_i=a_i+\beta_i\), and denote
\[
 B=\prod_i\beta_i,\qquad C=\prod_i\alpha_i,\qquad A=\prod_i a_i .
\]
The only off-diagonal entries of the channel output occur within the \(r\)-dimensional subspace \(\mathcal H_0\) spanned by \(|j,\ldots,j\rangle\) for \(j=1,\ldots,r\). Indeed the cross term of the input \(|j,\ldots,j\rangle\langle l,\ldots,l|\), \(j\ne l\), has trace zero in every local factor, so the tensor channel multiplies it by \(A\), without creating any other terms. The diagonal output of the input diagonal mixture is
\(\sum_j\lambda_j \bigotimes_i D_{a_i,d_i}(|j\rangle\langle j|)\).
In \(\mathcal H_0\) its diagonal entry at \(j\) is \(B+(C-B)\lambda_j\). Consequently the whole output block there is
\[
 M=B I_r+(C-B-A)\Lambda + A v v^\dagger,\qquad
 \Lambda=\operatorname{diag}(\lambda_1,\ldots,\lambda_r),\
 v_j=\sqrt{\lambda_j}. \tag{10}
\]
Its trace is \(rB+C-B\), irrespective of the input coefficients.

On the orthogonal complement of \(\mathcal H_0\) the output is diagonal and is an affine mixture of diagonal product-state outputs. The pure-product input \(|1,\ldots,1\rangle\) has on \(\mathcal H_0^\perp\) exactly the same reference subvector, up to a permutation, as any input basis vector \(|j,\ldots,j\rangle\), \(j\le r\): permuting labels \(1\leftrightarrow j\) simultaneously at all sites preserves \(\mathcal H_0\) and its complement. Thus the outside subvector is majorized by the corresponding pure-product subvector by convexity under permutations. It remains to compare the eigenvalues of (10) with the pure-product block vector
\[
 (C,B,\ldots,B). \tag{11}
\]

If all \(a_i\ge0\), then \(C-B=\prod_i(a_i+\beta_i)-\prod_i\beta_i\ge A\ge0\). This is true also at \(a_i=0\) or \(a_i=1\) by expansion of the nonnegative product. Therefore \(M-BI_r\ge0\). Its trace is \(C-B\); the eigenvalues of any nonnegative matrix of that trace are majorized by \((C-B,0,\ldots,0)\) simply by comparing all partial sums. Adding \(B\) proves the desired block comparison.

If all nonzero \(a_i\le0\), set \(u_i=|a_i|\). The CP range gives
\[
 0\le u_i\le\beta_i/d_i,\qquad \alpha_i=\beta_i-u_i ,
\]
because \(-a_i\le1/(d_i^2-1)\) is equivalent to \(d_i|a_i|\le\beta_i\). All \(\beta_i>0\), and writing \(x_i=u_i/\beta_i\) yields \(0\le x_i\le1/d_i\le1/r\). Thus
\[
 B-C=B\left[1-\prod_i(1-x_i)\right]\ge B\max_i x_i.
 \tag{12}
\]
If \(A=0\), then (10) has \(M-BI_r\le0\) immediately. If \(A<0\), then \(|A|=B\prod_i x_i\le B\max_i x_i\le B-C\), giving \(C-B-A\le0\), and again both terms in (10) are nonpositive. Finally, if \(A>0\) (thus no zero factors and the number of negative factors is even, necessarily \(n\ge2\)), then
\[
 (r-1)A\le B-C. \tag{13}
\]
For \(r=1\) this is immediate; for \(r\ge2\),
\((r-1)\prod_i x_i\le (r-1)r^{-(n-1)}\max_i x_i\le\max_i x_i\),
and (12) proves (13). By Cauchy–Schwarz
\[
 v v^\dagger\le r\Lambda
\]
(the stronger factor \(|\{j:\lambda_j>0\}|\) also works). Inserting into (10) gives
\[
 M-BI_r\le (C-B-A+rA)\Lambda
             = (C-B+(r-1)A)\Lambda\le0.
\]
Thus in all the nonpositive-parameter cases the eigenvalues of \(BI_r-M\) are nonnegative with total sum \(B-C\), and are majorized by \((B-C,0,\ldots,0)\). Negating preserves majorization (equivalently compare the bottom partial sums using equal total sums); adding \(B\) proves that the eigenvalues of \(M\) are majorized by (11), now with its smaller eigenvalue \(C\) and repeated larger value \(B\).

Combining the two block majorizations is legitimate by taking the direct sum of their corresponding doubly stochastic matrices, or by the identity that the \(k\)-largest sum of a direct sum is the maximum over allocations of \(k\) between the two summands. This proves (4).

If some \(a_i=0\) but others share a sign, the relevant case above still applies. Orthogonally decomposable inputs with all positive coefficients \(a_i\), or with all negative coefficients, have thus been treated in arbitrary and unequal local dimensions. We do not assert this heterogeneous GHZ comparison for mixed signs here, except in the overlapping stabilizer cases of Theorem 1.

Finally if \(X_i\prec Y_i\) for each of finitely many independent blocks, then \(\otimes_i X_i\prec\otimes_i Y_i\): take tensor products of the doubly stochastic maps on their eigenvalue vectors. Thus any product of blocks satisfying either theorem obeys the full pure-product target on all its sites. Convex mixtures preserve all Ky Fan bounds as already explained after Theorem 1. \(\square\)

## 5. Relation to the exact conjecture and source scope

The actual current version of [1] is arXiv:2609.37240v2 (13 November 2026). Its Introduction Eq. (2) states the all-state all-tensor-power exact majorization conjecture, and the Discussion explicitly retains the general exact problem. Its main theorem compares shifted log determinants and establishes approximate majorization. Those results alone do not imply all Ky Fan inequalities. AIM #1040 reproduces the exact conjecture. The present proofs establish exact ordering on arbitrarily entangled stabilizer states and on orthogonally decomposable tensors at every power, rather than merely reducing the approximate defect. They give exact zero-defect Ky Fan comparisons for those inputs and may be used whenever a channel coding analysis restricts inputs to those classes. No unrestricted coding converse, exact all-input capacity refinement or full solution of AIM #1040 is inferred.

The two-copy case is already present in the two-copy depolarizing work of Fujiwara–Hashizume [2] and the closely related transpose-depolarizing Schmidt-block analysis of Fannes et al. [3], and is explicitly stated across the full CP range in Eriksson's December 17, 2026 manuscript [5]. The latter also treats the already obtained three-qubit compatible spin-alignment cases [4], full CP range for those three qubits, and counterexamples to the *unconstrained* strong spin alignment conjecture (which is different from the present exact compatible depolarizing question). We reproduce a homogeneous two-copy derivation incidentally as a special case of the orthogonal-tensor argument, not as a new solution of that case. The exact arbitrary-tensor-power stabilizer proof does not follow just from two-copy or three-qubit results; the source [5] treats GHZ examples only in a different reduction-map obstruction, not the general GHZ majorization theorem. The legitimate input class for our new syndrome argument includes every standard stabilizer state but not every quantum state.

An independent exact rational diagnostic enumerates the Pauli errors directly, constructs graph-state syndrome distributions and compares every decreasing partial sum to the pure-product reference. `Depolarizing-StabilizerSyndrome-FibreMajorization-ExactRationalDiagnostic-20270101.py` passed 48 graph-state cases in prime and grouped prime-power local dimensions with heterogeneous signed CP parameters. This is a diagnostic only; §§2–4 are the all-parameter proofs. Independent cold mathematical reconstructions passed, including the fibre-rearrangement inequality, independent-transversal syndrome normal form, grouped prime-power and signed channel probabilities, and the orthogonal-tensor negative-parameter matrix comparison. Fresh scoped current primary-source searches and live raw registry screening (World Research State 14,045 entries; AIRR 5,277 entries), together with repository path screening, found [5] as the nearby exact two/three-copy antecedent, and no exact all-stabilizer or arbitrary-power orthogonal-tensor majorization counterpart. Its full manuscript source was directly read for scope.

## References

[1] Z. Song, X. Wang, M. Tomamichel, K. Fang, *Approximate majorization and high-order capacity of quantum depolarizing channels*, [arXiv:2609.37240v2](https://arxiv.org/abs/2609.37240v2), 13 November 2026, Introduction Eq. (2), Theorem 4 and Discussion.

[2] A. Fujiwara, T. Hashizume, *Additivity of the capacity of depolarizing channels*, Phys. Lett. A 299, 469–475 (2002), [doi:10.1016/S0375-9601(02)00735-1](https://doi.org/10.1016/S0375-9601(02)00735-1).

[3] M. Fannes, B. Haegeman, M. Mosonyi, D. Vanpeteghem, *Additivity of minimal entropy output for a class of covariant channels*, [arXiv:quant-ph/0410195](https://arxiv.org/abs/quant-ph/0410195), §3, two-copy Schmidt-block comparison of transpose-depolarizing channels.

[4] Z. Song, L. Chen, *A counterexample to the strong spin alignment conjecture*, J. Math. Phys. 67, 112202 (2026), three-qubit compatible spin-alignment consequence as credited with exact scope in [5].

[5] L. Eriksson, *Exact Depolarizing Channel Output Majorization and Three-Qubit Spin Alignment*, December 17, 2026, [DOI 10.5281/zenodo.25710135](https://doi.org/10.5281/zenodo.25710135), [full manuscript source](https://github.com/lluiseriksson/depolarizing-majorization-spin-alignment-lean4/blob/main/paper/main.tex), AIRR ARR-2026-154SP63TGV9F7VES v1. Exact two-use full CP range (with stricter quantitative refinements), three-qubit prior and spin-alignment scope.

[6] D. Gottesman, *Stabilizer Codes and Quantum Error Correction*, Caltech PhD thesis (1997), [arXiv:quant-ph/9705052](https://arxiv.org/abs/quant-ph/9705052), standard syndrome formalism. The prime-field extension and transversal normal form follow directly from the argument in §3.1.

[7] R. Rado, *A theorem on independence relations*, Quarterly Journal of Mathematics os-13 (1942), 83–89. Linear independent transversal theorem; a direct induction proof for the paired-column situation is also given in §3.1.

[8] K. Goodenough, A. Sajjad, E. Kaur, S. Guha, D. Towsley, *Bipartite entanglement of noisy stabilizer states through the lens of stabilizer codes*, IEEE ISIT 2024, [arXiv:2406.02427v2](https://arxiv.org/abs/2406.02427v2). Direct prior use of Pauli-noisy stabilizer spectra and syndrome codes; the arbitrary-power majorization comparison is distinct.
