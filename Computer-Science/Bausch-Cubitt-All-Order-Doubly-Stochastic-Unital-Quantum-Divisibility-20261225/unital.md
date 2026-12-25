# Exact unital quantum channel divisibility is complete for the existential theory of the reals, even for entanglement-breaking inputs with positive definite Choi matrix

Mathematical research note, 25 December 2026. This revision preserves the original proof and records two independent internal mathematical audits, both of which passed the exact preceding manuscript (26,287 UTF-8 bytes, SHA-256 `46cf6f9bc23ba83abca9a4520e9d730a9d354250d7d9026efe808958a9069f28`), plus a separate corroboration by the credited quantum-lift contributor. We prove exact root existence of any fixed order \(p\ge2\) for unital completely positive trace-preserving (CPTP) maps is \(\exists\mathbb R\)-complete, even when the input channel has a rational **positive definite Choi matrix** and is entanglement breaking. The result also holds for the unrestricted CPTP-root question on exactly the same input class: any CPTP root of our constructed input must be unital. The reduction uses the independently audited all-order strictly positive doubly stochastic matrix root theorem [2] and a spectral lift with a small nonzero coherence multiplier, proposed independently by the Taranenko3 research lane. The additional entanglement-breaking input property is established by an explicit separable Choi decomposition. This is a new restricted-input extension of the exact Bausch–Cubitt map-divisibility program, not a claim of first quantum channel divisibility hardness. Their earlier NP-hardness and finite-family classical embedding [1] are explicitly credited. No quantum hardware, continuous-time quantum Markovian embedding, invertible superoperator result, or requirement of entanglement-breaking roots is claimed.

## 1. Problem and theorem

Fix an integer \(p\ge2\). A quantum channel is a complex-linear completely positive trace-preserving map \(\Phi:\mathcal L(\mathbb C^d)\to\mathcal L(\mathbb C^d)\), acting in the Schrödinger picture. It is unital if \(\Phi(I_d)=I_d\). The unnormalized Choi matrix is
\[
 J(\Phi)=\sum_{i,j=1}^d E_{ij}\otimes\Phi(E_{ij}),
 \qquad E_{ij}=|i\rangle\langle j|.
 \tag{1}
\]
Complete positivity is equivalent to \(J(\Phi)\succeq0\); trace preservation and unitality are respectively the output and input partial trace identities. "Positive definite Choi" means \(J(\Phi)\succ0\), not entrywise strict positivity and not invertibility of the superoperator. The input is given explicitly by the rational real and imaginary parts of its Choi matrix or equivalently its superoperator in the matrix-unit basis.

The exact unital divisibility question asks whether there exists a unital CPTP map \(\Psi\) on the same matrix algebra with \(\Psi^p=\Phi\), where powers are composition powers, not entrywise powers. In the unrestricted question the root is required only to be CPTP. Root coefficients may be arbitrary complex numbers (real and imaginary parts arbitrary reals), not necessarily rational.

**Theorem.** For every fixed \(p\ge2\), exact unital CPTP \(p\)-root existence is \(\exists\mathbb R\)-complete under deterministic polynomial-time many-one reductions. Hardness holds even on rational unital entanglement-breaking input channels with positive definite Choi matrix, singular superoperator, simple eigenvalue \(1\), and a diagonal invariant algebra whose complementary off-diagonal space has one strictly positive scalar eigenvalue separated from the entire diagonal spectrum. The exact unrestricted CPTP-root problem remains \(\exists\mathbb R\)-complete on that same promised input class, on which every CPTP root is automatically unital. The variable-order versions with \(p\ge2\) in binary are also \(\exists\mathbb R\)-complete.

The statements about entanglement breaking and positive definite Choi describe the constructed **inputs**, not their roots. In particular no entanglement-breaking root requirement is added. The result implies NP membership for the exact unrestricted decision language iff \(\mathrm{NP}=\exists\mathbb R\), a currently open equality, not an unconditional complexity-class separation. The result is purely about explicit finite-dimensional exact arithmetic, not succinct circuit input, approximate root decision with a promise gap, laboratory implementations, or continuous-time divisibility.

