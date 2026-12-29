# Exact sharp spectral-gap infimum for every fixed reference density in generalized slice sampling

Frozen December 29, 2026. Primary Daniel Rudolf and Philip Schär, *Dimension-independent spectral gap of polar slice sampling*, Statistics and Computing 34 (2024), DOI 10.1007/s11222-023-10335-y, arXiv:2305.03685v2 https://arxiv.org/html/2305.03685v2. Source Definition 3.7 specifies Λ_k, Theorem 3.9 proves gap≥1/(k+1), Definition 3.10 specifies Π_{ρ0,k}, lines 403–404 ask about optimality, §4 lines 546–549 explicitly conjectures that for at least some fixed ρ0 the worst gap tends to zero as k→∞. We prove the exact infimum 1/(k+1) for EVERY fixed nonzero finite-valued measurable reference density on any fixed Euclidean dimension. Infinite-total-mass reference: exact attainment via a gamma-beta slice energy. Finite-total-mass reference: explicit approximating family inside the strict Λ_k definition (not an invalid hard cutoff), no claim of attainment. This directly resolves the source's qualitative surmise and establishes its exact lower bound optimal throughout these reference classes.

Mandatory prior: Viacheslav Natarovskii, Daniel Rudolf and Björn Sprungk, *Quantitative spectral gap estimate and Wasserstein contraction of simple slice sampling*, Ann. Appl. Probab. 31 (2021), arXiv:1903.03824, Example 3.15 (PDF pp20–21) explicitly computes exponential-power target level lengths and Λ_k membership, with lower bound; no first such example or lower gap claim. For fixed Lebesgue reference the exponential-power/gamma-beta calculation may be known in classical slice sampling; Roberts–Rosenthal (2002) slice sampling and standard gamma-beta conditional draws credited. The exact all-reference transfer and finite-mass strictly decreasing approximate family are the broad candidate. The source's level-set method Theorems 3.4–3.5 and 3.9 are indispensable antecedents. No first universal ideal-slice lower bound or nonideal/hybrid running-time assertion.

Prior scope: direct primary latest arXiv v2 inspected; historical search confirms Natarovskii exact example membership but not this all-reference infimum. Focused current/historical direct WRS/own and possible classical exact gamma spectrum requested from prior worker; exact source gate provisional pending. No publication until dual HARD and final gate. Separate 2026 GPSS tensor theorem not a dependency here.

## 1. Statement and exact source model

Fix d≥1 and measurable ρ0:R^d→[0,∞) finite almost everywhere, with associated reference measure ξ(dx)=ρ0(x)dx nonzero. It is σ-finite because bounded sets intersected with {ρ0≤n} have finite mass and exhaust up to a null set. Let M=ξ(R^d)∈(0,∞]. The reference is nonatomic and absolutely continuous. This includes strictly positive finite-valued densities as in the source, and accommodates zero values by ignoring ξ-null parts; make harmless positive definitions of the second factor there if desired. No atomic reference claim.

Given a positive measurable factor ρ1 (finite ξ-almost everywhere) with 0<∫ρ1 dξ<∞, target law π(dx)=ρ1(x)ξ(dx)/∫ρ1 dξ and generalized ideal slice kernel P_X are those of source Algorithm 1.1: at X=x choose height T uniformly in (0,ρ1(x)), then choose X' according to ξ conditioned on {ρ1>T}. Define the generalized level-set function
 ℓ(t)=ξ{ρ1>t}, t>0.
Source Definition 3.7: ℓ continuous, lim_{t→∞}ℓ=0 and L=lim_{t↓0}ℓ∈(0,∞]; ℓ strictly decreasing on its open support (0,sup{t>0:ℓ(t)>0}); and g(r)=ℓ^{-1}(r^k) log-concave on (0,L^{1/k}). These properties define Λ_k. The source Definition 3.10 class Π_{ρ0,k} consists of targets factorized by this fixed reference with ℓ∈Λ_k. For each integer k≥1,
 inf_{π∈Π_{ρ0,k}} gap_π(P_X)=1/(k+1).                    (1)
Here the kernel is based on the chosen factorization ρ0,ρ1; constant rescaling of ρ1 has no effect. When M=∞, the infimum is attained by an explicit factor; when M<∞, explicit factors with gap tending to (1) as a positive parameter c→∞. We do not claim finite-mass attainment or characterize all optimizers. This concerns spectral gap in L² of the ideal generalized slice sampler, not mixing cost. The kernel is reversible positive semidefinite because it is a two-conditional Gibbs update; the source uses absolute L² gap, agreeing here with 1−sup Rayleigh quotient on mean-zero functions.

