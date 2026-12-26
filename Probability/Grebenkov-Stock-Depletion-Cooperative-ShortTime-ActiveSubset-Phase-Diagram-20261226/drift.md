# Sharp cooperative stock-depletion phases for bounded drift and all exterior spheres

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256 `15fd07d326d55b2d91c36857641b7f36bad9fe9daf371652d7d07b9eaccda71d`. 


Internally audited companion to Grebenkov exact parent source SHA f2bd56ef7136ee35e4bd9e68d95aedd037a0b03775334e70ac534c5930bca6c9. Direct D. S. Grebenkov, *Depletion of resources by a population of diffusing species*, PRE105 054402 (2022), https://arxiv.org/pdf/2205.02449, §II.B misapplied single-particle Eq22/25, half-line A31 corrected in parent. In source §II.D printed p6 Eq30 exact 3D exterior sphere one-particle density credited; previous 2D exterior disk short-time prefactor cited there and in Grebenkov, *Statistics of boundary encounters by a particle diffusing outside a compact planar domain*, JPA54 (2021), DOI10.1088/1751-8121/abc9a3, Eq31 (single-particle). Source §III(iv) explicitly suggests drift diffusion and diversity of diffusivities, citing Grebenkov *An encounter-based approach for restricted diffusion with a gradient drift*, JPA55 045203 (2022), DOI10.1088/1751-8121/ac411a, arXiv2110.12181, full propagator spectral theory and constant drift interval. Those single-particle results, exact source Fourier formulas, and classical Girsanov/reflection principle are prior, not new claims. Here the full multiparticle cooperative thresholds and sharp prefactors hold for arbitrary fixed heterogeneous bounded smooth drifts on half-line; all-dimensional exterior spheres are included even though previous general smooth whole-boundary theorem covers only bounded-domain logarithmic CDF. No arbitrary curved-domain density asymptotic or physical device claim. Conventional direct prior search found those antecedents, no exact matching multiparticle phase result; specialist priority pending.

## 1. Statement

Let N independent one-dimensional normally reflected diffusions on [0,∞), each solving
 dZ_i=b_i(Z_i)dt+√(2D_i)dW_i+dL_i,
starting δ_i≥0, D_i>0 fixed, each b_i∈C¹([0,∞)) with b_i,b_i' bounded. Regulator L_i≥0 continuous increasing on Z_i=0, in length normalization. Fix ℓ>0, Q_N(t)=P(Σ L_i(t)>ℓ), U_N(t)=dQ_N/dt. Define for nonempty S
  A_S=ℓ+Σ_S δ_i, B_S=Σ_S D_i, I_S=A_S²/(4B_S),
  I=min_S I_S, M={S:I_S=I}, y_i^*=D_i A_S/B_S−δ_i.
All minimizing S include every δ_i=0 and have y_i^*>0, same algebra as parent. Define
  w_i(y)=exp[−∫_0^(δ_i) b_i(z)/(2D_i)dz−b_i(0)y/(2D_i)],
  W_S=∏_{i∈S} w_i(y_i^*).
Then
 Q_N(t) ~ √t e^(−I/t) Σ_{S∈M} W_S 2^{|S|} √B_S/(√π A_S),
 U_N(t) ~ t^(−3/2) e^(−I/t) Σ_{S∈M} W_S 2^{|S|} A_S/(4√(π B_S)).
Thus bounded drift does not change the exact active-set phase boundaries, only prefactors and tie probabilities. Identical δ,D particles have transitions ℓ=δ√(j(j+1)), irrespective of particle drifts (which now may differ). Conditional on rare depletion, active minimizing set probabilities proportional to first coefficients and local times concentrate at y_i^*; nonminimizing sets exponentially negligible. Fixed parameters N,ℓ,δ,D,b; no moving-parameter uniformity claimed. Proof supplies actual continuous time density.

## 2. Single regulator law under drift: uniform multiplicative estimates

Suppress index i. Reference driftless reflected BM Z^0 on half-line, regulator L^0, starting δ. Set V(z)=∫_0^z b(u)/(2D)du and Wpot(z)=b'(z)/2+b(z)^2/(4D); Wpot bounded, V globally Lipschitz. Standard Girsanov with bounded drift, Itô and regulator support give path density of drifted law relative to reference on [0,t]:
 Λ_t=exp[V(Z^0_t)−V(δ)−b(0)L^0_t/(2D)−∫_0^t Wpot(Z^0_s)ds].       (1)
Indeed starting from usual Brownian exponential ∫b(Z^0)/√(2D)dW−∫b²/(4D)ds and dZ^0=√(2D)dW+dL^0, Itô of V yields exactly (1). Novikov holds on finite time due bounded b. Let f_0(t,y)=(πDt)^(-1/2)e^(-(δ+y)^2/(4Dt)), y>0, known reference local-time density. Write w(y)=exp[−V(δ)−b(0)y/(2D)]. Under reference, conditional on L^0_t=y>0, the endpoint tail is
 P(Z^0_t>z | L^0_t=y)=exp{−[(δ+y+z)^2−(δ+y)^2]/(4Dt)}, z≥0.       (2)
