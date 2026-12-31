# Geometry of inter-sector decoherence: exact quadratic--quartic dichotomy for affine Hamiltonian mismatch

**Abstract.** Strong symmetries reduce a finite-dimensional Lindblad equation to multiplicity-space diagonal dynamics and rectangular inter-sector coherences. Consider two initially equivalent primitive faithful sectors, retaining the same jump operators but detuning the Hamiltonian of one sector. In the fixed-noise setting we give a direct spectral derivation of the established Markov-information geometry of Guţă--Kiukas: the decay of its formerly protected coherence is locally quadratic in distance to the orbit of Hamiltonians related by noise-commuting unitaries and scalar shifts. The quadratic coefficient is an explicit stationary-state Dirichlet form of a Poisson-equation solution; its null directions are exactly the tangent directions to this orbit. Our main contribution is that for an affine Hamiltonian perturbation these directions have strictly positive **quartic** dephasing unless the perturbation is scalar, so no genuinely nontrivial affine perturbation has a higher-order coherence lifetime. Arbitrary analytic Hamiltonian paths admit an even-order law determined by their first transverse normal jet. We also give the corresponding rescaled coherence propagator and an explicit primitive dephasing-qubit example. This is a finite-dimensional mathematical result about a prescribed Lindblad generator, not a hardware-performance assertion.

## 1. Model and statement

Let $\mathcal H=\mathbb C^d$, $H=H^*$, and $L_1,\ldots,L_m$ be fixed jump operators. The Heisenberg Lindblad generator is
$$G(X)=i[H,X]+\sum_{k=1}^m\left(L_k^*XL_k-\tfrac12\{L_k^*L_k,X\}\right).$$
Assume $0$ is a simple eigenvalue with right eigenvector $I$, and all other eigenvalues have strictly negative real parts. Assume the dual Schrödinger generator has a faithful stationary density $\rho>0$, $\operatorname{Tr}\rho=1$. These hypotheses specify the primitive faithful case directly. Define $\langle X\rangle_\rho=\operatorname{Tr}(\rho X)$.

For a Hermitian Hamiltonian mismatch $V$ in the second of two otherwise identical sectors, the coherence block in the Heisenberg picture is
$$G_V(X)=G(X)-iXV. \tag{1}$$
It is respectively the upper-right block of the Heisenberg generator on $\mathcal H\oplus\mathcal H$ with Hamiltonian $H\oplus(H+V)$ and jumps $L_k\oplus L_k$. Thus it is the adjoint of the corresponding reduced Schrödinger coherence generator. This is a direct specialization of the multiplicity-space off-diagonal formula in Fei Liu, Jiahao Zhou and Jiayin Gu, *Open quantum systems with strong symmetries: Multiplicity-space reduction of steady states and spectra*, arXiv:2612.47812v1 (2026), actual Eqs.(3),(12) and Section IV. Their reduction is antecedent. More precisely, Guţă--Kiukas (2017), actual Eq. (24), gives the full paired-data Markov-covariance form, whose fixed-jump specialization is eight times the coherence-decay quadratic coefficient below. Their Theorem 1 and Appendix Lemma 2 characterize the equivalence orbit and cross peripheral eigenvalue; Lemma 1 and §5.3 give the free group action, horizontal space and quotient metric. Their §7.2 uses the same deformed generator for second-order semigroup scaling. These are explicit antecedents, not novelty claims. The main additional result here is the exact positive quartic coefficient in every non-scalar affine tangent and the exclusion of higher affine orders.

For small $V$, let $\lambda(V)$ be the unique eigenvalue of $G_V$ near zero, with $\lambda(0)=0$, and define the slow decay rate $\Gamma(V)=-\Re\lambda(V)$. For Hermitian $K$, let $Y_K=Y_K^*$ be the unique solution
$$G(Y_K)=K-\langle K\rangle_\rho I,\qquad \langle Y_K\rangle_\rho=0,$$
and put
$$\mathcal D(K)=\frac12\sum_k\operatorname{Tr}\big(\rho[L_k,Y_K]^*[L_k,Y_K]\big). \tag{2}$$
Let the noise commutant and its unitary group be
$$\mathcal N=\{Z:[Z,L_k]=[Z,L_k^*]=0\ \forall k\},\qquad
\mathcal U_{\mathcal N}=\{U\in\mathcal N:U^*U=UU^*=I\}.$$
Denote the Hamiltonian's orbit up to scalar by
$$\mathcal O=\{UHU^*+cI:U\in\mathcal U_{\mathcal N},\ c\in\mathbb R\},$$
and use the ordinary Hilbert--Schmidt norm and real Hilbert--Schmidt inner product on Hermitian matrices.

