# Local tomography without local consistency in the bipartite generalised update axioms

## Abstract

Fiorentino and Weigert (arXiv:2612.48735v1, §4) distinguish local tomography, understood as reconstructing the joint state from local measurement statistics, from local consistency, understood as equality of the joint and sequential local Born probabilities. They ask whether the former can hold in a generalised state-update theory without the latter. We construct an explicit one-parameter family satisfying every axiom in their formal Definition 3, Appendix A, including their precisely stated complementary-bipartition commutativity Eq. (56), for which local measurement statistics are informationally complete but local consistency and preparation indistinguishability fail. Its joint local outcome law is the Born law of a correlation-attenuated density operator; the state can be reconstructed by a closed inverse formula. The family can exhibit bipartite Bell-inequality violation. We also exhibit exactly why this construction does NOT satisfy the stronger requirement of arbitrary spectator-preserving tripartite commutativity. The result settles the stated logical implication in the literal bipartite axiom system only, and identifies a strengthening needed to exclude this family. It is not a proposal for a fully relativistically consistent multipartite physical theory.

## 1. The source axiom system and precise question

We work within the finite-dimensional complex Hilbert-space state and PVM setting of Fiorentino–Weigert, *Deriving the linearity of quantum instruments from operational constraints on local measurements*, arXiv:2612.48735v1 (30 December 2026), §2 and Appendix A, Definition 3 and Eqs. (4), (5), (52)–(56). In the notation of the source, an update rule is a family of maps indexed by a pair of finite-dimensional systems A,B, assigning a subnormalized positive joint output to every local projection P on A and every subnormalized positive input ρ_AB. We denote the set of such inputs by S_≤1.

The source formal requirements are:

* Born trace (4): the trace of the output is Tr[(P⊗I_B)ρ_AB].
* 1-homogeneity (5): multiplying an input by λ∈[0,1] multiplies the output by λ.
* Completeness and context independence (A1–A2, Eq. 52): the output is determined by P and ρ_AB and lies in S_≤1.
* Local unitary covariance (A3, Eq. 53) for U_A⊗U_B.
* Self-consistency (A4, Eq. 54) under tracing out part of the unmeasured subsystem: if B=B'⊗B'', the B''-trace of the update equals the update applied to the B''-trace of the input, on A⊗B'.
* No-signalling (A5, Eq. 55): the sum of the unmeasured marginals over any local PVM equals the original unmeasured marginal.
* Complementary-bipartition local commutativity (A6, Eq. 56): applying the local update for P on A and the local update for Q on B in either order gives the same joint output on AB.

All requirements are universal over the finite-dimensional Hilbert spaces, including when either is itself a larger composite Hilbert space. No rank-one repeatability, deterministic repeatability, ideality (certain outcome leaves the state intact), identity-outcome action, or equality between local and global update for the same formal product projection is assumed. Indeed the source's Eq. (13) explicitly allows a depolarizing update on the measured system. Their predecessor (arXiv:2506.06207, Table 1, Eqs. 25–27) also explicitly records that this update lacks repeatability, ideality and composition compatibility.

The source's local consistency (Definition 2, Eq. 15) requires that, for every ρ_AB, P_A, Q_B,

    Tr[(I_A⊗Q_B) ω_AB(P_A,ρ_AB)] = Tr[(P_A⊗Q_B)ρ_AB],         (1)

and the analogous reverse-order equality, the latter equivalent by A6. It is stronger in definition than informational completeness of local statistics. Section 4 states that the converse implication from local distinguishability/tomography to local consistency is not straightforward, and explicitly proposes that a non-locally-consistent GUT might still permit reconstruction of every joint state from its local statistics. We give such a GUT for the formal assumptions above.

A stronger notion of local commutativity may require two operations on A and B to commute on an arbitrary joint state of ABC while leaving C as an unmeasured spectator in both operations. This is not the complementary-bipartition Eq. (56), which has no spectator, and is not implied just by the marginal self-consistency Eq. (54). Our construction fails that stronger requirement. Section 5 proves the failure explicitly; this limitation is part of the scope of the theorem and not omitted from the physical interpretation.

## 2. A family satisfying the formal GUT requirements

Fix a real number t∈[0,1], the same for every subsystem and every finite dimension. For a local outcome P on A define, for ρ≥0 of trace s>0,

    α_P = Tr[(P⊗I_B)ρ],
    X_P = Tr_A[(P⊗I_B)ρ(P⊗I_B)],
    ρ_B = Tr_A ρ,    τ_A=I_A/d_A,
    F^A_{t,P}(ρ)= τ_A ⊗ [ t X_P +(1−t)(α_P/s)ρ_B ].             (2)