To derive (2), let M=max_{s≤t}(-√(2D)W_s), X=√(2D)W_t. For m>0,x>−m, reflection principle yields density of endpoint and no crossing M≤m as φ_t(x)−φ_t(x+2m), φ_t Gaussian variance2Dt. Differentiate in m, giving joint density (x+2m)/(Dt) φ_t(x+2m) on x>−m. Substitute m=δ+y,x=z−m (then Z^0_t=z), and integrate over z≥given lower bound, obtaining 2φ_t(δ+y+z), normalized by 2φ_t(δ+y). This proves (2), including uniform validity y>0.

The tail (2) is bounded by exp(−z²/(4Dt)) independently of y. If Lipschitz constant of V is B, then E[|e^{V(Z^0_t)}−1| |L^0_t=y] ≤ B E[Z^0_t e^{B Z^0_t}|L^0_t=y]=O(√t) uniformly in y>0, by Gaussian tail integration. With bounded Wpot, (1) proves
 f_b(t,y)=w(y) f_0(t,y)(1+O(√t))                         (3)
uniformly all y>0 as t↓0, with constants depending only on fixed drift,D. This is a density version determined by regular conditional distributions; uniform estimate also valid a.e. which suffices for integrals. For δ>0 probability atom at0, a_b(t)→1 by path continuity; for δ=0 it is zero for each t>0 by absolute continuity and reflection reference. No other atoms because reference positive part absolutely continuous and (1).

## 3. Single crossing density via stopped absolute continuity

Let T_y=inf{t:L^0_t>y}, y>0. Reference reflection formula identifies it almost surely with first raw Brownian hit at −(δ+y), since Brownian immediately crosses level after hitting. At T_y<∞, L^0=y and Z^0=0; drifted law has same pathwise measurable crossing definition. Reference density
 u_0(t,y)=(δ+y)/(2√(πD)t^(3/2)) exp[−(δ+y)^2/(4Dt)].
Girsanov exponential is a martingale on bounded horizons; conditioning Λ_M on σ-field at T_y≤M gives Λ_T_y, by optional sampling. Therefore drifted hitting-time law on positive finite t has density
 u_b(t,y)=w(y)u_0(t,y) E_0[ exp(−∫_0^t Wpot(Z^0_s)ds) | T_y=t].
The expectation lies between e^(−||Wpot||∞ t) and e^(||Wpot||∞ t), whence
 u_b(t,y)=w(y)u_0(t,y)(1+O(t))                             (4)
uniformly y>0. For clarity continuous version exists on t,y>0: conditional raw distance to hitting level, starting a=δ+y>0 and conditioned first hit0 at t, is the 3D Bessel bridge to0 in time t, equivalently norm of 3D Gaussian Brownian bridge from vector (a,0,0) to0 with diffusion D. This standard first-passage bridge identity follows directly by multiplying killed half-line heat kernels φ_s(x−a)−φ_s(x+a) by eventual remaining first-hit density and dividing total hit density. The radial 3D kernel is x/a times the same killed kernel; conditioning endpoint to0 cancels the factors and gives exactly the first-hit bridge finite-dimensional laws. For common standard bridge sample path on [0,1], distance trajectory at scaled time s is norm of ((1−s)a,0,0)+√(2Dt) times bridge. It varies uniformly continuously in (t,y) locally. Reference Z^0 is continuous Skorokhod transform of raw driver distance minus y. Then t∫_0^1 Wpot(Z^0_{ts})ds depends continuously on (t,y) on each sample path because Wpot continuous and bounded. Dominated convergence proves continuity of expectation. Thus (4) holds in continuous version, not by differentiating a mere survival asymptotic. At y↓0 for δ=0, u_0→0 and bounded weight, and for δ>0 the bridge has positive start a and same continuity; needed domination near y=0 follows directly formula.

## 4. Multiparticle CDF and density

CDF: decompose exactly by nonempty active S containing all zero-distance indices; independent positive local-time densities and omitted atoms. By (3), finite product of weights w_i and uniform factors 1+O(√t). Flat Gaussian reduction from parent yields independent variables Y_i∼N(−δ_i,2D_it), positive-coordinate event sum>ℓ. Conditional on sum=s≥ℓ, residual centered Gaussian covariance O(t) and mean coordinates
 D_i(s+Σδ)/B_S−δ_i.
