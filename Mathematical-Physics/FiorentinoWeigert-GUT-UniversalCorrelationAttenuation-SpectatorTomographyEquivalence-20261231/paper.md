# Complete bipartite-correlation classification for generalised quantum state-update rules

## Abstract

For the density-operator generalised state-update theory (GUT) axioms of Fiorentino–Weigert, all two-party sequential local projective-measurement probabilities are necessarily obtained from the ordinary Born product probability by attenuating the correlations by one universal scalar t∈[0,1]. This scalar cannot depend on the state, measurement, outcome, Hilbert-space dimensions, or party. The result follows from a channel-naturality theorem: local covariance, self-consistency, positivity and no-signalling force an arbitrary, possibly nonlinear update to commute with every quantum channel on the unmeasured subsystem. Purification then produces an effective positive local effect depending only on the measured marginal, and equality of the two measurement orders forces universal scalar attenuation. Every t is attained under the literal complementary-bipartition axioms by our companion reset family. Thus all such bipartite single-local-PVM correlations lie in ordinary quantum theory, and informationally complete local tomography is equivalent to t>0, whereas local consistency is t=1. More strongly, imposing commutativity of disjoint measurements on the full joint state with an arbitrary unmeasured spectator forces t to be zero or one: an explicit classical three-bit state gives a universal obstruction to every intermediate value, independent of the measured-system state updates. Under this strengthened axiom local tomography is equivalent to local consistency and hence, by the source's theorem, linear quantum instruments. This is an exact classification in the stated operational axiom system, not a new physical measurement proposal.

## 1. Setting and main statements

We use Definition 3 of Fiorentino and Weigert, *Deriving the linearity of quantum instruments from operational constraints on local measurements*, arXiv:2612.48735v1 (30 December 2026), Appendix A, Eqs. (4), (5), (52)–(56). States are ordinary finite-dimensional complex Hilbert-space positive density matrices; arbitrary finite tensor products, local unitaries and projections are permitted, with the Born trace and 1-homogeneity. For every complementary pair A,B and local projection P on A, write F^A_{P;B}(ρ_AB) for their joint subnormalized state-update function. For projection Q on B write F^B_{Q;A} analogously. In addition to positivity, unique output and context independence, the assumed requirements are:

* Born trace: Tr F^A_{P;B}(ρ)=Tr[(P⊗I)ρ].
* Local covariance: conjugating by U_A⊗U_B and replacing P by U_APU_A^* commutes with updating (A3, Eq. 53).
* Self-consistency: if B=B_1⊗B_2, tracing out B_2 after the update is identical to applying the update on A⊗B_1 to the B_2-trace of the input (A4, Eq. 54).
* No-signalling: ∑_i Tr_A F^A_{P_i;B}(ρ)=Tr_Aρ for every local PVM {P_i} (A5, Eq. 55).
* Local commutativity on the complementary bipartition: F^B_{Q;A}(F^A_{P;B}(ρ))=F^A_{P;B}(F^B_{Q;A}(ρ)) on AB (A6, Eq. 56).

Only equality of traces of the two compositions in the last item is needed for the correlation classification. This assumption follows from the stated stronger equality of whole joint outputs. We work with the source's density-operator functions including subnormalized inputs, not a different model with hidden Gemenge variables or stochastic branches beyond the density data.

Let a=ρ_A=Tr_Bρ, b=ρ_B=Tr_Aρ for a normalized state, and p=Tr(Pa), q=Tr(Qb), r=Tr[(P⊗Q)ρ]. Let

    Γ^A_{P;B}(ρ)=Tr_A F^A_{P;B}(ρ)

be the unmeasured marginal following the local outcome on A. We shall use the identity Tr_A[(P⊗I)ρ(P⊗I)]=Tr_A[(P⊗I)ρ] by cyclicity in the A factor.

**Theorem 1 (universal correlation parameter).** Under the stated requirements there exists a single number t∈[0,1], the same for the entire update-rule family, such that for every pair of spaces, every normalized state, and every projection P,

    Γ^A_{P;B}(ρ)
      = t Tr_A[(P⊗I)ρ] + (1−t) p b.                            (1)

The same t holds interchanging A,B. In particular all two-party sequential local outcome probabilities are exactly

    p(P,Q | ρ)=t r+(1−t)pq.                                     (2)

