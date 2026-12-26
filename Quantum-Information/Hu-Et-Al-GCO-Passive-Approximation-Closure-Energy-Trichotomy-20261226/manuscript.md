# Approximate positive-frequency passive Gaussian covariance: a complete closure and sharp ancillary-energy rate

**Research manuscript, independently internally audited.** All statements concern deterministic, positive-frequency, passive Gaussian-unitary dilations with a fixed independent ancillary state and discarded outputs; no statement about unrestricted thermal protocols, active squeezers, laboratory devices, or probabilistic filtering is intended.

## 1. Primary source and exact scope

Xueyuan Hu, Lea Lautenbacher, Giovanni Spaventa, Martin B. Plenio, Nelly H. Y. Ng and Jeongrak Son, *Gaussian time-translation covariant operations: structure, implementation, and thermodynamics*, arXiv:2601.02471v2, 8 July 2026, distinguish general Gaussian covariant operations (GCOs) from those realizable by positive-frequency Gaussian covariant unitary dilations. Definition 1 and Eq. (7) take an independent symmetric Gaussian auxiliary state, a globally energy-preserving Gaussian unitary, and an output partial trace. Lemma 1 characterizes exact freely dilatable GCOs by a contraction condition and equality of noise and defect supports. The discussion on PDF page 5 explicitly raises approximate implementation cost as future work and informally suggests that non-freely-dilatable GCOs including amplifiers can be approximated well at sufficiently high cost. No approximation topology or cost functional is specified there. We supply a precise answer using the standard energy-constrained diamond distance and incoming ancillary mean Hamiltonian energy above the vacuum. For amplifiers the suggestive approximation statement is false if interpreted in this same passive-dilation model and this operational distance; for the other non-freely-dilatable GCOs the cost diverges exactly inverse-linearly in the target error.

Prior art: M. Idel and R. König, *On quantum additive Gaussian noise channels*, Quantum Inf. Comput. 17 (2017) 283–302, Theorem 1, gives the exact passive dilation criterion and explicitly observes the additive-noise channel is not passively dilatable. Their criterion and the source Lemma 1 are credited, not new. L. Lami, K. K. Sabapathy and A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New J. Phys. 20 (2018) 113012, establishes strong approximate Gaussian dilation with arbitrary Gaussian unitary interactions, including active ones; it is not a passive restriction. M. E. Shirokov, arXiv:1706.00361, establishes energy-constrained diamond norms and their strong-topology equivalence for the usual discrete unbounded input Hamiltonians. Conventional targeted literature checks on 26 December 2026 located these works and Gaussian-distance continuity bounds, but no exact matching inverse-linear cost theorem for passive Gaussian dilation under mean input-energy constraints. Priority remains unconfirmed.

## 2. Model and theorem

Use finitely many input and output boson modes with strictly positive frequencies represented by diagonal matrices Ω_in, Ω_out. Their Hamiltonians are H_in=Σ_j ω_j a_j†a_j and H_out=Σ_j ω'_j a_j†a_j; the vacuum energy is zero. A GCO Φ has matrices (A,B) with A: C^m→C^n, Ω_out A=A Ω_in, B=B† commuting with Ω_out, and B≥±D/2 where D=I_n−AA†. We use annihilation-first coordinates, the complex conjugates of the source Eqs. (3)–(6) creation-first matrices (A,B)↦(bar A,bar B), which preserves frequency compatibility, contraction, positivity and support conditions. In this convention the centered normal covariance is µ↦AµA†+B and annihilation first moments α↦Aα; the anomalous covariance transforms correspondingly. These two matrices specify the Gaussian channel on all input states (not just Gaussian inputs).

Write W(z)=exp(Σ_j(z_j a_j†−conj(z_j)a_j)). Its vacuum expectation is exp(−||z||²/2) and coherent displacement covariance is
 Φ(W(α)ρW(α)†)=W(Aα) Φ(ρ) W(Aα)†.
For the target output of vacuum, the Weyl expectation is
 g(z)=exp(−z† M z), M=AA†/2+B.
Here M is positive definite since it is the gauge-invariant vacuum-output symmetrized covariance, M≥I/2 by the CP condition. A sign change in Weyl phase convention is immaterial to all estimates below.

