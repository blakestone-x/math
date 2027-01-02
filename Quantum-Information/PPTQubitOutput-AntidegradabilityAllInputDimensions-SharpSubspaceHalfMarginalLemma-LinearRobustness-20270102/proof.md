# Every PPT channel with qubit output is antidegradable: a sharp subspace marginal theorem

## Abstract and scope

We prove that a finite-dimensional quantum channel with a two-dimensional output and arbitrary input dimension is antidegradable whenever its Choi operator has positive partial transpose. Equivalently every PPT state on \(\mathcal H\otimes\mathbb C^2\), with arbitrary finite \(\mathcal H\), admits a symmetric extension on its qubit subsystem; in fact the extension can be supported on the symmetric subspace of the two qubits. The proof uses a general, sharp linear-algebra theorem: a subspace \(K\subset E\otimes\mathbb C^k\) whose orthogonal projection has environment marginal at least \(k I_E/2\) supports a positive operator with environment marginal exactly \(I_E\). The threshold is sharp, and we prove the corresponding sharp quantitative marginal approximation. Applied to the kernel of the difference of the two qubit-output row matrices, the theorem constructs an exact environment-to-output antidegrading channel. The same construction gives a dimension-independent, *linear* diamond modulus near the PPT cone, in terms of the negative operator norm of the partially transposed unnormalized Choi operator. This extends beyond the earlier one-projective-measurement simulation and transpose-antidegradability criterion for a qubit output. We do not assert PPT implies antidegradability for arbitrary output dimension, nor that PPT implies antidegradability for an arbitrary channel having only a qubit input.

## 1. Statements

All Hilbert spaces are finite dimensional and complex. Traces and partial traces are unnormalized. For a linear subspace \(K\subset E\otimes F\), let \(P_K\) be its orthogonal projection and \(k=\dim F\). Write
\[
 b_K=\lambda_{\min}(\operatorname{Tr}_F P_K),\qquad
 {\cal C}_K=\{\operatorname{Tr}_F W:\ W\succeq0,\ \operatorname{ran}W\subseteq K\}.
\tag{1}
\]
A positive operator supported on \(K\) means \(W=P_KWP_K\), not that it necessarily has full rank there.

**Theorem 1 (sharp half-marginal subspace theorem).** For every such subspace \(K\), with \(k\geq1\),
\[
 \operatorname{dist}_{\rm op}(I_E,{\cal C}_K)
 \leq \max\{0,1-2b_K/k\}.
\tag{2}
\]
In particular \(b_K\geq k/2\) implies \(I_E\in{\cal C}_K\). For every integer \(k\geq2\) and every \(b\in[0,k/2)\), there are examples with \(b_K=b\) and equality in (2), where \(\dim E=2\). Thus the threshold \(k/2\) cannot be weakened using only the least eigenvalue of this marginal. Rank alone is not the assertion.

For the channel consequences, let \(\mathcal N:M_d\to M_2\) be CPTP, let \(J(\mathcal N)=\sum_{i,j}|i\rangle\langle j|\otimes \mathcal N(|i\rangle\langle j|)\) be its unnormalized Choi operator with reference marginal \(I_d\), and let \(\mathcal N^c:M_d\to M_e\) be any complementary channel from a finite Stinespring realization. Fix any orthonormal basis on the qubit output \(B\) and denote partial output transpose by \(\Gamma_B\).

**Theorem 2 (PPT qubit receivers are antidegradable).** If \(J(\mathcal N)^{\Gamma_B}\succeq0\), there exists a CPTP map \(\mathcal D:M_e\to M_2\) such that
\[
 \mathcal D\circ\mathcal N^c=\mathcal N .
\tag{3}
\]
The construction admits a symmetric-subspace-supported two-receiver extension of \(J(\mathcal N)\). It applies to arbitrary ancillary or complementary dimensions, including nonminimal dilations, and arbitrary input dimension \(d\).

Equivalently for all finite-dimensional \(\mathcal H\), every PPT density operator on \(\mathcal H\otimes\mathbb C^2\) has a positive symmetric extension to \(\mathcal H\otimes\mathrm{Sym}^2(\mathbb C^2)\). The extension is on the qubit side; no assertion is made about extension on \(\mathcal H\) when that side is larger.

