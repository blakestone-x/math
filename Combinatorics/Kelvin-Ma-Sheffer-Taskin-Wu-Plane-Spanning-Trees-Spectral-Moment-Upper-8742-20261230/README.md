# Improved plane spanning-tree upper bound: O(87.42^n)

Every planar set of n distinct points admits O(87.42^n) straight-line noncrossing spanning trees. For connected loopless planar multigraphs with N≥4, the reusable bound is τ(G) ≤ C exp(2|E|/D) [D exp(−1−335/16416) sqrt(5/6)]^N for every D>0, where C is absolute.

This improves the recent 88.77 base of [Ma–Sheffer–Taşkın–Wu](https://arxiv.org/abs/2612.46888v1) and subsumes the earlier draft base 88. Their constrained-Delaunay clan partition, weighted counting lemma, and Hölder aggregation are prior. The new specific estimate combines padded variance, triangular-face incidence cancellation via a cubic inequality, fourth moments and an even spectral tail. A modest universal improvement, not an optimality claim.

Both author Python Fraction and independent JavaScript BigInt checkers establish B<87.42 without floating-point assumptions. See VERIFICATION.md.
