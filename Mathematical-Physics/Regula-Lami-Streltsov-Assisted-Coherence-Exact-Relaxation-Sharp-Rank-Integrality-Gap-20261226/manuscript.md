# Exact relaxed assisted coherence fidelity, universal small-target tightness, and sharp rank-dependent integrality gap

Candidate answer and quantitative extension of Regula–Lami–Streltsov (RLS), *Non-asymptotic assisted distillation of quantum coherence*, arXiv:1807.04705v2, Phys. Rev. A 98, 052329 (2018), doi:10.1103/PhysRevA.98.052329. Source §4 Theorem 3 distinguishes d≤3 versus d≥4 for the diagonal-cap relaxation; §5 p6 conjectures on numerical evidence that the relaxed fidelity equals the diagonal m-distillation-norm formula in every dimension. We establish this identity exactly, classify when the relaxation is universally tight for a specified target dimension, and determine its sharp global approximation ratio at each input rank. The sharp rank constants are the main additional result. No laboratory or general mixed-assistant claim, and no first-priority claim pending independent literature review.

## 1. Exact source definitions and mathematical statements

Work over complex C^d with integer 1≤m≤d, in the source setting where the assistant holds a purification of the input density operator ρ. The classes O are MIO, DIO, IO, SIO in the source convention. Write p_i=ρ_ii, δ=(sqrt(p_i)) and Δ for diagonal dephasing. Use squared Uhlmann fidelity F(ρ,ω)=(Tr sqrt(sqrtρ ω sqrtρ))². Define the unconditional norm
N_m(z)=max{|⟨z,w⟩|: ||w||∞≤1, ||w||₂≤sqrt(m)}.
This equals the source's m-distillation norm (Eq10–11) in 1≤m≤d; on nonnegative z a maximizing dual vector can be chosen nonnegative with Euclidean norm sqrt(m) by increasing zero-objective coordinates if necessary. Define

K_m = conv{|ψ⟩⟨ψ| : ||ψ||₂=1, ||ψ||∞²≤1/m},
L_m = {ω≥0: Trω=1, each ω_ii≤1/m}.

RLS Eq9–10, Thm2 and Eq22 identify actual and relaxed fidelities by

A_m(ρ) = max_{ρ=Σ_j v_j v_j*} (1/m)Σ_j N_m(v_j)²
        = max_{ω∈K_m} F(ρ,ω),
B_m(ρ) = max_{ω∈L_m} F(ρ,ω).

Here all ensembles are finite and vectors v_j need not be unit; zero vectors may be omitted, and homogeneity makes this exactly the pure-state weighted fidelity formula. These are credited source operational theorems; we do not reprove the quantum protocol. In particular 0<A_m≤B_m≤1.

**Theorem A.** For every d,m and state ρ,
B_m(ρ)=N_m(δ)²/m.

**Theorem B.** For every fixed permissible (d,m), the equality A_m(ρ)=B_m(ρ) for *all* density operators ρ holds iff m≤3. Equivalently K_m=L_m iff m≤3. If m≥4 there is an explicit rank-two input with B_m=1>A_m.

**Theorem C.** At rank r=rankρ, put
c_r=Γ(3/2)Γ(r)/Γ(r+1/2),    k_r=r c_r².
Then
k_r B_m(ρ) ≤ A_m(ρ) ≤ B_m(ρ).
For every r≥1 the constant k_r is the largest that works uniformly over all finite d≥r, all permissible m, and all rank-r states. In the sharpness family m=d and d→∞, B_d=1 and A_d→k_r. Moreover k_r≥π/4 and k_r→π/4 as r→∞. Thus the best rank-independent multiplicative constant is π/4 exactly. Rank one gives k_1=1. For m≤3 use the stronger Theorem B (ratio one). No claim is made that the rank-r infimum is attained at a fixed finite d or fixed m.

## 2. Proof of Theorem A: explicit diagonal filter achieving the relaxation

