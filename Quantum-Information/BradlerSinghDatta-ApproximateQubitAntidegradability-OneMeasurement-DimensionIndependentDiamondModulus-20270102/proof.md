# Robust one-projector antidegradability for qubit-output channels, with a dimension-independent diamond bound

## Abstract

The companion manuscript proves that a qubit-output channel is antidegradable if and only if its environment can simulate the statistics of one fixed rank-one projective measurement on the output. Here we give a dimension-independent robust strengthening. If the largest probability discrepancy for that measurement over all input states is at most \(\epsilon\), then a completely positive trace-preserving antidegrading simulator exists with diamond-norm error at most \(2\sqrt{2\epsilon}\) (and at most the trivial bound two). In particular approximate transpose-degradability with a qubit complement implies approximate ordinary degradability, with the same explicit modulus from the measurement discrepancy, and error \(2\sqrt{\epsilon}\) if the transpose-degrading error is at most \(\epsilon\) under the diamond norm. The proof uses the operator-norm Hölder inequality for the positive square root, right polar alignment after adding unused auxiliary columns, and a comparison between two isometries related by exchanging their qubit outputs. Crucially the unnormalized Choi row blocks are used in the norm comparison, so no input dimension factor occurs. As a further consequence, antidegradability of a qubit-output channel is equivalent to the environment's domination in all unassisted binary Helstrom discrimination problems, with an exact worst-projector measurement-defect identity and a diamond-norm modulus \(2\sqrt\delta\) for the worst trace-norm advantage \(\delta\).

## 1. Statement

Let \(\mathcal N:A\to B\) be a quantum channel, \(\dim B=2\), with a complementary channel \(\mathcal N^c:A\to E\) defined by any finite-dimensional Stinespring isometry \(V:A\to B\otimes E\). Let \(Q\) be any rank-one orthogonal projector on \(B\).

**Theorem.** Suppose there exists an effect \(0\le P_{\rm env}\le I_E\) with
\[
 \sup_{\rho_A\ge0,\ \operatorname{Tr}\rho_A=1}
  \left|\operatorname{Tr}(Q\mathcal N(\rho_A))
       -\operatorname{Tr}(P_{\rm env}\mathcal N^c(\rho_A))\right|
       \le\epsilon.                                              \tag{1}
\]
Then there is a CPTP map \(\mathcal D:E\to B\) such that
\[
 \|\mathcal D\circ\mathcal N^c-\mathcal N\|_\diamond
                  \le \min\{2,\,2\sqrt{2\epsilon}\}.               \tag{2}
\]
No restriction on input dimension, complementary dimension, Kraus rank, or minimality of the Stinespring dilation is made. In particular at \(\epsilon=0\) this recovers the exact one-measurement theorem proved in [1].

For a channel \(\Phi:A\to B_0\) with complement \(\Psi:A\to E_0\) and \(\dim E_0=2\), suppose there is a CPTP map \(D_0:B_0\to E_0\) with
\[
         \|D_0\circ\Phi-T_{E_0}\circ\Psi\|_\diamond\le\eta.        \tag{3}
\]
The map involving transposition need not itself be CPTP in this approximate formulation; the diamond norm of its difference is still well defined on linear maps. Then there exists a CPTP ordinary degrading simulator \(\widetilde D:B_0\to E_0\) with
\[
        \|\widetilde D\circ\Phi-\Psi\|_\diamond
                       \le\min\{2,2\sqrt{\eta}\}.               \tag{4}
\]
Indeed a computational basis rank-one projection \(Q\) is fixed by \(T_{E_0}\), so the effect \(D_0^\dagger(Q)\) gives (1) for \(\mathcal N=\Psi,\ \mathcal N^c=\Phi\), with \(\epsilon\le\eta/2\), as shown explicitly below.

## 2. Operator-norm Gram alignment after padding

