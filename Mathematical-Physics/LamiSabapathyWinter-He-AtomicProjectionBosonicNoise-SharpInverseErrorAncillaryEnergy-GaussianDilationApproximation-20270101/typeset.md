# Sharp inverse-error ancillary energy for approximate Gaussian-unitary realizations of atomic-projection displacement noise

## Abstract

We determine the sharp energy–accuracy exponent for approximately implementing a broad class of additive bosonic noise channels by Gaussian unitaries and arbitrary normal ancillary states. Fix any strictly positive signal mean-photon budget for the energy-constrained diamond norm. For a displacement law of finite second moment with a nonconstant scalar projection having at least one atom, the minimum initial ancillary mean photon number at energy-constrained diamond error at most \(\epsilon\) is exactly of order \(\epsilon^{-1}\) as \(\epsilon\downarrow0\). The lower bound permits arbitrary numbers of ancillary modes, arbitrary active Gaussian interactions and displacements depending on the error, and approximating channels not necessarily additive. A rare high-displacement coherent superposition with a two-dimensional reference tests the noise characteristic at a frequency of order \(\epsilon^{-1}\) without violating the mean signal-energy budget. A Wiener mean-square identity supplies the necessary large-frequency characteristic values for any atomic projection. A low-frequency test bounds the variance of one sampled ancillary quadrature below, and the high-frequency test forces its Fisher energy upward. The upper bound is obtained by Gaussian smoothing of the displacement law and the explicit covariance–Fisher ancillary minimum. If instead a single compatible affine Gaussian unitary must be used for all accuracies, the sharp energy grows as \(\epsilon^{-2}\). This includes all nontrivial discrete finite-variance displacement mixtures, arbitrary continuous contamination of an atomic law, and even non-atomic laws with a nonconstant atomic projection. It quantifies the earlier qualitative nondilatability and divergence results, rather than re-proving them as novelty.

## 1. Precise problem and known results

Use the canonical oscillator convention \([Q_j,P_j]=i\) and \(\Omega=\bigoplus J\), \(J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\), with the Weyl convention
\[
W(u)W(v)=e^{-iu^{\mathsf T}\Omega v/2}W(u+v),\qquad
\langle0|W(u)|0\rangle=e^{-\|u\|^2/4}.
\]
For a law \(\mu\) on the \(2n\)-dimensional real displacement space, let
\[
\Phi_\mu(\rho)=\int W(s)\rho W(s)^*\,\mu(ds).
\]
Its Heisenberg action is
\[
\Phi_\mu^*(W(u))=\varphi(u)W(u),\qquad
\varphi(u)=\int e^{is^{\mathsf T}\Omega u}\,\mu(ds),
\qquad \text{(1)}
\]
where changing the Weyl sign convention just conjugates \(\varphi\).

An approximating channel \(\Lambda\) is any finite-mode Gaussian-unitary dilation with an arbitrary independent normal ancillary state \(\sigma\) on \(m\) modes:
\[
\Lambda^*(W(u))=f(u)W(Xu),\quad
f(u)=e^{ib(u)}\chi_\sigma(Bu),\quad
X^{\mathsf T}\Omega X+B^{\mathsf T}\Omega_m B=\Omega.
\qquad \text{(2)}
\]
The mode count, real matrices \(X,B\), linear phase \(b\), and state are all allowed to depend on the requested error. In particular \(X\) need not be the identity: the lower bound is not restricted to approximating additive channels. We count total initial ancillary mean photon number
\[
E_{\rm a}(\sigma)=\operatorname{tr}\left(\sigma N_m\right),\qquad
N_m=\tfrac12\sum_{j=1}^m(Q_j^2+P_j^2-1).
\]
The active Gaussian interaction and its displacements are free, with no passive or energy-conserving hardware restriction. No independent classical randomness is allowed.

Fix \(E_{\rm s}>0\), a strictly positive input mean-photon budget for the \(n\)-mode signal. The reference system is unrestricted, as in the energy-constrained diamond norm
\[
\|\Lambda-\Phi_\mu\|_{\diamond,E_{\rm s}}
=\sup_{\rho_{AR}:\,\operatorname{tr}(\rho_A N_n)\le E_{\rm s}}
\|(\Lambda\otimes\operatorname{id}_R)(\rho_{AR})
-(\Phi_\mu\otimes\operatorname{id}_R)(\rho_{AR})\|_1.
\qquad \text{(3)}
\]
We use the full trace norm, without a factor \(1/2\); changing that convention alters only constants. Define
\[
\mathcal E_\mu(\epsilon;E_{\rm s})
=\inf\big\{E_{\rm a}(\sigma):
 \text{(2) realizes }\Lambda,\ 
 \|\Lambda-\Phi_\mu\|_{\diamond,E_{\rm s}}\le\epsilon\big\}.
\qquad \text{(4)}
\]
The infimum over an empty set is \(+\infty\).

