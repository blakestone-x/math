# Exact macroscopic heat-Gramian Galerkin spectrum and sharp pollution fraction

Candidate mathematical companion, 27 December 2026, independent source/priority and proof review required. Same heat-Gramian research program, no separate named source count, no physical or device claims.

## 1. Source, prior, rigorous scope

M. Lazar, E. Zuazua, *Eigenvalue bounds for the Gramian operator of the heat equation*, Automatica 164 (2024), 111653, DOI10.1016/j.automatica.2024.111653, direct author PDF https://dcn.nat.fau.eu/wp-content/uploads/2nd_version-gram-lyapunov-autom.pdf, Eq.(10) and finite-time (25). Their numerical spectral compression in §5 printed pp10–11 explicitly observes a branch with correct polynomial decay followed by a much smaller branch. In 1D half-observed interval N=100 they estimate first roughly 55 eigenvalues follow comparison bounds; high indices are spurious. Their Figure1 and subsequent discussion are not an asymptotic exact fraction theorem.

L. Grubišić, M. Lazar, *Pollution free eigenvalue bounds for the Gramian operator*, Systems Control Lett. 208 (2026), 106308, DOI10.1016/j.sysconle.2025.106308, published direct landing page https://www.sciencedirect.com/science/article/pii/S0167691125002907 states criteria for identifying nonpolluted part of finite spectral compression and inevitable small spurious branch in a broad class. Author-uploaded 5 Feb2025 full preprint https://www.researchgate.net/publication/388708082_Pollution_free_eigenvalue_bounds_for_the_Gramian_operator §3.2 Theorem3.3 Eq24, Theorem3.4, discusses a priori lower/upper comparison envelopes for a portion of finite spectrum; authors observe in numerical examples more nonpolluted eigenvalues than a bound proves. Final published §4 full body access-restricted; accessible published abstract/introduction/conclusion and preprint support that their notion of pollution is comparison-bound localization rather than the exact macroscopic relative eigenvalue ratio proved here. Not a claim of contradiction to a published result. Recent related Grubišić–Lazar–Muñoz, AML179 (2026)109968, concerning Schatten norm upper bounds and control operator scales, is distinct.

Szegő-type limits for spectral projectors and multiplication/pseudodifferential operators are classical: A. Laptev and Yu. Safarov, *Szegő type limit theorems*, J. Funct. Anal. 138 (1996), 544–559, direct author paper https://www.ma.imperial.ac.uk/~alaptev/Papers/sz.pdf and https://nms.kcl.ac.uk/yuri.safarov/Publications/szego.pdf, including §2 Theorems2.1–2.2 and Hilbert–Schmidt commutator estimates. Classical weighted local Weyl law, heat kernel domination and finite matrix trace inequalities are prior. The contribution is exact macroscopic law for the heat Lyapunov Gramian with a **joint energy cutoff and inverse-energy symbol**, including arbitrary bounded open domains and bounded measurable observations, and explicit exact finite-spectrum relative-error transition in source's indicator case. We give a direct elementary spectral/commutator proof rather than invoking a pseudodifferential calculus on rough domains. Current exact queries heat Gramian Szegő, Galerkin spectral distribution, eigenvalue pollution fraction located the source and the above prior but no equivalent result verified; priority provisional. Independently check latest specialist registry before release.

Previous same-program mathematical manuscripts: all-measurable full Gramian Weyl law `../paper.md` (dependency for comparison to full operator); finite-index bound `../finite-index-galerkin.md` gives rigorous lower comparison in the range ℓ_k≤Λ/2, guaranteed fraction 2^(−d/2)|ω|/|Ω|. This new theorem is asymptotic comparison at **macroscopic ordered indices** and improves that exact fraction in a relative-error sense. It is not the same statement as an all-index finite-Λ guarantee. The proof below does not rely on the all-index lower bound or compact-residual approximation, only the full Weyl law for the final eigenvalue ratio comparison. All assumptions explicit and finite time discussion included.

## 2. Exact theorem

Let Ω⊂R^d be nonempty bounded open, d≥1, no boundary regularity or connectedness required. A is the positive Friedrichs Dirichlet Laplacian on H=L²(Ω). It has compact inverse and strictly positive eigenvalues λ_j with multiplicities; set p=d/2, C_d=vol(B_d)/(2π)^d. Let a:Ω→[0,M] be bounded measurable, and let M_a be its multiplication operator. For 0<T≤∞ define
  X_a(T)=∫_0^T e^(−tA) M_a e^(−tA)dt.