For ρ=0 the output is zero. The analogous rule measuring B is the same formula with A and B exchanged and the factors placed in their original tensor order. For one system, equivalently with B one-dimensional, the rule is exactly the ordinary completely depolarizing single-system update Tr(Pρ)τ_A for all t.

The parameter t is an algebraic constant in one deterministic state-update function; it is not an asserted operational random selection between two separate instruments with hidden labels. This matters because nonlinear state-update rules do not in general preserve proper-mixture decompositions in sequential procedures.

**Theorem 1.** For every t∈[0,1], the family (2) is a generalised state-update rule satisfying the literal Definition 3 of Fiorentino–Weigert for every finite pair A,B. In normalized joint states, its two-local-measurement probabilities are

    p_t(P,Q | ρ)= t Tr[(P⊗Q)ρ]+(1−t)Tr[(P⊗I)ρ]Tr[(I⊗Q)ρ].    (3)

For nonzero subnormalized ρ the second product is divided by s, and for zero input all probabilities are zero.

### Proof

Positivity: X_P is positive, as is the marginal ρ_B. Both coefficients t and (1−t)α_P/s are nonnegative. The expression X_P can also be written Tr_A[(P⊗I)ρ], because cyclicity of the partial trace in the A factor allows the right projector to be removed. Its full trace is α_P by P²=P. The trace of the bracket in (2) is therefore t α_P+(1−t)α_P=α_P≤s≤1. This proves Born trace, validity of the subnormalized output and completeness. The function depends only on P and the input, so context independence holds, including degenerate outcomes. For ρ=0 these statements hold by definition; if s>0 but α_P=0 positivity forces X_P=0 and the output is also zero.

Homogeneity: for λ>0 the quantities X_P,ρ_B,α_P,s scale linearly while their ratio α_P/s is unchanged. The zero case is immediate.

Local covariance: under a product unitary U_A⊗U_B, with P conjugated by U_A, the scalar α_P and s are unchanged, X_P and ρ_B are both conjugated by U_B, and τ_A is unchanged by U_A. This is exactly Eq. (53).

Self-consistency: when B=B'⊗B'', trace out B'' in (2). Partial traces commute with the A projection and the A trace, and the scalars s,α_P are unchanged under the B'' trace. The resulting formula is (2) with input Tr_B''ρ and unmeasured subsystem B', exactly Eq. (54). For B' one-dimensional this includes the prescribed single-system rule.

No-signalling: for a PVM {P_i} on A, ∑_iX_{P_i}=ρ_B and ∑_iα_{P_i}=s by completeness of the PVM and linearity of the partial trace. The sum over i of the unmeasured marginals in (2) is tρ_B+(1−t)ρ_B=ρ_B, including the zero state. This proves Eq. (55).

Complementary-bipartition local commutativity: first observe that if the input to the update on A is any positive tensor product U_A⊗V_B, the output has a depolarized A factor and the unchanged V_B factor, multiplied by the scalar Tr(P U_A). This follows directly: when the input is nonzero, X_P=Tr(P U_A)V_B and (α_P/s)ρ_B gives precisely the same operator. This observation does not require either factor normalized.

For arbitrary nonzero joint input let β_Q=Tr[(I⊗Q)ρ] and r_{PQ}=Tr[(P⊗Q)ρ]. After first updating with P on A, the AB output is a product of τ_A and the bracket of (2). Its trace is α_P. The probability weight of a subsequent outcome Q on B is, by the Born trace formula just proved,

    w_{PQ}=t r_{PQ}+(1−t) α_P β_Q/s.                            (4)

Since the state after the first update is a product, the update on B takes it to w_{PQ} τ_A⊗τ_B by the product observation, including the case α_P=0 (then r_{PQ}=0). Reversing the order gives exactly the same scalar w_{PQ} and exactly the same joint output. The zero state is immediate. Thus Eq. (56) holds for every P,Q and every complementary decomposition AB. This proves all formal requirements and the probability formula. □

## 3. Local tomography, local inconsistency and nonlinearity

For a normalized bipartite state ρ define the nonlinear correlation attenuation

    T_t(ρ) = tρ + (1−t) ρ_A⊗ρ_B.                               (5)

It is a density operator, preserves both marginals, and (3) is exactly the Born product-projector expectation of T_t(ρ). The ordinary product-projector expectation data spans the Hermitian operators on AB: rank-one projectors onto the coordinate basis and onto real and imaginary two-coordinate superpositions span each local Hermitian matrix space, and their tensor products span the joint one. Thus finitely many settings of two local PVMs, with exchange of marginal and joint outcome data, determine T_t(ρ) by linear inversion.

