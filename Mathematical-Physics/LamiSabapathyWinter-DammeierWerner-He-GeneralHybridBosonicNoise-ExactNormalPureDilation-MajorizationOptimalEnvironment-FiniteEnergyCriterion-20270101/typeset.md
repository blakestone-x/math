# Exact normal and pure Gaussian-unitary dilations of general linear bosonic channels: the optimal environment spectrum and finite-energy criterion

## Abstract

For an arbitrary finite-mode phase-space linear bosonic channel, its admissible noise multiplier is the characteristic function of a hybrid quantum–classical Weyl state: the classical variables are the radical of the symplectic defect. Earlier work by Lami, Sabapathy and Winter established strong approximability by ordinary Gaussian-unitary dilations; Dammeier and Werner give the abstract hybrid noise representation; He gives the exact mode counts for strong approximation, the exact additive-law obstruction, and bounded ancillary energy closure. We use the hybrid operator-valued probability measure to characterize exact normal Gaussian-unitary realization of **general joint quantum–classical noise**: after factoring deterministic directions, its classical marginal must be absolutely continuous. When this holds, we determine the majorization-largest environment density-operator spectrum at the minimum ordinary oscillator count, explicitly by integrating the descending eigenvalues of the hybrid operator density. It gives the simultaneous minimum of all Rényi and von Neumann entropies, and the minimum possible environment state rank at that mode count. A pure environment at the minimum is possible precisely when the conditional quantum state is pure almost everywhere; otherwise exactly one extra oscillator suffices and is necessary. We also characterize exact finite initial ancillary energy by a trace-class density's square-root Sobolev condition and weighted quantum/position moments. The result is for arbitrary normal environment states and active affine Gaussian unitaries, without an extra source of classical randomness. It neither repeats the earlier mode-count approximation theorem nor charges energy of the unitary.

## 1. Problem and precise inherited results

For finite ordinary bosonic modes, write \(W_a(u)\) for the Weyl operators with
\[
W_a(u)W_a(v)=e^{-iu^{\mathsf T}\Omega_a v/2}W_a(u+v),\qquad
\Omega_a=\bigoplus_1^a J,\quad
J=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
\]
A linear bosonic channel on \(n\) modes has Heisenberg action
\[
\Phi(W_n(u))= f(u)W_n(Xu),\qquad X\in\mathbb R^{2n\times2n},
\qquad \text{(1)}
\]
where \(f\) is continuous, \(f(0)=1\), and the complete positivity condition is positive definiteness of \(f\) twisted by the skew defect
\[
\Sigma=\Omega_n-X^{\mathsf T}\Omega_n X.
\]
Specifically the kernel \(f(u_j-u_i)e^{iu_i^{\mathsf T}\Sigma u_j/2}\) is positive semidefinite on every finite list [1, Lemma 3]. We consider only actual channels of this kind.

An ordinary Gaussian-unitary dilation uses a normal density operator \(\sigma\) on \(m\) ancillary oscillators, independent of the input, one affine Gaussian unitary, and discards the ancillary output. It is characterized by
\[
f(u)=e^{ib(u)}\operatorname{tr}\big(\sigma W_m(Bu)\big),\qquad
B^{\mathsf T}\Omega_m B=\Sigma,
\qquad \text{(2)}
\]
with real \(B\) and real linear \(b\) [1, Eq. (22)–(23)], since the signal block \(X\) is fixed by (1). The symplectic identity suffices: the block column \(\binom X B\) pulls back the joint form to \(\Omega_n\), and therefore gives an injective nondegenerate symplectic embedding whose complement supplies the remaining columns of a square symplectic transformation. We may append a free output displacement for \(b\).

The following antecedents are important.
- Lami, Sabapathy and Winter [1] prove that these linear bosonic channels are strongly approximable by ordinary Gaussian-unitary dilations and give an exact nondilatable binary displacement example. They ask in Sec. IV about ancillary energy and optimized resources.
- Dammeier and Werner [2] give a rigorous hybrid state/noise correspondence for quasifree maps, with states over a degenerate Weyl system, normal quantum conditionals and a classical center. Their hybrid environment is not required to consist of ordinary oscillator modes in an independent normal state.
- He [3, Theorem 1] proves the exact additive-law characterization by absolute continuity on the smallest affine support. [3, Theorem 2] gives the exact minimal fixed- and varying-hardware mode counts in strong approximation of general linear bosonic channels and [3, Theorem 3] gives same-budget energy closure and attainment. Its Appendix A gives the required hybrid conditional-state and reduced deterministic-subspace construction. These results, including the general hybrid representation itself, are explicitly prior.
- The Gaussian-input-environment mode-count and the Gaussian Williamson-spectrum resource problems address a more restricted class of ancilla states [4,5]. The present environment states need not be Gaussian; their density-operator spectra are not their Williamson spectra.

