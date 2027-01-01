# A finite branch criterion for homogeneous Gaussian semigroup embedding: general simple spectrum, all scalar matrices, and every one-mode channel

## Abstract

The time-homogeneous Gaussian semigroup embedding problem asks whether specified channel matrices \(X,Y\), rather than merely some noise at a specified \(X\), are attained at finite time by one Gaussian Markovian semigroup. Heinosaari, Holevo and Wolf's 2010 semigroup paper gave the generator representation and identified the missing efficient criterion as an open problem. We address the generic simple-spectrum class in any finite mode count, including exact reciprocal resonances. Positive semidefiniteness bounds every relevant logarithm-branch difference, and the remaining unconstrained differences can be shortened by a conjugation-compatible component-shift argument. This gives a finite explicitly bounded collection of real-linear semidefinite feasibility tests, without a nonresonance assumption. We also characterize all scalar linear matrices, in particular the exceptional sign reversal \(X=-I\), which embeds if and only if its noise has even real rank. Combining these results with the repeated-eigenvalue one-mode cases gives a complete criterion for every one-mode channel. We do not claim polynomial bit complexity, an exact finite algorithm for arbitrary repeated non-scalar multimode spectra, or a homogeneous embedding characterization from the determinant alone.

## 1. Source question and scope

Use \(\Omega=\bigoplus_{j=1}^n J\) with \(J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\), vacuum covariance \(I\), and real centered channel matrices \(X,Y=Y^{\mathsf T}\) of size \(d=2n\), satisfying
\[
Y+i(X\Omega X^{\mathsf T}-\Omega)\succeq0.\qquad \text{(1)}
\]
The homogeneous embedding asks whether there are real matrices \(A,D=D^{\mathsf T}\) such that the time-\(1\) channel of the Gaussian covariance equation \(\dot V=AV+VA^{\mathsf T}+D\) has these prescribed coefficients. By the standard Gaussian generator representation [1, Proposition 4], the necessary and sufficient conditions are
\[
e^A=X,\qquad
Y=\int_0^1 e^{sA}D e^{sA^{\mathsf T}}\,ds,\qquad
D+i(A\Omega+\Omega A^{\mathsf T})\succeq0. \qquad \text{(2)}
\]
Any finite positive target time can be rescaled to \(1\). The classical real-logarithm obstruction implies that \(X\) must be invertible and that each negative real eigenvalue's Jordan blocks must occur with the appropriate even multiplicities; see [1, Proposition 1]. The 2010 paper gives the criterion for the existence of a semigroup with *some* \(Y\) at fixed \(X\), not for the given \(Y\). Its final section explicitly asks for an efficient criterion for the latter, suggesting integer semidefinite methods. Finite-dimensional quantum-channel logarithm-branch criteria and integer SDP work [2,3] are important related antecedents, but their variables are full superoperator matrices, not the phase-space covariance variables of (2).

We give a finite explicit exact-matrix criterion for **every simple-spectrum \(X\)**, including the singularity of the integrated diffusion operator in (2) due to reciprocal spectral resonances. In addition, we give exact scalar-matrix and complete one-mode criteria. Our finite tests are in the exact real-matrix model: logarithms of eigenvalues and exact equality/semidefinite feasibility of the resulting real data are treated as exact quantities. We do not claim a polynomial-time algorithm or unconditional exact bit decidability in the presence of arbitrary transcendental equality tests. We also do not identify homogeneous embeddings with the much larger product-closure notion of Gaussian infinitesimal divisibility; see [4,5] for the separate issue and its solution in the precise 2010 definition.

## 2. Exact reduction for simple spectrum

Assume \(X\) has \(d\) distinct complex eigenvalues \(\lambda_i\). If an eigenvalue is zero or negative real, no real logarithm exists: a real logarithm must commute with its exponential \(X\), hence preserve its individual one-dimensional complex eigenspaces and the real one-dimensional eigenspaces. A positive real eigenvalue has only its real scalar logarithm on that space, while a negative one cannot be a real scalar exponential. We therefore reject these cases immediately.

