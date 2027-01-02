# Near-minimal Fourier comparison budgets for multivariate Lévy independence

**Result.** For a d-dimensional infinitely divisible law, with r = d(d−1)/2, exactly r+1 full-vector population characteristic-function comparisons are necessary and sufficient in the worst case when the scalar marginals are known. The lower bound even applies to bounded deterministic adaptive procedures. An atomless random positive scale gives the same comparison count and separates each fixed law almost surely.

Without knowing the marginals when choosing a universal fixed deterministic list, the minimum N_d satisfies
**max(r+1, 6) ≤ N_d ≤ r+2m+1**, where m is the least power of two at least d.
For every d ≥ 33, the sharper upper bound is N_d ≤ r+3: the exact count is determined within two comparisons. All extra covariance-rank completion queries reuse the first group's marginal magnitudes, so this upper bound needs at most r+3 joint and 3d marginal CF values.

**Total-value budget.** A different binary covering-array design uses exactly two marginal frequency magnitudes per coordinate. For d ≥ 4096, the minimum joint-plus-marginal value count Q_d satisfies **r+2d+1 ≤ Q_d ≤ r+2d+⌈16 ln d⌉**. Thus it is determined within a logarithmic overhead. This list is distinct from the one optimizing joint comparisons alone.

## What is new

A strict jump-detection inequality holds for **any pairwise orthogonal sign family**, rather than full independent signs. After reducing each coordinate phase modulo 2π, concavity of t ↦ 1−cos(√t) up to π² and its constant continuation proves that the nonnegative averaged Lévy discrepancy vanishes precisely when at most one phase is active. Hadamard pair-character classes then separate all Gaussian cross covariances. Three Vandermonde weightings and a probabilistic binary-label construction produce the additive-two gap. The second construction uses binary covering arrays and the matching structure of the pair-character classes to obtain a total Fourier-value budget within O(log d) of the lower bound.

The fixed known-marginal lower uses smooth specified Gaussian-plus-symmetric-Poisson marginals and either a covariance null direction or a shared jump canceled by a small covariance perturbation. No moment assumptions.

## Source and limitations

- Direct primary: [Boguslavskaya, arXiv:2612.50788v1](https://arxiv.org/html/2612.50788v1), §4 Theorems 4.1, 4.3, 4.4. The exact scalar bivariate six/two comparison results and sign-sum argument are prior.
- Established: Lévy–Khintchine representation and the classical axial-jump/diagonal-Gaussian characterization, including pairwise-to-mutual independence ([Sclove 1983](https://doi.org/10.1524/strm.1983.1.3.305)).
- Previous repository result: [independence of two vector blocks](https://github.com/blakestone-x/math/tree/85902d1b3c5aec18f08ebd9cec93631228d6bb5e/Probability/Kelvin-Boguslavskaya-Vector-Block-Levy-Independence-Exact-Fourier-Budgets-Convex-Quotient-20270101). The present work concerns mutual independence of all scalar coordinates, a distinct query model and rank problem.

These are exact population-oracle comparisons, not finite-sample performance or bit-complexity guarantees. The exact unrestricted universal optimum for d≥3, exact total-value optimum, randomized lower bounds, and pure-jump optimal counts are not claimed. Internal independent checks passed; external review and priority remain provisional.

See paper.tex for the complete proof; VERIFICATION.md reports the audit and exact diagnostic scope.
