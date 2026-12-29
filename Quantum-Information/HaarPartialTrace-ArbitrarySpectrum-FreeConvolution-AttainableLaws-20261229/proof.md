# Universal arbitrary-spectrum Haar partial-trace deterministic equivalent and exact free Lévy variance-profile classification

Private candidate, 29 Dec 2026. Broad sequel to audited Pawela–Puchała–Życzkowski Haar quantum channel all-rank moment proof, but applies to an arbitrary deterministic Hermitian spectrum with only bounded normalized second moment, not just projections or bounded spectra. Source arXiv2612.38953v1 §VI asks general channel measures; current arbitrary-spectrum theorem also connects classical block-modified matrices. Fixed-M free compression and matrix diagrams are prior (Collins–Nechita, *Gaussianization and eigenvalue statistics for random quantum channels III*, Ann Appl Probab 21 (2011), DOI10.1214/10-AAP722 p24; Arizmendi–Nechita–Vargas arXiv1508.05732v1 broader fixed-block framework); classical infinitesimal array/free equivalence Bercovici–Wang, *The asymptotic behavior of free additive convolution*, Operators and Matrices 2 (2008), 115–124, Theorem 3.3, primary https://files.ele-math.com/articles/oam-02-06.pdf; earlier Chistyakov–Götze and Bercovici–Pata credited. This is a new uniform **changing block-size** deterministic equivalent with uncontrolled spectra, via rank truncation; free Lévy law theorem itself not new. Exact external prior gate requested, two cold audits pending. No public edits.

## Statement

For integer d≥2,M≥1,N=dM, let D be any deterministic N×N Hermitian matrix satisfying tr_N D=0 and tr_N D²≤1, and U Haar U(N). Define Y=Tr_M(UDU*) on C^d, partial trace unnormalized, and μ_D its scalar empirical input spectrum. Write L(μ,ν) for the Lévy metric on real probability laws (metrizes weak convergence, ≤1). Define

ν_{M,D} = Dil_{1/M}( μ_D^{⊞ M²} ),

i.e. the law of M^-1 times a sum of M² freely independent scalar selfadjoints of distribution μ_D (each bounded for each fixed finite matrix D, but no uniform bound required).

**Theorem A (uniform weak deterministic equivalent).** As d→∞,

sup_{M≥1,D satisfying conditions} E L(μ_Y,ν_{M,D}) → 0.

In particular, for every triangular sequence, the Lévy distance tends to zero in probability, regardless of M growth or D spectrum. Along any sequence with Σ d^-2<∞ it tends to zero almost surely, under any coupling of Haar matrices across sizes.

More quantitatively, if ||D||op≤RM for a fixed R, all fixed products of normalized traces have all-order d^-2 expansion as in the rank-projection companion with m_τ(D) replaced by the product of scalar empirical moments of D, and
E|tr_d Y^k−m_k(ν_{M,D})|² ≤ C_{k,R} d^-2,
uniform in M and D. No claim of a uniform weak-convergence rate without additional assumptions.

**Theorem B (exact all-limit law criterion when M→∞).** Assume d→∞ and M→∞ along a sequence. Define a finite nonnegative measure ρ_d on R by

∫ f(t) dρ_d(t)=tr_N [ D² f(D/M) ]
 = ∫ x² f(x/M) μ_D(dx).

It has total mass ≤1. Then the empirical law μ_Y converges weakly in probability to a deterministic law if and only if ρ_d converges vaguely on R (testing C_c, equivalently C_0 by bounded total mass) to a finite measure ρ. In that case μ_Y converges to the freely infinitely divisible law Λ_ρ with Voiculescu transform

φ_{Λ_ρ}(z)=∫_R (z−t)^-1 dρ(t),    Im z>0.                    (A)

The same law convergence holds in expectation and almost surely along Σd^-2<∞. All subsequential limiting laws are characterized by vague subsequential limits of ρ_d, allowing missing mass to escape to ±∞. This is an exact criterion, not claim of all free laws realizable for each imposed M/d sequence.

In particular if tr_N D²=1 (or →1), the limit is the variance-one centered semicircle iff for every ε>0,

tr_N(D² 1_{|D|>ε M})→0.