**Theorem 1 (quadratic form and orbit geometry).** For all small Hermitian $V$, $\lambda(V)$ is analytic in the real matrix coordinates and is the only slow eigenvalue; the others stay separated to its left by a fixed negative spectral bound. One has
$$\lambda(\epsilon K)=-i\epsilon\langle K\rangle_\rho
+\epsilon^2\langle Y_K(K-\langle K\rangle_\rho I)\rangle_\rho+O(\epsilon^3),\tag{3}$$
$$\Gamma(V)=\mathcal D(V)+O(\|V\|^3),\quad
\ker\mathcal D=\mathbb RI+\{i[H,Z]:Z=Z^*\in\mathcal N\}. \tag{4}$$
Here the kernel means the real null space of the nonnegative quadratic form on Hermitian matrices.

Moreover there is a local analytic noise-commuting unitary gauge (and scalar subtraction) that sends the Hamiltonian mismatch to a normal residual $W(V)$ orthogonal to the tangent space of the noise-unitary orbit, with $\operatorname{Tr}W(V)=0$, such that
$$\Gamma(V)=\mathcal D(W(V))+O(\|W(V)\|^3),$$
$$\operatorname{dist}_{\rm HS}(H+V,\mathcal O)=\|W(V)\|_{\rm HS}+O(\|W(V)\|_{\rm HS}^2). \tag{5}$$
In particular there are constants $0<c<C<\infty$ so that
$$c\operatorname{dist}_{\rm HS}(H+V,\mathcal O)^2
\le\Gamma(V)\le C\operatorname{dist}_{\rm HS}(H+V,\mathcal O)^2 \tag{6}$$
near $V=0$, and the slow decay rate vanishes there precisely on the orbit. The constants may depend on the fixed primitive generator. They do not constitute a uniform many-body gap estimate.

**Theorem 2 (analytic paths and affine dichotomy).** For a real-analytic Hermitian path $V(\epsilon)$ with $V(0)=0$, either $H+V(\epsilon)$ lies in $\mathcal O$ for all sufficiently small $\epsilon$, in which case $\Gamma=0$, or its first nonzero normal jet is
$$W(V(\epsilon))=\epsilon^r W_r+O(\epsilon^{r+1}),\qquad r\ge1,\quad W_r\ne0,$$
and
$$\Gamma(V(\epsilon))=\epsilon^{2r}\mathcal D(W_r)+O(|\epsilon|^{2r+1}),\qquad \mathcal D(W_r)>0. \tag{7}$$
The corresponding eigenmode survives on the inverse decay time scale: for $0<s_0\le s\le S<\infty$,
$$e^{-i\operatorname{Im}\lambda(V(\epsilon))s/\epsilon^{2r}}
e^{(s/\epsilon^{2r})G_{V(\epsilon)}}
\longrightarrow e^{-s\mathcal D(W_r)}P_0$$
in operator norm uniformly on that interval, where $P_0(X)=\langle X\rangle_\rho I$. The scalar phase compensation uses the actual eigenvalue, not merely its first-order approximation.

For an affine mismatch $V(\epsilon)=\epsilon K$, there is the following exhaustive dichotomy plus the trivial case.

- If $\mathcal D(K)>0$, then $\Gamma(\epsilon K)=\mathcal D(K)\epsilon^2+O(|\epsilon|^3)$.
- If $\mathcal D(K)=0$ but $K$ is not scalar, put $Y=Y_K$ and $K_2=\tfrac12[Y,[Y,H]]$. Then
$$\Gamma(\epsilon K)=\mathcal D(K_2)\epsilon^4+O(|\epsilon|^5),\qquad\mathcal D(K_2)>0. \tag{8}$$
- If $K$ is scalar, then $\lambda(\epsilon K)=-i\epsilon K_{11}$ exactly and $\Gamma(\epsilon K)=0$.