An allowed approximant Ψ is any channel obtained by putting the input and an independent ancillary state τ into a finite-mode Gaussian unitary commuting with the sum of positive-frequency Hamiltonians, designating the output modes, and tracing out the rest. The upper bounds below use a symmetric Gaussian τ as in source Definition 1. The lower bounds allow arbitrary τ, including non-Gaussian and asymmetric states. No measurement, input-dependent choice of ancillary state, active pump, negative-frequency mode, or nonlinear interaction is allowed. Ancillas may have arbitrary positive frequencies; only matching frequencies can contribute through the passive unitary. Define resource cost
 K(Ψ,realization)=Tr(H_R τ),
 H_R=Σ_k ν_k b_k†b_k.
In particular this counts all incoming ancillary energy, not merely energy expended during use, and is not a free-energy or work-reservoir measure.

For fixed E>0 define δ_E(Φ,Ψ)=sup_{ρ_{IR}:Tr(H_in ρ_I)≤E} ||[(Φ−Ψ)⊗id_R](ρ)||_1, with arbitrary reference system R not acted upon. We use the full trace norm, with range [0,2]. Let
 K_E(δ)=inf{K(Ψ,realization): δ_E(Φ,Ψ)≤δ},
 with infimum of an empty set = +∞.

**Theorem.** Fix Φ, E>0 and the fixed finite input and output mode sets.

(a) If ||A||>1, there exists a constant δ_0>0 depending only on Φ,E such that K_E(δ)=+∞ for δ<δ_0, even with arbitrary independent ancillary states. In fact no sequence of these passive dilations converges strongly pointwise to Φ.

(b) If ||A||≤1, put D=I−AA†≥0 and C=B−D/2≥0. The channel Φ belongs to the energy-constrained-diamond closure (for every E>0, hence the strong closure) of freely dilatable GCOs. In the exactly freely dilatable case supp(B)=supp(D), K_E(δ)=O(1) as δ↓0.

(c) In every contractive but not exactly freely dilatable case, equivalently supp(B)≠supp(D), there exist finite positive constants c_1,c_2,δ_1 depending only on Φ,E such that
 c_1/δ ≤ K_E(δ) ≤ c_2/δ, for 0<δ<δ_1.
The lower bound holds for arbitrary ancillary states and the upper bound is attained in order by symmetric Gaussian ancillas. This includes any nonzero additive classical Gaussian noise channel with A=I.

Thus the resource behavior has three sharp regimes: bounded, inverse-linear, or a strictly positive unattainable-error floor. The closure criterion is solely the contraction condition, with the support condition distinguishing finite exact realization from a divergent limiting realization.

## 3. Universal displacement test and the amplifier obstruction

For an allowed passive Gaussian unitary, the output annihilation vector is a linear combination of incoming annihilation vectors only:
 a_out = A' a_in + L b,
 where A'A'†+LL†=I_n, and all matrices intertwine the corresponding frequency blocks. This follows either from commutation with the positive-frequency Hamiltonian (creation terms have the opposite time-translation frequency and constants frequency zero), or from the one-particle passive unitary representation. In particular ||A'||≤1. The statement holds for any τ because it is an operator identity. Conjugating input by W(α) shifts output annihilation operators by A'α, and the joint displacement on discarded outputs has no effect upon their trace. Hence for every input state
 Ψ(W(α)ρW(α)†)=W(A'α) Ψ(ρ) W(A'α)†.             (1)

