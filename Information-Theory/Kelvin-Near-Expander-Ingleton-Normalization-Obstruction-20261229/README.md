# Sharp entropy growth of a weighted spectral normalization on near-expander graphs

**Status:** complete methodological obstruction, independently internally audited. Not a counterexample to the Ingleton inequality's absolute-error conjecture.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and primary sources](VERIFICATION.md)

For simple balanced regular bipartite graphs and feasible edge-supported marginals p,q, the weighted-min normalization Φ=Σ_edges min(p_x q_y/α, √(p_x q_y)/λ₂) can grow logarithmically in 1+H(p)+H(q), matching the earlier upper order. A finite Hilbert-transform compression, exact rational regularization and circulant clones realize the example. Regular padding achieves bounded λ₂²/λ₁ while preserving divergence. Even a self-consistent Gibbs law using its own actual marginals has pointwise entropy residual R within 2/e of sup log Φ (natural logs), and the residual diverges at double-logarithmic order on these near-expanders. Full-support laws can be obtained by continuity.

This shows a genuine limit of the weighted-min method, even under useful spectral control. It does **not** show that these conditional laws occur often enough under a uniform base edge to contradict an averaged estimate, nor that the actual constant-error alternative of Matveev–Romashchenko fails. The earlier [double-logarithmic spectral Ingleton bound](../Kelvin-Spectral-Ingleton-Double-Log-Error-20261229/README.md) remains valid.

Primary source [Matveev–Romashchenko, arXiv:2602.16536](https://arxiv.org/abs/2602.16536). Compile twice with standard pdflatex and AMS packages.
