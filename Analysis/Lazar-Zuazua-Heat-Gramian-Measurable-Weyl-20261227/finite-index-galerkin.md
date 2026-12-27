# Sharp all-index heat-Gramian bounds and pollution-free spectral compression by scalar Jensen
Candidate research companion, December 27, 2026. AI-assisted, independent review required. Same heat-Gramian program, no additional named open-problem count. No external publication or physical/device inference.

## 1. Exact source, prior and scope
M. Lazar, E. Zuazua, *Eigenvalue bounds for the Gramian operator of the heat equation*, Automatica 164 (2024), 111653, DOI https://doi.org/10.1016/j.automatica.2024.111653. Direct author manuscript https://dcn.nat.fau.eu/wp-content/uploads/2nd_version-gram-lyapunov-autom.pdf, 8 Dec 2023, pp. 6–7 Eq(23),(26), Theorems 1 and 7, states lower bounds c∞/λ_{ω,k} and c_T/λ_{ω,k} for Dirichlet Laplacian on the observation region. Theorem 8 Eq(29) pp. 8–9 gives a rectangular-domain tiled-cell lower bound 1/(2n^d λ_{kn}); Remark 7 p.9 explicitly conjectures improvement by factor n^d to 1/(2λ_{kn}). Here the notation λ_{kn} in their proof means the eigenvalue of the dilated rectangular eigenfunction φ_k(nx), equal to n² λ_k when λ_k is the kth eigenvalue of the original rectangle. In several dimensions do not interpret it as the globally ordered eigenvalue with integer index kn; the actual proof uses dilated multi-indices. The tiled subrectangle must actually lie inside ω, as the source proof assumes; mere measure of ω does not imply a contained tile.

The recent same-author L. Grubišić and M. Lazar, *Pollution free eigenvalue bounds for the Gramian operator*, Systems & Control Letters 208 (2026), 106308, DOI https://doi.org/10.1016/j.sysconle.2025.106308 is directly relevant. Its direct publisher landing page confirms spectral pollution and lower-bound criteria. The openly author-uploaded 5 Feb 2025 manuscript https://www.researchgate.net/publication/388708082_Pollution_free_eigenvalue_bounds_for_the_Gramian_operator, p.9 Remark 2 explicitly repeats the 1/(2|λ_kn|) conjecture as open, after Theorem 3.1 Eq(20). Theorem 3.3 Eq(24) treats finite spectral compressions and a tiled rectangle using the older n^d-loss bound. SSRN primary abstract https://ssrn.com/abstract=5379092 dated 4 Aug 2025 confirms finite-dimensional polluted spectrum and improved estimates. The final published full PDF was not accessible in the web tool; no claim of a complete final-version comparison. Related L. Grubišić, M. Lazar and J.R. Muñoz, *Schatten norm estimates for Lyapunov gramians in operator scales*, Applied Mathematics Letters 179 (2026), 109968, DOI https://doi.org/10.1016/j.aml.2026.109968, direct publisher preview https://www.sciencedirect.com/science/article/abs/pii/S0893965926000996 Introduction and Theorems 3–4 derives generalized upper bounds and Schatten norm estimates for possibly unbounded control operators. Its Example 1 uses distributed heat control, but the visible result does not establish the matching local lower bound or exact measurable weight Weyl law. The full text is access-restricted; no bypass attempted.

Conventional exact-author/source searches for heat Gramian Jensen lower bounds and Remark 7 located the source and the above recent follow-ups, with no directly verified exact prior proof. Specialist registry coverage remains incomplete and novelty provisional. Scalar spectral Jensen, Cauchy–Schwarz and minmax are classical tools and not new inventions. The new candidate is their direct combination solving the explicitly stated bound and giving an improved finite spectral compression guarantee.

This companion is independent of the arbitrary-measurable Weyl proof at paper.md. The latter is the source's separate measurable-support asymptotic question. The present finite-index lower bound uses open observation subregions supporting Dirichlet test functions, not a local eigenbasis for an arbitrary positive-measure set with empty interior.

## 2. Theorems
Let Ω be a bounded open subset of R^d, d≥1, and let ω⊂Ω be any nonempty open subset (both may have irregular boundary or multiple components). A is the positive Dirichlet Laplacian on Ω, defined by the closed energy form q(f)=∫Ω|∇f|² on H_0^1(Ω). Its eigenvalues are positive with compact inverse. Let A_ω be the analogous operator on ω, with increasing eigenvalues ℓ_k=λ_{ω,k}, ordered including multiplicity. Let P_ω be multiplication by 1_ω on L²(Ω), and
   X(T)=∫_0^T e^{−tA} P_ω e^{−tA}dt,   0<T≤∞ .
