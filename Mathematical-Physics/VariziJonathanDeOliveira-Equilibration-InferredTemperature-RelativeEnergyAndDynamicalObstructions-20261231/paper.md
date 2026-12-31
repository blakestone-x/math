# Relative-energy control and dynamical counterexamples for equilibration of inferred Gibbs inverse temperature

## Scope and source

Varizi, Jonathan and de Oliveira, *Emergence of Thermodynamics from Equilibration in Isolated Quantum Systems*, arXiv:2606.28660 (2026), Eq. (9), assume that the derivatives of a derived function of observables grow at most polynomially when passing from observable equilibration to equilibration of that derived function. Their thermodynamic inverse map in Appendix B uses susceptibilities/covariances; their low-temperature or singular inverse-map regime is not automatically addressed. We **do not refute the conditional theorem**, nor claim an unqualified failure of thermodynamic equilibration. The result below gives a sharp, quantitative alternative specifically for a single gapped energy constraint and explicit autonomous finite-system counterexamples showing why absolute errors and effective dimension alone do not suffice. The inverse susceptibility identity and energy–temperature uncertainty are classical and not proposed as new. No experimental or device claim is made.

Work with Boltzmann constant 1 and fix energy units. For a finite self-adjoint Hamiltonian G≥0 with at least two distinct energies, ground energy zero, positive gap Δ and top energy Λ, write Gibbs state σ_β=e^{−βG}/Tr e^{−βG}, energy E(β)=Tr(Gσ_β), and inverse map β(E) on 0<E<Λ. Since σ_β is faithful, E'(β)=−Var_{σ_β}(G)<0. The inferred temperature in this note is a deterministic maximum-entropy inverse parameter based on the exact subsystem energy expectation, not a temperature observable, not a statistical estimate from sampled energy measurements, and not a claim that the subsystem is in the Gibbs state.

## 1. Sharp dimension-free relative-excitation estimate

For any E1,E2∈(0,Δ),

  |β(E2)−β(E1)| ≤ (1/Δ) |log[E2(Δ−E1)/(E1(Δ−E2))]|.                 (1)

The right-hand side is exactly attained for every pair of energies by any two-level Hamiltonian with distinct energies 0 and Δ (arbitrary positive degeneracies). A converse valid for energies in (0,Λ) is

  |β(E2)−β(E1)| ≥ (1/Λ) |log[E2(Λ−E1)/(E1(Λ−E2))]|.                 (2)

It is exactly attained when the spectrum consists only of the extreme levels 0 and Λ. These inequalities follow from the spectral bounds ΔG≤G²≤ΛG, which imply ΔE−E² ≤ Var(G) ≤ ΛE−E². On E<Δ both sides of the lower variance bound are positive. Integrating (dβ/dE)=−1/Var(G) between E1 and E2 gives (1),(2). Two-level spectra satisfy the corresponding variance identity; degeneracy shifts β by an additive constant but cancels from these differences.

In particular, let G_N have gaps Δ_N≥Δ0>0. Suppose the time-dependent exact energy expectation E_N(t)>0 and its reference mean E̅_N>0 both lie below Δ_N(1−η) for some fixed η>0 (or restrict to times when this holds), where 0<η<1. The variance lower bound gives |dβ/d log E|≤1/(ηΔ0), hence

  |β_N(E_N(t))−β_N(E̅_N)| ≤ (ηΔ0)^{−1}|log(E_N(t)/E̅_N)|.        (3)

Thus equilibration of log-relative excitation implies inverse-temperature equilibration in the same L^p norm (including p=2), or in time probability. Relative excitation E_N/E̅_N→1 in probability suffices for convergence of the log and hence temperature parameter; absolute variance decay alone is not enough when E̅_N vanishes. For any time averaging window, if 0<η<1/2, E̅_N is positive and E̅_N/Δ_N≤1−2η, then for 0<r≤min(1/2,η/(1−2η)), the event |E_N/E̅_N−1|≤r ensures E_N/Δ_N≤1−η and |log(E_N/E̅_N)|≤2r. Chebyshev therefore yields

  Pr_t(|β_N(E_N(t))−β_N(E̅_N)|>2r/(ηΔ0))
      ≤ Var_t(E_N)/(r² E̅_N²),                                (4)