In particular no non-scalar affine Hamiltonian-only contrast between two initially identical primitive faithful sectors produces a leading real decay order strictly higher than four.

## 2. Dirichlet form and exact quadratic coefficient

The subspace $\{X:\langle X\rangle_\rho=0\}$ is $G$-invariant and the restriction of $G$ to it is invertible by the hypotheses. Thus the equation defining $Y_K$ has exactly one solution on it. Because $G$ preserves adjoints, the solution is Hermitian for Hermitian $K$.

For every complex matrix $X$, expand the Lindblad formula to obtain
$$G(X^*X)-G(X^*)X-X^*G(X)=\sum_k[L_k,X]^*[L_k,X]. \tag{9}$$
The Hamiltonian derivation cancels, and the identity for the dissipator follows by ordinary multiplication. Taking the stationary expectation and using $G(X^*)=G(X)^*$ yields
$$-\Re\langle X^*G(X)\rangle_\rho
=\frac12\sum_k\langle[L_k,X]^*[L_k,X]\rangle_\rho. \tag{10}$$
This is the usual faithful-state dissipative identity; no detailed balance or normality of $G$ is required.

The simple eigenvalue and its spectral projection depend analytically on the matrix entries of $V$ near zero by finite-dimensional simple-root perturbation theory (equivalently the local Riesz projection). Normalize its right eigenvector $X(V)$ by $\langle X(V)\rangle_\rho=1$. For $V=\epsilon K$, (1) gives $G_\epsilon X(\epsilon)=\lambda(\epsilon)X(\epsilon)$. Applying $\langle\cdot\rangle_\rho$ shows $\lambda'(0)=-i\langle K\rangle_\rho$. Comparing first order in the eigenvector equation gives $G X'(0)=i(K-\langle K\rangle_\rho I)$, and the normalization gives $X'(0)=iY_K$. At second order, applying stationary expectation again eliminates the second-order $G$ term and gives the coefficient $\langle Y_K K\rangle_\rho$, which equals the coefficient in (3) because $Y_K$ is centered. This proves (3). Equation (10) applied to Hermitian $Y_K$ shows that its real part is $-\mathcal D(K)$. Since $V$ ranges over a finite-dimensional real vector space and the eigenbranch is analytic, the directional first and second coefficients so computed identify its first two Taylor polynomials, with a uniform cubic remainder near zero:
$$-\Re\lambda(V)=\mathcal D(V)+O(\|V\|^3).$$
The form is nonnegative and quadratic by linearity of $K\mapsto Y_K$.

Faithfulness of $\rho$ implies $\mathcal D(K)=0$ if and only if $[L_k,Y_K]=0$ for every $k$. For Hermitian $Y_K$ this also means commuting with $L_k^*$, so $Y_K\in\mathcal N$ and its dissipative part vanishes. Hence $K-\langle K\rangle_\rho I=i[H,Y_K]$. Conversely if $K=cI+i[H,Z]$ with Hermitian $Z\in\mathcal N$, then $G(Z)=i[H,Z]$, so its stationary expectation is zero and the uniquely centered $Y_K=Z-\langle Z\rangle_\rho I$ commutes with the jumps. The form vanishes. This proves the null-space identity in (4).

All other eigenvalues of $G_V$ remain in a fixed strictly left half-plane for small $V$ by continuity of the finite-dimensional spectrum and the gap at $V=0$. Nonpositive real parts also follow globally from the embedding into a unital completely positive semigroup on the direct sum (and hence its operator-norm contraction), although near zero the results below give a more precise sign.

## 3. Noise-commuting gauge and normal coordinates