Define F_T(ℓ)=(1−e^{−2Tℓ})/(2ℓ) for finite T and F_∞(ℓ)=1/(2ℓ). It is positive decreasing for ℓ>0 by its integral representation.

**Theorem A.** For every k≥1 and any 0<T≤∞,
   F_T(ℓ_k) ≤ μ_k(X(T)) ≤ F_T(λ_k(A)).
In particular μ_k(X(∞))≥1/(2ℓ_k), improving source Eq(23) to the exact coefficient 1/2 and proving the source Remark 7 as stated in its tiled rectangle setting. If Ω=ω equality holds at both bounds for every k,T; therefore the lower coefficient cannot be uniformly increased over all observation geometry. For connected Ω with |Ω\ω|>0, the lower inequality is strict for each finite k and every T>0 (including ∞).

**Theorem B.** Define P_Λ=1_{A≤Λ} with Λ>0, and X_Λ(T)=P_Λ X(T)P_Λ on its range. For any k with ℓ=ℓ_k<Λ, its kth eigenvalue satisfies
   μ_k(X_Λ(∞)) ≥ { 1/(2ℓ),                   ℓ≤Λ/2,
                    2(Λ−ℓ)/Λ²,              Λ/2<ℓ<Λ. }          (G)
For finite T,
   μ_k(X_Λ(T)) ≥ (1−ℓ/Λ) F_T(ℓ).
Thus all k with ℓ_k≤Λ/2 obey the exact full infinite-time lower bound even after global spectral compression. By classical Dirichlet Weyl law, the number guaranteed by that criterion divided by rank P_Λ approaches 2^{-d/2}|ω|/|Ω| as Λ→∞; it is a guaranteed fraction, not a claim of the exact optimal nonpolluted fraction. The public source defines pollution relative to full-spectrum comparison bounds, not literal equality of each discrete eigenvalue. We guarantee lower localization by the same sharp bound and upper localization by the whole-domain upper bound; we do not assert exact agreement with μ_k(X).

## 3. Proof of A, one scalar inequality
Functions in H_0^1(ω) extend by zero to H_0^1(Ω), with equal L² norm and equal gradient energy. This follows from C_c^∞(ω) density, with no trace regularity requirement. For nonzero f in this subspace, put v=f/∥f∥. As v=P_ω v and ∥v∥=1,
   ∥P_ω e^{−tA} v∥ ≥ |⟨v,e^{−tA}v⟩|
     = ∫ e^{−tλ}dν_v(λ) ≥ exp(−t ∫λdν_v(λ))
     = exp(−t q(v)).
Here ν_v is the probability spectral measure of A at v; its first moment is precisely the form value because v∈D(A^{1/2}). Scalar Jensen applies to the convex exponential for every t≥0; no operator convexity claim is used. On squaring and integrating,
   ⟨v,X(T)v⟩≥F_T(q(v)).
Take E_k to be the span of the first k eigenfunctions on ω, extended by zero, and note q(v)≤ℓ_k for all unit v∈E_k. The max-min principle for positive compact X(T) gives μ_k≥F_T(ℓ_k). Compactness follows by positive domination by X_Ω(T)=F_T(A)≤1/(2A), and that same form inequality gives the upper bound. When ω=Ω, X(T)=F_T(A) exactly.

For strictness, if Ω connected and Ω\ω has positive Lebesgue measure, no nonzero global Dirichlet eigenfunction can vanish a.e. on Ω\ω: its interior real-analytic representative would vanish on a positive-measure set, hence identically, by the analytic zero-set property. Thus no unit v∈E_k is a global eigenvector. Its spectral measure cannot be concentrated at one eigenvalue (including eigenspaces of multiplicity >1), and strict scalar Jensen holds for every t>0. Integrating shows the lower form bound is strict for every v on the unit sphere of E_k. Compactness of that finite-dimensional sphere and continuity of ⟨v,X(T)v⟩ yield a uniform strict minimum above F_T(ℓ_k), establishing the stated strictness. This supplementary strict inequality does not require regular boundary or positive distance of ω from ∂Ω. It excludes complement-null cases deliberately.