Our results concern exact realization of **general joint quantum–classical noise** by ordinary modes, its exact minimal-mode state spectrum and purity resources, and the analytic criterion for finite initial energy. No claim of newly settling the discrete-noise conjecture or the approximation mode-count theorem is made. We use the classical ingredients of [2,3] directly and supply the additional ordinary-mode realization and optimal-spectrum arguments.

## 2. Canonical reduced noise data

Put \(\mathcal R=\ker\Sigma\), and \(\operatorname{rank}\Sigma=2q\). Define
\[
\mathcal N=\{v:\ |f(tv)|=1\ \text{for every }t\in\mathbb R\}.
\qquad \text{(3)}
\]
This is the deterministic noise subspace. It is a real linear subspace contained in \(\mathcal R\), and on it the noise is a linear deterministic character. For clarity we recall why and the exact operator-density representation.

The twisted positive kernel gives the cyclic GNS representation \(U(u)\) of the Weyl relations with skew form \(\Sigma\), with cyclic unit vector \(\xi\) and \(\langle\xi,U(u)\xi\rangle=f(u)\). It is regular because continuity of \(f\) and the Weyl multiplier gives strong continuity on the linear span of the translates of the cyclic vector, and the operators are unitary. It is separable since a countable dense collection of labels approximates those translates. If \(v\in\mathcal N\), then \(U(tv)\xi\) is a scalar multiple of \(\xi\) for every \(t\): the expectation of a unitary on a unit vector has modulus one only in the equality case of Cauchy–Schwarz. The Weyl commutation relations then imply
\[
f(u)=e^{it\Sigma(v,u)}f(u)
\]
for each \(t\), up to the immaterial sign convention. Since \(f\ne0\) on a neighborhood of zero, this forces \(\Sigma(v,u)=0\) for every \(u\), so \(v\in\mathcal R\).

Choose a complementary nondegenerate subspace to \(\mathcal R\) and Darboux coordinates \(u\in\mathbb R^{2q}\) on it; the radical is an ordinary additive group commuting with all these labels. By the finite regular Stone–von Neumann representation with multiplicity, the nondegenerate Weyl system acts on \(\mathcal H_q\otimes\mathcal K\) as \(W_q(u)\otimes I\), and the commuting radical representation acts on \(\mathcal K\) with a joint spectral projection measure \(M\) on the dual of \(\mathcal R\). This is exactly the hybrid disintegration in [2,3]. The positive trace-class-valued measure on \(\mathcal H_q\) is obtained by taking the partial trace of the cyclic vector density projected onto the radical spectral set:
\[
\mathcal T(S)=
\operatorname{tr}_{\mathcal K}
\left[(I\otimes M(S))|\xi\rangle\langle\xi|(I\otimes M(S))\right].
\qquad \text{(4)}
\]
It is countably additive in trace norm (orthogonal spectral sets have additive positive partial traces), and \(\mu(S)=\operatorname{tr}\mathcal T(S)\) is a probability measure. Its joint Fourier–Weyl transform gives \(f\) in these coordinates.

On the radical, (3) says precisely that the corresponding scalar projection of this probability measure is almost surely constant. Indeed the characteristic function of a centered difference of independent copies has modulus-squared equal to one on such a line, so that difference is identically zero; the converse is immediate. This shows that \(\mathcal N\) is a subspace and that the radical law is deterministic in all its directions simultaneously (use a finite basis). Factor their linear character and choose a complement to \(\mathcal N\) within \(\mathcal R\). Its dimension is \(c=\dim\mathcal R-\dim\mathcal N\). We obtain the reduced representation
\[
f(\zeta)
=e^{ib_0(\zeta)}
\int_{\mathbb R^c} e^{iv(\zeta)\cdot x}\,
\operatorname{tr}\big(\mathcal T(dx)\,W_q(u(\zeta))\big).
\qquad \text{(5)}
\]
Here \(u(\zeta)\in\mathbb R^{2q}\), \(v(\zeta)\in\mathbb R^c\) together form a surjective real linear map with kernel \(\mathcal N\); \(b_0\) is a real linear extension of the deterministic character. In these coordinates the restricted symplectic defect is \(\Omega_q\) on \(u\) and zero on \(v\). The reduced classical law \(\mu=\operatorname{tr}\mathcal T\) has full affine support in \(\mathbb R^c\), by definition of the deterministic subspace. The case \(c=0\) is the one-point probability space, with no classical coordinate. The case \(q=0\) has \(\mathcal H_q=\mathbb C\).

