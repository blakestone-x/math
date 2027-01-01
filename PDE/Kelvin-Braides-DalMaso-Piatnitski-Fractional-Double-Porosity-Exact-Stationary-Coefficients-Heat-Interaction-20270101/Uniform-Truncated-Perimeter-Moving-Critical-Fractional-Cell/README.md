# Uniform truncated-perimeter approximation and moving-critical limits for fractional double-porosity cells

This companion gives an explicit approximation to the already-defined fractional double-porosity cell potential of Braides–Dal Maso–Piatnitski, valid uniformly in the fractional order near one. It applies to all their stationary ergodic separated Lipschitz weak-inclusion geometries (periodic media included), and the full scalar source potential class, possibly nonconvex, comparable to a quadratic.

For fractional order α in [3/4, 5/4], sufficiently large penalty λ, and cutoff δ = λ^(-1/α), the effective potential at prescribed scalar s differs from s² times the globally coupled truncated ordered fractional perimeter intensity by at most Cψ s² δ^(1−α), uniformly in α, λ and s. The key isolated-clump estimate derives upper and lower bounds directly through a smoothed indicator and pointwise quadratic minimization. The exact prior stationary interclump correction then transfers the scale to the global cell. Squeezing between comparable quadratic potentials extends it without a convexity assumption.

For every moving path λ → ∞ and α → 1, normalize by L = ∫δ^1 r^(−α) dr; the effective potential divided by s²L tends to 2|B_(d−1)| times the perimeter per unit volume, uniformly for all s ≠ 0. Equivalently L = (log λ)/α × F(τ), τ = (α−1)log λ/α, F(τ) = (e^τ−1)/τ with F(0)=1. All finite or divergent τ paths are included.

Prior and scope:
- [Braides–Dal Maso–Piatnitski, arXiv:2612.51086v1](https://arxiv.org/abs/2612.51086v1): source cell formula, stationary framework and fixed-order quadratic growth bounds.
- [Previous exact stationary coefficients and interaction offset, #1268](https://github.com/blakestone-x/math/tree/f98e37e8e9ab5e9466f1c8b8f2fe7546b18f232b/PDE/Kelvin-Braides-DalMaso-Piatnitski-Fractional-Double-Porosity-Exact-Stationary-Coefficients-Heat-Interaction-20270101): fixed-order constants and the exact offset, reused as input.
- [Picerni, arXiv:2502.04145v2](https://arxiv.org/abs/2502.04145v2), p. 3 and Sections 2–3: same inverse radial-integral crossover normalization in one-dimensional free double-well phase-transition Γ-convergence, with effective cutoff ε for s≥1/2 and ε^(1/(2s)) below. This normalization is explicitly prior across models.

The new claim is the quantitative prescribed-inclusion cell approximation and its stationary all-dimensional moving-order consequences, not the general normalization itself. No simultaneous limit of the original homogenization period and fractional order, no arbitrary rough geometry or other growth powers, and no new heat-content theorem are claimed.