Fix a feasible probability vector q with coordinates at most 1/m. Fidelity monotonicity under dephasing gives F(ρ,ω)≤(Σ_i sqrt(p_i q_i))² for every feasible ω with diagonal q. This is the classical upper bound already used by RLS Eq27.

We construct equality, including support zeros. Let D be nonnegative diagonal with D_ii=sqrt(q_i/p_i) for p_i>0 and D_ii=0 otherwise. Set
ω=DρD + Σ_{i:p_i=0} q_i |i⟩⟨i|.
Then ω≥0, diagonal q, trace one, hence in L_m. Any index with p_i=0 is killed by sqrtρ because ||sqrtρ e_i||²=p_i. Thus
sqrtρ ω sqrtρ=(sqrtρ D sqrtρ)².
The matrix sqrtρ D sqrtρ is positive semidefinite, so its value is the unique positive square root of the right hand side. Therefore
sqrt F(ρ,ω) = Tr(sqrtρ D sqrtρ) = Tr(Dρ) = Σ_i sqrt(p_i q_i).
This construction achieves the classical upper bound for every feasible q, not just an optimizer.

Maximizing over q, vector w=sqrt(mq) ranges over all nonnegative vectors of entries≤1 and Euclidean norm sqrt(m). The maximum square of Σ sqrt(p_i q_i) is precisely N_m(δ)²/m by the dual norm representation. If some δ_i vanish we can always enlarge an optimizer with norm less than sqrt(m) without reducing its objective, since d≥m. This proves A. Note the normalization: Eq26 in the preprint omits an intermediate sqrt(m) factor, but its final Eq27 and §5 conjecture have the correct 1/m squared norm. We state the conjecture precisely as in the preprint's displayed formula. No such claim is necessary for m>d, where the displayed set L_m is empty.

## 3. Proof of Theorem B: target size rather than ambient dimension controls exactness

L_m is a compact convex subset of the finite-dimensional real vector space of Hermitian matrices. Take an extreme point ρ with rank r and factor ρ=VV* where V is d×r with full column rank. Its active diagonal set I={i:ρ_ii=1/m} has cardinality k≤m by the trace constraint.

For a Hermitian r×r matrix H consider the perturbation V H V*. The map H↦VHV* is injective since V has full column rank. For sufficiently small positive ε, both V(I_r±εH)V* are positive semidefinite, and each inactive diagonal inequality remains satisfied by finiteness and its positive slack. If H satisfies
Tr(VHV*)=0 and (VHV*)_ii=0 for i∈I,
then both perturbed states are in L_m and have midpoint ρ. Consequently extremality implies the real linear system just written has trivial kernel. The Hermitian parameter space has real dimension r². If k<m, the number of constraints is at most k+1≤m, implying r²≤m. If k=m, all remaining diagonal entries are zero, and the corresponding rows of V vanish (their squared row norms are precisely ρ_ii). Therefore the trace constraint is the sum of the k active constraints, and again r²≤k=m. This proves the useful rank restriction

rank(ρ)^2 ≤ m for every extreme point of L_m.

In particular m≤3 forces all extreme points to have rank one. A rank-one state in L_m is exactly one of the pure states whose convex hull is K_m. The finite-dimensional compact convex extreme-point representation theorem (or its elementary separation proof) gives L_m⊂K_m; reverse inclusion is immediate. Thus B_m=A_m for all inputs, in *every ambient dimension*, for m=1,2,3. This is stronger than the ambient qubit/qutrit exactness stated in RLS, and for m=2,3 can use their same explicit vector norm evaluation for arbitrary mixed states.

