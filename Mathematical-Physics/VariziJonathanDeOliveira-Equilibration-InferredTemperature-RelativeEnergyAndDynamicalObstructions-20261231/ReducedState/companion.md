# Actual reduced-state equilibration and nonidentifiability of the inferred temperature

Exact companion to [Relative-energy control and dynamical counterexamples for equilibration of inferred Gibbs inverse temperature](../paper.pdf), frozen baseline `proof.md`, SHA256 160a6042bea3e2521d5be021a1f376912210ff8e9ed4edac14813966a171d9dd. It strengthens the dynamical examples: one can make the actual subsystem state uniformly close to its own inferred Gibbs state, to the dephased reduced state, and to a common limiting reference state, while the inferred energy-conjugate parameter continues to oscillate by order one. As in the base note, this concerns deterministic Gibbs parameters inferred from exact expectations. It is not a claim against the conditional result in Varizi–Jonathan–de Oliveira (arXiv:2606.28660) or a device-validated thermometry assertion.

## 1. Local example: actual reduced state converges uniformly

Use §2 of the baseline without changing any Hamiltonian or initial coefficients. Write |0_A> for A's vacuum and |1_A> for its first-spin-only excitation. The evolved state has the form

  |Ψ(t)> = Σ_{j=0}^{D−1} w_j(t)|0_A>|vac_b,s_j>
            + u(t)|1_A>|vac_b,s_0> + v(t)|0_A>|1_b,s_0>,

where s_j are the distinct B spectator configurations, s_0 is the spectator vacuum, |w_j(t)|²=p_j=(1−3/(4D))/D, |u(t)|²=E_N(t), and |u(t)|²+|v(t)|²=r=3/(4D). This follows by decomposing the two distinguished ± eigenvectors along their two resonant excitation states. The diagonal perturbation preserves these eigenvectors and the phase-only evolution of all background vectors. Only w_0 and u share the same B state; the other background traces and the two rare components are orthogonal in B. Thus the actual reduced A state, supported on span{|0_A>,|1_A>}, is

  ρ_A(t)=(1−E_N(t))|0_A><0_A|+E_N(t)|1_A><1_A|
             + w_0(t)u(t)^* |0_A><1_A| + h.c.

Since E_N(t)≤(a_0+a_1)/D and p_0≤1/D, its trace-norm distance to |0_A><0_A| is bounded by 2E_N(t)+2√(p_0 E_N(t))=O(1/D) uniformly in t. Its time-averaged reduced state has the same bound by convexity, so the actual time-dependent reduced state is uniformly O(1/D) close to its dephased reduced state. By the gap-1 estimate of baseline §4, the inferred Gibbs state itself is uniformly O(1/D) close to the same unique ground projector. Triangle inequality proves ||ρ_A(t)−σ_{β_N(t)}||_1=O(1/D) uniformly. Nevertheless β_N(t)−β_N(E̅_N) has the nonconstant periodic limit (6); ordinary temperature stays asymptotically zero in this local example.

## 2. Bounded-positive-temperature example with actual Gibbs approximation

Use the nonlocal H_A on dimension D=2^N in baseline §3, with M=D−2 orthonormal ground vectors |g_j>, j=0,…,M−1, and |g_0>=|0> the distinguished logical state coupled to |1> at energy1. The remaining orthogonal state |2> has energy N. Modify only the background initial amplitudes and vectors as follows:

- instead of D pair-vacuum vectors having the same A ground state, take M orthonormal eigenvectors |g_j>|vac_b,s_j>, pairing distinct A ground vectors with distinct B spectator computational configurations, with s_0 still the spectator vacuum;
- give each background vector squared weight q_j=(1−r)/M, r=3/(4D);
- retain squared weights 1/(4D),2/(4D) and opposite relative sign for the same two distinguished ± eigenvectors described in the baseline.

The logical exchange acts trivially on each background vector since the distinguished B spin is vacuum and the A state has zero energy. They are eigenvectors of H_0. The diagonal perturbation in its eigenbasis is chosen as in baseline §2.1 to make all ordered nonzero gaps distinct without altering the ± energies. The total squared initial weights equal one, and d_eff=[(1−r)^2/M+5/(16D²)]^{−1}∼D. The energy expectation E_N(t), its average, exact waveform and finite-positive inverse-temperature limit are unchanged, because all background vectors have energy zero and the rare ± sector is unchanged. In particular both β_N(t) and T_N(t)=1/β_N(t) have persistent deviations in their compact positive ranges.

Let P0=Σ|g_j><g_j| be the ground projection. The evolved state is now

  |Ψ(t)> = Σ_{j=0}^{M−1} w_j(t)|g_j>|vac_b,s_j>
            + u(t)|1>|vac_b,s_0> + v(t)|g_0>|1_b,s_0>,

where |w_j(t)|²=(1−r)/M, |u(t)|²=E_N(t), and |u(t)|²+|v(t)|²=r. After tracing B,

  ρ_A(t) = (1−r)P0/M + |v(t)|²|g_0><g_0| + |u(t)|²|1><1|
                 + w_0(t)u(t)^* |g_0><1| + h.c.

Subtract P0/M, bound the trace norms of the first coefficient difference by r, the two rare positive terms by r, and the offdiagonal pair by 2√[(1−r)E_N(t)/M]. Since M~D and E_N(t)=O(1/D),

  ||ρ_A(t)−P0/M||_1 ≤2r+2√[(1−r)E_N(t)/M] = O(1/D),

uniformly in t. The diagonal ensemble reduced state obeys the same bound. From the baseline's gap-1 estimate, ||σ_{β_N(t)}−P0/M||_1≤2E_N(t)=O(1/D), and likewise at the mean energy. Thus

  sup_t ||ρ_A(t)−σ_{β_N(t)}||_1 = O(1/D),
  sup_t ||ρ_A(t)−σ_{β_N(E̅_N)}||_1 = O(1/D).

More generally, for every fixed compact positive inverse-temperature interval [β_L,β_U], the entire canonical Gibbs family obeys sup_{β in interval}||σ_β−P0/M||_1=O(1/D): its total excited mass is (e^{−β}+e^{−Nβ})/(D−2+e^{−β}+e^{−Nβ}). Therefore in this nonlocal spectral example, a bounded-away-from-zero, bounded-above physical temperature range is almost entirely unidentifiable by trace-norm approximation of a single subsystem state. The exact energy expectation remains mathematically invertible, but its inverse is exponentially ill conditioned. This is not a contradiction to equilibrium thermodynamics: it is a phenomenon of the deliberately large ground-space entropy and rare level occupancy. No conventional local many-body realization or actual Gibbs equality is asserted.
