# Sharp lead light-cone speed and transient-current bound in partition-free transport (Conjecture 2.6)

**Post-audit status (December 26, 2026):** Mathematical proof completed two independent cold checks, [independent-audit.md](independent-audit.md) and [probability-audit.md](probability-audit.md). Pre-status proof SHA-256 fc9676b46dd0b5c9ef9841d1513df0f9eb725de80c541402878d3586a6b097c3. Candidate wording below describes prior audit status and is superseded for internal mathematical review only. External verification and first-priority status remain outstanding. [Priority review](priority-screen.md).

Candidate 26 December 2026. Source H. D. Cornean, C. Gianesello, V. A. Zagrebnov, A partition-free approach to transient and steady-state charge currents, J. Phys. A43 474011 (2010), DOI10.1088/1751-8113/43/47/474011, arXiv:1005.3914v1 https://arxiv.org/pdf/1005.3914, Conjecture2.6 Eq(2.17), printed p5, and Theorem2.4(ii). Direct source one-particle norm commutator, not interacting CAR many-body norm. Prove exact conjecture with sharp infimum group speed 2t_L independent sample, coupling, bias switch, plus explicit transient actual current upper bound. No strict vanishing outside cone, no lower current amplitude or endpoint velocity claim. Standard LR and free wavepacket propagation are prior. In particular Chen–Lucas–Yin Rep Prog Phys86 116001 (2023), arXiv:2303.07386v2 §8.1 Eq8.10–11 exactly gives single-particle probability exponential bound with sinh exponent and speed 2h for homogeneous nearest-neighbor model, and §3 Eq3.15–16 free dispersion/group velocity. Kato–Rosenblum finite-rank scattering theorem is classical, used in source. The present proof is a prior-aware exact application/generalization to original finite arbitrary sample, switched lead bias, source's half-line projection commutator and actual initially correlated equilibrium current. No first-priority claim on basic weighted speed method.

Exact repo code search 1005.3914 zero at 18:26 UTC. Direct source and author-target search found original theorem and general propagation work including same-author Zagrebnov et al 1103.1122 general irreversible many-body LR; no direct exact context solution found. Indexed WRS/aiXiv searches no matching exact target. Priority provisional. No hardware or signal-speed claim outside quantum lattice model.

## 1. Actual source model and theorem

Hilbert space H=l²(Γ)⊕l²(N_1)⊕l²(N_2), Γ finite sample, N_α={0,1,...}, sample arbitrary bounded selfadjoint H_S, each lead H_Lα=t_L(S+S†) Dirichlet at −1, t_L>0. Sample–lead coupling H_T=τΣ_α(|0_α><S_α|+h.c.), τ>0, source Eqs2.1–2.4. Time-dependent H(t)=H+vφ(t)P_1, v>0, continuous real φ zero before0 and equal1 after t1, P_1 projects onto whole lead1, source Eq2.6–7. Denote U(t,s) unitary propagator and U(t)=U(t,0). Let P_n=P_2^{(n)} project onto lead2 indices j≥n. Define R(x)=j for x=j_2, R=0 elsewhere. A is any bounded observable supported in a finite neighborhood of sample: A=Π A Π for projection Π onto finite set there; assume R≤R_A on support. Source conjectures ||[A,U(t)*P_n U(t)]||≤C exp(−M(n−νt)).

**Theorem 1.** For every μ>0, t≥s,
    ||P_n U(t,s) Q_R|| ≤ exp[−μ(n−R)+2 t_L sinh(μ)(t−s)],          (1)
where Q_R projects onto x with R(x)≤R (may include entire lead1). In particular
    ||[A,U(t)*P_nU(t)]|| ≤ 2||A|| exp[−μ(n−R_A)+2 t_L sinh(μ)t].     (2)
This proves source Conj2.6 for every velocity ν>2 t_L (choose small μ with 2t_L sinh μ / μ < ν). Constants depend on support and observable, but speed/rate independent of H_S, τ, v, φ, t1, finite sample cardinality. No assumption of real sample Hamiltonian. Optimized outside cone, writing a=(n−R)/t>2t_L,
    ||P_n U(t,s) Q_R|| ≤ exp[−(t−s) I((n−R)/(t−s))] if a replaced by (n−R)/(t−s),
    I(a)= a arcosh(a/(2t_L))−√(a²−(2t_L)²).
Take t>s for rate form. For commutator (2) analogous prefactor. I is positive for a>2t_L and behaves (2/3)t_L^−1/2(a−2t_L)^{3/2} to leading order as a↓2t_L. This is bound, not exact rate for sample. For t=s direct projection zero if n>R.