provided β_N(E_N(t)) is defined; undefined boundary cases E_N=0 may instead count as failures and remain included in the complement. Here Var_t uses the specified reference average; no quantum measurement noise or finite-sample variance is involved. This is a quantitative criterion based on **relative** observable errors, with the spectral-gap coefficient sharp in (1).

## 2. High effective dimension and nondegenerate gaps do not force inverse-temperature equilibration

### 2.1 Local gapped subsystem and local exchange up to arbitrarily small perturbation

For each N≥2 let A have N spins, with on-site excitations n_i=|1><1| and Hamiltonian

  H_A = n_1 + Σ_{i=2}^N (3/2 + 2^{−i}) n_i.

This is a sum of uniformly bounded one-site terms, ||H_A||=Θ(N), unique ground, gap Δ=1, and all nonempty excitations outside the first-spin-only level have energy ≥3/2. Let B have one distinguished spin b with energy n_b, plus N spectator spins with any fixed positive bounded on-site energies. Thus D=2^N spectator configurations. Couple only the resonant pair A1,b by

  V = g (σ^+_{A1}σ^-_b + σ^-_{A1}σ^+_b),    0<g<1/4 fixed.

H_0=H_A⊗I+I⊗H_B+V has an explicit orthonormal eigenbasis: pair vacuum |00>, pair double excitation |11>, and in the one-excitation sector |±>=(|10>±|01>)/√2, each tensored with A2…AN and B spectator computational states. Its one-excitation ± energies, with all other spins vacuum, are 1±g.

For each N, choose a diagonal perturbation P_N in this eigenbasis, with norm ≤2^{−10N}, zero on these two distinguished ± eigenvectors, making the entire H_N=H_0+P_N have simple energies and all nonzero ordered energy gaps distinct. Existence follows by avoiding finitely many affine hyperplanes in the free diagonal shifts, chosen in an arbitrarily small open box: for every equality of distinct energies or distinct ordered nonzero gaps, either a free coefficient is nonzero (proper hyperplane), or all free coefficients cancel and the relation reduces to a nonzero multiple of the fixed gap 2g. In the latter case it is impossible unless the ordered pairs are the same. Thus generic choices meet the condition. The perturbation need not be local; it is arbitrarily small in operator norm. The explicit base exchange is strictly two-spin local, and ||V+P_N||≤g+2^{−10N}=O(1) is subextensive. There is no claim that uniformly finite-range local perturbations can ensure full nondegenerate gaps.

Let |v_j>, j=1,…,D be the pair-vacuum eigenvectors with A2…AN vacuum and each B spectator configuration. The chosen two distinguished |±> eigenvectors are orthogonal to all |v_j>. Prepare the normalized pure state with positive amplitudes on |v_j>,|+>, a negative amplitude on |−>, and squared weights

  p_+=(1/(4D)),  p_−=(2/(4D)),  p_j=(1−3/(4D))/D.

All are positive, and sum to one. Since H_N has simple energies, the diagonal ensemble effective dimension is

  d_eff=[(1−3/(4D))²/D + 5/(16D²)]^{−1} = D(1+o(1)).

The actual energy expectation of A evolves exactly as

  E_N(t)= [a_0−a_1 cos(2gt)]/D,
  a_0=3/8,   a_1=√2/4,   E̅_N=a_0/D.                           (5)