We use the following elementary inequality. For positive semidefinite square matrices \(C,D\),
\[
                  \|C^{1/2}-D^{1/2}\|_{\rm op}
                         \le \|C-D\|_{\rm op}^{1/2}.              \tag{5}
\]
One proof uses operator monotonicity of the positive square root. If \(\delta=\|C-D\|_{\rm op}\), then \(C\le D+\delta I\), so \(C^{1/2}\le(D+\delta I)^{1/2}\le D^{1/2}+\sqrt\delta I\). The last inequality is scalar spectral calculus on \(D\). Reverse the two matrices for the other inequality, and take the operator norm of their Hermitian difference. This is precisely the dimension-free Hölder constant needed below.

**Lemma.** Let \(S,T\) be \(m\times r\) complex matrices with \(r\ge m\). There exists a right unitary \(U\in U(r)\) such that
\[
              \|S-TU\|_{\rm op}
                   \le \|SS^\dagger-TT^\dagger\|_{\rm op}^{1/2}. \tag{6}
\]
Indeed write left polar factorizations \(S=(SS^\dagger)^{1/2}K_S\), \(T=(TT^\dagger)^{1/2}K_T\). Even if the matrices are rank deficient, their partial coisometries can be extended to full row coisometries with \(K_SK_S^\dagger=K_TK_T^\dagger=I_m\), because \(r\ge m\). Explicitly, on the positive range of \(SS^\dagger\) the adjoint of \(K_S\) is an isometry into the row-support subspace of \(\mathbb C^r\). Choose orthonormal images for the remaining orthogonal \(m-\operatorname{rank}S\) directions in its complement; this is possible as the complement has dimension \(r-\operatorname{rank}S\). The added components are killed by the left square root, so the factorization remains exact. Do the same for \(T\).

There is a right unitary \(U\) with \(K_TU=K_S\): the two adjoint row coisometries are isometries from the same \(m\)-space into an \(r\)-space, so match their images by a unitary and extend on the complements. Thus
\[
 S-TU=\big((SS^\dagger)^{1/2}-(TT^\dagger)^{1/2}\big)K_S.
\]
Taking the operator norm and applying (5) proves (6). In particular the bound does not require a lower bound on either Gram matrix.

## 3. From measurement error to operator-norm Gram discrepancy

Let \(m=\dim A,\ r=\dim E\). Choose the qubit basis with \(Q=|0\rangle\langle0|\). With a fixed input basis, regard the two sets of Stinespring coefficients as **unnormalized** matrices \(L,R\in\mathbb C^{m\times r}\), defined by
\[
 V|i\rangle
   =\sum_{j=1}^r L_{ij}|0\rangle|j\rangle
                     +R_{ij}|1\rangle|j\rangle .                \tag{7}
\]
This uses no factor \(m^{-1/2}\). Equivalently \(L^T,R^T\) are the two physical isometry blocks from \(A\) to \(E\). In particular
\[
 (LL^\dagger+RR^\dagger)^T
         =(L^T)^\dagger L^T+(R^T)^\dagger R^T=I_m.
\]
We use the conventional complex matrix transpose in this identity; it preserves singular values and operator norm.

Set \(P=P_{\rm env}^T\), still an effect. As in [1], the transposed adjoint channel action on this effect is
\[
 \big((\mathcal N^c)^\dagger(P_{\rm env})\big)^T
                    =LPL^\dagger+RPR^\dagger,\qquad
 \big(\mathcal N^\dagger(Q)\big)^T=LL^\dagger.                    \tag{8}
\]
For the first equality, substitute (7) into \(V^\dagger(I_B\otimes P_{\rm env})V\) and transpose its input indices. For the second substitute \(Q\) in \(V^\dagger(Q\otimes I_E)V\). Both resulting matrices are Hermitian.

Condition (1) is exactly
\[
 \|\mathcal N^\dagger(Q)-(\mathcal N^c)^\dagger(P_{\rm env})\|_{\rm op}
 \le\epsilon,
\]
because for a Hermitian matrix the supremum over input states of the absolute expectation equals its operator norm. Taking the transpose in (8) therefore gives
\[
             \|RPR^\dagger-L(I_r-P)L^\dagger\|_{\rm op}
                    \le\epsilon.                               \tag{9}
\]
There is no dimension normalization in (9). This is the crucial reason that the final error does not grow with \(m\).