For the membership upper bound, introduce real and imaginary variables for a candidate Choi matrix \(J\) and impose \(J=LL^*\) with a complex square matrix \(L\) of order \(d^2\); this is equivalent to \(J\succeq0\). Add the linear trace-preserving equality, and also the linear unitality equality when required. Convert \(J\) linearly to its superoperator by reshuffling entries. Impose equality of its \(p\)-th matrix power to the given target superoperator. All these are polynomial constraints with polynomial description length after splitting complex entries, for fixed \(p\). When \(p\) is part of the input in binary, repeated squaring and binary exponentiation require only \(O(\log p)\) auxiliary matrix-product equalities. Thus membership holds also in that model. Strict-Choi and unitality of a rational target can be checked by exact rational linear algebra. If entanglement breaking is also required as part of validity of the input rather than supplied as a promise, its Choi separability can itself be expressed existentially: the trace-normalized Choi state is a convex combination of at most \(d^4\) pure product-state projectors by Carathéodory's theorem in the affine real space of Hermitian trace-one matrices of dimension \(d^4-1\). Real and imaginary parts of the unit product vector factors and nonnegative mixture weights provide polynomial equations/inequalities. This validity condition can therefore be adjoined without changing the \(\exists\mathbb R\) membership upper bound. The explicit hardness construction below meets every promise by elementary formulas.

## 2. Exact audited classical ingredient

We use the companion theorem from [2], whose proof and all-order sign-rigidity extension underwent two independent internal mathematical audits. That theorem reduces exact nonnegative rank to strictly positive rational doubly stochastic \(p\)-root existence for **each** fixed \(p\ge2\). We recall the precise part needed, including explicit quantitative margins, so that the interface to the quantum lift can be independently checked.

For rational nonnegative matrix \(M\) and a nonnegative rank budget \(r\), after the elementary removal of zero rows/columns and handling trivial cases, assume \(M\) has \(m\) nonzero rows, \(n\) nonzero columns, \(1\le r<\min(m,n)\). The classical ingredient constructs a rational nonnegative matrix \(A\) of order \(N=m+n+p+(p-1)r\), with \(A^3=0,A^2\ne0\), such that
\[
 \operatorname{rank}_+(M)\le r
 \iff \exists B\ge0\text{ real}: B^p=A,
 \tag{2}
\]
and in yes-cases it provides a choice of \(B\) whose entries do not exceed
\[
 R=2+m+r+\sum_{i,j}M_{ij}.
 \tag{3}
\]
Every entry of \(A\) lies in \([0,R]\). The proof of (2) is [2, §2] via the \(p\)-step nilpotent support bottleneck, and uses only the classical nonnegative rank universality theorem of Shitov [3, Theorem 2]. Exceptional inputs may be sent to fixed yes/no examples from the same classical gadget.

Let
\[
 u=(1,1,-2)^{\mathsf T}/\sqrt6,\quad U=uu^{\mathsf T},\quad
 P=\begin{pmatrix}2/3&0&1/3\\0&2/3&1/3\\1/3&1/3&1/3\end{pmatrix},
 \qquad
 F=\frac{19}{20}I_N+\frac{1}{20N}J_N-\frac1{200}L(P_N).
 \tag{4}
\]
Here \(J_N\) is the all-ones matrix, and \(L(P_N)\) is the graph Laplacian of the \(N\)-vertex path. The two flag matrices \(P,U\) are rational even though the chosen unit vector for \(U\) uses \(\sqrt6\). They satisfy \(PU=UP=0\). The nonzero eigenvalues of \(P\) are \(1,2/3\), and all eigenvalues of \(F\) are simple and in \([93/100,1]\), with exactly one equal to \(1\); the simplicity proof is elementary tridiagonal path recurrence [2, §4]. Also \(F\) is strictly positive doubly stochastic with minimum entry at least \(1/(20N)\). The two bands of nonzero eigenvalues of \(P\otimes F\), respectively in \([93/100,1]\) and \([31/50,2/3]\), are disjoint. Let
\[
 c=\frac1{1000NR},\qquad
 Q=P^p\otimes F^p+U\otimes c^p A .
 \tag{5}
\]
Then \(Q\) is a rational doubly stochastic matrix of order \(d=3N\); it is strictly positive even in no-instances. Its diagonal generalized spectral decomposition consists of all those simple nonzero eigenvalues of \(P\otimes F\) raised to power \(p\), and the generalized-zero space corresponding to \(U\) with action \(c^p A\); it has a simple eigenvalue \(1\). Every entry satisfies
\[
 Q_{ij}\ge \frac1{180N}-c^p R\ge\frac1{180N}-(1000N)^{-p}.
 \tag{6}
\]
This follows because every entry of \(P^2\) is at least \(1/9\), hence those of \(P^p\) also for \(p\ge2\), the entries of \(F^p\) are at least \(1/(20N)\), and \(|U_{ab}|\le1\). Matrix powers preserve these minimum-entry bounds by stochastic averaging.

