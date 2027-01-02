# The massless endpoint of the long-range free-scalar vacuum Bell-locality cutoffs

2 January 2027. Technical companion to the finite-menu comparison theorem.

## Abstract

The long-range CHSH cutoff for the 3+1-dimensional real massive free scalar vacuum established by Turturean [T26] is uniform in positive mass. We prove that this very same cutoff also holds at exactly zero mass. The analogous uniform cutoffs for all fixed finite Bell menus from [P27] likewise include zero mass, with no change in their constants. The proof uses only the common Cauchy-data CCR of the free scalar fields, elementary trace-norm continuity on each fixed finite canonical system, and exact passage from those systems to arbitrary local effects. It avoids assuming norm continuity of the full local von Neumann algebras or of their common vacuum restrictions over all bounded observables. We also prove lower semicontinuity of every fixed finite Bell-functional supremum under mass variation at the endpoint. We do not assert full continuity of these suprema in regions not covered by the cutoffs or treat the infrared-singular scalar field in 1+1 dimensions.

## 1. Mass-independent finite canonical systems

For m≥0 let ω_m be the vacuum of the real free scalar field with Klein–Gordon operator □+m² in Minkowski space R^(1+3). Fix a bounded open ball U in the t=0 spatial hyperplane and write D(U) for its open causal development (the double cone with base U when U is a ball). Use the common real space

    S(U)=C_c^∞(U;R)⊕C_c^∞(U;R),

whose elements z=(f,g) label the time-zero smeared field plus momentum

    Φ_m(z)=φ_m(0,f)+π_m(0,g).

The symplectic form

    σ((f,g),(h,k))=∫_{R^3} (f k-g h) dx                          (1)

is independent of m. The local Weyl operators W_m(z)=exp(iΦ_m(z)) obey the CCR with this σ. For clarity, the description of the double-cone von Neumann algebra by these time-zero generators also holds at m=0. Indeed every smooth compactly supported spacetime source in D(U), under the Klein–Gordon causal propagator, determines smooth Cauchy data at time zero supported in a compact subset of U by finite speed of propagation. Conversely, for arbitrary smooth Cauchy data compactly supported in U, let u be its unique smooth global Klein–Gordon solution. Choose ε>0 small enough that the support of u at |t|≤ε lies in D(U), by finite speed and the positive distance of the initial support from the boundary of U. Multiply u by a smooth temporal cutoff χ which is zero for t≤−ε and one for t≥ε. Then F=(□+m²)(χu) is smooth and compactly supported in D(U), since derivatives of χ are supported in the thin time slab and there u has compact spatial support. The retarded solution of the forced equation with source F is χu, and the advanced solution is (χ−1)u; their difference is u. Therefore every such data pair comes from a source inside D(U) modulo the equation, with the usual fixed sign/exchange between solution Cauchy data and test data (f,g) in (1). This establishes the common description for all nonnegative masses. In this argument the support assertion at time |t|≤ε follows from dist(K,∂U)>2ε for the chosen compact initial support K. No mass-dependent identification of spacetime test functions is needed.

A finite-dimensional real subspace F⊂S(U) is called canonical if σ restricted to F is nondegenerate. The canonical subspaces form a directed exhaustion in the following sense. Any finite list of sources is contained in one such F. To prove this, let H be their finite-dimensional span; if the restriction of σ has a nonzero radical vector z=(f,g), choose a source w=(0,f) if f≠0, and w=(−g,0) otherwise. In either case it lies in S(U) and σ(z,w)>0. It cannot belong to H, since z was in its radical. On H+Rw, the rank of the skew form rises by two (pair the newly added vector with a radical vector); explicitly any radical vector of the enlarged space has zero w component, by pairing with z, and lies in rad(H)∩ker σ(·,w). The radical dimension falls by one. Repeating finitely many times gives F with zero radical. In particular, the sum of any finite number of canonical subspaces is contained in a canonical subspace.

For two disjoint balls U_A,U_B, their spaces S(U_A),S(U_B) are symplectically orthogonal by (1). If F_A,F_B are finite canonical subspaces then F=F_A⊕F_B is canonical as well, with independent symplectic blocks; its canonical algebra in any vacuum representation is a regular representation of an ordinary finite collection of oscillator CCR. By the Stone–von Neumann theorem it is the standard Schrödinger representation up to multiplicity. The state restricted to it is represented by a density operator on the standard oscillator Hilbert space (take the partial trace over the multiplicity space in the vector-state representation). All masses use the same identified finite canonical algebra B(H_F), with the two side algebras B(H_{F_A})⊗I and I⊗B(H_{F_B}) if F is a direct sum as above. No choice of mass-dependent normal form of its covariance is made.