Indeed |v_j> have A energy 0, the excited A1 amplitude is the sum/difference of the two ± amplitudes up to phases, and H_A has no cross terms connecting different spectator configurations or excitation sectors. The chosen negative amplitude on |−> gives the minus sign in (5). The fixed perturbation is zero on these ± states, so the frequency remains exactly 2g. As a_0>a_1>0, E_N(t) is positive for every t. Its infinite-time centered variance is a_1²/(2D²)=1/(16D²), and sup_t |E_N(t)−E̅_N|=a_1/D. Therefore even the extensive energy expectation equilibrates in absolute units, exponentially strongly, while every usual bounded-observable nondegenerate-gap bound based on d_eff has exponentially small scale (for polynomial operator norm).

Yet β_N inferred from H_A's Gibbs energy fails to equilibrate in absolute inverse-temperature units. The Gibbs mean for β≥0 is

  E_G(β)=1/(1+e^β)+Σ_{i=2}^N ε_i/(1+e^{βε_i}),  ε_i=3/2+2^{−i}.

For energies E_N(t) in the common interval [(a_0−a_1)/D,(a_0+a_1)/D], the first term shows e^β ≥1/E_N−1=Θ(D); thus at the inverse β_N(t), the sum of the other terms is O(N D^{−3/2}) uniformly. It follows that e^{−β_N(t)}=E_N(t)(1+o(1)) uniformly (including the same reference energy), and

  β_N(t)= log D −log[a_0−a_1 cos(2gt)] + o(1),
  β_N(E̅_N)=log D−log a_0+o(1).

Consequently the deviation converges uniformly in time to the nonconstant periodic function

  β_N(t)−β_N(E̅_N) → −log[1−(2√2/3)cos(2gt)].                (6)

Whenever cos(2gt)≥1/2, the right side is at least −log(1−√2/3)>0.63. This set has one third of every period. Hence for all sufficiently large N, the absolute inverse-temperature deviation is greater than 0.5 over at least one third of every full period, and its mean square is bounded below by 1/12. This persists through the infinite-time averaging and is not an issue of choosing a short time window. Ordinary temperature T_N=1/β_N tends to zero, and its absolute deviation does equilibrate; (6) is explicitly a statement about inverse temperature, the Gibbs conjugate to energy.

## 3. Even inverse temperature in a fixed positive compact range can fail if the subsystem spectrum is macroscopically ill conditioned (nonlocal variant)

The first example is genuinely local on A and in the base exchange, but its inverse temperature diverges as N→∞. The same phenomenon can occur in a compact positive inverse-temperature range if locality of A's Hamiltonian is not required. This version separates the issue of diverging β from degeneracy-induced susceptibility collapse; it is an exact finite-dimensional spectral example, not a claim about conventional finite-range matter.

Take A of dimension D=2^N with two distinguished excited orthogonal basis vectors |1>,|2> of energies 1,N, respectively, and D−2 ground vectors including |0>. Put H_A=|1><1|+N|2><2|. It has gap 1 and norm N but is a nonlocal many-spin Hamiltonian with macroscopic exactly degenerate ground space. Retain B (special spin plus N spectators) and replace the exchange by g(|1><0|⊗σ_b^- + |0><1|⊗σ_b^+), acting trivially outside the logical two-state space of A. This coupling has norm g but need not be physically local on A. Use the same orthonormal eigenvectors, perturbation argument, and rare amplitude construction from §2, now interpreting A's |0>,|1> as its logical states. The actual expectation E_N(t), dephased mean, nondegenerate gaps, and d_eff formula are exactly unchanged.

The Gibbs energy is now

  E_G(β) = (e^{−β}+N e^{−Nβ}) / (D−2+e^{−β}+e^{−Nβ}).

