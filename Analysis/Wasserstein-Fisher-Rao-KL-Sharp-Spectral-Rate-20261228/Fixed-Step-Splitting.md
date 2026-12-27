# Fixed-step W/FR splitting: exact spectral rates and non-Gaussian ordering mechanism

Internally independently audited companion; external priority remains provisional. Parent exact15028B DomingoEnrich-Pooladian-Crucinio-Pathiraja-WassersteinFisherRao-KL-Exact-Additive-SpectralGap-Rate-AllReversibleTargets-Nonconvex-WarmRatio-Quantitative-AsymptoticProfile-NoCompactWarmStart-Review-20261228.md. Source Crucinio–Pathiraja, *An operator splitting analysis of Wasserstein–Fisher–Rao gradient flows*, latest arXiv2511.18060v3 (Sep16 2026) https://arxiv.org/pdf/2511.18060. Section3 Lemma3.1 and Prop3.2 already give exact Gaussian flow/split asymptotic ratios and either ordering. Section4.2 Prop4.2 gives sufficient conditions for log-concave W-FR acceleration in bounds using one-step variational formulas; §5 explicitly notes step-size choice/generalization open and assumes exact subflow evaluations. Their log-concavity convergence material now arXiv2609.18118v1. We credit these and do not claim first splitting acceleration. New result exact fixed-step bottom spectral coefficient for arbitrary reversible target with positive bounded ratio, plus universal cubic small-initial perturbation comparison in terms of skewness of a gap eigenfunction, and explicit non-Gaussian target showing either strict ordering even for same target with opposite initialization. Direct title/ID/spectral-profile searches incl indexed specialty (WRS, LTS, Hexagon, certXiv, aiXiv, AIProofWatch) no same result; live exact2511.18060 query empty. Parent prior Mustafi–Mukherjee 2605.23879 oscillation and others credited. No computational-runtime/particle-discretization claims.

## 1. Exact splitting conventions and all bounded initial profiles

Let P_t=e^{-tA} be conservative self-adjoint Markov semigroup in L²(π) with probability π, bottom spectral value λ≥0 on H0 as in parent. For source's reversible diffusion, P_t is the pure Wasserstein KL flow on density ratio u=ρ/π. The pure Fisher–Rao flow over Δ>0 is exactly F_Δ(u)=u^a/Eπu^a, a=e^{-Δ} (prior explicit FR solution). Both operators preserve mass and positivity. Set sequences u_n^WF=(F_Δ∘P_Δ)^n u0 and u_n^FW=(P_Δ∘F_Δ)^n u0. Model time nΔ is source normalization; neither is a 2nΔ comparison. Take 0<ℓ≤u0≤M, mass1, write h_n=u_n−1, σ=1+λ. 

For each order, ||h_n||∞=O(e^-nΔ), ||h_n||₂=O(e^-σnΔ), and

 e^{σnΔ}h_n→A_order in L²(π), where
 A_order=P_λ h0+Σ_{j≥0}e^{σ(j+1)Δ}P_λ N_order(h_j).            (1)

Here h_{j+1}=e^{-Δ(A+I)}h_j+N_order(h_j) is the exact nonlinear remainder equation. Convergence of the sum absolute in L², P_λ possibly zero; no isolated eigenvalue required. In particular e^{2σnΔ} KL(u_nπ||π)→(1/2)||A_order||₂²; same prefactor q/2 for finite Rényi q≥1 and reverse KL prefactor1/2. This is the same worst possible spectral exponent as exact WFR, not a universally better exponent; order changes asymptotic constants. If λ has no eigenfunction, sharpness in exponent sense follows via narrow band as in parent, detailed below.

For each step P preserves max/min ratios by positivity and constants, while F multiplies log oscillation by a. Since mean1 lies between essential infimum/supremum, both orders obey ||logu_n||∞ ≤ a^n log(M/ℓ); hence ||h_n||∞≤C a^n. For small perturbation h0=bφ, bounded fixed φ, mean0, this C=O(|b|). 

Taylor of pure FR at 1 (mean-zero input h) gives

 F_Δ(1+h)−1= a h + Q(h) + R(h),
 Q(h)= a(a−1)/2 [h²−Eπh²],
 ||R(h)||₂≤C ||h||∞² ||h||₂,                               (2)