For nonzero subnormalized ρ of trace s, the second product in each identity is divided by s, with p,q computed from the subnormalized marginals; for the zero input both sides vanish. The scalar t is uniquely determined, for example by the Bell-state probability p(|0⟩⟨0|,|0⟩⟨0| | Φ+ )=(1+t)/4. Our companion *Local tomography without local consistency in the bipartite generalised update axioms* realizes each t by an explicit family satisfying every complementary-bipartition axiom, so the entire interval is sharp.

**Corollary 2.** For any such update family:
1. Its bipartite single-local-PVM outcome distribution is always an ordinary quantum Born distribution (for the actual Hilbert spaces and the actual chosen PVMs, evaluated at the single density operator tρ+(1−t)a⊗b). Thus no supra-quantum bipartite correlations of this kind occur.
2. Informationally complete local tomography of arbitrary joint states is possible exactly when t>0. For t=0 it fails even if arbitrary finite LOCC sequences are allowed, since quantum correlations cannot affect any such transcript.
3. Local consistency in the source's Definition 2 is equivalent to t=1, and hence by its Theorem 1 so is preparation indistinguishability/linearity of the instrument family.

Now strengthen A6 by requiring two local updates on disjoint factors A and B to commute on their full joint state with any third unmeasured factor C, not merely their complementary joint pair. Precisely, for every normalized ρ_ABC and P_A,Q_B, require equality of the ABC outputs when F^A is used with unmeasured BC and F^B with unmeasured AC, in either order. (Tensor factors are identified in their original order.)

**Theorem 3 (spectator strengthening).** Every GUT satisfying this stronger requirement necessarily has t∈{0,1}. Both endpoints are attained even with the stronger requirement (ordinary completely positive local depolarizing instrument and correlation-free reset rule respectively). Consequently, under this stronger operational axiom, informationally complete local tomography is equivalent to local consistency and thus to linear quantum instrumentation. This conclusion does not assume repeatability, ideality or composition compatibility of measurements.

We emphasize that Theorem 1 already holds under the source's literal Eq. 56 without the spectator strengthening, and that the stronger requirement in Theorem 3 is additional. The intermediate values realized in the companion obey precisely the literal axioms but cannot extend to arbitrary spectator-preserving commutativity. The universal obstruction in Theorem 3 applies regardless of how their measured-register outputs are chosen.

## 2. Local covariance and self-consistency imply channel naturality