This is the exact Lindeberg condition in matrix eigenvalue coordinates. More generally semicircle variance v∈[0,1] (δ0 for v=0) iff ρ_d vaguely→vδ0, which permits variance loss. If M/d→∞ then ||D||/M≤√(d/M)→0, so any variance limit v gives semicircle variance v automatically; no need to assume M merely large in absolute terms.

## 1. Uniform bounded-relative-spectrum moments

We reproduce the dimension-bound argument to make Theorem A self-contained. For t fixed normalized trace powers k_i total k≥2, γ∈S_k with t cycles of these lengths, m_τ(D)=∏_{C cycles τ} tr_N D^{|C|}. Diagonalize D by unitary invariance. Standard exact unitary Weingarten formula gives (N≥k):

E ∏tr_d Y^{k_i}=Σ_{σ,τ} d^{c(γσ)−t} M^{cσ} N^{cτ} m_τ(D) Wg_N(σ^-1τ).   (1)

Proof: row pairings σ impose d-index loops i_j=i_{γσ(j)}, environment loops a_j=a_{σ(j)}; column loops τ give trace factors of D; normalize d^-t. Since tr D=0, only τ with no fixed points survive.

For k fixed, Wg_N(π)=N^-k−|π| Σ_{g≥0}w_g(π)N^-2g, with absolutely convergent expansion for N sufficiently large depending only k and uniform remainder O_{k,L}(N^-2(L+1)) after factoring prefactor and truncation at g=L. Elementary Gram Neumann inverse: G(σ,τ)=N^{c(σ^-1τ)}=N^k(I+Q), off-diagonal Q=N^-|σ^-1τ|. Terms indexed by tuples of nonidentity permutations with ordered product π; their total transposition length |π|+2g by triangle/parity, signed weight (−1)^tuple length. Number tuples of total length s at most (2k!)^s, hence convergence and remainder. Leading w0(π) Möbius function in absolute order as minimum-length tuple prefixes correspond to strict chains from identity to π. Inversion preserves w0, and translation identifies absolute intervals.

Let T=|σ^-1τ|+|τ|, A_0=c(γσ)−t−T, B_0=cσ−T. Triangle inequalities A_0≤0, B_0≤k−2|τ|; parity A_0 even, write A_0=−2h. For τ no fixed points e=k/2−cτ≥0. Under tr D²≤1 and ||D||≤RM,

|tr D^b|≤(RM)^{b−2} tr D²≤(RM)^{b−2} for b≥2,
|m_τ(D)|≤(RM)^{2e}.

Thus M^{B_0}|m_τ(D)|≤max(1,R)^{2e}, since B_0≤−2e. This is uniformly bounded in M,D. Expanding (1) gives finite coefficients
C_j=Σ_{σ,τ:τ derangement,h≤j} w_{j−h}(σ^-1τ) M^{B_0−2(j−h)}m_τ(D).
All fixed coefficients bounded C_{k,j,R}; remainder O_{k,L,R}(d^-2(L+1)) uniformly. Cases trace degree1 identically zero.

h=0 iff τ≤σ≤γ^-1 in absolute order; then B_0=2cσ−k. Classical geodesic to noncrossing partition correspondence within each γ cycle, plus w0 interval Möbius, gives leading product of moments of free law with cumulants M^{2-b} κ_b(μ_D). Explicitly sum τ≤σ of Möbius(τ,σ)m_τ equals product of κ_|C|(μ_D) over blocks of σ, multiply M^{2cσ−k}, then sum σ over independent trace cycles. Exactly ν_{M,D} since M² free summands scaled by M. This is standard free compression/no fixed M novelty. Apply one and two traces and subtract to get E|tr Y^k−m_k(ν)|²≤C_{k,R}d^-2, since leading moments uniformly bounded at fixed order. The exact k=2 covariance also gives Etr Y² = (M²(d²−1)/(M²d²−1)) tr D²≤1, though weak truncation proof below does not require this identity.

## 2. Uniform compactness of bounded-relative-spectrum comparators