## 2. One volume rank for an arbitrary fixed reference

There is a measurable R:R^d→(0,M), with (0,∞) interpretation if M=∞, pushing ξ exactly to Lebesgue measure on (0,M), up to ξ-null modifications. For finite M, use the first coordinate under probability ξ/M. Its real CDF F is continuous (every fixed first-coordinate hyperplane is ξ-null), and F(X_1) is exactly uniform on (0,1) under that probability, by the standard probability integral transform for continuous CDFs, no strict CDF increase needed. Put R(x)=M F(x_1), modifying endpoints 0,M on the corresponding ξ-null sets.

For infinite M, choose a disjoint countable measurable partition into pieces A_j of finite positive ξ-mass m_j, exhausting ξ-almost everywhere, by a σ-finite exhaustion as above and dropping null pieces. Define C_0=0, C_j=Σ_{i≤j}m_i, so C_j↑∞. On A_j use its normalized probability's first-coordinate CDF F_j, continuous by the same hyperplane property. Put R(x)=C_{j-1}+m_j F_j(x_1), modifying endpoint exceptional sets ξ-null. The pushforward of ξ|A_j is Lebesgue on (C_{j-1},C_j), and their sum is Lebesgue on (0,∞). All assignments are measurable; on omitted null sets choose any legal R value. This gives the volume rank for fixed ρ0, independent of k and future parameters. It need not be injective; sampling the target and conditional slice energies only depends on its pushforward. All references remain exactly the fixed ξ; not a dimension-growing example or changing reference.

## 3. Infinite reference mass: exact attaining factor and elementary eigenfunction

Assume M=∞. Put V(x)=R(x)^{1/k}, ρ1(x)=exp(−V(x)). For 0<t<1,
 ℓ(t)=ξ{R<(-log t)^k}=(-log t)^k,
and ℓ(t)=0 for t≥1. This is continuous at t=1, strictly decreasing on (0,1), L=∞, and ℓ^{-1}(r^k)=e^{-r} is log-linear for r>0; hence ℓ∈Λ_k. Reference energy V has pushforward density k v^{k−1} dv for v>0. The normalizing constant is kΓ(k)=Γ(k+1), finite positive, and the target energy U=V(X) has gamma shape k, rate 1, mean k, variance k.

