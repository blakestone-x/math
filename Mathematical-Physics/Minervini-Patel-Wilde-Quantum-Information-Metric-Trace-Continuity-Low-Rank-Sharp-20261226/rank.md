# Fisher–Bures continuity at genuinely low-rank inputs: optimal squared-logarithmic rank factor, no ambient dimension factor

**Review status:** Independently internally mathematically audited; original frozen SHA256 `90a37f402c5c6432295e9ad8c6522a9ad0c046c578932a9eb4a86c60c17fee13`. No external review or settled priority.
Internally audited proof, 26 December 2026; priority provisional. Companion to MPW three-metric classification. Primary Minervini, Patel, Wilde, Quantum natural gradient with thermal-state initialization, arXiv:2502.19487v2, Phys.Rev.A DOI10.1103/49b1-fbc3, §VI p10 asks precisely rank-k trace-distance continuity estimates under same unitary circuit and faithful Gibbs approximations. Here we sharpen the Fisher–Bures result to depend only on rank k of the lower-rank input, not the ambient dimension d, with optimal order log²(k+1). The standard unitary SLD information formula and variational principle are prior; Augusiak–Kołodyński–Streltsov–Bera–Acín–Lewenstein, Asymptotic role of entanglement in quantum metrology, Phys.Rev.A94 012339 (2016), proved prior Bures metric continuity bound used in Oszmaniec et al. arXiv1602.05407 Appendix A Eq(A17); both credited. The parent result's logarithmic triangular projection upper and Hilbert-matrix lower are incorporated below for standalone verification. Direct conventional exact-rank/logarithmic QFI continuity and source searches found no matching theorem, but specialist priority remains provisional.

## 1. Theorem
Let d≥2, 1≤k≤d, ρ and σ be arbitrary density matrices on C^d, with rankρ≤k. Let A be a Hermitian generator and write
F(ρ,A)=2Σ_{i,j} f(p_i,p_j)|A_ij|²,  f(x,y)=(x−y)²/(x+y), f(0,0)=0,
where the entries are in an orthonormal eigenbasis of ρ. This is exactly the source Fisher–Bures quadratic form for a fixed unitary generator. Define C_m=4b_m+b_m², b_m=2[2 ceil(log_2(2m))+1], and m=min(d,2k). Then
|F(ρ,A)−F(σ,A)| ≤ [2 C_m+20] ||A||² ||ρ−σ||_1.                         (1)
In particular this is O(log²(k+1)) times trace distance, uniformly in d≥k, and σ need not have low rank or a common eigenbasis. One may additionally take the minimum with the prior dimension-free bound 32||A||² sqrt(||ρ−σ||_1).

For every d≥k+1 and k≥2, the optimal uniform coefficient over all rank-k ρ, faithful σ, and ||A||≤1 is ≥c log²(k+1) with a universal c>0 (for small k adjust c); thus Θ(log²(k+1)) as k grows, independently of ambient d. The k=1 case has positive constant lower already by a two-level example embedded in any d≥2. If d=k≥2, the same asymptotic lower holds with both states faithful. No claim of exact numerical optimal coefficient or a jointly optimal finite-ε scale.

For same fixed parameterized unitary circuit, source matrix elements obey the real polarization bound with factor2 and layer-generator norms as in the parent theorem. The matrix spectral norm bound uses (1) times the sum of squared generator norms. No different-parameterization, hardware, or estimator guarantee.