## 2. Exact normal-state convergence on a fixed finite canonical system

Our Fourier convention is f̂(p)=∫ e^(−ip·x) f(x)dx. The real symmetrized vacuum covariance of time-zero data is

    v_m((f,g),(h,k))=
     (1/(2(2π)^3)) Re ∫_{R^3}[
           conj(f̂(p)) ĥ(p) / ω_m(p)
            + ω_m(p) conj(ĝ(p)) k̂(p)] dp,                     (2)
    ω_m(p)=sqrt(|p|²+m²).

The mixed field–momentum symmetrized covariance is zero for real sources, whereas the imaginary antisymmetric part of the one-particle Gram matrix is iσ/2, independent of m. These statements follow directly from the equal-time positive-frequency formula; equivalently, the mixed integrand before taking the real part is proportional to i(conj(f̂)k̂-conj(ĝ)ĥ), and its integral over R^3 is purely imaginary since all data are real. Thus the CCR and (2) together specify the finite Weyl characteristic function of the centered vacuum.

In spatial dimension three every fixed matrix entry of (2) is continuous in m down to zero. For 0≤m≤1 and p≠0,

    ω_m(p)^(-1) ≤ |p|^(-1),   ω_m(p) ≤ 1+|p|.

The Fourier transforms of the smooth compact data decay faster than any inverse polynomial. The first majorant is integrable near p=0 in three dimensions, and both are integrable at infinity after multiplication by the Schwartz functions. Dominated convergence gives the result; the same argument proves continuity at every m_0≥0 by locally uniform majorants. The zero mass Fock vacuum itself has the regular Weyl characteristic function from (2) at m=0, with no infrared divergence for these test data.

Lemma 1. Let ρ_{m,F} be the oscillator density operator of the vacuum restricted to a fixed finite canonical F. Then

    ||ρ_{m,F}-ρ_{m0,F}||_1 →0 as m→m0, for every m0≥0.            (3)

Proof. Choose a single fixed real symplectic basis of F for all masses, giving canonical oscillator variables Q_j,P_j. The Weyl characteristic functions converge pointwise by (2). In addition the expectation of the reference harmonic oscillator energy H_ref=Σ_j(Q_j²+P_j²)/2 is bounded uniformly for m in a compact neighborhood of m0, because it is exactly one half the sum of the diagonal covariance entries in that fixed basis. This is a genuine finite second moment, obtained by differentiating the Gaussian characteristic function in each one-dimensional Weyl subgroup; alternatively it follows directly from the finite Gaussian density. Let E_K be the spectral projection of H_ref onto energies ≤K. It has finite rank, independent of m, and

    Tr ρ_{m,F}(I-E_K) ≤ C/K.

For any density operator ρ and orthogonal projection E, putting t=Trρ(I-E) and factoring positive cross blocks by ρ^(1/2), Schatten Hölder gives

    ||ρ-EρE||_1
        ≤ ||(I-E)ρ(I-E)||_1 + 2 ||Eρ(I-E)||_1
        ≤ t+2sqrt[t(1-t)]
        ≤ t+2sqrt(t).                                            (4)

Hence the family ρ_{m,F} is trace-norm precompact: its uniformly bounded finite-rank compressions form totally bounded subsets of finite-dimensional matrix space and approximate it uniformly by (4). Every sequence m→m0 has trace-norm convergent subsequences, and any such limit is a density operator with the same Weyl characteristic function as ρ_{m0,F} because Weyl operators are bounded. The characteristic function determines a trace-class density operator on a finite canonical system: the Weyl operators generate the oscillator von Neumann algebra and their linear span is a weakly dense *-algebra, so two normal functionals agreeing on them agree everywhere. The unique possible subsequential limit proves (3). ∎

## 3. Uniform local event bounds pass to zero mass

