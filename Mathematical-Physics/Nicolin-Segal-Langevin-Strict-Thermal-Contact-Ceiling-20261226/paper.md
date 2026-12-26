# Sharp thermal-contact conductance ceiling for conservative Langevin networks
Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 9c386f7c986eb3f5d95a08d6fdff2996b3cd5cfdcb359cb2fe5b1512dda6b073.

**Prior-derived non-strict cap.** Dechant–Sasa (2018), Eqs. (14), (85), together with bathwise stationary entropy balance, directly imply the non-strict drag harmonic-mean ceiling by coordinatewise Cauchy–Schwarz. The contribution here is the explicitly strict disjoint-coordinate inequality, a cutoff proof requiring only kinetic moments in a regular stationary state, and the force-sensitive surplus. The harmonic example is a sharpness witness, not a new two-bead solution. See the additional priority receipt for Thomas–Johal (2026) and earlier contact-conductance work.

## 1. Motivation, exact primary and prior distinction
Yelena Nicolin and Dvira Segal, *Thermal conductance of the Fermi-Pasta-Ulam chains: Atomic to mesoscopic transition*, Phys. Rev. E 81, 040102(R) (2010), DOI10.1103/PhysRevE.81.040102, arXiv:0911.1371. Primary PDF pp1–3 Eq(1),(2) exactly fixed-boundary classical Hamiltonian FPU (harmonic, quartic, or both), unit masses, independent white Langevin boundary thermostats with drag γ_L,γ_R and noise strength 2γ_i T_i. Heat conductance K=steady chain current/(T_L−T_R). Eq(3)–(4) explicitly gives harmonic weak-contact ceiling γ/2 for equal drags; the effective-phonon discussion Eq(8) predicts T^1/2 contact-dominated quartic regime in strong coupling (friction), contrasted with mesoscopic T^1/4. The paper describes finite fitting ranges and strong/weak friction crossovers; we do NOT claim it asserted unbounded fixed-drag conductance for T→∞ or that its numerical fits are wrong. The theorem below gives an exact universal mathematical ceiling under those thermostat dynamics and therefore limits any positive-power extrapolation at fixed contact drag. It is a related general analytic result, not a refutation of a literal source conjecture.

Important prior: Dechant–Sasa, *Entropic bounds on currents in Langevin systems*, arXiv:1803.09447, PRE97,062101 (2018), DOI10.1103/PhysRevE.97.062101, derive general current–entropy-production CS bounds including heat currents (Eq14 and underdamped heat application Eq85). The bathwise Fisher/Cauchy–Schwarz mechanism used here is their standard principle, not first novelty. Shiraishi et al earlier heat-current entropy bounds and Iacobucci–Legoll–Olla–Stoltz arXiv:1107.1766 discuss mechanically forced rotor heat/entropy balances (not the present undriven bound). Velizhanin et al, *Crossover behavior of the thermal conductance and Kramers' transition rate theory*, Sci Rep 5,17506 (2015), discuss friction-controlled injection ceiling and weak-contact formula for harmonic lattices, not claimed new. Cuneo–Eckmann–Hairer–Rey-Bellet, *Non-Equilibrium Steady States for Networks of Oscillators*, arXiv:1712.09413, Theorem2.13 gives smooth unique invariant densities and exponential energy moments under their connectivity/nondegeneracy/coercivity conditions. Existence/ergodicity is separate, not claimed for every arbitrary chosen conservative network. Our additional contribution is the exact sharp two-terminal aggregate friction cap for arbitrary conservative coupling, the strict equality obstruction for distinct finite contacts, a finite-force resistance surplus and a cutoff proof requiring no assumed entropy/Fisher tails. Conventional exact prior searches found the above general machinery and harmonic special cases but not this precise all-network combination; hence treat as prior-derived bound plus refinements, with novelty provisional. Live repository exact source ID0911.1371 zero. No inaccessible archive bypass.

## 2. Model and statement
Finite unit-mass Hamiltonian dynamics on R^{2N} with coordinates (q,p), H=|p|²/2+V(q), V smooth, bounded below and confining so H proper (after shifting V≥1). Conservative force F_i(q)=−∂_{q_i}V. Two disjoint nonempty contact sets B_H,B_C, independent real Brownian baths at fixed T_H>T_C>0, friction γ_i>0 on contacts and zero elsewhere:
dq_i=p_i dt,
dp_i=F_i(q)dt−γ_i p_i dt+√(2γ_i T_i)dB_i
for contact i, T_i=T_H or T_C; elsewhere Hamiltonian. No external force/work, no shared bath coordinates across temperatures, no time-dependent potential, no colored-noise/non-Markovian bath. Suppose the dynamics has a stationary probability density ρ≥0 smooth (C² suffices for the integrations here), with finite second kinetic moments. No a priori entropy, Fisher information, force-moment or heat-bath mixing uniformity assumption. All theorem statements are about such stationary states, and do not require uniqueness.

