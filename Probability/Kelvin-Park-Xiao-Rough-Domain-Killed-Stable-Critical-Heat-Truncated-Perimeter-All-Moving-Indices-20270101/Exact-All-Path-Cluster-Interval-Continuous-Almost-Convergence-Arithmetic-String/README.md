# The exact all-path critical stable heat cluster interval

This companion replaces the prior positive pointwise translation-limit hypothesis in the moving-critical rough-domain heat theorem by an exact all-path characterization. It applies to any nonempty bounded open D in R^d with interior tube volume O(r^β), 0 < β ≤ 1, for true first-exit killed isotropic stable processes. No Lipschitz, polar-boundary, or self-similar geometry assumption is needed.

Let f(v)=e^(βv) J_D(e^(-v)), where J_D is sphere-averaged indicator translation difference (sphere integral, not divided by surface area). For α→β and t→0, set λ=κ_α/t, u=log(λ)/α, a=α−β, L=∫₀ᵘe^(av)dv. The normalized heat loss κ_α H_α(t)/(tL) differs by o(1) from the weighted mean ∫₀ᵘ e^(av)f(v)dv/L on every moving path. This holds even if the limiting coefficient is zero.

The full cluster set of normalized heat coefficients is exactly [ℓ,U], where ℓ and U are the lower/upper Banach long-window means of the bounded profile f. Every value is realized along a moving-index sequence. Consequently a common coefficient exists exactly when f is continuously almost convergent, meaning its long interval averages converge uniformly over all starting positions.

The explicit separated arithmetic interval string with m^n intervals of length a₀ρ^n at level n, gaps a₁ρ^(qn), 0<ρ<1/m, β=1−log m/log(1/ρ), log m/log(1/ρ)<q<1, has a nonconstant periodic log translation profile up to o(1). Its period mean, and common all-path heat coefficient, is 4a₀^(1−β)/(log(1/ρ) β(1−β)). The profile has an actual derivative jump at each period knot, so the earlier pointwise criterion cannot cover it. At fixed critical α=β the exact logarithmic heat-loss constant is this coefficient divided by κ_ββ. A short corollary also proves the finite linear heat law for every fixed 0<α<β from the true killed form and tube bound, without a polar-boundary assumption.

Prior explicitly cited:
- [Parent rough-domain heat theorem #1355](https://github.com/blakestone-x/math/tree/8c053e046bf2b3bac96cf1fc15dd1c37d24251e8/Probability/Kelvin-Park-Xiao-Rough-Domain-Killed-Stable-Critical-Heat-Truncated-Perimeter-All-Moving-Indices-20270101), whose uniform resolvent comparison is reused.
- Lorentz (1948), Acta Math. 80:167–190, and Sucheston (1967), Amer. Math. Monthly 74:308–311: classical almost convergence and lower/upper Banach means. No new general averaging condition claimed.
- [Park–Xiao, arXiv:2603.15323v2](https://arxiv.org/abs/2603.15323v2) source and [He, WRS-P006429-v1](https://worldresearchstate.com/research/papers/WRS-P006429/v/1/paper.pdf), which already resolves the two classical supercritical gasket/snowflake models. Not revisited or claimed.
- Hu–Xi crossing-pair Kuznecov theory, Picerni's critical normalization, previous variational cell and part-form results.

The new claim is the exact realization of this classical averaging structure by all coupled moving-index killed heat paths, its full cluster interval, and a genuine arithmetic oscillatory example. No supercritical result, universal new averaging theorem, general new normalization, or arbitrary prescribed cluster interval realization is claimed.