The exact all-order classical theorem [2, §5, Lemmas 1–2] is
\[
 \operatorname{rank}_+(M)\le r\quad\Longleftrightarrow\quad
 \exists T\text{ real doubly stochastic}:T^p=Q .
 \tag{7}
\]
In the reverse direction of that theorem one handles all real roots, using the simple nonzero spectral modes and, for even \(p\), a nonnegative near-permutation spectator-sign rigidity argument. No restriction on the support, rank or spectral branch of \(T\) is necessary. The **forward direction** supplies the explicit witness
\[
 T=P\otimes F+U\otimes c B
 \tag{8}
\]
in every yes-instance. It is doubly stochastic, and, because \(P_{aa}\ge1/3\) for the three flag indices \(a\), its diagonal entries satisfy the stronger uniform estimate
\[
 T_{ii}\ge \frac1{60N}-cR=\frac1{60N}-\frac1{1000N}.
 \tag{9}
\]
All dimensions and rational target bits are polynomially bounded in the source instance size for fixed \(p\). The exact underlying proof is preserved in [2] and is a necessary cited dependency for this companion, not a new unreviewed lemma. We now lift this theorem to the full matrix algebra.

## 3. Diagonal/coherence lift and its Choi matrix

For any real \(d\times d\) matrix \(S\) and real number \(\eta\), define a complex-linear map on \(\mathcal L(\mathbb C^d)\) by specifying the matrix-unit actions
\[
 \Lambda_{S,\eta}(E_{ii})=\sum_{j=1}^d S_{ij}E_{jj},
 \qquad
 \Lambda_{S,\eta}(E_{ij})=\eta E_{ij}\quad(i\ne j).
 \tag{10}
\]
This uses row-stochastic orientation: on diagonal column vectors its representing matrix is \(S^{\mathsf T}\). The composition power has the straightforward exact identity
\[
 (\Lambda_{S,\eta})^p=\Lambda_{S^p,\eta^p}.
 \tag{11}
\]
Indeed the diagonal and off-diagonal matrix spaces are invariant; their restrictions are respectively \(S^{\mathsf T}\) and the scalar \(\eta\). The formula for the diagonal power uses \((S^{\mathsf T})^p=(S^p)^{\mathsf T}\).

If \(S\) is doubly stochastic, the map (10) is trace preserving and unital: these conditions reduce on \(E_{ii}\) to row sums and on \(\sum_iE_{ii}\) to column sums, while off-diagonal matrix units have trace zero. Complete positivity requires a further simple bound. By (1) the Choi matrix of (10) is
\[
 J(\Lambda_{S,\eta})
 =\sum_{i,j}S_{ij}|ij\rangle\langle ij|
    +\eta\sum_{i\ne j}|ii\rangle\langle jj| .
 \tag{12}
\]
In the orthogonal decomposition of \(\mathbb C^d\otimes\mathbb C^d\) into the span of \(|ii\rangle\) and the span of \(|ij\rangle\) for \(i\ne j\), the second space has the diagonal operator with entries \(S_{ij}\) for \(i\ne j\). The first space carries the \(d\times d\) block
\[
 \operatorname{diag}(S_{11}-\eta,\ldots,S_{dd}-\eta)+\eta J_d .
 \tag{13}
\]
Hence if \(S\ge0\) entrywise, \(\eta\ge0\), and \(S_{ii}\ge\eta\) for all \(i\), the Choi matrix is PSD. If \(S_{ij}>0\) for \(i\ne j\) and \(S_{ii}>\eta\) for every \(i\), the Choi matrix is positive definite. These assertions follow by a direct sum of a nonnegative diagonal matrix and the positive semidefinite matrix \(\eta J_d\), with strict diagonal positivity giving strict definiteness. The argument does not assume \(S\) self-adjoint or its eigenvalues positive.