If \(r<m\), enlarge \(E\) by an unused orthogonal summand to \(r'\ge m\), extend \(V\) by the environment isometric inclusion (equivalently append zero columns to \(L,R\)), and extend \(P\) by zero on the unused coordinates. This preserves (7)–(9) and positivity of the effect. If \(r\ge m\) use \(r'=r\). We use the notation \(L,R,P\) henceforth for the padded arrays. A CPTP simulator on the enlarged environment restricts to a CPTP simulator on the original one by composing it with the inclusion channel.

Apply Lemma 2 (equation (6)) with \(S=R\sqrt P,\ T=L\sqrt{I_{r'}-P}\) and (9). There is a right unitary \(U\) such that, setting
\[
 X_0=\sqrt P,\qquad X_1=\sqrt{I_{r'}-P}\,U,\qquad
 Z=R X_0-L X_1,
\]
we have
\[
  X_0X_0^\dagger+X_1X_1^\dagger=I_{r'},\qquad
                    \|Z\|_{\rm op}\le\sqrt\epsilon.              \tag{10}
\]

## 4. Construct the degrading simulator and bound the complete error

Define a genuine isometry on the padded environment by
\[
 W:E_{\rm pad}\to B'\otimes F,\qquad
 W=|0\rangle_{B'}\otimes X_0^T+|1\rangle_{B'}\otimes X_1^T,      \tag{11}
\]
where \(F\simeq\mathbb C^{r'}\). Its isometry equation follows exactly from (10):
\(W^\dagger W=(X_0X_0^\dagger+X_1X_1^\dagger)^T=I\).
Thus tracing out \(F\) defines a CPTP map on the padded environment and hence, by the inclusion, a CPTP map \(\mathcal D:E\to B'\).

Consider the full isometry
\[
                  V_1=(I_B\otimes W)V_{\rm pad}:A\to B B' F ,
\]
and let \(S_{BB'}\) be the canonical exchange of the two qubit copies, extended by the identity on \(F\). The second isometry \(V_2=S_{BB'}V_1\) has the same target space. Their difference can be evaluated directly in the computational basis. By (7) and (11), the physical input-to-auxiliary blocks of \(V_1\) with \(BB'\) labels \(00,01,10,11\) are
\[
  (L X_0)^T,\quad (L X_1)^T,\quad
  (R X_0)^T,\quad(R X_1)^T,
\]
respectively. Swapping the qubits interchanges only the middle blocks. Their differences are \(-Z^T,Z^T\) on orthogonal qubit-pair subspaces, so for every input vector \(x\),
\[
 \|(V_1-V_2)x\|^2
       =2\|Z^T x\|^2,\qquad
 \|V_1-V_2\|_{\rm op}=\sqrt2\|Z^T\|_{\rm op}
                       \le\sqrt{2\epsilon}.                    \tag{12}
\]
This is an operator-norm comparison of actual physical isometries; no normalized Choi-state trace-norm to diamond-norm conversion is involved.

The reduced channel of \(V_1\) on its first qubit is \(\mathcal N\), because applying the environment isometry and then discarding the environment outputs leaves the original receiver marginal unchanged. The reduced channel of \(V_2\) on its first qubit is the reduced channel of \(V_1\) on its second qubit: exactly \(\mathcal D\circ\mathcal N^c\) after identifying the copies.

For completeness, if \(A_1,A_2\) are isometries into a common output-and-environment space, the difference of their associated channels after tracing that same environment has diamond norm at most \(2\|A_1-A_2\|_{\rm op}\). In fact after adjoining any identity ancilla, their difference before partial trace on an arbitrary trace-class input \(X\) is
\[
 (A_1-A_2) X A_1^\dagger +A_2 X(A_1^\dagger-A_2^\dagger),
\]
where each isometry includes the identity tensor factor. Its trace norm is at most \(2\|A_1-A_2\|_{\rm op}\|X\|_1\) by the ideal property and \(\|A_i\|_{\rm op}=1\). Partial trace is a CPTP map, hence is completely trace-norm contractive (including non-Hermitian inputs by duality with its unital completely positive adjoint). The same bound therefore holds after discarding the environment and taking the supremum over ancillas and normalized trace-class inputs, which defines the diamond norm.

Applying this inequality to \(V_1,V_2\) and (12) proves (2). The upper bound two is also automatic for any difference of channels. At \(\epsilon=0\), (12) becomes the exact swap symmetry of [1].

For (4), choose \(Q\) as a computational basis projector on \(E_0\), apply the effect \(D_0^\dagger(Q)\) to \(\Phi\), and note \(T_{E_0}(Q)=Q\). For any density operator \(\rho\),
\[
 \begin{split}
 |\operatorname{Tr}(D_0^\dagger(Q)\Phi(\rho))-\operatorname{Tr}(Q\Psi(\rho))|
 &=|\operatorname{Tr}\,Q[(D_0\circ\Phi)(\rho)-(T_{E_0}\circ\Psi)(\rho)]|\\
 &\le\tfrac12\|(D_0\circ\Phi-T_{E_0}\circ\Psi)(\rho)\|_1\le\eta/2,
 \end{split}
\]
because the difference is Hermitian and trace zero on every input state, so any effect has absolute expectation at most half its trace norm (use its positive and negative spectral parts of equal trace). Thus (1) holds with \(\mathcal N=\Psi\) and \(\mathcal N^c=\Phi\). Applying (2) gives (4).

## 5. Operational consequence and limitations

For any fixed rank-one qubit projector \(Q\), minimize the uniform probability error by the finite semidefinite program
\[
 \epsilon_*=\min_{0\le P_{\rm env}\le I}
     \|\mathcal N^\dagger(Q)-(\mathcal N^c)^\dagger(P_{\rm env})\|_{\rm op}.
\]
The feasible effect set is compact, so the minimum is attained. The norm can be imposed by two semidefinite inequalities with a scalar variable; no unknown channel Choi matrix is needed. The exact criterion [1] is \(\epsilon_*=0\). The present result gives a constructive channel with worst-case complete simulation error at most \(2\sqrt{2\epsilon_*}\), and \(2\epsilon_*\le\|\mathcal N-\mathcal D\circ\mathcal N^c\|_\diamond\) for any CPTP \(\mathcal D\), by pulling back the measurement effect and using the same trace-zero half-norm estimate. Thus the effect SDP gives both a lower bound and a dimension-independent upper modulus for approximate antidegradability.

The constants and exponent in (2) have not been asserted optimal. No conclusion is claimed for an output with dimension greater than two, or for approximate degradation of channels with only a qubit **input** instead of a qubit simulated output. The square-root loss comes from a positive square-root perturbation estimate with no lower spectral gap assumption; we do not replace it by a linear estimate at singular effects or Gram matrices.

## 6. Exact and robust binary discrimination criterion

The exact and robust one-projector criteria also identify the relation between antidegradability and binary hypothesis testing, without any relative-entropy or capacity assumption.

Let \(\mathcal N:A\to B\) have qubit output, and define its worst trace-norm advantage over its complement:
\[
 \delta=\sup_{\substack{X=X^\dagger\\\|X\|_1\le1}}
            \big( \|\mathcal N(X)\|_1-\|\mathcal N^c(X)\|_1 \big)\ge0.
                                                                    \tag{H1}
\]
The inequality \(\delta\ge0\) holds by taking \(X=0\). The set of input operators in (H1) is compact, so the supremum is attained. The following is a dimension-independent quantitative strengthening of binary statistical comparison in this particular channel class.

**Corollary.** The channel is antidegradable if and only if \(\delta=0\). In general there exists an ordinary antidegrading simulator of error
\[
              \|\mathcal D\circ\mathcal N^c-\mathcal N\|_\diamond
                          \le\min\{2,2\sqrt\delta\}.               \tag{H2}
\]
In particular every non-antidegradable qubit-output channel has a binary input hypothesis-testing problem, with possibly unequal priors, in which the receiver's optimal guessing probability strictly exceeds the environment's.

To see this, work in the real vector space of Hermitian input operators equipped with the operator norm and the trace dual pairing. Let
\[
  \mathcal S=\{(\mathcal N^c)^\dagger(P):0\le P\le I_E\}
\]
be the compact convex set of all environment-simulable input effects. Its support function, for Hermitian \(X\), is
\[
 h_{\mathcal S}(X)=\sup_{0\le P\le I_E}\operatorname{Tr}(P\mathcal N^c(X))
     =\tfrac12(\operatorname{Tr}X+\|\mathcal N^c(X)\|_1),          \tag{H3}
\]
where the positive spectral projection attains the supremum and trace preservation gives \(\operatorname{Tr}\mathcal N^c(X)=\operatorname{Tr}X\). The analogous support function for \(\mathcal N^\dagger([0,I_B])\) replaces \(\mathcal N^c\) by \(\mathcal N\).

For any rank-one orthogonal projector \(Q\) on \(B\), it follows from (H1) that
\[
 \operatorname{Tr}\big(X\mathcal N^\dagger(Q)\big)
      \le h_{\mathcal S}(X)+(\delta/2)\|X\|_1
               \qquad\text{for all Hermitian }X.                \tag{H4}
\]
Indeed the left side is at most the receiver's effect support function, and (H1) is homogeneous. The support function of the operator-norm ball of radius \(\delta/2\) on the Hermitian space is \((\delta/2)\|X\|_1\). Thus the right side of (H4) is the support function of the Minkowski sum of \(\mathcal S\) and this ball. If \(\mathcal N^\dagger(Q)\) did not belong to this compact convex Minkowski sum, a separating real linear functional, representable by a Hermitian \(X\) through trace duality, would contradict (H4). Consequently there exists an environment effect \(P\) satisfying
\[
          \|\mathcal N^\dagger(Q)-(\mathcal N^c)^\dagger(P)\|_{\rm op}
                       \le \delta/2.
\]
The robust theorem with \(\epsilon=\delta/2\) gives (H2), including exact antidegradability at \(\delta=0\). Conversely an antidegrading channel makes \(\|\mathcal N(X)\|_1\le\|\mathcal N^c(X)\|_1\) for every Hermitian \(X\) by trace-norm contractivity. This proves the equivalence.

In fact the maximal projective simulation defect equals the worst binary discrimination advantage:
\[
 \max_{Q\ \mathrm{rank\text{-}one\ projector}}
   \min_{0\le P\le I}
        \|\mathcal N^\dagger(Q)-(\mathcal N^c)^\dagger(P)\|_{\rm op}
                         =\delta/2 .                             \tag{H5}
\]
The upper bound was just proved. For the lower bound when \(\delta>0\), choose a maximizing \(X\) in (H1) with \(\|X\|_1=1\). Then \(\mathcal N(X)\) must have both a positive and a negative eigenvalue: otherwise its trace norm would be \(|\operatorname{Tr}X|\), no larger than the trace norm of \(\mathcal N^c(X)\). Since \(B\) is two-dimensional, its positive spectral projection is a rank-one projector \(Q\), and
\[
 \operatorname{Tr}(X\mathcal N^\dagger Q)-h_{\mathcal S}(X)
   =\tfrac12(\|\mathcal N(X)\|_1-\|\mathcal N^c(X)\|_1)=\delta/2 .
\]
For every environment effect \(P\) the duality inequality bounds this expression by \(\|\mathcal N^\dagger(Q)-(\mathcal N^c)^\dagger(P)\|_{\rm op}\). This proves the reverse inequality; the case \(\delta=0\) is already covered. The maximum over projectors exists by continuity and compactness, although only its supremum is needed for the argument.

The operational interpretation follows from the Helstrom binary discrimination formula. For an ensemble of two input states \(\rho_0,\rho_1\) with prior probabilities \(p,1-p\), let \(X=p\rho_0-(1-p)\rho_1\). Then \(X=X^\dagger\), \(\|X\|_1\le1\), and the difference of the optimal success probabilities for the receiver and environment is
\[
       \tfrac12(\|\mathcal N(X)\|_1-\|\mathcal N^c(X)\|_1).
\]
Conversely every nonzero Hermitian \(X\) with \(\|X\|_1=1\) is of this form by its Jordan decomposition: take \(p=\operatorname{Tr}X_+\), \(1-p=\operatorname{Tr}X_-\), and normalize the nonzero positive/negative parts, with the zero-prior state chosen arbitrarily when one part vanishes. Thus \(\delta/2\) is exactly the worst positive binary guessing-probability advantage (or zero if none). No input ancilla is used in this discrimination comparison.


## 7. Source scope and antecedents

[1] Companion manuscript, *Simulating one qubit projective measurement forces antidegradability: an exact no-go theorem for strict transpose degradation with a qubit complement* (2027-01-02). Immutable proof: https://github.com/blakestone-x/math/blob/08ae91dfa146e0849f86a2780ef6cf6ed4f95d17/Quantum-Information/BradlerSinghDatta-ZhuWang-Eriksson-TransposeDegradability-CompleteQubitComplementNoGo-OneProjectiveMeasurementCriterion-20270102/proof.md . Its exact equal-Gram construction and qubit-output criterion are the antecedent for this robust result; the present proof supplies the approximate operator-norm matching and dimension-free diamond estimate.

[2] Classical operator monotonicity of the positive square root (Löwner–Heinz) and Stinespring continuity in the elementary fixed-environment direction are used above, with explicit proofs or estimates. Related general continuity results appear in D. Kretschmann, D. Schlingemann and R. F. Werner, *The information-disturbance tradeoff and the continuity of Stinespring's representation*, IEEE Trans. Inf. Theory 54 (2008), 1708–1717, arXiv:quant-ph/0605009. The claimed strengthening is the direct reduction to one scalar receiver measurement with no input-dimension penalty.

General quantum statistical comparison frameworks, Helstrom discrimination and the support-function characterization of convex effect images are standard antecedents. In particular see F. Buscemi, *Comparison of quantum statistical models: equivalent conditions for sufficiency*, Commun. Math. Phys. 310 (2012), 625–647, and F. Buscemi and G. Gour, *Quantum relative Lorenz curves*, Phys. Rev. A 95 (2017), 012110. General dimensions do not reduce arbitrary channel comparison to binary unassisted tests in this way; the present equivalence uses the special one-projector criterion for a **qubit output and its own complementary channel**, not a claim about arbitrary channel pairs. We make no inference concerning von Neumann relative-entropy comparison, complete less noisiness, private capacity or quantum capacity. To establish such an inference would require additional arguments beyond these binary discrimination identities.


Both independent mathematical reviewers reconstructed the approximate Gram-alignment proof and the binary discrimination corollary in full. Current targeted prior searches for the qubit-output one-projective-measurement approximation, dimension-free diamond modulus, binary discrimination and trace-norm dominance found general statistical-comparison and Stinespring-continuity results and distinct special two-qubit criteria, but no matching general theorem. A fresh live raw WRS/AIRR scan (14,045/5,307 records) had no matching exact antidegradability/one-measurement/binary-discrimination/trace-norm-dominance entry. The complete current canonical own tree 401afdc303430478fbe085541410bbfa01597ff4 likewise matched only the exact one-projector parent [1], not its robust or binary-discrimination extension. It is a separate statement from the exact complementary-qubit exclusion in [1].

The independent Director's cold reconstruction of the exact 21,753-byte pre-receipt version passed: polar padding, physical transpose convention, isometric swap bound, trace-zero half-norm, effect-image separation, and exact binary advantage equality were checked. This freezes the mathematical manuscript.
