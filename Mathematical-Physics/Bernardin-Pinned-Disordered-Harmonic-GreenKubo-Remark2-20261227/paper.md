# Strict effective-mass Green–Kubo inequality for pinned noisy harmonic lattices

Candidate, 27 December 2026. Author proof only, independent mathematical and prior audits required. No public edits or external acceptance.

## Source and exact result

Cédric Bernardin, Thermal conductivity for a noisy disordered harmonic chain, J. Stat. Phys. 133 (2008), 417–433, DOI 10.1007/s10955-008-9620-1, arXiv:0808.0660v1 https://arxiv.org/pdf/0808.0660. Remark 2, physical p15, explicitly asks whether the homogenized infinite-volume Green–Kubo conductivity upper bound by the homogeneous mass 1/E(1/m_0) is an equality. The same remark separately expects equality between the quenched thermodynamic Green–Kubo limit and homogenized formula. Only the latter's comparison with homogeneous mass is addressed here; no quenched finite-volume limit is asserted.

For every dimension d≥1, pinning ν>0, spring strength ω>0, noise intensity γ>0, inverse temperature β>0, and a stationary ergodic mass law bounded 0<m_-≤m_x≤m_+<∞, the exact source homogenized conductivity in direction e_1 satisfies
\[
 \kappa_{\rm hom}^{11}(m)\le \kappa^{11}(\{1/\mathbb E[m_0^{-1}]\}),
\]
with equality if and only if all masses equal a deterministic constant a.s. In every nonconstant ergodic mass environment the inequality is strict, for every such γ and ν, not just weak disorder or weak noise. An explicit positive variational deficit is given below. Thus the source equality question has a negative answer already in the pinned model, and the full equality classification in that model. No unpinned statement is made.

The primary source already proves existence and positivity of homogenized conductivity (Theorem 1), the homogeneous formula (Section 4), and the upper bound (Lemma 2 and Remark 2). The only new assertion is strictness/equality classification and its quantitative witness. The proof uses the source exact resolvent variational identity, not a new Green–Kubo theorem. Related prior: Dhar–Venkateshan–Lebowitz arXiv:1009.3212v2 / Phys Rev E83 021108 (2011) improves bounds for **velocity-flip** noise and boundary NESS, different from the source's neighbor momentum-coordinate rotations. Bernardin–Huveneers arXiv:1111.6383v2 explicitly proves the weak-noise O(λ) and Θ(λ) behavior for pinned random onsite springs, **equal masses, individual velocity flips** (Sections 2.1, 6), not the present all-noise strictness for general stationary mass fields. Both are material context. Searches for exact source ID, Remark2 effective-mass equality, subsequent Bernardin and related literature did not find this exact classification; current GitHub main exact ID 0808.0660 and title/topic search zero matches. Specialist indexed archive queries require separate review; priority provisional.

## 1. Source Hamiltonian, current and Hilbert norm

Use source mass-normalized momenta π_x=p_x/√m_x. Put M_x=m_x^{-1}, M the diagonal matrix, K=ν I−ωΔ on ℓ²(Z^d) with nearest-neighbor lattice Laplacian, so ν I≤K≤(ν+4dω)I. Let B=S_{e_1}−S_{−e_1}, i.e. (Bq)_x=q_{x+e_1}−q_{x−e_1}, skew adjoint. It acts identically in each of the d displacement components. Hamiltonian
\[
 H=\tfrac12\sum_x|\pi_x|^2+\tfrac12\sum_x q_x\cdot(Kq)_x,
\quad
 A=\sum_x\sqrt{M_x}\big(\pi_x\cdot\partial_{q_x}-(Kq)_x\cdot\partial_{\pi_x}\big).
\]
Conditional Gibbs state μ_β has independent centered Gaussian π components variance β^{-1}, independent of the q components, each with covariance β^{-1}K^{-1}. It does not depend on the mass environment in these coordinates. The noise S is exactly the source's momentum-coordinate neighbor-rotation generator (physical pp3–4 Eq1 and Lemma3 p15); it acts only on momenta and Sπ_x^i=−π_x^i, so it acts as −1 on each function linear in π with coefficients depending only on q and masses. In particular S annihilates every q-only observable.

Use local current representative
\[
 j_x=-c_0\sqrt{M_x}\,\pi_x\cdot(Bq)_x
\]
with c_0 the fixed common nonzero source current normalization (printed p4 displays coefficient 1, while its p12 variance computation includes ω²; using c_0=1 or c_0=ω consistently has no effect on the strict comparison). Any common positive temperature normalization also cancels in the equality question. Define j=j_0, and R(λ)=⟪j,(λ−A−γS)^{-1}j⟫ for λ>0, the exact Hamiltonian part of source Eq9 before λ→0.

