# Exact equal-boundary controllability obstruction for the bistable reaction–diffusion equation

**Verification update, 26 December 2026:** two separate independent internal mathematical audits of this exact proof passed. Original frozen source SHA256 `926bc5f4ae8323ac0d39e2a375e4b774173b04638b19032b70741a5fc45585e0`; editorial status/credit update only, theorem/proof unchanged. External acceptance and priority provisional.
26 Dec 2026. Two independent cold mathematical audits passed, not an accepted erratum. Source Camille Pouchol, Emmanuel Trélat, Enrique Zuazua, Phase portrait control for 1D monostable and bistable reaction-diffusion equations, Nonlinearity 32 (2019) 884–909, DOI10.1088/1361-6544/aaf07e, arXiv1805.10786 https://arxiv.org/pdf/1805.10786. Direct PDF printed pp2,24–27 (Eq1, finite-time definition, Theorem2, Fig9 and §4.3 Same controls on both sides). Exact finite-time controllability is defined for every admissible initial data with y(T,·)=constant exactly. §4.3 explicitly asks whether the finite-time theta result still holds with equal boundary controls. In §4.2/Fig9 the authors specifically simulated equal controls for the nonsymmetric initial function y0(x)=0.1 x/L+0.8(1−x/L) and inferred an approximate minimum time about five times the two-control time. The exact unrestricted claim is false; we provide the precise symmetry obstruction and a quantitative residual lower bound for that very initial function. This does not refute approximate simulation or asymptotic stabilization.

Important prior: Domènec Ruiz-Balet, Enrique Zuazua, Control of reaction-diffusion models in biology and social sciences, Mathematical Control and Related Fields12(4), 955–1038, DOI10.3934/mcrf.2022032, publisher https://www.aimsciences.org/article/doi/10.3934/mcrf.2022032. Their author manuscript https://dcn.nat.fau.eu/wp-content/uploads/NotesSichuan-DRuizBalet_EZuazua.pdf printed p50 Remark8.4 explicitly states symmetry of initial data suffices for their Theorem8.2 using symmetric controls; Remark8.5 makes the half-interval Dirichlet–Neumann equivalence explicit; §7.1.2 constructs the connected symmetric stationary path by middle shooting (earlier 2021 version at https://cmc.deusto.eus/wp-content/uploads/2021/10/Notes-Sichuan-v2.pdf remarks8.5–8.6). Thus the positive symmetric case is already known and credited. Our negative arbitrary-nonsymmetric classification follows via classical backward uniqueness (we give a short elementary frequency proof) and comparison, not a new general backward-uniqueness theorem.

Current repository exact ID1805.10786 search zero. Focused direct source and equal-control asymmetric/backward-uniqueness searches located original and above lecture notes but not an explicit matching negative answer. Priority remains provisional; no claim all prior specialist repositories searched. 

## Statement

Let L>0, μ>0 and f∈C¹([0,1]) with f(0)=f(1)=0. On (0,L) consider
 y_t−μ y_{xx}=f(y), y(t,0)=y(t,L)=u(t)∈[0,1],
 y(0,x)=y0(x)∈[0,1] a.e.,
with measurable bounded controls as in source. Bounded weak/mild solutions exist uniquely and stay in [0,1] by comparison (extend f globally Lipschitz if desired). For every finite T>0,
             y(T,x)=y(T,L−x) a.e. implies y0(x)=y0(L−x) a.e.       (1)
The converse for symmetry alone follows by forward uniqueness, so reflection symmetry at a finite time is equivalent to initial reflection symmetry for every such control. In particular no nonsymmetric initial condition can be driven exactly to any constant (including intermediate bistable theta) in any finite time with equal controls, irrespective of L or basin of attraction. The universal equal-control exact theta conjecture in the source is false even for L<L* where its two-independent-control theorem is true. For symmetric data, the positive prior cited above applies: under their bistable hypotheses, controllability to theta with equal controls holds whenever the zero-boundary trajectory tends to zero; in particular for all symmetric admissible initial data if L<L* (rescale L by 1/√μ). We do not claim this positive half is new.

For the original paper's Fig9 initial datum y0(x)=0.8−0.7x/L and any constant target theta, there is an explicit positive residual bound for every equal control and finite T:
      ||y(T,·)−theta||∞ ≥ (0.35/π) exp[−(4μπ²/L²+M)T],          (2)
where M=max_{[0,1]} |f'|. Thus any numerical trajectory satisfying tolerance δ in this norm must take at least log[(0.35/π)/δ]/(4μπ²/L²+M) whenever δ<0.35/π; exact equality impossible. This lower bound may be tiny at large times, and imposes no obstruction to asymptotic approach.

## Reflection and bounded-potential reduction

Define w(t,x)=y(t,x)−y(t,L−x). By subtracting the reflected equation, w obeys the linear parabolic equation
 w_t−μ w_{xx}=c(t,x) w,   w(t,0)=w(t,L)=0,
 c(t,x)=∫_0^1 f'(s y(t,x)+(1−s)y(t,L−x)) ds.