Choose the positive rational scalar
\[
 \delta=1/(1000N)
 \tag{14}
\]
and define the quantum target
\[
 \Phi=\Lambda_{Q,\delta^p},
 \qquad Q\text{ from (5)},\quad d=3N .
 \tag{15}
\]
This target is rational in the explicit matrix-unit basis and its Choi matrix is rational. For fixed \(p\) its dimensions and entries have polynomial bit lengths in the source instance; the dense \(d^2\times d^2\) superoperator or Choi list has polynomial size. No decomposition of \(Q\) or extraction of any real root is needed to compute it.

By (6) every entry of \(Q\) is at least \(1/(180N)-\delta^p\), which is strictly larger than \(\delta^p\) for \(N\ge1,p\ge2\), because \(2(1000N)^{-p}<1/(180N)\). As \(Q\) is doubly stochastic, the target \(\Phi\) is a unital CPTP map with positive definite Choi matrix by (12)–(13). This property holds for both source yes- and no-instances. The superoperator itself is singular because its diagonal restriction \(Q^{\mathsf T}\) is singular.

## 4. Equivalence of divisibility, including unrestricted coherent roots

The forward implication is direct using (7)–(9). If \(\operatorname{rank}_+(M)\le r\), choose the doubly stochastic root \(T\) of (8). By (9),
\(T_{ii}\ge1/(60N)-1/(1000N)>\delta\) for each diagonal entry. Therefore
\[
 \Psi=\Lambda_{T,\delta}
\]
is CPTP and unital by (12)–(13), and (11) yields \(\Psi^p=\Lambda_{Q,\delta^p}=\Phi\). We do not need the Choi matrix of this chosen root to be positive definite or separable.

Conversely suppose that \(\Psi\) is any CPTP map on the same \(d\)-dimensional system with \(\Psi^p=\Phi\); no unitality, diagonal-preservation, covariance, or coherence-preservation promise is made for \(\Psi\). Then
\[
 \Phi\Psi=\Psi^p\Psi=\Psi\Psi^p=\Psi\Phi .
 \tag{16}
\]
The target \(\Phi\) has invariant subspaces of diagonal matrices \(\mathcal D\) and off-diagonal matrices \(\mathcal O\). On \(\mathcal D\) its superoperator is \(Q^{\mathsf T}\), with the spectrum specified in §2; on \(\mathcal O\) it is \(\delta^p\) times the identity. In particular \(\delta^p>0\) is separated from the entire diagonal spectrum: it is distinct from zero and
\[
 \delta^p < (31/50)^p ,
\]
which is the lower bound for the nonzero diagonal eigenvalues. Thus \(\mathcal D\) is exactly the sum of all generalized eigenspaces of \(\Phi\) associated with eigenvalues other than \(\delta^p\). The generalized-zero sector belongs wholly to \(\mathcal D\); this avoids the extraneous zero-eigenspace mixing of a completely dephased classical embedding. The equality of that sum to \(\mathcal D\) follows from the invariant direct sum and the disjoint spectra, including the nontrivial nilpotent part of \(Q^{\mathsf T}\). For any eigenvalue \(\lambda\) and any positive integer \(j\), commutation (16) gives preservation of \(\ker(\Phi-\lambda I)^j\) by \(\Psi\). It follows that \(\Psi\) preserves \(\mathcal D\), even though it is an arbitrary coherent root on the full algebra. (It also preserves \(\mathcal O\), but we need no control of that restriction.)

Moreover the eigenspace for the eigenvalue \(1\) of \(\Phi\) is exactly the complex line \(\mathbb C I_d\): \(Q^{\mathsf T}\) is doubly stochastic with simple eigenvalue one by §2, and \(\delta^p<1\) on the off-diagonal space. Since \(\Phi(I_d)=I_d\), commutation implies \(\Phi(\Psi(I_d))=\Psi(I_d)\), hence \(\Psi(I_d)=a I_d\) for a scalar \(a\). Trace preservation implies \(a d=d\), so \(a=1\). Thus **every CPTP root is automatically unital**.