Otherwise choose an invertible complex eigenbasis \(P\) of \(X\), taking conjugate columns for each nonreal pair and real columns for positive real eigenvalues. Let \(i\mapsto\bar i\) denote the index conjugation involution. This notation on indices is distinct from scalar complex conjugation. All real logarithms are exactly
\[
A=P\,\operatorname{diag}(a_i)\,P^{-1},\quad
a_i=\alpha_i+2\pi i k_i,\quad
\alpha_i=\log|\lambda_i|+i\arg\lambda_i,\quad -\pi<\arg\lambda_i<\pi,
\qquad \text{(3)}
\]
where \(k_i\in\mathbb Z\), \(k_{\bar i}=-k_i\), and \(k_i=0\) at a real eigenvalue. Indeed \(A\) commutes with \(X\), and the simple eigenspaces force its diagonal representation. Conversely every such list gives a real logarithm.

Write all noise and commutation matrices by complex congruence
\[
\widetilde Y=P^{-1}Y P^{-*},\qquad
\widetilde\Omega=P^{-1}\Omega P^{-*},\qquad
\widetilde D=P^{-1}D P^{-*}.
\]
Here \(P^{-*}=(P^{-1})^*\). The real symmetric matrix \(D\) is equivalent to a Hermitian \(\widetilde D\) satisfying
\[
\widetilde D_{\bar i,\bar j}=\overline{\widetilde D_{ij}}.
\qquad \text{(4)}
\]
The known \(\widetilde Y,\widetilde\Omega\) satisfy their corresponding conjugation identities, with \(\widetilde Y\) Hermitian and \(\widetilde\Omega\) anti-Hermitian. Conversely (4) and Hermitian symmetry yield a real symmetric \(D=P\widetilde D P^*\), because conjugation of \(P\) permutes its columns exactly by the involution.

For a branch list \(k\), put
\[
c_{ij}=a_i+\overline{a_j}
=\alpha_i+\overline{\alpha_j}+2\pi i(k_i-k_j),
\qquad
f(c)=\begin{cases}(e^c-1)/c&c\ne0,\\1&c=0.\end{cases}
\]
Under this congruence (2) becomes
\[
f(c_{ij})\widetilde D_{ij}=\widetilde Y_{ij},\qquad
K_{ij}:=\widetilde D_{ij}+ic_{ij}\widetilde\Omega_{ij},\qquad K\succeq0.
\qquad \text{(5)}
\]
The matrix \(K\) is Hermitian whenever \(\widetilde D\) is Hermitian. These are exact linear equalities and one positive semidefinite constraint in the unknown Hermitian diffusion matrix, with the realness conditions (4).

There is no branch dependence in the diagonal of \(K\). Since \(c_{ii}=2\log|\lambda_i|\), its diagonal is the real fixed vector
\[
h_i=\frac{\widetilde Y_{ii}}{f(2\log|\lambda_i|)}
+i(2\log|\lambda_i|)\widetilde\Omega_{ii}.
\qquad \text{(6)}
\]
Here \(f\) is positive for real arguments. If some \(h_i<0\), there is no embedding. Otherwise any feasible \(K\) must satisfy
\[
|K_{ij}|\le\sqrt{h_i h_j}=:b_{ij}, \qquad \text{(7)}
\]
by its \(2\times2\) principal minors, including when a diagonal entry is zero.

For the moment suppose some branch list is feasible. The following bounds let us construct another feasible list with explicitly bounded integers.

### Nonresonant pairs

If \(\lambda_i\overline{\lambda_j}\ne1\), then \(f(c_{ij})\ne0\) for every branch. Define the fixed coefficient
\[
T_{ij}=\frac{\widetilde Y_{ij}}{\lambda_i\overline{\lambda_j}-1}
+i\widetilde\Omega_{ij}.
\]
Then \(K_{ij}=c_{ij}T_{ij}\). If \(T_{ij}\ne0\), (7) implies
\[
|k_i-k_j|\le
\frac{b_{ij}/|T_{ij}|+|\alpha_i+\overline{\alpha_j}|}{2\pi}. \qquad \text{(8)}
\]
Thus every branch-relevant nonzero coefficient supplies a **difference** bound, not an absolute bound on an individual logarithm. If \(T_{ij}=0\), the entry of \(K\) is zero for all branches.

### Resonant pairs