The coefficient is a measurable function satisfying |c|≤M uniformly. The initial contrast w0 belongs to L². The cancellation of boundary values holds also for merely bounded measurable identical boundary controls; no time regularity or compatibility at t=0 needed. The homogeneous difference is the unique L² mild solution of the bounded-potential Dirichlet equation, continuous in L² including t=0. This follows either by the source weak uniqueness and variation of constants or testing the difference equation in the Dirichlet eigenbasis.

We now prove elementary backward uniqueness in this exact setting.

Let A=−μ d²/dx² be the nonnegative self-adjoint Dirichlet Laplacian on L²(0,L). Then w'=−Aw+cw. If w0≠0, choose sufficiently small t0>0 with w(t0)≠0 and w(t0)∈D(A^{1/2}). Such t0 exist by L² continuity and ordinary energy regularity L²_t H¹_0. For clarity these regularities need not be assumed for original inhomogeneous-boundary y: after subtraction, w's homogeneous equation and bounded coefficient give directly
 w∈C_t L² ∩L²_t D(A^{1/2}), and on [t0,T] with w(t0)∈D(A^{1/2}), w∈H¹_t L²∩L²_t D(A)∩C_t D(A^{1/2}).
Indeed solve its Dirichlet Fourier coefficient equations with forcing g=cw∈L²_t L²; finite spectral truncation energy testing by w gives first bound, testing by Aw gives
 (1/2)d||A^{1/2}w||²/dt+||Aw||²=⟨g,Aw⟩≤(1/2)||Aw||²+(1/2)||g||².
Sum truncated inequalities and pass by monotone convergence of squares, w'=g−Aw then in L²_t L²; norm-square derivatives follow by limiting Fourier sums via Cauchy–Schwarz, and standard continuous energy representative (or same tail bound). These arguments apply to projected original equations directly, since forcing g known and uniformly integrable.

On any interval of nonzero ||w|| after t0 define N(t)=⟨Aw,w⟩/||w||²=||A^{1/2}w||²/||w||², with a.e. first expression. Both numerator and denominator absolutely continuous by preceding bounds away from zero, so
 N'=−2||Aw−Nw||²/||w||²+2⟨Aw−Nw,cw⟩/||w||²
     ≤ M²/2,
using −2x²+2Mx≤M²/2. Also
 d log||w||²/dt=−2N+2⟨cw,w⟩/||w||² ≥−2N−2M.
Integration from t0 gives
 ||w(t)||² ≥ ||w(t0)||² exp[−2(N(t0)+M)(t−t0)−(M²/2)(t−t0)²].       (3)
This strictly positive lower bound up to any finite putative first zero contradicts L² continuity. Thus ||w(T)|| cannot vanish at a finite T. If w0=0, the unique mild solution w is identically zero. This proves (1) for arbitrary nonsymmetric admissible data, without sign assumptions or Carleman estimate.

## Direct quantitative bound in the source's nonsymmetric numerical example

On half-interval (0,L/2), w has zero boundary values at both ends, because the equal control cancels at x=0 and reflection cancels at x=L/2. The linear initial contrast for Fig9 is w0(x)=0.7(1−2x/L)>0 inside. Write φ(x)=sin(2πx/L)>0 on this half. Since sin(πs)≤π(1−s) for s∈[0,1] (sin(π(1−s))≤π(1−s)), w0(x)≥(0.7/π)φ(x). The function 
 v(t,x)=(0.7/π)e^{−(4μπ²/L²+M)t}φ(x)
 solves v_t−μ v_{xx}=−M v, and is a nonnegative subsolution of w_t−μ w_{xx}=c w because c≥−M. Homogeneous Dirichlet comparison (valid in L² weak form even when initial value at endpoint is incompatible) gives w≥v>0 inside at t>0. Since |w(t,x)|≤|y(t,x)−theta|+|y(t,L−x)−theta|≤2||y(t,·)−theta||∞, evaluating essential supremum near x=L/4 yields (2). The bound also shows one-sign reflection imbalance stays strict for any such monotone initial data (replace φ lower coefficient as available, or use positive Dirichlet heat kernel for general nonzero sign). No contradiction to finite-tolerance numerical optimization.

## Positive half and exact scope
For the source bistable regime F(1)>0 and L<L*, the 2022 Ruiz-Balet–Zuazua prior Theorem8.2 plus Remark8.4 and §7.1.2 (explicit symmetric path) already establish that symmetric initial states can be steered to theta with equal controls: the path is constructed by middle value and zero slope and the even evolution is controlled on half interval with a Dirichlet controlled endpoint and Neumann midpoint (Remark8.5). This is why the correction requires the initial symmetry hypothesis, not a blanket impossibility of using one shared actuator. More general basin conditions in that source remain prior; we do not expand them or claim arbitrary high-dimensional positive controllability. Our theorem explains precisely why the original asymmetric simulation can converge numerically close but never attain exact theta at any finite time. It does not dispute the paper's two-control theorem, approximate controllability, asymptotic stabilization to constants, or independent one-sided Dirichlet/Neumann model. No physical hardware claim, no first-priority or accepted erratum. 