for small sup norm. Indeed numerator expansion to order2 with pointwise error≤C|h|³, denominator 1+a(a−1)Eh²/2+O(E|h|³) bounded away from0, division gives (2). On any fixed positive bounded ratio interval, the linear remainder is bounded by C||h||∞||h||₂ directly from Taylor to order1 and normalization; constants depend on Δ and initial ratio, uniform in n. Thus by L∞ and L² contractions,

 N_WF(h)=Q(P_Δ h)+R(P_Δ h), 
 N_FW(h)=P_Δ Q(h)+P_Δ R(h),

with ||N_order(h_n)||₂≤C e^-nΔ||h_n||₂. Discrete variation of constants (linear norm e^-σΔ on H0) and elementary product Gronwall yield e^{σnΔ}||h_n||₂≤C'||h0||₂ because Σe^-nΔ<∞. Consequently rescaled forcing in (1) is absolutely summable. Spectral theorem gives strong limit e^{-nΔ(A−λ)}→P_λ; dominated summation in the discrete Duhamel formula proves (1). Divergence profiles follow Taylor as in parent. For small b, nonlinear remainder O(b²e^{-(σ+1)nΔ}) uniform n. If P_λ nonzero choose bounded φ with P_λφ≠0; then A_order=bP_λφ+O(b²) nonzero small b. For spectral bottom continuous, restrict discrete Duhamel to Q_[λ,λ+δ], multiply by e^{nΔ(A+I)} there; remainder norm series O(b²) Σ e^{-(1−δ)nΔ} summable for δ<1. Initial projected vector nonzero order b, so ||h_n||₂≥c e^{-(σ+δ)nΔ}. This proves optimal exponent for both orders, exactly as continuous proof.

## 2. Universal cubic ordering rule for small eigenmode initial data

Assume now λ>0 and a bounded real gap eigenfunction φ∈H0, Aφ=λφ, normalized if desired but not required. Fix Δ>0 and u0=1+bφ (both signs sufficiently small, positivity). The parent exact continuous profile coefficient is

 A_exact=bφ−b² C_exact P_λ(φ²)+O_L²(b³),   C_exact=1/[2(1+λ)].

The split coefficients are
 A_WF=bφ−b² C_WF P_λ(φ²)+O_L²(b³),
 A_FW=bφ−b² C_FW P_λ(φ²)+O_L²(b³),
 C_WF=e^{-λΔ}(1−e^{-Δ})/[2(1−e^{-(1+λ)Δ})],
 C_FW=(1−e^{-Δ})/[2(1−e^{-(1+λ)Δ})].                        (3)

Derivation with uniformly controlled errors: from discrete Duhamel and O(b² e^{-(σ+1)jΔ}) remainder, h_j=b e^{-σjΔ}φ+O_L²(b²e^{-σjΔ}), uniformly over j≥0. Also ||h_j||∞≤C|b|e^-jΔ, and the linear approximation bounded by C|b|e^-σjΔ. Difference of their squares in L² is therefore O(|b|³e^{-(σ+1)jΔ}); analogous after P_Δ by contraction. Inserting in (2), true cubic Taylor errors O(|b|³e^{-(σ+2)jΔ}) are even smaller. Thus after multiplying by e^{σ(j+1)Δ} all error terms are O(|b|³e^-jΔ), summable uniformly. Leading quadratic in (1) for WF is a(a−1)/2 b² e^{-2σjΔ}e^{-2λΔ} P_λ(φ²), and FW has e^{-λΔ} instead of e^{-2λΔ}. Center mean subtraction in Q does not affect P_λ (λ>0). Sum geometric with prefactor e^{σΔ} and ratio e^{-σΔ} yields (3) exactly. No simple eigenvalue assumption.

For continuous parent, N(h)=−1/2(h²−Eh²)+O_L²(||h||∞²||h||₂). Continuous Duhamel similarly gives h(s)=b e^-σs φ+O_L²(b² e^-σs), and L∞ comparison as above. Difference of squares and cubic errors rescaled integrable O(|b|³ e^-s). Insert in parent coefficient, integrate −b²/2∫e^-σs ds. This proves exact coefficient expansion with rigorous error for fixed Δ, not a formal Taylor in time step.