Suppose \(\lambda_i\overline{\lambda_j}=1\). The eigenvalues have reciprocal moduli and equal principal arguments, so
\(\alpha_i+\overline{\alpha_j}=0\) and \(c_{ij}=2\pi i(k_i-k_j)\).
There are two exact possibilities in (5):
- If \(k_i=k_j\), then \(c_{ij}=0\), \(f=1\), and \(\widetilde D_{ij}=\widetilde Y_{ij}\), \(K_{ij}=\widetilde Y_{ij}\).
- If \(k_i\ne k_j\), then \(c_{ij}\) is a nonzero integer multiple of \(2\pi i\) and \(f=0\). Feasibility requires \(\widetilde Y_{ij}=0\). In that case \(\widetilde D_{ij}\) is a free variable subject to (4), Hermitian symmetry and positivity of \(K\).

In particular \(\widetilde Y_{ij}\ne0\) forces the exact equality \(k_i-k_j=0\). If \(\widetilde Y_{ij}=0\) and \(\widetilde\Omega_{ij}\ne0\), even the free diffusion variable cannot absorb an arbitrarily large branch difference. Indeed (4) and (3) yield
\[
K_{ij}-\overline{K_{\bar i,\bar j}}
=2ic_{ij}\widetilde\Omega_{ij},
\]
so (7) for both entries gives
\[
|k_i-k_j|\le
\frac{b_{ij}+b_{\bar i,\bar j}}{4\pi|\widetilde\Omega_{ij}|}. \qquad \text{(9)}
\]
When both \(\widetilde Y_{ij}\) and \(\widetilde\Omega_{ij}\) vanish, its only remaining branch dependence is whether the integer difference is zero: the entry of \(\widetilde D\) is fixed to zero in the zero case, otherwise free. This exact resonance treatment is necessary: simply inverting the noise integral for every branch would omit legitimate homogeneous embeddings.

## 3. A conjugation-compatible finite branch reduction

Let \(M\ge1\) be an integer at least as large as the ceilings of every right side in (8), (9) to which the respective bound applies. Use \(M=1\) if there are no such pairs. It depends only on the given channel and selected eigenbasis, not on an unknown feasible branch. The following explicit bound suffices:
\[
B_d=dM+(3dM+1)(d+1). \qquad \text{(10)}
\]

**Theorem 1.** If \(X\) has simple complex spectrum and no zero or negative real eigenvalue, the centered channel \((X,Y)\) embeds in a Gaussian homogeneous one-parameter semigroup if and only if at least one branch list satisfying (3) and \(|k_i|\le B_d\) passes the exact feasibility test (4)–(5). If any \(h_i<0\) it never embeds. If \(X\) has a zero or negative real eigenvalue it never embeds within this simple-spectrum class.

**Proof.** It is enough to show that a feasible list \(k\), without any assumed absolute bound, has another feasible list in the box (10).

On the vertex set of eigenindices build an undirected graph. Insert every edge corresponding to a bounded difference in (8) or (9), every edge corresponding to a required exact equality \(k_i=k_j\) from a nonzero resonant noise entry, and the conjugate of each such edge. Finally, for every resonant pair with \(\widetilde Y_{ij}=\widetilde\Omega_{ij}=0\) whose *original feasible branch* satisfies \(k_i=k_j\), insert that edge and its conjugate. This last step is part of the existence proof for a bounded replacement, not an operation the testing algorithm needs to perform without knowing \(k\).

The graph is invariant under index conjugation. On every edge of the graph the feasible list has \(|k_i-k_j|\le M\); hence on a connected component all pairwise differences have absolute value at most \(dM\). The involution either takes a component to itself or pairs it with a disjoint component. In a self-conjugate component, \(i,\bar i\) belong to the same component for every vertex \(i\), so \(2|k_i|=|k_i-k_{\bar i}|\le dM\). Keep the original values on all those components. Every component containing a real eigenindex is of this self-conjugate type.