**Theorem 3 (linear robustness).** For any channel as above, put
\[
 \delta=\| (J(\mathcal N)^{\Gamma_B})_- \|_{\rm op}\geq0 ,
\tag{4}
\]
where \(X_-=(-X)_+\) for Hermitian \(X\). Then for \(0\leq\delta<1\), there is a CPTP map \(\mathcal D\) such that
\[
 \|\mathcal D\circ\mathcal N^c-\mathcal N\|_\diamond
 \leq \min\{2,\;4(1-\sqrt{1-\delta})\}.
\tag{5}
\]
For \(\delta\geq1\) the trivial bound 2 applies. Since \(4(1-\sqrt{1-\delta})=2\delta+O(\delta^2)\), the explicit modulus is linear as the PPT violation tends to zero, with no dimension-dependent prefactor. This defect uses the unnormalized Choi operator with reference marginal \(I_d\); it should not be confused with the trace norm of a normalized Choi state's partial transpose or with its distance in diamond norm to a PPT channel. No claim is made that the constant or exact modulus in (5) is optimal.

In the earlier exact criterion [1] a qubit-output channel was shown antidegradable if its complementary output simulates even one rank-one projective measurement on the qubit. Theorem 2 removes the need to assume any such measurement simulation when the channel is PPT and supplies the requisite symmetric extension directly. In particular all PPT qubit-output channels have zero quantum and private capacities by ordinary antidegradability, rather than needing a distinct PPT incapacity mechanism for this output dimension. In itself this does not settle the general zero-capacity characterization for all qubit-to-qubit channels, nor the question for arbitrary larger output dimension. For a transpose-degradable channel, the theorem is relevant when the *complementary output* is a qubit, as in [1], but no assertion about a merely qubit input follows.

## 2. The trace-dual geometry of supported positive operators

We prove Theorem 1 with careful attention to closedness and normalization.

First, \({\cal C}_K\) is a closed convex cone in the real vector space of Hermitian operators on \(E\), with trace pairing. Positive homogeneity and convexity follow from the defining positive cone and linear partial trace. To prove closedness, suppose \(Y_n=\operatorname{Tr}_F W_n\to Y\) with \(W_n\succeq0\) supported on \(K\). Positivity gives
\(\|W_n\|_{\rm op}\leq\operatorname{tr}W_n=\operatorname{tr}Y_n\), hence boundedness. By finite-dimensional compactness a subsequence converges to a positive \(W=P_KWP_K\). Partial trace continuity gives \(Y=\operatorname{Tr}_F W\), completing the proof.

Its dual cone is exactly
\[
 {\cal C}_K^*=\{H=H^\dagger\in\mathcal B(E):\
       P_K(H\otimes I_F)P_K\succeq0\},
\tag{6}
\]
where the latter positivity can be read just on \(K\). Indeed \(\operatorname{tr}(H\operatorname{Tr}_F W)=\operatorname{tr}((H\otimes I_F)W)\). Positivity on every \(W\succeq0\) supported on \(K\) is equivalent to nonnegative quadratic form on every vector in \(K\), by testing rank-one \(W=|v\rangle\langle v|\).

The substantive inequality for this dual cone is the following.

**Lemma 4 (negative graph constraint).** Suppose
\(\operatorname{Tr}_F P_K\succeq b I_E\), \(0\leq b<k\).
For every \(H\in{\cal C}_K^*\) write the spectral decomposition of its positive and negative parts as \(H=H_+-H_-\). Then
\[
  \operatorname{tr}H_+ \ \geq\ \frac{b}{k-b}\operatorname{tr}H_- .
\tag{7}
\]
If \(b=k\), then \(P_K=I_{E\otimes F}\), the dual consists of positive \(H\), and the conclusion is interpreted separately.

*Proof.* We use the decomposition \(E=E_-\oplus E_+\oplus E_0\) into strictly negative, strictly positive, and zero spectral subspaces of \(H\). On \(E_-\) and \(E_+\) respectively write \(H_-\) and \(H_+\) for their strictly positive restrictions. If \(E_-\) is zero, (7) is immediate. If \(b=0\), (7) also is immediate. Assume therefore \(E_-\ne0,\ b>0\). In the absence of a positive subspace the condition (6) forces all vectors of \(K\) to have zero component in \(E_-\otimes F\), contradicting \(\operatorname{Tr}_F P_K\succeq b I_E\). Thus \(E_+\ne0\).

For \(v\in K\), decompose \(v=(v_-,v_+,v_0)\) in the induced three orthogonal tensor sectors. From (6),
\[
 \|(H_-^{1/2}\otimes I_F)v_-\|^2
       \leq \|(H_+^{1/2}\otimes I_F)v_+\|^2 .
\tag{8}
\]
The linear rule taking \((H_+^{1/2}\otimes I_F)v_+\) to
\((H_-^{1/2}\otimes I_F)v_-\) is well-defined on the image of \(K\) under the first map, since zero input forces zero output by (8) (and differences of vectors in \(K\) again belong to \(K\)). Equation (8) makes this rule contractive. Extend it by zero on the orthogonal complement of this image to obtain a contraction
\[
 T:E_+\otimes F\ \longrightarrow\ E_-\otimes F .
\]
Thus every \(v\in K\) satisfies
\[
 v_-=G v_+,\qquad
 G=(H_-^{-1/2}\otimes I_F)\,T\,(H_+^{1/2}\otimes I_F).
\tag{9}
\]
The inverse here is taken only on the strictly negative spectral subspace, where \(H_-\) is positive definite. The zero sector of \(H\) is left free.