For minimizing S these are at least y_i^*>0 uniformly s≥ℓ. Thus conditional positive orthant event tends1 exponentially fast, sum overshoot s−ℓ has all moments O(t^k) by Gaussian tail ratio, and Y→y^* in probability conditional on sum>ℓ. Weights exponential linear in y, with fixed coefficients. They are uniformly integrable under this conditioning: for any fixed exponent magnitude C, E[exp(C(s−ℓ)) |s>ℓ] uniformly bounded and tends1 from Gaussian overshoot domination exp(−A_S v/(2B_St)); Gaussian residual exponential moments bounded too. On positive orthant |Y_i| sum=s; w product≤constant exp(C s), even without interior case, so for nonminimizing S conditional weighted expectation uniformly bounded. It follows all nonmin contributions exponentially negligible at rate gap, minimizing ones multiplied exactly by W_S. Omitted atoms→1. Apply parent Gaussian tail prefactor to prove CDF and conditional claims.

Density: independent-time formulation
 F(t_1,…,t_N)=P(Σ L_i(t_i)>ℓ).
Condition on all but particle i; if their sum≥ℓ, conditional contribution is 1 except possibly sum=ℓ, which is null because sum distribution has only atom at0 and ℓ>0. If sum<ℓ, conditional contribution is single crossing CDF at residual y=ℓ−sum>0. Partial differentiation gives
 ∂_i F= ∫_{Σ_{j≠i}y_j<ℓ} u_{b_i}(t_i,ℓ−Σy_j) ∏_{j≠i} law(L_j(t_j))(dy_j).
Justified by uniform boundedness of u_{b_i} on t in compact positive interval and residual y∈(0,ℓ], via (4) or exact bounded expectation formulation. Partial derivatives jointly continuous: t_j→t_j' implies joint weak convergence by sample path continuity, and integrand bounded continuous except sum=ℓ null at limit; dominated by uniform compact bound. At sum=0 boundary no issue. Thus derivative of Q_N diagonal equals sum over i of these integrals (classical chain rule). If starting on boundary, omitted atom zero; all relevant S same as CDF.

For each eligible active S and chosen crossing particle i∈S, integrate other active y_j>0 with sum<ℓ, set y_i=ℓ−sum. Use single formulas (3),(4) to replace integrand by product weights times flat densities, multiplied by
 u_0(t,y_i)/f_0(t,y_i)=(δ_i+y_i)/(2t)
and uniform 1+O(√t). All weights bounded above/below on simplex y_i≥0,sum ℓ. The parametrization using {y_j:j≠i} has same coordinate measure for each choice i: change of coordinate between omitted indices has determinant magnitude1 (linear substitution y_i=ℓ−Σ y_j). Thus summing crossing prefactors yields exactly
 Σ_{i∈S}(δ_i+y_i)/(2t)=A_S/(2t).
This is crucial: the whole flux integral for S equals, up to uniform relative 1+O(√t) and omitted atom factors,
 [A_S/(2t)] ∫_{positive simplex,sum y=ℓ} ∏ w_i(y_i) f_{0,i}(t,y_i) dy_{-i}.
Unweighted integral is 2^{|S|} Gaussian sum density at ℓ, 1/√(4πB_St) exp(−I_S/t), times conditional all-positive probability (same coordinate measure as convolution, no missing √j). For minimizing S the conditional vector Gaussian centered y_i^* all positive, covariance O(t), so integral weight tends W_S by bounded continuity. Nonmin S exponential gap by upper unweighted density and bounded weights. Thus flux contribution exactly yields prefactor in statement. This proof also supplies alternative shorter driftless density proof independent of parent differentiation of atom factors.

## 5. Exterior spheres in all dimensions

For ordinary reflected Brownian outside sphere radius R>0 in R^d, d≥2, entire sphere stock, radial gap Z=|X|−R solves scalar reflected diffusion with b(z)=D(d−1)/(R+z), regulator same as original unit normal local time (Itô radial formula near sphere). Drift and derivative bounded on z≥0. Then κ=(d−1)/2 and
  w_i(y)=[R/(R+δ_i)]^κ exp(−κy/R).
Thus same active subsets and all sharp source phase coefficients, multiplied at minimizing S by exp(−κℓ/R)∏_{i∈S}[R/(R+δ_i)]^κ. For identical δ,D, size j coefficient multiplies (R/(R+δ))^{κj}e^(−κℓ/R). For sole particle d=3 exact source Eq30 (Wpot=0) recovered from (4); d=2 known single asymptotic recovered. For all boundary starts δ_i=0, N all active, multiplier e^(−κℓ/R), source Eq24/26 correct at short times even in every dimension sphere. If δ>0, exact equivalence N times single in first phase ℓ<√2δ, failure at tie and beyond all dimensions. Source Fig2 uses ℓ=R, x_0=2R so δ=R, valid first-phase parameters.

Scope: distinct from parent arbitrary smooth bounded whole-boundary logarithmic theorem, here sharp density and coefficient in scalar normal/radial setting only. No assertion arbitrary partial targets or interior spherical center singular drift. General 1D bounded C¹ drifts include sign-changing and species-specific models, no potential confining assumption. All prior attributions provisional and external priority/acceptance unclaimed. 
