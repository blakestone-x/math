# Free-fermion quenches: exact spectral-cut criterion for random-product volume-law saturation, and deterministic double-balance lower bound

Internally audited manuscript. Source Qing–Chen–Zhang, *Entanglement growth and information capacity in a quasiperiodic system with a single-particle mobility edge*, arXiv:2506.18076v2 https://arxiv.org/html/2506.18076v2 (Feb 2026). Main text lines66–80 uses Néel half-filled initial state and numerical long-window saturation; Supplement II lines187–193 also averages random half-filled product configurations (uniform sampling is the present theorem's explicit assumption) and studies domain-wall input. Its numerical persistent volume law in the mixed mobility-edge phase and correlation with number of extended eigenmodes motivate the precise conditional structural theorem below. No proof of the actual generalized Aubry–André model's extended eigenfunction spatial balance is claimed; no identification of a numerical saturation window with infinite-time mean without additional uniform time estimates, no SIC claim, no interacting many-body statement, no hardware.

Prior: standard Slater determinant correlation matrix entropy formula (e.g. Peschel 2003 and Peschel–Eisler 2009), relation of entropy to particle-number cumulants including Klich 2006, Klich–Levitov 2009, and disordered fermion relation in Annals of Physics 2017, are classical. PRB93,184204 (2016) establishes numerical/eigenstate volume law in noninteracting mobility-edge regimes, not the present time-averaged random site-product structural criterion. Nature Communications15,1775 (2024), mesoscopic entanglement fluctuations after free quantum quenches, relevant long-time fluctuation prior. No identity below should be claimed first without direct prior review; conventional exact aliases did not return the full cut-mass iff framework or deterministic double-balance statement. Direct repository source-ID query 2506.18076 returned empty. Direct specialty WRS and Diderot searches found no exact matching theorem; priority remains provisional. Elementary fixed-size sampling and matrix spectral rank inequalities are explicitly credited as standard.

## 1. Theorem (finite, exact assumptions)

Let H be any Hermitian L×L single-particle Hamiltonian on a site basis, with distinct eigenvalues E_α and orthonormal eigenvectors ψ_α, α=1,...,L. Assume ordered nonzero eigenvalue gaps are distinct: E_α−E_β=E_γ−E_δ≠0 implies (α,β)=(γ,δ). Let P_A be the coordinate projection on any site subset A, P_B=I−P_A. Let P_I project on a fixed occupied site subset I of size N, giving an initially unentangled fermionic Slater determinant. Write
 U(t)=e^{−itH}, C(t)=U(t)P_I U(t)^*, C_A=P_A C P_A restricted to A,
 a_α=||P_A ψ_α||², b_α=||P_I ψ_α||²,
 m_α=min(a_α,1−a_α), B_L=Σ_α a_α(1−a_α).
Entropy S(t)=Tr h(C_A(t)), h(x)=−x log x−(1−x)log(1−x).
All time averaging bars below mean Cesàro lim_{T→∞}(1/T)∫_0^T; for finite H these continuous matrix-entry functions have means as justified below.

For EVERY deterministic I,
 overline S_I ≥ (at least) Σ_α m_α b_α(1−b_α).                (1)
More precisely the time-averaged number variance is at least one half that sum. Therefore if a positive proportion of eigenmodes are each uniformly balanced both across physical cut A and across occupied-versus-unoccupied initial sites I, the time-averaged entropy obeys a volume law.

For I chosen uniformly among all N-subsets, κ_L=N(L−N)/(L(L−1)), 0<N<L, L≥2,
 2κ_L B_L²/L ≤ E_I overline S_I ≤ C [2κ_L |A| B_L]^{1/2},       (2)
where C an absolute finite entropy inequality constant. In fact the lower holds with B_L²/L replaced by Σ_α [a_α(1−a_α)]². If N/L bounded away from0,1 and |A| comparable to L, this completely characterizes extensive time-averaged entropy (in mean over random product states) by extensive eigenfunction cross-cut weight B_L: mean entropy Θ(L) iff B_L=Θ(L); mean entropy=o(L) iff B_L=o(L). These equivalences also hold for statements of uniformly positive eventual lower bound or subsequential limit zero along the same sequence. No assertion that entropy per volume has an exact limit or is determined solely by B_L.

Furthermore concentration over uniformly chosen fixed-size I:
 P_I(|overline S_I−E_I overline S_I|≥u) ≤ 2 exp(−u²/[32 N(log 2)²]).