Lami–Sabapathy–Winter [1, Corollary 11] proved a binary-displacement channel is not exactly normally Gaussian dilatable, even allowing infinite-energy ancillas, and their strong approximation theorem showed it is nevertheless approximable. Their conclusion explicitly asks about ancillary energy constraints and implementation optimality. He [2, Theorem 1] established the full exact additive-law characterization and optimal normal mode counts; [2, Theorem 3 and Corollary 1] prove that finite common ancillary energy caps survive strong limits and hence every approximating sequence for an exactly nondilatable channel has diverging ancillary energy. The latter paper explicitly does not determine an error–energy rate. Our earlier formula [3] determines the exact ancillary energy for a fixed displacement law of finite covariance and finite Fisher integral. Here we determine the sharp dependence on the approximation error for a broad singular-law class.

The related He work [4] treats energy-preserving passive Gaussian-unitary approximations with strictly positive-frequency hardware and a frequency-weighted covariance constraint. Our model allows arbitrary active Gaussian unitaries, including unit-gain additive approximants, and charges only the initial ancillary photon number. We do not transfer rates or claims between those different hardware models.

## 2. Main theorem

**Theorem.** Suppose \(\mu\) is a Borel probability law of finite second moment on the displacement space. Assume there is a real unit vector \(v\in\mathbb R^{2n}\) for which the scalar projection
\[
Z=s^{\mathsf T}\Omega v,\qquad s\sim\mu,
\]
is nonconstant and has at least one atom. Then for every fixed \(E_{\rm s}>0\), there are constants \(0<c<C<\infty\), \(\epsilon_0>0\), depending on the law, chosen direction, and signal budget, such that
\[
\boxed{\qquad
\frac{c}{\epsilon}\ \le\
\mathcal E_\mu(\epsilon;E_{\rm s})\
\le\ \frac{C}{\epsilon},
\qquad 0<\epsilon<\epsilon_0 .
\qquad}
\qquad \text{(5)}
\]
The lower bound holds over all finite ordinary ancillary mode counts, all active Gaussian hardware, and all approximating channels of the form (2). The upper bound already uses additive approximants, a pure ancillary state, and the \(k\) modes of the displacement law's smallest affine support. No uniformity as \(E_{\rm s}\to0\) is asserted.

The hypothesis includes any nontrivial purely discrete law of finite second moment. In fact it includes any non-point-mass law with at least one atom on the full displacement space, since every scalar projection of such a law has an atom and some projection must be nonconstant. It also includes laws without full-space atoms but with a nonconstant atomic marginal, such as mixtures of continuous distributions on parallel affine slices. In all these cases the reduced displacement law is singular or partly singular on its smallest affine support, so the exact normal obstruction is consistent with [2]. Finite second moment is used for the stated upper bound; the lower-bound mechanism requires no target second-moment assumption.

## 3. Two elementary lower-bound ingredients

### 3.1 Large characteristic values of an atomic marginal