Compare constants: 2 C_FW = ∫_0^Δ e^-s ds / ∫_0^Δ (1+λ)e^{-(1+λ)s} ds >1/(1+λ) because e^-s>e^{-(1+λ)s} interior. For WF, e^-λΔ e^-s < e^{-(1+λ)s} there, giving reverse strict inequality. Thus C_WF<C_exact<C_FW for all Δ>0, λ>0.

Let m3=Eπφ³. Taking squared norms in each coefficient formula gives exact late-time KL prefactor
 K_order(b)=(1/2)b²||φ||₂²−b³ C_order m3+O(b⁴),
 because ⟨φ,P_λφ²⟩=⟨φ,φ²⟩ and all profile remainder errors O(b³), squared norm cross with leading O(b) hence O(b⁴). Norm coefficient positive for small b≠0. Therefore if m3≠0:

 - if b³m3>0: K_FW<K_exact<K_WF,
 - if b³m3<0: K_WF<K_exact<K_FW.

For sufficiently small such fixed b, all inequalities strict and transfer to actual divergences at large n by dividing by common e^{-2σnΔ} (exact sampled at nΔ). Hence same non-Gaussian target can favor opposite order depending only on small initial bias. Any 'faster' means strictly lower asymptotic multiplicative constant in model time with same exponent, not wall-clock evaluation or arbitrary data; when m3=0 this cubic test inconclusive (e.g. symmetric odd first mode, Gaussian mean mode). 

## 3. Explicit smooth non-Gaussian diffusion with nonzero spectral skewness

Use reflecting [0,π_math] interval (the mathematical constant π in endpoints), invariant density p_ε(x)=Z_ε^-1 exp(−ε cos x). This is a genuine reversible diffusion with smooth positive nonuniform target and Neumann A_ε=−∂xx−ε sin x ∂x. For small ε>0, first positive eigenvalue simple, gap eigenfunction bounded. Normalize its analytic branch φ_ε to have uniform-L² projection on cos x equal to that of cos x (a nonzero scale; no need norm1). At ε=0, λ0=1, φ0=cos x. Standard simple-eigenvalue perturbation (or implicit function theorem on H² Neumann domain with fixed projection) gives C¹ in ε in H², indeed analytic. Justification: −ε sin x ∂x is A0-relative bounded with arbitrarily small relative bound by H¹ interpolation, common H² Neumann domain; simple isolated eigenvalue. Self-adjoint spectrum in weighted L²(pε), continuous gap stays first positive for small ε by minmax equivalence since pε/p0 uniformly→1. H² embedding in 1D gives uniform pointwise Taylor, including cubic expectation.

Write φ_ε=cos x+εψ+O_H²(ε²), λ_ε=1+ελ'+O(ε²). Differentiate (A_ε−λ_ε)φ_ε=0:
 (A0−1)ψ=λ' cos x−sin²x.
Uniform inner product with cos x gives λ'=0. Since sin²x=(1−cos2x)/2, solve with Neumann derivatives, orthogonality ⟨ψ,cos x⟩=0:
 ψ=1/2+cos2x/6.
Densities pε=p0(1−ε cos x+O(ε²)) as uniform mean cos=0. Weighted mean of φε vanishes by eigen-equation and positive eigenvalue. Third moment expansion:
 E_{pε} φε³
 = ε E_{p0}[3 cos²x(1/2+cos2x/6)−cos⁴x]+O(ε²)
 = ε[3(1/4+1/24)−3/8]+O(ε²)
 = ε/2+O(ε²)>0 for small ε.
Thus for either sign of b, small enough, the strict late-time ordering in §2 is rigorously realized in one fixed smooth non-Gaussian target, for every fixed Δ>0. Domain compact reflecting, not original Euclidean entire-space Gaussian case; abstract theorem includes all bounded-eigenfunction reversible diffusions for which the exact flows make sense. No claim unbounded Euclidean initial ratio, numerical discretization or physical implementation.

## 4. Scope

This strengthens source exact splitting asymptotics beyond Gaussian and beyond convexity under a bounded-ratio hypothesis. Prior one-step variational formulas and Gaussian ordering expressly credited; the new spectral mechanism gives all initial bounded ratios profiles, and a cubic sign criterion for small gap-mode data. No priority/external acceptance, no direct repository edit, no solver-runtime promise. Two independent mathematical and source audits passed.