Uniqueness of (4) or (5) in the chosen splitting follows from uniqueness of ordinary Fourier transforms of finite measures and of characteristic functions of trace-class quantum operators. For example for every fixed \(u\), the finite scalar measure \(\operatorname{tr}(\mathcal T(dx)W_q(u))\) is determined by its classical Fourier transform. Hence for every Borel \(S\), the characteristic of the operator \(\mathcal T(S)\) is determined, and therefore the measure is determined.

We will use density fields of \(\mathcal T\). If \(\mu\ll dx\), then \(\mathcal T(dx)=T(x)\,dx\) for a measurable positive trace-class field with \(\int\operatorname{tr}T(x)dx=1\). This is the ordinary Lebesgue density version of the conditional-state representation in [2,3]. A direct justification is to take Radon–Nikodym derivatives of its scalar matrix elements in a countable orthonormal basis, all absolutely continuous because \(\mathcal T(S)\ge0\) and its trace is \(\mu(S)\). Outside a common null set, finite rational test vectors make all finite matrix compressions positive; the diagonal sum is the finite scalar density \(p=d\mu/dx\) almost everywhere, by monotone convergence. The finite matrices define a positive operator of norm bounded by their diagonal trace sum and hence a positive trace-class operator with trace \(p\). Its finite sections converge in trace norm and are measurable, so the field is trace-norm measurable and Bochner integrable. Integrating its matrix elements recovers the original measure. In the zero-dimensional classical case this means a single density operator \(T\).

These data and the deterministic quotient are inherited from the hybrid formalism. The new exact realization and optimization below use them in ordinary oscillator Hilbert spaces.

## 3. Exact normal realization and canonical minimal hardware

Let
\[
m_0=q+c.
\]
This is the minimal fixed-hardware strong-approximation count of [3, Theorem 2]. We prove an exact realization characterization for the arbitrary joint hybrid noise, not only additive noise.

**Theorem 1 (exact normal realization).** A channel (1) admits an exact ordinary Gaussian-unitary dilation with a normal finite-mode state if and only if the reduced classical marginal \(\mu\) in (5) is absolutely continuous on \(\mathbb R^c\). The condition is vacuous for \(c=0\). When it holds, exactly \(m_0\) modes are necessary and sufficient. Up to a Gaussian unitary and displacement on the ancillary state, every minimal-mode realization is a state on
\[
\mathcal H_q\otimes L^2(\mathbb R^c)
\qquad \text{(6)}
\]
whose hybrid noise restriction is the prescribed operator density \(T(x)\) under the joint quantum Weyl operators \(W_q(u)\) and commuting multipliers \(e^{iv\cdot Q}\).

### Necessity and normal form

For any exact realization (2), the quantum characteristic modulus property [1, Lemma 10] says that \(|\operatorname{tr}(\sigma W_m(w))|<1\) whenever \(w\ne0\). It follows from (2) and (3) that
\[
\ker B=\mathcal N.
\qquad \text{(7)}
\]
Indeed \(Bv=0\) gives modulus one on the entire line, and if that modulus is one for all \(t\), using \(t=1\) gives \(Bv=0\). The active subspace \(W=\operatorname{ran}B\) thus has dimension \(2q+c\). Its restricted symplectic form has rank \(2q\), because \(B\) is surjective onto \(W\) and its pullback is \(\Sigma\). Its radical has dimension \(c\). In the \(2m\)-dimensional ancillary symplectic space, \(\dim W^\Omega=2m-(2q+c)\), which contains that radical. This gives \(m\ge q+c\); it is the same lower-bound mechanism already used for fixed hardware in [3].

Choose the standard active embedding \(B_0\) on the \(m_0\) modes in (6): map \(u\) to the full \(q\)-mode Weyl labels, and \(v\) injectively into \(c\) commuting position-measurement labels of another \(c\) modes. This has the prescribed skew Gram and kernel \(\mathcal N\). For any other \(B\) on \(m\ge m_0\) modes satisfying (7), the correspondence \(B\zeta\mapsto B_0\zeta\) is a well-defined linear isometry of the restricted skew forms, where \(B_0\) is embedded with zero labels on the remaining modes. It extends to a real symplectic transformation on the full ancillary label space. Here is a basis construction for the extension: choose a symplectic basis of the nondegenerate part of each active space, then a basis of its radical. In the symplectic orthogonal complement of the nondegenerate part, choose symplectic dual partners to the radical basis and adjust their mutual pairings to zero by additions of radical vectors. These radical and partner vectors make a nondegenerate block; complete both complements by symplectic bases. Map these adapted bases to one another, giving the desired full transform. The two active embeddings are matched exactly. This is the usual symplectic extension of an isometry on a possibly degenerate subspace.

