# Exact third and fourth cumulant laws for hierarchical random matching through the fifth-cumulant cancellation

Internally audited companion manuscript. This is separate from the frozen CLT companion exact16446B Proof.md. The latter proves d2 sufficiently large even seed logarithmic mean/variance and d≥3 all positive even seed CLT. We use that CLT, and extend to the source's higher-cumulant conjectures.

## Exact source and mandatory prior
Lefevere–Tasaki, Phys Rev Lett137 237101 (2026), DOI10.1103/mrqx-4nlv, arXiv2602.07988v5 https://arxiv.org/html/2602.07988v5 Eq(2)–(5), SM.3.6 Eq(SM.21): predict third and fourth cumulants divided by mean converge to 4/15 and −8/105 in d≥2. Lefevere–Madrid arXiv2612.17868v1 https://arxiv.org/html/2612.17868v1, Dec2026, §2.2 lines188–194 explicitly derives these predicted coefficients from limiting SCGF expansion but leaves derivative convergence of order≥3 open. Their Props7.1–7.2 establish d≥3 2/3 variance and first additive mean correction; Lemma3.2/Eq(2.3) λ>0 all positive even seeds; Thm4.5/Cor4.6,4.8 prior moments and Prop4.9 exact global mgf. They explicitly say size-biased finite-generation exponential bounds apply also d2. Their LDP and SCGF result not re-proved. The new result is exactly the actual higher-cumulant asymptotic, not their Taylor coefficients or the predictions themselves. Direct registries for original exact source WRS and Diderot no hits per independent prior lane, repo exact zero; direct conventional primary search disclosed LM, which explicitly leaves this target open. Direct original-source WRS/Diderot gates returned no exact match and later LM explicitly leaves actual derivative convergence open. Historical priority provisional. We do not claim generic cumulant convergence from pointwise SCGF convergence, all-order cumulants, nonhierarchical lattice, or engineering.

## Statement
Fix d≥2, m=2^{d−1}, R=m/2 and exact recursion X=number of cross pairs in uniformly matched left/right pools of m independent previous counts apiece, with X_0=A0 deterministic positive even. Let μ_n=E X_n, κ_j(n) cumulant of order j, v_n=κ2(n). For d≥3 every positive even A0, and d2 every sufficiently large even A0 covered by CLT companion, we prove
 κ3(n)/μ_n→4/15,    κ4(n)/μ_n→−8/105.
Also intermediate κ5(n)=o(μ_n²), not a claim of linear fifth cumulant or its coefficient. General statement holds in any seed branch of this model where μ_n→∞, μ_{n+1}/μ_n→R and CLT of the companion holds with variance coefficient 2/3, together with the prior finite-generation mgf bound (automatic for the fixed positive even deterministic seed). If small d2 seeds are established later, they are automatically covered; not claimed here.

## 1. All centered moment bounds and joint half-pool CLT
Write μ=μ_n, X=X_n, Y=X−μ. Prior LM Prop4.9 gives
 log E exp(tY)≤μ[(e^{2t}−1)/2−t], all real t.
For |t|≤1 RHS≤C μ t². Thus Chernoff yields P(|Y|≥u)≤2exp[−c min(u²/μ,u)] (with harmless constants), and for all fixed p≥1, μ≥1, E|Y|^p≤C_p μ^{p/2}. This follows by integrating the two regimes at u≈μ. Hence normalized moments of every fixed order are uniformly integrable. The previous CLT with variance2/3 implies convergence of all normalized moments to Gaussian counterparts (no cumulant linear-scale inference yet).