For each pair of distinct conjugate components, choose one representative component \(C_j\), \(1\le j\le d/2\), and a vertex \(i_j\) in it. Shift all values on \(C_j\) by a common integer making the value at \(i_j\) equal to
\[
L_j=(3dM+1)(j+1).
\]
Shift its conjugate component by the opposite integer. The resulting list \(k'\) still satisfies \(k'_{\bar i}=-k'_i\), and all graph-edge differences are exactly preserved. Values on \(C_j\) lie in \([L_j-dM,L_j+dM]\), on its conjugate in the negative of this interval, and on self-conjugate components in \([-dM,dM]\). The positive and negative intervals for distinct pairs are mutually disjoint and disjoint from the central interval. Thus any two vertices of distinct components, at least one of which was shifted, have unequal replacement values. All new integers obey (10).

Every bounded difference, every required exact equality, and every equality/inequality pattern of the unbounded resonant pairs has been preserved. For the last assertion, if an original equality mattered, the edge would place the pair in the same component. If an original inequality mattered and both vertices are in the same component, their difference is unchanged; if they are in distinct components, either both components were unchanged or the disjoint intervals ensure inequality. The proof does not require graph connectivity.

We must check feasibility, not just formal branch constraints. For every nonresonant pair with \(T_{ij}\ne0\), the difference is preserved, so \(K_{ij}\) remains identical. For a nonresonant pair with \(T_{ij}=0\), \(K_{ij}=0\) under either branch. The diffusion is now determined by the new branch at each nonresonant entry; its realness and Hermitian conditions follow automatically from the conjugate branch rules and the realness and symmetry of \(\widetilde Y\), since \(f(c)\) respects complex conjugation. For a resonant pair with nonzero \(\widetilde Y\) or \(\widetilde\Omega\), the branch difference is preserved and the old feasible diffusion entry can be reused. For a resonant pair with both zero, the original zero/nonzero pattern is preserved: choose the old diffusion entry again, fixed to zero in the zero case and free in the nonzero case, and it gives the same \(K_{ij}\). Resonance conditions are invariant under Hermitian transposition and index conjugation, so the reused diffusion entries preserve (4) and Hermitian symmetry, including at their interfaces with the uniquely determined nonresonant entries. The entire new \(K\) is equal to the old positive semidefinite one. This proves existence of a bounded feasible branch. Conversely any bounded branch passing (4)–(5) supplies a real \(A,D\) satisfying (2). The theorem follows.

The number of independent integer variables is the count of nonreal conjugate pairs, at most \(n\). Thus one may simply enumerate at most \((2B_d+1)^n\) branches and check the finite semidefinite problems (4)–(5). No search over unbounded branch vectors is necessary. In the nonresonant case the diffusion is uniquely determined for each branch and the test is just a Hermitian positivity check, with no remaining SDP unknowns. On exact reciprocal resonance the stated SDP is essential.

The distinction between an explicit finite collection of exact tests and a polynomial-time algorithm is important. The bound may be large and sensitive to small nonzero coefficients. Moreover exact tests on arbitrary supplied real numbers are different from a uniform bit-complexity theorem for rational inputs involving logarithms of algebraic eigenvalues. We do not infer the latter from this theorem.

## 4. All scalar linear matrices

We next address a non-simple spectral class in arbitrary mode count. For a physical centered channel with \(X=\lambda I\), \(\lambda\in\mathbb R\), the following criterion is exact.

**Theorem 2.** A scalar-linear Gaussian channel embeds in a Gaussian homogeneous semigroup if and only if
- \(\lambda\ne0\); and
- in the exceptional case \(\lambda=-1\), \(\operatorname{rank}Y\) is even.

All other nonzero scalar cases embed for every physical noise \(Y\).

For \(\lambda>0\), take \(A=aI\), \(a=\log\lambda\), and \(D=Y/f(2a)\). The covariance integral is \(Y\). The generator CP matrix is
\[
\frac{Y+i(\lambda^2-1)\Omega}{f(2a)}\succeq0,
\]
since \(2a f(2a)=e^{2a}-1\), including the \(a=0\) case. The channel with \(\lambda=0\) cannot be the exponential of any finite real drift.

For \(\lambda<0\), \(\lambda\ne-1\), condition (1) forces \(Y>0\), by the zero-form argument and nondegeneracy of \((\lambda^2-1)\Omega\). Use Williamson congruence \(Y=S\operatorname{diag}(\nu_j I_2)S^{\mathsf T}\) with \(S\) symplectic and \(\nu_j>0\). Here Williamson's theorem is used for a positive definite matrix, without requiring it be a state covariance. The real matrix \(K=S\Omega S^{-1}\) satisfies
\[
K^2=-I,\quad K\Omega+\Omega K^{\mathsf T}=0,\quad
KY+YK^{\mathsf T}=0,\quad e^{\pi K}=-I.
\]
Set \(a=\log|\lambda|\), \(A=aI+\pi K\), \(D=Y/f(2a)\). Then \(e^A=\lambda I\), \(e^{sA}D e^{sA^{\mathsf T}}=e^{2as}D\), and the same positive CP matrix as above works. For \(\lambda=-1\) with \(Y>0\), the same construction gives the embedding with \(a=0\).

It remains to treat \(\lambda=-1\) with singular \(Y\), including \(Y=0\).

### Necessity at sign reversal

If \((X,Y)=(-I,Y)\) embeds with drift \(A\) and \(D\) as in (2), then \(D\succeq0\), because the real quadratic form of the generator CP matrix is \(D\). Consequently the range of \(Y\) is exactly
\[
W=\operatorname{span}\{e^{sA}\operatorname{ran}D:0\le s\le1\}.
\qquad \text{(11)}
\]
Indeed a real vector annihilates the covariance integral's quadratic form precisely when \(D^{1/2}e^{sA^{\mathsf T}}v=0\) for every \(s\), by continuity and nonnegativity. This is the orthogonal complement of the displayed span. The span is invariant under \(A\): at every interior time the derivative of each analytic curve \(e^{sA}w\) belongs to the same finite-dimensional closed span, and endpoints follow by continuity. Since \(e^A=-I\), the restriction on \(W\) is a real logarithm of \(-I_W\), whose exponential has positive determinant. It follows that \((-1)^{\dim W}>0\); the rank of \(Y\) is even.

### Sufficiency at even-rank sign reversal

Suppose \(k=\operatorname{rank}Y\) is even. Factor \(Y=PP^{\mathsf T}\) with \(P\in\mathbb R^{d\times k}\) of full column rank (if \(k=0\) use the empty map). On the phase-space vector space with symplectic form \(\Omega^{-1}\), the active subspace \(W=\operatorname{ran}P\) has restricted skew form \(G=P^{\mathsf T}\Omega^{-1}P\) in its whitened active coordinates. Choose an orthogonal change of these coordinates to put \(G\) into its standard skew blocks \(\kappa_jJ\), plus \(z\) zero coordinates, where \(z=k-\operatorname{rank}G\) is even. In each nonzero block choose the standard complex structure \(J\) (its sign is immaterial); on the radical choose \(J\) on arbitrary consecutive pairs of the \(z\) coordinates. The resulting orthogonal skew complex structure \(K_W\) commutes with \(G\), so preserves the active skew form.

There is an extension \(K\) on the full phase space preserving \(\Omega^{-1}\) infinitesimally, with \(K^2=-I\), \(KP=PK_W\) in the original whitened coordinates. To see this explicitly, split \(W=W_{\rm nd}\oplus W_{\rm rad}\) along its nondegenerate skew blocks and radical. The symplectic orthogonal complement of \(W_{\rm nd}\) is nondegenerate and contains the isotropic \(W_{\rm rad}\). Choose symplectic dual partners to a basis of \(W_{\rm rad}\) there, adjusting the partners by linear combinations of the radical vectors to make their mutual skew form zero. Then the radical and its dual partners together form a nondegenerate symplectic subspace. Put \(K_W\) on the radical and \(-K_W^{\mathsf T}=K_W\) on the corresponding partner coordinates; this preserves their skew pairing and squares to \(-I\). On the remaining nondegenerate orthogonal complement choose the ordinary block complex structure in a symplectic basis. Together with the skew-block definition on \(W_{\rm nd}\), this gives the claimed full \(K\). This argument preserves the initially chosen Euclidean whitened metric on \(W\), although it need not preserve a Euclidean metric on the other coordinates.

The infinitesimal symplectic condition on \(K\) is \(K\Omega+\Omega K^{\mathsf T}=0\), and its action on \(P\) and the skew-symmetry of \(K_W\) give \(KY+YK^{\mathsf T}=0\). Thus \(A=\pi K\), \(D=Y\) meet (2), as \(e^A=-I\) and the integrand is constantly \(Y\). For \(Y=0\), choose any ordinary symplectic complex structure. This proves Theorem 2.

The even-rank condition demonstrates a true boundary embedding obstruction even for a scalar linear matrix of positive determinant. A sign reversal followed or preceded by additive real Gaussian noise is always exactly infinitesimally divisible in the time-dependent/product sense; homogeneous embedding is the stronger requirement.

## 5. Complete one-mode criterion

For \(n=1\), the simple-spectrum theorem already covers distinct positive real or nonreal conjugate eigenvalues; zero or distinct negative eigenvalues forbid a real logarithm. The only remaining centered cases are scalar or a repeated-eigenvalue non-scalar Jordan matrix. Scalars are completely covered by Theorem 2. For the remaining repeated non-scalar case, if the eigenvalue is zero or negative no real logarithm exists. If it is positive \(\lambda\), put \(N=X-\lambda I\), \(N^2=0\), \(N\ne0\). The real logarithm is unique and equal to
\[
A=(\log\lambda)I+\lambda^{-1}N.
\qquad \text{(12)}
\]
Indeed every real logarithm commutes with \(X\); its commutant is the two-dimensional real span of \(I,N\), as is seen in a Jordan basis. Exponentiating a matrix \(aI+bN\) and comparing with \(X\) forces \(a=\log\lambda\), \(b=\lambda^{-1}\). The covariance-integral map \(D\mapsto\int_0^1e^{sA}D e^{sA^{\mathsf T}}ds\) is invertible on symmetric matrices, since its operator generator \(D\mapsto AD+DA^{\mathsf T}\) has only the real eigenvalue \(2\log\lambda\), and its integral function \(f\) is nonzero there. Solve that finite linear system and test the generator positive matrix in (2). This completes every Jordan case.

In fact, for a one-mode linear matrix with nonreal conjugate eigenvalues, the finite branch search can be reduced to a single principal-branch test. To show this, write \(X=S rR_\theta S^{-1}\), with real invertible \(S\), \(r>0\), \(\theta\in(0,\pi)\), and \(R_\theta=e^{\theta J}\), choosing the basis orientation as necessary. Every real logarithm then has
\[
S^{-1}AS=aI+\omega J,\qquad a=\log r,\quad \omega=\theta+2\pi k,\ k\in\mathbb Z.
\]
In this real basis let \(Y'=S^{-1}YS^{-\mathsf T}\), \(\Omega'=S^{-1}\Omega S^{-\mathsf T}=cJ\) with \(c\ne0\). Write a real symmetric matrix \(D'\) uniquely as \(uI+T\) with \(T\) traceless symmetric, identified with the two-vector \((T_{11},T_{12})\). Conjugation by \(R_{\omega s}\) fixes its trace part and rotates the traceless vector by angle of magnitude \(2\omega s\) (orientation convention does not affect norms). Hence the covariance integral scales the trace part by
\[
f(2a)>0
\]
and multiplies the traceless vector, in complex notation up to the sign convention, by
\[
\frac{e^{2a+2i\omega}-1}{2a+2i\omega}.
\qquad \text{(13)}
\]
The numerator equals \(r^2e^{2i\theta}-1\), nonzero under the nonreal-eigenvalue assumption. Thus the trace coefficient \(u\) determined by \(Y'\) is branch-independent, while the squared norm of the diffusion's traceless vector is proportional to \(a^2+\omega^2\), with a nonnegative constant determined by \(Y'\). The skew generator contribution is \(i(2ac)J\), also branch-independent. Its Hermitian positivity criterion is
\[
u\ge0,\qquad
u^2\ge\|T\|_{\rm vec}^2+4a^2c^2.
\qquad \text{(14)}
\]
This follows from its eigenvalues \(u\pm\sqrt{\|T\|_{\rm vec}^2+4a^2c^2}\). The principal branch \(\omega=\theta\) minimizes \(|\omega|\) among all \(k\), and therefore minimizes the right-hand side. If any branch embeds, so does the principal branch. If the latter fails, no branch embeds.

Together with the unique-log cases this gives the following **complete one-mode test**:

1. Reject singular \(X\), distinct negative real eigenvalues, or a negative non-scalar Jordan block.
2. If \(X=\lambda I\), accept every physical channel with \(\lambda\ne0,-1\), and at \(\lambda=-1\) accept exactly when \(\operatorname{rank}Y=0\) or \(2\).
3. If \(X\) has positive real eigenvalues and is non-scalar, use its unique real logarithm, solve the covariance integral (invertible since the eigenvalues of its generator are real), and test (2).
4. If \(X\) has nonreal eigenvalues, use its principal real logarithm; solve the covariance integral in (13) and test (14).

The possibility of a single negative and a single positive eigenvalue is also rejected automatically by the real logarithm obstruction in step 1 (equivalently by negative determinant). Stated without this shorthand, any real negative eigenvalue in the non-scalar case rules out a real logarithm in dimension two. There are no further cases. This criterion uses only fixed-size matrix computations and explicit real functions, with no integer branch search in one mode.

Including a prescribed displacement \(d_0\) does not alter any criterion above. For each chosen drift, its displacement equation is \(d_0=\int_0^1 e^{sA}v\,ds\) for a constant real vector \(v\). This integral is invertible in every simple-spectrum case: an eigenvalue of the drift with \(f(a_i)=0\) would be a nonzero integer multiple of \(2\pi i\), requiring \(\lambda_i=1\), which at a simple real eigenvalue has \(a_i=0\). The Jordan positive case has the same nonzero scalar integral eigenvalue. All scalar cases used above also have invertible displacement integral, by the explicit drift choices (take \(A=0\) for \(\lambda=1\)); negative scalar choices have nonzero imaginary odd-\(\pi\) frequency. Thus one can solve for \(v\) directly.

## 6. Scope and prior references

Theorem 1 is an explicit finite branch criterion in the simple-spectrum class without excluding reciprocal resonances. It uses the phase-space Gaussian structure to replace an unbounded branch search by bounded representatives. Theorem 2 covers scalars in arbitrary finite mode count and Section 5 covers all one-mode channels, including the repeated-spectrum cases. We do not claim a bounded branch theorem on arbitrary repeated non-scalar multimode matrices, where nonprimary real logarithms can vary continuously inside repeated eigenspaces. No claim of general polynomial bit-complexity, robustness at exact equality decisions, or non-Gaussian homogeneous embedding is made.

[1] T. Heinosaari, A. S. Holevo, M. M. Wolf, *The semigroup structure of Gaussian channels*, Quantum Information & Computation **10**, 619–635 (2010), https://arxiv.org/abs/0909.0408 and https://www.rintonpress.com/xxqic10/qic-10-78/0619-0635.pdf. Proposition 1 gives the real-logarithm criterion, Proposition 4 gives the Gaussian semigroup/diffusion representation, and Sec. 10 asks for an efficient criterion for the prescribed homogeneous embedding and suggests integer SDP methods.

[2] M. M. Wolf, J. Eisert, T. S. Cubitt, J. I. Cirac, *Assessing non-Markovian quantum dynamics*, Phys. Rev. Lett. **101**, 150402 (2008), https://doi.org/10.1103/PhysRevLett.101.150402. Finite-dimensional quantum-channel integer logarithm-branch semidefinite antecedent.

[3] T. S. Cubitt, J. Eisert, M. M. Wolf, *Deciding whether a quantum channel is Markovian is NP-hard*, https://arxiv.org/abs/0908.2128. Finite-dimensional full-superoperator complexity antecedent; no complexity transfer asserted here.

[4] J.-Y. Gyhm, D. Rosa, and D. Šafránek, *Gaussian Open Quantum Dynamics and Isomorphism to Superconformal Symmetry*, https://arxiv.org/abs/2507.04932 (version dated 22 September 2025). Thm. 4 and App. D contain a related determinant criterion assertion; the distinction from homogeneous semigroup embeddings is important and discussed in [5].

[5] *Complete infinitesimal-divisibility criterion for Gaussian quantum channels: a determinant theorem and monotone Pfaffian paths* (2027), https://github.com/blakestone-x/math/blob/fa4e981a5a491601c422ff0ebac1f51fb87090e3/Mathematical-Physics/HeinosaariHolevoWolf-GaussianChannels-CompleteInfinitesimalDivisibilityDeterminantCriterion-PfaffianMonotonePath-20270101/paper.md. Gives the full determinant theorem in the original 2010 product-closure definition and distinguishes exact versus closed and homogeneous embedding; no homogeneous criterion was claimed there.

Direct primary searches on the homogeneous Gaussian embedding and finite branch question retrieved the original generator representation and finite-dimensional integer SDP antecedents, as well as later Gaussian time-dependent Markovianity studies, not an exact finite multimode branch criterion including resonances. The source's general efficient-decidability problem is only resolved here in the explicitly scoped classes and exact-real-matrix sense. Independent cold mathematical reviews reconstructed the exact resonant and nonresonant branch tests, bounded graph representative, scalar sign-reversal invariant-subspace criterion and symplectic construction, and the complete one-mode result. Direct primary and fresh WRS/AIRR/recursive repository searches found no matching Gaussian finite-branch criterion in the checked scope. The supplied `HHWGaussianHomogeneousEmbeddingDiagnostic-20270101.py` and `.txt` reproduce 480 seeded exact integer graph-compression checks, the even-rank scalar fixture, one-mode principal-branch comparison and reciprocal resonance integral identity. These are diagnostics rather than the proof.
