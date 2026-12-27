# Shrinking-interval heat control: all-time optimal recovery, exact norm-constant convergence, and operator-norm strengthening

AI-assisted companion dated 27 December 2026. Independent and complementary internal audits passed. The base manuscript is the separately prepared *Shrinking-interval heat observation and control: exact 1D constants, arithmetic phase, and optimal control convergence*, with prior source and rational/irrational arithmetic estimates. This companion independently exploits its established mode estimates in a direct recovery argument. No extra named count or hardware claim.

## Source and scope

Cyril Letrouit, *From internal to pointwise control for the 1D heat equation and minimal control time*, Systems & Control Letters 133 (2019) 104549, https://doi.org/10.1016/j.sysconle.2019.104549, arXiv:2002.02398v1 https://arxiv.org/pdf/2002.02398. Theorem 3 on physical PDF p4 states weak subsequential limit for arbitrary normalized bounded internal null-controls and §1.3 third bullet asks optimality and removal of extraction. Its intended scope must be distinguished: for optimal internal controls, the answer is affirmative for every T>0 whenever the initial state is point-controllable, even at or below the global point observability time. For arbitrary bounded nonoptimal controls the literal stronger assertion is false; we give an exact counterexample. The first §1.3 bullet asks normalized constants above threshold. Our exact limit holds all T; it equals zero when point observation is nonobservable. This does not characterize point control at the critical time.

Use final-state norm and unsquared observation, as in source Lemma1 and p6 test squared constant, rather than literal printed contradictory initial-data normalization on p2. Source Theorem3 rescales by ε and reports δ^{-1}∫_{−δ}^{δ} across the reference window. Our dz/2 convention below corresponds to physical rescaling 2ε and exactly the displayed source average. Source Fattorini–Russell biorthogonal estimates (Lemma2) and Dolecki critical-time statement (Theorem4) are prior. We credit the base manuscript's mode norm and compact point operator estimates, which are restated with short proofs for self-contained reading. Direct author publication list https://www.imo.universite-paris-saclay.fr/~cyril.letrouit/research.html and ordinary source/title/optimal-control searches found no identical all-time recovery lemma. Related 2026 arXiv:2609.14622 treats homogenization with fixed observation interval and oscillating diffusion, a different problem. Priority remains provisional, no first-claim or accepted correction.

## 1. Statements

Fix x0∈(0,1), T>0, Ω=(0,1), eigenfunctions φ_n(x)=√2 sin(nπx), eigenvalues λ_n=π²n², Dirichlet semigroup S_t. Set Eε=(x0−ε,x0+ε), 0<ε<dist(x0,∂Ω), and H=L²((0,T)×(−1,1), dt dz/2), norm ||·||. Let
\[
 J_\varepsilon a(t,z)=S_ta(x_0+\varepsilon z),\qquad
 J_0 a(t,z)=S_ta(x_0).
\]
Write Cε*=inf_{a≠0} ||Jεa||/||S_Ta||, C0 the analogous point constant. Physical interval constant C(T,ε)=√(2ε) Cε*.

(A) For every fixed T>0 and x0,
\[
 \lim_{\varepsilon\downarrow0}C_\varepsilon^* = C_0.
\]
Consequently ε^{-1/2}C(T,ε)→√2 C0, with positive limit exactly when the point is observable at time T. This includes critical T but does not decide if critical-time observability holds.

(B) For every u∈L²(Ω) admitting a point L² null-control in time T, write f0(t) for its unique minimum-norm point control and fε(t,x) for the unique minimum-norm physical internal control on Eε in time T. Then
\[
 2\varepsilon f_\varepsilon(t,x_0+\varepsilon z)\ \longrightarrow f_0(t)
 \quad\text{strongly in }H
\]
along the full ε→0. Moreover
\[
 \sqrt{2\varepsilon}\,\|f_\varepsilon\|_{L^2(dt\,dx)}
 \ \le\ \|f_0\|_{L^2(dt)}+C_T\varepsilon\|u\|_2.
\tag{1}
\]
If no L² point control exists for u, the normalized optimal norms diverge to ∞ (source Theorem2, also immediate from weak feasibility). Thus no subsequence or extra regularity is needed in the entire point-controllable domain.

(C) Above Dolecki time T>T0, where T0=limsup_n(−log|sin(nπx0)|)/λ_n, the maps u↦2ε fε(·,x0+ε·) converge in operator norm from L²(Ω) to H to u↦f0(·) (constant in z). No operator-norm assertion at critical time without compactness. Below threshold only point-controllable u have such finite limiting optimum.

## 2. Exact normalized moment formulation