If tr D²≤1 and ||D||≤RM, for each b≥2 the free cumulant expression via NC Möbius inversion has no singleton nonzero terms (centered D). A partition with c≥1 blocks has product of scalar moments bounded by (RM)^{b−2c}; to cover RM<1 replace by max(1,R)M. The absolute coefficients of NC Möbius are bounded by 4^b (products of Catalan numbers; classical formula) and number NC partitions ≤4^b. Hence
|κ_b(μ_D)| ≤16^b [max(1,R) M]^{b−2}.
After multiplication by M^{2−b}, |κ_b(ν)|≤16^b max(1,R)^{b−2} uniformly in M,D. κ1=0. Summing NC moment formula gives |m_b(ν)|≤C_R^b uniformly in b (choose C_R sufficiently large e.g. 128 max(1,R)). Thus ν supported in common compact interval [−C_R,C_R], since even moments bound mass outside any larger radius by vanishing geometric ratio. The comparator law is well-defined in a tracial free product of finitely many copies of the scalar probability space of μ_D.

Fix R. For any sequence d→∞,M,D with ||D||≤RM, comparator laws have weakly convergent further subsequences by compact support; all moments converge on each such subseq. The L² moment bounds of §1 imply that on a further subsubsequence all fixed empirical moments converge almost surely to those comparator limit moments: choose indices with Σd^-2<∞ and apply Markov/Borel–Cantelli/countability. The usual deterministic moment method (second moment tightness plus higher even moment bounds for uniform integrability, unique compactly supported limiting law) gives weak convergence of μ_Y pathwise along that further subsubsequence. Hence Lévy distance between μ_Y and ν_{M,D} tends zero in probability along the original arbitrary sequence (subsequence principle); since ≤1, expectation tends to zero. By contradiction (choose for each failing d admissible M,D whose expected distance bounded away from zero), this convergence is uniform over M,D with bounded relative norm. Along any full sequence with Σd^-2<∞, all fixed moment discrepancies tend zero a.s. by Borel–Cantelli. Pathwise, any comparator subsequence has weakly convergent further subsequence by compact support, and empirical law follows by moments, so full Lévy discrepancy tends to zero a.s. even where comparator has no unique limit. These arguments do not assume ν has a continuous density.

## 3. Rank and mean perturbation bounds for arbitrarily large spectrum

For general D with tr D²≤1, fix R≥1 and set D_tr=D 1_{|D|≤RM}, m=tr_N D_tr, and D_R=D_tr−m I_N. Then
tr D_R=0, tr D_R²≤tr D²≤1, ||D_R||≤RM+|m|≤(R+1)M,
rank(D−D_tr)/N≤1/(R²M²),
|m|=|tr_N D1_{|D|>RM}|≤1/(RM).

For matrices: partial trace of a signed Hermitian matrix of rank s has rank≤Ms, by spectral decomposition into s rank-one signed terms, each partial trace rank≤M. Hence normalized rank discrepancy of Y_D and Y_{D_tr} (same Haar U) is ≤M rank(D−D_tr)/d≤1/R². Standard rank interlacing implies cdf sup discrepancy≤that rank fraction. Also Y_{D_R}=Y_{D_tr}−Mm I_d, a scalar shift ≤1/R. Thus
L(μ_{Y_D}, μ_{Y_{D_R}})≤R^-2+R^-1 deterministically for each U.

For free comparator: realize M² freely independent selfadjoints X_i with law μ_D in a tracial von Neumann algebra with faithful normal state τ (free product construction). Truncate each X_i in its own algebra, X_i^tr=X_i 1_{|X_i|≤RM}; each family X_i^tr remains free, and subtracting m preserves freeness. Let S=M^-1ΣX_i and S_tr=M^-1ΣX_i^tr. Difference is supported on join p=∨_i p_i, p_i=1_{|X_i|>RM}. Indeed p_i supports individual difference and their sum annihilates common kernel, and trace of join ≤Στ p_i≤M²/(R²M²)=1/R² by elementary dimension identity for finite vN projections.

**Rank bound in tracial vN algebra.** For bounded selfadjoint A,B with support projection of A−B of trace≤ε, their scalar spectral cdfs satisfy sup_t|τ(1_{A≤t})−τ(1_{B≤t})|≤ε. Proof: if τ(E)>τ(F)+ε with E=1_{A≤t}, F=1_{B≤t}, the meet E∧(1−F)∧ker(A−B) has strictly positive trace, by τ(P∧Q)≥τ(P)+τ(Q)−1 iterated (finite projection dimension formula). It is a nonzero projection, so choose a nonzero vector in its range in a faithful Hilbert representation. Quadratic form of A there ≤t||v||², that of B strictly >t||v||² since spectral support of B is in (t,∞), yet A−B annihilates it, contradiction. Swap A,B for reverse inequality. No commutativity of spectral projections needed.

