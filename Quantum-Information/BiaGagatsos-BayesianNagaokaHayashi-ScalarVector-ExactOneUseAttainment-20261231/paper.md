# Exact Bayesian Nagaoka–Hayashi attainability for scalar–vector moment systems

**Source and scope.** Leo Bia and Christos N. Gagatsos, *Saturating the Bayesian Nagaoka–Hayashi bound within numerical precision for the depolarization SU(2) rotation channel*, arXiv:2607.15398v2 (5 November 2026), Phys. Rev. A, DOI 10.1103/p7vp-vyxf, §III Eq. (8), §VI and §VII, report numerical near-attainment for k=1–4 parallel calls and explicitly do not prove exact attainment. We prove an exact structural criterion covering arbitrary scalar and vector representation multiplicities, and deduce the globally probe-optimized exact result for one depolarized SU(2) rotation with any radial prior. This is not a claim for general multiparameter models, higher-spin moments, or arbitrary k>1; general Bayesian NH nonattainment counterexamples are known. The Suzuki Bayesian NH SDP and tester covariance methods are credited.

## 1. A class of finite-dimensional Bayesian models

Let n≥2 be the number of real parameters, with loss ||hatθ−θ||²/n and unrestricted reports hatθ∈R^n. Let the quantum state family ρ(θ) have a probability prior with finite second moments. Write

  Γ₀=E ρ(θ), Γ_i=E θ_i ρ(θ), P=E ||θ||²/n.

Suppose the Hilbert space decomposes as S⊕(V⊗C^n) for finite complex multiplicity spaces S,V, where the moment operators have the form

  Γ₀=A⊕(B⊗I_n),
  Γ_i = [[0, C⊗⟨i|], [C†⊗|i⟩, 0]],   i=1,…,n,

where A≥0 on S, B≥0 on V, C:V→S, Tr A+n Tr B=1, and the standard coordinate basis on C^n is |i⟩. This is the scalar–vector moment hypothesis. The whole state family need not be O(n)-covariant: only these prior-integrated moments matter for quadratic loss.

We may restrict to the support of Γ₀. Indeed, the expected nonnegative scalar ⟨v|ρ(θ)|v⟩ vanishes for any v in ker Γ₀, so ρ(θ) v=0 almost surely, simultaneously for a basis of the kernel. All Γ_i vanish on that kernel as well, and C maps the support of B into the support of A. Every physical measurement can be compressed to the support; conversely, effects on the support extend to the full space by adding a zero-report effect on the kernel. The same is true for the NH SDP by blockwise compression of its PSD matrix and extension by zero X,L on the kernel with the identity bottom block. Thus we assume A,B positive definite on their respective nonzero support spaces; if either support is zero then C=0, all first moments vanish, and the zero report attains risk P and the NH bound.

Write a_s,b_v for the eigenvalues of A,B in orthonormal eigenbases, and C_{sv} for the entries of C in these bases.

**Theorem A.** The exact minimum physical Bayes risk R*, the Bayesian NH SDP minimum R_NH, and the Bayesian SLD bound R_SLD satisfy

  R* = R_NH = P − 4 Σ_{s,v} |C_{sv}|²/(a_s+n b_v),
  R_SLD = P − 4 Σ_{s,v} |C_{sv}|²/(a_s+b_v).

In particular the NH bound is exactly attained, and the SLD bound is strictly lower whenever C≠0 (on the positive supports) and n≥2. The optimal measurement can be chosen projective with finitely many vector reports, via the singular value decomposition of the unique solution D to AD+nDB=2C. If the parameter prior is supported on a closed ball of radius R, every report in the stated measurement lies in that ball.

## 2. NH reduction and exact lower bound

For a POVM M_z and estimates t(z)∈R^n, the first and second operator moments are X_i=∫t_i(z) M(dz), L_ij=∫t_i(z)t_j(z) M(dz). For finite risk on the supported state space they are finite (Γ₀ there is positive definite); they satisfy X_i=X_i†, L_ij=L_ji=L_ij† and the augmented block matrix

  Z = [[L,X],[X†,I_H]] ≥0,

where X is the column of X_i. This block positivity follows by integrating the PSD tensors of the real vector (t,1) with the POVM, or implies L≥XX† by Schur complementation. The quadratic risk is

  P + (1/n) Σ_i Tr(Γ₀ L_ii) − (2/n) Σ_i Tr(Γ_i X_i).        (1)

The NH relaxation minimizes the same expression over Hermitian symmetric blocks with Z≥0. This is exactly the constant isotropic weight case of Suzuki's Bayesian NH SDP, as given in Bia–Gagatsos Eq. (8).

