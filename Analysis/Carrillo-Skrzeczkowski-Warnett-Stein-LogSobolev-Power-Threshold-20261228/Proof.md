# Stein-log-Sobolev regularity gap and polynomial-tail weight conjecture: exact negative and positive power regimes

Internally independently audited theorem; no empirical algorithm or device claims. External priority remains provisional.

## 1. Exact source and prior

J. A. Carrillo, J. Skrzeczkowski, J. Warnett, *The Stein-log-Sobolev inequality and the exponential rate of convergence for the continuous Stein variational gradient descent method*, current arXiv:2412.10295v1 https://arxiv.org/abs/2412.10295; HTML https://arxiv.org/html/2412.10295v1 directly checked, only v1 submitted Dec 13, 2024. Their Eq(1.4) asks generalized inequality
  lambda [KL(rho||pi)]^alpha <= D_K²(rho||pi)
for alpha>=1. Thm1.4(F1) gives failure for Gaussian target exponentially weighted K=e^{V/2} k(x-y)e^{V/2}, assuming Fourier decay order r>1+d/2; commentary after Thm1.4 explicitly leaves C^s regularity gap s∈(1,d+1] open. Thm1.4(F2) prints failure for K(x,y)=(1+|x|^beta)f(x)k(x-y)(1+|y|^beta)f(y), f bounded, k∈L^r, r∈[1,infty], beta<(2−1/(2r))d+1 and alpha>=1. Commentary explicitly conjectures failure for all beta≥0,r≥1 and necessity of exponential weights. Their §5.2 uses p=2r/(2r−1) and actually needs beta<d+1−d/p=1+d/(2r), not printed range. The Pith machine review dated August 11, 2026 (https://pith.science/paper/2412.10295, Objection 2) already identified this exact arithmetic mismatch; we credit that prior diagnosis. The arithmetic discrepancy alone does not prove theorem false; our explicit positive Bessel-weight inequality below shows the printed general-alpha statement fails.

Their affirmative exponential-weight quadratic-Fourier theorem Thm1.1(B) is prior and explicitly imported in our compact-perturbation proof; not claimed here. Their latest same-author follow-up arXiv:2605.03627v1 https://arxiv.org/html/2605.03627v1 Thm2.7/Remark2.8 restates old weighted SLSI and uses it for concentrated kernels, while §1 notes unweighted local limit asymptotic behavior open. It does not present our polynomial-power theorem. Earlier Duncan, Nüsken, Szpruch, *On the geometry of Stein variational gradient descent*, JMLR24 (2023) https://www.jmlr.org/papers/volume24/20-602/20-602.pdf Remark38 linearization, Lemma39 C^{1,1} and diagonal derivative integrability (42) imply zero Stein gap via compactness, Cor42 translation-invariant special failure, Example1 weighted Matérn local affirmative d1. These are prior mechanisms. Their Lem39 does not cover the Gaussian-exponential weight considered in F1: for smooth K=e^{V/2}k(x-y)e^{V/2}, mixed-derivative diagonal after multiplying by π includes k(0)|∇V|²/(4Z) minus Δk(0)/Z, nonintegrable over R^d when k nonzero and V quadratic (the first-derivative terms in (42) cancel). It can cover smooth polynomial weights but does not settle rough k or general KL powers. Current ordinary exact/source-text and specialty indexed searches no matching F1 complete/F2 power dichotomy, direct internal repo exact ID 2412.10295 returned no matches. Provisional prior only.

Our conclusions:
* F1 full regularity gap: in d>=2 EVERY continuous finite positive definite translation base k fails for all alpha>=1; in d=1 every such k differentiable at zero fails for all alpha>=1. In particular all s>1 in source F1, even WITHOUT the L1+L2 assumption. For d1 source positive weighted Bessel cusp k~exp(-c|x|) at alpha1 shows differentiability boundary sharp for the existence of kernels. For d>=2, a singular non-finite base k is necessary for any generalized power. This is stronger than pointwise Fourier decay.
* F2 full conjecture for ordinary SLSI alpha=1, and all 1<=alpha<2: failure for every polynomial exponent beta≥0 and every r∈[1,infty] as source class, even for fixed standard Gaussian target, using tiny translated admixtures.
* At alpha>=2, suitable polynomial weights and Bessel convolution actually work for every density of finite Bessel Stein score. In particular at alpha=2 and d>=2 there are examples INSIDE the printed F2 failure parameter range. Thus sharp existence boundary for generalized powers across polynomial-weight class is alpha=2, not necessity of exponential weights for every alpha. No exact minimum required polynomial exponent claimed. Ordinary alpha=1 conjecture affirmative; all-alpha version false.

## 2. Model and score

Standard Gaussian target π(x)=(2π)^(-d/2)e^{-|x|²/2}, V=|x|²/2. For a real weight w and real translation-invariant scalar kernel k positive definite in the sense appropriate to its distribution, positive definite K=w(x)k(x-y)w(y), the score is
  F_w(rho)=w(∇rho+x rho),
and D_K²=∫ F_w·(k*F_w), or Fourier quadratic form ∫ |hat F_w|² dμ_k. Fourier convention e^{-2πiξ·x}. This follows exactly from source Eq(1.2) with π∇(rho/π)=∇rho+rho∇V. For standard Gaussian w=e^{V/2}, wπ is smooth positive Gaussian multiple. For any nonzero smooth compact φ, score of π(1+φ) is wπ ∇φ. Affine normalizations of Gaussian target preserve F1 conclusion (linear transforms of frequency and Bochner measure); standard target sufficient for F2 source counterexample, whose own proof fixes V=|x|².

## 3. F1: fixed positive entropy high-frequency local perturbations

Let k be any ordinary finite continuous real positive definite translation kernel. By Bochner k(x)=∫e^{2πi ζ·x} μ(dζ), μ finite nonnegative symmetric, total k(0). Choose real χ∈C_c^infty nonzero and ψ∈C_c^infty with ∫πψ=1. For ξ in annulus R≤|ξ|≤2R define c_ξ=∫πχ cos(2π ξ·x), and φ_ξ=χcos(2π ξ·x)−c_ξψ. Thus ∫πφ=0, uniformly bounded, cξ decays faster than any inverse power of R by Fourier Schwartz. Fix epsilon>0 sufficiently small that ρξ=π(1+epsilon φξ) lies between π/2 and 3π/2 pointwise for every ξ. These are smooth strictly positive probability densities. Relative entropy is uniformly bounded below away from zero as R→infinity: (1+εφ)log(1+εφ)−εφ≥C ε²φ² on bounded |εφ|≤1/2, and ∫πφ²→(1/2)∫πχ²>0 by Riemann–Lebesgue uniformly as |ξ|→infinity. Thus every fixed positive power of KL is bounded below.

Score Fξ=epsilon e^{V/2}π∇φξ is compact supported smooth, whose Fourier transform is a sum of translates of fixed Schwartz functions times factors of order R, plus rapidly small correction. For every integer N large enough,
  |hat Fξ(ζ)|² ≤ C_N R²[(1+|ζ−ξ|)^(-N)+(1+|ζ+ξ|)^(-N)] + C_N R^(-N)(1+|ζ|)^(-N).
All constants uniform ξ annulus; derivative cos produces frequency factor, derivative χ lower order, correction coefficient Schwartz. Jensen/sum-of-squares for finite terms yields bound.

Average D_K² over ξ uniform on annulus A_R of volume c_d R^d, use Fubini since nonnegative μ. For ζ with |ζ|<R/2, every |ζ±ξ|>=R/2, so contribution O(R^{2−N}) μtotal. For |ζ|≥R/2, integrating translated profile over annulus ≤∫R^d(1+|z|)^(-N)dz, divide by volume, bound O(R^{2−d}) μ(|ζ|≥R/2). Correction negligible. Thus
  avg_{ξ∈A_R} D²(ρξ||π) <= C_N R^{2−N} μtotal + C R^{2−d} μ(|ζ|≥R/2)+O(R^(-N)).
For d>=2 RHS→0 since μ finite and tail→0. Select ξ_R with D²→0, while KL^alpha≥const, contradiction to any positive lambda for every alpha>=1 (indeed every alpha>0).

For d=1, assume k differentiable at zero. Evenness gives derivative zero; hence k(0)−k(t)=o(|t|). Nonnegativity of μ and integral cosine give
  ∫_0^{1/R}[k(0)−k(t)]dt = R^-1∫ [1− sin(2πζ/R)/(2πζ/R)] μ(dζ).
The bracket >=1−1/π>0 on |ζ|≥R/2, so μ(|ζ|≥R/2)=o(1/R). (Left integral o(R^-2).) This makes preceding avg bound vanish in d1 too. No need finite spectral first absolute moment. The same proof gives an exact necessary tail condition for d1 if SLS positive: μ(|ζ|≥R/2)≳1/R for all large R. In particular k cannot be differentiable at zero. All smooth relative-density tests satisfy source regularity variations with any finite convolution score. The source positive theorem already provides one-dimensional continuous nondifferentiable weighted Bessel k with SLSI alpha1 (quadratic frequency decay), while d>=2 its Fourier tail need not be finite measure; no contradiction.

## 4. F2 negative for every beta,r, 1<=alpha<2

Let w(x)=(1+|x|^beta)f(x), f bounded measurable, any beta≥0. Let k∈L^r(R^d), 1<=r<=infty, with K positive definite as source. For each R let χ_R be a translated fixed nonnegative C_c^infty probability bump supported in ball B(Re1,1). Choose p_R=e^{-R²/4} and smooth positive probability ρ_R=(1−p_R)π+p_Rχ_R. Its score exactly
  F_w(ρ_R)=p_R w(∇χ_R+xχ_R)
because equilibrium score zero, no derivative of f needed. Let s=2r/(2r−1)∈[1,2] with endpoint r=infty interpreted s=1. Young and Hölder as source Eq5.5 yield
  D²<=||k||_r ||F_w||_s² <= C p_R² R^{2(beta+1)}
for R large, since bump support |x|≤R+1 and norms fixed. Absolute integral bound holds even when k sign-changing.

Let E_R=B(Re1,1) and q_R=π(E_R)≤C e^{-(R−1)²/2}=o(p_R). Set a_R=ρ_R(E_R)≥p_R, <=p_R+q_R. Data processing relative entropy to indicator E_R gives KL≥a_R log(a_R/q_R)+(1−a_R)log((1−a_R)/(1−q_R)). Since a_R≥p_R≫q_R, the first term ≥p_R log(p_R/q_R) (monotone here), second ≥−a_R. Thus KL≥c p_R R² for large R. Finite KL (Gaussian plus smooth compact bump) and finite score. Consequently
  D² / KL^alpha <= C p_R^{2−alpha} R^{2beta+2−2alpha} ->0
for every fixed 1<=alpha<2. No polynomial degree bound or kernel extra regularity. In particular alpha=1 source F2 conjecture true. This does not assert no convergence for particular initial data, merely no uniform inequality. For alpha>=2 the same argument fails precisely because tiny mixture mass changes the power counting; next section proves a positive theorem.

## 5. Polynomial-weight positive theorem for alpha>=2

For every d>=1 and alpha>=2 fix B>d/2+max(2,alpha) (inclusive B=d/2+alpha possible for alpha>2 with same argument). Let w(x)=(1+|x|²)^{B/2}. This is literally source polynomial-weight ansatz with beta=B and f=w/(1+|x|^B) bounded and positive. Let k_Bessel be the inverse Fourier of (1+|ξ|²)^−1, positive definite, nonnegative integrable (heat-kernel mixture ∫_0^infty e^{-t} exp(-t|ξ|²)dt in Fourier, positive normalized Gaussians in space; total L1 mass 1). In particular r=1 allowed. In dimension d>=2 this is singular at origin; no finite continuous base assumption. Define Bessel score by D²=||F_w||_{H^-1}² with H^-1 Fourier weight (1+|ξ|²)^−1 (equivalent standard Sobolev norm). For every probability density rho for which F_w(rho) as distribution belongs to H^-1, we prove
  KL(rho||π)^alpha <= C(d,B,alpha) D².      (5.1)
All constants fixed independently rho. Infinite score cases do not obstruct inequality. For smooth rho where source ordinary double-integral interpretation is absolutely finite, it equals the Bessel norm: truncate F_w by smooth compact cutoffs, H^-1 energies uniformly bounded by absolute integral, pass weakly to distributional F_w and use dominated convergence for pair integral (norm identification follows strong H^-1 Cauchy via tail double integral). Thus (5.1) covers source natural finite energy class, not only bounded warm ratios.

### 5.1 Weighted gap modulo invariant mass

Write g=w(rho−π), and b(x)=∇log w=B x/(1+|x|²). Then F_w=D_w g:=(∇+x−b)g in distributions. We first prove, on the domain g∈L² and D_wg∈H^-1, the gap
  ||g||₂ <= C (||D_wg||_{H^-1}+|∫ g/w|).       (5.2)
Here 1/w∈L² since B>d/2. D=∇+x is the Gaussian source Thm1.1(B) operator after choosing V=V0=|x|² and auxiliary ρ'=g e^{-|x|²/2}; (B) applies to arbitrary L¹ not necessarily probability, since auxiliary ρ'∈L¹ by Cauchy, weighted g∈L², xg∈H^-1 from Dg−∇g, exactly their (H). It supplies
  ||g−τ(g)e^{-|x|²/2}||₂ <= C||Dg||_{H^-1},
where τ is the bounded linear Fourier ball functional source Eq(1.9). Kernel Fourier (1+|ξ|²)^−1 satisfies all source (1.10) hypotheses. Real g used; signed rho' permitted as source wording of B.

The vector multiplication M_b:L²→H^-1 is compact: on a fixed bounded ball restriction of H¹ test functions is compact into L² (Rellich), hence dual inclusion of localized L² into H^-1 compact, then multiply bounded b. Outside large ball sup|b|→0, tail operator norm→0, so norm limit compact.

If no gap on mass-zero subspace, choose real g_n with ||g_n||₂=1, ∫g_n/w=0 and ||D_wg_n||→0. Then Dg_n=M_bg_n+o_{H^-1} converges strongly on subsequence by compactness. τ(g_n) bounded so subsequence converges in R; source coercivity on differences implies g_n Cauchy L². Limit g has norm1, mass zero, D_wg=0 in distributions. But D_wg=w e^{−|x|²/2} ∇[g/(w e^{−|x|²/2})] locally, so g=C w e^{−|x|²/2}; mass zero gives C=0 contradiction. Extend to arbitrary mass by subtracting (∫g/w)wπ, which has mass1 under linear functional and D_w(wπ)=0. This proves (5.2).

### 5.2 Removal of a priori L² assumption for probability density

Let F=D_wg∈H^-1 distribution, g=w(rho−π) initially only L¹loc (and tempered). For z∈Z^d or arbitrary centers, L¹ norm on fixed-radius ball ≤C(1+|z|)^B since rho,π probabilities. Choose integer s0>d/2, cutoff supported in ball radius2 gives localized H^{-s0} bound by L1 norm, from Fourier |\hat f|≤||f||₁ and integrable weight. Use s0 nested smooth cutoffs inside this ball down to a fixed smaller radius (e.g. 1, choose lattice mesh smaller if necessary). If larger cutoff g∈H^{-s}, s>=1 integer, for inner cutoff χ:
  ∇(χg)=χF−χ(x−b)g+∇χ g.
Multiplication by compact smooth coefficients with derivatives to order s bounded polynomially in (1+|z|) is bounded on H^{-s} by duality to H^s. Use larger cutoff equal1 on support of these coefficients. χF∈H^-1⊂H^-s uniformly in translates. Then χg and its gradient in H^-s imply χg∈H^{1−s} by Fourier inequality, with polynomial local bound. Iterate s0 steps to local L². All derivative bounds of b smooth bounded, x polynomial, fixed translated cutoffs. Consequently ||g||_{L²(B(z,1))}≤C(1+|z|)^N(1+||F||H^-1) for some finite N, enough to sum after sufficiently fast polynomial damping.

Choose integer M with 4M>2N+d, and define j_eps(x)=(1+eps|x|²)^−M, eps>0. Then g_eps=j_eps g∈L² for each fixed eps by preceding local growth. Distributionally
  D_wg_eps=j_eps F+(∇log j_eps)g_eps.
The multiplier j_eps has uniformly bounded W^{1,infty} for 0<eps≤1, hence on H^-1. |∇log j_eps|<=M sqrt(eps). Thus g_eps in domain of (5.2), ||D_wg_eps||H^-1≤C_M||F||+M sqrt(eps)||g_eps||₂, and |∫g_eps/w|=|∫j_eps(rho−π)|≤2 (indeed tends0 by DCT). Apply (5.2), take eps small so commutator absorbed, giving uniform ||g_eps||₂ bound. Fatou as eps↓0 proves g∈L². Now actual mass ∫g/w=0, so sharpen (5.2) to
  ||w(rho−π)||₂<=C||F_w(rho)||H^-1.       (5.3)
No hidden finite-moment assumption on rho. Finite Bessel score forces the weighted L² regularity used next.

### 5.3 Entropy controls

Let M=||g||₂. The pointwise relative integrand L(a,p)=a log(a/p)−a+p, a>=0, p=π(x)∈(0,1], is bounded above by |a−p|(1+|log p|+log_+a): for a<p drop a log(a/p)≤0; for a>=p integrate derivative log(s/p) bounded by log(a/p). ∫L=KL by probability normalization (finite follows below). Since |logπ|≤C(1+|x|²), B>d/2+2 and Cauchy–Schwarz give
 ∫|ρ−π|(1+|x|²) <= M [∫ (1+|x|²)^2/w²]^(1/2) <=CM.
Also log_+ρ≤C√ρ for ρ≥0, ∫ρ=1, so ∫|ρ−π|log_+ρ≤C||ρ−π||₂<=CM. Therefore
  KL<=CM.       (5.4)
For M≤1 and alpha>=2, KL^alpha<=C M^alpha<=C M².

For M>=1, ||wρ||₂<=M+||wπ||₂<=CM. Relative entropy expansion KL=∫ρ logρ +const+(1/2)∫|x|²ρ. Since ∫ρ=1, Jensen ∫ρ logρ≤log∫ρ²<=C+2log M. The negative part integrable by finite second moment (from wρ bound) or previous pointwise relative integrand integrability. For R>=1 split
 ∫|x|²ρ <=R²+CM[∫_{|x|>R}|x|^4/w²]^(1/2)
          <=R²+CM R^{d/2+2−B}.
Take R=M^{1/(B−d/2)}≥1, yielding moment ≤C M^{2/(B−d/2)}. Thus KL≤C[1+log M+M^{2/(B−d/2)}]≤C M^{2/alpha} as B−d/2>=alpha. Hence KL^alpha<=CM² for M>=1 also. Combine (5.3) to prove (5.1). No claim sharp degree B, only existence at all alpha>=2.

## 6. Exact printed F2 contradiction and power interpretation

For r=1 the printed Thm1.4 F2 failure interval is beta<3d/2+1. At alpha=2 and any d>=2 choose B strictly between d/2+2 and 3d/2+1 (nonempty since d>1), e.g. d=2, B=7/2, r=1. The Bessel convolution and polynomial weight of section 5 meet precisely K ansatz, f bounded, k integrable, beta=B in printed failure interval. Yet (5.1) gives positive lambda for Eq(1.4). Thus literal arXiv v1 printed generalized-power F2 statement false. The paper §5.2 actual heavy-tail argument requires beta<d+1−d/p=1+d/(2r), as directly verified; our example does NOT contradict that smaller interval. No claim about a later corrected edition (latest checked v1). If authors' conjecture was intended solely for SLS alpha=1, section4 proves it affirmatively; if intended all alpha>=1 as surrounding Eq1.4/Thm1.4 wording, section5 disproves and identifies the exact boundary for existence. The negative F2 result uses fixed standard Gaussian target; positive example same target, so no target mismatch. These inequalities alone do not prove existence/wellposedness of associated nonlinear SVGD flow, discrete/particle convergence, or practical solver performance.

Review requests: verify actual source printed beta/r and Thm1.1(B) arbitrary signed functions; independent Fourier annulus averaging especially d1 derivative tail; check finite-score bootstrap, domain compact perturbation and overall entropy proof; direct recent prior search.