Take 2m iid children, pool counts a,b, put s=a+b, s0=2mμ, S=s−s0, D=a−b. Then S/√μ,D/√μ converge jointly, in all joint polynomial moments, to independent centered Gaussians of common variance 4m/3: the two sums of m iid normalized children converge independently to centered normal, and sum/difference have covariance zero. Specifically ES²=ED²=2m v. All fixed Lp norms of S,D are O(√μ). The event s<s0/2 has probability O(e^{−c_m μ}) by a union bound on child deviations; there s,|D|,|S|=O(μ). This allows denominators involving s≥s0/2, with exponential error for all polynomially bounded quantities on the exceptional small-s event. All subsequent asymptotics μ→∞ along the growing model branch. For any fixed p, O_Lp denotes the Lp norm bound. Mixed cumulants of fixed order are finite sums of products of moments and are multilinear; by Hölder, a mixed cumulant is bounded by a constant times the product of Lp norms of its arguments at sufficiently high fixed p. Constants added to any argument of cumulant order≥2 have no effect. We repeatedly use convergence of normalized mixed cumulants from joint all-moment convergence and their vanishing whenever the limiting arguments split into independent nonempty groups (standard from log joint MGF as formal finite series).

## 2. Exact conditional cumulants from matching ratio
Define g(t)=log E[e^{t X'} | a,b], where X'=X_{n+1}. Put F=g'(0), V=g''(0), W=g'''(0), U=g''''(0), H=g'''''(0). Empty or one-sided matching has X'=0 and all cumulants zero. Even a,b, s even. Source exact conditional mass ratio
 K(l+2)/K(l)=(a−l)(b−l)/[(l+1)(l+2)].
Thus writing k=l/2, unnormalized polynomial G(z)=Σ_k p_k z^k has coefficient ratio p_{k+1}/p_k=(a/2−k)(b/2−k)/[(k+1)(k+1/2)]. Consequently (by termwise differentiation and coefficient comparison, so no special-function analytic assumptions)
 z(1−z)G''+[1/2−(1−s/2)z]G'−ab G/4=0.
The conditional MGF is G(e^{2t})/G(1). Chain rule and log derivative yield
 (1−e^{2t})(g''+(g')²)+(s e^{2t}−1)g'−ab e^{2t}=0.
Evaluation at t=0 and first three derivatives, with ab=(s−1)F, give exactly
 F=ab/(s−1),
 (s−3)V=2F(F−1),
 (s−5)W=−(2s−8F+2)V=−[2(D²−1)/(s−1)]V,
 (s−7)U=−(6s−12F−12)W+12V²−(8s−24F+4)V.
For even s≥2 none of s−1,3,5,7 zero, all formulas valid including one side empty (zero). s=0 define zero separately. Fourth derivative gives linear equation (s−9)H plus terms in F,V,W,U: coefficients polynomial degree ≤1 in s and terms quadratic in lower cumulants plus ab. Therefore |H|≤Cs for s≥10 if prior four cumulants each O(s); finitely many smaller s trivially bounded. For completeness the uncombined equation is
 0=(s−9)H +(8s−16F−24)U−48VW +(24s−48F−32)W−48V² +(32s−64F−16)V−16F²+16sF−16ab.
No zero denominator at even s.

All F,V,W,U,H bounded by C s with absolute C, from recurrences for large s (|D|≤s), plus finite small cases. More precisely on s≥s0/2, |W|≤C(1+D²/s), hence W=O_Lp(1) for every fixed p, including small-s event using exponential bound. On typical a/μ,b/μ→m we have F/s→1/4, V/s→1/8, W/s→0, so U/s→−1/16 by the displayed U identity: 12(1/8)^2−(8−24/4)(1/8)=3/16−1/4=−1/16. All normalized by μ uniformly integrable via |U|≤Cs and high moments. Therefore E U/μ→−(2m)/16=−m/8. Also E H=O(μ).

## 3. Expansions of conditional first and second cumulants
Put L=S/4 and Q=F−s/4 (Q=0 at s=0). On s>0,
 Q=−D²/(4s)+ab/[s(s−1)].
Using reciprocal expansion and all moments, for every fixed p,
 Q=Q0+Q1+O_Lp(μ^{-1}),
 Q0=1/4−D²/(4s0),
 Q1=D² S/(4s0²).
Indeed on s≥s0/2 expand 1/s=1/s0−S/s0²+S²/(s0²s); the residual D²S²/s0³ has Lp O(μ^{-1}) by Hölder. Also ab/[s(s−1)]=1/4+[1−D²/s]/[4(s−1)], correction O_Lp(μ^{-1}). On small-s event all quantities at most polynomial in μ, exponentially negligible. In particular Q=O_Lp(1), Q1=O_Lp(μ^{-1/2}), and Q converges jointly in all moments with S/√μ,D/√μ to 1/4−D_*²/(8m), independent of S_*.
From exact V=2F(F−1)/(s−3), substitute F=s/4+Q:
 V=s/8+Q−1/8+O_Lp(μ^{-1}).
To see this, numerator s²/8+s(Q−1/2)+2(Q²−Q), divide by s−3: the s²/8 term is s/8+3/8+O(1/s); middle is Q−1/2+O((1+|Q|)/s); last O((|Q|+Q²)/s), plus negligible small-s event. Thus writing Z=V−s/8, Z is O_Lp(1) and has same joint limit as Q−1/8, independent of S_*. (These expansions are in Lp for arbitrary fixed p, not simply distributional.)

## 4. Third cumulant recursion
General law of total cumulance for conditioning on (a,b) follows by writing log E exp(g(t)) and expanding formal power series through order j. In orders three, four, five (used later), with notation κ for joint cumulant and ordinary κ_j:
 κ3(X')=E W+κ3(F)+3 Cov(F,V).
 κ4(X')=E U+κ4(F)+4 Cov(F,W)+3 Var(V)+6 κ(F,F,V).
 κ5(X')=E H+κ5(F)+5 Cov(F,U)+10 Cov(V,W)+10 κ(F,F,W)+15 κ(F,V,V)+10 κ(F,F,F,V).
These coefficients count set partitions of the respective order, or follow from composition of formal exponential and logarithm. No assumption conditional independent noise.

Since F=constant+L+Q,
 κ3(F)=κ3(L)+3 κ(L,L,Q)+3 κ(L,Q,Q)+κ3(Q).
The second term divided by μ tends to zero from joint all moments and limiting independence of S_* and Q_*, while last two are O(√μ),O(1). Hence κ3(F)=(2m/4³)κ3(n)+o(μ). Since V=s/8+Z and Z,Q bounded moments,
 Cov(F,V)=Cov(S/4,S/8)+O(√μ)=m v/16+o(μ).
E W=O(1). Thus
 κ3(n+1)=(m/32)κ3(n)+(3m/16)v+o(μ).
Divide by μ_{n+1}∼Rμ: ratio r_{3,n+1}=[1/16+o(1)]r_{3,n}+(3/8)(v/μ)+o(1). The multiplicative error is on actual ratio, not assumed bounded; since coeff tends1/16<1 and additive tends1/4, iterative contraction implies boundedness then convergence to (1/4)/(1−1/16)=4/15.

## 5. Fifth-cumulant intermediary: no rate of CLT needed
Fourth cumulant expansion of κ4(F) involves a mixed cumulant with fifth-order original data. We first show κ5(n)=o(μ²), sufficient to remove it.
Expand κ5(F) multilinearly in L,Q. The term with exactly one Q, κ(L,L,L,L,Q)/μ² tends zero by joint all-moment convergence and independence of S_* and Q_*. Terms with ≥2 Q are O(μ^{3/2}) or smaller. Thus κ5(F)=κ5(L)+o(μ²)=(2m/4^5)κ5(n)+o(μ²).
In total cumulance formula of §4, Cov(F,U)=O(μ^{3/2}) since centered F has L2 norm O(√μ), U norm O(μ); Cov(V,W)=O(√μ); κ(F,F,W)=O(μ); κ(F,V,V)=O(μ^{3/2}); E H=O(μ). The remaining κ(F,F,F,V) equals κ(L,L,L,S/8)+O(μ^{3/2}) using bounded Q and Z. Its leading part is constant times κ4(S)=o(μ²) by all-moment Gaussian convergence. Therefore
 κ5(n+1)=(2m/4^5)κ5(n)+o(μ²).
For κ5(n)/μ² the multiplying coefficient tends (2m/4^5)/R²=1/(128m)<1 and additive error tends zero, so normalized κ5→0 by contraction. No prior bound κ5/μ² was assumed.

## 6. Fourth cumulant of pooled conditional mean, exact mixed cancellation
Expand
 κ4(F)=κ4(L)+4κ(L,L,L,Q)+6κ(L,L,Q,Q)+4κ(L,Q,Q,Q)+κ4(Q).
The last two are O(√μ),O(1); the mixed pair term κ(L,L,Q,Q)=o(μ) by limiting independence. For the first mixed term use Q=Q0+Q1+O_Lp(μ^-1). Error contributes O(√μ). The Q0 term equals
 κ(L,L,L,Q0)=−κ(S,S,S,D²)/(256 s0).
Here exact identity κ(S,S,S,D²)=κ5(S) holds because A=a−mμ and B=b−mμ are independent identically distributed, S=A+B,D=A−B. Under exponential tilt e^{u S}, D has mean zero by exchange symmetry, so E_u D²=∂_v² log E exp(uS+vD)|_{v=0}. On the other hand differentiating E_u D² three times at u=0 equals κ(S,S,S,D²). Joint log MGF is log E exp((u+v)A)+log E exp((u−v)B). Its mixed derivative u³ v² equals κ5(A)+κ5(B)=κ5(S)=2m κ5(n). This is exact and does not invoke Gaussian approximation. The preceding intermediary shows Q0 contribution o(μ).
For Q1, its mixed cumulant is κ(S,S,S,D² S)/(256 s0²). Divide by μ, use joint all moments: Gaussian limit is constant times κ(G,G,G,G J²) for independent centered normal G,J. This is zero because conditioning on G replaces J² by its mean in every moment in the cumulant, reducing to E J² κ4(G)=0. Hence Q1 contribution o(μ) also. We obtain κ4(F)=(2m/4^4)κ4(n)+o(μ)=(m/128)κ4(n)+o(μ).

## 7. Remaining fourth total cumulance terms and contraction
Cov(F,W)=O(√μ)=o(μ). Var(V)=Var(S/8)+O(√μ)=m v/32+o(μ). For κ(F,F,V), expand F=L+Q (ignoring constant), V=S/8+Z. Leading κ(L,L,S/8)=κ3(S)/128=m κ3(n)/64. Terms with two order-√μ arguments and one bounded argument, namely κ(L,L,Z) and κ(L,Q,S/8), are o(μ) by limiting independence of S_* and limiting Q/Z. Terms with ≤1 order-√μ argument are O(√μ). Thus κ(F,F,V)=m κ3(n)/64+o(μ). Insert E U=−m μ/8+o(μ) from §2:
 κ4(n+1)= (m/128)κ4(n)+(6m/64)κ3(n)+(3m/32)v−m μ/8+o(μ).
Divide by μ_{n+1}∼Rμ. The ratio r4 satisfies
 r_{4,n+1}=[1/64+o(1)]r_{4,n}+(3/16)(κ3(n)/μ)+(3/16)(v/μ)−1/4+o(1).
Additive part tends (3/16)(4/15)+(3/16)(2/3)−1/4=1/20+1/8−1/4=−3/40. Stable contraction gives limit (−3/40)/(1−1/64)=−8/105. This closes genuine third/fourth cumulants at linear mean scale, without convergence rates for CLT, and independently of SCGF analytic continuation.

## 8. Scope
Source exact predicted numerical constants known as predictions from LT SM.3.6 and LM limiting SCGF Taylor. The proof supplies the missing actual cumulant convergence, using their exponential moment bound, the independent CLT companion and exact conditional matching differential equation. The fifth estimate is auxiliary; no fifth coefficient, full analytic SCGF derivative convergence, generic hierarchy or nonhierarchical lattice assertion. Two independent mathematical/source audits passed. Historical priority remains provisional.