For Λ↑∞ let P_Λ=1_{A≤Λ}, N_Λ=rank P_Λ and denote the N_Λ eigenvalues of the exact spectral compression P_Λ X_a(T)P_Λ on its range by μ^Λ_k(T), decreasing and repeated including zeros. (Choosing an arbitrary partial basis cutoff within a multiple eigenvalue gives the same limits described below.)

**Theorem A (macroscopic spectral law).** For fixed 0<T≤∞, the empirical measure of Λ μ_k^Λ(T), with mass 1/N_Λ each, converges weakly to the probability law of
  Y=a(U)/(2S),                                       (1)
where U is uniform Lebesgue on Ω, S independent on (0,1) with density p s^(p−1). In particular for z>0,
  P(Y>z)=|Ω|^(−1)∫_Ω min{1,(a(x)/(2z))^p} dx.         (2)
The atom at zero is exactly |{a=0}|/|Ω|. No additional positive atoms appear. Equivalently this is normalized phase-space measure of the classical symbol a(x)/(2|ξ|²) over Ω×unit frequency ball.

**Optional simultaneous time statement (same proof).** If T=T_Λ>0 with Λ T_Λ→τ∈[0,∞], the empirical law instead converges to a(U) H_τ(S), where H_τ(s)=(1−e^(−2τ s))/(2s) for finite τ and H_∞=1/(2s). At τ=0 the limit is zero. This statement only concerns rescaled compression spectrum; no comparison to full Gramian with varying T is asserted.

**Theorem B (sharp pollution fraction for indicators).** Let a=1_ω, arbitrary measurable ω⊂Ω with positive measure, q=|ω|/|Ω|∈(0,1], and fixed T>0 (including infinity). For any sequence of indices k=k(Λ) with k/N_Λ→α∈(0,1],
  Λ μ^Λ_k(T)→(1/2)(q/α)^(1/p) if 0<α<q,
  Λ μ^Λ_k(T)→0                 if q<α≤1.              (3)
No assertion at α=q except the limiting distribution. The full Gramian has the prior same-program Weyl law μ_k(T)~(1/2)(C_d|ω|/k)^(1/p). Consequently the ratios μ_k^Λ(T)/μ_k(T)→1 for α∈(0,q) and →0 for α∈(q,1]. This determines exactly the faithful macroscopic branch and spurious branch in relative eigenvalue scale. In particular for every fixed tolerance 0<ε<1,
  lim_{Λ→∞} 1/N_Λ # {1≤k≤N_Λ : μ_k^Λ(T) ≥ (1−ε) μ_k(T)} = q.      (4)
All ratios lie in [0,1] by compression minmax. This is an exact asymptotic fraction, not an assertion that each finite-index ratio equals 1, a uniform bound at the macroscopic transition α=q, an exponential rate for the spurious branch, or a numerical threshold for non-spectral Galerkin methods. If ω=Ω, exact equality holds for every compressed index directly.

For general a with essential supremum M_a>0 and q=P(a(U)>0), let β=|Ω|^(−1)∫(a/M_a)^p. At α∈(0,q), there is a unique positive z_α satisfying P(Y>z_α)=α and Λ μ_k^Λ(T)→z_α. The full Weyl comparison is Λ μ_k(T)→ (1/2)(|Ω|^(−1)∫a^p/α)^(1/p)=:z_full(α). The ratio tends 1 for α<β, is strictly below1 for β<α<q, and tends0 for α>q. At α=β<q the quantile still equals z_full(β); otherwise we leave endpoint α=q open. For indicator a, β=q and the stronger exact dichotomy (3)–(4) holds. This general-weight conclusion is a macroscopic ratio statement, not an improvement of an arbitrary Loewner operator inequality.

## 3. Weighted local Weyl law for completely arbitrary bounded open Ω

We include the needed heat-kernel argument. Let φ_j be real normalized Dirichlet eigenfunctions. By standard killed heat kernel domination,
  K_Ω(t,x,x)=∑_j e^(−tλ_j)|φ_j(x)|² ≤ (4πt)^(−p) a.e.
