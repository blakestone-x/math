# Complete weak-collision asymptotic factorization for the partial-swap thermalization model

Candidate complete solution to the explicit conjecture in Stefano Cusumano, Vasco Cavina, Maximilian Keck, Antonella De Pasquale and Vittorio Giovannetti, Entropy production and asymptotic factorization via thermalization: A collisional model approach, Phys. Rev. A 98, 032119 (2018), DOI 10.1103/PhysRevA.98.032119, arXiv:1807.04500v2, https://arxiv.org/pdf/1807.04500. Source open Eq.(22)–(23), §III p5 and §IV pp6–7: asymptotic system–whole-bath factorization for the unmodified repeated partial-swap model. They proved the strong-collision range |θ|≥arctan 2 and a modified weak-collision scheme incorporating dephasing; they conjectured the original weak-collision range generally and tested numerically for qubits. Original model Eq.(14),(17) uses identical ancilla and system Hamiltonians and U=exp(iθ S) for swap S. The proposed proof works for all nontrivial angles, all finite dimensions and all bath densities, with explicit exponential bounds uniform in bath size, including singular and degenerate zero-temperature states. Source pure-state bath endpoint is already established and credited. No actual laboratory/hardware result, no priority claim or external acceptance.

Prior gate: exact live blakestone-x/math GitHub search 1807.04500 returned zero matches before development. Direct conventional searches of exact title/DOI/identifier, asymptotic factorization weak collisions, author and model terms, and indexed aiXiv/TrueTuring returned original paper, related collision-model literature and the author's 2019 thesis, which directly repeats that the weak original model is unresolved analytically except modified dephasing and numerics. Direct thesis https://ricerca.sns.it/retrieve/e3aacdfd-fb50-4c98-e053-3705fe0acb7e/tesi_Cusumano_def.pdf, discussion around PDF pp119 and187. No matching resolution located in these searches; specialist priority remains provisional. Weighted conditional expectation/Hilbert space projection, quantum entropy continuity, partial swap and standard operator inequalities are prior mathematical tools; novelty proposed only for applying them to settle this exact conjecture and quantitative bound. No restricted archive access attempted.

## 1. Exact statement

Let ℓ≥1 be the system dimension, τ any density operator on C^ℓ, and ρ any initial system density. Let B_n=b_1...b_n consist of n identical ancillas initialized independently in state τ. At step j use U_j=cos θ I+i sin θ S_{A,b_j}, acting only on A and b_j, leaving prior bath untouched. Let ρ_{A B_n}^{(n)} be the true joint output, not a product of reduced outgoing ancilla states. Put ρ_{B_n}^{(n)}=Tr_A ρ_{A B_n}^{(n)}. For every fixed θ with sin θ≠0,
lim_n ||ρ_{A B_n}^{(n)}−τ⊗ρ_{B_n}^{(n)}||_1=0,
lim_n I(A:B_n)_{ρ^{(n)}}=0.
In particular for a finite-temperature Gibbs τ=e^(−βH)/Tr e^(−βH), β finite and arbitrary finite Hermitian H, this establishes the full source weak-collision conjecture exactly, and thus the entropy bound saturation in that source. No equality of bath marginals at different n is intended; the trace-norm comparison is between states on the same growing finite system at each n.

For faithful τ put q=1−sin^4 θ. The quantitative estimate is
||ρ_{A B_n}^{(n)}−τ⊗ρ_{B_n}^{(n)}||_1
≤q^(n/2) sqrt(Tr ρ τ^(-1) ρ−1).
At a full swap q=0, factorization is exact after a single collision. More generally if the system and a finite reference R are initially in an arbitrary correlated state ω_AR, each new ancilla remains independent in τ, and the bath is defined to include R, the same estimate with the initial relative norm (defined below) holds; in particular if τ_min>0 is the smallest eigenvalue,
||ω_{A R B_n}^{(n)}−τ⊗ω_{R B_n}^{(n)}||_1
≤q^(n/2) sqrt(ℓ/τ_min−1),
uniformly over R dimension and ω_AR.

