# Random 2-opt TSP: rigorous sharp density-slope correction

For iid nonnegative finite edge costs with a density near zero satisfying f(t)=c+c₁t+o(t), c>0, the logarithm of the expected number of 2-optimal tours has expansion

log E Nₙ = ½ log(n!) + n log γ + [b − (c₁/c²) λ Var(Y)/3] √n + o(√n).

The constants γ, b, λ and the tilted law of Y are specified in the manuscript. Away from zero, the cost distribution may contain arbitrary atoms or tails; finite moments are not required. Tours are counted up to rotation and reversal, and only strictly improving exchanges are disallowed.

**Prior and scope.** [Xiayang Li, arXiv:2612.46680v1](https://arxiv.org/abs/2612.46680v1), §7, explicitly predicts this very coefficient and leaves integrated error control open. Li's uniform-law exact asymptotic, exponential-rate theorem, path-run expansion, Harris inequality and tilted/dependency methods are prior. [Manthey–van Rhijn, MFCS2025](https://doi.org/10.4230/LIPIcs.MFCS.2025.73) gave earlier expectation bounds. The proof here establishes the precise predicted correction including both slope signs and arbitrary remote cost laws. It does not claim first discovery of the coefficient or the basic methods.

Related research in this repository (separate scopes): the [exponential count](https://github.com/blakestone-x/math/blob/main/Combinatorics/Manthey-van-Rhijn-Random-TSP-2Opt-Exact-Exponential-Count-20261225/README.md) and [regular-variation exponential-rate universality](https://github.com/blakestone-x/math/blob/main/Combinatorics/Manthey-van-Rhijn-Random-TSP-Regular-Variation-Universality-20261225/README.md), including [conditional empirical LDP](https://github.com/blakestone-x/math/blob/main/Combinatorics/Manthey-van-Rhijn-Random-TSP-Regular-Variation-Universality-20261225/Kelvin-Conditional-Empirical-LDP-Unique-Equilibrium/README.md), do not establish this square-root coefficient. These are related, not independent new source counts.

No multiplicative constant, O(1) remainder, quenched statement, typical-instance rate, or algorithmic behavior is claimed.

Files: `manuscript.tex`, `manuscript.pdf`, `VERIFICATION.md`.