for arbitrary open Ω, via positivity/domain monotonicity and free Gaussian, or L²→L∞ bound and Parseval. Moreover for a.e. x∈Ω, (4πt)^p K_Ω(t,x,x)→1 as t↓0: each x in Ω is interior to some rational-coordinate cube compactly contained in Ω. There are countably many such cubes covering Ω. Dirichlet domain monotonicity gives lower bound by that cube's diagonal heat kernel (outside a null set); its explicit product interval heat kernel, e.g. reflection form of Gaussians, has free leading diagonal at all interior points. Countable exhaustion and upper domination yield the claim. Equivalently one can use the probability that a short Brownian bridge from x to x remains in a ball contained in Ω, which tends1. No assumptions on measure of ∂Ω of the outside domain.

For any bounded nonnegative g on Ω, dominated convergence gives
  lim_{Λ→∞} Λ^(−p) Tr(M_g e^(−u A/Λ))=(4πu)^(−p)∫_Ω g,
for each u>0. The associated nonnegative local spectral measures
  σ_{Λ,g}=Λ^(−p) Σ_j (∫g |φ_j|²) δ_{λ_j/Λ}
therefore converge vaguely, with the usual Laplace-transform criterion, to
  dσ_g(s)=C_d (∫g) p s^(p−1) ds, s>0.                (5)
For explicit justification, tilt each measure by e^(−s). The tilted measures are finite with total masses converging to the mass of the tilted target (use u=1), and normalized Laplace transforms converge at every nonnegative argument by u≥1. The continuity theorem for finite measures on [0,∞) then gives weak convergence of the tilted measures. Untilting on compact sets gives (5), including distribution on [0,R] at every R>0 since the target no atoms, including at zero. The constant matches since C_d Γ(p+1)=(4π)^−p. For signed bounded g decompose into positive/negative. Consequently for any bounded compactly supported scalar F(s) continuous except finitely many jumps, or more generally with discontinuities null for s^(p−1)ds,
  Λ^(−p) Tr(M_g F(A/Λ)) → C_d (∫g) p∫_0∞ F(s)s^(p−1) ds.       (6)
This follows from (5) and bounded convergence in distribution of such test functions on compact supports. In particular N_Λ~C_d |Ω| Λ^p, and the number of frequencies in any fixed energy band normalized by N_Λ converges to `p s^(p−1)` integral. At an exact high-frequency cutoff Λ, a possible multiplicity of λ=Λ is o(N_Λ), by bracketing it in ( (1−η)Λ,(1+η)Λ ] and sending η↓0. We also use the uniform diagonal bound
  Σ_{λ_j≤Λ}|φ_j(x)|² ≤ e(4π)^(-p) Λ^p,               (7)
directly from the heat sum at t=1/Λ. These facts hold for arbitrary bounded open Ω.

## 4. Band trimming and smooth-mask commutators

Fix 0<δ<1 until after Λ→∞. Set Q=1_{δΛ<A≤Λ}, so it trims low frequencies. Work with band-compressed and scaled Gramian G=Λ Q X_a(T_Λ) Q considered on Im P_Λ (zero on the omitted block). It is positive and bounded in operator norm by M/(2δ), since X_a(T)≤M/(2A). All matrices in this section have rank O(N_Λ).

First assume a∈C_c∞(Ω), real and nonnegative. Multiplication by a maps D(A) to itself: if u∈H0¹ and distributional Δu∈L², then au∈H0¹ and Δ(au)=aΔu+2∇a·∇u+uΔa∈L². Thus
  [A,M_a]u=−2∇a·∇u−(Δa)u,     ||[A,M_a]φ_j||²≤C_a(λ_j+1).  (8)
For s_j=λ_j/Λ, write a_ij=⟨φ_i,M_a φ_j⟩. Matrix identity ⟨φ_i,[A,M_a]φ_j⟩=(λ_i−λ_j)a_ij, including multiplicities. Consequently, for any fixed K,
  Σ_{i,j: λ_j≤KΛ} |λ_i−λ_j|² |a_ij|²
       ≤ C_a Σ_{λ_j≤KΛ}(λ_j+1)=O_{a,K}(Λ N_Λ).        (9)
We use this also with the condition that at least one of i,j belongs to the low spectral range, by symmetry |a_ij|=|a_ji|.