The translation seminorm in source p8 is
\[
 \langle\!\langle f,g\rangle\!\rangle
 =\sum_{z\in\mathbb Z^d}\mathbb E\big[\operatorname{Cov}_{\mu_\beta}(f,\tau_z g)\big],
\]
with shifts acting on environment and Gibbs variables, quotienting its null space and completing. Denote its norm by ||·||. The conditional centering (subtracting μ_β mean for each environment) matters; no mixing assumption on the masses is needed. All observables used below are local quadratic polynomials with uniformly bounded mass-dependent coefficients, conditionally centered. For pinned K, its inverse decays exponentially: K=k_0(I−ω Q/k_0) with k_0=ν+2dω and Q the adjacency of norm 2d, so Neumann series and finite propagation give decay at rate 2dω/k_0<1. Wick's identity then implies absolutely summable translated conditional covariances for these observables. The same holds for mixed πq quadratics, whose π contractions vanish unless supports overlap. Hence every displayed norm is finite.

Skewness of A and symmetry of S in the source seminorm follow from conditional Gibbs integration by parts and shift covariance; they hold for the local test observables used below. In more detail μ_β(Af)=0 and μ_β(Sf)=0, and A,S commute jointly with translations of configuration and environment. Termwise covariance integration by parts gives ⟪Af,g⟫=−⟪f,Ag⟫, ⟪Sf,g⟫=⟪f,Sg⟫ on local tests, as also used in source variational formula. Local polynomials are admissible there (the source uses them explicitly in Lemma2 p14–15); if a smooth cylinder core convention uses truncations, Gaussian cutoffs on the fixed local variables converge in generator and all these covariance norms, by Gaussian moments and exponential pinning covariance. No claim about arbitrary nonsummable test functions is needed.

## 2. A strictness witness from the Hamiltonian derivative

For finite-support cutoff of the total current, apply A to its local summands:
\[
 A j_x=c_0 M_x(Kq)_x\cdot(Bq)_x
       -c_0\sqrt{M_x}\pi_x\cdot
        (B\sqrt M\pi)_x.
\]
The second term is a translation coboundary: with
\(g_x=c_0\sqrt{M_xM_{x+e_1}}\pi_x\cdot\pi_{x+e_1}\),
it equals −g_x+g_{x−e_1}. Its class in translation seminorm vanishes (sum over shifts telescopes absolutely, or block boundary variance tends to zero per volume). Thus in that Hilbert space
\[
 Aj=w,\qquad w=c_0 M_0(Kq)_0\cdot(Bq)_0.
\]
The conditional Gibbs mean of w equals zero since Cov((Kq)_0,(Bq)_0)=β^{-1}B_{00}=0. The test w depends on q only, so Sw=0, while Aw is π-linear with q coefficients and S(Aw)=−Aw exactly. Its conditional Gibbs mean is zero as well.

We prove ||w||>0 for every nonconstant stationary ergodic law. Set Λ_L=[−L,L]^d∩Z^d, W_L=Σ_{x∈Λ_L}τ_x w. As above absolute conditional covariance summability and stationarity give
\[
 ||w||^2=\lim_{L\to\infty}|\Lambda_L|^{-1}
          \mathbb E\operatorname{Var}_{\mu_\beta}(W_L).
\]
For each fixed environment W_L is the sum over d components of finite quadratic forms in q, with real symmetric coefficient matrix c_0 C_L where
\[
 C_L=\tfrac12(K M I_{\Lambda_L} B - B M I_{\Lambda_L} K).
\]
All supports lie at distance at most one outside Λ_L. This sign is obtained from q^T K M I B q by transposing B and using B^T=−B. In the interior, separated by a fixed margin from the boundary, entries of C_L coincide with C=(KMB−BMK)/2. The finite covariance submatrix G of β^{-1}K^{-1} on this finite support is bounded below by g_*=β^{-1}/(ν+4dω) times identity (compression preserves this bound). For a centered Gaussian vector, Var(q^T C_L q)=2||G^{1/2} C_L G^{1/2}||_F²≥2g_*²||C_L||_F², by the least singular value bound on left and right multiplication. The variance over d independent components multiplies by d. Therefore
\[
 ||w||^2\ge2 d c_0^2 g_*^2
    \liminf_{L\to\infty}|\Lambda_L|^{-1}\mathbb E||C_L||_F².
\]
It is enough to find one bulk offset h for which E|C_{0,h}|²>0; each interior row contributes that entry squared, stationary expectation fixed, fraction of interior tends to 1.