For each \(i\) write \(\Psi(E_{ii})=\sum_j T_{ij}E_{jj}\), which is possible because \(\Psi\) preserves \(\mathcal D\). Complete positivity in particular implies positivity of \(\Psi(E_{ii})\), so these \(T_{ij}\) are real and nonnegative. Trace preservation gives each row sum one, and \(\Psi(I_d)=I_d\) gives each column sum one. Therefore \(T\) is doubly stochastic. The equality \(\Psi^p=\Phi\) on \(\mathcal D\) gives exactly \(T^p=Q\), with the row/column orientation made explicit in (10)–(11). By (7) the original nonnegative rank is at most \(r\). This establishes the equivalence for arbitrary CPTP roots as well as unital ones. It is not a claim that the quantum root as a whole must be of form (10); there is no need to classify its action on off-diagonal operators.

The nonnegative rank problem is \(\exists\mathbb R\)-complete by [3]. Thus this polynomial reduction, together with the membership proof, proves all fixed orders including \(p=2\). For binary-variable \(p\), hardness follows by restricting to \(p=2\) while membership was justified by repeated squaring. The source's original NP-hardness is credited, and no unconditional class separation follows from this exact result.

## 5. Explicit entanglement-breaking target property

We now show the target (15) is entanglement breaking, strengthening the input restriction without changing the proof of divisibility. We use Horodecki–Shor–Ruskai's characterization [4, Theorem 4]: a CPTP map is entanglement breaking iff its normalized Choi state is separable across the input/output bipartition. Equivalently its unnormalized Choi operator is a nonnegative finite sum of product positive semidefinite matrices. We provide such a sum explicitly.

Write \(\gamma=\delta^p\). For each pair \(i<j\) and \(z\in\{1,i,-1,-i\}\) (here the imaginary unit in the four phase choices is written \(i=\sqrt{-1}\), distinct from the index \(i\) of the pair), form the unnormalized product vector
\[
 w_z=(|i\rangle+z|j\rangle)\otimes(|i\rangle+\bar z|j\rangle)
       =|ii\rangle+\bar z|ij\rangle+z|ji\rangle+|jj\rangle .
\]
It is convenient to distinguish the phase symbol from the index by writing the average as
\[
 H_{ij}=\frac14\sum_{z\in\{1,\sqrt{-1},-1,-\sqrt{-1}\}} w_z w_z^*
      = (|ii\rangle+|jj\rangle)(\langle ii|+\langle jj|)
          +|ij\rangle\langle ij|+|ji\rangle\langle ji|.
 \tag{17}
\]
To verify the last equality, the phase exponents of the four displayed coefficients of \(w_z\) are \(0,-1,1,0\). Products of unequal phases contain exponents \(\pm1\) or \(\pm2\), whose averages over the four phases are zero. The exponent-zero cross terms between \(|ii\rangle\) and \(|jj\rangle\) survive, along with all four diagonals. Each summand on the left is a positive product operator, so \(H_{ij}\) is separable. Its expansion on the right is an equality of operators, not an assertion that its first correlated summand alone is separable.

Summing \(\gamma H_{ij}\) over all unordered pairs produces exactly the off-diagonal Choi terms \(\gamma\sum_{i\ne j}|ii\rangle\langle jj|\) of (12). It also spends \((d-1)\gamma\) on each \(|ii\rangle\langle ii|\), and \(\gamma\) on each \(|ij\rangle\langle ij|\) for \(i\ne j\). Therefore
\[
 \begin{split}
 J(\Phi)={}&\sum_{i<j}\gamma H_{ij}
  +\sum_i\bigl(Q_{ii}-(d-1)\gamma\bigr)|ii\rangle\langle ii|\\
 &\qquad+\sum_{i\ne j}(Q_{ij}-\gamma)|ij\rangle\langle ij| .
 \end{split}
 \tag{18}
\]
All the residual diagonal terms are nonnegative, in fact strictly positive. Indeed \(d=3N\), \(p\ge2\), and (6), (14) give
\[
 \min_{i,j}Q_{ij}\ge 1/(180N)-\gamma > (d-1)\gamma .
 \tag{19}
\]
The strict inequality uses \(d\gamma\le 3N(1000N)^{-2}=3/(10^6N)<1/(180N)\). Each residual diagonal basis projector in (18) is itself a product-state operator. Thus (18) is an explicit separable decomposition of the Choi operator, including all off-diagonal terms and all dimensions. Its trace is \(d\) as required for the already verified trace-preserving channel. By [4], \(\Phi\) is entanglement breaking. Formula (18) does not make \(\Psi\) entanglement breaking, nor is such a condition assumed or required in the theorem. This input property further distinguishes the result from an assertion about arbitrary EB-root channels.

