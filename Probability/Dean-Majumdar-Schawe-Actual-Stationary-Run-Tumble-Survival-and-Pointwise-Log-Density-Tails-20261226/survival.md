# Rigorous stationary tail constant for the localized generalized run-and-tumble law

Candidate companion to the exact stationary density and near-critical modality-correction theorem for Dean–Majumdar–Schawe arXiv:2009.01487; independent audits required. This proves the actual stationary survival-probability logarithmic asymptotic, not pointwise density asymptotic and not a new finite-time LDP. Dean, Majumdar and Schawe, Phys. Rev. E 103, 012130 (2021), DOI 10.1103/PhysRevE.103.012130, Eq.(31)–(33) already predict the same stationary tail constant by extrapolating the finite-time large-deviation rate function to small scaled deviations. Their prediction is explicitly credited. The mathematical contribution is a direct stationary-law proof by positive two-state Feynman–Kac comparison and exponential tilting, with the time limit taken before the far-tail limit. No novelty claim for the predicted coefficient, telegraph Feynman–Kac generator, or exponential Tauberian method. Priority for a rigorous stationary survival proof provisional.

## Theorem

Fix 0<n<1/2 and let S(t) be a stationary fair telegraph sign switching at rate 1/2. Write W_n for the L² limit of ∫_0^U t^(n−1) S(t)dt as U→∞, as constructed in the preceding exact stationary-density manuscript. Put β=1/(1−n)∈(1,2), and
J_n = ∫_0^∞ [sqrt(1/4+s^(−2/β))−1/2]ds
= 2^(β−2) B(1−β/2,(β−1)/2)>0.
Then
log E exp(z W_n) ∼ J_n z^β as z→+∞,
lim_{x→∞} x^(−1/n) log P(W_n≥x)
= − (β−1) β^(−β/(β−1)) J_n^(−1/(β−1)).
By symmetry the same limit holds for P(|W_n|≥x). For the source's physical stationary position X_n=a_n W_n with a_n=v0(2γ)^(-n)/Γ(n), the exact logarithmic right- and two-sided survival-tail coefficient is
b_n = γ v0^(−1/n) n [ (1−n)/g(n) ]^((1−n)/n) Γ(n+1)^(1/n),
g(n)=− n^(n/(1−n)) Γ(−1/[2(1−n)]) Γ((2−n)/[2(1−n)])/(2sqrt(π)).
This agrees exactly with the coefficient in source Eq.(33), which is phrased for the stationary density. Here the rigorous result is for survival probabilities (also e.g. any fixed relative tail interval [x,(1+ε)x], ε>0, by subtraction), not an asserted density logarithmic limit.

## 1. Moment monotonicity and the actual stationary mgf

For bounded finite horizon, the stationary fair telegraph sign has zero odd correlations and all even ordered-time correlations
E ∏_{i=1}^{2k} S(t_i)=exp[−Σ_{j=1}^k(t_(2j)−t_(2j−1))] ≥0.
Consequently if f and g are nonnegative deterministic integrable weight functions on the same finite horizon with f≤g pointwise almost everywhere, then
E exp(∫ fS) ≤ E exp(∫ gS).
Indeed for finite integrals the exponential has absolutely uniformly bounded series; odd moments vanish, even terms expressed as multiple integrals of nonnegative correlations, and each term increases with the weight. This monotonicity of exponential expectation does not assert pointwise monotonicity of the signed path integral itself.

For the full positive fractional weight and any fixed real z, the exact moments I_k of the preceding stationary manuscript obey I_k≤I_1^k/k!, so uniformly in finite horizon U,
E exp(z∫_0^U t^(n−1)S(t)dt) ≤ exp(I_1 z²).
The same bound at 2z gives uniform integrability of the original exponential. L² convergence of the signed integral and uniform integrability show that the finite-horizon expectation converges to E exp(zW_n), finite and positive. By the moment monotonicity in U it is also increasing for z≥0. This justifies all ensuing upper and lower comparisons directly at the actual stationary law.

## 2. Rescaled Feynman–Kac matrices