Implementing this transformation by a Gaussian unitary changes the ancillary state by unitary equivalence. The phase in (2) agrees with the fixed \(b_0\) on \(\mathcal N\), modulo the same continuous character, so the difference of phases is a linear functional on the active quotient. It is implemented by an arbitrary ancillary Weyl displacement, because the full ancillary symplectic form is nondegenerate and any linear functional on the active subspace extends linearly to the whole space. We may thus remove the phase discrepancy by another unitary conjugation on the ancillary state, leaving the chosen \(b_0\). Any unused spectator modes can be traced out, as their labels are zero in the active embedding.

In this canonical form the hybrid data are the joint quantum Weyl state of the first \(q\) modes and the position probability of the next \(c\) modes. For any normal density \(\sigma=\sum_j s_j|\psi_j\rangle\langle\psi_j|\) on (6), with \(\psi_j\) Hilbert-valued wavefunctions of \(x\in\mathbb R^c\) and \(s_j\ge0,\sum_j s_j=1\), its hybrid operator measure is absolutely continuous:
\[
T_\sigma(x)=\sum_j s_j|\psi_j(x)\rangle\langle\psi_j(x)|.
\qquad \text{(8)}
\]
The series converges in trace norm almost everywhere because \(\int\sum_j s_j\|\psi_j(x)\|^2dx=1\). Its trace is the position density. Indeed the expectation of \(W_q(u)\otimes e^{iv\cdot Q}\) is exactly the integral of \(e^{iv\cdot x}\operatorname{tr}(T_\sigma(x)W_q(u))\). By uniqueness in Section 2, this must be the given operator measure, so its classical trace is absolutely continuous. This necessity holds with arbitrarily many extra modes and without assumptions on energy.

### Sufficiency

If the reduced \(\mu\ll dx\), let \(T(x)\) be its positive operator density. Fix a countable orthonormal basis \((e_j)\) of \(\mathcal H_q\) and define
\[
\phi_j(x)=T(x)^{1/2}e_j,\qquad
\sigma=\sum_j|\phi_j\rangle\langle\phi_j|
\quad\text{on }\mathcal H_q\otimes L^2(\mathbb R^c).
\qquad \text{(9)}
\]
The square-root field is measurable, for example by operator-norm continuity of the positive square root on bounded sets and trace-norm measurability of \(T\). The vectors belong to the Hilbert space because
\(\sum_j\|\phi_j\|_{L^2}^2=\int\operatorname{tr}T(x)dx=1\). Thus the series in (9) converges in trace norm to a normal state. Pointwise its operator density is \(T(x)^{1/2}(\sum_j|e_j\rangle\langle e_j|)T(x)^{1/2}=T(x)\), with trace-norm convergence of the positive sum. Using the canonical \(B_0\), the phase \(b_0\) and symplectic completion from (2) realizes the channel exactly. This uses \(m_0=q+c\) modes. The same construction when \(c=0\) is just the ordinary noise state. The deterministic zero-mode case is a Gaussian symplectic channel with displacement and trivial ancillary state. The theorem follows.

This theorem is the general joint-noise extension of the additive-law characterization in [3, Theorem 1]. Explicit mode optimality for fixed-hardware approximation itself is already prior; exact normal realizability is the additional assertion here.

## 4. Exact environment spectrum majorization at the minimum mode count

Suppose Theorem 1's exact-realizability condition holds. At each \(x\), let
\[
\lambda_1(x)\ge\lambda_2(x)\ge\cdots\ge0
\]
be the decreasing eigenvalues of the positive trace-class operator \(T(x)\), repeated with multiplicity and padded with zeros as needed. Define
\[
w_j=\int_{\mathbb R^c}\lambda_j(x)\,dx.
\qquad \text{(10)}
\]
These form a decreasing probability sequence because their sum is \(\int\operatorname{tr}T=1\). They are measurable by the operator min-max characterization (ordered eigenvalues are continuous in operator norm, and \(T\) is trace-norm measurable).

**Theorem 2 (majorization-optimal spectrum).** The probability sequence \(w=(w_j)\) in (10) is the spectrum of a normal exact ancillary state at the minimum mode count \(m_0=q+c\). Moreover it majorizes the spectrum of every normal exact ancillary state with that mode count. Explicitly, if \(s_1\ge s_2\ge\cdots\) are the eigenvalues of any such state, then
\[
\sum_{j=1}^r s_j\le\sum_{j=1}^r w_j
\quad\text{for every positive integer }r,\qquad
\sum_j s_j=\sum_jw_j=1.
\qquad \text{(11)}
\]
In particular the minimum von Neumann entropy is
\[
S_{\min}^{(m_0)}=-\sum_j w_j\log w_j
\qquad \text{(12)}
\]
with possible value \(+\infty\), and all positive-order Rényi entropies, minimum operator rank, maximal purity and maximal largest state eigenvalue attain their respective optima on the same realizing state.

