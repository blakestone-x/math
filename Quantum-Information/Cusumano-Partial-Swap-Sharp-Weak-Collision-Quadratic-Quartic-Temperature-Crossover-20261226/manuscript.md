# Sharp joint weak-collision limits for partial swaps: the temperature-dependent quadratic/quartic dichotomy

Candidate mathematical companion to the weighted-projection solution of Cusumano, Cavina, Keck, De Pasquale and Giovannetti, *Entropy production and asymptotic factorization via thermalization: a collisional model approach*, Phys. Rev. A 98 (2018), 032119, DOI10.1103/PhysRevA.98.032119, arXiv:1807.04500v2, https://arxiv.org/pdf/1807.04500. The source fixed unmodified partial-swap Eq22–23 conjecture is answered by the separate audited weighted-projection theorem. Here we establish a genuinely different, jointly diverging collision-count/vanishing-angle limit: the threshold is quadratic for each fixed nontracial faithful reservoir, quartic at infinite temperature, and crosses over at high temperature. No claim the source explicitly formulated these moving-parameter questions. Direct conventional searches on Dec26 for exact source, weak-coupling correlation scaling, partial-swap quartic and infinite-temperature factorization found original, Cusumano 2019 thesis, general collision-model papers and older thermalization literature but no exact full-environment threshold; prior provisional. Credit original partial swap thermalization Scarani et al., *Thermalizing quantum machines: Dissipation and entanglement*, Phys. Rev. Lett. 88 (2002), 097905, quant-ph/0110088, and standard weighted operator projection, modular conjugation and entropy inequalities. No novelty claimed for those tools. This is an analytic model theorem, not a physical experimental result.

## 1. Statements, including triangular arrays

Dimension d fixed. Within each row of collisions let τ be a faithful density on the d-dimensional system, repeated at every fresh ancilla. Angles θ_j arbitrary real, x_j=sin²θ_j∈[0,1]. Allow initial A and a fixed finite reference R in state ω, keep R within the old bath. Define T_n=τ_A⊗σ_R⊗τ^{⊗n}, σ=ω_R restricted to its support, D_n true full output. Put
E_n=||D_n−τ⊗Tr_A D_n||_1.
The initial nontriviality assumption is E_0>0 (if E_0=0, all subsequent E_n=0). For no reference and initial state ρ, this is simply ρ≠τ.

**Theorem A, fixed τ, arbitrary angle sequences/arrays.**
For τ=I/d, E_n tends to zero if and only if
P_n=∏_{j=1}^n(1−x_j²)→0.
For a fixed faithful τ not proportional to identity, E_n tends to zero if and only if
L_n=∏_{j=1}^n(1−x_j)→0.
These equivalences also hold for any triangular arrays with fixed initial ω and τ, where each row restarts from ω; they include near-full or exact swaps. For an infinite fixed sequence, absent any exact full swap, the criterion is Σ sin⁴θ_j=∞ at tracial τ and Σ sin²θ_j=∞ at nontracial τ. In particular for θ_n small and constant within row n, thresholds nθ_n⁴→∞ vs nθ_n²→∞, respectively. At nontracial τ fixed, local thermalization and full factorization coincide asymptotically for initial system nonthermal state, but not at tracial τ.

**Theorem B, varying high temperature.** Fix a finite Hermitian H not proportional to identity. In row n choose τ_n=exp(−β_n H)/Tr exp(−β_n H) with β_n→0, and fixed initial ω not equal to (I/d)⊗ω_R. For arrays of angles with max_j |sin θ_{n,j}|→0, full trace-norm factorization E_n→0 if and only if
Σ_j [sin⁴θ_{n,j}+β_n² sin²θ_{n,j}]→∞.
Thus for small row-constant angles θ_n→0 this is exactly n(θ_n⁴+β_n²θ_n²)→∞. One can replace β_n² by squared maximal eigenvalue gap of τ_n if minimal distinct and maximal gaps remain comparable. No general statement when eigenvalue gaps have unrelated scales, or τ becomes singular, is asserted here.

**Theorem C, retained correlations in a locally thermalized high-collision regime.** At τ=I/d, no initial reference, initial ρ≠I/d, and any arrays for which L_n→0 but P_n→p∈(0,1], local A tends to I/d while joint factorization fails. Mutual information I(A:B_n) has positive lower limit. If P_n→1, then I(A:B_n)→log d−S(ρ), the full initial entropy deficit. Thus for row-constant angle θ_n=n^{-a}, 1/4<a<1/2, the system thermalizes locally but maintains precisely this nonzero limiting correlation with bath. This is compatible with the fixed-angle source theorem: it is an order-of-limits effect. At a full swap product P or L zero, factorization remains exact after that step. No claim mutual information positive without local thermalization (e.g. identity interactions).