Time reverse physical controls, and write normalized interval variable Fε(t,z)=2ε fε(T−t,x0+ε z). A physical null-control is equivalent, by the Fourier solution and the bounded observation map, to
\[
 \int_0^T e^{-\lambda_n t}
   \int_{-1}^1 F_\varepsilon(t,z)\phi_n(x_0+\varepsilon z)\,\frac{dz}2\,dt
 =-e^{-\lambda_nT}u_n,\qquad n\ge1.
\tag{2}
\]
Here u_n=⟨u,φ_n⟩. Normalized ||Fε||=√(2ε)||fε||physical, so minimizers correspond. The point analogous moment system is φ_n(x0)∫_0^T e^{-λ_nt}F0(t)dt=−e^{-λ_nT}u_n, with F0=f0(T−t). This follows directly by applying Fourier coefficients to the mild controlled state; point evaluation is bounded as an L²-time observation, since |S_ta(x)|≤(2Σ_n e^{-2λ_nt})^{1/2}||a||≤C_T(1+t^{-1/4})||a|| and squared bound integrable. Thus the adjoint input-to-state map is well-defined, and (2) is sufficient for null final state by completeness of φ_n.

Let Hε=closure span of Jε observations in H, and H0=closure span of J0 observations, lifted to H as z-independent. Moment solutions differ by Hε^⊥ or H0^⊥; the minimum norm feasible element is uniquely the orthogonal projection of any feasible element onto the respective closed span. At a rational x0, H0 uses only n with φ_n(x0)≠0; no completeness of all exponentials in L²(0,T) is assumed.

Let q_n∈L²(0,T) be the prior Fattorini–Russell biorthogonal family satisfying ∫_0^T q_n(t)e^{-λ_j t}dt=δ_nj and ||q_n||≤C_T exp(C_T n) (source Lemma2). Define
\[
 M_{\varepsilon,n}^2=\int_{-1}^1|\phi_n(x_0+\varepsilon z)|^2\,dz/2.
\]
The sine addition formula and symmetry give (h=nπε, θ=nπx0)
\[
 M_{\varepsilon,n}^2=2\sin^2\theta\,\operatorname{avg}\cos^2(hz)
                    +2\cos^2\theta\,\operatorname{avg}\sin^2(hz).
\]
For h≤1, cosine avg≥cos²1>0 and sine avg≥c h²; if sin²θ≥1/2 its summand also bounds h². For h≥1 both avgs≥1/2−1/(4h)≥1/4. Thus Mε,n≥c max(|sinθ|,min(h,1)). In particular M≥c ε (for ε≤1 and n≥1). The explicit series
\[
 -\sum_{n\ge1} e^{-\lambda_nT}u_n q_n(t)
                \frac{\phi_n(x_0+\varepsilon z)}{M_{\varepsilon,n}^2}
\]
is absolutely convergent in H: sum norms≤C_T ε^{-1}||u|| by Cauchy–Schwarz against exp(−λ_nT+C_Tn). It satisfies (2) by temporal biorthogonality and hence proves interval null-controllability directly. In point-observable case, normalized minimum cost operator norm is exactly 1/C0; for interval always 1/Cε*. This is elementary Hilbert duality: on span observations define L(Ja)=S_Ta, extends bounded iff C>0, and norm is 1/C. For each u, the negative adjoint −L*u is the unique minimum norm moment solution. For C0=0, some initial data not point-controllable, but min norm for each controllable datum is still given by projection, with no globally bounded operator required.

## 3. Recovery in every point-controllable case

Suppose F0 is the minimum norm reversed control at x0 for u. Embed F0 as a z-independent function in H. Since average_z φ_n(x0+εz)=φ_n(x0)sinc(nπε), where sinc(h)=sin(h)/h, it satisfies (2) with right-hand side multiplied by sinc(h). This identity still holds for nodal modes because their point feasibility forces u_n=0.

Define the correction
\[
 R_\varepsilon(t,z)=
 -\sum_{n\ge1} e^{-\lambda_nT}u_n(1-\operatorname{sinc}(n\pi\varepsilon))q_n(t)
 \frac{\phi_n(x_0+\varepsilon z)}{M_{\varepsilon,n}^2}.
\tag{3}
\]
Its norm is bounded by
\[
 \sum_{n\ge1} e^{-\lambda_nT}|u_n|
     C_T e^{C_Tn}\frac{|1-\operatorname{sinc}(n\pi\varepsilon)|}{M_{\varepsilon,n}}
 \ \le C_T\varepsilon\|u\|_2.
\tag{4}
\]
In fact |1−sinc h|≤C min(h²,1) and M≥c min(h,1), so their quotient ≤C min(h,1)≤C nε; Cauchy–Schwarz with Gaussian spectral decay gives (4). Constants depend only on T, not location or arithmetic. This also justifies absolute norm convergence in (3). Integrate termwise against the bounded nth observation; time biorthogonality makes every other term vanish, and the nth spatial squared average is M². Therefore F0+Rε satisfies the exact interval constraints (2). Minimality immediately gives (1).