### Majorization bound

By the canonical normal form in Theorem 1, any minimal-mode ancillary state is unitarily equivalent to a state on (6) with operator density (8); the symplectic and displacement adjustments preserve its spectrum. Take the spectral decomposition ordered by its eigenvalues \(s_j\). For each \(r\), the positive finite-rank operator field
\[
T_r(x)=\sum_{j=1}^r s_j|\psi_j(x)\rangle\langle\psi_j(x)|
\]
has rank at most \(r\) and satisfies \(0\le T_r(x)\le T(x)\) almost everywhere. Let \(P_r(x)\) denote the orthogonal projection onto its range, with rank at most \(r\). Then
\[
\operatorname{tr} T_r(x)=\operatorname{tr}(P_r(x)T_r(x))
\le\operatorname{tr}(P_r(x) T(x))
\le\sum_{j=1}^r\lambda_j(x),
\]
the last inequality being the Ky Fan variational characterization of the sum of the largest \(r\) eigenvalues. Integrating, the normalized global eigenfunctions \(\|\psi_j\|_{L^2}=1\) give \(\int\operatorname{tr}T_r=\sum_{j=1}^r s_j\), proving (11).

### Attainment by measurable eigenvectors

We construct an exact state of spectrum \(w\), not merely a bound.

Choose a fixed countable basis of \(\mathcal H_q\). On the set \(\lambda_j(x)>0\), the spectral projection onto the corresponding eigenvalue is a strongly measurable operator field; one explicit formula is the pointwise strong limit of
\(\exp(-l(T(x)-\lambda_j(x)I)^2)\) as integers \(l\to\infty\). The scalar functions converge to the indicator of that eigenspace by the spectral theorem, and measurability holds at every finite \(l\) from the operator-valued continuous functional calculus on bounded sets. Recursively subtract the projections onto the previously chosen eigenvectors belonging to the same eigenvalue; the remaining projection has positive rank whenever another occurrence of that eigenvalue is required. Select the first fixed basis vector whose image under it is nonzero and normalize that projection. The first index is a measurable countable choice, and its normalized vector is measurable. This recursively gives measurable orthonormal eigenvectors \(v_j(x)\) for all positive eigenvalues, including degeneracies. At zero eigenvalues no vector needs to be chosen: set the corresponding weighted vector to zero.

Define the Hilbert-valued wavefunctions
\[
\psi_j(x)=\sqrt{\lambda_j(x)}\,v_j(x)
\]
on the positive-eigenvalue set and zero elsewhere. They belong to (6) because their squared norms integrate to \(w_j\). They are mutually orthogonal in that Hilbert space, since they are orthogonal pointwise wherever both are nonzero. Therefore
\[
\sigma_*=\sum_j|\psi_j\rangle\langle\psi_j|
\qquad \text{(13)}
\]
is a normal state with trace one and nonzero eigenvalues precisely the nonzero \(w_j\), repeated according to the original labeling. Its operator density is \(T(x)\) by the pointwise spectral decomposition. It is an exact realization via \(B_0\), as required.

### Entropy and rank consequences

For countable probability sequences the majorization (11) implies
\(\sum_j(s_j-t)_+\le\sum_j(w_j-t)_+\) for all \(0<t<1\): each sum is the supremum of the partial ordered sums minus the corresponding multiple of \(t\). Equivalently \(\sum_j\min(s_j,t)\ge\sum_j\min(w_j,t)\). Since
\[
\int_0^1 \frac{\min(x,t)}{t}\,dt=x-x\log x\qquad(0\le x\le1),
\]
Tonelli's theorem gives \(S(s)\ge S(w)\) even when an entropy is infinite. For Rényi order \(a>1\) integrate the hinge inequality against \(a(a-1)t^{a-2}\); this gives \(\sum_j s_j^a\le\sum_j w_j^a\), hence the required entropy direction. For \(0<a<1\) use instead
\[
x^a=a(1-a)\int_0^1\min(x,t)t^{a-2}\,dt+a x,
\]
obtaining \(\sum_j s_j^a\ge\sum_j w_j^a\) and again the entropy inequality. The infinite-order entropy follows from \(s_1\le w_1\). Thus all these entropies are simultaneously minimized by (13). Maximal purity follows from the order-two case, and maximal largest state eigenvalue from the infinite-order case. If \(s\) has rank at most \(r\), (11) forces \(\sum_{j\le r} w_j=1\), so \(w\) has rank at most \(r\). The minimum possible environment rank is consequently
\[
\#\{j:w_j>0\}=\operatorname*{ess\,sup}_{x:p(x)>0}\operatorname{rank}T(x),
\qquad \text{(14)}
\]
allowing infinity. The equality follows because the \(j\)-th ordered eigenvalue has positive integral precisely when it is positive on a set of positive measure. This proves Theorem 2.