## 6. Prior work, contribution, and exact scope

Bausch–Cubitt [1, Theorem 2] prove NP-hardness of CPTP square-root existence; Lemma 23 and Corollary 24 use the classical-diagonal embedding for a supplied candidate family of stochastic matrices. Their Corollary 27 also establishes the prior doubly stochastic square-root NP-hardness from the orthogonal flag construction. Those results are credited. Our exact classical ingredient [2] upgrades the unrestricted doubly stochastic decision to \(\exists\mathbb R\)-completeness in all fixed orders, with explicit entry bounds and separated simple nonzero spectrum. The additional coherent lift in (10)–(16) uses nonzero off-diagonal eigenvalue, rather than setting all coherence dynamics to zero. This separates the diagonal generalized eigenspaces from the off-diagonal sector without sacrificing positive definite Choi or entanglement-breaking input properties. In fact the prior completely dephased classical embedding of a strictly positive stochastic matrix already has a positive definite diagonal Choi matrix and is entanglement breaking (see [1, Lemma 23]); positive Choi alone is not new. The point of the nonzero coherence eigenvalue is the unrestricted coherent-root separation of generalized-zero modes, which the dephased embedding does not automatically ensure. In particular the arbitrary CPTP reverse is justified by actual spectral subspace invariance, not by assuming all quantum roots of a classical channel are classical. The strict Choi positivity and EB property are exact input guarantees from (12)–(19).

The earlier separate quantum divisibility companion based on complex PSD rank and common Kraus-word kernels [5] already provides all-fixed-order exact CPTP root hardness on entanglement-breaking inputs, but via a different pure absorbing reset construction, not unital or positive definite Choi. We do not claim first unrestricted CPTP or first EB-input hardness. The new result makes the target simultaneously unital, positive definite in Choi, and EB, and proves every CPTP root unital. It uses the all-order doubly stochastic theorem instead of PSD rank. This is a strengthening in the same divisibility research program, not a separate claim to the original 2016 problem.

The simpler quantum lift in §3 and unrestricted unital reverse was independently proposed by the Taranenko3 research lane; that contribution is credited, including the explicit block Choi criterion and the simple fixed-line argument. The present manuscript incorporates that route rather than a separate operator-valued extension of the spectator-sign method. The explicit four-phase separable decomposition in §5 is included as a proved additional property of the input. The all-order matrix theorem [2] has independent internal mathematical reviews. The exact present lift and EB proof passed two fresh independent direct mathematical audits: the Director audit (3,234 bytes), and Taranenko2's cold audit (7,816 bytes, SHA-256 `45a2ded2926b54b4b3307f1915b5e4396a13ba11f919c0d78f32aacbd28d58e9`). The credited contributor Taranenko3 also provided a separate corroboration (6,630 bytes, SHA-256 `5c8cfefc6d66f0ff71035c4157073eee1614472544868c4568be955c863d7ca8`), recorded as collaborator review rather than a third fresh independent audit. These reviews verified generalized spectral separation, automatic unitality, exact doubly stochastic restriction, Choi positivity margins, the four-phase separable decomposition and the polynomial-bit membership formulation.