Define θ_i=E p_i²>0 for bath contacts. By Itô or stationary generator, heat entering system from thermostat i is J_i=γ_i(T_i−θ_i). Put Γ_H=Σ_{i∈B_H}γ_i and Γ_C similarly, J=Σ_H J_i=−Σ_C J_i, and weighted kinetic contact temperatures
θ_H=Σ_H γ_iθ_i/Γ_H=T_H−J/Γ_H,
θ_C=Σ_C γ_iθ_i/Γ_C=T_C+J/Γ_C.
Then
0≤J < [Γ_H Γ_C/(Γ_H+Γ_C)] (T_H−T_C).
The non-strict bound is sharp over all such networks with prescribed positive aggregate drags, already approached by a two-mode harmonic family with the two baths on distinct sites. No assertion of saturation for every predetermined contact geometry or number of coupled but distinct bath coordinates. If J>0 then θ_H>θ_C; this is a statement about weighted boundary kinetic temperatures, not a maximum principle for every interior site's local kinetic temperature.

For one hot and one cold contact with E F_i²<∞, if J>0 there is the stronger explicit resistance bound
(T_H−T_C)/J ≥ 1/γ_H+1/γ_C
 + γ_H T_H θ_C/(θ_H E F_H²)
 + γ_C T_C θ_H/(θ_C E F_C²).             (A)
A vanishing force second moment at a contact is incompatible with J>0. This is state-specific and uses actual stationary force moments, no universal finite material coefficients inferred.

For arbitrary masses m_i>0 and physical drag force −g_i velocity_i, replace p_i in the proof by normalized momentum p_i/√m_i, γ_i by rate g_i/m_i, θ_i by E p_i²/m_i, F_i by physical force divided by √m_i. Hamiltonian vector field still divergence free and preserves H after constant volume scaling. k_B=1 convention; restore k_B in conductance with ordinary temperatures.