The moment data are covariant under all R∈O(n) and the representation U_R=I_S⊕(I_V⊗R). Simultaneous rotations of the external indices of Z and the internal conjugation by U_R preserve feasibility, the fixed identity bottom block, and (1). Haar averaging therefore preserves objective and feasibility and permits restricting to invariant X,L. This is valid for an infimum whether or not a minimizer has yet been established.

We detail the resulting invariant blocks. Under R=−I, X_i must be scalar–vector offdiagonal, and L_ij must be diagonal between the two sectors. Invariance under coordinate sign flips and permutations then gives

  X_i=[[0,D⊗⟨i|],[D†⊗|i⟩,0]],
  L_ij|_S = δ_ij α,
  L_ij|_(V⊗C^n) = β⊗δ_ij I_n + γ⊗(|i⟩⟨j|+|j⟩⟨i|),

where D:V→S arbitrary complex and α,β,γ Hermitian on the corresponding multiplicities. For the last statement, consider a component tensor T_ijkl with i,j external and k,l internal vector indices. A sign flip forces every coordinate index to occur an even number of times, so the only possible nonzero entries pair the four indices. Permutation invariance gives common values β when i=j≠k=l and γ when i=k≠j=l, or i=l≠j=k (the two equal because L_ij=L_ji); the corresponding operators are Hermitian since L blocks are Hermitian. If all four indices coincide their common value τ must satisfy τ=β+2γ: rotate a fixed coordinate to (e_1+e_2)/√2 and contract the tensor with four copies of that vector, obtaining τ=(2τ+2β+4γ)/4. This covers n=2 as well. Thus the form above exhausts the covariant matrices without assuming reality of the multiplicity spaces.

On the scalar part of the internal Hilbert space the block Schur difference L−XX† equals I_n⊗(α−DD†), so α≥DD†. On the vector part, rearrange factors so the multiplicity V comes first and the two coordinate spaces last. Let F swap those two n-dimensional factors, and Ω=Σ_i |i,i⟩ (unnormalized, squared norm n). Then

  L−XX† = β⊗I + γ⊗F + (γ−D†D)⊗|Ω⟩⟨Ω|.

On the antisymmetric subspace, symmetric subspace orthogonal to Ω, and span Ω, respectively, this is β−γ, β+γ, and β+(n+1)γ−nD†D on the multiplicity. These three subspaces are nonzero for n≥2 and mutually orthogonal with full sum. Hence feasibility is equivalent to

  α≥DD†,  β−γ≥0,  β+γ≥0,  β+(n+1)γ≥nD†D.          (2)

In particular, adding (n−1)(β−γ) to the last inequality gives nβ+2γ≥nD†D, a matrix inequality requiring no commutativity of the multiplicities.

For (1), direct block traces give the objective minus P as

  Tr(Aα)+Tr[B(nβ+2γ)]−4 Re Tr(C†D).

Since A and B are PSD, (2) makes this at least

  Q(D)=Tr(A DD†)+n Tr(B D†D)−4 Re Tr(C†D).            (3)

For every D the lower bound is sharp in the SDP: set α=DD† and β=γ=nD†D/(n+2), which satisfies (2). Thus minimizing the NH relaxation reduces exactly to the unconstrained complex matrix quadratic (3). In eigenbases of A,B it is a sum of scalar quadratics

  Q(D)=Σ_{s,v} [(a_s+n b_v)|D_{sv}|²−4 Re(conj(C_{sv})D_{sv})].

Every coefficient is positive. Its unique optimizer has D_{sv}=2C_{sv}/(a_s+n b_v), equivalently AD+nDB=2C. The minimum is −4 Σ |C_{sv}|²/(a_s+n b_v), proving the claimed SDP value.

## 3. Exact finite projective realization for arbitrary multiplicities

We construct a genuine measurement attaining (3) for each D; in particular use the minimizing D. Let D=Σ_j d_j |s_j⟩⟨v_j| with singular values d_j>0 and orthonormal left/right singular vectors. The orthogonal blocks H_j=span{s_j}⊕(span{v_j}⊗C^n) have dimension n+1. Extend to an orthogonal decomposition of the entire space by the left and right unused subspaces; assign the zero report to their orthogonal projections.

Take a regular simplex of n+1 unit real vectors u_l∈R^n, l=1,…,n+1. They satisfy

  Σ_l u_l=0,  Σ_l u_l u_lᵀ=(n+1)I_n/n,
  u_l·u_m=−1/n if l≠m.

