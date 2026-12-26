# Strong-dissipation depolarizing heat baths are not universal on the actual relaxation scale

Candidate mathematical limitation of the universal depolarizing heat bath conjecture in Alexander Ramírez Bolaños, Héctor J. G. Moreno Carrión and Thomas Gorin, Minimal dissipation model for bipartite quantum systems at finite temperature, arXiv:1802.05812v2, https://arxiv.org/pdf/1802.05812. Source §II.B Eq.(7)–(8) defines the global near-environment reset to its thermal state with one scalar rate; §III p4 motivates convergence as dissipation/coupling ratio tends to infinity, with initial near environment thermal; §IV p8 conjectures central relaxation can be equally well described by that minimal bath for general Markovian near-environment dissipation. The source does NOT state a specific time-domain topology or error quantifier; most numerical comparisons use fixed scaled horizontal ranges. We therefore prove a precise failure of universal approximation on the nontrivial relaxation timescale (and uniform over all times), **not a contradiction of a compact fixed-physical-time limit** or their particular oscillator numerics. In fact we also prove why fixed physical time universality can be true in a trivial Zeno sense. No laboratory or hardware validation, no external priority claim.

Exact live internal GitHub search 1802.05812 gave zero hits before development. Direct conventional author/identifier/source and depolarizing-heat-bath universality/counterexample searches located the original source and related dissipative models, not a matching exact counterexample. The standard effective inverse-Lindbladian/adiabatic elimination mechanism used in Section 4 is known, e.g. Azouit–Sarlette–Rouchon arXiv:1603.04630, Azouit–Chittaro–Sarlette–Rouchon arXiv:1704.00785 (second-order reduced Lindblad dynamics), Zanardi–Campos Venuti arXiv:1404.4673 and 1412.6198 (dissipation projection/Zeno). Credit these primary sources; no claim of new adiabatic elimination. The specific exact thermal counterexample and scalar-calibration obstruction targeted at the 2018 source is the proposed contribution, priority provisional. No restricted archive access attempted.

## 1. The exact finite-temperature counterexample

Let the central system A=A_1 A_2 and its near environment E=E_1 E_2 each consist of two qubits. Each environment qubit has the same finite-temperature thermal density τ=e^(−β E_0 Z/2)/Tr e^(−β E_0 Z/2), with any fixed β>0, E_0>0. Denote m=Tr(τ Z), v=Tr[τ(Z−mI)^2]=1−m²>0, B=Z−mI. Use central Hamiltonian zero and environment Hamiltonian (E_0/2)(Z_{E_1}+Z_{E_2}); the latter commutes with all relevant diagonal bath dynamics and can be dropped in its interaction picture. Let the symmetric centered coupling be
H=(g/2)(Z_{A_1}⊗B_{E_1}+Z_{A_2}⊗B_{E_2}), fixed g>0
with identities on unlisted tensor factors, ℏ=1. Start A in |+><+|⊗|+><+|, E in τ⊗τ, independent as the source requires.

For bath qubit j let R_j(X)=Tr_{E_j} X⊗τ_{E_j}, restored to the same tensor order. Each R_j−I is a valid Lindblad reset generator: its semigroup is e^(−t) I+(1−e^(−t)) R_j, or Kraus jumps sqrt(τ_i)|i><k| yield generator R_j−I. It only acts on the corresponding near-environment factor and has unique thermal stationary state there. Define the actual dissipative generator on A E
L_γ=−i[H,·]+γ(R_1−I)+2γ(R_2−I).
The dissipation-only bath semigroup is primitive on E, uniquely stationary τ⊗τ, reversible on its diagonal population process and exponentially relaxing; both rates go to infinity together with their ratio fixed. This is a finite-dimensional legitimate thermal Markovian near-environment model, without direct central dissipation or initial hidden bath correlations. It respects the general hypotheses of source §IV and one overall scale γ/g→∞.

Compare with the source's single-rate global depolarizing heat bath
L_DH,κ=−i[H,·]+κ(R−I), R(X)=Tr_E X⊗(τ⊗τ),
for arbitrary κ≥0 (which may depend arbitrarily on γ). Equation (7) of the source has a factor 2 in the dissipator convention and (8) shows the actual reset rate; here κ is the actual reset rate, all possible scalar calibrations allowed.

Write ρ_A,γ(t) and ρ_A,DH,κ(t) for the reduced central states under these two models. Then
liminf_(γ→∞) inf_(κ≥0) sup_(t≥0) ||ρ_A,γ(t)−ρ_A,DH,κ(t)||_1 ≥ 1/8.
More strongly at the single time t=γ u_* with u_*=2 log 2/(g² v), the liminf with inf over all κ already ≥1/8. Consequently the nontrivial slow relaxation cannot be captured uniformly by any single-rate depolarizing bath, regardless of scalar calibration. The same obstruction persists if κ is allowed to vary with time while maintaining this symmetric reset form.