## 2. Weighted centered norm and exact one-step identity

We include all needed formulas. On operators weighted Hilbert norm ||X||_T²=Tr(TX†X). Put O_n=T_n^{-1/2} D_n T_n^{-1/2}, X_n=(I−P_A)O_n, P_A X=I_A⊗Tr_A[(τ⊗I)X], orthogonal projection by direct partial trace testing against I_A⊗Y. Sandwich P_AO_n by T_n^{1/2} gives τ⊗Tr_A D_n. Swap S commutes τ⊗τ, so conjugation by U_j=c I+i s S with c=cosθ_j, s=sinθ_j is isometry of the weighted enlarged Hilbert space and O'=U(O⊗I)U†. Its centered part satisfies X'=(I−P_A)U(X⊗I)U†, because the old constant part remains constant. Write X=Σ E_ij^A⊗X_ij of centered A (Σ_i t_i X_ii=0), τ diagonal eigenvalues t_i. Weighted norm V=||X||²=Σ t_j||X_ij||²_old. Direct expansion under partial trace gives transferred coefficient (s²+i cs(t_j−t_i)) X_ij at matrix unit E_ij of fresh b: E_A[S(E_ij⊗I)]=t_j E_ij, E_A[(E_ij⊗I)S]=t_i E_ij, relocation S(E_ij⊗I)S=I⊗E_ij. Matrix units weighted orthogonal. Pythagoras yields exact

V'=(1−s⁴)V−s²c² Σ_{ij} t_j(t_j−t_i)² ||X_ij||²_old. (1)

In particular τ=I/d implies V_n=P_n V_0 identically. In all cases let Δ=max_{ij}|t_i−t_j|; (1) gives
[1−s⁴−Δ²s²c²]V≤V'≤(1−s⁴)V. (2)
Since Δ≤1, left factor≥1−s²=c². In no-reference case V_0=Tr(ρ τ^{-1}ρ)−1.

Uniform boundedness and trace comparability are crucial. As in main fixed-angle theorem, positivity of ω implies ω≤d I_A⊗σ: block Cauchy–Schwarz on quadratic forms gives ≤dΣ_i<ξ_i,ω_iiξ_i>≤dΣ_i<ξ_i,σξ_i>. Thus 0≤O_0≤M I with M=d/t_min, and conjugation preserves this for all n. The positive unital projection P_A preserves [0,M I] (weighted trace of positive operator equals partial trace of its positive sandwich), hence −M I≤X_n≤M I. In no reference at τ tracial may use sharper M=d||ρ||∞. Hölder gives E_n=||T_n^{1/2}X_n T_n^{1/2}||₁≤sqrt V_n without a growing dimension factor.

For the lower comparison, initially the modular map Z↦T_0 Z T_0^{-1} has finitely many positive eigenvalues r in the set F of ratios of eigenvalues of T_0 (at most (d dim R)^2, independent of n). Relative operator O_0 and X_0 belong to sums of those charge eigenspaces. The same charge set contains all O_n and X_n: appending identity preserves modular eigenvalue; swap commutes with T; P_A is modular intertwiner, since selecting diagonal matrix units in A and weighted summing them preserves their charge 1, while annihilating offdiagonal units. Thus X_n=Σ_{r∈F} X_{n,r} where T_n X_{n,r} T_n^{-1}=r X_{n,r}. Every charge projection contractive in operator norm, by the finite-dimensional limit
X_{n,r}=lim_{L→∞}(1/L)∫_0^L r^{-it} T_n^{it} X_n T_n^{-it}dt;
on each other positive charge it averages a nonconstant oscillatory exponential to zero, and integrand norm equals ||X_n||∞. Consequently Y_n=T_n^{-1/2} X_n T_n^{1/2}=Σ r^{-1/2}X_{n,r} has operator norm≤M Σ_{r∈F} r^{-1/2}=C. By cyclic trace
Tr[(T_n^{1/2} X_n T_n^{1/2}) Y_n]=Tr(T_n X_n²)=V_n,
even though Y_n need not be Hermitian. Schatten duality implies V_n≤C E_n. With fixed d, reference σ and lower bound on τ_min, C uniformly bounded, because all initial eigenvalue ratios stay in a compact positive interval and their number bounded. In particular at no-reference tracial τ, F={1}, C=M=d||ρ||∞. We have proved dimension-independent in n comparability
V_n/C≤E_n≤sqrt V_n. (3)
The constants need not be uniform over arbitrary changing R and σ for this lower estimate; the upper estimate is uniform if τ_min fixed.

## 3. The commutant/offblock Lyapunov mechanism