For example, project the coordinate vectors in R^(n+1) onto the orthogonal complement of their sum, normalize, and identify that complement with R^n. Define in each H_j

  |ψ_{jl}⟩=(|s_j⟩+√n |v_j⟩⊗u_l)/√(n+1),
  M_{jl}=|ψ_{jl}⟩⟨ψ_{jl}|,
  t_{jl}=√n d_j u_l.

The ψ_{jl} form an orthonormal basis in H_j by the pairwise inner products above. The effects over all j,l and the leftover projections form a projective, complete measurement. No continuous outcomes or estimated-radius grid are needed.

For the first moments within H_j, the offdiagonal scalar–vector term is exactly d_j |s_j⟩⟨v_j|⊗⟨i| plus its adjoint: insert the report into each effect, use Σ u_lu_lᵀ=(n+1)I/n and Σu_l=0. However a simplex need not have zero third-order moment, so X_i may also contain a vector–vector block. This additional block makes no contribution to Tr Γ_i X_i because Γ_i has only scalar–vector offdiagonal entries; we do not claim the whole X_i equals the covariant SDP optimizer. For the quadratic term, every nonzero report in H_j has squared norm n d_j², so

  Σ_i L_ii|_(H_j)= n d_j² I_(H_j).

Therefore (1) for this physical projective measurement equals P+Q(D): its quadratic cost is Tr(A DD†)+n Tr(B D†D), its linear benefit is 4 Re Tr(C†D), and unused subspaces contribute zero. This establishes exact physical attainment at the minimizing D. In particular a genuine physical strategy attains the NH lower bound even if its complete second-moment matrix is different from one chosen in the covariant relaxation.

The optimal reports are actual posterior means (for nonzero-probability effects). To see this, the posterior mean minimizes the conditional quadratic risk uniquely. The exhibited measurement with the minimizing D is already globally optimal over unrestricted reports, so any differing posterior mean on an outcome of positive probability would strictly improve it, a contradiction. All effects in the support have positive probability since Γ₀ is positive definite there. If the prior is supported on a closed ball (or any closed convex reporting region), posterior means lie in that region. This proves the final assertion without requiring a separate bound on singular values. No restriction is claimed for nonconvex reporting regions.

## 4. SLD comparison

The Bayesian SLD operators satisfy (Γ₀ L_i+L_i Γ₀)/2=Γ_i. On the support this is a uniquely solvable Lyapunov equation. Its offdiagonal solution has scalar–vector map E with AE+EB=2C and E_{sv}=2 C_{sv}/(a_s+b_v). Directly using (1/n)Σ_i Tr Γ₀ L_i² gives the SLD gain 4 Σ |C_{sv}|²/(a_s+b_v). Since n≥2, a_s,b_v>0, every nonzero entry of C yields a strictly larger SLD gain than the attained NH gain. This proves the stated comparison, not a general tightness or asymptotic claim.

## 5. Corollary: one depolarizing SU(2) rotation, globally probe optimized

Consider exactly the channel convention in Bia–Gagatsos Eqs. (15)–(21): U_θ=exp(−i θ·σ) with Pauli matrices σ, followed by depolarization D_λ(ρ)=(1−λ)ρ+λ I₂ Trρ/2, 0≤λ≤1. Let θ=r n̂ have any rotation-invariant prior with finite second moment, expressed with uniform n̂ on the unit sphere conditional on r≥0 (the r=0 convention is immaterial). Set equal quadratic weights 1/3. Allow arbitrary ancilla-assisted probes and measurements with one channel call.

On the maximally entangled Bell probe the normalized Choi state is (1−λ)|v(θ)⟩⟨v(θ)|+λ I₄/4 with v(θ)=cos r|0_s⟩−i sin r Σ n̂_i |i_s⟩, where the source's orthonormal basis is formed by identity and Pauli operators acting on half the Bell state. Rephase each vector basis |i⟩=−i|i_s⟩ and put |0⟩=|0_s⟩. Moment integration, using E n̂_i=0, E n̂_i n̂_j=δ_ij/3, E n̂_i n̂_j n̂_k=0, gives the scalar–vector form with multiplicities one and

  a=(1−λ)E cos² r+λ/4,
  b=(1−λ)E sin² r/3+λ/4,
  c=(1−λ)E[r sin r cos r]/3,
  P=E r²/3, a+3b=1.

If the supported space has a=0 or b=0 then c=0 and the zero estimate is optimal. Otherwise Theorem A gives, including c=0,

  R*_Bell=R_NH,Bell=P−4c²,
  R_SLD,Bell=P−4c²/(a+b).