For source rectangle Ω=Π(0,L_i), suppose ω contains a full open tile Π(m_iL_i/n,(m_i+1)L_i/n). This tile has Dirichlet eigenvalues exactly n² λ_k(Ω) by scaling and translation. By inclusion, ℓ_k≤n² λ_k(Ω). Theorem A yields μ_k(X∞)≥1/(2n² λ_k(Ω))=1/(2λ_{kn}) in the source's dilation notation. The stronger arbitrary-open-ω statement does not require selecting a tile. This is the precise source Remark 7 improvement, not an asymptotic-only estimate.

## 4. Proof of B, tail-energy accounting
Fix k with ℓ=ℓ_k<Λ, and consider the same E_k. For unit f∈E_k, w=P_Λf, x=∥w∥². The high-frequency complement has energy at least Λ(1−x) because its frequencies are all >Λ, and q(f)≤ℓ. Thus
   x≥1−ℓ/Λ>0,    q(w)≤ℓ−Λ(1−x)=:D(x),    q(w)/x≤ℓ.
The last inequality follows because ℓ<Λ and x≤1. In particular P_Λ restricted to E_k is injective and its image is k-dimensional. Since P_Λ commutes with the heat semigroup, and f=P_ω f, Cauchy–Schwarz gives
   ∥P_ω e^{−tA}w∥≥ |⟨f,e^{−tA}w⟩|
       = ⟨w,e^{−tA}w⟩ ≥ x exp(−t q(w)/x),
the last by spectral Jensen at w/√x. Integrating, and dividing by ∥w∥²=x,
   ⟨w,X_Λ(T)w⟩/∥w∥² ≥ x F_T(q(w)/x)
        ≥ (1−ℓ/Λ)F_T(ℓ) .
For T=∞ retain the sharper energy accounting:
   ⟨w,X_Λ(∞)w⟩/∥w∥² ≥ x²/(2q(w)) ≥ x²/[2(ℓ−Λ+Λx)].
The denominator is strictly positive because q(w)>0. Put d_0=1−ℓ/Λ∈(0,1); we minimize x²/[2Λ(x−d_0)] on d_0<x≤1. Its derivative has the sign of x−2d_0. If d_0≥1/2 the function is nonincreasing to x=1, minimum 1/(2ℓ). If d_0<1/2 the unique minimum at x=2d_0 yields 2d_0/Λ=2(Λ−ℓ)/Λ². The two agree at ℓ=Λ/2. These estimates hold for all unit f∈E_k and hence all nonzero w in its projected image by scaling. Minmax proves (G).

For upper comparison, X_Λ(T)≤P_Λ F_T(A)P_Λ, whose kth eigenvalue equals F_T(λ_k(A)) whenever k≤rank P_Λ. Thus (G) with ℓ≤Λ/2 puts exactly these indices within the same full lower/upper comparison envelopes, independent of discretization dimension.

By the ordinary Dirichlet Weyl law for bounded open sets, rank P_Λ~C_d|Ω| Λ^{d/2} and #{k:ℓ_k≤Λ/2}~C_d |ω|(Λ/2)^{d/2}. The guaranteed asymptotic fraction follows. Classical Dirichlet Weyl law itself is prior, and all that is needed for this fraction. The finite-horizon bound is explicitly not claimed sharp on spectral compression.

## 5. Limits and possible follow-ups
The theorem is an all-index statement for any open observation subset, and an upper/lower comparison for exact spectral compressions. It applies to the same continuous Dirichlet heat model as the original source and its recent follow-up. For arbitrary measurable ω of positive measure without H_0^1-supported functions, do not invent an interior subdomain: use the separate Weyl-law theorem only. If a measurable set happens to admit a chosen k-dimensional subspace of H_0^1(Ω) supported there, the same abstract form proof gives a corresponding bound with its maximal Rayleigh quotient, but no universal such subspace is asserted. No claim about boundary control, pointwise observation, nonselfadjoint generators, numerical Galerkin schemes other than spectral compression, or physical hardware. The theorem does not resolve exact finite-dimensional pollution distribution, but improves the guaranteed range at sharp source constant.

Independent audit should check source Remark 7 and later Remark 2, tile scaling multi-index notation, Jensen scalar only, extension form equality, spectral tail energy, injectivity, projection identity and elementary minimization. Publication and attribution review remain separate.