For singular τ, let P=supp τ, r=rank τ, τ_min^+ its least positive eigenvalue. Write c=cos θ. If c≠0, for n≥2 set m=floor(n/2) and u_m=|c|^(2m) Tr[(I−P)ρ]. Then
||ρ_{A B_n}^{(n)}−τ⊗ρ_{B_n}^{(n)}||_1
≤4 sqrt(u_m)+2u_m+q^((n−m)/2) sqrt(r/τ_min^+−1).
This goes to zero exponentially for every fixed nontrivial θ; a full swap is again exactly factorized. The displayed bound can be loose for completely pure τ and the source already observed pure-state limiting factorization. If sin θ=0 the interaction is a scalar identity and factorization to τ is generally false unless the initial system state equals τ (or was already factorized with it for a correlated initial reference). This covers the angle boundary.

## 2. Relative Hilbert space projection

First τ faithful. For the general system-reference version, choose a faithful density σ on the reference space supporting ω_AR. It suffices to restrict R to the support of its marginal ω_R: positivity implies ω_AR is supported on A⊗supp ω_R (e.g. its positive square root vanishes on every vector in kernel of I⊗ω_R, because the sum of corresponding diagonal matrix elements is zero). One may choose σ=ω_R on this supported space. For n new ancillas define the faithful tensor reference
T_n=τ_A⊗σ_R⊗τ_{b_1}⊗...⊗τ_{b_n}.
For the joint actual output D_n=ω_{A R B_n}^{(n)}, write its relative operator O_n=T_n^(-1/2)D_n T_n^(-1/2). It is Hermitian and positive. On operators define the Hilbert inner product
<X,Y>_{T_n}=Tr(T_n X†Y),  ||X||_{T_n}²=Tr(T_n X†X).
This is positive definite because T_n faithful. The projection onto operators constant in A is
P_A X = I_A⊗ E_A X, E_A X=Tr_A[(τ_A⊗I) X].
Although left multiplication by τ_A need not commute with X, E_A maps Hermitian to Hermitian by cyclicity of the partial trace over A. Direct computation against I_A⊗Y gives <I_A⊗Y,X>=<I_A⊗Y,P_A X>. Since P_A²=P_A it is the orthogonal projection. In particular
T_n^(1/2) (P_A O_n) T_n^(1/2)=τ_A⊗Tr_A D_n.
Indeed writing T_n=τ_A⊗T_rest and using cyclicity of partial trace in A proves exactly the identity. Define X_n=(I−P_A) O_n.

The relative operator evolution under a fresh ancilla is conjugation, not merely a channel on A: U commutes with τ_A⊗τ_b because swap exchanges identical factors, and with the old reference. Thus
O_(n+1)=U (O_n⊗I_b) U†.
Tensoring identity preserves weighted norm, and conjugation by U is an isometry because U†T_(n+1)U=T_(n+1). The part (P_A O_n)⊗I_b is identity on A and b, so unaffected by U and again lies in the range of the new P_A. Hence
X_(n+1)=(I−P_A)[U(X_n⊗I_b)U†],
and Pythagoras gives
||X_(n+1)||²_{T_(n+1)}
=||X_n||²_{T_n}−||P_A[U(X_n⊗I_b)U†]||²_{T_(n+1)}.
The only needed quantity is the amount of centered norm transferred into operators independent of A during a single collision.

## 3. Exact one-step transfer lower bound

Choose a basis diagonalizing τ, with eigenvalues t_i>0. Write an arbitrary centered operator on A and old environment R B_n as X=Σ_{ij} E_{ij}^A⊗X_{ij}, so Σ_i t_i X_{ii}=0. Denote the copy relocated from A to b by X^{(b)}=Σ_{ij} X_{ij}⊗E_{ij}^b, adjusting ordering canonically. Put s=sin θ and c=cos θ. Expand U (X⊗I_b)U† as
c² (X⊗I_b)+s² S(X⊗I_b)S+i cs[S(X⊗I_b)−(X⊗I_b)S].
After applying E_A, the first term vanishes by centering; second is s² X^{(b)}. The cross terms are exactly i cs[X^{(b)},τ_b], with τ_b acting only on b. To verify the signs without invoking a partial-trace convention, for each matrix unit E_{ij}, S(E_{ij}⊗I)=Σ_{k,l} E_{kl}E_{ij}⊗E_{lk}; weighted partial trace gives t_j E_{ij}. For (E_{ij}⊗I)S it gives t_i E_{ij}. Therefore the transferred operator equals
E_A[U(X⊗I_b)U†] = Σ_{ij} (s²+i cs(t_j−t_i)) X_{ij}⊗E_{ij}^b.
This is valid even if X_{ij} are noncommuting operators on the old bath, since U acts only on A,b.