For every 4≤m≤d construct rows u_1,...,u_m∈C² of norm one corresponding to e_1,e_2,(e_1+e_2)/sqrt2,(e_1+i e_2)/sqrt2, followed by any repetitions of e_1 if m>4. Write V for the m×2 matrix of rows u_i* and pad below with d−m zero rows. Set ρ=VV*/m. Then ρ has rank two and diagonal 1/m exactly on the first m indices, zero elsewhere, so belongs to L_m and B_m(ρ)=1. If it were an element of K_m, write it as a mixture of pure capped states. Since the diagonal is saturated on its first m coordinates, every nonzero weight term must have modulus 1/sqrt(m) on each of those coordinates, and zero elsewhere. Every pure vector in any such mixture belongs to the range of V: for x orthogonal to that range the sum of its nonnegative squared overlaps is zero. Thus its first m coordinates are Vz for some z∈C². Equal nonzero moduli in the first two imply |z_1|²=|z_2|²>0. Equal moduli in the third and fourth imply, by expanding |z_1+z_2|²/2 and |z_1−i z_2|²/2, that both real and imaginary parts of z_1 conj(z_2) vanish, impossible. No decomposition exists. Compactness of K_m (convex hull of compact pure state set in finite dimension), continuity of fidelity, and fidelity one iff equality of density operators give A_m<1. Thus classification complete for every permissible (d,m). The rank-two correlation obstruction for m=d is standard and was already credited by RLS; the proof here combines arbitrary m active-constraint rank with explicit padded witnesses, rather than claiming discovery of the correlation-matrix obstruction itself.

## 4. Proof of the universal rank-r guarantee in Theorem C

Fix rank r, and factor ρ=V V* with V full-column-rank d×r. Let U be uniform on the complex unit sphere in C^r. Invariance under unitary maps yields E[UU*]=I_r/r, so Z=sqrt(r) V U has E[ZZ*]=ρ. The law of a single coordinate of U has modulus mean c_r: for r≥2, |U_1|² has the Beta(1,r−1) law, by normalized independent standard complex Gaussian coordinates whose squared moduli are iid exponentials. Direct beta integral gives E|U_1|=Γ(3/2)Γ(r)/Γ(r+1/2); r=1 gives the same formula c_1=1. Consequently
E |Z_i| = sqrt(r) c_r sqrt(p_i) for every i.

We explain carefully why a continuous ensemble can be used in the finite-ensemble optimization. The map U↦(ZZ*,N_m(Z)²) is continuous on the compact unit sphere, into a finite-dimensional real space of Hermitian matrices plus one scalar. The expectation is in its compact convex hull, by approximation of the measure by finite point measures and closedness of that convex hull. Carathéodory therefore supplies a finite convex combination with the same two expectations. Absorb the square roots of its weights into the vectors using homogeneity. Thus the expression E N_m(Z)²/m is an admissible finite-ensemble value for A_m.

The norm is unconditional because its dual ball is coordinatewise phase invariant, so N_m(Z)=N_m(|Z|). The square of a norm is a convex function: triangle inequality plus convexity and monotonicity of x↦x² for x≥0. Jensen then gives

A_m(ρ) ≥ E N_m(Z)²/m
       ≥ N_m(E |Z|)²/m
       = r c_r² N_m(δ)²/m = k_r B_m(ρ).

For completeness k_r≥π/4 follows alternatively directly from a standard complex Gaussian G∈C^r: E|⟨u,G⟩|=(sqrtπ/2)||u|| and E||G||²=r. Writing G=R U with independent radius, E R≤sqrt(r), and E |G_1|=E R c_r, so sqrt(r)c_r≥sqrtπ/2. The gamma ratio (or law of large numbers for sum of exponential squares plus elementary uniform integrability) shows sqrt(r)c_r→sqrtπ/2. Strictness of the radius Jensen for finite r also gives k_r>π/4, though not needed.

## 5. Sharpness for each rank: dense finite spherical families

Fix r and let u_1,...,u_d be deterministic unit vectors in C^r whose empirical measures converge to Haar sphere probability as d→∞, with both following convergence properties:
sup_{||z||₂=1}| d^{-1}Σ_i |u_i* z| − c_r |→0,
sup_{||z||₂=1}| d^{-1}Σ_i |u_i* z|² − 1/r |→0.
Existence follows from an iid Haar sequence, the ordinary strong law on a countable dense set of test z, and uniform Lipschitz bounds 1 and 2 respectively on the unit sphere, followed by finite nets. Fix a realization on which both converge; for all sufficiently large d the vectors span C^r, since the second average is uniformly positive. This is an existence construction using bona fide finite d at every stage, not an infinite-dimensional state.

