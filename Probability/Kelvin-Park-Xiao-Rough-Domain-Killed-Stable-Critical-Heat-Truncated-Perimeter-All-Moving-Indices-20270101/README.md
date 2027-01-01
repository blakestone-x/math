# Critical spectral heat loss of killed stable processes on rough domains

A general exact critical small-time heat law for true killed isotropic stable processes, including moving stability indices, under a power upper bound on the volume of the interior boundary tube.

For any nonempty bounded open D in R^d with interior tube volume O(r^β), 0 < β ≤ 1, the spectral heat loss at stable index β satisfies
Hβ(t) ∼ (t/κβ) T_D((t/κβ)^(1/β), β),
where κβ = 2/c_(d,β) is the exact stable normalization and T_D is the ordered fractional indicator seminorm with displacements below the cutoff omitted. The result covers finite and divergent full fractional perimeter; no Lipschitz, self-similar, or polar-boundary assumption.

If additionally r^(-β) times the sphere-integrated indicator translation difference converges to A > 0, then for every moving sequence α_j → β and t_j → 0 the exact heat law is
H_(α_j)(t_j) ∼ (A t_j/κ_(α_j)) ∫_(t_j/κ_(α_j))^(1/α_j)^1 r^(β−α_j−1) dr.
All simultaneous paths are allowed, including unbounded logarithmic crossover parameter. An explicit bounded open set of intervals of lengths a n^(-p) with wider summable gaps, p=1/(1−β), has A=4a^(1/p)/β and hence explicit critical logarithmic heat-loss coefficient.

The key is a uniform variational penalty approximation by truncated ordered perimeter, extending the preceding Lipschitz cell technique to arbitrary bounded open sets with the tube bound. The admissible cutoff lies in the true killed part-form closure, even for possible null nonpolar boundary sets. A monotone Laplace-transform argument handles both fixed and moving indices.

Prior explicitly cited:
- [Park–Xiao, arXiv:2603.15323v2](https://arxiv.org/abs/2603.15323v2), Theorems 3.7/3.8 and Remark 3.9: supercritical fractal renewal, finite critical/subcritical rate under their source geometry and Condition 3.2, and correction of the earlier arbitrary-open-interval claim.
- Grzywny–Park–Song 2019 Theorem 3.4, boundary-hit-return correction; Park–Xiao 2023 subordinate killed Brownian motions (different process).
- [Prior moving-critical cell approximation](https://github.com/blakestone-x/math/tree/1a4657aa410a9633b5818aa49675f05f25168b83/PDE/Kelvin-Braides-DalMaso-Piatnitski-Fractional-Double-Porosity-Exact-Stationary-Coefficients-Heat-Interaction-20270101/Uniform-Truncated-Perimeter-Moving-Critical-Fractional-Cell), credited variational mechanism; Picerni's earlier radial crossover normalization.

No supercritical renewal/open snowflake or gasket theorem, no assertion that Minkowski dimension alone determines the translation profile, no ordinary (endpoint-only) heat-content or subordinate killed Brownian formula, and no new general normalization claim.