**Theorem 2.** Sharp infimum speed: for every fixed actual model H_S,τ,v,φ,t1 as above and each 0≤ν<2t_L, there exists a finite-support rank-one orthogonal projection A and a sequence n(t) with n(t)/t→a∈(ν,2t_L) for which
    liminf_{t→∞} ||[A,U(t)*P_{n(t)} U(t)]||>0.
Thus no such ν can work for every local A, with any C,M>0 even depending on A. Exact infimum allowable velocity is 2t_L. A may depend on speed/model and its finite neighborhood radius is not fixed in advance. No assertion that every local A attains maximal speed or that μ>0 works at velocity exactly2t_L.

**Theorem 3.** Actual transient equilibrium current I(t,n)=Tr[ρ(t)j_n], ρ(t)=U(t) f(H) U(t)*, source Eqs2.5,2.8,2.9,2.12, obeys for n≥1
    |I(t,n)| ≤ 4 t_L ||f(H)|| ||V||_∞ [e^{2t_L sinh μ t}−1]/[2t_L sinh μ] · exp[−μ(n−1)]                           (3)
for each μ>0, V(t)=vφ(t)P_1. Thus Theorem2.4(ii) is strengthened to an exponential cone for every velocity >2t_L, including all inverse temperatures β∈[0,∞] and both signs of equilibrium chemical potential. The proof uses stationary correlations of the original coupled system, not initially factorized bath states. This is an upper bound only; at β=0 current is identically zero and may be zero in other parameters.

## 2. Exponential conjugation (Theorem 1)

Use bounded weight W_L=e^{μ min(R,L)}, L≥n. Conjugated generator H_μ,L(t)=W_L H(t) W_L^-1. Only edges between neighboring lead2 sites can change under conjugation: R=0 on both sample and contact 0_2, so sample–lead bond unchanged, all lead1/sample terms and time-dependent diagonal potential unchanged. Along lead2 edge j,j+1, conjugated upper/lower hopping t_L e^{±μ Δ}, Δ=min(j+1,L)−min(j,L)∈[0,1]. Thus anti-Hermitian part (H_μ,L−H_μ,L†)/(2i) has offdiagonal magnitude t_L |sinh(μΔ)|≤t_L sinh μ, and at most two such per row/column. Schur norm bound ≤2t_L sinh μ. This remains exact for complex sample H_S because unchanged selfadjoint terms contribute zero.

For ψ(t)=W_L U(t,s)W_L^-1 ξ, differential norm square d||ψ||²/dt=2<ψ,Im H_μ,L ψ>≤4t_L sinh μ ||ψ||² (use physical convention or real part of −i generator). Gronwall yields ||W_L U W_L^-1||≤e^{2t_L sinh μ (t−s)}. Insert projections P_n and Q_R, commuting with W_L, bound ||P_n W_L^-1||≤e^−μn and ||W_LQ_R||≤e^μR; no unbounded-conjugation domain issue as arbitrary finite L≥n. This proves (1). For A=ΠAΠ, both A U* P_n U and U*P_n U A bounded by ||A|| ||P_nUΠ|| using adjoint and U isometry. Sum gives (2). Optimize μ≥0 to get rate I. Expand arcosh at a/(2t_L)=1, or differentiate I'(a)=arcosh(a/(2t_L))~√((a−2t_L)/t_L) and integrate to obtain expansion. Bound speed inf since sinh μ/μ→1.

## 3. Sharpness for actual switched system (Theorem 2)

We use classical Kato–Rosenblum wave operator existence for trace-class additive perturbations, not a new general scattering theorem. After t1, H_v=H+vP_1. Let H_{0,v}=H_S⊕(H_L1+v I)⊕H_L2 be disconnected comparison. Difference H_T finite rank. Its ac subspace contains entire two lead spaces (sine transform), and wave operator
    W_+=s-lim_{T→∞} e^{i T H_v} e^{-i T H_{0,v}} P_ac(H_{0,v})
exists and is isometric on that ac subspace. Completeness not needed. Consequently for each f in the sum of lead spaces,
    ||e^{-i T H_v} W_+ f−e^{-i T H_{0,v}} f||→0.
Exact post-switch U(t)=e^{-i(t−t1)H_v} U(t1).

For free half-line H_L2 on N, asymptotic position velocity for any nonzero ψ∈l²(N) has distribution 2t_L sin k under sine-transform spectral probability |Sψ(k)|² dk (normalized on k∈(0,π)). Self-contained proof: embed isometrically into odd subspace of l²(Z) via ψ(j) at +(j+1) and −ψ(j) at −(j+1), each with factor1/√2; free full-line hopping leaves this odd subspace invariant, Dirichlet at0. The half-line j+1 distribution corresponds to absolute position. Under full Fourier transform normalized on [−π,π], H becomes multiplication ε(k)=2t_L cos k. Let X be integer position; characteristic function of X/T for state e^{-iTH}ψ is Fourier inner product between Fourier wavefunction at k and at k±u/T with phase exp(iT(ε(k)−ε(k±u/T))). By L² translation continuity and uniform convergence of phase to exp(∓i u ε'(k)), it converges to ∫ |ψ̂(k)|² exp(±i u ε'(k)) dk. Sign depends convention and irrelevant after absolute value. This gives weak convergence by characteristic function theorem; odd extension implies |ε'|=2t_L sin k under sine density. Since continuous sin and L² densities, level sets at any 0<a<2t_L measure zero; hence tail probabilities converge there. Position offset1 is negligible. Lead1 constant bias multiplies phase only, and comparison projection onto lead2 ignores lead1.