## 3. Exact stationary energy and Fisher entropy identities
Generator L=A+Σ_i γ_i(−p_i ∂_p_i+T_i ∂²_p_i), A=p·∇_q+F·∇_p divergence free and A H=0. The Fokker–Planck equation is
0=−Aρ+Σ_i γ_i ∂_p_i(p_iρ+T_i∂_p_iρ).
Energy balance is rigorous without unbounded-force moments: test against a smooth truncation of H with f_R'(H)=χ(H/R), χ=1 on [0,1], 0 on [2,∞), smooth with compact derivative, subtract the constant outside the support. Then A f_R(H)=0,
L f_R(H)= Σγ_i [f_R'(H)(T_i−p_i²)+T_i f_R''(H)p_i²].
Finite kinetic second moments and |f_R''|≤C/R imply by limit Σ_i J_i=0.

For each i define I_i=∫_{ρ>0} (∂_p_iρ)²/ρ. Establish
Σ_i γ_i T_i I_i=Σ_i γ_i.                 (B)
To handle the noncompact stationary entropy rigorously, let φ_M(s) be smooth on (0,∞), 0≤φ_M≤1, increasing pointwise to 1 for each s>0, each compactly supported away from 0 and infinity (e.g. product of monotone smooth cutoffs in Ms and M/s). Let F_M(s) be a bounded smooth primitive of φ_M(s)/s, defined for s≥0, and let G_M'=F_M, G_M(0)=0. Then |G_M(s)|≤||F_M||∞ s. Let C_M(s)=∫_0^s φ_M(v)dv so 0≤C_M≤s and C_M↑s.

Test stationary Fokker–Planck by χ_R F_M(ρ), χ_R=χ(H/R). All supports compact by proper H. Hamiltonian term is −∫χ_R A G_M(ρ)=0 by divergence-free field and Aχ_R=0. Integrating OU once,
0=−Σ_i γ_i ∫[χ_R F_M'(ρ)(p_iρ ∂_p_iρ+T_i (∂_p_iρ)²)+
 (∂_p_i χ_R)F_M(ρ)(p_iρ+T_i∂_p_iρ)].
For drift main term F_M'(ρ)ρ∂ρ=∂ C_M(ρ); integrate by parts to obtain −∫χ_R C_M−∫p_i ∂χ_R C_M. For diffusion cutoff term use F_M(ρ)∂ρ=∂G_M(ρ) and integrate by parts once more; equals −∫∂²χ_R G_M. No unweighted ρlogρ or Fisher tails required. Derivatives of χ_R supported on R≤H≤2R where p_i²≤4R; |p_i∂χ_R|≤C, |∂²χ_R|≤C/R. For fixed M all cutoff contributions therefore vanish by tail mass bound and bounded F_M, |G_M|≤C_M'ρ in the sense of a fixed constant times ρ, 0≤C_M≤ρ. Choose χ nonincreasing, so χ_R↑1 pointwise, and pass R→∞ by monotone convergence on nonnegative diffusion integrand. We obtain
Σγ_i T_i ∫ F_M'(ρ)(∂ρ)² = Σγ_i ∫ C_M(ρ).
Now M→∞ by monotone convergence. On ρ=0 differentiable nonnegative density has derivative zero. This proves (B) and finiteness of each bath Fisher I_i, even with no assumed entropy moments. This is the rigorous stationary Shannon entropy balance written as Fisher identity.

Using the same energy cutoff in ∫p_i ∂_p_iρ gives ∫p_i∂ρ=−1 (integrability by finite I_i and θ_i and cutoff boundary tail). Cauchy–Schwarz gives I_i θ_i≥1. Define score s_i=∂ρ/ρ on positive density, arbitrary zero off support. Then deficit
D_i=I_i−1/θ_i=E(s_i+p_i/θ_i)^2≥0.        (C)
The nonnegative entropy production into baths follows exactly:
Σγ_i/T_i E(p_i+T_i s_i)^2
=Σγ_i(θ_i/T_i−2+T_i I_i)
=Σγ_i(θ_i/T_i−1)=−ΣJ_i/T_i
=J(1/T_C−1/T_H)≥0.
Thus J≥0; this is the usual bath entropy identity with direct rigorous cutoff.

## 4. Universal contact cap and strictness
From (B),(C):
0=Σ_i γ_i(T_i I_i−1)=Σ_i J_i/θ_i + Σ_i γ_i T_i D_i.
In particular Σγ_i T_i/θ_i≤Σγ_i. For each temperature group convexity of x↦1/x with weights γ_i/Γ_group gives
Γ_H T_H/θ_H+Γ_C T_C/θ_C ≤ Σ_i γ_i T_i/θ_i≤Γ_H+Γ_C.
Subtract the total drags and use definitions:
J/θ_H−J/θ_C ≤0.
If J>0, θ_H≥θ_C. Therefore ΔT= T_H−T_C≥ J(1/Γ_H+1/Γ_C). If J=0 this is immediate.

Suppose equality in the positive-current cap. Then θ_H=θ_C and both inequalities in the weighted Jensen chain must be equalities, in particular every D_i=0. Equation (C) implies ∂_p_iρ=−p_iρ/θ_i a.e.; by smoothness this equality of continuous expressions holds everywhere (on zero density derivative already zero). Integrating along p_i, ρ is a factorized centered Gaussian in p_i independent of all other variables. Such a factorization cannot support a nonzero J_i in this disjoint-coordinate conservative setting. For rigorous proof without force moment assumptions, use stationary test p_i²χ(H/R)/2. Its Hamiltonian contribution is χ_R p_i F_i, whose integral exactly zero by oddness in p_i (ρ Gaussian even, χ_R depends on p_i², F_i independent of p_i); compact support ensures integrability. OU main part χ_R γ_i(T_i−p_i²) tends to J_i. All cutoff OU errors vanish: L_b χ_R bounded on the shell uniformly (p_b²/R≤4, |∂²χ_R|≤C/R); multiplied by p_i² integrable and shell mass weighted by p_i² tends to zero. Cross product term ∂p_i(p_i²/2)∂p_iχ_R=O(p_i²/R) likewise. Hence J_i=0 for every contact and J=0, contradiction. Thus cap strictly below equality at any finite network with positive current and regular density on distinct bath momenta. If J=0 then strict cap automatic since temperatures unequal and drags positive. Same-coordinate hot/cold baths would not have this strictness (direct thermal path) and are expressly excluded.

## 5. Force-sensitive surplus for two contacts
With only one contact in each group, identity above reads
J(θ_H−θ_C)/(θ_Hθ_C)=Σ_i γ_i T_i D_i.
Suppose finite E F_i². Stationarity of kinetic energy gives E p_iF_i=−J_i by cutoff as in §4; the uncut expectation now integrable by Cauchy–Schwarz. Also E F_i s_i=∫F_i∂p_iρ=0: integrate with energy cutoff, derivative of cutoff times F_i has integral→0 by finite force² and |∂pχ_R|≤C/√R. Thus E[F_i(s_i+p_i/θ_i)]=−J_i/θ_i. Cauchy–Schwarz gives D_i≥J_i²/(θ_i² E F_i²). If E F_i²=0 stationarity forces J_i=0. For J>0 insert bounds and J_H=−J_C=J; multiply by θ_Hθ_C/J²:
(θ_H−θ_C)/J≥ γ_H T_H θ_C/(θ_H E F_H²)+γ_C T_C θ_H/(θ_C E F_C²).
Since θ_H−θ_C=ΔT−J(γ_H^-1+γ_C^-1), this is precisely (A). In particular exact resistance has nonnegative force-sensitive surplus beyond pure contact resistance. In the conventional weak/strong phonon picture this is consistent with finite intrinsic/interaction transport; it does not identify a unique bulk resistance or interior profile.

## 6. Sharpness: exact two pinned harmonic coordinates
Take N=2, V=a(q_1²+q_2²)/2+κ(q_1−q_2)²/2, a>0, κ>0; both contacts distinct, drags g_1=γ_H, g_2=γ_C. Linear drift asymptotically stable: deterministic H derivative −g_1p_1²−g_2p_2²≤0, its largest invariant zero-dissipation set is origin (p=0 and positive definite stiffness forces q=0), so asymptotic stability by Lyapunov/LaSalle or direct Hurwitz argument. Noise in both p, q driven by p, Kalman rank full, so unique centered nonsingular Gaussian NESS by standard OU covariance formula. Let A_0=a+κ, Q=E qq^T, P=E pp^T, E q_1 p_2=z=−E q_2 p_1 and E q_i p_i=0 by stationarity of q_i² and q1q2. Kinetic stationarity for p1²,p2² gives J=κz=g_1(T_H−P11)=g_2(P22−T_C). Off-diagonal p1p2 stationarity gives 0=−(g_1+g_2)P12 since equal stiffness diagonal means ±A_0 z cancel and cross q_i p_i=0. Therefore P12=0.
The q_i p_j stationary equations read
P11=A_0 Q11−κ Q12,  P22=A_0 Q22−κ Q12,
κ Q11−A_0 Q12=g_2 z,
κ Q22−A_0 Q12=−g_1 z.
Subtract: P11−P22=A_0(g_1+g_2)z/κ=A_0(g_1+g_2)J/κ². Also boundary balance gives P11−P22=ΔT−J(1/g_1+1/g_2).
Consequently exact conductance
J/ΔT=[1/g_1+1/g_2+(a+κ)(g_1+g_2)/κ²]^{-1}.
As κ→∞ the last term→0, proving sharp cap for prescribed positive aggregate drags, even with distinct bath coordinates and fixed finite pinning. At every finite κ strict. The harmonic calculation is elementary and part of well-established harmonic conductance theory; not claimed newly discovered. It certifies sharpness of the potential-independent cap. Zero coupling κ=0 separate J=0.

## 7. Interpretation and limitations
At equal drag γ and one contact per end, K<γ/2 at every fixed pair of different positive temperatures for any regular conservative network. This recovers the source harmonic weak-contact ceiling as an actual potential-independent bound, independent of chain length, anharmonicity and temperature ratio. Thus any observed or predicted positive-temperature power law of K cannot extend to arbitrarily large mean temperature with fixed drags and a fixed model supporting such stationary densities. It can hold in finite parameter regions and in joint scaling with drags; no quantitative estimate of transition temperature supplied. Boundary contact temperatures order is rigorous; interior kinetic temperature monotonicity is not claimed. Multi-bath aggregate inequality holds regardless of graph geometry but only for two temperature groups, no active work or other reservoirs. Source FPU proper Hamiltonian satisfies conservative structure; apply to its smooth stationary state with finite kinetic moments (established by separate known existence theorems under suitable conditions). No blanket existence theorem for arbitrary V, quantum/colored bath, measured thermal device, microscopic phonon model calibration or commercial performance. Two independently assigned cold mathematical/source audits passed; no definitive priority or physical validation.