# Fathom proof batch 1619

[Distinct classical patterns in a uniform random permutation](../Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md).

For a uniformly random permutation of length n, the expected number of distinct patterns across all subsequences is (e⁻²+O(1/n))·2ⁿ. The normalized count has a nonconstant limiting distribution, an infinite product of independent Poisson factors, and limiting variance e⁻⁴(e^(2/9)−1). The proof also gives the mean and joint law for linear-size pattern layers, and a limiting law for the number of occurrences of a uniformly sampled pattern occurrence.

The key reduction is an order-preserving partial-map count in two independent orders. It shows that, except with probability O(1/n) when sampling a linear-size subset, alternative realizations are assembled from independent single replacements. Thus the mean is computed by counting lexicographically first occurrences, not by subtracting all pairs of equal patterns.

This answers the normalized mean, variance, and limiting-law questions posed in §4 of [the 2026 preprint by Borrás-Serrano, Byrne, Godbole and Veimau](https://arxiv.org/pdf/2601.13194v1#page=20), whose announced lower bound was later [withdrawn](https://arxiv.org/abs/2601.13194); no claim of historical priority or external peer review. This is the **uniform random host** problem, not the greedy A371823 conjecture. The theorem, exact checks, and independent internal referee review are supplied.