First, if $U\in\mathcal U_{\mathcal N}$ changes the second Hamiltonian to $U(H+V)U^*$, the coherence generator is intertwined with the old one by $X\mapsto XU^*$, since $U$ commutes with all jumps and their adjoints. Adding a scalar $cI$ to the second Hamiltonian subtracts $ic$ from the cross generator, changing no real eigenvalues. In particular $\Gamma$ is invariant under these simultaneous mismatch changes whenever the compared slow branch stays isolated, as it does near orbit representatives considered below.

Remove the ordinary trace scalar $V^0=V-(\operatorname{Tr}V/d)I$. Let
$$\mathcal T=\{i[Z,H]:Z=Z^*\in\mathcal N\}$$
be the tangent space at $H$, within the traceless Hermitian space, and denote by $\mathcal T^\perp$ its orthogonal complement within that traceless space. On the real Lie coordinate space $\mathfrak n_0=\{Z=Z^*\in\mathcal N:\operatorname{Tr}Z=0\}$ the map $Z\mapsto i[Z,H]$ is an isomorphism onto $\mathcal T$. Indeed its only possible kernel would commute with $H$ and all jumps and adjoints, hence would be annihilated by $G$; simplicity of the kernel forces it scalar, and tracelessness forces zero. Surjectivity is the definition of the tangent space.

Define a smooth real-analytic map
$$\Phi(Z,V^0)=\Pi_{\mathcal T}\left(e^{iZ}(H+V^0)e^{-iZ}-H\right).$$
At $(0,0)$ its derivative in $Z$ is the above isomorphism $i[Z,H]$. The real analytic implicit function theorem yields a uniquely chosen small $Z=Z(V^0)\in\mathfrak n_0$ with $Z(0)=0$ and $\Phi=0$. Define
$$W(V)=e^{iZ(V^0)}(H+V^0)e^{-iZ(V^0)}-H.$$
It is real analytic, traceless, lies in $\mathcal T^\perp$, and tends to zero with $V$. The same construction is interpreted with trivial $Z=0$ if $\mathfrak n_0=\{0\}$. Gauge invariance and scalar invariance give $\Gamma(V)=\Gamma(W(V))$, and the expansion from Section 2 proves the first assertion in (5). By (4), the null space of $\mathcal D$ inside the traceless Hermitian space is precisely $\mathcal T$ (the sign of the commutator does not affect the span). Thus $\mathcal D$ is strictly positive definite on $\mathcal T^\perp$ when that space is nonzero. On its finite-dimensional unit sphere it has a positive minimum and finite maximum, so $\Gamma(V)\asymp\|W(V)\|^2$ for small nonzero $W$. For zero $W$ the two block generators coincide after a scalar and unitary adjustment, and $\Gamma=0$. If the normal space is zero only the latter case occurs locally.

We now relate the normal residual to the genuine distance, not only to the chosen gauge. Scalar optimization in the Hilbert--Schmidt distance from $H+V$ to $UHU^*+cI$ fixes $c=\operatorname{Tr}V/d$. Therefore this distance equals $\operatorname{dist}(H+W,\mathcal O_0)$ with $\mathcal O_0=\{UHU^*:U\in\mathcal U_{\mathcal N}\}$, by unitary invariance of the norm and the orbit. Clearly it is at most $\|W\|$ because $H\in\mathcal O_0$.