## 2. Elementary commuting estimate and compression identity
For x,y≥0 and x+y>0, rewrite f=x+y−4xy/(x+y). Then ∂_x f=1−4y²/(x+y)², ∂_y f=1−4x²/(x+y)²; both absolute values ≤3. The formula extends continuously at (0,0) because 0≤f≤x+y. Fixing one coordinate and using the ordinary mean-value theorem, plus continuity at zero, gives for all nonnegative x,x',y,y'
|f(x,y)−f(x',y')|≤3(|x−x'|+|y−y'|).
If ρ' and σ' commute, simultaneous diagonalization with eigenvalues p_i,q_i and row/column sum Σ_j |A_ij|²≤||A||² yields
|F(ρ',A)−F(σ',A)|≤12||A||²||ρ'−σ'||_1.                             (2)
For any projection P with ρ'=Pρ'P, let Q=I−P, A_P=PAP acting on P's range. Separate indices of an eigenbasis on P and its orthogonal complement; f(x,0)=x. The exact identity is
F(ρ',A)=F_P(ρ',A_P)+4 Tr(ρ' PAQAP).                                (3)
Both orientations of a support-to-complement index contribute 2p_i. Kernel directions within P are correctly retained in F_P. Operator norm of the positive PAQAP is ≤||A||² by compression, so the second term difference for two states supported on P is ≤4||A||² times their trace distance.

## 3. Finite-dimensional ambient coefficient (parent proof recalled)
For Hermitian L define witness G_L=2i[A,L]−L². The SLD identity
F(τ,A)=max_{L=L*} Tr τ G_L
holds including singular τ; a maximizer in eigenbasis is L_ij=2i(p_i−p_j)/(p_i+p_j) A_ij if denominator positive, zero otherwise. Indeed (τL+Lτ)/2=i[τ,A] and completing the trace weighted square gives the equality. For positive pi, write si=log pi. The multiplier (pi−pj)/(pi+pj)=tanh((si−sj)/2) is a mixture of sign(si−sj−T) under real logistic T with distribution function (1+tanh(t/2))/2. For any real threshold and positive m×m coordinates, sort the 2m row and column labeled numbers; the strict comparison mask becomes ordinary strict lower triangular truncation of the 2m×2m embedding with input only in row/column cross block, preserving input norm. Pad to power of two. The strict lower triangle decomposes into ceil(log_2(2m)) levels of dyadic rectangles, each level with disjoint row and column spaces, so its operator-norm Schur multiplier bound ≤ceil(log_2(2m)). The sign mask is twice this minus identity, norm ≤2ceil(log_2(2m))+1; averaging and factor2 give ||L||≤b_m||A||. Replacing pi by pi+η and taking η↓0 yields the identical bound on singular states, as zero-zero blocks limit to zero. Then ||G_L||≤(4b_m+b_m²)||A||²=C_m||A||². Compare maximizers at two states to obtain
|F(ρ',A)−F(σ',A)|≤C_m||A||²||ρ'−σ'||_1
in dimension m. No condition-number factor.

## 4. Rank-dependent improvement
Let ε=||ρ−σ||_1 and choose a projection P_σ onto k leading eigenvectors of σ (if k=d, identity). Put τ=Tr[(I−P_σ)σ]. By Ky Fan extremum and any rank-k projection P_ρ containing the support of ρ,
τ ≤ Tr[(I−P_ρ)σ]=Tr[(I−P_ρ)(σ−ρ)]≤ε/2.
The last bound follows by positive/negative trace-zero decomposition of σ−ρ and 0≤I−P_ρ≤I. Since the leading k eigenvalues have positive total mass (σ is density), define normalized truncation σ_k=P_σ σ P_σ/(1−τ). It commutes with σ and ||σ−σ_k||_1=2τ≤ε by inspection of diagonal eigenvalues (negative and positive changes both total τ). Thus ||ρ−σ_k||_1≤2ε, and (2) gives |F(σ,A)−F(σ_k,A)|≤12||A||²ε.

Take P onto sum of supports of ρ and σ_k, dimension m'≤min(d,2k)=m. Both are normalized densities on P. Identity (3) and ambient coefficient in dimension m' (bounded by C_m) give
|F(ρ,A)−F(σ_k,A)|≤(C_m+4)||A||²||ρ−σ_k||_1
≤(2C_m+8)||A||²ε.
Add the commuting truncation cost to prove (1). This construction does not assume common support for the original pair or small ε beyond its automatic finite range. Arbitrary degeneracy of kth eigenvalue allows any spectral leading rank-k choice. Cases τ=0 and k=d included.

## 5. Matching rank lower
For m=k≥2, put ρ_k positive diagonal p_j=c exp(−j), j=1..k, and let A_k have zero diagonal and entries i_imag/[π(i−j)] off diagonal. It is Hermitian and norm≤1 as finite Toeplitz compression of the real sawtooth (θ−π)/π, whose nonzero Fourier coefficients under exp(−ikθ) convention are i_imag/(πk). Its SLD L has positive real symmetric offdiagonals 2tanh(|i−j|/2)/(π|i−j|). Testing against all-ones unit vector gives λ_max(L)≥(4tanh(1/2)/π)[Σ_{j=1}^{k−1}1/j−(k−1)/k], of order log k. Also Tr L²≤4 Tr A_k²≤4k. At fixed positive ρ_k, the SLD inverse Sylvester map is continuous under perturbation, so the variational formula by comparing optimal witnesses gives derivative Tr GX with G=2i[A_k,L]−L² for trace-zero Hermitian X. On the λ_max(L) eigenvector the commutator expectation vanishes, so λ_min(G)≤−λ_max(L)², while λ_max(G)≥TrG/k≥−4. The direction X equal to difference of G's top/bottom unit eigenprojections has trace norm2, trace0. For large k the directional trace-Lipschitz ratio at ρ_k is ≥c log² k since
lim_{t↓0}|F(ρ_k+tX,A_k)−F(ρ_k,A_k)|/||tX||_1
=(λ_max(G)−λ_min(G))/2.
For small k≥2 if this lower estimate not positive, choose instead any two nonidentical positive eigenvalues on which A couples only those two, varying their masses by ±t while staying positive; f derivative of this difference nonzero, giving a positive dimension-independent bound for finitely many k (or uniformly choose remaining masses tiny). If d≥k+1, embed ρ=ρ_k⊕0 on C^d, A=A_k⊕0, and take faithful
σ_t=(1−t²)(ρ_k+tX)⊕[t² I_{d−k}/(d−k)].
For small t this is positive, normalized and every such σ_t is Gibbs with Hamiltonian −log σ_t. F on first block is homogeneous, rest and cross terms zero. The additional error and trace distance correction O(t²) do not affect lower derivative ratio. Therefore rank k versus faithful lower of order log²(k+1), uniform in d≥k+1. For d=k use unembedded positive states. For k=1 choose pure e_1 and Hermitian A swapping basis e_1,e_2, zero on extra axes, then faithful diagonal σ with second eigenvalue t and remaining kernel eigenvalues positive O(t²); F difference ∼16t and trace distance ∼2t, as in qubit. This proves lower uniformly.

## 6. Consequence for matrices and approximate rank
For a fixed unitary PQC the conjugated generator of real parameter direction x is A(x)=Σ_j x_j U_Rj^*(H_j), independent of input. Apply (1) for A(x), use ||A(x)||²≤||x||²Σ_j||H_j||². Since each information matrix real symmetric, its operator norm difference is sup of absolute quadratic form over unit real x. Individual bilinear entries follow by normalized real polarization. The same rank upper applies when either state low rank by symmetry.

One optional useful corollary for general density ρ: if its top-k spectral tail is a_k, normalize leading eigenvectors to ρ_k. Commuting bound gives |F(ρ,A)−F(ρ_k,A)|≤24||A||² a_k. Applying (1) to ρ_k,σ with ||ρ_k−σ||_1≤ε+2a_k yields the dimension-free approximate-rank envelope inf_{1≤k≤d} [24a_k+(2C_{min(d,2k)}+20)(ε+2a_k)] ||A||², also taking min with prior 32sqrt ε term. This explicitly separates the truncation error from the rank factor; no joint optimality claim.

The WY and KM parts of original companion are not altered. This low-rank theorem answers the same source question more strongly; not a separate source conjecture count.