Fix equal-time congruent cones D_R and D_R+(0,L e_1), where s=L/R>2. Let ω_m be their joint vacuum state. For each fixed integer r_+≥2, [T26, Lemmas 3–6, Theorems 3–5, equations (44)–(50)] proves for sufficiently large s (depending on r_+), uniformly for every m>0 and all local effects E,P, the inequalities

    ω_m(EP)^{r_+} ≤ K_+(s)[ω_m(E)ω_m(P)]^{r_+-1},               (5)
    [ω_m(E)ω_m(P)]^{r_-} ≤ K_-(s)ω_m(EP)^{r_--1},               (6)
    |ω_m(EP)-ω_m(E)ω_m(P)| ≤ q(s),                               (7)

with r_-=1/(1-2^-18), K_±(s)→1 and q(s)→0. The exact positive-mass source is credited; in particular this parameter freedom is [T26, Theorem 4] for every 1/2≤b<1, b=1−1/r_+, and [T26, Theorem 5] for the fixed reverse exponent. The constants are independent of m.

Choose finite canonical F_A,F_B in the two ball data spaces as in §1. On the fixed identified oscillator algebra B(H_{F_A}⊗H_{F_B}), take arbitrary effects E,P in the two respective factors. Lemma 1 proves convergence of their three expectation values ω_m(E),ω_m(P),ω_m(EP) as m→0. Each inequality (5)–(7) is closed and continuous in those three real values; no division by a possibly vanishing probability occurs. It follows that all three inequalities hold for m=0 with **identical** constants on every such finite canonical system.

The directed union of finite canonical algebras on either side is a *-algebra containing every time-zero Weyl generator by the finite enlargement argument. Its strong closure is the corresponding full massless double-cone von Neumann algebra. Kaplansky's density theorem applies to this union (or its norm closure followed by norm approximation); each effect in the full algebra is a strong limit of effects from the union, as follows by approximating 2E−I by self-adjoint contractions and reversing that affine transform. Products of uniformly bounded strongly convergent operators converge strongly, including the two side effects on a product directed net. The vacuum vector functional is continuous for strong convergence of bounded operators. Consequently all three closed inequalities (5)–(7) extend to every pair of massless local effects. This does not require a normal-state identification or uniform trace-norm convergence of the full infinite-dimensional local algebra as m→0.

Theorem 2. In spatial dimension three, the positive-mass cutoff C_* of the original CHSH theorem [T26, Theorem 1] also works at exactly m=0. Furthermore, for every prescribed finite total outcome count N, the positive-mass cutoff C_N of [P27, Corollary 2] works unchanged for m=0 and arbitrary local POVMs.

Proof. For CHSH one may use the original [T26, Theorem 2] directly with the exact r_+,r_-, bounds K_± and q used in its positive-mass proof; (5)–(7) give those identical bounds at zero mass. Hence its sufficient cutoff C_* is unchanged. Alternatively, transfer the CHSH expectation bound itself at each fixed canonical pair by Lemma 1, then approximate self-adjoint contractions by Kaplansky and use the identity observable to reach the classical bound exactly. For the general finite-menu theorem, apply the classical [P27, Theorem 1] to the massless joint probability table: (5)–(7) give precisely the same event hypotheses (after taking the same powers) as for the positive-mass proof. All measurements are allowed since the inequalities are for arbitrary massless local effects; the POVM normalization and commutation give nonsignalling. The same C_N therefore works. For fixed arbitrary bounded regions translated far along a fixed spacelike direction, the same Poincaré covariance and common double-cone embedding used in [T26] or [P27] apply to the massless vacuum, giving the corresponding far-translation statements. ∎

## 4. A precise semicontinuity statement at every mass

Fix the two spacelike-separated equal-time cones and a finite Bell functional B, meaning a fixed finite list of settings and outcome cardinalities and a real linear functional of the joint probability table. Let β_B(m) be its supremum over all local POVMs of those cardinalities in the two mass-m vacuum algebras.

Lemma 3. For every m0≥0,

    β_B(m0) ≤ liminf_{m→m0} β_B(m).                              (8)

Proof. We first show that the supremum at m0 is exhausted by POVMs from finite canonical algebras, which requires a normalization check, not merely independent effect approximation. For a fixed finite POVM {E_a}, approximate each E_a^(1/2) strongly by positive contractions F_{a,i} from the directed union of finite canonical algebras. With a common product index and the directed completion of the relevant finite systems, all approximants at that stage belong to a single finite canonical algebra. Set S_i=Σ_a F_{a,i}². Then S_i→I strongly and 0≤S_i≤qI where q is the number of outcomes. For fixed δ>0 put

    G_{a,i,δ}=(S_i+δI)^(-1/2)F_{a,i}²(S_i+δI)^(-1/2).