Thus in extensive phase a random product state has time-averaged entropy Θ(L) with probability tending to1 exponentially fast in L; in subextensive phase its entropy/L tends to0 in probability. On any simultaneous realization sequence with summable bounds, e.g. all increasing integer L and uniform density, Borel–Cantelli gives almost sure analogues for fixed positive linear lower bounds or o(L) upper. This is concentration of time averages over initial occupation randomness, not instantaneous entropy concentration in time.

For a 1D chain cut into contiguous left and right halves, suppose all but K_L eigenfunctions are uniformly exponentially localized at site centers, in the sense |ψα(i)|≤C0 exp(−c0|i−xα|) with constants independent of L, α. Then for EVERY initial site product state and ALL times,
 S_I(t)≤C'(K_L+1).                                                (3)
This uses no gap hypothesis. Combined with (1) or (2), a mixed spectrum with K_L balanced modes and uniformly localized remainder yields matching order Θ(K_L) saturation for random products, and deterministic double-balanced products, in regimes where K_L tends to infinity. No statement at a mobility edge where localization length diverges and uniform constants fail.

## 2. Basics and time average

C is an orthogonal projection; block relation C_A²+C_AB C_BA=C_A implies number variance
 V_I(t)=Tr C_A(1−C_A)=||C_AB||_HS²,
 C_AB=P_A C P_B.
For Slater determinants the reduced state eigenmode factorization gives the entropy formula stated above. For x∈[0,1], h(x)≥−log(x²+(1−x)²)≥2x(1−x): first inequality is Shannon≥Rényi2 (Jensen for log), second is −log(1−y)≥y. Also h(x)≤C sqrt(x(1−x)) for some absolute constant C, since the ratio extends continuously with zero limits at 0,1. Hence
 2V_I(t)≤S_I(t)≤C sqrt(|A| V_I(t)),
 and S_I(t)≤C ||C_AB||_1,
where the latter follows from singular values of C_AB being sqrt(λ(1−λ)), λ eigenvalues of C_A (including zero padding), using block identity. Time averaging and Jensen apply; entropy bounded by |A| log2 and all functions considered have time means: continuous functions of finitely many phases e^{−itE_α}; restrict to compact closure of one-parameter phase subgroup, approximate continuous functions by finite Fourier polynomials (Stone–Weierstrass), whose time means exist termwise. For variance exact spectral averaging is finite algebra.

## 3. Deterministic double balance: direct nonresonant calculation

In eigenbasis set M_{αβ}=⟨ψα,P_I ψβ⟩, Hermitian projection M, diagonal bα. Then
 C_AB(t)=Σ_{αβ} e^{−it(Eα−Eβ)} M_{αβ}|P_A ψα⟩⟨P_B ψβ|.
By the nonzero gap condition, its squared HS norm time-averages into the zero gap block plus individual nonzero gap squared norms:
 overline V_I = ||P_A (Σα bα |ψα⟩⟨ψα|) P_B||_HS²
                +Σ_{α≠β}|Mαβ|² aα(1−aβ).                        (4)
Every term is nonnegative. Group ordered offdiagonal terms into unordered pairs; weight
 aα(1−aβ)+aβ(1−aα)=aα+(1−2aα)aβ ≥ mα
(by minimizing the affine function over aβ∈[0,1]); likewise ≥mβ, thus ≥(mα+mβ)/2. This yields
 overline V_I≥1/2 Σα mα Σβ≠α |Mαβ|²
             =1/2 Σα mα bα(1−bα),
since M²=M. Multiply by entropy lower factor2 to obtain (1). If E is any set of modes where a∈[δ,1−δ] and b∈[δ',1−δ'], lower is δ δ'(1−δ') |E|. This is a true deterministic result for any I, including source's Néel or domain wall if their respective spectral overlaps are verified.

For the domain-wall state aligned with A (I=A), bα=aα exactly, so (1) alone proves volume-law time average whenever B_L extensive, with no randomness or additional overlap assumption: mα≥aα(1−aα) gives overline S≥Σ[aα(1−aα)]²≥B_L²/L. For the Néel state bα balance must be established separately, not inferred from cut balance. The source uses domain wall as Supplement II example, making this deterministic instance directly relevant.

## 4. Fixed-size initial random occupation: exact formula and iff criterion

For uniform N-subset indicators η_x, Eη=N/L, Eη_xη_y=N(N−1)/(L(L−1)) for x≠y. With wαx=|ψα(x)|², bα=Σx η_x wαx, use Σ w=1 to calculate
 E[bα(1−bα)] = κ_L(1−IPRα),       IPRα=Σ_x wαx².