If t>0 the original state is then uniquely reconstructed via the explicit formula

    ρ = [ T_t(ρ) − (1−t)(Tr_B T_t(ρ))⊗(Tr_A T_t(ρ)) ]/t.      (6)

Hence every theory (2) with t>0 is locally tomographic in the informational-completeness sense of the recent source's §4. This is not the stronger terminology of their 2026 predecessor's Table 1, in which “local tomography” included the actual operational equivalence of local and global measurements. Here the two are deliberately distinguished in accordance with the more recent question.

In particular distinct states with the same marginals, however entangled, are distinguishable by sequential local statistics: on that fiber (5) is the simple scaling by t of the difference. For quantitative clarity, in trace norm the inverse on its image obeys

    ||ρ−σ||_1 ≤ (3−2t)/t · ||T_t(ρ)−T_t(σ)||_1.

Indeed the marginal trace distances are at most the joint trace distance by contractivity, and the trace norm of the difference of two tensor products of density matrices is bounded by the sum of their two marginal trace distances, by a telescoping difference and tensor norm multiplicativity. Apply the triangle inequality to (6). When the original marginals coincide the factor is exactly 1/t and cannot be improved on those fibers. At t=0 two-local probability data are only products of marginals; distinct correlations are not recoverable by that data. In fact the t=0 rule updates a measured subsystem to a fixed τ and the unmeasured state proportional to its old marginal; for any nonempty sequential local protocol on AB the first local update destroys all correlations, and all subsequent joint local statistics depend solely on the original marginals. Thus even more rounds cannot reconstruct arbitrary correlations at t=0.

Local consistency fails for every t<1. For the two-qubit Bell state ρ=|Φ+⟩⟨Φ+| with |Φ+⟩=(|00⟩+|11⟩)/√2, choose P=Q=|0⟩⟨0|. The joint product measurement has probability 1/2, whereas (3) gives t/2+(1−t)/4=(1+t)/4<1/2. This is an explicit violation of Eq. (1). At t=1 the rule is the familiar local depolarizing completely positive instrument of the source and is locally consistent.

The update is not affine for t<1. Let ρ_0=|00⟩⟨00|, ρ_1=|11⟩⟨11| and ρ=(ρ_0+ρ_1)/2. Measure P=|0⟩⟨0| on the first subsystem. Formula (2) gives the average of the separately updated states as τ_A⊗|0⟩⟨0|/2, whereas updating the average gives τ_A⊗[t|0⟩⟨0|/2+(1−t)I_B/4]. Their difference is (1−t)τ_A⊗(|1⟩⟨1|−|0⟩⟨0|)/4, with trace norm (1−t)/2>0. Preparation indistinguishability therefore fails directly, even though the same family is locally tomographic for t>0. This is consistent with the source's Theorem 1 that exact LC is equivalent to preparation indistinguishability under the formal GUT axioms; it is the separate converse from tomography to LC that is false.

**Corollary.** In the source's formal Definition 3, informational completeness of sequential local measurement statistics does not imply local consistency or linear quantum instruments. This answers the specific logical question highlighted in its §4 for every t∈(0,1).

## 4. Additional bipartite operational properties

For normalized states the difference between the local and global probability for the product outcome equals (1−t) times the covariance of two commuting projectors on different subsystems, up to sign. Under the Born joint PVM their indicators are ordinary Bernoulli variables X,Y. The covariance satisfies

    |Cov(X,Y)| ≤ √[Var(X)Var(Y)] ≤ 1/4,

by Cauchy–Schwarz and the Bernoulli variance bound. The example in §3 attains 1/4, so the maximum uniform absolute local-consistency defect in this family is exactly (1−t)/4. There are examples arbitrarily close to consistent in this one-outcome probability sense, and yet nonlinear in the explicit amount calculated above.

The bipartite joint local PVM statistics can violate a Bell inequality. In the Bell state of §3 all local Pauli marginals vanish. For dichotomic Pauli observables the correlation in (3) is therefore t times the quantum correlation, as can be seen by expanding the four outcome weights with signs ±1. Choose Alice's observables Z and X, Bob's observables (Z+X)/√2 and (Z−X)/√2, with the CHSH expression E00+E01+E10−E11. The standard Bell correlations give 2√2 for this expression before attenuation, and (3) yields exactly 2√2 t. For t>1/√2 the local bipartite data violate the CHSH bound 2 even though LC and linearity fail. This is a nonlocality statement about the stipulated bipartite data, not about consistent relativistic measurement processes in all multipartite settings.

## 5. Explicit obstruction to stronger spectator-inclusive commutativity