These effects sum to I−δ(S_i+δI)^(-1)≤I. Add the positive residual δ(S_i+δI)^(-1) to any one designated outcome, making an exact POVM in the same algebra. For fixed δ, continuous functional calculus on [0,q] (uniform polynomial approximation suffices) and bounded strong multiplication show that it converges strongly to the POVM having effects E_a/(1+δ), with δI/(1+δ) added to the designated outcome. Sending δ↓0 gives the original effects strongly. For finitely many settings and both parties, directed completion of the union of finite systems allows one finite canonical algebra per side at each stage, and every joint cell converges against the vacuum state. Thus the finite-canonical supremum equals β_B(m0).

Given any ε>0, choose a finite canonical witness pair with value ≥β_B(m0)−ε. On those same data systems, the normalized effects are identified in B(H_{F_A}⊗H_{F_B}) for all masses by §1. By (3) the value of this fixed witness is continuous in m, and its value at m is no larger than β_B(m). Taking the lower limit and then ε↓0 gives (8). ∎

For CHSH in the respective distant regime, both sides of the mass limit equal the classical value by Theorem 2 and the original positive-mass theorem, so there is actual continuity there. Outside the proved cutoff regimes, (8) is only one-sided; no upper semicontinuity or full continuity of the unrestricted finite-menu supremum is claimed.

## References and exact source scope

[T26] D. Turturean, *The vacuum Bell correlation of the massive free scalar field attains the classical bound for bounded regions beyond a finite separation*, October 2026. Full immutable primary manuscript:
https://raw.githubusercontent.com/physical-superintelligence/oqp-batch-2026/7049357c42a8fe85262da08fdc10d57b4d9e67a0/oqp12-vacuum-bell-correlations/paper/full-manuscript/oqp12-vacuum-bell-correlations-full-manuscript.pdf
Printed p. 53, §9 open problem (3) explicitly motivates analysis at m=0 and identification of source spaces there. This companion gives the exact massless cutoff endpoint, not a blanket resolution of all the continuity and dimensional questions in that item. Letter containing the numbered analytic estimates cited above:
https://raw.githubusercontent.com/physical-superintelligence/oqp-batch-2026/7049357c42a8fe85262da08fdc10d57b4d9e67a0/oqp12-vacuum-bell-correlations/paper/oqp12-vacuum-bell-correlations.pdf

[P27] *Beyond CHSH: exact Bell locality of the massive scalar vacuum for every fixed finite measurement menu at sufficiently large separation*, 2 January 2027, companion manuscript. Immutable repository proof: https://github.com/blakestone-x/math/blob/a3e9704a488e44b17691cef34a304d0a2e15462b/Mathematical-Physics/Turturean-WernerWolf-LongRangeVacuumBellLocality-AllFixedFiniteMenus-ExactRareEventPeelingCriterion-20270102/proof.md .

The use of common time-zero data and local algebra correspondence is classical in AQFT; e.g. D. Buchholz and R. Verch, *Scaling algebras and renormalization group in algebraic quantum field theory. II. Instructive examples*, arXiv:hep-th/9708095, §2. We supply a direct argument for the local time-zero space equality and finite-mode normal convergence above and do not claim discovery of the classical local quasi-equivalence of different masses.

Independent verification, 2 January 2027: the director and two independent research lanes cold-reconstructed the exact 16,967-byte technical proof before these citation/status edits. All checked the common Cauchy-source identification, symplectic finite exhaustion, dominated massless covariance, compact trace-norm argument, all-effect passage, normalized finite-POVM approximation and lower semicontinuity. No gap was found. Fresh direct focused queries on the massless endpoint of the vacuum Bell cutoff and the live broad Bell/vacuum/Turturean registry screen (14,045 WRS and 5,380 AIRR entries at 11:58 UTC) found no matching zero-mass cutoff theorem; the original positive-mass result and the classical common local CCR identification are explicitly credited. These are scoped independent internal verification and priority checks, not external peer review or formal Lean certification.