For any eigenvector cut masses a,1−a, IPR≤a²+(1−a)² by summing squares separately. Thus E b(1−b)≥2κ_L a(1−a). Equation (1) gives
 E overline S≥2κ_L Σα mα aα(1−aα)≥2κ_L Σα[aα(1−aα)]² ≥2κ_L B_L²/L.
This proves lower (2) with no IPR hypothesis. Number of cut-balanced modes is a useful sufficient condition but not required for formulation.

For upper use exact all-time random product identity. For i∈A,j∈B,
 C_{ij}(t)=Σ_x η_x U_{ix} overline(U_{jx}).
Rows orthogonal, so Σ_x U_{ix} overline(U_{jx})=0, giving
 E|C_{ij}|²=κ_L Σ_x |U_{ix}|² |U_{jx}|².
Sum i,j and write p_x(t)=||P_A U(t)e_x||² to obtain
 E V_I(t)=κ_L Σ_x p_x(t)(1−p_x(t)).
For x∈A, p(1−p)≤1−p; for x∈B it is ≤p. Summing gives ≤κ_L[||P_B U P_A||_HS²+||P_A U P_B||_HS²]=2κ_L||P_A U P_B||_HS². The equality of the two norms follows from unitarity: both equal |A|−||P_A U P_A||_HS². Simple eigenvalues already imply the mean of this last norm² equals Σα||P_A ψα||²||P_B ψα||²=B_L. Thus E overline V≤2κ_L B_L. Entropy upper and Jensen give upper (2). The lower needs nonzero gap assumption, upper only simple eigenvalues. With κ bounded below (density), B_L≤L/4 and |A|≤L, (2) proves the precise converse implications and the if-and-only-if extensive/subextensive phases. For domain-wall I=A, a parallel upper is available directly: E unnecessary, V(t)=Tr X(1−X) with X=C_A(t) and initial occupied cut. V≤Tr(1−X)=|A|−||P_A U P_A||²=||P_A U P_B||², so overline S≤C sqrt(|A| B_L). Combined with Section3, the same volume/subvolume iff holds deterministically for domain wall, with any cut subset as initial I=A (density automatically balanced when cut is macroscopic).

## 5. Typical initial occupations

If N-subsets I,I' differ by one selected/unselected swap, P_I−P_I' rank≤2. Unitary conjugation and compression preserve rank bound. For two Hermitian matrices with spectrum [0,1] differing by rank≤r, their eigenvalue counting functions differ pointwise by≤r by min-max interlacing. Thus traces of h differ by≤r TV(h), integrating eigenvalue counts against h's finite signed derivative measure, or via ordinary bounded-variation integration by parts. h rises from0 to log2 and falls to0, TV=2log2. Hence |S_I(t)−S_I'(t)|≤4log2 uniformly t, and the same for time averages.

Reveal a uniform ordered sample without replacement of length N, with I its unordered set. For each exposure step, two possible next labels can be coupled by swapping those labels in the remaining random ordered suffix, leaving previously revealed labels fixed. The resulting final subsets either coincide or differ by one swap. Thus the conditional expectation of overline S at each next label lies in interval of length≤4log2, so martingale increments bounded in absolute value by4log2. Azuma–Hoeffding yields stated bound (sum N increments squared=16N(log2)²). Uniform positive mean per L gives exponential lower probability via u a fixed fraction of L; if mean/L→0, for any fixed ε>0 the upper-tail event eventually deviates by ≥ε L/2 and is exponentially small. This is dimensionally correct since N≤L. The deterministic bound on entropy also gives mean⇔typical extensive/subvolume equivalence at this level.

## 6. Uniform localized remainder, all-time upper

Let E denote K extended/unclassified eigenmodes and J its complement, satisfying localization bound. For each center x, by choosing fixed radius R0 depending only C0,c0, any mode centered there has at least half its norm mass in interval |i−x|≤R0. Orthogonality gives Σα ||P_interval ψα||²≤2R0+1, so at most 2(2R0+1) modes may share center x. (Centers can be taken integer sites as assumed.) Therefore localized propagator
 U_J(t)=Σα∈J e^{−itEα}|ψα⟩⟨ψα|
