# Multiple simultaneous giant-core tangencies are realizable with nonnegative finite tail mixtures
26 December 2026 UTC. Independently internally audited by geometry and hypercube lanes; exact analytical existence, numerical K20 remains illustrative. Companion to exact mixed-tail HNA theorem 16447B SHA74df8344bed818be53f050ea0f9f2b8ca4d08c8fd782712471fd9541736bf0f4. Provides rigorous existence (at least two distinct simultaneous global critical roots for every sufficiently large finite K) and a concrete exploratory numerical K=20 example. This ensures correlated multi-root selection theorem is nonvacuous. No separate named solve or novelty count.

## Rigorous existence theorem
Let L(x)=−ln(1−x), h0(x)=L(x)/x² on (0,1). Its unique minimum is m0>0 at x0≈0.7153 as proved in fixed k=2 theorem. Choose any a with x0<a<1, fixed. Then h0 strictly increasing on [a,1), and h0(a)>m0. For integer K>2 and positive r let
   h_{K,r}(x)=L(x)/(x²+r x^K).
Choose constants β_−=1/(4 m0) and β_+=2/m0. We show that for every sufficiently large integer K there exists r_K∈[β_− ln K, β_+ ln K] such that h_{K,r_K} has at least one global minimum strictly below a and at least one strictly above a.

For x∈(0,a], h_{K,r}(x)=h0(x)/(1+r x^(K−2)). Uniformly over r in this interval, the denominator tends to one because r a^(K−2)≤β_+ ln K·a^(K−2)→0. Thus uniformly in r, the lower-region infimum m_-(r)=inf_(0<x≤a) h_{K,r}(x)→m0 and barrier h_{K,r}(a)→h0(a)>m0. In particular the lower minimizer lies strictly below a for large K.

At r=β_− ln K, split upper region x∈[a,1) at 1−1/√K (which exceeds a for large K). On x≤1−1/√K, relative denominator inflation r x^(K−2)≤β_− ln K (1−1/√K)^(K−2)=o(1). Thus h≥(1−o(1))h0(a)>m0 there. On x≥1−1/√K, L(x)≥(ln K)/2 and denominator x²+r x^K≤1+β_− ln K, so h≥(ln K)/(2+2β_− ln K)→1/(2β_−)=2m0>m0. Hence m_+(r)=inf_(a≤x<1)h_{K,r}(x)>m_-(r) at the lower endpoint.

At r=β_+ ln K, test x=1−1/(K ln K)∈(a,1). Then x²→1, x^K→1 and L(x)=ln K+ln ln K. Ratio tends to 1/β_+=m0/2<m0. Thus m_+(r)<m_-(r) at the upper endpoint.

For each fixed K the restricted infima are continuous functions of r on this closed compact interval: near x=0, h≥x/[(1+r_max)x²]=1/((1+r_max)x)→∞ uniformly (since x^K≤x²); near x=1, h≥L(x)/(1+r_max)→∞ uniformly. Restrict to compact subintervals away from endpoints containing all minimizers, and use continuity uniform on compact product. By IVT there exists r_K with m_-=m_+=θ_K. Uniform low minimum/barrier estimates show h(a)>θ_K for large K, so the two minimizing points lie in disjoint open regions. Since h is smooth real analytic on (0,1) and nonconstant, both are stationary finite-order minima; further global minima are possible and not excluded.

Set nonnegative finite Poisson rates c_2=θ_K, c_K=r_K θ_K, all others zero. Then Λ(x)=θ_K(x²+r_K x^K), and by definition θ_K≤h_{K,r_K}(x) for every x∈(0,1), meaning Λ(x)≤L(x), hence f(x)=x−1+exp(−Λ(x))≥0 throughout. Equality holds exactly at global minima including the two distinct interior points. They are simultaneous nonnegative tangencies of f (finite even multiplicities). This proves realizability for every sufficiently large finite K, without numeric assumptions or requiring exactly two minima. The mixed-tail theorem applies to sequential Gaussian sign selection among all these roots when perturbation u=0. In particular probability to skip first root and activate at least next is strictly positive because nondegenerate Brownian bridge joint law has positive probability for first negative, second positive. Covariance matrix positive definite for distinct interior points (e.g. Brownian bridge density as Brownian increments conditioned endpoint zero); marginal pair corr<1 follows directly formula. Thus genuinely different positive limiting giant sizes may occur provided G(x) distinct at those roots. In this construction the high root tends to1 while low root tends to x0 (see next observation), so giant fractions are indeed distinct for sufficiently large K.

Optional asymptotic separation: low minimizers converge to x0 by uniform relative approximations and unique h0 minimum; high global minimizer must tend to1, since on [a,1−ε] h→h0 uniformly for each fixed ε>0, strictly above m0. Since G(x)=xρ(Λ′(x)) with μ≥2, high-root giant liminf ≥ρ(2)≈.797 >x0≈.715, while low-root giant ≤x0+o(1); therefore two giant sizes distinct for all sufficiently large K. This inequality can avoid decimals: x0<3/4 since g(3/4)=3−2ln4>0, while ρ(2)>3/4 since 1−e^(-3/2)>3/4 (equivalent e^(3/2)>4), and positive root lies above point where RHS−x positive. Thus analytically separated.

## Exploratory numerical K=20 instance
Numerically solve for equal minima of h with K=20 using bisection in r, derivative roots from
   x/[(1−x)L(x)] = (2+20 r x^18)/(1+r x^18).
A fine-grid sign-change search followed by bisection found at r≈0.8879458851096973:
   lower min x≈0.727035972914106, h≈2.449409660943911;
   intervening max x≈0.8786335854688365, h≈2.5143528231061336;
   upper min x≈0.9587106414897142, h≈2.4494096609439113.
Rates c_2≈2.449409660943911 and c_20≈2.1749432293830844. These are floating estimates, not a certified proof that K=20 itself has exactly two global minima between all real x. The rigorous sufficiently-large-K argument above is exact existence. If these two roots are exact together, giant fractions by predecessor G(x)=xρ(Λ′(x)) approximately 0.7063437873136554 and 0.9587106414606491 (means μ≈3.6634864 and 24.2193155). At unperturbed critical rates the Brownian bridge standardized correlation is
   r_B=sqrt(x_low(1−x_high)/(x_high(1−x_low)))≈0.3386885660.
If there are exactly two relevant tangencies and no crossing, high giant probability 1/2; low probability P(Z_high<0,Z_low>0)=1/4−arcsin(r_B)/(2π)≈0.1950083484; extinction probability 1/4+arcsin(r_B)/(2π)≈0.3049916516. Weight formula is standard bivariate Gaussian orthant identity; exact multiple-root theorem uses Gaussian signs without requiring closed forms. These illustrate nontrivial correlated mixture and should be labeled numerical until interval verification of K20.