The minimum normalized reversed Fε equals Pε(F0+Rε), with Pε orthogonal projection onto Hε. Meanwhile dist_H(F0,Hε)→0: F0 belongs to H0 as the minimum norm point control, so approximate it by J0a for some finite Fourier sequence a (using linearity and density). For any fixed such a, Jεa→J0a strongly in H by continuity of finitely many eigenfunctions. Therefore
\[
 \|F_\varepsilon-F_0\|_H
 \le\|(I-P_\varepsilon)F_0\|_H+\|R_\varepsilon\|_H
 \longrightarrow0.
\tag{5}
\]
No subsequence, no initial-state regularity, and no T>T0 restriction. Reversing time gives (B). It also gives strong convergence of the physical integrated control ∫_{Eε} fε(t,x)dx to f0 by the contraction of spatial averaging. In source's reference window (−δ,δ) this limiting physical integral is exactly δ^{-1}∫ φ(t,x)dx.

If no point L² control exists but a sequence of normalized internal controls were bounded, a weakly convergent subsequence Fε_j⇀F in H would satisfy point moments by testing (2) with fixed n, since φ_n(x0+εz)→φ_n(x0) strongly and the sequence bounded. Its spatial average would be a feasible L² point control, contradiction. This recovers source Theorem2 and gives the exact dichotomy at every T.

## 4. All-time observation constants and operator convergence

The fixed finite observation tests Jεa→J0a imply limsup Cε*≤C0, since the infimum C0 can be tested on finite Fourier sequences (observation and terminal maps bounded on L², terminal norm nonzero for nonzero a). Thus if C0=0 nonnegativity yields (A). If C0>0, the point minimum control for every u exists with ||F0||≤(1/C0)||u||. Recovery (4) gives
\[
 1/C_\varepsilon^*=\sup_{\|u\|\le1}\|F_\varepsilon(u)\|
 \le 1/C_0+C_T\varepsilon.
\]
Hence liminf Cε*≥C0, proving (A) also at observable critical times.

For T>T0 choose δ>0 with T0+δ<T. Sine lower bound |sin(nπx0)|≥cδ e^{-(T0+δ)λ_n} holds for all n. The point terminal map L0 on H0 has nth coefficient
\[
 (L_0y)_n=e^{-\lambda_nT}\langle q_n,y\rangle/\phi_n(x_0),
\]
where y is identified as a time function. The uniform square-summable coefficient envelope obtained from FR bounds and this sine lower bound shows L0 is bounded and compact: finite-mode spatial truncations converge in operator norm. Hence the point minimum reversed-control map K0=−L0* is compact. The unit-ball image has compact closure in H0. The projection error ||(I−Pε)F|| tends to zero for each F∈H0 as above, and is uniformly Lipschitz in F (projection complement norm≤1). Finite nets now give
\[
 \sup_{\|u\|_2\le1}\|(I-P_\varepsilon)K_0u\|_H\to0.
\]
Together with (4) and Fε=Pε(K0u+Rε(u)), proves operator-norm convergence (C). This also implies prior above-threshold uniform convergence of optimal norms and individual full controls; it genuinely strengthens to the control maps themselves.

## 5. Literal arbitrary-control caveat and exact counterexample

Let E be closed span of e^{-π²n²t}, n≥1, in L²(0,T). Classical Müntz–Szász completeness theorem for exponentials on a finite interval gives E≠L² because Σ 1/(π²n²)<∞; see e.g. Zuazua's controllability notes, https://paginaspersonales.deusto.es/enrique.zuazua/documentos_public/archivos/personal/notes/Topics-PDE-Control.pdf, p142 inside printed Chapter 2, explicitly the heat sequence example. Take h∈E^⊥ nonzero. For initial datum u=0, normalized reversed controls Fε(t,z)=h(t) satisfy all internal constraints (2) for every ε, with uniformly bounded normalized norms. Indeed the nth time moment ∫e^{-λ_nt}h(t)=0 annihilates the spatial factor. These are feasible null-controls but not minimum norm, whose unique optimum for u=0 is zero. Their full limit is h, not optimal. Moreover choosing Fε(t,z)=(-1)^j h(t) on ε∈(ε_{j+1},ε_j] for any decreasing sequence ε_j→0 gives no full weak limit (test h). Each subsequence of fixed sign has weak limit ±h and spatial average a feasible, nonoptimal point null-control for zero. Thus source Theorem3's actual subsequential assertion remains correct, whereas a literal extension to arbitrary controls of both optimality and no-subsequence fails. The natural and abstract-indicated optimal-control conjecture is precisely answered by (B), including at/below threshold for controllable data.

No higher-dimensional observation theorem, no classification at T=T0, no accepted erratum, and no external priority claim.