The matrix units are orthogonal in the τ-weighted Hilbert norm:
Tr(τ E_{ij}† E_{kl})=δ_{ik}δ_{jl}t_j.
Thus
||E_A[U(X⊗I_b)U†]||²_{T_rest⊗τ_b}
=Σ_{ij} t_j |s²+i cs(t_j−t_i)|² ||X_{ij}||²_{T_rest}
≥s^4 Σ_{ij}t_j||X_{ij}||²_{T_rest}
=s^4 ||X||²_{T_n}.
Multiplying by I_A preserves the norm because Tr τ=1. Combined with Section 2,
||X_(n+1)||²≤(1−s^4)||X_n||².
This is an exact inequality with no small-angle approximation, dimension factor or assumption of a product old environment. Iterate to get ||X_n||≤q^(n/2)||X_0||. For no initial reference, X_0=τ^(-1/2)ρτ^(-1/2)−I, whose squared weighted norm =Tr(ρ τ^-1 ρ)−1.

## 4. Trace distance and reference-uniform bound

The actual difference from the desired product is T_n^(1/2) X_n T_n^(1/2). The Schatten Hölder inequality ||AB||_1≤||A||_2 ||B||_2, applied with A=T_n^(1/2), B=X_n T_n^(1/2), gives
||T_n^(1/2) X_n T_n^(1/2)||_1 ≤ ||T_n^(1/2)||_2 ||X_n T_n^(1/2)||_2 = ||X_n||_{T_n}.
Thus the above decay is trace-norm dimension independent. No use is made of a lower bound on the least eigenvalue of the entire T_n, which could fall exponentially with n.

For general initial ω_AR use σ=ω_R on its support; then P_A O_0=I_{A R}. The positive-operator inequality
ω_AR ≤ ℓ I_A⊗ω_R
follows directly by block matrices: for arbitrary ξ=Σ_i |i>⊗ξ_i, positivity of ω gives |<ξ_i,ω_{ij} ξ_j>|≤sqrt(<ξ_i,ω_{ii} ξ_i><ξ_j,ω_{jj} ξ_j>) by the positive quadratic form Cauchy–Schwarz. Sum over i,j and apply ordinary Cauchy–Schwarz to the sum of square roots, obtaining ≤ℓ Σ_i <ξ_i,ω_{ii}ξ_i>≤ℓ Σ_i <ξ_i,ω_R ξ_i>. Hence relative 0≤O_0≤ℓ τ^(-1)⊗I≤(ℓ/τ_min) I. Then O_0²≤(ℓ/τ_min)O_0 and Tr T_0 O_0=1, so ||O_0||²≤ℓ/τ_min. Orthogonal projection onto I has squared norm 1; therefore ||X_0||²≤ℓ/τ_min−1. This establishes reference-uniform bound even for arbitrarily large old baths.

## 5. Singular τ, including degenerate zero-temperature Gibbs states

Let P=supp τ, c=cos θ, s=sin θ. The local marginal recursion under a partial swap with fresh τ follows from exactly the same matrix expansion and ordinary partial trace:
ρ_A' = c²ρ_A+s²τ+i cs[τ,ρ_A]
(up to convention for sign if the swap exponential is reversed; for U=e^{iθS}, the written sign follows directly). In particular with projection I−P the commutator term traces to zero because τ(I−P)=(I−P)τ=0 and cyclic trace, and the added τ term vanishes. Thus the outside-support probability after m collisions is exactly u_m=c^(2m) Tr[(I−P)ρ].

At that time consider ω=ρ_{A B_m}^{(m)}, project onto P_A and normalize ω'=(P_A⊗I)ω(P_A⊗I)/(1−u_m) if u_m<1. The notation P_A here is the physical support projector P acting on A, distinct from orthogonal conditional expectation of Section 2. For nontrivial angle and m≥1, u_m<1. The trace distance bound
||ω−ω'||_1≤2 sqrt(u_m)+u_m
is the gentle projection inequality plus normalization. For completeness purify ω to |ψ>, compare it with unnormalized |φ>=(P⊗I)|ψ> whose squared norm is 1−u_m and ||ψ−φ||=sqrt(u_m). The rank-one difference factors as |ψ−φ><ψ|+|φ><ψ−φ|, trace norm ≤(1+sqrt(1−u_m))sqrt(u_m)≤2sqrt(u_m); partial trace contracts trace norm of Hermitian operators, then normalization costs u_m. This proof includes arbitrary correlations with the old bath.