Assume τ nontracial. Let J select matrix units E_ij with t_i=t_j; this is weighted orthogonal projection onto commutant of τ in A only, tensor identity on old environment. Let A=||JX||², B=||(I−J)X||², V=A+B (A,B are real squared norms, not system/environment names in this section). JX remains centered by weighted trace and every offblock operator automatically centered. Let δ=min{|t_i−t_j|:t_i≠t_j}>0. From (1),
V'−V≤−s⁴ V−δ²s²c² B. (4)

We need norm transfer from the commutant part to the offblock A part. The map K:X↦(I−P_A)U(X⊗I)U† preserves modular eigenvalues on the A+b factors separately from the untouched old environment. Said precisely, conjugation by (τ_A⊗τ_b)^{it} on A+b alone commutes with U, and P_A commutes with that conjugation. All J inputs have charge 1 on A+b initially; all (I−J) inputs have charge ≠1, expanding into finitely many possible charges via A matrix units. J on output A, its complement, and P_A commute with modular conjugation on A+b. As this conjugation is unitary in the weighted Hilbert inner product (reference τ_A⊗τ_b⊗T_old), eigenvectors of distinct characters orthogonal. Therefore J-output contributions from J-input and offblock-input are exactly orthogonal, for arbitrary old matrix coefficients. No assumption about old-bath charge correlations is needed: the conjugation here does not act on old environment.

In the expansion of K, the s² S(X⊗I)S term is constant in A and removed. For J-input, c² X⊗I belongs to commutant A; hence its offblock output is precisely i cs (I−J)[S,(JX)⊗I], since (I−J)P_A=0. Using S=Σ E_ij⊗E_ji and writing Z=JX,
[S,Z⊗I]=Σ [E_ij^A,Z]⊗E_ji^b.
If t_i≠t_j then [E_ij,Z] is offblock A (since Z block diagonal); if t_i=t_j then it is commutant A. Orthogonality of b units yields
||(I−J)[S,Z⊗I]||²=Σ_{t_i≠t_j} t_i ||[E_ij,Z]||²_{τ⊗old}. (5)
For scalar old space and Z in centered commutant this positive quadratic form is strictly positive except at Z=0. Indeed if all cross-block commutators vanish, Z commutes with all matrix units across distinct eigenvalue classes. Since ≥2 classes, for any i,j in same class choose k in another class; E_ik E_kj=E_ij. Thus Z commutes with all matrix units, scalar, and centered scalar zero. Finite-dimensional compact unit sphere gives positive lower constant a_τ. Tensor extension to arbitrary old Hilbert space preserves inequality: choose orthonormal operator basis for old space, expand and apply scalar inequality componentwise (each coefficient Z centered). Moreover if t_min≥ε>0, dimension fixed, the constant a_τ may be chosen uniformly over all nontracial τ: finitely many partitions of indices into eigenvalue classes; for each partition use compact eigenvalue vectors t with t_i≥ε (allow different classes to coincide in closure but use original chosen partition in (5)), centered unit scalar operators with fixed block pattern. Cross-block matrix units depend only on partition and again generate all units. Norm continuous and positive on compact set. Minimum over finite partitions positive. This argument permits eigenvalue gaps arbitrarily small and arbitrary multiplicities.

For offblock input Z=(I−J)X, c² Z remains offblock, s² relocation removed. Hence commutant output J K Z=i cs J(I−P_A)[S,Z⊗I]. Orthogonal projections contract and commutator norm≤2||Z|| because left and right multiplication by S both isometries (unitary commuting with enlarged reference). Thus this squared output≤4s²c² B.

For commutant input, norm of all centered output ≤A by K contraction, and offblock output squared≥a_τ s²c² A by (5), hence its commutant output squared≤A−a_τ s²c² A. Orthogonality of cross-input contributions established earlier then gives
A'−A≤−a_τ s²c² A+4s²c² B. (6)

Define W=V+η A with η=δ²/8 (δ≤1). Combining (4),(6),
W'−W≤−s⁴V−s²c²[η a_τ A+(δ²−4η)B]
≤−s⁴V−δ² s²c² min(a_τ/8,1/2)V.
Because V≤W≤(1+η)V≤(9/8)V, obtain
W'≤[1−b(s⁴+δ² s²c²)]W, (7)
with b>0 (choose ≤1/2) depending only on d and τ_min lower bound; not on old environment, θ or δ. Fixed τ uses same W through all collisions. If τ tracial, set δ=0, η=0 and (7) follows from exact equality (1). Thus (2),(3),(7) give two-sided control with cumulative decay exponents.

## 4. Exact fixed-temperature criteria