In a slice step write T=e^{-U} U0 with U0 uniform (0,1) independent of current X, and S=−log T=U+E, where E=−log U0 is Exp(1). Conditional on S, the new energy U'=V(X') is drawn from reference energy restricted to v<S, so its CDF is P(U'≤v|S)=(v/S)^k on 0≤v≤S. Equivalently U'=S B with independent B having Beta(k,1) law, E B=k/(k+1). Thus conditional on X,
 E[U'−k|X]=k/(k+1)(U+1)−k=k/(k+1)(U−k).
The nonzero square-integrable mean-zero function f(x)=V(x)−k is an eigenfunction with eigenvalue k/(k+1). This gives gap≤1/(k+1), while source Theorem 3.9 gives gap≥1/(k+1) because ℓ∈Λ_k. Equality. For the particularly simple fixed d=1, ρ0=1, choose R(x)=2|x|, then ρ1=exp(−(2|x|)^{1/k}); the factor 2 is inessential and exp(−|x|^{1/k}) is the familiar exponential-power example from Natarovskii et al.'s prior membership framework.

No need to identify complete Laguerre spectrum or claim first gamma-beta calculation. The exact infimum here follows just from the one linear energy eigenfunction and the prior lower theorem.

## 4. Finite reference mass: strict Λ_k approximating family

Assume 0<M<∞. For c>0 define
 V_c(x)=−c log(1−(R(x)/M)^{1/k}),     ρ_{1,c}(x)=e^{−V_c(x)}.
Since R∈(0,M) after null-set conventions, V_c>0 finite, and ρ1,c strictly positive (≤1). The ξ-pushforward cumulative energy volume is
 L_c(s)=ξ{V_c<s}=M(1−e^{−s/c})^k,    s>0.
Boundary energy levels have zero ξ-mass since R pushforward Lebesgue. Thus for 0<t<1,
 ℓ_c(t)=M(1−t^{1/c})^k
and zero for t≥1. This is continuous on (0,∞), strictly decreasing on (0,1) with limits M and 0. Its inverse test function on the exact source domain 0<r<M^{1/k} is
 ℓ_c^{-1}(r^k)=(1−r/M^{1/k})^c.
Its logarithm is c log(1−r/M^{1/k}), concave (strict second derivative negative), so ℓ_c∈Λ_k for every c>0. This avoids a constant plateau at low heights: the reference volume fills M only in the limit t↓0, not at any positive height. The target normalization 0<Z_c=∫ e^{-V_c}dξ≤M is finite positive. Hence π_c is in the literal source class for the FIXED ρ0 and every c.

Under π_c the energy U_c=V_c(X) has density proportional, for u>0, to
 e^{-u} (kM/c) (1−e^{-u/c})^{k−1} e^{-u/c}.
Multiply the unnormalized density by c^k/(kM), which cancels upon normalization. The resulting function is
 b_c(u)=e^{-u}[c(1−e^{-u/c})]^{k−1} e^{-u/c}.
For c→∞, b_c(u)→e^{-u}u^{k−1} pointwise, and 0≤b_c(u)≤e^{-u}u^{k−1} by 1−e^{-s}≤s and k≥1. Dominated convergence (also weighted by u^j for every fixed j≥0) shows normalized target-energy density tends to Gamma(k,1) with convergence of every moment; in particular means→k and variances→k>0. The normalizing integrals of b_c→Γ(k)>0, so for c large the normalized densities are dominated by a fixed constant times e^{-u}u^{k−1}.

At stationarity the slice step again draws S=U_c+E, E∼Exp(1) independent. For a fixed S=s>0, the conditional new energy U'_c is distributed according to ξ restricted to V_c<s, hence for 0≤v≤s,
 P(U'_c≤v|S=s)=L_c(v)/L_c(s)=((1−e^{-v/c})/(1−e^{-s/c}))^k.
This converges to (v/s)^k. Conditional mean m_c(s)=E[U'_c|S=s] therefore tends pointwise to (k/(k+1))s, by the integral formula m_c(s)=∫_0^s[1−L_c(v)/L_c(s)]dv and dominated convergence over v at fixed s. Also 0≤m_c(s)≤s.

We justify covariance convergence with both random U_c and E. Their joint density on (0,∞)^2 is q_c(u)e^{-e}, where q_c is the normalized b_c. This converges pointwise to gamma(k,1) density times the independent Exp(1) density, and is dominated for large c by constant e^{-u}u^{k−1}e^{-e}. The product u m_c(u+e) is bounded by u(u+e), integrable against that envelope, and converges pointwise to k/(k+1)u(u+e). Thus
 E[U_c U'_c] = E[U_c m_c(U_c+E)] → (k/(k+1)) E[U(U+E)],
where U∼Gamma(k,1) independent of E. Stationarity gives E U'_c=E U_c, so subtracting squared means and using Var(U)=k yields
 Cov(U_c,U'_c) → (k/(k+1)) Var(U) = k²/(k+1).
Check the centering explicitly: (k/(k+1)) E[U(U+E)]−k² = (k/(k+1))(k²+k+k)−k²=k²/(k+1). All energies square integrable with positive variance because their target densities are positive on (0,∞).

For the nonzero centered energy test f_c(x)=V_c(x)−E U_c, its one-step Rayleigh quotient is Cov(U_c,U'_c)/Var(U_c). The spectral gap is at most one minus this quotient (P reversible and positive semidefinite; even without positivity, its mean-zero operator norm is at least any positive Rayleigh quotient). Hence
 limsup_{c→∞} gap_{π_c}(P_X) ≤ 1−(k/(k+1))=1/(k+1).
But source Theorem 3.9 applies to every π_c∈Π_{ρ0,k}, giving the opposite lower bound uniformly. Taking c→∞ proves gap→1/(k+1) and the infimum (1) for finite M. This proof does not say any finite-c gap equals the infimum.

## 5. Exact consequence and scope

For every fixed nonzero finite-valued measurable reference density on R^d, for every integer k≥1, the worst spectral gap of the source generalized ideal slice class is EXACTLY 1/(k+1), and the same fixed reference works for the entire sequence k→∞. This proves the source's qualitative upper-function conjecture with u(k)=1/(k+1), and strengthens it from some ρ0 to all such references. Infinite total mass admits an attaining factor; finite mass admits explicit approximate extrema under the strict Λ_k definition. No dimension-growing reference needed. We credit source lower theorem, historical exponential-power level-set classes, and standard gamma-beta/probability-integral-transform techniques, not first exact gamma example. No claim on atomic references, hybrid kernels, practical sampling complexity, or optimizer uniqueness. Final precise priority/direct source gate and dual hard review required; AI disclosure in standalone.