Although (10) uses a fixed reduced hybrid coordinate splitting, its resulting probability sequence is intrinsic for the present optimization: we have proved that it is an attainable majorization-largest spectrum for all minimum-mode realizations, independently of the canonical comparison used. Any other splitting gives the same unique largest decreasing probability sequence.

## 5. Exact pure-mode count and entropy with extra modes

As a direct consequence:

**Corollary 1 (pure-environment mode count).** If the exact normal criterion of Theorem 1 holds, the minimum number of ordinary ancillary modes for a **pure normal** environment is
\[
m_{\rm pure}=
\begin{cases}
q+c,&\operatorname{rank}T(x)=1\ \text{for almost every }x\text{ with }p(x)>0,\\
q+c+1,&\text{otherwise}.
\end{cases}
\qquad \text{(15)}
\]
No normal pure realization is possible when the criterion fails. For an exactly realizable channel, at any allowed mode count \(m\ge m_0+1\) the minimum environment von Neumann and all positive-order Rényi entropies are zero. No additional requirement of Gaussianity or finite energy of the pure state is imposed in (15).

Indeed at the normal minimum \(m_0\), a pure environment has ordered spectrum \((1,0,\ldots)\). By Theorem 2 this is possible precisely when \(w_1=1\), i.e. when every nonzero \(T(x)\) is rank one almost everywhere. The construction (13) is then already pure. If not, no minimal-mode pure environment exists. But any normal state \(\sigma\) on the minimum-mode environment can be purified using just **one** further oscillator: a single oscillator Hilbert space is separable infinite dimensional and can hold an orthonormal label for every nonzero eigenstate of \(\sigma\). Explicitly on \(\mathcal H_{\rm old}\otimes\mathcal H_1\) use \(\sum_j\sqrt{s_j}\,\psi_j\otimes e_j\), which is a normalized vector with reduced density \(\sigma\). The extra Weyl column is zero, so it is an unused purification partner and does not change the channel. One extra mode is necessary if the minimum is impossible. More extra modes can be vacuum spectators. This proves the claims.

The one-extra-mode result relies on unrestricted normal non-Gaussian environments. It does not contradict the different Gaussian pure-mode counts of [4,5], where the Gaussian nature of the purification is itself constrained. Nor does it imply that this one-mode purification has finite mean photon number. At the minimum mode count the entropy and state-rank optima are determined by (10), not just by counting covariance Williamson eigenvalues.

## 6. Exact finite initial energy

We further characterize whether an exactly realizable channel admits an exact implementation with **finite** initial mean photon number. This is an existence criterion, not the numerical optimal energy for general hybrid noise; the additive numerical optimization is treated in [6].

Let \(H_q=\sum_{j=1}^q(Q_j^2+P_j^2)\) on \(\mathcal H_q\), with \(H_0=0\). This is a nonnegative oscillator energy comparable to photon number plus a finite constant, so its finite expectation is equivalent to finite total photon number on these fixed modes. Write \(\mathcal S_2(\mathcal H_q)\) for the Hilbert space of Hilbert–Schmidt operators. If \(c=0\), the derivative condition below is vacuous.

**Theorem 3 (finite-energy existence).** An exact Gaussian-unitary dilation with finite initial ancillary mean photon number exists if and only if:
1. The reduced classical marginal is absolutely continuous, so \(T(x)\) exists as above.
2. The two weighted moments are finite:
\[
\int |x|^2\operatorname{tr}T(x)\,dx<\infty,\qquad
\int \operatorname{tr}(H_q^{1/2}T(x)H_q^{1/2})\,dx<\infty.
\qquad \text{(16)}
\]
Here the second trace is defined by the nonnegative quadratic form, equivalently monotone finite spectral cutoffs.
3. The positive square-root field satisfies
\[
T^{1/2}\in H^1(\mathbb R^c;\mathcal S_2(\mathcal H_q)).
\qquad \text{(17)}
\]
Whenever possible, a finite-energy exact realization exists on the minimum \(q+c\) modes. We do not claim that the spectral optimizer (13) necessarily has finite energy even when (16)–(17) hold, or that the unrestricted pure-state construction of Corollary 1 necessarily has finite energy.

### Necessity

