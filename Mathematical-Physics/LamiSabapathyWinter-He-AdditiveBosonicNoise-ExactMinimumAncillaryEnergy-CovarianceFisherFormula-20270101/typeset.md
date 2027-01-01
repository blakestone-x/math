# Exact minimum ancillary photon energy for additive bosonic noise: a covariance–Fisher formula

## Abstract

We determine the exact minimum total initial ancillary mean photon number needed to implement an additive displacement channel by a finite-mode Gaussian unitary with an arbitrary normal, possibly non-Gaussian, ancillary state. The unitary may be active, its displacements and coupling strength are free, and no additional classical randomness is allowed. Let \(p\) be the displacement law's density on its smallest full-measure affine subspace, of dimension \(k\), and \(C\) its covariance. With the Fisher matrix \(I_p=4\int \nabla\sqrt p\,\nabla\sqrt p^{\mathsf T}\), the minimum is exactly
\[
\boxed{\displaystyle E_{\min}
=\frac12\operatorname{tr}\sqrt{C^{1/2}I_p C^{1/2}}-\frac{k}{2}.}
\]
The formula is finite precisely when the reduced law has finite second moments and its square-root density is in \(H^1\). A point mass requires zero ancillary energy, whereas a nontrivial law without such density or moment conditions has no finite-energy exact realization. The optimum is attained by a pure state on the already optimal \(k\) ancillary modes; adding modes cannot reduce it. It is invariant under invertible affine changes of displacement coordinates and vanishes exactly for Gaussian laws on their affine support. We also obtain the exact threshold for strong approximation with a common finite ancillary energy bound by combining this formula with the existing bounded-budget closure theorem of He. This gives the numerical energy minimization not determined by that theorem or by the original approximation results of Lami, Sabapathy and Winter.

## 1. The resource question and precise prior scope

Let the system have \(n\) bosonic modes, with canonical quadrature vector \(R=(Q_1,P_1,\ldots,Q_n,P_n)\), commutation \([Q_j,P_j]=i\), and Weyl labels \(\xi\in\mathbb R^{2n}\), with
\(W(\xi)W(\eta)=e^{-i\xi^{\mathsf T}\Omega\eta/2}W(\xi+\eta)\).
An additive displacement channel is
\[
\Phi_\mu(\rho)=\int W(s)\rho W(s)^*\,\mu(ds)
\qquad \text{(1)}
\]
for any Borel probability law \(\mu\). At the level of characteristics it has the identity linear phase-space matrix and ordinary classical characteristic noise multiplier. The invertible linear map \(s\mapsto \Omega(s,\cdot)\) identifies displacement coordinates with the dual coordinates used by the multiplier; the formula below is invariant under this change.

An implementation consists of a finite number \(m\) of ordinary ancillary oscillator modes in an independent normal state \(\sigma\), one affine Gaussian unitary on system plus ancilla, then discarding the ancillary output. We count **only** the total initial ancillary mean photon number
\[
E(\sigma)=\operatorname{tr}(\sigma N_m),\qquad
N_m=\sum_{j=1}^m\frac{Q_j^2+P_j^2-1}{2}\ge0.
\qquad \text{(2)}
\]
The expectation is defined as a nonnegative extended real number. The oscillator vacuum has zero cost and \(\langle Q_j^2\rangle=\langle P_j^2\rangle=1/2\). There is no charge for the Gaussian unitary, its classical displacement, or any active squeezing used to implement it. We do not impose a passive or energy-preserving hardware condition. These are the conventions of the common ancillary energy question in Lami–Sabapathy–Winter [1] and He [2], not a thermodynamic work account.

The 2018 paper [1, Sec. IV] explicitly asks about energy constraints and optimal ancillary energy of approximate Gaussian realizations. The exact binary-displacement obstruction in [1, Corollary 11] and their strong approximation theorem are prior. More recently He [2, Theorem 1] completely established that exact normal finite-mode dilation of an additive displacement law is possible precisely for a point mass or an absolutely continuous law on its smallest affine support, and that this support dimension is the exact mode minimum. He [2, Theorem 2] also gives the exact varying/fixed-Gaussian-unitary approximation mode counts for general linear bosonic channels, and [2, Theorem 3 and Corollary 1] proves that common finite initial energy bounds survive strong limits and finite optimal energy is attained. These are explicitly credited and are not claimed as new.