Bausch–Cubitt's Lemma 21 exact unrestricted NP membership argument does not supply a general polynomial-bit representation theorem for real roots. The exact language studied here has arbitrary complex witnesses and is \(\exists\mathbb R\)-complete; any unconditional NP membership would imply the currently open equality \(\mathrm{NP}=\exists\mathbb R\). There is no claimed failure of the earlier NP-hardness claim, no unconditional NP-versus-ETR separation, and no claim about the complexity of testing a given root or a supplied finite family. The target superoperator in (15) is singular; its Choi matrix, a different matrix representing complete positivity, is strictly positive definite. We do not claim hardness for invertible superoperators, non-derogatory inputs, EB roots, approximate promise-gap roots, or continuous-time divisibility. All quantum maps here are explicitly given finite-dimensional maps; the result is not a practical device claim.

## 7. Prior search and references

Primary Bausch–Cubitt arXiv:1411.7380v2, Theorem 2, Lemma 23, Corollaries 24,27 and Lemma 21 were reviewed in connection with [2,5] and compared with this lift. Direct WRS catalog (12,447 works) exact 1411.7380 yielded zero in the earlier companion gate. Supplemental "unital quantum channel divisibility" yielded only P000865 sharp spectral bounds and limits of spectral tests for **Markovian** channel divisibility; "quantum channel root positive definite Choi" yielded two unrelated P007133 quantum SWITCH and P002599 geometric fidelity; "unital CPTP divisibility existential theory reals" and "entanglement breaking channel root divisibility" each yielded zero. Direct EvidencePress release index search "unital channel divisibility" returned zero. Conventional targeted exact terms for unital CPTP root ETR, strictly positive Choi root complexity, and Bausch–Cubitt divisibility returned no exact counterpart; related EB and continuous Markovian literature is distinct. Internal research repository search for unital channel divisibility returned no hit beyond the just-completed dependent program. Prior direct Hexagon HTTP403 limitation was not circumvented. Primary entanglement-breaking/separable Choi equivalence [4, arXiv:quant-ph/0302031v2, Theorem 4, physical p4] was read directly. Priority remains provisional. This revision changes review status and clarifies attribution of the positive-Choi classical dephasing mechanism; mathematical statements, proofs and bibliography are unchanged. Neither external expert acceptance, external peer review, nor Lean formalization is asserted.

[1] J. Bausch, T. Cubitt, *The Complexity of Divisibility*, Linear Algebra and its Applications 504 (2016),64–107, DOI10.1016/j.laa.2016.03.041, https://arxiv.org/pdf/1411.7380v2, Theorem 2, Lemma 21, Lemma 23 and Corollaries 24,27. Prior NP-hardness and classical embedding.

[2] Companion research note, *Exact all-fixed-order doubly stochastic matrix divisibility is complete for the existential theory of the reals, even for strictly positive input*, reviewed v3, 29,253 UTF-8 bytes, SHA-256 2d4e8f7c68f069d3ce7c502fc653fb9a1ce6e7ac8d3ac9ca0fa8568c382461ea. Predecessor exact all-order proof v2, 28,484 bytes, SHA-256 d9e9a81d242567c14fb9e37adc88739c8bab42d18214a6c84d838a83c7b0f969, both internal audits passed. Relevant §2 exact nilpotent rank gadget, §§3–4 flag and spectator, §5 Lemmas 1–2 and all-order positive doubly stochastic root theorem. This is the exact dependency of §2 above; the proofs of quantum lifting and EB property are self-contained once that theorem is granted. The eventual companion publication should preserve its immutable proof and audit links.

[3] Y. Shitov, *A universality theorem for nonnegative matrix factorizations*, https://arxiv.org/pdf/1606.09068 , Theorem 2.

[4] M. Horodecki, P. W. Shor, M. B. Ruskai, *Entanglement Breaking Channels*, Reviews in Mathematical Physics 15 (2003),629–641, DOI10.1142/S0129055X03001709, https://arxiv.org/pdf/quant-ph/0302031v2 , Theorem 4, equivalence B)–C) in physical p4. Standard Choi separability characterization credited.

[5] Earlier companion note, *Quantum channel divisibility is complete for the existential theory of the reals, even for entanglement-breaking channels that reset in three steps*, reviewed v2, 31,525 UTF-8 bytes, SHA-256 9992e773a02eedcf18b3d7473094dcb37336074a5d59d11aaad2acd208f9767d. Unlike the present result it uses a PSD-rank/Kraus-kernel filtration and a pure absorbing state.

**End of research note.**
