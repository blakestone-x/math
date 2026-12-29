# All-order high-dimensional expansions of discrete Hardy–Rellich constants in both power conventions

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For each fixed integer differential order and fixed asymptotic truncation order, the discrete Hardy–Rellich optimal constant has a power expansion in inverse dimension with rational coefficients. This extends the three-term full-lattice-power result of [Lizama, arXiv:2608.30888v1](https://arxiv.org/abs/2608.30888), and proves the analogous fixed-order expansion for the punctured Dirichlet power raised after removing the origin, addressing Section 8.

The proof uses finite-rank origin-path corrections, a spectral gap, finite orbit localization and a rational coefficient recurrence. It claims neither convergence of the full formal series nor uniformity for growing differential order.

Both independent audits passed. Reproduce the finite rational diagnostics with `node checker.js` and `node independent-checker.js`. Outputs are retained alongside the scripts. No external peer acceptance or formal theorem-prover result asserted.