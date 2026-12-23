# All dimensions: the reverse Littlewood–Offord double-jump

**Full answer to Hollom–Sorkin Question 6.1; independently internally audited.** Priority provisional; not externally peer-reviewed or formally verified.

For fixed dimension $d\ge3$, any radius $r>\sqrt{d-1}$, and opposite parity of $n$ and $d$, the minimum probability of a uniformly random signed sum of (n) Euclidean unit vectors landing in the radius-$r$ ball is \(\Theta_{d,r}(n^{-d/2})\). This settles the source question over its entire dimension and radius range, not just a finite-dimensional case. The same proof covers the earlier planar regime.

The analytical proof builds a nonnegative-Fourier small-ball minorant, deletes only a bounded number of vectors, and controls the remaining even clusters by a covariance determinant. It applies uniformly even for degenerate covariance. The deleted vectors are handled by the earlier deterministic parity-balancing theorem of Zhao–Li. At the critical radius the exponential upper construction belongs to Hollom–Sorkin; the new assertion is the all-dimensional positive-slack probability lower bound.

- [Complete proof (PDF)](proof.pdf) · [LaTeX source](proof.tex)
- [Independent internal cold audit](audit.md)
- [Original Question 6.1](https://arxiv.org/abs/2510.05044v2)
- [Prior deterministic theorem](https://arxiv.org/abs/2611.40315v1)

Exact exponential rates at the critical radius in higher dimensions, optimal constants, and the separate limiting-constant question remain open.