## 2. Exact reduced coherence formula and slow limit

The actual generator splits into commuting independent pair generators on A_1 E_1 and A_2 E_2 (the initial state splits as well). Fix one pair, near-bath reset rate rγ, where r=1 or 2. In the Z eigenbasis of A, its off-diagonal block evolves under the anticommutator with (g/2) B and the reset. Each E block remains diagonal, because τ and B diagonal and resetting maps to diagonal; positivity of the full density and the GKSL form are unaffected by complex off-diagonal blocks. Let a_i(t) denote the E diagonal entries of the off-diagonal A block multiplied by 2 so that a_i(0)=τ_i (the initial central coherence is 1/2). With b_i the two values of B, the exact ODE is
a_i'=−ig b_i a_i + rγ(τ_i Σ_j a_j−a_i).
Thus M_r(t)=Σ_i a_i(t) is twice the central coherence, and equivalently it is the characteristic expectation E exp(−ig∫_0^t B(s) ds) for stationary two-state classical reset noise, with at each Poisson reset rate rγ a new value drawn from τ. This equivalence follows by the same two-coordinate Feynman–Kac ODE, but no probabilistic CLT is needed.

Let Z_r(t)=Σ_i b_i a_i(t). Since Στ_i b_i=0,
M_r'=−ig Z_r,
Z_r'=−rγ Z_r−ig Σ b_i² a_i.
The two-valued variable satisfies b_i²=v+h b_i with h=b_0+b_1 and v=−b_0 b_1=1−m², because its mean is zero and its two values are distinct. Hence exactly
M_r''+(rγ+ig h)M_r'+g² v M_r=0,
M_r(0)=1, M_r'(0)=0.
Its two characteristic roots, for large γ, can be labeled λ_s,λ_f with
λ_s=−g²v/(rγ)+O(γ^−2), λ_f=−rγ+O(1).
Indeed with z=1/γ the equation for λ/γ is ξ²+(r+igh z)ξ+g²v z²=0; roots near 0 and −r are analytic by simple-root implicit function, and comparing coefficients gives λ_s as above. Initial conditions yield
M_r(t)=A_s e^(λ_s t)+A_f e^(λ_f t),
A_s=−λ_f/(λ_s−λ_f)=1+O(γ^−2), A_f=λ_s/(λ_s−λ_f)=O(γ^−2).
For every u≥0 fixed, and uniformly in bounded intervals of u≥0,
M_r(γu)→exp(−g²v u/r).
Indeed λ_s γ→−g²v/r, A_s→1, fast term bounded by O(γ^−2) since Re λ_f<0 eventually. This proves explicit unequal slow-scale coherence decay rates after arbitrarily strong dissipation.

The observable X Pauli on central spin j has expectation Re M_r. At u_*=2 log 2/(g²v), r=1 gives 1/4, r=2 gives 1/2. Under the source DH generator the two central spins have exactly equal X expectation at every finite time, for every κ: simultaneous exchange A_1↔A_2, E_1↔E_2 is a symmetry of H, global reset and initial state. This remains a symmetry for time-varying scalar κ. Therefore the observable O=(X_{A_2}−X_{A_1})/2, with operator norm 1, has DH expectation zero identically, but its actual expectation at γu_* tends to (1/2−1/4)/2=1/8. Trace norm dominates the difference of expectation of every norm≤1 observable, giving the stated bound uniformly in κ. Trace distance in the convention one-half trace norm has lower bound 1/16. No lower bound on κ, choice of rate matching or exchange of large-time limits is necessary.

For each fixed physical t, M_r(t)→1 uniformly on compact time intervals by these same roots. And any DH actual reset rate κ→infinity freezes this centered system dynamics on fixed physical time intervals as Section 4 shows. Thus the above is not refuting that weak fixed-time statement; it is an exact obstruction to the source's meaningful characterization of relaxation dynamics, including nontrivial time scales, by the single scalar rate. The paper compares finite intervals and never formalizes its strongest possible mode of convergence, so no claim is made of a literal counterexample to an expressly specified compact-time limit.

## 3. Physical and mathematical scope