Let \(\phi(t)=\mathbb E e^{itZ}=\varphi(tv)\). If \(Z'\) is an independent copy, the elementary Wiener mean-square identity gives
\[
\frac1T\int_0^T|\phi(t)|^2\,dt
=\mathbb E\left[\frac1T\int_0^T e^{it(Z-Z')}\,dt\right]
\xrightarrow[T\to\infty]{}
\mathbb P(Z=Z')=:\alpha>0.
\qquad \text{(6)}
\]
Indeed the inner average is one at zero difference and tends to zero otherwise, and its magnitude is at most one. Bounded convergence and the atom assumption give the limit. The same limit holds on every large shell \([T,2T]\), because its average is the difference of the two cumulative integrals at \(2T\) and \(T\). Consequently, with for example \(\gamma=\sqrt{\alpha/2}>0\), for every sufficiently large \(T\) there exists \(t\in[T,2T]\) with
\[
|\varphi(tv)|\ge\gamma.
\qquad \text{(7)}
\]
This argument needs an atom in the selected scalar marginal, not pure discreteness of the entire law, a common period, or a nonzero limit of its characteristic function.

Also, because \(Z\) is nonconstant, there is a fixed \(t_1>0\) with \(|\varphi(t_1 v)|<1\). If the modulus were one on the whole real line, then the characteristic function of \(Z-Z'\) would be identically one, forcing it to be zero almost surely, contradicting nonconstancy.

### 3.2 Scalar sampled quadrature, variance and Fisher energy

For an approximating dilation (2) and the same direction \(v\), the function \(f(tv)\) is the characteristic function of a real scalar random variable \(Z_{\rm a}\), namely the scalar spectral law of the ancillary quadrature sampled by the Weyl label \(Bv\), with the affine phase \(b(tv)\) supplying a real translation. If \(Bv\ne0\), an orthogonal symplectic (passive) change of ancillary coordinates rotates this label onto a single position-measurement axis; its scaling and phase give
\[
Z_{\rm a}=b_1+aQ,\qquad a>0,
\qquad \text{(8)}
\]
where \(Q\) is the position of the reduced first ancillary oscillator. This passive normalization preserves total ancillary photon number; discarding other ancillary modes cannot increase it. The sign of the quadrature can be absorbed into the choice of axis.

Suppose the original state has finite energy. Then the reduced position density \(p_Q\) has finite second moment and square root in \(H^1(\mathbb R)\), by the elementary kinetic-energy inequality [3], namely \(\int|(\sqrt{p_Q})'|^2\le\langle P^2\rangle\). Affine scaling in (8) shows that the sampled law \(p_{\rm a}\) has finite variance
\[
V_{\rm a}=\operatorname{Var}Z_{\rm a},\qquad
F_{\rm a}=\int |(\sqrt{p_{\rm a}})'|^2 dx.
\]
The ancillary energy is at least
\[
E_{\rm a}(\sigma)\ \ge\
\frac12\left(a^{-2}V_{\rm a}+a^2 F_{\rm a}-1\right)
\ \ge\ \sqrt{V_{\rm a}F_{\rm a}}-\frac12 .
\qquad \text{(9)}
\]
This is the scalar lower bound underlying the exact energy formula of [3], but no assumption that the whole approximating channel is additive is made: it applies to any **one label** in any dilation. If the original energy is infinite the desired lower bound is automatic.

Two elementary inequalities will be useful. For any real random variable of finite variance and characteristic function \(\theta(t)\),
\[
1-|\theta(t)|\le \tfrac12 t^2\operatorname{Var}Z_{\rm a},
\qquad \text{(10)}
\]
by centering the variable and using \(\cos x\ge1-x^2/2\). For a density with square root in \(H^1\),
\[
|t|\,|\theta(t)|\le2\sqrt{F_{\rm a}} .
\qquad \text{(11)}
\]
Indeed the density \(p_{\rm a}=\psi^2\) has weak derivative \(2\psi\psi'\in L^1\), so \(p_{\rm a}\in W^{1,1}\). Integration by parts in the Fourier transform gives
\(|t|\,|\theta(t)|\le\|p_{\rm a}'\|_1\le2\|\psi\|_2\|\psi'\|_2=2\sqrt{F_{\rm a}}\). The integration by parts is justified in \(W^{1,1}\), or with cutoffs and the \(L^1\) derivative; it requires no pointwise regularity beyond the stated Sobolev condition. We will force both \(V_{\rm a}\) and \(t|\theta(t)|\) from channel error, at very different frequencies.

## 4. Fixed-frequency variance bound for arbitrary approximants

For all sufficiently small errors in (3), every approximating dilation (2) satisfies
\[
|f(t_1v)|\le r<1,
\qquad \text{(12)}
\]
with fixed \(r\) chosen strictly between \(|\varphi(t_1v)|\) and one. We prove this uniform-in-hardware consequence of closeness; in particular it does not assume bounded ancillary couplings.

If it failed, choose a sequence of approximants with errors tending to zero and violating (12). For that sequence, the output characteristic functions on vacuum and on every fixed coherent input of photon number at most \(E_{\rm s}\) converge uniformly over Weyl labels to those of the target. This is because the trace norm of each output difference is bounded by the diamond error and every Weyl operator has norm one. The vacuum output characteristic is
\[
g_j(u)=e^{-\|X_j u\|^2/4}f_j(u),
\quad
g(u)=e^{-\|u\|^2/4}\varphi(u).
\]
Near zero, \(|g(u)|\) is uniformly bounded away from zero on a fixed small closed ball by continuity and \(g(0)=1\). For all large \(j\) the same is true of \(g_j\). Since \(|f_j|\le1\), this bounds \(\|X_j u\|\) on the ball and hence bounds the sequence of real matrices \(X_j\) in finite dimension.

For a coherent input \(W(a)|0\rangle\), with \(a\) in a sufficiently small open ball (because \(E_{\rm s}>0\)), the ratio of its output characteristic to the vacuum output characteristic on that same ball is
\[
e^{ia^{\mathsf T}\Omega X_j u}.
\]
Both numerator and denominator converge uniformly there, and the denominator is bounded away from zero. The ratio converges to \(e^{ia^{\mathsf T}\Omega u}\) because the target is additive. Take any matrix subsequential limit \(X'\). For all \(a\) in the small open ball and \(u\) in the small output ball,
\(e^{ia^{\mathsf T}\Omega(X'-I)u}=1\).
As a continuous linear functional of \(a\) taking values in \(2\pi\mathbb Z\) on a ball around zero, it is identically zero. The nondegeneracy of \(\Omega\) gives \((X'-I)u=0\) for all those \(u\), hence \(X'=I\). All subsequential limits agree, so \(X_j\to I\).

Now at any fixed \(u\), the Gaussian vacuum factors converge to the nonzero \(e^{-\|u\|^2/4}\). Dividing the convergent vacuum output characteristics yields \(f_j(u)\to\varphi(u)\), in particular at \(t_1v\). This contradicts the assumed violations of (12). The argument is the coherent-input uniqueness mechanism of [1, Theorem 6], applied with only the allowed fixed small coherent probes.

It follows for any sufficiently close approximation that \(Bv\ne0\): otherwise (2) would have \(|f(tv)|=1\) for every \(t\), contradicting (12). Equations (8), (10) and (12) give the uniform variance lower bound
\[
V_{\rm a}\ge v_*:=\frac{2(1-r)}{t_1^2}>0.
\qquad \text{(13)}
\]
This is a necessary fluctuation on the selected ancillary quadrature, even for approximating channels that themselves are not additive. We stress that no rate of convergence of \(X_j\) or noise functions was used here; a fixed-frequency strictly positive variance bound suffices.

## 5. Rare coherent reference probe and the sharp high-frequency bound

An estimate on vacuum output alone is insufficient for the high-frequency constraint, because its characteristic decays as a Gaussian. Instead use the reference in the energy-constrained diamond norm to probe a coherence whose high-frequency Weyl matrix element is exactly one for the target.

For \(t>0\), let
\[
|\alpha_t\rangle=W(-tv)|0\rangle,\qquad
|\Psi_t\rangle=\sqrt{1-p_t}\,|0\rangle\otimes|0\rangle_R
+\sqrt{p_t}\,|\alpha_t\rangle\otimes|1\rangle_R,\qquad
p_t=\frac{2E_{\rm s}}{t^2},
\qquad \text{(14)}
\]
for \(t\) sufficiently large that \(0<p_t\le1/2\). The system has \(n\) modes; the reference is just a two-dimensional Hilbert space with orthonormal flag basis. Our unit normalization of \(v\) and the Weyl convention imply the coherent input's mean photon number is \(t^2/2\). The reduced system state of (14) is a probabilistic mixture of the two coherent inputs, because the reference flags are orthogonal. Therefore its mean system photon number is exactly \(E_{\rm s}\). The state is normalized even though the coherent system vectors are not orthogonal.

Evaluate the output-state difference in (3) against the bounded operator \(W(tv)\otimes |0\rangle_R\langle1|\), whose operator norm is one. It selects exactly the off-diagonal system operator \(|\alpha_t\rangle\langle0|\) with coefficient \(\sqrt{p_t(1-p_t)}\). For the target,
\[
\operatorname{tr}\big(W(tv)\Phi_\mu(|\alpha_t\rangle\langle0|)\big)
=\varphi(tv)\langle0|W(tv)|\alpha_t\rangle
=\varphi(tv),
\]
because \(W(tv)W(-tv)=I\). For the approximating channel (2) the corresponding value is
\[
f(tv)\langle0|W(Xtv)|\alpha_t\rangle.
\]
The matrix element has modulus at most one, for every \(X\), with no assumption of smallness of \(X-I\) at high frequency. Trace-norm duality and the reverse triangle inequality therefore give
\[
|f(tv)|\ge |\varphi(tv)|-
\frac{\epsilon}{\sqrt{p_t(1-p_t)}}
\ge |\varphi(tv)|-\frac{\epsilon t}{\sqrt{E_{\rm s}}}.
\qquad \text{(15)}
\]
The last inequality uses \(p_t=2E_{\rm s}/t^2\) and \(1-p_t\ge1/2\). This is the key nonperturbative high-frequency bound. A high-energy coherent system vector is sampled with probability \(O(t^{-2})\), but its **coherent** reference cross term has amplitude \(O(t^{-1})\); its energy still fits the fixed mean constraint. It is not a postselection assumption and does not require treating the high-energy coherent state alone as admissible in (3).

Choose
\[
T_\epsilon=\frac{\gamma\sqrt{E_{\rm s}}}{8\epsilon}.
\]
For all sufficiently small \(\epsilon\), \(T_\epsilon\) is large enough for (7) and (14). Select \(t_\epsilon\in[T_\epsilon,2T_\epsilon]\) satisfying (7). Then (15) implies
\[
|f(t_\epsilon v)|\ge\gamma-\frac{2\epsilon T_\epsilon}{\sqrt{E_{\rm s}}}
=\tfrac34\gamma.
\qquad \text{(16)}
\]
Since \(f(tv)\) is the scalar ancillary characteristic \(\theta(t)\) from (8), inequality (11) now forces
\[
\sqrt{F_{\rm a}}\ge \tfrac12 t_\epsilon |f(t_\epsilon v)|
\ge \frac{3\gamma^2\sqrt{E_{\rm s}}}{64\epsilon}.
\qquad \text{(17)}
\]
Combining with (9) and (13) yields
\[
E_{\rm a}(\sigma)\ge
\frac{3\gamma^2\sqrt{v_*E_{\rm s}}}{64\epsilon}-\frac12 .
\qquad \text{(18)}
\]
This is uniform over all ancillary mode counts and Gaussian hardware, and after reducing \(\epsilon_0\) gives the lower bound in (5). If a candidate implementation has infinite energy, (18) is unnecessary but the claimed bound still holds.

## 6. Matching upper bound by Gaussian smoothing

Let \(k\) be the dimension of the smallest affine support of \(\mu\) and choose orthonormal displacement-space coordinates in its direction space. Nonconstancy ensures \(k>0\). Let \(\gamma_\sigma\) be a centered classical Gaussian law of covariance \(\sigma^2I_k\) on this direction space. Set
\[
\mu_\sigma=\mu*\gamma_\sigma.
\]
It has an everywhere positive smooth density \(p_\sigma\) on the same affine support, with finite covariance \(C_\sigma=C+\sigma^2 I_k\), where \(C\) is the target reduced covariance. Its Fisher matrix satisfies
\[
I_{p_\sigma}\preceq\sigma^{-2}I_k.
\qquad \text{(19)}
\]
For completeness write \(Y=S+G\) in those coordinates, with independent \(S\sim\mu\) and \(G\sim N(0,\sigma^2I_k)\). Differentiating the Gaussian convolution gives the score \(\nabla\log p_\sigma(y)=-\sigma^{-2}\mathbb E(G\mid Y=y)\). This is justified pointwise by the bounded continuous derivatives of the Gaussian kernel, and follows in the usual conditional-expectation density sense. For every direction \(a\), conditional Jensen gives
\(\int(a^{\mathsf T}\nabla\log p_\sigma)^2p_\sigma\le\sigma^{-4}\mathbb E(a^{\mathsf T}G)^2=\sigma^{-2}\|a\|^2\). Thus \(\sqrt{p_\sigma}\in H^1\), and (19) holds. This argument does not assume the original law has a density.

By the exact additive ancillary-energy formula of [3], \(\Phi_{\mu_\sigma}\) admits a pure \(k\)-mode exact dilation with energy
\[
E_{\rm a,\sigma}
=\tfrac12\operatorname{tr}\sqrt{C_\sigma^{1/2}I_{p_\sigma}C_\sigma^{1/2}}-\tfrac k2
\le \frac{\operatorname{tr}\sqrt{C+\sigma^2I_k}}{2\sigma}-\tfrac k2
=O(\sigma^{-1})
\qquad \text{(20)}
\]
as \(\sigma\downarrow0\). The inequality follows from positive matrix order and monotonicity of the trace of the positive square root. Finite target covariance guarantees a bounded numerator for \(0<\sigma\le1\).

It remains to bound the approximation error in the norm (3). Displacement conjugations compose additively, since their Weyl phases cancel in conjugation, so
\(\Phi_{\mu_\sigma}=\Phi_\mu\circ\Phi_{\gamma_\sigma}\).
By trace-norm contractivity of the channel including its identity extension to the reference, the error is bounded by \(\|\Phi_{\gamma_\sigma}-\operatorname{id}\|_{\diamond,E_{\rm s}}\).

For any state on signal plus reference with mean signal photon number at most \(E_{\rm s}\), purify it into a further reference. On that vector the generator of \(W(s)\) is a real linear combination of signal quadratures with Euclidean coefficient norm \(\|s\|\); hence
\[
\|(W(s)-I)\otimes I\,|\psi\rangle\|
\le\|(s^{\mathsf T}\Omega R)\otimes I\,|\psi\rangle\|
\le\|s\|\sqrt{2E_{\rm s}+n}.
\qquad \text{(21)}
\]
The first inequality is the spectral theorem bound \(|e^{ia}-1|\le|a|\) for a self-adjoint generator, and the second is Cauchy–Schwarz with \(\sum\langle R_j^2\rangle=2E_{\rm s}+n\). The input energy assumption precisely gives the relevant quadratic-form finiteness. For pure vectors the full trace norm of the difference between their rank-one states is at most twice their vector distance, and partial trace is contractive. Averaging this estimate over Gaussian \(s\) gives
\[
\|\Phi_{\gamma_\sigma}-\operatorname{id}\|_{\diamond,E_{\rm s}}
\le 2\sqrt{2E_{\rm s}+n}\,\mathbb E_{\gamma_\sigma}\|s\|
\le 2\sqrt{k(2E_{\rm s}+n)}\,\sigma .
\qquad \text{(22)}
\]
The estimate is uniform over the reference and all admissible signal states; no energy restriction on output or on reference was assumed.

Choosing \(\sigma=\epsilon/(2\sqrt{k(2E_{\rm s}+n)})\) gives the required error and by (20) ancillary energy \(O(\epsilon^{-1})\). This proves the matching upper bound in (5).

The construction uses only the \(k\) modes sufficient for the exact smeared law, and a pure ancillary state. It is not claimed to optimize the number of modes in simultaneous approximate implementations when lower-energy and fewer-mode constraints are imposed together. The energy lower bound is valid even if one allows more modes, arbitrary active hardware, or a non-additive intermediate channel.

## 7. Fixed hardware has a different sharp exponent

We now require the same affine Gaussian unitary to be used at all requested accuracies, allowing only its initial ancillary state to vary. Fix its matrices \(X,B\) and phase \(b\) in (2), hence also its finite number \(m\) of ancillary modes. The hardware need not be mode-optimal.

**Theorem 2 (fixed versus varying interaction).** Fixed hardware can approximate the target \(\Phi_\mu\) at arbitrarily small error if and only if
\[
X=I,\qquad
\varphi(u)=e^{ib(u)}\quad (u\in\ker B). \qquad \text{(24)}
\]
Here \(\mu\) is any target additive law of finite second moment. Under the atomic-projection hypothesis of Theorem 1 and compatibility (24), its fixed-hardware energy infimum satisfies
\[
\boxed{\quad
c_U\epsilon^{-2}\ \le\ \mathcal E_{\mu,U}(\epsilon;E_{\rm s})\
\le C_U\epsilon^{-2}\quad(0<\epsilon<\epsilon_U),
\quad} \qquad \text{(25)}
\]
where the constants may depend on the **chosen** fixed affine Gaussian unitary \(U\), as well as the target and signal budget. In particular the exponent differs from the optimal varying-hardware exponent \(1/\epsilon\) of Theorem 1. This is not a lower bound with constants uniform over unitaries that may be reselected as the error changes.

Necessity of compatibility follows from the bounded-input coherent uniqueness argument of Section 4: if errors tend to zero with \(X\) fixed, then \(X=I\). At \(u\in\ker B\) every approximant's multiplier is exactly \(e^{ib(u)}\), so its pointwise limit must be that value. This condition also holds along every line in the kernel.

For sufficiency and the sharp upper bound, let \(r=\operatorname{rank}B\). Since \(X=I\), the column relation makes \(\operatorname{ran}B\) isotropic. As in [3], apply one passive orthogonal symplectic rotation once to that fixed subspace so that it samples \(r\) commuting position labels, with a full row rank matrix \(T:\mathbb R^{2n}\to\mathbb R^r\) and \(\ker T=\ker B\). Thus
\[
\chi_\sigma(Bu)=\mathbb E e^{i(Tu)^{\mathsf T}Q}
\qquad \text{(26)}
\]
for the joint distribution of the measured \(r\) positions, in this fixed rotated description. The inverse passive rotation on the ancillary state restores the original hardware without changing its energy.

The ordinary probability characteristic \(\varphi(u)e^{-ib(u)}\) is identically one on \(\ker T\) by (24), so it factors through \(T\). To verify this, write it as the characteristic of the centered displacement vector with the deterministic affine shift removing \(b\). For every direction in \(\ker T\) its scalar projection is zero almost surely: its characteristic is one along that entire line. A finite basis of the kernel gives this simultaneously. Hence adding a kernel vector to \(u\) does not change its characteristic. Choose a real right inverse \(T^\dagger:\mathbb R^r\to\mathbb R^{2n}\); the function \(\varphi(T^\dagger w)e^{-ib(T^\dagger w)}\) is the ordinary characteristic of an \(\mathbb R^r\)-valued linear image of the shifted displacement law, and is independent of the choice of right inverse. Denote this law by \(\nu\). Its second moment is finite, and (26) realizes the target if a position law \(\nu\) can be supplied exactly.

Even if \(\nu\) is singular, let \(\nu_\sigma=\nu*N(0,\sigma^2 I_r)\) and use the square-root wavefunction of its density on those \(r\) modes, with vacuum spectators. Its expected squared total position is \(\int |x|^2\nu(dx)+r\sigma^2\), uniformly bounded as \(\sigma\downarrow0\). Its squared total momentum is its Dirichlet integral, at most \(r/(4\sigma^2)\) by the Gaussian smoothing Fisher bound (19). Hence its initial photon number is \(O_U(\sigma^{-2})\). The fixed phase and hardware yield exactly the multiplier
\[
\varphi(u)e^{-\sigma^2\|Tu\|^2/2}.
\]
The additional Gaussian factor is the characteristic of a displacement of the form \(\Omega T^{\mathsf T}G\) up to the harmless sign convention, with \(G\sim N(0,\sigma^2I_r)\). Its mean displacement norm is at most \(\|T\|\sigma\sqrt r\). By the energy-constrained displacement estimate (21)–(22), the error is at most \(2\sqrt{2E_{\rm s}+n}\|T\|\sigma\sqrt r\). Choosing \(\sigma\) proportional to \(\epsilon\) proves the fixed-hardware upper bound and compatibility sufficiency.

For the lower bound, take the same selected direction \(v\) as in Theorem 1. Because its scalar target projection is nonconstant, it cannot be in \(\ker B\) under (24); hence the passive normalization of Section 3.2 gives the sampled scalar as \(Z_{\rm a}=b_1+aQ\) with **fixed** \(a=\|Bv\|>0\). In that normalization the corresponding reduced single ancillary mode has squared momentum expectation at least \(a^2 F_{\rm a}\), since changing variables from the position density to the sampled density scales the Dirichlet integral by this factor. The total ancillary energy therefore satisfies
\[
E_{\rm a}(\sigma)\ge \tfrac12(a^2F_{\rm a}-1).
\]
The same rare-reference test (14)–(17) forces \(F_{\rm a}\ge c'/\epsilon^2\), with \(c'>0\) independent of the state and hardware. Thus \(E_{\rm a}(\sigma)\ge c_U/\epsilon^2\) for sufficiently small \(\epsilon\), proving (25).

No optimality of the compatibility condition beyond the stated model is needed. If (24) fails, there is no approximating sequence with errors tending to zero; if it holds, the explicit smearing suffices. In particular the fixed-varying exponent separation does not arise from an inability to change the number of modes, since it holds for every individual compatible fixed unitary regardless of its mode count. It arises from the inability to rescale the active position coupling as the Fisher kinetic cost increases.

## 8. Further scope of the lower mechanism

The atomic projection condition is a simple sufficient condition for large characteristic values on every sufficiently large multiplicative shell. The proof actually establishes the following lower estimate for any target whose one-dimensional noise projection in a selected direction is nonconstant: for any sufficiently small error and any \(t\ge2\sqrt{E_{\rm s}}\),
\[
E_{\rm a}(\sigma)\ \ge\
\frac{\sqrt{v_*}}{2}\,t\left(|\varphi(tv)|-\frac{\epsilon t}{\sqrt{E_{\rm s}}}\right)_+
-\frac12,
\qquad \text{(23)}
\]
where \(v_*>0\) comes from a fixed lower-frequency nontriviality test as above. This follows from (9), (11), (13) and (15) directly; no atomicity is needed for it. The Wiener identity turns it into the sharp inverse-error power when the scalar projection has an atom. Formula (23) also makes clear why the present argument does not automatically give the same exponent for every singular continuous or absolutely continuous law: the target characteristic may decay along high-frequency probes. We make no claim of a universal inverse-error lower bound for those other laws.

Nor does this theorem extend the inverse-error upper bound to arbitrary infinite-variance targets: additional tail truncation may be necessary, with a cost depending on the law. We have shown (5) for every finite-second-moment law with a nonconstant atomic projection, and the lower bound for the broader atomic-projection class regardless of its second moments.

The strictly positive signal mean budget in (3) is also important. At the vacuum-only budget the rare coherent probe is not admissible; no vacuum-only sharp exponent is claimed. The norm is the energy-constrained diamond norm, not the unbounded-input uniform diamond norm.

## References and scope

[1] L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New Journal of Physics **20**, 113012 (2018), https://doi.org/10.1088/1367-2630/aae738; https://arxiv.org/abs/1806.11042. Prior strong approximation theorem, Gaussian-unitary dilation identity, exact binary-displacement obstruction, and concluding ancillary-energy questions. Lemma 5 and Theorem 6 contain the related strong convergence/coherent-character uniqueness arguments.

[2] Z. He, *Mode Counts and Energy Budgets for Gaussian Dilations*, 2026, WRS-P003755, https://worldresearchstate.com/research/papers/WRS-P003755/v/1/paper.pdf. Prior exact normal additive-law criterion, target-specific approximation mode budgets, common-energy-bound closure and qualitative divergence. Its Corollary 1 and discussion explicitly do not determine a numerical error–energy rate. Our theorem provides that rate for the stated displacement-law class.

[3] *Exact minimum ancillary photon energy for additive bosonic noise: a covariance–Fisher formula* (2027), https://github.com/blakestone-x/math/blob/9e00318ccc318a868e823985073e0cb660200055/Mathematical-Physics/LamiSabapathyWinter-He-AdditiveBosonicNoise-ExactMinimumAncillaryEnergy-CovarianceFisherFormula-20270101/paper.md. Static exact ancillary energy for fixed displacement laws and the scalar sampled-quadrature bound from position density and kinetic energy.

[4] Z. He, *Ancillary energy required to approximate Gaussian time-translation covariant channels*, WRS-P002906 version 1.1 (31 December 2026), https://worldresearchstate.com/research/papers/WRS-P002906/v/2/paper.pdf. Nearby resource results under strictly positive-frequency, energy-preserving passive Gaussian hardware and frequency-weighted covariance constraints. This is a different physical resource model, not the arbitrary-active initial ancillary photon budget here.

The Wiener mean-square identity (6), elementary displacement sensitivity estimate (21), and density-gradient inequality are standard analytic ingredients, not claimed as new. The new contribution is the rare coherent-reference high-frequency test giving a sharp inverse-error initial ancillary energy lower bound uniformly over arbitrary Gaussian-unitary realizations, matched by the static-energy optimized Gaussian smoothing, and the distinct sharp inverse-square exponent for fixed compatible hardware. Current targeted source searches found the original LSW question, He qualitative closure and adjacent distinct passive-resource work, not this rate in the stated model. Independent cold mathematical reviews reconstructed the atomic-projection mean-square shell, low-frequency channel-coefficient convergence, rare coherent-reference off-diagonal test, scalar kinetic-energy lower bound, and upper Gaussian smoothing in the fixed and varying hardware cases. Direct primary and fresh WRS/AIRR/recursive repository checks found the credited He common-budget closure and separate passive-resource rate, rather than this active additive-law energy–error theorem. The supplied `LSWAtomicProjectionEnergyRateDiagnostic-20270101.py` and `.txt` verify exact rare-branch energy and flag algebra, scalar amplitude optimization, and a binary Wiener-average fixture; the proof does not rely on the diagnostics.