Let F:[0,∞)→R be bounded Lipschitz with compact support contained in [0,K]. Functional calculus gives commutator entries (F(s_i)−F(s_j))a_ij. At least one index ≤KΛ for each nonzero entry, so
  ||[F(A/Λ),M_a]||_HS² ≤ C_F Λ^(−2) O(Λ N_Λ)=O(N_Λ/Λ).       (10)
For the piecewise-defined bounded compact function
  r_τ(s)=H_τ(s) 1_{δ<s≤1}
with H_τ as in Theorem A, and fixed τ∈[0,∞], we also have
  ||[r_τ(A/Λ),M_a]||_HS=o(√N_Λ).                      (11)
Indeed approximate the jump cutoffs at δ and 1 by piecewise linear/Lipschitz transitions in widths η, and H_τ is Lipschitz on the fixed band and slightly larger positive band, including τ=∞. The resulting bounded compact Lipschitz F_η differs from r_τ only within those bands, uniformly bounded by C_δ, so by (6) with g=1 its Hilbert–Schmidt difference functional calculus has squared norm/N_Λ bounded by O_δ(η) in limsup. The commutator of the difference has HS norm≤2||a||∞ times that HS norm. Apply (10) for fixed η, then η↓0. This proves (11) even at discontinuous energy cutoffs and arbitrary boundary roughness, without invoking pseudodifferential calculus.

## 5. Exact Lyapunov matrix on the retained band

The full spectral Gramian matrix is exactly
  ⟨φ_i,X_a(T_Λ)φ_j⟩=a_ij [1−e^{−T_Λ(λ_i+λ_j)}]/(λ_i+λ_j),
with numerator1 at infinite horizon. Thus for both i,j in the band the scaled entries of G are
  a_ij H̃_{τ_Λ}(s_i,s_j),
where τ_Λ=ΛT_Λ and H̃_v(s,t)=(1−e^{−v(s+t)})/(s+t), with continuous infinite-v convention. On the compact square [δ,1]^2 this scalar function converges uniformly to H̃_τ as τ_Λ→τ, including τ=∞ by exponential decay. The diagonal equals H_τ(s). Let R=r_τ(A/Λ), positive and supported on Q, and define the positive band model B=R^{1/2} M_a R^{1/2}. Its entries are a_ij √(H_τ(s_i)H_τ(s_j)) on the band and zero elsewhere. For fixed τ>0, finite or infinite, H_τ on [δ,1] is strictly positive smooth, hence its square root Lipschitz. The difference
  H̃_τ(s,t)−√(H_τ(s)H_τ(t))
vanishes on s=t and is Lipschitz on the compact square, so its absolute value is ≤C_{δ,τ}|s−t|. For τ=0 both functions identically zero and the same statement is trivial. The error due to τ_Λ convergence is o(1) uniformly times a-band matrix with HS norm≤M√N_Λ. Using (9) for the remaining term yields
  ||G−B||_HS=o(√N_Λ),   hence ||G−B||_1=o(N_Λ)        (12)
by rank≤N_Λ and Cauchy–Schwarz on singular values. This is a direct actual-Gramian calculation; it does not assume the full Gramian compact-residual theorem remains operator-norm small after multiplying by Λ. Fixed finite T>0 corresponds τ=∞, as does T=∞.

## 6. Mixed projector moments and limiting band law

For any fixed positive integer k, cyclic trace gives
  Tr(B^k)=Tr((R M_a)^k).
We show replacing ordered product by R^k M_{a^k} costs o(N_Λ) in trace. For clarity, the operator difference
  (R M_a)^k−R^k M_a^k
has HS norm o(√N_Λ) by induction from (11) and bounded norms: for k+1 subtract and add R^k M_a^k R M_a; the two error terms are the previous difference times R M_a, and R^k [M_a^k,R] M_a. The latter commutator is a sum of k bounded multiples of [M_a,R], hence o(√N_Λ). Both monomials have range contained in Im Q (R factors at their left), so the difference rank≤N_Λ and trace norm o(N_Λ). For k=1 this is exact. By (6),
  (1/N_Λ) Tr(B^k) → (1/|Ω|) [∫_Ω a(x)^k dx]
                          · p∫_δ^1 H_τ(s)^k s^(p−1) ds.        (13)
