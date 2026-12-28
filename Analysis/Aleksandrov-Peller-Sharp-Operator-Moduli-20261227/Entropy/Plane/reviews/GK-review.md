# Review of the finite tests for Gohberg–Krein ideals

28 December 2026. My conclusion is affirmative for the uniform finite-matrix criterion, and hence for Problem 5.10 under the finite-dimensional convention explicitly given by Kissin–Shulman in 2005. There is a quantifier issue for the literal formulation on arbitrary subsets of the plane. I give the correction and proof below. A universal bound of four times the finite constant works. The proof also gives equality of the optimal constants for several cases, including Schatten \(S_p\) for \(1<p<\infty\). I do not obtain equality for every symmetric norm.

## Source and convention audit

I checked the [26 May 2025 manuscript](https://repository.londonmet.ac.uk/10510/1/Operator%20Lipsch%20Func%20Revision%20of%20Submission%20NEWVAR%20without%20showkeys.pdf) of E. Kissin, D. Potapov, V. Shulman and F. Sukochev, *Operator-Lipschitz functions on symmetrically normed ideals with non-trivial Boyd indices*, in particular pages 1–4 and 21–26. The location of the numbered question is the manuscript's page 26. I have not checked the version of record for wording changes.

* Section 1 fixes an infinite-dimensional separable Hilbert space. Equations (1.1)–(1.2) use ideals of compact operators, with the ideal norm infinite off the ideal. The spectrum condition uses the entire spectrum. Equation (1.4) tests all bounded normal pairs with spectra in \(\alpha\), with a substantive condition when the difference is in \(J\).
* The earlier paper of Kissin–Shulman, [*Classes of operator-smooth functions. I. Operator-Lipschitz functions*](https://doi.org/10.1017/S0013091503000178), Proc. Edinb. Math. Soc. 48 (2005), 151–173, explicitly states in Remark 2.1(iii)–(iv), page 155, that statements on ideals include finite-dimensional Hilbert spaces and that when \(0\notin\alpha\) a proper-ideal test concerns finite-dimensional operators. Their Definition 1.1 is the pair-in-the-ideal notion, called pLip in the 2025 manuscript. Their Theorem 3.5 concerns the passage to pairs in the ideal and, separately, the full algebra with operator norm. Thus the affirmative convention is grounded in the authors' precedent. The separate literal issue below should not be presented as the intended answer.
* Equation (1.7) defines \(J^\varphi\) on compact operators using the limit of the finite singular-value gauges. Its finite-rank closure is \(J_0^\varphi\). Both count as GK ideals. The norm is the same on their intersection. Even when \(\varphi\) is the maximum norm, the paper's \(J^\varphi\) is the compact ideal. An unrestricted weak limit of bounded finite-rank operators can then be noncompact.
* In §5, equation (5.1) tests \(A,B\in J_{\rm nor}(\alpha)\) and calls the resulting class \(J\)-pLip. Equation (5.2) instead concerns commutators. Corollary 5.1 claims equality of the classes for nontrivial Boyd indices. Corollary 5.9 concerns commutator classes and the selfadjoint special case. Problem 5.10 asks about the ordinary classes for every \(\alpha\subseteq\mathbb C\) and all GK ideals.
* Every compact operator on this fixed Hilbert space has zero in its spectrum. Thus if \(0\notin\alpha\), the literal (5.1) has no tests. For example on \(\alpha=[1,2]\), \(f(x)=\sqrt{x-1}\) is continuous and fails (1.4) by comparing \(I\) with \(I+tP\) for rank-one \(P\). I found no blanket assumption \(0\in\alpha\) in the manuscript. The proof of Theorem 2.1(i) uses \(zQ\) and \(uQ\) for a rank-one projection, and the proof of Proposition 5.2 uses \(Q_nA\in F_{\rm nor}(\alpha)\) and \(f(0)\). These are indications that padding at zero was intended. Report the convention explicitly.
* For \(0\in\alpha\), every finite pair can be extended by a common infinite zero block. Thus (5.1) implies the finite criterion below with no loss. For arbitrary nonempty \(\alpha\), a natural repair is to fix \(\lambda\in\alpha\) and take tests with \(A-\lambda I,B-\lambda I\in J\), or simply to allow finite matrices of all sizes. Translation reduces the scalar-padding version to the zero-padding one. No assumption that \(\alpha\) is compact or closed is needed. Compactness of each individual spectrum suffices.

Even if one silently restricts (5.1) to scalar Lipschitz functions, the literal omission matters. Take \(J=S_1\), \(\alpha=[1,3]\), \(f(x)=|x-2|\). Use the diagonal matrix with the two lists \(2+2^{-i}\) and \(2-2^{-i}\), \(1\le i\le n\), and a skew block with upper-right entries \(R_{ij}=1/[n(2^{-i}+2^{-j})]\). The input commutator has trace norm two, while the upper right output has entries
\[
 \frac{2^{-i}-2^{-j}}{n(2^{-i}+2^{-j})}.
\]
Pair with \(H_{ij}=1/(j-i)\) off diagonal and zero on the diagonal. Its operator norm is at most \(\pi\) by compression of the Fourier multiplier with symbol \(\pm i(\pi-\theta)\), \(0<\theta<2\pi\). The entrywise pairing is at least \((3n)^{-1}\sum_{i\ne j}1/|i-j|\), of order \(\log n\). Differentiating ordinary unitary conjugations, after padding at \(2I\), contradicts (1.4).

## Precise finite theorem

Let \(C\) be the uniform optimal inequality constant over all finite normal matrices of equal size with spectra in \(\alpha\), in the unitarily invariant norm induced by the same symmetric norming function \(\varphi\). Let \(R_J\) be the constant on all bounded normal pairs as in (1.4). For either \(J=J_0^\varphi\) or \(J=J^\varphi\),
\[
 C\le R_J\le4 C .
\]
For \(0\in\alpha\), the constant \(C_J\) of (5.1) then satisfies \(C\le C_J\le R_J\le4C\). The same statement holds after the scalar-padding repair. The first inequality follows by scalar padding at any chosen point of \(\alpha\). The finite estimate itself already implies scalar Lipschitzness by testing scalars. The empty set is vacuous. The singleton case is trivial.

### 1. Retain both corners

Write \(A=X_1+iX_2\), \(B=Y_1+iY_2\) and \(\delta_j(U)=X_jU-UY_j\). For a function \(q\) on the spectra write \(\Delta_q(U)=q(A)U-Uq(B)\). Denote the identity scalar function by \(z\). Define a pair gauge by
\[
  M_q(U)=\|\Delta_q(U)\oplus\Delta_{\bar q}(U)\|_\varphi .
\]
For arbitrary rectangular finite matrices \(U\), the finite ordinary bound implies \(M_f(U)\le C M_z(U)\). Differentiate conjugation of \(\operatorname{diag}(A,B)\) by the unitary group generated by the skew block with off-diagonal entries \(U,-U^*\). The singular values of the output off-diagonal matrix are the union of those of \(\Delta_f(U)\) and the adjoint of \(\Delta_{\bar f}(U)\). This is true for complex \(f\). All limits here are finite-dimensional.

For finite spectra and \(U\in J\), the same bound holds with arbitrary multiplicities. For the maximal ideal compress separately by projections commuting with \(A\) and \(B\) that have finite rank and tend strongly to the identity. Each compressed pair input has norm at most that of the original pair input by the ideal property. The outputs are compact since \(U\) is compact. Their compressions converge in operator norm, so every initial finite gauge passes to the limit. Taking the supremum gives the maximal inequality. For the minimal ideal either approximate \(U\) in the ideal by finite-rank operators or use the maximal inequality, since all corners are already in the minimal ideal by (1.1). For arbitrary spectra and fixed \(U\in J\), round each spectrum to a finite net in itself. Operator norm convergence of the functions suffices since the errors are multiplied by \(U\) on one side. We now have the pair bound for all \(U\in J\). This step does not approximate the identity in the ideal.

### 2. A contractive Fourier cutoff

Choose a nonzero real smooth \(\eta\) supported in the open disk of radius \(1/2\), and set \(\chi=\eta*\widetilde\eta/\|\eta\|_2^2\), with \(\widetilde\eta(x)=\eta(-x)\). Then \(\chi(0)=1\), it is supported in the unit disk, and its Fourier density is a probability density. Flatness on a neighborhood of zero is unnecessary. The formula
\[
 b_j(x)=-\int_0^1(\partial_j\chi)(t x)\,dt,\qquad
 1-\chi(x)=\sum_{j=1}^2 x_j b_j(x)
\]
gives \(b_j\) with integrable Fourier densities, since dilation for \(t>0\) preserves the \(L^1\) norm of a Fourier density. For any function \(a\) with such a density, define \(T_{a,\epsilon}\) by integrating the maps \(U\mapsto e^{it\cdot X/\epsilon}Ue^{-it\cdot Y/\epsilon}\) against that density. The ideal estimate follows by the ideal property and the Bochner integral. Norm continuity of the exponentials follows from boundedness of \(X,Y\), including on nonseparable ideals. Write \(T_\epsilon=T_{\chi,\epsilon}\). This is contractive on every ideal in question and on every Ky Fan norm, also on two simultaneous corners by using the same unitaries twice.

Suppose \(D=A-B\in J\) and put
\[
 U_\epsilon=I-T_\epsilon(I)
 =\epsilon^{-1}\sum_{j=1}^2 T_{b_j,\epsilon}(\delta_j(I)).
\]
The identity holds blockwise for finite spectra and in operator norm for general spectra by rounding and dominated convergence at fixed \(\epsilon\). The coordinate differences are the real and imaginary parts of \(D\), so \(U_\epsilon\in J\). Furthermore,
\[
 \Delta_q(U_\epsilon)=(I-T_\epsilon)(\Delta_q(I)).
\]
For \(q=f,\bar f\) this converges to \(\Delta_q(I)\) in operator norm. One proof uses squares of side \(\epsilon\) as in the existing trace-class cutoff. For finite spectra the cutoff connects only boundedly many relative offsets. Subtract a common scalar value of the function on each nonempty connected pair of squares. The two remainders are bounded by its modulus at \(5\epsilon\) on the union of the two spectra, since for fixed offset the blocks have disjoint domains and ranges. Pass first to arbitrary spectra by rounding inside that compact set. In fact the finite test gives a bound \(O(C\epsilon)\). For the input, \(T_\epsilon(D)=\epsilon T_{a,\epsilon}(I)\) where \(a(x)=(x_1+i x_2)\chi(x)\) is smooth and compactly supported, so \(\|T_\epsilon(D)\|\lesssim\epsilon\). The same holds for \(D^*\).

### 3. The maximal ideal

The pair input has gauge
\[
 M_z(U_\epsilon)\le2\|D\oplus D^*\|_\varphi\le4\|D\|_\varphi .
\]
Use step 1 and the operator norm convergence of the output. The output is compact, either as an operator norm limit of the compact output corners or by continuous functional calculus modulo compact operators. The maximal gauge is lower semicontinuous under operator norm convergence of compact operators since each finite initial singular-value gauge is continuous. Thus
\[
 \|(f(A)-f(B))\oplus (f(A)-f(B))^*\|_\varphi
       \le 2 C\|D\oplus D^*\|_\varphi .
\]
Dropping one corner proves the factor four. This compactness argument also covers the maximum norm, for which an unconditional weak-operator Fatou assertion for compact operators would be false.

### 4. The minimal ideal

Write \(F(n)=\varphi(1^n)\). Averaging all permutations of \(1^k\) padded to length \(n\) gives \(F(n)/n\le F(k)/k\) for \(n\ge k\). If the limit is positive, then averaging any finite decreasing singular-value list shows that its gauge dominates this limit times its \(\ell^1\) norm. Conversely the gauge is bounded by \(F(1)\) times the \(\ell^1\) norm. Thus maximal and minimal ideals are both \(S_1\) as sets, with the same given gauge, and step 3 applies. This argument must include gauges merely equivalent to the trace norm.

Assume \(F(n)=o(n)\). For \(D\in J_0^\varphi\), I claim \(\|T_\epsilon(D)\|_\varphi\to0\). This can be proved without an atomic projection. Let \(s=s(D)\), \(M=\sum_{i\le n}s_i\), \(t=(s_{n+1},s_{n+2},\ldots)\), \(v=\|T_\epsilon D\|\), and \(q=\lceil M/v\rceil\) when \(v,M>0\). Then
\[
 s(T_\epsilon D)\prec\!\prec v\,1^q+t.
\]
For partial sums of size at most \(q\) use the operator norm bound \(v\). For larger partial sums use Ky Fan contractivity followed by \(\sum_{i\le k}s_i\le M+\sum_{i\le k}t_i\). The finite symmetric-gauge dominance inequality now gives
\[
 \|T_\epsilon D\|_\varphi\le vF(q)+\varphi(t).
\]
For completeness, dominance follows by testing against a decreasing nonnegative vector in the dual norm, using rearrangement and summation by parts, then taking the supremum. The tail norm tends to zero since the singular truncations of an element of \(J_0^\varphi\) converge in its norm. Equivalently approximate by a rank-\(n\) operator and use \(s_{n+i}(D)\le s_i(D-D_n)\). For fixed \(n\), \(v\to0\), \(qv\le M+v\), and \(F(q)/q\to0\). This proves the claim. The zero cases are immediate. The argument for \(D^*\) is identical.

Thus the pair inputs of \(U_\epsilon\) converge **in the minimal ideal** to \(D\oplus D^*\). Apply step 1 to \(U_\epsilon-U_\delta\) to obtain an ideal Cauchy sequence of both output corners. Its limit is identified by the operator norm convergence in step 2. This proves minimal-ideal membership and the sharper doubled bound
\[
 \|(f(A)-f(B))\oplus(f(A)-f(B))^*\|_\varphi
       \le C\|D\oplus D^*\|_\varphi .
\]
Merely passing by lower semicontinuity would not have proved membership in the minimal ideal. The last estimate implies \(R_{J_0^\varphi}\le2C\) under \(F(n)=o(n)\).

The original Hilbert–Schmidt approach also works. On \(S_2\) the two commuting joint spectral measures for left and right multiplication give the multiplier \(\chi((x-y)/\epsilon)\) converging strongly to the diagonal projection. The latter is the sum \(X\mapsto\sum_\lambda E_A(\{\lambda\})X E_B(\{\lambda\})\) over common atoms, by the product spectral measures on rank-one operators and density. It is contractive in \(S_1\) and on the minimal ideal by finite rectangular pinching and finite-rank approximation. On finite-rank \(X\) the residual tends to zero in operator norm and is bounded in trace norm, so the flat-vector estimate above proves convergence in the sublinear gauge. Extend by density. The diagonal projection kills \(D\) and \(D^*\) because each common-eigenvalue rectangle vanishes. The direct majorization argument removes the need to establish these projection facts.

## Constants and limitations

For \(F(n)=o(n)\) and a duplication-homogeneous gauge \(\varphi(D_2s)=c_\varphi\varphi(s)\), the doubled estimate gives the exact optimal constant on the minimal ideal, since \(D_2\) repeats each entry twice. This includes \(S_p\) for \(1<p<\infty\) and the compact operator norm. If \(F\) is bounded, both GK ideals equal the compact operators with equivalent operator norm. Here is an optional exactness argument using Lin's theorem on almost commuting selfadjoint matrices, independent of the class proof. One uses only its standard qualitative statement that uniformly bounded selfadjoint matrix pairs with commutators tending to zero in operator norm admit commuting selfadjoint approximants with operator norm errors tending to zero, independently of matrix size.

Choose finite-rank projections \(P_n\to I\) strongly with \(\|[P_n,A]\|\to0\). Indeed, round \(A\) to a finite spectral net of accuracy \(1/n\), then span the spectral projections of the first \(n\) vectors of a fixed orthonormal basis for that rounded matrix. The projection onto the span commutes with the rounded operator. Since \(D=A-B\) is compact, \(\|[P_n,D]\|\to0\), and hence \(\|[P_n,B]\|\to0\). For \(S=A,B\), the real and imaginary parts of \(P_n S P_n\) on its finite-dimensional range almost commute in operator norm by normality of \(S\). Lin's theorem therefore gives normal matrices differing in operator norm by \(o(1)\) from the compressions. Their spectra are within \(o(1)\) of \(\sigma(S)\), since each normalized eigenvector \(v\) for an eigenvalue \(\lambda\) has \(\|(S-\lambda)v\|=o(1)\) uniformly by the off-block bound. Rounding those eigenvalues into \(\sigma(S)\) preserves the error estimate. Denote the final matrices by \(A_n,B_n\). Their input difference differs from \(P_nD P_n\) by \(o(1)\) in the gauge since \(F\) is bounded. For the outputs, extend \(A_n,B_n\) off \(P_n\) by the same fixed scalar in \(\alpha\). They and their adjoints converge strongly to \(A,B\) and their adjoints. By polynomial approximation on the common compact spectral set, their functions converge strongly as well. The limiting difference is compact by functional calculus modulo the compacts. Passing by fixed finite-dimensional compressions gives the exact finite constant. This extra result uses a substantive external theorem. The class proof and the exact homogeneous-duplication result require no such theorem.

For a general gauge, the duplication ratio can depend on the singular-value list. One cannot cancel it by treating the two corners as a scalar multiple. At the trace endpoint the cutoff need not tend to zero on input in the ideal norm even though it does in operator norm. In particular the proof on the maximal ideal is a bounded-extension argument. I have not established sharpness of its numerical loss.

Here is an explicit obstruction to replacing the trace endpoint bound by ideal norm convergence of the cutoff. On \(\ell^2(\mathbb Z)\) let \(A e_k=e_{k+1}\), \(U e_k=e_k\) for \(k<0\) and \(Ue_k=-e_k\) for \(k\ge0\). Take \(B=UAU^*\). Then \(D=A-B=2 e_0 e_{-1}^*\) has trace norm two and \(DU=[A,U]\). Intertwining the right spectral factors gives \(T_{\chi,\epsilon}^{A,B}(D)U=T_{\chi,\epsilon}^{A,A}([A,U])\). Since \(A^*\) commutes with both real coordinates of \(A\), averaging unitary conjugations preserves the pairing with \(A^*\). Its trace is \(\operatorname{Tr}(A^*[A,U])=2\). Therefore \(\|T_{\chi,\epsilon}^{A,B}(D)\|_1=2\) for every \(\epsilon>0\), despite operator norm convergence to zero. This is a limitation of the cutoff proof, not a counterexample to equality of optimal constants.
