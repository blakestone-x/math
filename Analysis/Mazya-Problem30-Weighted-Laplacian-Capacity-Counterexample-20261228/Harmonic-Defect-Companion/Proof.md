# Weighted Laplacian: exact harmonic defect criterion under a form spectral gap; smooth infinite-deficiency counterexample with compact Friedrichs inverse

Independently internally audited companion to Maz’ya Problem30 first-part counterexample exact8874B Mazya-Problem30-Weighted-Laplacian-Capacity-Condition-Insufficient-AllDimensions-SmoothVanishingWeights-NodalPancake-Deficiency-Review-20261228.md. Same program, no additional named solve count. This companion gives a prior-derived abstract criterion in an explicitly broad class, and a stronger example: infinite deficiency indices even though the Friedrichs inverse is compact. No claim general sharp sufficient condition for arbitrary ρ, no priority guarantee.

## Prior and scope

Maz’ya 2018 Problem30 §5.9, author PDF https://users.mai.liu.se/vlama82/pdf/Problems2018l_0312.pdf, asks about sufficiency of infinite mass outside finite Newtonian-capacity sets, and a sharp sufficient condition. The parent counterexample answers the first part. The criterion linking the kernel of the adjoint of a strictly positive symmetric operator to essential self-adjointness is classical; see Hua–Masamune–Wojciechowski, *Essential self-adjointness and the L²-Liouville property*, arXiv:2012.08936v2, the author-hosted PDF header has an erroneous arXiv ID; correct current arXiv ID above, direct author PDF https://researchmap.jp/jmas/published_papers/33855472/attachment_file.pdf, introduction, Theorem1 and proof, which explicitly credit abstract prior and treat manifolds/graphs. No first claim of this abstract observation. D. Eidus, JFA 100 (1991), 400–410 DOI10.1016/0022-1236(91)90117-N, direct https://www.sciencedirect.com/science/article/pii/002212369190117N, already studies same minimal operator's deficiency indices and Friedrichs extension; full article not retrieved. We do not claim the weight-harmonic criterion itself historically new. Distinct concrete conclusion here is the same Maz’ya counterexample satisfying all the strengthened regularity and capacity conditions, now with both deficiency indices infinite and discrete positive Friedrichs spectrum. Targeted searching for Eidus/Maz’ya/weighted Liouville/Problem30 and current source/prior gates of parent did not return this exact simultaneous example.

## 1. General restricted criterion

Let n≥3, ρ∈C∞(R^n) strictly positive, H=L²(ρdx), S=−ρ^−1Δ|C_c∞ and A_F its Friedrichs extension. Define the harmonic Hilbert subspace
  H_harm={h∈H: Δh=0 in distributions}.
By Weyl's lemma its members are entire smooth harmonic functions. Suppose
  Q=sup_{K compact, cap(K)>0} [∫_K ρ dx/cap(K)] <∞.     (1)
Capacity is Dirichlet/Newtonian, null-capacity compacts have Lebesgue measure zero, hence zero ρ-mass. Maz’ya's strong capacitary embedding (direct source §7.2 Eqs.7.1–7.2, credited) is equivalently
  ∫ρ|v|²≤C∫|∇v|², v∈C_c∞.
Consequently S≥C^−1, and A_F≥C^−1. Density, symmetry and adjoint identities as in parent. In particular H_harm=ker S*: for h∈H, the equality ⟨Sφ,h⟩_ρ=0 for all compact smooth φ is exactly distributional harmonicity, and the adjoint criterion then holds with right hand side zero.

For any λ∉spec(A_F), e.g. λ=−1,+i,−i, exact mutually inverse bounded linear maps are
  h∈ker S* ↦ u=h+λ(A_F−λ)^−1 h ∈ker(S*−λ),
  u↦ h=u−λ A_F^−1 u.
Indeed A_F−λ invertible, A_F^-1 bounded, and A_F⊂S*. Applying S*−λ to first expression gives −λh+λh=0. Applying S* to second gives λu−λu=0. Resolvent identity (or multiplication by I−λ A_F^-1) shows the two maps inverse. Thus
  dim ker(S*−i)=dim ker(S*+i)=dim H_harm.           (2)
In particular S is essentially self-adjoint iff H_harm={0}. This is an exact weighted-entire-harmonic criterion under (1), not the unrestricted second part of Maz’ya Problem30. It is an explicit application of the classical strictly positive symmetric-operator observation.

## 2. Bounded Newtonian potential subclass, explicit inverse

Let G(x,y)=c_n|x−y|^{2−n}, c_n=1/((n−2)|S^{n−1}|), the free-space fundamental solution of −Δ. Suppose
  M=sup_x ∫G(x,y)ρ(y)dy <∞.                       (3)
Then define T on H by kernel G integrated against ρdy. The symmetric kernel nonnegative pointwise has row and column integrals ≤M, hence Schur test gives ||T||≤M and selfadjointness. This also constructs the integral operator by first compactly supported inputs and extension. T is positive in quadratic-form sense, not merely positivity preserving: for smooth compactly supported f, W=G*(ρf) is smooth, decays O(r^{2−n}) with gradient O(r^{1−n}), satisfies −ΔW=ρf, and integration by parts on balls with boundary term O(r^{2−n})→0 gives
  ⟨f,Tf⟩_ρ=∫ |∇W|²≥0.