First,
\[
 C_{x,x+e_1}=\tfrac12(\nu+2d\omega)(M_x-M_{x+e_1}).
\]
Indeed B directly connects x and x+e_1, and no two nearest-neighbor offdiagonal steps produce displacement e_1; only the diagonal K contributions survive. Thus if E(M_0−M_{e_1})²>0 then ||w||²>0. Otherwise equality M_x=M_{x+e_1} holds simultaneously for all x a.s. If some transverse e_j (2≤j≤d) has E(M_0−M_{e_j})²>0, use offset e_1+e_j:
\[
 C_{x,x+e_1+e_j}= -\tfrac{\omega}{2}
       (M_{x+e_j}-M_{x+e_1}).
\]
The only path through K then B uses intermediate x+e_j, and the path through B then K uses x+e_1. Under e_1 invariance the difference is M_{x+e_j}−M_x, giving positive norm. If neither case holds, stationarity and countability make all neighbor masses equal a.s., hence all masses equal a spatially constant random variable, which ergodicity makes deterministic. This proves strict norm positivity for every genuinely nonconstant admissible law, without iid or covariance mixing assumptions. For d=1 the first case already exhausts nonconstant ergodic laws.

## 3. The quantitative variational deficit

For λ>0 use precisely the source Lemma2 variational identity (physical p14):
\[
 R(\lambda)=\sup_u\{2\langle\!\langle u,j\rangle\!\rangle
     -||u||_{1,\lambda}²-||Au||_{-1,\lambda}²\},
\quad ||f||_{\pm1,\lambda}²=\langle\!\langle f,(\lambda-\gamma S)^{\pm1}f\rangle\!\rangle.
\]
Here u ranges over local smooth tests for which the variational terms are finite. Since Sj=−j, the unconstrained quadratic optimizer is u_0=j/(λ+γ). Completing the square gives
\[
 \frac{||j||²}{\lambda+\gamma}-R(\lambda)
 =\inf_u\big\{||u-u_0||_{1,\lambda}²+||Au||_{-1,\lambda}²\big\}.
\]
By skewness, Aj=w, and Sw=0, S Aw=−Aw, for every such u,
\[
 \frac{||w||²}{\lambda+\gamma}
 =\langle\!\langle Au_0,w\rangle\!\rangle
 \le ||Au||_{-1,\lambda}\sqrt\lambda\,||w||
      +||u-u_0||_{1,\lambda}\frac{||Aw||}{\sqrt{\lambda+\gamma}}.
\]
The first term is duality of the two Sobolev norms; for the second use −⟪u−u_0,Aw⟫ and the eigenvalue −1 of Aw under S. The identity Aj=w in the quotient was verified above; all pairings with the test w valid. Applying scalar Cauchy–Schwarz and taking the infimum yields the explicit deficit
\[
 \boxed{
 \frac{||j||²}{\lambda+\gamma}-R(\lambda)
 \ge
 \frac{||w||^4}{(\lambda+\gamma)
      [||Aw||²+\lambda(\lambda+\gamma)||w||²]} .}
\]
If ||w||>0, then ||Aw||>0, since −⟪j,Aw⟫=⟪Aj,w⟫=||w||². Hence λ↓0 gives positive lower bound ||w||^4/(γ||Aw||²). In fact this supplies a disorder-dependent quantitative bound independent of any small-noise, large-pinning or weak-disorder approximation.

## 4. Comparison to the homogeneous system

The source homogeneous comparator is exactly the dropped-antisymmetric-term upper bound at λ→0. To verify directly, E⟪j,j⟫ depends on masses only through E M_0: conditional Gaussian π independence makes translated j covariance vanish for every nonzero shift, and the q covariance is independent of mass. Thus ||j||² equals the squared current norm for homogeneous mass m_h=1/E M_0. For homogeneous masses, K and B commute and M is scalar, so C=0. Equivalently w itself is a translation coboundary (finite block quadratic matrix supported only near boundary, variance per volume→0 by uniform covariance upper bound). Its translation norm is zero. Hence Aj=0 in that system and choosing u=j/(λ+γ) attains the upper variational value exactly. This is also the source explicit homogeneous computation.

Bernardin Theorem1 gives existence of lim_{λ↓0}R(λ) for the source homogenized model, and homogeneous term noise γ/d is identical in both. With common normalization fixed, the displayed deficit therefore proves
\[
 \kappa^{11}(m_h)-\kappa_{\rm hom}^{11}(m)
 \ge \frac{||w||^4}{\gamma||Aw||²}>0
\]
for every nonconstant ergodic mass law (multiply by any common physical β² prefactor if using that alternative conductivity convention). Equal deterministic masses give equality. This proves the claimed classification.

This is equilibrium Green–Kubo comparison only. It does not assert optimal disorder design, a finite-chain NESS coefficient, any unpinned theorem, or experimentally measured heat conductivity. The mechanism is a strict variational loss: disorder makes the current Hamiltonian derivative a nonzero q-only observable in the noise kernel, and its next derivative lies in a uniformly damped noise eigenspace, preventing the homogeneous upper test from being approximately optimal.