On any compact interval of strictly positive β, D E_G(β)→e^{−β} uniformly. Put a_min=a_0−a_1 and a_max=a_0+a_1; both satisfy 0<a_min<a_max<1. Choose a fixed compact interval [β_L,β_U]⊂(0,∞) with e^{−β_L}>a_max and e^{−β_U}<a_min. Monotonicity and uniform convergence show for all large N that the inverse β_N(E_N(t)) belongs to this interval for every t, and converges uniformly to −log[a_0−a_1 cos(2gt)] (invert the limiting strictly monotone smooth function on the compact interval). The reference β_N(E̅_N) tends to −log a_0. Thus (6) holds again, but β_N and T_N=1/β_N stay in fixed positive compact intervals. As both reciprocal functions are bi-Lipschitz on that interval, both inverse temperature and ordinary temperature now fail to equilibrate, despite exponentially small absolute energy fluctuations, with d_eff exponential and energy-exchange coupling subextensive in norm. No experimental realizability or locality for this A is claimed.

## 4. Thermodynamic entropy and Gibbs-state distance may equilibrate nevertheless

In both examples the canonical energy constraint is the same and inferred Gibbs energy is positive. Since the gap of H_A is 1, Tr[(I−P_0)σ_{β_N(t)}]≤E_N(t), where P_0 projects onto its ground space. The Gibbs distribution within the ground space is uniform at every β. Thus its trace-norm distance to the normalized ground projector is exactly twice its total excited probability, ≤2E_N(t). Triangle inequality shows the inferred Gibbs states at t and at the reference energy have trace-norm distance O(D^{−1}), uniformly in t. This does **not** say the actual subsystem state is Gibbs; it compares only the two inferred maximum-entropy states. Their entropies also equilibrate in absolute units: the Gibbs Legendre formula gives dS/dE=β(E), so |S(E_N(t))−S(E̅_N)|≤sup_interval |β|·|E_N(t)−E̅_N|. This is O(N/D) in the local example and O(1/D) in the bounded-β nonlocal example. Hence even convergence of the inferred states and entropies is compatible with persistent fluctuations of the inverse Gibbs parameter. The missing control is the inverse susceptibility: Var_{σ_β}(H_A) collapses on the excitation scale.

## 5. Exact conclusion and prior scope

The main conditional equilibration result of Varizi–Jonathan–de Oliveira remains valid in its stated regime. The explicit models violate the needed polynomial inverse-derivative control: in the displayed excitation ranges susceptibility is Θ(D^{−1}) (verify directly by summing the independent spin variances in §2, or using the finitely many excited energies and β_L>0 in §3). Thus its reciprocal grows exponentially. The specific contribution of this note is an explicit autonomous high-effective-dimension nondegenerate-gap construction exhibiting persistent inferred conjugate fluctuations, including a local low-temperature realization and a bounded-positive-β nonlocal realization, plus the sharp relative-energy replacement and simultaneous Gibbs-state/entropy stability. The gap variance estimate uses the elementary spectral moment inequalities including the classical Bhatia–Davis upper variance bound, and classical derivative identity; no claim of novelty for either alone. Thermometric uncertainty results for finite noisy estimates (e.g. Jahnke–Lanéry–Mahler, PRE83(2011)011109, and Miller–Anders, Nat.Commun.9(2018)2203) are conceptually related but concern different estimation settings. No claim of generic experimental behavior, thermalization or genuine equilibrium fluctuations is made.


**Companion:** [Actual reduced-state equilibration and nonidentifiability of the inferred temperature](ReducedState/companion.pdf).

**References:**

* Varizi, Jonathan, de Oliveira, arXiv:2606.28660v1, [source PDF](https://arxiv.org/pdf/2606.28660).
* Bhatia and Davis, *A Better Bound on the Variance*, American Mathematical Monthly 107 (2000), 353–357, [DOI](https://doi.org/10.1080/00029890.2000.12005203).
* Jahnke, Lanéry and Mahler, *Operational approach to fluctuations of thermodynamic variables in finite quantum systems*, Phys. Rev. E 83 (2011), 011109, [DOI](https://doi.org/10.1103/PhysRevE.83.011109).
* Miller and Anders, *Energy-temperature uncertainty relation in quantum thermodynamics*, Nat. Commun. 9 (2018), 2203, [DOI](https://doi.org/10.1038/s41467-018-04536-7).
