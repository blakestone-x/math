# Exact finite Fourier budgets for independence of infinitely divisible vector blocks

For arbitrary infinitely divisible blocks in dimensions m and n, with no moment assumptions, this manuscript proves:

- An exact arbitrary-design criterion: full rank on Gaussian cross covariances and a convex-hull exclusion after projecting out the Gaussian contribution. Failure has a Gaussian or finite symmetric compound-Poisson witness (possibly with a Gaussian component).
- Exact minimum of max(m+n+1,mn) sign-paired blocks, each using two locations; exact minimum of 2(m+1)(n+1) locations for complete signed Cartesian designs. Explicit deterministic directions are provided.
- Exact worst-case known-marginal budget mn+1 for arbitrary lists, even with smooth fixed worst-case Gaussian/compound-Poisson marginals. The lower also covers bounded deterministic adaptive comparison queries.
- For unrestricted universal lists, lower bound max(mn+1,m+n+4) and upper bound m+n+1+max(mn,m+n+1). The exact count in general dimensions is not claimed.

Primary source: [Elena Boguslavskaya, arXiv:2612.50788v1](https://arxiv.org/html/2612.50788v1), especially §4 Theorems 4.1, 4.3, 4.4; [author's immutable supplement](https://github.com/colena/testing-path-independence/blob/d65894432366a292329d1e0a1dde9ffe0d987e61/supplement/testing_path_independence_supplement.tex). Explicitly prior: scalar finite comparison counts, sign-sum argument, pure-jump convex hull and finite support certificates. Older L'evy copula, codifference and Carathéodory/moment ingredients are credited.

The manuscript concerns exact population characteristic-function comparisons (not a finite-sample test), and does not resolve the distinct scalar open questions in the supplement. No external acceptance or absolute priority claim.

## Deterministic moving-location counterexample

[Read companion](All-Deterministic-Moving-Single-Frequencies-Fourth-Moment-Inconsistency/README.md): Moving-frequency companion: negative answer to the explicit source supplement deterministic single-location consistency question under fourth moments alone for the specified fixed-B randomized permutation-rank test. Every deterministic sequence (including arbitrary bounded, mixed and unbounded frequencies) admits a fixed dependent finite-fourth-moment Lévy increment law with smooth positive density for which the test is not consistent. Sparse integer-lattice moment cancellation, nested interval escape and conditional permutation CLT; source no-moment lower, +ε result, quartic cancellation and particular escape examples credited. Dual independent mathematical and exact final fidelity PASS. No adaptive/random frequency, growing-B or other-test claim.

## First-column selection restores one-location consistency

[Read companion](First-Column-Adaptive-Frequency-Finite-Variance-or-Nonatomic-Consistency/README.md): Exact first-column-only law-independent selection for specified fixed-B permutation test, valid level and universal consistency when first marginal has finite variance OR is nonatomic; second marginal arbitrary and no moments in nonatomic branch. Fair grid extraction, one-sided small-frequency expansion and sample-level Kronecker interpolation of bounded transform phases. Source analytic-kernel/Kronecker prior credited; arbitrary atomic infinite-variance first marginal and finite precision/runtime remain open.


## Further companion

[Full unrestricted first-column adaptive impossibility: exact minimum two comparisons](Unrestricted-First-Column-Adaptive-Exact-Two-Comparisons-Lacunary-No-Moments-Obstruction/README.md).