He explicitly distinguishes closure and attainment from a numerical value of the minimum energy. Here we compute that value for **every additive displacement law**, including exact finite-energy existence, the optimal pure ancillary preparation, and the energy threshold for approximation. This is a quantitative solution within the stated resource model, not a claim about all phase-space linear or arbitrary non-Gaussian channels.

## 2. Statement of the exact formula

Let \(S\) be the smallest affine subspace supporting \(\mu\) with full probability, and let \(k=\dim S\). If \(k=0\), the channel is a single displacement, so define \(E_{\min}=0\).

If \(k>0\), identify \(S\) affinely with \(\mathbb R^k\). If the reduced law is not absolutely continuous with respect to Lebesgue measure on this affine support, no exact normal implementation exists by [2]. If it has a density \(p\), define the square root \(\psi=\sqrt p\ge0\). When \(\int |x|^2p(x)dx<\infty\) and \(\psi\in H^1(\mathbb R^k)\), set
\[
\bar x=\int xp(x)dx,\quad
C=\int (x-\bar x)(x-\bar x)^{\mathsf T}p(x)dx,\quad
F=\int (\nabla\psi)(\nabla\psi)^{\mathsf T}dx,\quad I_p=4F.
\qquad \text{(3)}
\]
The Fisher matrix definition via the weak derivatives of \(\sqrt p\) does not require positivity or differentiability of the density at every point.

**Theorem 1 (exact optimal energy).** The infimum of (2) over all exact Gaussian-unitary implementations of (1) is
\[
E_{\min}(\mu)=
\begin{cases}
0,&k=0,\\[2mm]
\operatorname{tr}\sqrt{C^{1/2}F C^{1/2}}-\frac k2,
&k>0,\ p \text{ exists on }S,\ \int |x|^2p<\infty,\ \sqrt p\in H^1,\\[2mm]
+\infty,&\text{otherwise}.
\end{cases}
\qquad \text{(4)}
\]
The extended infimum is understood to be \(+\infty\) if there is no exact realization, or if all exact realizations have infinite energy. When finite, it is achieved by a pure ancillary state on exactly \(k\) modes (zero modes in the point-mass case). No implementation with more modes can have lower energy. The minimum is invariant under invertible affine changes of the reduced displacement coordinates. It is nonnegative, and is zero exactly when the law is Gaussian on its smallest affine support, including point masses.

At a fixed invertible linear coupling \(L\) from the \(k\) measured ancillary commuting positions to the reduced displacement coordinates, the minimum energy after centering the deterministic displacement is instead
\[
\frac12\left[
\operatorname{tr}(L^{-1} C L^{-\mathsf T})+
\operatorname{tr}(L^{\mathsf T}F L)-k
\right].
\qquad \text{(5)}
\]
Thus the theorem also gives the optimal energy for prescribed position-readout coupling, not only for free hardware.

## 3. Reduction of arbitrary Gaussian hardware to commuting positions

For an affine Gaussian dilation, the system output Weyl column has matrices \(X,B\), with \(B:\mathbb R^{2n}\to\mathbb R^{2m}\), and a linear phase functional \(b\). Its action on Weyl operators is
\[
W(\xi)\longmapsto e^{ib(\xi)}\chi_\sigma(B\xi)W(X\xi),
\qquad X^{\mathsf T}\Omega X+B^{\mathsf T}\Omega_m B=\Omega.
\qquad \text{(6)}
\]
Conversely the symplectic Gram identity permits completion of the column \(\binom X B\) to a full joint symplectic transformation: its image is nondegenerate, and a symplectic basis of its orthogonal complement supplies the remaining columns. A system displacement supplies any specified linear phase. Thus (6) is both a necessary and sufficient Gaussian-dilation description; see [1, Eq. (22)–(23)] and [2].