Set ω_max,in=max_j ω_j and r=√(E/ω_max,in)>0. Every coherent input W(α)|0⟩ with ||α||≤r has energy≤E. Suppose δ_E(Φ,Ψ)≤δ. For a vector α with ||α||≤r, both vacuum and this coherent input may be used to test the output Weyl observable W(z), of operator norm one. Equation (1), the same covariance for Φ, and the trace-norm bounds give
 |g(z)| |e^{2i Im(z†(A−A')α)}−1| ≤ 2δ.             (2)
Indeed, the two channel vacuum Weyl expectations differ by at most δ; the two displaced ones also differ by at most δ, and combine by the triangle inequality after multiplying by phases of modulus one. This reasoning does not use moments of Ψ's output and cannot be invalidated by rare high-energy ancillary excitations.

Choose a unit vector x attaining ||A−A'||, let α=rx and w=(A−A')α. Put R=||w||. If R>0 pick z=i t w/R (opposite sign also works). Then the phase modulo sign is 2tR. Let m=||M||, R_max=r(||A||+1) and fix
 t_0=min(m^{-1/2}, π/(2R_max)).
Since R≤R_max, we obtain from (2)
 δ ≥ e^{-1} sin(t_0 R) ≥ (2/(π e))t_0 r ||A−A'||.
Therefore there is a uniform constant
 C_* = π e/(2t_0 r), such that ||A−A'||≤ C_* δ.      (3)
The R=0 case is automatic. If ||A||>1 then ||A−A'||≥||A||−1, and δ≥δ_0=(||A||−1)/C_*>0. This proves (a)'s ECD obstruction. It also directly forbids strong pointwise convergence, without invoking equivalence of topologies: a hypothetical convergent sequence has a subsequence A'_k converging in the compact matrix contraction ball; substitute in (2) for each fixed α,z using pointwise convergence on vacuum and coherent input. As g(z)>0 for every z, all the resulting phases must agree, so the limiting A' equals A, contradicting the contraction bound.

For instance a one-mode quantum-limited amplifier of power gain G>1 has A=√G, B=(G−1)/2 and m=G−1/2. Its error floor is bounded explicitly below by (√G−1)/C_* in the above normalization. An arbitrary passive ancillary temperature or energy cannot avoid this finite-budget operational distinguishability.

## 4. Contractive channels: factorization and approximating dilation

Assume now ||A||≤1. Let L_A denote the vacuum-ancilla pure-loss Gaussian channel with gain matrix A and noise D/2. A itself is a contraction compatible with frequencies, so in each frequency block the row isometry [A, D^{1/2}] can be completed to a unitary by including sufficient independent vacuum modes and discarded outputs. Thus L_A is a positive-frequency passive Gaussian dilation.

Let N_C be the classical random-displacement channel with displacement z centered complex circular Gaussian of covariance C, supported on range C and with no anomalous second moment. This is defined for C≥0, including singular C, by diagonalizing C and independently drawing in its positive-eigenvalue modes, with zero displacement on null modes. Its action on mean is identity and it adds C to µ. It is not presumed itself freely dilatable. Gaussian channel parameters compose in the stated affine fashion, and characteristic functions show that
 Φ = N_C ∘ L_A.                                      (4)
We use the algebraic factorization to design a different single passive dilation.

Let P be the orthogonal projection onto range C; P commutes with frequency matrices and C. For t>0 define T_t=e^{-tP/2}=I+(e^{-t/2}−1)P. Let L_{T_t} be pure loss of transmissivity e^{-t} in the P modes and identity in the other modes. Consider
 Φ_t = N_C ∘ L_{T_t} ∘ L_A.
Its Gaussian matrices are
 A_t=T_t A,
 D_t=I−A_t A_t†=(1−e^{-t})P+T_t D T_t,
 B_t=D_t/2+C.                                        (5)
The last identity follows by composition of two vacuum-ancilla pure-loss maps and the additive noise. In particular D_t≥(1−e^{-t})P. As C≥0 is supported on P, ker(D_t)⊆ker(C), or equivalently supp(C)⊆supp(D_t), so supp(B_t)=supp(D_t). Source Lemma 1 already ensures exact freely dilatable status of Φ_t. The following explicit realization also controls the energy.

In a given frequency block the matrix [A_t, D_t^{1/2}] is a row isometry, hence can be completed to a passive unitary (with enough incoming auxiliaries and discarded outputs to balance dimensions); take n_out auxiliary modes in that block. Prepare their symmetric Gaussian state with normal covariance
 µ_R = I/2 + D_t^{+−1/2} C D_t^{+−1/2},
 where the superscript means inverse square root on the positive spectral subspace, zero on kernel. This is a physical phase-invariant Gaussian state, since the added Hermitian matrix is positive semidefinite; use a unitary diagonalization and independent thermal modes with the eigenvalues as mean photon numbers. It produces output noise D_t^{1/2} µ_R D_t^{1/2}=D_t/2+C exactly. Note that T_t, D_t, C, µ_R are block diagonal in frequency, so this realization commutes with the full positive-frequency Hamiltonian.

Write c_max=||C||, n=n_out, ω_max,out=max_j ω'_j. By D_t≥(1−e^{-t})P and C≤c_max P,
 D_t^{+−1/2} C D_t^{+−1/2}
 ≤ c_max/(1−e^{-t}) supp(D_t).
Consequently ancillary energy in this explicit realization obeys
 K_t ≤ ω_max,out n c_max/(1−e^{-t}) = O(1/t)           (6)
as t↓0. If C=0 the exact pure loss already uses only vacuum. More generally if supp(B)=supp(D), the same construction with the original D, rather than D_t, works since the support criterion implies supp(C)⊆supp(D); finite fixed matrix inverse on its range gives finite ancillary energy independent of δ. This proves the bounded-cost claim once we verify approximation.

## 5. Noise smoothing gives linear ECD convergence (not just a square-root rate)

This is the key quantitative step. We prove
 δ_E(Φ_t,Φ) ≤ L t                                    (7)
for a finite channel/E-dependent L, even against arbitrary entangled reference states. Without noise smoothing, using only a mean photon constraint, a generic loss channel may have a square-root bound, which would lead to a weaker O(δ^{-2}) cost. Here attenuation is restricted to the actually noisy modes, so a trace-class integration-by-parts identity gives the linear rate.

Diagonalize C by a frequency-preserving passive unitary. Let its positive eigenvalues be c_j>0, j∈J, and write a_j for annihilators in that basis. Work with the corresponding fixed output coordinates and arbitrary inert reference. In these coordinates N_C is the product of one-mode random displacement averages for j∈J, and acts as the identity on the rest. The single-mode displacement density for ν=c_j is p_ν(x,y)=(πν)^{-1}exp(−(x²+y²)/ν), for z=x+iy.

We first record a trace-class regularization estimate. Let H be a trace-class operator on system plus reference, initially of finite photon support in the mode j so the commutators with a_j,a_j† are trace class. Define F(x,y)=W_j(x+iy) H W_j(x+iy)†. The Weyl projective phase cancels under conjugation, so differentiating gives
 ∂_x F=[a_j†−a_j,F],  ∂_y F=[i(a_j†+a_j),F].
Thus
 [a_j,F]=−(∂_x+i∂_y)F/2,
 [a_j†,F]=(∂_x−i∂_y)F/2.
The commutator superoperators commute with displacement conjugation, since a_j is shifted by a scalar. It follows by Bochner integration and integration by parts that
 ||N_C([a_j,H])||_1, ||N_C([a_j†,H])||_1
 ≤ 1/2(||∂_x p_ν||_{L¹}+||∂_y p_ν||_{L¹}) ||H||_1
 = 2/(√(πν)) ||H||_1.                                (8)
Other displacement averages are trace-norm contractions, even on trace-class operators not self-adjoint, since they are mixtures of unitaries. The estimate is unchanged by the reference. For the initially finite photon support, differentiability in trace norm follows from the strongly differentiable unitary orbit of each finite-support matrix block (a finite sum of system rank-one operators tensored with trace-class reference blocks). The orbit may no longer have finite support after displacement, but W† a W=a+z ensures the commutator derivative is well-defined and its trace norm bounded by that of the original commutator. One may integrate over bounded rectangles and let the boundaries tend to infinity; the Gaussian density times the bounded trace norm of F makes the boundary terms vanish. This proves (8) without applying an unbounded commutator to an uncontrolled state.

For finite photon support, the generator of attenuation in modes J is
 G(ρ)=Σ_{j∈J} D[a_j](ρ),
 D[a](ρ)=aρa†−(a†aρ+ρa†a)/2
        =([a,ρa†]+[aρ,a†])/2.
The standard attenuation semigroup is the beamsplitter with vacuum at transmissivity e^{-t}; on a fixed finite photon-number subspace it is a finite-dimensional system channel semigroup with this generator. This can also be checked by the one-mode Kraus formula
 K_ℓ(t)|k⟩ = sqrt(binomial(k,ℓ)) (1−e^{-t})^{ℓ/2} e^{-t(k−ℓ)/2} |k−ℓ⟩,
 ℓ≤k; at t=0 the derivative terms ℓ=0,1 give the displayed generator, and products over modes sum generators. Thus, after adjoining a reference, evolution of a finite-support state is differentiable in trace norm, and the generator identity remains exact.

For a positive joint state ρ, Cauchy–Schwarz for Hilbert–Schmidt products gives
 ||a_jρ||_1, ||ρ a_j†||_1 ≤ sqrt(Tr(a_j†a_j ρ)).
Indeed write a_jρ=(a_jρ^{1/2})ρ^{1/2}, and ||ρ^{1/2}||_2=1. Using (8), therefore,
 ||(N_C⊗id)(G⊗id)(ρ)||_1
 ≤ Σ_{j∈J} 2/(√(π c_j)) sqrt(Tr(a_j†a_j ρ)).         (9)
The unit-frequency input/output photon energies obey a uniform total number bound: if Tr(H_in ρ_in)≤E then Tr(N_in ρ_in)≤E/ω_min,in. Passive L_A with vacuum only reduces total photon number (the whole passive unitary preserves total number, and discarded modes have nonnegative number). L_{T_s} also only reduces photon number. In fact in each attenuated mode it multiplies the mean by e^{-s}; unaffected modes are unchanged. Thus each square root on the right in (9) after L_{T_s} L_A is bounded by sqrt(E/ω_min,in), for all s≥0. Set
 L=Σ_{j∈J} 2 sqrt(E/ω_min,in)/(√(π c_j)).
If J is empty, C=0 and Φ_t=Φ. Otherwise L>0 because E>0. For inputs with finite total photon support, using (4)–(5) and integrating the differentiable attenuation evolution,
 ||[(Φ_t−Φ)⊗id](ρ_in)||_1
 ≤ ∫_0^t ||(N_C⊗id)(G⊗id)(L_{T_s}⊗id)(L_A⊗id)(ρ_in)||_1 ds
 ≤ Lt.                                               (10)
L_A preserves finiteness of total photon support: its passive vacuum dilation has the same finite upper bound on total photons, and tracing out cannot increase maximum photon count. The subsequent attenuation likewise stays finite-support. Hence every term in (10) is rigorously within the differentiability class just used.

To extend to arbitrary joint states with constrained mean energy, project the input system, not the reference, onto total photon number ≤k, obtaining normalized projected states ρ^{(k)}. Their trace distance to ρ tends to zero by strong convergence of projections and trace-class approximation. Moreover their expected total photon number is at most that of ρ, since the cutoff conditions on the event that its nonnegative integer-valued photon count is ≤k: conditioning on this lower-tail event cannot increase the expectation. Thus the very same bound L applies in (10) to these projected states even if their Hamiltonian energies change, because the proof uses only total photon number. Complete positivity and trace preservation imply trace-norm contraction between states for both channels with the reference. Taking k→∞ proves (10) for each constrained state, with L uniform over all states and references. Taking the supremum proves (7).

For small δ choose t=δ/L when C≠0, combine (6) and (7), and conclude K_E(δ)≤O(1/δ). In particular all contractive GCOs are approximable in ECD for every E>0. Strong convergence follows also directly: finite-energy inputs are trace-norm dense, and approximate channels are contractions, so convergence for this fixed t→0 on finite-energy inputs extends to all inputs.

## 6. Inverse-linear energy lower bound, even for non-Gaussian ancillary states

Assume now that Φ is contractive but the equality of supports fails. Since B=D/2+C≥D/2≥0, supp(B) contains supp(D). Failure implies there is a unit vector u∈ker D with b=u† C u=u† B u>0: otherwise C vanishes on ker D by positivity, giving supp C⊆supp D and restoring equality. Because D,C commute with Ω_out, decompose into frequency blocks and choose such u within a single output frequency ω>0.

Let Ψ be any allowed passive dilation with ECD error≤δ. Its matrix A', and auxiliary block L as in §3, satisfy D'=I−A'A'†=LL† and
 ||D'−D|| ≤(||A'||+||A||)||A'−A|| ≤ 2 C_* δ           (11)
by (3). Since Du=0,
 ||u† L||²=u†D'u≤2C_*δ.                              (12)
Only ancillary modes at frequency ω appear in the row u†L, by energy preservation.

Feed the vacuum into the target Φ. Its output is centered gauge-invariant Gaussian with symmetrized covariance AA†/2+B; the marginal in the single mode u has mean photon count b, since u†AA†u=1. Its vacuum probability is 1/(1+b) (thermal geometric distribution), so the probability of at least one photon is p_b=b/(1+b)>0. This follows directly from the one-mode gauge-invariant Gaussian characterization, or from the coherent-state mixture of circular Gaussian amplitude at variance b. Let Q=I−|0⟩⟨0| in the u mode (tensor identity elsewhere), a bounded projection. The output of the allowed approximate channel has expectation of Q at least p_b−δ, by the trace-norm error on the vacuum. In particular, if δ≤p_b/2, its expected photon number in this mode is ≥p_b/2, since a†a≥Q as positive operators.

In the passive realization, with the input in vacuum and independent of τ, the output annihilator in mode u is (u†A')a_in+(u†L)b_R. The input contributes zero to normal photon moments, and cross terms vanish. If τ has finite energy, the mean count is
 N_out,u=Tr(τ (u†L b_R)†(u†L b_R))
 ≤ ||u†L||² Σ_{k:ν_k=ω} Tr(τ b_k†b_k)
 ≤ ||u†L||² K/ω.                                   (13)
The first inequality is ordinary vector Cauchy–Schwarz of the annihilator maps acting on a vector, extended to mixed states by spectral decomposition; for general finite-energy states it follows from the positive one-particle moment matrix. This includes all anomalous moments and displacement means automatically: no centering or Gaussianity is assumed. If τ has infinite energy, the desired lower bound is automatic. Combining (12)–(13) with N_out,u≥p_b/2 yields
 K ≥ ω p_b/(4 C_* δ).                               (14)
This proves the positive lower constant in (c). It also proves directly that bounded-energy approximations cannot converge ECD or strongly to a contractive support-mismatched target; the latter assertion follows using (3) along any hypothesized convergent subsequence with compact A', or the preceding strong-to-ECD fact for standard input Hamiltonians.

The argument uses only a coherent/vacuum Weyl test and a bounded nonvacuum projection, not convergence of output moments. In particular a tiny high-energy tail in an auxiliary state cannot evade the lower bound while maintaining the approximation distance.

## 7. Canonical example and operational interpretation

For one equal-frequency mode with A=1 and B=b>0, Φ=N_b is the standard additive Gaussian noise channel. The explicit realization of Φ_t=N_b∘L_{e^{-t}} is a beam splitter of transmissivity e^{-t} mixing the input with a thermal ancillary mode of mean photon number b/(1−e^{-t}). This uses energy ω b/(1−e^{-t}). Equations (7) and (14) show that, for every E>0, even allowing arbitrary ancilla states and many modes, the infimum incoming energy for ECD error at most δ is Θ(1/δ). The constants need not be optimal, and the exponent is the sharp statement. If E=0, only the vacuum input is tested and the obstruction and inverse-linear theorem do not apply; the hypothesis E>0 is essential.

If ||A||>1, there is not merely a divergent price, but a fixed unavoidable operational error with the specified model. This corrects any interpretation of the primary source's informal sentence as an assertion of arbitrarily accurate passive approximation of amplifiers. It does not contradict their exact characterization or their distinction between passive and active/modulated descriptions. In particular general Gaussian dilations with active squeezing, arbitrary energy-preserving non-Gaussian interactions, operations controlled by a measurement result, approximation to a finite list of specially chosen input states, or weaker resource or approximation notions are not ruled out here. The theorem supplies a complete answer to the approximation question for the source's deterministic passive hardware model once a conventional operational metric and incoming mean-energy cost are specified. It does not purport to quantify arbitrary thermodynamic work, free energy, or coherence resources.

## References

- X. Hu, L. Lautenbacher, G. Spaventa, M. B. Plenio, N. H. Y. Ng, J. Son, *Gaussian time-translation covariant operations: structure, implementation, and thermodynamics*, arXiv:2601.02471v2, https://arxiv.org/pdf/2601.02471v2 (Definitions 1–2, Lemma 1, Eqs. 3–7, discussion p. 5).
- M. Idel and R. König, *On quantum additive Gaussian noise channels*, Quantum Inf. Comput. 17 (2017), 283–302, https://www.rintonpress.com/xxqic17/qic-17-34/0283-0302.pdf (Theorem 1, exact passive dilation).
- L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New J. Phys. 20 (2018), 113012, https://doi.org/10.1088/1367-2630/aae738 (general Gaussian-unitary approximation, not passive).
- M. E. Shirokov, *Energy-constrained diamond norms and their use in quantum information theory*, https://arxiv.org/abs/1706.00361 (strong topology). Our main estimates are direct and do not depend on the general equivalence theorem.