If an exact finite-energy realization exists on any finite number of modes, apply Theorem 1's symplectic and displacement normalization. Finite total quadratic energy is preserved under a finite affine symplectic transformation of the canonical quadratures, in the sense of finiteness, since each new quadrature is a finite affine linear combination of the old quadratures and its squared norm on vectors is bounded by a finite constant times the sum of their squared norms plus a constant. This argument holds on the common oscillator quadratic form domain, using the unitary action on quadratures or its spectral approximation, and hence for expectation in a normal state. Tracing out spectators cannot increase the remaining total mean photon number. We therefore have an exact finite-energy normal state on (6) with density \(T\).

Choose its spectral wavefunctions \(\psi_j(x)\) and weights \(s_j\) as in (8). Let \(\Psi(x):\ell^2\to\mathcal H_q\) be the Hilbert–Schmidt operator with columns \(\sqrt{s_j}\psi_j(x)\). Then \(T(x)=\Psi(x)\Psi(x)^*\), and
\[
\int\|\Psi(x)\|_2^2dx=1,\qquad
\int\sum_{\alpha=1}^c \|\partial_\alpha\Psi(x)\|_2^2 dx<\infty,
\qquad \text{(18)}
\]
because the second expression equals its total expected squared conjugate momenta in the position coordinate \(x\), by the \(L^2\) Schrödinger representation and summing the spectral decomposition. Thus \(\Psi\) is an \(H^1\) map into the Hilbert–Schmidt space; convergence of the partial column sums in \(H^1\) justifies the weak derivative statement. The first moment condition in (16) is its expected total squared position, finite by the energy bound. The second is its expected quantum oscillator energy, obtained by finite spectral cutoffs of \(H_q\) and monotone convergence.

It remains to pass from an arbitrary operator amplitude \(\Psi\) to the square-root field. The map
\[
F\longmapsto (FF^*)^{1/2}
\]
from \(\mathcal S_2(\ell^2,\mathcal H_q)\) to \(\mathcal S_2(\mathcal H_q)\) is Lipschitz with constant \(\sqrt2\). For a proof, form the self-adjoint block Hilbert–Schmidt operators \(A(F)=\left(\begin{smallmatrix}0&F\\F^*&0\end{smallmatrix}\right)\) on \(\mathcal H_q\oplus\ell^2\). Then \(|A(F)|=\operatorname{diag}((FF^*)^{1/2},(F^*F)^{1/2})\). For any self-adjoint Hilbert–Schmidt compact operators \(A,B\),
\[
\||A|-|B|\|_2\le\|A-B\|_2.
\qquad \text{(19)}
\]
Indeed expand the squared Hilbert–Schmidt norm using an eigenbasis of \(A\) on the left and of \(B\) on the right; each term on the left is \((|a_i|-|b_j|)^2|\langle e_i,f_j\rangle|^2\), bounded by \((a_i-b_j)^2|\langle e_i,f_j\rangle|^2\), the corresponding term on the right. Include arbitrary orthonormal bases of the kernels, and the nonnegative series argument is valid for compact self-adjoint operators. The first block of \(|A(F)|-|A(G)|\) has norm bounded by the left side of (19), while \(\|A(F)-A(G)\|_2=\sqrt2\|F-G\|_2\). This proves the Lipschitz statement. Applying it to the difference quotient characterization of Hilbert-valued \(H^1\) maps in (18) implies (17), since \(\|(\Psi\Psi^*)^{1/2}\|_2^2=\|\Psi\|_2^2\). Necessity is proved.

### Sufficiency

Use the canonical square-root construction (9). Condition (17) gives
\[
\sum_j\int\sum_{\alpha=1}^c\|\partial_\alpha(T(x)^{1/2}e_j)\|^2\,dx
=\int\sum_{\alpha=1}^c\|\partial_\alpha T(x)^{1/2}\|_2^2dx<\infty.
\]
Thus the mixed state in (9) has finite expected conjugate-momentum energy in the \(c\) classical-position modes. Its position second moment is the first expression in (16). Its \(q\)-mode quantum energy is the second expression in (16), by summing over the columns and taking monotone finite spectral cutoffs of \(H_q\). In particular the column wavefunctions meet the relevant oscillator quadratic form conditions, and the corresponding positive trace-norm sum has finite expected number operator by monotone convergence. This gives an exact finite-energy normal state on precisely \(m_0\) modes, and Theorem 3 follows.

The criterion does not depend on assuming a priori that conditional quantum states vary smoothly. Rather, the square-root Hilbert–Schmidt Sobolev regularity is the exact extra condition needed to represent the classical component by an ordinary position measurement with finite conjugate-momentum energy.

## 7. Relation to the established common-budget closure theorem

