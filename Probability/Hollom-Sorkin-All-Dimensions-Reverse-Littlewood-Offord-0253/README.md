# All dimensions: reverse Littlewood–Offord double-jump (independent rediscovery)

**Prior He, 4 December 2026; independent rediscovery.** [Zixuan He, *The polynomial phase above the sharp parity radius*, 4 December 2026, WRS-P003009-v1](https://worldresearchstate.com/research/papers/WRS-P003009/v/1/) ([DOI](https://doi.org/10.5281/zenodo.24804304)), Theorem 1, already answers Hollom–Sorkin Question 6.1 on the full previously open range. See [priority correction](PRIORITY-CORRECTION.md). The reconstructed proof passed independent internal mathematical audit; not externally peer-reviewed or formally verified.

For fixed dimension $d\ge3$, any radius $r>\sqrt{d-1}$, and opposite parity of $n$ and $d$, the minimum probability of a uniformly random signed sum of (n) Euclidean unit vectors landing in the radius-$r$ ball is \(\Theta_{d,r}(n^{-d/2})\). This reconstructs the earlier all-dimensional theorem. For d≥3, the precise source range is √(d−1)<r≤√d; the radius r>√d regime and planar case were already known (Beck and Hollom–Portier–Souza, respectively). The ball is closed, and repeated vectors or lower-dimensional span are permitted.

The analytical proof builds a nonnegative-Fourier small-ball minorant, deletes only a bounded number of vectors, and controls the remaining even clusters by a covariance determinant. It applies uniformly even for degenerate covariance. The deleted vectors are handled by the earlier deterministic parity-balancing theorem of Zhao–Li. At the critical radius the exponential upper construction belongs to Hollom–Sorkin; the all-dimensional positive-slack probability lower bound was already established by He. The Fourier minorant proof is retained as an independent reconstruction rather than a new named answer.

- [Complete proof (PDF)](proof.pdf) · [LaTeX source](proof.tex)
- [Independent internal cold audit](audit.md)
- [Original Question 6.1](https://arxiv.org/abs/2510.05044v2)
- [Prior deterministic theorem](https://arxiv.org/abs/2611.40315v1)

Exact exponential rates at the critical radius in higher dimensions, optimal constants, and the separate limiting-constant question remain open.