We now demonstrate the scope limitation announced in §1. Let A,B,C be qubits and consider the normalized classical correlated state

    ρ_ABC=(|000⟩⟨000|+|111⟩⟨111|)/2.

Choose P_A=|0⟩⟨0| and Q_B=|1⟩⟨1|. For updates acting on A with unmeasured BC and then on B with unmeasured AC, apply the same universal formula (2), not an artificial new rule. Write ρ_C=I/2. The original outcome weights are p=q=1/2 and the joint Born weight is r=0. The original conditional unnormalized C operators are X_C^P=|0⟩⟨0|/2, X_C^Q=|1⟩⟨1|/2 and X_C^{PQ}=0. The total trace of the two-outcome state is w=(1−t)/4 in either order.

After the A update, the joint state is τ_A⊗[t X_BC^P+(1−t)p ρ_BC]. When subsequently updating B, the unnormalized marginal on C is

    C_{A then B}
      = t[t X_C^{PQ}+(1−t)p X_C^Q]
        +(1−t)(w/p)[t X_C^P+(1−t)p ρ_C]
      = t(1−t)|1⟩⟨1|/4
        +t(1−t)²|0⟩⟨0|/4 +(1−t)³ I_C/8.

The B then A expression interchanges |0⟩ and |1⟩. Their difference is

    C_{A then B}−C_{B then A}
      = t²(1−t)(|1⟩⟨1|−|0⟩⟨0|)/4,

with trace norm t²(1−t)/2, strictly positive when 0<t<1. The final A and B factors are the same maximally mixed factors in both orders, so the joint ABC outputs differ as well. This shows that arbitrary spectator-inclusive local commutativity is not automatic from the formal A4 and complementary-bipartition A6: our family obeys both yet fails the stronger statement.

At t=1 the family is local completely positive depolarization with normal conditional states and therefore commutes on disjoint measured factors even with a spectator. At t=0 the output leaves the unmeasured joint state unchanged up to the measured outcome scalar, and the measured factor becomes completely depolarized independently; separate measured factor updates also commute even with a spectator. Consequently the strengthened spectator-inclusive commutation holds within this family exactly at t=0 and t=1. This last classification concerns this family only, not every possible GUT.

The above failure can be read operationally: the conditional later probabilities of a spectator's measurement can depend on the order of two earlier measurements on distinct factors. We therefore explicitly do NOT claim a fully multipartite, relativistically well-behaved physical model. Our counterexample establishes the literal mathematical implication failure under the source's Appendix A Eq. (56), and shows why it matters whether one strengthens that axiom. The stronger multipartite version of the source's local-tomography question remains unresolved here.

## 6. Prior and precise scope

Vincenzo Fiorentino and Stefan Weigert, *Deriving the linearity of quantum instruments from operational constraints on local measurements*, arXiv:2612.48735v1, https://arxiv.org/abs/2612.48735 , §4 explicitly raises the tomography/local distinguishability converse, Definition 2 Eq. (15) defines LC, and Definition 3/Eqs. (52)–(56) define the formal family we address. Their Theorem 1 is fully respected and not challenged. Their Eq. (13) already introduces the standard local depolarizing instrument (our t=1), and Eq. (11) uses a locally Lüders rule that removes correlations.

The same authors, *Beyond the projection postulate and back: Quantum theories with generalized state-update rules*, Phys. Rev. A (2026), DOI:10.1103/2zpm-jsh7, arXiv:2506.06207, https://arxiv.org/abs/2506.06207 , §5.4 Eqs. (25)–(27), discuss the ordinary depolarizing instrument and distinguish it from composition compatibility. Their §5.6 Eq. (33) explicitly studies a convex mixture of Lüders and passive updates, which violates complementary-bipartition local commutativity. That previously studied mixture does not reset the measured register in both terms and is distinct from (2). Here measured-register replacement by the maximally mixed state guarantees exact commutation for the two complementary parties, because the common joint-outcome scalar is all that survives. Their earlier terminology for tomography (Table 1) was stronger and bundled operational equality into the definition; the recent §4 explicitly separates the notions and is the one we answer.

The source's passive measurement foil, which updates the state only by outcome probability, is also distinct from t=0 in our family because our measured register is completely depolarized, not left untouched. Both destroy access to initial correlations by local sequential measurements, but the physical state updates differ.

The contribution is a fully explicit algebraic counterexample to the formal logical implication, the exact probability/inverse map, the sharp probability defect, and the precise spectator obstruction. No claim is made about exact full multipartite causal consistency, experimental implementation, a physically viable new theory, or the superiority of a modified measurement postulate.