All operators considered on P_Λ and zero on its low complement; k=0 normalized trace is identically1. By bounded spectrum of B and G (support in [0,M/(2δ)] for any τ), polynomial approximation of continuous functions yields weak convergence of the empirical measure to a probability measure with these moments. The moment formula is exactly that of the random variable
  Y_δ = a(U) H_τ(S) 1_{S>δ},
including a zero atom on S≤δ. The variable is bounded at fixed δ, so moments determine its law. Transfer from B to G using (12) (or telescope powers with trace norm o(N_Λ)); thus the result holds for smooth a at fixed δ. This proves the mixed spectral-projector moment law with discontinuous band edges, not a mere invocation of a smooth Szegő formula.

## 7. Measurable masks and low-energy removal

Suppose 0≤a≤M measurable. Approximate in L¹ by nonnegative smooth compactly supported a_m≤M (e.g. truncate to compact subset of Ω and convolve zero extension with nonnegative approximate identity of radius smaller than its distance to complement). For g=|a−a_m| we have −X_g≤X_{a−a_m}≤X_g for every T. Positive bounded gramian diagonal in the global eigenbasis is exactly
  ⟨φ_j,X_g(T)φ_j⟩ = [(1−e^(−2Tλ_j))/(2λ_j)]∫ g |φ_j|².
Using (7) on λ_j≤Λ and λ_j>δΛ,
  Tr(Λ Q X_g(T)Q) ≤ (1/(2δ))∫ g Σ_{λ_j≤Λ}|φ_j|²
                       ≤ C_d' δ^(−1) Λ^p ||g||_1.        (14)
For selfadjoint band difference D=Λ Q(X_a−X_{a_m})Q, sandwich between ± the positive operator in (14) bounds its trace norm by at most twice that trace, either by minmax on positive and negative eigenvalues or by their spectral projections. Hence limsup_{Λ} ||D||_1/N_Λ ≤C_{Ω,d,δ}||a−a_m||_1→0, uniformly over T. For bounded Lipschitz scalar tests of empirical eigenvalue measures, difference in normalized traces is bounded by test Lipschitz constant times ||D||_1/N_Λ by standard finite selfadjoint eigenvalue variational trace-norm inequality (sum of absolute differences of sorted eigenvalues≤trace norm of difference). Equivalently polynomial test and bounded norm suffice by telescoping, avoiding that matrix inequality. The limit symbol band variables for a_m converge in L¹ to those for a, since H_τ(s) bounded for s>δ and uniform U. Combine smooth-mask band law with (14) and m→∞ to obtain it for arbitrary bounded measurable a, including sets with empty interior. No smooth approximation of the boundary of Ω or assumption on a at its discontinuities.

Finally let full scaled compression Z=Λ P_Λ X_a(T_Λ) P_Λ. Its difference from G=Q Z Q (as matrices on Im P_Λ) has rank≤2 rank(P_Λ−Q): write Z−QZQ=(P_Λ−Q)Z+QZ(P_Λ−Q). The usual rank interlacing bound gives difference of empirical CDFs at every threshold at most 2 rank(P_Λ−Q)/N_Λ →2δ^p. This does not require a uniform norm bound on low frequencies or compare diverging inverse-energy moments. The band limit Y_δ equals Y=a(U)H_τ(S) except on {S≤δ}, of probability δ^p. The positive-threshold CDF of Y_δ for τ=∞ is continuous, since conditional on a(U)>0 the independent continuous S produces an absolutely continuous transformed law; for finite τ>0 H_τ is strictly decreasing in s>0 by its integral representation ∫_0^τ e^(−2us)du, so the same holds. At τ=0 all variables zero and for every positive threshold CDF=1; negative thresholds zero (all are nonnegative). Thus for every positive threshold the limsup/liminf of the full empirical CDF differ from the target by at most 3δ^p, then δ↓0. This is convergence at continuity points of a probability distribution, hence weak convergence. This proves Theorem A including simultaneous time variant. In τ=0 case also directly ||Z||≤MΛT_Λ→0. No assertion of convergence of unbounded test moments for the full empirical law: low-energy outliers can make them diverge, consistent with singular inverse-energy symbol.

If instead of a complete cutoff P_Λ one chooses the span of exactly the first N eigenfunctions (potentially part of a multiple eigenvalue at Λ=λ_N), the missing dimension is o(N) by the multiplicity estimate following (6). Pad with zeros inside P_Λ; compression difference again has rank at most twice missing dimension, and normalized probabilities N/rank P_Λ→1. All weak and ordered macroscopic conclusions therefore apply to source's exact first-N spectral Galerkin basis regardless of basis choice within a tied eigenspace.