Take the d×r matrix V with i-th row u_i*, and set ρ_d=VV*/d. This is a density matrix of rank r with uniform diagonal 1/d. For m=d its relaxed fidelity is one. The norm N_d equals the ℓ1 norm (since the ℓ∞ unit ball already implies ℓ2≤sqrt d). Every vector v in a pure decomposition of ρ_d belongs to range V as argued above, hence v=Vz. For any nonzero such vector, the fidelity of its normalized pure state to the m=d target equals

N_d(v)²/(d ||v||₂²)
 = [(d^{-1} Σ_i |u_i* z|)²] / [d^{-1} Σ_i |u_i* z|²].

By homogeneity take ||z||₂=1. The two uniform estimates show that the supremum over all such unit vectors is at most k_r+o(1). Since the actual assisted fidelity is the average of these pure-state fidelities in any decomposition, A_d(ρ_d)≤k_r+o(1). The lower bound in §4 gives A_d≥k_r. Thus A_d→k_r and no larger common rank-r constant can hold over varying d,m. Letting r increase proves no rank-independent improvement of π/4. This proof uses uniform support-vector geometry, so the upper bound applies even to optimally chosen decompositions, not just random Gaussian measurements.

## 6. Source scope, limitations and priority

Primary arXiv:1807.04705v2 p4 Thm3 proves K_m=L_m when ambient d≤3, and proves strict inclusion for m=d≥4 by multivariate correlation-matrix extreme points. §5 Thm6 provides the diagonal expression upper bound, proof Eq27; p6 immediately before §6 asks equality for relaxed B_m across dimensions. A is its exact answer by diagonal congruence and classical fidelity formula; no claim that this basic construction is a new fundamental matrix inequality. B classifies all target dimensions, not just d≤3. C gives exact optimally achievable universal approximation guarantees relative to the source SDP relaxation, including sharp rank dependence and finite-dimensional asymptotic witnesses. We explicitly do not claim all states have actual equality for m≥4, exact worst ratio at fixed d or fixed m≥4, multi-copy additivity, arbitrary mixed assistant states, lab protocols or physical validation.

Classical extreme-correlation-matrix geometry is prior (e.g. Li–Tam 1994, and references 52–54 of RLS). Gaussian/spherical first moments, Haar measure, Carathéodory and Jensen are standard. RLS's 2019 follow-on *One-shot entanglement distillation beyond local operations and classical communication*, Thm20, concerns bipartite assisted entanglement and convex hull of pure Schmidt-capped states; it does not provide the fixed incoherent-basis diagonal-cap approximation ratio proven here. Later *Coherence of assistance and assisted maximally coherent states*, Scientific Reports11 (2021)5935 DOI10.1038/s41598-021-85273-8 acknowledges the rank-two correlation obstruction and related coherence roof questions. The 2019 ℓ1-norm coherence of assistance literature considers the same m=d roof up to affine rescaling, and should be credited for that objective. No first claim for discovering this objective; the sharp simultaneous rank-r bound and all-m tightness are the distinct claims.

Prior search performed before this proof and again on same-author follow-ups, exact source ID, target-dimension tightness, diagonal-relaxed fidelity, π/4 integrality gap, Gaussian/Haar and rank constants, both conventional and specialty indexed sites (WRS, Hexagon, aiXiv, Left to Solve). No exact match found in accessible results; the searches are not an exhaustive fulltext archive. Live repo exact ID 1807.04705, combined Regula Lami Streltsov and title terms all zero both before proof and again directly before freezing. Mathematical candidate only, independent cold and priority audits required. No external submissions or contacts.