A four-outcome projective measurement is obtained from the tetrahedral unit vectors u_l via ψ_l=(|0⟩+√3Σ_i u_{l,i}|i⟩)/2 and reports 2√3 c u_l (a negative c can be absorbed in the reporting sign). The projectors sum to identity, and direct moment substitution gives the displayed risk. The source's uniform ball of radius R has P=R²/5 and c=(1−λ)R^−3 ∫₀ᴿ r³ sin r cos r dr. In particular at R=π/4, λ=0, the exact formula gives approximately R*=0.0906478383 and R_SLD=0.0818054661, ratio 1.1080902, agreeing with the published numerical k=1 ratio. At λ=1, all first moments vanish and every bound is P.

We next prove global optimality over any one-call probe, not merely for the Bell probe or the source's rotation-invariant class. Write J_θ for the unnormalized Choi matrix, so J_θ/2 is the Bell output. For every density probe ρ₀ on qubit input I and finite ancilla A, there is a completely positive linear map Φ from operators on the input-reference⊗output Choi space to the actual output⊗ancilla states, with ρ_out(θ)=Φ(J_θ) and Φ*(I)=σ⊗I, σ a qubit density matrix. Explicitly, choose a pure-state decomposition of ρ₀ into subnormalized vectors Σ_i |i⟩⊗B_l|i⟩. Each Kraus map sends the reference factor via B_l to the ancilla, with a swap to the output⊗ancilla ordering if needed. Thus Φ*(I)=(Σ_l B_l†B_l)⊗I, the first factor equals the transposed probe marginal and has trace one.

Given any feasible NH variables for this fixed actual probe, apply Φ* blockwise to their augmented PSD matrix Z. Complete positivity preserves PSD, Hermiticity and index symmetry; the bottom identity becomes σ⊗I. Their objective written against unnormalized Choi prior moments is unchanged by adjointness. Thus every fixed-probe NH strategy maps to a feasible generalized tester-moment point

  Z_test=[[L_test,X_test],[X_test†,σ⊗I]]≥0

with the same value and with σ≥0, Trσ=1. We use this as a relaxation; no converse for general probes is needed.

The source's rotational conjugation W_R=V̄_R⊗V_R sends J_θ to J_(Rθ). Simultaneous rotation of coordinate indices and conjugation by W_R preserves the tester block constraints and objective under the radial prior. Averaging over SO(3) retains the value and makes the qubit input marginal V̄_R σ V̄_R† average to I₂/2 by irreducibility of the defining SU(2) representation. The averaged bottom block is therefore I₄/2. Multiply the entire averaged NH block by 2; it now has the ordinary identity bottom block and is feasible for the Bell output Γ moments obtained from J_θ/2. Its objective is unchanged since the moments are halved while X,L doubled. Consequently every feasible fixed-probe NH value is at least R_NH,Bell. Taking infima over probes and using the physical Bell construction proves

  inf_probes R_NH(probe) = inf_probes R*(probe) = P−4c².

This handles general finite ancillas and mixed or pure probes, and a prior on a convex ball requires no extrapolated reports by the posterior-mean argument in §3. The result establishes exact finite-sample attainment for k=1 and the broader class of scalar–vector moment systems, not for arbitrary tensor powers whose Hilbert spaces contain higher-spin sectors.

## 6. Related prior scope

The Bayesian NH formulation is due to Suzuki, arXiv:2302.14223v2; Bia–Gagatsos arXiv:2607.15398v2 provide the channel, tester and covariant NH reductions and numerical finite-k evidence. Zixuan He, *Exact ordered Bayesian optimization for depolarized rotations*, WRS-P004921-v1, treats exact ordered physical optimization and separately the NH benchmark, explicitly leaving their equality unestablished; its k=1 rotationally invariant normalization agrees with ours. His *Common leading Bayesian risks in parallel SU(2) estimation*, WRS-P009051-v1, establishes the large-k leading common values and explicitly excludes finite-sample NH attainability. General Bayesian NH attainability is false (Qihang Wang, *Bayesian Weak Commutativity Does Not Guarantee Attainability of the Nagaoka–Hayashi Bound*, Zenodo DOI 10.5281/zenodo.23489570, fixed-weight four-dimensional counterexample; He WRS-P004000-v1 weighted qutrit counterexample). These antecedents are separate from the exact scalar–vector structural criterion and one-use closed formula here. Source-own exact ID 2607.15398 returned zero indexed files, and current/historical primary searches located the source and these related results but no exact match to the scalar–vector multiplicity class. Specialist priority review remains prudent.