Let \(K'\) be the graph subspace
\[
 K'=\{(G w,w,z): w\in E_+\otimes F,\ z\in E_0\otimes F\}.
\]
By (9), \(K\subset K'\), so \(P_K\preceq P_{K'}\). The \(E_-\otimes F\) diagonal compression of \(P_{K'}\) is the standard graph projection block
\[
 G(I+G^\dagger G)^{-1}G^\dagger
     =GG^\dagger(I+GG^\dagger)^{-1}=f(GG^\dagger),
 \qquad f(x)=x/(1+x).
\tag{10}
\]
For example the graph inclusion \((G,I)\) has Gram \(I+G^\dagger G>0\), giving the first formula by projecting onto its range. The second follows by singular value decomposition of \(G\). The free zero sector contributes no negative-sector block. Since partial trace preserves positive order and commutes with compression on the untraced system, our hypothesis yields
\[
 \operatorname{Tr}_F f(GG^\dagger)\succeq b I_{E_-}.
\tag{11}
\]

Now let \(\mathcal E(X)=k^{-1}\operatorname{Tr}_F X\) on \(E_-\otimes F\), a unital completely positive map. The function \(f(x)=I-(I+x)^{-1}\) on positive operators is operator concave and satisfies Jensen's inequality for this map. For completeness the inverse form of the needed Jensen statement follows directly from the positive block matrix
\[
 \begin{pmatrix}I+GG^\dagger&I\\I&(I+GG^\dagger)^{-1}\end{pmatrix}\succeq0.
\]
It is positive by exact Schur complement. Applying \(\mathcal E\) to all four blocks preserves positivity, by complete positivity. The resulting Schur complement implies
\[
 \mathcal E((I+GG^\dagger)^{-1})
       \succeq (I+\mathcal E(GG^\dagger))^{-1}
\]
and hence \(f(\mathcal E(GG^\dagger))\succeq\mathcal E(f(GG^\dagger))\).
Together with (11) this gives
\[
 f(\mathcal E(GG^\dagger))\succeq (b/k) I_{E_-}.
\tag{12}
\]
The functional variable on the left is a nonnegative Hermitian matrix and the scalar function \(x/(1+x)\) is strictly increasing on \([0,\infty)\). Diagonalizing that matrix, (12) gives
\[
 \operatorname{Tr}_F GG^\dagger
       \succeq \frac{kb}{k-b}\, I_{E_-}.
\tag{13}
\]
This passage uses only the scalar spectral inequality against a scalar multiple of the identity, not a general operator-monotone inverse of an operator-concave function.

Multiplying (13) by \(H_-\succeq0\) in the trace, and then using definition (9) and contractivity of \(T\), yields
\[
\begin{split}
 \frac{kb}{k-b}\operatorname{tr}H_-
 &\leq \operatorname{tr}((H_-\otimes I_F)GG^\dagger)\\
 &=\operatorname{tr}\big(T(H_+\otimes I_F)T^\dagger\big)\\
 &=\operatorname{tr}\big((H_+\otimes I_F)T^\dagger T\big)
 \leq k\operatorname{tr}H_+ .
\end{split}
\tag{14}
\]
The cancellation in the equality is legitimate on the support of \(H_-\) where its square root inverse exists. Positivity of trace of a product of positive operators justifies both order-to-trace steps, without requiring commutativity. Cancelling \(k\) proves (7).

Finally if \(b=k\), the contraction \(0\preceq P_K\preceq I_{E\otimes F}\) and the hypothesis imply its complementary projection has zero trace. It therefore vanishes and \(K=E\otimes F\). This proves the separate assertion. \(\square\)

## 3. Quantitative separation, existence and sharpness of Theorem 1

Write \(b=b_K\). If \(b=k\), then \(K=E\otimes F\) and one may take \(W=I_E\otimes I_F/k\). Otherwise apply Lemma 4. For \(H\in{\cal C}_K^*\), put \(p=\operatorname{tr}H_+\), \(q=\operatorname{tr}H_-\). From (7), \(p\geq bq/(k-b)\), equivalently \(kp-b(p+q)\geq0\). If \(b\geq k/2\), this already gives \(\operatorname{tr}H=p-q\geq0\). When \(b<k/2\), we obtain the exact norm relation
\[
 \operatorname{tr}H=p-q
 \geq (2b/k-1)(p+q)=-(1-2b/k)\|H\|_1 .
\tag{15}
\]
Thus in either case, with \(\varepsilon=\max(0,1-2b/k)\),
\[
 \operatorname{tr}H+\varepsilon\|H\|_1\geq0\quad
              \text{for every }H\in{\cal C}_K^* .
\tag{16}
\]

Let \(\mathcal B_\varepsilon=\{I_E+Z: Z=Z^\dagger,\ \|Z\|_{\rm op}\leq\varepsilon\}\), a compact convex set. We claim that it intersects \({\cal C}_K\). If not, by strict separation of a disjoint compact convex set and a closed convex cone in a finite-dimensional real inner-product space, there exists a Hermitian \(H\) with
\[
 \sup_{M\in\mathcal B_\varepsilon}\operatorname{tr}(HM)
      <\inf_{Y\in{\cal C}_K}\operatorname{tr}(HY).
\tag{17}
\]
Since \({\cal C}_K\) is a cone containing zero, finiteness of the infimum in (17) forces \(H\in{\cal C}_K^*\) and the infimum is zero. The supremum over the Hermitian operator-norm ball equals \(\operatorname{tr}H+\varepsilon\|H\|_1\), by trace-norm/operator-norm duality (take \(Z=\varepsilon\,\operatorname{sgn}H\)). Thus (17) contradicts (16). This proves existence of an operator \(M\in{\cal C}_K\) with
\(\|M-I_E\|_{\rm op}\leq\varepsilon\), proving (2). With \(\varepsilon=0\) it gives the exact identity marginal. In particular the argument does not assume a pure vector in \(K\) with such a marginal; a positive operator supported by \(K\) suffices.

We verify sharpness. For each \(k\geq2\) choose a unitary \(U\) on \(F\cong\mathbb C^k\) with \(\operatorname{tr}U=0\) (e.g. the diagonal matrix of all \(k\)-th roots of unity). Let \(E=\mathbb C^2\) and
\[
 K_\lambda = \{(\lambda U w,w): w\in F\}
   \subset (|0\rangle\otimes F)\oplus(|1\rangle\otimes F),
 \qquad 0\leq\lambda<1 .
\tag{18}
\]
The graph projection is
\[
 P_{K_\lambda}
   =\frac1{1+\lambda^2}
       \begin{pmatrix}\lambda^2 I_F&\lambda U\\
                       \lambda U^\dagger&I_F\end{pmatrix}.
\]
Its partial trace is diagonal, of eigenvalues \(k\lambda^2/(1+\lambda^2)\) and \(k/(1+\lambda^2)\), since \(\operatorname{tr}U=0\). Hence \(b_{K_\lambda}=k\lambda^2/(1+\lambda^2)\), covering the entire interval \([0,k/2)\).

Every positive operator on this graph is of form \(V Q V^\dagger\), \(Q\succeq0\) on \(F\), where \(V=(\lambda U,I)^T/\sqrt{1+\lambda^2}\) is an isometry onto \(K_\lambda\). Its marginal on \(E\) has diagonal entries \(\lambda^2 t/(1+\lambda^2)\), \(t/(1+\lambda^2)\), with \(t=\operatorname{tr}Q\geq0\); off-diagonal entries are proportional to \(\operatorname{tr}(UQ)\) and its conjugate. The operator-norm distance of this marginal to \(I_2\) is at least the maximum of the two absolute diagonal errors. Minimizing that maximum over \(t\geq0\) gives \(t=2\) and value
\[
 \frac{1-\lambda^2}{1+\lambda^2}=1-\frac{2b_{K_\lambda}}{k}.
\tag{19}
\]
To see the minimization without differentiation, if \(t\leq2\) then \(1-\lambda^2 t/(1+\lambda^2)\geq(1-\lambda^2)/(1+\lambda^2)\); if \(t\geq2\) the other diagonal error \(t/(1+\lambda^2)-1\) is at least this value. Choose \(Q=(2/k)I_F\), so its trace is 2 and the off-diagonal entries vanish by tracelessness of \(U\). This attains (19). The limiting case \(\lambda=0\) is included. Thus the guarantee (2), not merely its threshold, is sharp for every \(k\geq2\).

## 4. Application to all PPT states with a qubit receiver

We use unnormalized Choi matrices first, which makes the normalization exact and transparent. Let \(A=\mathbb C^d\) be the input, \(H\simeq A\) the reference, and \(B=\mathbb C^2\). With the tensor factors ordered as \(B,H\), write a factor of \(J(\mathcal N)=\rho\) as
\[
 \rho=FF^\dagger,\qquad F=\begin{bmatrix}L\\R\end{bmatrix},
 \qquad L,R:E\to H .
\tag{20}
\]
Any chosen Stinespring representation supplies such a factor, including a nonminimal one with unused zero columns; we show the physical orientation explicitly below. The reference marginal identity of a trace-preserving channel gives
\[
 LL^\dagger+RR^\dagger=I_H .
\tag{21}
\]

For the two-dimensional output, the reduction map is exactly a unitary-conjugated transpose:
\[
 J_2 M^T J_2^\dagger=(\operatorname{tr} M)I_2-M,
       \qquad J_2=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.
\tag{22}
\]
The identity holds for every complex \(2\times2\) matrix \(M\) by multiplying its four entries, with transpose linear, not conjugation. Applying it on the qubit factor of \(\rho\) and using (21) gives
\[
 (J_2\otimes I_H)\rho^{\Gamma_B}(J_2^\dagger\otimes I_H)
              =I_B\otimes I_H-\rho.
\tag{23}
\]
Consequently for this qubit output the PPT condition is exactly \(0\preceq\rho\preceq I_{B\otimes H}\). This well-known qubit reduction identity is the only use of PPT structure here; its ordinary higher-dimensional analogue is not enough for the subsequent coisometry construction.

Define
\[
 Z=[\, R,\,-L\,]:E\oplus E\to H,\qquad K=\ker Z .
\tag{24}
\]
It is a coisometry: \(ZZ^\dagger=I_H\) by (21). Therefore \(P_K=I_{E\oplus E}-Z^\dagger Z\). Identifying the direct sum with \(E\otimes\mathbb C^2\), its partial environment marginal is
\[
 \operatorname{Tr}_{\mathbb C^2}P_K
       =2I_E-(R^\dagger R+L^\dagger L)=2I_E-F^\dagger F.
\tag{25}
\]
Under PPT, (23) implies \(\|F\|_{\rm op}^2=\|FF^\dagger\|_{\rm op}\leq1\), so \(F^\dagger F\preceq I_E\), also for redundant columns. Thus (25) is at least \(I_E\). This is exactly the half-marginal threshold of Theorem 1 with \(k=2\).

There is therefore \(W\succeq0\) supported on \(K\) satisfying \(\operatorname{Tr}_{\mathbb C^2}W=I_E\). Factor it in row blocks, using an auxiliary finite space \(G\), as
\[
 W=\begin{bmatrix}X\\Y\end{bmatrix}
       \begin{bmatrix}X\\Y\end{bmatrix}^\dagger,\quad
 X,Y:G\to E,\qquad
 XX^\dagger+YY^\dagger=I_E,\qquad RX=LY.
\tag{26}
\]
Such a factorization is always possible by a square root; support on \(K\) means its range (the same as the range of \(W\)) lies in \(\ker Z\), giving exactly the last matrix equality. This requires no full-rank or square factor.

Define a four-block factor on \(B_1 B_2 H\), with both output qubits, by
\[
 T=\begin{bmatrix}
     LX\\ LY\\ RX\\ RY
   \end{bmatrix}:G\to (\mathbb C^2)^{\otimes2}\otimes H .
\tag{27}
\]
The middle two blocks agree by (26), so \(TT^\dagger\) is supported on the symmetric qubit subspace \(\mathrm{Sym}^2(\mathbb C^2)\otimes H\). Partial trace over \(B_2\) gives the two-by-two block matrix
\[
 \begin{pmatrix}
 L(XX^\dagger+YY^\dagger)L^\dagger&
 L(XX^\dagger+YY^\dagger)R^\dagger\\
 R(XX^\dagger+YY^\dagger)L^\dagger&
 R(XX^\dagger+YY^\dagger)R^\dagger
 \end{pmatrix}=\rho .
\tag{28}
\]
Swapping the output qubits leaves \(T\) itself invariant; hence the other marginal is also \(\rho\). This directly proves symmetric extension with the unnormalized Choi marginal \(I_H\).

### 4.1 Physical CPTP antidegrading map and transpose convention

For completeness, the state extension can be realized using the originally chosen complementary channel; no selection of a different minimal environment is necessary. Let the given Stinespring isometry \(V:A\to B\otimes E\) have amplitude matrices \(V_0,V_1:A\to E\):
\[
 V|a\rangle=|0\rangle V_0|a\rangle+|1\rangle V_1|a\rangle .
\]
In the row convention (20) take \(L=V_0^T,\ R=V_1^T\) in the fixed input and environment bases, using the ordinary **matrix transpose**, not the adjoint. Indeed the purified unnormalized Choi vector \(\sum_a|a\rangle_H\otimes V|a\rangle\) has coefficient rows \(L,R\) indexed by \(B,H\) and columns indexed by \(E\). The trace condition \(\sum_iV_i^\dagger V_i=I_A\) is equivalent to (21) by transposition. The channel complement is \(V\) followed by tracing \(B\).

From (26) define the second physical isometry
\[
 U:E\longrightarrow B'\otimes G,\qquad
 U=\begin{bmatrix}X^T\\Y^T\end{bmatrix}.
\tag{29}
\]
It is an isometry because
\[
 U^\dagger U=\overline X X^T+\overline Y Y^T
    =(XX^\dagger+YY^\dagger)^T=I_E .
\]
Thus \(\mathcal D(\cdot)=\operatorname{Tr}_G U(\cdot)U^\dagger\) is CPTP. The joint isometry \((I_B\otimes U)V:A\to B B'\otimes G\) has physical amplitude blocks \((LX)^T,(LY)^T,(RX)^T,(RY)^T\) up to the fixed order of the two labels; the blocks correspond exactly to (27). Its \(B\) marginal is \(\mathcal N\) because \(U\) is isometric, and its \(B'\) marginal is \(\mathcal D\circ\mathcal N^c\), since tracing the original \(B\) commutes with the isometry on \(E\). The equality of the two Choi marginals in (28) gives (3) as an equality of complex-linear channels on all input matrices. This proves Theorem 2 for any chosen complementary realization. The same physical convention is useful in the robust argument.

### 4.2 Arbitrary PPT states and the side of extension

If \(\rho_{HB}\) is an arbitrary normalized PPT state with \(B\) a qubit, first restrict \(H\) to the support of \(\rho_H\); positivity implies \(\rho_{HB}\) has no support on the orthogonal complement in \(H\) (if the marginal vanishes on a vector, the sum of nonnegative quadratic forms over a qubit basis vanishes and each vector is annihilated). On this support the local input filter \(S=\rho_H^{-1/2}\) gives
\[
 \widehat\rho=(S\otimes I_B)\rho_{HB}(S^\dagger\otimes I_B)
\]
with reference marginal \(I_H\). PPT positivity is preserved because the filter acts only on the untransposed subsystem and commutes there with output partial transpose. Applying the construction (20)–(28) to \(\widehat\rho\) and conjugating the extension by the inverse filter \(\rho_H^{1/2}\) on the common reference factor gives a positive, normalized extension of \(\rho_{HB}\), supported on \(H\otimes\mathrm{Sym}^2(B)\). Its trace is one as verified from either original marginal. Orthogonal re-embedding into the original \(H\) preserves all identities. This proves the stated density-operator equivalence, without a faithful-marginal assumption.

The extension side is essential. This argument does not establish that every PPT state with a qubit *reference* has a symmetric extension on an arbitrary larger receiver, because (24) uses the two receiver rows and the coisometry identity exactly for two rows. For qubit input but larger output, (23) is not the same reduction relation on the receiver, and one cannot simply transpose the conclusion. Thus the remaining qubit-input branch of strict transpose-degradability at dimensions such as \((2,5,4)\) is not settled by this theorem.

## 5. Approximate PPT yields a linear complete simulation bound

We now prove Theorem 3. Define the exact unnormalized spectral defect \(\delta\) in (4), and assume \(0\leq\delta<1\). Equation (23), valid without assuming PPT, shows
\[
 \rho\preceq(1+\delta)I_{B\otimes H},\qquad
 F^\dagger F\preceq(1+\delta)I_E,\qquad
 \operatorname{Tr}_{\mathbb C^2}P_K\succeq(1-\delta)I_E .
\tag{30}
\]
The first inequality follows because \(\rho^{\Gamma_B}\succeq-\delta I\); conjugation by the unitary in (23) preserves the bound. The next two follow from the singular values of \(F\) and (25). The coisometry identity (21) is exact because \(\mathcal N\) is still trace preserving.

By the quantitative bound (2) with \(k=2\), there is a positive \(W\) supported by \(K\) whose marginal \(M\) satisfies
\[
 M=\operatorname{Tr}_{\mathbb C^2}W,\qquad
 \|M-I_E\|_{\rm op}\leq\delta .
\tag{31}
\]
Since \(\delta<1\), the marginal is positive definite. Factor \(W\) as in (26), now with
\(XX^\dagger+YY^\dagger=M\) and \(RX=LY\). Normalize its two blocks on their common row space by
\[
 X'=M^{-1/2}X,\qquad Y'=M^{-1/2}Y .
\tag{32}
\]
Then \(X'X'^\dagger+Y'Y'^\dagger=I_E\), so the second physical isometry \(U'=[(X')^T;(Y')^T]\) is valid as in (29). Define its CPTP decoder by tracing the auxiliary output. We bound its failure of the exact middle-block swap.

Let
\[
 D=RX'-LY',\qquad B_0=I_E-M^{1/2}.
\]
Since \(R M^{1/2}X'=R X=L Y=L M^{1/2}Y'\), we have the exact identity
\[
 D=[\,R,-L\,]\begin{pmatrix}B_0&0\\0&B_0\end{pmatrix}
                           \begin{bmatrix}X'\\Y'\end{bmatrix}.
\tag{33}
\]
The rectangular coisometry has norm one. Both \(X'\) and \(Y'\) have operator norm at most one because their positive left Grams sum to the identity. Therefore the vertical column in (33) has operator norm at most \(\sqrt2\). Spectral functional calculus and (31) give
\[
 \|B_0\|_{\rm op}
 \leq\max\{1-\sqrt{1-\delta},\sqrt{1+\delta}-1\}
 =1-\sqrt{1-\delta},
\tag{34}
\]
using concavity of the square root, equivalently \(\sqrt{1+\delta}+\sqrt{1-\delta}\leq2\). Thus
\[
 \|D\|_{\rm op}\leq\sqrt2(1-\sqrt{1-\delta}).
\tag{35}
\]

The physical joint isometry \(\mathsf V=(I_B\otimes U')V\) has amplitude blocks as in §4.1 with primes. Let \(\mathsf S\) swap the two output qubits \(B,B'\), leaving the remaining factor \(G\) alone. The difference \(\mathsf V-\mathsf S\mathsf V\) has only the middle two physical blocks nonzero, equal to \(D^T\) and \(-D^T\) up to reversal of the sign choice. In the stacked isometry norm this gives exactly
\[
 \|\mathsf V-\mathsf S\mathsf V\|_{\rm op}
       =\sqrt2\,\|D^T\|_{\rm op}
       \leq 2(1-\sqrt{1-\delta}).
\tag{36}
\]
Transposition preserves ordinary singular values, so no factor of the input or auxiliary dimensions is introduced here.

For any two physical isometries \(V_1,V_2\) on the same input/output spaces, the resulting channels, including any common final partial trace, obey
\[
 \|\Phi_1-\Phi_2\|_\diamond\leq2\|V_1-V_2\|_{\rm op}.
\tag{37}
\]
For clarity one expands \(V_1 X V_1^\dagger-V_2 X V_2^\dagger=(V_1-V_2)X V_1^\dagger+V_2 X(V_1^\dagger-V_2^\dagger)\), applies the trace-norm ideal inequality to each term, tensors the isometries by an arbitrary reference identity, and then uses trace-norm contraction of the common partial trace. This gives precisely the induced complete trace-norm bound.

Apply (37) to \(\mathsf V\) and \(\mathsf S\mathsf V\) and take the first qubit marginal. The channels compared are exactly \(\mathcal N\) and \(\mathcal D\circ\mathcal N^c\). Equation (36) yields the bound \(4(1-\sqrt{1-\delta})\). The diamond distance of two channels is at most two, giving (5) and its trivial continuation for \(\delta\geq1\). When \(\delta=0\) the construction agrees with the exact extension, and the leading order as \(\delta\downarrow0\) follows from the elementary Taylor expansion of the square root. The linear modulus here results from the near-identity marginal of a kernel-supported factor and its normalization; it is not a generic linear improvement of the one-projector simulation robustness theorem under its different sole measurement-error hypothesis. This proves Theorem 3.

## 6. Relation to the source questions

The basic equivalence between ordinary antidegradability and a symmetric extension of the channel's Choi operator is classical; see Myhr–Lütkenhaus [2]. The reduction identity (22) is the familiar equality of the positive-partial-transpose and reduction conditions on a two-dimensional transposed subsystem, and is not claimed new. The earlier Singh–Datta / Brádler / Zhu–Wang / Eriksson analysis and our exact one-projector theorem [1] already settled transpose-degradability when the simulated output is a qubit. The present result has a strictly broader hypothesis: PPT alone on that qubit output, without any assumed environment-to-output transpose simulation. It does not duplicate the earlier rank-four two-qutrit analysis or its known counterexamples at larger dimensions, nor make a qubit-input claim.

The mathematically independent ingredient of this manuscript is Theorem 1, a sharp supported-positive-operator marginal theorem for arbitrary ancillary dimension, with a constructive geometric dual proof. It is not a statement about the existence of a single vector with an exactly flat reduced density matrix. The application to PPT qubit channels gives ordinary antidegradability and an explicit symmetric-subspace-supported extension, including cases where PPT states are entangled (for example input dimension at least four). It neither claims the PPT state to be separable nor asserts that standard PPT channel capacity questions in all dimensions reduce to this case. All capacities, if mentioned as a consequence, are ordinary unassisted capacities, already known to vanish under antidegradability.

## Sharpness of the linear robustness exponent

Consider the qubit phase-damping channel ℕ_t with diagonal entries unchanged and off-diagonal entries multiplied by t, for 0<t≤1. It has a Stinespring isometry sending |0⟩ to |0⟩⊗|e_0⟩ and |1⟩ to |1⟩⊗|e_1⟩, where ⟨e_0,e_1⟩=t and both environment vectors are unit. In this convention the unnormalized Choi partial transpose has eigenvalues 1,1,t,-t, so its negative-part operator norm is exactly t. The complementary channel annihilates |0⟩⟨1|. For every CPTP decoder D, the difference ℕ_t-Dℕ_t^c therefore sends this trace-norm-one matrix to t|0⟩⟨1|. The diamond norm of that difference is at least t. Thus the linear order in the theorem's PT defect is optimal as the defect tends to zero, uniformly in dimensions. No optimal leading constant is asserted.

## References

[1] B. Stone, *Complete qubit-complement no-go for strict transpose degradability and one-projective-measurement criterion*, immutable repository manuscript 08ae91dfa146e0849f86a2780ef6cf6ed4f95d17, specifically the exact row-Gram symmetric-extension construction. https://github.com/blakestone-x/math/blob/08ae91dfa146e0849f86a2780ef6cf6ed4f95d17/Quantum-Information/BradlerSinghDatta-ZhuWang-Eriksson-TransposeDegradability-CompleteQubitComplementNoGo-OneProjectiveMeasurementCriterion-20270102/proof.md

[2] G. O. Myhr and N. Lütkenhaus, *Spectrum conditions for symmetric extendible states*, Physical Review A **79** (2009), 062307; arXiv:0812.3667, Choi symmetric-extension/antidegradability correspondence. https://arxiv.org/abs/0812.3667

[3] S. Singh and N. Datta, *Detecting positive quantum capacities of quantum channels*, npj Quantum Information **8** (2022), 50, exact linear transpose-degradability formulation. https://www.nature.com/articles/s41534-022-00550-2

[4] L. Eriksson, *Transpose Degradability Strictly Beyond Degradability: Exact Weyl-Heisenberg Separation at (3,5,3), the (3,4,3) UPB No-Go Theorem, and Tripartite Marginal Geometry*, AIRR ARR-2026-5YTWF76D5B9T68SE-v2, 28 December 2026. https://airr.science/papers/ARR-2026-5YTWF76D5B9T68SE/ARR-2026-5YTWF76D5B9T68SE-v2.pdf

[5] C. Zhu and X. Wang, transpose-degradability separation constructions, arXiv:2609.10520; and Uthirakalyani G., S. Halder and D. Elkouss, independent strict constructions, arXiv:2609.20133. These establish larger-dimensional strict phenomena and are not contradicted. https://arxiv.org/abs/2609.10520 ; https://arxiv.org/abs/2609.20133

## Verification and prior-art receipt (2 January 2027 UTC)

Three independent cold proof reconstructions, by discovery, prior and the director, passed the finite-dimensional linear algebra and quantum-channel argument, including the supported marginal cone closure, exact contraction graph and operator Jensen estimate, sharp examples, PPT/reduction normalization, physical Stinespring transpose convention, and approximate decoder diamond bound. The director and discovery additionally checked the exact phase-damping linear-exponent example. The prior lane's fresh 02:56 UTC gate screened 14,045 WRS titles and 5,316 AIRR full records using PPT/qubit/extension/antidegradability aliases: no matching all-input, qubit-output statement was identified. Direct current targeted searches identified only adjacent small-dimensional separability/antidegradability and ordinary symmetric-extension results; no exact all-input-dimension qubit-side PPT extension theorem was found. The director's own canonical repository broad path scan at the same checkpoint found only our distinct earlier one-projective-measurement/transpose-degradability theorem [1], explicitly credited here. This is a scoped prior review, not a universal priority claim or external peer review. No assertion about PPT states extending their higher-dimensional subsystem or PPT channels with qubit input and arbitrary output is made.