At tracial τ, (1),(3) directly give equivalence to P_n→0 if V0>0. For fixed nontracial τ, (2) yields V_n≥L_n V0, so E_n→0 necessitates L_n→0. For sufficiency use both V_n≤V0∏(1−s_j⁴) and W_n≤W0∏(1−κ x_j) from (7), where s⁴+δ²s²c²=x²+δ²x(1−x)≥δ²x and κ=bδ²>0. If L_n→0 yet V_n not→0, possible subsequence has V_n bounded below, forcing Σ x_j bounded by exp bound from W. It also forces each (1−x_j²) uniformly bounded below by V_n/V0, hence max x_j≤1−a with fixed a>0. Then −log(1−x_j)≤C_a x_j, and bounded sums imply L_n bounded below, contradiction. This proves arbitrary triangular arrays as stated, including near-full interactions. For infinite fixed sequence with all x_j<1, product P (or L) zero exactly when corresponding sum diverges: if finite sum, x_j² or x_j→0 and tail −log(1−u)≤2u; converse −log(1−u)≥u. Exact full swap makes product zero and X'=0 directly. For row-constant small θ, standard sin θ~θ. Local system from independent fresh τ obeys actual recursion ρ'=c²ρ+s²τ+i cs[τ,ρ], proven by partial trace of swap expansion. Difference multipliers diagonal c², offdiag c²+i cs(t_i−t_j), absolute square c⁴+c²s² Δ_ij²≤c² and ≥c⁴. Thus for any initial ρ≠τ local convergence to τ equivalent to L→0, even triangular arrays (norm equivalence finite dimension). Tracial local exact ρ_n−τ=L_n(ρ_0−τ). Global criterion at tracial differs.

## 5. Exact high-temperature crossover

For H fixed with distinct energies somewhere, Taylor at β=0 gives t_i=1/d−β(E_i−mean E)/d+O(β²), so for β≠0 small both δ and Δ are proportional to |β| with upper/lower constants depending on H (finite nonzero energy gaps; exact multiplicities same as H for β≠0). β=0 tracial so both gaps defined zero. τ_min uniformly positive. Under weak-angle assumption max_j x_j→0, c²=1−x uniformly close to1. Let R_j=x_j²+β_n² x_j. From (7), for each row W_n≤W0 exp(−c ΣR_j), proving sufficiency (W0 uniformly bounded). Lower (2) gives V_n≥V0∏(1−C R_j) for all sufficiently large rows, with C fixed and C max R_j→0, hence V_n≥V0 exp(−2C ΣR_j). If ΣR fails to diverge, bounded subsequence has V_n≥constant>0, using continuity of V0>0 at τ=I/d and initial state fixed not already tracial product. Trace lower (3) uniform across rows gives failure of factorization. This proves exact iff, and row-small-angle replacement by θ²,θ⁴ follows. The same argument proves δ comparable Δ case under uniform faithful lower bound and V0 nonvanishing; no need for Gibbs if this comparability holds. A bath approaching tracial initial product can make factorization trivially small independent of cumulative strengths, hence our explicit initial nontriviality assumption.

## 6. Exact surviving information when θ² time diverges but θ⁴ time vanishes

At τ=I/d with no reference, define V0=d Trρ²−1>0. Relative global O_n unitarily conjugate O_0⊗I, so ||O_n−I||²_{T_n}=V0. Partition into centered and P_A−I orthogonally; P_A O_n = I⊗d^n D_B, and T_n=I/d^{n+1}. Thus bath relative square deviation exactly
V_B=Tr[τ^{⊗ n}(d^n D_B−I)²]=V0−V_n=(1−P_n)V0. (8)
Relative entropy of bath against τ^{⊗ n} is ≤V_B by log z≤z−1 on each positive eigenvalue z, with z log z interpreted0 at zero. (Actual normalized trace of O_B=1.) The same inequality holds for A and its relative square deviation L_n² V0. Entropy conservation and tracial reference give exact identity
I(A:B_n)=D(ρ||I/d)−D(D_A||I/d)−D(D_B||τ^{⊗ n}), (9)
where D is quantum relative entropy and the first term=log d−Sρ. If L→0 and P→1, both subtracted terms vanish by above square bounds, establishing exact maximal deficit as asserted. If L→0 and P→p>0, (3) gives E_n≥P_n V0/M with M=d||ρ||∞, while local trace error=L_n||ρ−I/d||₁→0. Then ||D_n−D_A⊗D_B||₁≥E_n−||D_A−τ||₁ has positive lower limit; Pinsker (natural logs) I≥(1/2)||D_n−D_A⊗D_B||₁² proves positive liminf. For completeness upper I≤log d−Sρ by (9). At θ_n=n^{-a}, 1/4<a<1/2, L→0 and P→1 since nθ²→∞, nθ⁴→0. At P→0 trace factorization established and fixed-A conditional entropy continuity gives I→0, independent of environment dimension. This companion is restricted to faithful τ for variable temperatures; singular fixed-angle source result remains separate. No physical weak-coupling-limit extrapolation beyond these finite-row exact statements, no claim of external acceptance or novelty certainty.