For z>0 set T=z^β. Change variables t=Ts in the finite horizon signed weight:
z ∫_0^{TB} t^(n−1)S(t)dt
=T ∫_0^B s^(−1/β) S(Ts)ds,
because z T^(n−1)=1. The rescaled sign switches at rate T/2, hence has generator TQ with
Q=[[-1/2,1/2],[1/2,-1/2]].
Let h(s)=s^(−1/β), and A(h)=Q+diag(h,−h). For deterministic time-dependent potential T h(s)S(Ts), the Feynman–Kac evolution is the ordered product/evolution of T A(h(s)). This follows directly by writing the two expectations of the exponential accumulated so far with indicators of current sign. They form a column vector v(s) which satisfies v'(s)=T A(h(s))v(s), with v(0)=(1/2,1/2)^T, since Q is symmetric. The mgf at B is 1^T v(B). The singular potential near zero is locally integrable because β>1; the equation holds in its absolutely continuous integral sense, proved first away from zero and then by truncation, or directly by the expectation integral equation. The finite-horizon sign integral is bounded by deterministic T∫_0^B h, so dominated convergence justifies that truncation.

The largest eigenvalue of the symmetric matrix A(h) is Λ(h)=sqrt(1/4+h²)−1/2. For each finite B, differentiating the squared Euclidean vector norm a.e. yields (||v||²)'≤2T Λ(h)||v||². Gronwall gives ||v(B)||≤||v(0)|| exp(T∫_0^B Λ(h(s))ds). By Cauchy–Schwarz, 1^Tv(B)≤sqrt(2)||v(B)|| and ||v(0)||=1/sqrt(2), so the prefactor is exactly one. Thus log of the mgf over [0,TB] is at most T∫_0^B Λ(h). The integral tends to finite J_n: at zero Λ(h)≤h=s^(−1/β), integrable; at infinity Λ(h)=h²/(sqrt(1/4+h²)+1/2)≤h²=s^(−2/β), integrable since β<2. Let B→∞ using actual stationary mgf convergence from Section 1. This proves log E exp(zW_n) ≤ T J_n for every z>0.

For the reverse asymptotic, fix 0<a<b<∞ and a finite partition of [a,b] into nonzero-length intervals of lengths ℓ_j. On each subinterval replace h(s) by its minimum h_j>0; replace h by zero outside [a,b]. Moment monotonicity and stationary finite-horizon comparison ensure the stationary mgf dominates the resulting finite-horizon one. Since the sign is stationary and the early potential is zero, the expectation vector just at a remains (1/2,1/2)^T. On each later interval the evolution is exp(T ℓ_j A(h_j)), an entrywise nonnegative matrix because the off-diagonal entries of A(h_j) are positive (e.g. add a scalar shift making every entry nonnegative and use exponential power series). Each A(h_j) has a strictly positive Perron eigenvector v_j of unit Euclidean norm with eigenvalue Λ(h_j); this follows directly by solving the 2×2 eigenvector equation, or shifting to a positive-diagonal irreducible matrix. Choose c_0>0 with (1/2,1/2)^T≥c_0 v_1 coordinatewise and c_j>0 with v_j≥c_j v_(j+1) coordinatewise for consecutive intervals; all are fixed positive constants independent of T. Then entrywise monotonicity and the eigenvector equalities give, by induction, that the final expectation vector dominates c_0 product c_j exp(T Σ ℓ_j Λ(h_j)) v_last. Its total mass is therefore at least C exp(T Σ ℓ_j Λ(h_j)) for fixed C>0. Taking logs and dividing by T, liminf as z→∞ at least the lower Riemann sum. On fixed [a,b], h and Λ(h) are continuous; refine partitions, then take a↓0 and b↑∞ using nonnegative integrability. This proves the reverse liminf ≥J_n and the claimed actual stationary mgf asymptotic.

## 3. Evaluate J_n