Apply this with S,S_tr; furthermore S_R=S_tr−Mm equals free sum of M² independent copies with law D_R scaled 1/M, and shift ≤1/R. Therefore
L(ν_{M,D},ν_{M,D_R})≤R^-2+R^-1.
Combine by triangle:
L(μ_{Y_D},ν_{M,D})≤2(R^-2+R^-1)+L(μ_{Y_{D_R}},ν_{M,D_R}).
Take sup expected over all D,M, then limsup d→∞; bounded-relative case §2 applies to D_R with R+1. Thus limsup≤2(R^-2+R^-1) for every R, proving uniform Theorem A. Along summable d^-2, apply the same bound a.s. simultaneously for integer R≥1 and let R→∞. This is the central new weak deterministic-equivalent result requiring only a second-moment budget, no p>2, no fixed M or rate relation.

## 4. Exact limiting laws and Lindeberg equivalence

Assume M→∞. Let μ_d' be μ_D dilated by 1/M. The comparator is (μ_d')^{⊞ M²}. The identical-row triangular array with M² summands is infinitesimal by Chebyshev, since each has mean zero and variance≤1/M². Its classical convolution counterpart is (μ_d')^{*M²}. Write ρ_d(dx) as in statement, equivalently M² t² μ_d'(dt), mass≤1. For real u define

f_u(t)= (e^{iut}−1−iut)/t²  for t≠0,
f_u(0)=−u²/2.

This is a continuous C_0(R) function, |f_u|≤u²/2 (Taylor remainder via integration, for all real t), and limit zero at both infinities. Mean zero of μ_d' gives
M²(∫ e^{iut} dμ_d'(t)−1)=∫ f_u(t) dρ_d(t).
Moreover |∫ e^{iut} dμ_d'−1|≤u²/(2M²), so complex logarithm near 1 yields
M² log ∫ e^{iut} dμ_d'(t)=∫ f_u dρ_d+O_u(M^-2).
If ρ_d vaguely→ρ, with mass uniformly bounded, C_0 convergence follows by cutoff approximations. Hence classical sum characteristic function converges pointwise to exp∫ f_u dρ, continuous at u=0 from |f_u| bound. Lévy continuity theorem gives classical limit, infinitely divisible with canonical measure σ(dt)=ρ(dt)/(1+t²) and drift γ=−∫t/(1+t²)dρ(t). To verify conventions, Bercovici–Wang (2008), Theorem3.3 and equation(2.1), primary https://files.ele-math.com/articles/oam-02-06.pdf, identify classical exponent iγu+∫(e^{iut}−1−iut/(1+t²))(1+t²)t^-2 dσ(t) with free transform γ+∫(1+tz)/(z−t)dσ(t). Substituting σ,γ and simplifying gives exactly (A); the atom at 0 contributes Gaussian variance in classical and semicircle component in free. The equivalence theorem for infinitesimal arrays applies with no recentering constants (c_n=0); it says classical convergence iff free convergence for the corresponding triplet. So comparator converges to Λ_ρ and Theorem A transfers to empirical μ_Y in probability and a.s summable, also expected empirical measure.

Conversely, if empirical μ_Y converges weakly in probability to a deterministic probability, Theorem A implies its deterministic comparators converge to the same. The family of nonnegative ρ_d with bounded total mass has vague subsequential compactness (compactify R by ±∞ and add missing mass at an endpoint to get probability); every vague cluster ρ gives comparator limit (A). Distinct finite ρ produce distinct Cauchy transforms by uniqueness (Stieltjes inversion), and Voiculescu transform determines law (on its original cone, analytic continuation by identity, free ID main theorem). Hence all vague clusters coincide; full vague convergence follows. This argument also characterizes all subsequential deterministic limiting laws. No need to assert every positive finite ρ arises for each dimensional constraint.

Semicircle variance v has Voiculescu transform v/z; by Stieltjes uniqueness exactly ρ=vδ0. If tr D²→1 and ρ_d vaguely→δ0, their total mass tends1 and for every ε>0 mass outside |t|≤ε tends zero: use a compact continuous cutoff supported within ε and equal1 at zero; its integral→1, and total→1. Conversely if every such tail tends zero and mass→1, bounded continuous test gives convergence to δ0, proving stated Lindeberg iff. If M/d→∞, each spectral |x|²≤N tr D²≤Md, so |x|/M≤√(d/M)→0, hence ρ_d concentrates at0. This proves variance-v limit if tr D²→v.

No claim about actual second moment convergence under merely vague ρ, since mass may escape to infinity despite weak limit. No new proof of free infinite divisibility nor any general local/edge law. Theorem B is the new transfer of the classical free limit criterion to arbitrary Haar partial traces at changing block dimension.

## Scope and priority

The fixed M bounded-spectrum version is classical block modification/free compression, and the free triangular array theorem is classical. Source Pawela et al concerns rank projector spectra, not general arbitrary D. Our potentially distinct contribution is the single uniform weak deterministic equivalent across all M and arbitrary D with only normalized second moment bounded, plus exact variance-profile criterion in large M. Prior lane checking direct external and internal. No public edits.

# Exact attainable variance profiles and free infinitely divisible spectral laws, by environment/output ratio

Private candidate 29 December 2026, companion to audited arbitrary-spectrum Haar partial trace deterministic equivalent `/agent_notes/HaarPartialTrace-ArbitrarySpectrum-UniformFreeConvolution-DeterministicEquivalent-ExactVarianceProfile-Lindeberg-20261229.md` 16398B. Depends on its two theorems: (A) uniform weak equivalence to M^-1 free sum of M² copies of empirical input spectrum; (B) for M→∞, exact vague variance-profile convergence iff deterministic weak limit, whose free Voiculescu transform is φ(z)=∫ρ(dt)/(z−t). This companion classifies precisely WHICH free laws are attainable under each aspect ratio, not merely the transfer criterion. Source Pawela–Puchała–Życzkowski arXiv2612.38953v1 is rank-projection setting; classical fixed-block/free array theories credited in base. Direct external gate pending for new aspect classification. No public edits.

## Statement

Fix arbitrary deterministic integer sequences d→∞, M→∞ and suppose c_d=M/d→λ∈[0,∞]. Set N=Md. For each d choose a deterministic Hermitian D of size N with tr_N D=0, tr_N D²≤1. Denote eigenvalues x_i, scaled values t_i=x_i/M, and variance profile
ρ_d=c_d Σ_{i=1}^N t_i² δ_{t_i}.
Then base Theorem B states that vague ρ_d→ρ iff empirical law of Y=Tr_M(UDU*) converges weakly in probability to Λ_ρ with φ_{Λρ}(z)=∫ ρ(dt)/(z−t). We classify all attainable ρ (for the FIXED given d,M sequences with this aspect limit):

(i) λ=0: every finite nonnegative measure ρ on R of mass≤1.

(ii) 0<λ<∞: exactly
ρ = v δ0 + λ Σ_j s_j² δ_{s_j},
where v≥0, (s_j) is a finite or countable multiset of nonzero real numbers with Σ_j s_j²<∞, and v+λΣ_j s_j²≤1. Multiplicity is essential: each individual nonzero jump of size s has profile mass an integer multiple of λ s². There can be infinitely many nonzero jumps only accumulating at0. This profile class is equivalently the freely infinitely divisible laws whose Voiculescu transform is
φ(z)=v/z + λ Σ_j s_j²/(z−s_j)
(absolutely convergent for Im z>0); a semicircle component plus a possibly countable family of centered free-Poisson jumps, each of intensity λ, with summable variances. This interpretation follows directly from scalar transform of a centered free-Poisson variable λ of jump magnitude s, no new free-Poisson fact.

(iii) λ=∞: exactly vδ0, 0≤v≤1, hence only centered semicircle laws (δ0 at v=0).

All limits attainable by diagonal real D, no extra constraints. If impose strict tr_N D²=1 at every d, then in cases (ii) and (iii) replace total mass≤1 by total mass=1 (no variance escape). In case (i), still every measure mass≤1 attainable **even with exact variance1**, the missing variance escaping to scaled infinity. If original sequences do not have aspect limit, apply classification along further aspect-convergent subsequences.

## 1. Two elementary stability facts for input preparation

Let D0 have diagonal x_i, bounded normalized second moment, m=tr D0. Center D1=D0−mI. If m→0 and M→∞, the vague variance profiles of D0 and D1 differ by a measure tending vaguely to zero. For f∈C_c(R), uniformly continuous and bounded,
|tr [D1²f(D1/M)−D0²f(D0/M)]|
≤ ||f||∞(2|m| tr|D0|+m²)
 + tr D0² sup_t |f(t−m/M)−f(t)|→0.
By Cauchy tr|D0|≤(tr D0²)^1/2. This also applies to bounded continuous f uniformly continuous on R, but C_c suffices. Next if α_d→1 positive and D2=α_d D1, their vague profiles agree asymptotically: weighted difference factor α_d²−1 vanishes, and sup_t |f(α_dt)−f(t)|→0 for any f∈C_c because points with either argument in support stay in one fixed compact interval for α near1. Thus center and small rescale can enforce exact hypotheses without changing limit.

In constructions it is convenient to first choose D0 with m→0 and tr D0²→h≤1. Then tr D1²→h. Set α=min(1,(tr D1²)^-1/2) whenever variance nonzero, α=1 if zero, giving exact tr D2²≤1 and α→1 (for h<1 eventually α=1, for h=1 continuity). If h=1 and exact variance1 desired, choose α=(tr D1²)^-1/2 eventually, positive and →1. For finitely many initial d arbitrary admissible D with required second moment can be chosen, no effect.

## 2. Necessity for positive finite aspect

Suppose c_d→λ∈(0,∞). Total mass ρ_d≤1 implies |t_i|≤1/√c_d, so all profiles supported in one compact interval eventually. Consequently vague convergence implies convergence of total masses (choose continuous compact cutoff equal one on interval). In particular if exact variance1, total limiting mass1.

For every fixed ε>0, the number of indices with |t_i|≥ε is at most (c_d ε²)^-1, uniformly bounded. To make the limit atomic form rigorous, sort the t_i in decreasing order of absolute magnitude (break ties arbitrarily) and append zeros for i>N. For each fixed position j the corresponding sequence is bounded; take a diagonal subsequence with each position converging to s_j. The absolute ordering implies |s_j| nonincreasing. For each J, λ Σ_{j≤J} s_j² = lim c_d Σ_{j≤J}t_{(j)}²≤1, so Σ s_j²≤1/λ and s_j→0 if infinitely many. On any test f compactly supported away from 0, only uniformly bounded number of indices contribute, hence along this diagonal subsequence
∫f dρ_d→λ Σ_j s_j² f(s_j).
If ρ_d already converges vaguely, the restriction of its limit off0 must equal this sum. Remaining mass v=ρ({0}) is nonnegative. Discard zero s_j; exact multiset form follows. No loss of mass at infinity because supports bounded. This proves necessity, including integer multiplicity at any fixed nonzero s.

For λ=∞, the support bound |t_i|≤c_d^-1/2 tends zero, so every vague limit vδ0, and exact variance1 forces v=1. For λ=0, only obvious mass bound ρ(R)≤1 from vague limit of nonnegative bounded measures, no further necessity.

## 3. Sufficiency for positive finite aspect

Take prescribed v≥0 and nonzero multiset (s_j) with finite squared sum as in (ii). Enumerate it, finite empty list allowed. For each d include the first k_d values (up to length if finite) as spikes x_i=M s_i, with k_d→∞ in infinite case and k_d≤d; in finite case include all eventually. Fill the remaining N−k_d coordinates by equal numbers (up to one leftover zero) of +√v and −√v. If v=0 all fillers zero.

Then k_d/N≤1/M→0. Raw variance
tr D0² = c_d Σ_{j≤k_d}s_j² + v·(2 floor((N−k_d)/2)/N) → λ Σ_j s_j²+v=h≤1.
Raw mean from spikes is d^-1 Σ_{j≤k_d}s_j, bounded in absolute value by d^-1√k_d (Σ s_j²)^1/2→0. Filler mean exactly zero. For f∈C_c, spike profile ∑ c_d s_j² f(s_j)→λ∑ s_j² f(s_j) by bounded convergence of summable series, fitter profile→v f(0) because ±√v/M→0 and their total weight→v. Thus raw profile converges weakly (support eventually uniformly bounded) to target ρ. Apply §1 center and rescale. If h=1 exact variance1 is possible; for h<1 impossible under exact variance1 by necessity. The construction works for every fixed dimensional sequence with c_d→λ, not merely choosing dimensions to fit spike weights.

For λ=∞ any vδ0 realized by balanced ±√v fillers, with a possible zero odd coordinate, centering automatic and raw variance≤v. If exact variance1 v=1, scale by factor→1 to attain it. No spikes needed.

## 4. Sufficiency for zero aspect

Assume c_d→0, M→∞. First fix a finite atomic target profile
ρ^{(K)}=v δ0 + Σ_{j=1}^K b_j δ_{s_j},
where b_j≥0, s_j distinct nonzero reals, total h=v+Σ b_j≤1. For each j put n_j= floor(b_j/(c_d s_j²)) copies of the spike x=M s_j. For fixed finite target,
Σ n_j=O_K(c_d^-1),   Σ n_j/N=O_K(1/M²)→0
because c_d N=M². Thus enough coordinates eventually. Filler remaining coordinates balanced ±√v with at most one zero; their variance weight→v. Spike weight c_d n_j s_j²→b_j. Raw mean magnitude ≤d^-1 Σ n_j|s_j|=O_K(1/M)→0 since c_d d=M. Therefore raw variance→h, raw profile converges weakly to ρ^{(K)}. Center/rescale §1 gives valid D.

For an arbitrary finite ρ of mass≤1, choose finite positive atomic measures ρ^{(K)} of same total mass h that converge weakly to ρ; e.g. restrict compact interval increasingly, approximate by finite bins and allocate omitted tail mass at zero. Such approximation is possible for any finite Borel measure on R, including h=0. For each finite target choose thresholds in d large enough that all preceding raw variance, mean, space-fraction and metric approximation errors below 1/K (use normalized bounded-Lipschitz metric for finite measures of converging total mass). Select K=K(d)→∞ sufficiently slowly so all these estimates hold along the given sequence. Then raw profile converges weakly to ρ with variance→h and mean→0, and center/rescale preserves vague limit. If desired one may arrange the fraction of occupied spike slots→0 independently by including the space-fraction bound in diagonal thresholds. This proves full attainability for variance≤1.

### Exact variance-one even when limiting profile has mass less than one

For λ=0 there is room for escaping profile mass. Let h=ρ(R)≤1, t_d=c_d^-1/4→∞. In addition to the preceding spikes and fillers, reserve an equal number
n_esc = floor((1−h)/(2 c_d t_d²))
of spikes x=+M t_d and x=−M t_d. They have exact cancelling mean and total variance weight 2 c_d n_esc t_d²→1−h since c_d t_d²=√c_d→0. Their coordinate fraction is O(c_d^-1/2/N)=O(1/(M^{3/2}√d))→0. Therefore there remain enough filler slots when combined with slowly diagonal finite targets, and filler variance still asymptotically v. Their profile places the missing mass at ±t_d→±∞, invisible to each compactly supported test. Total raw variance→1. At the diagonal selection stage ensure mean from finite target spikes→0 and their profile/variance approximations; added escape spikes do not affect mean and remove only vanishing fraction of filler slots. Thus raw profile converges vaguely to target ρ, total second moment→1. Center then divide by exact positive standard deviation as in §1, resulting in tr D²=1 at every sufficiently large d and same vague limit. Small rescale cannot return escaping t_d to bounded range since α→1. This proves exact variance-one attainment of every ρ mass≤1 under zero aspect.

## 5. Interpretation and scope

By base Theorem B every constructed profile gives corresponding empirical law in probability (a.s along summable sequence). In λ=0 case all centered free infinitely divisible laws with variance budget≤1 represented by finite positive variance-profile measure ρ; formula φ=∫ρ/(z−t) is the classical finite-variance centered free Lévy representation (one-to-one). For this packet defining laws by transform suffices; no need to classify external free-law parametrizations. In λ finite, the rank discretization of input matrix gives quantized positive jump intensities λ times integer multiplicity. Centered free Poisson with intensity λ and jump s has R/Voiculescu transform λs²/(z−s) (subtract mean λs), while semicircle variance v contributes v/z. Nonzero infinite spike families yield absolutely convergent transforms, and classical free convolution additivity interprets sum. If λ=∞ only semicircle survives. Fixed M (not tending infinity) excluded; base deterministic equivalent covers it but this aspect classification relies on M→∞.

No claim about edge fluctuations, local spectral distribution, arbitrary random D without conditioning, or external acceptance. No new free probability laws per se; the potentially distinct contribution is the sharp constructive dimensional attainability characterization for Haar partial traces. Two cold reviews and final direct prior pending.