Both bath components have the same finite β and Hamiltonian, both reset to exactly their Gibbs states, and decay rates differ only by the fixed coefficient 2 multiplying the same global scale γ. This is a single near-environment bipartite model (A versus E) with two bath degrees of freedom; the source's general conjecture explicitly permits near environment degrees, not only its numerical oscillator. A depolarizing map resetting the entire near environment to its Gibbs state with one scalar rate necessarily treats both equally here. The near-environment-only original rate ratio cannot be removed by choosing a different scalar κ, a time rescaling common to both, or a single adjusted temperature common to identical components (symmetry remains). The result does not exclude richer minimal baths with several independent rates, nor the source's fitted oscillator models. It shows why a single scalar heat-bath model cannot in general encode distinct near-environment relaxation modes that couple to distinct central observables.

## 4. General finite-dimensional centered-interaction criterion (standard elimination mechanism, applied here)

We give a self-contained quantitative finite-dimensional proof of the slow generator formula to clarify the exact obstruction. This mechanism is classical adiabatic elimination; cite the earlier work above rather than claim the formula as new.

Let E finite dimensional and L_E a primitive GKSL generator with faithful stationary τ_E, in the explicit sense that on trace-zero operators all eigenvalues of L_E have strictly negative real parts and all operators evolve toward Tr(X)τ_E. Put L_0=Id_A⊗L_E, P(X)=Tr_E X⊗τ_E, Q=I−P. Then L_0 P=P L_0=0 and the restriction L=L_0|ran Q is invertible, with ||e^(tL)||≤C e^(−at) for some a>0 (finite-dimensional Jordan form, choose a smaller than the minimum absolute spectral real gap). Norms below are induced trace norm on appropriate subspaces; all spaces finite dimensional. Let A_0=−i[H,·] a bounded Hamiltonian generator, and assume P A_0 P=0 (centered coupling with no remaining central Hamiltonian, or suitable interaction representation where this is exactly true; no time-dependent representation is invoked here). Start x(0)=ρ_A⊗τ_E, y(0)=0 where x=P D, y=Q D, and D(t)=e^{t(γ L_0+A_0)}D(0). Then
x'=P A_0 y, y'=γ L y+ Q A_0 x+Q A_0 y.

Because full dynamics CPTP, ||D(t)||_1=1, and fixed projections uniformly bound ||x||,||y|| initially for all t. Variation of constants for y using only the fast L yields
y(t)=∫_0^t e^{γL(t-s)} Q A_0 D(s) ds,
so ||y(t)||≤C'/γ and ||x'(t)||≤C''/γ uniformly t≥0. Rewrite the same integral as
y(t)=∫_0^t e^{γL(t-s)} Q A_0 x(t) ds + R(t).
The error replacing x(s) by x(t) is bounded by C∫_0^t e^(−aγ(t-s))(t-s)/γ ds=O(γ^−3), using the derivative bound; the remaining Q A_0 y(s) term is O(γ^−2). The first integral equals −γ^-1 L^-1 Q A_0 x(t)+γ^-1 e^{γLt} L^-1 Q A_0 x(t), by integrating the semigroup on ran Q. Thus
x'(t)=γ^-1 K x(t)+O(γ^−2)+O(γ^-1 e^(−aγt)),
K=−P A_0 L^-1 Q A_0 P.
All constants independent of t, γ≥1, and initial central density. On t=γu, write x_γ(u)=x(γu); then dx_γ/du=K x_γ+O(γ^-1)+O(e^(−aγ²u)), uniformly on u≥0. Integrating variation of constants on any compact [0,U] gives sup_{u≤U}||x_γ(u)−e^(uK)x_γ(0)||=O_U(γ^-1). The limiting map on central states is CPTP since it is a finite-dimensional norm limit of CPTP reduced maps. In particular for fixed physical times x(t)→x(0), by ||x'||=O(1/γ), consistent with the trivial fixed-time limit.

For a global scalar-reset bath L_0,DH=λ(P−I), λ>0, L_DH|Q=−λ I and effective generator K_DH=λ^-1 P A_0 Q A_0 P. Consequently for a fixed scalar rate calibration κ=λγ, the slow dynamics for every central input and every finite u are equivalent **if and only if**
−P A_0 (L_0|Q)^−1 Q A_0 P=λ^-1 P A_0 Q A_0 P
on ran P. Sufficiency follows from matching slow generators; necessity follows from equality of limiting semigroups for all central density inputs and differentiating at zero (densities span the operator space linearly). This is an exact criterion applying the standard inverse-Lindbladian mechanism. The classification is not a claim about arbitrary time-dependent Hamiltonians, central free Hamiltonians not satisfying P A_0 P=0, or nonprimitive near baths. It shows bath dependence through an inverse operator, generically not one scalar. The explicit example above avoids all abstract approximation ambiguities, including permitting κ/γ to vary without a finite positive limit.

No hardware experiment, performance forecast, formal proof, first-priority claim, or accepted correction is asserted.