With h=s^(−1/β), Λ(h)=sqrt(1/4+h²)−1/2. Integration by parts gives
J_n=(1/β) ∫_0^∞ s^(−2/β)/sqrt(1/4+s^(−2/β)) ds.
The boundary sΛ(h(s)) vanishes at both endpoints by the integrability exponents just established, and the derivative is locally continuous. Substitute y=2 s^(−1/β):
J_n=2^(β−1)∫_0^∞ y^(1−β)/sqrt(1+y²)dy
=2^(β−2) B(1−β/2,(β−1)/2).
Both beta parameters are strictly positive.

## 4. Exponential tilting: self-contained log-tail argument

Let L(z)=log E exp(zW_n)=J_n z^β+o(z^β). Markov's inequality gives P(W_n≥x)≤exp(L(z)−zx), and choosing z=(x/(β J_n))^(1/(β−1)) yields
limsup_{x→∞} x^(−β/(β−1)) log P(W_n≥x)
≤−(β−1)β^(−β/(β−1)) J_n^(−1/(β−1)).

For the reverse bound define the tilted law P_z by density exp(zW_n−L(z)) with respect to the original law. Then for any η>0,
P_z(W_n/z^(β−1)≥β J_n+η)
≤ exp[L((1+δ)z)−L(z)−δ(β J_n+η)z^β]
for δ>0. Dividing exponent by z^β gives J_n((1+δ)^β−1)−δ(β J_n+η)+o(1). Choose δ>0 sufficiently small using differentiability at δ=0, making the limit strictly negative. Similarly upper bound the lower deviation W_n/z^(β−1)≤β J_n−η with tilt −δ z and δ∈(0,1) sufficiently small; limit exponent J_n((1−δ)^β−1)+δ(β J_n−η)<0. Thus under P_z the event
(β J_n−η) z^(β−1) ≤ W_n ≤ (β J_n+η)z^(β−1)
has probability tending to one (indeed exponentially fast on scale z^β). For fixed η∈(0,β J_n), choose z=(x/(β J_n−η))^(1/(β−1)), so this event lies in W_n≥x. Changing measure gives original tail probability at least exp[L(z)−(β J_n+η)z^β] times the tilted event probability. Therefore
liminf_{x→∞} x^(−β/(β−1)) log P(W_n≥x)
≥−((β−1)J_n+η)/(β J_n−η)^(β/(β−1)).
Let η↓0 to match the upper bound. Since β/(β−1)=1/n, this is the claimed logarithmic tail rate. The proof is a direct standard exponential Tauberian argument, avoiding any unstated regularity conditions. Symmetry yields the same two-sided constant; the log for a fixed relative interval follows by subtracting the farther tail, whose strictly larger logarithmic coefficient makes it exponentially negligible. The actual law has a density as previously proved, so strict/nonstrict endpoint conventions make no difference.

## 5. Compare with the primary paper's predicted coefficient

The source arXiv2009.01487 Eq.(31)–(33), printed p7–8, writes
g(n)=− n^(n/(1−n)) Γ(−1/[2(1−n)]) Γ((2−n)/[2(1−n)])/(2sqrtπ)
and predicts b_n = γ v0^(−1/n) n [(1−n)/g(n)]^((1−n)/n) Γ(n+1)^(1/n).
With β=1/(1−n), rewrite
g(n)=−n^(β−1) Γ(−β/2) Γ((β+1)/2)/(2sqrtπ).
The two gamma recurrences in the beta formula give
J_n=−2^(β−2) β/(β−1) Γ(−β/2)Γ((β+1)/2)/sqrtπ
=2^(β−1) g(n)/n^β,
using β/(β−1)=1/n. Multiply the dimensionless coefficient (β−1) β^(−β/(β−1)) J_n^(−1/(β−1)) by physical scale factor a_n^(−1/n)=(2γ)v0^(−1/n)Γ(n)^(1/n). Substituting β produces exactly b_n above, using nΓ(n)=Γ(n+1). All signs are positive because Γ(−β/2)<0, the other gamma factor positive, and n>0.

This proves rigorous actual-stationary survival tails with the source-predicted constant, by a direct argument independent of any interchange between the fixed-finite-scaled-position LDP and the stationary infinite-time limit. It does not assert the pointwise stationary density logarithmic asymptotic, which is the stronger form of source Eq.(33). No accepted correction or separate named solve count.