Complex f handled by conjugation. Density and boundedness give positivity on all H.

For any φ∈C_c∞,
  ||φ||_ρ = sup_{f∈C_c∞, ||f||_ρ≤1}|⟨φ,f⟩_ρ|
   = sup |∫∇φ̄·∇(G*(ρf))|
   ≤√M ||∇φ||_2.
Thus (3) implies the form spectral gap directly, without invoking the capacitary theorem. For f∈C_c∞, W=T f belongs to the completion of C_c∞ in the gradient norm: cutoff χ(x/R)W converges gradient-wise by explicit decay (tail and cutoff errors O(R^{2−n})), and the form inequality gives convergence in H to W since compactly locally cutoffs already coincide. For every φ∈C_c∞, integration by parts gives ∫∇φ̄·∇W=⟨φ,f⟩_ρ; extend by form density. Hence W∈D(A_F), A_F W=f. Both A_F^-1 and T bounded; density gives A_F^-1=T on all H. In particular −ΔTf=ρf distributionally for all f∈H (local weighted convergence, smooth positive density). The exact map in (2) is now concrete:
  h ↦ (I−λT)^−1 h,
  u ↦ u−λT u.
For λ=−1 the inverse exists as I+T≥I. Both λ=±i inverses exist by spectral theorem. This handles all distribution and quadratic positivity requirements, not a claim that pointwise positive kernels are automatically PSD.

## 3. The same smooth weight fulfills (3) and generates infinite defect

Take the exact parent density ρ=δ(e^{−|x|²}+Σ μ_j), coordinates x=(s,z), ε_j=2^−j, R_j=2^{j²}, center c_j=2^{2j²+10}e₁. Parent proves smoothness, all derivatives vanishing, (5.9), non-ESA. We now show:
For any x=(s,z), integrating the pancake normal density to one and bounding Newtonian kernel by |z−z'|^{2−n} gives
  ∫ G(x,y) μ_j(y)dy
     ≤ c_n R_j^{2−n} ∫ |(z−c_j)/R_j−w|^{2−n} ψ(w)dw
     ≤ C R_j^{2−n} uniformly in x.
Last integral uniformly bounded: split at distance1, use bounded ψ and local integrability exponent n−2 < n−1, and ψ integral1 for the rest. Sum finite. Gaussian potential bounded by splitting |x−y|≤1 and >1 using boundedness and L¹. Hence (3) holds.

For m=1,2,... let
  h_m(s,z)=e^{−m z₁} cos(ms).
These real entire functions are harmonic because ∂_s²=−m² and ∂_{z₁}²=m² times function and other derivatives zero. Gaussian contribution to ∫h_m²ρ is finite by completing square. On S_j, z₁≥2^{2j²+10}−R_j, so normalized unit mass gives ∫ h_m² μ_j≤e^{−2m(2^{2j²+10}−R_j)}, summable. Thus h_m∈H_harm. They are linearly independent: restrict to s=0 and variable z₁, distinct exponentials linearly independent (or evaluate derivatives at zero Vandermonde). Smooth equality a.e. for strictly positive ρ is everywhere equality. By (2), both deficiency indices are infinite (separable H, countably infinite Hilbert dimension). No need to assume real positivity of harmonic function. The parent odd deficiency vector remains valid, but this stronger argument uses a different infinite family.

## 4. Compact Friedrichs inverse

For general ρ satisfying (3), if additionally
  M_R=sup_x∫_{|y|>R}G(x,y)ρ(y) dy→0,              (4)
then T is compact. Let P_R be multiplication by 1_{B_R}, Q_R=I−P_R. Schur gives ||Q_R T Q_R||≤M_R. Since T≥0, the positive-form Cauchy–Schwarz inequality gives ||P_R T Q_R||≤ sqrt(||P_RTP_R|| ||Q_RTQ_R||)≤√(M M_R). Hence ||T−P_RTP_R||≤M_R+2√(MM_R)→0. Each P_R T P_R is compact: truncate to |x−y|≥ε, a bounded kernel over finite measure produces a Hilbert–Schmidt operator. Local omitted kernel has Schur norm ≤C_n sup_{B_R}ρ ·ε² because ∫_{|h|<ε}|h|^{2−n} dh=C_n' ε², so compactness follows by norm limit.

Our density satisfies (4): finite initial pancake supports eventually inside B_R, others uniformly bounded by the summable series CΣ_{j>J}R_j^{2−n}, and Gaussian tail tends uniformly to zero in potential norm (split local unit ball using sup_{|y|>R} e^{−|y|²}, and far using its L¹ tail). Thus A_F^-1=T compact. Since A_F≥M^-1>0 and H infinite-dimensional, the spectral theorem yields purely discrete positive Friedrichs spectrum of finite multiplicities tending to infinity, at the same time minimal S has both deficiency indices infinite.

## Conclusion

The parent gives literal condition (5.9) with non-essential self-adjointness; the new example in fact has an arbitrarily rich boundary-at-infinity ambiguity despite the Friedrichs realization having compact inverse and a spectral gap. The exact harmonic criterion is a prior-derived structural result only for the capacitary-dominated or bounded-Newtonian-potential class, not a universal necessary and sufficient condition. All conclusions concern the specified mathematical operator and no physical device or empirical phenomenon.