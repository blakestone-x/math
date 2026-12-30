# Geometry-aware randomized Kaczmarz: invariant tail convergence and minimax obstruction

For the exact softmax row rule and periodically refreshed Algorithm 1 of [Castillo–Haddock–Hartsock–Kassab–Needell–Sietsema, arXiv:2612.45591v1](https://arxiv.org/abs/2612.45591v1), the fixed-temperature algorithm converges in the following precise sense:

- Consistent full-column-rank systems: exponential mean-square convergence.
- Inconsistent systems: geometric Wasserstein convergence of the refresh-snapshot chain to a unique invariant law; almost-sure and O(N⁻¹) mean-square convergence of full and last-half averages to the periodic stationary mean for every Lipschitz test. The mean depends continuously on finite temperature. At zero temperature it satisfies an exact weighted normal equation.
- For every preselected positive density regularizer ε, there are full-column-rank scalar instances defeating **all fixed choices** of neighborhood size, mixture weight, finite temperature, and refresh period: the asymptotic residual approximation ratio to the optimal ℓ∞ residual is ≥(R+1)/2 for arbitrarily large R. Even two rows defeat the β→∞ endpoint for every ε.

The invariant mean is the correct mathematical convergence target; it need not minimize a minimax objective. The impossibility does not contradict the source's empirical findings or rule out a changed algorithm. The large duplicate-row counterexample is not claimed to defeat simultaneous post hoc tuning of ε itself, although the two-row β→∞ obstruction holds for every ε.

## Prior and scope

The first theorem is a source-specific application and self-contained synthesis of established results: Aharoni et al. (1984), as credited by [Meshulam (1996)](https://doi.org/10.1016/0012-365X(95)00055-2), bounded affine projections; [Barnsley–Demko–Elton–Geronimo (1988)](https://www.numdam.org/item/AIHPB_1988__24_3_367_0/) place-dependent IFS ergodicity; [Oliveira–Souza (2026)](https://arxiv.org/abs/2612.15278v2) more general place-dependent measures; and [Epperly–Goldshlager–Webber (2025)](https://arxiv.org/abs/2411.19877v3) ordinary randomized Kaczmarz tail averaging. No claim of a first general IFS convergence theorem. The distinct exact contribution is the no-minimax-ratio theorem for the specified geometric softmax scheme and its clarified invariant-law convergence target.

The results concern fixed parameters, exact arithmetic and finite-dimensional systems; no uniform-in-dimension/temperature mixing rate, adaptive-annealing impossibility, or empirical fairness claim is made.