**Lemma 4.** Every GUT in the stated sense commutes with arbitrary finite-dimensional completely positive trace-preserving maps on its unmeasured subsystem. Specifically, for a channel Λ:B→B',

    F^A_{P;B'}((id_A⊗Λ)(ρ))
       = (id_A⊗Λ)(F^A_{P;B}(ρ)).                              (3)

The statement does not require F to be linear in its input.

**Proof.** First append any pure ancilla |0⟩⟨0| on an unmeasured factor C while keeping the measurement on A. No-signalling for the two-outcome PVM {P,I_A−P}, applied to A versus BC, implies that the sum of the C marginals of the two resulting outputs is exactly s|0⟩⟨0|, where s is the original trace. Both output marginals are positive, so each is supported on the one-dimensional span of |0⟩. A positive joint operator whose marginal on C has support in that one-dimensional subspace must have its total support in H_AB⊗span{|0⟩}: the trace of the product with the orthogonal projection onto H_AB⊗|0⟩^⊥ is zero, which by positivity forces the product of that projection with the square root of the operator to vanish. Thus the output factors with |0⟩⟨0| on C. Self-consistency under tracing C identifies the other factor:

    F^A_{P;BC}(ρ_AB⊗|0⟩⟨0|)
       = F^A_{P;B}(ρ_AB)⊗|0⟩⟨0|.                            (4)

This includes zero-probability and zero-input cases. It uses positivity, the ordinary marginal rule and no-signalling, not a separately postulated identity action on a spectator.

Any finite-dimensional CPTP map Λ from B to B' admits a Stinespring isometry V from H_B into H_{B'}⊗H_E, with Λ(σ)=Tr_E(VσV^*) for a finite environment E. To avoid any dimension or factorization issue in implementing the dilation, append B' and E as unmeasured factors initially in fixed pure vectors. There is a unitary U on the whole unmeasured tensor product B⊗B'⊗E satisfying

    U (|v⟩_B ⊗ |0⟩_{B'}⊗|0⟩_E)
       = |0⟩_B ⊗ (V|v⟩)_{B'E}    for all |v⟩∈H_B.

Both the input and output subspaces have dimension dim H_B and the displayed map is an isometry, hence it extends to a unitary by choosing orthonormal completions. This works for all finite dimensions, including dimension one. Unitary covariance A3 treats B⊗B'⊗E as the unmeasured subsystem, so conjugating by I_A⊗U commutes with the update on A. Use (4) for the initial pure ancillas, then covariance, then trace out B and E, applying A4 with remaining unmeasured system B'. (The A4 tensor factorization is arbitrary; tensor reorderings are identifications of the same unmeasured subsystem.) The identity obtained is exactly (3). □

This is a consequence of the given axioms, rather than an extra assumption that open-system channels are primitive operations of the GUT. The usual channel is a mathematical composition of adding a pure ancilla, an allowed unitary, and tracing out unmeasured factors. We only use these explicitly allowed steps.

## 3. Effective positive effects on the support of each local marginal

Fix A, a normalized positive marginal a on A, and a projection P on A. Let K=supp(a) denote its support Hilbert subspace, and write a^{-1/2} for the inverse square root on K. Choose an eigenbasis of a in K and an isomorphic reference system R with the corresponding basis, and use the canonical purification

    |ψ_a⟩_{AR}=∑_i √a_i |i⟩_A⊗|i⟩_R.

It has A marginal a and R marginal a^T in the chosen reference basis. Superscript T in this section means transpose in that basis. Set

    Y_R=Tr_A F^A_{P;R}(|ψ_a⟩⟨ψ_a|).

Positivity and no-signalling for {P,I−P} imply 0≤Y_R≤a^T. Define an operator on K by

    E_{P,a}= a^{-1/2} Y_R^T a^{-1/2},    0≤E_{P,a}≤I_K.        (5)

The Born trace implies Tr(E_{P,a} a)=Tr(P a). This construction includes the rank-one K case without any singular inverse outside K.

**Lemma 5.** For every B and every normalized ρ_AB of marginal a,

    Γ^A_{P;B}(ρ)=Tr_A[(E_{P,a}⊗I_B)ρ],                        (6)

where E is extended by zero off K. In particular the effective operator depends on P and the measured marginal a alone, independent of the extension or dimension of B. It is unique as an operator on K.

**Proof.** Since a is supported on K, every extension ρ is supported in K⊗H_B by the same positivity argument used in Lemma 4. A standard purification-extension fact gives a CPTP channel Λ:R→B such that ρ=(id_A⊗Λ)(|ψ_a⟩⟨ψ_a|). For clarity it follows directly from the positive operator

    J=(a^{-1/2}⊗ I_B) ρ (a^{-1/2}⊗ I_B)

on K⊗B, which has Tr_B J=I_K. Under the usual unnormalized Choi convention, J therefore defines a CPTP map Λ with J=∑_{ij}|i⟩⟨j|⊗Λ(|i⟩⟨j|), and this gives the desired formula for ρ. The dimensions of K and R agree and a is invertible on K; nothing requires ρ or a to be full rank on the larger H_A.

By (3), the update on ρ is the channel application to the update on the canonical purification. Taking the trace over A gives Γ^A_{P;B}(ρ)=Λ(Y_R). On the other hand direct expansion of |ψ_a⟩⟨ψ_a| gives

    Tr_A[(E_{P,a}⊗I_R)|ψ_a⟩⟨ψ_a|] = (a^{1/2} E_{P,a} a^{1/2})^T
                                      =Y_R.

Applying Λ and commuting it with the partial trace verifies (6). The expression at the canonical purification determines E uniquely by invertibility on K. □

In fact (3) yields a slightly stronger fact that is not needed: on the subset of inputs with fixed measured marginal a, the full joint update is of the form (Φ_{P,a}⊗id_B)(ρ), for a completely positive map on the support K obtained from its positive weighted Choi operator on the canonical purification. The map may depend on a, so this alone does not assert affine linearity across different marginals. We only need its positive effective effect (5).

## 4. Order independence forces a universal coefficient

Let A and B be arbitrary, with normalized chosen marginals a,b and support spaces K,L. Fix projections P on A, Q on B. The trace of the composition measuring A then B, by the Born rule and (6), is Tr[(E_{P,a}⊗Q)ρ]. Reversing the order gives Tr[(P⊗E_{Q,b})ρ]. Equality of the two probabilities for all states ρ with these marginals therefore gives

    Tr[(E_{P,a}⊗Q)ρ] = Tr[(P⊗E_{Q,b})ρ].                      (7)

Here the P and Q factors act on their respective full spaces, but only their compressions to K or L matter in this equality. Choose any Hermitian traceless operators X on K, Y on L, extended by zero outside. Both a,b are strictly positive on their supports. For all sufficiently small real ε, the operator

    ρ_ε=a⊗b+ε X⊗Y

is positive on K⊗L, has trace one and marginals a,b. This uses only that the product a⊗b has a strictly positive least eigenvalue on this finite support, and ε X⊗Y is bounded. At ε=0 both sides of (7) equal pq by the trace normalization in (5). Subtract at a nonzero sufficiently small ε and factor the two traces to obtain the exact bilinear identity

    Tr(E_{P,a} X) Tr(QY)
       = Tr(PX) Tr(E_{Q,b} Y)                                  (8)

for all such X,Y, with no linearity of the full update assumed.

Now choose one fixed reference system B_0=ℂ² with b_0=I/2, Q_0=|0⟩⟨0| and Y_0=|0⟩⟨0|−|1⟩⟨1|. Define

    t = Tr(E_{Q_0,b_0} Y_0).

This is a single real number associated with the entire GUT family and a fixed reference test. Since Tr(Q_0Y_0)=1, (8) implies for every A,a,P and Hermitian traceless X on K

    Tr(E_{P,a} X)=t Tr(PX).

The orthogonal complement of all traceless Hermitian operators on K consists exactly of scalar multiples of the identity. Thus E_{P,a}−t P_K=β I_K, where P_K denotes the compression of P to K. If K has dimension one, the same conclusion that this difference is scalar holds trivially even though there are no nonzero traceless directions. The trace normalization Tr(E a)=p and Tr a=1 gives β=(1−t)p, hence

    E_{P,a}=t P_K+(1−t) p I_K                                 (9)

on every support, including rank-one a, dimension one, and projections whose compression happens to be scalar. The reference test was fixed once, so the same t applies simultaneously to all systems, marginal states, projections and both orders. No full-rank assumption beyond positivity on the actual support and no continuity assumption has been used.

Positivity forces t∈[0,1]. In (9) choose a two-dimensional full-support marginal a=diag(ε,1−ε) and P=|0⟩⟨0| with 0<ε<1. Then p=ε, and the two diagonal entries of E are t+(1−t)ε and (1−t)ε. Their nonnegativity for every such ε implies t≤1 and, letting ε tend to zero, t≥0. Substitution of (9) into (6) proves (1). Born trace proves (2). Homogeneity of the given update maps yields the subnormalized formulas as stated; trace-zero positive input is zero and the Born trace then forces zero output. This proves Theorem 1.

The exact family in the companion has F^A_{P;B}(ρ)= (I_A/d_A)⊗Γ^A_{P;B}(ρ) with Γ given by (1) and the appropriate trace normalization. The companion verifies all formal requirements, in particular the full complementary-bipartition state commutativity, for every t∈[0,1]. Thus (2) completely characterizes the possible two-party single-local-PVM probability laws under the stated axioms, not just an outer bound.

## 5. Correlation consequences

For normalized states define T_t(ρ)=tρ+(1−t)a⊗b. This is positive of trace one and preserves each local marginal. Equation (2) equals Tr[(P⊗Q)T_t(ρ)] for every P,Q, proving the ordinary-quantum nature of every complete pair of local PVM outcome distributions. The state is the same for every choice of local measurement settings, so any bipartite Bell inequality for these stipulated PVM data has its usual quantum bound. No supra-quantum correlation is possible in this literal setting for one local PVM at each party.

This conclusion is narrower than, and distinct in structure from, the general theorem of Barnum et al. (2010) that local quantum measurement and no-signalling imply quantum correlations under their stated assumptions with all local POVMs and no given global Hilbert-space state. Their result is an important antecedent, not claimed here. Our characterization identifies the actual quantum probability state for the same supplied joint density matrix, tensor factors and PVMs, with a single parameter uniform over the entire family. We do not claim that arbitrary long adaptive multi-round data also admit the same single quantum probability state or the same attenuation formula. The tomography conclusion below at t=0 is separate.

If t>0, informationally complete product PVM data determines T_t(ρ) and hence ρ uniquely, since

    ρ=[T_t(ρ)−(1−t)(Tr_B T_t(ρ))⊗(Tr_A T_t(ρ))]/t.

Finite local PVMs spanning each local Hermitian matrix space suffice, so tomography uses only local operations and communication of their outcome frequencies. At t=0 the normalized unmeasured state after any selected local outcome of positive probability is unchanged by (1); for probability zero the branch is absent. Simultaneously each measured local output marginal is determined by its own previous marginal and measurement outcome alone, by self-consistency A4 (Eq. 3 of the source). Local unitaries or local addition/removal of ancillas also act on local marginals by their corresponding operations. Consequently, for any finite sequential local measurement protocol, even with classical communication and choices depending on all earlier outcomes, each local outcome probability and subsequent local marginal on each positive-probability history is determined entirely by the original two marginals and that history. This is a straightforward induction over the operations: at a measurement one uses the Born trace and the previous local marginal, (1) keeps the other marginal unchanged, and A4 fixes the measured marginal. Local reversible operations, appending a specified local ancilla and discarding part of a local system likewise need only that marginal; mixtures due to classical randomization are obtained by conditioning on the random choices. This conclusion remains valid if a local party regards auxiliary systems as parts of its own larger local Hilbert space, because t is universal and A4 applies to those factors. Hence no such classical transcript can distinguish joint states with identical local marginals. For nontrivial bipartite dimensions such distinct states exist (e.g. Bell states or a correlated classical pair versus its product marginal state). Thus general local tomography fails when t=0 even for multi-round LOCC. The statement is about tomography of arbitrary joint states rather than the vacuous one-dimensional bipartite cases.

Local consistency Definition 2 Eq. (15) holds if t=1 by (2). If t<1, the Bell state |Φ+⟩ and identical computational rank-one projections on both sides give r=1/2 and p=q=1/2, hence local joint probability (1+t)/4 unequal to 1/2. It follows that local consistency is equivalent to t=1 and the source's Theorem 1 then identifies precisely preparation-indistinguishable linear quantum instrument maps. This proves Corollary 2.

## 6. Universal spectator obstruction

We now require commutation of two disjoint measured factors while keeping an arbitrary spectator C in the full joint output, as precisely specified before Theorem 3. We show that this condition alone excludes every 0<t<1 for any GUT, without assuming our companion's reset form.

For unmeasured subsystem BC, (1) determines the entire BC marginal after outcome P on A. By self-consistency (A4), the C marginal after a subsequent outcome Q on B can be calculated by first tracing out the now unmeasured subsystem A and applying the B-on-BC rule to that BC marginal. Apply (1) again to this subnormalized input. This composition of conditional marginals is independent of any unknown full post-measurement output on the measured systems. It is therefore universal.

Take the normalized classically correlated three-qubit state

    ρ_ABC=(|000⟩⟨000|+|111⟩⟨111|)/2,

and the local outcomes P_A=|0⟩⟨0| and Q_B=|1⟩⟨1|. The original marginal probabilities are p=q=1/2, joint Born trace r=0, with spectator ρ_C=I/2, conditional Born operators X_C^P=|0⟩⟨0|/2 and X_C^Q=|1⟩⟨1|/2, and double conditional Born operator X_C^{PQ}=0. Formula (2) gives the total two-outcome weight w=(1−t)/4 in both orders.

First A: the BC conditional marginal is t X_BC^P+(1−t)p ρ_BC, of trace p. Its C marginal is t X_C^P+(1−t)p ρ_C. Its unnormalized C projection conditional on Q_B is t X_C^{PQ}+(1−t)p X_C^Q. Applying the second general update to this BC density and using the trace normalization w/p, the final C marginal is

    C_{A then B}
      = t[t X_C^{PQ}+(1−t)p X_C^Q]
        +(1−t)(w/p)[t X_C^P+(1−t)p ρ_C]
      = t(1−t)|1⟩⟨1|/4
        + t(1−t)²|0⟩⟨0|/4 +(1−t)³ I/8.

The other order exchanges the two computational vectors, by the same calculation with A,B switched. Thus

    C_{A then B}−C_{B then A}
       = t²(1−t)(|1⟩⟨1|−|0⟩⟨0|)/4.                        (10)

For 0<t<1 this has trace norm t²(1−t)/2>0. The full post-measurement states on ABC therefore differ, even in the reduced spectator, violating the strengthened commutativity requirement. This is not a choice of measured-register update; equation (1) plus A4 forced every step. Thus the strengthened axiom implies t=0 or t=1. In particular the implication does not rely on assuming a tensor product of separate local update channels.

Both endpoints exist with full spectator-inclusive commutation. At t=1 the ordinary local CP depolarizing instrument on A is F^A_{P;B}(ρ)=(I_A/d_A)⊗Tr_A[(P⊗I)ρ]; it is a local quantum operation tensored with identity, so operations on disjoint factors commute including with arbitrary spectators. At t=0 the correlation-free depolarizing reset from the companion is F^A_{P;B}(ρ)=(p/s)(I_A/d_A)⊗ρ_B for s>0. It deletes correlations involving the measured factor, but for disjoint measured A,B and spectator C the two successive applications give (pq/s²)τ_A⊗τ_B⊗ρ_C, where p,q,s are the subnormalized traces; this product is symmetric in the order. To verify the last expression, the first output is (p/s)τ_A⊗ρ_BC of trace p, the next outcome weight is pq/s and the posterior unmeasured state is the appropriately scaled τ_A⊗ρ_C. Zero-probability branches vanish in either order. Therefore these two endpoints satisfy the strengthened requirement. We do not assert that every family with one of the two endpoint parameters satisfies spectator commutation, only that the necessary restriction t∈{0,1} is sharp.

Combining t∈{0,1} with Corollary 2 yields the claimed equivalence of local tomography, local consistency and (by the source's Theorem 1) linear quantum instruments in the strengthened axiom system. This answers the stronger logical equivalence without claiming that the original complementary-pair A6 alone imposed the strengthened condition. □

## 7. Primary sources and novelty scope

V. Fiorentino and S. Weigert, *Deriving the linearity of quantum instruments from operational constraints on local measurements*, arXiv:2612.48735v1, https://arxiv.org/abs/2612.48735 . Appendix A Definition 3, Eqs. (4), (5), (52)–(56) are the formal assumptions here. Their Section 4 explicitly discusses the possible distinction between local tomography/local distinguishability and LC; their main Theorem 1 proves LC equivalent to preparation indistinguishability and hence linear instruments, and is used only after proving t=1. Their complementary AB version of A6 is distinguished throughout from the additional spectator-inclusive axiom of our Theorem 3.

V. Fiorentino and S. Weigert, *Beyond the projection postulate and back: Quantum theories with generalized state-update rules*, Phys. Rev. A 113 (2026) 012204, DOI:10.1103/2zpm-jsh7, arXiv:2506.06207, https://arxiv.org/abs/2506.06207 . Section VII A explicitly asks whether other update rules reproduce quantum correlations or can lead to supra-quantum ones. Their ordinary local depolarizing rule and correlation-free examples are antecedents. Section IV C also discusses proper mixtures with hidden Gemenge labels; our theorem concerns the later paper's explicit density-state-function Definition 3 and does not extend to hypothetical enlargements where the state-update rule receives additional hidden variables. V. Fiorentino, *Quantum theories with alternative measurement postulates*, thesis, White Rose eprint 36424, §3.5, p.117 likewise proposes investigation of local tomography and super-quantum correlations in different foil models.

H. Barnum, S. Beigi, S. Boixo, M. B. Elliott and S. Wehner, *Local quantum measurement and no-signaling imply quantum correlations*, Phys. Rev. Lett. 104 (2010) 140401, arXiv:0910.3952, https://arxiv.org/abs/0910.3952 , established a broader no-supra-quantum conclusion with their assumptions (local POVMs, no-signalling, not necessarily a supplied joint quantum Hilbert-space state). The mere absence of supra-quantum correlations is not a first claim here. Our exact structural refinement is the universal attenuation identity on the supplied density matrix and the same chosen local projections, with a single t shared by every state, dimension and outcome, the attainability of every t in the literal density-function axioms, and the universal spectator obstruction and tomography equivalence in the strengthened axioms. The Stinespring channel dilation and Choi representation used in Lemmas 4–5 are standard positive-map tools; no first claim for these antecedents is made.

No claim is made about arbitrary adaptive multi-round correlations beyond the t=0 tomography statement, about actual experimental realizations of the nonstandard rules, or about general no-signalling theories outside the explicitly stated Hilbert-space/GUT setting.