Evolve the two states ω and ω' with the same remaining independently prepared ancillas and swaps until n. Their respective full outputs differ by trace norm at most 2sqrt(u_m)+u_m, since appending a normalized density and unitary conjugation preserve it. The A part of the projected state stays within the r-dimensional support P because both A and every fresh b belong to P and the partial swap preserves P⊗P. Apply the faithful result on this reduced space with initial arbitrary old bath B_m, τ restricted to P and smallest eigenvalue τ_min^+. The reference-uniform bound gives projected output factorization error ≤q^((n−m)/2) sqrt(r/τ_min^+−1). Take the triangle inequality between original output, projected output, projected factorized marginal and original factorized marginal. Marginal trace distance cannot exceed joint trace distance, so total extra error at most twice 2sqrt(u_m)+u_m. This proves the stated exponential bound for m=floor(n/2), since |c|<1. For s²=1 the original first collision exactly swaps arbitrary initial system state into b and leaves A=τ independent of the prior environment, so handle directly. No singular inverse over the full growing bath is used and no limit-interchange in β or n is required.

## 6. Mutual information and entropy saturation

Let δ_n=(1/2)||D_n−τ_A⊗D_rest||_1→0. Quantum conditional entropy continuity with dimension A fixed and arbitrary finite dimension of the conditioning system implies I(A:rest)→0. To make the dependence explicit, a self-contained dimension-A modulus follows from the standard concavity of conditional entropy (strong subadditivity) and, for any binary mixture with weights t,1−t, its upper mixing gap at most h_2(t). The latter follows from the classical-quantum flag state: S(A|B)−Σw_i S(A|B)_i = I(A:flag|B)≤H(flag)=h_2(t), using S(flag|AB)≥0 for a classical flag (equivalently the entropy-of-mixture bound); lower gap nonnegative by strong subadditivity.

For states D,E at trace distance δ, write D−E=δ(P−Q) for normalized positive and negative Jordan parts (δ>0); then common state (D+δQ)/(1+δ)=(E+δP)/(1+δ). With t=δ/(1+δ), the above binary mixture bound and the range of conditional entropy [−log ℓ,log ℓ] imply
|S(A|rest)_D−S(A|rest)_E|≤2δ log ℓ+(1+δ) h_2(δ/(1+δ)).
The analogous unconditioned entropy mixing bound, range [0,log ℓ], gives |S(A)_D−S(A)_E|≤δ log ℓ+(1+δ) h_2(δ/(1+δ)). These are valid also for δ=0 by continuity. For E=τ⊗D_rest, I(A:rest)_E=0. Summing yields
0≤I(A:rest)_D≤3δ log ℓ+2(1+δ) h_2(δ/(1+δ)).
All logs natural. This bound vanishes uniformly as δ→0 independently of bath dimension; a naive full-dimension entropy continuity bound would not give this. Standard continuity source can also be credited Winter, Tight uniform continuity bounds for quantum entropies: conditional entropy, relative entropy distance and energy constraints, Commun. Math. Phys. 347 (2016), 291–313, arXiv:1507.07775.

In the original product-initial thermal collision model, global unitary preserves total entropy, hence I(A:B_n)=S(ρ_A^(n))+S(ρ_B_n^(n))−[S(ρ_A^(0))+n S(τ)], exactly ΔS_A^(n)+ΔS_B^(n) of source Eq.(20)–(22). Therefore the extrinsic bound saturates. This resolves the asserted weak-collision factorization without assuming old bath correlations vanish separately or replacing it by the tensor product of its individual marginals.

## Scope and next steps

The proof concerns exactly repeated partial swaps with identical fresh ancilla states and fixed angle; arbitrary collision unitaries may fail the one-step transfer lower bound even if their local channels mix. No such universal arbitrary-unitary theorem is asserted. The weighted projection proof also extends directly to varying angles whenever the product of q_j=(1−sin^4 θ_j) tends to zero, e.g. sum sin^4 θ_j diverges (faithful τ); this is a sufficient extension, not a necessary condition or continuous-time weak scaling result. No claim of factorization in a weak-coupling scaling θ→0 with collision count jointly varying based solely on n sin²θ. In particular the original fixed-θ conjecture is resolved independently of such stronger limiting questions. No formal Lean or human peer review yet.