Fix ν<2t_L and a∈(ν,2t_L). Choose normalized f_R on lead2 whose sine transform supported in compact interval around π/2 where 2t_L sin k>a. Choose arbitrary normalized f_L on lead1. Let f=(f_L+f_R)/√2. For n(t)=floor(at), T=t−t1, threshold n/T→a, and free comparison tail ||P_{n(t)} e^{-i T H_{0,v}}f||→1/√2. Now ψ_*=U(t1)*W_+f unit vector (not necessarily compact). By density approximate by finitely supported unit ψ with ||ψ−ψ_*||<δ, e.g. δ=1/10. Then uniformly under unitary evolution/projection, using wave operator,
    | ||P_{n(t)}U(t)ψ|| − ||P_{n(t)}e^{-i T H_{0,v}}f|| |≤δ+o(1).
Thus p_t=||P_{n(t)}U(t)ψ||² bounded away0,1. Set A=|ψ><ψ| supported in finite neighborhood (take radius encompassing finite support). For projection Q_t=U(t)*P_n U(t), p_t=<ψ,Q_tψ>, commutator exact norm sqrt(p_t(1−p_t)): decompose Q_tψ=p_t ψ+v⊥, ||v||²=p_t−p_t², and commutator is rank≤2 with offdiagonal vector v and adjoint. Therefore liminf positive. Yet if (2.17) held for all local A with ν<A-independent below a, RHS C e^{-M(n−νt)}→0 for this A, contradiction. No need construct plane wave in interacting infinite lattice. This proves sharpness for each fixed original finite sample and nonzero switched bias, not merely zero-bias homogeneous special case.

## 4. Actual transient current (Theorem 3)

For n≥1, j_n=i[H,P_n] exactly the crossing of bond n−1,n in lead2 (source2.9), supported in rank-two projection Π_n and trace norm2t_L. Initial expectation zero: for any integer k≥0, [H^{k+1},P_n]=Σ_{j=0}^k H^j[H,P_n]H^{k−j} trace-class. Its trace is0 since commutator with orthogonal P is off-diagonal w.r.t. P⊕(I−P), and trace-class offdiagonal blocks have zero trace. By cyclicity of trace with one trace-class factor, every summand trace equals Tr[H^k[H,P_n]]. Hence trace is0. Polynomial approximation gives Tr f(H)j_n=0 for continuous bounded f on bounded spectrum. For zero-temperature Fermi step approximate by uniformly bounded continuous functions converging pointwise everywhere, including prescribed value at jump; functional calculus strong convergence and j_n trace class give zero as well. β=0 constant obvious. No real H_S assumption and no trace of infinite charge used.

Unperturbed U_0(t)=e^{-itH} leaves f(H) invariant. Bounded-potential Duhamel identity
    U(t)−U_0(t)=−i∫₀ᵗ U(t,s)V(s)U_0(s)ds.
Since V=P1 V P1, P1 support R=0, Eq(1) (projecting to Π_n subset P_{n−1}) gives
    ||Π_n[U−U_0]||≤ ||V||∞ e^{−μ(n−1)}∫₀ᵗ e^{2t_L sinhμ(t−s)}ds
     = ||V||∞ e^{−μ(n−1)}(e^{2t_L sinhμ t}−1)/(2t_L sinhμ).
For ρ−f(H) expand difference as (U−U0)f(H) U*+U0 f(H)(U−U0)*, sandwich Π_n, get norm ≤2||f(H)|| ||Π_n(U−U0)||. Trace against j_n, norm≤2t_L, proves (3). Constants independent of spectral gap, temperature step smoothness, all source switch values bounded. This actual result is transient propagation from initially coupled equilibrium, which is stronger than mere group velocity for test commutator.

## 5. Scope

One-particle exact source conjecture solved affirmative via prior standard weighted locality methods with model-specific sharpness and actual current bound. Infimum speed does not assert strict compact propagation nor exponential at exactly threshold (front broadening may matter), nor lower bound on actual current for arbitrary state, nor long-time Floquet transport source other open issues. No many-body interacting extension. Independent cold audits and specialist priority check pending.