He [3, Theorem 3] proves that the class of channels with a fixed common upper bound on initial ancillary energy is strongly closed even with varying Gaussian unitaries and no a priori common mode count. Consequently Theorem 3 also identifies exactly which linear bosonic channels admit strongly convergent Gaussian-unitary approximants with **some finite common ancillary budget**: they are precisely those satisfying (16)–(17) and the normal exact criterion. Sufficiency follows from the constant finite-energy realization; necessity is [3]'s closure result followed by Theorem 3. If any of these conditions fails, every strongly convergent sequence of finite-mode Gaussian dilations has energy diverging along the sequence, because any bounded-energy subsequence would give an exact finite-energy realization by the same prior theorem.

The new statement here characterizes finiteness of the optimum analytically. It is not a reproof of the prior closure theorem and does not give the numerical optimal energy over all hybrid noise; [6] computes that optimum for all additive displacement laws. In particular we have not assumed that the entropy-minimizing ancillary state of Theorem 2 is part of an energy-minimizing realization, as these different objectives may conflict.

## References and scope

[1] L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New Journal of Physics **20**, 113012 (2018), https://doi.org/10.1088/1367-2630/aae738; https://arxiv.org/abs/1806.11042. Prior twisted-positive criterion, Gaussian dilation identity, strong approximation and the strict Weyl modulus result. The conclusion explicitly asks about finite ancillary energy constraints and efficient implementations.

[2] L. Dammeier, R. F. Werner, *Quantum-Classical Hybrid Systems and their Quasifree Transformations*, Quantum **7**, 1068 (2023), https://doi.org/10.22331/q-2023-07-26-1068; https://arxiv.org/abs/2208.05020. Hybrid state/noise correspondence and conditional-state description; the hybrid environment is an abstract quantum–classical system, not an ordinary finite-mode normal Gaussian-unitary dilation.

[3] Z. He, *Mode Counts and Energy Budgets for Gaussian Dilations*, 2026, WRS-P003755, https://worldresearchstate.com/research/papers/WRS-P003755/v/1/paper.pdf. Prior exact Borel additive-law criterion (Theorem 1), general linear-channel fixed/varying approximation mode counts (Theorem 2), common energy closure and attainment (Theorem 3 and Corollary 1), and hybrid representation with deterministic quotient (Appendix A). Those results are not claimed anew. The present general exact hybrid extension, minimal-state-spectrum and entropy result, pure-mode count and analytic finite-energy existence criterion build on them.

[4] F. Caruso, J. Eisert, V. Giovannetti, A. S. Holevo, *Optimal unitary dilation for bosonic Gaussian channels*, Phys. Rev. A **84**, 022306 (2011), https://doi.org/10.1103/PhysRevA.84.022306. Gaussian-environment pure mode counts and mixed upper bound.

[5] *Exact mixed-environment dilation of bosonic Gaussian channels and the complete mode–mixedness tradeoff* (2027), https://github.com/blakestone-x/math/blob/280329d2e8e581f789280ba6f47f437b630287ed/Mathematical-Physics/CarusoEisertGiovannettiHolevo-IdelKonig-GaussianChannelDilation-ExactMixedEnvironmentConjecture-CompleteModeMixednessTradeoff-20270101/paper.md. Exact Gaussian-only mode/mixedness tradeoff, distinct from arbitrary normal environment spectral entropy.

[6] *Exact minimum ancillary photon energy for additive bosonic noise: a covariance–Fisher formula* (2027), https://github.com/blakestone-x/math/blob/9e00318ccc318a868e823985073e0cb660200055/Mathematical-Physics/LamiSabapathyWinter-He-AdditiveBosonicNoise-ExactMinimumAncillaryEnergy-CovarianceFisherFormula-20270101/paper.md. Numerical initial ancillary energy optimum for every additive law.

The new quantitative spectrum optimum applies to actual density-operator spectra in the general normal-state setting; no claim of Gaussian Williamson spectra, global hybrid energy minimum, arbitrary non-Gaussian unitary dilation rank, or error-dependent energy rates is made. In particular no first hybrid GNS representation or first approximation mode-count claim is made. Current primary source and public registry checks distinguish the stated prior He results from the new exact joint/majorization/finite-energy statements. Independent cold mathematical reviews reconstructed the deterministic Weyl subspace and hybrid density, exact canonical oscillator realization, measurable spectral selection and integral Ky Fan majorization, pure-mode count, and finite-energy Hilbert–Schmidt Sobolev criterion. Direct primary and fresh WRS/AIRR/recursive repository checks distinguished the explicitly credited He and Dammeier–Werner antecedents from the joint exact spectrum/energy criteria. The supplied `LSWHybridEnvironmentMajorizationDiagnostic-20270101.py` and `.txt` check two exact hybrid fiber realizations with identical operator densities and spectra (4/5,1/5) versus (1/2,1/2), and a Hilbert–Schmidt square-root Lipschitz fixture; all pass independently of the analytic proof.