has uniformly in t matrix-element bound |U_J(i,j)|≤C1 e^{−c1|i−j|}: sum over integer centers of exp(−c0(|i−x|+|j−x|)), bounded by constant (1+|i−j|) exp(−c0|i−j|), absorb polynomial by halving exponent. With diagonal projector P_I, same convolution bound for |(U_J P_I U_J^*)_{ij}|≤C2 e^{−c2|i−j|}, uniformly all I,t.

Write U=U_J+U_E, rank U_E=K, operator norms ≤1. Decompose
 C−U_J P_I U_J^* = U_E P_I U^* + U_J P_I U_E^*.
Each term rank≤K, norm≤1, hence trace norm≤K, sum ≤2K. Coordinate compression P_A·P_B contracts trace norm. Across contiguous left/right cut, localized cross matrix trace norm is at most entrywise ℓ1 sum (sum of rank-one matrix units), at most C2Σ_{i≤cut<j}e^{−c2(j−i)}≤C3 independent of cut and L (number pairs at each gap≤gap). Thus ||C_AB||_1≤2K+C3. Entropy trace-norm upper Section2 gives (3). No purity mistakenly attributed to localized component alone; purity only for full covariance. Combined lower and upper: if all K modes balanced across cut, random initial states have mean time average ≥κ c(δ)K; domain wall or deterministic double-balanced states similarly. Concentration proves probability bounds for extensive K; for sublinear K it does not automatically establish relative concentration unless K≫√L. No unsupported tiny-mode claim.

## 7. Generic gap condition for actual GAA form, not actual balance

Source H(λ)=fixed nonzero nearest-neighbor open-chain hopping plus diagonal λv_i(a), v_i(a)=2 cos(2π b i)/(1−a cos(2π b i)), i=1,...,L, φ=0, b=(√5−1)/2. For every fixed algebraic a∈(−1,1) (including source a=0.3 as exact rational), the nonzero gaps of H(λ) are distinct for all λ outside a countable set, simultaneously all finite L. Proof:

Set z=e^{2π i b}; Gelfond–Schneider theorem gives z transcendental, since it is a value of (−1)^{2b} with algebraic base not0,1 and irrational algebraic exponent 2b. The v_i are rational functions of z over algebraic coefficient field. For a≠0, as the formal variable Z→∞,
 v_i(Z)=−2/a−4/a² Z^{−i}+O(Z^{−2i}).
Thus v_i−v_j for i≠j is nonzero and its leading inverse-power index is min(i,j), with sign determining whether that minimum is i or j. If two directed gaps were identical rational functions, smallest index and sign coincide, and canceling the common term leaves equality of the other v functions; distinct leading indices show equality only for same ordered pair. For a=0, v_i=Z^i+Z^{−i}, analogous largest-power comparison fixes bigger index/sign and then the other. Therefore all v_i values and all directed gaps distinct at transcendental z: any nonzero rational function with algebraic coefficients cannot vanish at a transcendental number where denominator defined. Real cos and |a|<1 ensure denominators nonzero.

A finite irreducible Hermitian Jacobi matrix with nonzero off-diagonal has simple spectrum for every real λ (eigenvector determined recursively by first component, which cannot be zero). Its ordered eigenvalues are real-analytic locally by simple analytic perturbation of characteristic polynomial, and globally analytic on R by no crossings. As λ→+∞, Weyl's bound gives Eα(λ)=λ v_(α)+O(1), sorted v. For distinct ordered pairs of indices the gap difference analytic function cannot vanish identically, as asymptotic slopes are distinct. Its zeros are isolated hence countable; union over finitely many pairs per dimension and countably many dimensions remains countable. This does not guarantee any particular numeric simulated λ lies outside exceptional set, nor does gap nonresonance imply delocalization, nor prove uniform dephasing time. For source periodic boundary rational approximants this particular open-chain argument not claimed.

## 8. Exact scope and priority

Main structural theorem is the volume/subvolume iff criterion based on B_L, for random fixed-density product states and the aligned domain wall under simple gap hypotheses, plus deterministic double balance and all-time localized remainder bound. It isolates a necessary/sufficient spectral-cut quantity rather than “extended fraction” defined only by IPR; extended vectors can fail cut balance in arbitrary H. The actual source GAA balance and localized complement uniformity, especially near critical energy, require separate spectral results and are not proven here. The generic gap lemma is only another checked hypothesis. All asymptotic orders refer to L→∞ *after* time mean at each L. No proof of universal entropy density, SIC, continuum dynamics, interacting mobility edge or actual hardware. Conventional and direct specialty searches found no exact matching claim, historical priority provisional. Two independent internal mathematical/source audits passed.