For an additive displacement channel necessarily \(X=I\), by comparing Weyl actions (or by the uniqueness of the phase-space linear/noise representation in [1]). Thus
\[
B^{\mathsf T}\Omega_m B=0,
\qquad \text{(7)}
\]
and \(\operatorname{ran}B\) is isotropic.

For any nonzero Weyl label \(w\), the characteristic function of a normal finite-mode state satisfies
\(|\chi_\sigma(w)|<1\). We use this prior result [1, Lemma 10], which expresses the absence of a normal eigenstate of a nontrivial displacement. Therefore the deterministic directions of the noise are exactly \(\ker B\): along a one-dimensional line \(\mathbb R\xi\), the multiplier has modulus one for every label on that line if and only if \(B\xi=0\). For the classical displacement law, such a direction is exactly one in which the corresponding scalar projection is almost surely constant. For completeness, for a real random variable \(Z\), if \(|\mathbb E e^{itZ}|=1\) for every \(t\), then for an independent copy \(Z'\), \(\mathbb E e^{it(Z-Z')}=1\) for every \(t\) and characteristic uniqueness gives \(Z=Z'\) almost surely, so \(Z\) is constant. The converse is immediate. The set of deterministic directions is the annihilator of the direction space of the smallest full-measure affine support. Hence
\[
\operatorname{rank}B=k.
\qquad \text{(8)}
\]
The isotropic subspace dimension bound yields \(m\ge k\), recovering [2]'s mode minimum for any realization.

The isotropic subspace in (7) can be rotated to the standard \(k\) commuting position-label axes by an **orthogonal symplectic** transformation. Indeed, choose a real Euclidean orthonormal basis \(u_1,\ldots,u_k\) of the isotropic space. The \(2k\) vectors \(u_j,-\Omega_m u_j\) are orthonormal and have the standard pairwise symplectic Gram. Their orthogonal complement is \(\Omega_m\)-invariant and can be completed with further orthonormal symplectic pairs. The resulting basis change is orthogonal symplectic. Depending on the Weyl convention, the position-measurement labels are one of the two standard axes in each pair; swapping the axes is again an orthogonal symplectic rotation. The corresponding passive Gaussian unitary on the ancilla preserves \(N_m\): the sum of the squared canonical quadratures is invariant under an orthogonal change of coordinates, and therefore so is (2).

After this rotation, the multiplier samples only \(k\) commuting position quadratures \(Q_1,\ldots,Q_k\), by (8) through a full-rank real linear map on the reduced coordinates. In the chosen coordinates of the affine displacement support the random displacement is therefore
\[
x=b_0+L q,\qquad q=(Q_1,\ldots,Q_k)\ \text{measured jointly},
\qquad \text{(9)}
\]
where \(L\) is a real invertible \(k\times k\) matrix and \(b_0\) is an affine translation. To justify (9) without relying on moments, the joint position spectral measure gives an ordinary probability density, and (6) says its classical characteristic is sampled through the transpose map of \(L\). Characteristic uniqueness gives equality of the laws. Rank (8) makes the reduced map invertible.

The remaining \(m-k\) oscillator modes are not sampled by the column. Taking the partial trace over them preserves the joint position law and cannot increase energy, because \(N_m=N_k\otimes I+I\otimes N_{m-k}\) with both summands nonnegative. Thus **no extra ancillary modes can lower the optimal energy**. For a lower bound we may work on the \(k\) measured modes alone after this passive rotation. Conversely, any invertible \(L\) and any normal \(k\)-mode state having the desired position law in (9) give a Gaussian dilation by (6)–(7), with \(B\) the rank-\(k\) position-label embedding of the associated dual map. The translation \(b_0\) is implementable as a free system displacement.

This proves the exact reduction from arbitrary active Gaussian hardware to a linear change of a commuting position distribution. It does not charge for squeezing in the implementation; all active amplitude changes are accommodated by \(L\).

## 4. Optimal kinetic energy at a fixed position density

The following standard vector-norm form of the kinetic-energy inequality is the key analytic ingredient. We prove it directly for clarity; it is the familiar density-gradient mechanism in the Hoffmann–Ostenhof inequality [3].

**Lemma.** Let \(\sigma\) be any normal state on \(k\) oscillator modes with joint position density \(q(x)\). If its mean squared momentum is finite, then \(\sqrt q\in H^1(\mathbb R^k)\) and
\[
\operatorname{tr}\left(\sigma\sum_{j=1}^k P_j^2\right)
\ge \int_{\mathbb R^k}|\nabla\sqrt q(x)|^2\,dx.
\qquad \text{(10)}
\]
Equality is attained by the pure state with wavefunction \(\sqrt q\) whenever the latter belongs to \(H^1\).

Indeed write a spectral decomposition \(\sigma=\sum_j w_j|\phi_j\rangle\langle\phi_j|\) with \(w_j>0\), \(\sum_jw_j=1\). Its density is
\(q(x)=\sum_j w_j|\phi_j(x)|^2\) by the joint position spectral measure. Finite kinetic energy means the Hilbert-valued field
\[
\Psi(x)=(\sqrt{w_j}\phi_j(x))_j\in L^2(\mathbb R^k;\ell^2)
\]
belongs to \(H^1(\mathbb R^k;\ell^2)\), and the sum of its squared weak derivatives equals the original kinetic energy. This follows by termwise partial sums and the closedness of the weak derivative. The pointwise norm map on \(\ell^2\) is \(1\)-Lipschitz, so \(\|\Psi(x)\|=\sqrt q(x)\) belongs to \(H^1\) and its derivative norms are dominated by those of \(\Psi\). One can see this by the difference quotient characterization of \(H^1\); integrate the pointwise Lipschitz difference quotient bound and pass to the weak derivative limit. This proves (10). The scalar positive real wavefunction \(\sqrt q\) has the correct density and achieves its right side. Nothing in the proof requires the distribution to be everywhere positive.

Finite energy also imposes \(\int |x|^2 q(x)dx<\infty\), since the position energy is that second moment exactly. Conversely if this integral and (10)'s right side are finite, the square-root wavefunction is a normalized pure state of finite photon energy. Hence finite-energy realization of a desired position law is equivalent to these two moment/Sobolev conditions.

Apply the lemma to (9). An invertible affine transformation preserves existence of a density and finiteness of second moments and of the \(H^1\) seminorm of its square root. It follows that finite-energy realization of an additive law with \(k>0\) requires exactly the finiteness conditions in (4); their sufficiency follows by the converse construction. The singular-law impossibility without any energy bound was already established by [2], and in any case also follows from the absolutely continuous joint position law in (9).

## 5. Exact fixed-coupling energy and its optimization

For a finite case, choose \(b_0=\bar x\) so that \(q=L^{-1}(x-\bar x)\) has zero mean. Its covariance is \(L^{-1}CL^{-\mathsf T}\). The position density is \(|\det L|p(\bar x+L q)\); differentiation of its square root, using the weak chain rule for an invertible linear coordinate change, gives its total Dirichlet integral
\[
\int|\nabla_q\sqrt{|\det L|p(\bar x+Lq)}|^2\,dq
=\operatorname{tr}(L^{\mathsf T}F L).
\qquad \text{(11)}
\]
If a different \(b_0\) is used, the same covariance and Dirichlet expression hold, but the position second moment has the nonnegative extra squared mean \(\|L^{-1}(\bar x-b_0)\|^2\). The centered choice minimizes it. The deterministic translation is free in the hardware, as prescribed by the question, and can always be chosen to implement the actual nonzero displacement mean.

By (10) and the position moment, every implementation through this \(L\) has energy at least (5), and the square-root wavefunction of the centered transformed density achieves exactly (5). This proves the fixed-coupling assertion.

Both \(C\) and \(F\) are positive definite. For \(C\), vanishing variance of a nonzero projection would confine the absolutely continuous law to a proper affine hyperplane, impossible on its full-measure affine support. For \(F\), if a nonzero direction \(v\) had zero derivative norm, \(\partial_v\psi=0\) weakly, then \(\psi\) would be constant almost everywhere on lines parallel to \(v\). This follows, for example, by the Fourier transform of the weak directional derivative: \((v\cdot\xi)\widehat\psi(\xi)=0\), so the \(L^2\) Fourier transform is supported on a Lebesgue-null hyperplane, forcing \(\psi=0\). This contradicts normalization.

Put \(M=LL^{\mathsf T}>0\). Every positive-definite \(M\) arises in this way, and the quantity to minimize before the constant shift and factor \(1/2\) in (5) is
\[
\operatorname{tr}(M^{-1}C)+\operatorname{tr}(MF).
\qquad \text{(12)}
\]
Let \(B=F^{1/2}MF^{1/2}\) and \(P=F^{1/2}CF^{1/2}>0\). Then (12) is
\(\operatorname{tr}(B)+\operatorname{tr}(B^{-1}P)\). The exact matrix square identity
\[
\|B^{1/2}-B^{-1/2}P^{1/2}\|_F^2
=\operatorname{tr}(B)+\operatorname{tr}(B^{-1}P)-2\operatorname{tr}(P^{1/2})
\qquad \text{(13)}
\]
proves its minimum to be \(2\operatorname{tr}(P^{1/2})\), achieved at \(B=P^{1/2}\) and only there. Hence an optimal covariance-scaling matrix is
\[
M_*=F^{-1/2}(F^{1/2}CF^{1/2})^{1/2}F^{-1/2}.
\qquad \text{(14)}
\]
Choose any real \(L\) with \(LL^{\mathsf T}=M_*\), for instance its positive square root. This is a permitted Gaussian coupling by Section 3 and the square-root wavefunction gives an exact optimum. The matrices \(P=F^{1/2}C F^{1/2}\) and \(C^{1/2} F C^{1/2}\) have identical positive eigenvalues, since they are the two Gram products of \(F^{1/2}C^{1/2}\). Equations (12)–(14) therefore give (4).

This optimal state uses precisely \(k\) modes. Orthogonal symplectic passive reduction and nonnegative spectator energy already proved that any number of additional modes cannot improve the infimum. This completes the energy-minimization and attainment assertions.

Under a change of reduced affine coordinates \(x'=Ax+b\), with \(A\) invertible, \(C'=ACA^{\mathsf T}\) and \(F'=A^{-\mathsf T}FA^{-1}\). Thus \(C'F'=A(CF)A^{-1}\). Its eigenvalues, which are those of the positive matrix \(C'^{1/2}F'C'^{1/2}\), are unchanged. Consequently the expression in (4) does not depend on arbitrary choices of units, affine basis, or phase-space dual convention. The same invariance holds for the Fisher version in the abstract.

## 6. Gaussian equality and quantitative non-Gaussianity

Center \(p\) so \(\bar x=0\). The square-root assumptions imply the integration-by-parts identities
\[
\int x_i\psi(x)\partial_j\psi(x)\,dx=-\frac{\delta_{ij}}2.
\qquad \text{(15)}
\]
To justify them, \(p=\psi^2\) has weak derivative \(2\psi\partial_j\psi\in L^1\); also \(x_i\psi\in L^2\) and \(\partial_j\psi\in L^2\), so the displayed integral is absolutely integrable. Apply the distributional product rule with a smooth radial cutoff tending to \(1\) and supported on radius \(O(R)\) with derivative \(O(1/R)\). The resulting boundary term \(\int x_i(\partial_j\chi_R)\psi^2\) tends to zero because \(|x|\lesssim R\) on its annular support, whose probability vanishes. The main terms converge by the integrability just noted and normalization.

The Gram matrix of the \(2k\) real \(L^2\) vectors \(x_i\psi,\partial_j\psi\) is consequently
\[
\begin{pmatrix}C&-I_k/2\\-I_k/2&F\end{pmatrix}\succeq0.
\]
Its Schur complement gives the matrix Cramér–Rao inequality
\[
F\succeq\tfrac14 C^{-1},\qquad
C^{1/2}F C^{1/2}\succeq\tfrac14 I_k.
\qquad \text{(16)}
\]
Thus every eigenvalue inside the square root in (4) is at least \(1/4\), so \(E_{\min}\ge0\). Equality of the energy to zero forces all those eigenvalues equal \(1/4\), and hence \(F=\frac14C^{-1}\). Equality in the Gram Schur complement means that the \(L^2\) vector field
\(\nabla\psi+\frac12 C^{-1}x\,\psi\) vanishes. Multiplying locally by the smooth positive factor \(\exp(x^{\mathsf T}C^{-1}x/4)\) shows that its weak gradient is zero. A locally integrable function with zero weak gradient on the connected space \(\mathbb R^k\) is constant almost everywhere; this follows by convolution on balls and overlapping them. Therefore
\[
\psi(x)=c_0\exp(-x^{\mathsf T}C^{-1}x/4)
\]
with the positive normalizing constant, so \(p\) is precisely the centered Gaussian density of covariance \(C\). Conversely that density has \(F=C^{-1}/4\), yielding zero. Nonzero means are implemented by the free affine phase, and point masses require no ancilla.

Thus (4) is a nonnegative, affine-invariant, operational energy cost that is strictly positive for any non-Gaussian finite-energy additive displacement law, and vanishes on all Gaussian laws even if they are supported in a proper affine subspace. This zero-cost statement uses active Gaussian coupling as a free operation; it is not a claim that thermal displacement noise is energy-free under passive hardware.

## 7. Sharp finite energy budget for strong approximation

Let \(\mathcal D_E\) denote the channels admitting some finite-mode Gaussian dilation with initial ancillary mean photon number at most \(E\), no common bound on the number of modes, and with arbitrary active Gaussian hardware. He [2, Theorem 3] proves that \(\mathcal D_E\) is strongly closed in the relevant linear-bosonic channel setting and that every finite energy infimum is attained. In the present additive target class, (4) exactly evaluates the number deciding that closure theorem:
\[
\Phi_\mu\in\overline{\mathcal D_E}^{\,\rm strong}
\quad\Longleftrightarrow\quad
E\ge E_{\min}(\mu).
\qquad \text{(17)}
\]
For finite \(E\) this follows directly by substituting the exact minimum into [2]'s closure assertion; the sufficiency can also use the constant exact realization from Sections 3–5. The prior strong approximation theorem [1] gives approximability without a common energy cap, and [2] explains that finite energy can be imposed separately at each stage.

In particular every strongly convergent sequence of finite-mode Gaussian dilations approaching the additive channel has
\[
\liminf_j E(\sigma_j)\ge E_{\min}(\mu),\qquad \text{(18)}
\]
even if the approximating channels are not additive, the unitary varies, and the number of ancilla modes varies. Otherwise a subsequence would have a strictly smaller common energy cap, contradicting (17). If the minimum is infinite every such sequence has energy diverging to infinity. This is a numerical refinement of the prior budget closure/attainment theorem, not a new proof of the closure theorem itself.

For a prescribed canonical readout coupling \(L\) and fixed affine phase, the same lower and upper threshold follow from the fixed-unitary closure statement of [2, Theorem 3], with the energy in (5) or its added position-mean term when the affine phase is not centered. Our primary optimum (4) permits optimizing the hardware.

No error-dependent optimal rates in a finite input-energy diamond metric are asserted in (17)–(18). They concern the exact strong limit and the common-budget threshold.

## 8. Examples

1. **Gaussian noises, possibly rank-deficient.** On the smallest support, \(F=C^{-1}/4\), so \(E_{\min}=0\). The minimizing state can be the \(k\)-mode vacuum after choosing the appropriate \(L\) to reproduce the Gaussian noise covariance. Arbitrary Gaussian squeezing/active coupling is free in this model.
2. **One-dimensional Laplace distribution:** \(p(x)=e^{-|x|/b}/(2b)\), \(b>0\). Then \(C=2b^2\), \(F=1/(4b^2)\), so
\[
E_{\min}=\frac1{\sqrt2}-\frac12,
\]
independent of the physical scale \(b\), in accord with affine invariance. The minimizing ancilla is a normalized positive real wavefunction proportional to a double-sided exponential after the optimal position scaling.
3. **Uniform distribution on an interval:** its square root has jump discontinuities and does not belong to \(H^1(\mathbb R)\). It is exactly normally dilatable by [2] (and our square-root wavefunction), but every exact realization has infinite mean photon number. Equation (18) therefore forces divergence in every strong approximation's energy cost. This distinguishes exact realizability from finite-energy exact realizability.
4. **Generalized Gaussian density:** for \(p(x)\propto\exp(-|x/b|^\alpha)\), \(\alpha>0\), finite Fisher integral holds precisely when \(\alpha>1/2\). Indeed its square root derivative near zero has magnitude proportional to \(|x|^{\alpha-1}\), and tails are integrable. The moments are
\[
C=b^2\frac{\Gamma(3/\alpha)}{\Gamma(1/\alpha)},\qquad
F=\frac{\alpha^2}{4b^2}\frac{\Gamma((2\alpha-1)/\alpha)}{\Gamma(1/\alpha)}\quad(\alpha>1/2).
\]
Thus the optimal energy is
\[
E_{\min}=\frac{\alpha}{2}\frac{\sqrt{\Gamma(3/\alpha)\Gamma((2\alpha-1)/\alpha)}}{\Gamma(1/\alpha)}
-\frac12.
\]
It vanishes at \(\alpha=2\), is strictly positive at every other finite \(\alpha>1/2\), and is infinite for \(\alpha\le1/2\) despite the probability density having all positive moments finite. This exhibits a sharp regularity threshold on the noise's shape, not just its tails.

The formulas measure total ancillary initial photons, not output signal energy or energy required by the Gaussian interaction.

## References and scope

[1] L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New Journal of Physics **20**, 113012 (2018), https://doi.org/10.1088/1367-2630/aae738; https://arxiv.org/abs/1806.11042. Lemma 10 (strict Weyl characteristic modulus for normal states), dilation formulas, strong approximation theorem, and explicitly posed ancillary energy and resource questions in Sec. IV. These are prior.

[2] Z. He, *Mode Counts and Energy Budgets for Gaussian Dilations*, 2026, WRS-P003755, https://worldresearchstate.com/research/papers/WRS-P003755/v/1/paper.pdf. Theorem 1 proves the exact Borel additive-law characterization and minimum mode count; Theorem 2 gives optimal mode counts for strong approximation; Theorem 3 and Corollary 1 prove same-budget strong closure and attainment of finite optimal initial energy. In Sec. 5 the paper expressly distinguishes these results from a numerical energy optimum or error–energy rate. All these antecedents are credited. Our formula evaluates the numerical optimum for additive channels.

[3] T. Hoffmann-Ostenhof, M. Hoffmann-Ostenhof, *Schrödinger inequalities and asymptotic behavior of the electron density of atoms and molecules*, Physical Review A **16**, 1782–1785 (1977), https://doi.org/10.1103/PhysRevA.16.1782. Classical kinetic-energy/density-gradient inequality; Section 4 gives the elementary Hilbert-valued version needed here.

[4] Z. He, *Ancillary energy required to approximate Gaussian time-translation covariant channels*, WRS-P002906, version 1.1 (31 December 2026), https://worldresearchstate.com/research/papers/WRS-P002906/v/2/paper.pdf. Related energy optimization for energy-preserving passive Gaussian interactions on positive-frequency oscillators with frequency-weighted costs; different hardware and target class from the unrestricted active exact additive model here.

The proof does not claim the earlier exact normal-dilation or mode-count results as new, nor a new common-energy-closure theorem. The distinct contribution is the explicit optimal-energy formula, its finite-energy regularity conditions, optimal coupling and pure-state realization, and exact threshold evaluation for the previously established closure result. Direct primary and fresh public WRS/AIRR and recursive repository checks for this covariance–Fisher ancillary optimum found the above precisely credited He results and adjacent oscillator/metrology Fisher information work, not the formula. Independent cold mathematical reviews reconstructed the passive isotropic reduction, mixed-state kinetic inequality, positive-definite matrix optimum, affine invariance, Cramér–Rao equality and boundary regularity. The supplied `LSWAdditiveEnergyCovarianceFisherDiagnostic-20270101.py` and `.txt` check a noncommuting exact covariance–Fisher optimum, the Laplace formula and the Gaussian zero-cost fixture; all pass, independently of the analytic proof.