## 8. Quantile inversion and sharp relative branch

For fixed T>0, τ=∞. For z>0 and a(x)≥0 the event a(x)/(2S)>z has conditional probability min{1,(a(x)/(2z))^p}, giving (2). This function is continuous on z>0 by dominated convergence. It decreases from q=P(a(U)>0) as z↓0 to0 as z→∞, and is strictly decreasing wherever its value lies in (0,q): if tail at z<q, a positive-measure subset has 0<a(x)<2z, and each such strictly decreases contribution at any larger z. Thus unique positive quantile z_α for every α∈(0,q). Weak convergence implies ordered eigenvalue convergence for k/N_Λ→α at such α: sandwich z_α by nearby thresholds with strictly larger/smaller tail, and use the converging empirical counts. For α>q, every fixed z>0 has tail ≤q<α, so the ordered nonnegative eigenvalue tends0. Applies also α=1 if q<1. This argument gives convergence along arbitrary index sequences; hence uniform over compact α-ranges separated from the transition when desired.

Use the separately proved full Gramian Weyl law for fixed T and measurable a:
  μ_k(T) ~ (1/2) [C_d ∫ a(x)^p dx / k]^(1/p).
With k/N_Λ→α>0 and N_Λ~C_d |Ω|Λ^p, it implies Λ μ_k(T)→z_full(α) as defined. Compression variational principle gives μ_k^Λ≤μ_k, independent of limit. If M_a>0, β=E(a/M_a)^p. For α<β, z_full(α)>M_a/2, no truncation in integral (2), so P(Y>z_full)=α precisely and z_α=z_full. This remains true at equality if β<q and the positive quantile is unique. If β<α<q, then z_full(α)<M_a/2 and a>2 z_full on a set of positive measure (by essential supremum), whose truncated contributions are strictly smaller than untruncated. Thus P(Y>z_full)<E[(a/(2 z_full))^p]=α, forcing z_α<z_full. For α>q the compression limit zero and full limit positive. These arguments give all general-weight ratio claims. For a identically0 both full and compressed operators zero; ratio not defined and no ratio assertion.

For indicator, a=1 with mass q and zero otherwise. Tail is q min{1,(2z)^−p}, hence z_α=(1/2)(q/α)^(1/p) for α∈(0,q), and z_α=z_full. For α>q compressed limit zero. This proves (3). To show exact faithful fraction (4), fix arbitrarily small η>0. On index interval η≤k/N_Λ≤q−η all ratios converge **uniformly** to1 by contradiction/subsequence: any violation has a subsequence with α in that compact interval, contradicting the arbitrary-sequence ratio theorem. On q+η≤k/N_Λ≤1 ratios uniformly converge0 by same argument. Remaining index proportion≤3η plus negligible rounding, with modifications for q=1 (no upper interval) and small q choose η<q/2. For any fixed tolerance ε∈(0,1), these intervals are eventually entirely retained or excluded, respectively. Limiting fraction squeezed between q−2η and q+η, then η↓0. For q=1 direct equality as Ω observed a.e. This fully quantifies the source's observed half-interval phenomenon at macroscopic rank: in the limit exactly half the spectral modes have relative ratio near one and the others vanish on the full eigenvalue scale, although finite N comparison envelopes may label somewhat different indices.

## 9. Review boundaries

This solves a strong spectral-compression asymptotic rather than a classical open Weyl-count problem alone. Credit the very standard Szegő commutator/trace ideas and earlier fixed-source lower bounds. Arbitrarily rough bounded open Ω and bounded measurable observation weights allowed throughout; no smooth domain or smooth cutoff assumed in final statement. The limiting full-spectrum relative ratio uses the preceding measurable full-Gramian Weyl result (same source program). No statement about exact exponentially small branch rate, finite-index universal error, eigenvector localization, general Galerkin meshes or nonselfadjoint/boundary observability. Exact spectral empirical law weak convergence only; higher empirical moments may diverge because of low frequencies and are not asserted. Independent mathematical reviewers should particularly check weighted local heat trace→Weyl, discontinuous spectral band HS approximation, mixed moment trace reorder, and rank-trim/quantile transition. No public release or external priority claim.
