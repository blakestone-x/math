# Sharp robust Wasserstein rates for component-specific Gaussian mixtures

Complete internally audited analytic extension of [Haocheng Zhang, arXiv:2612.49006](https://arxiv.org/abs/2612.49006).

A discrepancy over bounded halfspace indicators controls the same anisotropic mixing-law transport costs as the source's moment comparison. A single fit independent of contamination fraction and Wasserstein order attains exact fixed-dimensional Huber-contamination minimax rates: (ε+n^-1/2)^{1/max(p,q)}, q=4k−2 for means/joint and 2k−1 for covariance, with appropriate saturated and powered versions. No moment assumptions on contaminants. Compression gives dimension-free operator covariance comparisons on Euclidean-ball mean constraints and a dimension-optimal Frobenius factor for this deterministic metric. High-dimensional upper uses √(d/n); no matching high-dimensional lower, MLE, or efficient-algorithm assertion.

The differential annihilator is explicitly credited to [Liu–Moitra COLT 2022](https://proceedings.mlr.press/v178/liu22c/liu22c.pdf); source scalar transport and lower pairs, Bui's shared-covariance results and earlier finite-support projection are essential prior. External review pending.

[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