For the reverse relation, let $Q\in\mathcal O_0$ be a closest point to $H+W$ (the orbit is compact). Then $\|Q-H\|\le2\|W\|$. Every such orbit point sufficiently close to $H$ can be written $Q=e^{iZ'}He^{-iZ'}$ for a small traceless Hermitian $Z'\in\mathcal N$, with $\|Z'\|\le C\|Q-H\|$. Here are the details. The stabilizer in the noise-unitary group of $H$ consists exactly of scalar unitaries, since a stabilizing unitary belongs to the kernel of $G$. If a sequence of orbit points approaches $H$, compactness allows a subsequence of representing unitaries approaching a stabilizing unitary, which after removing its scalar phase approaches $I$. The local matrix logarithm is then a small Hermitian element of $\mathcal N$ after multiplication by $1/i$; subtract its trace scalar without changing conjugation. This proves existence of arbitrarily small coordinates for sufficiently close orbit points, by contradiction via sequences. The Taylor expansion of conjugation at zero has injective derivative on $\mathfrak n_0$, with a quantitative lower bound on the norm of that derivative. Therefore for small $Z'$, $\|e^{iZ'}He^{-iZ'}-H\|\ge c'\|Z'\|$, proving the coordinate bound. When the coordinate space is zero the orbit is a singleton and the claim is immediate.

The same Taylor expansion gives $Q-H=i[Z',H]+O(\|Z'\|^2)$. The first term is tangent. Since $W\perp\mathcal T$,
$$\|H+W-Q\|\ge\|\Pi_{\mathcal T^\perp}(H+W-Q)\|
\ge\|W\|-C\|W\|^2.$$
All these differences are traceless. This proves the second formula of (5) and hence (6). Thus the slow decaying mode is controlled locally by a quadratic metric normal to the exact Hamiltonian equivalence orbit. The exact Dirichlet quadratic form supplies the coefficient and resolves its degenerate tangent directions.

## 4. Analytic-path decay and affine quartic strictness

For a real-analytic Hermitian path with $V(0)=0$, composition with the analytic gauge above gives an analytic normal residual $W(V(\epsilon))$. If all its Taylor coefficients vanish, it vanishes identically near zero; then the original second Hamiltonian lies in the equivalence orbit and no decay occurs. Otherwise its first nonzero coefficient $W_r$ lies in the normal space and is nonzero. The normal positivity and (5) yield
$$\Gamma(V(\epsilon))=\mathcal D(\epsilon^rW_r+O(\epsilon^{r+1}))+O(|\epsilon|^{3r})
=\epsilon^{2r}\mathcal D(W_r)+O(|\epsilon|^{2r+1}),$$
since $r\ge1$. This proves (7).

For the affine family the generic case follows immediately from (4). Suppose instead $\mathcal D(K)=0$ but $K$ is not scalar. Set $Y=Y_K\in\mathcal N$, $\mu=\langle K\rangle_\rho$, $K_c=K-\mu I=i[H,Y]$. Remove the scalar $\epsilon\mu I$ and use the noise-commuting gauge $U=e^{i\epsilon Y}$. The Baker--Campbell--Hausdorff expansion is
$$\begin{aligned}
U(H+\epsilon K_c)U^*&=H+\epsilon(K_c+i[Y,H])+\epsilon^2\big(i[Y,K_c]-\tfrac12[Y,[Y,H]]\big)+O(|\epsilon|^3)\\
&=H+\frac{\epsilon^2}{2}[Y,[Y,H]]+O(|\epsilon|^3)\\
&=H+\epsilon^2 K_2+O(|\epsilon|^3).
\end{aligned}$$
In the second line, $K_c=-i[Y,H]$ cancels the first order and $i[Y,K_c]=[Y,[Y,H]]$. The second-order Hermitian residual is traceless, and moreover
$$\operatorname{Tr}(HK_2)=\tfrac12\operatorname{Tr}\big([H,Y][Y,H]\big)
=\tfrac12\|[Y,H]\|_{\rm HS}^2>0,$$
because the non-scalar centered mismatch is nonzero. If $\mathcal D(K_2)=0$, (4) would imply $K_2=cI+i[H,Z_2]$ for Hermitian $Z_2$ commuting with the noise. Tracelessness gives $c=0$, while cyclicity gives $\operatorname{Tr}(Hi[H,Z_2])=0$, contradicting the strictly positive trace above. Hence $\mathcal D(K_2)>0$. By scalar and gauge invariance and the quadratic expansion from Section 2 applied to $\epsilon^2K_2+O(\epsilon^3)$, its decay is exactly (8). This excludes every higher leading order for nontrivial affine Hamiltonian-only detuning. For $K=cI$, (1) is $G-i\epsilon cI_{\rm super}$ and the eigenvalue is exactly $-i\epsilon c$ with no decay, completing the dichotomy.

For the coherence time-scale statement, let $P(V)$ denote the analytic spectral projection onto the simple eigenvalue $\lambda(V)$; $P(V)\to P_0$ where $P_0(X)=\langle X\rangle_\rho I$. The remaining spectral set lies uniformly in $\Re z\le-g$ for some $g>0$ near $V=0$. In finite dimension one can choose a fixed bounded contour encircling this remaining spectrum and lying to the left of $\Re z=-g/2$ with uniformly bounded resolvent along it for all sufficiently small $V$ (use a large rectangular contour avoiding the isolated slow eigenvalue and continuity/compactness). The matrix exponential contour formula on the fast spectral projection then gives
$$\|e^{tG_V}(I-P(V))\|\le C e^{-gt/2},\qquad t\ge0.$$
The slow contribution is exactly $e^{t\lambda(V)}P(V)$. For $t=s/\epsilon^{2r}$, (7) gives the asserted uniform limit on $s\in[s_0,S]$ after multiplication by $e^{-it\operatorname{Im}\lambda(V)}$. No uniform approximation through the initial fast boundary layer $s=0$ is claimed.

## 5. Exact inter-sector peripheral mode criterion

For context we give the algebraic zero/peripheral criterion in the general two-sector primitive faithful setting. This is a special consequence of the established faithful-state strong-dynamical-symmetry theory of Buča--Booker--Jaksch (Theorem 2 of arXiv:2103.01808v5), not a claim of a new general peripheral theorem.

Let sectors $a,b$ have possibly distinct multiplicity dimensions, Hamiltonians $H_a,H_b$ and paired jump lists $L_{k,a},L_{k,b}$. Assume both diagonal Heisenberg generators have simple zero kernel and faithful stationary states. The full direct sum has a faithful block-diagonal stationary state, using a positive mixture of these states. Its cross Heisenberg block has a purely imaginary eigenvalue $i\omega$ if and only if the dimensions are equal and there is a unitary $U:\mathcal H_b\to\mathcal H_a$ satisfying
$$L_{k,a}U=UL_{k,b},\quad L_{k,a}^*U=UL_{k,b}^*,\quad H_aU-UH_b=\omega U. \tag{11}$$
If it exists, the frequency is unique and the eigenspace is one dimensional for that cross block. In particular a steady cross coherence exists precisely when the two primitive multiplicity-space data are intertwined in this sense with zero Hamiltonian offset.

To prove the necessity, regard a cross eigenoperator $X$ as an off-diagonal matrix in the full direct sum. Apply (10) with the faithful direct-sum stationary state to $X$, and to its adjoint, which has eigenvalue $-i\omega$. Both yield zero dissipative forms, forcing $[L_k,X]=[L_k^*,X]=0$ in full matrix notation. The dissipator now vanishes on $X$, so its eigenvalue equation is the Hamiltonian intertwining relation in (11). Thus $X^*X$ on sector $b$ and $XX^*$ on sector $a$ commute with the corresponding jumps, adjoints and Hamiltonian. They lie in the diagonal fixed kernels and so are positive scalars times identity by simplicity; neither vanishes since $X\ne0$. Hence the dimensions are equal and $X$ is a nonzero scalar times a unitary. Conversely (11) directly gives $G_{ab}(U)=i\omega U$ because the dissipator cancels. The frequency is determined by taking the trace of $U^*H_aU-H_b=\omega I$. If two unitaries satisfy (11) their product $U^*U'$ in sector $b$ commutes with all its data, hence lies in the scalar fixed kernel. This gives the one-dimensional eigenspace; semisimplicity of a peripheral eigenvalue also follows from boundedness of the full unital completely positive evolution. This confirms the exact equivalence orbit used in the local identical-noise model.

The reduction formula of Liu--Zhou--Gu weights each such cross-kernel dimension by representation-space dimensions. The present calculation gives more concrete primitive conditions for persistent coherences and, in Theorems 1--2, their quantitative geometric decay under Hamiltonian mismatch. In particular a faithful primitive sector cannot supply a nontrivial noise-commuting/Hamiltonian-commuting observable, although its noise commutant alone may be nontrivial.

## 6. Explicit quartic example

Take a two-dimensional multiplicity space, Pauli matrices $X,Y,Z$, positive constants $\gamma,\Omega$, Hamiltonian $H=\Omega X$, and a single jump $L=\sqrt\gamma Z$. The stationary density is $I/2$. The Heisenberg generator has
$$G(X)=-2\gamma X,\qquad G(Y)=-2\gamma Y-2\Omega Z,\qquad G(Z)=2\Omega Y.$$
The two eigenvalues of the latter $Y,Z$ subsystem satisfy $z^2+2\gamma z+4\Omega^2=0$, hence have strictly negative real parts. This proves the required primitive faithful conditions.

Choose the affine contrast $K=2\Omega Y=i[H,Z]$. The Poisson solution in (2) is $Y_K=Z$, which commutes with $L$; therefore $\mathcal D(K)=0$. The second-order gauge residual is $K_2=\tfrac12[Z,[Z,H]]=2\Omega X$, with centered Poisson solution $Y_{K_2}=-(\Omega/\gamma)X$. Thus
$$[L,Y_{K_2}]=-2i\frac{\Omega}{\sqrt\gamma}Y,\qquad
\mathcal D(K_2)=2\Omega^2/\gamma.$$
By (8) the coherence's actual leading decay is
$$\Gamma(\epsilon K)=\frac{2\Omega^2}{\gamma}\epsilon^4+O(|\epsilon|^5).$$
This is a finite-dimensional exact quartic coefficient despite an affine non-scalar Hamiltonian perturbation. The example invokes no additional weak-coupling or experimental assumptions beyond the specified Lindblad model.

## 7. Antecedents and scope

- Fei Liu, Jiahao Zhou, Jiayin Gu, *Open quantum systems with strong symmetries: Multiplicity-space reduction of steady states and spectra*, arXiv:2612.47812v1 (2026), https://arxiv.org/html/2612.47812v1 . The reduced coherence equation (3) and its adjoint (12), kernel degeneracy and block interpretation are antecedents.
- B. Buča, C. Booker, D. Jaksch, *Algebraic Theory of Quantum Synchronization and Limit Cycles under Dissipation*, SciPost Phys. 12, 097 (2022), arXiv:2103.01808v5, https://arxiv.org/html/2103.01808 . Actual Theorem 2 gives the faithful-state strong dynamical symmetry condition; Theorem 3 and Corollary 5 establish first-order imaginary/second-order stability properties of perturbed peripheral eigenvalues. The general primitive two-sector criterion and absence of a linear real decay are not claimed as new.
- K. Macieszczak, M. Guţă, I. Lesanovsky, J. P. Garrahan, *Towards a Theory of Metastability in Open Quantum Dynamics*, Phys. Rev. Lett. 116, 240404 (2016), DOI10.1103/PhysRevLett.116.240404, arXiv:1512.05801, is a spectral-separation antecedent.
- M. Guţă and J. Kiukas, *Information geometry and local asymptotic normality for multi-parameter estimation of quantum Markov dynamics*, J. Math. Phys. 58, 052201 (2017), DOI 10.1063/1.4982958, https://arxiv.org/abs/1601.04355 . Actual Theorem 1, Lemma 1, Appendix Lemma 2 and Eqs. (18), (24), (26) give exactly the full paired-data orbit, cross peripheral criterion, tangent and Markov covariance (Fisher-information rate). Section 7.2 uses the deformed generator and second-order semigroup perturbation. Equation (2) here is one eighth of their Fisher-information rate when the jumps are fixed.
- Classical finite-dimensional eigenvalue perturbation theory, the faithful-state dissipative identity, and fixed/decoherence-free algebras are standard ingredients.

The Guţă--Kiukas information geometry is an exact antecedent to the quadratic Poisson form, its tangent nullspace, and local normal orbital interpretation. Our distinct main claim is the exact non-scalar affine quadratic-or-quartic dichotomy, the strict second-order transverse obstruction and positive quartic coefficient, together with its direct fixed-noise cross-coherence formulation. The analytic normal-jet lifetime is a local consequence of the established geometry and the spectral calculation, not a claim of first information-geometric normal form. The paired jump list is held fixed; an independent change of the jump representation in one sector would change its physical inter-sector coherence block and is not allowed by the hypotheses. There is no arbitrary weak-symmetry-breaking, gapless thermodynamic, nonfaithful-state or hardware lifetime assertion.
